#FROM mymaven:3.8.3-openjdk-17  AS builder 
#WORKDIR /app 
#COPY . . 
#RUN mvn clean package 

# Runtime stage 
FROM amazoncorretto:25.0.2  
COPY target/*.jar ./app.jar  
CMD ["java", "-jar", "app.jar"] 

