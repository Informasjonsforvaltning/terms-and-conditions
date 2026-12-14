FROM eclipse-temurin:25-jre-alpine

ENV TZ=Europe/Oslo
RUN ln -snf /usr/share/zoneinfo/$TZ /etc/localtime && echo $TZ > /etc/timezone

VOLUME /tmp
COPY /target/terms-and-conditions.jar app.jar

CMD ["sh", "-c", "java -jar --enable-native-access=ALL-UNNAMED $JAVA_OPTS app.jar"]
