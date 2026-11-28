<%@ Page Title="ลืมรหัสผ่าน" Language="vb" AutoEventWireup="false" CodeBehind="ForgotPassword.aspx.vb" Inherits=".ForgotPassword" %>
<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="cc1" %>
<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml" lang="th">
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
    <meta http-equiv="X-UA-Compatible" content="IE=edge" />
    <meta name="viewport" content="width=device-width, initial-scale=1, maximum-scale=1, user-scalable=no" />
    <title>ลืมรหัสผ่าน — ระบบฐานข้อมูลการฝึกปฏิบัติงานวิชาชีพ คณะเภสัชศาสตร์ จุฬาลงกรณ์มหาวิทยาลัย</title>
    <link rel="icon" href="favicon.ico" type="image/x-icon" />
    <link rel="shortcut icon" href="favicon.ico" type="image/x-icon" />

    <link rel="preconnect" href="https://fonts.googleapis.com" />
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin="anonymous" />
    <link href="https://fonts.googleapis.com/css2?family=K2D:wght@300;400;500;600;700&family=Sarabun:wght@400;500;600;700&display=swap" rel="stylesheet" />

    <link rel="stylesheet" href="components/bootstrap/dist/css/bootstrap.min.css?v=2" />
    <link rel="stylesheet" href="components/font-awesome/css/font-awesome.min.css?v=2" />
    <link rel="stylesheet" href="css/ppep-default.css?v=6" />

    <script src="components/jquery/dist/jquery.min.js"></script>
    <script src="components/bootstrap/dist/js/bootstrap.min.js"></script>
</head>
<body>
    <form id="form2" name="form1" runat="server">
        <asp:ScriptManager ID="ScriptManager1" runat="server"></asp:ScriptManager>

        <div class="login-portal">

            <!-- ==================== TOP BRAND BAR ==================== -->
            <header class="login-topbar">
                <div class="login-topbar-inner">
                    <a href="Default.aspx" class="login-brand">
                        <span class="login-brand-badge">
                            <img src="images/chulalogo-w.png" alt="Chulalongkorn University" class="login-brand-logo" />
                        </span>
                        <div class="login-brand-copy">
                            <div class="login-brand-title">
                                <span>ระบบฐานข้อมูลการฝึกปฏิบัติงานวิชาชีพ</span>
                                <span class="login-brand-pill">Chula-PPEP</span>
                            </div>
                            <div class="login-brand-sub">
                                คณะเภสัชศาสตร์ จุฬาลงกรณ์มหาวิทยาลัย · Pharmacy Professional Experience Practice
                            </div>
                        </div>
                    </a>

                    <div class="login-topbar-actions">
                        <a href="Default.aspx" class="login-top-link">
                            <i class="fa fa-sign-in"></i> กลับหน้าเข้าสู่ระบบ
                        </a>
                    </div>
                </div>
            </header>

            <!-- ==================== FORGOT PASSWORD CARD ==================== -->
            <main class="fp-main">
                <div class="login-card login-card-green">
                    <div class="login-auth-head">
                        <div class="login-auth-emblem">
                            <i class="fa fa-key"></i>
                        </div>
                        <div>
                            <h1 class="login-auth-title">ลืมรหัสผ่าน (Forgot Password)</h1>
                            <p class="login-auth-desc">ขอรับรหัสผ่านเข้าสู่ระบบ Chula-PPEP ทางอีเมลที่ลงทะเบียนไว้</p>
                        </div>
                    </div>

                    <div class="fp-body">
                        <asp:Panel ID="pnRequest" runat="server">
                            <p class="fp-desc">
                                โปรดกรอก <strong>Username</strong> หรือ <strong>E-mail</strong> ที่ท่านลงทะเบียนไว้กับระบบ แล้วกดปุ่มส่งข้อมูล ระบบจะส่งรหัสผ่านไปยังอีเมลของท่านทันที
                            </p>

                            <div class="login-field">
                                <label for="<%= txtUsername.ClientID %>">Username หรือ E-mail</label>
                                <div class="login-input-wrap">
                                    <i class="fa fa-envelope-o login-input-icon"></i>
                                    <asp:TextBox ID="txtUsername"
                                        runat="server"
                                        CssClass="form-control login-input"
                                        placeholder="ระบุชื่อผู้ใช้งาน หรือ อีเมลที่ลงทะเบียน"></asp:TextBox>
                                </div>
                            </div>

                            <asp:ImageButton ID="cmdSubmit"
                                runat="server"
                                ImageUrl="images/btnOK.png"
                                CssClass="fp-hidden-submit"
                                AlternateText="ตกลง" />

                            <button type="button" id="btnForgotSubmit" class="login-submit-btn">
                                <i class="fa fa-paper-plane-o"></i> ส่งรหัสผ่านไปยังอีเมล
                            </button>
                        </asp:Panel>

                        <asp:Panel ID="pnResult" runat="server">
                            <div class="fp-result-box">
                                <div class="fp-result-icon">
                                    <i class="fa fa-check"></i>
                                </div>
                                <h2 class="fp-result-title">ระบบส่งรหัสผ่านทางอีเมลเรียบร้อยแล้ว</h2>
                                <p class="fp-result-sub">
                                    กรุณาตรวจสอบกล่องจดหมายอีเมลของท่าน แล้วกลับไปเข้าสู่ระบบใหม่อีกครั้งด้วยรหัสผ่านที่ได้รับ
                                </p>
                            </div>
                        </asp:Panel>

                        <div class="fp-tip-box">
                            <i class="fa fa-info-circle"></i>
                            <div>
                                <strong>คำแนะนำ:</strong> หากไม่พบอีเมลจากระบบในกล่องจดหมายเข้า กรุณาตรวจสอบที่โฟลเดอร์ <strong>Junk Mail / Spam</strong><br />
                                หากตรวจสอบแล้วยังไม่พบ กรุณาติดต่อหน่วยฝึกปฏิบัติงานวิชาชีพ โทร. <strong>02-218-8450-1</strong> หรืออีเมล <strong>info.opep@pharm.chula.ac.th</strong>
                            </div>
                        </div>

                        <div class="fp-footer-actions">
                            <asp:HyperLink ID="HyperLink1" runat="server" CssClass="portal-btn-outline" NavigateUrl="Default.aspx">
                                <i class="fa fa-arrow-left"></i> กลับหน้าแรกเพื่อเข้าสู่ระบบ
                            </asp:HyperLink>
                        </div>
                    </div>
                </div>
            </main>

            <!-- ==================== MODERN FOOTER ==================== -->
            <footer class="login-footer">
                <div class="login-footer-inner">
                    <div>
                        <div class="login-footer-org">หน่วยฝึกปฏิบัติงานวิชาชีพ คณะเภสัชศาสตร์ จุฬาลงกรณ์มหาวิทยาลัย</div>
                        <div>254 ถนนพญาไท เขตปทุมวัน กรุงเทพมหานคร 10330 · โทรศัพท์ 02-218-8450-1 · โทรสาร 02-218-8450</div>
                    </div>
                    <div class="login-footer-meta">
                        <div><strong>Copyright &copy; 2018-2020</strong> <a href="http://www.tansomros.com" target="_blank" style="color: #008749;">tansomros</a>. All rights reserved.</div>
                        <div><strong>Version</strong> <asp:Label ID="lblVersion" runat="server" Text="4.0.0"></asp:Label> &nbsp;&middot;&nbsp; <strong>Release</strong> 2027.01.01</div>
                    </div>
                </div>
            </footer>

        </div>

        <!-- ==================== AJAX MODAL POPUP 1 (Alert) ==================== -->
        <cc1:ModalPopupExtender ID="ModalPopupExtender1" runat="server"
            BackgroundCssClass="fp-dialog-bg"
            Drag="True"
            DropShadow="false"
            PopupControlID="Panel1"
            PopupDragHandleControlID="headbox"
            TargetControlID="Panel1">
        </cc1:ModalPopupExtender>
        <asp:Panel ID="Panel1" runat="server" DefaultButton="btnOK" Style="display: none;">
            <div class="fp-dialog-card">
                <div id="headbox" class="fp-dialog-head">
                    <i class="fa fa-exclamation-circle"></i>
                    <span>ผลการตรวจสอบ</span>
                </div>
                <div class="fp-dialog-body">
                    <asp:Label ID="lblAlert" runat="server">ไม่พบ Username หรือ E-mail ในระบบ</asp:Label>
                </div>
                <div class="fp-dialog-foot">
                    <asp:Button ID="btnOK" runat="server" CssClass="login-modal-close-btn" Text="ปิดหน้าต่าง" />
                </div>
            </div>
        </asp:Panel>

        <!-- ==================== AJAX MODAL POPUP 2 (Preserved for Designer Compatibility) ==================== -->
        <cc1:ModalPopupExtender ID="ModalPopupExtender2" runat="server"
            BackgroundCssClass="fp-dialog-bg"
            Drag="True"
            DropShadow="false"
            PopupControlID="pnAlert"
            PopupDragHandleControlID="headbox2"
            TargetControlID="pnAlert">
        </cc1:ModalPopupExtender>
        <asp:Panel ID="pnAlert" runat="server" DefaultButton="Button1" Style="display: none;">
            <div class="fp-dialog-card">
                <div id="headbox2" class="fp-dialog-head">
                    <i class="fa fa-exclamation-circle"></i>
                    <span>ผลการทำงาน</span>
                </div>
                <div class="fp-dialog-body" id="alert-box">
                    <asp:Label ID="Label2" runat="server">Username หรือ Password ไม่ถูกต้อง</asp:Label>
                </div>
                <div class="fp-dialog-foot">
                    <asp:Button ID="Button1" runat="server" CssClass="login-modal-close-btn" Text="ปิดหน้าต่าง" />
                </div>
            </div>
        </asp:Panel>

        <script type="text/javascript">
            function fnClickOK(sender, e) {
                __doPostBack(sender, e);
            }

            (function () {
                var userInput = document.getElementById('<%= txtUsername.ClientID %>');
                var submitProxy = document.getElementById('btnForgotSubmit');
                var realSubmit = document.getElementById('<%= cmdSubmit.ClientID %>');

                if (submitProxy && realSubmit) {
                    submitProxy.addEventListener('click', function () {
                        realSubmit.click();
                    });
                }

                if (userInput && realSubmit) {
                    // Replace legacy IE onkeydown (document.forms[0].all) with cross-browser Enter submit
                    userInput.removeAttribute('onkeydown');
                    userInput.addEventListener('keydown', function (e) {
                        if (e.key === 'Enter' || e.keyCode === 13) {
                            e.preventDefault();
                            realSubmit.click();
                        }
                    });
                }
            })();
        </script>
    </form>
</body>
</html>
