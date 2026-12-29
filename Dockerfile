# Use an official Java 17 base image
FROM eclipse-temurin:17-jdk-alpine

# Install git so the container can pull from GitHub
RUN apk add --no-cache git

# Set the working directory
WORKDIR /app

# Pull (clone) the repository from GitHub
RUN git clone https://github.com .

# Compile the Java code
RUN javac Main.java

# Run the Java program
CMD ["java", "Main"]
