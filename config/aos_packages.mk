# AtigaOS Packages
PRODUCT_PACKAGES += \
    AccessibilityMenu \
    ArborQuickStep \
    Contacts \
    DeskClock \
    Dialer \
    LatinIME \
    ThemePicker \
    messaging

# Include AtigaOS LatinIME dictionaries
PRODUCT_PACKAGE_OVERLAYS += vendor/aps/overlay/dictionaries

PRODUCT_DEXPREOPT_SPEED_APPS += \
    ArborQuickStep
