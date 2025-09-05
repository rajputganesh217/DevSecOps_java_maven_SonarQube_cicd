FROM almalinux

RUN  yum update -y &&  yum install java-11-openjdk -y &&  yum install git -y &&  yum install maven -y

RUN git clone https://github.com/rajputganesh217/DevSecOps_java_maven_SonarQube_cicd.git

WORKDIR $PWD/DevSecOps_java_maven_SonarQube_cicd

RUN mvn clean

RUN mvn test -X

RUN mvn package

CMD ["mvn" , "tomcat7:run"]
