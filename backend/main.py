# backend/main.py
# FastAPI backend pour l'application Contacts (Chapitres 13 & 17)

from fastapi import FastAPI, Depends, HTTPException, status
from fastapi.middleware.cors import CORSMiddleware
from sqlalchemy.orm import Session
from typing import List
import jwt
from datetime import datetime, timedelta, timezone

from database import engine, Base, get_db
from models import Person, PersonCreate, PersonResponse, LoginRequest, User, RegisterRequest

# Création des tables SQLite
Base.metadata.create_all(bind=engine)

app = FastAPI(title="Contacts API", version="1.0.0")

# Configuration CORS complète pour accepter toutes les requêtes (Web, Mobile, Desktop)
app.add_middleware(
    CORSMiddleware,
    allow_origins=["*"],
    allow_methods=["*"],
    allow_headers=["*"],
)

SECRET_KEY = "mon_secret_jwt_pour_contacts_app"
ALGORITHM = "HS256"

# Initialisation des utilisateurs et contacts par défaut
@app.on_event("startup")
def init_data():
    db = next(get_db())
    # Contacts par défaut
    if db.query(Person).count() == 0:
        db.add(Person(nom="Trabelsi", prenom="Sami", telephone="98 123 456"))
        db.add(Person(nom="Gharbi", prenom="Leila", telephone="22 456 789"))
        db.add(Person(nom="Mejri", prenom="Youssef", telephone="55 987 654"))
        db.commit()

    # Utilisateurs par défaut
    if db.query(User).filter(User.username == "admin@test.com").first() is None:
        db.add(User(username="admin@test.com", password="admin123", prenom="Admin", nom="System"))
    if db.query(User).filter(User.username == "sami@test.com").first() is None:
        db.add(User(username="sami@test.com", password="123456", prenom="Sami", nom="Trabelsi"))
    db.commit()

# --- Inscription /register ---
@app.post("/register", status_code=status.HTTP_201_CREATED)
def register(data: RegisterRequest, db: Session = Depends(get_db)):
    email_clean = data.email.strip().lower()
    # Vérifier si l'utilisateur existe déjà
    existe = db.query(User).filter(User.username == email_clean).first()
    if existe:
        raise HTTPException(
            status_code=status.HTTP_400_BAD_REQUEST,
            detail="Cet email est déjà utilisé pour un compte existant",
        )

    # Créer et enregistrer le nouvel utilisateur dans la base SQLite
    nouveau_user = User(
        username=email_clean,
        password=data.password,
        prenom=data.prenom,
        nom=data.nom,
    )
    db.add(nouveau_user)
    db.commit()
    db.refresh(nouveau_user)

    return {
        "message": "Compte créé avec succès",
        "email": nouveau_user.username,
        "prenom": nouveau_user.prenom,
        "nom": nouveau_user.nom,
    }

# --- Authentification /login ---
@app.post("/login")
def login(creds: LoginRequest, db: Session = Depends(get_db)):
    username_clean = creds.username.strip().lower()

    # Recherche de l'utilisateur dans la base de données
    user = db.query(User).filter(User.username == username_clean).first()

    # Vérification du mot de passe
    if not user or user.password != creds.password:
        raise HTTPException(
            status_code=status.HTTP_401_UNAUTHORIZED,
            detail="Identifiants incorrects",
        )

    # Génération du jeton JWT
    exp = datetime.now(timezone.utc) + timedelta(hours=2)
    token = jwt.encode({"sub": user.username, "exp": exp}, SECRET_KEY, algorithm=ALGORITHM)
    return {
        "token": token,
        "type": "bearer",
        "username": user.username,
        "prenom": user.prenom or "",
        "nom": user.nom or "",
    }

# --- CRUD Personnes ---
@app.get("/personnes", response_model=List[PersonResponse])
def get_persons(db: Session = Depends(get_db)):
    return db.query(Person).all()

@app.post("/personnes", response_model=PersonResponse)
def create_person(person: PersonCreate, db: Session = Depends(get_db)):
    existe = db.query(Person).filter(Person.telephone == person.telephone).first()
    if existe:
        raise HTTPException(status_code=400, detail="Ce numéro de téléphone existe déjà")
    p = Person(nom=person.nom, prenom=person.prenom, telephone=person.telephone)
    db.add(p)
    db.commit()
    db.refresh(p)
    return p

@app.delete("/personnes/{person_id}")
def delete_person(person_id: int, db: Session = Depends(get_db)):
    p = db.get(Person, person_id)
    if not p:
        raise HTTPException(status_code=404, detail="Personne introuvable")
    db.delete(p)
    db.commit()
    return {"message": "Personne supprimée"}

if __name__ == "__main__":
    import uvicorn
    uvicorn.run("main:app", host="0.0.0.0", port=8000, reload=True)
