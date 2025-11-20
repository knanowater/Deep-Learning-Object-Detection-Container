FROM ubuntu:20.04

ENV DEBIAN_FRONTEND=noninteractive
RUN apt-get update && \
    apt-get install -y git make gcc g++ wget && \
    rm -rf /var/lib/apt/lists/*

WORKDIR /app

RUN git clone https://github.com/pjreddie/darknet

WORKDIR /app/darknet
RUN make

RUN wget https://data.pjreddie.com/files/yolov3.weights

COPY ../run.sh .

RUN chmod +x run.sh

ENTRYPOINT ["./run.sh"]
