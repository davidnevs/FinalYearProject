#!/usr/bin/env python3

import rospy
from intera_core_msgs.msg import JointCommand

def main():
    rospy.init_node('sawyer_joint_commander')

    pub = rospy.Publisher(
        '/robot/limb/right/joint_command',
        JointCommand,
        queue_size=10
    )

    rospy.sleep(1)

    cmd = JointCommand()
    cmd.mode = JointCommand.POSITION_MODE
    cmd.names = [
        'right_j0', 'right_j1', 'right_j2', 'right_j3',
        'right_j4', 'right_j5', 'right_j6'
    ]
    cmd.position = [0.0, -1.0, 0.0, 1.5, 0.0, 1.0, 0.0]

    rate = rospy.Rate(10)
    while not rospy.is_shutdown():
        pub.publish(cmd)
        rate.sleep()

if __name__ == '__main__':
    main()
