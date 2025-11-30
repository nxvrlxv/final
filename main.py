from fastapi import FastAPI
from database import init_db
from app.routers.routes import router as student_router  
import uvicorn 
from fastapi.middleware.cors import CORSMiddleware
app = FastAPI(
    title="Commit to Learn — Трек СТУДЕНТ",
    version="1.0"
)
app.add_middleware(
    CORSMiddleware,
    allow_origins=["http://localhost:3000"],  # Разрешаем запросы с React
    allow_credentials=True,
    allow_methods=["*"],  # Разрешаем все методы (GET, POST, PUT и т.д.)
    allow_headers=["*"],  # Разрешаем все заголовки
)
app.include_router(student_router)

@app.on_event("startup")
def startup():
    init_db()

@app.get("/")
def root():
    return {"message": "Трек СТУДЕНТ — всё работает! Иди в /docs"}
