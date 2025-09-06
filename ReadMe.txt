SAWYER ROBOT SIMULATION - README

Docker Build & Run Instructions:
--------------------------------
1. Clone or copy the project directory to your machine.

2. Open a terminal in the project root and build the Docker image:
   docker build -t sawyer-sim .

3. Once built, launch the container with the correct environment:
   chmod +x run.sh
   ./run.sh

   This script sets environment variables for X11 display forwarding
   and NVIDIA GPU passthrough, required for GUI-based simulation.

Overview:
---------
This project provides a full simulation setup for the Rethink Robotics Sawyer arm using ROS Noetic, Gazebo, and RViz. It is containerised via Docker and supports GPU-accelerated rendering through WSL2 on Windows using GWSL.

Requirements:
-------------
- Windows 10/11 with WSL2
- Docker (with NVIDIA Toolkit for GPU passthrough)
- GWSL or another X11 display server (e.g. VcXsrv)
- NVIDIA GPU with correct OpenGL drivers
- Optional: Python 3 inside the container for running control scripts

How to Run the Simulation:
--------------------------
1. Open a new terminal and run:
   roscore

2. Open another terminal and launch the simulation:
   roslaunch sawyer_gazebo sawyer_world.launch

3. Open a third terminal and start RViz:
   rviz

4. To control the robot:
   a) Enter the container shell:
      docker exec -it sawyer-sim bash

   b) Run the test control script:
      rosrun sawyer_sim_examples move_sawyer.py
	  
	  how to import file
	  
	  # 1. Navigate to the scripts folder
		cd ~/sawyer_ws/src/sawyer_simulator/sawyer_sim_examples/scripts

	  # 2. Create and edit the file
		nano move_sawyer.py
		
		chmod +x move_sawyer.py


		
	 

Notes:
------
- The container must be run with access to the host GPU for Gazebo and RViz to display properly.
- GUI rendering will fail if Docker is blacklisted in GWSL — remove Docker from the GWSL blacklist if needed.
- The simulation supports both scripted and manual command-line robot control.
- Example code to move the robot manually - 

rostopic pub -1 /robot/limb/right/joint_command intera_core_msgs/JointCommand \
"mode: 1
names:
- right_j0
- right_j1
- right_j2
- right_j3
- right_j4
- right_j5
- right_j6
position:
- 0.5
- 0
- 0
- 0
- 0
- 0
- 0"



Files Included:
---------------
- Dockerfile        - Defines the simulation container setup
- run.sh            - Launches the Docker container with correct environment
- move_sawyer.py    - Python script to control all Sawyer joints



