# creamlinux-installer-flake

CreamLinux installer 的 Nix Flake 包装。本 Flake 固定了上游源码和 nixpkgs，支持
`x86_64-linux` 与 `aarch64-linux`。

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
