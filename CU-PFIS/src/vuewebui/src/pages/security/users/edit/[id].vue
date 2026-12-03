<script setup>
import { computed } from 'vue'
import { useRoute } from 'vue-router'
import UserAccountForm from '@/components/UserAccountForm.vue'

const route = useRoute()
const externalId = computed(() => String(route.params.id || ''))
</script>

<template>
  <UserAccountForm mode="edit" :external-id="externalId" />
</template>
