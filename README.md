# 11jelly 的学习路线博客

Hugo + GitHub Pages 搭建的个人博客，纯静态、零成本、无需服务器。
网址：`https://11jelly.github.io`

## 目录结构

```
.
├── .github/workflows/deploy.yml   # push 后自动构建并部署
├── content/
│   ├── _index.md                  # 首页
│   ├── roadmap/                   # 学习路线栏目
│   │   ├── _index.md
│   │   └── langchain-agent.md
│   ├── notes/                     # 学习笔记栏目
│   │   ├── _index.md
│   │   ├── git-notes.md
│   │   └── first-post.md
│   └── about.md                   # 关于页
├── layouts/                       # 自写模板，不依赖外部主题
├── static/css/style.css           # 样式
├── .vscode/                       # VS Code 配置（插件推荐 + 一键部署任务）
├── deploy.bat                     # Windows 双击一键部署
├── deploy.sh                      # Git Bash / Mac / Linux 一键部署
├── new-post.sh                    # 快速新建文章
├── hugo.toml                      # 站点配置
└── .gitignore
```

## 第一次上线（只需一次）

1. 打开 <https://github.com/new> 创建一个仓库：
   - Repository name 填 `11jelly.github.io`（必须完全一致）
   - 选 **Public**，不要勾选任何初始化选项（保持空仓库）

2. 在本项目目录执行：

```bash
git init
git add .
git commit -m "init: 博客骨架"
git branch -M main
git remote add origin https://github.com/11jelly/11jelly.github.io.git
git push -u origin main
```

3. 打开仓库页面 → **Settings** → **Pages** → Build and deployment：
   - Source 选 **GitHub Actions**

4. 等 Actions 跑完（约 1 分钟），访问 `https://11jelly.github.io` 即可看到站点。

## 以后写文章

学习路线：在 `content/roadmap/` 新建一个 `.md` 文件，开头写：

```markdown
---
title: "文章标题"
date: 2026-12-02
description: "一句话简介"
tags: ["标签"]
---

正文写在这里，支持标准 Markdown。
```

学习笔记放 `content/notes/`，格式相同。写完执行：

```bash
git add .
git commit -m "post: 新文章"
git push
```

push 后 Actions 会自动重新部署，几分钟内生效。

### 一键部署（推荐）

不想每次敲三条命令，用封装好的脚本，一次完成 commit + push：

- **Windows**：双击 `deploy.bat`
- **Git Bash / Mac / Linux**：`./deploy.sh`

脚本会自动把项目所有改动提交并推送，剩下的构建发布交给 GitHub Actions。

### 用 VS Code 一站式写博客（推荐）

VS Code 里能完成「拉项目 → 可视化写内容 → 一键部署」全流程：

1. **拉取项目**：打开 VS Code → `Ctrl+Shift+P` → 输入 `Git: Clone` → 粘贴
   `https://github.com/11jelly/11jelly.github.io.git` → 选一个本地文件夹。
   （以后更新只需在 VS Code 源代码管理面板点「拉取 / Pull」）

2. **装推荐插件**：首次打开项目时右下角会弹「是否安装推荐插件」，点 Install；
   没弹就打开扩展面板搜 `@recommended` 安装。装的是 Markdown 增强 + GitHub 风格预览。

3. **可视化写内容**：在 `content/notes/` 或 `content/roadmap/` 打开任意 `.md`，
   右键 → `Open Preview to the Side`（或 `Ctrl+K V`），左边写、右边实时看效果。
   设置已配好自动保存，不用手动按 Ctrl+S。

4. **一键部署**：按 `Ctrl+Shift+B`（或菜单 Terminal → Run Build Task），
   选「一键部署博客」即可自动提交并推送。推送后约 1 分钟刷新网站。

### 一键新建文章

运行 `./new-post.sh`，按提示选择栏目、输入标题和简介，脚本会自动生成带好文章头信息的 `.md` 文件到对应目录。编辑完正文后，双击 `deploy.bat` 即上线。

## 本地预览（可选）

安装 Hugo 后，在项目目录执行 `hugo server`，打开 <http://localhost:1313> 即可实时预览。

## 绑定自定义域名（以后再说）

你有高校身份，可申请 GitHub Student Developer Pack，在 Namecheap / Name.com 领取首年免费的 `.me` 域名。拿到后在仓库 Settings → Pages → Custom domain 填入域名即可。注意首年免费、第二年按原价续费。
