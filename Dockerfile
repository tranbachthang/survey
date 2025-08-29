FROM tomcat:9.0.108-jdk17

# Xoá app mặc định
RUN rm -rf /usr/local/tomcat/webapps/*

# Copy file WAR từ dist/ (Ant build ra)
COPY dist/murach_book.war /usr/local/tomcat/webapps/ROOT.war

EXPOSE 8080
CMD ["catalina.sh", "run"]