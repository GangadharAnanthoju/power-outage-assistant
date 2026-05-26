"""Logging helpers."""


def get_correlation_id(headers):
    """Return an existing correlation ID from headers or None."""
    return headers.get("x-correlation-id") if headers else None

