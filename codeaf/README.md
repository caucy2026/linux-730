# codeaf（KEMI / 101 aarch64）

合主线注明：**gork.bot协助开发**。验证 ≠ 编译。

| 项 | 值 |
|---|---|
| package_name | `com.kemi.codeaf` |
| dpkg | `kemi-codeaf` |
| app_name | CodeAF |
| version | `0.8.4-1kemi1` / version_code `8004` |
| upstream | Agent-Field/CodeAF official codeaf-linux-arm64 v0.8.4 |
| install | `/opt/codeaf/codeaf + /usr/bin/codeaf` |
| category | 工作 |
| app_id | 待商场 CREATE 分配（勿发明） |
| SHA256 | `5b07bb6be41bf056544cddfd9bc91891a340f9ddacb7ea4bea70bdc912a10c50` |
| size | 20569976 B |
| ABI | static-aarch64-EXEC-no-glibc-NEEDED |
| 101 smoke | SKIP_TRANSPORT / billing-blocked；未 connect |

## 边界

- 只打官方 linux-arm64 CLI 二进制。配方目录不含 `.deb`。构建：`OUT=./debs DL=./dl ./scripts/build-codeaf-kemi-deb.sh`
- 用户自备上游文档中的账号或密钥。

合主线注明「gork.bot协助开发」。
