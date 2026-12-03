<script setup>
import { computed, onMounted, ref, watch } from 'vue'
import { useI18n } from 'vue-i18n'
import { useRoute, useRouter } from 'vue-router'
import DataTable from 'datatables.net-vue3'
import DataTablesCore from 'datatables.net-dt'
import { httpClient } from '@/api/httpClient'
import { useLocalizedField } from '@/composables/useLocalizedField'
import '@/styles/datatables.css'

DataTable.use(DataTablesCore)

const { t } = useI18n()
const route = useRoute()
const router = useRouter()
const { locale, pick } = useLocalizedField()

const loading = ref(false)
const deletingId = ref(null)
const users = ref([])
const selectedRole = ref(null)
const includeInactive = ref(true)
const errorMessage = ref('')
const snackbar = ref(false)
const snackbarText = ref('')

const roleFilterOptions = computed(() => {
  const uniqueRoles = [...new Set(users.value.map((u) => u.roleName))]
  return [
    { value: null, title: t('common.all') },
    ...uniqueRoles.map((r) => ({ value: r, title: r })),
  ]
})

async function loadUsers() {
  loading.value = true
  errorMessage.value = ''
  try {
    const data = await httpClient.getUsers({
      roleName: selectedRole.value || undefined,
      includeInactive: includeInactive.value,
    })
    users.value = Array.isArray(data) ? data : []
  } catch (err) {
    errorMessage.value = err.message || t('common.apiError')
    users.value = []
  } finally {
    loading.value = false
  }
}

function goToEdit(externalId) {
  router.push(`/security/users/edit/${externalId}`)
}

async function handleDelete(item) {
  if (!window.confirm(t('security.confirmDeleteUser', { login: item.loginName }))) return
  deletingId.value = item.externalId
  errorMessage.value = ''
  try {
    await httpClient.deleteUser(item.externalId)
    snackbarText.value = t('security.userDeleted')
    snackbar.value = true
    await loadUsers()
  } catch (err) {
    errorMessage.value = err.message || t('common.apiError')
  } finally {
    deletingId.value = null
  }
}

const tableRows = computed(() =>
  users.value.map((u) => ({
    ...u,
    displayName: pick(u.displayNameTh, u.displayNameEn),
    departmentLabel: pick(u.departmentNameTh, u.departmentNameEn) || t('security.allDepartments'),
    facultyLabel: u.facultyPersonnelCode
      ? `${u.facultyPersonnelCode} (${pick(u.facultyNameTh, u.facultyNameEn)})`
      : '-',
    statusLabel: u.isActive ? t('refData.active') : t('refData.inactive'),
    lastLoginLabel: u.lastLoginAt ? new Date(u.lastLoginAt).toLocaleString() : '-',
  })),
)

const columns = computed(() => [
  { data: 'loginName', title: t('security.fields.loginName') },
  { data: 'displayName', title: t('security.fields.displayName') },
  { data: 'email', title: t('security.fields.email') },
  {
    data: null,
    title: t('security.fields.role'),
    className: 'dt-center',
    render: {
      display: '#role',
      sort: 'roleName',
      filter: 'roleName',
      type: 'roleName',
      _: 'roleName',
    },
  },
  { data: 'departmentLabel', title: t('security.fields.departmentScope') },
  { data: 'lastLoginLabel', title: t('security.fields.lastLogin') },
  {
    data: null,
    title: t('common.status'),
    className: 'dt-center',
    render: {
      display: '#status',
      sort: 'statusLabel',
      filter: 'statusLabel',
      type: 'statusLabel',
      _: 'statusLabel',
    },
  },
  {
    data: null,
    title: t('common.actions'),
    orderable: false,
    searchable: false,
    className: 'dt-right dt-nowrap',
    render: {
      display: '#actions',
      _: () => '',
    },
  },
])

const dtOptions = computed(() => ({
  autoWidth: false,
  pageLength: 10,
  lengthMenu: [
    [10, 25, 50, -1],
    [10, 25, 50, t('common.all')],
  ],
  language: {
    search: t('datatable.search'),
    searchPlaceholder: t('datatable.searchPlaceholder'),
    lengthMenu: t('datatable.lengthMenu'),
    info: t('datatable.info'),
    infoEmpty: t('datatable.infoEmpty'),
    infoFiltered: t('datatable.infoFiltered'),
    emptyTable: t('common.noData'),
    zeroRecords: t('datatable.zeroRecords'),
    paginate: { first: '«', previous: '‹', next: '›', last: '»' },
  },
}))

watch([selectedRole, includeInactive], loadUsers)

onMounted(() => {
  if (route.query.saved === '1') {
    snackbarText.value = t('common.savedSuccess')
    snackbar.value = true
  }
  loadUsers()
})
</script>

<template>
  <div>
    <div class="cu-page-header d-flex flex-wrap align-center justify-space-between ga-4 mb-4">
      <div>
        <h1 class="text-h5 font-weight-bold">{{ t('security.usersTitle') }}</h1>
        <p class="text-body-2 cu-muted mb-0">{{ t('security.usersSubtitle') }}</p>
      </div>
      <div class="d-flex ga-2">
        <v-btn variant="outlined" color="secondary" prepend-icon="mdi-key-chain-variant" to="/security/roles/list">
          {{ t('nav.roles') }}
        </v-btn>
        <v-btn color="primary" prepend-icon="mdi-account-plus-outline" to="/security/users/create" data-testid="create-user-btn">
          {{ t('security.createUserTitle') }}
        </v-btn>
      </div>
    </div>

    <v-alert v-if="errorMessage" type="error" variant="tonal" class="mb-4" closable @click:close="errorMessage = ''">
      {{ errorMessage }}
    </v-alert>

    <v-card class="pa-4 mb-4">
      <v-row align="center">
        <v-col cols="12" md="4">
          <v-select
            v-model="selectedRole"
            :items="roleFilterOptions"
            :label="t('security.fields.role')"
            density="compact"
            hide-details
          />
        </v-col>
        <v-col cols="12" md="4">
          <v-switch
            v-model="includeInactive"
            :label="t('refData.showInactive')"
            color="primary"
            density="compact"
            hide-details
          />
        </v-col>
      </v-row>
    </v-card>

    <v-card>
      <v-progress-linear v-if="loading" indeterminate color="primary" />
      <div class="cu-datatable-wrap">
        <DataTable
          :key="`${locale}-${includeInactive}`"
          :data="tableRows"
          :columns="columns"
          :options="dtOptions"
          class="display hover row-border"
          data-testid="users-table"
        >
          <template #role="{ rowData }">
            <span
              class="cu-dt-chip"
              :class="
                rowData.roleName === 'Admin'
                  ? 'cu-dt-chip--primary'
                  : rowData.roleName === 'Staff'
                    ? 'cu-dt-chip--secondary'
                    : 'cu-dt-chip--info'
              "
            >
              {{ rowData.roleName }}
            </span>
          </template>

          <template #status="{ rowData }">
            <span
              class="cu-dt-chip"
              :class="rowData.isActive ? 'cu-dt-chip--success' : 'cu-dt-chip--default'"
            >
              {{ rowData.statusLabel }}
            </span>
          </template>

          <template #actions="{ rowData }">
            <div class="cu-dt-actions">
              <button
                type="button"
                class="cu-dt-btn cu-dt-btn--tonal-primary"
                @click="goToEdit(rowData.externalId)"
              >
                <i class="mdi mdi-pencil-outline" aria-hidden="true" />
                {{ t('common.edit') }}
              </button>
              <button
                type="button"
                class="cu-dt-btn cu-dt-btn--danger"
                :disabled="deletingId === rowData.externalId"
                :title="t('refData.delete')"
                @click="handleDelete(rowData)"
              >
                <i class="mdi mdi-delete-outline" aria-hidden="true" />
              </button>
            </div>
          </template>
        </DataTable>
      </div>
    </v-card>

    <v-snackbar v-model="snackbar" color="success" :timeout="4000" location="bottom end">
      {{ snackbarText }}
    </v-snackbar>
  </div>
</template>
