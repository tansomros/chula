<%@ Page Title="Privacy Policy (PDPA)" Language="VB" AutoEventWireup="true" CodeBehind="PrivacyPolicy.aspx.vb" Inherits=".PrivacyPolicy" %>
<!DOCTYPE html>
<% If Request.Cookies("LANG") IsNot Nothing AndAlso String.Concat(Request.Cookies("LANG").Value).Trim().ToLower() = "en" Then %>
<html xmlns="http://www.w3.org/1999/xhtml" lang="en">
<% Else %>
<html xmlns="http://www.w3.org/1999/xhtml" lang="th">
<% End If %>
<head runat="server">
    <meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
    <meta http-equiv="X-UA-Compatible" content="IE=edge" />
    <meta name="viewport" content="width=device-width, initial-scale=1, maximum-scale=1, user-scalable=no" />   
    <title>Personal Data Protection Consent (PDPA) — Faculty of Pharmaceutical Sciences, Chulalongkorn University</title>  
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

    <script type="text/javascript">
        function openModalWarningAlert(sender, title, message) {
            $("#spnTitleInfo").text(title);
            $("#spnMsgInfo").text(message);
            $('#modal-warninginfo').modal('show');
            return false;
        }
        function openModalWarningInfo(sender, title, message) {
            $("#spnTitleInfo").text(title);
            $("#spnMsgInfo").text(message);
            $('#modal-warninginfo').modal('show');
            return false;
        }
        function openModalSuccess(sender, title, message) {
            $("#spnTitleInfo").text(title);
            $("#spnMsgInfo").text(message);
            $('#modal-warninginfo').modal('show');
            return false;
        }
    </script>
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
                            <% If Request.Cookies("LANG") IsNot Nothing AndAlso String.Concat(Request.Cookies("LANG").Value).Trim().ToLower() = "en" Then %>
                            <div class="login-brand-title">
                                <span>Pharmacy Professional Experience Practice</span>
                                <span class="login-brand-pill">Chula-PPEP</span>
                            </div>
                            <div class="login-brand-sub">
                                Faculty of Pharmaceutical Sciences, Chulalongkorn University
                            </div>
                            <% Else %>
                            <div class="login-brand-title">
                                <span>ระบบฐานข้อมูลการฝึกปฏิบัติงานวิชาชีพ</span>
                                <span class="login-brand-pill">Chula-PPEP</span>
                            </div>
                            <div class="login-brand-sub">
                                คณะเภสัชศาสตร์ จุฬาลงกรณ์มหาวิทยาลัย · Pharmacy Professional Experience Practice
                            </div>
                            <% End If %>
                        </div>
                    </a>

                    <div class="login-topbar-actions">
                        <a href="Default.aspx?logout=YES" class="login-top-link">
                            <i class="fa fa-sign-out"></i>
                            <% If Request.Cookies("LANG") IsNot Nothing AndAlso String.Concat(Request.Cookies("LANG").Value).Trim().ToLower() = "en" Then %>
                                Sign Out
                            <% Else %>
                                ออกจากระบบ
                            <% End If %>
                        </a>
                    </div>
                </div>
            </header>

            <!-- ==================== PDPA CONSENT CONTENT ==================== -->
            <main class="pdpa-main">
                <div class="login-card login-card-green">
                    <div class="pdpa-head">
                        <div class="pdpa-emblem">
                            <i class="fa fa-shield"></i>
                        </div>
                        <div>
                            <% If Request.Cookies("LANG") IsNot Nothing AndAlso String.Concat(Request.Cookies("LANG").Value).Trim().ToLower() = "en" Then %>
                            <div class="pdpa-badge">
                                <i class="fa fa-lock"></i> Personal Data Protection Act B.E. 2562 (PDPA)
                            </div>
                            <h1 class="pdpa-title">Personal Data Protection Consent Form</h1>
                            <p class="pdpa-sub">Please review the terms below and confirm your consent before accessing the Chula-PPEP system.</p>
                            <% Else %>
                            <div class="pdpa-badge">
                                <i class="fa fa-lock"></i> พ.ร.บ. คุ้มครองข้อมูลส่วนบุคคล พ.ศ. 2562 (PDPA)
                            </div>
                            <h1 class="pdpa-title">แบบฟอร์มการขอความยินยอมให้เก็บรวบรวมและประมวลผลข้อมูลส่วนบุคคล</h1>
                            <p class="pdpa-sub">กรุณาอ่านรายละเอียดข้อตกลงและกดยืนยันความยินยอมก่อนเข้าใช้งานระบบ Chula-PPEP</p>
                            <% End If %>
                        </div>
                    </div>

                    <div class="pdpa-body">
                        <% If Request.Cookies("LANG") IsNot Nothing AndAlso String.Concat(Request.Cookies("LANG").Value).Trim().ToLower() = "en" Then %>
                        <!-- English Clauses -->
                        <div class="pdpa-clauses">
                            <div class="pdpa-clause">
                                <span class="pdpa-clause-num">1</span>
                                <div>
                                    Under the Personal Data Protection Act B.E. 2562 (2019), the Faculty of Pharmaceutical Sciences, Chulalongkorn University, acts as the Personal Data Controller legally responsible for protecting personal data under its custody or control. You may view Chulalongkorn University's Personal Data Protection Policy at
                                    <a href="https://www.chula.ac.th/about/overview/personal-data-protection-policy/" target="_blank">https://www.chula.ac.th/about/overview/personal-data-protection-policy</a>
                                </div>
                            </div>

                            <div class="pdpa-clause">
                                <span class="pdpa-clause-num">2</span>
                                <div>
                                    Personal data refers to any information relating to an individual that enables the identification of that person, whether directly or indirectly, excluding information of deceased persons.
                                </div>
                            </div>

                            <div class="pdpa-clause">
                                <span class="pdpa-clause-num">3</span>
                                <div>
                                    The collection, use, or disclosure of your personal data will be strictly for the purposes of the <strong>Pharmacy Professional Experience Practice Database System (Chula-PPEP), Faculty of Pharmaceutical Sciences, Chulalongkorn University</strong>.
                                </div>
                            </div>

                            <div class="pdpa-clause">
                                <span class="pdpa-clause-num">4</span>
                                <div>
                                    Such personal data will be processed solely by authorized personnel responsible for fulfilling the purposes stated above.
                                </div>
                            </div>

                            <div class="pdpa-clause">
                                <span class="pdpa-clause-num">5</span>
                                <div>
                                    Declining to give consent for your personal data will prevent the Faculty of Pharmaceutical Sciences from carrying out the stated purposes for you and may prevent you from receiving the associated services or benefits.
                                </div>
                            </div>

                            <div class="pdpa-clause">
                                <span class="pdpa-clause-num">6</span>
                                <div>
                                    You have the right to withdraw your consent for the collection, use, or disclosure of your personal data at any time by contacting the Data Protection Officer at
                                    <a href="mailto:info@pharm.chula.ac.th">info@pharm.chula.ac.th</a>
                                </div>
                            </div>

                            <div class="pdpa-clause">
                                <span class="pdpa-clause-num">7</span>
                                <div>
                                    The Faculty of Pharmaceutical Sciences, Chulalongkorn University, ensures standardized security practices and implements appropriate technical and organizational measures to prevent unauthorized access to your personal data.
                                </div>
                            </div>
                        </div>
                        <% Else %>
                        <!-- Thai Clauses -->
                        <div class="pdpa-clauses">
                            <div class="pdpa-clause">
                                <span class="pdpa-clause-num">1</span>
                                <div>
                                    ภายใต้พระราชบัญญัติคุ้มครองข้อมูลส่วนบุคคล พ.ศ. 2562 คณะเภสัชศาสตร์ จุฬาลงกรณ์มหาวิทยาลัย ถือเป็นผู้ควบคุมข้อมูลส่วนบุคคลที่มีหน้าที่ตามกฎหมายในการคุ้มครองข้อมูลส่วนบุคคลที่อยู่ในการครอบครองหรือควบคุม ท่านสามารถดูนโยบายการคุ้มครองข้อมูลส่วนบุคคลของจุฬาลงกรณ์มหาวิทยาลัย ได้ที่
                                    <a href="https://www.chula.ac.th/about/overview/personal-data-protection-policy/" target="_blank">https://www.chula.ac.th/about/overview/personal-data-protection-policy</a>
                                </div>
                            </div>

                            <div class="pdpa-clause">
                                <span class="pdpa-clause-num">2</span>
                                <div>
                                    ข้อมูลส่วนบุคคล ได้แก่ ข้อมูลเกี่ยวกับบุคคลซึ่งทำให้สามารถระบุตัวบุคคลนั้นได้ ไม่ว่าทางตรงหรือทางอ้อม แต่ไม่รวมถึงข้อมูลของผู้ถึงแก่กรรมโดยเฉพาะ
                                </div>
                            </div>

                            <div class="pdpa-clause">
                                <span class="pdpa-clause-num">3</span>
                                <div>
                                    การเก็บรวบรวม ใช้ หรือเปิดเผยข้อมูลส่วนบุคคลของท่านจะเป็นไปเพื่อวัตถุประสงค์ในการใช้ใน <strong>ระบบฐานข้อมูลการฝึกปฏิบัติงานวิชาชีพ คณะเภสัชศาสตร์ จุฬาลงกรณ์มหาวิทยาลัย</strong> เท่านั้น
                                </div>
                            </div>

                            <div class="pdpa-clause">
                                <span class="pdpa-clause-num">4</span>
                                <div>
                                    ข้อมูลส่วนบุคคลดังกล่าวจะถูกประมวลผลโดยบุคคลที่มีอำนาจที่เกี่ยวข้องกับวัตถุประสงค์ที่กล่าวไว้เท่านั้น
                                </div>
                            </div>

                            <div class="pdpa-clause">
                                <span class="pdpa-clause-num">5</span>
                                <div>
                                    การไม่ยินยอมให้ข้อมูลส่วนบุคคลดังกล่าวจะทำให้คณะเภสัชศาสตร์ ไม่สามารถดำเนินการตามวัตถุประสงค์ดังกล่าวกับท่านและทำให้ท่านไม่สามารถได้รับประโยชน์จากการดำเนินการดังกล่าว
                                </div>
                            </div>

                            <div class="pdpa-clause">
                                <span class="pdpa-clause-num">6</span>
                                <div>
                                    ท่านมีสิทธิที่จะถอนการยินยอมในการให้เก็บรวบรวม ใช้ หรือเปิดเผยข้อมูลส่วนบุคคล โดยท่านสามารถติดต่อเจ้าหน้าที่คุ้มครองข้อมูลส่วนบุคคลที่
                                    <a href="mailto:info@pharm.chula.ac.th">info@pharm.chula.ac.th</a>
                                </div>
                            </div>

                            <div class="pdpa-clause">
                                <span class="pdpa-clause-num">7</span>
                                <div>
                                    คณะเภสัชศาสตร์ จุฬาลงกรณ์มหาวิทยาลัย รับรองว่ามีการดำเนินการรักษาความปลอดภัยที่มีมาตรฐาน และจัดให้มีมาตรการด้านเทคนิคและการจัดการเพื่อป้องกันการเข้าถึงข้อมูลส่วนบุคคลของท่านโดยมิชอบ
                                </div>
                            </div>
                        </div>
                        <% End If %>

                        <div class="pdpa-consent-box">
                            <div class="pdpa-consent-check">
                                <asp:CheckBox ID="chkAllow" runat="server"
                                    Text="โดยข้าพเจ้าได้อ่านประกาศฉบับนี้และ <b>ให้ความยินยอม</b> ในการให้ข้อมูลส่วนบุคคลกับ คณะเภสัชศาสตร์ เพื่อการดำเนินการตามวัตถุประสงค์ข้างต้น" />
                            </div>
                        </div>

                        <div class="pdpa-actions">
                            <a href="Default.aspx?logout=YES" class="portal-btn-outline">
                                <i class="fa fa-sign-out"></i>
                                <% If Request.Cookies("LANG") IsNot Nothing AndAlso String.Concat(Request.Cookies("LANG").Value).Trim().ToLower() = "en" Then %>
                                    Decline / Sign Out
                                <% Else %>
                                    ไม่ยินยอม / ออกจากระบบ
                                <% End If %>
                            </a>
                            <asp:Button ID="cmdSubmit" runat="server" Text="ยินยอมและเข้าสู่ระบบ" CssClass="login-submit-btn pdpa-submit-btn" />
                        </div>
                    </div>
                </div>
            </main>

            <!-- ==================== MODERN FOOTER ==================== -->
            <footer class="login-footer">
                <div class="login-footer-inner">
                    <% If Request.Cookies("LANG") IsNot Nothing AndAlso String.Concat(Request.Cookies("LANG").Value).Trim().ToLower() = "en" Then %>
                    <div>
                        <div class="login-footer-org">Office of Professional Experience Program, Faculty of Pharmaceutical Sciences, Chulalongkorn University</div>
                        <div>254 Phaya Thai Road, Pathumwan, Bangkok 10330 · Tel. 02-218-8450-1 · Fax. 02-218-8450</div>
                    </div>
                    <% Else %>
                    <div>
                        <div class="login-footer-org">หน่วยฝึกปฏิบัติงานวิชาชีพ คณะเภสัชศาสตร์ จุฬาลงกรณ์มหาวิทยาลัย</div>
                        <div>254 ถนนพญาไท เขตปทุมวัน กรุงเทพมหานคร 10330 · โทรศัพท์ 02-218-8450-1 · โทรสาร 02-218-8450</div>
                    </div>
                    <% End If %>
                    <div class="login-footer-meta">
                        <div><strong>Copyright &copy; 2018-2020</strong> <a href="http://www.tansomros.com" target="_blank" style="color: #008749;">tansomros</a>. All rights reserved.</div>
                        <div><strong>Version</strong> <asp:Label ID="lblVersion" runat="server" Text="4.0.0"></asp:Label> &nbsp;&middot;&nbsp; <strong>Release</strong> 2027.01.01</div>
                    </div>
                </div>
            </footer>

        </div>

        <!-- ==================== WARNING MODAL ==================== -->
        <div id="modal-warninginfo" class="modal fade login-modal login-modal-warning" role="dialog" data-backdrop="static" tabindex="-1">
            <div class="modal-dialog">
                <div class="modal-content">
                    <div class="modal-header">
                        <div class="login-modal-icon">
                            <i class="fa fa-exclamation-triangle"></i>
                        </div>
                        <button type="button" class="close" data-dismiss="modal" aria-hidden="true">&times;</button>
                    </div>
                    <div class="modal-body">
                        <h4><span id="spnTitleInfo"></span></h4>
                        <p><span id="spnMsgInfo"></span></p>
                        <button type="button" class="login-modal-close-btn" data-dismiss="modal">
                            <% If Request.Cookies("LANG") IsNot Nothing AndAlso String.Concat(Request.Cookies("LANG").Value).Trim().ToLower() = "en" Then %>
                                OK
                            <% Else %>
                                รับทราบ
                            <% End If %>
                        </button>
                    </div>
                </div>
            </div>
        </div>
    </form>
</body>
</html>
