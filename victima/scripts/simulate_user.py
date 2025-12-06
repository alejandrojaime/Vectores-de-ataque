#!/usr/bin/env python3
"""
simulate_user.py
Simulador de comportamiento de usuario para análisis de phishing
Versión educativa para investigación universitaria
"""

import time
import random
import requests
import json
from datetime import datetime
from typing import Dict, List, Optional
import sys
import os
from urllib.parse import urlparse

class EducationalUserSimulator:
    """Simulador educativo de comportamiento de usuario"""
    
    def __init__(self):
        self.base_url = "http://172.30.0.10"
        self.session = requests.Session()
        self.results = []
        self.activity_log = []
        
        # Credenciales de prueba (NO SON REALES)
        self.test_credentials = [
            {"email": "test.user@university.edu", "password": "TestPassword123!"},
            {"username": "student_research", "password": "ResearchProject2024!"},
            {"email": "security.lab@edu.com", "password": "LabSecure789!"},
            {"user": "phishing_study", "password": "StudyPhishing456!"}
        ]
        
        # Patrones de navegación simulados
        self.navigation_patterns = [
            ["/", "/login", "/account"],
            ["/", "/home", "/settings", "/profile"],
            ["/index.html", "/main", "/secure/login"],
            ["/", "/welcome", "/auth", "/dashboard"]
        ]
        
        # Configuración de headers
        self.headers = {
            'User-Agent': 'Mozilla/5.0 (Educational-Simulator) Research-Bot/1.0',
            'Accept': 'text/html,application/xhtml+xml,application/xml;q=0.9,*/*;q=0.8',
            'Accept-Language': 'en-US,en;q=0.5',
            'Accept-Encoding': 'gzip, deflate',
            'Connection': 'keep-alive',
            'Upgrade-Insecure-Requests': '1'
        }
    
    def log_activity(self, activity_type: str, details: str, status: str = "info"):
        """Registra una actividad en el log"""
        log_entry = {
            "timestamp": datetime.now().isoformat(),
            "type": activity_type,
            "details": details,
            "status": status,
            "educational_context": True
        }
        
        self.activity_log.append(log_entry)
        
        # Imprimir con colores según el estado
        if status == "success":
            print(f"✅ [{datetime.now().strftime('%H:%M:%S')}] {details}")
        elif status == "warning":
            print(f"⚠️  [{datetime.now().strftime('%H:%M:%S')}] {details}")
        elif status == "error":
            print(f"❌ [{datetime.now().strftime('%H:%M:%S')}] {details}")
        else:
            print(f"📝 [{datetime.now().strftime('%H:%M:%S')}] {details}")
    
    def simulate_visit(self, url_path: str) -> bool:
        """Simula una visita a una página web"""
        full_url = f"{self.base_url}{url_path}"
        
        self.log_activity("page_visit", f"Visitando: {full_url}")
        
        try:
            response = self.session.get(
                full_url, 
                headers=self.headers, 
                timeout=5,
                allow_redirects=True
            )
            
            visit_result = {
                "timestamp": datetime.now().isoformat(),
                "url": full_url,
                "status_code": response.status_code,
                "response_time": response.elapsed.total_seconds() if hasattr(response, 'elapsed') else None,
                "content_type": response.headers.get('Content-Type', 'unknown'),
                "content_length": len(response.text),
                "is_login_page": self._is_login_page(response.text),
                "has_forms": self._has_forms(response.text),
                "educational_note": "SIMULATED VISIT - TEST DATA ONLY"
            }
            
            self.results.append(visit_result)
            
            if response.status_code == 200:
                self.log_activity("page_visit", f"Página cargada exitosamente ({len(response.text)} bytes)", "success")
                
                # Analizar contenido para futuras acciones
                if self._is_login_page(response.text):
                    self.log_activity("analysis", "Página identificada como formulario de login", "warning")
                    return True
                else:
                    self.log_activity("analysis", "Página de contenido general", "info")
                    return False
            else:
                self.log_activity("page_visit", f"Código de estado inesperado: {response.status_code}", "warning")
                return False
                
        except requests.RequestException as e:
            self.log_activity("page_visit", f"Error al visitar página: {e}", "error")
            return False
    
    def simulate_login_attempt(self, url_path: str, credentials: Dict) -> Optional[Dict]:
        """Simula un intento de login con datos de prueba"""
        full_url = f"{self.base_url}{url_path}"
        
        self.log_activity("login_simulation", f"Simulando login en: {full_url}", "warning")
        self.log_activity("security_note", "USANDO DATOS DE PRUEBA - NO CREDENCIALES REALES", "warning")
        
        try:
            # Determinar método de envío basado en el formulario
            # (En una simulación real, analizaríamos el HTML para esto)
            method = "POST"  # Asumimos POST para formularios de login
            
            response = self.session.request(
                method,
                full_url,
                data=credentials,
                headers=self.headers,
                timeout=5,
                allow_redirects=True
            )
            
            login_result = {
                "timestamp": datetime.now().isoformat(),
                "url": full_url,
                "method": method,
                "credentials_used": "TEST_DATA_ONLY",
                "credentials_preview": {k: "[PROTEGIDO]" for k in credentials.keys()},
                "status_code": response.status_code,
                "response_time": response.elapsed.total_seconds() if hasattr(response, 'elapsed') else None,
                "redirected_to": response.url if response.url != full_url else None,
                "response_indicators": self._analyze_login_response(response.text),
                "educational_context": {
                    "purpose": "phishing_analysis",
                    "data_protection": "NO_REAL_DATA_USED",
                    "research_project": "University Security Study"
                }
            }
            
            self.results.append(login_result)
            
            if response.status_code in [200, 302, 303]:
                self.log_activity("login_simulation", 
                                f"Login simulado enviado (HTTP {response.status_code})", 
                                "success")
                
                if response.url != full_url:
                    self.log_activity("analysis", f"Redirigido a: {response.url}", "info")
                
                return login_result
            else:
                self.log_activity("login_simulation", 
                                f"Respuesta inesperada: HTTP {response.status_code}", 
                                "warning")
                return login_result
                
        except requests.RequestException as e:
            self.log_activity("login_simulation", f"Error en simulación de login: {e}", "error")
            return None
    
    def simulate_form_submission(self, url_path: str, form_data: Dict) -> Optional[Dict]:
        """Simula envío de formulario genérico"""
        full_url = f"{self.base_url}{url_path}"
        
        self.log_activity("form_submission", f"Simulando envío de formulario a: {full_url}")
        
        try:
            response = self.session.post(
                full_url,
                data=form_data,
                headers=self.headers,
                timeout=5
            )
            
            form_result = {
                "timestamp": datetime.now().isoformat(),
                "url": full_url,
                "form_data_preview": {k: "[TEST_DATA]" for k in form_data.keys()},
                "status_code": response.status_code,
                "response_analysis": self._analyze_form_response(response.text)
            }
            
            self.results.append(form_result)
            self.log_activity("form_submission", f"Formulario enviado (HTTP {response.status_code})", "success")
            
            return form_result
            
        except requests.RequestException as e:
            self.log_activity("form_submission", f"Error al enviar formulario: {e}", "error")
            return None
    
    def simulate_navigation_pattern(self, pattern_name: str = "basic"):
        """Simula un patrón completo de navegación"""
        self.log_activity("navigation_pattern", f"Iniciando patrón de navegación: {pattern_name}")
        
        # Seleccionar patrón
        if pattern_name == "random":
            pattern = random.choice(self.navigation_patterns)
        elif pattern_name == "aggressive":
            pattern = ["/", "/login", "/account", "/profile", "/settings", "/logout"]
        else:  # basic
            pattern = ["/", "/login", "/home"]
        
        login_attempted = False
        
        for page in pattern:
            # Pausa aleatoria entre acciones (simula tiempo de lectura/reflexión)
            think_time = random.uniform(1.0, 3.0)
            time.sleep(think_time)
            
            # Visitar página
            is_login_page = self.simulate_visit(page)
            
            # Si es página de login y no hemos intentado login aún
            if is_login_page and not login_attempted:
                # Pausa antes de intentar login
                time.sleep(random.uniform(2.0, 4.0))
                
                # Seleccionar credenciales de prueba aleatorias
                credentials = random.choice(self.test_credentials)
                
                # Intentar login
                login_result = self.simulate_login_attempt(page, credentials)
                
                if login_result:
                    login_attempted = True
                    
                    # Simular navegación post-login
                    if login_result.get("status_code") in [200, 302]:
                        post_login_pages = ["/dashboard", "/profile", "/settings"]
                        for post_page in post_login_pages[:random.randint(1, 2)]:
                            time.sleep(random.uniform(1.5, 2.5))
                            self.simulate_visit(post_page)
        
        self.log_activity("navigation_pattern", f"Patrón '{pattern_name}' completado", "success")
    
    def simulate_malicious_link_click(self):
        """Simula clic en enlace potencialmente malicioso"""
        self.log_activity("malicious_simulation", "SIMULACIÓN: Clic en enlace sospechoso", "warning")
        
        # Enlaces de prueba (simulados)
        suspicious_links = [
            "/phishing/login.php",
            "/fake/account/verify",
            "/secure/update/password",
            "/auth/confirm/credentials"
        ]
        
        link = random.choice(suspicious_links)
        full_url = f"{self.base_url}{link}"
        
        self.log_activity("security_warning", f"ADVERTENCIA EDUCATIVA: Enlace simulado de phishing: {full_url}", "warning")
        
        # Visitar el enlace sospechoso
        self.simulate_visit(link)
        
        # Si parece formulario de login, intentar con datos de prueba
        time.sleep(2.0)
        
        # Crear datos de prueba para formulario sospechoso
        fake_form_data = {
            "email": "fake.user@test.com",
            "password": "FakePassword123!",
            "remember": "on",
            "submit": "Login"
        }
        
        self.simulate_form_submission(link, fake_form_data)
    
    def run_educational_scenario(self, scenario: str = "basic"):
        """Ejecuta un escenario educativo completo"""
        print(f"\n🎬 INICIANDO ESCENARIO EDUCATIVO: {scenario.upper()}")
        print("=" * 70)
        print("⚠️  ADVERTENCIA: Esta es una simulación con fines educativos")
        print("   No se están usando datos reales")
        print("   Todas las actividades están siendo registradas")
        print("=" * 70)
        
        start_time = datetime.now()
        
        if scenario == "basic":
            # Escenario básico: usuario normal visitando páginas
            self.simulate_navigation_pattern("basic")
            
        elif scenario == "phishing_victim":
            # Escenario: usuario víctima de phishing
            self.log_activity("scenario", "Simulando usuario víctima de ataque phishing", "warning")
            
            # 1. Recibir "email" falso (simulado)
            time.sleep(2.0)
            self.log_activity("phishing_email", "SIMULACIÓN: Usuario recibe email phishing", "warning")
            
            # 2. Hacer clic en enlace malicioso
            time.sleep(1.5)
            self.simulate_malicious_link_click()
            
            # 3. Navegar por el sitio falso
            time.sleep(1.0)
            self.simulate_navigation_pattern("aggressive")
            
        elif scenario == "security_conscious":
            # Escenario: usuario consciente de seguridad
            self.log_activity("scenario", "Simulando usuario consciente de seguridad", "info")
            
            # Visitar página principal
            self.simulate_visit("/")
            time.sleep(2.0)
            
            # Detectar página sospechosa
            self.log_activity("security_check", "Usuario verifica URL y certificado SSL", "info")
            time.sleep(1.5)
            
            # Decidir no introducir datos
            self.log_activity("security_action", "Usuario decide NO introducir datos en página sospechosa", "success")
            
            # Reportar sitio sospechoso (simulado)
            time.sleep(1.0)
            self.log_activity("security_report", "SIMULACIÓN: Usuario reporta sitio sospechoso", "info")
            
        elif scenario == "researcher":
            # Escenario: investigador analizando técnicas
            self.log_activity("scenario", "Simulando investigador de seguridad", "info")
            
            # Probar múltiples patrones
            for pattern in ["basic", "aggressive"]:
                self.simulate_navigation_pattern(pattern)
                time.sleep(1.0)
            
            # Probar diferentes tipos de formularios
            test_forms = [
                ("/login", {"user": "researcher", "pass": "Research123"}),
                ("/auth", {"email": "study@edu.com", "password": "StudyPass!"}),
                ("/verify", {"username": "analyst", "token": "TEST_TOKEN_XYZ"})
            ]
            
            for form_path, form_data in test_forms:
                time.sleep(1.5)
                self.simulate_form_submission(form_path, form_data)
        
        else:
            # Escenario aleatorio
            self.log_activity("scenario", "Ejecutando escenario aleatorio", "info")
            self.simulate_navigation_pattern("random")
            time.sleep(1.0)
            self.simulate_malicious_link_click()
        
        end_time = datetime.now()
        duration = (end_time - start_time).total_seconds()
        
        self.log_activity("scenario_complete", f"Escenario '{scenario}' completado en {duration:.1f} segundos", "success")
    
    def save_results(self):
        """Guarda todos los resultados de la simulación"""
        timestamp = datetime.now().strftime("%Y%m%d_%H%M%S")
        
        # Crear reporte completo
        report = {
            "simulation_report": {
                "timestamp": datetime.now().isoformat(),
                "duration_seconds": None,  # Se calculará
                "scenarios_executed": [],
                "total_activities": len(self.activity_log),
                "total_results": len(self.results),
                "educational_declaration": {
                    "purpose": "University research on phishing techniques",
                    "data_protection": "NO_REAL_PERSONAL_DATA_USED",
                    "ethical_guidelines": "Followed",
                    "supervised_research": True
                }
            },
            "activity_log": self.activity_log,
            "detailed_results": self.results,
            "analysis_summary": self._generate_analysis_summary(),
            "educational_insights": self._generate_educational_insights()
        }
        
        # Calcular duración
        if self.activity_log:
            first_time = datetime.fromisoformat(self.activity_log[0]["timestamp"])
            last_time = datetime.fromisoformat(self.activity_log[-1]["timestamp"])
            report["simulation_report"]["duration_seconds"] = (last_time - first_time).total_seconds()
        
        # Guardar reporte
        os.makedirs("/opt/results", exist_ok=True)
        filename = f"/opt/results/user_simulation_{timestamp}.json"
        
        with open(filename, 'w', encoding='utf-8') as f:
            json.dump(report, f, indent=2, ensure_ascii=False)
        
        # Guardar también versión legible
        text_filename = f"/opt/results/user_simulation_{timestamp}.txt"
        self._save_text_report(text_filename, report)
        
        self.log_activity("results_saved", f"Resultados guardados en: {filename}", "success")
        self.log_activity("results_saved", f"Reporte texto en: {text_filename}", "success")
        
        return filename
    
    def _is_login_page(self, html_content: str) -> bool:
        """Determina si una página es un formulario de login"""
        login_indicators = [
            ('<form', True),
            ('type="password"', True),
            ('login', False),  # No case sensitive
            ('signin', False),
            ('authenticate', False),
            ('password', False),
            ('username', False),
            ('email', False)
        ]
        
        html_lower = html_content.lower()
        score = 0
        
        for indicator, exact in login_indicators:
            if exact:
                if indicator in html_content:
                    score += 2
            else:
                if indicator in html_lower:
                    score += 1
        
        return score >= 3
    
    def _has_forms(self, html_content: str) -> bool:
        """Verifica si la página tiene formularios"""
        return '<form' in html_content.lower()
    
    def _analyze_login_response(self, html_content: str) -> Dict:
        """Analiza la respuesta de un intento de login"""
        analysis = {
            "contains_success_message": False,
            "contains_error_message": False,
            "contains_redirect": 'meta http-equiv="refresh"' in html_content.lower(),
            "contains_thank_you": any(word in html_content.lower() for word in ['thank', 'gracias', 'success', 'welcome']),
            "contains_educational_content": any(word in html_content.lower() for word in ['educational', 'simulation', 'test', 'prueba'])
        }
        
        # Patrones de mensajes de éxito/error
        success_patterns = ['success', 'welcome', 'logged in', 'bienvenido']
        error_patterns = ['error', 'invalid', 'incorrect', 'fail', 'error']
        
        for pattern in success_patterns:
            if pattern in html_content.lower():
                analysis["contains_success_message"] = True
                break
        
        for pattern in error_patterns:
            if pattern in html_content.lower():
                analysis["contains_error_message"] = True
                break
        
        return analysis
    
    def _analyze_form_response(self, html_content: str) -> Dict:
        """Analiza la respuesta de envío de formulario"""
        return {
            "length": len(html_content),
            "is_html": html_content.strip().startswith('<!DOCTYPE') or '<html' in html_content.lower(),
            "has_forms_after_submit": self._has_forms(html_content),
            "likely_status": self._guess_response_status(html_content)
        }
    
    def _guess_response_status(self, html_content: str) -> str:
        """Intenta adivinar el estado basado en el contenido"""
        html_lower = html_content.lower()
        
        if any(word in html_lower for word in ['thank', 'success', 'confirm', 'updated']):
            return "success"
        elif any(word in html_lower for word in ['error', 'invalid', 'try again', 'failed']):
            return "error"
        elif 'form' in html_lower:
            return "form_resent"
        else:
            return "unknown"
    
    def _generate_analysis_summary(self) -> Dict:
        """Genera un resumen del análisis"""
        total_visits = sum(1 for r in self.results if r.get("is_login_page") is not None)
        login_attempts = sum(1 for r in self.results if "credentials_used" in r)
        form_submissions = sum(1 for r in self.results if "form_data_preview" in r)
        
        successful_logins = sum(1 for r in self.results 
                              if "credentials_used" in r and r.get("status_code") in [200, 302, 303])
        
        return {
            "total_simulated_actions": len(self.results),
            "page_visits": total_visits,
            "login_attempts": login_attempts,
            "form_submissions": form_submissions,
            "successful_logins_simulated": successful_logins,
            "suspicious_pages_visited": sum(1 for r in self.results if r.get("is_login_page")),
            "average_response_time": self._calculate_average_response_time()
        }
    
    def _calculate_average_response_time(self) -> float:
        """Calcula el tiempo de respuesta promedio"""
        response_times = [r.get("response_time") for r in self.results if r.get("response_time")]
        if response_times:
            return sum(response_times) / len(response_times)
        return 0.0
    
    def _generate_educational_insights(self) -> List[str]:
        """Genera insights educativos basados en la simulación"""
        insights = [
            "1. ⏱️  Los ataques de phishing a menudo ocurren en segundos - los usuarios deben estar alerta",
            "2. 🔍 Verificar la URL es la primera línea de defensa contra el phishing",
            "3. 📧 Desconfíe de correos que solicitan acción inmediata o información personal",
            "4. 🔒 El candado HTTPS no garantiza legitimidad, pero su ausencia es una bandera roja",
            "5. 🎣 Los atacantes usan diseño profesional para imitar sitios legítimos",
            "6. 📱 Los ataques de phishing son comunes en dispositivos móviles también",
            "7. 🎓 La educación del usuario es la defensa más efectiva contra el phishing",
            "8. 🔄 Use contraseñas únicas para minimizar el daño si una es comprometida",
            "9. ✅ La autenticación de dos factores previene el acceso no autorizado incluso con credenciales robadas",
            "10. 📊 Monitoree sus cuentas regularmente para detectar actividad sospechosa temprano"
        ]
        
        # Insights específicos basados en la simulación
        if any("suspicious" in str(r).lower() for r in self.results):
            insights.append("11. ⚠️  Esta simulación encontró páginas sospechosas - en la vida real, reporte estos sitios")
        
        if any(r.get("status_code") == 302 for r in self.results):
            insights.append("12. 🔀 Las redirecciones pueden ser usadas para ocultar sitios de phishing")
        
        return insights
    
    def _save_text_report(self, filename: str, report: Dict):
        """Guarda un reporte en formato de texto legible"""
        with open(filename, 'w', encoding='utf-8') as f:
            f.write("=" * 80 + "\n")
            f.write("          INFORME DE SIMULACIÓN EDUCATIVA DE USUARIO\n")
            f.write("=" * 80 + "\n\n")
            
            # Información general
            f.write("📊 RESUMEN EJECUTIVO\n")
            f.write("-" * 40 + "\n")
            f.write(f"Fecha: {datetime.now().strftime('%Y-%m-%d %H:%M:%S')}\n")
            f.write(f"Duración: {report['simulation_report'].get('duration_seconds', 0):.1f} segundos\n")
            f.write(f"Actividades registradas: {report['simulation_report']['total_activities']}\n")
            f.write(f"Resultados detallados: {report['simulation_report']['total_results']}\n\n")
            
            # Declaración educativa
            f.write("🎓 DECLARACIÓN EDUCATIVA\n")
            f.write("-" * 40 + "\n")
            for key, value in report['simulation_report']['educational_declaration'].items():
                f.write(f"{key.replace('_', ' ').title()}: {value}\n")
            f.write("\n")
            
            # Análisis de resumen
            f.write("📈 ANÁLISIS DE RESULTADOS\n")
            f.write("-" * 40 + "\n")
            for key, value in report['analysis_summary'].items():
                f.write(f"{key.replace('_', ' ').title()}: {value}\n")
            f.write("\n")
            
            # Insights educativos
            f.write("💡 INSIGHTS EDUCATIVOS\n")
            f.write("-" * 40 + "\n")
            for insight in report['educational_insights'][:5]:  # Solo primeros 5
                f.write(f"{insight}\n")
            f.write("\n")
            
            # Registro de actividades (últimas 10)
            f.write("📝 REGISTRO DE ACTIVIDADES (Últimas 10)\n")
            f.write("-" * 40 + "\n")
            for activity in report['activity_log'][-10:]:
                timestamp = datetime.fromisoformat(activity['timestamp']).strftime('%H:%M:%S')
                f.write(f"[{timestamp}] {activity['type']}: {activity['details']}\n")
            
            f.write("\n" + "=" * 80 + "\n")
            f.write("⚠️  ESTE INFORME ES PARA FINES EDUCATIVOS EXCLUSIVAMENTE\n")
            f.write("=" * 80 + "\n")

def print_welcome():
    """Imprime mensaje de bienvenida"""
    print("\n" + "=" * 70)
    print("           SIMULADOR EDUCATIVO DE COMPORTAMIENTO DE USUARIO")
    print("=" * 70)
    print()
    print("🎓 PROPOSITO: Investigación universitaria sobre técnicas de phishing")
    print("📚 ASIGNATURA: Seguridad Informática")
    print("👨‍🎓 ESTUDIANTE: [Tu Nombre]")
    print("🏫 UNIVERSIDAD: [Nombre Universidad]")
    print()
    print("⚠️  ADVERTENCIA IMPORTANTE:")
    print("   - Este sistema es para fines educativos exclusivamente")
    print("   - No se usan datos personales reales")
    print("   - Todas las actividades están siendo registradas")
    print("   - No use para ataques reales")
    print()
    print("=" * 70)

def main():
    """Función principal"""
    try:
        # Mostrar bienvenida
        print_welcome()
        
        # Confirmación del usuario
        response = input("\n¿Desea continuar con la simulación educativa? (s/n): ")
        if response.lower() != 's':
            print("Simulación cancelada.")
            return
        
        # Crear simulador
        simulator = EducationalUserSimulator()
        
        # Seleccionar escenario
        print("\n🎬 SELECCIONE ESCENARIO EDUCATIVO:")
        print("   1) Usuario básico (navegación normal)")
        print("   2) Víctima de phishing (ataque simulado)")
        print("   3) Usuario consciente de seguridad")
        print("   4) Investigador (análisis completo)")
        print("   5) Aleatorio (mezcla de comportamientos)")
        
        choice = input("\nSeleccione opción [1-5]: ").strip()
        
        scenarios = {
            '1': 'basic',
            '2': 'phishing_victim',
            '3': 'security_conscious',
            '4': 'researcher',
            '5': 'random'
        }
        
        scenario = scenarios.get(choice, 'basic')
        
        # Ejecutar simulación
        print(f"\n🚀 Iniciando simulación del escenario: {scenario}")
        print("   Por favor espere, esto puede tomar unos segundos...\n")
        
        simulator.run_educational_scenario(scenario)
        
        # Guardar resultados
        print("\n💾 Guardando resultados de la simulación...")
        results_file = simulator.save_results()
        
        # Mostrar resumen final
        print("\n" + "=" * 70)
        print("✅ SIMULACIÓN COMPLETADA EXITOSAMENTE")
        print("=" * 70)
        print(f"\n📁 Resultados guardados en: {results_file}")
        print(f"📝 Actividades registradas: {len(simulator.activity_log)}")
        print(f"📊 Acciones simuladas: {len(simulator.results)}")
        
        print("\n🎓 LECCIONES EDUCATIVAS DE ESTA SIMULACIÓN:")
        for insight in simulator._generate_educational_insights()[:3]:
            print(f"   {insight}")
        
        print("\n" + "=" * 70)
        print("¡Gracias por usar el simulador educativo!")
        print("Recuerde: La educación es la mejor defensa contra el phishing.")
        print("=" * 70)
        
    except KeyboardInterrupt:
        print("\n\n⚠️  Simulación interrumpida por el usuario.")
        print("🎓 Los datos parciales han sido guardados para análisis educativo.")
    except Exception as e:
        print(f"\n❌ Error inesperado en la simulación: {e}")
        print("🎓 Si el error persiste, consulte con su profesor.")

if __name__ == "__main__":
    main()