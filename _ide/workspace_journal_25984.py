# 2025-10-20T09:46:27.727567400
import vitis

client = vitis.create_client()
client.set_workspace(path="MasterXSA")

platform = client.get_component(name="V1_0")
status = platform.build()

comp = client.get_component(name="GPIOV1")
comp.build()

status = platform.build()

comp.build()

status = platform.build()

comp.build()

status = platform.build()

comp.build()

vitis.dispose()

