FROM python:3.11-slim

# ติดตั้ง FFmpeg และ dependencies
RUN apt-get update && apt-get install -y \
    ffmpeg \
    libsndfile1 \
    gcc \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /app
COPY . .

# ติดตั้ง Python packages
RUN pip install --no-cache-dir -r requirements.txt

# สร้างโฟลเดอร์ที่จำเป็น
RUN mkdir -p downloads outputs temp

CMD ["python", "bot.py"]