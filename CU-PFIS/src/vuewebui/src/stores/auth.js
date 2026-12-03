import { defineStore } from 'pinia'
import { computed, ref } from 'vue'
import { httpClient, setAuthHeaderProvider, setUnauthorizedHandler } from '@/api/httpClient'
import { updateAbilityForPermissions } from '@/plugins/casl'

const TOKEN_STORAGE_KEY = 'cu-pfis-access-token'
const USER_STORAGE_KEY = 'cu-pfis-auth-user'

export const PDPA_POLICY_VERSION = '2026.1'

function loadStoredUser() {
  try {
    const raw = localStorage.getItem(USER_STORAGE_KEY)
    return raw ? JSON.parse(raw) : null
  } catch {
    return null
  }
}

export const useAuthStore = defineStore('auth', () => {
  const accessToken = ref(localStorage.getItem(TOKEN_STORAGE_KEY) || '')
  const user = ref(loadStoredUser())
  const initialized = ref(false)
  const pdpaStatus = ref({ hasAccepted: false, policyVersion: PDPA_POLICY_VERSION, acceptedAt: null })
  const pdpaLoaded = ref(false)
  const apiError = ref(null)

  const isAuthenticated = computed(() => Boolean(accessToken.value && user.value))

  const currentUser = computed(() => {
    const u = user.value
    if (!u) {
      return {
        externalId: null,
        loginName: '',
        email: '',
        displayNameTh: '',
        displayNameEn: '',
        role: '',
        departmentCode: null,
        departmentNameTh: '',
        departmentNameEn: '',
        facultyPersonnelCode: null,
        permissions: [],
      }
    }

    return {
      ...u,
      role: u.roleName,
      departmentNameTh: u.departmentNameTh || 'สำนักงานคณะ (ทุกภาควิชา)',
      departmentNameEn: u.departmentNameEn || 'Faculty Office (All Departments)',
      permissions: u.permissions || [],
    }
  })

  const personaKey = computed(() => user.value?.loginName || 'anonymous')
  const hasAcceptedPdpa = computed(() => Boolean(pdpaStatus.value?.hasAccepted))
  const pdpaRecord = computed(() => (hasAcceptedPdpa.value ? pdpaStatus.value : null))
  const resolvedDepartmentExternalId = computed(() => user.value?.departmentExternalId || null)
  const resolvedFacultyExternalId = computed(() => user.value?.facultyMemberExternalId || null)

  const isAdmin = computed(() => user.value?.roleName === 'Admin')
  const isStaff = computed(() => user.value?.roleName === 'Staff')
  const isFaculty = computed(() => user.value?.roleName === 'Faculty')

  setAuthHeaderProvider(() => {
    if (!accessToken.value) return {}
    return { Authorization: `Bearer ${accessToken.value}` }
  })

  function syncAbility() {
    updateAbilityForPermissions(user.value?.permissions || [])
  }

  function clearSession() {
    accessToken.value = ''
    user.value = null
    pdpaStatus.value = { hasAccepted: false, policyVersion: PDPA_POLICY_VERSION, acceptedAt: null }
    pdpaLoaded.value = false
    apiError.value = null
    localStorage.removeItem(TOKEN_STORAGE_KEY)
    localStorage.removeItem(USER_STORAGE_KEY)
    syncAbility()
  }

  setUnauthorizedHandler(() => {
    clearSession()
  })

  async function login(loginNameOrEmail, password) {
    apiError.value = null
    const session = await httpClient.login(loginNameOrEmail, password, PDPA_POLICY_VERSION)
    accessToken.value = session.accessToken
    user.value = session.user
    localStorage.setItem(TOKEN_STORAGE_KEY, session.accessToken)
    localStorage.setItem(USER_STORAGE_KEY, JSON.stringify(session.user))
    pdpaStatus.value = {
      hasAccepted: Boolean(session.hasAcceptedPdpa),
      policyVersion: PDPA_POLICY_VERSION,
      acceptedAt: session.pdpaAcceptedAt || null,
    }
    pdpaLoaded.value = true
    initialized.value = true
    syncAbility()
    return session
  }

  async function hydrateSession() {
    if (!accessToken.value) {
      clearSession()
      initialized.value = true
      return false
    }

    try {
      apiError.value = null
      const session = await httpClient.getCurrentUser(PDPA_POLICY_VERSION)
      user.value = session.user
      localStorage.setItem(USER_STORAGE_KEY, JSON.stringify(session.user))
      pdpaStatus.value = {
        hasAccepted: Boolean(session.hasAcceptedPdpa),
        policyVersion: PDPA_POLICY_VERSION,
        acceptedAt: session.pdpaAcceptedAt || null,
      }
      pdpaLoaded.value = true
      initialized.value = true
      syncAbility()
      return true
    } catch (err) {
      if (err.status === 401 || err.status === 403) {
        clearSession()
      } else {
        apiError.value = err.message
      }
      initialized.value = true
      return false
    }
  }

  async function fetchPdpaStatus() {
    if (!accessToken.value) {
      pdpaStatus.value = { hasAccepted: false, policyVersion: PDPA_POLICY_VERSION, acceptedAt: null }
      pdpaLoaded.value = true
      return
    }
    try {
      apiError.value = null
      const status = await httpClient.getMyPdpaConsent(PDPA_POLICY_VERSION)
      pdpaStatus.value = status
    } catch (err) {
      apiError.value = err.message
    } finally {
      pdpaLoaded.value = true
    }
  }

  async function acceptPdpa() {
    apiError.value = null
    const status = await httpClient.recordPdpaConsent(PDPA_POLICY_VERSION)
    pdpaStatus.value = status
    pdpaLoaded.value = true
    return status
  }

  async function changePassword(currentPassword, newPassword) {
    await httpClient.changePassword(currentPassword, newPassword)
    if (user.value) {
      user.value = { ...user.value, mustChangePassword: false }
      localStorage.setItem(USER_STORAGE_KEY, JSON.stringify(user.value))
    }
  }

  function logout() {
    clearSession()
    initialized.value = true
  }

  function resetPdpaLocalPreview() {
    pdpaStatus.value = { hasAccepted: false, policyVersion: PDPA_POLICY_VERSION, acceptedAt: null }
  }

  return {
    accessToken,
    user,
    initialized,
    isAuthenticated,
    personaKey,
    currentUser,
    pdpaRecord,
    pdpaLoaded,
    hasAcceptedPdpa,
    resolvedDepartmentExternalId,
    resolvedFacultyExternalId,
    apiError,
    isAdmin,
    isStaff,
    isFaculty,
    syncAbility,
    login,
    hydrateSession,
    fetchPdpaStatus,
    acceptPdpa,
    changePassword,
    logout,
    resetPdpaLocalPreview,
  }
})
