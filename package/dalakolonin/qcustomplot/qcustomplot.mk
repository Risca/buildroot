################################################################################
#
# QCustomPlot
#
################################################################################

QCUSTOMPLOT_VERSION = 2.0.0-beta
QCUSTOMPLOT_SOURCE = QCustomPlot.tar.gz
QCUSTOMPLOT_SITE = http://www.qcustomplot.com/release/$(QCUSTOMPLOT_VERSION)
QCUSTOMPLOT_LICENSE = GPLv3+
QCUSTOMPLOT_LICENSE_FILES = GPL.txt
QCUSTOMPLOT_INSTALL_STAGING = YES

QCUSTOMPLOT_SHAREDLIB_SOURCE = QCustomPlot-sharedlib.tar.gz
QCUSTOMPLOT_SHAREDLIB_DIR = qcustomplot-sharedlib/sharedlib-compilation
QCUSTOMPLOT_EXTRA_DOWNLOADS = $(QCUSTOMPLOT_SHAREDLIB_SOURCE)

define QCUSTOMPLOT_SHAREDLIB_EXTRACT
	$(call suitable-extractor,$(QCUSTOMPLOT_SHAREDLIB_SOURCE)) $(DL_DIR)/$(QCUSTOMPLOT_SHAREDLIB_SOURCE) | \
	$(TAR) -C $(@D) $(TAR_OPTIONS) -
	$(SED) '/^CONFIG.*debug_and_release/d' $(@D)/$(QCUSTOMPLOT_SHAREDLIB_DIR)/sharedlib-compilation.pro
endef
QCUSTOMPLOT_POST_EXTRACT_HOOKS += QCUSTOMPLOT_SHAREDLIB_EXTRACT

ifeq ($(BR2_PACKAGE_QT),y)
QCUSTOMPLOT_DEPENDENCIES += qt
define QCUSTOMPLOT_CONFIGURE_CMDS
	(cd $(@D)/$(QCUSTOMPLOT_SHAREDLIB_DIR); $(TARGET_MAKE_ENV) $(QT_QMAKE))
endef
else ifeq ($(BR2_PACKAGE_QT5),y)
QCUSTOMPLOT_DEPENDENCIES += qt5base
define QCUSTOMPLOT_CONFIGURE_CMDS
	(cd $(@D)/$(QCUSTOMPLOT_SHAREDLIB_DIR); $(TARGET_MAKE_ENV) $(QT5_QMAKE))
endef
endif

define QCUSTOMPLOT_BUILD_CMDS
	$(TARGET_MAKE_ENV) $(MAKE) -C $(@D)/$(QCUSTOMPLOT_SHAREDLIB_DIR)
endef

define QCUSTOMPLOT_INSTALL_STAGING_CMDS
	$(INSTALL) -D -m 0644 -t $(STAGING_DIR)/usr/include $(@D)/qcustomplot.h
	cp -a $(@D)/$(QCUSTOMPLOT_SHAREDLIB_DIR)/libqcustomplot.so* $(STAGING_DIR)/usr/lib
endef

define QCUSTOMPLOT_INSTALL_TARGET_CMDS
	cp -a $(@D)/$(QCUSTOMPLOT_SHAREDLIB_DIR)/libqcustomplot.so* $(TARGET_DIR)/usr/lib
endef

$(eval $(generic-package))
