FROM nvcr.io/nvidia/pytorch:24.12-py3

# Disable interactive prompts
ENV DEBIAN_FRONTEND=noninteractive

# Set user information via build arguments
ENV USERNAME=aidev

# Set default shell
ENV SHELL=/bin/bash

# Set working directory
WORKDIR /home/

# Configure user account and permissions
RUN useradd -m -d /user_data $USERNAME && \
    mkdir -p /user_data && \
    usermod -d /user_data $USERNAME && \
    usermod -aG root $USERNAME && \
    adduser $USERNAME sudo && \
    echo '%sudo ALL=(ALL) NOPASSWD:ALL' >> /etc/sudoers && \
    chsh -s /bin/bash $USERNAME

# Install Python packages
RUN pip install --no-cache-dir deepspeed accelerate transformers trl datasets wandb liger_kernel huggingface_hub[cli] flash-attn --no-build-isolation
RUN conda install -c nvidia cuda-compiler
RUN conda install conda-forge::deepspeed

# Switch to the new user
USER $USERNAME

# Set final working directory
WORKDIR /user_data

# Default entrypoint
ENTRYPOINT ["/bin/bash"]
