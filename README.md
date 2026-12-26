# SideScreen Plus

非官方 macOS + Android 双端分支。基于 [Side Screen 1.3.0](https://github.com/tranvuongquocdat/SideScreen/tree/1.3.0)，移植自 [Unknown6499 0.12.1](https://github.com/Unknown6499/SideScreen/tree/0.12.1) 的键盘映射、组合键、三指和四指轻扫、手写笔输入。两个来源在所用版本均采用 MIT 许可，见 [LICENSE](LICENSE)。保留[原版说明](UPSTREAM.md)供参考。

## 使用

从 [Actions](https://github.com/leafhao/SideScreen/actions/workflows/plus.yml) 同一次成功构建下载两端产物。Mac 为 Apple Silicon 本地签名包，Android 为测试签名 APK。每次云构建的测试签名可能不同。两端独立于官方版安装，同时只运行一个服务端。Mac 按系统提示授予屏幕录制与辅助功能权限。USB 模式需要已安装 adb 和平板授权。也可使用原版的无线配对。

默认共用主屏，服务启动时不创建额外显示器。平板连接后按上报的横屏像素尺寸选择系统支持的相近桌面尺寸。高分辨率面板以宽高各半为目标，保持当前 HiDPI 类别。关闭自动匹配可按设置中的尺寸选择，断开后恢复。没有合适模式时保留原尺寸，平板等比显示，可能留黑边。屏幕共享和正在连接的平板看到同一桌面。macOS 屏幕共享自行创建的虚拟屏幕由 macOS 管理。建议使用标准屏幕共享，并暂停会改变分辨率的外部工具。若要独立桌面，请停止服务，在 Resolution & Orientation 中取消共用主屏。

增强输入需要两端均使用 Plus。在 Touch Control 修改后重新连接。笔压和悬停取决于硬件、系统和目标应用。暂未完成实机兼容性验证。此版本未移植第三方音频功能。

## 开发

- Mac 运行 `SIDESCREEN_LOCAL=1 swift test --package-path MacHost` 和 `bash scripts/build_local_mac.sh`。Plus 包不启用原版自动更新。
- Android 在 AndroidClient 目录运行 `bash gradlew testDebugUnitTest assembleDebug`。需要 JDK 17 和 SDK 36。
- 保留官方 1.3.0 的协议编号。Android 用 239 和 8 个高位置位的半字节上报尺寸。Android 发送单字节 240，Plus 服务端才回复 241 和功能位。242、243、244 分别传递键盘、手势和笔输入。旧版 0.12.1 的增强协议不兼容，请成对使用。
