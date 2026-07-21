# 2025-10-20T11:33:22.863386300
import vitis

client = vitis.create_client()
client.set_workspace(path="MasterXSA")

platform = client.get_component(name="V1_0")
status = platform.build()

comp = client.get_component(name="GPIOV1")
comp.build()

status = comp.clean()

status = platform.build()

comp.build()

vitis.dispose()

