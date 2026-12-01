
import json
import threading
import paho.mqtt.client as mqtt

with open("device_credentials.json") as f:
    devices = json.load(f)

device = next(
    d for d in devices
    if d["device"] == "DC-BOG-001"
)

connected = threading.Event()

def on_connect(client, userdata, flags, reason_code, properties):
    print("MQTT connection:", reason_code)
    if reason_code == 0:
        connected.set()

client = mqtt.Client(
    mqtt.CallbackAPIVersion.VERSION2,
    client_id=device["device"]
)

client.username_pw_set(device["token"])
client.on_connect = on_connect

telemetry = {
    "cpu_usage": 42.5,
    "memory_usage": 65.2,
    "temperature": 23.8,
    "humidity": 45.0,
    "power_kw": 3.2,
    "network_mbps": 125.4,
    "ups_battery": 98
}

client.connect("127.0.0.1", 1883, 60)
client.loop_start()

try:
    if not connected.wait(timeout=10):
        raise RuntimeError("MQTT authentication failed")

    message = client.publish(
        "v1/devices/me/telemetry",
        json.dumps(telemetry),
        qos=1
    )

    message.wait_for_publish(timeout=10)

    if not message.is_published():
        raise RuntimeError("Telemetry publication failed")

    print("Device:", device["device"])
    print("Telemetry published successfully")
    print(json.dumps(telemetry, indent=2))

finally:
    client.disconnect()
    client.loop_stop()
