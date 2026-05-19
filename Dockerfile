FROM ubuntu:22.04


RUN apt-get update && apt-get install -y \
    curl \
    git \
    vim \
    python3 \
    python3-pip \
    locales \
    zstd
    # && rm -rf /var/lib/apt/lists/*

# RUN curl -fsSL https://deb.nodesource.com/setup_20.x | bash - && \
    # apt-get install -y nodejs

RUN curl -fsSL https://ollama.com/install.sh | sh


# Генерируем UTF-8 локали
RUN locale-gen ru_RU.UTF-8 en_US.UTF-8 && \
    update-locale LANG=en_US.UTF-8 LC_ALL=en_US.UTF-8

# Устанавливаем переменные окружения
ENV LANG=en_US.UTF-8
ENV LANGUAGE=en_US:en
ENV LC_ALL=en_US.UTF-8

RUN adduser --disabled-password --gecos '' --shell /bin/bash oleg

USER oleg

WORKDIR /home/oleg

RUN curl -o- https://raw.githubusercontent.com/nvm-sh/nvm/v0.39.7/install.sh | bash && \
    export NVM_DIR="$HOME/.nvm" && \
    [ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh" && \
    nvm install 20.19.6


ENV NVM_DIR="/home/oleg/.nvm"
ENV PATH="$NVM_DIR/versions/node/v20.19.6/bin:$PATH"


# RUN mkdir -p /home/oleg/.npm-global && \
#     npm config set prefix /home/oleg/.npm-global

# RUN npm install -g @bonsai-ai/cli

# ENV PATH="/home/oleg/.npm-global/bin:$PATH"

# RUN curl -fsSL https://claude.ai/install.sh | bash



# ENV PATH="/home/oleg/.npm-global/bin:$PATH"


RUN npm install -g @anthropic-ai/claude-code


WORKDIR /home/oleg



CMD ["ollama", "serve"]
