Imports System.Collections.Generic
Imports System.Data
Imports System.Globalization
Imports System.Web

Public Class StudentSeniorProject
    Inherits System.Web.UI.Page

    Private ReadOnly ctlSpj As New StudentSeniorProjectController()
    Private ReadOnly ctlStd As New StudentController()
    Private ReadOnly ctlPerson As New PersonController()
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
                        "openModalSuccess(this,'Success','บันทึกข้อมูลโครงการปริญญานิพนธ์เรียบร้อยแล้ว');",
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

        Dim dt As DataTable = ctlSpj.SeniorProject_GetSearch()
        lblListCount.Text = dt.Rows.Count.ToString("N0")
        If dt.Rows.Count > 0 Then
            pnListTableWrap.Visible = True
            rptProjects.DataSource = dt
            rptProjects.DataBind()
            pnListEmpty.Visible = False
        Else
            rptProjects.DataSource = Nothing
            rptProjects.DataBind()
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

        BindAcademicYearDropdown()
        BindAdvisorDropdowns()
        LoadStudentAndProjectData(studentCode)
        ApplyEditMode(canEdit)
    End Sub

    Private Sub BindAcademicYearDropdown()
        ddlAcademicYear.Items.Clear()
        Dim currentYearBe As Integer = GetCurrentAcademicYearBe()
        For y As Integer = currentYearBe + 1 To currentYearBe - 10 Step -1
            ddlAcademicYear.Items.Add(New ListItem(y.ToString(), y.ToString()))
        Next
        SelectDropdownValue(ddlAcademicYear, currentYearBe.ToString())
    End Sub

    Private Sub BindAdvisorDropdowns()
        Dim dtTeachers As DataTable = ctlPerson.Person_GetByType("T")
        If dtTeachers IsNot Nothing AndAlso dtTeachers.Rows.Count > 0 Then
            ddlSeniorProjectAdvisor.DataSource = dtTeachers
            ddlSeniorProjectAdvisor.DataTextField = "PersonName"
            ddlSeniorProjectAdvisor.DataValueField = "PersonID"
            ddlSeniorProjectAdvisor.DataBind()

            lstCoAdvisors.Items.Clear()
            For Each r As DataRow In dtTeachers.Rows
                Dim pid As Integer = DBNull2Zero(r("PersonID"))
                If pid > 0 Then
                    lstCoAdvisors.Items.Add(New ListItem(String.Concat(r("PersonName")).Trim(), pid.ToString()))
                End If
            Next
        End If
    End Sub

    Private Sub LoadStudentAndProjectData(ByVal studentCode As String)
        Dim legacyAdvisorId As Integer = 0

        Dim dtStd As DataTable = ctlStd.Student_GetByCode(studentCode)
        If dtStd IsNot Nothing AndAlso dtStd.Rows.Count > 0 Then
            Dim stRow As DataRow = dtStd.Rows(0)
            lblStudentCode.Text = String.Concat(stRow("Student_Code")).Trim()
            lblStudentName.Text = (String.Concat(stRow("Prefix")) & String.Concat(stRow("FirstName")) & " " & String.Concat(stRow("LastName"))).Trim()
            Dim majorVal As String = String.Concat(stRow("MajorName")).Trim()
            lblMajorName.Text = If(majorVal <> "", majorVal, "-")
            Dim lv As Integer = DBNull2Zero(stRow("LevelClass"))
            lblStudyYear.Text = If(lv > 0, "ชั้นปีที่ " & lv.ToString(), "-")
            If dtStd.Columns.Contains("SeniorProjectID") Then
                legacyAdvisorId = DBNull2Zero(stRow("SeniorProjectID"))
            End If
        Else
            lblStudentCode.Text = studentCode
            lblStudentName.Text = GetCookieValue("NameOfUser")
            lblMajorName.Text = "-"
            lblStudyYear.Text = "-"
        End If

        Dim dtProj As DataTable = ctlSpj.SeniorProject_GetByStudentCode(studentCode)
        If dtProj IsNot Nothing AndAlso dtProj.Rows.Count > 0 Then
            Dim row As DataRow = dtProj.Rows(0)
            Dim savedYear As Integer = DBNull2Zero(row("AcademicYearBe"))
            If savedYear > 0 Then
                EnsureDropdownHasYear(ddlAcademicYear, savedYear)
                SelectDropdownValue(ddlAcademicYear, savedYear.ToString())
            End If

            Dim savedAdvId As Integer = DBNull2Zero(row("AdvisorPersonId"))
            If savedAdvId <= 0 AndAlso legacyAdvisorId > 0 Then
                savedAdvId = legacyAdvisorId
            End If
            SelectDropdownValue(ddlSeniorProjectAdvisor, savedAdvId.ToString())

            Dim projId As Integer = DBNull2Zero(row("SeniorProjectId"))
            Dim coIds As List(Of Integer) = ctlSpj.SeniorProject_GetCoAdvisorIds(projId)
            If coIds.Count = 0 AndAlso DBNull2Zero(row("CoAdvisorPersonId")) > 0 Then
                coIds.Add(DBNull2Zero(row("CoAdvisorPersonId")))
            End If
            SelectCoAdvisors(coIds)

            Dim pType As String = String.Concat(row("ProjectType")).Trim()
            If pType = "รายกลุ่ม" Then
                rblProjectType.SelectedValue = "รายกลุ่ม"
            Else
                rblProjectType.SelectedValue = "รายบุคคล"
            End If

            txtGroupMembers.Text = String.Concat(row("GroupMembers")).Trim()
            txtTitleTh.Text = String.Concat(row("TitleTh")).Trim()
            txtTitleEn.Text = String.Concat(row("TitleEn")).Trim()
            txtRemark.Text = String.Concat(row("Remark")).Trim()
            chkSelfConfirm.Checked = If(IsDBNull(row("IsSelfConfirmed")), True, Convert.ToBoolean(row("IsSelfConfirmed")))

            spStatusPill.Attributes("class") = "bio-pill bio-pill-green"
            lblStatusBadge.Text = "บันทึกข้อมูลแล้ว"
            If Not IsDBNull(row("UpdatedAt")) Then
                Dim utcDt As DateTime = DateTime.SpecifyKind(Convert.ToDateTime(row("UpdatedAt")), DateTimeKind.Utc)
                Dim thDt As DateTime = utcDt.AddHours(7)
                lblLastUpdated.Text = "อัปเดตล่าสุด: " & thDt.ToString("dd/MM/", CultureInfo.InvariantCulture) & (thDt.Year + 543).ToString() & " " & thDt.ToString("HH:mm", CultureInfo.InvariantCulture) & " น."
            Else
                lblLastUpdated.Text = ""
            End If
        Else
            ' Pre-fill existing SeniorProjectID migrated from legacy Students table
            If legacyAdvisorId > 0 Then
                SelectDropdownValue(ddlSeniorProjectAdvisor, legacyAdvisorId.ToString())
            Else
                SelectDropdownValue(ddlSeniorProjectAdvisor, "0")
            End If
            lstCoAdvisors.ClearSelection()
            rblProjectType.SelectedValue = "รายบุคคล"
            txtGroupMembers.Text = ""
            txtTitleTh.Text = ""
            txtTitleEn.Text = ""
            txtRemark.Text = ""
            chkSelfConfirm.Checked = True

            spStatusPill.Attributes("class") = "bio-pill bio-pill-amber"
            lblStatusBadge.Text = "ยังไม่ได้บันทึกข้อมูลโครงการ"
            lblLastUpdated.Text = ""
        End If
    End Sub

    Private Sub ApplyEditMode(ByVal canEdit As Boolean)
        ddlAcademicYear.Enabled = canEdit
        rblProjectType.Enabled = canEdit
        ddlSeniorProjectAdvisor.Enabled = canEdit
        lstCoAdvisors.Enabled = canEdit
        txtGroupMembers.ReadOnly = Not canEdit
        txtTitleTh.ReadOnly = Not canEdit
        txtTitleEn.ReadOnly = Not canEdit
        txtRemark.ReadOnly = Not canEdit
        chkSelfConfirm.Enabled = canEdit
        pnFormActions.Visible = canEdit
    End Sub

    Protected Sub cmdSave_Click(ByVal sender As Object, ByVal e As EventArgs) Handles cmdSave.Click
        pnAlert.Visible = False
        Dim studentCode As String = hdStudentCode.Value.Trim()
        If studentCode = "" OrElse Not CanCurrentUserEdit(studentCode) Then
            ShowError("ท่านไม่มีสิทธิ์แก้ไขข้อมูลโครงการปริญญานิพนธ์รายการนี้")
            Exit Sub
        End If

        Dim advisorId As Integer = StrNull2Zero(ddlSeniorProjectAdvisor.SelectedValue)
        Dim coAdvisorIds As New List(Of Integer)()
        For Each item As ListItem In lstCoAdvisors.Items
            If item.Selected Then
                Dim pid As Integer = StrNull2Zero(item.Value)
                If pid > 0 Then
                    coAdvisorIds.Add(pid)
                End If
            End If
        Next
        Dim academicYear As Integer = StrNull2Zero(ddlAcademicYear.SelectedValue)
        Dim titleTh As String = txtTitleTh.Text.Trim()
        Dim titleEn As String = txtTitleEn.Text.Trim()

        If advisorId <= 0 Then
            ShowError("กรุณาเลือกอาจารย์ที่ปรึกษาหลักโครงการปริญญานิพนธ์")
            Exit Sub
        End If

        If coAdvisorIds.Contains(advisorId) Then
            ShowError("อาจารย์ที่ปรึกษาร่วมต้องไม่ซ้ำกับอาจารย์ที่ปรึกษาหลัก")
            Exit Sub
        End If

        If titleTh = "" Then
            ShowError("กรุณากรอกชื่อโครงการปริญญานิพนธ์ (ภาษาไทย)")
            Exit Sub
        End If

        If titleEn = "" Then
            ShowError("กรุณากรอกชื่อโครงการปริญญานิพนธ์ (ภาษาอังกฤษ)")
            Exit Sub
        End If

        If Not chkSelfConfirm.Checked Then
            ShowError("กรุณาติ๊กยืนยันความถูกต้องของข้อมูลก่อนบันทึก")
            Exit Sub
        End If

        Dim projectType As String = If(rblProjectType.SelectedValue = "รายกลุ่ม", "รายกลุ่ม", "รายบุคคล")
        Dim groupMembers As String = If(projectType = "รายกลุ่ม", txtGroupMembers.Text.Trim(), "")
        Dim actor As String = GetCookieValue("Username")

        ctlSpj.SeniorProject_Save(
            studentCode,
            If(academicYear > 0, New Nullable(Of Integer)(academicYear), Nothing),
            advisorId,
            coAdvisorIds,
            projectType,
            groupMembers,
            titleTh,
            titleEn,
            txtRemark.Text.Trim(),
            chkSelfConfirm.Checked,
            actor)

        Try
            ctlUser.User_GenLogfile(actor, ACTTYPE_UPD, "StudentSeniorProject", "บันทึก/แก้ไข โครงการปริญญานิพนธ์ : " & studentCode, "")
        Catch
            ' Ignore log failures so main save flow is unaffected
        End Try

        Dim redirectUrl As String = "StudentSeniorProject.aspx?ActionType=senior&saved=1"
        If Not IsStudentRole() Then
            redirectUrl &= "&stdcode=" & HttpUtility.UrlEncode(studentCode)
        End If
        Response.Redirect(redirectUrl)
    End Sub

    Protected Sub cmdReset_Click(ByVal sender As Object, ByVal e As EventArgs) Handles cmdReset.Click
        pnAlert.Visible = False
        Dim studentCode As String = hdStudentCode.Value.Trim()
        If studentCode <> "" Then
            LoadStudentAndProjectData(studentCode)
        End If
    End Sub

    Protected Function FormatCoAdvisorSubtext(ByVal value As Object) As String
        Dim s As String = String.Concat(value).Trim()
        If s = "" Then Return ""
        Return "<span class=""ach-subtext""><i class=""fa fa-users""></i> ที่ปรึกษาร่วม: " & HttpUtility.HtmlEncode(s) & "</span>"
    End Function

    Private Sub SelectCoAdvisors(ByVal ids As IEnumerable(Of Integer))
        lstCoAdvisors.ClearSelection()
        If ids Is Nothing Then Exit Sub
        For Each pid As Integer In ids
            Dim item As ListItem = lstCoAdvisors.Items.FindByValue(pid.ToString())
            If item IsNot Nothing Then
                item.Selected = True
            End If
        Next
    End Sub

    Private Sub ShowError(ByVal message As String)
        pnAlert.Visible = True
        lblAlertMsg.Text = message
    End Sub

    Private Function ResolveTargetStudentCode() As String
        If IsStudentRole() Then
            Dim code As String = GetCookieValue("Username")
            If code = "" Then
                code = GetCookieValue("ProfileID")
            End If
            Return code
        End If

        If Request("stdcode") IsNot Nothing AndAlso Request("stdcode").Trim() <> "" Then
            Return Request("stdcode").Trim()
        End If

        Return ""
    End Function

    Private Function CanCurrentUserEdit(ByVal studentCode As String) As Boolean
        If IsAdminOrStaff() Then
            Return True
        End If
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
        If ck Is Nothing OrElse ck.Value Is Nothing Then
            Return ""
        End If
        Return ck.Value.Trim()
    End Function

    Private Shared Function GetCurrentAcademicYearBe() As Integer
        Dim nowDate As Date = Date.Now
        Dim yearBe As Integer = If(nowDate.Year < 2400, nowDate.Year + 543, nowDate.Year)
        Return yearBe
    End Function

    Private Shared Sub EnsureDropdownHasYear(ByVal ddl As DropDownList, ByVal yearBe As Integer)
        Dim val As String = yearBe.ToString()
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
