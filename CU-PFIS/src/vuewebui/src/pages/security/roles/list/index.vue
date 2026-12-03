<script setup>
import { computed, onMounted, ref } from 'vue'
import { useI18n } from 'vue-i18n'
import { httpClient } from '@/api/httpClient'
import { useAuthStore } from '@/stores/auth'
import { useLocalizedField } from '@/composables/useLocalizedField'

const { t } = useI18n()
const authStore = useAuthStore()
const { pick } = useLocalizedField()

const loading = ref(false)
const saving = ref(false)
const roles = ref([])
const permissions = ref([])
const selectedRoleName = ref('Admin')
const checkedCodes = ref([])
const newRoleName = ref('')
const errorMessage = ref('')
const snackbar = ref(false)
const snackbarText = ref('')

const groupedPermissions = computed(() => {
  const map = new Map()
  for (const perm of permissions.value) {
    if (!map.has(perm.module)) {
      map.set(perm.module, [])
    }
    map.get(perm.module).push(perm)
  }
  return Array.from(map.entries()).map(([module, items]) => ({ module, items }))
})

const selectedRoleObj = computed(() =>
  roles.value.find((r) => r.roleName === selectedRoleName.value) || null,
)

function selectRole(roleName) {
  selectedRoleName.value = roleName
  const found = roles.value.find((r) => r.roleName === roleName)
  checkedCodes.value = found ? [...found.permissionCodes] : []
  errorMessage.value = ''
}

function toggleModuleAll(items, enable) {
  const set = new Set(checkedCodes.value)
  for (const item of items) {
    if (enable) set.add(item.code)
    else set.delete(item.code)
  }
  checkedCodes.value = Array.from(set)
}

function handleAddCustomRole() {
  const trimmed = newRoleName.value.trim()
  if (!trimmed) return
  if (!roles.value.some((r) => r.roleName.toLowerCase() === trimmed.toLowerCase())) {
    roles.value.push({
      roleName: trimmed,
      isBuiltIn: false,
      userCount: 0,
      permissionCodes: ['reference-data.view'],
    })
  }
  selectRole(trimmed)
  newRoleName.value = ''
}

async function loadData() {
  loading.value = true
  errorMessage.value = ''
  try {
    const [roleData, permData] = await Promise.all([
      httpClient.getRoles(),
      httpClient.getPermissions(),
    ])
    roles.value = Array.isArray(roleData) ? roleData : []
    permissions.value = Array.isArray(permData) ? permData : []
    if (roles.value.length > 0) {
      const target = roles.value.some((r) => r.roleName === selectedRoleName.value)
        ? selectedRoleName.value
        : roles.value[0].roleName
      selectRole(target)
    }
  } catch (err) {
    errorMessage.value = err.message || t('common.apiError')
  } finally {
    loading.value = false
  }
}

async function handleSavePermissions() {
  if (!selectedRoleName.value) return
  saving.value = true
  errorMessage.value = ''
  try {
    const updated = await httpClient.updateRolePermissions(selectedRoleName.value, checkedCodes.value)
    checkedCodes.value = [...updated]
    snackbarText.value = t('security.rolePermissionsSaved', { role: selectedRoleName.value })
    snackbar.value = true
    await loadData()
    // Refresh current user's live permissions if editing own role
    if (authStore.currentUser.role === selectedRoleName.value) {
      await authStore.hydrateSession()
    }
  } catch (err) {
    errorMessage.value = err.message || t('common.apiError')
  } finally {
    saving.value = false
  }
}

onMounted(loadData)
</script>

<template>
  <div>
    <div class="cu-page-header d-flex flex-wrap align-center justify-space-between ga-4 mb-4">
      <div>
        <h1 class="text-h5 font-weight-bold">{{ t('security.rolesTitle') }}</h1>
        <p class="text-body-2 cu-muted mb-0">{{ t('security.rolesSubtitle') }}</p>
      </div>
      <v-btn variant="outlined" color="secondary" prepend-icon="mdi-account-multiple-outline" to="/security/users/list">
        {{ t('nav.users') }}
      </v-btn>
    </div>

    <v-progress-linear v-if="loading || saving" indeterminate color="primary" class="mb-4" />

    <v-alert v-if="errorMessage" type="error" variant="tonal" class="mb-4" closable @click:close="errorMessage = ''">
      {{ errorMessage }}
    </v-alert>

    <v-row>
      <!-- Role List Column -->
      <v-col cols="12" md="4">
        <v-card class="pa-4">
          <div class="text-subtitle-1 font-weight-bold mb-3">{{ t('security.rolesList') }}</div>

          <v-list nav density="comfortable">
            <v-list-item
              v-for="role in roles"
              :key="role.roleName"
              :active="selectedRoleName === role.roleName"
              color="primary"
              rounded="lg"
              @click="selectRole(role.roleName)"
            >
              <v-list-item-title class="font-weight-bold">{{ role.roleName }}</v-list-item-title>
              <v-list-item-subtitle>
                {{ t('security.roleStats', { users: role.userCount, perms: role.permissionCodes.length }) }}
              </v-list-item-subtitle>
              <template #append>
                <v-chip size="x-small" :color="role.isBuiltIn ? 'primary' : 'secondary'" variant="tonal">
                  {{ role.isBuiltIn ? t('security.builtIn') : t('security.custom') }}
                </v-chip>
              </template>
            </v-list-item>
          </v-list>

          <v-divider class="my-4" />

          <div class="text-caption font-weight-bold cu-muted mb-2">{{ t('security.addCustomRole') }}</div>
          <div class="d-flex ga-2">
            <v-text-field
              v-model="newRoleName"
              :placeholder="t('security.newRolePlaceholder')"
              density="compact"
              variant="outlined"
              hide-details
              @keyup.enter="handleAddCustomRole"
            />
            <v-btn color="secondary" variant="tonal" @click="handleAddCustomRole">
              {{ t('common.create') }}
            </v-btn>
          </div>
        </v-card>
      </v-col>

      <!-- Permission Matrix Column -->
      <v-col cols="12" md="8">
        <v-card class="pa-5">
          <div class="d-flex flex-wrap align-center justify-space-between ga-3 mb-4">
            <div>
              <h2 class="text-h6 font-weight-bold">
                {{ t('security.permissionsForRole', { role: selectedRoleName }) }}
              </h2>
              <div class="text-caption cu-muted">
                {{ t('security.selectedCount', { count: checkedCodes.length, total: permissions.length }) }}
              </div>
            </div>
            <v-btn
              color="primary"
              :loading="saving"
              prepend-icon="mdi-content-save-outline"
              data-testid="save-role-permissions-btn"
              @click="handleSavePermissions"
            >
              {{ t('common.save') }}
            </v-btn>
          </div>

          <v-alert
            v-if="selectedRoleObj?.roleName === 'Admin'"
            type="info"
            variant="tonal"
            density="compact"
            class="mb-4"
          >
            {{ t('security.adminLockoutNotice') }}
          </v-alert>

          <div v-for="group in groupedPermissions" :key="group.module" class="mb-5">
            <div class="d-flex align-center justify-space-between mb-2 pb-1 border-b">
              <div class="text-subtitle-2 font-weight-bold text-primary">{{ group.module }}</div>
              <div class="d-flex ga-2">
                <v-btn size="x-small" variant="text" color="primary" @click="toggleModuleAll(group.items, true)">
                  {{ t('security.selectAll') }}
                </v-btn>
                <v-btn size="x-small" variant="text" color="secondary" @click="toggleModuleAll(group.items, false)">
                  {{ t('security.clearAll') }}
                </v-btn>
              </div>
            </div>

            <v-row dense>
              <v-col v-for="perm in group.items" :key="perm.code" cols="12" sm="6">
                <v-checkbox
                  v-model="checkedCodes"
                  :value="perm.code"
                  color="primary"
                  density="compact"
                  hide-details
                >
                  <template #label>
                    <div>
                      <div class="text-body-2 font-weight-medium">{{ pick(perm.nameTh, perm.nameEn) }}</div>
                      <div class="text-caption cu-muted">{{ perm.code }}</div>
                    </div>
                  </template>
                </v-checkbox>
              </v-col>
            </v-row>
          </div>
        </v-card>
      </v-col>
    </v-row>

    <v-snackbar v-model="snackbar" color="success" :timeout="4000" location="bottom end">
      {{ snackbarText }}
    </v-snackbar>
  </div>
</template>
