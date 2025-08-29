# ---------- Stage 1: Build WAR ----------
FROM openjdk:17-jdk AS build
RUN apt-get update && apt-get install -y ant && rm -rf /var/lib/apt/lists/*

WORKDIR /app
# copy toàn bộ source vào container build
COPY . /app

# NetBeans/Ant project có sẵn build.xml -> tạo file WAR ở thư mục dist/
RUN ant clean dist

# ---------- Stage 2: Runtime (Tomcat) ----------
FROM tomcat:9.0-jdk17

# bỏ app mặc định
RUN rm -rf /usr/local/tomcat/webapps/*

# deploy WAR thành ROOT.war để chạy ở "/"
COPY --from=build /app/dist/murach_book.war /usr/local/tomcat/webapps/ROOT.war

# Tomcat lắng nghe 8080; Render sẽ map port ngoài vào trong 8080
EXPOSE 8080

CMD ["catalina.sh", "run"]
