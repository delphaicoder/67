include $(THEOS)/makefiles/common.mk

BUNDLE_NAME = LiquidFolderPrefs
LiquidFolderPrefs_FILES = LiquidFolderPrefsController.m
LiquidFolderPrefs_INSTALL_PATH = /Library/PreferenceBundles
LiquidFolderPrefs_FRAMEWORKS = UIKit Foundation CoreFoundation
LiquidFolderPrefs_PRIVATE_FRAMEWORKS = Preferences
LiquidFolderPrefs_CFLAGS = -fobjc-arc

include $(THEOS_MAKE_PATH)/bundle.mk

after-install::
	install.exec "killall -9 SpringBoard"
