FROM n8nio/n8n:latest

USER root

# Instalar Python y dependencias gráficas
RUN apk add --no-cache \
    python3 \
    py3-pip \
    ffmpeg \
    build-base \
    jpeg-dev \
    zlib-dev \
    freetype-dev

# Librerías Python para generar imágenes
RUN pip3 install --break-system-packages Pillow requests

USER node
