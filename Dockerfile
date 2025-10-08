# Étape 1 : Image de base Python
FROM python:3.13-slim

# Étape 2 : Empêche Python de créer des fichiers .pyc
ENV PYTHONDONTWRITEBYTECODE=1
ENV PYTHONUNBUFFERED=1

# Étape 3 : Définit le dossier de travail dans le conteneur
WORKDIR /app

# Étape 4 : Copie les dépendances dans le conteneur
COPY requirements.txt .

# Étape 5 : Installation des dépendances
RUN pip install --upgrade pip && pip install -r requirements.txt

# Étape 6 : Copie tout le projet dans le conteneur
COPY . .

# Étape 7 : Expose le port utilisé par Flask
EXPOSE 5001

# Étape 8 : Commande de lancement de l'application
CMD ["python", "app.py"]
