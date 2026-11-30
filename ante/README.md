# ante（KEMI / 101 aarch64）

合主线注明：**gork.bot协助开发**。验证 ≠ 编译。

| 项 | 值 |
|---|---|
| package_name | `com.kemi.ante` |
| dpkg | `kemi-ante` |
| app_name | Ante |
| version | `0.4.1-1kemi1` / version_code `4001` |
| upstream | AntigmaLabs/ante official linux-arm64-musl tarball v0.4.1 |
| install | `/opt/ante/ante + /usr/bin/ante` |
| category | 工作 |
| app_id | 待商场 CREATE 分配（勿发明） |
| SHA256 | `0b3ebad0444283a0aff179135c909b5bbb2b3fd756194163c4182458ddcd4a1b` |
| size | 10440524 B |
| ABI | static-aarch64-EXEC-no-glibc-NEEDED |
| 101 smoke | SKIP_TRANSPORT / billing-blocked；未 connect |

## 边界

- 只打官方 linux-arm64-musl CLI tarball。配方目录不含 `.deb`。构建：`OUT=./debs DL=./dl ./scripts/build-ante-kemi-deb.sh`
- 用户自备上游文档中的账号或密钥。

合主线注明「gork.bot协助开发」。
