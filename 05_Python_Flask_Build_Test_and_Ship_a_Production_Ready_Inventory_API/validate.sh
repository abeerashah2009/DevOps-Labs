#!/usr/bin/env bash
set -u
LAB="$HOME/DevOps-Labs/05_Python_Flask_Build_Test_and_Ship_a_Production_Ready_Inventory_API"
cd "$LAB" || exit 1
PY="$LAB/.venv/bin/python"
BASE="http://localhost:8080"
PASS=0
FAIL=0

check() {
  local label="$1"
  shift
  if "$@" >/dev/null 2>&1; then
    echo "PASS  $label"
    PASS=$((PASS+1))
  else
    echo "FAIL  $label"
    FAIL=$((FAIL+1))
  fi
}

t1() {
  "$PY" - <<'PY'
import sys
sys.path.insert(0, "warmup")
from hello import app
c=app.test_client()
assert c.post("/items",json={"name":"probe"}).status_code==201
assert c.post("/items",json={}).status_code==400
PY
}
t2() {
  "$PY" -c "from inventory import create_app; a=create_app('testing'); assert a.testing and a.config['SQLALCHEMY_DATABASE_URI']=='sqlite:///:memory:'"
}
t3() {
  test "$(sqlite3 instance/inventory.db 'SELECT count(*) FROM items;')" -ge 4
}
t4() {
  "$PY" - <<'PY'
from inventory import create_app
c=create_app("testing").test_client()
assert c.get("/health/live",headers={"X-Request-ID":"chk-1"}).headers["X-Request-ID"]=="chk-1"
PY
}
t5() {
  "$PY" -m pytest -q -p no:cacheprovider --cov=inventory --cov-fail-under=85 > /tmp/pytest-validate.log 2>&1 &&
  ! grep -qi skipped /tmp/pytest-validate.log
}
t6() {
  chmod +x run-prod.sh
  APP_ENV=testing "$LAB/.venv/bin/gunicorn" --check-config -c gunicorn.conf.py wsgi:app
}
t7() {
  test "$(docker image inspect -f '{{.Config.User}}' inventory-api:1.0.0)" = app
}
t8api() {
  local cid
  cid=$(docker compose ps -q api | head -n1)
  test -n "$cid" && test "$(docker inspect -f '{{.State.Health.Status}}' "$cid")" = healthy
}
t8ready() {
  test "$(curl -s -o /dev/null -w '%{http_code}' "$BASE/health/ready")" = 200
}
t8rid() {
  curl -s -D - -o /dev/null "$BASE/health/live" | grep -qiE '^x-request-id: [0-9a-f]{32}'
}
t8server() {
  curl -s -D - -o /dev/null "$BASE/health/live" | tr -d '\r' | grep -qx 'Server: nginx'
}
t8404() {
  curl -s "$BASE/does-not-exist" | jq -e '.status == 404'
}
t8crud() {
  local sku="VAL-$RANDOM$RANDOM" id
  id=$(curl -sf -X POST "$BASE/api/v1/items" -H 'Content-Type: application/json' \
    -d "{\"sku\":\"$sku\",\"name\":\"Validation probe\",\"quantity\":1}" | jq -r .id) || return 1
  test -n "$id" && test "$id" != null || return 1
  test "$(curl -sf -X PATCH "$BASE/api/v1/items/$id" -H 'Content-Type: application/json' \
    -d '{"quantity":7}' | jq -r .quantity)" = 7 || return 1
  test "$(curl -s -o /dev/null -w '%{http_code}' -X DELETE "$BASE/api/v1/items/$id")" = 204
}
t8user() {
  test "$(docker compose exec -T api id -u | tr -d '\r')" = 10001
}
t8volume() {
  docker volume inspect inventory_inventory-data
}

check "Task 1 warm-up POST validation" t1
check "Task 2 testing app factory" t2
check "Task 3 development database seeded" t3
check "Task 4 request ID echoed" t4
check "Task 5 pytest and coverage gate" t5
check "Task 6 Gunicorn config" t6
check "Task 7 image non-root user" t7
check "Task 8 API healthy" t8api
check "Task 8 Nginx readiness" t8ready
check "Task 8 request ID header" t8rid
check "Task 8 Nginx version hidden" t8server
check "Task 8 JSON 404" t8404
check "Task 8 POST PATCH DELETE" t8crud
check "Task 8 runtime UID 10001" t8user
check "Task 8 named volume exists" t8volume

echo "------------------------------"
echo "Passed: $PASS  Failed: $FAIL"
test "$FAIL" -eq 0
