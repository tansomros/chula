<%@ Page Title="Home Page" Language="vb" AutoEventWireup="false" CodeBehind="Default.aspx.vb" Inherits="._Default" %>
    <!DOCTYPE html>
    <html xmlns="http://www.w3.org/1999/xhtml" lang="th">

    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
        <meta http-equiv="X-UA-Compatible" content="IE=edge" />
        <meta name="viewport" content="width=device-width, initial-scale=1, maximum-scale=1, user-scalable=no" />
        <title>ระบบฐานข้อมูลการฝึกปฏิบัติงานวิชาชีพ คณะเภสัชศาสตร์ จุฬาลงกรณ์มหาวิทยาลัย</title>
        <link rel="icon" href="favicon.ico" type="image/x-icon" />
        <link rel="shortcut icon" href="favicon.ico" type="image/x-icon" />

        <link rel="preconnect" href="https://fonts.googleapis.com" />
        <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin="anonymous" />
        <link
            href="https://fonts.googleapis.com/css2?family=K2D:wght@300;400;500;600;700&family=Sarabun:wght@400;500;600;700&display=swap"
            rel="stylesheet" />

        <link rel="stylesheet" href="components/bootstrap/dist/css/bootstrap.min.css?v=2" />
        <link rel="stylesheet" href="components/font-awesome/css/font-awesome.min.css?v=2" />
        <link rel="stylesheet" href="css/ppep-default.css?v=4" />

        <script src="components/jquery/dist/jquery.min.js"></script>
        <script src="components/bootstrap/dist/js/bootstrap.min.js"></script>

        <script type="text/javascript">
            function openModals(sender, title, message) {
                $("#spnTitle").text(title);
                $("#spnMsg").text(message);
                $('#modalPopUp').modal('show');
                if (sender && $(sender).prop('href')) {
                    $('#btnConfirm').attr('onclick', "$('#modalPopUp').modal('hide');setTimeout(function(){" + $(sender).prop('href') + "}, 50);");
                }
                return false;
            }
        </script>
    </head>

    <body>
        <form id="form2" name="form1" runat="server">
            <asp:ScriptManager ID="ScriptManager2" runat="server"></asp:ScriptManager>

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
                            <a href="#news-section" class="login-top-link">
                                <i class="fa fa-bullhorn"></i> ข่าวประกาศ
                            </a>
                            <a href="ForgotPassword.aspx" class="login-top-link">
                                <i class="fa fa-key"></i> ลืมรหัสผ่าน
                            </a>
                        </div>
                    </div>
                </header>

                <!-- ==================== MAIN PORTAL CONTENT ==================== -->
                <main class="login-main">
                    <div class="login-grid">

                        <!-- LEFT COLUMN: Login + Online Users + Browser -->
                        <div class="login-col-left">

                            <!-- Modern Sign-In Card -->
                            <div class="login-card login-card-green">
                                <div class="login-auth-head">
                                    <div class="login-auth-emblem">
                                        <i class="fa fa-lock"></i>
                                    </div>
                                    <div>
                                        <h1 class="login-auth-title">เข้าสู่ระบบ (PPEP Login)</h1>
                                        <p class="login-auth-desc">ลงชื่อเข้าใช้งานสำหรับนิสิต อาจารย์ แหล่งฝึก
                                            และเจ้าหน้าที่</p>
                                    </div>
                                </div>

                                <div class="login-auth-body">
                                    <div class="login-field">
                                        <label for="<%= txtUserName.ClientID %>">ชื่อผู้ใช้งาน (Username)</label>
                                        <div class="login-input-wrap">
                                            <i class="fa fa-user-o login-input-icon"></i>
                                            <asp:TextBox ID="txtUserName" runat="server"
                                                CssClass="form-control login-input" ToolTip="Username"
                                                placeholder="ระบุชื่อผู้ใช้งาน / รหัสนิสิต"></asp:TextBox>
                                        </div>
                                    </div>

                                    <div class="login-field">
                                        <label for="<%= txtPassword.ClientID %>">รหัสผ่าน (Password)</label>
                                        <div class="login-input-wrap">
                                            <i class="fa fa-lock login-input-icon"></i>
                                            <asp:TextBox ID="txtPassword" runat="server"
                                                CssClass="form-control login-input" TextMode="Password"
                                                ToolTip="Password" placeholder="ระบุรหัสผ่าน"></asp:TextBox>
                                            <button type="button" class="login-pw-toggle" id="btnTogglePassword"
                                                title="แสดง/ซ่อนรหัสผ่าน" aria-label="Toggle password visibility">
                                                <i class="fa fa-eye"></i>
                                            </button>
                                        </div>
                                    </div>

                                    <asp:Button ID="cmdLogin" runat="server" Text="เข้าสู่ระบบ (Login)"
                                        CssClass="login-submit-btn" />

                                    <div class="login-auth-footer">
                                        <a href="ForgotPassword.aspx" class="login-forgot-link">
                                            <i class="fa fa-question-circle-o"></i> ลืมรหัสผ่าน?
                                        </a>
                                        <span class="login-help-hint">
                                            <i class="fa fa-shield"></i> Secure Portal
                                        </span>
                                    </div>
                                </div>
                            </div>

                            <!-- Online Users Card -->
                            <div class="login-card login-card-blue">
                                <div class="login-card-header">
                                    <div class="login-card-header-left">
                                        <span class="login-card-icon login-card-icon-blue">
                                            <i class="fa fa-users"></i>
                                        </span>
                                        <div>
                                            <h3 class="login-card-title">ผู้ใช้งานออนไลน์</h3>
                                            <div class="login-card-sub">สถานะการใช้งานระบบขณะนี้</div>
                                        </div>
                                    </div>
                                    <span class="login-live-pill">
                                        <span class="login-live-dot"></span>
                                        <asp:Label ID="lblUserOnlineCount" runat="server" Text="0"></asp:Label> คน
                                    </span>
                                </div>
                                <div class="login-card-body">
                                    <div class="login-online-body">
                                        <asp:Label ID="lblOnline" runat="server"></asp:Label>
                                    </div>
                                </div>
                            </div>

                            <!-- Recommended Browser Compact Card -->
                            <a href="http://www.google.com/intl/th/chrome/" target="_blank" class="login-browser-card">
                                <div class="login-browser-left">
                                    <img src="images/Google_Chrome_icon.png" alt="Google Chrome" />
                                    <div>
                                        <div class="login-browser-title">Web Browser Recommended</div>
                                        <div class="login-browser-sub">แนะนำใช้งานผ่าน Google Chrome
                                            เพื่อการแสดงผลที่ดีที่สุด</div>
                                    </div>
                                </div>
                                <span class="login-browser-cta">
                                    <i class="fa fa-download"></i> Chrome
                                </span>
                            </a>

                        </div>

                        <!-- RIGHT COLUMN: Carousel Showcase + Announcement News -->
                        <div class="login-col-right">

                            <!-- Image Carousel Showcase -->
                            <div class="login-carousel-card">
                                <div id="carousel-example-generic" class="carousel slide" data-ride="carousel"
                                    data-interval="5500">
                                    <ol class="carousel-indicators">
                                        <li data-target="#carousel-example-generic" data-slide-to="0" class="active">
                                        </li>
                                        <li data-target="#carousel-example-generic" data-slide-to="1"></li>
                                        <li data-target="#carousel-example-generic" data-slide-to="2"></li>
                                    </ol>
                                    <div class="carousel-inner">
                                        <div class="item active">
                                            <img src="slide/slide-01.png" alt="Chula-PPEP Slide 1" />
                                        </div>
                                        <div class="item">
                                            <img src="slide/slide-02.png" alt="Chula-PPEP Slide 2" />
                                        </div>
                                        <div class="item">
                                            <img src="slide/slide-03.png" alt="Chula-PPEP Slide 3" />
                                        </div>
                                    </div>
                                    <a class="left carousel-control" href="#carousel-example-generic" data-slide="prev"
                                        aria-label="Previous slide">
                                        <span class="login-slide-arrow"><i class="fa fa-angle-left"></i></span>
                                    </a>
                                    <a class="right carousel-control" href="#carousel-example-generic" data-slide="next"
                                        aria-label="Next slide">
                                        <span class="login-slide-arrow"><i class="fa fa-angle-right"></i></span>
                                    </a>
                                </div>
                            </div>

                            <!-- Announcement News Card -->
                            <div class="login-card login-card-pink" id="news-section">
                                <div class="login-card-header">
                                    <div class="login-card-header-left">
                                        <span class="login-card-icon login-card-icon-pink">
                                            <i class="fa fa-bullhorn"></i>
                                        </span>
                                        <div>
                                            <h2 class="login-card-title">ข่าวประกาศประชาสัมพันธ์</h2>
                                            <div class="login-card-sub">ประกาศสำคัญ กำหนดการ
                                                และเอกสารล่าสุดจากหน่วยฝึกปฏิบัติงานวิชาชีพ</div>
                                        </div>
                                    </div>
                                    <asp:HyperLink ID="HyperLink2" runat="server" CssClass="login-news-all-btn"
                                        NavigateUrl="NewsAll.aspx" Target="_blank">
                                        อ่านข่าวทั้งหมด <i class="fa fa-angle-right"></i>
                                    </asp:HyperLink>
                                </div>

                                <div class="login-card-body login-card-body-flush" id="chat-box">
                                    <asp:GridView ID="grdData" runat="server" CssClass="login-news-gridview"
                                        CellPadding="0" GridLines="None" AutoGenerateColumns="False" Width="100%"
                                        DataKeyNames="NewsID" ShowHeader="False">
                                        <Columns>
                                            <asp:TemplateField>
                                                <ItemTemplate>
                                                    <div class="login-news-item">
                                                        <div class="login-news-thumb">
                                                            <asp:Image ID="imgNews" runat="server"
                                                                CssClass="login-news-img" />
                                                        </div>
                                                        <div class="login-news-content">
                                                            <asp:HyperLink ID="hlnkNews" runat="server"
                                                                CssClass="login-news-link" Target="_blank">
                                                                [hlnkNews]</asp:HyperLink>
                                                            <div class="login-news-meta">
                                                                <span class="login-news-type"></span>
                                                                <span class="login-news-date">
                                                                    <i class="fa fa-calendar-o"></i>
                                                                    <asp:Label ID="Label1" runat="server"
                                                                        Text='<%# DisplayDateTH(DataBinder.Eval(Container.DataItem, "NewsDate")) %>'>
                                                                    </asp:Label>
                                                                </span>
                                                            </div>
                                                            <asp:Label ID="lblShortNews" runat="server"
                                                                CssClass="login-news-excerpt" Text=""></asp:Label>
                                                        </div>
                                                        <span class="login-news-chevron" aria-hidden="true">
                                                            <i class="fa fa-angle-right"></i>
                                                        </span>
                                                    </div>
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                        </Columns>
                                    </asp:GridView>
                                </div>
                            </div>

                        </div>
                    </div>
                </main>

                <!-- ==================== MODERN FOOTER ==================== -->
                <footer class="login-footer">
                    <div class="login-footer-inner">
                        <div>
                            <div class="login-footer-org">หน่วยฝึกปฏิบัติงานวิชาชีพ คณะเภสัชศาสตร์ จุฬาลงกรณ์มหาวิทยาลัย
                            </div>
                            <div>254 ถนนพญาไท เขตปทุมวัน กรุงเทพมหานคร 10330 · โทรศัพท์ 02-218-8450-1 · โทรสาร
                                02-218-8450</div>
                        </div>
                        <div class="login-footer-meta">
                            <div><strong>Copyright &copy; 2018</strong> All rights reserved. Designed and developed by
                                <strong>Big Lion Team</strong>.</div>
                            <div><strong>Version</strong>
                                <asp:Label ID="lblVersion" runat="server" Text="4.0.0"></asp:Label> &nbsp;&middot;&nbsp;
                                <strong>Release</strong> 2027.01.01
                            </div>
                        </div>
                    </div>
                </footer>

            </div>

            <!-- ==================== ALERT MODAL ==================== -->
            <div id="modalPopUp" class="modal fade login-modal" role="dialog" tabindex="-1">
                <div class="modal-dialog">
                    <div class="modal-content">
                        <div class="modal-header">
                            <div class="login-modal-icon">
                                <i class="fa fa-exclamation-triangle"></i>
                            </div>
                            <button type="button" class="close" data-dismiss="modal" aria-hidden="true">&times;</button>
                        </div>
                        <div class="modal-body">
                            <h4><span id="spnTitle"></span></h4>
                            <p><span id="spnMsg"></span></p>
                            <button type="button" class="login-modal-close-btn"
                                data-dismiss="modal">ปิดหน้าต่าง</button>
                        </div>
                    </div>
                </div>
            </div>
        </form>

        <script type="text/javascript">
            (function () {
                // Password visibility toggle
                var pwBtn = document.getElementById('btnTogglePassword');
                var pwInput = document.getElementById('<%= txtPassword.ClientID %>');
                var loginBtn = document.getElementById('<%= cmdLogin.ClientID %>');

                if (pwBtn && pwInput) {
                    pwBtn.addEventListener('click', function () {
                        var isPw = pwInput.getAttribute('type') === 'password';
                        pwInput.setAttribute('type', isPw ? 'text' : 'password');
                        var icon = pwBtn.querySelector('i');
                        if (icon) {
                            icon.className = isPw ? 'fa fa-eye-slash' : 'fa fa-eye';
                        }
                        pwInput.focus();
                    });

                    // Replace legacy IE onkeydown (document.forms[0].all) with cross-browser Enter-to-login
                    pwInput.removeAttribute('onkeydown');
                    pwInput.addEventListener('keydown', function (e) {
                        if (e.key === 'Enter' || e.keyCode === 13) {
                            e.preventDefault();
                            if (loginBtn) loginBtn.click();
                        }
                    });
                }

                // Enhance News rows with file-type badges & full-row click
                try {
                    var newsItems = document.querySelectorAll('.login-news-item');
                    for (var n = 0; n < newsItems.length; n++) {
                        (function (row) {
                            var img = row.querySelector('.login-news-img');
                            var badge = row.querySelector('.login-news-type');
                            var link = row.querySelector('.login-news-link');
                            var src = (img && img.getAttribute('src') ? img.getAttribute('src') : '').toLowerCase();
                            if (badge) {
                                if (src.indexOf('pdf') !== -1) {
                                    badge.textContent = 'เอกสาร PDF';
                                    badge.className = 'login-news-type login-news-type-pdf';
                                } else if (src.indexOf('www') !== -1) {
                                    badge.textContent = 'ลิงก์ภายนอก';
                                    badge.className = 'login-news-type login-news-type-url';
                                } else if (src.indexOf('word') !== -1) {
                                    badge.textContent = 'เอกสาร Word';
                                    badge.className = 'login-news-type login-news-type-doc';
                                } else if (src.indexOf('xls') !== -1) {
                                    badge.textContent = 'ไฟล์ Excel';
                                    badge.className = 'login-news-type login-news-type-xls';
                                } else if (src.indexOf('ppt') !== -1) {
                                    badge.textContent = 'สไลด์นำเสนอ';
                                    badge.className = 'login-news-type login-news-type-ppt';
                                } else {
                                    badge.textContent = 'ข่าวประกาศ';
                                    badge.className = 'login-news-type login-news-type-news';
                                }
                            }
                            if (link && link.href) {
                                row.addEventListener('click', function (e) {
                                    if (e.target && e.target.closest('a')) return;
                                    window.open(link.href, link.target || '_blank');
                                });
                            }
                        })(newsItems[n]);
                    }
                } catch (e) { }
            })();
        </script>
    </body>

    </html>