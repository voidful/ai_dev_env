#!/bin/bash
DOCKERFOLDER=$1
mkdir -p /tmp/test
docker build -t $DOCKERFOLDER $DOCKERFOLDER
docker run -v /var/run/docker.sock:/var/run/docker.sock -v /tmp/test:/output --privileged -t --rm quay.io/singularity/docker2singularity -n $DOCKERFOLDER $DOCKERFOLDER