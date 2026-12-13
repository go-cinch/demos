# Go-Cinch Demos

简体中文 | [English](./README.en-US.md)

**Go-Cinch 是一个极简、高安全性的前后端全栈脚手架**，面向需要快速落地、但对认证安全与权限治理零妥协的业务系统。本仓库汇总了基于官方脚手架生成的多端在线演示，你可以先直接体验，再用一条命令生成属于自己的独立项目。

- **认证与后台后端（完整 Admin 底座）**：[`go-cinch/chi-auth-layout`](https://github.com/go-cinch/chi-auth-layout) —— 面向需要完整认证、权限与管理后台的一整套后端方案，基于 Go `net/http` + `chi` + PostgreSQL，零重框架侵入，开箱即用企业级认证、RBAC、审计与系统管理能力。
- **PC 管理后台前端**：[`go-cinch/pc-admin-fe-layout`](https://github.com/go-cinch/pc-admin-fe-layout) —— 与 `chi-auth-layout` 配套，统一对接后端安全协议，内置 4 套主流 Vue 3 / React 19 管理后台模板，支持一键切换 UI 与品牌定制。
- **业务服务 / 微服务（最小脚手架）**：[`go-cinch/chi-layout`](https://github.com/go-cinch/chi-layout) —— 面向普通业务服务与微服务拆分，与 `chi-auth-layout` 保持同一套极简工程规范，但不背负认证后台模块；支持 `chi` / `gin` 二选一，gRPC、PostgreSQL / MySQL、Redis、Tracing 与无注解 OpenAPI 全部按需裁剪。

## 为什么是「极简 × 高安全」？

### 极简工程设计（Minimalist by Design）

- **轻量无框架绑架、按场景分层**：后端坚持标准库 `net/http` + `go-chi/chi`（普通业务服务另可选 `gin`），按业务能力高内聚组织代码（无冗余 MVC 空层），内嵌迁移与无注解 OpenAPI 自动生成。认证后台底座用 `chi-auth-layout` 一次搞定，其余普通业务服务与微服务用 `chi-layout` 最小化起盘，不带多余包袱。
- **一套后端，多端复用**：前后端遵循统一的认证、权限与错误码契约，基于 `Scaffold` / `Make` 一键生成完整工程，并支持自定义品牌名、域名与 Logo，开箱即可投入业务开发。

### 默认高安全基线（Security by Default）

- **全链路登录防护**：内置滑块 / 点选验证码、密码等敏感凭证 **JWE 端到端加密传输**、Login MFA 二次认证（验证未完成绝不签发可用会话）。
- **敏感操作原地二次核验（Step-Up）**：高危接口在原业务路径直接校验，支持 **TOTP 动态口令** 与 **绑定邮箱一次性验证码**，并通过恢复码原子失效与受限重绑机制保障账号恢复安全。
- **纵深防御与可审计**：TOTP 密钥与 JWT 会话密钥独立加密隔离（轮换 JWT 不影响已绑定验证器）、细粒度 RBAC（菜单 / 按钮 / 接口级）、请求幂等防重放、敏感字段自动脱敏、生产环境禁止启用测试跳过开关，配套完整登录与操作审计日志。

## 目录

- [PC 端管理后台](#pc-端管理后台)
  - [Vben AntD Vue 3](#vben-antd-vue-3)
  - [Art Element Plus Vue 3](#art-element-plus-vue-3)
  - [Shadcn React](#shadcn-react)
  - [Tail React](#tail-react)
- [H5 移动端](#h5-移动端)
  - [Ant Design H5](#ant-design-h5)
  - [TDesign Vue 3 H5](#tdesign-vue-3-h5)
- [微信小程序](#微信小程序)
  - [Ant Design Mini](#ant-design-mini)
  - [Wot UI Mini](#wot-ui-mini)
- [快速生成自己的项目](#快速生成自己的项目)

---

## PC 端管理后台

以下 4 套 PC 管理后台均由 [`pc-admin-fe-layout`](https://github.com/go-cinch/pc-admin-fe-layout) 生成，统一接入 [`chi-auth-layout`](https://github.com/go-cinch/chi-auth-layout) 后端，完整共享上述高安全认证、细粒度 RBAC、用户/角色/行为管理、站内消息、邮件模板、开发者目录及审计日志能力——区别仅在于前端技术栈与视觉交互风格。

### 测试账号

| 角色 | 用户名 | 密码 | 权限说明 |
| --- | --- | --- | --- |
| 超级管理员 | `super` | `super` | 全部菜单、读写权限与系统配置 |
| 读写账号 | `write` | `write` | 常规业务读写权限 |
| 只读账号 | `readonly` | `readonly` | 仅查看权限（写操作按钮与接口受限） |

> **推荐体验路径**：
> 1. 分别使用 `super`、`write`、`readonly` 登录，对比菜单、按钮与接口的细粒度 RBAC 权限差异。
> 2. 登录时打开浏览器 Network 面板，查看滑块/点选验证及 JWE 密文传输过程。
> 3. 在安全设置与系统管理中体验 TOTP / 邮箱二次验证、开发者资源目录与操作审计日志。

### Vben AntD Vue 3

**默认推荐** · 基于 **Vue 3 + Vben Admin + Ant Design Vue 4** 构建的企业级中后台方案。交互成熟完备，支持多标签工作台、仪表盘数据可视化、明暗主题与多配色实时切换，并支持生成时一键定制品牌名、域名与 Logo，适合作为主力生产后台。

![Vben AntD Vue 3 演示](./assets/zh-CN/vben-antd-vue3.gif)

在线体验：<a href="https://vben-antd-vue3-admin.go-cinch.top" target="_blank" rel="noopener noreferrer">https://vben-antd-vue3-admin.go-cinch.top</a>

### Art Element Plus Vue 3

基于 **Vue 3 + Art Design Pro + Element Plus** 构建的现代管理后台。主打细腻的视觉层次与流畅动效，贴合国内 Element Plus 团队的开发习惯，兼顾高颜值与开箱即用。

![Art Element Plus Vue 3 演示](./assets/zh-CN/art-eleplus-vue3.gif)

在线体验：<a href="https://art-eleplus-vue3-admin.go-cinch.top" target="_blank" rel="noopener noreferrer">https://art-eleplus-vue3-admin.go-cinch.top</a>

### Shadcn React

基于 **Next.js 16 + React 19 + shadcn/ui + Tailwind CSS** 构建的极简现代后台。采用组件源码可控的 shadcn 风格与多套主题预设，适合偏好 React / Next.js 全栈生态的团队。

![Shadcn React 演示](./assets/zh-CN/shadcn-react.gif)

在线体验：<a href="https://shadcn-react-admin.go-cinch.top" target="_blank" rel="noopener noreferrer">https://shadcn-react-admin.go-cinch.top</a>

### Tail React

基于 **React 19 + TypeScript + Vite + Tailwind CSS v4 (TailAdmin)** 构建的轻量响应式后台。构建速度快、依赖简洁，适合追求轻量化 React SPA 架构的项目。

![Tail React 演示](./assets/zh-CN/tail-react.gif)

在线体验：<a href="https://tail-react-admin.go-cinch.top" target="_blank" rel="noopener noreferrer">https://tail-react-admin.go-cinch.top</a>

---

## H5 移动端

移动端多形态交互演示，提供轻量值班控制台与主题偏好参考。

### Ant Design H5

基于 **React 18 + Ant Design Mobile + Vite** 实现的移动管理台，涵盖值班概览、应用目录、操作动态、检索详情与多主题配色/圆角偏好设置。

<img src="./assets/zh-CN/ant-design-h5.gif" alt="Ant Design H5 演示" width="320" />

在线体验：<a href="https://ant-design-h5.go-cinch.top" target="_blank" rel="noopener noreferrer">https://ant-design-h5.go-cinch.top</a>

### TDesign Vue 3 H5

基于 **Vue 3 + TDesign Mobile Vue + Vite** 实现的移动控制台，涵盖概览卡片、应用列表、动态流、详情抽屉及主题语言/圆角切换。

<img src="./assets/zh-CN/tdesign-vue3-h5.gif" alt="TDesign Vue 3 H5 演示" width="320" />

在线体验：<a href="https://tdesign-vue3-h5.go-cinch.top" target="_blank" rel="noopener noreferrer">https://tdesign-vue3-h5.go-cinch.top</a>

---

## 微信小程序

### Ant Design Mini

基于 **Ant Design Mini** 打造的原生微信小程序（工作手记 · Folio），涵盖专题手记、应用索引、工作动态、事件详情及多维外观偏好（明暗模式、配色、圆角、字号与行距）。

<img src="./assets/zh-CN/ant-design-mini.gif" alt="Ant Design Mini 演示" width="320" />

### Wot UI Mini

基于 **Vue 3 + uni-app + Wot UI** 打造的微信小程序（Phase 工作频段），提供发布/运行/权限多频道值班工作区、频道目录、动态流、工作项详情及主题配色切换。

<img src="./assets/zh-CN/wot-ui-mini.gif" alt="Wot UI Mini 演示" width="320" />

---

## 快速生成自己的项目

体验满意后，可按场景直接基于官方脚手架生成独立业务仓库：

**1. 生成认证与后台后端底座（[`chi-auth-layout`](https://github.com/go-cinch/chi-auth-layout)，完整 Admin 后端）**

```bash
git clone https://github.com/go-cinch/chi-auth-layout.git
cd chi-auth-layout
make full PROJECT=my-auth
```

**2. 生成配套 PC 管理后台（[`pc-admin-fe-layout`](https://github.com/go-cinch/pc-admin-fe-layout)）**

```bash
git clone https://github.com/go-cinch/pc-admin-fe-layout.git
cd pc-admin-fe-layout
# UI 可选: vben | art | shadcn | tail
make full PROJECT=my-admin UI=vben
```

**3. 生成普通业务服务 / 微服务（[`chi-layout`](https://github.com/go-cinch/chi-layout)，最小后端脚手架）**

```bash
git clone https://github.com/go-cinch/chi-layout.git
cd chi-layout
# 最小化预设（HTTP + gRPC + 健康检查 + 日志/链路追踪）
make default PROJECT=my-service
# 或包含数据库、迁移、Redis 与 CRUD 示例（支持 HTTP_ROUTER=gin、ENABLE_GRPC=false）
make full PROJECT=my-service
```

更多自定义参数（如 `BRAND_NAME`、`BRAND_DOMAIN`、`HTTP_ROUTER=gin`、`ENABLE_GRPC=false`、`ONLY_SUPER=false` 等）请参见对应脚手架仓库文档。
