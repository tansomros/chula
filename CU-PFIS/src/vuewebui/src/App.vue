<script setup>
import { computed } from 'vue'
import { useRoute } from 'vue-router'
import AppShell from '@/layouts/AppShell.vue'
import { useAuthStore } from '@/stores/auth'

const route = useRoute()
const authStore = useAuthStore()

const normalizedPath = computed(() => route.path.replace(/\/+$/, '') || '/')
const isStandalonePage = computed(
  () => normalizedPath.value === '/login' || normalizedPath.value === '/pdpa-consent',
)
</script>

<template>
  <v-app>
    <router-view v-if="isStandalonePage" />
    <AppShell v-else-if="authStore.isAuthenticated">
      <router-view />
    </AppShell>
  </v-app>
</template>
