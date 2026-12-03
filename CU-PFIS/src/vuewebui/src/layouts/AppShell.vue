<script setup>
import { computed, ref, watch } from 'vue'
import { useI18n } from 'vue-i18n'
import { useRoute, useRouter } from 'vue-router'
import { useAbility } from '@casl/vue'
import { useAuthStore } from '@/stores/auth'
import { useReferenceDataStore } from '@/stores/referenceData'
import { useLocalizedField } from '@/composables/useLocalizedField'
import chulaLogoWhite from '@/assets/images/chulalogo-w.png'

const { t, locale } = useI18n()
const route = useRoute()
const router = useRouter()
const { can } = useAbility()
const authStore = useAuthStore()
const refStore = useReferenceDataStore()
const { pick } = useLocalizedField()

const drawer = ref(true)
const openGroups = ref([
  ...(route.path.startsWith('/trainings') ? ['trainings'] : []),
  ...(route.path.startsWith('/security') ? ['security'] : []),
])

const passwordDialog = ref(false)
const currentPassword = ref('')
const newPassword = ref('')
const confirmPassword = ref('')
const changingPassword = ref(false)
const passwordError = ref('')
const passwordSuccess = ref(false)

watch(
  () => route.path,
  (path) => {
    if (path.startsWith('/trainings') && !openGroups.value.includes('trainings')) {
      openGroups.value = [...openGroups.value, 'trainings']
    }
    if (path.startsWith('/security') && !openGroups.value.includes('security')) {
      openGroups.value = [...openGroups.value, 'security']
    }
  },
)

const canViewStudents = computed(() => can('view', 'students'))
const canManageReferenceData = computed(() => can('manage', 'reference-data'))
const canManageUsers = computed(() => can('users.manage', 'security'))
const canManageRoles = computed(() => can('roles.manage', 'security'))
const canAccessSecurity = computed(() => canManageUsers.value || canManageRoles.value)
const globalApiError = computed(() => authStore.apiError || refStore.error)

const userInitials = computed(() => {
  const name = authStore.currentUser.displayNameEn || authStore.currentUser.loginName || 'U'
  return name.slice(0, 2).toUpperCase()
})

function toggleLocale(nextLocale) {
  locale.value = nextLocale
  localStorage.setItem('cu-pfis-locale', nextLocale)
  document.documentElement.lang = nextLocale
}

function openPasswordDialog() {
  currentPassword.value = ''
  newPassword.value = ''
  confirmPassword.value = ''
  passwordError.value = ''
  passwordSuccess.value = false
  passwordDialog.value = true
}

async function handleChangePassword() {
  passwordError.value = ''
  if (!currentPassword.value || !newPassword.value) {
    passwordError.value = t('common.required')
    return
  }
  if (newPassword.value.length < 8) {
    passwordError.value = t('auth.passwordMinLength')
    return
  }
  if (newPassword.value !== confirmPassword.value) {
    passwordError.value = t('auth.passwordMismatch')
    return
  }

  changingPassword.value = true
  try {
    await authStore.changePassword(currentPassword.value, newPassword.value)
    passwordSuccess.value = true
    setTimeout(() => {
      passwordDialog.value = false
    }, 900)
  } catch (err) {
    passwordError.value = err.message || t('common.apiError')
  } finally {
    changingPassword.value = false
  }
}

async function handleLogout() {
  authStore.logout()
  await router.push('/login')
}

function handleResetPdpa() {
  authStore.resetPdpaLocalPreview()
  router.push('/pdpa-consent')
}

async function retryApiConnection() {
  await authStore.hydrateSession()
  await refStore.ensureLoaded(true)
}
</script>

<template>
  <v-navigation-drawer v-model="drawer" width="276" color="surface" border="e">
    <div class="pa-4 border-b">
      <div class="d-flex align-center ga-3">
        <v-avatar color="primary" size="42" rounded="lg" class="pa-1">
          <img
            :src="chulaLogoWhite"
            alt="Chulalongkorn University"
            style="width: 100%; height: 100%; object-fit: contain"
          />
        </v-avatar>
        <div class="overflow-hidden">
          <div class="text-subtitle-1 font-weight-bold text-primary line-height-tight cu-heading-font">
            {{ t('app.acronym') }}
          </div>
          <div class="text-caption cu-muted text-truncate">
            {{ t('app.faculty') }}
          </div>
        </div>
      </div>
      <v-chip size="x-small" color="secondary" variant="tonal" class="mt-3">
        <v-icon start icon="mdi-shield-check-outline" size="12" />
        {{ authStore.currentUser.role }}
      </v-chip>
    </div>

    <v-list v-model:opened="openGroups" density="comfortable" nav class="pa-3 cu-sidebar-nav">
      <v-list-item
        to="/"
        prepend-icon="mdi-view-dashboard-outline"
        :title="t('nav.overview')"
        color="primary"
        rounded="lg"
        data-testid="nav-overview"
      />

      <v-list-subheader class="mt-3 text-uppercase font-weight-bold">
        {{ t('nav.phase1Group') }}
      </v-list-subheader>

      <v-list-item
        to="/faculty-members/list"
        prepend-icon="mdi-account-tie-outline"
        :title="t('nav.faculty')"
        color="primary"
        rounded="lg"
        data-testid="nav-faculty"
      />

      <v-list-item
        v-if="canViewStudents"
        to="/students/list"
        prepend-icon="mdi-school-outline"
        :title="t('nav.students')"
        color="primary"
        rounded="lg"
        data-testid="nav-students"
      />

      <v-list-group value="trainings">
        <template #activator="{ props }">
          <v-list-item
            v-bind="props"
            prepend-icon="mdi-cash-multiple"
            :title="t('nav.training')"
            color="primary"
            rounded="lg"
            data-testid="nav-training"
          />
        </template>

        <v-list-item
          to="/trainings/list"
          prepend-icon="mdi-format-list-bulleted"
          :title="t('training.tabRequests')"
          color="primary"
          rounded="lg"
          data-testid="nav-training-requests"
        />
        <v-list-item
          to="/trainings/faculty-budgets"
          prepend-icon="mdi-wallet-outline"
          :title="t('training.tabFacultyBudgets')"
          color="primary"
          rounded="lg"
          data-testid="nav-training-budgets"
        />
        <v-list-item
          to="/trainings/events"
          prepend-icon="mdi-calendar-star-outline"
          :title="t('training.tabEvents')"
          color="primary"
          rounded="lg"
          data-testid="nav-training-events"
        />
      </v-list-group>

      <v-list-item
        v-if="canManageReferenceData"
        to="/reference-data/list"
        prepend-icon="mdi-database-cog-outline"
        :title="t('nav.referenceData')"
        color="primary"
        rounded="lg"
        data-testid="nav-reference-data"
      />

      <v-list-group v-if="canAccessSecurity" value="security">
        <template #activator="{ props }">
          <v-list-item
            v-bind="props"
            prepend-icon="mdi-shield-account-outline"
            :title="t('nav.security')"
            color="primary"
            rounded="lg"
            data-testid="nav-security"
          />
        </template>

        <v-list-item
          v-if="canManageUsers"
          to="/security/users/list"
          prepend-icon="mdi-account-multiple-outline"
          :title="t('nav.users')"
          color="primary"
          rounded="lg"
          data-testid="nav-security-users"
        />
        <v-list-item
          v-if="canManageRoles"
          to="/security/roles/list"
          prepend-icon="mdi-key-chain-variant"
          :title="t('nav.roles')"
          color="primary"
          rounded="lg"
          data-testid="nav-security-roles"
        />
      </v-list-group>

      <v-list-item
        to="/pdpa-consent"
        prepend-icon="mdi-shield-check-outline"
        :title="t('nav.pdpaConsent')"
        color="secondary"
        rounded="lg"
        data-testid="nav-pdpa-consent"
      />

      <v-list-subheader class="mt-4 text-uppercase font-weight-bold">
        {{ t('nav.upcomingGroup') }}
      </v-list-subheader>

      <v-list-item disabled prepend-icon="mdi-trophy-outline" :title="t('nav.achievements')" rounded="lg">
        <template #append><v-chip size="x-small" variant="tonal">P3</v-chip></template>
      </v-list-item>
      <v-list-item disabled prepend-icon="mdi-briefcase-check-outline" :title="t('nav.employment')" rounded="lg">
        <template #append><v-chip size="x-small" variant="tonal">P3</v-chip></template>
      </v-list-item>
      <v-list-item disabled prepend-icon="mdi-certificate-outline" :title="t('nav.license')" rounded="lg">
        <template #append><v-chip size="x-small" variant="tonal">P3</v-chip></template>
      </v-list-item>
      <v-list-item disabled prepend-icon="mdi-book-open-page-variant-outline" :title="t('nav.seniorProjects')" rounded="lg">
        <template #append><v-chip size="x-small" variant="tonal">P4</v-chip></template>
      </v-list-item>
      <v-list-item disabled prepend-icon="mdi-chart-box-outline" :title="t('nav.reports')" rounded="lg">
        <template #append><v-chip size="x-small" variant="tonal">P5</v-chip></template>
      </v-list-item>
    </v-list>

    <template #append>
      <div class="pa-3 border-t bg-surface-variant">
        <div class="d-flex align-center justify-space-between mb-2">
          <v-chip
            size="x-small"
            :color="authStore.hasAcceptedPdpa ? 'success' : 'warning'"
            variant="flat"
          >
            <v-icon
              start
              :icon="authStore.hasAcceptedPdpa ? 'mdi-check-circle' : 'mdi-alert-circle-outline'"
              size="12"
            />
            {{ authStore.hasAcceptedPdpa ? t('app.pdpaAccepted') : t('app.pdpaPending') }}
          </v-chip>
          <v-btn
            size="x-small"
            variant="text"
            color="primary"
            data-testid="reset-pdpa-btn"
            @click="handleResetPdpa"
          >
            {{ t('app.resetPdpa') }}
          </v-btn>
        </div>
        <div class="text-caption font-weight-medium text-truncate">
          {{ pick(authStore.currentUser.displayNameTh, authStore.currentUser.displayNameEn) }}
        </div>
        <div class="text-caption cu-muted text-truncate">
          {{ pick(authStore.currentUser.departmentNameTh, authStore.currentUser.departmentNameEn) }}
        </div>
      </div>
    </template>
  </v-navigation-drawer>

  <v-app-bar flat border="b" color="surface" height="64">
    <v-app-bar-nav-icon @click="drawer = !drawer" />

    <div class="d-none d-md-flex flex-column ml-2">
      <span class="text-subtitle-1 font-weight-bold cu-heading-font">{{ t('app.fullName') }}</span>
    </div>

    <v-spacer />

    <!-- TH / EN Bilingual Switcher (A15) -->
    <v-btn-toggle
      :model-value="locale"
      mandatory
      density="compact"
      color="primary"
      variant="outlined"
      class="mr-3"
      data-testid="locale-switcher"
      @update:model-value="toggleLocale"
    >
      <v-btn value="th" size="small" data-testid="locale-th">TH</v-btn>
      <v-btn value="en" size="small" data-testid="locale-en">EN</v-btn>
    </v-btn-toggle>

    <!-- Authenticated User Menu -->
    <v-menu location="bottom end">
      <template #activator="{ props }">
        <v-btn
          v-bind="props"
          variant="tonal"
          color="primary"
          class="mr-4 text-none"
          data-testid="user-menu-btn"
        >
          <v-avatar size="26" color="primary" class="mr-2">
            <span class="text-caption font-weight-bold text-white">{{ userInitials }}</span>
          </v-avatar>
          <span class="d-none d-sm-inline mr-1">
            {{ pick(authStore.currentUser.displayNameTh, authStore.currentUser.displayNameEn) }}
          </span>
          <v-icon icon="mdi-chevron-down" size="18" />
        </v-btn>
      </template>

      <v-list width="260" density="comfortable">
        <v-list-item>
          <v-list-item-title class="font-weight-bold">
            {{ pick(authStore.currentUser.displayNameTh, authStore.currentUser.displayNameEn) }}
          </v-list-item-title>
          <v-list-item-subtitle>
            {{ authStore.currentUser.loginName }} · {{ authStore.currentUser.role }}
          </v-list-item-subtitle>
        </v-list-item>
        <v-divider class="my-1" />
        <v-list-item
          prepend-icon="mdi-lock-reset"
          :title="t('auth.changePassword')"
          @click="openPasswordDialog"
        />
        <v-list-item
          prepend-icon="mdi-logout"
          :title="t('auth.signOut')"
          base-color="error"
          data-testid="logout-btn"
          @click="handleLogout"
        />
      </v-list>
    </v-menu>
  </v-app-bar>

  <v-main class="bg-background">
    <v-container fluid class="pa-4 pa-md-6">
      <v-alert
        v-if="globalApiError"
        type="error"
        variant="tonal"
        class="mb-4 no-print"
        icon="mdi-lan-disconnect"
      >
        <div class="d-flex flex-wrap align-center justify-space-between ga-2">
          <div>
            <div class="font-weight-bold">{{ t('common.apiError') }}</div>
            <div class="text-caption">{{ globalApiError }}</div>
          </div>
          <v-btn size="small" color="error" variant="outlined" @click="retryApiConnection">
            {{ t('common.retry') }}
          </v-btn>
        </div>
      </v-alert>

      <slot />
    </v-container>
  </v-main>

  <!-- Change Password Dialog -->
  <v-dialog v-model="passwordDialog" max-width="440">
    <v-card class="pa-6">
      <h3 class="text-h6 font-weight-bold mb-4">{{ t('auth.changePassword') }}</h3>
      <v-alert v-if="passwordError" type="error" variant="tonal" density="compact" class="mb-3">
        {{ passwordError }}
      </v-alert>
      <v-alert v-if="passwordSuccess" type="success" variant="tonal" density="compact" class="mb-3">
        {{ t('auth.passwordChangedSuccess') }}
      </v-alert>

      <v-text-field
        v-model="currentPassword"
        type="password"
        :label="t('auth.currentPassword')"
        variant="outlined"
        density="comfortable"
        class="mb-3"
      />
      <v-text-field
        v-model="newPassword"
        type="password"
        :label="t('auth.newPassword')"
        variant="outlined"
        density="comfortable"
        class="mb-3"
      />
      <v-text-field
        v-model="confirmPassword"
        type="password"
        :label="t('auth.confirmNewPassword')"
        variant="outlined"
        density="comfortable"
        class="mb-4"
      />

      <div class="d-flex justify-end ga-2">
        <v-btn variant="outlined" @click="passwordDialog = false">{{ t('common.cancel') }}</v-btn>
        <v-btn color="primary" :loading="changingPassword" @click="handleChangePassword">
          {{ t('common.save') }}
        </v-btn>
      </div>
    </v-card>
  </v-dialog>
</template>
