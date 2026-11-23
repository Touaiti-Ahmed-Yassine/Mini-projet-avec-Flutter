# backend/models.py
from sqlalchemy import Column, Integer, String
from database import Base
from pydantic import BaseModel, ConfigDict
from typing import Optional

class Person(Base):
    __tablename__ = "persons"
    id = Column(Integer, primary_key=True, index=True)
    nom = Column(String, index=True)
    prenom = Column(String, index=True)
    telephone = Column(String, unique=True, index=True)

class User(Base):
    __tablename__ = "users"
    id = Column(Integer, primary_key=True, index=True)
    username = Column(String, unique=True, index=True) # Email ou login
    password = Column(String) # Mot de passe
    prenom = Column(String, nullable=True)
    nom = Column(String, nullable=True)

class PersonCreate(BaseModel):
    nom: str
    prenom: str
    telephone: str

class PersonResponse(BaseModel):
    id: int
    nom: str
    prenom: str
    telephone: str
    model_config = ConfigDict(from_attributes=True)

class LoginRequest(BaseModel):
    username: str
    password: str

class RegisterRequest(BaseModel):
    email: str
    password: str
    prenom: Optional[str] = ""
    nom: Optional[str] = ""
