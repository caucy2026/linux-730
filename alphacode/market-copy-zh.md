# AlphaCode（商场文案）

短：AlphaCode 终端编程智能体（Linux arm64）。上游 CLI v1.1.25 官方 musl aarch64 静态二进制重打包。gork.bot协助开发。

长：AlphaCode（dragonked2/alphacode）是 MIT 许可的终端编程智能体（可自带或接入多种模型）。本包为官方 Linux musl aarch64 发行物 v1.1.25 的 KEMI 重打包（静态 aarch64 EXEC，无 PT_INTERP / 无 glibc NEEDED）。官方 gnu linux-arm64 需要 GLIBC 2.34，本包未采用、也未剥离重编。适用于 Ubuntu 20.04 aarch64（KEMI 101）。需用户自备上游文档中的账号或密钥。合主线：gork.bot协助开发。安装后提供 /usr/bin/alphacode。
