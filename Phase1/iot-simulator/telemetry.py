
import random


def generate_telemetry(device_type):

    if device_type == "datacenter":
        return {
            "cpu_usage": round(random.uniform(15, 85), 2),
            "memory_usage": round(random.uniform(30, 90), 2),
            "temperature": round(random.uniform(18, 30), 2),
            "humidity": round(random.uniform(35, 60), 2),
            "power_kw": round(random.uniform(1, 5), 2),
            "network_mbps": round(random.uniform(20, 900), 2),
            "ups_battery": random.randint(85, 100)
        }

    elif device_type == "smartbuilding":
        return {
            "temperature": round(random.uniform(18, 28), 2),
            "humidity": round(random.uniform(35, 65), 2),
            "co2_ppm": random.randint(400, 1200),
            "occupancy": random.randint(0, 30),
            "power_kw": round(random.uniform(0.5, 10), 2),
            "light_lux": random.randint(100, 800),
            "hvac_active": random.choice([True, False])
        }

    elif device_type == "industrial":
        return {
            "temperature": round(random.uniform(40, 85), 2),
            "vibration": round(random.uniform(0.5, 5), 2),
            "pressure_bar": round(random.uniform(2, 8), 2),
            "motor_rpm": random.randint(800, 3000),
            "power_kw": round(random.uniform(5, 30), 2),
            "operational": True
        }

    raise ValueError(f"Unknown device type: {device_type}")


if __name__ == "__main__":
    for device_type in [
        "datacenter",
        "smartbuilding",
        "industrial"
    ]:
        print(device_type, generate_telemetry(device_type))
