#!/bin/bash

# 1. docker run 명령어 뒤에 붙은 첫 번째 인자(이미지 URL)를 변수에 저장
IMAGE_URL=$1

# 2. 해당 URL에서 이미지를 다운로드하고, 이름을 'input.jpg'로 강제 저장
# (세 번째 이미지에서 'input.jpg' ... Predicted... 라고 나옵니다)
wget -O input.jpg $IMAGE_URL

# 3. 튜토리얼의 객체 검출 명령어 실행
# 단, 'data/dog.jpg' 대신 방금 다운로드한 'input.jpg'를 사용
./darknet detector test cfg/coco.data cfg/yolov3.cfg yolov3.weights input.jpg


