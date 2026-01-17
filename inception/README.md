*This project has been created as part of the 42 curriculum by dikhalil.*

# Description

This project shows a small web stack using Docker Compose: Nginx, MariaDB, and WordPress.
The main goal is to learn how to run these services in containers and keep passwords safe.

## What is in this project:
    - srcs/: docker-compose.yml, Dockerfiles, and tools/ scripts to set up containers.
    - secrets/: small files with passwords. Check them before running the project.

## Main design ideas:
    - One container per service. This makes it easier to fix problems.
    - docker-compose to run all containers with one command.
    - Scripts in srcs/*/tools/ help first-time setup (create databases, generate SSL, etc.).

## Why Docker:
    - Docker makes it easy to run the same setup on different computers.

## comparison:
| Topic                     | Option 1                  | Option 2                  | Difference / Notes                                                                 |
|----------------------------|---------------------------|---------------------------|-----------------------------------------------------------------------------------|
| **VM vs Docker**           | Virtual Machine (VM)      | Docker Container          | VM runs a full OS, uses more CPU/RAM, slow to start. Docker shares host OS, fast, lightweight. |
| **Secrets vs Env Variables** | Environment Variables     | Secrets                  | Env vars are easy but visible everywhere, less secure. Secrets are safer, only accessible by the container that needs them. |
| **Docker Network vs Host Network** | Docker Network (Bridge) | Host Network             | Docker network isolates containers, secure communication. Host network is faster but less isolated. |
| **Volumes vs Bind Mounts** | Docker Volumes            | Bind Mounts               | Volumes are managed by Docker, safe, good for backup. Bind mounts link host folder directly, changes appear instantly, less safe. |


# Instructions

## 1. Install docker and docker-compose.

## 2. From project root, run:
###    - make
## 3. Look in secrets/ for passwords.
## 4. Open your browser and go to the URL in .env (WP_URL) or https://login.42.fr.
###    - You will see WordPress running.
## 5. To stop and remove containers:
###    - make down

# Resources
- Official Docker docs: https://docs.docker.com
- Docker Compose docs: https://docs.docker.com/compose/
- Video Tutorial: https://www.youtube.com/watch?v=DFyPl2cZM2g&list=PLX1bW_GeBRhDkTf_jbdvBbkHs2LCWVeXZ
- github Tutorial: https://github.com/vbachele/Inception?tab=readme-ov-file
