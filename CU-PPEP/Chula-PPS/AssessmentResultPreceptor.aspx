<%@ Page Title="ผลการประเมิน (Assessment Results)" Language="vb" AutoEventWireup="false" MasterPageFile="~/Site.Master" CodeBehind="AssessmentResultPreceptor.aspx.vb" Inherits=".AssessmentResultPreceptor" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" runat="server">
    <link rel="stylesheet" type="text/css" href="css/student-achievement.css?v=15" />
    <link rel="stylesheet" type="text/css" href="css/ppep-preceptor.css?v=1" />
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <div class="ach-page">

        <!-- ==================== HERO HEADER ==================== -->
        <div class="ach-hero">
            <div class="ach-hero-left">
                <div class="ach-hero-icon prc-hero-icon-amber">
                    <i class="fa fa-star"></i>
                </div>
                <div>
                    <h1 class="ach-hero-title">
                        Assessment Results
                    </h1>
                    <p class="ach-hero-subtitle">
                        ผลการประเมินนิสิตฝึกปฏิบัติงาน &middot; ตรวจสอบคะแนน ผลการตัดสิน และส่งออกรายงาน Excel
                    </p>
                </div>
            </div>
        </div>

        <!-- ==================== FILTER & EXPORT CARD ==================== -->
        <div class="ach-card prc-filter-card">
            <div class="ach-card-header">
                <h3 class="ach-card-title">
                    <i class="fa fa-filter"></i>
                    เลือกเงื่อนไขและส่งออกรายงาน <span class="prc-label-en">(Filter &amp; Export)</span>
                </h3>
            </div>
            <div class="ach-card-body">
                <div class="row">
                    <div class="col-md-3 col-sm-5">
                        <div class="form-group">
                            <label class="prc-label" for="<%= ddlYear.ClientID %>">
                                ปีการศึกษา <span class="prc-label-en">(Year)</span>
                            </label>
                            <asp:DropDownList ID="ddlYear" runat="server" AutoPostBack="True" CssClass="form-control select2">
                            </asp:DropDownList>
                        </div>
                    </div>
                    <div class="col-md-9 col-sm-7">
                        <div class="form-group">
                            <label class="prc-label" for="<%= ddlCourse.ClientID %>">
                                รายวิชา <span class="prc-label-en">(Course)</span>
                            </label>
                            <asp:DropDownList ID="ddlCourse" runat="server" CssClass="form-control select2" AutoPostBack="True">
                            </asp:DropDownList>
                        </div>
                    </div>
                </div>
                <div class="prc-toolbar-btns" style="margin-top: 6px;">
                    <asp:Button ID="cmdView" runat="server" CssClass="ach-btn ach-btn-primary" Text="View" />
                    <asp:Button ID="cmdExportScore" runat="server" CssClass="ach-btn prc-btn-blue-soft" Text="Export" />
                    <asp:Button ID="cmdExportScoreAll" runat="server" CssClass="ach-btn prc-btn-emerald-soft" Text="Export for Verify Score(s)" />
                </div>
            </div>
        </div>

        <!-- ==================== STUDENT RESULTS TABLE CARD ==================== -->
        <div class="ach-card">
            <div class="ach-card-header">
                <h3 class="ach-card-title">
                    <i class="fa fa-list-alt"></i>
                    รายชื่อนิสิตและผลคะแนน <span class="prc-label-en">(Student List)</span>
                </h3>
                <% If grdData.Visible AndAlso grdData.Rows.Count > 0 Then %>
                <span class="ach-count-pill">
                    <i class="fa fa-users"></i>
                    <strong><%= grdData.Rows.Count.ToString("#,##0") %></strong>
                </span>
                <% End If %>
            </div>
            <div class="ach-card-body">

                <!-- Inline Keyword Search Toolbar -->
                <div class="prc-toolbar-row">
                    <div class="prc-toolbar-group">
                        <div class="prc-toolbar-field" style="flex: 1 1 280px; max-width: 380px;">
                            <div class="form-group">
                                <label class="prc-label" for="<%= txtSearch.ClientID %>">
                                    คำค้นหา <span class="prc-label-en">(Keyword)</span>
                                </label>
                                <asp:TextBox ID="txtSearch" runat="server" CssClass="form-control" placeholder="รหัสนิสิต ชื่อ-สกุล หรือผู้ประเมิน..."></asp:TextBox>
                            </div>
                        </div>
                        <div class="prc-toolbar-btns">
                            <asp:Button ID="cmdFind" runat="server" CssClass="ach-btn ach-btn-primary" Text="ค้นหา" />
                            <asp:Button ID="cmdAll" runat="server" CssClass="ach-btn ach-btn-secondary" Text="ดูทั้งหมด" />
                        </div>
                    </div>
                </div>

                <div class="prc-grid-wrap">
                    <asp:GridView ID="grdData" CssClass="table prc-grid"
                        runat="server" CellPadding="0" GridLines="None"
                        AutoGenerateColumns="False" Width="100%">
                        <RowStyle CssClass="prc-grid-row" HorizontalAlign="Center" />
                        <AlternatingRowStyle CssClass="prc-grid-alt" HorizontalAlign="Center" />
                        <HeaderStyle CssClass="prc-grid-header" Font-Bold="False" HorizontalAlign="Center" VerticalAlign="Middle" />
                        <Columns>
                            <asp:BoundField HeaderText="No." DataField="nRow">
                                <HeaderStyle HorizontalAlign="Center" Width="54px" />
                                <ItemStyle HorizontalAlign="Center" VerticalAlign="Middle" Width="54px" />
                            </asp:BoundField>
                            <asp:BoundField DataField="StudentCode" HeaderText="รหัสนิสิต (ID)">
                                <HeaderStyle HorizontalAlign="Center" Width="120px" />
                                <ItemStyle HorizontalAlign="Center" VerticalAlign="Middle" Width="120px" CssClass="prc-col-code" />
                            </asp:BoundField>
                            <asp:BoundField DataField="StudentName" HeaderText="ชื่อ-สกุล (Name)">
                                <HeaderStyle HorizontalAlign="Left" />
                                <ItemStyle HorizontalAlign="Left" VerticalAlign="Middle" CssClass="prc-col-name" />
                            </asp:BoundField>
                            <asp:BoundField DataField="MajorName" HeaderText="สาขาวิชา (Major)">
                                <HeaderStyle HorizontalAlign="Left" />
                                <ItemStyle HorizontalAlign="Left" VerticalAlign="Middle" />
                            </asp:BoundField>
                            <asp:BoundField DataField="GradScore" HeaderText="คะแนนรวม (Score)">
                                <HeaderStyle HorizontalAlign="Center" Width="125px" />
                                <ItemStyle HorizontalAlign="Center" VerticalAlign="Middle" Width="125px" CssClass="prc-col-score" />
                            </asp:BoundField>
                            <asp:BoundField DataField="Grade" HeaderText="Standing">
                                <HeaderStyle HorizontalAlign="Center" Width="100px" />
                                <ItemStyle HorizontalAlign="Center" VerticalAlign="Middle" Width="100px" CssClass="prc-col-grade" />
                            </asp:BoundField>
                            <asp:BoundField DataField="AssessorName" HeaderText="ชื่อผู้ประเมิน (Evaluator)">
                                <HeaderStyle HorizontalAlign="Left" />
                                <ItemStyle HorizontalAlign="Left" VerticalAlign="Middle" />
                            </asp:BoundField>
                        </Columns>
                        <FooterStyle BackColor="#f8fafc" Font-Bold="True" ForeColor="#334155" />
                        <PagerStyle CssClass="dc_pagination dc_paginationC dc_paginationC11" HorizontalAlign="Center" />
                        <SelectedRowStyle BackColor="#ebfaf2" Font-Bold="False" ForeColor="#0f172a" />
                        <EditRowStyle BackColor="#eff6ff" />
                    </asp:GridView>
                </div>

                <asp:Label ID="lblResult" runat="server" CssClass="prc-inline-alert prc-alert-info"
                    Text="ยังไม่ได้รับคัดเลือกแหล่งฝึกให้"></asp:Label>
            </div>
        </div>

    </div>
</asp:Content>
