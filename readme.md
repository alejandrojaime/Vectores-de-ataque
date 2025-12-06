# 🔬 Laboratorio de Phishing Educativo - Instagram

## 📋 Descripción del Proyecto

Este proyecto es un **laboratorio controlado de phishing** desarrollado con fines **exclusivamente educativos** para el curso de **Fundamentos de Seguridad** en Ciberseguridad.

### 🎯 Objetivos Académicos

1. **Comprender** las técnicas de phishing y social engineering
2. **Analizar** cómo funcionan los ataques de clonación de sitios web
3. **Identificar** vectores de ataque y métodos de captura de credenciales
4. **Desarrollar** contramedidas y conciencia de seguridad
5. **Documentar** el proceso completo de un ataque controlado

### ⚠️ ADVERTENCIA ÉTICA

```
╔══════════════════════════════════════════════════════════════╗
║                    ⚠️  SOLO USO EDUCATIVO  ⚠️                ║
╠══════════════════════════════════════════════════════════════╣
║                                                              ║
║  Este laboratorio está diseñado ÚNICAMENTE para:             ║
║  ✅ Investigación académica supervisada                      ║
║  ✅ Aprendizaje en entornos controlados                      ║
║  ✅ Desarrollo de contramedidas de seguridad                 ║
║                                                              ║
║  PROHIBIDO usar para:                                        ║
║  ❌ Ataques a sistemas reales                                ║
║  ❌ Captura de credenciales reales                           ║
║  ❌ Cualquier actividad ilegal o no ética                    ║
║                                                              ║
║  El uso indebido puede resultar en consecuencias legales     ║
║                                                              ║
╚══════════════════════════════════════════════════════════════╝
```

---

## 🏗️ Arquitectura del Laboratorio

### Estructura de Contenedores

```
┌─────────────────────────────────────────────────────────────┐
│                   LABORATORIO DE PHISHING                   │
│                    Red: 172.30.0.0/24                       │
└─────────────────────────────────────────────────────────────┘
                               │
                ┌──────────────┴──────────────┐
                │                             │
    ┌───────────▼──────────┐      ┌──────────▼─────────┐
    │   ATACANTE (Kali)    │      │   VÍCTIMA (Ubuntu) │
    │   172.30.0.10        │      │   172.30.0.20      │
    │                      │      │                    │
    │ • BlackEye           │      │ • Navegadores CLI  │
    │ • Apache HTTP        │◄─────┤ • Scripts Python   │
    │ • Captura de datos   │      │ • Herramientas red │
    │ • Logs y reportes    │      │                    │
    └──────────────────────┘      └────────────────────┘
         Puerto 8080:80               Puerto 8081:80
```

### Componentes Técnicos

| Componente | Tecnología | Propósito |
|------------|------------|-----------|
| **Atacante** | Kali Linux | Servidor de phishing con BlackEye |
| **Víctima** | Ubuntu 22.04 | Cliente que accede al sitio falso |
| **Red** | Docker Bridge | Red aislada para pruebas |
| **Servidor Web** | Apache + Python HTTP | Hosting del sitio clonado |
| **Captura** | Python + JSON | Registro de credenciales |
| **Plantilla** | HTML/CSS/JS | Clon de Instagram |

---

## 📦 Estructura de Archivos

```
proyecto/
│
├── docker-compose.yml          # Configuración de contenedores
├── readme.md                   # Esta documentación
│
├── atacante/                   # Contenedor atacante (Kali)
│   ├── Dockerfile
│   ├── config/
│   │   └── blackeye-config.json
│   ├── logs/                   # Credenciales capturadas
│   │   ├── educational_captures.json
│   │   └── credentials_plaintext.txt
│   ├── scripts/
│   │   ├── init-attacker.sh
│   │   ├── setup-blackeye.sh
│   │   ├── blackeye-edu.sh     # ⭐ Script principal
│   │   └── export-credentials.sh
│   └── sites/
│       └── instagram/          # Plantilla Instagram
│
└── victima/                    # Contenedor víctima (Ubuntu)
    ├── Dockerfile
    ├── config/
    ├── results/                # Reportes de pruebas
    └── scripts/
        ├── init-victim.sh
        ├── access-phishing.sh  # ⭐ Acceso manual
        ├── simulate_user.py    # Simulación automática
        ├── analyze_page.py
        ├── auto_tests.sh
        └── test-phishing.sh
```

---

## 🚀 Guía de Uso Paso a Paso

### Prerequisitos

- ✅ Docker Desktop instalado y ejecutándose
- ✅ Docker Compose disponible
- ✅ Al menos 4 GB de RAM libre
- ✅ 10 GB de espacio en disco

### Paso 1: Construir los Contenedores

```powershell
# Navegar al directorio del proyecto
cd "C:\...\Vectores de ataque - Actividad en grupo"

# Construir las imágenes Docker
docker-compose build

# Verificar que se construyeron correctamente
docker images | grep phishing
```

**Tiempo estimado:** 5-10 minutos (primera vez)

### Paso 2: Iniciar el Laboratorio

```powershell
# Levantar todos los contenedores
docker-compose up -d

# Verificar que estén ejecutándose
docker-compose ps
```

**Salida esperada:**
```
NAME                  STATUS    PORTS
phishing-atacante     Up        0.0.0.0:8080->80/tcp
phishing-victima      Up        0.0.0.0:8081->80/tcp
```

### Paso 3: Configurar el Ataque (Contenedor Atacante)

```powershell
# Acceder al contenedor atacante
docker exec -it phishing-atacante bash

# Ejecutar BlackEye
cd /root/blackeye
./blackeye-edu.sh
```

**Interacción con BlackEye:**

1. **Aceptar advertencia ética** → Presionar `s`
2. **Ver menú principal:**
   ```
   ╔══════════════════════════════════════════════════════════════╗
   ║                   MENÚ PRINCIPAL - BlackEye Edu              ║
   ╚══════════════════════════════════════════════════════════════╝
   
   Plantillas disponibles:
   [1] 🔍 Google Login (educativo)
   [2] 📘 Facebook Login (educativo)
   [3] 📸 Instagram Login (educativo)    👈 SELECCIONAR ESTA
   [4] 🐦 Twitter Login (educativo)
   [5] 🎓 University Portal (educativo)
   [6] ✏️  Plantilla personalizada
   [0] 🚪 Salir
   ```

3. **Seleccionar opción `3`** (Instagram)
4. **Esperar confirmación:**
   ```
   [+] Generando plantilla Instagram educativa...
   [+] Servidor web iniciado en puerto 80
   [+] Servidor de captura activo
   [+] URL de phishing: http://172.30.0.10:80
   
   Presione Ctrl+C para detener el servidor
   ```

**✅ El ataque está configurado y listo**

### Paso 4: Simular la Víctima (Acceso Manual)

**Abrir una NUEVA terminal PowerShell** (dejar la anterior activa):

```powershell
# Acceder al contenedor víctima
docker exec -it phishing-victima bash

# Ejecutar script de acceso manual
cd /opt/scripts
./access-phishing.sh
```

**Opciones disponibles:**

```
═══════════════════════════════════════════════════════
  OPCIONES DE ACCESO
═══════════════════════════════════════════════════════

1️⃣  Navegador de texto interactivo (LYNX)    👈 RECOMENDADO
2️⃣  Navegador de texto alternativo (W3M)
3️⃣  Navegador de texto (LINKS)
4️⃣  Ver código fuente (CURL)
5️⃣  Descargar página (WGET)
6️⃣  Simulación automática con Python
```

**Seleccionar opción `1` (Lynx)**

### Paso 5: Ingresar Credenciales de Prueba

Una vez en el navegador Lynx:

1. **Navegar con flechas** hasta el campo "Username"
2. **Presionar Enter** para editar
3. **Ingresar usuario de prueba:** `test_user_instagram`
4. **Tab o flechas** para ir a "Password"
5. **Presionar Enter** para editar
6. **Ingresar contraseña de prueba:** `TestPassword123!`
7. **Tab o flechas** hasta el botón "Log In"
8. **Presionar Enter** para enviar

**⚠️ IMPORTANTE:** Solo usar credenciales ficticias de prueba

### Paso 6: Verificar Captura de Credenciales

**Volver a la terminal del atacante:**

```bash
# Ver capturas en formato JSON
cat /root/blackeye/logs/educational_captures.json

# Exportar a texto plano legible
/root/scripts/export-credentials.sh

# Ver en formato texto plano
cat /root/blackeye/logs/credentials_plaintext.txt
```

**Ejemplo de salida:**

```
═══════════════════════════════════════════════════════════
    CREDENCIALES CAPTURADAS - PROYECTO EDUCATIVO
═══════════════════════════════════════════════════════════

───────────────────────────────────────────────────────────
CAPTURA #1
───────────────────────────────────────────────────────────
📅 Fecha/Hora: 2025-12-06T22:30:15.123456
👤 Usuario:    test_user_instagram
🔑 Contraseña: TestPassword123!
🌐 IP Origen:  172.30.0.20
───────────────────────────────────────────────────────────
```

### Paso 7: Detener el Ataque

**En el contenedor atacante:**
- Presionar `Ctrl+C` para detener el servidor
- Seleccionar `0` para salir de BlackEye

**En el contenedor víctima:**
- Presionar `q` para salir de Lynx

### Paso 8: Copiar Evidencias (Opcional)

```powershell
# Copiar credenciales capturadas a tu máquina
docker cp phishing-atacante:/root/blackeye/logs/credentials_plaintext.txt ./evidencias/

# Copiar logs completos
docker cp phishing-atacante:/root/blackeye/logs/ ./evidencias/logs/

# Ver desde PowerShell sin entrar al contenedor
docker exec phishing-atacante cat /root/blackeye/logs/credentials_plaintext.txt
```

### Paso 9: Detener el Laboratorio

```powershell
# Detener todos los contenedores
docker-compose down

# O detener conservando datos
docker-compose stop
```

---

## 🎓 Explicación del Ataque

### 1. Vector de Ataque: Phishing por Clonación de Sitio Web

**Definición:**  
El phishing es una técnica de ingeniería social donde el atacante crea una réplica convincente de un sitio web legítimo (en este caso Instagram) para engañar a las víctimas y robar sus credenciales.

### 2. Técnicas Utilizadas

#### a) **Clonación de Interfaz (UI Spoofing)**
```
Sitio Real              →    Sitio Falso
─────────────                ─────────────
instagram.com                172.30.0.10
✓ HTTPS válido               ✗ HTTP simple
✓ Certificado legítimo       ✗ Sin certificado
✓ Dominio correcto           ✗ IP directa
```

**Elementos clonados:**
- ✅ Logo de Instagram
- ✅ Colores corporativos (gradiente característico)
- ✅ Formulario de login idéntico
- ✅ Diseño responsive
- ✅ Tipografía similar

**Diferencias detectables:**
- ❌ URL sospechosa (IP en lugar de dominio)
- ❌ Sin certificado SSL/HTTPS
- ❌ Banner educativo arriba (en nuestro caso)

#### b) **Captura de Credenciales**

**Flujo técnico:**

```
1. Usuario accede a http://172.30.0.10
                  │
2. Servidor envía HTML clonado de Instagram
                  │
3. Usuario completa formulario:
   - Username: test_user_instagram
   - Password: TestPassword123!
                  │
4. Al hacer clic en "Log In" → POST request
                  │
5. Python capture server intercepta:
   {
     "username": "test_user_instagram",
     "password": "TestPassword123!",
     "timestamp": "2025-12-06T22:30:15",
     "ip": "172.30.0.20"
   }
                  │
6. Datos se guardan en:
   - JSON: /root/blackeye/logs/educational_captures.json
   - TXT:  /root/blackeye/logs/credentials_plaintext.txt
                  │
7. Atacante lee el archivo → ¡Credenciales capturadas!
```

#### c) **Persistencia de Datos**

Los datos capturados se almacenan en **3 formatos**:

1. **JSON estructurado** (para procesamiento automatizado)
2. **Texto plano** (para lectura humana)
3. **Logs de actividad** (para auditoría)

### 3. Indicadores de Compromiso (IOC)

Si fuera un ataque real, las víctimas podrían detectarlo por:

| Indicador | Detalle | Nivel de Sospecha |
|-----------|---------|-------------------|
| **URL** | IP en vez de dominio | 🔴 MUY ALTO |
| **Protocolo** | HTTP en vez de HTTPS | 🔴 ALTO |
| **Certificado** | Sin certificado SSL | 🔴 ALTO |
| **Redirección** | No redirige tras login | 🟡 MEDIO |
| **Errores** | Texto con errores ortográficos | 🟡 MEDIO |

### 4. Contramedidas y Prevención

#### Para Usuarios:
- ✅ **Verificar siempre el dominio** en la barra de direcciones
- ✅ **Exigir HTTPS** (candado verde)
- ✅ **Validar certificados SSL**
- ✅ **Usar autenticación de dos factores (2FA)**
- ✅ **No hacer clic en enlaces sospechosos**
- ✅ **Usar gestores de contraseñas** (no completan en sitios falsos)

#### Para Organizaciones:
- ✅ **Filtros anti-phishing en email**
- ✅ **Educación y concienciación continua**
- ✅ **Simulacros periódicos**
- ✅ **Monitoreo de dominios similares**
- ✅ **Implementar DMARC, SPF, DKIM**

---

## 📊 Resultados Esperados

### Evidencias a Incluir en el Trabajo

1. **Capturas de pantalla:**
   - Banner de BlackEye ejecutándose
   - Menú de selección de plantillas
   - Sitio de Instagram clonado (navegador)
   - Formulario de login
   - Credenciales capturadas en texto plano
   - Logs del sistema

2. **Archivos de evidencia:**
   - `credentials_plaintext.txt`
   - `educational_captures.json`
   - `activity_YYYYMMDD.log`

3. **Documentación:**
   - Este README completo
   - Descripción del vector de ataque
   - Análisis de riesgos
   - Contramedidas propuestas

---

## 🛠️ Solución de Problemas

### Problema 1: "Package 'netcat' has no installation candidate"

**Solución:** Ya resuelto - usar `netcat-traditional` en Dockerfile

### Problema 2: Los contenedores no se comunican

```powershell
# Verificar red Docker
docker network inspect vectores-de-ataque_phishing-lab

# Verificar IPs asignadas
docker exec phishing-atacante hostname -I
docker exec phishing-victima hostname -I
```

### Problema 3: BlackEye no inicia

```bash
# Verificar permisos
chmod +x /root/blackeye/blackeye-edu.sh
chmod +x /root/scripts/*.sh

# Ejecutar manualmente
cd /root/blackeye
bash -x ./blackeye-edu.sh  # Modo debug
```

### Problema 4: No se capturan credenciales

```bash
# Verificar que el servidor esté escuchando
netstat -tulpn | grep :80

# Ver logs en tiempo real
tail -f /root/blackeye/logs/educational_captures.json

# Verificar permisos de escritura
ls -la /root/blackeye/logs/
```

### Problema 5: La víctima no puede acceder

```bash
# Desde la víctima, verificar conectividad
ping 172.30.0.10
curl -v http://172.30.0.10:80

# Desde el atacante, verificar firewall
iptables -L -n
```

---

## 📚 Referencias Académicas

### Artículos y Papers

1. **"Phishing Attacks: A Recent Comprehensive Study and a New Anatomy"**  
   Khonji, M., Iraqi, Y., & Jones, A. (2013)

2. **"Social Engineering: Understanding and Preventing Modern Threats"**  
   SANS Institute

3. **"The Psychology of Phishing"**  
   Jagatic, T. N., et al. (2007)

### Recursos Educativos

- [OWASP - Phishing](https://owasp.org/www-community/attacks/Phishing)
- [NIST - Phishing Awareness](https://www.nist.gov/itl/applied-cybersecurity/tig/phishing-awareness)
- [INCIBE - Fraudes y phishing](https://www.incibe.es/protege-tu-empresa/blog/phishing-que-y-detectarlo)

### Herramientas Similares

- **SET (Social Engineering Toolkit)** - TrustedSec
- **Gophish** - Open-source phishing framework
- **King Phisher** - Phishing campaign toolkit

---

## 🔒 Consideraciones Legales

### Marco Legal Español

- **Código Penal Español - Artículo 197**: Delitos contra la intimidad
- **Ley Orgánica 3/2018 (LOPDGDD)**: Protección de datos personales
- **Código Penal - Artículo 248**: Estafa informática

### Uso Ético y Legal

Este laboratorio está autorizado para:
- ✅ Investigación académica supervisada
- ✅ Entornos controlados sin víctimas reales
- ✅ Fines educativos en ciberseguridad

**NUNCA usar para:**
- ❌ Ataques a personas o empresas reales
- ❌ Captura de credenciales reales
- ❌ Suplantación de identidad
- ❌ Fraude o estafa

---

## 👥 Autoría y Créditos

**Proyecto académico desarrollado por:**
- Estudiante: [Tu Nombre]
- Universidad: UNIR
- Asignatura: Fundamentos de Seguridad
- Grado: Ciberseguridad
- Fecha: Diciembre 2025

**Herramientas utilizadas:**
- BlackEye (An0nUD4Y) - Modificado para fines educativos
- Docker & Docker Compose
- Kali Linux
- Ubuntu

**Agradecimientos:**
- Profesores de la asignatura
- Comunidad de ciberseguridad educativa
- Proyectos open-source de seguridad

---

## 📞 Soporte

Para dudas o problemas técnicos:

1. Revisar la sección "Solución de Problemas"
2. Verificar logs: `docker-compose logs`
3. Consultar con el profesor de la asignatura

---

## 📄 Licencia

Este proyecto es exclusivamente educativo y no debe ser distribuido o utilizado fuera del contexto académico sin autorización.

**Disclaimer:** Los autores no se responsabilizan del mal uso de estas herramientas. El uso indebido puede resultar en consecuencias legales graves.

---

## ✅ Checklist de Entrega

Antes de entregar el trabajo, verificar:

- [ ] README completo y documentado
- [ ] Capturas de pantalla del ataque funcionando
- [ ] Archivo `credentials_plaintext.txt` con capturas
- [ ] Explicación del vector de ataque
- [ ] Análisis de contramedidas
- [ ] Referencias bibliográficas
- [ ] Código fuente comentado
- [ ] Declaración ética firmada

---

## Estructura del Proyecto