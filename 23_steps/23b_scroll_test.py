import subprocess
import time
import sys
import os

# Get device from command line arg, environment variable, or use default
DEVICE = sys.argv[1] if len(sys.argv) > 1 else os.environ.get('MAESTRO_DEVICE', os.environ.get('DEVICE', 'UP01240500000028'))

def adb_swipe(x1, y1, x2, y2, duration=500):
    """Execute ADB swipe command"""
    cmd = f"adb -s {DEVICE} shell input swipe {x1} {y1} {x2} {y2} {duration}"
    print(f"Running: {cmd}")
    subprocess.run(cmd, shell=True)
    time.sleep(0.5)

def adb_tap(x, y):
    """Execute ADB tap command"""
    cmd = f"adb -s {DEVICE} shell input tap {x} {y}"
    print(f"Running: {cmd}")
    subprocess.run(cmd, shell=True)
    time.sleep(1)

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

def swipe_left(times=3):
    """Swipe left (finger moves left)"""
    for i in range(times):
        print(f"Swipe left {i+1}/{times}")
        adb_swipe(900, 800, 100, 800, 500)

def swipe_right(times=3):
    """Swipe right (finger moves right)"""
    for i in range(times):
        print(f"Swipe right {i+1}/{times}")
        adb_swipe(100, 800, 900, 800, 500)

if __name__ == "__main__":
    print("=== App Center Scroll Test ===")

    # Featured page scroll test
    print("\n--- FEATURED PAGE ---")
    print("Scrolling DOWN...")
    scroll_down(5)
    time.sleep(1)
    print("Scrolling UP...")
    scroll_up(5)
    time.sleep(1)

    # Tap on Essential Apps tab (approximate coordinates)
    print("\n--- TAP: Essential Apps ---")
    adb_tap(540, 250)  # Center tab
    time.sleep(3)

    # Essential Apps page scroll test
    print("\n--- ESSENTIAL APPS PAGE ---")
    print("Scrolling DOWN...")
    scroll_down(5)
    time.sleep(1)
    print("Scrolling UP...")
    scroll_up(5)
    time.sleep(1)

    # Scroll down a bit to see app rows
    print("\n--- Scroll down to see app rows ---")
    scroll_down(2)
    time.sleep(1)

    # Horizontal swipe on first app row (Y=600)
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

    # Scroll down a bit to see next row
    print("\n--- Scroll down to next row ---")
    scroll_down(1)
    time.sleep(1)

    # Horizontal swipe on second app row (Y=600)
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

    # Scroll back up to top
    print("\n--- Scroll back up ---")
    scroll_up(3)
    time.sleep(1)

    # Tap on Categories tab (approximate coordinates)
    print("\n--- TAP: Categories ---")
    adb_tap(810, 250)  # Right tab
    time.sleep(3)

    # Categories page scroll test
    print("\n--- CATEGORIES PAGE ---")
    print("Scrolling DOWN...")
    scroll_down(5)
    time.sleep(1)
    print("Scrolling UP...")
    scroll_up(5)
    time.sleep(1)

    # Go back to Featured tab for logout
    print("\n--- Go back to Featured ---")
    adb_tap(270, 250)  # Left tab (Featured)
    time.sleep(3)

    print("\n=== Scroll Test Complete ===")
