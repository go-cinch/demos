import { defineConfig, loadEnv } from 'vite'
import react from '@vitejs/plugin-react'

export default defineConfig(({ mode }) => ({
  base: './',
  plugins: [react()],
  server: {
    host: '0.0.0.0',
    port: Number(loadEnv(mode, process.cwd()).VITE_PORT) || 3000,
  },
}))
