from pydantic_settings import BaseSettings, SettingsConfigDict
from pydantic import field_validator
from functools import lru_cache

class Settings(BaseSettings):
    model_config = SettingsConfigDict(env_file=".env", extra="ignore")
    app_name: str = "Project Name API"
    app_env: str = "development"
    secret_key: str = "INSECURE_DEV_ONLY_CHANGE_ME"
    access_token_expire_minutes: int = 15
    refresh_token_expire_days: int = 14
    database_url: str = "sqlite:///./dev.db"
    redis_url: str = "redis://localhost:6379/0"
    cors_origins: str = "http://localhost:3000"
    allowed_hosts: str = "localhost,127.0.0.1"
    local_media_dir: str = "./media"
    sentry_dsn: str | None = None

    @property
    def cors_origin_list(self) -> list[str]:
        return [x.strip() for x in self.cors_origins.split(",") if x.strip()]

    @property
    def allowed_host_list(self) -> list[str]:
        return [x.strip() for x in self.allowed_hosts.split(",") if x.strip()]

    @field_validator("secret_key")
    @classmethod
    def reject_default_in_production(cls, value, info):
        if info.data.get("app_env") == "production" and (len(value) < 48 or "CHANGE_ME" in value or "INSECURE" in value):
            raise ValueError("Set a strong random SECRET_KEY in production")
        return value

@lru_cache
def get_settings() -> Settings:
    return Settings()

settings = get_settings()
