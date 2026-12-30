# dev Scoop bucket

## WPS International 12.2.0.23196-pinned.5

Writer、Spreadsheet 和 Presentation 默认使用 WPS 原生主题跟随 Windows 应用模式。亮色和深色可实时切换，如有延迟请关闭全部编辑器后重新打开。不会写入 Windows 主题或新增后台监听器。[主题设置、验收及版本摘要](https://github.com/dsoyet/wps#readme)。

安装前核对 [WPS 许可](https://www.wps.com/eula/) 和[本项目的适用条件](https://github.com/dsoyet/wps#readme)。仅在已获所需许可的范围内使用。个人用途、全局安装均不授予修改、多人使用或分发权。请使用没有其他 WPS 安装或外部插件的独立普通用户配置。

[公开清单](bucket/wps.json) 仍从厂商下载 EXE，并结合固定工具包和 7zip 在本地生成运行目录。未确认裁剪包的再分发权，公开 bucket 不提供完整 ZIP。首次使用可运行 `scoop bucket add dev https://github.com/dsoyet/dev`，然后执行 `scoop install dev/wps`。全局安装改用管理员终端执行 `scoop install dev/wps -g`。

### 从个人归档安装

已获相应许可并持有完整 ZIP 时，在可信的本地目录中放置 ZIP 和 [New-WpsManifest.ps1](New-WpsManifest.ps1)。生成器支持 pinned.5 和历史 pinned.4，分别固定摘要。全局部署时只使用管理员控制的输入目录。请用 Scoop 内置下载器，aria2 不支持此处的本机文件地址。

~~~powershell
.\New-WpsManifest.ps1 -Archive .\wps-12.2.0.23196-pinned.5.zip
scoop install .\wps.json
~~~

全局安装时将最后一行换成管理员终端中的 `scoop install .\wps.json -g`。生成器先校验固定 SHA-256，在 ZIP 旁新建 `wps.json`，已有文件不会被覆盖。移动 ZIP 后在新位置重新生成。清单包含本地绝对路径，请勿提交或分享。它只引用一个 ZIP，无安装脚本、额外依赖、checkver 或 autoupdate。

若使用自己的本地 bucket，将生成的文件放入其 `bucket\wps.json`。仅有一个同名候选时使用 `scoop install wps` 或 `scoop install wps -g`。存在同名清单时请显式指定文件路径或个人 bucket 名，避免选中公开清单。

安装后，普通用户在新终端执行 `wps`、`et`、`wpp` 或使用开始菜单，均经过启动守卫。卸载使用 `scoop uninstall wps`，全局版使用管理员终端执行 `scoop uninstall wps -g`。文档、HKCU 和 AppData 保留。
