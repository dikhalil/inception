NAME = inception

COMPOSE = docker compose -f srcs/docker-compose.yml

all: up

up:
	mkdir -p /home/dikhalil/data/mariadb
	mkdir -p /home/dikhalil/data/wordpress
	$(COMPOSE) up -d --build

down:
	$(COMPOSE) down

start:
	$(COMPOSE) start

stop:
	$(COMPOSE) stop

restart: down up

status:
	$(COMPOSE) ps

logs:
	$(COMPOSE) logs

clean:
	$(COMPOSE) down -v

fclean: clean
	docker system prune -af

re: fclean all

.PHONY: all up down start stop restart status logs clean fclean re
