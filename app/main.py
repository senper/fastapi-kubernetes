from fastapi import FastAPI, status
from fastapi.middleware.cors import CORSMiddleware
import os
import logging

# Configure logging
logging.basicConfig(level=logging.INFO)
logger = logging.getLogger(__name__)

app = FastAPI(
    title="FastAPI Kubernetes Deployment",
    version="1.0.0",
    docs_url="/docs",
    redoc_url="/redoc"
)

# CORS middleware
app.add_middleware(
    CORSMiddleware,
    allow_origins=["*"],
    allow_credentials=True,
    allow_methods=["*"],
    allow_headers=["*"],
)

# Health check endpoint
@app.get("/health", status_code=status.HTTP_200_OK)
async def health_check():
    return {
        "status": "healthy",
        "service": "fastapi-app",
        "environment": os.getenv("ENVIRONMENT", "development")
    }

@app.get("/")
async def root():
    return {"message": "FastAPI running on Kubernetes!"}

@app.get("/api/items/{item_id}")
async def read_item(item_id: int, q: str = None):
    return {"item_id": item_id, "q": q}

@app.post("/api/items/")
async def create_item(item: dict):
    logger.info(f"Creating item: {item}")
    return {"message": "Item created", "item": item}

# Startup event
@app.on_event("startup")
async def startup_event():
    logger.info("Starting FastAPI application...")
    logger.info(f"Environment: {os.getenv('ENVIRONMENT', 'development')}")