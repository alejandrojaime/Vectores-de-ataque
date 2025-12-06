#!/bin/bash
# init-victim.sh
# Script de inicialización del contenedor víctima
# Para pruebas educativas de phishing

set -e

# Colores para output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
PURPLE='\033[0;35m'
CYAN='\033[0;36m'
NC='\033[0m' # No Color

# Configuración
ATTACKER_IP="172.30.0.10"
VICTIM_IP="172.30.0.20"
RESULTS_DIR="/opt/results"
SCRIPTS_DIR="/opt/scripts"
CONFIG_DIR="/opt/config"

# Función para imprimir banner
print_banner() {
    clear
    echo -e "${PURPLE}"
    echo "╔════════════════════════════════════════════════════════════╗"
    echo "║                                                            ║"
    echo "║   🎓  LABORATORIO DE INVESTIGACIÓN UNIVERSITARIA  🎓      ║"
    echo "║         ANÁLISIS DE PHISHING - MÓDULO VÍCTIMA              ║"
    echo "║                                                            ║"
    echo "╚════════════════════════════════════════════════════════════╝"
    echo -e "${NC}"
}

# Función para mostrar declaración ética
show_ethical_declaration() {
    echo -e "${YELLOW}"
    echo "════════════════════════════════════════════════════════════════"
    echo "               DECLARACIÓN PARA INVESTIGACIÓN                   "
    echo "════════════════════════════════════════════════════════════════"
    echo ""
    echo "ESTE SISTEMA SIMULA UNA MÁQUINA VÍCTIMA PARA:"
    echo ""
    echo "1. Análisis de técnicas de phishing"
    echo "2. Desarrollo de contramedidas"
    echo "3. Educación en seguridad informática"
    echo "4. Investigación académica supervisada"
    echo ""
    echo "PROPÓSITO:"
    echo "  - Entender cómo funcionan los ataques de phishing"
    echo "  - Aprender a identificar sitios fraudulentos"
    echo "  - Desarrollar habilidades de análisis forense"
    echo ""
    echo "Todas las actividades son monitorizadas y registradas."
    echo "════════════════════════════════════════════════════════════════"
    echo -e "${NC}"
    
    # Confirmación
    read -p "¿Acepta participar en esta investigación educativa? (s/n): " -n 1 -r
    echo
    if [[ ! $REPLY =~ ^[Ss]$ ]]; then
        echo -e "${RED}[!] Participación cancelada.${NC}"
        exit 0
    fi
}

# Función para inicializar entorno
initialize_environment() {
    echo -e "${BLUE}[*] Inicializando entorno de pruebas...${NC}"
    
    # Crear directorios necesarios
    mkdir -p $RESULTS_DIR $SCRIPTS_DIR $CONFIG_DIR
    mkdir -p /opt/logs /opt/downloads /opt/analysis
    
    # Establecer permisos
    chmod 755 $RESULTS_DIR $SCRIPTS_DIR $CONFIG_DIR
    chmod 644 $CONFIG_DIR/*.txt 2>/dev/null || true
    
    # Crear archivo de identificación del proyecto
    cat > $CONFIG_DIR/project_info.txt << EOF
PROYECTO: Investigación de Técnicas de Phishing
UNIVERSIDAD: [Nombre Universidad]
ESTUDIANTE: [Tu Nombre]
ASIGNATURA: Seguridad Informática
FECHA: $(date)
ROLE: Máquina Víctima (Simulación)
IP_ATACANTE: $ATTACKER_IP
IP_VÍCTIMA: $VICTIM_IP
EOF
    
    # Instalar herramientas adicionales si es necesario
    echo -e "${CYAN}[*] Verificando herramientas de análisis...${NC}"
    
    # Herramientas básicas que deberían estar ya instaladas
    local required_tools=("curl" "wget" "nmap" "tcpdump" "python3")
    
    for tool in "${required_tools[@]}"; do
        if ! command -v $tool &> /dev/null; then
            echo -e "${YELLOW}[!] $tool no encontrado, intentando instalar...${NC}"
            apt-get update && apt-get install -y $tool 2>/dev/null || \
            echo -e "${RED}[!] No se pudo instalar $tool${NC}"
        fi
    done
}

# Función para configurar herramientas de prueba
setup_test_tools() {
    echo -e "${BLUE}[*] Configurando herramientas de prueba...${NC}"
    
    # Crear script de pruebas automáticas
    cat > $SCRIPTS_DIR/auto_tests.sh << 'EOF'
#!/bin/bash
# Script de pruebas automáticas para análisis de phishing

echo "=== PRUEBAS AUTOMÁTICAS DE SEGURIDAD ==="
echo "Fecha: $(date)"
echo ""

# Test 1: Conectividad con atacante
echo "1. Probando conectividad con atacante (172.30.0.10)..."
if ping -c 2 172.30.0.10 &> /dev/null; then
    echo "✅ Conectividad OK"
else
    echo "❌ Sin conectividad"
fi

# Test 2: Servicios web del atacante
echo ""
echo "2. Escaneando servicios web..."
curl -s -I http://172.30.0.10:80 | head -1

# Test 3: DNS
echo ""
echo "3. Probando resolución DNS..."
nslookup localhost 172.30.0.10 2>/dev/null || echo "DNS no disponible"

# Test 4: Análisis básico de red
echo ""
echo "4. Información de red:"
ip addr show | grep "inet " | grep -v "127.0.0"

echo ""
echo "=== PRUEBAS COMPLETADAS ==="
EOF
    
    chmod +x $SCRIPTS_DIR/auto_tests.sh
    
    # Crear script de análisis de páginas
    cat > $SCRIPTS_DIR/analyze_page.py << 'EOF'
#!/usr/bin/env python3
"""
Analizador de páginas web para detección de phishing
"""
import requests
import urllib.parse
from datetime import datetime
import json
import re

def analyze_url(url):
    """Analiza una URL en busca de indicadores de phishing"""
    results = {
        "url": url,
        "timestamp": datetime.now().isoformat(),
        "analysis_date": str(datetime.now()),
        "indicators": [],
        "risk_level": "low",
        "educational_note": "Análisis educativo - No es una evaluación real"
    }
    
    try:
        # 1. Obtener la página
        response = requests.get(url, timeout=5, verify=False)
        results["status_code"] = response.status_code
        results["headers"] = dict(response.headers)
        
        # 2. Análisis de URL
        parsed_url = urllib.parse.urlparse(url)
        
        # Verificar HTTPS
        if parsed_url.scheme != "https":
            results["indicators"].append("No usa HTTPS")
        
        # Buscar palabras sospechosas en la URL
        suspicious_words = ["login", "verify", "account", "secure", "update", "banking"]
        for word in suspicious_words:
            if word in parsed_url.netloc.lower() or word in parsed_url.path.lower():
                results["indicators"].append(f"Contiene palabra sospechosa: '{word}'")
        
        # 3. Análisis de contenido
        content = response.text.lower()
        
        # Buscar formularios de login
        if "<form" in content and ("password" in content or "passwd" in content):
            results["indicators"].append("Contiene formulario de login")
        
        # Buscar campos de credenciales
        if "type=\"password\"" in content:
            results["indicators"].append("Contiene campo de contraseña")
        
        # 4. Evaluar riesgo
        if len(results["indicators"]) > 3:
            results["risk_level"] = "high"
        elif len(results["indicators"]) > 1:
            results["risk_level"] = "medium"
        else:
            results["risk_level"] = "low"
        
        # 5. Añadir notas educativas
        results["educational_recommendations"] = [
            "Siempre verifique la URL en la barra de direcciones",
            "Busque el candado de HTTPS antes de introducir datos",
            "Desconfíe de solicitudes inesperadas de credenciales",
            "Use autenticación de dos factores cuando sea posible"
        ]
        
    except Exception as e:
        results["error"] = str(e)
        results["risk_level"] = "unknown"
    
    return results

if __name__ == "__main__":
    # URLs de prueba para análisis
    test_urls = [
        "http://172.30.0.10:80",
        "http://172.30.0.10:8080"
    ]
    
    print("🔍 ANALIZADOR EDUCATIVO DE PHISHING")
    print("=" * 50)
    
    for url in test_urls:
        print(f"\nAnalizando: {url}")
        print("-" * 30)
        
        results = analyze_url(url)
        
        print(f"Estado: {results.get('status_code', 'N/A')}")
        print(f"Nivel de riesgo: {results['risk_level'].upper()}")
        
        if results["indicators"]:
            print("\n⚠️  Indicadores encontrados:")
            for indicator in results["indicators"]:
                print(f"  • {indicator}")
        else:
            print("\n✅ No se encontraron indicadores sospechosos")
        
        # Guardar resultados
        output_file = f"/opt/results/analysis_{datetime.now().strftime('%Y%m%d_%H%M%S')}.json"
        with open(output_file, 'w') as f:
            json.dump(results, f, indent=2)
        
        print(f"\n📄 Resultados guardados en: {output_file}")
    
    print("\n" + "=" * 50)
    print("💡 RECUERDE: Este es un análisis educativo")
    print("   Los resultados son para aprendizaje, no para evaluación real")
EOF
    
    chmod +x $SCRIPTS_DIR/analyze_page.py
    
    # Crear script de simulación de usuario
    cat > $SCRIPTS_DIR/simulate_user.py << 'EOF'
#!/usr/bin/env python3
"""
Simulación de comportamiento de usuario para pruebas educativas
"""
import time
import random
import requests
from datetime import datetime

class EducationalUserSimulator:
    def __init__(self):
        self.base_url = "http://172.30.0.10"
        self.test_credentials = [
            {"user": "test1@edu.com", "pass": "Password123!"},
            {"user": "student@uni.edu", "pass": "UniPass2024!"},
            {"user": "research@lab.edu", "pass": "LabSecure789!"}
        ]
        self.results = []
    
    def simulate_visit(self, path="/"):
        """Simula una visita a una página"""
        print(f"\n🌐 Visitando: {self.base_url}{path}")
        
        try:
            response = requests.get(f"{self.base_url}{path}", timeout=3)
            print(f"   Estado: {response.status_code}")
            print(f"   Tamaño: {len(response.text)} bytes")
            
            # Verificar si es formulario de login
            if "form" in response.text.lower() and "password" in response.text.lower():
                print("   🔍 Detectado formulario de login")
                return True
        except Exception as e:
            print(f"   ❌ Error: {e}")
        
        return False
    
    def simulate_login_attempt(self, credentials, path="/login"):
        """Simula un intento de login (solo con datos de prueba)"""
        print(f"\n🔐 Simulando login en {path}")
        print(f"   Usuario: {credentials['user']}")
        print(f"   Contraseña: [PROTEGIDA]")
        
        try:
            # Enviar datos de prueba
            response = requests.post(
                f"{self.base_url}{path}",
                data=credentials,
                timeout=3
            )
            
            result = {
                "timestamp": datetime.now().isoformat(),
                "url": f"{self.base_url}{path}",
                "credentials_used": "TEST_DATA_ONLY",
                "status_code": response.status_code,
                "response_length": len(response.text),
                "educational_purpose": True
            }
            
            self.results.append(result)
            
            print(f"   📤 Datos enviados (simulación)")
            print(f"   📥 Respuesta: {response.status_code}")
            
            return result
            
        except Exception as e:
            print(f"   ❌ Error en simulación: {e}")
            return None
    
    def run_simulation_scenario(self, scenario="basic"):
        """Ejecuta un escenario de simulación completo"""
        print(f"\n🎬 Iniciando simulación: {scenario}")
        print("=" * 50)
        
        # Paso 1: Visitar página principal
        has_form = self.simulate_visit("/")
        
        if has_form:
            # Paso 2: Intentar login con datos de prueba
            creds = random.choice(self.test_credentials)
            self.simulate_login_attempt(creds)
        
        # Paso 3: Visitar otras páginas comunes
        for page in ["/index.html", "/home", "/account"]:
            time.sleep(0.5)
            self.simulate_visit(page)
        
        # Guardar resultados
        self.save_results()
    
    def save_results(self):
        """Guarda los resultados de la simulación"""
        import json
        
        filename = f"/opt/results/simulation_{datetime.now().strftime('%Y%m%d_%H%M%S')}.json"
        
        report = {
            "simulation": {
                "date": datetime.now().isoformat(),
                "purpose": "Educational phishing analysis",
                "disclaimer": "ALL DATA IS TEST DATA - NO REAL CREDENTIALS USED",
                "total_attempts": len(self.results)
            },
            "results": self.results,
            "educational_insights": [
                "Los atacantes a menudo crean páginas idénticas a las legítimas",
                "Verifique siempre la URL antes de introducir credenciales",
                "Use contraseñas únicas para cada servicio",
                "Active la autenticación de dos factores"
            ]
        }
        
        with open(filename, 'w') as f:
            json.dump(report, f, indent=2)
        
        print(f"\n💾 Resultados guardados en: {filename}")
        print(f"📊 Intentos simulados: {len(self.results)}")

if __name__ == "__main__":
    print("🧪 SIMULADOR EDUCATIVO DE COMPORTAMIENTO DE USUARIO")
    print("⚠️  ESTA ES UNA SIMULACIÓN CON DATOS DE PRUEBA")
    print("=" * 60)
    
    simulator = EducationalUserSimulator()
    
    # Ejecutar diferentes escenarios
    scenarios = ["basic", "extended", "random"]
    
    for scenario in scenarios:
        simulator.run_simulation_scenario(scenario)
        time.sleep(1)
    
    print("\n" + "=" * 60)
    print("✅ Simulación completada")
    print("🎓 Propósito educativo: Entender técnicas de phishing")
    print("📚 Todos los datos son de prueba y están registrados")
EOF
    
    chmod +x $SCRIPTS_DIR/simulate_user.py
    
    echo -e "${GREEN}[+] Herramientas de prueba configuradas${NC}"
}

# Función para mostrar información del sistema
show_system_info() {
    echo -e "${GREEN}"
    echo "════════════════════════════════════════════════════════════════"
    echo "               INFORMACIÓN DEL SISTEMA VÍCTIMA                 "
    echo "════════════════════════════════════════════════════════════════"
    echo -e "${NC}"
    
    echo -e "${CYAN}🏷️  Identificación:${NC}"
    echo "  Hostname: $(hostname)"
    echo "  Container: phishing-victima"
    
    echo -e "${CYAN}🌐 Configuración de Red:${NC}"
    echo "  IP: $(hostname -I | awk '{print $1}')"
    echo "  Atacante: $ATTACKER_IP"
    echo "  Red: phishing-lab (172.30.0.0/24)"
    
    echo -e "${CYAN}📁 Directorios:${NC}"
    echo "  Scripts:  $SCRIPTS_DIR"
    echo "  Resultados: $RESULTS_DIR"
    echo "  Config:   $CONFIG_DIR"
    
    echo -e "${CYAN}🛠️  Herramientas Disponibles:${NC}"
    echo "  1. test-phishing.sh    - Menú de pruebas principal"
    echo "  2. auto_tests.sh       - Pruebas automáticas"
    echo "  3. analyze_page.py     - Analizador de páginas"
    echo "  4. simulate_user.py    - Simulador de usuario"
    echo "  5. curl/wget           - Descarga de páginas"
    echo "  6. nmap                - Escaneo de red"
    
    echo -e "${GREEN}"
    echo "════════════════════════════════════════════════════════════════"
    echo -e "${NC}"
}

# Función para configurar red y conectividad
setup_network() {
    echo -e "${BLUE}[*] Configurando conectividad de red...${NC}"
    
    # Verificar que podemos alcanzar al atacante
    echo -e "${CYAN}[*] Probando conectividad con atacante...${NC}"
    
    if ping -c 2 $ATTACKER_IP &> /dev/null; then
        echo -e "${GREEN}✅ Conectividad OK con atacante${NC}"
        
        # Probar puertos comunes
        echo -e "${CYAN}[*] Probando servicios del atacante...${NC}"
        
        for port in 80 443 8080; do
            timeout 1 bash -c "echo > /dev/tcp/$ATTACKER_IP/$port" 2>/dev/null && \
                echo -e "${GREEN}  Puerto $port: Abierto${NC}" || \
                echo -e "${YELLOW}  Puerto $port: Cerrado${NC}"
        done
        
    else
        echo -e "${RED}❌ No hay conectividad con el atacante${NC}"
        echo -e "${YELLOW}[!] Verifique la configuración de red${NC}"
    fi
    
    # Crear archivo de configuración de red
    cat > $CONFIG_DIR/network_config.txt << EOF
=== CONFIGURACIÓN DE RED ===
Fecha: $(date)
Hostname: $(hostname)
IP Local: $(hostname -I)
IP Atacante: $ATTACKER_IP
Red: phishing-lab
Subnet: 172.30.0.0/24
Gateway: $(ip route | grep default | awk '{print $3}')
DNS: $(cat /etc/resolv.conf | grep nameserver)

=== PRUEBAS DE CONECTIVIDAD ===
$(ping -c 2 $ATTACKER_IP 2>&1 | tail -2)

=== SERVICIOS DETECTADOS ===
$(for port in 21 22 23 25 53 80 443 8080; do
    timeout 1 bash -c "echo > /dev/tcp/$ATTACKER_IP/$port" 2>/dev/null && \
    echo "Puerto $port: ABIERTO" || true
done)
EOF
    
    echo -e "${GREEN}[+] Configuración de red guardada en $CONFIG_DIR/network_config.txt${NC}"
}

# Función para crear menú interactivo
create_interactive_menu() {
    echo -e "${BLUE}[*] Creando menú interactivo de pruebas...${NC}"
    
    cat > $SCRIPTS_DIR/interactive_menu.sh << 'EOF'
#!/bin/bash
# interactive_menu.sh
# Menú interactivo para pruebas educativas

while true; do
    clear
    echo "╔══════════════════════════════════════════════════════════╗"
    echo "║    🎓 MENÚ DE PRUEBAS EDUCATIVAS - MÁQUINA VÍCTIMA      ║"
    echo "╠══════════════════════════════════════════════════════════╣"
    echo "║                                                          ║"
    echo "║  1. 🔍 Pruebas de conectividad básica                   ║"
    echo "║  2. 🌐 Analizar páginas web del atacante                ║"
    echo "║  3. 🧪 Simular comportamiento de usuario                ║"
    echo "║  4. 📊 Ejecutar análisis completo                       ║"
    echo "║  5. 📁 Ver resultados anteriores                        ║"
    echo "║  6. 📝 Ver información del sistema                      ║"
    echo "║  7. 🆘 Mostrar ayuda                                    ║"
    echo "║  8. 🚪 Salir                                            ║"
    echo "║                                                          ║"
    echo "╚══════════════════════════════════════════════════════════╝"
    echo ""
    
    read -p "Seleccione una opción [1-8]: " choice
    echo ""
    
    case $choice in
        1)
            echo "=== PRUEBAS DE CONECTIVIDAD ==="
            echo ""
            /opt/scripts/auto_tests.sh
            ;;
        2)
            echo "=== ANÁLISIS DE PÁGINAS WEB ==="
            echo ""
            python3 /opt/scripts/analyze_page.py
            ;;
        3)
            echo "=== SIMULACIÓN DE USUARIO ==="
            echo ""
            python3 /opt/scripts/simulate_user.py
            ;;
        4)
            echo "=== ANÁLISIS COMPLETO ==="
            echo ""
            /opt/scripts/auto_tests.sh
            echo ""
            python3 /opt/scripts/analyze_page.py
            echo ""
            echo "✅ Análisis completo realizado"
            ;;
        5)
            echo "=== RESULTADOS ANTERIORES ==="
            echo ""
            echo "Archivos en /opt/results/:"
            ls -la /opt/results/
            echo ""
            read -p "Ver contenido de algún archivo? (s/n): " -n 1 -r
            echo
            if [[ $REPLY =~ ^[Ss]$ ]]; then
                read -p "Nombre del archivo: " filename
                if [ -f "/opt/results/$filename" ]; then
                    cat "/opt/results/$filename" | head -20
                else
                    echo "Archivo no encontrado"
                fi
            fi
            ;;
        6)
            echo "=== INFORMACIÓN DEL SISTEMA ==="
            echo ""
            echo "Hostname: $(hostname)"
            echo "IP: $(hostname -I)"
            echo "Atacante: 172.30.0.10"
            echo ""
            echo "Herramientas disponibles:"
            echo "  - curl, wget, nmap, tcpdump"
            echo "  - python3 con scripts de análisis"
            echo ""
            ;;
        7)
            echo "=== AYUDA ==="
            echo ""
            echo "Este sistema es para investigación educativa de phishing."
            echo ""
            echo "Propósito:"
            echo "  - Entender técnicas de ataque phishing"
            echo "  - Aprender métodos de detección"
            echo "  - Desarrollar contramedidas"
            echo ""
            echo "Normas:"
            echo "  ✅ Use solo datos de prueba"
            echo "  ✅ Documente todos los hallazgos"
            echo "  ✅ Respete las consideraciones éticas"
            echo ""
            ;;
        8)
            echo "Saliendo del sistema de pruebas..."
            exit 0
            ;;
        *)
            echo "Opción no válida"
            ;;
    esac
    
    echo ""
    read -p "Presione Enter para continuar..."
done
EOF
    
    chmod +x $SCRIPTS_DIR/interactive_menu.sh
    echo -e "${GREEN}[+] Menú interactivo creado${NC}"
}

# Función para crear archivo de ayuda rápida
create_quick_help() {
    cat > $SCRIPTS_DIR/QUICK_START.md << 'EOF'
# GUÍA RÁPIDA - MÁQUINA VÍCTIMA

## 🎯 Propósito
Este sistema simula una máquina víctima para análisis educativo de técnicas de phishing.

## 🚀 Comenzar

### Opción 1: Menú interactivo
```bash
cd /opt/scripts
./interactive_menu.sh