# Guía Completa: GitHub → DigitalOcean

Pasos para subir CHAOS a GitHub y desplegarlo en DigitalOcean.

---

## 📋 Paso 1: Preparar Repositorio Local

### 1.1 Inicializar Git

```bash
cd /ruta/a/chaos

# Inicializar repositorio
git init

# Agregar todos los archivos
git add .

# Commit inicial
git commit -m "Initial commit: CHAOS Remote Administration Tool"
```

### 1.2 Verificar .gitignore

```bash
# Asegurar que .gitignore existe
cat .gitignore

# Debe incluir:
# - .env (nunca subir contraseñas)
# - venv/
# - __pycache__/
# - *.db (base de datos local)
# - logs/
```

---

## 🐙 Paso 2: Crear Repositorio en GitHub

### 2.1 Ir a GitHub

```
1. Abrir https://github.com/new
2. Llenar datos:
   - Repository name: chaos
   - Description: Remote Administration Tool
   - Public (si quieres que sea visible)
   - Crear README (No, ya lo tenemos)
3. Click en "Create repository"
```

### 2.2 Conectar Repositorio Local

```bash
# Copiar la URL HTTPS de tu repositorio
# (Algo como: https://github.com/tu-usuario/chaos.git)

cd /ruta/a/chaos

# Agregar remote
git remote add origin https://github.com/tu-usuario/chaos.git

# Cambiar rama a main
git branch -M main

# Push inicial
git push -u origin main
```

### 2.3 Verificar en GitHub

```
1. Ir a https://github.com/tu-usuario/chaos
2. Deberías ver todos tus archivos
3. Si ves .env, eliminar (nunca subir secrets)
```

---

## 🚀 Paso 3: DigitalOcean - Crear Droplet

### 3.1 Crear Cuenta

```
1. Ir a https://cloud.digitalocean.com/
2. Registrarse con email
3. Agregar método de pago (Tarjeta)
4. Verificar email
```

### 3.2 Generar SSH Key (IMPORTANTE)

**En tu computadora (NO en DigitalOcean aún):**

```bash
# Generar SSH key
ssh-keygen -t ed25519 -f ~/.ssh/digitalocean_chaos -N ""

# Ver public key
cat ~/.ssh/digitalocean_chaos.pub

# Copiar todo el contenido (va a ser algo como):
# ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAA... user@machine
```

### 3.3 Crear Droplet

```
1. En DigitalOcean, click "Create" → "Droplets"

2. Seleccionar:
   - Region: Miami, Toronto o São Paulo
   - Image: Ubuntu 22.04 LTS
   - Plan: $6/mes (1GB RAM) o $12/mes (2GB RAM)
   
3. SSH Keys:
   - Click "New SSH Key"
   - Nombre: chaos-key
   - Paste tu public key
   - Add SSH Key
   - Seleccionarlo
   
4. Hostname: chaos-server

5. Click "Create Droplet"

6. Esperar 2-3 minutos
```

### 3.4 Copiar IP del Droplet

```
Verás: "Your Droplet is ready!"
IP: XXX.XXX.XXX.XXX (copiar esta)
```

---

## 🔑 Paso 4: Conectarse al Servidor

### 4.1 SSH al Servidor

```bash
# Conectar (reemplazar XXX.XXX.XXX.XXX con tu IP)
ssh -i ~/.ssh/digitalocean_chaos root@XXX.XXX.XXX.XXX

# Responder "yes" a "Are you sure?" la primera vez
```

### 4.2 Cambiar Contraseña Root (Opcional)

```bash
passwd
# Ingresar nueva contraseña
```

### 4.3 Crear Usuario No-Root

```bash
# Crear usuario
useradd -m -s /bin/bash chaos

# Agregar a grupo sudo
usermod -aG sudo chaos

# Cambiar contraseña
passwd chaos

# Logout y reconnect como 'chaos'
exit
ssh -i ~/.ssh/digitalocean_chaos chaos@XXX.XXX.XXX.XXX
```

---

## 📥 Paso 5: Descargar desde GitHub

### 5.1 Clonar Repositorio

```bash
# En el servidor, como usuario 'chaos'

cd /opt
sudo git clone https://github.com/tu-usuario/chaos.git
sudo chown -R chaos:chaos chaos
cd chaos
```

### 5.2 Dar Permisos

```bash
chmod +x deploy.sh
ls -la deploy.sh  # Debe mostrar: -rwxr-xr-x
```

---

## ⚙️ Paso 6: Ejecutar Script de Deploy

### 6.1 Instalar TODO Automáticamente

```bash
# Ejecutar script (demora ~5-10 minutos)
sudo ./deploy.sh

# Responder "yes" cuando pregunte
```

El script hace automáticamente:
- ✅ Actualiza sistema
- ✅ Instala dependencias
- ✅ Configura PostgreSQL
- ✅ Crea ambiente Python
- ✅ Instala paquetes
- ✅ Configura Supervisor
- ✅ Configura Nginx
- ✅ Abre Firewall

### 6.2 Esperar Finalización

```
Verás al final:
═══════════════════════════════════════
      INSTALACIÓN COMPLETADA
═══════════════════════════════════════

ACCESO:
  URL: http://XXX.XXX.XXX.XXX
  Usuario: admin
  Contraseña: admin
```

---

## 🌐 Paso 7: Acceder a CHAOS

### 7.1 En el Navegador

```
http://XXX.XXX.XXX.XXX

Login:
- Usuario: admin
- Contraseña: admin
```

### 7.2 Cambiar Contraseña Admin

```
1. Login con admin/admin
2. Ir a Settings
3. Cambiar contraseña
4. Guardar
```

---

## 🔐 Paso 8: Configurar Dominio Personalizado (Opcional)

### 8.1 Registrar Dominio

```
Proveedores: GoDaddy, Namecheap, Google Domains, Cloudflare
Costo: $10-15/año
```

### 8.2 Apuntar Dominio a DigitalOcean

```
En tu proveedor de dominio:
Crear registro A:
- Host: @ (o el dominio)
- Value: XXX.XXX.XXX.XXX (IP del Droplet)
- TTL: 3600

Esperar 24 horas para que propague
```

### 8.3 Configurar SSL (HTTPS)

```bash
# En el servidor (como usuario 'chaos')
sudo certbot certonly --nginx -d tu_dominio.com

# Seguir instrucciones
# Elegir opción 1 (create new account)

# Nginx se configura automáticamente
sudo systemctl restart nginx
```

---

## 📊 Verificar Instalación

### Ver Estado de Servicios

```bash
# Ver CHAOS
sudo supervisorctl status chaos

# Ver Nginx
sudo systemctl status nginx

# Ver PostgreSQL
sudo systemctl status postgresql
```

### Ver Logs

```bash
# CHAOS
sudo tail -f /var/log/chaos/out.log

# Errores
sudo tail -f /var/log/chaos/err.log

# Nginx
sudo tail -f /var/log/nginx/error.log
```

### Pruebas

```bash
# Health check
curl http://XXX.XXX.XXX.XXX/health

# API test
curl http://XXX.XXX.XXX.XXX/devices
```

---

## 🔄 Paso 9: Actualizar desde GitHub

Cuando hayas hecho cambios locales y quieras subirlos:

### 9.1 En tu Computadora

```bash
cd /ruta/a/chaos

# Hacer cambios...
# Editar archivos...

# Commit
git add .
git commit -m "Descripción de cambios"

# Push a GitHub
git push origin main
```

### 9.2 En el Servidor DigitalOcean

```bash
cd /opt/chaos

# Descargar cambios
sudo git pull origin main

# Reiniciar servicio
sudo supervisorctl restart chaos
```

---

## 🐛 Solucionar Problemas

### CHAOS no inicia

```bash
# Ver error
sudo tail -f /var/log/chaos/err.log

# Reiniciar
sudo supervisorctl restart chaos

# Ver estado
sudo supervisorctl status chaos
```

### Nginx error

```bash
# Verificar configuración
sudo nginx -t

# Reiniciar
sudo systemctl restart nginx

# Ver logs
sudo tail -f /var/log/nginx/error.log
```

### BD no conecta

```bash
# Verificar PostgreSQL
sudo systemctl status postgresql

# Ver usuarios
sudo -u postgres psql -c "\du"

# Reconectar
python -c "from main import app, db; app.app_context().push(); db.create_all()"
```

---

## 📈 Monitoreo

### Instalar Herramientas

```bash
# Monitoreo de recursos
sudo apt install htop

# Ver en tiempo real
htop

# Red
nethogs

# Logs
journalctl -u supervisor -f
```

---

## 🔒 Seguridad Final

```bash
# 1. Cambiar SSH port (opcional)
# 2. Configurar fail2ban (optional)
# 3. Hacer backups
# 4. Cambiar contraseña admin
# 5. Habilitar 2FA
```

---

## ✅ Checklist Final

- [ ] Repositorio en GitHub
- [ ] Droplet creado en DigitalOcean
- [ ] SSH key configurada
- [ ] Script deploy ejecutado
- [ ] CHAOS accesible en http://IP
- [ ] Login funciona (admin/admin)
- [ ] Contraseña admin cambiada
- [ ] Dominio personalizado (opcional)
- [ ] SSL configurado (opcional)
- [ ] Backups configurados

---

## 📞 Ayuda

Si algo no funciona:

```bash
# Ver logs detallados
sudo tail -100 /var/log/chaos/out.log

# Reiniciar todo
sudo supervisorctl restart chaos
sudo systemctl restart nginx
sudo systemctl restart postgresql

# Verificar conectividad
curl http://localhost:8080/health
```

---

**¡Listo! Ahora tienes CHAOS en producción** 🚀

Accede desde cualquier lugar en:
```
http://tu_dominio.com
o
http://XXX.XXX.XXX.XXX
```
