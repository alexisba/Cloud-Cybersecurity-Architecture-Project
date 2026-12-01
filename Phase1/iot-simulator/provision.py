
import os
import json
import requests
from pathlib import Path
from dotenv import load_dotenv

load_dotenv(dotenv_path=".env")

BASE_URL = os.environ["TB_URL"]

with open("inventory.json", encoding="utf-8") as f:
    inventory = json.load(f)

# Initial deployment: AWS Labs only
TARGET_TENANTS = list(inventory.keys())

credentials = []

def api(method, endpoint, key, **kwargs):
    response = requests.request(
        method,
        f"{BASE_URL}{endpoint}",
        headers={"X-Authorization": f"ApiKey {key}"},
        timeout=30,
        **kwargs
    )
    response.raise_for_status()
    return response.json() if response.content else None


for tenant in TARGET_TENANTS:
    config = inventory[tenant]
    key = os.environ[config["api_key_env"]]

    print(f"\n=== {tenant} ===")

    customers = api(
        "GET", "/api/customers", key,
        params={"pageSize": 100, "page": 0}
    )["data"]

    customer_map = {
        c["title"]: c["id"]["id"]
        for c in customers
    }

    for customer in config["customers"]:
        customer_id = customer_map[customer["name"]]

        for i in range(1, customer["count"] + 1):
            name = f"{customer['prefix']}-{i:03d}"

            response = requests.get(
                f"{BASE_URL}/api/tenant/devices",
                headers={"X-Authorization": f"ApiKey {key}"},
                params={"deviceName": name},
                timeout=30
            )

            if response.status_code == 404:
                device = api(
                    "POST", "/api/device", key,
                    json={
                        "name": name,
                        "type": customer["device_type"]
                    }
                )
                print(f"CREATED: {name}")
            else:
                response.raise_for_status()
                device = response.json()
                print(f"EXISTS: {name}")

            device_id = device["id"]["id"]
            assigned = device.get("customerId") or {}
            current_id = assigned.get("id")

            if current_id != customer_id:
                if current_id not in (
                    None,
                    "13814000-1dd2-11b2-8080-808080808080"
                ):
                    raise RuntimeError(
                        f"{name} belongs to another customer"
                    )

                api(
                    "POST",
                    f"/api/customer/{customer_id}/device/{device_id}",
                    key
                )

            credential = api(
                "GET",
                f"/api/device/{device_id}/credentials",
                key
            )

            credentials.append({
                "tenant": tenant,
                "customer": customer["name"],
                "device": name,
                "device_type": customer["device_type"],
                "device_id": device_id,
                "token": credential["credentialsId"]
            })

os.umask(0o077)

path = Path("device_credentials.json")
path.touch(mode=0o600, exist_ok=True)
path.chmod(0o600)

with path.open("w") as f:
    json.dump(credentials, f, indent=2)

print(f"\nProvisioned devices: {len(credentials)}")
print("Device credentials stored securely.")
