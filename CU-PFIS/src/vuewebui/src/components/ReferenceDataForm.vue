<script setup>
import { computed, onMounted, reactive, ref, watch } from 'vue'
import { useI18n } from 'vue-i18n'
import { useRouter } from 'vue-router'
import { httpClient } from '@/api/httpClient'
import { useReferenceDataStore } from '@/stores/referenceData'
import { useLocalizedField } from '@/composables/useLocalizedField'

const props = defineProps({
  entityType: {
    type: String,
    required: true,
  },
  mode: {
    type: String,
    default: 'create', // 'create' | 'edit'
  },
  externalId: {
    type: String,
    default: null,
  },
})

const { t } = useI18n()
const router = useRouter()
const refStore = useReferenceDataStore()
const { locale } = useLocalizedField()

const SYNCED_TARGETS = {
  prefixes: 'dbo.Prefixs',
  departments: 'dbo.Departments',
  majors: 'dbo.Major',
  'academic-positions': 'dbo.Positions',
}

const formRef = ref(null)
const loading = ref(false)
const saving = ref(false)
const errorMessage = ref('')
const existingSyncInfo = ref({ cuppepRecordId: null, lastSyncedToCuppepAt: null })

const form = reactive({
  code: '',
  nameTh: '',
  nameEn: '',
  titleTh: '',
  titleEn: '',
  shortTitleTh: '',
  shortTitleEn: '',
  isStudent: false,
  isTeacher: true,
  isPreceptor: false,
  sortOrder: 0,
  isActive: true,
  yearBe: new Date().getFullYear() + 543,
  startDate: `${new Date().getFullYear()}-08-01`,
  endDate: `${new Date().getFullYear() + 1}-05-31`,
  isCurrent: false,
  tier: 1,
  parentExternalId: null,
})

const requiredRule = (v) => (v !== null && v !== undefined && String(v).trim() !== '' ? true : t('common.required'))

const cuppepTargetTable = computed(() => SYNCED_TARGETS[props.entityType] || null)
const tabLabel = computed(() => t(`refData.tabs.${props.entityType}`))

const parentRoundOptions = computed(() =>
  refStore.admissionRounds
    .filter((r) => !r.parentExternalId && r.externalId !== props.externalId)
    .map((r) => ({
      value: r.externalId,
      title: locale.value === 'en' ? `${r.code} — ${r.nameEn}` : `${r.code} — ${r.nameTh}`,
    })),
)

const tierOptions = computed(() => [
  { value: 1, title: t('refData.fields.tier1') },
  { value: 2, title: t('refData.fields.tier2') },
])

watch(
  () => form.tier,
  (nextTier) => {
    if (Number(nextTier) === 1) {
      form.parentExternalId = null
    }
  },
)

async function loadExistingRecord() {
  if (props.mode !== 'edit' || !props.externalId) return
  loading.value = true
  errorMessage.value = ''
  try {
    let list = []
    if (props.entityType === 'prefixes') list = await httpClient.getPrefixes(false)
    else if (props.entityType === 'departments') list = await httpClient.getDepartments(false)
    else if (props.entityType === 'majors') list = await httpClient.getMajors(false)
    else if (props.entityType === 'academic-positions') list = await httpClient.getAcademicPositions(false)
    else if (props.entityType === 'administrative-positions') list = await httpClient.getAdministrativePositions(false)
    else if (props.entityType === 'academic-years') list = await httpClient.getAcademicYears(false)
    else if (props.entityType === 'admission-rounds') list = await httpClient.getAdmissionRounds(false)

    const found = list.find((item) => item.externalId === props.externalId)
    if (!found) {
      errorMessage.value = t('common.noData')
      return
    }

    form.code = found.code ?? ''
    form.nameTh = found.nameTh ?? ''
    form.nameEn = found.nameEn ?? ''
    form.titleTh = found.titleTh ?? ''
    form.titleEn = found.titleEn ?? ''
    form.shortTitleTh = found.shortTitleTh ?? ''
    form.shortTitleEn = found.shortTitleEn ?? ''
    form.isStudent = Boolean(found.isStudent)
    form.isTeacher = Boolean(found.isTeacher)
    form.isPreceptor = Boolean(found.isPreceptor)
    form.sortOrder = Number(found.sortOrder ?? 0)
    form.isActive = Boolean(found.isActive)
    form.yearBe = Number(found.yearBe ?? new Date().getFullYear() + 543)
    form.startDate = found.startDate ?? ''
    form.endDate = found.endDate ?? ''
    form.isCurrent = Boolean(found.isCurrent)
    form.tier = found.tier === 'Tier2SubRound' || Number(found.tier) === 2 ? 2 : 1
    form.parentExternalId = found.parentExternalId ?? null
    existingSyncInfo.value = {
      cuppepRecordId: found.cuppepRecordId ?? null,
      lastSyncedToCuppepAt: found.lastSyncedToCuppepAt ?? null,
    }
  } catch (err) {
    errorMessage.value = err.message || t('common.apiError')
  } finally {
    loading.value = false
  }
}

async function handleSubmit() {
  const { valid } = await formRef.value.validate()
  if (!valid) return

  saving.value = true
  errorMessage.value = ''
  try {
    let result = null
    const isEdit = props.mode === 'edit'

    if (props.entityType === 'prefixes') {
      const payload = {
        code: form.code.trim(),
        nameTh: form.nameTh.trim(),
        nameEn: form.nameEn.trim(),
        isStudent: Boolean(form.isStudent),
        isTeacher: Boolean(form.isTeacher),
        isPreceptor: Boolean(form.isPreceptor),
        sortOrder: Number(form.sortOrder) || 0,
        ...(isEdit ? { isActive: Boolean(form.isActive) } : {}),
      }
      result = isEdit
        ? await httpClient.updatePrefix(props.externalId, payload)
        : await httpClient.createPrefix(payload)
    } else if (props.entityType === 'departments') {
      const payload = {
        code: form.code.trim(),
        nameTh: form.nameTh.trim(),
        nameEn: form.nameEn.trim(),
        ...(isEdit ? { isActive: Boolean(form.isActive) } : {}),
      }
      result = isEdit
        ? await httpClient.updateDepartment(props.externalId, payload)
        : await httpClient.createDepartment(payload)
    } else if (props.entityType === 'majors') {
      const payload = {
        code: form.code.trim(),
        nameTh: form.nameTh.trim(),
        nameEn: form.nameEn.trim(),
        ...(isEdit ? { isActive: Boolean(form.isActive) } : {}),
      }
      result = isEdit
        ? await httpClient.updateMajor(props.externalId, payload)
        : await httpClient.createMajor(payload)
    } else if (props.entityType === 'academic-positions') {
      const payload = {
        code: form.code.trim(),
        titleTh: form.titleTh.trim(),
        titleEn: form.titleEn.trim(),
        shortTitleTh: form.shortTitleTh.trim(),
        shortTitleEn: form.shortTitleEn.trim(),
        sortOrder: Number(form.sortOrder) || 0,
        ...(isEdit ? { isActive: Boolean(form.isActive) } : {}),
      }
      result = isEdit
        ? await httpClient.updateAcademicPosition(props.externalId, payload)
        : await httpClient.createAcademicPosition(payload)
    } else if (props.entityType === 'administrative-positions') {
      const payload = {
        code: form.code.trim(),
        nameTh: form.nameTh.trim(),
        nameEn: form.nameEn.trim(),
        sortOrder: Number(form.sortOrder) || 0,
        ...(isEdit ? { isActive: Boolean(form.isActive) } : {}),
      }
      result = isEdit
        ? await httpClient.updateAdministrativePosition(props.externalId, payload)
        : await httpClient.createAdministrativePosition(payload)
    } else if (props.entityType === 'academic-years') {
      const payload = {
        yearBe: Number(form.yearBe),
        startDate: form.startDate,
        endDate: form.endDate,
        isCurrent: Boolean(form.isCurrent),
        ...(isEdit ? { isActive: Boolean(form.isActive) } : {}),
      }
      result = isEdit
        ? await httpClient.updateAcademicYear(props.externalId, payload)
        : await httpClient.createAcademicYear(payload)
    } else if (props.entityType === 'admission-rounds') {
      const payload = {
        code: form.code.trim(),
        nameTh: form.nameTh.trim(),
        nameEn: form.nameEn.trim(),
        tier: Number(form.tier),
        parentExternalId: Number(form.tier) === 2 ? form.parentExternalId : null,
        sortOrder: Number(form.sortOrder) || 0,
        ...(isEdit ? { isActive: Boolean(form.isActive) } : {}),
      }
      result = isEdit
        ? await httpClient.updateAdmissionRound(props.externalId, payload)
        : await httpClient.createAdmissionRound(payload)
    }

    await refStore.ensureLoaded(true)

    const noticeQuery = { tab: props.entityType }
    if (cuppepTargetTable.value && result && typeof result === 'object') {
      if (result.syncedToCuppep) {
        noticeQuery.syncStatus = 'synced'
        noticeQuery.cuppepId = String(result.cuppepRecordId ?? '')
      } else if (result.syncWarning) {
        noticeQuery.syncStatus = 'warning'
        noticeQuery.syncWarning = result.syncWarning
      }
    } else {
      noticeQuery.syncStatus = 'saved'
    }

    await router.push({ path: '/reference-data/list', query: noticeQuery })
  } catch (err) {
    errorMessage.value = err.message || t('common.apiError')
  } finally {
    saving.value = false
  }
}

onMounted(async () => {
  await refStore.ensureLoaded()
  await loadExistingRecord()
})
</script>

<template>
  <div>
    <div class="cu-page-header mb-4">
      <div class="d-flex align-center ga-3">
        <v-btn
          icon="mdi-arrow-left"
          variant="outlined"
          :to="{ path: '/reference-data/list', query: { tab: entityType } }"
        />
        <div>
          <h1 class="text-h5 font-weight-bold">
            {{ mode === 'edit' ? t('refData.editTitle') : t('refData.createTitle') }} — {{ tabLabel }}
          </h1>
          <div class="d-flex align-center ga-2 mt-1">
            <v-chip
              v-if="cuppepTargetTable"
              size="small"
              color="primary"
              variant="tonal"
              prepend-icon="mdi-database-sync-outline"
            >
              {{ t('refData.cuppepTarget', { table: cuppepTargetTable }) }}
            </v-chip>
            <v-chip
              v-else
              size="small"
              color="secondary"
              variant="tonal"
              prepend-icon="mdi-database-outline"
            >
              {{ t('refData.pfisOnlyBadge') }}
            </v-chip>
            <v-chip
              v-if="mode === 'edit' && existingSyncInfo.cuppepRecordId"
              size="small"
              color="success"
              variant="flat"
            >
              {{ t('refData.syncedChip', { id: existingSyncInfo.cuppepRecordId }) }}
            </v-chip>
          </div>
        </div>
      </div>
    </div>

    <v-progress-linear v-if="loading || saving" indeterminate color="primary" class="mb-4" />

    <v-alert v-if="errorMessage" type="error" variant="tonal" class="mb-4">
      {{ errorMessage }}
    </v-alert>

    <v-card class="pa-6" max-width="860">
      <v-form ref="formRef" @submit.prevent="handleSubmit">
        <v-row>
          <!-- Code (all except academic-years) -->
          <v-col v-if="entityType !== 'academic-years'" cols="12" md="4">
            <v-text-field
              v-model="form.code"
              :label="t('refData.fields.code')"
              :rules="[requiredRule]"
              density="comfortable"
              variant="outlined"
              data-testid="refdata-input-code"
            />
          </v-col>

          <!-- Academic Year Fields -->
          <template v-if="entityType === 'academic-years'">
            <v-col cols="12" md="4">
              <v-text-field
                v-model.number="form.yearBe"
                type="number"
                :label="t('refData.fields.yearBe')"
                :rules="[requiredRule]"
                density="comfortable"
                variant="outlined"
                data-testid="refdata-input-yearbe"
              />
            </v-col>
            <v-col cols="12" md="4">
              <v-text-field
                v-model="form.startDate"
                type="date"
                :label="t('refData.fields.startDate')"
                :rules="[requiredRule]"
                density="comfortable"
                variant="outlined"
              />
            </v-col>
            <v-col cols="12" md="4">
              <v-text-field
                v-model="form.endDate"
                type="date"
                :label="t('refData.fields.endDate')"
                :rules="[requiredRule]"
                density="comfortable"
                variant="outlined"
              />
            </v-col>
            <v-col cols="12" md="6">
              <v-switch
                v-model="form.isCurrent"
                :label="t('refData.fields.isCurrent')"
                color="primary"
                hide-details
              />
            </v-col>
          </template>

          <!-- Academic Position Fields -->
          <template v-else-if="entityType === 'academic-positions'">
            <v-col cols="12" md="4">
              <v-text-field
                v-model.number="form.sortOrder"
                type="number"
                :label="t('refData.fields.sortOrder')"
                density="comfortable"
                variant="outlined"
              />
            </v-col>
            <v-col cols="12" md="6">
              <v-text-field
                v-model="form.titleTh"
                :label="t('refData.fields.titleTh')"
                :rules="[requiredRule]"
                density="comfortable"
                variant="outlined"
              />
            </v-col>
            <v-col cols="12" md="6">
              <v-text-field
                v-model="form.titleEn"
                :label="t('refData.fields.titleEn')"
                :rules="[requiredRule]"
                density="comfortable"
                variant="outlined"
              />
            </v-col>
            <v-col cols="12" md="6">
              <v-text-field
                v-model="form.shortTitleTh"
                :label="t('refData.fields.shortTitleTh')"
                :rules="[requiredRule]"
                density="comfortable"
                variant="outlined"
              />
            </v-col>
            <v-col cols="12" md="6">
              <v-text-field
                v-model="form.shortTitleEn"
                :label="t('refData.fields.shortTitleEn')"
                :rules="[requiredRule]"
                density="comfortable"
                variant="outlined"
              />
            </v-col>
          </template>

          <!-- NameTh / NameEn (prefixes, departments, majors, administrative-positions, admission-rounds) -->
          <template v-else>
            <v-col
              v-if="['prefixes', 'administrative-positions', 'admission-rounds'].includes(entityType)"
              cols="12"
              md="4"
            >
              <v-text-field
                v-model.number="form.sortOrder"
                type="number"
                :label="t('refData.fields.sortOrder')"
                density="comfortable"
                variant="outlined"
              />
            </v-col>

            <v-col cols="12" md="6">
              <v-text-field
                v-model="form.nameTh"
                :label="t('refData.fields.nameTh')"
                :rules="[requiredRule]"
                density="comfortable"
                variant="outlined"
                data-testid="refdata-input-nameth"
              />
            </v-col>
            <v-col cols="12" md="6">
              <v-text-field
                v-model="form.nameEn"
                :label="t('refData.fields.nameEn')"
                :rules="[requiredRule]"
                density="comfortable"
                variant="outlined"
                data-testid="refdata-input-nameen"
              />
            </v-col>
          </template>

          <!-- Prefix Scopes -->
          <template v-if="entityType === 'prefixes'">
            <v-col cols="12">
              <div class="text-subtitle-2 mb-2">{{ t('refData.fields.usageScopes') }}</div>
              <div class="d-flex flex-wrap ga-6">
                <v-checkbox
                  v-model="form.isStudent"
                  :label="t('refData.fields.isStudent')"
                  color="primary"
                  hide-details
                />
                <v-checkbox
                  v-model="form.isTeacher"
                  :label="t('refData.fields.isTeacher')"
                  color="primary"
                  hide-details
                />
                <v-checkbox
                  v-model="form.isPreceptor"
                  :label="t('refData.fields.isPreceptor')"
                  color="primary"
                  hide-details
                />
              </div>
            </v-col>
          </template>

          <!-- Admission Round 2-Tier Hierarchy -->
          <template v-if="entityType === 'admission-rounds'">
            <v-col cols="12" md="6">
              <v-select
                v-model="form.tier"
                :items="tierOptions"
                :label="t('refData.fields.tier')"
                density="comfortable"
                variant="outlined"
              />
            </v-col>
            <v-col v-if="Number(form.tier) === 2" cols="12" md="6">
              <v-select
                v-model="form.parentExternalId"
                :items="parentRoundOptions"
                :label="t('refData.fields.parentRound')"
                :rules="[requiredRule]"
                density="comfortable"
                variant="outlined"
              />
            </v-col>
          </template>

          <!-- IsActive Switch on Edit -->
          <v-col v-if="mode === 'edit'" cols="12">
            <v-switch
              v-model="form.isActive"
              :label="t('refData.fields.isActive')"
              color="success"
              hide-details
            />
          </v-col>
        </v-row>

        <div class="d-flex justify-end ga-3 mt-6">
          <v-btn
            variant="outlined"
            :to="{ path: '/reference-data/list', query: { tab: entityType } }"
          >
            {{ t('common.cancel') }}
          </v-btn>
          <v-btn
            type="submit"
            color="primary"
            :loading="saving"
            prepend-icon="mdi-content-save-outline"
            data-testid="refdata-save-btn"
          >
            {{ t('common.save') }}
          </v-btn>
        </div>
      </v-form>
    </v-card>
  </div>
</template>
