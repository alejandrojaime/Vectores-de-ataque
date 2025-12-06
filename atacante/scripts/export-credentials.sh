#!/bin/bash
# export-credentials.sh
# Exporta credenciales capturadas de JSON a texto plano legible

echo "=============================================="
echo "  EXPORTADOR DE CREDENCIALES EDUCATIVAS"
echo "=============================================="
echo ""

CAPTURE_JSON="/root/blackeye/logs/educational_captures.json"
OUTPUT_TXT="/root/blackeye/logs/credentials_plaintext.txt"

# Verificar si existe el archivo JSON
if [ ! -f "$CAPTURE_JSON" ]; then
    echo "❌ No se encontró archivo de capturas: $CAPTURE_JSON"
    echo "   Primero ejecute el ataque para capturar credenciales."
    exit 1
fi

echo "📄 Exportando credenciales a texto plano..."
echo ""

# Crear encabezado del archivo de texto
cat > "$OUTPUT_TXT" << EOF
═══════════════════════════════════════════════════════════
    CREDENCIALES CAPTURADAS - PROYECTO EDUCATIVO
═══════════════════════════════════════════════════════════
Proyecto: Investigación de Phishing - Universidad
Fecha de exportación: $(date)
Propósito: Análisis académico de vectores de ataque

⚠️  ADVERTENCIA: Estos datos son de prueba educativa
    NO son credenciales reales

═══════════════════════════════════════════════════════════

EOF

# Parsear JSON y convertir a texto legible
echo "Credenciales capturadas:" >> "$OUTPUT_TXT"
echo "" >> "$OUTPUT_TXT"

# Contar capturas
total_captures=$(grep -c "timestamp" "$CAPTURE_JSON" 2>/dev/null || echo "0")

if [ "$total_captures" -eq 0 ]; then
    echo "❌ No hay credenciales capturadas aún."
    echo "" >> "$OUTPUT_TXT"
    echo ">>> No hay capturas registradas <<<" >> "$OUTPUT_TXT"
else
    echo "✅ Se encontraron $total_captures captura(s)"
    echo ""
    
    # Procesar cada línea del JSON
    counter=1
    while IFS= read -r line; do
        # Extraer timestamp
        timestamp=$(echo "$line" | grep -o '"timestamp":"[^"]*"' | cut -d'"' -f4)
        
        # Extraer username/email
        username=$(echo "$line" | grep -o '"username":"[^"]*"' | cut -d'"' -f4)
        [ -z "$username" ] && username=$(echo "$line" | grep -o '"email":"[^"]*"' | cut -d'"' -f4)
        [ -z "$username" ] && username=$(echo "$line" | grep -o '"user":"[^"]*"' | cut -d'"' -f4)
        
        # Extraer password
        password=$(echo "$line" | grep -o '"password":"[^"]*"' | cut -d'"' -f4)
        [ -z "$password" ] && password=$(echo "$line" | grep -o '"pass":"[^"]*"' | cut -d'"' -f4)
        
        # Extraer IP
        ip=$(echo "$line" | grep -o '"ip":"[^"]*"' | cut -d'"' -f4)
        
        # Escribir en formato legible
        if [ -n "$username" ] && [ -n "$password" ]; then
            cat >> "$OUTPUT_TXT" << ENTRY
───────────────────────────────────────────────────────────
CAPTURA #$counter
───────────────────────────────────────────────────────────
📅 Fecha/Hora: $timestamp
👤 Usuario:    $username
🔑 Contraseña: $password
🌐 IP Origen:  $ip
───────────────────────────────────────────────────────────

ENTRY
            ((counter++))
        fi
    done < "$CAPTURE_JSON"
fi

# Resumen final
cat >> "$OUTPUT_TXT" << EOF

═══════════════════════════════════════════════════════════
RESUMEN DE CAPTURAS
═══════════════════════════════════════════════════════════
Total de credenciales capturadas: $((counter - 1))
Archivo JSON original: $CAPTURE_JSON
Archivo TXT exportado: $OUTPUT_TXT
Fecha de exportación: $(date)
═══════════════════════════════════════════════════════════

⚠️  RECORDATORIO ÉTICO:
Este archivo contiene datos capturados en un entorno
controlado para fines exclusivamente educativos.

NO utilizar esta información fuera del contexto académico.
═══════════════════════════════════════════════════════════
EOF

echo "✅ Exportación completada!"
echo ""
echo "📁 Archivo generado:"
echo "   $OUTPUT_TXT"
echo ""
echo "📖 Para ver el contenido:"
echo "   cat $OUTPUT_TXT"
echo ""
echo "   O desde fuera del contenedor:"
echo "   docker exec phishing-atacante cat /root/blackeye/logs/credentials_plaintext.txt"
echo ""

# Mostrar preview
echo "─── PREVIEW DE CREDENCIALES ───"
head -n 50 "$OUTPUT_TXT"
echo ""
echo "(Mostrando primeras 50 líneas. Use 'cat' para ver todo)"
