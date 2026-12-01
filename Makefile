ARCHS = arm64
TARGET = iphone:clang:latest:15.0
INSTALL_TARGET_PROCESSES = SpringBoard

include $(THEOS)/makefiles/common.mk

TWEAK_NAME = XRStatusModern
XRStatusModern_FILES = Tweak.xm
XRStatusModern_CFLAGS = -fobjc-arc
XRStatusModern_FRAMEWORKS = UIKit
XRStatusModern_LIBRARIES = objc

include $(THEOS)/makefiles/tweak.mk

SUBPROJECTS += Preferences
include $(THEOS)/makefiles/aggregate.mk
