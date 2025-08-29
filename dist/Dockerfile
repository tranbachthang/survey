# Tomcat 9 + JDK 17 (tương thích Spring 5.x)
FROM tomcat:9.0-jdk17-temurin-jammy

# bỏ webapps mặc định
RUN rm -rf /usr/local/tomcat/webapps/*

# Đổi tên WAR thành ROOT.war để app chạy ở "/"
# Nếu build.xml tạo tên khác, chỉnh lại đường dẫn bên dưới
COPY --from=build /app/dist/murach_book.war /usr/local/tomcat/webapps/ROOT.war

EXPOSE 8080
CMD ["catalina.sh", "run"]
