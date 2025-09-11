# 🚀 Docker Apache + PHP en Debian

Este proyecto muestra cómo crear una imagen Docker básica con **Apache2** y **PHP**, incluyendo un **usuario personalizado** dentro del contenedor.

En el PDF se describe el procedimiento para crear un contenedor Docker que incluye Apache2, PHP y un usuario personalizado. Se detallan las herramientas utilizadas, los pasos de instalación, la construcción de la imagen y las comprobaciones finales para validar el correcto funcionamiento del servidor web y del intérprete PHP dentro del contenedor.

---

## 📑 Índice
1. [Herramientas utilizadas](#herramientas-utilizadas)
2. [Introducción](#introduccion)
3. [Instalaciones previas](#instalaciones-previas)
4. [Procedimiento](#procedimiento)
5. [Comprobaciones finales](#comprobaciones-finales)

---

## 🛠️ Herramientas utilizadas
- Docker
- Debian Bookworm
- Apache2
- PHP
- Debootstrap

---

## 📝 Introducción
El objetivo es construir un contenedor que ejecute Apache con soporte para PHP y permita crear un usuario por defecto o personalizado durante la construcción de la imagen.

---

## ⚙️ Instalaciones previas
```bash
sudo apt install -y docker.io
sudo systemctl enable docker
sudo apt install debootstrap
```

---

## 🛠️ Procedimiento

1. **Creación de la jaula** Debian 12 (Bookworm):
   ```bash
   sudo mkdir /srv/jaula 
   sudo debootstrap bookworm /srv/jaula http://deb.debian.org/debian/
   ```

2. **Montaje de sistemas de archivos** necesarios:
   ```bash
   sudo mount --bind /dev /srv/jaula/dev
   sudo mount -t proc /proc /srv/jaula/proc
   sudo mount -t sysfs /sys /srv/jaula/sys
   ```
   
3. **Preparación de la construcción de Docker**:
   ```bash
   mkdir ~/docker-jaula
   sudo cp -a /srv/jaula/. ~/docker-jaula/
   ```
   
4. **Creación del Dockerfile**
   ```bash
   cd /srv/jaula
   sudo nano Dockerfile
   ```
   
   ```bash
   FROM scratch

   COPY . /

   ARG USERNAME=usuario
   ARG PASSWORD=usuaria
   
   RUN apt-get update && \
       apt-get install -y apache2 php libapache2-mod-php sudo && \
       apt-get clean && \
       useradd -m -s /bin/bash $USERNAME && \
       echo "$USERNAME:$PASSWORD" | chpasswd && \
       adduser $USERNAME sudo
   
   COPY index.php /var/www/html/index.php
   
   EXPOSE 80
   
   CMD ["apachectl", "-D", "FOREGROUND"]
   ```

5. **Creación del archivo index.php**:
   ```bash
   sudo nano index.php
   ```

   ```bash
   <?php
   phpinfo();
   ?>
   ```

6. **Construir imagen** con usuario por defecto:
   ```bash
   docker build -t apache-php-jaula .
   ```

7. **Ejecutar contenedor**:
   ```bash
   docker run -d -p 8080:80 --name contenedor-web apache-php-jaula
   ```

   
---

## ✅ Comprobaciones finales

- Acceder a **Apache**:  
  👉 http://localhost:8080

- Acceder a **PHP**:  
  👉 http://localhost:8080/index.php

- **Comprobar usuario por defecto** dentro del contenedor:
  ```bash
  docker exec -it contenedor-web bash
  cat /etc/passwd
  ```

- **Construir imagen** con usuario personalizado:
   ```bash
   docker build --build-arg USERNAME=nombre --build-arg PASSWORD=password -t apache-php-jaula .
   ```

- **Comprobar usuario personalizado** dentro del contenedor:
  ```bash
  docker exec -it contenedor-web bash
  cat /etc/passwd
  ```

---

📂 Para ver el informe completo con capturas consulta el pdf [`Contenedor-Docker-básico.pdf`](./docs/Contenedor-Docker-basico.pdf).
