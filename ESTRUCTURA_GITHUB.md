# Estructura Completa de Archivos para GitHub

Esta es la estructura completa que debes tener en tu repositorio de GitHub.

---

## 📁 Estructura de Directorios

```
chaos/
│
├── 📄 ARCHIVO RAÍZ (Root level)
│   ├── main.py                      ⭐ CRÍTICO
│   ├── config.py                    ⭐ CRÍTICO
│   ├── wsgi.py                      ⭐ Producción
│   ├── requirements.txt             ⭐ CRÍTICO
│   ├── .env.example                 ⭐ CRÍTICO (nunca subir .env)
│   ├── .gitignore                   ⭐ CRÍTICO
│   ├── Dockerfile                   ⭐ Para Docker
│   ├── docker-compose.yml           ⭐ Para Docker
│   ├── deploy.sh                    ⭐ Script automático DigitalOcean
│   ├── README.md                    ⭐ Documentación principal
│   └── LICENSE                      (Opcional)
│
├── 📁 database/
│   ├── __init__.py
│   └── models.py                    ⭐ Modelos SQLAlchemy
│
├── 📁 app/
│   ├── __init__.py
│   ├── auth/
│   │   ├── __init__.py
│   │   ├── routes.py                ⭐ Rutas de login
│   │   └── services.py              ⭐ Lógica de autenticación
│   ├── client/
│   │   ├── __init__.py
│   │   └── routes.py                ⭐ Rutas de dispositivos
│   ├── remote/
│   │   ├── __init__.py
│   │   └── routes.py                ⭐ Rutas de control remoto
│   ├── generator/
│   │   ├── __init__.py
│   │   └── routes.py                ⭐ Generador de binarios
│   └── utils/
│       ├── __init__.py
│       └── helpers.py               (Utilidades)
│
├── 📁 templates/
│   ├── base.html                    ⭐ Template base
│   ├── login.html                   ⭐ Login
│   ├── devices.html                 ⭐ Lista de dispositivos
│   ├── explorer.html                ⭐ Explorador de archivos
│   ├── command.html                 ⭐ Terminal remota
│   ├── generate.html                ⭐ Generador
│   ├── remote_viewer_pro.html       ⭐ Visor remoto profesional
│   ├── settings.html                (Configuración)
│   └── profile.html                 (Perfil)
│
├── 📁 static/
│   ├── css/
│   │   ├── main_custom.css          ⭐ Tema profesional (negro/blanco)
│   │   └── bootstrap.css            (Framework)
│   ├── js/
│   │   ├── app.js                   (Lógica general)
│   │   └── jquery.js                (Si lo usas)
│   └── images/
│       └── (logos, iconos)
│
├── 📁 docs/
│   ├── README.md                    (Este archivo)
│   ├── INSTALACION_REMOTE_CONTROL.md
│   ├── INSTALACION_STREAMING_MJPEG.md
│   ├── GUIA_HOSTING_PROFESIONAL.md
│   ├── GUIA_GITHUB_Y_DIGITALOCEAN.md
│   └── API.md                       (Referencia API)
│
├── 📁 scripts/
│   ├── deploy.sh                    ⭐ Deploy automático
│   ├── backup.sh                    (Backups)
│   └── init_db.sh                   (Inicializar BD)
│
├── 📁 migrations/
│   └── (Alembic - si usas)
│
├── 📁 logs/ (NO subir a Git)
│   └── .gitkeep
│
├── 📁 uploads/ (NO subir a Git)
│   └── .gitkeep
│
└── 📁 downloads/ (NO subir a Git)
    └── .gitkeep
```

---

## ⭐ Archivos CRÍTICOS (Deben estar en raíz)

### 1. **main.py** ✅
```python
# Punto de entrada de la aplicación
# Inicializa Flask, SQLAlchemy, SocketIO, etc.
```

### 2. **config.py** ✅
```python
# Configuración por entorno (dev, prod, test)
# Variables de conexión a BD, JWT, etc.
```

### 3. **requirements.txt** ✅
```
Flask==2.3.3
Flask-SQLAlchemy==3.0.5
Flask-Login==0.6.2
Flask-JWT-Extended==4.5.2
Flask-SocketIO==5.3.4
... (todas las dependencias)
```

### 4. **.env.example** ✅
```bash
# Template de variables de entorno
# NUNCA subir .env real (tiene contraseñas)
FLASK_ENV=production
SECRET_KEY=cambiar-esto
DATABASE_URL=postgresql://user:pass@localhost/chaos
```

### 5. **.gitignore** ✅
```
# Archivos a NO incluir en Git
.env          # Nunca subir!
venv/
__pycache__/
*.db
logs/
uploads/
```

### 6. **Dockerfile** ✅
```dockerfile
# Para desplegar en Docker o DigitalOcean App Platform
FROM python:3.10-slim
...
```

### 7. **deploy.sh** ✅
```bash
#!/bin/bash
# Script automático para DigitalOcean
# Instala todo en 10 minutos
```

### 8. **README.md** ✅
```markdown
# CHAOS - Remote Administration Tool
...
```

---

## 📊 Archivos por Carpeta

### database/
```
models.py          ← Todos tus modelos SQLAlchemy
```

### app/auth/
```
routes.py          ← Rutas: /login, /logout, /profile
services.py        ← Lógica: crear usuarios, JWT, etc.
```

### app/client/
```
routes.py          ← Rutas: /devices, /command, /shell
```

### app/remote/
```
routes.py          ← Rutas: /control/mouse, /control/keyboard
```

### app/generator/
```
routes.py          ← Rutas: /generate
```

### templates/
```
base.html              ← Extendido por otros
login.html             ← Página de login
devices.html           ← Lista de dispositivos
remote_viewer_pro.html ← Visor de remote control
```

### static/css/
```
main_custom.css    ← Tema profesional negro/blanco
```

### docs/
```
README.md          ← Esta estructura
INSTALACION_*.md   ← Guías de instalación
GUIA_*.md          ← Guías completas
API.md             ← Documentación de endpoints
```

---

## 🔒 Archivos que NO Deben Estar en Git

```
❌ .env                  (Tiene contraseñas)
❌ .env.local
❌ venv/                 (Ambiente virtual)
❌ __pycache__/
❌ *.db                  (Base de datos local)
❌ *.log                 (Logs)
❌ logs/
❌ uploads/
❌ downloads/
❌ recordings/
❌ .vscode/              (Configuración IDE)
❌ .idea/
❌ *.pyc
```

---

## 📋 Pasos para Crear Estructura en GitHub

### 1. En tu computadora:

```bash
# Crear directorio
mkdir chaos
cd chaos

# Inicializar git
git init

# Copiar archivos (están en /home/claude/outputs):
# - main.py
# - config.py
# - requirements.txt
# - .env.example
# - .gitignore
# - Dockerfile
# - docker-compose.yml
# - deploy.sh
# - README.md
# - wsgi.py

# Crear carpetas
mkdir -p app/{auth,client,remote,generator,utils}
mkdir -p database
mkdir -p templates
mkdir -p static/{css,js}
mkdir -p docs
mkdir -p scripts
mkdir -p logs uploads downloads recordings

# Crear __init__.py en app/
touch app/__init__.py
touch database/__init__.py

# Copiar archivos Python en cada carpeta
# (routes.py, services.py, models.py, etc.)

# Commit inicial
git add .
git commit -m "Initial commit: CHAOS RAT - Remote Administration Tool"
```

### 2. En GitHub:

```
1. Ir a https://github.com/new
2. Repository name: chaos
3. Create repository
4. Copiar URL HTTPS
```

### 3. Conectar y Push:

```bash
# Agregar remote
git remote add origin https://github.com/tu-usuario/chaos.git

# Cambiar rama
git branch -M main

# Push
git push -u origin main
```

---

## 🎯 Checklist GitHub

- [ ] main.py ✅
- [ ] config.py ✅
- [ ] wsgi.py ✅
- [ ] requirements.txt ✅
- [ ] .env.example ✅ (NO .env)
- [ ] .gitignore ✅
- [ ] Dockerfile ✅
- [ ] docker-compose.yml ✅
- [ ] deploy.sh ✅ (ejecutable)
- [ ] README.md ✅
- [ ] app/ con todas las carpetas ✅
- [ ] templates/ ✅
- [ ] static/ ✅
- [ ] docs/ ✅
- [ ] database/models.py ✅

---

## 🚀 Deploy desde GitHub

Una vez en GitHub:

```bash
# En DigitalOcean
git clone https://github.com/tu-usuario/chaos.git
cd chaos
chmod +x deploy.sh
sudo ./deploy.sh

# ¡Listo en 10 minutos!
```

---

## 📝 Nombres de Archivo (Importantes)

```
✅ Correcto
- requirements.txt
- .gitignore
- .env.example
- Dockerfile
- docker-compose.yml
- deploy.sh
- wsgi.py

❌ Incorrecto
- requirements file
- gitignore
- environment.example
- Dockerfil
- requirements (sin .txt)
```

---

**¡Tu estructura está lista para GitHub!** 🎉
