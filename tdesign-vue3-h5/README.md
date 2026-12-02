# Cinch 移动控制台

本项目使用 Vue 3 和 TDesign Mobile Vue 1.17.3 实现第一套移动端原型。概览、应用目录、动态、个人资料、高级配置和搜索分别从 `public/mock/` 加载数据。每个详情抽屉有独立的 JSON 文件，可直接修改演示数据。

```sh
pnpm install --frozen-lockfile
pnpm dev
```

默认开发端口为 3000，可通过 `.env.development.local` 的 `VITE_PORT` 或 `pnpm dev --port 3002` 更改。运行 `pnpm build` 生成可静态部署的 `dist/`，运行 `pnpm preview` 预览构建结果。

主要入口为 `#/dashboard/overview`、`#/apps`、`#/activity`、`#/profile` 和 `#/profile/preferences`。语言、时区、外观与最近搜索记录保存在当前浏览器。字体和图标的授权文件随构建输出到 `licenses/`。
