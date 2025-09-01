FROM openjdk:8u121-jdk-alpine

# Not sure whether COPY first or WORKDIR first
COPY ./src /usr/src/helloworld

WORKDIR /usr/src/helloworld

RUN javac HelloWorld.java

CMD ["java", "HelloWorld"]