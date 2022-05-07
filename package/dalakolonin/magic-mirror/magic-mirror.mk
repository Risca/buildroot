################################################################################
#
# magicmirror
#
################################################################################

MAGIC_MIRROR_VERSION = 1.15.0
MAGIC_MIRROR_SITE = $(call github,Risca,magicmirror,$(MAGIC_MIRROR_VERSION))
MAGIC_MIRROR_LICENSE = MIT
MAGIC_MIRROR_LICENSE_FILES = LICENSE
MAGIC_MIRROR_DEPENDENCIES = qt5base libical libo2 libqrencode glm

define MAGIC_MIRROR_CONFIGURE_CMDS
	(cd $(@D); $(TARGET_MAKE_ENV) $(QT5_QMAKE))
endef

define MAGIC_MIRROR_BUILD_CMDS
	$(TARGET_MAKE_ENV) $(MAKE) -C $(@D)
endef

define MAGIC_MIRROR_INSTALL_TARGET_CMDS
	$(INSTALL) -D -m 755 -t $(TARGET_DIR)/usr/bin $(@D)/magicmirror
endef

define MAGIC_MIRROR_INSTALL_INIT_SYSV
	$(INSTALL) -D -m 755 -t $(TARGET_DIR)/etc/init.d \
		$(MAGIC_MIRROR_PKGDIR)/S99magic_mirror
endef

$(eval $(generic-package))
