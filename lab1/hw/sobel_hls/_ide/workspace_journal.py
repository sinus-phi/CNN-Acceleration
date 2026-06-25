# 2026-06-14T21:03:10.263406300
import vitis

client = vitis.create_client()
client.set_workspace(path="sobel_hls")

vitis.dispose()

