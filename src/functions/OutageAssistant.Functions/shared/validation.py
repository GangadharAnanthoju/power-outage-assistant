"""Validation helpers."""


def has_any_value(*values):
    """Return True when at least one value is not empty."""
    return any(value for value in values)

