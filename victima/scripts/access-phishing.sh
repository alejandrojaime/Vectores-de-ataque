#!/bin/bash
# access-phishing.sh
# Script para acceder manualmente al sitio de phishing desde la víctima

echo "═══════════════════════════════════════════════════════"
echo "  ACCESO MANUAL AL SITIO DE PHISHING (EDUCATIVO)"
echo "═══════════════════════════════════════════════════════"
echo ""

TARGET_IP="172.30.0.10"
TARGET_PORT="80"
TARGET_URL="http://$TARGET_IP:$TARGET_PORT"

echo "🎯 Objetivo: $TARGET_URL"
echo "📡 Servidor: $TARGET_IP:$TARGET_PORT"
echo ""

# Verificar conectividad
echo "[1/3] Verificando conectividad..."
if ping -c 1 $TARGET_IP > /dev/null 2>&1; then
    echo "   ✅ Servidor alcanzable"
else
    echo "   ❌ No se puede alcanzar el servidor"
    echo "   Verifique que el contenedor atacante esté ejecutándose."
    exit 1
fi

echo ""
echo "[2/3] Verificando servicio web..."
if curl -s --connect-timeout 5 "$TARGET_URL" > /dev/null; then
    echo "   ✅ Servicio HTTP activo"
else
    echo "   ❌ Servicio HTTP no responde"
    echo "   Asegúrese de que BlackEye esté ejecutándose en el atacante."
    exit 1
fi

echo ""
echo "[3/3] Mostrando opciones de acceso..."
echo ""
echo "═══════════════════════════════════════════════════════"
echo "  OPCIONES DE ACCESO"
echo "═══════════════════════════════════════════════════════"
echo ""
echo "1️⃣  Navegador de texto interactivo (LYNX)"
echo "    lynx $TARGET_URL"
echo ""
echo "2️⃣  Navegador de texto alternativo (W3M)"
echo "    w3m $TARGET_URL"
echo ""
echo "3️⃣  Navegador de texto (LINKS)"
echo "    links $TARGET_URL"
echo ""
echo "4️⃣  Ver código fuente (CURL)"
echo "    curl $TARGET_URL"
echo ""
echo "5️⃣  Descargar página (WGET)"
echo "    wget $TARGET_URL -O /tmp/phishing_page.html"
echo ""
echo "6️⃣  Simulación automática con Python"
echo "    python3 /opt/scripts/simulate_user.py"
echo ""
echo "═══════════════════════════════════════════════════════"
echo ""

read -p "Seleccione una opción [1-6] o Enter para salir: " choice

case $choice in
    1)
        echo ""
        echo "🌐 Iniciando Lynx..."
        echo "   Navegue con flechas, Enter para seleccionar, 'q' para salir"
        echo ""
        sleep 2
        lynx $TARGET_URL
        ;;
    2)
        echo ""
        echo "🌐 Iniciando W3M..."
        echo "   Navegue con flechas, Enter para seleccionar, 'q' para salir"
        echo ""
        sleep 2
        w3m $TARGET_URL
        ;;
    3)
        echo ""
        echo "🌐 Iniciando Links..."
        echo "   Navegue con flechas, Enter para seleccionar, 'q' para salir"
        echo ""
        sleep 2
        links $TARGET_URL
        ;;
    4)
        echo ""
        echo "📄 Código fuente de la página:"
        echo "───────────────────────────────────────────────────────"
        curl -s $TARGET_URL
        echo ""
        echo "───────────────────────────────────────────────────────"
        ;;
    5)
        echo ""
        echo "💾 Descargando página..."
        wget $TARGET_URL -O /tmp/phishing_page.html
        echo ""
        echo "✅ Página guardada en: /tmp/phishing_page.html"
        echo "   Ver con: cat /tmp/phishing_page.html"
        ;;
    6)
        echo ""
        echo "🤖 Iniciando simulación automática..."
        python3 /opt/scripts/simulate_user.py
        ;;
    *)
        echo "Saliendo..."
        exit 0
        ;;
esac

echo ""
echo "═══════════════════════════════════════════════════════"
echo "  Sesión finalizada"
echo "═══════════════════════════════════════════════════════"
