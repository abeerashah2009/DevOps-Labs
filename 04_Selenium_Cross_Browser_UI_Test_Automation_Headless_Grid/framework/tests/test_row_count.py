import uuid

from selenium.webdriver.support.ui import WebDriverWait

from pages.login_page import LoginPage
from pages.conditions import row_count_is
from selenium.webdriver.common.by import By


def test_three_priorities_reach_five_rows(driver, base_url):
    tasks = LoginPage(driver, base_url).open().login_as("admin", "s3cret")
    tasks.add_task(f"Priority low {uuid.uuid4().hex[:6]}", "Low")
    tasks.add_task(f"Priority medium {uuid.uuid4().hex[:6]}", "Medium")
    tasks.add_task(f"Priority high {uuid.uuid4().hex[:6]}", "High")
    rows = WebDriverWait(driver, 10).until(
        row_count_is(tasks.ROW_TITLES, 5)
    )
    assert len(rows) == 5
