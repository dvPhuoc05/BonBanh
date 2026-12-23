FROM tomcat:10.1-jdk21-temurin

# Remove default Tomcat apps
RUN rm -rf /usr/local/tomcat/webapps/*

# Deploy WAR as ROOT so the site runs at "/"
COPY dist/BonBanh.war /usr/local/tomcat/webapps/ROOT.war

EXPOSE 8080

# Support dynamic PORT injected by Railway / Render / Koyeb
CMD ["sh", "-c", "sed -i \"s/port=\\\"8080\\\"/port=\\\"${PORT:-8080}\\\"/\" /usr/local/tomcat/conf/server.xml && catalina.sh run"]
