# alphacode（KEMI / 101 aarch64）

合主线注明：**gork.bot协助开发**。验证 ≠ 编译。

| 项 | 值 |
|---|---|
| package_name | `com.kemi.alphacode` |
| dpkg | `kemi-alphacode` |
| app_name | AlphaCode |
| version | `1.1.25-1kemi1` / version_code `10125` |
| upstream | dragonked2/alphacode official linux-musl-aarch64 tarball v1.1.25 (gnu linux-arm64 is MAX_GLIBC 2.34, not used) |
| install | `/opt/alphacode/alphacode + /usr/bin/alphacode` |
| category | 工作 |
| app_id | 待商场 CREATE 分配（勿发明） |
| SHA256 | `8a36b845f1f350cfe094accd8e74ed27635016f0358ef41e3d93a7ba263b4987` |
| size | 22375184 B |
| ABI | static-aarch64-EXEC-no-glibc-NEEDED |
| 101 smoke | SKIP_TRANSPORT / billing-blocked；未 connect |

## 边界

- 只打官方 linux-musl-aarch64 CLI tarball。配方目录不含 `.deb`。构建：`OUT=./debs DL=./dl ./scripts/build-alphacode-kemi-deb.sh`
- 用户自备上游文档中的账号或密钥。

合主线注明「gork.bot协助开发」。
