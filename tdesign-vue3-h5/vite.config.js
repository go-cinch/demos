import { defineConfig, loadEnv } from "vite";
import vue from "@vitejs/plugin-vue";

export default defineConfig(({ mode }) => {
  const env = loadEnv(mode, process.cwd(), "VITE_");
  return {
    base: "./",
    plugins: [vue()],
    server: { host: "0.0.0.0", port: Number(env.VITE_PORT) || 3000 },
  };
});
