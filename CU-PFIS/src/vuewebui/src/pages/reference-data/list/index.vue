<script setup>
import { computed, onMounted, ref, watch } from 'vue'
import { useI18n } from 'vue-i18n'
import { useRoute, useRouter } from 'vue-router'
import DataTable from 'datatables.net-vue3'
import DataTablesCore from 'datatables.net-dt'
import { httpClient } from '@/api/httpClient'
import { useAuthStore } from '@/stores/auth'
import { useReferenceDataStore } from '@/stores/referenceData'
import { useLocalizedField } from '@/composables/useLocalizedField'
import '@/styles/datatables.css'

DataTable.use(DataTablesCore)

const { t } = useI18n()
const route = useRoute()
const router = useRouter()
const authStore = useAuthStore()
const refStore = useReferenceDataStore()
const { locale } = useLocalizedField()

const TABS = [
  { key: 'prefixes', icon: 'mdi-badge-account-outline', cuppepTable: 'dbo.Prefixs' },
  { key: 'departments', icon: 'mdi-office-building-outline', cuppepTable: 'dbo.Departments' },
  { key: 'majors', icon: 'mdi-book-education-outline', cuppepTable: 'dbo.Major' },
  { key: 'academic-positions', icon: 'mdi-school-outline', cuppepTable: 'dbo.Positions' },
  { key: 'administrative-positions', icon: 'mdi-briefcase-account-outline', cuppepTable: null },
  { key: 'academic-years', icon: 'mdi-calendar-range-outline', cuppepTable: null },
  { key: 'admission-rounds', icon: 'mdi-sitemap-outline', cuppepTable: null },
]

const initialTab = TABS.some((x) => x.key === route.query.tab) ? String(route.query.tab) : 'prefixes'
const activeTab = ref(initialTab)
const showInactive = ref(true)
const loading = ref(false)
const syncing = ref(false)
const deletingId = ref(null)
const items = ref([])
const errorMessage = ref('')
const syncSummary = ref(null)
const snackbar = ref(false)
const snackbarColor = ref('success')
const snackbarText = ref('')

const currentTabMeta = computed(() => TABS.find((x) => x.key === activeTab.value) || TABS[0])
const isSyncedTab = computed(() => Boolean(currentTabMeta.value.cuppepTable))

function showNotice(text, color = 'success') {
  snackbarText.value = text
  snackbarColor.value = color
  snackbar.value = true
}

function goToEdit(externalId) {
  router.push(`/reference-data/${activeTab.value}/edit/${externalId}`)
}

async function loadTabItems() {
  loading.value = true
  errorMessage.value = ''
  const activeOnly = !showInactive.value
  try {
    let data = []
    if (activeTab.value === 'prefixes') data = await httpClient.getPrefixes(activeOnly)
    else if (activeTab.value === 'departments') data = await httpClient.getDepartments(activeOnly)
    else if (activeTab.value === 'majors') data = await httpClient.getMajors(activeOnly)
    else if (activeTab.value === 'academic-positions') data = await httpClient.getAcademicPositions(activeOnly)
    else if (activeTab.value === 'administrative-positions') data = await httpClient.getAdministrativePositions(activeOnly)
    else if (activeTab.value === 'academic-years') data = await httpClient.getAcademicYears(activeOnly)
    else if (activeTab.value === 'admission-rounds') data = await httpClient.getAdmissionRounds(activeOnly)
    items.value = Array.isArray(data) ? data : []
  } catch (err) {
    errorMessage.value = err.message || t('common.apiError')
    items.value = []
  } finally {
    loading.value = false
  }
}

async function handleSyncToCuppep(scope = 'All') {
  syncing.value = true
  errorMessage.value = ''
  try {
    const result = await httpClient.syncReferenceDataToCuppep(scope)
    syncSummary.value = result
    const msg = t('refData.syncSummary', {
      total: result.totalProcessed,
      inserted: result.totalInserted,
      updated: result.totalUpdated,
      failed: result.totalFailed,
    })
    showNotice(msg, result.totalFailed > 0 ? 'warning' : 'success')
    await loadTabItems()
    await refStore.ensureLoaded(true)
  } catch (err) {
    errorMessage.value = err.message || t('common.apiError')
  } finally {
    syncing.value = false
  }
}

async function handleDelete(item) {
  const label = item.nameTh || item.titleTh || String(item.yearBe || item.code || '')
  if (!window.confirm(t('refData.confirmDelete', { label }))) return

  deletingId.value = item.externalId
  errorMessage.value = ''
  try {
    let res = null
    if (activeTab.value === 'prefixes') res = await httpClient.deletePrefix(item.externalId)
    else if (activeTab.value === 'departments') res = await httpClient.deleteDepartment(item.externalId)
    else if (activeTab.value === 'majors') res = await httpClient.deleteMajor(item.externalId)
    else if (activeTab.value === 'academic-positions') res = await httpClient.deleteAcademicPosition(item.externalId)
    else if (activeTab.value === 'administrative-positions') res = await httpClient.deleteAdministrativePosition(item.externalId)
    else if (activeTab.value === 'academic-years') res = await httpClient.deleteAcademicYear(item.externalId)
    else if (activeTab.value === 'admission-rounds') res = await httpClient.deleteAdmissionRound(item.externalId)

    if (res && typeof res === 'object' && res.syncWarning) {
      showNotice(t('refData.savedWithSyncWarning', { warning: res.syncWarning }), 'warning')
    } else {
      showNotice(t('refData.deletedSuccess'), 'success')
    }

    await loadTabItems()
    await refStore.ensureLoaded(true)
  } catch (err) {
    errorMessage.value = err.message || t('common.apiError')
  } finally {
    deletingId.value = null
  }
}

const tableRows = computed(() =>
  items.value.map((item) => {
    const primaryCode = activeTab.value === 'academic-years' ? String(item.yearBe ?? '') : String(item.code ?? '')
    const primaryTh =
      activeTab.value === 'academic-positions'
        ? `${item.titleTh ?? ''} (${item.shortTitleTh ?? ''})`
        : activeTab.value === 'academic-years'
          ? `ปีการศึกษา ${item.yearBe} (${item.startDate} – ${item.endDate})`
          : String(item.nameTh ?? '')
    const primaryEn =
      activeTab.value === 'academic-positions'
        ? `${item.titleEn ?? ''} (${item.shortTitleEn ?? ''})`
        : activeTab.value === 'academic-years'
          ? `AY ${item.yearCe}${item.isCurrent ? ' (Current)' : ''}`
          : String(item.nameEn ?? '')

    const extraInfo =
      activeTab.value === 'prefixes'
        ? [
            item.isStudent ? t('refData.fields.isStudent') : null,
            item.isTeacher ? t('refData.fields.isTeacher') : null,
            item.isPreceptor ? t('refData.fields.isPreceptor') : null,
          ]
            .filter(Boolean)
            .join(', ') || '-'
        : activeTab.value === 'admission-rounds'
          ? item.parentExternalId
            ? t('refData.fields.tier2')
            : t('refData.fields.tier1')
          : item.sortOrder !== undefined && item.sortOrder !== null
            ? `#${item.sortOrder}`
            : '-'

    const statusLabel = item.isActive ? t('refData.active') : t('refData.inactive')
    const cuppepSyncLabel = item.cuppepRecordId
      ? t('refData.syncedChip', { id: item.cuppepRecordId })
      : t('refData.notSyncedChip')

    return {
      ...item,
      primaryCode,
      primaryTh,
      primaryEn,
      extraInfo,
      statusLabel,
      cuppepSyncLabel,
    }
  }),
)

const columns = computed(() => {
  const cols = [
    {
      data: 'primaryCode',
      title: activeTab.value === 'academic-years' ? t('refData.fields.yearBe') : t('refData.fields.code'),
    },
    {
      data: 'primaryTh',
      title: activeTab.value === 'academic-positions' ? t('refData.fields.titleTh') : t('refData.fields.nameTh'),
    },
    {
      data: 'primaryEn',
      title: activeTab.value === 'academic-positions' ? t('refData.fields.titleEn') : t('refData.fields.nameEn'),
    },
    {
      data: 'extraInfo',
      title:
        activeTab.value === 'prefixes'
          ? t('refData.fields.usageScopes')
          : activeTab.value === 'admission-rounds'
            ? t('refData.fields.tier')
            : t('refData.fields.sortOrder'),
    },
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
  ]

  if (isSyncedTab.value) {
    cols.push({
      data: null,
      title: t('refData.fields.cuppepSync'),
      className: 'dt-center',
      render: {
        display: '#cuppepSync',
        sort: 'cuppepSyncLabel',
        filter: 'cuppepSyncLabel',
        type: 'cuppepSyncLabel',
        _: 'cuppepSyncLabel',
      },
    })
  }

  cols.push({
    data: null,
    title: t('common.actions'),
    orderable: false,
    searchable: false,
    className: 'dt-right dt-nowrap',
    render: {
      display: '#actions',
      _: () => '',
    },
  })

  return cols
})

const dtOptions = computed(() => ({
  autoWidth: false,
  pageLength: 10,
  lengthMenu: [
    [10, 25, 50, -1],
    [10, 25, 50, t('common.all')],
  ],
  language: {
    search: t('datatable.search'),
    searchPlaceholder: t('refData.searchPlaceholder'),
    lengthMenu: t('datatable.lengthMenu'),
    info: t('datatable.info'),
    infoEmpty: t('datatable.infoEmpty'),
    infoFiltered: t('datatable.infoFiltered'),
    emptyTable: t('common.noData'),
    zeroRecords: t('datatable.zeroRecords'),
    paginate: {
      first: '«',
      previous: '‹',
      next: '›',
      last: '»',
    },
  },
}))

watch([activeTab, showInactive, () => authStore.personaKey], () => {
  router.replace({ query: { tab: activeTab.value } })
  loadTabItems()
})

onMounted(() => {
  if (route.query.syncStatus === 'synced') {
    showNotice(t('refData.savedAndSynced', { id: route.query.cuppepId || '-' }), 'success')
  } else if (route.query.syncStatus === 'warning') {
    showNotice(t('refData.savedWithSyncWarning', { warning: route.query.syncWarning || '' }), 'warning')
  } else if (route.query.syncStatus === 'saved') {
    showNotice(t('refData.savedPfisOnly'), 'success')
  }
  loadTabItems()
})
</script>

<template>
  <div>
    <div class="cu-page-header d-flex flex-wrap align-center justify-space-between ga-4 mb-4">
      <div>
        <h1 class="text-h5 font-weight-bold">{{ t('refData.title') }}</h1>
        <p class="text-body-2 cu-muted mb-0">{{ t('refData.subtitle') }}</p>
      </div>
      <div class="d-flex flex-wrap ga-2">
        <v-btn
          color="secondary"
          variant="tonal"
          prepend-icon="mdi-database-sync-outline"
          :loading="syncing"
          data-testid="refdata-sync-all-btn"
          @click="handleSyncToCuppep('All')"
        >
          {{ t('refData.syncAllBtn') }}
        </v-btn>
        <v-btn
          color="primary"
          prepend-icon="mdi-plus"
          :to="`/reference-data/${activeTab}/create`"
          data-testid="refdata-create-btn"
        >
          {{ t('common.create') }}
        </v-btn>
      </div>
    </div>

    <v-progress-linear v-if="loading || syncing" indeterminate color="primary" class="mb-4" />

    <v-alert v-if="errorMessage" type="error" variant="tonal" class="mb-4" closable @click:close="errorMessage = ''">
      {{ errorMessage }}
    </v-alert>

    <!-- Sync Result Summary Banner -->
    <v-alert
      v-if="syncSummary"
      :type="syncSummary.totalFailed > 0 ? 'warning' : 'success'"
      variant="tonal"
      class="mb-4"
      closable
      @click:close="syncSummary = null"
    >
      <div class="font-weight-bold mb-1">{{ t('refData.syncBannerTitle') }}</div>
      <div class="text-body-2 mb-2">
        {{
          t('refData.syncSummary', {
            total: syncSummary.totalProcessed,
            inserted: syncSummary.totalInserted,
            updated: syncSummary.totalUpdated,
            failed: syncSummary.totalFailed,
          })
        }}
      </div>
      <div class="d-flex flex-wrap ga-2">
        <v-chip
          v-for="cat in syncSummary.categories"
          :key="cat.category"
          size="small"
          :color="cat.failed > 0 ? 'warning' : 'success'"
          variant="outlined"
        >
          {{ cat.targetTable }}: +{{ cat.inserted }} / ~{{ cat.updated }}
          <span v-if="cat.failed > 0">&nbsp;(err: {{ cat.failed }})</span>
        </v-chip>
      </div>
    </v-alert>

    <v-card class="mb-4">
      <v-tabs v-model="activeTab" color="primary" show-arrows>
        <v-tab v-for="tab in TABS" :key="tab.key" :value="tab.key" :prepend-icon="tab.icon">
          <span>{{ t(`refData.tabs.${tab.key}`) }}</span>
          <v-chip
            v-if="tab.cuppepTable"
            size="x-small"
            color="primary"
            variant="tonal"
            class="ml-2"
          >
            PPEP
          </v-chip>
        </v-tab>
      </v-tabs>
      <v-divider />

      <div class="pa-4 d-flex flex-wrap align-center justify-space-between ga-3 bg-surface-variant">
        <div class="d-flex align-center ga-3">
          <v-chip
            v-if="currentTabMeta.cuppepTable"
            size="small"
            color="primary"
            variant="flat"
            prepend-icon="mdi-sync"
          >
            {{ t('refData.cuppepTarget', { table: currentTabMeta.cuppepTable }) }}
          </v-chip>
          <v-chip v-else size="small" color="secondary" variant="tonal">
            {{ t('refData.pfisOnlyBadge') }}
          </v-chip>
          <v-switch
            v-model="showInactive"
            :label="t('refData.showInactive')"
            color="primary"
            density="compact"
            hide-details
          />
        </div>

        <v-btn
          v-if="isSyncedTab"
          size="small"
          color="primary"
          variant="outlined"
          prepend-icon="mdi-sync"
          :loading="syncing"
          @click="handleSyncToCuppep(activeTab)"
        >
          {{ t('refData.syncTabBtn') }}
        </v-btn>
      </div>

      <div class="cu-datatable-wrap">
        <DataTable
          :key="`${activeTab}-${locale}-${showInactive}`"
          :data="tableRows"
          :columns="columns"
          :options="dtOptions"
          class="display hover row-border"
          data-testid="refdata-table"
        >
          <template #status="{ rowData }">
            <span
              class="cu-dt-chip"
              :class="rowData.isActive ? 'cu-dt-chip--success' : 'cu-dt-chip--default'"
            >
              {{ rowData.statusLabel }}
            </span>
          </template>

          <template #cuppepSync="{ rowData }">
            <span
              class="cu-dt-chip"
              :class="rowData.cuppepRecordId ? 'cu-dt-chip--success' : 'cu-dt-chip--warning'"
            >
              <i
                class="mdi"
                :class="rowData.cuppepRecordId ? 'mdi-check-circle-outline' : 'mdi-clock-outline'"
                aria-hidden="true"
              />
              {{ rowData.cuppepSyncLabel }}
            </span>
          </template>

          <template #actions="{ rowData }">
            <div class="cu-dt-actions">
              <button type="button"
                class="cu-dt-btn cu-dt-btn--tonal-info"
                @click="goToEdit(rowData.externalId)"
              ><i class="fa-solid fa-pencil" aria-hidden="true"></i> 
               {{ t('common.edit') }}
              </button>
              <button type="button"
                      class="cu-dt-btn cu-dt-btn--danger"
                      :disabled="deletingId === rowData.externalId"
                      :title="t('refData.delete')"
                      @click="handleDelete(rowData)">
                  <i class="fa-regular fa-trash-can" aria-hidden="true" />
              </button>
            </div>
          </template>
        </DataTable>
      </div>
    </v-card>

    <v-snackbar v-model="snackbar" :color="snackbarColor" :timeout="5000" location="bottom end">
      {{ snackbarText }}
    </v-snackbar>
  </div>
</template>
