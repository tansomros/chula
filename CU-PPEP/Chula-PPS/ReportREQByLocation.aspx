<%@ Page Title="รายงานการรับนิสิตแต่ละแหล่งฝึก (Quota Report)" Language="vb" AutoEventWireup="false" MasterPageFile="~/Site.Master" CodeBehind="ReportREQByLocation.aspx.vb" Inherits=".ReportREQByLocation" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" runat="server">
    <link rel="stylesheet" type="text/css" href="css/student-achievement.css?v=15" />
    <link rel="stylesheet" type="text/css" href="css/ppep-preceptor.css?v=3" />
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
                        รายงานการรับนิสิตแต่ละแหล่งฝึก
                    </h1>
                    <p class="ach-hero-subtitle">
                        สรุปข้อมูลความต้องการรับนิสิตของแต่ละแหล่งฝึก แยกตามปีการศึกษาและประเภทแหล่งฝึก
                    </p>
                </div>
            </div>
        </div>

        <!-- ==================== REPORT CONDITION CARD ==================== -->
        <div class="prc-report-wrap">
            <div class="ach-card prc-filter-card">
                <div class="ach-card-header">
                    <h3 class="ach-card-title">
                        <i class="fa fa-filter"></i>
                        เลือกเงื่อนไขรายงาน <span class="prc-label-en">(Report Parameters)</span>
                    </h3>
                </div>
                <div class="ach-card-body">
                    <div class="row">
                        <div class="col-md-4 col-sm-5">
                            <div class="form-group">
                                <label class="prc-label" for="<%= ddlYear.ClientID %>">
                                    ปีการศึกษา <span class="prc-label-en">(Year)</span>
                                </label>
                                <asp:DropDownList ID="ddlYear" runat="server" CssClass="form-control select2"></asp:DropDownList>
                            </div>
                        </div>
                        <div class="col-md-8 col-sm-7">
                            <div class="form-group">
                                <label class="prc-label" for="<%= ddlType.ClientID %>">
                                    ประเภทแหล่งฝึก <span class="prc-label-en">(Site Category)</span>
                                </label>
                                <asp:DropDownList ID="ddlType" runat="server" CssClass="form-control select2"></asp:DropDownList>
                            </div>
                        </div>
                    </div>

                    <asp:Label ID="lblResult" runat="server" CssClass="prc-inline-alert prc-alert-warning"></asp:Label>
                </div>
                <div class="ach-card-footer">
                    <div class="prc-submit-bar">
                        <asp:Button ID="cmdView" runat="server" CssClass="ach-btn ach-btn-primary" Text="ดูรายงาน" />
                    </div>
                </div>
            </div>
        </div>

    </div>
</asp:Content>
