#!/usr/bin/env -S PYTHONPATH=../../../tools/extract-utils python3
from extract_utils.fixups_blob import blob_fixup, blob_fixups_user_type
from extract_utils.fixups_lib import lib_fixups
from extract_utils.main import ExtractUtils, ExtractUtilsModule

blob_fixups: blob_fixups_user_type = {
    ('vendor/lib64/mediadrm/libwvdrmengine.so', 'vendor/lib64/libwvhidl.so'): blob_fixup()
        .add_needed('libcrypto_shim.so'),
}

module = ExtractUtilsModule(
    'sm8350-common',
    'xiaomi',
    blob_fixups=blob_fixups,
    lib_fixups=lib_fixups,
    namespace_imports=[
        'device/xiaomi/sm8350-common',
        'hardware/qcom-caf/common/libqti-perfd-client',
        'hardware/qcom-caf/sm8350',
        'hardware/qcom-caf/wlan',
        'hardware/xiaomi',
        'vendor/qcom/opensource/commonsys/display',
        'vendor/qcom/opensource/commonsys-intf/display',
        'vendor/qcom/opensource/dataservices',
        'vendor/qcom/opensource/display',
    ],
)

if __name__ == '__main__':
    ExtractUtils.device(module).run()
