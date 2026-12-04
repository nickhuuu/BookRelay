<p align="center">
  <img src="docs/images/banner.png" alt="BookRelay · 校园图书借阅与馆藏管理" width="100%">
</p>

<h1 align="center">BookRelay</h1>

<p align="center"><strong>校园图书借阅与馆藏管理</strong></p>

<p align="center">
  <img alt="ASP.NET Core 8" src="https://img.shields.io/badge/ASP.NET%20Core%208-7C3AED?style=for-the-badge&amp;logo=dotnet&amp;logoColor=white">
  <img alt="Vue 3" src="https://img.shields.io/badge/Vue%203-00866A?style=for-the-badge&amp;logo=vuedotjs&amp;logoColor=white">
  <img alt="TypeScript" src="https://img.shields.io/badge/TypeScript-0874D7?style=for-the-badge&amp;logo=typescript&amp;logoColor=white">
  <img alt="Vuetify 3" src="https://img.shields.io/badge/Vuetify%203-CE247E?style=for-the-badge&amp;logo=vuetify&amp;logoColor=white">
  <img alt="SQLite" src="https://img.shields.io/badge/SQLite-CA4D00?style=for-the-badge&amp;logo=sqlite&amp;logoColor=white">
  <img alt="Swagger UI" src="https://img.shields.io/badge/Swagger%20UI-C4EF5A?style=for-the-badge&amp;logo=swagger&amp;logoColor=26330E">
</p>

<p align="center">
  <a href="#overview">架构总览</a> · <a href="#features">功能</a> · <a href="#highlights">亮点</a> · <a href="#architecture">代码设计</a> · <a href="#screenshots">系统演示</a> · <a href="#quick-start">本地运行</a> · <a href="#api">API</a>
</p>

BookRelay 把馆藏检索、借还记录和图书馆管理做在一个 Web 应用里。读者可以从检索结果发起借阅，在个人中心追踪借阅状态，并为馆藏推荐新书。管理端负责图书入库、库存维护、借阅规则、荐购处理和馆内流通统计。

<a name="overview"></a>

## 🗺️ 系统架构总览

[打开交互版架构图](https://nickhuuu.github.io/book-relay/architecture.html)，可逐项查看前端、接口、业务模块和数据存储的职责。

[![BookRelay 系统架构总览，展示 Vue 前端、Axios 与 JWT、馆藏借阅和管理模块，以及 SQLite 业务库与日志库](docs/images/architecture-overview.png)](https://nickhuuu.github.io/book-relay/architecture.html)

<a name="features"></a>

## 📚 核心功能

| 功能 | 读者端 | 管理端 |
| --- | --- | --- |
| 馆藏检索 | 按书名、作者或出版社搜索，查看索书号、库存和书评 | 分页查询馆藏，新增、编辑和删除图书 |
| 借阅流通 | 借书、还书，查询当前借阅、到期情况和历史记录 | 查询全馆的当前借阅与归还历史，按人或书筛选 |
| 书评与荐购 | 发布书评、回复评论，通过「芸悦读」提交荐购并查看处理结果 | 查阅荐购申请、填写处理意见 |
| 借阅统计 | 按月份和图书分类查看个人借阅情况 | 查看全馆借阅趋势、类别分布和用户统计 |
| 账号与设置 | 注册登录、维护个人资料，切换浅色或深色主题 | 管理用户、调整借阅上限和期限，查询系统日志 |

<a name="highlights"></a>

## ✨ 实现亮点

- **规则驱动的借阅。** 借书前校验册数上限、逾期记录、重复借阅和剩余库存。管理员可在后台调整借阅规则，API 在借书时读取当前设置。[借阅控制器](OnlineLibrary/Controller/UserController.cs) · [后台控制器](OnlineLibrary/Controller/AdminController.cs)
- **借出和归还有明确的数据状态。** 借出时创建当前借阅并扣减库存。归还时移除当前借阅、写入归还日期、恢复库存并增加累计借阅次数，相关变更经由同一次 EF Core 保存提交。[借还实现](OnlineLibrary/Controller/UserController.cs)
- **从索书号生成统计。** 服务端按借阅记录聚合月份，并用索书号首字母与中图法分类映射生成分类数据。前端使用 Chart.js 绘制趋势和分类分布。[分类映射](OnlineLibrary/Constant/ZhongTuClassification.cs) · [管理工作台](Client/src/components/Admin/AdminHome.vue)
- **荐购处理结果可追踪。** 读者提交书名、ISBN 等信息，管理员登记处理意见，读者可在同一条申请上查看处理状态和回复。[读者荐购页](Client/src/components/User/UserRecommend.vue) · [管理端荐购页](Client/src/components/Admin/AdminRecommend.vue)

<a name="architecture"></a>

## 🧩 技术架构与代码设计

Vue 3 和 Vuetify 负责读者端与管理端的界面，Axios 将页面操作提交到 ASP.NET Core 8 Web API。API 按账号、图书、借阅、评论、荐购与日志拆分控制器。EF Core 访问 SQLite 业务库，Serilog 将日志写入独立的 SQLite 数据库。

<table>
  <tr>
    <th width="38%">系统分层</th>
    <th width="62%">前后端请求时序</th>
  </tr>
  <tr>
    <td><a href="docs/images/system-architecture.png"><img src="docs/images/system-architecture.png" alt="浏览器和 Vue 客户端访问 ASP.NET Core API，业务数据和日志分别写入 SQLite" width="100%"></a></td>
    <td><a href="docs/images/request-sequence.png"><img src="docs/images/request-sequence.png" alt="从用户操作到 Axios 请求、JWT 校验、数据库访问和 JSON 响应的时序" width="100%"></a></td>
  </tr>
</table>

### 模块与代码入口

| 模块 | 设计与实现 | 代码 |
| --- | --- | --- |
| 读者端与管理端 | Vue Router 切换工作区，Vuetify 提供表格和表单，Axios 拦截器为 API 请求附加登录令牌 | [Vue Router](Client/src/plugins/router.ts) · [Axios 客户端](Client/src/plugins/util/axiosInstance.ts) |
| 账号与权限 | ASP.NET Core Identity 管理账号与角色，登录签发 JWT。读者可借还，馆藏维护与全馆管理按 `Moderator` 和 `Admin` 授权 | [账号控制器](OnlineLibrary/Controller/AccountController.cs) · [角色](OnlineLibrary/Constant/RoleNames.cs) |
| 馆藏查询 | 后端按关键字筛选、排序与分页，`ResultDto<T>` 提供列表数据、页码和总条数 | [图书控制器](OnlineLibrary/Controller/BookController.cs) · [响应 DTO](OnlineLibrary/Dto/ResultDto.cs) |
| 评论与荐购 | 书评通过 `RefCommentId` 关联被回复的评论。荐购记录保存处理状态和管理员意见 | [书评模型](OnlineLibrary/Model/BookComment.cs) · [荐购模型](OnlineLibrary/Model/Recommend.cs) |
| 数据与日志 | 业务数据由 EF Core 迁移管理，日志库独立存储，管理员可在管理端查询 | [业务上下文](OnlineLibrary/Model/DatabaseContext/ApplicationDbContext.cs) · [日志控制器](OnlineLibrary/Controller/LogController.cs) |

### 借还流程

1. **借出**。根据 JWT 定位用户，检查借阅资格和书籍库存，创建 `CurrentBorrow` 并减少可用库存。
2. **归还**。查找该读者的当前借阅，保留借出时间并记录归还时间，然后更新库存和累计借阅量。
3. **查询**。当前借阅与已归还记录分别提供列表接口。管理端可查阅全馆流通数据，读者端按当前账号筛选。

<p align="center">
  <a href="docs/images/borrowing-sequence.png"><img src="docs/images/borrowing-sequence.png" alt="借书时序图，展示资格和库存检查、借阅记录保存与异常分支" width="560"></a>
</p>

### 数据模型

`Book` 保存馆藏信息、库存和累计借阅次数。`CurrentBorrow` 与 `BorrowHistory` 通过 `UserId`、`BookId` 关联读者和图书。`Setting` 保存借阅规则，`Recommend` 记录荐购处理状态。业务库 `OnlineLibrary.db` 存放这些数据，`Logs.db` 存放应用日志。

[![业务数据与日志分别由 ApplicationDbContext 和 LogsDbContext 读取](docs/images/database-contexts.png)](docs/images/database-contexts.png)

### 仓库结构

```text
.
├── Client/                   # Vue 前端
├── OnlineLibrary/            # Web API、数据模型、迁移和馆藏导入样例
├── docs/
│   ├── architecture.html    # 交互式系统架构图
│   ├── images/               # 头图、实机截图和设计图
│   └── sql/                  # 本地演示数据和管理员角色
└── OnlineLibrary.sln
```

<a name="screenshots"></a>

## 🖥️ 系统演示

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

### 登录与注册

[![登录与注册界面，带动态背景与主题切换入口](docs/images/login.png)](docs/images/login.png)

<a name="quick-start"></a>

## 🚀 本地运行

需要 .NET 8 SDK、8.x 版 `dotnet-ef`、Node.js 22 或 24、pnpm 10 和 Python 3。以下后端命令适用于 PowerShell。

### 1. 初始化并启动 API

```powershell
git clone https://github.com/nickhuuu/book-relay.git
cd book-relay/OnlineLibrary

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
