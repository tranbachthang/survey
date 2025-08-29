# ---------- Stage 1: Build WAR ----------
# Dùng JDK 17 trên Ubuntu (có apt-get)
FROM eclipse-temurin:17-jdk-jammy AS build

RUN apt-get update \
 && apt-get install -y ant \
 && rm -rf /var/lib/apt/lists/*

WORKDIR /app
# copy toàn bộ source (Ant/NetBeans project có build.xml)
COPY . /app

# Tạo file WAR vào thư mục dist/
RUN ant clean dist

# ---------- Stage 2: Runtime (Tomcat) ----------
# Tomcat 9 + JDK 17 (tương thích Spring 5.x)
FROM tomcat:9.0-jdk17-temurin-jammy

# bỏ webapps mặc định
RUN rm -rf /usr/local/tomcat/webapps/*

# Đổi tên WAR thành ROOT.war để app chạy ở "/"
# Nếu build.xml tạo tên khác, chỉnh lại đường dẫn bên dưới
COPY --from=build /app/dist/murach_book.war /usr/local/tomcat/webapps/ROOT.war

EXPOSE 8080
CMD ["catalina.sh", "run"]
