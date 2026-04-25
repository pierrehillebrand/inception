FROM debian:bookworm

RUN apt update && \
    apt install -y php-fpm php-mysql php-curl php-gd php-xml php-mbstring php-zip wget curl mariadb-client && \
    apt upgrade -y && \
    apt clean

RUN curl -O https://raw.githubusercontent.com/wp-cli/builds/gh-pages/phar/wp-cli.phar && \
    chmod +x wp-cli.phar && \
    mv wp-cli.phar /usr/local/bin/wp

RUN mkdir -p /var/www/html

COPY conf/www.conf /etc/php/8.2/fpm/pool.d/www.conf

COPY tools/create_wordpress.sh /create_wordpress.sh
RUN chmod +x /create_wordpress.sh

EXPOSE 9000

ENTRYPOINT ["/create_wordpress.sh"]
