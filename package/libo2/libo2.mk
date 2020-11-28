################################################################################
#
# libo2
#
################################################################################

LIBO2_VERSION = f1aa2cf900b75d66ce007ab68f2aa3b917ba874e
LIBO2_SITE = $(call github,pipacs,o2,$(LIBO2_VERSION))
LIBO2_INSTALL_STAGING = YES
LIBO2_INSTALL_TARGET = NO
LIBO2_CONF_OPTS = -DBUILD_SHARED_LIBS:BOOL=OFF
LIBO2_CONF_OPTS += -Do2_BUILD_EXAMPLES:BOOL=OFF
LIBO2_CONF_OPTS += -Do2_WITH_KEYCHAIN:BOOL=OFF
LIBO2_CONF_OPTS += -Do2_SHOW_TRACE:BOOL=OFF
LIBO2_CONF_OPTS += -Do2_WITH_GOOGLE:BOOL=ON
LIBO2_DEPENDENCIES += qt5base
LIBO2_LICENSE = BSD-2-Clause
LIBO2_LICENSE_FILES = LICENSE

$(eval $(cmake-package))
