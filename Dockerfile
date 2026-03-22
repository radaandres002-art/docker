# Usamos una versión ligera de Python
FROM python:3.9-slim

# Instalamos JupyterLab
RUN pip install jupyterlab

# Creamos un directorio de trabajo
WORKDIR /app

# Exponemos el puerto que usa Render por defecto
EXPOSE 8080

# Comando para arrancar JupyterLab
# --ip=0.0.0.0 permite conexiones externas
# --port=8080 es el puerto que espera Render
# --no-browser porque es un servidor
# --AllowRoot necesario en algunos contenedores
# --NotebookApp.token=''  ESTO ES CLAVE: quita la contraseña para que puedas entrar directo
CMD ["jupyter", "lab", "--ip=0.0.0.0", "--port=8080", "--no-browser", "--allow-root", "--NotebookApp.token=''", "--NotebookApp.password=''"]
