import { createRouter, createWebHistory } from 'vue-router'
import { routes } from 'vue-router/auto-routes'
import { useAuthStore } from '@/stores/auth'

const router = createRouter({
  history: createWebHistory(),
  routes,
  scrollBehavior: () => ({ top: 0 }),
})

// Real JWT Authentication + A18 First-Login PDPA Consent Route Guard
router.beforeEach(async (to) => {
  const authStore = useAuthStore()

  if (!authStore.initialized) {
    await authStore.hydrateSession()
  }

  const normalizedPath = to.path.replace(/\/+$/, '') || '/'

  if (normalizedPath === '/login') {
    if (authStore.isAuthenticated) {
      const target = typeof to.query.redirect === 'string' && to.query.redirect.startsWith('/')
        ? to.query.redirect
        : '/'
      return target
    }
    return true
  }

  if (!authStore.isAuthenticated) {
    return {
      path: '/login',
      query: to.fullPath && to.fullPath !== '/' ? { redirect: to.fullPath } : undefined,
    }
  }

  if (!authStore.hasAcceptedPdpa && normalizedPath !== '/pdpa-consent') {
    return {
      path: '/pdpa-consent',
      query: { redirect: to.fullPath },
    }
  }

  return true
})

export default router
