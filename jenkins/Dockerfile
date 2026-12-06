FROM docker:cli AS docker

FROM jenkins/jenkins:lts-jdk21

USER root

COPY --from=docker /usr/local/bin/docker /usr/local/bin/docker

USER jenkins