FROM n8nio/n8n:latest

USER root

# Instalar Python + dependencias
RUN apt-get update && apt-get install -y \
    python3 \
    python3-pip \
    ffmpeg \
    build-essential \
    libjpeg-dev \
    zlib1g-dev \
    libfreetype6-dev

# Instalar librerías Python
RUN pip3 install Pillow requests

USER node
