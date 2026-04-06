from fastapi import APIRouter
import pandas as pd  # Added dependency for logic
import numpy as np

router = APIRouter()

@router.get("/compute")
async def perform_compute():
    # Demonstrating heavy dependencies (Pandas/Numpy)
    df = pd.DataFrame(np.random.randint(0,100,size=(5, 4)), columns=list('ABCD'))
    return {"data_summary": df.describe().to_dict()}