# Use an official OpenJDK 17 image as a parent image
FROM openjdk:17-slim

# Set the working directory in the container
WORKDIR /app

# Copy the Maven settings file if it exists
COPY mvn-settings.xml /usr/share/maven/ref/

# Copy the project's pom.xml and all submodules' pom.xml files to the working directory
COPY pom.xml ./
COPY src ./src

# Build the application using Maven
RUN mvn clean package -DskipTests

# Expose the default Spring Boot port
EXPOSE 8080

# Run the application when the container launches
CMD ["java", "-jar", "target/your-application-name.jar"]