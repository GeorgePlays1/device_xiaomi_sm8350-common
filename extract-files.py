#!/usr/bin/env -S PYTHONPATH=../../../tools/extract-utils python3
from extract_utils.main import ExtractUtils, ExtractUtilsModule

module = ExtractUtilsModule(
    'sm8350-common',
    'xiaomi',
    namespace_imports=['device/xiaomi/sm8350-common'],
)

if __name__ == '__main__':
    ExtractUtils.device(module).run()
