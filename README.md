# iCalendar Desktop

第一阶段：SwiftUI 全屏月历原型，使用 EventKit 读取系统日历。

## 云端构建

将此目录上传到 GitHub 后，在 Actions 中运行 `Build iCalendar Desktop`。未签名产物可用于后续签名/安装流程；真实设备安装仍需要合适的签名或 TrollStore 流程。

## 权限

首次启动会请求“日历”访问权限。应用不会修改日历事件，只读取事件标题、时间和颜色。

