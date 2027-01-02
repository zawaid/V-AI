from fastapi import FastAPI
from fastapi.middleware.cors import CORSMiddleware
from pydantic import BaseModel, Field
from uuid import uuid4
from datetime import datetime, timezone

app = FastAPI(title="V-AI API", version="0.1.0")
app.add_middleware(CORSMiddleware, allow_origins=["http://localhost:3000"], allow_credentials=True, allow_methods=["*"], allow_headers=["*"])

CAPABILITIES = [
    ("document_audio", "Document summary + audio"),
    ("infographic_diagram", "Infographic + diagram"),
    ("presentation_webpage", "Presentation + web page"),
    ("website_app_builder", "Website + app builder"),
    ("music_song", "Music + song"),
    ("voiceover", "Voiceover"),
    ("avatar_video", "Avatar video"),
    ("meeting_notes", "Meeting notes"),
    ("logo_brand", "Logo + brand design"),
    ("video_animation", "AI video + animation"),
    ("research_sources", "Research + sources"),
    ("photo_edit", "Photo edit"),
]

class TaskIn(BaseModel):
    prompt: str = Field(min_length=1, max_length=10000)
    language: str = Field(default="auto", max_length=32)

@app.get("/health")
def health():
    return {"status": "ok", "service": "vai-api"}

@app.get("/api/capabilities")
def capabilities():
    return [{"id": key, "name": name, "status": "planned"} for key, name in CAPABILITIES]

@app.post("/api/tasks")
def create_task(task: TaskIn):
    # MVP records a task request only; execution is intentionally not connected yet.
    return {"id": str(uuid4()), "prompt": task.prompt, "language": task.language, "status": "queued_for_review", "created_at": datetime.now(timezone.utc).isoformat()}
