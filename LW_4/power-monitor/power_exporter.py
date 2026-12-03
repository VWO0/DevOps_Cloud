from http.server import HTTPServer, BaseHTTPRequestHandler
import time
import math

class PowerExporter(BaseHTTPRequestHandler):
    def do_GET(self):
        if self.path != "/metrics":
            self.send_response(404)
            self.end_headers()
            return

        t = time.time()

        voltage = 230 + 2 * math.sin(t / 30)
        load = 45 + 8 * math.sin(t / 20)
        battery = 98 - (t % 3600) / 3600
        runtime = 2400 + 100 * math.sin(t / 60)
        temperature = 28 + 2 * math.sin(t / 45)

        metrics = f"""# HELP ups_input_voltage_volts Simulated UPS input voltage
# TYPE ups_input_voltage_volts gauge
ups_input_voltage_volts {voltage:.2f}
# HELP ups_load_percent Simulated UPS load
# TYPE ups_load_percent gauge
ups_load_percent {load:.2f}
# HELP ups_battery_charge_percent Simulated battery charge
# TYPE ups_battery_charge_percent gauge
ups_battery_charge_percent {battery:.2f}
# HELP ups_battery_runtime_seconds Simulated battery runtime
# TYPE ups_battery_runtime_seconds gauge
ups_battery_runtime_seconds {runtime:.2f}
# HELP ups_temperature_celsius Simulated UPS temperature
# TYPE ups_temperature_celsius gauge
ups_temperature_celsius {temperature:.2f}
# HELP ups_status_on_battery Simulated battery status (0=normal, 1=battery)
# TYPE ups_status_on_battery gauge
ups_status_on_battery 0
"""
        data = metrics.encode()
        self.send_response(200)
        self.send_header("Content-Type", "text/plain; version=0.0.4")
        self.send_header("Content-Length", str(len(data)))
        self.end_headers()
        self.wfile.write(data)

HTTPServer(("0.0.0.0", 9200), PowerExporter).serve_forever()
