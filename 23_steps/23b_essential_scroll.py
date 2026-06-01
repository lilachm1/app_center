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
    print("\n--- ESSENTIAL APPS PAGE SCROLL ---")
    print("Scrolling DOWN...")
    scroll_down(5)
    time.sleep(1)
    print("Scrolling UP...")
    scroll_up(5)
    time.sleep(1)

    # Scroll down to see app rows
    print("\n--- Scroll down to see app rows ---")
    scroll_down(2)
    time.sleep(1)

    # Horizontal swipe on first row
    print("\n--- SWIPE: First row - left then right (Y=600) ---")
    print("Swiping LEFT...")
    for i in range(3):
        print(f"Swipe left {i+1}/3")
        adb_swipe(900, 600, 100, 600, 500)
    time.sleep(1)
    print("Swiping RIGHT...")
    for i in range(3):
        print(f"Swipe right {i+1}/3")
        adb_swipe(100, 600, 900, 600, 500)
    time.sleep(1)

    # Scroll to next row
    print("\n--- Scroll down to next row ---")
    scroll_down(1)
    time.sleep(1)

    # Horizontal swipe on second row
    print("\n--- SWIPE: Second row - left then right (Y=600) ---")
    print("Swiping LEFT...")
    for i in range(3):
        print(f"Swipe left {i+1}/3")
        adb_swipe(900, 600, 100, 600, 500)
    time.sleep(1)
    print("Swiping RIGHT...")
    for i in range(3):
        print(f"Swipe right {i+1}/3")
        adb_swipe(100, 600, 900, 600, 500)
    time.sleep(1)

    # Scroll back up
    print("\n--- Scroll back up ---")
    scroll_up(3)
    time.sleep(1)
