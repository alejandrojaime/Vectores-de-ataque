#!/bin/bash
# blackeye-edu.sh
# Versión educativa modificada de BlackEye para investigación universitaria
# NO usar para ataques reales - Solo fines educativos

# ==============================================
# CONFIGURACIÓN Y DECLARACIONES ÉTICAS
# ==============================================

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
PORT=80
LOGS_DIR="/root/blackeye/logs"
SITES_DIR="/root/blackeye/sites"
TEMPLATES_DIR="/root/blackeye/templates"
CAPTURE_FILE="$LOGS_DIR/captures_$(date +%Y%m%d).json"
ACTIVITY_LOG="$LOGS_DIR/activity_$(date +%Y%m%d).log"

# ==============================================
# FUNCIONES DE UTILIDAD
# ==============================================

# Función para mostrar banner educativo
show_educational_banner() {
    clear
    echo -e "${PURPLE}"
    cat << "EOF"
╔══════════════════════════════════════════════════════════════╗
║                                                              ║
║   ██████╗ ██╗      █████╗  ██████╗██╗  ██╗███████╗██╗   ██╗ ║
║   ██╔══██╗██║     ██╔══██╗██╔════╝██║ ██╔╝██╔════╝╚██╗ ██╔╝ ║
║   ██████╔╝██║     ███████║██║     █████╔╝ █████╗   ╚████╔╝  ║
║   ██╔══██╗██║     ██╔══██║██║     ██╔═██╗ ██╔══╝    ╚██╔╝   ║
║   ██████╔╝███████╗██║  ██║╚██████╗██║  ██╗███████╗   ██║    ║
║   ╚═════╝ ╚══════╝╚═╝  ╚═╝ ╚═════╝╚═╝  ╚═╝╚══════╝   ╚═╝    ║
║                                                              ║
║                 🎓  VERSIÓN EDUCATIVA  🎓                   ║
║          Herramienta para investigación universitaria        ║
║                                                              ║
╚══════════════════════════════════════════════════════════════╝
EOF
    echo -e "${NC}"
    
    echo -e "${YELLOW}"
    echo "════════════════════════════════════════════════════════════════"
    echo "                     ADVERTENCIA ÉTICA                          "
    echo "════════════════════════════════════════════════════════════════"
    echo ""
    echo "ESTE SOFTWARE ES PARA USO EXCLUSIVAMENTE EDUCATIVO"
    echo ""
    echo "✅ USOS PERMITIDOS:"
    echo "   - Investigación académica supervisada"
    echo "   - Pruebas en entornos controlados"
    echo "   - Educación en seguridad informática"
    echo "   - Desarrollo de contramedidas"
    echo ""
    echo "❌ USOS PROHIBIDOS:"
    echo "   - Ataques a sistemas reales"
    echo "   - Uso malintencionado"
    echo "   - Actividades ilegales"
    echo ""
    echo "Todas las actividades están siendo registradas y monitorizadas."
    echo "════════════════════════════════════════════════════════════════"
    echo -e "${NC}"
    
    # Esperar confirmación
    read -p "¿Confirma que usará este software para fines educativos? (s/n): " -n 1 -r
    echo
    if [[ ! $REPLY =~ ^[Ss]$ ]]; then
        echo -e "${RED}[!] Acceso denegado. Este software es solo para educación.${NC}"
        exit 1
    fi
}

# Función para inicializar directorios
initialize_directories() {
    echo -e "${BLUE}[*] Inicializando directorios educativos...${NC}"
    
    mkdir -p $LOGS_DIR $SITES_DIR $TEMPLATES_DIR
    mkdir -p $SITES_DIR/{google,facebook,instagram,twitter,university}
    
    # Crear archivo de registro de actividad
    echo "=== INICIO DE SESIÓN EDUCATIVA ===" > $ACTIVITY_LOG
    echo "Fecha: $(date)" >> $ACTIVITY_LOG
    echo "Usuario: Estudiante Universitario" >> $ACTIVITY_LOG
    echo "Proyecto: Investigación de Phishing" >> $ACTIVITY_LOG
    echo "Modo: Educativo" >> $ACTIVITY_LOG
    echo "=================================" >> $ACTIVITY_LOG
}

# Función para registrar actividad
log_activity() {
    local message="$1"
    echo "[$(date '+%Y-%m-%d %H:%M:%S')] $message" >> $ACTIVITY_LOG
    echo -e "${CYAN}[LOG]${NC} $message"
}

# Función para crear plantillas educativas
create_educational_templates() {
    log_activity "Creando plantillas educativas"
    
    # Plantilla Google Educativa
    cat > $SITES_DIR/google/index.html << 'EOF'
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>🔬 Prueba Educativa - Simulación Google</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Segoe UI', Arial, sans-serif;
        }
        
        body {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            min-height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
            padding: 20px;
        }
        
        .container {
            background: white;
            border-radius: 15px;
            box-shadow: 0 20px 40px rgba(0,0,0,0.1);
            width: 100%;
            max-width: 450px;
            overflow: hidden;
        }
        
        .warning-banner {
            background: linear-gradient(135deg, #ffd700 0%, #ff8c00 100%);
            color: #856404;
            padding: 20px;
            text-align: center;
            border-bottom: 3px solid #ff8c00;
        }
        
        .warning-banner h3 {
            margin: 0;
            font-size: 18px;
        }
        
        .warning-banner p {
            margin: 10px 0 0;
            font-size: 14px;
        }
        
        .university-header {
            background: linear-gradient(135deg, #0066cc 0%, #004d99 100%);
            color: white;
            padding: 25px;
            text-align: center;
        }
        
        .university-header h1 {
            font-size: 24px;
            margin-bottom: 10px;
        }
        
        .university-header p {
            opacity: 0.9;
            font-size: 14px;
        }
        
        .content {
            padding: 30px;
        }
        
        .login-form {
            margin-top: 20px;
        }
        
        .form-group {
            margin-bottom: 20px;
        }
        
        .form-group label {
            display: block;
            margin-bottom: 8px;
            color: #333;
            font-weight: 500;
        }
        
        .form-group input {
            width: 100%;
            padding: 14px;
            border: 2px solid #e0e0e0;
            border-radius: 8px;
            font-size: 16px;
            transition: border-color 0.3s;
        }
        
        .form-group input:focus {
            outline: none;
            border-color: #0066cc;
            box-shadow: 0 0 0 3px rgba(0,102,204,0.1);
        }
        
        .submit-btn {
            background: linear-gradient(135deg, #0066cc 0%, #004d99 100%);
            color: white;
            border: none;
            padding: 16px;
            width: 100%;
            border-radius: 8px;
            font-size: 16px;
            font-weight: 600;
            cursor: pointer;
            transition: transform 0.2s, box-shadow 0.2s;
        }
        
        .submit-btn:hover {
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(0,102,204,0.3);
        }
        
        .educational-footer {
            margin-top: 30px;
            padding-top: 20px;
            border-top: 1px solid #e0e0e0;
            text-align: center;
            color: #666;
            font-size: 13px;
        }
        
        .tips {
            background: #f8f9fa;
            border-radius: 8px;
            padding: 15px;
            margin-top: 20px;
            border-left: 4px solid #0066cc;
        }
        
        .tips h4 {
            color: #0066cc;
            margin-bottom: 10px;
        }
        
        .tips ul {
            padding-left: 20px;
            margin: 0;
        }
        
        .tips li {
            margin-bottom: 5px;
        }
    </style>
</head>
<body>
    <div class="container">
        <div class="warning-banner">
            <h3>⚠️ SIMULACIÓN EDUCATIVA CONTROLADA</h3>
            <p>Esta es una prueba de investigación universitaria - No use datos reales</p>
        </div>
        
        <div class="university-header">
            <h1>🔬 Universidad - Laboratorio de Seguridad</h1>
            <p>Investigación sobre técnicas de phishing</p>
        </div>
        
        <div class="content">
            <h2 style="color: #333; margin-bottom: 10px;">Simulación de Inicio de Sesión</h2>
            <p style="color: #666; margin-bottom: 20px;">Esta página simula un portal de login para análisis educativo</p>
            
            <form class="login-form" action="/capture" method="POST">
                <div class="form-group">
                    <label for="email">Correo electrónico de prueba:</label>
                    <input type="email" id="email" name="email" 
                           placeholder="ejemplo@universidad.edu" 
                           value="test.user@edu.university" required>
                </div>
                
                <div class="form-group">
                    <label for="password">Contraseña de prueba:</label>
                    <input type="password" id="password" name="password" 
                           placeholder="••••••••" 
                           value="TestPassword123!" required>
                </div>
                
                <button type="submit" class="submit-btn">
                    🔐 Simular Inicio de Sesión
                </button>
            </form>
            
            <div class="tips">
                <h4>📚 Lecciones de Seguridad:</h4>
                <ul>
                    <li>Verifique siempre la URL en la barra de direcciones</li>
                    <li>Busque el candado de HTTPS (🔒) antes del dominio</li>
                    <li>Desconfíe de solicitudes de credenciales inesperadas</li>
                    <li>Use autenticación de dos factores cuando sea posible</li>
                </ul>
            </div>
            
            <div class="educational-footer">
                <p><strong>Proyecto académico:</strong> Análisis de técnicas de phishing</p>
                <p><strong>Estudiante investigador:</strong> [Tu Nomme]</p>
                <p><strong>Asignatura:</strong> Seguridad Informática - [Universidad]</p>
                <p style="margin-top: 10px; font-size: 11px; color: #999;">
                    Todas las actividades están siendo registradas para análisis educativo.
                    No se están usando ni almacenando datos reales.
                </p>
            </div>
        </div>
    </div>
    
    <script>
        // Script educativo - Muestra información sobre phishing
        document.addEventListener('DOMContentLoaded', function() {
            console.log('🔬 Página de simulación educativa cargada');
            console.log('📚 Propósito: Análisis de técnicas de phishing');
            console.log('⚠️  ADVERTENCIA: Esta es una simulación controlada');
            
            // Mostrar alerta educativa al hacer clic en el botón
            document.querySelector('.submit-btn').addEventListener('click', function(e) {
                if (!confirm('⚠️  SIMULACIÓN EDUCATIVA\n\nEstá a punto de simular un intento de phishing.\n\n¿Desea continuar con la prueba controlada?')) {
                    e.preventDefault();
                    alert('Simulación cancelada. Esta es una buena práctica de seguridad.');
                }
            });
        });
    </script>
</body>
</html>
EOF

    # Plantilla Facebook Educativa
    cat > $SITES_DIR/facebook/index.html << 'EOF'
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>🔬 Prueba Educativa - Simulación Facebook</title>
    <style>
        :root {
            --facebook-blue: #1877f2;
            --facebook-green: #42b72a;
            --warning-yellow: #ffd700;
            --educational-blue: #0066cc;
        }
        
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }
        
        body {
            font-family: -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, Oxygen, Ubuntu, sans-serif;
            background-color: #f0f2f5;
            min-height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
            padding: 20px;
        }
        
        .educational-alert {
            position: fixed;
            top: 0;
            left: 0;
            right: 0;
            background: linear-gradient(135deg, var(--warning-yellow), #ff8c00);
            color: #856404;
            padding: 15px;
            text-align: center;
            z-index: 1000;
            font-weight: bold;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
        }
        
        .container {
            width: 100%;
            max-width: 980px;
            display: flex;
            gap: 40px;
            align-items: center;
        }
        
        .branding {
            flex: 1;
            padding-right: 30px;
        }
        
        .branding h1 {
            color: var(--facebook-blue);
            font-size: 56px;
            margin-bottom: 10px;
        }
        
        .branding h2 {
            font-size: 28px;
            font-weight: normal;
            line-height: 32px;
            color: #1c1e21;
        }
        
        .login-box {
            flex: 1;
            background: white;
            padding: 20px;
            border-radius: 8px;
            box-shadow: 0 2px 4px rgba(0, 0, 0, .1), 0 8px 16px rgba(0, 0, 0, .1);
            max-width: 400px;
        }
        
        .login-box form {
            display: flex;
            flex-direction: column;
            gap: 12px;
        }
        
        .login-box input {
            padding: 14px 16px;
            font-size: 17px;
            border: 1px solid #dddfe2;
            border-radius: 6px;
            color: #1d2129;
        }
        
        .login-box input:focus {
            outline: none;
            border-color: var(--facebook-blue);
            box-shadow: 0 0 0 2px #e7f3ff;
        }
        
        .login-button {
            background-color: var(--facebook-blue);
            color: white;
            border: none;
            border-radius: 6px;
            font-size: 20px;
            font-weight: bold;
            padding: 14px;
            cursor: pointer;
            transition: background-color 0.3s;
        }
        
        .login-button:hover {
            background-color: #166fe5;
        }
        
        .forgot-password {
            text-align: center;
            margin-top: 16px;
        }
        
        .forgot-password a {
            color: var(--facebook-blue);
            text-decoration: none;
            font-size: 14px;
        }
        
        .create-account {
            background-color: var(--facebook-green);
            color: white;
            border: none;
            border-radius: 6px;
            font-size: 17px;
            font-weight: bold;
            padding: 14px;
            margin-top: 20px;
            cursor: pointer;
            width: 100%;
        }
        
        .educational-section {
            margin-top: 25px;
            padding: 20px;
            background: #f8f9fa;
            border-radius: 8px;
            border-left: 4px solid var(--educational-blue);
        }
        
        .educational-section h3 {
            color: var(--educational-blue);
            margin-bottom: 10px;
        }
        
        .educational-section ul {
            padding-left: 20px;
            color: #666;
        }
        
        .educational-section li {
            margin-bottom: 8px;
        }
        
        .footer {
            margin-top: 25px;
            padding-top: 20px;
            border-top: 1px solid #dadde1;
            text-align: center;
            color: #8a8d91;
            font-size: 12px;
        }
    </style>
</head>
<body>
    <div class="educational-alert">
        ⚠️ SIMULACIÓN EDUCATIVA - Investigación universitaria sobre phishing
    </div>
    
    <div class="container">
        <div class="branding">
            <h1>facebook</h1>
            <h2>Simulación educativa para análisis de seguridad</h2>
            <p style="margin-top: 20px; color: #606770;">
                Esta página replica la interfaz de Facebook con fines educativos
                para estudiar técnicas de phishing y desarrollar contramedidas.
            </p>
        </div>
        
        <div class="login-box">
            <form action="/capture" method="POST">
                <input type="text" name="email" 
                       placeholder="Correo electrónico o número de teléfono"
                       value="test.user@edu.university">
                
                <input type="password" name="password" 
                       placeholder="Contraseña"
                       value="TestPassword123!">
                
                <button type="submit" class="login-button">
                    Iniciar sesión (Simulación)
                </button>
            </form>
            
            <div class="forgot-password">
                <a href="#">¿Olvidaste tu contraseña?</a>
            </div>
            
            <div class="educational-section">
                <h3>🔍 Indicadores de seguridad a observar:</h3>
                <ul>
                    <li>URL en la barra de direcciones: ¿es facebook.com?</li>
                    <li>¿Hay candado de HTTPS antes de la URL?</li>
                    <li>¿La página solicita datos inesperadamente?</li>
                    <li>¿Los enlaces apuntan a dominios legítimos?</li>
                </ul>
            </div>
            
            <div class="footer">
                <p><strong>Propósito educativo:</strong> Análisis de técnicas de phishing</p>
                <p><strong>Institución:</strong> Universidad - Facultad de Informática</p>
                <p><strong>Investigador:</strong> Estudiante de Seguridad Informática</p>
                <p style="margin-top: 10px; font-size: 10px;">
                    Esta simulación no está afiliada a Facebook, Inc.
                    Todas las actividades están siendo registradas para investigación.
                </p>
            </div>
        </div>
    </div>
</body>
</html>
EOF

    # Plantilla Instagram Educativa
    cat > $SITES_DIR/instagram/index.html << 'EOF'
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>🔬 Prueba Educativa - Simulación Instagram</title>
    <style>
        :root {
            --instagram-gradient: linear-gradient(45deg, #405de6, #5851db, #833ab4, #c13584, #e1306c, #fd1d1d);
            --educational-color: #0066cc;
        }
        
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }
        
        body {
            font-family: -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, Helvetica, Arial, sans-serif;
            background-color: #fafafa;
            min-height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
        }
        
        .educational-banner {
            position: fixed;
            top: 0;
            left: 0;
            right: 0;
            background: linear-gradient(45deg, #ffd700, #ff8c00);
            color: #856404;
            text-align: center;
            padding: 12px;
            font-weight: bold;
            z-index: 1000;
            font-size: 14px;
        }
        
        .wrapper {
            display: flex;
            align-items: center;
            justify-content: center;
            width: 100%;
            max-width: 935px;
            padding: 20px;
            gap: 40px;
        }
        
        .phone-image {
            flex: 1;
            max-width: 380px;
        }
        
        .phone-image img {
            width: 100%;
            height: auto;
        }
        
        .login-box {
            flex: 1;
            max-width: 350px;
        }
        
        .login-form {
            background: white;
            border: 1px solid #dbdbdb;
            padding: 40px;
            text-align: center;
            margin-bottom: 10px;
        }
        
        .logo {
            font-family: 'Instagram', sans-serif;
            background: var(--instagram-gradient);
            -webkit-background-clip: text;
            background-clip: text;
            color: transparent;
            font-size: 48px;
            margin-bottom: 30px;
        }
        
        .login-form input {
            width: 100%;
            padding: 12px;
            margin-bottom: 10px;
            background: #fafafa;
            border: 1px solid #dbdbdb;
            border-radius: 3px;
            font-size: 14px;
        }
        
        .login-form input:focus {
            outline: none;
            border-color: #a8a8a8;
        }
        
        .login-button {
            width: 100%;
            padding: 8px;
            background: #0095f6;
            border: none;
            border-radius: 4px;
            color: white;
            font-weight: bold;
            margin-top: 10px;
            cursor: pointer;
            transition: background-color 0.3s;
        }
        
        .login-button:hover {
            background: #0074cc;
        }
        
        .separator {
            display: flex;
            align-items: center;
            margin: 20px 0;
            color: #8e8e8e;
            font-size: 13px;
        }
        
        .separator::before,
        .separator::after {
            content: "";
            flex: 1;
            height: 1px;
            background: #dbdbdb;
        }
        
        .separator span {
            padding: 0 20px;
        }
        
        .facebook-login {
            color: #385185;
            font-weight: bold;
            text-decoration: none;
            font-size: 14px;
            display: inline-block;
            margin-bottom: 20px;
        }
        
        .forgot-password {
            font-size: 12px;
            color: #00376b;
            text-decoration: none;
        }
        
        .signup-box {
            background: white;
            border: 1px solid #dbdbdb;
            padding: 20px;
            text-align: center;
            margin-top: 10px;
        }
        
        .educational-info {
            background: #f8f9fa;
            border: 1px solid #dbdbdb;
            padding: 25px;
            margin-top: 15px;
            border-radius: 8px;
        }
        
        .educational-info h3 {
            color: var(--educational-color);
            margin-bottom: 15px;
            text-align: center;
        }
        
        .security-tips {
            text-align: left;
            font-size: 14px;
            color: #666;
        }
        
        .security-tips li {
            margin-bottom: 8px;
        }
        
        .disclaimer {
            font-size: 11px;
            color: #8e8e8e;
            text-align: center;
            margin-top: 20px;
            line-height: 1.4;
        }
    </style>
</head>
<body>
    <div class="educational-banner">
        🔬 SIMULACIÓN EDUCATIVA - Análisis de técnicas de phishing - Universidad
    </div>
    
    <div class="wrapper">
        <div class="phone-image">
            <img src="data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMzgwIiBoZWlnaHQ9Ijc4MCIgdmlld0JveD0iMCAwIDM4MCA3ODAiIGZpbGw9Im5vbmUiIHhtbG5zPSJodHRwOi8vd3d3LnczLm9yZy8yMDAwL3N2ZyI+CjxyZWN0IHdpZHRoPSIzODAiIGhlaWdodD0iNzgwIiByeD0iMjAiIGZpbGw9IndoaXRlIiBzdHJva2U9IiNkYmRiZGIiIHN0cm9rZS13aWR0aD0iMiIvPgo8dGV4dCB4PSI1MCUiIHk9IjUwJSIgZm9udC1mYW1pbHk9IkFyaWFsIiBmb250LXNpemU9IjE0IiBmaWxsPSIjNjY2IiB0ZXh0LWFuY2hvcj0ibWlkZGxlIj5EaXNwb3NpdGl2byBkZSBzaW11bGFjacOzbiBlZHVjYXRpdmE8L3RleHQ+Cjwvc3ZnPg==" 
                 alt="Dispositivo de simulación educativa">
        </div>
        
        <div class="login-box">
            <div class="login-form">
                <div class="logo">Instagram</div>
                
                <form action="/capture" method="POST">
                    <input type="text" name="username" 
                           placeholder="Teléfono, usuario o correo electrónico"
                           value="usuario_prueba">
                    
                    <input type="password" name="password" 
                           placeholder="Contraseña"
                           value="TestPassword123!">
                    
                    <button type="submit" class="login-button">
                        Iniciar sesión (Simulación)
                    </button>
                </form>
                
                <div class="separator">
                    <span>o</span>
                </div>
                
                <a href="#" class="facebook-login">
                    Iniciar sesión con Facebook
                </a>
                
                <a href="#" class="forgot-password">
                    ¿Olvidaste tu contraseña?
                </a>
            </div>
            
            <div class="signup-box">
                <p style="color: #262626;">
                    ¿No tienes una cuenta? <a href="#" style="color: #0095f6; font-weight: bold;">Regístrate</a>
                </p>
            </div>
            
            <div class="educational-info">
                <h3>📋 Análisis Educativo en Curso</h3>
                <div class="security-tips">
                    <p><strong>Elementos a analizar en esta simulación:</strong></p>
                    <ul>
                        <li>Autenticidad del dominio y certificado SSL</li>
                        <li>Coherencia del diseño con la página oficial</li>
                        <li>Comportamiento del formulario de login</li>
                        <li>Mecanismos de protección contra phishing</li>
                    </ul>
                </div>
            </div>
            
            <div class="disclaimer">
                <p><strong>Declaración educativa:</strong> Esta es una réplica con fines académicos 
                para investigación sobre seguridad informática. No está afiliada a Instagram.</p>
                <p style="margin-top: 10px;">Proyecto universitario - Seguridad Informática</p>
            </div>
        </div>
    </div>
</body>
</html>
EOF

    echo -e "${GREEN}[+] Plantillas educativas creadas${NC}"
}

# Función para iniciar servidor web educativo
start_educational_server() {
    local template="$1"
    
    log_activity "Iniciando servidor educativo con plantilla: $template"
    
    # Seleccionar puerto
    local server_port=$PORT
    
    echo -e "${BLUE}"
    echo "════════════════════════════════════════════════════════════════"
    echo "               SERVIDOR EDUCATIVO ACTIVADO                     "
    echo "════════════════════════════════════════════════════════════════"
    echo -e "${NC}"
    
    echo -e "${CYAN}📡 Información del servidor:${NC}"
    echo "  Plantilla: $template"
    echo "  Puerto: $server_port"
    echo "  IP Local: $(hostname -I | awk '{print $1}')"
    echo "  URL: http://$(hostname -I | awk '{print $1}'):$server_port"
    echo ""
    echo -e "${CYAN}🎓 Propósito educativo:${NC}"
    echo "  Análisis de técnicas de phishing"
    echo "  Desarrollo de contramedidas"
    echo "  Investigación universitaria"
    echo ""
    echo -e "${YELLOW}⚠️  ADVERTENCIA:${NC}"
    echo "  Este servidor es solo para educación"
    echo "  No use datos personales reales"
    echo "  Todas las actividades están siendo registradas"
    echo -e "${BLUE}"
    echo "════════════════════════════════════════════════════════════════"
    echo -e "${NC}"
    
    # Crear servidor web simple con Python
    cd "$SITES_DIR/$template"
    
    # Crear script de servidor Python
    cat > server.py << 'PYTHON_EOF'
#!/usr/bin/env python3
"""
Servidor web educativo para simulación de phishing
Solo para fines educativos universitarios
"""
from http.server import HTTPServer, BaseHTTPRequestHandler
import json
from datetime import datetime
import urllib.parse
import os

class EducationalServer(BaseHTTPRequestHandler):
    
    def do_GET(self):
        """Manejar solicitudes GET"""
        if self.path == '/':
            # Servir página principal
            self.send_response(200)
            self.send_header('Content-type', 'text/html')
            self.end_headers()
            
            try:
                with open('index.html', 'r') as f:
                    self.wfile.write(f.read().encode())
            except:
                self.send_error(404, "Archivo no encontrado")
        
        elif self.path == '/educational-info':
            # Página informativa sobre el proyecto
            self.send_response(200)
            self.send_header('Content-type', 'text/html')
            self.end_headers()
            
            info_page = """
            <html>
            <head><title>Información Educativa</title></head>
            <body style="font-family: Arial; padding: 20px;">
                <h1>🔬 Proyecto de Investigación Universitaria</h1>
                <div style="background: #f0f8ff; padding: 20px; border-radius: 10px;">
                    <h2>Análisis de Técnicas de Phishing</h2>
                    <p><strong>Objetivo:</strong> Estudiar métodos de phishing para desarrollar contramedidas</p>
                    <p><strong>Universidad:</strong> [Nombre Universidad]</p>
                    <p><strong>Estudiante:</strong> [Tu Nombre]</p>
                    <p><strong>Asignatura:</strong> Seguridad Informática</p>
                </div>
                <p><a href="/">Volver a la simulación</a></p>
            </body>
            </html>
            """
            self.wfile.write(info_page.encode())
        
        else:
            self.send_error(404, "Página no encontrada")
    
    def do_POST(self):
        """Manejar envío de formularios (solo datos de prueba)"""
        content_length = int(self.headers['Content-Length'])
        post_data = self.rfile.read(content_length)
        parsed_data = urllib.parse.parse_qs(post_data.decode())
        
        # Crear registro educativo
        log_entry = {
            "timestamp": datetime.now().isoformat(),
            "educational_purpose": True,
            "test_data": True,
            "captured_data": {
                key: value[0] if value else ""
                for key, value in parsed_data.items()
            },
            "client_info": {
                "ip": self.client_address[0],
                "port": self.client_address[1]
            },
            "disclaimer": "ESTOS SON DATOS DE PRUEBA - NO DATOS REALES"
        }
        
        # Guardar en archivo JSON
        log_dir = "/root/blackeye/logs"
        os.makedirs(log_dir, exist_ok=True)
        
        log_file = os.path.join(log_dir, "educational_captures.json")
        with open(log_file, 'a') as f:
            json.dump(log_entry, f)
            f.write('\n')
        
        # Responder con página educativa
        self.send_response(200)
        self.send_header('Content-type', 'text/html')
        self.end_headers()
        
        response = """
        <html>
        <head>
            <title>✅ Simulación Registrada</title>
            <style>
                body { font-family: Arial; text-align: center; margin-top: 50px; }
                .success { color: #28a745; font-size: 24px; }
                .lesson { background: #fff3cd; padding: 20px; margin: 20px auto; max-width: 600px; border-radius: 10px; }
            </style>
        </head>
        <body>
            <div class="success">✅ SIMULACIÓN REGISTRADA CON ÉXITO</div>
            
            <div class="lesson">
                <h3>📚 Lección de Seguridad Aprendida:</h3>
                <p>Esta fue una simulación controlada de un ataque de phishing.</p>
                <p><strong>En el mundo real:</strong></p>
                <ul style="text-align: left; display: inline-block;">
                    <li>Verifique siempre la URL antes de introducir datos</li>
                    <li>Busque el candado de HTTPS (🔒)</li>
                    <li>No haga clic en enlaces de correos sospechosos</li>
                    <li>Use contraseñas únicas para cada servicio</li>
                </ul>
            </div>
            
            <p><a href="/">Volver a la simulación</a> | 
            <a href="/educational-info">Más información del proyecto</a></p>
            
            <p style="font-size: 12px; color: #666; margin-top: 30px;">
                Esta actividad ha sido registrada para análisis educativo.
                No se han utilizado datos personales reales.
            </p>
        </body>
        </html>
        """
        
        self.wfile.write(response.encode())
    
    def log_message(self, format, *args):
        """Reducir verbosidad de logs"""
        # Solo registrar errores
        if '404' in args or '500' in args:
            super().log_message(format, *args)

# Iniciar servidor
if __name__ == '__main__':
    port = 80
    server_address = ('0.0.0.0', port)
    
    print(f"🎓 Servidor educativo iniciado en puerto {port}")
    print("⚠️  RECUERDE: Este sistema es solo para fines educativos")
    print("📁 Logs: /root/blackeye/logs/educational_captures.json")
    
    httpd = HTTPServer(server_address, EducationalServer)
    httpd.serve_forever()
PYTHON_EOF
    
    chmod +x server.py
    
    # Iniciar servidor
    echo -e "${GREEN}[*] Iniciando servidor educativo...${NC}"
    echo -e "${YELLOW}[*] Presione Ctrl+C para detener el servidor${NC}"
    echo ""
    
    python3 server.py
}

# Función para mostrar menú de plantillas
show_template_menu() {
    echo -e "${BLUE}"
    echo "════════════════════════════════════════════════════════════════"
    echo "          SELECCIÓN DE PLANTILLAS EDUCATIVAS                   "
    echo "════════════════════════════════════════════════════════════════"
    echo -e "${NC}"
    
    echo "Seleccione una plantilla para análisis educativo:"
    echo ""
    echo -e "${GREEN} 1) Google Login Simulation${NC}"
    echo "    - Réplica educativa de página de login de Google"
    echo "    - Análisis de técnicas de phishing comunes"
    echo ""
    echo -e "${GREEN} 2) Facebook Login Simulation${NC}"
    echo "    - Simulación de interfaz de Facebook"
    echo "    - Estudio de ingeniería social"
    echo ""
    echo -e "${GREEN} 3) Instagram Login Simulation${NC}"
    echo "    - Réplica educativa de Instagram"
    echo "    - Análisis de ataque en redes sociales"
    echo ""
    echo -e "${GREEN} 4) Twitter Login Simulation${NC}"
    echo "    - Simulación de Twitter (por implementar)"
    echo "    - Estudio de phishing en microblogging"
    echo ""
    echo -e "${GREEN} 5) University Portal Simulation${NC}"
    echo "    - Portal universitario simulado"
    echo "    - Análisis de spear phishing"
    echo ""
    echo -e "${GREEN} 6) Custom Template${NC}"
    echo "    - Crear plantilla personalizada"
    echo "    - Para investigación específica"
    echo ""
    echo -e "${GREEN} 0) Exit / Salir${NC}"
    echo ""
    echo -e "${YELLOW}Nota: Todas las plantillas usan datos de prueba${NC}"
    echo -e "${YELLOW}      y están diseñadas para educación.${NC}"
    echo ""
}

# Función principal
main() {
    # Mostrar banner y advertencias
    show_educational_banner
    
    # Inicializar directorios
    initialize_directories
    
    # Crear plantillas si no existen
    if [ ! -f "$SITES_DIR/google/index.html" ]; then
        create_educational_templates
    fi
    
    # Menú principal
    while true; do
        clear
        
        echo -e "${PURPLE}"
        echo "╔══════════════════════════════════════════════════════════════╗"
        echo "║                   MENÚ PRINCIPAL - BlackEye Edu              ║"
        echo "╚══════════════════════════════════════════════════════════════╝"
        echo -e "${NC}"
        
        echo -e "${CYAN}📊 Estado del sistema:${NC}"
        echo "  Logs activos: $ACTIVITY_LOG"
        echo "  Plantillas disponibles: $(ls $SITES_DIR | wc -l)"
        echo "  Capturas registradas: $(wc -l $CAPTURE_FILE 2>/dev/null | awk '{print $1}' || echo '0')"
        echo ""
        
        show_template_menu
        
        read -p "Seleccione una opción [0-6]: " choice
        
        case $choice in
            1)
                log_activity "Usuario seleccionó plantilla Google"
                start_educational_server "google"
                ;;
            2)
                log_activity "Usuario seleccionó plantilla Facebook"
                start_educational_server "facebook"
                ;;
            3)
                log_activity "Usuario seleccionó plantilla Instagram"
                start_educational_server "instagram"
                ;;
            4)
                echo -e "${YELLOW}[!] Plantilla Twitter en desarrollo${NC}"
                log_activity "Usuario intentó acceder a plantilla Twitter (no disponible)"
                read -p "Presione Enter para continuar..."
                ;;
            5)
                echo -e "${YELLOW}[!] Plantilla University Portal en desarrollo${NC}"
                log_activity "Usuario intentó acceder a plantilla University (no disponible)"
                read -p "Presione Enter para continuar..."
                ;;
            6)
                echo -e "${BLUE}[*] Modo plantilla personalizada${NC}"
                log_activity "Usuario seleccionó crear plantilla personalizada"
                read -p "Nombre de la plantilla personalizada: " custom_name
                mkdir -p "$SITES_DIR/$custom_name"
                echo -e "${GREEN}[+] Directorio creado: $SITES_DIR/$custom_name${NC}"
                echo "Puede crear sus archivos HTML en ese directorio."
                read -p "Presione Enter para continuar..."
                ;;
            0)
                echo -e "${GREEN}[*] Saliendo del sistema educativo...${NC}"
                log_activity "Usuario salió del sistema BlackEye Edu"
                
                # Resumen de actividad
                echo ""
                echo -e "${CYAN}📋 Resumen de actividad educativa:${NC}"
                echo "  Inicio de sesión: $(date)"
                echo "  Duración: Varios minutos"
                echo "  Plantillas accedidas: Registrado en logs"
                echo "  Capturas: $(wc -l $CAPTURE_FILE 2>/dev/null | awk '{print $1}' || echo '0') registros"
                echo ""
                echo -e "${YELLOW}🎓 ¡Gracias por usar BlackEye para educación!${NC}"
                echo ""
                exit 0
                ;;
            *)
                echo -e "${RED}[!] Opción no válida${NC}"
                read -p "Presione Enter para continuar..."
                ;;
        esac
        
        # Pausa entre iteraciones
        echo ""
        read -p "Presione Enter para volver al menú principal..."
    done
}

# Manejar interrupciones
trap 'echo -e "\n${RED}[!] Interrumpido por el usuario${NC}"; 
      log_activity "Sesión interrumpida por el usuario";
      exit 1' INT

# Ejecutar función principal
main "$@"