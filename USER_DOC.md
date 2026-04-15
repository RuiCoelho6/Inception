# 📖 User Documentation

## 🏗️ What services are provided

This infrastructure runs a WordPress website with three services:

* **NGINX** — serves the website securely over HTTPS on port 443
* **WordPress** — the website itself, with an admin panel
* **MariaDB** — the database storing all website content

---

## ▶️ Starting and stopping the project

```sh
# build/rebuild and start everything
make

# start everything without building/rebuilding
make up

# stop everything (data is preserved)
make down

# wipe everything including data and rebuild from scratch
make re

# wipe everything including data
make fclean
```

---

## 🌐 Accessing the website

* **Website**: `https://rpires-c.42.fr`
* **Admin panel**: `https://rpires-c.42.fr/wp-admin`

> Your browser will warn about the self-signed certificate — click **Advanced** then **Accept the risk and continue**.

---

## 🔑 Credentials

All credentials are stored in the `secrets/` folder at the root of the repository:

| File | Contents |
|------|----------|
| `secrets/db_password.txt` | WordPress database user password |
| `secrets/db_root_password.txt` | MariaDB root password |
| `secrets/credentials.txt` | WordPress admin username and password |

**WordPress admin login:**
* Username: `wpmaster`
* Password: `adminpass`

---

## ✅ Checking that services are running

```sh
# check all three containers are running
docker ps
```

All three containers should show as `Up`. Example:

```
CONTAINER ID   IMAGE            STATUS         NAMES
xxxxxxxxxxxx   srcs-nginx       Up 2 minutes   nginx
xxxxxxxxxxxx   srcs-wordpress   Up 2 minutes   wordpress
xxxxxxxxxxxx   srcs-mariadb     Up 2 minutes   mariadb
```

```sh
# check logs for a specific container
docker logs mariadb
docker logs wordpress
docker logs nginx
```

---
