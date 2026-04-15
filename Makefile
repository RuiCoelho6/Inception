# path to our docker-compose file
COMPOSE_FILE = srcs/docker-compose.yml

# folders where persistent data is stored on the host
DATA_DIR = /home/rpires-c/data

# build and start all containers
all:
	# create the data folders if they don't exist
	mkdir -p $(DATA_DIR)/mariadb
	mkdir -p $(DATA_DIR)/wordpress
	docker compose -f $(COMPOSE_FILE) up --build

# start containers without rebuilding
up:
	mkdir -p $(DATA_DIR)/mariadb
	mkdir -p $(DATA_DIR)/wordpress
	docker compose -f $(COMPOSE_FILE) up

# stop and remove containers
down:
	docker compose -f $(COMPOSE_FILE) down

# rebuild all images from scratch
build:
	docker compose -f $(COMPOSE_FILE) build

# stop containers, remove images, volumes and data
fclean: down
	docker system prune -af
	docker volume prune -f
	sudo rm -rf $(DATA_DIR)

# rebuild everything from scratch
re: fclean all

.PHONY: all up down build fclean re
