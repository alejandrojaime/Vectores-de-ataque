# 🚀 Instrucciones Rápidas - Laboratorio de Phishing

## ✅ Estado Actual
- ✅ Contenedores construidos y ejecutándose
- ✅ Todos los scripts instalados correctamente
- ✅ Red configurada y funcional

---

## 📋 Comandos Esenciales

### 1️⃣ Iniciar BlackEye en el Atacante

```powershell
# Terminal 1 - Atacante
docker exec -it phishing-atacante bash
cd /root/scripts
./blackeye-edu.sh

# Cuando aparezca el menú:
# - Presiona 's' para aceptar términos éticos
# - Selecciona opción '3' para Instagram
# - Deja esta terminal abierta (servidor ejecutándose)
```

### 2️⃣ Acceder como Víctima

```powershell
# Terminal 2 - Víctima (NUEVA TERMINAL)
docker exec -it phishing-victima bash
cd /opt/scripts
./access-phishing.sh

# Selecciona opción '1' para Lynx
# - Navega con flechas
# - Enter para editar campos
# - Ingresa credenciales de PRUEBA:
#   Usuario: test_user_instagram
#   Password: TestPassword123!
```

### 3️⃣ Ver Credenciales Capturadas

```powershell
# En el contenedor atacante (Terminal 1 - detén el servidor con Ctrl+C primero):
/root/scripts/export-credentials.sh

# Ver el archivo de texto plano:
cat /root/blackeye/logs/credentials_plaintext.txt

# O desde PowerShell (fuera del contenedor):
docker exec phishing-atacante cat /root/blackeye/logs/credentials_plaintext.txt
```

---

## 🔧 Comandos de Gestión

### Detener el Laboratorio
```powershell
docker-compose down
```

### Reiniciar el Laboratorio
```powershell
docker-compose restart
```

### Ver logs de contenedores
```powershell
docker-compose logs atacante
docker-compose logs victima
```

### Copiar evidencias a tu PC
```powershell
# Crear carpeta de evidencias
mkdir evidencias

# Copiar credenciales capturadas
docker cp phishing-atacante:/root/blackeye/logs/credentials_plaintext.txt ./evidencias/

# Copiar todos los logs
docker cp phishing-atacante:/root/blackeye/logs/ ./evidencias/logs_atacante/
```

---

## 📸 Capturas de Pantalla Recomendadas

Para tu trabajo académico, captura:

1. **Banner de BlackEye** ejecutándose con advertencia ética
2. **Menú de selección** de plantillas
3. **Navegador Lynx** mostrando el sitio de Instagram clonado
4. **Formulario de login** con credenciales ingresadas
5. **Archivo credentials_plaintext.txt** con las credenciales capturadas
6. **Salida del script** export-credentials.sh
7. **Docker PS** mostrando contenedores activos

---

## ⚠️ Solución de Problemas

### El servidor web no responde
```bash
# Verificar que BlackEye esté ejecutándose
docker exec phishing-atacante ps aux | grep python

# Verificar puertos abiertos
docker exec phishing-atacante netstat -tuln | grep :80
```

### No se capturan credenciales
```bash
# Verificar permisos del directorio de logs
docker exec phishing-atacante ls -la /root/blackeye/logs/

# Crear manualmente si no existe
docker exec phishing-atacante mkdir -p /root/blackeye/logs
docker exec phishing-atacante chmod 777 /root/blackeye/logs
```

### Reiniciar todo desde cero
```powershell
docker-compose down
docker-compose up -d
```

---

## 📚 Documentación Completa

Lee el archivo `readme.md` para:
- Explicación detallada del vector de ataque
- Teoría sobre phishing y social engineering
- Análisis de contramedidas
- Referencias académicas
- Consideraciones legales y éticas

---

## ✅ Checklist para el Trabajo

- [ ] Ejecutar el ataque completo (BlackEye → Víctima → Captura)
- [ ] Capturar pantallas de cada paso
- [ ] Exportar credenciales a texto plano
- [ ] Copiar evidencias a carpeta local
- [ ] Documentar el proceso en el informe
- [ ] Explicar el vector de ataque teóricamente
- [ ] Proponer contramedidas
- [ ] Incluir referencias académicas
- [ ] Revisar consideraciones éticas

---

**🎓 Proyecto Educativo - UNIR - Fundamentos de Seguridad**

_Solo para fines académicos. Uso responsable y ético._
