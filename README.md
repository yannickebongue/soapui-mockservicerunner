# SoapUI Docker MockServiceRunner

## Building an image

Execute the following command to build an image

```shell
docker build --build-arg SOAPUI_VERSION=<version> -t yannickebongue/soapui-mockservicerunner:<version> .
```

## Running containers

### Running with mounted volume

Use the following command line to run a new container:

```shell
docker run -p 8080:8080 -v="Local_Project_Folder":/home/soapui/project yannickebongue/soapui-mockservicerunner:latest -a "/" -p "8080" /home/soapui/project/Local_SoapUI_Project_File
```

Example

```shell
docker run -p 8080:8080 -v="C:\SoapUI\Project":/home/soapui/project yannickebongue/soapui-mockservicerunner:latest -a "/" -p "8080" /home/soapui/project/sample-soapui-project.xml
```

### Running image using SoapUI project

Dockerfile:

```dockerfile
FROM yannickebongue/soapui-mockservicerunner:latest

COPY soapui/sample-soapui-project.xml /home/soapui/project/sample-soapui-project.xml

CMD ["-a", "/", "-p", "8080", "/home/soapui/project/sample-soapui-project.xml"]

```

Build:

```shell
docker build -t sample-ws .
```

Run:

```shell
docker run --rm -p 8080:8080 sample-ws:latest
```
