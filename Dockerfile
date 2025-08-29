# Sử dụng Tomcat 9 + JDK 17 (ổn định cho Spring 5.x)
FROM tomcat:9.0-jdk17

# Xóa ứng dụng mặc định của Tomcat
RUN rm -rf /usr/local/tomcat/webapps/*

# Copy file WAR đã build vào webapps
# Giả sử bạn build ra: dist/murach_book.war
COPY dist/murach_book.war /usr/local/tomcat/webapps/murach_book.war

# Mở port 8080
EXPOSE 8080

# Khởi động Tomcat
CMD ["catalina.sh", "run"]
