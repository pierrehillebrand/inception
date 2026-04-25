*This project has been created as part of the 42 curriculum by phillebr*

## Description

The goal of the Inception project is to introduce system administration concepts using Docker and containerization. The project consists of building a small infrastructure composed of multiple services such as NGINX, WordPress, and MariaDB. Each service runs in its own container and is orchestrated using Docker Compose.

Docker is used to ensure that each service runs in an isolated and reproducible environment. Instead of installing services directly on a virtual machine, containers encapsulate all dependencies and configurations. This allows the infrastructure to be easily deployed on any system with consistent behavior.

Each service is built using a custom Dockerfile, starting from a minimal base image such as Alpine or Debian. The project follows the constraint of not using pre-configured images for services, which helps in understanding how each component works internally. Docker Compose is used to define and manage all containers, networks, and volumes in a single configuration file.

The sources included in the project consist of Dockerfiles for each service, a docker-compose.yml file, configuration files for NGINX and WordPress, database initialization scripts, and environment variable definitions stored in a .env file. The project is structured so that each service is separated into its own directory to improve readability and maintainability.

Several design choices were made in this project. First, each service runs in its own container to ensure isolation and follow a modular architecture. Second, lightweight base images are used to reduce resource consumption and improve performance. Third, persistent storage is implemented using Docker volumes to prevent data loss. Finally, a custom Docker network is created to allow secure communication between containers.

When comparing Virtual Machines and Docker, Virtual Machines emulate an entire operating system and require significant resources, which makes them heavier and slower to start. Docker containers, on the other hand, share the host system’s kernel and are much lighter and faster. Docker is therefore more efficient for this type of project.

When comparing Secrets and Environment Variables, environment variables are easy to use and suitable for general configuration, but they are not secure because they are stored in plain text. Docker secrets provide a more secure way to store sensitive data such as passwords, as they are managed by Docker and not directly exposed. However, secrets are more complex to set up and are typically used in production environments.

When comparing Docker Network and Host Network, a Docker bridge network provides isolation between containers and the host system, improving security. It also allows containers to communicate with each other using internal DNS. The host network removes this isolation and allows containers to share the host’s network directly, which can be faster but less secure. In this project, a bridge network is preferred.

Finally, when comparing Docker Volumes and Bind Mounts, volumes are managed by Docker and provide better portability and performance for persistent data. Bind mounts link directories from the host system to containers, which is useful for development but less portable and dependent on the host structure. In this project, volumes are mainly used to ensure data persistence.

## Instructions

To build all services and start all containers:
make

## Ressources

Docker official documentation
https://docs.docker.com/compose/
Docker compose documentation
https://docs.docker.com/compose/
Dockerfile reference
https://docs.docker.com/engine/reference/builder


NGINX documentation
https://nginx.org/en/docs/
WordPress documentation
https://worpress.org/support/
MariaDB documentation
https://mariadb.org/documentation

AI used to write the frame for the .md