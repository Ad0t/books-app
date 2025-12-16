from sqlalchemy import Column, Integer, String, Date, DateTime, func
from database import Base


class Book(Base):
    __tablename__ = "books"

    # Matches SQL: book_id SERIAL PRIMARY KEY
    book_id = Column(Integer, primary_key=True, index=True)
    title = Column(String(255), nullable=False)
    author = Column(String(255), nullable=False)
    published_date = Column(Date, nullable=True)
    isbn = Column(String(13), unique=True, nullable=True)
    pages = Column(Integer, nullable=True)
    cover_image_url = Column(String(255), nullable=True)
    language = Column(String(50), nullable=True)


class User(Base):
    __tablename__ = "users"

    user_id = Column(Integer, primary_key=True, index=True)
    username = Column(String(50), unique=True, nullable=False, index=True)
    password_hash = Column(String(255), nullable=False)
    created_at = Column(DateTime, server_default=func.now())