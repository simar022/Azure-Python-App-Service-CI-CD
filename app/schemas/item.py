from pydantic import BaseModel, Field
from typing import Optional

class ComputeRequest(BaseModel):
    name: str = Field(..., example="Dataset_Alpha")
    iterations: int = Field(default=10, gt=0, le=100)
    scale_factor: float = Field(default=1.0)

class ComputeResponse(BaseModel):
    status: str
    summary: dict
    processed_by: str