Public Class PrivacyPolicy
    Inherits Page
    Dim ctlU As New UserController

    Private ReadOnly Property IsEnglish As Boolean
        Get
            Dim ck As HttpCookie = Request.Cookies("LANG")
            Return ck IsNot Nothing AndAlso String.Concat(ck.Value).Trim().ToLower() = "en"
        End Get
    End Property

    Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs) Handles Me.Load
        If Not IsPostBack Then
            If Request.Cookies("userid") IsNot Nothing AndAlso ctlU.User_CheckPolicyAccept(StrNull2Zero(Request.Cookies("userid").Value)) = "Y" Then
                Response.Redirect("Home.aspx?m=h")
            End If

            ApplyLanguage()
        End If
    End Sub

    Private Sub ApplyLanguage()
        If IsEnglish Then
            Page.Title = "Personal Data Protection Consent (PDPA)"
            chkAllow.Text = "I have read this notice and hereby <b>give my consent</b> for the Faculty of Pharmaceutical Sciences to collect, use, and process my personal data for the purposes stated above."
            cmdSubmit.Text = "Accept & Continue"
        Else
            Page.Title = "นโยบายคุ้มครองข้อมูลส่วนบุคคล (PDPA)"
            chkAllow.Text = "โดยข้าพเจ้าได้อ่านประกาศฉบับนี้และ <b>ให้ความยินยอม</b> ในการให้ข้อมูลส่วนบุคคลกับ คณะเภสัชศาสตร์ เพื่อการดำเนินการตามวัตถุประสงค์ข้างต้น"
            cmdSubmit.Text = "ยินยอมและเข้าสู่ระบบ"
        End If
    End Sub

    Protected Sub cmdSubmit_Click(sender As Object, e As EventArgs) Handles cmdSubmit.Click
        If chkAllow.Checked = False Then
            If IsEnglish Then
                ScriptManager.RegisterStartupScript(Me.Page, Me.GetType(), "MessageAlert", "openModalWarningInfo(this,'Warning!','Please select the consent checkbox to agree to the collection, use, and disclosure of your personal data before continuing.');", True)
            Else
                ScriptManager.RegisterStartupScript(Me.Page, Me.GetType(), "MessageAlert", "openModalWarningInfo(this,'แจ้งเตือน','กรุณาเลือก Checkbox เพื่อแสดงความยินยอมในการเก็บรวบรวม ใช้ เปิดเผย หรือ สำเนาข้อมูลส่วนบุคคล ก่อน');", True)
            End If
            Exit Sub
        End If

        ctlU.User_AcceptPolicy(StrNull2Zero(Request.Cookies("userid").Value))
        Response.Redirect("Home.aspx?m=h")
    End Sub

End Class
