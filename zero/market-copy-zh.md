# Zero（商场文案）

短：Zero 终端编程智能体（Linux arm64）。上游 CLI v0.14.0 官方 aarch64 发行物重打包。gork.bot协助开发。

长：Zero（Twigpine/zero）是本机终端编程智能体，可检视仓库、改文件、跑命令，并由用户选择模型与权限。本包为官方 Linux arm64 发行物 v0.14.0 的 KEMI 重打包：主程序 zero / zero-linux-sandbox / zero-seccomp 为静态 aarch64 EXEC；附带的 aarch64 helpers MAX_GLIBC 2.28；官方树里的 x86_64 / darwin / win 助手二进制未纳入 arm64 包（只做打包裁剪，不是重编译）。/usr/bin/zero 指向原生二进制而非 Node 包装。适用于 Ubuntu 20.04 aarch64（KEMI 101）。MIT 许可。需用户自备上游文档中的账号或密钥。合主线：gork.bot协助开发。
