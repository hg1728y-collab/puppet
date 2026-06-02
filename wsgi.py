"""
WSGI Entry Point for Gunicorn
Producción
"""

import os
from main import app, socketio

# Asegurar que está en modo producción
if not os.getenv('FLASK_ENV'):
    os.environ['FLASK_ENV'] = 'production'

if __name__ == "__main__":
    # Para desarrollo local
    socketio.run(app, debug=False)
else:
    # Para Gunicorn
    application = app
