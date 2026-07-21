# 2025-11-03T14:35:29.047966400
import vitis

client = vitis.create_client()
client.set_workspace(path="MasterXSA")

platform = client.get_component(name="V1_2")
status = platform.build()

comp = client.get_component(name="GPIOV1")
comp.build()

status = platform.build()

comp = client.get_component(name="SPI")
comp.build()

status = platform.build()

status = comp.clean()

status = comp.clean()

status = comp.clean()

comp.build()

status = platform.build()

comp.build()

status = platform.build()

comp.build()

client.delete_component(name="V1_0")

client.delete_component(name="V1_0")

status = platform.build()

comp.build()

status = comp.clean()

status = platform.build()

comp.build()

status = platform.build()

comp.build()

vitis.dispose()

vitis.dispose()

