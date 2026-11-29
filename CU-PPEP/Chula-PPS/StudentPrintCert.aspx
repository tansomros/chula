<%@ Page Title="พิมพ์ใบรับรองการผ่านการฝึกปฏิบัติงาน (Print Certificate)" Language="vb" AutoEventWireup="false" MasterPageFile="~/Site.Master" CodeBehind="StudentPrintCert.aspx.vb" Inherits=".StudentPrintCert" %>
<%@ Register Assembly="FUA" Namespace="Subgurim.Controles" TagPrefix="cc1" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" runat="server">
    <link rel="stylesheet" type="text/css" href="css/student-achievement.css?v=15" />
    <link rel="stylesheet" type="text/css" href="css/ppep-preceptor.css?v=3" />
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <div class="ach-page">

        <!-- ==================== HERO HEADER ==================== -->
        <div class="ach-hero">
            <div class="ach-hero-left">
                <div class="ach-hero-icon prc-hero-icon-amber">
                    <i class="fa fa-certificate"></i>
                </div>
                <div>
                    <h1 class="ach-hero-title">
                        พิมพ์ใบรับรองการผ่านการฝึกปฏิบัติงาน
                    </h1>
                    <p class="ach-hero-subtitle">
                        ค้นหาและเลือกนิสิตเพื่อพิมพ์ใบรับรอง PDF หรือส่งออกเป็นเอกสาร Word
                    </p>
                </div>
            </div>
        </div>

        <!-- ==================== FILTER CARD ==================== -->
        <div class="ach-card prc-filter-card">
            <div class="ach-card-header">
                <h3 class="ach-card-title">
                    <i class="fa fa-filter"></i>
                    ค้นหานิสิต <span class="prc-label-en">(Search Criteria)</span>
                </h3>
            </div>
            <div class="ach-card-body">
                <div class="row">
                    <div class="col-md-2 col-sm-6">
                        <div class="form-group">
                            <label class="prc-label" for="<%= ddlYear.ClientID %>">ปีการศึกษา</label>
                            <asp:DropDownList ID="ddlYear" runat="server" AutoPostBack="True" CssClass="form-control select2"></asp:DropDownList>
                        </div>
                    </div>
                    <div class="col-md-4 col-sm-6">
                        <div class="form-group">
                            <label class="prc-label" for="<%= ddlMajor.ClientID %>">สาขาวิชา</label>
                            <asp:DropDownList ID="ddlMajor" runat="server" CssClass="form-control select2"></asp:DropDownList>
                        </div>
                    </div>
                    <div class="col-md-2 col-sm-6">
                        <div class="form-group">
                            <label class="prc-label" for="<%= ddlLevel.ClientID %>">ชั้นปีที่</label>
                            <asp:DropDownList ID="ddlLevel" runat="server" CssClass="form-control select2">
                                <asp:ListItem Selected="True" Value="0">--ไม่ระบุ--</asp:ListItem>
                                <asp:ListItem>1</asp:ListItem>
                                <asp:ListItem>2</asp:ListItem>
                                <asp:ListItem>3</asp:ListItem>
                                <asp:ListItem>4</asp:ListItem>
                                <asp:ListItem>5</asp:ListItem>
                                <asp:ListItem>6</asp:ListItem>
                                <asp:ListItem Value="7">สำเร็จการศึกษา</asp:ListItem>
                            </asp:DropDownList>
                        </div>
                    </div>
                    <div class="col-md-2 col-sm-6">
                        <div class="form-group">
                            <label class="prc-label" for="<%= txtSearch.ClientID %>">รหัส/ชื่อ</label>
                            <asp:TextBox ID="txtSearch" runat="server" CssClass="form-control" placeholder="รหัส หรือ ชื่อ..."></asp:TextBox>
                        </div>
                    </div>
                    <div class="col-md-2 col-sm-12">
                        <div class="prc-filter-actions">
                            <asp:Button ID="cmdSearch" runat="server" CssClass="ach-btn ach-btn-primary" Text="ค้นหา" />
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <!-- ==================== STUDENT CERTIFICATE LIST CARD ==================== -->
        <div class="ach-card">
            <div class="ach-card-header">
                <h3 class="ach-card-title">
                    <i class="fa fa-list-alt"></i>
                    เลือกนิสิตเพื่อพิมพ์ใบรับรอง
                </h3>
            </div>
            <div class="ach-card-body">
                <div class="prc-grid-wrap">
                    <asp:GridView ID="grdData" runat="server" CellPadding="0" GridLines="None"
                        AllowPaging="True" PageSize="10" CssClass="table prc-grid" Font-Bold="False"
                        Width="100%" AutoGenerateColumns="False" DataKeyNames="Student_ID">
                        <RowStyle CssClass="prc-grid-row" />
                        <AlternatingRowStyle CssClass="prc-grid-alt" />
                        <HeaderStyle CssClass="prc-grid-header" Font-Bold="False" HorizontalAlign="Center" />
                        <Columns>
                            <asp:TemplateField HeaderText="เลือก">
                                <ItemTemplate>
                                    <asp:CheckBox ID="chkSelect" runat="server" CssClass="prc-na-check" />
                                </ItemTemplate>
                                <HeaderStyle HorizontalAlign="Center" Width="54px" />
                                <ItemStyle HorizontalAlign="Center" VerticalAlign="Middle" Width="54px" />
                            </asp:TemplateField>
                            <asp:BoundField DataField="Student_Code" HeaderText="รหัสนิสิต">
                                <HeaderStyle HorizontalAlign="Center" Width="115px" />
                                <ItemStyle Width="115px" HorizontalAlign="Center" CssClass="prc-col-code" />
                            </asp:BoundField>
                            <asp:BoundField DataField="FirstName" HeaderText="ชื่อนิสิต">
                                <HeaderStyle HorizontalAlign="Left" />
                                <ItemStyle HorizontalAlign="Left" CssClass="prc-col-name" />
                            </asp:BoundField>
                            <asp:BoundField DataField="LastName" HeaderText="นามสกุล">
                                <HeaderStyle HorizontalAlign="Left" />
                                <ItemStyle HorizontalAlign="Left" CssClass="prc-col-name" />
                            </asp:BoundField>
                            <asp:BoundField DataField="MajorName" HeaderText="สาขาวิชา" />
                            <asp:BoundField DataField="MinorName" HeaderText="สาขา" />
                            <asp:BoundField DataField="SubMinorName" HeaderText="แขนง" />
                            <asp:BoundField DataField="ClassName" HeaderText="ชั้นปีที่">
                                <HeaderStyle HorizontalAlign="Center" Width="80px" />
                                <ItemStyle HorizontalAlign="Center" Width="80px" />
                            </asp:BoundField>
                            <asp:BoundField HeaderText="PDF">
                                <HeaderStyle HorizontalAlign="Center" Width="56px" />
                                <ItemStyle HorizontalAlign="Center" Width="56px" CssClass="prc-col-print" />
                            </asp:BoundField>
                            <asp:BoundField HeaderText="Word">
                                <HeaderStyle HorizontalAlign="Center" Width="56px" />
                                <ItemStyle HorizontalAlign="Center" Width="56px" CssClass="prc-col-print" />
                            </asp:BoundField>
                        </Columns>
                        <FooterStyle BackColor="#f8fafc" Font-Bold="True" ForeColor="#334155" />
                        <PagerStyle HorizontalAlign="Center" CssClass="dc_pagination dc_paginationC dc_paginationC11" />
                        <SelectedRowStyle BackColor="#ebfaf2" Font-Bold="False" ForeColor="#0f172a" />
                        <EditRowStyle BackColor="#eff6ff" />
                    </asp:GridView>
                </div>
            </div>
            <div class="ach-card-footer">
                <div class="prc-submit-bar prc-submit-bar-center">
                    <asp:LinkButton ID="lnkPrintAll" runat="server" CssClass="ach-btn prc-btn-pink">
                        <i class="fa fa-file-pdf-o"></i> พิมพ์ PDF ทั้งหมด
                    </asp:LinkButton>
                    <asp:LinkButton ID="lnkPrintSelect" runat="server" CssClass="ach-btn prc-btn-amber-soft">
                        <i class="fa fa-file-pdf-o"></i> พิมพ์ PDF ที่เลือก
                    </asp:LinkButton>
                    <asp:LinkButton ID="lnkExportAll" runat="server" CssClass="ach-btn prc-btn-blue-soft">
                        <i class="fa fa-file-word-o"></i> Export Word ทั้งหมด
                    </asp:LinkButton>
                    <asp:LinkButton ID="lnkExportSelect" runat="server" CssClass="ach-btn ach-btn-primary">
                        <i class="fa fa-file-word-o"></i> Export Word ที่เลือก
                    </asp:LinkButton>
                </div>
            </div>
        </div>

    </div>
</asp:Content>
