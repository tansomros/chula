<script setup>
import { computed, onMounted, reactive, ref } from 'vue'
import { useI18n } from 'vue-i18n'
import { useRouter } from 'vue-router'
import { httpClient } from '@/api/httpClient'
import { useReferenceDataStore } from '@/stores/referenceData'
import { useLocalizedField } from '@/composables/useLocalizedField'

const props = defineProps({
  mode: {
    type: String,
    default: 'create',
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

const formRef = ref(null)
const loading = ref(false)
const saving = ref(false)
const errorMessage = ref('')
const roles = ref([])
const facultyList = ref([])
const showPassword = ref(false)

const form = reactive({
  loginName: '',
  email: '',
  displayNameTh: '',
  displayNameEn: '',
  password: '',
  roleName: 'Staff',
  departmentExternalId: null,
  facultyMemberExternalId: null,
  isActive: true,
  mustChangePassword: false,
})

const requiredRule = (v) => (v && String(v).trim() !== '' ? true : t('common.required'))
const passwordRule = (v) => {
  if (props.mode === 'edit' && (!v || String(v).trim() === '')) return true
  if (!v || String(v).length < 8) return t('auth.passwordMinLength')
  return true
}

const roleOptions = computed(() => {
  const names = roles.value.length > 0 ? roles.value.map((r) => r.roleName) : ['Admin', 'Staff', 'Faculty']
  return names
})

const departmentOptions = computed(() =>
  refStore.departments.map((d) => ({
    value: d.externalId,
    title: locale.value === 'en' ? `${d.code} — ${d.nameEn}` : `${d.code} — ${d.nameTh}`,
  })),
)

const facultyOptions = computed(() =>
  facultyList.value.map((f) => ({
    value: f.externalId,
    title:
      locale.value === 'en'
        ? `${f.personnelCode} — ${f.firstNameEn} ${f.lastNameEn}`
        : `${f.personnelCode} — ${f.firstNameTh} ${f.lastNameTh}`,
  })),
)

async function loadInitialData() {
  loading.value = true
  errorMessage.value = ''
  try {
    await refStore.ensureLoaded()
    const [roleData, faculties] = await Promise.all([
      httpClient.getRoles().catch(() => []),
      httpClient.getFacultyMembers().catch(() => []),
    ])
    roles.value = Array.isArray(roleData) ? roleData : []
    facultyList.value = Array.isArray(faculties) ? faculties : []

    if (props.mode === 'edit' && props.externalId) {
      const users = await httpClient.getUsers({ includeInactive: true })
      const found = users.find((u) => u.externalId === props.externalId)
      if (!found) {
        errorMessage.value = t('common.noData')
        return
      }

      form.loginName = found.loginName
      form.email = found.email
      form.displayNameTh = found.displayNameTh
      form.displayNameEn = found.displayNameEn
      form.roleName = found.roleName
      form.departmentExternalId = found.departmentExternalId || null
      form.facultyMemberExternalId = found.facultyMemberExternalId || null
      form.isActive = Boolean(found.isActive)
      form.mustChangePassword = Boolean(found.mustChangePassword)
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
    if (props.mode === 'edit') {
      await httpClient.updateUser(props.externalId, {
        email: form.email.trim(),
        displayNameTh: form.displayNameTh.trim(),
        displayNameEn: form.displayNameEn.trim(),
        roleName: form.roleName,
        departmentExternalId: form.departmentExternalId || null,
        facultyMemberExternalId: form.facultyMemberExternalId || null,
        isActive: Boolean(form.isActive),
        newPassword: form.password.trim() || null,
        mustChangePassword: Boolean(form.mustChangePassword),
      })
    } else {
      await httpClient.createUser({
        loginName: form.loginName.trim(),
        email: form.email.trim(),
        displayNameTh: form.displayNameTh.trim(),
        displayNameEn: form.displayNameEn.trim(),
        password: form.password,
        roleName: form.roleName,
        departmentExternalId: form.departmentExternalId || null,
        facultyMemberExternalId: form.facultyMemberExternalId || null,
        mustChangePassword: Boolean(form.mustChangePassword),
      })
    }

    await router.push({ path: '/security/users/list', query: { saved: '1' } })
  } catch (err) {
    errorMessage.value = err.message || t('common.apiError')
  } finally {
    saving.value = false
  }
}

onMounted(loadInitialData)
</script>

<template>
  <div>
    <div class="cu-page-header mb-4">
      <div class="d-flex align-center ga-3">
        <v-btn icon="mdi-arrow-left" variant="outlined" to="/security/users/list" />
        <div>
          <h1 class="text-h5 font-weight-bold">
            {{ mode === 'edit' ? t('security.editUserTitle') : t('security.createUserTitle') }}
          </h1>
          <p class="text-body-2 cu-muted mb-0">{{ t('security.userFormSubtitle') }}</p>
        </div>
      </div>
    </div>

    <v-progress-linear v-if="loading || saving" indeterminate color="primary" class="mb-4" />

    <v-alert v-if="errorMessage" type="error" variant="tonal" class="mb-4">
      {{ errorMessage }}
    </v-alert>

    <v-card class="pa-6" max-width="900">
      <v-form ref="formRef" @submit.prevent="handleSubmit">
        <v-row>
          <v-col cols="12" md="6">
            <v-text-field
              v-model="form.loginName"
              :label="t('security.fields.loginName')"
              :rules="[requiredRule]"
              :disabled="mode === 'edit'"
              variant="outlined"
              density="comfortable"
              data-testid="user-login-name"
            />
          </v-col>
          <v-col cols="12" md="6">
            <v-text-field
              v-model="form.email"
              type="email"
              :label="t('security.fields.email')"
              :rules="[requiredRule]"
              variant="outlined"
              density="comfortable"
              data-testid="user-email"
            />
          </v-col>

          <v-col cols="12" md="6">
            <v-text-field
              v-model="form.displayNameTh"
              :label="t('security.fields.displayNameTh')"
              :rules="[requiredRule]"
              variant="outlined"
              density="comfortable"
            />
          </v-col>
          <v-col cols="12" md="6">
            <v-text-field
              v-model="form.displayNameEn"
              :label="t('security.fields.displayNameEn')"
              :rules="[requiredRule]"
              variant="outlined"
              density="comfortable"
            />
          </v-col>

          <v-col cols="12" md="6">
            <v-select
              v-model="form.roleName"
              :items="roleOptions"
              :label="t('security.fields.role')"
              :rules="[requiredRule]"
              variant="outlined"
              density="comfortable"
              data-testid="user-role"
            />
          </v-col>
          <v-col cols="12" md="6">
            <v-text-field
              v-model="form.password"
              :type="showPassword ? 'text' : 'password'"
              :label="mode === 'edit' ? t('security.fields.resetPasswordOptional') : t('auth.password')"
              :rules="[passwordRule]"
              :append-inner-icon="showPassword ? 'mdi-eye-off-outline' : 'mdi-eye-outline'"
              variant="outlined"
              density="comfortable"
              autocomplete="new-password"
              @click:append-inner="showPassword = !showPassword"
            />
          </v-col>

          <v-col cols="12" md="6">
            <v-select
              v-model="form.departmentExternalId"
              :items="departmentOptions"
              :label="t('security.fields.departmentScope')"
              :hint="t('security.fields.departmentScopeHint')"
              persistent-hint
              clearable
              variant="outlined"
              density="comfortable"
            />
          </v-col>
          <v-col cols="12" md="6">
            <v-select
              v-model="form.facultyMemberExternalId"
              :items="facultyOptions"
              :label="t('security.fields.facultyLink')"
              :hint="t('security.fields.facultyLinkHint')"
              persistent-hint
              clearable
              variant="outlined"
              density="comfortable"
            />
          </v-col>

          <v-col cols="12" md="6" class="pt-2">
            <v-switch
              v-model="form.mustChangePassword"
              :label="t('security.fields.mustChangePassword')"
              color="warning"
              hide-details
            />
          </v-col>
          <v-col v-if="mode === 'edit'" cols="12" md="6" class="pt-2">
            <v-switch
              v-model="form.isActive"
              :label="t('refData.fields.isActive')"
              color="success"
              hide-details
            />
          </v-col>
        </v-row>

        <div class="d-flex justify-end ga-3 mt-6">
          <v-btn variant="outlined" to="/security/users/list">{{ t('common.cancel') }}</v-btn>
          <v-btn
            type="submit"
            color="primary"
            :loading="saving"
            prepend-icon="mdi-content-save-outline"
            data-testid="user-save-btn"
          >
            {{ t('common.save') }}
          </v-btn>
        </div>
      </v-form>
    </v-card>
  </div>
</template>
