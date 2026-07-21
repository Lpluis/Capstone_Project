# 2025-10-14T09:28:01.558136200
import vitis

client = vitis.create_client()
client.set_workspace(path="MasterXSA")

platform = client.get_component(name="V1_0")
status = platform.build()

status = platform.build()

comp = client.get_component(name="GPIOV1")
comp.build()

vitis.dispose()

vitis.dispose()

