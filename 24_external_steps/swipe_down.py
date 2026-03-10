import subprocess
import time

DEVICE = "UP01240500000028"

def adb_swipe(x1, y1, x2, y2, duration=500):
    """Execute ADB swipe command"""
    cmd = f"adb -s {DEVICE} shell input swipe {x1} {y1} {x2} {y2} {duration}"
    print(f"Running: {cmd}")
    subprocess.run(cmd, shell=True)
    time.sleep(0.5)

def scroll_down(times=3):
    """Scroll down (finger moves up)"""
    for i in range(times):
        print(f"Scroll down {i+1}/{times}")
        adb_swipe(500, 1500, 500, 500, 500)

if __name__ == "__main__":
    print("=== Swipe down to find Google ===")
    scroll_down(1)  # Just 1 swipe, not 3
    print("=== Done ===")
