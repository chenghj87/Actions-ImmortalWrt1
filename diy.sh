# 请在下方输入自定义命令(一般用来安装第三方插件)(可以留空)
# Please enter the custom command below (usually used to install third-party plugins) (can be left blank)
# git clone --depth=1 https://github.com/EOYOHOO/UA2F.git package/UA2F
# git clone --depth=1 https://github.com/EOYOHOO/rkp-ipid.git package/rkp-ipid

# Fix Linux 6.18 Kconfig non-in



#!/bin/bash

# Linux 6.18 Kconfig compatibility fix


#!/bin/bash

# Linux 6.18 Kconfig compatibility fix



#!/bin/bash

# Linux 6.18 Kconfig compatibility fix

KERNEL_CONFIG="target/linux/generic/config-6.18"

if [ ! -f "$KERNEL_CONFIG" ]; then
    echo "ERROR: $KERNEL_CONFIG not found"
    exit 1
fi

# Explicitly define new kernel configuration symbols
for CONFIG in \
    "CONFIG_MEMCG_V1" \
    "CONFIG_CGROUP_FREEZER" \
    "CONFIG_CPUSETS_V1"
do
    if ! grep -q "^# ${CONFIG} is not set$" "$KERNEL_CONFIG" \
       && ! grep -q "^${CONFIG}=" "$KERNEL_CONFIG"; then
        echo "# ${CONFIG} is not set" >> "$KERNEL_CONFIG"
        echo "Added: ${CONFIG} disabled"
    fi
done

echo "Linux 6.18 Kconfig fix completed."


