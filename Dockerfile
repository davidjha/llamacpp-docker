FROM rocm/dev-ubuntu-24.04:7.2.4-complete

ENV GPU_TARGET="gfx1201"

# Install build dependencies
RUN apt-get update && apt-get install -y --no-install-recommends \
    git cmake build-essential libcurl4-openssl-dev nodejs npm && \
    rm -rf /var/lib/apt/lists/*

# Copy llama.cpp src
WORKDIR /opt
COPY ./llama.cpp ./llama.cpp
WORKDIR /opt/llama.cpp

RUN HIP_VISIBLE_DEVICES=0 HSA_OVERRIDE_GFX_VERSION=12.0.0 \
HIPCXX="$(hipconfig -l)/clang" HIP_PATH="$(hipconfig -R)" \
    cmake -S . -B build -DGGML_HIP=ON -DGPU_TARGETS=${GPU_TARGET} -DCMAKE_BUILD_TYPE=Release \
    -DGGML_HIP_ROCWMMA_FATTN=ON \
    && cmake --build build --config Release -- -j 16 

ENV PATH="${PATH}:/opt/llama.cpp/build/bin"

#FROM rocm/dev-ubuntu-24.04:7.1 
#COPY --from=builder /build/llama.cpp/build/bin /usr/local/bin
#COPY --from=builder /opt/rocm /opt/rocm

WORKDIR /models
