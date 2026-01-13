FROM debian:bookworm-slim

RUN apt-get update && apt-get install -y \
    nginx openssl curl\
    && rm -rf /var/lib/apt/lists/* 

COPY tools/generate_ssl.sh /usr/local/bin/generate_ssl.sh

COPY tools/setup_nginx.sh /usr/local/bin/setup_nginx.sh

COPY tools/entrypoint.sh /usr/local/bin/entrypoint.sh

RUN chmod +x /usr/local/bin/generate_ssl.sh

RUN chmod +x /usr/local/bin/setup_nginx.sh

RUN chmod +x /usr/local/bin/entrypoint.sh

EXPOSE 443

ENTRYPOINT ["/usr/local/bin/entrypoint.sh"]

CMD ["nginx", "-g", "daemon off;"]




