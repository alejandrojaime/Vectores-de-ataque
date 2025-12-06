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
