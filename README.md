# creamlinux-installer-flake

CreamLinux installer 的 Nix Flake 包装。本 Flake 固定了上游源码和 nixpkgs，支持
`x86_64-linux` 与 `aarch64-linux`。

## 自动更新上游

GitHub Actions 每天新加坡时间 08:23（UTC 00:23）检查 `creamlinux-src`，
也可在 Actions → Update upstream → Run workflow 手动触发。
只有源码锁定发生变化且 `x86_64-linux` 包构建成功时，才会将 `flake.lock`
直接提交到 GitHub 仓库的默认分支；不会更新 `nixpkgs`，也不会部署到本机系统。

工作流必须推送到 GitHub 默认分支并启用 Actions 才会定时运行。
它使用内置 `GITHUB_TOKEN` 的 `contents: write` 权限，无需配置个人令牌；
仓库策略和分支保护需允许该机器人直接推送。定时任务可能延迟，
公开仓库长期没有活动时 GitHub 也可能停用定时工作流。
若构建期间分支有新提交，推送会安全失败，可重新运行工作流。

如果同时使用 Forgejo，请配置适当的同步方向，避免覆盖 GitHub 自动产生的提交。

## 使用

```console
nix build
nix run
```

安装到当前用户的 profile：

```console
nix profile install .
```

作为另一个 Flake 的输入：

```nix
{
  inputs.creamlinux-installer.url = "path:/path/to/creamlinux-installer-flake";

  outputs = { nixpkgs, creamlinux-installer, ... }: {
    # 例如：
    # environment.systemPackages = [
    #   creamlinux-installer.packages.x86_64-linux.default
    # ];
  };
}
```

NVIDIA 显卡若遇到 WebKit 渲染问题，可这样启动：

```console
WEBKIT_DISABLE_DMABUF_RENDERER=1 nix run
```

进入包含构建依赖的开发环境：

```console
nix develop
```
