import subprocess
import time
import os
import sys

# Get device from environment variable or command line argument
DEVICE = os.environ.get('MAESTRO_DEVICE', sys.argv[1] if len(sys.argv) > 1 else "UP01240500000028")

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

def scroll_up(times=3):
    """Scroll up (finger moves down)"""
    for i in range(times):
        print(f"Scroll up {i+1}/{times}")
        adb_swipe(500, 500, 500, 1500, 500)

if __name__ == "__main__":
    print("\n--- CATEGORIES PAGE SCROLL ---")
    print("Scrolling DOWN...")
    scroll_down(5)
    time.sleep(1)
    print("Scrolling UP...")
    scroll_up(5)
    time.sleep(1)
