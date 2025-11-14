# 1. 베이스 이미지 설정 (Ubuntu 20.04 리눅스 환경)
FROM ubuntu:20.04

# 2. 작업 디렉토리 설정 (이후 모든 명령어는 /app 폴더 안에서 실행)
WORKDIR /app

# 3. 튜토리얼(두 번째 이미지) 수행에 필요한 도구들 설치
# RUN: Docker 이미지를 빌드(build)할 때 실행되는 명령어
RUN apt-get update && apt-get install -y \
    git \
    build-essential \
    wget \
    ca-certificates

# 4. 튜토리얼대로 Darknet 소스 코드 클론
RUN git clone https://github.com/pjreddie/darknet

# 5. /app/darknet 폴더로 작업 디렉토리 이동
WORKDIR /app/darknet

# 6. Darknet 컴파일 (튜토리얼의 'make' 명령어)
RUN make

# 7. 튜토리얼대로 미리 학습된 가중치(weights) 파일 다운로드
RUN wget https://data.pjreddie.com/files/yolov3.weights

# 8. '기대하는 최종결과물'(세 번째 이미지)을 실행할 스크립트 파일을 복사
# (이 파일은 바로 다음에 만들 겁니다)
COPY run_yolo.sh .

# 9. 스크립트에 실행 권한 부여
RUN chmod +x run_yolo.sh

# 10. 이 Docker 이미지가 실행될 때(run) 최종적으로 실행할 명령어
# 'docker run ... [URL]' 에서 [URL] 부분이 이 스크립트의 첫 번째 인자($1)로 전달됩니다.
ENTRYPOINT ["./run_yolo.sh"]