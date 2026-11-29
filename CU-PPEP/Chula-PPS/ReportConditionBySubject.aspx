<%@ Page Title="รายงานสรุปผลการประเมิน (Report)" Language="vb" AutoEventWireup="false" MasterPageFile="~/Site.Master" CodeBehind="ReportConditionBySubject.aspx.vb" Inherits=".ReportConditionBySubject" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" runat="server">
    <link rel="stylesheet" type="text/css" href="css/student-achievement.css?v=15" />
    <link rel="stylesheet" type="text/css" href="css/ppep-preceptor.css?v=1" />
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <div class="ach-page">

        <!-- ==================== HERO HEADER ==================== -->
        <div class="ach-hero">
            <div class="ach-hero-left">
                <div class="ach-hero-icon prc-hero-icon-blue">
                    <i class="fa fa-bar-chart"></i>
                </div>
                <div>
                    <h1 class="ach-hero-title">
                        <asp:Label ID="lblReportHeader" runat="server" Text="Evaluation Report"></asp:Label>
                    </h1>
                    <p class="ach-hero-subtitle">
                        <asp:Label ID="lblSubheading" runat="server" Text="เลือกปีการศึกษาและรายวิชาเพื่อส่งออกรายงานสรุปผลการประเมิน"></asp:Label>
                    </p>
                </div>
            </div>
        </div>

        <!-- ==================== REPORT CONDITION CARD ==================== -->
        <div class="prc-report-wrap">
            <div class="ach-card prc-filter-card">
                <div class="ach-card-header">
                    <h3 class="ach-card-title">
                        <i class="fa fa-file-excel-o"></i>
                        เงื่อนไขการออกรายงาน <span class="prc-label-en">(Report Parameters)</span>
                    </h3>
                </div>
                <div class="ach-card-body">
                    <div class="row">
                        <div class="col-md-4 col-sm-5">
                            <div class="form-group">
                                <label class="prc-label" for="<%= ddlYear.ClientID %>">
                                    ปีการศึกษา <span class="prc-label-en">(Year)</span>
                                </label>
                                <asp:DropDownList ID="ddlYear" runat="server" CssClass="form-control select2" AutoPostBack="True">
                                </asp:DropDownList>
                            </div>
                        </div>
                        <div class="col-md-8 col-sm-7">
                            <div class="form-group">
                                <label class="prc-label" for="<%= ddlCourse.ClientID %>">
                                    รายวิชา <span class="prc-label-en">(Course)</span>
                                </label>
                                <asp:DropDownList ID="ddlCourse" runat="server" CssClass="form-control select2">
                                </asp:DropDownList>
                            </div>
                        </div>
                    </div>

                    <div class="prc-report-hint">
                        <i class="fa fa-info-circle"></i>
                        <div>
                            เลือกปีการศึกษาและรายวิชาที่ต้องการ แล้วกดปุ่ม <strong>Export</strong> เพื่อดาวน์โหลดไฟล์รายงานในรูปแบบ Excel (.xls)
                        </div>
                    </div>

                    <asp:Label ID="lblResult" runat="server" CssClass="prc-inline-alert prc-alert-warning"
                        Text="ไม่มีข้อมูลการเลือกแหล่งฝึก"></asp:Label>
                </div>
                <div class="ach-card-footer">
                    <div class="prc-submit-bar">
                        <asp:Button ID="cmdExport" runat="server" CssClass="ach-btn ach-btn-primary" Text="Export Excel" />
                    </div>
                </div>
            </div>
        </div>

    </div>
</asp:Content>
