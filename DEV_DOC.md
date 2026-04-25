Developer Documentation

This document explains how to set up, build, and manage the Inception project from a developer perspective.

To set up the environment from scratch, you first need to install the required tools on your system. The main prerequisites are Docker and Docker Compose. You can verify their installation by running “docker --version” and “docker-compose --version”.

Once Docker is installed, clone or copy the project repository to your machine. The project structure should include a docker-compose.yml file, a Makefile, service directories (such as nginx, wordpress, and mariadb), and configuration files.

Before launching the project, you must configure environment variables. These are typically stored in a .env file located at the root of the project. This file contains sensitive information such as database name, database user, the passwords are stocked in secrets. You should edit this file according to your needs before building the containers.

If the project uses secrets instead of plain environment variables, you will need to create the required secret files manually and ensure they are correctly referenced in the docker-compose.yml file.

To build and launch the project, you can use the provided Makefile. Common commands include “make build” to build all Docker images and “make up” to start the containers. In some setups, “make” alone may perform the full build and launch process. Internally, these commands rely on Docker Compose.

Alternatively, you can directly use Docker Compose commands. Run “docker-compose up --build -d” to build images and start containers in detached mode. This ensures all services are compiled from their Dockerfiles before running.

To stop the project, use “make down” or “docker-compose down”. This stops and removes containers but keeps persistent data. To fully clean the environment, including volumes, use “docker-compose down -v”.

To manage containers, you can use several useful commands. “docker ps” lists all running containers. “docker-compose logs” shows logs for all services, and “docker-compose logs <service>” shows logs for a specific service. “docker-compose restart” allows you to restart services without rebuilding them.

If you need to access a running container, you can use “docker exec -it <container_name> sh” or “bash” depending on the image. This is useful for debugging or inspecting files inside the container.

Volumes are used to persist data in this project. Database data (MariaDB) and website files (WordPress) are stored in Docker volumes. These volumes are defined in the docker-compose.yml file and are not deleted when containers are stopped.

You can list existing volumes using “docker volume ls” and inspect them with “docker volume inspect <volume_name>”. This allows you to understand where data is physically stored on the host system.

Bind mounts may also be used in some configurations to map local directories to containers. This is especially useful during development, as it allows real-time file editing without rebuilding the container.

In summary, persistent data is stored either in Docker-managed volumes or mapped directories, ensuring that restarting or recreating containers does not result in data loss.

This documentation provides the necessary steps for developers to install, configure, run, and maintain the Inception project efficiently.