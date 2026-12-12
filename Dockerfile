FROM maven:3.9-eclipse-temurin-21 AS build
WORKDIR /app
COPY pom.xml .
COPY src ./src
RUN mvn -B -q -DskipTests package

FROM tomcat:11.0-jdk21-temurin
RUN rm -rf /usr/local/tomcat/webapps/* && mkdir -p /usr/local/tomcat/webapps/ROOT
COPY --from=build /app/target/tutor-web.war /tmp/app.war
RUN cd /usr/local/tomcat/webapps/ROOT && jar xf /tmp/app.war && rm /tmp/app.war
EXPOSE 8080
CMD ["sh", "-c", "cp /etc/secrets/*.properties /usr/local/tomcat/webapps/ROOT/WEB-INF/classes/ && exec catalina.sh run"]