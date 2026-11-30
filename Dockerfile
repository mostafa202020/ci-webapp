FROM tomcat:11.0-jdk21-temurin

# Remove default web applications (optional)
RUN rm -rf /usr/local/tomcat/webapps/*

# Deploy your application
COPY target/ci-webapp.war /usr/local/tomcat/webapps/ROOT.war

# Expose Tomcat port
EXPOSE 8080

# Start Tomcat
CMD ["catalina.sh", "run"]