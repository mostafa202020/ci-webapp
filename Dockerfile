# Image officielle Tomcat 11 avec Java 17
FROM tomcat:11.0-jdk17-temurin

# Déployer l'application sous le contexte /ci-webapp
COPY target/ci-webapp.war /usr/local/tomcat/webapps/ci-webapp.war

# Tomcat écoute sur le port 8080 à l'intérieur du conteneur
EXPOSE 8080
