# Inspired from https://jupyter-docker-stacks.readthedocs.io/en/latest/using/recipes.html#using-mamba-install-recommended-or-pip-install-in-a-child-docker-image
FROM quay.io/jupyter/minimal-notebook

USER root

RUN apt-get update && \
    DEBIAN_FRONTEND=noninteractive apt-get install -y -q --no-install-recommends curl

USER ${NB_USER}

# Install opencode.ai
RUN curl -fsSL https://opencode.ai/install | bash

RUN mamba install jupyter-ai -c conda-forge

COPY . /home/${NB_USER}/.config/opencode/

# Set up environment
WORKDIR /home/${NB_USER}
ENV SHELL=/bin/bash