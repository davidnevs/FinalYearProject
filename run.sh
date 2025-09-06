#!/bin/bash

docker run -it --rm \
  --gpus all \
  --name sawyer-sim \
  --env="DISPLAY=:0" \
  --env="QT_X11_NO_MITSHM=1" \
  --env="NVIDIA_DRIVER_CAPABILITIES=all" \
  --env="ROS_MASTER_URI=http://localhost:11311" \
  --env="ROS_IP=127.0.0.1" \
  --volume="/tmp/.X11-unix:/tmp/.X11-unix:rw" \
  sawyer-sim
