# Dockerfile para el contenedor víctima
FROM ubuntu:22.04

# Metadatos
LABEL maintainer="estudiante@universidad.edu"
LABEL version="1.0"
LABEL description="Máquina víctima para pruebas de phishing - EDUCATIONAL"
LABEL role="test_client"

# Variables de entorno
ENV DEBIAN_FRONTEND=noninteractive
ENV TERM=xterm-256color

# Instalar herramientas básicas
RUN apt-get update && apt-get upgrade -y && \
    apt-get install -y \
    # Navegadores en modo texto
    lynx \
    links \
    w3m \
    # Herramientas de red
    curl \
    wget \
    net-tools \
    iputils-ping \
    dnsutils \
    # Lenguajes de programación
    python3 \
    python3-pip \
    python3-venv \
    # Utilidades
    git \
    vim \
    nano \
    tmux \
    whois \
    # Herramientas de seguridad para análisis
    nmap \
    netcat-traditional \
    tcpdump \
    && apt-get clean \
    && rm -rf /var/lib/apt/lists/*

# Instalar herramientas Python adicionales
RUN PIP_BREAK_SYSTEM_PACKAGES=1 pip3 install \
    requests \
    beautifulsoup4 \
    colorama \
    && rm -rf /root/.cache/pip

# Crear directorios de trabajo
RUN mkdir -p /opt/scripts /opt/results /opt/config /opt/logs

# Copiar scripts de prueba
COPY scripts/ /opt/scripts/
COPY config/ /opt/config/

# Dar permisos de ejecución
RUN chmod +x /opt/scripts/*.sh /opt/scripts/*.py

# Crear usuario para pruebas
RUN useradd -m -s /bin/bash testuser && \
    echo "testuser:TestPassword123!" | chpasswd

# Script de inicialización
COPY scripts/init-victim.sh /opt/scripts/init-victim.sh
RUN chmod +x /opt/scripts/init-victim.sh

# Exponer puertos (si es necesario)
EXPOSE 80

# Comando por defecto
CMD ["/opt/scripts/init-victim.sh"]