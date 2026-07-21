# 2025-11-03T14:08:38.551200100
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

comp = client.create_app_component(name="SPI",platform = "$COMPONENT_LOCATION/../V1_0/export/V1_0/V1_0.xpfm",domain = "standalone_ps7_cortexa9_0")

status = platform.update_hw(hw_design = "$COMPONENT_LOCATION/../LL_CoraZ7_V1.2.xsa")

status = platform.build()

status = platform.build()

comp = client.get_component(name="SPI")
comp.build()

status = platform.update_hw(hw_design = "$COMPONENT_LOCATION/../LL_CoraZ7_V1.2.xsa")

status = comp.clean()

comp = client.get_component(name="PWM")
comp = client.get_component(name="PWM")
status = comp.clean()

status = comp.clean()

status = platform.build()

comp = client.get_component(name="SPI")
status = comp.clean()

status = comp.clean()

status = comp.clean()

status = platform.update_hw(hw_design = "$COMPONENT_LOCATION/../LL_CoraZ7_V1.2.xsa")

vitis.dispose()

