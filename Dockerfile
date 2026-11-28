FROM tomcat:11.0-jdk25-temurin

# Desactivar el puerto de shutdown (8005) para que no salgan los warnings
RUN sed -i 's/<Server port="8005"/<Server port="-1"/' /usr/local/tomcat/conf/server.xml

RUN rm -rf /usr/local/tomcat/webapps/*
COPY ExerciseYourGoals.war /usr/local/tomcat/webapps/ROOT.war
EXPOSE 8080
