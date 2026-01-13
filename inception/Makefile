.PHONY: all build up down logs clean help

all: build up

build:
	@echo "Building Docker images..."
	@cd srcs && docker compose build

up:
	@echo "Starting containers..."
	@cd srcs && docker compose up -d

down:
	@echo "Stopping containers..."
	@cd srcs && docker compose down

logs:
	@cd srcs && docker compose logs -f

logs-mariadb:
	@docker logs -f mariadb

logs-wordpress:
	@docker logs -f wordpress

logs-nginx:
	@docker logs -f nginx

clean:
	@echo "Cleaning up containers and volumes..."
	@cd srcs && docker compose down
	@sudo rm -rf ~/data/mariadb/* ~/data/wordpress/*

re: clean build up

help:
	@echo "Inception project commands:"
	@echo "  make build         - Build Docker images"
	@echo "  make up            - Start all containers"
	@echo "  make down          - Stop all containers"
	@echo "  make logs          - View all container logs"
	@echo "  make logs-mariadb  - View MariaDB logs"
	@echo "  make logs-wordpress- View WordPress logs"
	@echo "  make logs-nginx    - View Nginx logs"
	@echo "  make clean         - Remove containers and data"
	@echo "  make re            - Clean and rebuild"
	@echo "  make all           - Build and start"
