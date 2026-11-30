# octomind（KEMI / 101 aarch64）

合主线注明：**gork.bot协助开发**。验证 ≠ 编译。

| 项 | 值 |
|---|---|
| package_name | `com.kemi.octomind` |
| dpkg | `kemi-octomind` |
| app_name | Octomind |
| version | `0.76.3-1kemi1` / version_code `76003` |
| upstream | Muvon/octomind official aarch64-unknown-linux-musl tarball 0.76.3 |
| install | `/opt/octomind/octomind + /usr/bin/octomind` |
| category | 工作 |
| app_id | 待商场 CREATE 分配（勿发明） |
| SHA256 | `90bac9add2a1c3c45a776fe7f10393a92802a3e7978358ad84081a2672a05761` |
| size | 15672476 B |
| ABI | static-aarch64-EXEC-no-glibc-NEEDED |
| 101 smoke | SKIP_TRANSPORT / billing-blocked；未 connect |

## 边界

- 只打官方 aarch64-unknown-linux-musl CLI tarball。配方目录不含 `.deb`。构建：`OUT=./debs DL=./dl ./scripts/build-octomind-kemi-deb.sh`
- 用户自备上游文档中的账号或密钥。

合主线注明「gork.bot协助开发」。
