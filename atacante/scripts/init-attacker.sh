#!/bin/bash
# init-attacker.sh
# Script de inicialización del contenedor atacante
# Para fines educativos universitarios

set -e

# Colores para output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
PURPLE='\033[0;35m'
CYAN='\033[0;36m'
NC='\033[0m' # No Color

# Función para imprimir banner
print_banner() {
    clear
    echo -e "${PURPLE}"
    echo "╔════════════════════════════════════════════════════════════╗"
    echo "║                                                            ║"
    echo "║   🎓  LABORATORIO DE INVESTIGACIÓN UNIVERSITARIA  🎓      ║"
    echo "║          TÉCNICAS DE PHISHING - MÓDULO ATACANTE            ║"
    echo "║                                                            ║"
    echo "╚════════════════════════════════════════════════════════════╝"
    echo -e "${NC}"
}

# Función para mostrar advertencia ética
show_ethical_warning() {
    echo -e "${YELLOW}"
    echo "════════════════════════════════════════════════════════════════"
    echo "                      ADVERTENCIA ÉTICA                         "
    echo "════════════════════════════════════════════════════════════════"
    echo ""
    echo "ESTE SISTEMA ES PARA USO EXCLUSIVAMENTE EDUCATIVO"
    echo ""
    echo "✅ PERMITIDO:"
    echo "   - Investigación académica supervisada"
    echo "   - Pruebas en entornos controlados"
    echo "   - Desarrollo de contramedidas"
    echo ""
    echo "❌ PROHIBIDO:"
    echo "   - Ataques a sistemas reales"
    echo "   - Uso con datos personales reales"
    echo "   - Actividades ilegales"
    echo ""
    echo "Todas las actividades están siendo registradas."
    echo "════════════════════════════════════════════════════════════════"
    echo -e "${NC}"
    
    # Esperar confirmación
    read -p "¿Confirma que está usando este sistema para fines educativos? (s/n): " -n 1 -r
    echo
    if [[ ! $REPLY =~ ^[Ss]$ ]]; then
        echo -e "${RED}[!] Acceso denegado. Este sistema es solo para educación.${NC}"
        exit 1
    fi
}

# Función para inicializar servicios
initialize_services() {
    echo -e "${BLUE}[*] Inicializando servicios...${NC}"
    
    # Iniciar Apache si está instalado
    if command -v apache2 &> /dev/null; then
        echo -e "${CYAN}[*] Configurando Apache...${NC}"
        service apache2 start 2>/dev/null || true
    fi
    
    # Crear directorios necesarios
    mkdir -p /root/blackeye/logs /root/blackeye/sites /root/blackeye/captures
    mkdir -p /root/config /root/scripts
    
    # Establecer permisos
    chmod 755 /root/blackeye /root/config /root/scripts
    chmod 644 /root/config/*.json /root/config/*.txt 2>/dev/null || true
}

# Función para configurar entorno BlackEye
setup_blackeye_environment() {
    echo -e "${BLUE}[*] Configurando entorno BlackEye educativo...${NC}"
    
    # Verificar si BlackEye ya está instalado
    if [ ! -f "/root/blackeye/blackeye-edu.sh" ]; then
        echo -e "${YELLOW}[!] BlackEye no encontrado, ejecutando setup...${NC}"
        
        # Ejecutar script de setup si existe
        if [ -f "/root/scripts/setup-blackeye.sh" ]; then
            chmod +x /root/scripts/setup-blackeye.sh
            /root/scripts/setup-blackeye.sh
        else
            echo -e "${RED}[!] Error: Script setup-blackeye.sh no encontrado${NC}"
            echo -e "${YELLOW}[*] Creando configuración básica...${NC}"
            
            # Crear estructura básica
            mkdir -p /root/blackeye/{sites,logs,templates}
            
            # Crear script BlackEye educativo básico
            cat > /root/blackeye/blackeye-edu.sh << 'EOF'
#!/bin/bash
echo "BlackEye Educativo - Configuración básica"
echo "Ejecute /root/scripts/setup-blackeye.sh para instalación completa"
EOF
            
            chmod +x /root/blackeye/blackeye-edu.sh
        fi
    fi
    
    # Crear archivo de configuración si no existe
    if [ ! -f "/root/config/blackeye-config.json" ]; then
        cat > /root/config/blackeye-config.json << 'EOF'
{
  "educational_mode": true,
  "project": "Investigación Universitaria - Phishing",
  "author": "Estudiante Universidad",
  "last_modified": "$(date)"
}
EOF
    fi
}

# Función para mostrar información del sistema
show_system_info() {
    echo -e "${GREEN}"
    echo "════════════════════════════════════════════════════════════════"
    echo "                   INFORMACIÓN DEL SISTEMA                     "
    echo "════════════════════════════════════════════════════════════════"
    echo -e "${NC}"
    
    echo -e "${CYAN}🏷️  Identificación:${NC}"
    echo "  Hostname: $(hostname)"
    echo "  Container: $(cat /etc/hostname)"
    
    echo -e "${CYAN}🌐 Configuración de Red:${NC}"
    echo "  IP: $(hostname -I | awk '{print $1}')"
    echo "  Red: phishing-lab (172.30.0.0/24)"
    
    echo -e "${CYAN}📁 Directorios Importantes:${NC}"
    echo "  BlackEye: /root/blackeye/"
    echo "  Config:   /root/config/"
    echo "  Scripts:  /root/scripts/"
    echo "  Logs:     /root/blackeye/logs/"
    
    echo -e "${CYAN}🛠️  Herramientas Disponibles:${NC}"
    echo "  1. BlackEye Educativo: ./blackeye-edu.sh"
    echo "  2. Servidor Python:    python3 -m http.server"
    echo "  3. Servidor PHP:       php -S 0.0.0.0:8080"
    echo "  4. Análisis de red:    netstat, nmap, tcpdump"
    
    echo -e "${GREEN}"
    echo "════════════════════════════════════════════════════════════════"
    echo -e "${NC}"
}

# Función para crear ejemplos de plantillas
create_example_templates() {
    echo -e "${BLUE}[*] Creando plantillas de ejemplo...${NC}"
    
    # Plantilla Google educativa
    mkdir -p /root/blackeye/sites/google
    cat > /root/blackeye/sites/google/index.html << 'EOF'
<!DOCTYPE html>
<html>
<head>
    <title>🔬 Prueba Educativa - Simulación Google</title>
    <style>
        body { font-family: Arial; max-width: 400px; margin: 50px auto; }
        .edu-banner {
            background: #ffeb3b;
            border: 2px solid #ff9800;
            padding: 15px;
            margin-bottom: 20px;
            text-align: center;
        }
    </style>
</head>
<body>
    <div class="edu-banner">
        <strong>⚠️ PRUEBA EDUCATIVA ⚠️</strong><br>
        Simulación controlada para investigación universitaria
    </div>
    
    <h2>Inicio de Sesión</h2>
    <form action="/capture" method="POST">
        <input type="email" placeholder="usuario@universidad.edu" required>
        <input type="password" placeholder="Contraseña de prueba">
        <button type="submit">Simular Login</button>
    </form>
    
    <p style="font-size: 12px; color: #666;">
        Este formulario es parte de una investigación sobre seguridad informática.
    </p>
</body>
</html>
EOF

    # Plantilla Facebook educativa
    mkdir -p /root/blackeye/sites/facebook
    cat > /root/blackeye/sites/facebook/index.html << 'EOF'
<!DOCTYPE html>
<html>
<head>
    <title>🔬 Prueba Educativa - Simulación Facebook</title>
    <style>
        body { font-family: Arial, sans-serif; background: #f0f2f5; }
        .container { max-width: 400px; margin: 50px auto; background: white; padding: 20px; }
        .warning { background: #fff3cd; border: 1px solid #ffeaa7; padding: 10px; margin-bottom: 20px; }
    </style>
</head>
<body>
    <div class="container">
        <div class="warning">
            <strong>SIMULACIÓN ACADÉMICA</strong><br>
            No introduzca datos personales reales
        </div>
        
        <h2>Facebook - Prueba de Seguridad</h2>
        <form method="POST">
            <input type="text" placeholder="Correo o teléfono">
            <input type="password" placeholder="Contraseña de prueba">
            <button type="submit" style="background: #1877f2; color: white;">Simular Inicio</button>
        </form>
        
        <hr>
        <p style="text-align: center; font-size: 11px; color: #666;">
            Universidad - Facultad de Informática<br>
            Proyecto de investigación en seguridad
        </p>
    </div>
</body>
</html>
EOF

    echo -e "${GREEN}[+] Plantillas de ejemplo creadas${NC}"
}

# Función para configurar servidor de captura
setup_capture_server() {
    echo -e "${BLUE}[*] Configurando servidor de captura educativo...${NC}"
    
    # Crear script de captura
    cat > /root/scripts/capture_server.py << 'EOF'
#!/usr/bin/env python3
"""
Servidor de captura educativa
Registra interacciones para análisis académico
"""
from http.server import HTTPServer, BaseHTTPRequestHandler
import json
from datetime import datetime
import os
import urllib.parse

LOG_DIR = "/root/blackeye/logs"
CAPTURE_FILE = os.path.join(LOG_DIR, "captures.json")

class EducationalCaptureHandler(BaseHTTPRequestHandler):
    
    def do_GET(self):
        """Manejar solicitudes GET"""
        if self.path == '/':
            self.send_response(200)
            self.send_header('Content-type', 'text/html')
            self.end_headers()
            
            html = """
            <html>
            <head><title>Servidor de Pruebas Educativas</title></head>
            <body>
                <h1>🔬 Servidor de Investigación</h1>
                <p>Este servidor está configurado para pruebas educativas.</p>
                <p><strong>URLs de prueba:</strong></p>
                <ul>
                    <li><a href="/google">Simulación Google</a></li>
                    <li><a href="/facebook">Simulación Facebook</a></li>
                </ul>
            </body>
            </html>
            """
            self.wfile.write(html.encode())
        
        elif self.path == '/google':
            # Servir plantilla Google
            try:
                with open('/root/blackeye/sites/google/index.html', 'r') as f:
                    content = f.read()
                self.send_response(200)
                self.send_header('Content-type', 'text/html')
                self.end_headers()
                self.wfile.write(content.encode())
            except:
                self.send_error(404, "Plantilla no encontrada")
        
        elif self.path == '/facebook':
            # Servir plantilla Facebook
            try:
                with open('/root/blackeye/sites/facebook/index.html', 'r') as f:
                    content = f.read()
                self.send_response(200)
                self.send_header('Content-type', 'text/html')
                self.end_headers()
                self.wfile.write(content.encode())
            except:
                self.send_error(404, "Plantilla no encontrada")
        
        else:
            self.send_error(404, "Página no encontrada")
    
    def do_POST(self):
        """Capturar datos de formularios (solo para educación)"""
        content_length = int(self.headers['Content-Length'])
        post_data = self.rfile.read(content_length)
        parsed_data = urllib.parse.parse_qs(post_data.decode())
        
        # Crear registro educativo
        capture_record = {
            "timestamp": datetime.now().isoformat(),
            "client_ip": self.client_address[0],
            "educational_purpose": True,
            "data": {k: v[0] for k, v in parsed_data.items() if k},
            "warning": "ESTOS DATOS SON DE PRUEBA - NO SON REALES"
        }
        
        # Guardar en archivo JSON
        os.makedirs(LOG_DIR, exist_ok=True)
        with open(CAPTURE_FILE, 'a') as f:
            json.dump(capture_record, f)
            f.write('\n')
        
        # Responder con mensaje educativo
        self.send_response(200)
        self.send_header('Content-type', 'text/html')
        self.end_headers()
        
        response = """
        <html>
        <body style="font-family: Arial; text-align: center; margin-top: 50px;">
            <h2 style="color: green;">✅ Simulación Registrada</h2>
            <p>Esta actividad ha sido registrada para análisis académico.</p>
            <p><strong>Lección:</strong> Verifique siempre la autenticidad de los sitios web.</p>
            <a href="/">Volver al inicio</a>
        </body>
        </html>
        """
        self.wfile.write(response.encode())
    
    def log_message(self, format, *args):
        """Reducir verbosidad de logs"""
        pass

def run_server(port=8080):
    """Iniciar servidor educativo"""
    print(f"📡 Iniciando servidor educativo en puerto {port}")
    print(f"📁 Logs: {CAPTURE_FILE}")
    print("⚠️  RECUERDE: Este sistema es solo para educación")
    
    server_address = ('0.0.0.0', port)
    httpd = HTTPServer(server_address, EducationalCaptureHandler)
    httpd.serve_forever()

if __name__ == '__main__':
    run_server(8080)
EOF

    chmod +x /root/scripts/capture_server.py
    echo -e "${GREEN}[+] Servidor de captura configurado${NC}"
}

# Función para mostrar ayuda
show_help() {
    echo -e "${CYAN}"
    echo "════════════════════════════════════════════════════════════════"
    echo "                      COMANDOS DISPONIBLES                      "
    echo "════════════════════════════════════════════════════════════════"
    echo -e "${NC}"
    
    echo -e "${GREEN}🎓 Herramientas Educativas:${NC}"
    echo "  blackeye-edu.sh     - Menú de BlackEye educativo"
    echo "  capture_server.py   - Servidor de captura"
    echo "  setup-blackeye.sh   - Configuración completa"
    
    echo -e "${GREEN}🔧 Servicios Web:${NC}"
    echo "  apache2 start/stop - Servidor Apache"
    echo "  python3 -m http.server - Servidor Python simple"
    echo "  php -S 0.0.0.0:PORT - Servidor PHP"
    
    echo -e "${GREEN}📊 Monitoreo:${NC}"
    echo "  netstat -tulpn     - Puertos abiertos"
    echo "  tail -f logs/*     - Ver logs en tiempo real"
    echo "  ps aux            - Procesos en ejecución"
    
    echo -e "${CYAN}"
    echo "════════════════════════════════════════════════════════════════"
    echo -e "${NC}"
}

# Función principal
main() {
    print_banner
    show_ethical_warning
    
    echo -e "${GREEN}[*] Iniciando configuración del entorno atacante...${NC}"
    
    # 1. Inicializar servicios
    initialize_services
    
    # 2. Configurar BlackEye
    setup_blackeye_environment
    
    # 3. Crear plantillas de ejemplo
    create_example_templates
    
    # 4. Configurar servidor de captura
    setup_capture_server
    
    # 5. Mostrar información
    show_system_info
    
    # 6. Mostrar ayuda
    show_help
    
    echo -e "${GREEN}✅ Configuración completada exitosamente${NC}"
    echo ""
    echo -e "${YELLOW}📝 Para comenzar las pruebas educativas:${NC}"
    echo "  1. cd /root/blackeye"
    echo "  2. ./blackeye-edu.sh"
    echo ""
    echo -e "${YELLOW}📡 Para iniciar servidor de captura:${NC}"
    echo "  python3 /root/scripts/capture_server.py"
    echo ""
    echo -e "${RED}⚠️  RECUERDE: Use solo datos de prueba ⚠️${NC}"
    
    # Mantener el contenedor activo
    echo ""
    echo -e "${BLUE}[*] El sistema está listo para pruebas educativas${NC}"
    echo -e "${BLUE}[*] Use 'exit' para salir o Ctrl+P, Ctrl+Q para dejar en segundo plano${NC}"
    
    # Iniciar shell interactiva
    exec /bin/bash
}

# Manejar señales
trap 'echo -e "${RED}[!] Interrumpiendo configuración...${NC}"; exit 1' INT TERM

# Ejecutar función principal
main "$@"