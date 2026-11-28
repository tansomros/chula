<%@ Page Title="รายชื่อนิสิตที่เข้ามาฝึกปฏิบัติวิชาชีพ (Internship Student List)" Language="vb" AutoEventWireup="false" MasterPageFile="~/Site.Master" CodeBehind="ResultProceptor.aspx.vb" Inherits=".ResultProceptor" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" runat="server">
    <link rel="stylesheet" type="text/css" href="css/student-achievement.css?v=15" />
    <link rel="stylesheet" type="text/css" href="css/ppep-preceptor.css?v=1" />
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <div class="ach-page">

        <!-- ==================== HERO HEADER ==================== -->
        <div class="ach-hero">
            <div class="ach-hero-left">
                <div class="ach-hero-icon">
                    <i class="fa fa-users"></i>
                </div>
                <div>
                    <h1 class="ach-hero-title">
                        Internship Student List
                    </h1>
                    <p class="ach-hero-subtitle">
                        รายชื่อนิสิตที่เข้ามาฝึกปฏิบัติวิชาชีพ &middot; ค้นหาและพิมพ์ประวัตินิสิตตามปีการศึกษา แหล่งฝึก ผลัดฝึก และรายวิชา
                    </p>
                </div>
            </div>
        </div>

        <!-- ==================== FILTER CARD ==================== -->
        <div class="ach-card prc-filter-card">
            <div class="ach-card-header">
                <h3 class="ach-card-title">
                    <i class="fa fa-filter"></i>
                    เลือกเงื่อนไข <span class="prc-label-en">(Select Filter)</span>
                </h3>
            </div>
            <div class="ach-card-body">
                <div class="row">
                    <div class="col-md-3 col-sm-6">
                        <div class="form-group">
                            <label class="prc-label" for="<%= ddlYear.ClientID %>">
                                ปีการศึกษา <span class="prc-label-en">(Year)</span>
                            </label>
                            <asp:DropDownList ID="ddlYear" runat="server" CssClass="form-control select2" AutoPostBack="True">
                            </asp:DropDownList>
                        </div>
                    </div>
                    <div class="col-md-5 col-sm-6">
                        <div class="form-group">
                            <label class="prc-label" for="<%= ddlLocation.ClientID %>">
                                แหล่งฝึก <span class="prc-label-en">(Site)</span>
                            </label>
                            <asp:DropDownList ID="ddlLocation" runat="server" CssClass="form-control select2" AutoPostBack="True">
                            </asp:DropDownList>
                        </div>
                    </div>
                    <div class="col-md-4 col-sm-12">
                        <div class="form-group">
                            <label class="prc-label" for="<%= ddlPhase.ClientID %>">
                                ผลัดฝึก <span class="prc-label-en">(Batch)</span>
                            </label>
                            <asp:DropDownList ID="ddlPhase" runat="server" CssClass="form-control select2" AutoPostBack="True">
                            </asp:DropDownList>
                        </div>
                    </div>
                </div>
                <div class="row">
                    <div class="col-md-9 col-sm-8">
                        <div class="form-group">
                            <label class="prc-label" for="<%= ddlSubject.ClientID %>">
                                รายวิชา <span class="prc-label-en">(Course)</span>
                            </label>
                            <asp:DropDownList ID="ddlSubject" runat="server" CssClass="form-control select2" AutoPostBack="True">
                            </asp:DropDownList>
                        </div>
                    </div>
                    <div class="col-md-3 col-sm-4">
                        <div class="prc-filter-actions">
                            <asp:Button ID="cmdFind" runat="server" Text="ค้นหา" CssClass="ach-btn ach-btn-primary" />
                        </div>
                    </div>
                </div>

                <div class="text-center">
                    <asp:UpdateProgress ID="UpdateProgress1" runat="server" DisplayAfter="0">
                        <ProgressTemplate>
                            <div class="prc-progress-bar">
                                <i class="fa fa-spinner fa-spin"></i>
                                กำลังโหลดข้อมูล... / Loading...
                            </div>
                        </ProgressTemplate>
                    </asp:UpdateProgress>
                </div>
            </div>
        </div>

        <!-- ==================== STUDENT LIST CARD ==================== -->
        <div class="ach-card">
            <div class="ach-card-header">
                <h3 class="ach-card-title">
                    <i class="fa fa-list-alt"></i>
                    รายชื่อนิสิต <span class="prc-label-en">(Student List)</span>
                </h3>
                <% If grdData.Visible AndAlso grdData.Rows.Count > 0 Then %>
                <span class="ach-count-pill">
                    <i class="fa fa-user"></i>
                    <strong><%= grdData.Rows.Count.ToString("#,##0") %></strong>
                </span>
                <% End If %>
            </div>
            <div class="ach-card-body">
                <div class="prc-grid-wrap">
                    <asp:GridView ID="grdData" runat="server" CellPadding="0" GridLines="None"
                        AutoGenerateColumns="False" Width="100%" DataKeyNames="Student_ID"
                        CssClass="table prc-grid">
                        <RowStyle CssClass="prc-grid-row" HorizontalAlign="Center" />
                        <AlternatingRowStyle CssClass="prc-grid-alt" HorizontalAlign="Center" />
                        <HeaderStyle CssClass="prc-grid-header" Font-Bold="False" HorizontalAlign="Center" VerticalAlign="Middle" />
                        <Columns>
                            <asp:BoundField HeaderText="No.">
                                <HeaderStyle HorizontalAlign="Center" Width="54px" />
                                <ItemStyle HorizontalAlign="Center" VerticalAlign="Middle" Width="54px" />
                            </asp:BoundField>
                            <asp:BoundField DataField="Student_Code" HeaderText="รหัสนิสิต (ID)">
                                <HeaderStyle HorizontalAlign="Center" Width="120px" />
                                <ItemStyle HorizontalAlign="Center" VerticalAlign="Middle" Width="120px" CssClass="prc-col-code" />
                            </asp:BoundField>
                            <asp:BoundField HeaderText="ชื่อ-สกุลนิสิต (Name)" DataField="StudentName">
                                <HeaderStyle HorizontalAlign="Left" />
                                <ItemStyle HorizontalAlign="Left" VerticalAlign="Middle" CssClass="prc-col-name" />
                            </asp:BoundField>
                            <asp:BoundField DataField="SubjectName" HeaderText="รายวิชา (Course)">
                                <HeaderStyle HorizontalAlign="Left" />
                                <ItemStyle HorizontalAlign="Left" VerticalAlign="Middle" />
                            </asp:BoundField>
                            <asp:BoundField HeaderText="ผลัดฝึก (Batch)" DataField="TimePhaseName">
                                <HeaderStyle HorizontalAlign="Center" Width="110px" />
                                <ItemStyle HorizontalAlign="Center" VerticalAlign="Middle" Width="110px" />
                            </asp:BoundField>
                            <asp:BoundField HeaderText="วันที่ฝึกปฏิบัติ (Date)" DataField="TimePhaseDesc">
                                <HeaderStyle HorizontalAlign="Center" />
                                <ItemStyle HorizontalAlign="Center" VerticalAlign="Middle" />
                            </asp:BoundField>
                            <asp:BoundField HeaderText="ประวัติ (Bio)">
                                <HeaderStyle HorizontalAlign="Center" Width="80px" />
                                <ItemStyle HorizontalAlign="Center" VerticalAlign="Middle" Width="80px" CssClass="prc-col-print" />
                            </asp:BoundField>
                        </Columns>
                        <FooterStyle BackColor="#f8fafc" Font-Bold="True" ForeColor="#334155" />
                        <PagerStyle CssClass="dc_pagination dc_paginationC dc_paginationC11" HorizontalAlign="Center" />
                        <SelectedRowStyle BackColor="#ebfaf2" Font-Bold="False" ForeColor="#0f172a" />
                        <EditRowStyle BackColor="#eff6ff" />
                    </asp:GridView>
                </div>
                <% If Not grdData.Visible OrElse grdData.Rows.Count = 0 Then %>
                <div class="prc-inline-alert prc-alert-info" style="margin-top: 0;">
                    <i class="fa fa-info-circle"></i>
                    ไม่พบรายชื่อนิสิตตามเงื่อนไขที่เลือก / No students found for the selected criteria.
                </div>
                <% End If %>

                <asp:Label ID="lblResult" runat="server" CssClass="prc-inline-alert prc-alert-warning"
                    Text="ยังไม่ได้รับคัดเลือกแหล่งฝึกให้"></asp:Label>
            </div>
        </div>

    </div>
</asp:Content>
