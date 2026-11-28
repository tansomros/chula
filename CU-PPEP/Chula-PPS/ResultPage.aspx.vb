Public Class ResultPage
    Inherits System.Web.UI.Page

    Public Property ResultVariant As String = "warning"
    Public Property ResultBadgeText As String = "แจ้งเตือนจากระบบ"
    Public Property ResultIconClass As String = "fa-exclamation-circle"
    Public Property ShowBioShortcut As Boolean = False
    Public Property BioShortcutUrl As String = "Student_Bio.aspx?ActionType=mnuStudentBio"

    Protected Sub Page_Load(ByVal sender As Object, ByVal e As System.EventArgs) Handles Me.Load
        Dim targetStdCode As String = ""
        If Request("stdcode") IsNot Nothing AndAlso Request("stdcode").Trim() <> "" Then
            targetStdCode = Request("stdcode").Trim()
        ElseIf Request.Cookies("ProfileID") IsNot Nothing AndAlso Request.Cookies("ProfileID").Value IsNot Nothing Then
            targetStdCode = Request.Cookies("ProfileID").Value.Trim()
        End If

        hlnkBack.NavigateUrl = If(targetStdCode <> "", "Student_Reg.aspx?m=1&p=101&stdcode=" & Server.UrlEncode(targetStdCode), "Student_Reg.aspx?m=1&p=101")
        hlnkPrint.NavigateUrl = "ReportViewerStudentBio.aspx?ActionType=std&id=" & Server.UrlEncode(targetStdCode)
        BioShortcutUrl = If(targetStdCode <> "", "Student_Bio.aspx?ActionType=mnuStudentBio&stdcode=" & Server.UrlEncode(targetStdCode), "Student_Bio.aspx?ActionType=mnuStudentBio")
        lblMsg.Text = "บันทึกข้อมูลเรียบร้อย"

        If Request("t") = "closed" Then
            hlnkBack.Visible = False
            hlnkPrint.Visible = False
        ElseIf Request("t") = "p" Then
            hlnkBack.Visible = False
            hlnkPrint.Visible = False
        End If

        Select Case Request("p")
            Case "select"
                ResultVariant = "warning"
                ResultBadgeText = "นอกช่วงเวลาดำเนินการ"
                ResultIconClass = "fa-clock-o"
                lblMsg.Text = "ยังไม่ถึงกำหนด หรือ หมดเขตการเลือกแหล่งฝึกแล้ว"
                lblDetail.Text = "กรุณาติดต่อผู้ดูแลระบบ หรืออาจารย์ผู้ประสานงานรายวิชา"
            Case "result"
                ResultVariant = "warning"
                ResultBadgeText = "รอประกาศผล"
                ResultIconClass = "fa-calendar-o"
                lblMsg.Text = "ยังไม่ถึงกำหนดวันประกาศผล"
                lblDetail.Text = "กรุณาติดต่อผู้ดูแลระบบ หรืออาจารย์ผู้ประสานงานรายวิชา"
            Case "complete"
                ResultVariant = "success"
                ResultBadgeText = "ดำเนินการสำเร็จ"
                ResultIconClass = "fa-check"
                ShowBioShortcut = True
                lblMsg.Text = "บันทึกข้อมูลเรียบร้อยแล้ว"
                If lblDetail.Text = "" Then
                    lblDetail.Text = "ข้อมูลของท่านได้รับการอัปเดตเข้าสู่ระบบเรียบร้อยแล้ว สามารถดูข้อมูลประวัตินิสิตหรือพิมพ์เอกสารได้ทันที"
                End If
            Case "unrole"
                ResultVariant = "danger"
                ResultBadgeText = "จำกัดสิทธิ์การเข้าถึง"
                ResultIconClass = "fa-lock"
                lblMsg.Text = "ท่านไม่มีสิทธิ์เข้าถึงข้อมูลนี้"
                lblDetail.Text = "กรุณาติดต่อผู้ดูแลระบบหากท่านเชื่อว่าควรได้รับสิทธิ์เข้าใช้งาน"
                hlnkBack.Visible = False
                hlnkPrint.Visible = False
            Case "assm"
                ResultVariant = "warning"
                ResultBadgeText = "หมดเขตการประเมิน"
                ResultIconClass = "fa-clock-o"
                lblMsg.Text = "หมดเขตประเมินแล้ว"
                lblDetail.Text = "The evaluation period has ended. Please contact the administrator for more information."
            Case "pc2result"
                ResultVariant = "warning"
                ResultBadgeText = "รอประกาศผล"
                ResultIconClass = "fa-calendar-o"
                lblMsg.Text = "ยังไม่ถึงกำหนดวันประกาศผล"
                lblDetail.Text = "กรุณาตรวจสอบอีกครั้งตามกำหนดการที่คณะประกาศ"
            Case "rcm1"
                ResultVariant = "warning"
                ResultBadgeText = "ยังไม่สามารถดำเนินการได้"
                ResultIconClass = "fa-info-circle"
                lblMsg.Text = "นิสิตยังไม่ได้ไปฝึก จึงไม่สามารถบันทึกคำแนะนำได้"
                hlnkPrint.Visible = False
                hlnkBack.NavigateUrl = "Recommend.aspx?ActionType=rcm&ItemType=rcm1"
            Case "cert"
                ResultVariant = "warning"
                ResultBadgeText = "ยังไม่เปิดให้ดาวน์โหลด"
                ResultIconClass = "fa-clock-o"
                lblMsg.Text = "ยังไม่ถึงกำหนดวันเปิดให้ดาวน์โหลด"
                lblDetail.Text = "กรุณาตรวจสอบกำหนดการเปิดให้ดาวน์โหลดเอกสารอีกครั้ง"
                hlnkBack.Visible = False
                hlnkPrint.Visible = False
            Case Else
                ResultVariant = "danger"
                ResultBadgeText = "จำกัดสิทธิ์การเข้าถึง"
                ResultIconClass = "fa-lock"
                lblMsg.Text = "ท่านไม่มีสิทธิ์เข้าถึงข้อมูลส่วนนี้"
                lblDetail.Text = "กรุณาติดต่อผู้ดูแลระบบ หรืออาจารย์ผู้ประสานงานรายวิชา"
                hlnkBack.Visible = False
                hlnkPrint.Visible = False
        End Select
    End Sub

End Class
