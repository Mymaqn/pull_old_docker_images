#!/bin/bash

if [ $# -eq 1 ]; then
    image_name="$1"
    echo "Gonna grab image: $image_name"
else
    echo "Error: Missing image name"
    echo "Usage: $0 <image name>"
    exit 1
fi


docker run -it --privileged \
  -v ./image:/tmp/image \
  docker:24.0.7-dind sh -c "DOCKER_HOST=unix:///var/run/docker.sock dockerd & sleep 5 && DOCKER_HOST=unix:///var/run/docker.sock docker pull $image_name && DOCKER_HOST=unix:///var/run/docker.sock docker save $image_name -o /tmp/image/image.tar && chown $UID:$UID /tmp/image/image.tar"
