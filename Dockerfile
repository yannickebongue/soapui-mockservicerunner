# Install JRE
FROM eclipse-temurin:17-jre

# SoapUI version
ARG SOAPUI_VERSION=5.9.1

# Set working directory
WORKDIR /opt

#Download and install SoapUI
RUN wget https://dl.eviware.com/soapuios/$SOAPUI_VERSION/SoapUI-$SOAPUI_VERSION-linux-bin.tar.gz && \
tar -xvf /opt/*.tar.gz -C /opt/ && \
rm /opt/*.tar.gz && \
mv /opt/SoapUI-$SOAPUI_VERSION /opt/SoapUI

# Add SoapUI user
RUN adduser --uid 10001 --disabled-password soapui
USER soapui

WORKDIR /home/soapui

# Set entry point
ENTRYPOINT [ "/opt/SoapUI/bin/mockservicerunner.sh" ]
