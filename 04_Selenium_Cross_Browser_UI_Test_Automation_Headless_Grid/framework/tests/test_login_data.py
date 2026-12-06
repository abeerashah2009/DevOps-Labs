import csv
from pathlib import Path

import pytest
from pages.login_page import LoginPage


CSV_FILE = Path(__file__).resolve().parents[1] / "data" / "login_cases.csv"

with CSV_FILE.open(newline="", encoding="utf-8") as f:
    CASES = list(csv.DictReader(f))


@pytest.mark.parametrize(
    "case",
    CASES,
    ids=[
        "admin-ok",
        "wrong-password",
        "unknown-user",
        "empty-fields",
        "case-sensitive-Admin",
        "username-whitespace",
    ],
)
def test_login_data(driver, base_url, case):
    page = LoginPage(driver, base_url).open()
    if case["expected"] == "ok":
        tasks = page.login_as(case["username"], case["password"])
        assert driver.current_url.endswith("/tasks")
        assert tasks.heading() == "My Tasks"
    else:
        page.login_expecting_error(case["username"], case["password"])
        assert page.error_text() == "Invalid username or password"
        assert driver.current_url.endswith("/login")
