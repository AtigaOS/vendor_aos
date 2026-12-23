# AtigaOS Packages
PRODUCT_PACKAGES += \
    ArborQuickStep \
    LatinIME

# Include AtigaOS LatinIME dictionaries
PRODUCT_PACKAGE_OVERLAYS += vendor/aps/overlay/dictionaries

PRODUCT_DEXPREOPT_SPEED_APPS += \
    ArborQuickStep
