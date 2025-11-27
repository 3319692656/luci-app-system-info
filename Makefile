include $(TOPDIR)/rules.mk

PKG_NAME:=luci-app-system-info
PKG_VERSION:=1.0
PKG_RELEASE:=1
PKG_MAINTAINER:=Your Name <your@email.com>
PKG_LICENSE:=GPL-2.0

# 引入Luci的构建宏
include $(TOPDIR)/feeds/luci/luci.mk

# 定义包信息
define Package/luci-app-system-info
  SECTION:=luci
  CATEGORY:=LuCI
  SUBMENU:=3. Applications
  TITLE:=Simple System Info Display
  PKGARCH:=all
  DEPENDS:=+luci-base
endef

define Package/luci-app-system-info/description
  A simple LuCI plugin to display basic system information (CPU and Memory usage).
endef

# 此插件无需编译过程，直接打包文件即可
define Build/Configure
endef

define Build/Compile
endef

# 定义安装步骤，将文件复制到镜像中的指定位置
define Package/luci-app-system-info/install
    # 安装LuCI控制器（菜单定义）
    $(INSTALL_DIR) $(1)/usr/lib/lua/luci/controller
    $(INSTALL_DATA) ./luasrc/controller/systeminfo.lua $(1)/usr/lib/lua/luci/controller/
    # 安装LuCI视图（页面模板）
    $(INSTALL_DIR) $(1)/usr/lib/lua/luci/view
    $(INSTALL_DATA) ./luasrc/view/systeminfo.htm $(1)/usr/lib/lua/luci/view/
    # 如有默认配置文件，也需要安装
    $(INSTALL_DIR) $(1)/etc/config
    $(INSTALL_CONF) ./root/etc/config/system-info $(1)/etc/config/
endef

# 调用BuildPackage宏
$(eval $(call PackageDir,luci-app-system-info,luci-app-system-info))