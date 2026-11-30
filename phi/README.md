# phi（KEMI / 101 aarch64）

合主线注明：**gork.bot协助开发**。验证 ≠ 编译。

| 项 | 值 |
|---|---|
| package_name | `com.kemi.phi` |
| dpkg | `kemi-phi` |
| app_name | phi |
| version | `0.30.2-1kemi1` / version_code `30002` |
| upstream | pulseaiclub/phi official linux_arm64 tarball v0.30.2 |
| install | `/opt/phi/phi + /usr/bin/phi` |
| category | 工作 |
| app_id | 待商场 CREATE 分配（勿发明） |
| SHA256 | `5e58338ee4e89e74be1374886da72479a3b2e40e0c2bbbf16b89c84b8f1b495e` |
| size | 4410388 B |
| ABI | static-aarch64-EXEC-no-glibc-NEEDED |
| 101 smoke | SKIP_TRANSPORT / billing-blocked；未 connect |

## 边界

- 只打官方 linux_arm64 CLI tarball。配方目录不含 `.deb`。构建：`OUT=./debs DL=./dl ./scripts/build-phi-kemi-deb.sh`
- 用户自备上游文档中的账号或密钥。

合主线注明「gork.bot协助开发」。
