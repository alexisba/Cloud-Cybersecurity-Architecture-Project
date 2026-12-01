
import argparse
import json
import time
import threading
import paho.mqtt.client as mqtt

from telemetry import generate_telemetry

parser = argparse.ArgumentParser()
parser.add_argument("--devices", type=int, default=10)
parser.add_argument("--interval", type=float, default=10)
parser.add_argument("--duration", type=int, default=300)
args = parser.parse_args()

if not 1 <= args.devices <= 160:
    parser.error("Devices must be between 1 and 160")

if args.interval < 1 or args.duration < 1:
    parser.error("Invalid interval or duration")

with open("device_credentials.json") as f:
    devices = json.load(f)[:args.devices]

clients = []
published = 0
failed = 0

def on_connect(client, userdata, flags, reason_code, properties):
    if reason_code == 0:
        userdata["connected"].set()
    else:
        print("Connection rejected:", userdata["device"])

def on_disconnect(client, userdata, flags, reason_code, properties):
    userdata["connected"].clear()

try:
    for device in devices:
        state = {
            "device": device["device"],
            "connected": threading.Event()
        }

        client = mqtt.Client(
            mqtt.CallbackAPIVersion.VERSION2,
            client_id=device["device"],
            userdata=state
        )

        client.username_pw_set(device["token"])
        client.on_connect = on_connect
        client.on_disconnect = on_disconnect
        client.reconnect_delay_set(1, 30)

        client.connect("127.0.0.1", 1883, 60)
        client.loop_start()
        clients.append((client, device, state))

        if not state["connected"].wait(10):
            raise RuntimeError(
                f"Connection failed: {device['device']}"
            )

        print("CONNECTED:", device["device"])

    start = time.monotonic()

    while time.monotonic() - start < args.duration:
        cycle_start = time.monotonic()

        for client, device, state in clients:
            if not state["connected"].is_set():
                failed += 1
                continue

            payload = generate_telemetry(
                device["device_type"]
            )

            try:
                message = client.publish(
                    "v1/devices/me/telemetry",
                    json.dumps(payload),
                    qos=1
                )

                message.wait_for_publish(timeout=5)

                if message.is_published():
                    published += 1
                else:
                    failed += 1

            except (RuntimeError, ValueError):
                failed += 1

        elapsed = time.monotonic() - start

        print(
            f"Elapsed: {elapsed:.1f}s | "
            f"Published: {published} | "
            f"Failed: {failed}",
            flush=True
        )

        remaining = args.duration - elapsed
        delay = args.interval - (
            time.monotonic() - cycle_start
        )

        time.sleep(max(0, min(delay, remaining)))

except KeyboardInterrupt:
    print("\nSimulation interrupted.")

finally:
    for client, device, state in clients:
        client.disconnect()
        client.loop_stop()

    print("\n=== SIMULATION SUMMARY ===")
    print("Devices connected:", len(clients))
    print("Messages acknowledged:", published)
    print("Failed publications:", failed)
