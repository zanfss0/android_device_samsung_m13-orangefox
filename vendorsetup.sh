#
# SPDX-License-Identifier: Apache-2.0
#
# Variaveis do OrangeFox para o Galaxy M13 (m13)

if [ "$1" = "m13" ] || [ "$FOX_BUILD_DEVICE" = "m13" ]; then
    export LC_ALL="C"
    export ALLOW_MISSING_DEPENDENCIES=true
    export FOX_BUILD_DEVICE="m13"
    export FOX_TARGET_DEVICES="m13,m13ub"
    export TARGET_DEVICE_ALT="m13ub"
    export FOX_BUILD_TYPE="Unofficial"

    # Aparelho
    export FOX_SAMSUNG_DEVICE=1
    export FOX_RECOVERY_INSTALL_PARTITION="/dev/block/bootdevice/by-name/recovery"
    export FOX_RECOVERY_SYSTEM_PARTITION="/dev/block/mapper/system"
    export FOX_RECOVERY_VENDOR_PARTITION="/dev/block/mapper/vendor"
    # Vanilla: nunca altera o boot.img sozinho
    export FOX_VANILLA_BUILD=1
    export OF_NO_TREBLE_COMPATIBILITY_CHECK=1
    export OF_QUICK_BACKUP_LIST="/boot;/dtbo;/recovery;"

    # Tela 1080x2408 com notch central em V
    export OF_SCREEN_H=2408
    export OF_STATUS_H=96
    export OF_STATUS_INDENT_LEFT=48
    export OF_STATUS_INDENT_RIGHT=48
    export OF_CLOCK_POS=1
    export OF_ALLOW_DISABLE_NAVBAR=0

    # Sem LED de notificacao nem lanterna pelo recovery
    export OF_USE_GREEN_LED=0
    export OF_FLASHLIGHT_ENABLE=0

    # Ferramentas
    export FOX_USE_BASH_SHELL=1
    export FOX_ASH_IS_BASH=1
    export FOX_USE_TAR_BINARY=1
    export FOX_USE_SED_BINARY=1
    export FOX_USE_XZ_UTILS=1
    # Sem nano: ele estoura a particao de 53 MB
    export FOX_EXCLUDE_NANO_EDITOR=1
    export FOX_ENABLE_APP_MANAGER=1
    export FOX_DELETE_AROMAFM=1
fi
