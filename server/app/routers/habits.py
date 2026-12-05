from fastapi import APIRouter, Depends, HTTPException
from sqlalchemy.orm import Session
from sqlalchemy import select
from app.db import get_db
from app.models import Habit, User
from app.schemas import HabitIn, HabitOut
from app.security import current_user

router = APIRouter(prefix="/habits", tags=["habits"])

@router.get("", response_model=list[HabitOut])
def list_habits(db: Session = Depends(get_db), user: User = Depends(current_user)):
    return list(db.scalars(select(Habit).where(Habit.owner_id == user.id).order_by(Habit.created_at.desc())))

@router.post("", response_model=HabitOut, status_code=201)
def create_habit(payload: HabitIn, db: Session = Depends(get_db), user: User = Depends(current_user)):
    item = Habit(owner_id=user.id, title=payload.title.strip(), note=payload.note.strip())
    db.add(item); db.commit(); db.refresh(item)
    return item

@router.patch("/{habit_id}/toggle", response_model=HabitOut)
def toggle_habit(habit_id: int, db: Session = Depends(get_db), user: User = Depends(current_user)):
    item = db.scalar(select(Habit).where(Habit.id == habit_id, Habit.owner_id == user.id))
    if not item:
        raise HTTPException(status_code=404, detail="Habit not found")
    item.completed = not item.completed
    db.commit(); db.refresh(item)
    return item

@router.delete("/{habit_id}", status_code=204)
def delete_habit(habit_id: int, db: Session = Depends(get_db), user: User = Depends(current_user)):
    item = db.scalar(select(Habit).where(Habit.id == habit_id, Habit.owner_id == user.id))
    if not item:
        raise HTTPException(status_code=404, detail="Habit not found")
    db.delete(item); db.commit()
