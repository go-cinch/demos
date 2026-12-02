# Relay 移动管理台

React 18、Ant Design Mobile 5.43.0、TypeScript 和 Vite 实现的 H5 原型。浏览值班台、应用目录、操作动态和个人设置。点击搜索结果、事件或服务可查看详情，偏好设置和最近搜索保存在当前浏览器。

```sh
pnpm install --frozen-lockfile
pnpm dev
```

开发端口默认为 3000。可以在 `.env.development.local` 中设置 `VITE_PORT`，也可以用 `pnpm dev --port 3002` 临时指定。运行 `pnpm build` 检查 TypeScript 并生成可静态部署的 `dist/`。

页面通过 `src/data.ts` 读取 `public/mock/` 中的 JSON，内置短暂延迟以展示对应区域的骨架屏。界面文案提供简体中文与英文。可直接访问 `#/home`、`#/apps`、`#/activity`、`#/profile` 和 `#/preferences`。字体与图标授权文件位于 `public/licenses/`。
