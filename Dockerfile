# Use the official ROS 2 Humble desktop-full image as the base
FROM osrf/ros:humble-desktop-full

# Set non-interactive to avoid prompts during installation
ENV DEBIAN_FRONTEND=noninteractive

# Install Gazebo, OpenGL test utilities, and other useful packages
RUN apt-get update && apt-get install -y \
    ros-humble-gazebo-* \
    x11-apps \
    mesa-utils \
    && rm -rf /var/lib/apt/lists/*

# Update bashrc
RUN echo "source /opt/ros/humble/setup.bash" >> /root/.bashrc
# Create a directory for the ROS 2 workspace
RUN mkdir -p /home/ros/ros2_ws/src

# Set the working directory
WORKDIR /home/ros/ros2_ws

# Source ROS 2 setup in the entrypoint
CMD ["bash"]