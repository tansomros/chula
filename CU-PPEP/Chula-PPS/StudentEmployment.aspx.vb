Imports System.Collections.Generic
Imports System.Data
Imports System.Globalization
Imports System.Web
Imports Newtonsoft.Json

Public Class StudentEmployment
    Inherits System.Web.UI.Page

    Private ReadOnly ctlEmp As New StudentEmploymentController()
    Private ReadOnly ctlStd As New StudentController()
    Private ReadOnly ctlBase As New ApplicationBaseClass()
    Private ReadOnly ctlUser As New UserController()

    Protected Sub Page_Load(ByVal sender As Object, ByVal e As System.EventArgs) Handles Me.Load
        If GetCookieValue("Username") = "" Then
            Response.Redirect("Default.aspx?logout=YES")
            Exit Sub
        End If

        If Not IsPostBack Then
            Dim targetStdCode As String = ResolveTargetStudentCode()
            If targetStdCode = "" AndAlso IsAdminOrStaff() Then
                ShowAdminListMode()
            ElseIf targetStdCode = "" Then
                Response.Redirect("Home.aspx")
                Exit Sub
            Else
                ShowStudentMode(targetStdCode)
                If Request.QueryString("saved") = "1" Then
                    ScriptManager.RegisterStartupScript(
                        Me.Page,
                        Me.GetType(),
                        "SavedAlert",
                        "openModalSuccess(this,'Success','บันทึกข้อมูลการได้งานทำเรียบร้อยแล้ว');",
                        True)
                End If
            End If
        End If
    End Sub

    Private Sub ShowAdminListMode()
        pnStudentMode.Visible = False
        pnAdminListMode.Visible = True
        lnkBackToList.Visible = False
        lnkStudentBio.Visible = False

        Dim dt As DataTable = ctlEmp.Employment_GetSearch()
        lblListCount.Text = dt.Rows.Count.ToString("N0")
        If dt.Rows.Count > 0 Then
            pnListTableWrap.Visible = True
            rptEmployment.DataSource = dt
            rptEmployment.DataBind()
            pnListEmpty.Visible = False
        Else
            rptEmployment.DataSource = Nothing
            rptEmployment.DataBind()
            pnListTableWrap.Visible = False
            pnListEmpty.Visible = True
        End If
    End Sub

    Private Sub ShowStudentMode(ByVal studentCode As String)
        pnStudentMode.Visible = True
        pnAdminListMode.Visible = False
        hdStudentCode.Value = studentCode

        Dim canEdit As Boolean = CanCurrentUserEdit(studentCode)
        lnkBackToList.Visible = (IsAdminOrStaff() AndAlso Not IsStudentRole())
        lnkStudentBio.Visible = True
        If IsStudentRole() Then
            lnkStudentBio.NavigateUrl = "Student_Bio.aspx?ActionType=mnuStudentBio"
        Else
            lnkStudentBio.NavigateUrl = "Student_Bio.aspx?stdcode=" & HttpUtility.UrlEncode(studentCode)
        End If

        BindGraduationYearDropdown()
        BindProvinceDropdown()
        LoadStudentAndEmploymentData(studentCode)
        ApplyEditMode(canEdit)
    End Sub

    Private Sub BindGraduationYearDropdown()
        ddlGraduationYear.Items.Clear()
        Dim currentYearBe As Integer = GetCurrentAcademicYearBe()
        For y As Integer = currentYearBe + 1 To currentYearBe - 12 Step -1
            ddlGraduationYear.Items.Add(New ListItem(y.ToString(), y.ToString()))
        Next
        SelectDropdownValue(ddlGraduationYear, currentYearBe.ToString())
    End Sub

    Private Sub BindProvinceDropdown()
        ddlWorkplaceProvince.Items.Clear()
        ddlWorkplaceProvince.Items.Add(New ListItem("-- เลือกจังหวัด --", ""))
        Try
            Dim dtProv As DataTable = ctlBase.Province_GetActive()
            If dtProv IsNot Nothing Then
                For Each r As DataRow In dtProv.Rows
                    Dim pName As String = String.Concat(r("ProvinceName")).Trim()
                    If pName <> "" AndAlso ddlWorkplaceProvince.Items.FindByValue(pName) Is Nothing Then
                        ddlWorkplaceProvince.Items.Add(New ListItem(pName, pName))
                    End If
                Next
            End If
        Catch
            ' Ignore if province lookup fails
        End Try
    End Sub

    Private Sub LoadStudentAndEmploymentData(ByVal studentCode As String)
        Dim dtStd As DataTable = ctlStd.Student_GetByCode(studentCode)
        If dtStd IsNot Nothing AndAlso dtStd.Rows.Count > 0 Then
            Dim stRow As DataRow = dtStd.Rows(0)
            lblStudentCode.Text = String.Concat(stRow("Student_Code")).Trim()
            lblStudentName.Text = (String.Concat(stRow("Prefix")) & String.Concat(stRow("FirstName")) & " " & String.Concat(stRow("LastName"))).Trim()
            Dim majorVal As String = String.Concat(stRow("MajorName")).Trim()
            lblMajorName.Text = If(majorVal <> "", majorVal, "-")
            Dim lv As Integer = DBNull2Zero(stRow("LevelClass"))
            lblStudyYear.Text = If(lv > 0, "ชั้นปีที่ " & lv.ToString(), String.Concat(stRow("StatusName")).Trim())
            If lblStudyYear.Text = "" Then lblStudyYear.Text = "-"
        Else
            lblStudentCode.Text = studentCode
            lblStudentName.Text = GetCookieValue("NameOfUser")
            lblMajorName.Text = "-"
            lblStudyYear.Text = "-"
        End If

        Dim dtEmp As DataTable = ctlEmp.Employment_GetByStudentCode(studentCode)
        If dtEmp IsNot Nothing AndAlso dtEmp.Rows.Count > 0 Then
            Dim row As DataRow = dtEmp.Rows(0)
            Dim gradYear As Integer = DBNull2Zero(row("GraduationYearBe"))
            If gradYear > 0 Then
                EnsureDropdownHasItem(ddlGraduationYear, gradYear.ToString())
                SelectDropdownValue(ddlGraduationYear, gradYear.ToString())
            End If

            Dim statusVal As String = String.Concat(row("EmploymentStatus")).Trim()
            If statusVal <> "" Then
                EnsureDropdownHasItem(ddlEmploymentStatus, statusVal)
                SelectDropdownValue(ddlEmploymentStatus, statusVal)
            End If

            txtJobTitle.Text = String.Concat(row("JobTitle")).Trim()
            txtJobTitleEn.Text = String.Concat(row("JobTitleEn")).Trim()
            txtWorkplaceName.Text = String.Concat(row("WorkplaceName")).Trim()
            txtWorkplaceNameEn.Text = String.Concat(row("WorkplaceNameEn")).Trim()

            Dim wpType As String = String.Concat(row("WorkplaceType")).Trim()
            If wpType <> "" Then
                EnsureDropdownHasItem(ddlWorkplaceType, wpType)
                SelectDropdownValue(ddlWorkplaceType, wpType)
            Else
                ddlWorkplaceType.SelectedIndex = 0
            End If

            Dim wpProv As String = String.Concat(row("WorkplaceProvince")).Trim()
            If wpProv <> "" Then
                EnsureDropdownHasItem(ddlWorkplaceProvince, wpProv)
                SelectDropdownValue(ddlWorkplaceProvince, wpProv)
            Else
                ddlWorkplaceProvince.SelectedIndex = 0
            End If

            If Not IsDBNull(row("StartDate")) Then
                Dim dtStart As Date = Convert.ToDateTime(row("StartDate"))
                Dim yrBe As Integer = If(dtStart.Year < 2400, dtStart.Year + 543, dtStart.Year)
                txtStartDate.Text = dtStart.ToString("dd/MM/", CultureInfo.InvariantCulture) & yrBe.ToString()
            Else
                txtStartDate.Text = ""
            End If

            Dim salVal As String = String.Concat(row("SalaryRange")).Trim()
            If salVal <> "" Then
                EnsureDropdownHasItem(ddlSalaryRange, salVal)
                SelectDropdownValue(ddlSalaryRange, salVal)
            Else
                ddlSalaryRange.SelectedIndex = 0
            End If

            If Not IsDBNull(row("WorkMatchMajor")) Then
                rblWorkMatchMajor.SelectedValue = If(Convert.ToBoolean(row("WorkMatchMajor")), "1", "0")
            Else
                rblWorkMatchMajor.SelectedValue = "1"
            End If

            txtFurtherStudyDetail.Text = String.Concat(row("FurtherStudyDetail")).Trim()
            txtUnemployedReason.Text = String.Concat(row("UnemployedReason")).Trim()
            txtSupervisorName.Text = String.Concat(row("SupervisorName")).Trim()
            txtSupervisorEmail.Text = String.Concat(row("SupervisorEmail")).Trim()
            txtSupervisorPhone.Text = String.Concat(row("SupervisorPhone")).Trim()
            txtRemark.Text = String.Concat(row("Remark")).Trim()
            chkSelfConfirm.Checked = If(IsDBNull(row("IsSelfConfirmed")), True, Convert.ToBoolean(row("IsSelfConfirmed")))

            spStatusPill.Attributes("class") = "bio-pill bio-pill-green"
            lblStatusBadge.Text = "บันทึกข้อมูลแล้ว (" & statusVal & ")"
            If Not IsDBNull(row("UpdatedAt")) Then
                Dim utcDt As DateTime = DateTime.SpecifyKind(Convert.ToDateTime(row("UpdatedAt")), DateTimeKind.Utc)
                Dim thDt As DateTime = utcDt.AddHours(7)
                lblLastUpdated.Text = "อัปเดตล่าสุด: " & thDt.ToString("dd/MM/", CultureInfo.InvariantCulture) & (thDt.Year + 543).ToString() & " " & thDt.ToString("HH:mm", CultureInfo.InvariantCulture) & " น."
            Else
                lblLastUpdated.Text = ""
            End If
        Else
            ddlEmploymentStatus.SelectedIndex = 0
            txtJobTitle.Text = ""
            txtJobTitleEn.Text = ""
            txtWorkplaceName.Text = ""
            txtWorkplaceNameEn.Text = ""
            ddlWorkplaceType.SelectedIndex = 0
            ddlWorkplaceProvince.SelectedIndex = 0
            txtStartDate.Text = ""
            ddlSalaryRange.SelectedIndex = 0
            rblWorkMatchMajor.SelectedValue = "1"
            txtFurtherStudyDetail.Text = ""
            txtUnemployedReason.Text = ""
            txtSupervisorName.Text = ""
            txtSupervisorEmail.Text = ""
            txtSupervisorPhone.Text = ""
            txtRemark.Text = ""
            chkSelfConfirm.Checked = True

            spStatusPill.Attributes("class") = "bio-pill bio-pill-amber"
            lblStatusBadge.Text = "ยังไม่ได้บันทึกข้อมูลการได้งานทำ"
            lblLastUpdated.Text = ""
        End If
    End Sub

    Private Sub ApplyEditMode(ByVal canEdit As Boolean)
        ddlGraduationYear.Enabled = canEdit
        ddlEmploymentStatus.Enabled = canEdit
        txtJobTitle.ReadOnly = Not canEdit
        txtJobTitleEn.ReadOnly = Not canEdit
        txtWorkplaceName.ReadOnly = Not canEdit
        txtWorkplaceNameEn.ReadOnly = Not canEdit
        ddlWorkplaceType.Enabled = canEdit
        ddlWorkplaceProvince.Enabled = canEdit
        txtStartDate.ReadOnly = Not canEdit
        ddlSalaryRange.Enabled = canEdit
        rblWorkMatchMajor.Enabled = canEdit
        txtFurtherStudyDetail.ReadOnly = Not canEdit
        txtUnemployedReason.ReadOnly = Not canEdit
        txtSupervisorName.ReadOnly = Not canEdit
        txtSupervisorEmail.ReadOnly = Not canEdit
        txtSupervisorPhone.ReadOnly = Not canEdit
        txtRemark.ReadOnly = Not canEdit
        chkSelfConfirm.Enabled = canEdit
        pnFormActions.Visible = canEdit
    End Sub

    Protected Sub cmdSave_Click(ByVal sender As Object, ByVal e As EventArgs) Handles cmdSave.Click
        pnAlert.Visible = False
        Dim studentCode As String = hdStudentCode.Value.Trim()
        If studentCode = "" OrElse Not CanCurrentUserEdit(studentCode) Then
            ShowError("ท่านไม่มีสิทธิ์แก้ไขข้อมูลการได้งานทำรายการนี้")
            Exit Sub
        End If

        Dim gradYear As Integer = StrNull2Zero(ddlGraduationYear.SelectedValue)
        Dim statusVal As String = ddlEmploymentStatus.SelectedValue.Trim()
        Dim hasJob As Boolean = (statusVal = "ได้งานทำแล้ว" OrElse statusVal = "ได้งานทำแล้วและกำลังศึกษาต่อ" OrElse statusVal = "ประกอบอาชีพอิสระ / กิจการส่วนตัว")
        Dim hasStudy As Boolean = (statusVal = "กำลังศึกษาต่อ" OrElse statusVal = "ได้งานทำแล้วและกำลังศึกษาต่อ")

        If gradYear <= 0 Then
            ShowError("กรุณาเลือกปีการศึกษาที่สำเร็จการศึกษา")
            Exit Sub
        End If

        If hasJob Then
            If txtJobTitle.Text.Trim() = "" Then
                ShowError("กรุณากรอกชื่องาน / ตำแหน่งงาน")
                Exit Sub
            End If
            If txtWorkplaceName.Text.Trim() = "" Then
                ShowError("กรุณากรอกชื่อที่ทำงาน / หน่วยงาน")
                Exit Sub
            End If
        End If

        If hasStudy AndAlso txtFurtherStudyDetail.Text.Trim() = "" Then
            ShowError("กรุณากรอกข้อมูลระดับการศึกษา / สาขาวิชา / สถาบันที่ศึกษาต่อ")
            Exit Sub
        End If

        Dim parsedStartDate As Nullable(Of Date) = Nothing
        If hasJob AndAlso txtStartDate.Text.Trim() <> "" Then
            Dim dtVal As Date
            If Not TryParseThaiDate(txtStartDate.Text.Trim(), dtVal) Then
                ShowError("รูปแบบวันที่เริ่มงานไม่ถูกต้อง (กรุณาระบุเป็น วว/ดด/ปปปป พ.ศ. เช่น 01/06/2569)")
                Exit Sub
            End If
            parsedStartDate = dtVal
        End If

        If Not chkSelfConfirm.Checked Then
            ShowError("กรุณาติ๊กยืนยันความถูกต้องของข้อมูลก่อนบันทึก")
            Exit Sub
        End If

        Dim jobTitle As String = If(hasJob, txtJobTitle.Text.Trim(), "")
        Dim jobTitleEn As String = If(hasJob, txtJobTitleEn.Text.Trim(), "")
        Dim workplaceName As String = If(hasJob, txtWorkplaceName.Text.Trim(), "")
        Dim workplaceNameEn As String = If(hasJob, txtWorkplaceNameEn.Text.Trim(), "")
        Dim workplaceType As String = If(hasJob, ddlWorkplaceType.SelectedValue.Trim(), "")
        Dim workplaceProv As String = If(hasJob, ddlWorkplaceProvince.SelectedValue.Trim(), "")
        Dim salaryRange As String = If(hasJob, ddlSalaryRange.SelectedValue.Trim(), "")
        Dim matchMajor As Nullable(Of Boolean) = If(hasJob, New Nullable(Of Boolean)(rblWorkMatchMajor.SelectedValue = "1"), Nothing)
        Dim furtherStudy As String = If(hasStudy, txtFurtherStudyDetail.Text.Trim(), "")
        Dim unemployedReason As String = If(Not hasJob AndAlso Not hasStudy, txtUnemployedReason.Text.Trim(), "")
        Dim supName As String = If(hasJob, txtSupervisorName.Text.Trim(), "")
        Dim supEmail As String = If(hasJob, txtSupervisorEmail.Text.Trim(), "")
        Dim supPhone As String = If(hasJob, txtSupervisorPhone.Text.Trim(), "")
        Dim remark As String = txtRemark.Text.Trim()

        Dim snapshot As New Dictionary(Of String, Object) From {
            {"round", "Round1_CUPPEP"},
            {"graduationYearBe", gradYear},
            {"employmentStatus", statusVal},
            {"jobTitle", jobTitle},
            {"jobTitleEn", jobTitleEn},
            {"workplaceName", workplaceName},
            {"workplaceNameEn", workplaceNameEn},
            {"workplaceType", workplaceType},
            {"workplaceProvince", workplaceProv},
            {"startDate", If(parsedStartDate.HasValue, parsedStartDate.Value.ToString("yyyy-MM-dd", CultureInfo.InvariantCulture), Nothing)},
            {"salaryRange", salaryRange},
            {"workMatchMajor", matchMajor},
            {"furtherStudyDetail", furtherStudy},
            {"unemployedReason", unemployedReason},
            {"supervisorName", supName},
            {"supervisorEmail", supEmail},
            {"supervisorPhone", supPhone},
            {"remark", remark}
        }
        Dim snapshotJson As String = JsonConvert.SerializeObject(snapshot)
        Dim actor As String = GetCookieValue("Username")

        ctlEmp.Employment_Save(
            studentCode,
            gradYear,
            statusVal,
            jobTitle,
            jobTitleEn,
            workplaceName,
            workplaceNameEn,
            workplaceType,
            workplaceProv,
            parsedStartDate,
            salaryRange,
            matchMajor,
            furtherStudy,
            unemployedReason,
            supName,
            supEmail,
            supPhone,
            remark,
            snapshotJson,
            chkSelfConfirm.Checked,
            actor)

        Try
            ctlUser.User_GenLogfile(actor, ACTTYPE_UPD, "StudentEmployment", "บันทึก/แก้ไข ข้อมูลการได้งานทำ : " & studentCode, "")
        Catch
            ' Ignore log failures
        End Try

        Dim redirectUrl As String = "StudentEmployment.aspx?ActionType=employ&saved=1"
        If Not IsStudentRole() Then
            redirectUrl &= "&stdcode=" & HttpUtility.UrlEncode(studentCode)
        End If
        Response.Redirect(redirectUrl)
    End Sub

    Protected Sub cmdReset_Click(ByVal sender As Object, ByVal e As EventArgs) Handles cmdReset.Click
        pnAlert.Visible = False
        Dim studentCode As String = hdStudentCode.Value.Trim()
        If studentCode <> "" Then
            LoadStudentAndEmploymentData(studentCode)
        End If
    End Sub

    Protected Function FormatWorkplaceTypeSubtext(ByVal value As Object) As String
        Dim s As String = String.Concat(value).Trim()
        If s = "" Then Return ""
        Return "<span class=""ach-subtext""><i class=""fa fa-building-o""></i> " & HttpUtility.HtmlEncode(s) & "</span>"
    End Function

    Private Sub ShowError(ByVal message As String)
        pnAlert.Visible = True
        lblAlertMsg.Text = message
    End Sub

    Private Function ResolveTargetStudentCode() As String
        If IsStudentRole() Then
            Dim code As String = GetCookieValue("Username")
            If code = "" Then code = GetCookieValue("ProfileID")
            Return code
        End If

        If Request("stdcode") IsNot Nothing AndAlso Request("stdcode").Trim() <> "" Then
            Return Request("stdcode").Trim()
        End If

        Return ""
    End Function

    Private Function CanCurrentUserEdit(ByVal studentCode As String) As Boolean
        If IsAdminOrStaff() Then Return True
        If IsStudentRole() Then
            Dim myCode As String = GetCookieValue("Username")
            If myCode = "" Then myCode = GetCookieValue("ProfileID")
            Return String.Equals(myCode, studentCode, StringComparison.OrdinalIgnoreCase)
        End If
        Return False
    End Function

    Private Function IsStudentRole() As Boolean
        Return String.Equals(GetCookieValue("ROLE_STD"), "True", StringComparison.OrdinalIgnoreCase)
    End Function

    Private Function IsAdminOrStaff() As Boolean
        Return String.Equals(GetCookieValue("ROLE_ADM"), "True", StringComparison.OrdinalIgnoreCase) OrElse
               String.Equals(GetCookieValue("ROLE_SPA"), "True", StringComparison.OrdinalIgnoreCase)
    End Function

    Private Function GetCookieValue(ByVal name As String) As String
        Dim ck As HttpCookie = Request.Cookies(name)
        If ck Is Nothing OrElse ck.Value Is Nothing Then Return ""
        Return ck.Value.Trim()
    End Function

    Private Shared Function GetCurrentAcademicYearBe() As Integer
        Dim nowDate As Date = Date.Now
        Return If(nowDate.Year < 2400, nowDate.Year + 543, nowDate.Year)
    End Function

    Private Shared Function TryParseThaiDate(ByVal raw As String, ByRef result As Date) As Boolean
        Dim parts() As String = raw.Split("/"c)
        If parts.Length <> 3 Then Return False

        Dim d As Integer, m As Integer, y As Integer
        If Not Integer.TryParse(parts(0), d) OrElse Not Integer.TryParse(parts(1), m) OrElse Not Integer.TryParse(parts(2), y) Then
            Return False
        End If
        If y > 2400 Then y -= 543

        Try
            result = New Date(y, m, d)
            Return True
        Catch
            Return False
        End Try
    End Function

    Private Shared Sub EnsureDropdownHasItem(ByVal ddl As DropDownList, ByVal val As String)
        If ddl.Items.FindByValue(val) Is Nothing Then
            ddl.Items.Add(New ListItem(val, val))
        End If
    End Sub

    Private Shared Sub SelectDropdownValue(ByVal ddl As DropDownList, ByVal value As String)
        Dim item As ListItem = ddl.Items.FindByValue(value)
        If item IsNot Nothing Then
            ddl.ClearSelection()
            item.Selected = True
        ElseIf ddl.Items.Count > 0 Then
            ddl.SelectedIndex = 0
        End If
    End Sub
End Class
