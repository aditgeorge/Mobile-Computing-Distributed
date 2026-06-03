Download llamacpp release for your system config and extract the files
NOTE: The version of the release should match in your docker file, if your release is b9444 then the line should be RUN git checkout b9444
https://github.com/ggml-org/llama.cpp/releases

Downloaded gguf filetype model from hugging face to llamacpp folder

Install WSL
Install Docker
Created and made docker image from Dockerfile I made. Docker build:
docker build -t llama-rpc-node .

Docker run:
docker run -d --name phone_1 --cpus="1.0" --memory="2g" -p 50052:50052 llama-rpc-node --host 0.0.0.0 -p 50053

docker run -d --name phone_2 --cpus="2.0" --memory="3g" -p 50053:50053 llama-rpc-node --host 0.0.0.0 -p 50053

Run llama solo on pc with cuda:
.\llama-server.exe -m Qwen3-14B-Q4_K_M.gguf --rpc 127.0.0.1:50052,127.0.0.1:50053 --tensor-split 2,3,10 -ngl 99 --port 8080

webui available on:
http://localhost:8080