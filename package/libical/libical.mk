################################################################################
#
# libical
#
################################################################################

LIBICAL_VERSION = 3.0.7
LIBICAL_SITE = https://github.com/libical/libical/releases/download/v$(LIBICAL_VERSION)
LIBICAL_INSTALL_STAGING = YES
LIBICAL_LICENSE = MPLv2.0 or LGPLv2.1
LIBICAL_LICENSE_FILES = LICENSE

# never build time zone info, always use system's tzinfo
LIBICAL_CONF_OPTS += -DUSE_BUILTIN_TZDATA=false
# Glib API requires libxml2
LIBICAL_CONF_OPTS += -DICAL_GLIB=false
# Disable docs
LIBICAL_CONF_OPTS += -DICAL_BUILD_DOCS=false -DENABLE_GTK_DOC=false
# Disable tests
LIBICAL_CONF_OPTS += -DLIBICAL_BUILD_TESTING=false
ifeq ($(BR2_STATIC_LIBS),y)
  LIBICAL_CONF_OPTS += -DSTATIC_ONLY=true
endif
ifeq ($(BR2_SHARED_LIBS),y)
  LIBICAL_CONF_OPTS += -DSHARED_ONLY=true
endif

$(eval $(cmake-package))
