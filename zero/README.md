# zero（KEMI / 101 aarch64）

合主线注明：**gork.bot协助开发**。验证 ≠ 编译。

| 项 | 值 |
|---|---|
| package_name | `com.kemi.zero` |
| dpkg | `kemi-zero` |
| app_name | Zero |
| version | `0.14.0-1kemi1` / version_code `14000` |
| upstream | Twigpine/zero official linux-arm64 tarball v0.14.0 |
| install | `/opt/zero (official tree, foreign-arch helpers omitted) + /usr/bin/zero → native binary` |
| category | 工作 |
| app_id | 待商场 CREATE 分配（勿发明） |
| SHA256 | `b166056431a4be7617c8e22beddc406ef15d14ae55cc84f3defb8b56d79f47d5` |
| size | 44142356 B |
| ABI | main/sandbox/seccomp-static-aarch64; helpers-aarch64-MAX_GLIBC-2.28 |
| 101 smoke | SKIP_TRANSPORT / billing-blocked；未 connect |

## 边界

- 只打官方 linux-arm64 CLI tarball，并省略异架构助手。配方目录不含 `.deb`。构建：`OUT=./debs DL=./dl ./scripts/build-zero-kemi-deb.sh`。同目录还需 `scripts/strip_zero_foreign_arch.py` 与 `scripts/lib_static_aarch64.py`。
- 用户自备上游文档中的账号或密钥。

合主线注明「gork.bot协助开发」。
