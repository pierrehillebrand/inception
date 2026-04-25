FROM debian:bookworm

RUN apt update && apt install -y mariadb-server && apt upgrade -y && apt clean

COPY tools/mariadb.sh /mariadb.sh
RUN chmod +x /mariadb.sh

EXPOSE 3306

ENTRYPOINT ["/mariadb.sh"]