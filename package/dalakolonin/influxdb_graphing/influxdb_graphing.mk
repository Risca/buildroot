################################################################################
#
# InfluxDB graphing
#
################################################################################

INFLUXDB_GRAPHING_SITE_METHOD = git
INFLUXDB_GRAPHING_SITE = ssh://gitolite3@rack-server-1.local/influxdb_graphing.git
INFLUXDB_GRAPHING_VERSION = master

INFLUXDB_GRAPHING_DEPENDENCIES += qcustomplot

ifeq ($(BR2_PACKAGE_QT5BASE_GUI),y)
INFLUXDB_GRAPHING_DEPENDENCIES += qt5base
define INFLUXDB_GRAPHING_CONFIGURE_CMDS
	(cd $(@D); $(TARGET_MAKE_ENV) $(QT5_QMAKE))
endef
else
INFLUXDB_GRAPHING_DEPENDENCIES += qt qjson
define INFLUXDB_GRAPHING_CONFIGURE_CMDS
	(cd $(@D); $(TARGET_MAKE_ENV) $(QT_QMAKE) CONFIG+=shared_qcustomplot)
endef
endif

define INFLUXDB_GRAPHING_BUILD_CMDS
	$(TARGET_MAKE_ENV) $(MAKE) -C $(@D)
endef

define INFLUXDB_GRAPHING_INSTALL_TARGET_CMDS
	$(INSTALL) -D -m 755 -t $(TARGET_DIR)/usr/bin $(@D)/influxdb_graphing
endef

$(eval $(generic-package))
