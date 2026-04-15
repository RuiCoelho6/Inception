*This project has been created as part of the 42 curriculum by rpires-c.*

---

# 🐳 Inception

## 📝 Description

This project sets up a small web infrastructure using **Docker Compose** inside a virtual machine. It runs a **WordPress** website backed by a **MariaDB** database, served through an **NGINX** web server with HTTPS only.

### 🏗️ Infrastructure Overview

* **NGINX** — the only entry point, listens on port 443 with TLSv1.2/TLSv1.3 only
* **WordPress + php-fpm** — the web application, communicates with NGINX on port 9000
* **MariaDB** — the database, communicates with WordPress on port 3306

All containers run on a private Docker network and data persists via named volumes.

---

## 🔍 Design Choices

### Virtual Machines vs Docker
A VM virtualizes an entire operating system including its kernel, making it heavy and slow to start. Docker containers share the host kernel and only isolate the application layer, making them much lighter and faster.

### Secrets vs Environment Variables
Environment variables are visible to all processes in the container and can leak through logs or inspection. Docker secrets are mounted as files in `/run/secrets/` and are only accessible to the specific service that needs them, making them safer for passwords.

### Docker Network vs Host Network
Host network mode makes the container share the host's network directly, removing isolation. A Docker bridge network creates a private internal network where containers communicate by name without unnecessarily exposing ports to the outside world.

### Docker Volumes vs Bind Mounts
Bind mounts link a specific host path directly to the container. Named volumes are managed by Docker and are more portable. This project uses named volumes configured to store data at `/home/rpires-c/data`.

---

## ⚙️ Instructions

### ✅ Requirements

* A Virtual Machine running Debian 12
* Docker and Docker Compose installed
* `rpires-c.42.fr` pointing to `127.0.0.1` in `/etc/hosts`:

```sh
echo "127.0.0.1 rpires-c.42.fr" | sudo tee -a /etc/hosts
```

---

### 🔨 Setup

```sh
git clone <your-repo-url>
cd inception

# create the secrets files
echo "yourpassword" > secrets/db_password.txt
echo "yourrootpassword" > secrets/db_root_password.txt
echo "WP_ADMIN_USER=wpmaster
WP_ADMIN_PASSWORD=adminpassword" > secrets/credentials.txt

# edit the environment file
nano srcs/.env
DOMAIN_NAME=rpires-c.42.fr
MYSQL_DATABASE=wordpress
MYSQL_USER=wpuser
WP_ADMIN_USER=wpmaster
WP_ADMIN_EMAIL=admin@rpires-c.42.fr
WP_USER=wpeditor
WP_USER_EMAIL=editor@rpires-c.42.fr
```

---

## 🛠️ Makefile Rules

```sh
make        # Build and start all containers
make up     # Start containers without rebuilding
make down   # Stop and remove containers
make build  # Rebuild all images
make fclean # Stop containers, remove images, volumes and data
make re     # Rebuild everything from scratch
```

---

### 🌐 Access

* **Website**: `https://rpires-c.42.fr`
* **Admin panel**: `https://rpires-c.42.fr/wp-admin`

> Your browser will warn about the self-signed certificate — click **Advanced** then **Accept the risk and continue**.

---

## 📚 Resources

### 🐳 Docker

* [Docker documentation](https://docs.docker.com/)
* [Docker Compose documentation](https://docs.docker.com/compose/)
* [PID 1 in Docker — best practices](https://cloud.google.com/architecture/best-practices-for-building-containers#signal-handling)
* [Dockerfile best practices](https://docs.docker.com/develop/develop-images/dockerfile_best-practices/)

### 🌐 Services

* [NGINX documentation](https://nginx.org/en/docs/)
* [WordPress CLI documentation](https://wp-cli.org/)
* [MariaDB documentation](https://mariadb.com/kb/en/)
* [php-fpm documentation](https://www.php.net/manual/en/install.fpm.php)

---

## 🤖 AI Usage Statement

Artificial Intelligence (LLMs) was used **strategically** during development:

* **Concept clarification**
  Help understanding Docker networking, volumes, and PID 1 behavior

* **Debugging assistance**
  Helped interpret container errors and script issues


❗ **Important:**
All AI-generated content was reviewed, tested, and fully understood before being included in the project.

---
