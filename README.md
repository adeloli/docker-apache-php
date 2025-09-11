# 🚀 Docker Apache + PHP en Debian

Este proyecto muestra cómo crear una imagen Docker básica con **Apache2** y **PHP**, incluyendo un **usuario personalizado** dentro del contenedor.

En el PDF se describe el procedimiento para crear un contenedor Docker que incluye Apache2, PHP y un usuario personalizado. Se detallan las herramientas utilizadas, los pasos de instalación, la construcción de la imagen y las comprobaciones finales para validar el correcto funcionamiento del servidor web y del intérprete PHP dentro del contenedor.
---

## 📑 Índice
1. [Herramientas utilizadas](#-herramientas-utilizadas)
2. [Introducción](#-introducción)
3. [Instalaciones previas](#-instalaciones-previas)
4. [Procedimiento](#-procedimiento)
5. [Comprobaciones finales](#-comprobaciones-finales)

---

## 🔧 Herramientas utilizadas
- Docker
- Debian Bookworm
- Apache2
- PHP
- Sudo

---

## 📝 Introducción
El objetivo es construir un contenedor que ejecute Apache con soporte para PHP y permita crear un usuario por defecto o personalizado durante la construcción de la imagen.

---

## ⚙️ Instalaciones previas
```bash
sudo apt install -y docker.io
sudo systemctl enable docker
```

---

## 🛠️ Procedimiento

1. **Construir imagen** con usuario por defecto:
   ```bash
   docker build -t apache-php-jaula .
   ```

2. **Construir imagen** con usuario personalizado:
   ```bash
   docker build --build-arg USERNAME=alberto --build-arg PASSWORD=123hola -t apache-php-jaula .
   ```

3. **Ejecutar contenedor**:
   ```bash
   docker run -d -p 8080:80 --name contenedor-web apache-php-jaula
   ```

---

## ✅ Comprobaciones finales

- Acceder a **Apache**:  
  👉 http://localhost:8080

- Acceder a **PHP**:  
  👉 http://localhost:8080/index.php

- Comprobar usuario dentro del contenedor:
  ```bash
  docker exec -it contenedor-web bash
  cat /etc/passwd
  ```

---

📂 Para ver el informe completo con capturas consulta el pdf [`Contenedor Docker básico.pdf`](./docs/Contenedor Docker básico.pdf).
