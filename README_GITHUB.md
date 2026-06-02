# CHAOS - Remote Administration Tool

Remote Administration Tool profesional en Python con control remoto completo, streaming en vivo MJPEG de alta calidad y interfaz moderna.

## ✨ Características Principales

- **Control Remoto Completo**: Mouse, teclado, pantalla en tiempo real
- **Streaming MJPEG**: 30+ FPS en alta calidad con baja latencia
- **Live View**: Visualización en tiempo real del escritorio remoto
- **Captura de Pantalla**: Screenshots en alta resolución
- **Grabación de Video**: Grabar pantalla a MP4
- **Autenticación Segura**: JWT + 2FA opcional
- **Base de Datos**: SQLite (dev) o PostgreSQL (prod)
- **Interfaz Profesional**: Negro, blanco y cyan - diseño limpio sin emojis
- **Escalable**: Soporta múltiples dispositivos simultáneos

## 🚀 Inicio Rápido

### Requisitos
- Python 3.8+
- pip
- SQLite3 o PostgreSQL

### Instalación Local

```bash
# 1. Clonar repositorio
git clone https://github.com/tu-usuario/chaos.git
cd chaos

# 2. Crear ambiente virtual
python -m venv venv
source venv/bin/activate  # En Windows: venv\Scripts\activate

# 3. Instalar dependencias
pip install -r requirements.txt

# 4. Configurar variables de entorno
cp .env.example .env
# Editar .env con tus valores

# 5. Inicializar base de datos
python -c "from main import app, db; app.app_context().push(); db.create_all()"

# 6. Ejecutar servidor
python main.py
```

Acceder en: `http://localhost:8080`

**Credenciales por defecto:**
- Usuario: `admin`
- Contraseña: `admin`

---

## 📦 Estructura del Proyecto

```
chaos/
├── main.py                          # Punto de entrada
├── config.py                        # Configuración
├── requirements.txt                 # Dependencias Python
├── .env.example                     # Variables de entorno (ejemplo)
├── wsgi.py                          # Entry point para Gunicorn
│
├── database/
│   └── models.py                    # Modelos SQLAlchemy
│
├── app/
│   ├── auth/
│   │   ├── routes.py               # Rutas de autenticación
│   │   └── services.py             # Lógica de autenticación
│   ├── client/
│   │   └── routes.py               # Rutas de dispositivos
│   ├── remote/
│   │   └── routes.py               # Control remoto
│   └── generator/
│       └── routes.py               # Generador de binarios
│
├── remote_control.py               # Módulo de control (mouse, teclado, audio)
├── streaming_server.py             # Servidor MJPEG
├── streaming_routes.py             # Rutas de streaming
│
├── templates/                       # HTML
│   ├── base.html
│   ├── login.html
│   ├── devices.html
│   ├── explorer.html
│   ├── command.html
│   ├── generate.html
│   ├── remote_viewer_pro.html      # Visor profesional
│   └── ...
│
├── static/
│   ├── css/
│   │   ├── main_custom.css         # Tema principal (negro/blanco)
│   │   └── bootstrap.css
│   └── js/
│       └── app.js
│
├── docker-compose.yml              # Para Docker (opcional)
├── Dockerfile                       # Para Docker (opcional)
└── docs/
    ├── INSTALACION_REMOTE_CONTROL.md
    ├── INSTALACION_STREAMING_MJPEG.md
    ├── GUIA_HOSTING_PROFESIONAL.md
    └── API.md
```

---

## 🎮 Funcionalidades

### 1. Autenticación
- Login con usuario/contraseña
- JWT tokens
- Gestión de sesiones
- Cambio de contraseña

### 2. Dispositivos
- Registrar dispositivos remotos
- Listar dispositivos conectados
- Ver información del sistema
- Estado online/offline

### 3. Remote Control
- **Mouse**: Mover, click, double-click, arrastrar, scroll
- **Teclado**: Escribir, teclas especiales, hotkeys
- **Pantalla**: Captura, streaming en vivo
- **Audio**: Captura de audio en tiempo real

### 4. Streaming MJPEG
- Streaming de pantalla en alta calidad
- 30+ FPS configurables
- Compresión JPEG adaptativa
- Bajo uso de ancho de banda (2-5 Mbps)
- Múltiples streams simultáneos

### 5. File Management
- Upload/download de archivos
- Explorador de archivos remoto
- Gestión de directorios

### 6. Screenshots y Grabación
- Captura de pantalla en JPEG
- Grabación de video a MP4
- Descarga de archivos

---

## 🔧 Configuración

### Variables de Entorno (.env)

```bash
# Flask
FLASK_ENV=production
SECRET_KEY=tu_clave_super_segura_cambiar_esto

# Base de Datos
DATABASE_URL=sqlite:///chaos.db
# O PostgreSQL:
# DATABASE_URL=postgresql://user:password@localhost/chaos_db

# Server
PORT=8080
HOST=0.0.0.0

# Streaming
STREAM_FPS=30
STREAM_QUALITY=85
```

---

## 📡 Endpoints API

### Autenticación
```
POST   /auth               - Login
GET    /logout             - Logout
GET    /profile            - Ver perfil
POST   /profile            - Actualizar perfil
```

### Dispositivos
```
GET    /devices            - Listar dispositivos
POST   /devices            - Registrar dispositivo
GET    /devices/<id>       - Obtener dispositivo
```

### Control Remoto
```
GET    /screenshot/<id>    - Captura de pantalla
POST   /control/mouse/click - Click de mouse
POST   /control/keyboard/type - Escribir texto
```

### Streaming
```
GET    /stream/<id>/mjpeg  - Stream MJPEG
GET    /stream/<id>/frame  - Frame individual
GET    /stream/<id>/viewer - Visor integrado
GET    /stream/<id>/stats  - Estadísticas
```

---

## 🚀 Deployment en DigitalOcean

### Opción 1: Manual (Recomendado)

Seguir: `docs/GUIA_HOSTING_PROFESIONAL.md`

```bash
# En el servidor DigitalOcean:
git clone https://github.com/tu-usuario/chaos.git
cd chaos
chmod +x scripts/deploy.sh
./scripts/deploy.sh
```

### Opción 2: Docker

```bash
docker-compose up -d
# Acceder en: http://localhost:8080
```

### Opción 3: DigitalOcean App Platform

1. Conectar repositorio GitHub
2. Seleccionar rama `main`
3. DigitalOcean detectará `Dockerfile`
4. Deploy automático en minutos

---

## 📊 Requisitos de Sistema

### Mínimo (1-5 usuarios)
- 1 CPU
- 1GB RAM
- 10GB SSD
- Costo: $5-6/mes

### Recomendado (5-20 usuarios)
- 2 CPU
- 2GB RAM
- 50GB SSD
- Costo: $12-15/mes

### Enterprise (20+ usuarios)
- 4+ CPU
- 4GB+ RAM
- 100GB+ SSD
- Costo: $24+/mes

---

## 🔐 Seguridad

- ✅ Contraseñas con bcrypt
- ✅ JWT tokens con expiración
- ✅ HTTPS/TLS obligatorio en producción
- ✅ CORS restringido
- ✅ Rate limiting
- ✅ Validación de entrada
- ✅ Logs de auditoría

---

## 📚 Documentación

- [Instalación Completa](docs/GUIA_HOSTING_PROFESIONAL.md)
- [Remote Control](docs/INSTALACION_REMOTE_CONTROL.md)
- [Streaming MJPEG](docs/INSTALACION_STREAMING_MJPEG.md)
- [API Reference](docs/API.md)

---

## 🐛 Solucionar Problemas

### Streaming entrecortado
```bash
# Reducir FPS y calidad
/stream/DEVICE_ID/mjpeg?fps=20&quality=70
```

### Alto uso de CPU
```bash
# Ver estadísticas
curl http://localhost:8080/stream/DEVICE_ID/stats
```

### Base de datos no inicializa
```bash
rm chaos.db
python -c "from main import app, db; app.app_context().push(); db.create_all()"
```

---

## 🤝 Contribuir

Las contribuciones son bienvenidas. Por favor:

1. Fork el proyecto
2. Crear una rama (`git checkout -b feature/AmazingFeature`)
3. Commit cambios (`git commit -m 'Add AmazingFeature'`)
4. Push a la rama (`git push origin feature/AmazingFeature`)
5. Abrir un Pull Request

---

## 📝 Licencia

MIT License - Ver `LICENSE` para más detalles

---

## 📞 Soporte

- **Issues**: GitHub Issues
- **Email**: soporte@chaos.local
- **Documentación**: `/docs`

---

## 🙏 Agradecimientos

Desarrollado con:
- Flask - Web framework
- SQLAlchemy - ORM
- OpenCV - Procesamiento de imágenes
- MSS - Captura de pantalla
- PyAutoGUI - Control de periféricos

---

**Made with ❤️ by CHAOS Team**

⭐ Si te gusta, dale una star en GitHub
🚀 Sígueme para actualizaciones
