FROM eclipse-temurin:17-jre

WORKDIR /server

RUN apt update && apt install -y wget screen

RUN wget https://api.papermc.io/v2/projects/paper/versions/1.21/builds/1/downloads/paper-1.21-1.jar

RUN echo "eula=true" > eula.txt

EXPOSE 25565

CMD ["java", "-Xms1G", "-Xmx1G", "-jar", "paper-1.21-1.jar", "--nogui"]
