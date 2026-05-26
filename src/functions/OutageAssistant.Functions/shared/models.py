"""Shared response models."""

from dataclasses import dataclass


@dataclass
class ErrorResponse:
    """Standard API error payload."""

    error: str
    correlation_id: str | None = None

