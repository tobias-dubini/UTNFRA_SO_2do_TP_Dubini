# Imagen base
FROM debian:latest

# Información
LABEL maintainer="tobiasdubini"
LABEL version="1.0"
LABEL description="2do Parcial - Arquitectura y SO - Tobias Dubini"

# Copiar el archivo de datos al contenedor
COPY data.txt /data/alumno.txt

# Comando que se ejecutará al correr el contenedor
CMD ["cat", "/data/alumno.txt"]

