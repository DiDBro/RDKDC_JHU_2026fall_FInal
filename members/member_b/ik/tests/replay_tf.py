"""Compare logged joint fixtures with the Jazzy UR5 model. No driver topics."""
import csv
import math
import os
import time
from pathlib import Path

import rclpy
from sensor_msgs.msg import JointState
from tf2_ros import Buffer, TransformListener

root = Path(__file__).resolve().parents[1] / "results"


def replay(node):
    buffer = Buffer()
    listener = TransformListener(buffer, node)
    pub = node.create_publisher(JointState, "/mb_fixture/states", 10)
    msg = JointState()
    msg.name = [name + "_joint" for name in (
        "shoulder_pan", "shoulder_lift", "elbow", "wrist_1", "wrist_2", "wrist_3")]
    with (root / "tf_check.csv").open("w", newline="") as dest:
        log = csv.writer(dest)
        log.writerow(["case", "index", "positionErrorM", "rotationErrorFro", "fkDifferenceM"])
        for name, offset in [("samples", (0, 0, 0)), ("cycle", (.049, 0, .12228)),
                             ("alternate", (-.01, .012, .105))]:
            with (root / (name + ".csv")).open() as source:
                rows = list(csv.DictReader(source))
            assert len(rows) == (151 if name == "samples" else 321)
            errors = []
            for row in rows:
                msg.position = [float(row["q" + str(i)]) for i in range(1, 7)]
                time.sleep(.024)
                for _ in range(40):
                    msg.header.stamp = node.get_clock().now().to_msg()
                    stamp = rclpy.time.Time.from_msg(msg.header.stamp)
                    pub.publish(msg)
                    until = time.monotonic() + .12
                    while time.monotonic() < until:
                        rclpy.spin_once(node, timeout_sec=.01)
                        if buffer.can_transform("base_link", "tool0", stamp):
                            break
                    if buffer.can_transform("base_link", "tool0", stamp):
                        break
                tr = buffer.lookup_transform("base_link", "tool0", stamp).transform
                t, q = tr.translation, tr.rotation
                x, y, z, w = q.x, q.y, q.z, q.w
                # Apply the recorded offset using the TF quaternion.
                a, b, c = offset
                u, v, h = 2*(y*c-z*b), 2*(z*a-x*c), 2*(x*b-y*a)
                point = (t.x+a+w*u+y*h-z*v, t.y+b+w*v+z*u-x*h, t.z+c+w*h+x*v-y*u)
                goal = tuple(float(row["goal" + k]) for k in "XYZ")
                recorded = tuple(float(row[k]) for k in "xyz")
                # All three fixtures hold the same tool0 orientation.
                # Right multiplication by fixed tool rotation preserves Frobenius error.
                rot = math.sqrt(8*(w*w+z*z+(x+y)**2/2))
                err = math.dist(point, goal), rot, math.dist(point, recorded)
                assert err[2] < 1e-8 and abs(rot-float(row["rotationFro"])) < 1e-8
                assert err[0] < 1e-5 and rot < 1e-4
                log.writerow([name, row["i"], *err])
                errors.append(err)
            print(name, len(errors), "max [position m, rotation Fro, FK mismatch m]",
                  list(map(max, zip(*errors))), flush=True)
    listener.unregister()


if __name__ == "__main__":
    if os.environ.get("ROS_AUTOMATIC_DISCOVERY_RANGE") != "LOCALHOST":
        raise RuntimeError("Run with replay_tf.sh in a local isolated domain.")
    rclpy.init(args=["--ros-args", "-r", "/tf:=/mb_fixture/tf",
                      "-r", "/tf_static:=/mb_fixture/tf_static"])
    node = rclpy.create_node("member_b_log_check")
    try:
        replay(node)
    finally:
        node.destroy_node()
        rclpy.shutdown()
