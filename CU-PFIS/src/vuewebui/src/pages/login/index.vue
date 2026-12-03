<script setup>
import { ref } from 'vue'
import { useI18n } from 'vue-i18n'
import { useRoute, useRouter } from 'vue-router'
import { useAuthStore } from '@/stores/auth'
import { useReferenceDataStore } from '@/stores/referenceData'
import chulaLogoWhite from '@/assets/images/chulalogo-w.png'

const { t, locale } = useI18n()
const route = useRoute()
const router = useRouter()
const authStore = useAuthStore()
const refStore = useReferenceDataStore()

const isDevMode = import.meta.env.DEV

const formRef = ref(null)
const loginNameOrEmail = ref('')
const password = ref('')
const showPassword = ref(false)
const submitting = ref(false)
const errorMessage = ref('')

const requiredRule = (v) => (v && String(v).trim() !== '' ? true : t('common.required'))

const DEMO_ACCOUNTS = [
  { labelKey: 'auth.demoAdmin', login: 'admin', pass: 'Admin@1234', color: 'primary' },
  { labelKey: 'auth.demoStaff', login: 'staff.pharmcare', pass: 'Staff@1234', color: 'secondary' },
  { labelKey: 'auth.demoFaculty', login: 'somchai.p', pass: 'Faculty@1234', color: 'info' },
]

function toggleLocale(nextLocale) {
  locale.value = nextLocale
  localStorage.setItem('cu-pfis-locale', nextLocale)
  document.documentElement.lang = nextLocale
}

function fillDemo(account) {
  loginNameOrEmail.value = account.login
  password.value = account.pass
  errorMessage.value = ''
}

async function handleLogin() {
  const { valid } = await formRef.value.validate()
  if (!valid) return

  submitting.value = true
  errorMessage.value = ''
  try {
    const session = await authStore.login(loginNameOrEmail.value.trim(), password.value)
    await refStore.ensureLoaded(true)

    const redirectTarget =
      typeof route.query.redirect === 'string' && route.query.redirect.startsWith('/')
        ? route.query.redirect
        : '/'

    if (!session.hasAcceptedPdpa) {
      await router.push({ path: '/pdpa-consent', query: { redirect: redirectTarget } })
    } else {
      await router.push(redirectTarget)
    }
  } catch (err) {
    errorMessage.value = err.message || t('auth.loginFailed')
  } finally {
    submitting.value = false
  }
}
</script>

<template>
  <div class="cu-login-shell">
    <!-- Top Language Switcher -->
    <div class="cu-login-topbar">
      <v-btn-toggle
        :model-value="locale"
        mandatory
        density="compact"
        color="primary"
        variant="outlined"
        class="bg-surface"
        @update:model-value="toggleLocale"
      >
        <v-btn value="th" size="small">TH</v-btn>
        <v-btn value="en" size="small">EN</v-btn>
      </v-btn-toggle>
    </div>

    <v-container class="fill-height d-flex align-center justify-center py-8">
      <v-card class="cu-login-card" elevation="6" rounded="xl">
        <v-row no-gutters>
          <!-- Brand Panel -->
          <v-col cols="12" md="5" class="cu-login-brand pa-8 d-flex flex-column justify-space-between">
            <div>
              <v-avatar size="60" rounded="lg" class="mb-5 pa-2 cu-login-logo">
                <img
                  :src="chulaLogoWhite"
                  alt="Chulalongkorn University"
                  style="width: 100%; height: 100%; object-fit: contain"
                />
              </v-avatar>
              <div class="text-overline text-white" style="opacity: 0.9; letter-spacing: 0.14em">
                CHULALONGKORN UNIVERSITY
              </div>
              <h1 class="text-h4 font-weight-bold text-white cu-heading-font mt-1">
                {{ t('app.acronym') }}
              </h1>
              <p class="text-body-2 text-white mt-3" style="opacity: 0.92; line-height: 1.6">
                {{ t('app.fullName') }}
              </p>
            </div>

            <div class="mt-8 pt-4" style="border-top: 1px solid rgba(255, 255, 255, 0.25)">
              <div class="d-flex align-center ga-2 text-caption text-white mb-2">
                <v-icon icon="mdi-shield-lock-outline" size="16" />
                <span>{{ t('auth.brandFeature1') }}</span>
              </div>
              <div class="d-flex align-center ga-2 text-caption text-white mb-2">
                <v-icon icon="mdi-account-group-outline" size="16" />
                <span>{{ t('auth.brandFeature2') }}</span>
              </div>
              <div class="d-flex align-center ga-2 text-caption text-white">
                <v-icon icon="mdi-translate" size="16" />
                <span>{{ t('auth.brandFeature3') }}</span>
              </div>
            </div>
          </v-col>

          <!-- Login Form Panel -->
          <v-col cols="12" md="7" class="pa-8 pa-md-10 bg-surface">
            <h2 class="text-h5 font-weight-bold cu-heading-font mb-1">
              {{ t('auth.loginTitle') }}
            </h2>
            <p class="text-body-2 cu-muted mb-6">
              {{ t('auth.loginSubtitle') }}
            </p>

            <v-alert
              v-if="errorMessage"
              type="error"
              variant="tonal"
              density="comfortable"
              class="mb-5"
              closable
              @click:close="errorMessage = ''"
            >
              {{ errorMessage }}
            </v-alert>

            <v-form ref="formRef" @submit.prevent="handleLogin">
              <v-text-field
                v-model="loginNameOrEmail"
                :label="t('auth.usernameOrEmail')"
                :placeholder="t('auth.usernamePlaceholder')"
                :rules="[requiredRule]"
                prepend-inner-icon="mdi-account-outline"
                variant="outlined"
                density="comfortable"
                autocomplete="username"
                class="mb-3"
                data-testid="login-username"
              />

              <v-text-field
                v-model="password"
                :type="showPassword ? 'text' : 'password'"
                :label="t('auth.password')"
                :rules="[requiredRule]"
                prepend-inner-icon="mdi-lock-outline"
                :append-inner-icon="showPassword ? 'mdi-eye-off-outline' : 'mdi-eye-outline'"
                variant="outlined"
                density="comfortable"
                autocomplete="current-password"
                class="mb-5"
                data-testid="login-password"
                @click:append-inner="showPassword = !showPassword"
              />

              <v-btn
                type="submit"
                color="primary"
                size="large"
                block
                :loading="submitting"
                prepend-icon="mdi-login"
                data-testid="login-submit"
              >
                {{ t('auth.signInButton') }}
              </v-btn>
            </v-form>

            <!-- Dev-Only Quick Fill Helper -->
            <div v-if="isDevMode" class="mt-6 pt-5" style="border-top: 1px dashed #e2e8f0">
              <div class="text-caption font-weight-bold cu-muted mb-2 d-flex align-center ga-1">
                <v-icon icon="mdi-flask-outline" size="14" />
                {{ t('auth.devQuickAccounts') }}
              </div>
              <div class="d-flex flex-wrap ga-2">
                <v-chip
                  v-for="acc in DEMO_ACCOUNTS"
                  :key="acc.login"
                  size="small"
                  :color="acc.color"
                  variant="tonal"
                  class="cursor-pointer"
                  @click="fillDemo(acc)"
                >
                  {{ t(acc.labelKey) }} ({{ acc.login }})
                </v-chip>
              </div>
            </div>
          </v-col>
        </v-row>
      </v-card>
    </v-container>
  </div>
</template>

<style scoped>
.cu-login-shell {
  min-height: 100vh;
  display: flex;
  align-items: center;
  justify-content: center;
  background: linear-gradient(135deg, #fdf2f6 0%, #f4f7fa 50%, #eef7f4 100%);
  position: relative;
}

.cu-login-topbar {
  position: absolute;
  top: 20px;
  right: 24px;
  z-index: 2;
}

.cu-login-card {
  width: 100%;
  max-width: 920px;
  overflow: hidden;
  border: 1px solid rgba(200, 75, 122, 0.14);
}

.cu-login-brand {
  background: linear-gradient(155deg, #c84b7a 0%, #9b2c59 55%, #266a5a 100%);
}

.cu-login-logo {
  background: rgba(255, 255, 255, 0.16);
  border: 1px solid rgba(255, 255, 255, 0.28);
}
</style>
