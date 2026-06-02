#!/bin/bash

# ============================================
# CHAOS - Automatic Deployment Script
# Para DigitalOcean
# ============================================

set -e

echo "╔════════════════════════════════════════╗"
echo "║  CHAOS - Instalación Automática        ║"
echo "║  DigitalOcean                          ║"
echo "╚════════════════════════════════════════╝"
echo ""

# ============================================
# 1. Update System
# ============================================

echo "[1/10] Actualizando sistema..."
sudo apt update
sudo apt upgrade -y

# ============================================
# 2. Install Dependencies
# ============================================

echo "[2/10] Instalando dependencias..."
sudo apt install -y \
    python3.10 \
    python3.10-venv \
    python3.10-dev \
    python3-pip \
    postgresql \
    postgresql-contrib \
    nginx \
    git \
    curl \
    supervisor \
    certbot \
    python3-certbot-nginx \
    build-essential \
    libssl-dev \
    libffi-dev \
    libatlas-base-dev \
    libjasper-dev \
    libtiff5-dev \
    libharfbuzz0b \
    libwebp6 \
    libhdf5-dev \
    portaudio19-dev

# ============================================
# 3. PostgreSQL Setup
# ============================================

echo "[3/10] Configurando PostgreSQL..."
sudo -u postgres psql << EOF
CREATE DATABASE IF NOT EXISTS chaos_db;
CREATE USER IF NOT EXISTS chaos_user WITH PASSWORD 'chaos_password';
ALTER ROLE chaos_user SET client_encoding TO 'utf8';
ALTER ROLE chaos_user SET default_transaction_isolation TO 'read committed';
ALTER ROLE chaos_user SET default_transaction_deferrable TO on;
GRANT ALL PRIVILEGES ON DATABASE chaos_db TO chaos_user;
EOF

echo "✓ PostgreSQL configurado"

# ============================================
# 4. Create App Directory
# ============================================

echo "[4/10] Configurando directorios..."
cd /opt

if [ -d "chaos" ]; then
    echo "Directorio chaos ya existe, actualizando..."
    cd chaos
    git pull origin main
else
    echo "Clonando repositorio..."
    git clone https://github.com/tu-usuario/chaos.git
    cd chaos
fi

# ============================================
# 5. Create Python Environment
# ============================================

echo "[5/10] Creando ambiente Python..."
if [ ! -d "venv" ]; then
    python3.10 -m venv venv
fi

source venv/bin/activate
pip install --upgrade pip
pip install -r requirements.txt
pip install gunicorn psycopg2-binary

echo "✓ Ambiente Python configurado"

# ============================================
# 6. Configure Environment
# ============================================

echo "[6/10] Configurando variables de entorno..."
if [ ! -f ".env" ]; then
    cp .env.example .env
    
    # Generar SECRET_KEY
    SECRET_KEY=$(python3 -c 'import secrets; print(secrets.token_urlsafe(32))')
    sed -i "s/cambiar-esto-en-produccion-con-clave-segura-32caracteres/$SECRET_KEY/" .env
    
    # Configurar PostgreSQL
    sed -i 's|sqlite:///chaos.db|postgresql://chaos_user:chaos_password@localhost:5432/chaos_db|' .env
fi

chmod 600 .env
echo "✓ Variables de entorno configuradas"

# ============================================
# 7. Initialize Database
# ============================================

echo "[7/10] Inicializando base de datos..."
python -c "from main import app, db; app.app_context().push(); db.create_all()"
echo "✓ Base de datos inicializada"

# ============================================
# 8. Supervisor Configuration
# ============================================

echo "[8/10] Configurando Supervisor..."
sudo tee /etc/supervisor/conf.d/chaos.conf > /dev/null << EOF
[program:chaos]
directory=/opt/chaos
command=/opt/chaos/venv/bin/gunicorn --worker-class eventlet -w 1 --bind 127.0.0.1:8000 wsgi:app
user=www-data
autostart=true
autorestart=true
redirect_stderr=true
stdout_logfile=/var/log/chaos/out.log
stopasgroup=true
killasgroup=true
EOF

sudo mkdir -p /var/log/chaos
sudo chown www-data:www-data /var/log/chaos
sudo chown -R www-data:www-data /opt/chaos

sudo supervisorctl reread
sudo supervisorctl update
sudo supervisorctl start chaos
echo "✓ Supervisor configurado"

# ============================================
# 9. Nginx Configuration
# ============================================

echo "[9/10] Configurando Nginx..."
sudo tee /etc/nginx/sites-available/chaos > /dev/null << 'NGINX'
upstream chaos {
    server 127.0.0.1:8000;
}

server {
    listen 80;
    server_name _;
    client_max_body_size 100M;

    location / {
        proxy_pass http://chaos;
        proxy_http_version 1.1;
        proxy_set_header Upgrade $http_upgrade;
        proxy_set_header Connection "upgrade";
        proxy_set_header Host $host;
        proxy_set_header X-Real-IP $remote_addr;
        proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
        proxy_set_header X-Forwarded-Proto $scheme;
        proxy_buffering off;
        proxy_request_buffering off;
    }

    location ~ ^/stream/.*/mjpeg$ {
        proxy_pass http://chaos;
        proxy_set_header Host $host;
        proxy_buffering off;
        proxy_request_buffering off;
        chunked_transfer_encoding off;
        add_header Cache-Control "no-cache, no-store, must-revalidate";
    }
}
NGINX

sudo ln -sf /etc/nginx/sites-available/chaos /etc/nginx/sites-enabled/
sudo rm -f /etc/nginx/sites-enabled/default
sudo nginx -t
sudo systemctl restart nginx
echo "✓ Nginx configurado"

# ============================================
# 10. Firewall Setup
# ============================================

echo "[10/10] Configurando Firewall..."
sudo ufw allow 22/tcp
sudo ufw allow 80/tcp
sudo ufw allow 443/tcp
sudo ufw --force enable
echo "✓ Firewall configurado"

# ============================================
# Summary
# ============================================

echo ""
echo "╔════════════════════════════════════════╗"
echo "║      INSTALACIÓN COMPLETADA            ║"
echo "╚════════════════════════════════════════╝"
echo ""
echo "ACCESO:"
echo "  URL: http://$(hostname -I | awk '{print $1}')"
echo "  Usuario: admin"
echo "  Contraseña: admin"
echo ""
echo "LOGS:"
echo "  tail -f /var/log/chaos/out.log"
echo ""
echo "PRÓXIMOS PASOS:"
echo "  1. Agregar dominio personalizado"
echo "  2. Configurar SSL con certbot:"
echo "     sudo certbot certonly --nginx -d tu_dominio.com"
echo "  3. Ver estado: sudo supervisorctl status"
echo ""
echo "Instalación completada con éxito! 🚀"
