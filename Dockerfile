FROM debian:latest

ADD "https://fill-data.papermc.io/v1/objects/5ee4f542f628a14c644410b08c94ea42e772ef4d29fe92973636b6813d4eaffc/paper-1.21.4-232.jar" /server.jar

RUN apt update && apt install -y openjdk-21-jre-headless

COPY ./scripts/start /start
COPY ./configs/server.properties /server.properties

RUN chmod +x /start

EXPOSE 25565

VOLUME ["/data"]

CMD ["/start"]
