import { defineConfig } from 'vite'
import { svelte } from '@sveltejs/vite-plugin-svelte'
import tailwindcss from '@tailwindcss/vite'

const apiPort = process.env.API_PORT || '8010'
const devHost = process.env.VITE_DEV_HOST || '0.0.0.0'
const devPort = Number(process.env.PORT || process.env.VITE_DEV_PORT || 5173)

export default defineConfig({
  plugins: [svelte(), tailwindcss()],
  server: {
    host: devHost,
    port: devPort,
    strictPort: true,
    proxy: {
      '/api': {
        target: `http://127.0.0.1:${apiPort}`,
        changeOrigin: true,
      },
    },
  },
})
