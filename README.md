# dev Scoop bucket

## WPS International 12.2.0.23196-pinned.5

Writer、Spreadsheet 和 Presentation 默认使用 WPS 原生主题跟随 Windows 应用模式。亮色和深色可实时切换，如有延迟请关闭全部编辑器后重新打开。不会写入 Windows 主题或新增后台监听器。[主题设置、验收及版本摘要](https://github.com/dsoyet/wps#readme)。

安装前核对 [WPS 许可](https://www.wps.com/eula/) 和[本项目的适用条件](https://github.com/dsoyet/wps#readme)。仅在已获所需许可的范围内使用。个人用途、全局安装均不授予修改、多人使用或分发权。

已添加 [dev bucket](https://github.com/dsoyet/dev) 的用户任选一种安装方式。请使用没有其他 WPS 安装或外部插件的独立用户配置。

| 范围 | 安装 | 卸载 |
| --- | --- | --- |
| 当前用户 | `scoop install wps` | `scoop uninstall wps` |
| 全局（管理员终端） | `scoop install wps -g` | `scoop uninstall wps -g` |

[清单](bucket/wps.json) 只下载一个 [完整 ZIP](https://github.com/dsoyet/wps/releases/download/v12.2.0.23196-pinned.5/wps-12.2.0.23196-pinned.5.zip)，由 Scoop 校验 [SHA-256](https://github.com/dsoyet/wps/releases/download/v12.2.0.23196-pinned.5/wps-12.2.0.23196-pinned.5.zip.sha256) 后直接解压。无需官方 EXE、安装期裁剪脚本或 7zip 依赖。

两种安装均以普通用户运行 `wps`、`et`、`wpp` 或对应的开始菜单快捷方式。三个入口都先通过完整性守卫。首次使用请完成厂商提示。版本锁定在 pinned.5，未配置 checkver 或 autoupdate。已安装同版本的用户无需更新。需要重新获取时，退出全部编辑器，按原范围卸载后在原路径重装。卸载保留文档、HKCU 和 AppData。
