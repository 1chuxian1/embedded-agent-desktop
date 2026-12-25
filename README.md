<!-- 三选一入口，与个人主页 1chuxian1/1chuxian1 保持一致 -->

## 🧭 第一次来？三选一

| 你是谁 | 直接去哪 |
|:--|:--|
| **只想用，不想折腾** | **[embedded-agent Desktop](https://github.com/1chuxian1/embedded-agent-desktop/releases/latest)**（就是这里）→ 下载 `embedded-agent-Desktop-*-x64-Setup.exe`，双击安装即用，23 个技能已内置 |
| **已有自己的 Agent 框架** | **[embedded-agent](https://github.com/1chuxian1/embedded-agent)** → 23 个 Skill，`npx skills add https://github.com/1chuxian1/embedded-agent -g -y` 装进 Claude Code / Codex / TRAE / Cursor |
| **想二次开发 / 自己打包** | **[embedded-agent-dsh](https://github.com/1chuxian1/embedded-agent-dsh)** → DSH 插件包（`plugin/`）与品牌/人格外观层（`overlay/`）；偏离账单 `FORK.md` 暂未公开，可提 Issue 索取 |

你现在在 **embedded-agent-desktop** —— 三个仓库里的「成品安装包」：技能来自 `embedded-agent`，插件与打包链路在 `embedded-agent-dsh`，本仓库只做桌面壳与出包。

<img src="assets/four-stage-loop.svg" alt="A 硬件理解 → B 代码生成 → C 构建烧录 → D 调试观测，四阶段闭环" width="680">

三个仓库是同一套东西的三种交付形态：**技能是唯一事实源**，插件是 DeepSeek Harness 的打包形态，Desktop 是插件 + 桌面壳的成品安装包。
四阶段跑通的最小示例在 `embedded-agent` 的 **[examples/demo-project](https://github.com/1chuxian1/embedded-agent/tree/main/examples/demo-project)**：一块 STM32F103C8 demo 板，从原理图到 ELF 三步复现。

以上全部设计思路与实际产品演示，都更新在公众号「**石头AI工程笔记**」——微信搜一搜同名公众号，或扫文末二维码。

---

# embedded-agent Desktop（嵌入式专家）

面向嵌入式固件开发的 AI 桌面工作台：内置 23 个嵌入式开发技能，覆盖原理图读取、电路核验、引脚映射、电源与时钟检查、四层架构代码生成与校验，再到 GCC / Keil / EIDE 构建与 J-Link / OpenOCD / probe-rs 烧录调试。模型服务不预置任何密钥，由用户在设置中自行配置。

> 本仓库是 [anywhere-labs/dsh-desktop](https://github.com/anywhere-labs/dsh-desktop)（MIT）的换皮 fork：界面壳基于该上游构建，深度与功能定制全部通过独立插件与品牌配置完成。本项目为独立社区作品，与 DeepSeek 及其关联方无隶属、合作或背书关系。

## 仓库分工

| 仓库 | 内容 |
|---|---|
| [1chuxian1/embedded-agent](https://github.com/1chuxian1/embedded-agent) | 23 个嵌入式开发技能（上游 [zhinkgit/embeddedskills](https://github.com/zhinkgit/embeddedskills) 的 fork），含可复现示例 [`examples/demo-project`](https://github.com/1chuxian1/embedded-agent/tree/main/examples/demo-project) |
| [1chuxian1/embedded-agent-dsh](https://github.com/1chuxian1/embedded-agent-dsh) | 技能插件包（`plugin/`）、品牌/人格外观层（`overlay/`）；打包脚本与偏离账单 `FORK.md` 暂未公开（可提 Issue 索取） |
| 本仓库 | 桌面壳 fork（`dsh-desktop` monorepo + 换皮偏离），出独立安装包 |

## 本仓库结构

| 目录 | 说明 |
|---|---|
| `dsh-desktop-next/` | Next 通道桌面壳：主进程、profile 管理、构建与测试 |
| `dsh-plugin-desktop/`、`dsh-plugin-desktop-beta/` | 上游 Stable / Beta 通道壳（未改动，保持工作区完整） |
| `deepseek-harness/`、`vendor/` | Harness 源码不入库（`.gitignore` 忽略本地检出）；构建脚本按 `upstream.json` 钉死的 commit 自行拉取 |
| `patches/`、`scripts/`、`assets/` | 上游工作区补丁、构建脚本与素材 |
| `.gitignore` | 上游规则 + 种子目录忽略（`dsh-desktop-next/resources/embedded-agent/` 由构建时 `sync-seed.mjs` 从插件包生成，不入库） |

相对上游的全部偏离（品牌替换、图标、便携数据目录、种子预置、CUA 构建放宽、hero 清理、版本号与更新源重定向、agent preset 人格替换）记录在姊妹仓库 `embedded-agent-dsh` 的 `FORK.md` 偏离账单（F-01 ~ F-13，暂未公开，可提 Issue 索取），上游升级时按该清单逐条重核。上游原文档（`docs/`、`README.en.md`、`README.zh.md`）保留，描述的是上游桌面壳本身的用法，仍是有效参考。

## 使用（终端用户）

1. 从 Release 下载 `embedded-agent-Desktop-<版本>-x64-Setup.exe` 安装（支持装到自定义目录）。
2. 首次启动自动预置 23 个技能插件与品牌外观层；模型服务在「设置 → 模型」里自行填写（不预置任何 key）。
3. 「设置 → 关于 embedded-agent」可查看产品说明、作者公众号与版本号。
4. 数据目录：安装目录可写时落 `<安装目录>\data\`（便携），否则回退 `%APPDATA%\embedded-agent Desktop\data\`；卸载保留业务数据。
5. **不提供自动更新**（更新源已指向本仓库且不发 release，检查永远落空）；升级 = 下载新安装包覆盖安装。

## 从源码构建（开发者）

需求：Windows 10 2004+ / Windows 11 x64、Node 24（pnpm/corepack 由工作区锁定）、VS 2022 Build Tools（MSVC 14.x）、Windows SDK 10.0.26100+（cppwinrt 头）、.NET 10 SDK。缓存与下载目录可通过环境变量整体指向独立位置（避免塞满系统盘），脚本默认行为见 `dsh-agent/app/scripts/build.ps1`。

> 打包脚本（`dsh-agent/app/`）目前只在作者本地工作区，不入公开仓库；`plugin/` 插件包与 `overlay/` 外观层已在姊妹仓库公开。想自己打包时可按 `FORK.md` 的偏离清单在上游 `dsh-desktop` 上逐条复现，或直接提 Issue 索取构建脚本与偏离清单。

一键构建（姊妹仓库内的脚本，自动完成 sync-seed → apply-brand → dist:win）：

```powershell
python dsh-agent/app/scripts/build.py        # 纯 Python 链路（推荐）
# 或
powershell -File dsh-agent/app/scripts/build.ps1
```

产物：`dsh-desktop-next/dist/embedded-agent-Desktop-<版本>-x64-Setup.exe`（NSIS，未签名）。上游的开发命令（`corepack yarn dev`、`check`、`fast:dev` 等）在本仓库同样可用，见上游 `docs/architecture.md`。

## 版本策略

- 版本号 `上游基线-next.N`：上游对齐时 base 段跟随上游、`.1` 重新计数；本项目自有迭代递增 `.N`。
- 当前版本：`2.0.29-next.2`（上游基线 `v2.0.29-next`，DSH 内核 0.3.0-rc.3，Electron 44.11.5）。
- 内核版本独立钉死在包内，升级桌面端不改变内核，除非显式对齐上游。

## 作者与公众号

作者：**石头AI工程笔记** —— 专注嵌入式 AI 开发与工程化实践：把 AI 写代码、查芯片手册、编译、烧录、调试串成可复用、可验证的工作流，并持续分享实操记录。

![石头AI工程笔记 公众号二维码](assets/wechat-oa-qr.png)

微信扫一扫，或搜一搜公众号「石头AI工程笔记」，一起交流嵌入式 AI 开发与本项目实践。

## 致谢

- [anywhere-labs/dsh-desktop](https://github.com/anywhere-labs/dsh-desktop)：桌面壳与工程链（MIT）。
- [deepseek-ai/deepseek-harness](https://github.com/deepseek-ai/deepseek-harness)：Agent 内核、插件系统与 Web UI（MIT）。
- [Cordis](https://github.com/cordiverse/cordis)、[Koishi.js](https://koishi.chat/)：插件化思想与基础。

## License

本仓库代码遵循 [MIT License](LICENSE)（上游版权声明保留）。embedded-agent 品牌、技能与外观层为 MIT（见 `1chuxian1/embedded-agent-dsh`）。

> “DeepSeek Harness”是深度求索公司的注册商标，此处仅作技术来源说明。本仓库是独立社区项目，与深度求索不存在隶属、合作、授权或背书关系。
