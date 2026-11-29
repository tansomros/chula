<%@ Page Title="พิมพ์ประวัตินิสิต (Print Student Bio)" Language="vb" AutoEventWireup="false" MasterPageFile="~/Site.Master" CodeBehind="StudentPrintBio.aspx.vb" Inherits=".StudentPrintBio" %>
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
                <div class="ach-hero-icon">
                    <i class="fa fa-print"></i>
                </div>
                <div>
                    <h1 class="ach-hero-title">
                        <asp:Label ID="lblReportTitle" runat="server" Text="พิมพ์ประวัตินิสิต"></asp:Label>
                    </h1>
                    <p class="ach-hero-subtitle">
                        ค้นหานิสิตตามปีการศึกษา สาขาวิชา อาจารย์ที่ปรึกษา หรือชั้นปี เพื่อพิมพ์ประวัตินิสิตแบบรายคนหรือทั้งชุด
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
                    <div class="col-md-3 col-sm-6">
                        <div class="form-group">
                            <label class="prc-label" for="<%= ddlMajor.ClientID %>">สาขาวิชา</label>
                            <asp:DropDownList ID="ddlMajor" runat="server" CssClass="form-control select2"></asp:DropDownList>
                        </div>
                    </div>
                    <div class="col-md-3 col-sm-6">
                        <div class="form-group">
                            <label class="prc-label" for="<%= ddlAdvisor.ClientID %>">อ.ที่ปรึกษา</label>
                            <asp:DropDownList ID="ddlAdvisor" runat="server" CssClass="form-control select2"></asp:DropDownList>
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
                    <div class="col-md-2 col-sm-12">
                        <div class="form-group">
                            <label class="prc-label" for="<%= txtSearch.ClientID %>">รหัส/ชื่อ</label>
                            <asp:TextBox ID="txtSearch" runat="server" CssClass="form-control" placeholder="รหัส หรือ ชื่อ..."></asp:TextBox>
                        </div>
                    </div>
                       <div class="col-md-2 col-sm-6 pt-4">
                            <div class="form-group">
                    <asp:Button ID="cmdSearch" runat="server" CssClass="ach-btn ach-btn-primary" Text="ค้นหา" />
                                </div>
                </div>
                </div>
              
                <div class="text-center">
                    <asp:UpdateProgress ID="UpdateProgress1" runat="server" DisplayAfter="0">
                        <ProgressTemplate>
                            <div class="prc-progress-bar">
                                <i class="fa fa-spinner fa-spin"></i> กำลังค้นหาข้อมูล...
                            </div>
                        </ProgressTemplate>
                    </asp:UpdateProgress>
                </div>
            </div>
        </div>

        <!-- ==================== STUDENT LIST & PRINT CARD ==================== -->
        <div class="ach-card">
            <div class="ach-card-header">
                <h3 class="ach-card-title">
                    <i class="fa fa-users"></i>
                    รายชื่อนิสิต
                </h3>
                <span class="ach-count-pill">
                    <i class="fa fa-list-ul"></i>
                    <asp:Label ID="lblStudentCount" runat="server"></asp:Label>
                </span>
            </div>
            <div class="ach-card-body">
                <div class="prc-grid-wrap">
                    <asp:GridView ID="grdData" runat="server" CellPadding="0" GridLines="None"
                        AllowPaging="True" CssClass="table prc-grid" Font-Bold="False"
                        Width="100%" AutoGenerateColumns="False" DataKeyNames="Student_ID" PageSize="10">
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
                                <HeaderStyle HorizontalAlign="Center" Width="120px" />
                                <ItemStyle HorizontalAlign="Center" Width="120px" />
                            </asp:BoundField>
                            <asp:BoundField HeaderText="พิมพ์">
                                <HeaderStyle HorizontalAlign="Center" Width="64px" />
                                <ItemStyle HorizontalAlign="Center" Width="64px" CssClass="prc-col-print" />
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
                    <asp:LinkButton ID="lnkPrintAll" runat="server" CssClass="ach-btn prc-btn-blue-soft">
                        <i class="fa fa-print"></i> พิมพ์จากผลการค้นหาทั้งหมด
                    </asp:LinkButton>
                    <asp:LinkButton ID="lnkPrintSelect" runat="server" CssClass="ach-btn ach-btn-primary">
                        <i class="fa fa-check-square-o"></i> พิมพ์ที่เลือกทั้งหมด
                    </asp:LinkButton>
                </div>
            </div>
        </div>

    </div>
</asp:Content>
