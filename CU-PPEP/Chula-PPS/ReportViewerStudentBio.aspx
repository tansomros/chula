<%@ Page Title="รายงานเอกสาร PDF (Report Viewer)" Language="vb" AutoEventWireup="false" MasterPageFile="~/Site.Master" CodeBehind="ReportViewerStudentBio.aspx.vb" Inherits=".ReportViewerStudentBio" %>
<%@ Register assembly="Microsoft.ReportViewer.WebForms, Version=11.0.0.0, Culture=neutral, PublicKeyToken=89845dcd8080cc91" namespace="Microsoft.Reporting.WebForms" tagprefix="rsweb" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" runat="server">
    <link rel="stylesheet" type="text/css" href="css/student-achievement.css?v=15" />
    <link rel="stylesheet" type="text/css" href="css/ppep-preceptor.css?v=3" />
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <div class="ach-page">

        <!-- ==================== HERO HEADER ==================== -->
        <div class="ach-hero">
            <div class="ach-hero-left">
                <div class="ach-hero-icon prc-hero-icon-pdf">
                    <i class="fa fa-file-pdf-o"></i>
                </div>
                <div>
                    <h1 class="ach-hero-title">
                        <asp:Label ID="lblReportTitle" runat="server" Text="พิมพ์ประวัตินิสิต (Student Profile)"></asp:Label>
                        <span class="prc-pdf-badge">
                            <i class="fa fa-file-pdf-o"></i> PDF
                        </span>
                    </h1>
                    <p class="ach-hero-subtitle">
                        ตัวอย่างเอกสารรายงาน PDF &middot; สามารถพิมพ์ ดาวน์โหลด หรือเปิดดูแบบเต็มหน้าจอได้ทันที
                    </p>
                </div>
            </div>
            <div class="ach-hero-actions">
                <a href="ReportStudentBioView.aspx" target="_blank" class="ach-btn ach-btn-primary">
                    <i class="fa fa-external-link"></i> เปิดในแท็บใหม่ / Open PDF
                </a>
                <button type="button" id="btnPdfBack" class="ach-btn ach-btn-secondary">
                    <i class="fa fa-arrow-left"></i> ย้อนกลับ / Back
                </button>
            </div>
        </div>

        <!-- ==================== BROWSER WARNING PANEL ==================== -->
        <asp:Panel ID="Panel1" runat="server">
            <div class="prc-pdf-browser-warn">
                <div class="prc-pdf-browser-warn-icon">
                    <i class="fa fa-exclamation-triangle"></i>
                </div>
                <h4>เบราว์เซอร์นี้ไม่รองรับการแสดงผลรายงาน / Unsupported Browser</h4>
                <p>
                    Browser นี้ไม่สนับสนุนระบบแสดงผลรายงาน กรุณาเปลี่ยนไปใช้ <strong>Google Chrome</strong> เพื่อประสิทธิภาพของรายงาน ขออภัยในความไม่สะดวก
                </p>
                <p>
                    This browser does not support displaying reports. Please switch to <strong>Google Chrome</strong> for optimal report viewing. Sorry for the inconvenience.
                </p>
            </div>
        </asp:Panel>

        <!-- ==================== PDF VIEWER CARD ==================== -->
        <div id="pdfViewerCard" class="prc-pdf-card">
            <div class="prc-pdf-toolbar">
                <div class="prc-pdf-toolbar-left">
                    <span id="pdfStatusDot" class="prc-pdf-status-dot is-loading"></span>
                    <div>
                        <div class="prc-pdf-toolbar-title">ตัวอย่างเอกสารรายงาน (Document Preview)</div>
                        <div id="pdfStatusText" class="prc-pdf-toolbar-sub">กำลังโหลดไฟล์ PDF... / Loading PDF document...</div>
                    </div>
                </div>
                <div class="prc-pdf-toolbar-actions">
                    <button type="button" id="btnReloadPdf" class="prc-pdf-tool-btn" title="โหลดเอกสารใหม่ / Reload">
                        <i class="fa fa-refresh"></i> โหลดใหม่
                    </button>
                    <button type="button" id="btnToggleFullscreen" class="prc-pdf-tool-btn" title="ขยายเต็มหน้าจอ / Fullscreen">
                        <i class="fa fa-expand"></i> เต็มหน้าจอ
                    </button>
                    <a href="ReportStudentBioView.aspx" target="_blank" class="prc-pdf-tool-btn" title="เปิดไฟล์ PDF ในแท็บใหม่ / Open in New Tab">
                        <i class="fa fa-download"></i> เปิด/ดาวน์โหลด
                    </a>
                </div>
            </div>

            <div class="prc-pdf-stage">
                <div id="pdfLoader" class="prc-pdf-loader">
                    <div class="prc-pdf-spinner"></div>
                    <div class="prc-pdf-loader-text">กำลังสร้างเอกสาร PDF...</div>
                    <div class="prc-pdf-loader-sub">Generating PDF report preview, please wait</div>
                </div>
                <iframe id="pdfFrame" src="ReportStudentBioView.aspx" class="prc-pdf-frame" title="พิมพ์ประวัตินิสิต"></iframe>
            </div>
        </div>

        <!-- Preserved ReportViewer server control for code-behind compatibility -->
        <div style="display: none;">
            <rsweb:ReportViewer ID="ReportViewer1" runat="server" Width="100%" Height="100%" ProcessingMode="Remote"
                ShowParameterPrompts="False" ShowPrintButton="true" BackColor="White" DocumentMapWidth="100%" ZoomMode="PageWidth">
            </rsweb:ReportViewer>
        </div>

    </div>

    <script type="text/javascript">
        $(function () {
            var $frame = $('#pdfFrame');
            var $loader = $('#pdfLoader');
            var $dot = $('#pdfStatusDot');
            var $statusText = $('#pdfStatusText');
            var $card = $('#pdfViewerCard');
            var $btnExpand = $('#btnToggleFullscreen');

            function markLoaded() {
                $loader.addClass('is-hidden');
                $dot.removeClass('is-loading');
                $statusText.text('เอกสารพร้อมใช้งาน · สามารถพิมพ์หรือบันทึกได้จากแถบ PDF ด้านล่าง');
            }

            function markLoading() {
                $loader.removeClass('is-hidden');
                $dot.addClass('is-loading');
                $statusText.text('กำลังโหลดไฟล์ PDF... / Loading PDF document...');
            }

            $frame.on('load', function () {
                markLoaded();
            });

            // Fallback in case browser PDF plugin suppresses iframe load event
            setTimeout(markLoaded, 4500);

            $('#btnReloadPdf').on('click', function () {
                markLoading();
                var baseSrc = 'ReportStudentBioView.aspx';
                $frame.attr('src', baseSrc + '?_r=' + new Date().getTime());
                setTimeout(markLoaded, 4500);
            });

            $btnExpand.on('click', function () {
                var expanded = $card.toggleClass('is-expanded').hasClass('is-expanded');
                $('body').css('overflow', expanded ? 'hidden' : '');
                if (expanded) {
                    $btnExpand.html('<i class="fa fa-compress"></i> ย่อหน้าจอ');
                } else {
                    $btnExpand.html('<i class="fa fa-expand"></i> เต็มหน้าจอ');
                }
            });

            $(document).on('keydown', function (e) {
                if (e.key === 'Escape' && $card.hasClass('is-expanded')) {
                    $btnExpand.trigger('click');
                }
            });

            $('#btnPdfBack').on('click', function () {
                if (window.history.length > 1) {
                    window.history.back();
                } else {
                    window.close();
                }
            });
        });
    </script>
</asp:Content>
