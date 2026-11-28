<%@ Page Title="รายละเอียดข่าวประชาสัมพันธ์" Language="vb" AutoEventWireup="false" CodeBehind="News.aspx.vb" Inherits=".News" %>
<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="cc1" %>
<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml" lang="th">
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
    <meta http-equiv="X-UA-Compatible" content="IE=edge" />
    <meta name="viewport" content="width=device-width, initial-scale=1, maximum-scale=1, user-scalable=no" />
    <title>รายละเอียดข่าวประชาสัมพันธ์ — ระบบฐานข้อมูลการฝึกปฏิบัติงานวิชาชีพ คณะเภสัชศาสตร์ จุฬาลงกรณ์มหาวิทยาลัย</title>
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
    <form id="form1" name="form1" runat="server">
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
                        <a href="NewsAll.aspx" class="login-top-link">
                            <i class="fa fa-bullhorn"></i> ข่าวทั้งหมด
                        </a>
                        <a href="javascript:window.close();" class="login-top-link">
                            <i class="fa fa-times"></i> ปิดหน้านี้
                        </a>
                    </div>
                </div>
            </header>

            <!-- ==================== ARTICLE CONTENT ==================== -->
            <main class="newsdetail-main">
                <div class="newsdetail-breadcrumb">
                    <div class="newsdetail-crumb-links">
                        <a href="Default.aspx"><i class="fa fa-home"></i> หน้าหลัก</a>
                        <span>/</span>
                        <a href="NewsAll.aspx">ข่าวประชาสัมพันธ์ทั้งหมด</a>
                        <span>/</span>
                        <span>รายละเอียดประกาศ</span>
                    </div>
                    <button type="button" class="portal-btn-outline" onclick="window.print();">
                        <i class="fa fa-print"></i> พิมพ์ประกาศ
                    </button>
                </div>

                <article class="login-card login-card-pink">
                    <div class="newsdetail-header">
                        <div class="newsdetail-meta-row">
                            <span class="newsdetail-tag">
                                <i class="fa fa-bullhorn"></i> ข่าวประชาสัมพันธ์
                            </span>
                            <span class="newsdetail-date">
                                <i class="fa fa-calendar-o"></i>
                                วันที่ประกาศ: <asp:Label ID="lblDate" runat="server"></asp:Label>
                            </span>
                        </div>
                        <h1 class="newsdetail-title">
                            <asp:Label ID="lblTitle" runat="server"></asp:Label>
                        </h1>
                    </div>

                    <div class="newsdetail-body">
                        <asp:Label ID="lblContent" runat="server"></asp:Label>
                    </div>

                    <div class="newsdetail-footer">
                        <a href="NewsAll.aspx" class="portal-btn-outline">
                            <i class="fa fa-arrow-left"></i> ดูข่าวประชาสัมพันธ์ทั้งหมด
                        </a>
                        <a href="Default.aspx" class="portal-btn-outline">
                            <i class="fa fa-home"></i> กลับหน้าหลักระบบ
                        </a>
                    </div>
                </article>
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
    </form>
</body>
</html>
