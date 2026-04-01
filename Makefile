ARCHS = arm64 arm64e
TARGET = iphone:clang:latest:15.0

include $(THEOS)/makefiles/common.mk

TWEAK_NAME = damage
damage_FILES = Tweak.xm
damage_CFLAGS = -fobjc-arc

include $(THEOS_MAKE_PATH)/tweak.mk

SUBSTRATE_TWEAK_STAGING_DIR = $(THEOS_STAGING_DIR)/Library/MobileSubstrate/DynamicLibraries
