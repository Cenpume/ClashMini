TARGET := iphone:clang:latest:6.0
ARCHS := armv7

include $(THEOS)/makefiles/common.mk

APPLICATION_NAME := ClashMini

ClashMini_FILES := \
	main.m \
	AppDelegate.m \
	CMRootTabBarController.m \
	CMNodesViewController.m \
	CMConfigViewController.m \
	CMStatusViewController.m \
	CMSettingsViewController.m \
	CMLogsViewController.m \
	CMLogStore.m \
	CMCoreManager.m

ClashMini_FRAMEWORKS := UIKit Foundation
ClashMini_LIBRARIES := objc
# Manual retain/release is used for compatibility with this starter.
ClashMini_INSTALL_PATH := /Applications
ClashMini_BUNDLE_IDENTIFIER := net.cenpume.clashmini
ClashMini_VERSION := 0.1.0

include $(THEOS_MAKE_PATH)/application.mk
