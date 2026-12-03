<script setup>
import { computed } from 'vue'
import { useRoute } from 'vue-router'
import ReferenceDataForm from '@/components/ReferenceDataForm.vue'

const route = useRoute()
const entityType = computed(() => String(route.params.type || 'prefixes'))
</script>

<template>
  <ReferenceDataForm :entity-type="entityType" mode="create" />
</template>
