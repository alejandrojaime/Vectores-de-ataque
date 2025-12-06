# Dockerfile para el contenedor atacante
FROM kalilinux/kali-rolling

# Metadatos
LABEL maintainer="estudiante@universidad.edu"
LABEL version="1.0"
LABEL description="Entorno controlado para investigación de phishing - ATACANTE"
LABEL proyecto="Trabajo Universitario Seguridad Informática"

# Variables de entorno
ENV DEBIAN_FRONTEND=noninteractive
ENV TERM=xterm-256color

# Actualizar e instalar herramientas básicas
RUN apt-get update && apt-get upgrade -y && \
    apt-get install -y \
    # Herramientas de red
    net-tools \
    iputils-ping \
    curl \
    wget \
    dnsutils \
    # Servidores web
    apache2 \
    nginx \
    php \
    python3 \
    python3-pip \
    python3-venv \
    # Herramientas de desarrollo
    git \
    vim \
    nano \
    tmux \
    # Herramientas de seguridad
    nmap \
    netcat-traditional \
    socat \
    openssl \
    # Otras utilidades
    whois \
    unzip \
    && apt-get clean \
    && rm -rf /var/lib/apt/lists/*

# Crear directorios de trabajo
RUN mkdir -p /root/blackeye /root/config /root/logs /root/scripts

# Instalar dependencias Python específicas (bypass externally-managed-environment)
RUN PIP_BREAK_SYSTEM_PACKAGES=1 pip3 install \
    requests \
    flask \
    colorama \
    && rm -rf /root/.cache/pip

# Copiar scripts de configuración
COPY scripts/ /root/scripts/
COPY config/ /root/config/

# Dar permisos de ejecución
RUN chmod +x /root/scripts/*.sh

# Configurar Apache para pruebas
RUN echo "ServerName localhost" >> /etc/apache2/apache2.conf && \
    a2enmod rewrite headers ssl

# Exponer puertos
EXPOSE 80 443 53 22

# Script de inicialización
COPY scripts/init-attacker.sh /root/init-attacker.sh
RUN chmod +x /root/init-attacker.sh

# Comando por defecto
CMD ["/root/init-attacker.sh"]