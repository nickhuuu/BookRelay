<p align="center">
  <img src="docs/images/banner.png" alt="Library Borrowing System — 校园图书借阅系统" width="100%">
</p>

<h1 align="center">Library Borrowing System</h1>

<p align="center"><strong>校园图书借阅系统</strong> · ASP.NET Core 8 × Vue 3</p>

<p align="center">
  <img alt=".NET 8" src="https://img.shields.io/badge/.NET-8.0-512BD4?style=flat-square&amp;logo=dotnet&amp;logoColor=white">
  <img alt="Vue 3" src="https://img.shields.io/badge/Vue-3-2D8061?style=flat-square&amp;logo=vuedotjs&amp;logoColor=white">
  <img alt="TypeScript" src="https://img.shields.io/badge/TypeScript-5-3178C6?style=flat-square&amp;logo=typescript&amp;logoColor=white">
  <img alt="Vuetify 3" src="https://img.shields.io/badge/Vuetify-3-1867C0?style=flat-square&amp;logo=vuetify&amp;logoColor=white">
  <img alt="SQLite" src="https://img.shields.io/badge/SQLite-Database-135367?style=flat-square&amp;logo=sqlite&amp;logoColor=white">
  <img alt="Swagger UI" src="https://img.shields.io/badge/Swagger-API-567942?style=flat-square&amp;logo=swagger&amp;logoColor=white">
</p>

<p align="center">
  <a href="#features">功能</a> · <a href="#screenshots">界面</a> · <a href="#architecture">架构</a> · <a href="#quick-start">本地运行</a> · <a href="#api">API</a>
</p>

面向校园图书馆借阅场景的 .NET 课程设计。读者在线检索馆藏、借书还书、查看历史记录，也可发表书评或提交荐购。管理员维护图书和借阅规则，在工作台查看全馆借阅、统计与日志。

<a name="features"></a>

## 📚 核心功能

| 读者端 | 管理端 |
| --- | --- |
| 按书名、作者或出版社搜索馆藏，查看索书号和库存 | 新增、编辑或删除馆藏图书 |
| 借书、还书，查询当前借阅、到期情况与历史记录 | 查看全馆当前借阅及历史记录，按人或书筛选 |
| 查看个人借阅趋势和分类统计 | 查看全馆借阅类别、趋势和用户统计 |
| 发表书评、回复评论，通过「芸悦读」提交荐购 | 处理荐购、管理用户、查询系统日志 |
| 更新个人信息、切换浅色与深色主题 | 设置借阅册数上限和借阅期限 |

借书时，API 检查库存、借阅上限和逾期记录。归还时，API 更新库存并将记录写入借阅历史。初始化的本地演示库包含三个虚构馆藏条目，可直接体验借还流程。

<a name="screenshots"></a>

## 🖥️ 界面预览

<table>
  <tr>
    <th width="50%">馆藏检索</th>
    <th width="50%">我的借阅</th>
  </tr>
  <tr>
    <td><a href="docs/images/reader-catalog.png"><img width="100%" src="docs/images/reader-catalog.png" alt="读者端馆藏检索，显示书名、作者、出版社、索书号与库存"></a></td>
    <td><a href="docs/images/current-loans.png"><img width="100%" src="docs/images/current-loans.png" alt="读者端当前借阅记录与归还操作"></a></td>
  </tr>
  <tr>
    <th>管理工作台</th>
    <th>馆藏维护</th>
  </tr>
  <tr>
    <td><a href="docs/images/admin-dashboard.png"><img width="100%" src="docs/images/admin-dashboard.png" alt="管理员工作台，展示借阅数量、类别分布和月度趋势"></a></td>
    <td><a href="docs/images/admin-catalog.png"><img width="100%" src="docs/images/admin-catalog.png" alt="管理员端馆藏列表与图书维护操作"></a></td>
  </tr>
</table>

<details>
  <summary>查看登录界面</summary>
  <p><img src="docs/images/login.png" alt="项目原有的动态背景登录与注册界面" width="100%"></p>
</details>

四张业务界面来自课程设计报告，登录页来自课设目录的概览图。可点击业务截图查看原尺寸。

<a name="architecture"></a>

## 🧩 技术架构

```mermaid
flowchart LR
    Reader["读者端"] --> UI["Vue 3 · TypeScript · Vuetify"]
    Admin["管理端"] --> UI
    UI -->|"Axios · JSON · JWT"| API["ASP.NET Core 8 Web API"]
    API --> Identity["ASP.NET Core Identity"]
    API --> EF["Entity Framework Core"]
    Identity --> EF
    EF --> AppDb[("SQLite · 业务数据")]
    API --> Serilog["Serilog"]
    Serilog --> LogDb[("SQLite · 应用日志")]
```

| 层次 | 实现 |
| --- | --- |
| 前端 | Vue 3、TypeScript、Vite、Vuetify 3、Vue Router 与 Axios |
| 数据可视化 | Chart.js 绘制个人和全馆借阅统计，Vanta.js 提供登录页动态背景 |
| 后端 | ASP.NET Core 8 Web API，ASP.NET Core Identity 和 JWT 管理登录及角色权限 |
| 数据与日志 | EF Core 迁移维护 SQLite 业务库，Serilog 将应用日志写入独立数据库 |
| API 调试 | Swagger UI 在 Development 模式提供接口浏览与请求调试 |

```text
.
├── Client/                   # Vue 前端
├── OnlineLibrary/            # Web API、数据模型、迁移和馆藏导入样例
├── docs/
│   ├── images/               # README 头图与实机截图
│   └── sql/                  # 本地演示数据和管理员角色
└── OnlineLibrary.sln
```

<a name="quick-start"></a>

## 🚀 本地运行

需要 .NET 8 SDK、8.x 版 `dotnet-ef`、Node.js 22 或 24、pnpm 10 和 Python 3。以下后端命令适用于 PowerShell。

### 1. 初始化并启动 API

```powershell
git clone https://github.com/nickhuuu/library-borrowing-system.git
cd library-borrowing-system/OnlineLibrary

# 首次安装。已有 8.x 版 dotnet-ef 可跳过这一行
dotnet tool install --global dotnet-ef --version "8.0.*"

$env:JWT__SigningKey = python -c "import secrets; print(secrets.token_hex(32))"
dotnet ef database update --context ApplicationDbContext
python -c "import sqlite3; from pathlib import Path; sqlite3.connect('Data/OnlineLibrary.db').executescript(Path('../docs/sql/demo-data.sql').read_text(encoding='utf-8'))"
dotnet run --launch-profile http
```

在 [Swagger UI](http://localhost:5057/swagger/index.html) 查看接口。每次打开新的后端终端时，先设置 `JWT__SigningKey`。更换签名密钥后，需要重新登录。

### 2. 启动 Web 客户端

在另一个终端，从仓库根目录运行。

```sh
cd Client
pnpm install --frozen-lockfile
pnpm dev
```

打开 [http://localhost:3000](http://localhost:3000)，注册账号后即可查询和借阅演示馆藏。前端默认请求 `http://localhost:5057`，地址配置在 [Axios 实例](Client/src/plugins/util/axiosInstance.ts)。

### 3. 体验管理员工作台

在页面中注册本地账号 `LocalAdmin`，自行设置密码。在 `OnlineLibrary/` 目录执行下面的命令，然后退出并重新登录以获取带管理员角色的新令牌。

```powershell
python -c "import sqlite3; from pathlib import Path; sqlite3.connect('Data/OnlineLibrary.db').executescript(Path('../docs/sql/local-admin.sql').read_text(encoding='utf-8'))"
```

<a name="api"></a>

## 🔌 API 概览

| 方法与路径 | 用途 |
| --- | --- |
| `POST /account/register`、`POST /account/login` | 注册与获取 JWT |
| `GET /book` | 搜索、排序和分页读取馆藏 |
| `POST /user/borrow?bookId={id}`、`POST /user/return?bookId={id}` | 借书和还书 |
| `GET /user/currentborrow`、`GET /user/borrowhistory` | 读取个人借阅记录 |
| `GET /bookcomment`、`POST /user/comment` | 读取书评与发布评论 |
| `POST /user/recommend`、`PUT /admin/recommend` | 提交与处理荐购 |
| `GET /admin/statistics`、`GET /admin/settings` | 读取全馆统计与借阅规则 |

在 Swagger 中调试需要登录的接口时，可通过 **Authorize** 填入登录返回的 JWT。

## 🎓 项目背景

本项目源于浙江工业大学 .NET 程序设计课程设计，原工程名为 `ZJUTOnlineLibrary`。仓库中的演示数据用于本地体验和课程项目复现。
