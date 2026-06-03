FROM ubuntu:22.04
RUN apt-get update && apt-get install -y build-essential cmake git
RUN git clone https://github.com/ggml-org/llama.cpp.git /app
WORKDIR /app

# Sync the container exactly to your Windows build version
RUN git checkout b9444

# Compile with RPC enabled
RUN cmake -B build -DGGML_RPC=ON && cmake --build build --config Release

# Set the RPC server as the default command
ENTRYPOINT ["./build/bin/rpc-server"]