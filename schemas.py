from pydantic import BaseModel, Field
from typing import Optional
from datetime import date, datetime


class BookBase(BaseModel):
    title: str = Field(..., max_length=255)
    author: str = Field(..., max_length=255)
    published_date: Optional[date] = None
    isbn: Optional[str] = Field(None, max_length=13)
    pages: Optional[int] = None
    cover_image_url: Optional[str] = Field(None, max_length=255)
    language: Optional[str] = Field(None, max_length=50)


class BookCreate(BookBase):
    pass


class BookUpdate(BookBase):
    pass


class Book(BookBase):
    book_id: int

    # Pydantic v2 compatibility
    model_config = {"from_attributes": True}


class UserCreate(BaseModel):
    username: str = Field(..., max_length=50)
    password: str = Field(..., min_length=6)


class UserOut(BaseModel):
    user_id: int
    username: str
    created_at: Optional[datetime] = None

    model_config = {"from_attributes": True}


class Token(BaseModel):
    access_token: str
    token_type: str


class TokenData(BaseModel):
    username: Optional[str] = None
