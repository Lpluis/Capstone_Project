# 2025-11-04T15:40:47.886108800
import vitis

client = vitis.create_client()
client.set_workspace(path="MasterXSA")

platform = client.get_component(name="V1_2")
status = platform.build()

comp = client.get_component(name="PWM")
comp.build()

status = platform.build()

comp.build()

status = platform.build()

comp.build()

status = platform.build()

comp.build()

status = platform.build()

comp.build()

status = comp.clean()

status = platform.build()

comp.build()

status = platform.build()

comp.build()

vitis.dispose()

