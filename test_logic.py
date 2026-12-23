from unittest.mock import patch
from mylib.logic import wiki


def test_wiki():
    with patch(
        "mylib.logic.wikipedia.summary",
        return_value="A war goddess is a deity.",
    ):
        assert "god" in wiki()