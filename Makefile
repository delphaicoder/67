ARCHS = arm64 arm64e
TARGET := iphone:clang:15.5:15.0

# Neu ban build cho jailbreak "rootless" (Dopamine, palera1n...), chay lenh build voi:
#   make package THEOS_PACKAGE_SCHEME=rootless FINALPACKAGE=1
# Neu la jailbreak "rootful" (checkra1n, unc0ver...), build binh thuong:
#   make package FINALPACKAGE=1

include $(THEOS)/makefiles/common.mk

TWEAK_NAME = LiquidFolder

LiquidFolder_FILES = Tweak.xm
LiquidFolder_CFLAGS = -fobjc-arc -Wno-deprecated-declarations
LiquidFolder_FRAMEWORKS = UIKit CoreGraphics QuartzCore Foundation
# File trong thu muc layout/ se duoc Theos tu dong copy vao dung duong dan
# tuong ung trong package khi chay 'make package' (xem thu muc layout/).

include $(THEOS_MAKE_PATH)/tweak.mk

after-install::
	install.exec "killall -9 SpringBoard"

SUBPROJECTS += LiquidFolderPrefs
include $(THEOS_MAKE_PATH)/aggregate.mk
