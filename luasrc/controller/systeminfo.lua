module("luci.controller.systeminfo", package.seeall)

function index()
    -- 将插件入口注册到"System"菜单下，显示名为"System Info"，顺序为90
    entry({"admin", "system", "systeminfo"}, template("systeminfo"), _("System Info"), 90)
end