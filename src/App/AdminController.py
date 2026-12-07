from fastapi import APIRouter, Depends, status

from .Reset_database import reset_database
from .UserController import require_admin

admin_tool_router = APIRouter(
    prefix="/admin",
    tags=["Admin"],
    dependencies=[Depends(require_admin)],
)


@admin_tool_router.post("/reset", summary="Reset the database", status_code=status.HTTP_200_OK)
def reset_db():
    """
    Reset the database to its initial state (administrators only).
    All the data is erased (users, movies, screenings, reservations, reviews...)
    and the seed data is restored, as if the database had just been created.
    """
    reset_database()
    return {"detail": "The database has been reset to the seed state."}
