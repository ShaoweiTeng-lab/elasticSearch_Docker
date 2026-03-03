########################################
# 第一階段：用 Ubuntu 轉換字典
########################################
FROM ubuntu:22.04 as builder

RUN apt-get update && \
    apt-get install -y opencc curl unzip

# 下載 IK plugin
RUN curl -L -o ik.zip \
    https://get.infini.cloud/elasticsearch/analysis-ik/8.12.0 && \
    unzip ik.zip -d /ik

# 轉換 main.dic
WORKDIR /ik/config

# 簡轉繁（台灣用詞）
RUN opencc -c s2twp.json -i main.dic -o main-tw.dic

# 合併簡體 + 繁體
RUN cat main.dic main-tw.dic | sort | uniq > main-new.dic


########################################
# 第二階段：Elasticsearch + IK
########################################
FROM docker.elastic.co/elasticsearch/elasticsearch:8.12.0

# 安裝 IK
RUN elasticsearch-plugin install --batch \
    https://get.infini.cloud/elasticsearch/analysis-ik/8.12.0

USER root

# 複製轉換好的 main.dic
COPY --from=builder /ik/config/main-new.dic \
    /usr/share/elasticsearch/config/analysis-ik/main.dic

USER elasticsearch