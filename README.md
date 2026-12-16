
本仓库为 CocoaPods 私有 Specs 仓库，用于统一管理和分发内部组件、SDK 的 Podspec 及版本索引，不直接存储组件源码。

## 1. 仓库地址

| 配置项         | 内容                                     |
| ----------- | -------------------------------------- |
| 私有 Specs 地址 | `https://github.com/MobClub/Specs.git` |
| 本地仓库名称      | `MobSDK_Specs`                                |
| 默认分支        | `main`                                 |
| 公共 Specs 地址 | `https://cdn.cocoapods.org/`           |

## 2. 使用方法

### 2.1 添加私有 Specs 仓库

首次使用时，在终端执行：

```bash
pod repo add MobSDK_Specs https://github.com/MobClub/Specs.git
```

查看本地已配置的 Specs 仓库：

```bash
pod repo list
```

### 2.2 配置 Podfile

在项目的 `Podfile` 中添加私有 Specs 地址，并保留 CocoaPods 公共源（如需使用公共组件）：

```ruby
source 'https://github.com/MobClub/Specs.git'
source 'https://cdn.cocoapods.org/'

platform :ios, '13.0'

target 'YourApp' do
  pod 'mob_sharesdk', '4.4.52'
end
```

其中，`YourApp`、`mob_sharesdk`、`4.4.52` 和 iOS 最低版本均为示例，请按项目实际情况修改。

如需明确指定某个组件仅从私有 Specs 源解析，可以使用：

```ruby
pod 'mob_sharesdk', '4.4.52', :source => 'https://github.com/MobClub/Specs.git'
```

### 2.3 安装依赖

在 `Podfile` 所在目录执行：

```bash
pod install
```

如本地 Specs 索引尚未包含所需版本：

```bash
pod repo update MobSDK_Specs
pod install
```

也可以执行 `pod install --repo-update`，安装前更新 Specs 源。

### 2.4 更新组件

修改 Podfile 中的版本约束（如有需要），然后执行：

```bash
pod update mob_sharesdk
```

建议仅更新目标组件，避免不必要地更新整个项目的依赖。

## 3. 常用命令

| 命令                             | 说明                            |
| ------------------------------ | ----------------------------- |
| `pod repo list`                | 查看本地 Specs 源                  |
| `pod repo update MobSDK_Specs` | 更新私有 Specs 索引                 |
| `pod install`                  | 按 Podfile 和 Podfile.lock 安装依赖 |
| `pod install --repo-update`    | 更新 Specs 索引后安装依赖              |
| `pod update mob_sharesdk`      | 更新指定组件                        |
| `pod repo remove MobSDK_Specs` | 移除本地私有 Specs 源，不删除远程仓库        |


## 4. 组件与目录规范

Specs 目录采用 `Pod 名称/版本号/Pod 名称.podspec`，目录名称分别与 podspec 的 `s.name`、`s.version` 保持一致。

| Pod 名称 | 当前版本 | Podspec 路径 |
| --- | --- | --- |
| `mob_sharesdk` | `4.4.52` | `mob_sharesdk/4.4.52/mob_sharesdk.podspec` |
| `MOBFoundation` | `20261010` | `MOBFoundation/20261010/MOBFoundation.podspec` |
| `FlyVerifyCSDK` | `1.0.40` | `FlyVerifyCSDK/1.0.40/FlyVerifyCSDK.podspec` |

依赖关系为 `mob_sharesdk → MOBFoundation → FlyVerifyCSDK`，安装 ShareSDK 时会自动解析这两个依赖，无需重复声明。当前两个基础库要求 iOS 12.0，因此使用上述依赖组合的项目最低应配置 iOS 12.0。

下载 ZIP 文件名中的日期是资源包标识，不决定 Pod 版本；例如 FlyVerifyCSDK 的下载文件包含 `20261010`，其 Pod 版本仍以 `s.version = "1.0.40"` 为准。

## 5. 参考文档

- [CocoaPods - Private Pods](https://guides.cocoapods.org/making/private-cocoapods.html)
- [CocoaPods - Podfile Syntax](https://guides.cocoapods.org/syntax/podfile.html)
- [CocoaPods - Command-line Reference](https://guides.cocoapods.org/terminal/commands.html)
