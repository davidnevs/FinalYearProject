# Dockerfile for ROS Noetic + Sawyer Simulation with OpenCV fix and GPU acceleration
FROM ros:noetic

SHELL ["/bin/bash", "-c"]
ENV DEBIAN_FRONTEND=noninteractive

# Install core development and ROS dependencies
RUN apt-get update && apt-get install -y \
    build-essential \
    python3-catkin-tools \
    git \
    wget \
    curl \
    sudo \
    net-tools \
    nano \
    x11-apps \
    mesa-utils \
    libglu1-mesa \
    libgl1-mesa-dri \
    libxext6 \
    libxrender1 \
    libxtst6 \
    libxi6 \
    libsm6 \
    libice6 \
    ros-noetic-gazebo-ros-pkgs \
    ros-noetic-gazebo-ros-control \
    ros-noetic-joint-state-publisher \
    ros-noetic-robot-state-publisher \
    ros-noetic-xacro \
    ros-noetic-controller-manager \
    ros-noetic-effort-controllers \
    ros-noetic-position-controllers \
    ros-noetic-velocity-controllers \
	ros-noetic-joint-state-controller \
    ros-noetic-industrial-msgs \
    ros-noetic-roslint \
    ros-noetic-tf-conversions \
    ros-noetic-image-proc \
    ros-noetic-nodelet \
    ros-noetic-class-loader \
    ros-noetic-rviz

# Install NVIDIA OpenGL and GLVND libraries for GPU-based rendering
RUN apt-get install -y \
    libglvnd-dev \
    libgl1-mesa-glx \
    libegl1-mesa \
    libgles2-mesa-dev \
    libnvidia-gl-535 

# Setup catkin workspace
RUN mkdir -p /root/sawyer_ws/src
WORKDIR /root/sawyer_ws/src

# Clone required packages
RUN git clone https://github.com/RethinkRobotics/sawyer_simulator.git && \
    git clone https://github.com/RethinkRobotics/intera_common.git && \
    git clone https://github.com/RethinkRobotics/sawyer_robot.git && \
    git clone -b melodic-devel https://github.com/RethinkRobotics-opensource/sns_ik.git

# Patch OpenCV flag for Noetic compatibility
RUN sed -i 's/CV_LOAD_IMAGE_UNCHANGED/cv::IMREAD_UNCHANGED/g' \
    /root/sawyer_ws/src/sawyer_simulator/sawyer_gazebo/src/head_interface.cpp

# Build workspace
WORKDIR /root/sawyer_ws
RUN source /opt/ros/noetic/setup.bash && \
    catkin config --extend /opt/ros/noetic && \
    catkin build

# Auto-source on start
RUN echo 'source /opt/ros/noetic/setup.bash' >> ~/.bashrc && \
    echo 'source /root/sawyer_ws/devel/setup.bash' >> ~/.bashrc && \
    echo 'cd /root/sawyer_ws' >> ~/.bashrc

# GPU-accelerated display variables
ENV DISPLAY=:0
ENV QT_X11_NO_MITSHM=1

# These are removed for GPU acceleration (use host drivers instead of Mesa)
# ENV LIBGL_ALWAYS_INDIRECT=1
# ENV LIBGL_ALWAYS_SOFTWARE=1

CMD ["/bin/bash"]