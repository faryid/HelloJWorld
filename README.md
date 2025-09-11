# HelloJWorld

## Docker

### Commands

```
docker build -t hello-j-world .
```

```
docker run -it --rm --name hello-j-world hello-j-world
```

### Maven

```
docker run -it --rm \
  -v "$(pwd)":/usr/src/maven \
  -w /usr/src/maven \
  maven:3.9-eclipse-temurin-8 \
  mvn archetype:generate \
    -DgroupId=com.example.app \
    -DartifactId=project-name \
    -DarchetypeArtifactId=maven-archetype-quickstart \
    -DinteractiveMode=false
```

### Persisted Maven

```
docker volume create maven-repo
```

```
docker run -it --rm \
  -v "$(pwd)":/usr/src/maven \
  -v "maven-repo:/root/.m2" \
  -w /usr/src/maven \
  maven:3.9-eclipse-temurin-8 \
  mvn archetype:generate \
    -DgroupId=com.example.app \
    -DartifactId=project-name \
    -DarchetypeArtifactId=maven-archetype-quickstart \
    -DinteractiveMode=false
```

```
docker run -it --rm \
  -v "$(pwd)":/usr/src/maven \
  -v "maven-repo:/root/.m2" \
  -w /usr/src/maven \
  maven:3.9-eclipse-temurin-8 \
  mvn package
```

```
docker run -it --rm \
  -v "$(pwd)":/usr/src/maven \
  -v "maven-repo:/root/.m2" \
  -w /usr/src/maven \
  maven:3.9-eclipse-temurin-8 \
  java -cp target/HelloJWorld-1.0-SNAPSHOT.jar App
```

### Docker Compose

```yaml
version: '3.8'
services:
  maven-build:
    image: maven:3.9-eclipse-temurin-8
    volumes:
      - .:/usr/src/maven
      - maven-repo:/root/.m2
    working_dir: /usr/src/maven
    entrypoint: mvn

volumes:
  maven-repo:
```
