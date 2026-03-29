export default defineNuxtConfig({
  compatibilityDate: '2025-07-15',
  devtools: { enabled: true },
  runtimeConfig: {
    public: {
      siteTitle: process.env.SITE_TITLE || 'UTStatsDB'
    }
  },
  css: ['~/assets/css/main.css']
})
