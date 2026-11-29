<%@ Page Title="รายงานการเลือกแหล่งฝึกของนิสิต" Language="vb" AutoEventWireup="false" MasterPageFile="~/Site.Master" CodeBehind="ReportStudentLocation.aspx.vb" Inherits=".ReportStudentLocation" %>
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
                <div class="ach-hero-icon prc-hero-icon-blue">
                    <i class="fa fa-area-chart"></i>
                </div>
                <div>
                    <h1 class="ach-hero-title">
                        รายงานการเลือกแหล่งฝึกของนิสิต
                    </h1>
                    <p class="ach-hero-subtitle">
                        เลือกปีการศึกษาและรายวิชา เพื่อเรียกดูรายงานการเลือกแหล่งฝึกของนิสิตในรูปแบบต่างๆ
                    </p>
                </div>
            </div>
        </div>

        <!-- ==================== FILTER & REPORT TYPE CARD ==================== -->
        <div class="ach-card prc-filter-card">
            <div class="ach-card-header">
                <h3 class="ach-card-title">
                    <i class="fa fa-filter"></i>
                    เลือกเงื่อนไขและรูปแบบรายงาน <span class="prc-label-en">(Report Parameters)</span>
                </h3>
            </div>
            <div class="ach-card-body">
                <div class="row">
                    <div class="col-md-3 col-sm-5">
                        <div class="form-group">
                            <label class="prc-label" for="<%= ddlYear.ClientID %>">
                                ปีการศึกษา <span class="prc-label-en">(Year)</span>
                            </label>
                            <asp:DropDownList ID="ddlYear" runat="server" CssClass="form-control select2" AutoPostBack="True"></asp:DropDownList>
                        </div>
                    </div>
                    <div class="col-md-9 col-sm-7">
                        <div class="form-group">
                            <label class="prc-label" for="<%= ddlCourse.ClientID %>">
                                รายวิชา <span class="prc-label-en">(Course)</span>
                            </label>
                            <asp:DropDownList ID="ddlCourse" runat="server" CssClass="form-control select2"></asp:DropDownList>
                        </div>
                    </div>
                </div>
                <div class="prc-toolbar-btns" style="margin-top: 4px;">
                    <asp:Button ID="cmdPrint1" runat="server" CssClass="ach-btn ach-btn-primary" Text="รายงานแบบที่ 1" />
                    <asp:Button ID="cmdPrint2" runat="server" CssClass="ach-btn prc-btn-blue-soft" Text="รายงานแบบที่ 2" />
                    <asp:Button ID="cmdPrint3" runat="server" CssClass="ach-btn prc-btn-emerald-soft" Text="รายงานแสดงทั้งปี" />
                </div>

                <div class="text-center">
                    <asp:UpdateProgress ID="UpdateProgress1" runat="server" DisplayAfter="0">
                        <ProgressTemplate>
                            <div class="prc-progress-bar">
                                <i class="fa fa-spinner fa-spin"></i> กำลังสร้างรายงาน...
                            </div>
                        </ProgressTemplate>
                    </asp:UpdateProgress>
                </div>

                <asp:Label ID="lblResult" runat="server" CssClass="prc-inline-alert prc-alert-info"
                    Text="ไม่มีข้อมูลการเลือกแหล่งฝึก"></asp:Label>
            </div>
        </div>

        <!-- ==================== REPORT VIEWER ==================== -->
        <asp:UpdatePanel ID="UpdatePanel1" runat="server">
            <ContentTemplate>
                <rsweb:ReportViewer ID="ReportViewer1" runat="server" Width="100%" Height="100%" ProcessingMode="Remote"
                    ShowParameterPrompts="False" ShowPrintButton="true" DocumentMapWidth="100%" ZoomMode="PageWidth">
                </rsweb:ReportViewer>
            </ContentTemplate>
        </asp:UpdatePanel>

    </div>
</asp:Content>
