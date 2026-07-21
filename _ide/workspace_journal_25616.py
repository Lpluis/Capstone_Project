# 2025-10-29T12:39:17.948949600
import vitis

client = vitis.create_client()
client.set_workspace(path="MasterXSA")

comp = client.create_app_component(name="PWM",platform = "$COMPONENT_LOCATION/../V1_0/export/V1_0/V1_0.xpfm",domain = "standalone_ps7_cortexa9_0")

platform = client.get_component(name="V1_0")
status = platform.build()

comp = client.get_component(name="PWM")
comp.build()

status = platform.build()

comp.build()

status = platform.build()

vitis.dispose()

comp.build()

status = platform.build()

comp.build()

status = platform.build()

comp.build()

status = platform.build()

comp.build()

status = platform.build()

comp.build()

