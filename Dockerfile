FROM python:3.12-slim

# Working directory set karein
WORKDIR /app

# Sabse pehle requirements copy karke install karein
COPY requirements.txt .
RUN pip install -r requirements.txt

# AB YE SABSE ZAROORI HAI: Saari files copy karein (app.py samet)
COPY . .

# App ko run karein
CMD ["python", "app.py"]
