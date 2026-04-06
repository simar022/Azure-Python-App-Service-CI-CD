from pydantic_settings import BaseSettings

class Settings(BaseSettings):
    PROJECT_NAME: str = "Azure Professional FastAPI"
    API_V1_STR: str = "/api/v1"
    # These can be set via Azure App Service Environment Variables
    DATABASE_URL: str | None = None
    
    class Config:
        case_sensitive = True

settings = Settings()