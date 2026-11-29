<%@ Page Title="" Language="vb" AutoEventWireup="false" MasterPageFile="~/Site.Master" CodeBehind="ResultPage.aspx.vb" Inherits=".ResultPage" %>
<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" runat="server">
    <link rel="stylesheet" type="text/css" href="css/uidialog.css" />
    <link rel="stylesheet" type="text/css" href="css/student-achievement.css?v=12" />
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <div class="ach-page">
        <div class="res-stage">
            <div class="res-card res-card-<%= ResultVariant %>">
                <div class="res-card-accent"></div>
                <div class="res-card-body">
                    <div class="res-icon-ring">
                        <div class="res-icon-circle">
                            <i class="fa <%= ResultIconClass %>"></i>
                        </div>
                    </div>

                    <div class="res-badge">
                        <%= ResultBadgeText %>
                    </div>

                    <h2 class="res-title">
                        <asp:Label ID="lblMsg" runat="server" Text="บันทึกข้อมูลเรียบร้อย"></asp:Label>
                    </h2>

                    <p class="res-detail">
                        <asp:Label ID="lblDetail" runat="server" Text=""></asp:Label>
                    </p>

                    <div class="res-actions">
                        <asp:HyperLink ID="hlnkBack" runat="server" CssClass="ach-btn ach-btn-secondary">
                            <i class="fa fa-arrow-left"></i> ย้อนกลับ
                        </asp:HyperLink>

                        <% If ShowBioShortcut Then %>
                        <a href="<%= BioShortcutUrl %>" class="ach-btn ach-btn-secondary">
                            <i class="fa fa-user"></i> ดูข้อมูลประวัตินิสิต
                        </a>
                        <% End If %>

                        <asp:HyperLink ID="hlnkPrint" runat="server" CssClass="ach-btn ach-btn-primary" Target="_blank">
                            <i class="fa fa-print"></i> พิมพ์ประวัติ
                        </asp:HyperLink>

                        <% If Not hlnkBack.Visible AndAlso Not hlnkPrint.Visible Then %>
                        <a href="Home.aspx?actionType=h" class="ach-btn ach-btn-primary">
                            <i class="fa fa-home"></i> กลับหน้าแรก
                        </a>
                        <% End If %>
                    </div>
                </div>
                <div class="res-card-footer">
                    <i class="fa fa-shield"></i>
                    <span>หน่วยฝึกปฏิบัติงานวิชาชีพ คณะเภสัชศาสตร์ จุฬาลงกรณ์มหาวิทยาลัย</span>
                </div>
            </div>
        </div>
    </div>
</asp:Content>
