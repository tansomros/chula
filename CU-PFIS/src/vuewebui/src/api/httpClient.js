const API_BASE_URL = import.meta.env.VITE_API_BASE_URL || '/api'

let headerProvider = () => ({})
let unauthorizedHandler = null

export function setAuthHeaderProvider(provider) {
  headerProvider = provider
}

export function setUnauthorizedHandler(handler) {
  unauthorizedHandler = handler
}

function buildQuery(params = {}) {
  const searchParams = new URLSearchParams()
  for (const [key, value] of Object.entries(params)) {
    if (value !== null && value !== undefined && value !== '') {
      searchParams.set(key, String(value))
    }
  }
  const query = searchParams.toString()
  return query ? `?${query}` : ''
}

async function request(path, options = {}) {
  const authHeaders = headerProvider() || {}
  const response = await fetch(`${API_BASE_URL}${path}`, {
    ...options,
    headers: {
      'Content-Type': 'application/json',
      ...authHeaders,
      ...(options.headers || {}),
    },
  })

  if (!response.ok) {
    if (response.status === 401 && unauthorizedHandler && !path.startsWith('/auth/login')) {
      unauthorizedHandler()
    }
    let errorMessage = `HTTP ${response.status}`
    try {
      const data = await response.json()
      errorMessage = data.detail || data.title || JSON.stringify(data.errors || data)
    } catch {
      const text = await response.text()
      if (text) errorMessage = text
    }
    const err = new Error(errorMessage)
    err.status = response.status
    throw err
  }

  if (response.status === 204) {
    return null
  }

  return response.json()
}

// Standardized lower-kebab-case HTTP client aligned with CU-PFIS ASP.NET Core routes
export const httpClient = {
  // Security — Authentication & Access Control
  login: (loginNameOrEmail, password, policyVersion = '2026.1') =>
    request('/auth/login', {
      method: 'POST',
      body: JSON.stringify({ loginNameOrEmail, password, policyVersion }),
    }),
  getCurrentUser: (policyVersion = '2026.1') =>
    request(`/auth/me${buildQuery({ policyVersion })}`),
  changePassword: (currentPassword, newPassword) =>
    request('/auth/change-password', {
      method: 'POST',
      body: JSON.stringify({ currentPassword, newPassword }),
    }),
  getUsers: (filters = {}) =>
    request(`/users${buildQuery(filters)}`),
  createUser: (payload) =>
    request('/users', {
      method: 'POST',
      body: JSON.stringify(payload),
    }),
  updateUser: (externalId, payload) =>
    request(`/users/${externalId}`, {
      method: 'PUT',
      body: JSON.stringify(payload),
    }),
  deleteUser: (externalId) =>
    request(`/users/${externalId}`, {
      method: 'DELETE',
    }),
  getRoles: () => request('/roles'),
  getPermissions: () => request('/roles/permissions'),
  updateRolePermissions: (roleName, permissionCodes) =>
    request(`/roles/${encodeURIComponent(roleName)}/permissions`, {
      method: 'PUT',
      body: JSON.stringify({ permissionCodes }),
    }),

  // Security — PDPA Consent (A18)
  getMyPdpaConsent: (policyVersion = '2026.1') =>
    request(`/pdpa-consents/me${buildQuery({ policyVersion })}`),
  recordPdpaConsent: (policyVersion = '2026.1') =>
    request('/pdpa-consents', {
      method: 'POST',
      body: JSON.stringify({ policyVersion }),
    }),

  // Reference Data (Master — CRUD + Best-Effort Sync to CU-PPEP)
  getPrefixes: (activeOnly = true) =>
    request(`/prefixes${buildQuery({ activeOnly })}`),
  createPrefix: (payload) =>
    request('/prefixes', {
      method: 'POST',
      body: JSON.stringify(payload),
    }),
  updatePrefix: (externalId, payload) =>
    request(`/prefixes/${externalId}`, {
      method: 'PUT',
      body: JSON.stringify(payload),
    }),
  deletePrefix: (externalId) =>
    request(`/prefixes/${externalId}`, {
      method: 'DELETE',
    }),

  getAdministrativePositions: (activeOnly = true) =>
    request(`/administrative-positions${buildQuery({ activeOnly })}`),
  createAdministrativePosition: (payload) =>
    request('/administrative-positions', {
      method: 'POST',
      body: JSON.stringify(payload),
    }),
  updateAdministrativePosition: (externalId, payload) =>
    request(`/administrative-positions/${externalId}`, {
      method: 'PUT',
      body: JSON.stringify(payload),
    }),
  deleteAdministrativePosition: (externalId) =>
    request(`/administrative-positions/${externalId}`, {
      method: 'DELETE',
    }),

  getAcademicYears: (activeOnly = true) =>
    request(`/academic-years${buildQuery({ activeOnly })}`),
  createAcademicYear: (payload) =>
    request('/academic-years', {
      method: 'POST',
      body: JSON.stringify(payload),
    }),
  updateAcademicYear: (externalId, payload) =>
    request(`/academic-years/${externalId}`, {
      method: 'PUT',
      body: JSON.stringify(payload),
    }),
  deleteAcademicYear: (externalId) =>
    request(`/academic-years/${externalId}`, {
      method: 'DELETE',
    }),

  getDepartments: (activeOnly = true) =>
    request(`/departments${buildQuery({ activeOnly })}`),
  createDepartment: (payload) =>
    request('/departments', {
      method: 'POST',
      body: JSON.stringify(payload),
    }),
  updateDepartment: (externalId, payload) =>
    request(`/departments/${externalId}`, {
      method: 'PUT',
      body: JSON.stringify(payload),
    }),
  deleteDepartment: (externalId) =>
    request(`/departments/${externalId}`, {
      method: 'DELETE',
    }),

  getMajors: (activeOnly = true) =>
    request(`/majors${buildQuery({ activeOnly })}`),
  createMajor: (payload) =>
    request('/majors', {
      method: 'POST',
      body: JSON.stringify(payload),
    }),
  updateMajor: (externalId, payload) =>
    request(`/majors/${externalId}`, {
      method: 'PUT',
      body: JSON.stringify(payload),
    }),
  deleteMajor: (externalId) =>
    request(`/majors/${externalId}`, {
      method: 'DELETE',
    }),

  getAcademicPositions: (activeOnly = true) =>
    request(`/academic-positions${buildQuery({ activeOnly })}`),
  createAcademicPosition: (payload) =>
    request('/academic-positions', {
      method: 'POST',
      body: JSON.stringify(payload),
    }),
  updateAcademicPosition: (externalId, payload) =>
    request(`/academic-positions/${externalId}`, {
      method: 'PUT',
      body: JSON.stringify(payload),
    }),
  deleteAcademicPosition: (externalId) =>
    request(`/academic-positions/${externalId}`, {
      method: 'DELETE',
    }),

  getAdmissionRounds: (activeOnly = true) =>
    request(`/admission-rounds${buildQuery({ activeOnly })}`),
  createAdmissionRound: (payload) =>
    request('/admission-rounds', {
      method: 'POST',
      body: JSON.stringify(payload),
    }),
  updateAdmissionRound: (externalId, payload) =>
    request(`/admission-rounds/${externalId}`, {
      method: 'PUT',
      body: JSON.stringify(payload),
    }),
  deleteAdmissionRound: (externalId) =>
    request(`/admission-rounds/${externalId}`, {
      method: 'DELETE',
    }),

  syncReferenceDataToCuppep: (scope = 'All') =>
    request('/integrations/cuppep/sync-reference-data', {
      method: 'POST',
      body: JSON.stringify({ scope }),
    }),

  // Faculty (Phase 1)
  getFacultyMembers: (filters = {}) =>
    request(`/faculty-members${buildQuery(filters)}`),
  getFacultyMember: (externalId) =>
    request(`/faculty-members/${externalId}`),
  createFacultyMember: (payload) =>
    request('/faculty-members', {
      method: 'POST',
      body: JSON.stringify(payload),
    }),
  updateFacultyMember: (externalId, payload) =>
    request(`/faculty-members/${externalId}`, {
      method: 'PUT',
      body: JSON.stringify(payload),
    }),
  importScopusPublications: (externalId, publications, sourceSystem = 'ScopusCsv') =>
    request(`/faculty-members/${externalId}/import-scopus`, {
      method: 'POST',
      body: JSON.stringify({
        facultyMemberExternalId: externalId,
        publications,
        sourceSystem,
      }),
    }),

  // Students (Phase 1)
  getStudents: (filters = {}) =>
    request(`/students${buildQuery(filters)}`),
  getStudent: (externalId) =>
    request(`/students/${externalId}`),
  createStudent: (payload) =>
    request('/students', {
      method: 'POST',
      body: JSON.stringify(payload),
    }),
  updateStudent: (externalId, payload) =>
    request(`/students/${externalId}`, {
      method: 'PUT',
      body: JSON.stringify(payload),
    }),

  // CU-PPEP Integration & Non-Destructive Sync (D11 / P01)
  getCuppepHealth: () =>
    request('/integrations/cuppep/health'),
  syncCuppepStudents: (payload = {}) =>
    request('/integrations/cuppep/sync-students', {
      method: 'POST',
      body: JSON.stringify(payload),
    }),
  getImportBatches: (take = 20) =>
    request(`/integrations/cuppep/batches${buildQuery({ take })}`),
  getDataConflicts: (status = 'Pending') =>
    request(`/integrations/cuppep/conflicts${buildQuery({ status })}`),
  resolveDataConflict: (externalId, action, note = null) =>
    request(`/integrations/cuppep/conflicts/${externalId}/resolve`, {
      method: 'POST',
      body: JSON.stringify({ action, note }),
    }),

  // Training & Fiscal-Year Budget Ledger (Phase 2 — A04, A05, A06)
  getTrainingBudgetPolicies: () =>
    request('/training-budget-policies'),
  upsertTrainingBudgetPolicy: (fiscalYearBe, payload) =>
    request(`/training-budget-policies/${fiscalYearBe}`, {
      method: 'PUT',
      body: JSON.stringify(payload),
    }),
  upsertFacultyBudgetAllocation: (fiscalYearBe, facultyMemberExternalId, payload) =>
    request(`/training-budget-policies/${fiscalYearBe}/allocations/${facultyMemberExternalId}`, {
      method: 'PUT',
      body: JSON.stringify(payload),
    }),
  deleteFacultyBudgetAllocation: (fiscalYearBe, facultyMemberExternalId) =>
    request(`/training-budget-policies/${fiscalYearBe}/allocations/${facultyMemberExternalId}`, {
      method: 'DELETE',
    }),
  getTrainingRequests: (filters = {}) =>
    request(`/training-requests${buildQuery(filters)}`),
  getTrainingRequest: (externalId) =>
    request(`/training-requests/${externalId}`),
  getFacultyBudgetSummaries: (fiscalYearBe = null) =>
    request(`/training-requests/faculty-budgets${buildQuery({ fiscalYearBe })}`),
  getTrainingEventSummaries: (fiscalYearBe = null) =>
    request(`/training-requests/event-summaries${buildQuery({ fiscalYearBe })}`),
  createTrainingRequest: (payload) =>
    request('/training-requests', {
      method: 'POST',
      body: JSON.stringify(payload),
    }),
  updateTrainingRequest: (externalId, payload) =>
    request(`/training-requests/${externalId}`, {
      method: 'PUT',
      body: JSON.stringify(payload),
    }),
  submitTrainingRequest: (externalId, note = null) =>
    request(`/training-requests/${externalId}/submit`, {
      method: 'POST',
      body: JSON.stringify({ note }),
    }),
  verifyTrainingRequest: (externalId, note = null) =>
    request(`/training-requests/${externalId}/verify`, {
      method: 'POST',
      body: JSON.stringify({ note }),
    }),
  requestTrainingRevision: (externalId, reason) =>
    request(`/training-requests/${externalId}/request-revision`, {
      method: 'POST',
      body: JSON.stringify({ reason }),
    }),
  approveTrainingRequest: (externalId, approvedAmount = null, note = null) =>
    request(`/training-requests/${externalId}/approve`, {
      method: 'POST',
      body: JSON.stringify({ approvedAmount, note }),
    }),
  cancelTrainingRequest: (externalId, note = null) =>
    request(`/training-requests/${externalId}/cancel`, {
      method: 'POST',
      body: JSON.stringify({ note }),
    }),
  importHistoricalTrainings: (items, deductFromBudgetLedger = true, sourceSystem = 'HistoricalCsv') =>
    request('/training-requests/import-historical', {
      method: 'POST',
      body: JSON.stringify({ items, deductFromBudgetLedger, sourceSystem }),
    }),
}
