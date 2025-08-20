# Utilisation de Tomcat 9 avec JDK 11
FROM tomcat:9-jdk11

# Suppression des applications par défaut de Tomcat
RUN rm -rf /usr/local/tomcat/webapps/*

# Création du répertoire de configuration
RUN mkdir -p /usr/local/tomcat/conf/Catalina/localhost

# Copie du WAR dans le répertoire webapps de Tomcat
COPY soap/target/soap-1.0-SNAPSHOT.war $CATALINA_HOME/webapps/ROOT.war

# Copie de la configuration de la base de données
COPY docker-m1gl/context.xml /usr/local/tomcat/conf/Catalina/localhost/ROOT.xml

# Exposition du port 8080
EXPOSE 8080

# Démarrage de Tomcat
CMD ["catalina.sh", "run"]
