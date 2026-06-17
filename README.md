# Inception

![Docker](https://img.shields.io/badge/docker-%230db7ed.svg?style=for-the-badge&logo=docker&logoColor=white) ![NGINX](https://img.shields.io/badge/nginx-%23009639.svg?style=for-the-badge&logo=nginx&logoColor=white) ![WordPress](https://img.shields.io/badge/WordPress-%23117AC9.svg?style=for-the-badge&logo=WordPress&logoColor=white) ![MariaDB](https://img.shields.io/badge/MariaDB-003545?style=for-the-badge&logo=mariadb&logoColor=white) ![Alpine Linux](https://img.shields.io/badge/Alpine_Linux-%230D597F.svg?style=for-the-badge&logo=alpine-linux&logoColor=white)

> *"This document is a system administration related exercise."*

## 📖 Overview

**Inception** is a project from the 42 school curriculum designed to broaden your knowledge of system administration by using **Docker**. The goal is to virtualize several Docker images, building a complete, secure, and functional web infrastructure. 

## 🏗️ Architecture

The infrastructure relies on a dedicated Docker network (`bridge` network) and is composed of the following services, each running in its own separate, isolated container:

- **🌐 NGINX**: The web server, acting as the sole entry point to the infrastructure. It is strictly configured to only accept secure connections over **TLSv1.2** or **TLSv1.3**.
- **📝 WordPress**: The website content management system, running on PHP-FPM, installed and configured independently of the web server.
- **🗄️ MariaDB**: The relational database management system, responsible for securely storing all of the WordPress data.

## ⚙️ Prerequisites

To build and run this project, you need the following tools installed on your host machine:

- [Docker](https://docs.docker.com/get-docker/)
- [Docker Compose](https://docs.docker.com/compose/install/)
- `make` utility

### Local Environment Setup

1. **Host resolution**: You need to configure your `/etc/hosts` file to point your domain (e.g., `dikhalil.42.fr`) to your local machine (`127.0.0.1`).
   ```bash
   sudo nano /etc/hosts
   # Add the following line:
   127.0.0.1 dikhalil.42.fr
   ```

2. **Data Volumes**: Create the directories on your host machine where the persistent data will be stored.
   ```bash
   mkdir -p /home/dikhalil/data/wordpress
   mkdir -p /home/dikhalil/data/mariadb
   ```

## 🚀 Installation & Usage

1. **Clone the repository:**
   ```bash
   git clone <your_repo_url>
   cd inception
   ```

2. **Setup environment variables and secrets:**
   Ensure you have a configured `.env` file in the `inception/srcs/` directory and have securely placed the required password text files in `inception/secrets/`:
   - `db_root_password.txt`
   - `db_password.txt`
   - `wp_admin_password.txt`
   - `wp_user_password.txt`

3. **Build and start the infrastructure:**
   Navigate into the `inception` directory where the `Makefile` is located and run:
   ```bash
   cd inception
   make all
   ```

4. **Access the website:**
   Open your favorite browser and navigate to `https://dikhalil.42.fr`. 
   *(Note: Since the SSL certificate is self-signed, you will need to accept the security warning in your browser).*

## 🛠️ Makefile Commands

A `Makefile` is provided at the root of the `inception` folder to easily manage the Docker lifecycle:

| Command | Description |
| :--- | :--- |
| `make` / `make all` | Builds images, creates containers, networks, and volumes, then starts them in detached mode. |
| `make down` | Stops and removes all containers and networks. |
| `make start` | Starts existing stopped containers. |
| `make stop` | Stops running containers without removing them. |
| `make status` | Displays the status of the containers (similar to `docker ps`). |
| `make logs` | Displays the combined logs for all services. |
| `make clean` | Brings down the containers and **removes all associated volumes**. |
| `make fclean` | Runs `make clean` and subsequently prunes all Docker system data (dangling images, build cache). |
| `make re` | Runs `make fclean` followed by `make all` for a completely fresh start. |

## 🔒 Security Implementations

- **Explicit Image Versions**: All base Dockerfiles use explicit versions (e.g., `alpine:3.18` or `debian:bullseye`) to ensure reproducible builds.
- **Secure Connections**: NGINX is configured to enforce HTTPS and only allows TLSv1.2 and TLSv1.3 protocols.
- **Docker Secrets**: Sensitive data, such as database passwords and WordPress administrator credentials, are securely managed and injected into the containers using Docker Secrets rather than exposing them through plain-text environment variables.
- **No Root Services**: Wherever possible, processes within the containers run under dedicated non-root users.

## 📝 License

This project is part of the 42 curriculum.
