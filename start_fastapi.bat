@echo off
echo ========================================================
echo Demarrage du Serveur Backend FastAPI (Port 8000)
echo ========================================================
cd backend
python -m pip install -r requirements.txt
python -m uvicorn main:app --reload --host 0.0.0.0 --port 8000
pause
