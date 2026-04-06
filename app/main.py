from fastapi import FastAPI
from app.api import v1
from app.core.config import settings

app = FastAPI(title=settings.PROJECT_NAME)

# Include professional routing
app.include_router(v1.router, prefix=settings.API_V1_STR)
@app.get("/")
async def root():
    return {"status": "online", "message": "FastAPI is running on Azure Web App"}

@app.get("/health", tags=["Health"])
async def health_check():
    """Endpoint for Azure App Service Health Check"""
    return {"status": "healthy", "version": "1.0.0"}