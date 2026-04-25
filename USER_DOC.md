The project provides several services running in Docker containers. The main services are NGINX, which acts as a web server and reverse proxy, WordPress, which provides the website content and interface, and MariaDB, which is the database used by WordPress. These services work together to deliver a functional website.

To start the project, you must be in the root directory containing the Makefile. Run the command make to build and start all containers in detached mode. This will automatically create the network, volumes, and containers needed for the project.

To stop the project, run the command make down. This stops and removes the containers but keeps the volumes, so your data is not lost. If you want to completely remove everything including volumes, you can use make clean.

Once the project is running, you can access the website through a web browser. Open your browser and go to 127.0.0.1 or the domain name configured in your project. You should see the WordPress website.

To access the WordPress administration panel, go to https://localhost/wp-admin.  This interface allows you to manage content, users, and settings.

Credentials such as database usernames, passwords, and WordPress admin login details are stored in the .env file or the secrets. If needed, you can modify these credentials by editing the .env file or the secrets and restarting the containers.

To check that the services are running correctly, you can use the command “docker ps” to list active containers. All expected containers (NGINX, WordPress, MariaDB) should appear as running.

Additionally, you can test the services manually. If the website loads in your browser, NGINX and WordPress are working correctly. If WordPress can display content and allow login, the connection to MariaDB is functioning properly.