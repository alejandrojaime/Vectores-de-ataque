#!/usr/bin/env python3
"""
analyze_page.py
Analizador de páginas web para detección de phishing
Versión educativa para investigación universitaria
"""

import requests
import urllib.parse
import json
import re
import ssl
import socket
from datetime import datetime
from bs4 import BeautifulSoup
import warnings
import sys
import os

# Suprimir advertencias de SSL
warnings.filterwarnings('ignore', message='Unverified HTTPS request')

class EducationalPhishingAnalyzer:
    """Analizador educativo de páginas web para detección de phishing"""
    
    def __init__(self):
        self.results = {
            "analysis": {
                "date": datetime.now().isoformat(),
                "educational_purpose": True,
                "project": "University Phishing Research",
                "disclaimer": "THIS IS AN EDUCATIONAL TOOL - NO REAL ATTACKS"
            },
            "url_analysis": {},
            "content_analysis": {},
            "security_analysis": {},
            "phishing_indicators": [],
            "educational_recommendations": [],
            "risk_assessment": {}
        }
        
        # Configuración
        self.attacker_ip = "172.30.0.10"
        self.test_urls = [
            f"http://{self.attacker_ip}:80",
            f"http://{self.attacker_ip}:8080"
        ]
        
        # Patrones de phishing comunes (para educación)
        self.phishing_patterns = {
            "login_keywords": ["login", "signin", "sign-in", "authentication", "authenticate"],
            "password_keywords": ["password", "passwd", "pwd", "contraseña"],
            "sensitive_keywords": ["credit card", "bank", "account", "social security", "ssn"],
            "urgency_keywords": ["urgent", "immediate", "verify now", "account suspended"],
            "trust_keywords": ["security", "verify", "update", "confirm", "validate"]
        }
        
        # Headers de navegador legítimo (para pruebas)
        self.headers = {
            'User-Agent': 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (Educational-Research)',
            'Accept': 'text/html,application/xhtml+xml,application/xml;q=0.9,*/*;q=0.8',
            'Accept-Language': 'en-US,en;q=0.5',
            'Accept-Encoding': 'gzip, deflate',
            'Connection': 'keep-alive',
            'Upgrade-Insecure-Requests': '1'
        }
    
    def analyze_url_structure(self, url):
        """Analiza la estructura de la URL"""
        parsed = urllib.parse.urlparse(url)
        
        url_analysis = {
            "original_url": url,
            "scheme": parsed.scheme,
            "netloc": parsed.netloc,
            "path": parsed.path,
            "params": parsed.params,
            "query": parsed.query,
            "fragment": parsed.fragment,
            "is_https": parsed.scheme == "https",
            "has_port": ":" in parsed.netloc,
            "ip_address": self._extract_ip(parsed.netloc)
        }
        
        # Buscar patrones sospechosos en la URL
        suspicious_patterns = []
        
        # URLs con IP en lugar de dominio
        if url_analysis["ip_address"]:
            suspicious_patterns.append("URL contiene dirección IP en lugar de nombre de dominio")
        
        # URLs con muchos subdominios
        if parsed.netloc.count('.') > 3:
            suspicious_patterns.append("Muchos subdominios en la URL")
        
        # URLs con caracteres especiales
        if re.search(r'[%\-\_\~]', parsed.netloc):
            suspicious_patterns.append("Caracteres especiales en el dominio")
        
        # URLs que imitan dominios legítimos
        legit_domains = ["google", "facebook", "microsoft", "apple", "amazon"]
        for domain in legit_domains:
            if domain in parsed.netloc and not parsed.netloc.endswith(f".{domain}.com"):
                suspicious_patterns.append(f"Posible imitación del dominio {domain}")
        
        url_analysis["suspicious_patterns"] = suspicious_patterns
        
        return url_analysis
    
    def analyze_content(self, html_content):
        """Analiza el contenido HTML en busca de indicadores de phishing"""
        soup = BeautifulSoup(html_content, 'html.parser')
        
        content_analysis = {
            "title": self._get_page_title(soup),
            "forms": self._analyze_forms(soup),
            "links": self._analyze_links(soup),
            "scripts": self._analyze_scripts(soup),
            "meta_tags": self._analyze_meta_tags(soup),
            "text_content": self._analyze_text_content(soup),
            "images": self._analyze_images(soup)
        }
        
        # Buscar indicadores de phishing en el contenido
        phishing_indicators = []
        
        # 1. Formularios de login
        if content_analysis["forms"]["login_forms"] > 0:
            phishing_indicators.append(f"{content_analysis['forms']['login_forms']} formulario(s) de login detectado(s)")
        
        # 2. Campos de contraseña
        if content_analysis["forms"]["password_fields"] > 0:
            phishing_indicators.append(f"{content_analysis['forms']['password_fields']} campo(s) de contraseña detectado(s)")
        
        # 3. Palabras clave de phishing
        for category, keywords in self.phishing_patterns.items():
            found_keywords = []
            for keyword in keywords:
                if keyword.lower() in html_content.lower():
                    found_keywords.append(keyword)
            
            if found_keywords:
                phishing_indicators.append(f"Palabras clave de {category}: {', '.join(found_keywords)}")
        
        # 4. Scripts externos sospechosos
        suspicious_scripts = content_analysis["scripts"]["external_scripts"]
        if suspicious_scripts:
            phishing_indicators.append(f"{len(suspicious_scripts)} script(s) externo(s) detectado(s)")
        
        # 5. Links a dominios sospechosos
        suspicious_links = content_analysis["links"]["suspicious_links"]
        if suspicious_links:
            phishing_indicators.append(f"{len(suspicious_links)} enlace(s) sospechoso(s) detectado(s)")
        
        content_analysis["phishing_indicators"] = phishing_indicators
        
        return content_analysis
    
    def analyze_security(self, url, response):
        """Analiza aspectos de seguridad de la página"""
        security_analysis = {
            "https": url.startswith("https://"),
            "security_headers": self._analyze_security_headers(response.headers),
            "certificate_info": None,
            "cookies": self._analyze_cookies(response),
            "response_time": response.elapsed.total_seconds() if hasattr(response, 'elapsed') else None
        }
        
        # Intentar obtener información del certificado SSL
        if url.startswith("https://"):
            try:
                security_analysis["certificate_info"] = self._get_certificate_info(url)
            except:
                security_analysis["certificate_info"] = "No se pudo obtener información del certificado"
        
        return security_analysis
    
    def assess_risk(self):
        """Evalúa el riesgo de phishing basado en los análisis"""
        risk_score = 0
        risk_factors = []
        
        # Factores de URL
        url_indicators = self.results["url_analysis"].get("suspicious_patterns", [])
        risk_score += len(url_indicators) * 10
        if url_indicators:
            risk_factors.extend(url_indicators)
        
        # Factores de contenido
        content_indicators = self.results["content_analysis"].get("phishing_indicators", [])
        risk_score += len(content_indicators) * 5
        if content_indicators:
            risk_factors.extend(content_indicators)
        
        # Factores de seguridad
        if not self.results["security_analysis"].get("https", False):
            risk_score += 20
            risk_factors.append("No usa HTTPS")
        
        # Determinar nivel de riesgo
        if risk_score >= 50:
            risk_level = "HIGH"
            color = "🔴"
        elif risk_score >= 25:
            risk_level = "MEDIUM"
            color = "🟡"
        else:
            risk_level = "LOW"
            color = "🟢"
        
        self.results["risk_assessment"] = {
            "risk_score": risk_score,
            "risk_level": risk_level,
            "risk_color": color,
            "risk_factors": risk_factors,
            "educational_note": "Esta evaluación es para fines educativos. En un entorno real, consulte con expertos en seguridad."
        }
        
        # Generar recomendaciones educativas
        self._generate_recommendations()
    
    def _extract_ip(self, netloc):
        """Extrae IP del netloc si existe"""
        # Remover puerto si existe
        if ':' in netloc:
            netloc = netloc.split(':')[0]
        
        # Verificar si es una IP
        ip_pattern = r'\b(?:\d{1,3}\.){3}\d{1,3}\b'
        match = re.search(ip_pattern, netloc)
        
        return match.group(0) if match else None
    
    def _get_page_title(self, soup):
        """Obtiene el título de la página"""
        title_tag = soup.find('title')
        return title_tag.text.strip() if title_tag else "No title found"
    
    def _analyze_forms(self, soup):
        """Analiza formularios en la página"""
        forms = soup.find_all('form')
        form_analysis = {
            "total_forms": len(forms),
            "login_forms": 0,
            "password_fields": 0,
            "form_details": []
        }
        
        for form in forms:
            form_detail = {
                "action": form.get('action', ''),
                "method": form.get('method', 'get').upper(),
                "has_password": False,
                "has_email": False,
                "has_username": False
            }
            
            # Buscar campos de contraseña
            password_fields = form.find_all('input', {'type': 'password'})
            if password_fields:
                form_detail["has_password"] = True
                form_analysis["password_fields"] += len(password_fields)
            
            # Buscar campos de email
            email_fields = form.find_all('input', {'type': 'email'})
            if email_fields:
                form_detail["has_email"] = True
            
            # Buscar campos de usuario
            text_fields = form.find_all('input', {'type': 'text'})
            for field in text_fields:
                field_name = field.get('name', '').lower()
                if any(keyword in field_name for keyword in ['user', 'login', 'account']):
                    form_detail["has_username"] = True
            
            # Determinar si es formulario de login
            if form_detail["has_password"] and (form_detail["has_email"] or form_detail["has_username"]):
                form_analysis["login_forms"] += 1
            
            form_analysis["form_details"].append(form_detail)
        
        return form_analysis
    
    def _analyze_links(self, soup):
        """Analiza enlaces en la página"""
        links = soup.find_all('a')
        link_analysis = {
            "total_links": len(links),
            "external_links": 0,
            "suspicious_links": [],
            "link_domains": set()
        }
        
        for link in links:
            href = link.get('href', '')
            if href:
                try:
                    parsed = urllib.parse.urlparse(href)
                    if parsed.netloc:
                        link_analysis["link_domains"].add(parsed.netloc)
                        link_analysis["external_links"] += 1
                        
                        # Verificar enlaces sospechosos
                        if self._is_suspicious_link(href):
                            link_analysis["suspicious_links"].append(href)
                except:
                    pass
        
        link_analysis["link_domains"] = list(link_analysis["link_domains"])
        
        return link_analysis
    
    def _analyze_scripts(self, soup):
        """Analiza scripts en la página"""
        scripts = soup.find_all('script')
        script_analysis = {
            "total_scripts": len(scripts),
            "inline_scripts": 0,
            "external_scripts": [],
            "suspicious_scripts": []
        }
        
        for script in scripts:
            src = script.get('src', '')
            if src:
                script_analysis["external_scripts"].append(src)
                # Verificar scripts externos sospechosos
                if self._is_suspicious_script(src):
                    script_analysis["suspicious_scripts"].append(src)
            else:
                script_analysis["inline_scripts"] += 1
        
        return script_analysis
    
    def _analyze_meta_tags(self, soup):
        """Analiza meta tags de la página"""
        meta_tags = soup.find_all('meta')
        meta_analysis = {
            "total_meta_tags": len(meta_tags),
            "description": None,
            "keywords": None,
            "viewport": None,
            "other_meta": []
        }
        
        for meta in meta_tags:
            name = meta.get('name', '').lower()
            content = meta.get('content', '')
            
            if name == 'description':
                meta_analysis["description"] = content
            elif name == 'keywords':
                meta_analysis["keywords"] = content
            elif name == 'viewport':
                meta_analysis["viewport"] = content
            else:
                meta_analysis["other_meta"].append({name: content})
        
        return meta_analysis
    
    def _analyze_text_content(self, soup):
        """Analiza el contenido de texto de la página"""
        # Remover scripts y estilos
        for script in soup(["script", "style"]):
            script.decompose()
        
        text = soup.get_text()
        lines = [line.strip() for line in text.splitlines() if line.strip()]
        
        text_analysis = {
            "total_lines": len(lines),
            "sample_lines": lines[:10],  # Primeras 10 líneas
            "word_count": len(text.split()),
            "char_count": len(text),
            "has_urgency_words": any(word in text.lower() for word in self.phishing_patterns["urgency_keywords"])
        }
        
        return text_analysis
    
    def _analyze_images(self, soup):
        """Analiza imágenes en la página"""
        images = soup.find_all('img')
        image_analysis = {
            "total_images": len(images),
            "external_images": 0,
            "broken_images": 0,
            "image_sources": []
        }
        
        for img in images:
            src = img.get('src', '')
            if src:
                image_analysis["image_sources"].append(src)
                if src.startswith('http'):
                    image_analysis["external_images"] += 1
        
        return image_analysis
    
    def _analyze_security_headers(self, headers):
        """Analiza headers de seguridad"""
        security_headers = {}
        important_headers = [
            'Strict-Transport-Security',
            'Content-Security-Policy',
            'X-Frame-Options',
            'X-Content-Type-Options',
            'X-XSS-Protection',
            'Referrer-Policy'
        ]
        
        for header in important_headers:
            if header in headers:
                security_headers[header] = headers[header]
            else:
                security_headers[header] = "Missing"
        
        return security_headers
    
    def _analyze_cookies(self, response):
        """Analiza cookies de la respuesta"""
        cookies = response.cookies
        cookie_analysis = {
            "total_cookies": len(cookies),
            "cookie_names": [cookie.name for cookie in cookies],
            "secure_cookies": sum(1 for cookie in cookies if cookie.secure),
            "http_only_cookies": sum(1 for cookie in cookies if cookie.has_nonstandard_attr('HttpOnly'))
        }
        
        return cookie_analysis
    
    def _get_certificate_info(self, url):
        """Obtiene información del certificado SSL"""
        hostname = urllib.parse.urlparse(url).netloc
        port = 443
        
        context = ssl.create_default_context()
        with socket.create_connection((hostname, port)) as sock:
            with context.wrap_socket(sock, server_hostname=hostname) as ssock:
                cert = ssock.getpeercert()
        
        cert_info = {
            "subject": dict(x[0] for x in cert['subject']),
            "issuer": dict(x[0] for x in cert['issuer']),
            "version": cert.get('version', 'Unknown'),
            "serialNumber": cert.get('serialNumber', 'Unknown'),
            "notBefore": cert.get('notBefore', 'Unknown'),
            "notAfter": cert.get('notAfter', 'Unknown')
        }
        
        return cert_info
    
    def _is_suspicious_link(self, href):
        """Determina si un enlace es sospechoso"""
        suspicious_patterns = [
            r'\.exe$', r'\.zip$', r'\.rar$',  # Archivos ejecutables/comprometidos
            r'login\.php', r'account\.php',    # Páginas de login genéricas
            r'bit\.ly', r'tinyurl\.com',       # Acortadores de URL
            r'free', r'download', r'win'       # Palabras engañosas
        ]
        
        for pattern in suspicious_patterns:
            if re.search(pattern, href, re.IGNORECASE):
                return True
        
        return False
    
    def _is_suspicious_script(self, src):
        """Determina si un script es sospechoso"""
        suspicious_domains = [
            'malicious-domain.com',
            'evil-scripts.net',
            'hackersite.org'
        ]
        
        for domain in suspicious_domains:
            if domain in src:
                return True
        
        return False
    
    def _generate_recommendations(self):
        """Genera recomendaciones educativas basadas en el análisis"""
        recommendations = [
            "1. 🔍 Verifique siempre la URL en la barra de direcciones del navegador",
            "2. 🔒 Busque el candado de HTTPS antes de introducir información sensible",
            "3. 📧 Desconfíe de correos electrónicos que soliciten credenciales inesperadamente",
            "4. 🔗 No haga clic en enlaces de fuentes no confiables",
            "5. 🔄 Use contraseñas únicas para cada servicio en línea",
            "6. ✅ Active la autenticación de dos factores cuando esté disponible",
            "7. 🛡️ Mantenga su software antivirus y navegador actualizados",
            "8. 📚 Eduque a otros sobre los riesgos del phishing"
        ]
        
        # Recomendaciones específicas basadas en hallazgos
        if not self.results["security_analysis"].get("https", False):
            recommendations.append("9. ⚠️ Esta página no usa HTTPS - No introduzca información personal")
        
        if self.results["content_analysis"].get("forms", {}).get("login_forms", 0) > 0:
            recommendations.append("10. ⚠️ Se detectaron formularios de login - Verifique la autenticidad del sitio")
        
        self.results["educational_recommendations"] = recommendations
    
    def analyze_url(self, url):
        """Realiza análisis completo de una URL"""
        print(f"\n🔍 Analizando: {url}")
        print("-" * 50)
        
        try:
            # Realizar solicitud HTTP
            response = requests.get(
                url, 
                headers=self.headers, 
                timeout=10,
                verify=False  # Solo para pruebas educativas
            )
            
            # Realizar análisis
            self.results["url_analysis"] = self.analyze_url_structure(url)
            self.results["content_analysis"] = self.analyze_content(response.text)
            self.results["security_analysis"] = self.analyze_security(url, response)
            
            # Evaluar riesgo
            self.assess_risk()
            
            # Mostrar resultados
            self.display_results()
            
            return True
            
        except requests.RequestException as e:
            print(f"❌ Error al analizar la URL: {e}")
            return False
    
    def display_results(self):
        """Muestra los resultados del análisis de forma legible"""
        risk = self.results["risk_assessment"]
        
        print(f"\n📊 RESULTADOS DEL ANÁLISIS EDUCATIVO")
        print("=" * 60)
        
        # Mostrar evaluación de riesgo
        print(f"\n{risk['risk_color']} NIVEL DE RIESGO: {risk['risk_level']}")
        print(f"📈 Puntaje de riesgo: {risk['risk_score']}/100")
        
        if risk['risk_factors']:
            print("\n⚠️  FACTORES DE RIESGO DETECTADOS:")
            for factor in risk['risk_factors'][:5]:  # Mostrar solo los primeros 5
                print(f"   • {factor}")
        
        # Mostrar información de URL
        url_info = self.results["url_analysis"]
        print(f"\n🌐 INFORMACIÓN DE URL:")
        print(f"   Esquema: {url_info.get('scheme', 'N/A')}")
        print(f"   Dominio: {url_info.get('netloc', 'N/A')}")
        print(f"   Usa HTTPS: {'✅ Sí' if url_info.get('is_https') else '❌ No'}")
        
        # Mostrar análisis de contenido
        content_info = self.results["content_analysis"]
        print(f"\n📄 ANÁLISIS DE CONTENIDO:")
        print(f"   Título: {content_info.get('title', 'N/A')[:50]}...")
        print(f"   Formularios: {content_info.get('forms', {}).get('total_forms', 0)} total")
        print(f"   Formularios de login: {content_info.get('forms', {}).get('login_forms', 0)}")
        print(f"   Campos de contraseña: {content_info.get('forms', {}).get('password_fields', 0)}")
        
        # Mostrar análisis de seguridad
        security_info = self.results["security_analysis"]
        print(f"\n🛡️  ANÁLISIS DE SEGURIDAD:")
        print(f"   Headers de seguridad presentes: {sum(1 for h in security_info.get('security_headers', {}).values() if h != 'Missing')}/6")
        
        # Mostrar recomendaciones educativas
        print(f"\n🎓 RECOMENDACIONES EDUCATIVAS:")
        for i, rec in enumerate(self.results["educational_recommendations"][:3], 1):
            print(f"   {rec}")
        
        print("\n" + "=" * 60)
        print("💡 Este análisis es para fines educativos.")
        print("📚 Consulte con expertos en seguridad para evaluaciones reales.")
    
    def save_results(self, filename=None):
        """Guarda los resultados en un archivo JSON"""
        if not filename:
            timestamp = datetime.now().strftime("%Y%m%d_%H%M%S")
            filename = f"/opt/results/phishing_analysis_{timestamp}.json"
        
        os.makedirs(os.path.dirname(filename), exist_ok=True)
        
        with open(filename, 'w', encoding='utf-8') as f:
            json.dump(self.results, f, indent=2, ensure_ascii=False)
        
        print(f"\n💾 Resultados guardados en: {filename}")
        return filename
    
    def run_complete_analysis(self):
        """Ejecuta análisis completo de todas las URLs de prueba"""
        print("🔬 ANALIZADOR EDUCATIVO DE PÁGINAS DE PHISHING")
        print("=" * 70)
        print("⚠️  ADVERTENCIA: Esta herramienta es para investigación universitaria")
        print("   No use para evaluaciones de seguridad reales sin supervisión")
        print("=" * 70)
        
        successful_analyses = 0
        
        for url in self.test_urls:
            if self.analyze_url(url):
                successful_analyses += 1
                
                # Guardar resultados individuales
                individual_file = f"/opt/results/analysis_{urllib.parse.urlparse(url).netloc}_{datetime.now().strftime('%H%M%S')}.json"
                self.save_results(individual_file)
                
                print("\n" + "=" * 70)
        
        # Resumen final
        print(f"\n✅ ANÁLISIS COMPLETADO")
        print(f"   URLs analizadas: {len(self.test_urls)}")
        print(f"   Análisis exitosos: {successful_analyses}")
        print(f"   Archivos generados: {successful_analyses} archivos JSON")
        
        # Guardar resultados consolidados
        final_file = self.save_results()
        
        print(f"\n🎓 PROYECTO EDUCATIVO:")
        print("   Universidad: [Nombre Universidad]")
        print("   Asignatura: Seguridad Informática")
        print("   Estudiante: [Tu Nombre]")
        print("   Propósito: Análisis de técnicas de phishing para investigación académica")
        
        return final_file

def main():
    """Función principal"""
    try:
        # Crear analizador
        analyzer = EducationalPhishingAnalyzer()
        
        # Ejecutar análisis completo
        results_file = analyzer.run_complete_analysis()
        
        print(f"\n📁 Resultados finales: {results_file}")
        print("📚 Revise los archivos generados para su investigación educativa.")
        
    except KeyboardInterrupt:
        print("\n\n⚠️  Análisis interrumpido por el usuario.")
        print("🎓 Recuerde que esta herramienta es solo para fines educativos.")
        sys.exit(0)
    except Exception as e:
        print(f"\n❌ Error inesperado: {e}")
        print("🎓 Si el error persiste, consulte con su profesor.")
        sys.exit(1)

if __name__ == "__main__":
    main()