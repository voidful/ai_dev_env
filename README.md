# AI Dev Env

[Docker to Singularity build script](build_singularity_from_docker.sh)

## Description

This project uses Docker and Singularity to create and manage containerized environments for AI development. The
Dockerfile sets up a PyTorch environment with necessary Python packages and user configurations.

## Files

- `Dockerfile`: Defines the Docker image with PyTorch and other dependencies.
- `build_singularity_from_docker.sh`: Script to build a Singularity image from the Docker image.

## Usage

### Building the Docker Image

To build the Docker image, run:

```bash
docker build -t <image_name> 20250107/
```

### Running the Docker Container

To run the Docker container, use:

```bash
docker run -it <image_name>
```

### Building the Singularity Image

To build the Singularity image from the Docker image, run:

```bash
./build_singularity_from_docker.sh <docker_image_name>
```
