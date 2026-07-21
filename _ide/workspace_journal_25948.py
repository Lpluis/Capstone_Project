# 2025-11-03T14:20:05.271142900
import vitis

client = vitis.create_client()
client.set_workspace(path="MasterXSA")

advanced_options = client.create_advanced_options_dict(dt_overlay="0")

platform = client.create_platform_component(name = "V1_2",hw_design = "$COMPONENT_LOCATION/../LL_CoraZ7_V1.2.xsa",os = "standalone",cpu = "ps7_cortexa9_0",domain_name = "standalone_ps7_cortexa9_0",generate_dtb = False,advanced_options = advanced_options,compiler = "gcc")

platform = client.get_component(name="V1_2")
status = platform.build()

status = platform.build()

comp = client.get_component(name="SPI")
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

status = platform.build()

comp.build()

vitis.dispose()

