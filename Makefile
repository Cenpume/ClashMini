TARGET := iphone:clang:9.3:6.0
ARCHS := armv7
SDKVERSION := 9.3

include $(THEOS)/makefiles/common.mk

APPLICATION_NAME := ClashMini

ClashMini_FILES := \
    main.m \
    AppDelegate.m \
    CMBaseViewController.m \
    CMRootTabBarController.m \
    CMNodesViewController.m \
    CMConfigViewController.m \
    CMStatusViewController.m \
    CMSettingsViewController.m \
    CMLogsViewController.m \
    CMLogStore.m \
    CMCoreManager.m

ClashMini_FRAMEWORKS := UIKit Foundation CoreGraphics
ClashMini_LIBRARIES := objc
# 允许旧 SDK 的 module.map 警告通过
ClashMini_CFLAGS += -Wno-error=deprecated-module-dot-map

ClashMini_INSTALL_PATH := /Applications
ClashMini_BUNDLE_IDENTIFIER := net.cenpume.clashmini
ClashMini_VERSION := 0.1.0

include $(THEOS_MAKE_PATH)/application.mk
