# 请在下方输入自定义命令(一般用来安装第三方插件)(可以留空)
# Please enter the custom command below (usually used to install third-party plugins) (can be left blank)
# git clone --depth=1 https://github.com/EOYOHOO/UA2F.git package/UA2F
# git clone --depth=1 https://github.com/EOYOHOO/rkp-ipid.git package/rkp-ipid

# Fix Linux 6.18 Kconfig non-interactive configuration
KERNEL_CONFIG="target/linux/generic/config-6.18"

if [ -f "$KERNEL_CONFIG" ]; then
    if ! grep -q '^# CONFIG_MEMCG_V1 is not set$' "$KERNEL_CONFIG"; then
        echo '# CONFIG_MEMCG_V1 is not set' >> "$KERNEL_CONFIG"
    fi
fi
