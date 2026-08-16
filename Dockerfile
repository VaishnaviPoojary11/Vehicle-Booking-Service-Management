FROM tomcat:9.0-jdk21-temurin

RUN rm -rf /usr/local/tomcat/webapps/ROOT

COPY src/main/webapp/autocare-hub.war /usr/local/tomcat/webapps/autocare-hub.war

EXPOSE 8080

CMD ["catalina.sh", "run"]
