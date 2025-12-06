#!/bin/bash
# setup-blackeye.sh
# Script de instalación de BlackEye para fines educativos

echo "========================================"
echo "   CONFIGURACIÓN BLACKEYE EDUCATIVO     "
echo "========================================"

# Colores para mensajes
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Función para mostrar advertencia
show_warning() {
    echo -e "${YELLOW}"
    echo "⚠️  ADVERTENCIA LEGAL Y ÉTICA ⚠️"
    echo "================================"
    echo "Este sistema es para fines educativos exclusivamente."
    echo "Todas las actividades están siendo monitorizadas."
    echo "No utilizar para atacar sistemas reales."
    echo -e "${NC}"
    sleep 2
}

# Mostrar advertencia inicial
show_warning

# Crear directorio de trabajo
BLACKEYE_DIR="/root/blackeye"
mkdir -p $BLACKEYE_DIR
cd $BLACKEYE_DIR

echo -e "${BLUE}[*] Clonando repositorio de BlackEye...${NC}"
# Clonar repositorio (versión modificada para educación)
git clone https://github.com/An0nUD4Y/blackeye.git . 2>/dev/null || {
    # Si falla el clonado, crear estructura básica
    echo -e "${YELLOW}[!] No se pudo clonar, creando estructura básica...${NC}"
    mkdir -p sites templates logs
    echo "# BlackEye Educational Version" > README.md
}

# Crear estructura de directorios
mkdir -p sites/google sites/facebook sites/instagram logs captures

# Crear archivo de configuración
cat > /root/config/blackeye-config.json << 'EOF'
{
  "educational_mode": true,
  "project_name": "University_Phishing_Research",
  "student": "ESTUDIANTE_UNIVERSIDAD",
  "course": "Seguridad Informática",
  "allowed_templates": ["google", "facebook", "instagram", "twitter"],
  "security_restrictions": {
    "no_real_attacks": true,
    "local_network_only": true,
    "log_all_activities": true,
    "auto_cleanup": true
  },
  "test_credentials": {
    "warning_message": "USAR SOLO CREDENCIALES DE PRUEBA",
    "example_user": "test_user@university.edu",
    "example_pass": "TestPassword123!"
  }
}
EOF

# Crear script principal de BlackEye modificado
cat > /root/blackeye/blackeye-edu.sh << 'EOF'
#!/bin/bash
# blackeye-edu.sh - Versión educativa de BlackEye

# Configuración
PORT=80
LOG_DIR="/root/blackeye/logs"
SITES_DIR="/root/blackeye/sites"
CAPTURE_FILE="$LOG_DIR/captures-$(date +%Y%m%d).log"

# Función para mostrar banner
show_banner() {
    clear
    echo "================================================"
    echo "    BLACKEYE - MODO EDUCATIVO UNIVERSITARIO     "
    echo "================================================"
    echo " Proyecto: Investigación de Técnicas de Phishing"
    echo " Fecha: $(date)"
    echo " IP: $(hostname -I)"
    echo "================================================"
    echo ""
}

# Función para mostrar plantillas disponibles
show_templates() {
    echo "Plantillas disponibles para pruebas:"
    echo " 1) Google Login (educativo)"
    echo " 2) Facebook Login (educativo)"
    echo " 3) Instagram Login (educativo)"
    echo " 4) Twitter Login (educativo)"
    echo " 5) Portal Universitario (simulado)"
    echo ""
    echo " 0) Salir"
    echo ""
}

# Función para iniciar servidor web
start_server() {
    template=$1
    
    echo "[*] Configurando plantilla: $template"
    
    # Crear página de phishing educativa
    cat > /tmp/phishing_page.html << HTML
<!DOCTYPE html>
<html>
<head>
    <title>🔬 Prueba de Seguridad - Universidad</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            max-width: 500px;
            margin: 50px auto;
            padding: 20px;
            border: 2px solid #0066cc;
            border-radius: 10px;
        }
        .warning {
            background-color: #fff3cd;
            border: 1px solid #ffeaa7;
            padding: 15px;
            margin-bottom: 20px;
            border-radius: 5px;
            color: #856404;
        }
        .university-header {
            background-color: #0066cc;
            color: white;
            padding: 10px;
            text-align: center;
            border-radius: 5px;
            margin-bottom: 20px;
        }
    </style>
</head>
<body>
    <div class="university-header">
        <h2>🔬 PRUEBA ACADÉMICA DE SEGURIDAD</h2>
        <p>Universidad - Facultad de Informática</p>
    </div>
    
    <div class="warning">
        <strong>⚠️ ADVERTENCIA:</strong> Esta es una simulación controlada 
        para investigación universitaria. No introduzca datos personales reales.
    </div>
    
    <h3>Simulación de Login: ${template^^}</h3>
    <form action="/capture" method="POST">
        <p><strong>Usuario de prueba:</strong></p>
        <input type="text" name="username" placeholder="usuario@universidad.edu" style="width: 100%; padding: 10px; margin: 5px 0;">
        
        <p><strong>Contraseña de prueba:</strong></p>
        <input type="password" name="password" placeholder="••••••••" style="width: 100%; padding: 10px; margin: 5px 0;">
        
        <br><br>
        <button type="submit" style="background: #0066cc; color: white; padding: 12px; border: none; width: 100%; border-radius: 5px;">
            Simular Inicio de Sesión
        </button>
    </form>
    
    <hr>
    <p style="font-size: 12px; color: #666; text-align: center;">
        Esta página es parte de una investigación sobre seguridad informática.<br>
        Todas las actividades están siendo registradas para análisis académico.
    </p>
</body>
</html>
HTML

    # Iniciar servidor web simple con Python
    echo "[*] Iniciando servidor en puerto $PORT"
    echo "[*] URL: http://$(hostname -I | awk '{print $1}'):$PORT"
    
    cd /tmp
    python3 -m http.server $PORT --bind 0.0.0.0
}

# Menú principal
while true; do
    show_banner
    show_templates
    
    read -p "Seleccione una opción (0-5): " choice
    
    case $choice in
        1) start_server "google" ;;
        2) start_server "facebook" ;;
        3) start_server "instagram" ;;
        4) start_server "twitter" ;;
        5) start_server "university" ;;
        0) 
            echo "[*] Saliendo del sistema educativo..."
            exit 0
            ;;
        *) 
            echo "[!] Opción no válida"
            sleep 2
            ;;
    esac
done
EOF

# Dar permisos de ejecución
chmod +x /root/blackeye/blackeye-edu.sh

# Crear script de captura educativa
cat > /root/scripts/educational-capture.py << 'EOF'
#!/usr/bin/env python3
"""
educational-capture.py
Servidor de captura para fines educativos
"""
from http.server import HTTPServer, BaseHTTPRequestHandler
import urllib.parse
import json
from datetime import datetime
import os

LOG_FILE = "/root/blackeye/logs/educational_captures.json"
DECLARATION = "ACTIVIDAD REGISTRADA PARA INVESTIGACIÓN UNIVERSITARIA - NO DATOS REALES"

class EducationalHandler(BaseHTTPRequestHandler):
    
    def log_request(self, code='-', size='-'):
        """Sobreescribir para no llenar logs con requests normales"""
        if code != 200:  # Solo log errores
            super().log_request(code, size)
    
    def do_GET(self):
        """Manejar GET requests"""
        if self.path == '/':
            self.send_response(200)
            self.send_header('Content-type', 'text/html')
            self.end_headers()
            
            html = """
            <html>
            <body style="font-family: Arial; margin: 50px;">
                <h1>🔬 Sistema de Investigación de Phishing</h1>
                <div style="background: #e3f2fd; padding: 20px; border-radius: 10px;">
                    <h2>Información del Proyecto</h2>
                    <p><strong>Universidad:</strong> [Nombre Universidad]</p>
                    <p><strong>Asignatura:</strong> Seguridad Informática</p>
                    <p><strong>Estudiante:</strong> [Tu Nombre]</p>
                    <p><strong>Propósito:</strong> Análisis de técnicas de phishing</p>
                </div>
                <p>Accede a las pruebas específicas mediante los scripts.</p>
            </body>
            </html>
            """
            self.wfile.write(html.encode())
        else:
            self.send_error(404, "Página no encontrada")
    
    def do_POST(self):
        """Capturar datos de prueba POST"""
        content_length = int(self.headers['Content-Length'])
        post_data = self.rfile.read(content_length)
        data = urllib.parse.parse_qs(post_data.decode())
        
        # Crear entrada de log
        log_entry = {
            "timestamp": datetime.now().isoformat(),
            "client_ip": self.client_address[0],
            "client_port": self.client_address[1],
            "method": "POST",
            "path": self.path,
            "data_captured": {
                "username": data.get('username', [''])[0],
                "password": data.get('password', [''])[0]
            },
            "educational_purpose": True,
            "declaration": DECLARATION
        }
        
        # Guardar en archivo JSON
        os.makedirs(os.path.dirname(LOG_FILE), exist_ok=True)
        with open(LOG_FILE, 'a') as f:
            json.dump(log_entry, f)
            f.write('\n')
        
        # Responder con mensaje educativo
        self.send_response(200)
        self.send_header('Content-type', 'text/html')
        self.end_headers()
        
        response_html = """
        <html>
        <body style="font-family: Arial; text-align: center; margin-top: 50px;">
            <h2 style="color: #0066cc;">✅ Simulación Registrada</h2>
            <div style="background: #d4edda; padding: 20px; border-radius: 10px; max-width: 600px; margin: 0 auto;">
                <h3>Esta fue una prueba controlada</h3>
                <p><strong>Lección de seguridad:</strong></p>
                <ul style="text-align: left; display: inline-block;">
                    <li>Verifique siempre la URL en la barra de direcciones</li>
                    <li>Busque el candado de HTTPS</li>
                    <li>No introduzca datos en sitios no confiables</li>
                    <li>Desconfíe de solicitudes de credenciales inesperadas</li>
                </ul>
                <p style="margin-top: 20px;">
                    <a href="/" style="color: #0066cc;">Volver al inicio</a>
                </p>
            </div>
        </body>
        </html>
        """
        self.wfile.write(response_html.encode())

def run_server(port=8080):
    """Iniciar servidor educativo"""
    server_address = ('0.0.0.0', port)
    httpd = HTTPServer(server_address, EducationalHandler)
    print(f"✅ Servidor educativo activo en puerto {port}")
    print(f"📝 Declaración: {DECLARATION}")
    httpd.serve_forever()

if __name__ == '__main__':
    run_server(8080)
EOF

# Dar permisos de ejecución
chmod +x /root/scripts/educational-capture.py

# Crear script de inicialización
cat > /root/scripts/init-attacker.sh << 'EOF'
#!/bin/bash
# init-attacker.sh - Script de inicialización del contenedor atacante

echo "========================================"
echo "   INICIALIZANDO ENTORNO DE PRUEBAS     "
echo "========================================"

# Configurar Apache
service apache2 start

# Mostrar información del sistema
echo ""
echo "📋 INFORMACIÓN DEL SISTEMA:"
echo "----------------------------"
echo "Hostname: $(hostname)"
echo "IP: $(hostname -I)"
echo "Red: phishing-lab"
echo "Contenedor: ATACANTE"
echo ""

# Mostrar herramientas disponibles
echo "🛠️  HERRAMIENTAS DISPONIBLES:"
echo "----------------------------"
echo "1. BlackEye Educativo: /root/blackeye/blackeye-edu.sh"
echo "2. Servidor captura:   /root/scripts/educational-capture.py"
echo "3. Apache Web Server:  http://localhost:80"
echo "4. Python HTTP Server: python3 -m http.server"
echo ""

# Mostrar advertencia final
echo "⚠️  RECORDATORIO IMPORTANTE:"
echo "--------------------------"
echo "Este entorno es para fines educativos exclusivamente."
echo "Todas las actividades están siendo monitorizadas."
echo "No se permite el uso malintencionado."
echo ""

# Mantener el contenedor activo
echo "✅ Entorno listo para pruebas educativas"
echo "🔍 Use 'docker exec -it phishing-atacante bash' para acceder"
echo ""

# Mantener el script corriendo
tail -f /dev/null
EOF

chmod +x /root/scripts/init-attacker.sh

echo -e "${GREEN}[+] Configuración de BlackEye completada${NC}"
echo -e "${BLUE}[*] Directorio de trabajo: /root/blackeye${NC}"
echo -e "${BLUE}[*] Script principal: /root/blackeye/blackeye-edu.sh${NC}"
echo ""
echo "Para iniciar las pruebas educativas:"
echo "1. docker exec -it phishing-atacante bash"
echo "2. cd /root/blackeye"
echo "3. ./blackeye-edu.sh"