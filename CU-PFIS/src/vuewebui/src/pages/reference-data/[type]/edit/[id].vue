<script setup>
import { computed } from 'vue'
import { useRoute } from 'vue-router'
import ReferenceDataForm from '@/components/ReferenceDataForm.vue'

const route = useRoute()
const entityType = computed(() => String(route.params.type || 'prefixes'))
const externalId = computed(() => String(route.params.id || ''))
</script>

<template>
  <ReferenceDataForm :entity-type="entityType" mode="edit" :external-id="externalId" />
</template>
