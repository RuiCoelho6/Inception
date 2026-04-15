# 🛠️ Developer Documentation

## ✅ Prerequisites

* A Virtual Machine running Debian 12
* Docker and Docker Compose installed
* Git installed
* `rpires-c.42.fr` added to `/etc/hosts`:

```sh
echo "127.0.0.1 rpires-c.42.fr" | sudo tee -a /etc/hosts
```

---

## 🔧 Setting up the environment from scratch

### 1. Create the secrets files

```sh
echo "yourpassword" > secrets/db_password.txt
echo "yourrootpassword" > secrets/db_root_password.txt
echo "WP_ADMIN_USER=wpmaster
WP_ADMIN_PASSWORD=adminpass" > secrets/credentials.txt
```

### 2. Create the `.env` file at `srcs/.env`

```env
# the domain name that will point to your website
DOMAIN_NAME=rpires-c.42.fr

# database configuration (No passwords here!)
MYSQL_DATABASE=wordpress
MYSQL_USER=wpuser

# wordpress admin account (No passwords here!)
WP_ADMIN_USER=wpmaster
WP_ADMIN_EMAIL=admin@rpires-c.42.fr

# wordpress regular user
WP_USER=wpeditor
WP_USER_EMAIL=editor@rpires-c.42.fr
```

---

## 🔨 Building and launching the project

```sh
# build all images and start all containers
make

# start all containers
make up

# rebuild everything from scratch
make re
```

---

## 🐳 Managing containers and volumes

```sh
# see running containers
docker ps

# see logs for a specific container
docker logs mariadb
docker logs wordpress
docker logs nginx

# open a shell inside a container
docker exec -it mariadb bash
docker exec -it wordpress bash
docker exec -it nginx bash

# connect to the database directly
docker exec -it mariadb mariadb -u wpuser -p wordpress
```

---

## 📁 Project structure
nception/
├── .gitignore
├── Makefile
├── README.md
├── USER_DOC.md
├── DEV_DOC.md
├── secrets/
│   ├── credentials.txt
│   ├── db_password.txt
│   └── db_root_password.txt
└── srcs/
├── .env
├── docker-compose.yml
└── requirements/
├── mariadb/
│   ├── Dockerfile
│   ├── conf/
│   └── tools/
│       └── init_db.sh
├── nginx/
│   ├── Dockerfile
│   ├── conf/
│   │   └── nginx.conf
│   └── tools/
│       └── setup_nginx.sh
└── wordpress/
├────── Dockerfile
└────── tools/
        └──setup_wp.sh
---

## 💾 Where data is stored

All persistent data lives on the host machine at `/home/rpires-c/data`:

| Path | Contents |
|------|----------|
| `/home/rpires-c/data/mariadb` | WordPress database files |
| `/home/rpires-c/data/wordpress` | WordPress website files |

These folders are mounted into the containers as named Docker volumes. Running `make down` stops the containers but preserves the data. Only `make fclean` or `make re` will wipe the data.

---
