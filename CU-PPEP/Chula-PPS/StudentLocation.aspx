<%@ Page Title="เลือกแหล่งฝึกงาน (Select Internship Site)" Language="vb" AutoEventWireup="false" MasterPageFile="~/Site.Master" CodeBehind="StudentLocation.aspx.vb" Inherits=".StudentLocation" %>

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
                    <i class="fa fa-check-square-o"></i>
                </div>
                <div>
                    <h1 class="ach-hero-title">
                        เลือกแหล่งฝึกงาน
                    </h1>
                    <p class="ach-hero-subtitle">
                        เลือกปีการศึกษาและรายวิชา เพื่อดูรายชื่อและรายละเอียดแหล่งฝึกที่เปิดรับนิสิต
                    </p>
                </div>
            </div>
        </div>

        <!-- ==================== FILTER CARD ==================== -->
        <div class="ach-card prc-filter-card">
            <div class="ach-card-header">
                <h3 class="ach-card-title">
                    <i class="fa fa-filter"></i>
                    เงื่อนไขการค้นหา <span class="prc-label-en">(Filter)</span>
                </h3>
            </div>
            <div class="ach-card-body">
                <div class="row">
                    <div class="col-md-3 col-sm-5">
                        <div class="form-group" style="margin-bottom: 0;">
                            <label class="prc-label" for="<%= ddlYear.ClientID %>">
                                ปีการศึกษา <span class="prc-label-en">(Year)</span>
                            </label>
                            <asp:DropDownList ID="ddlYear" runat="server" AutoPostBack="True" CssClass="form-control select2">
                            </asp:DropDownList>
                        </div>
                    </div>
                    <div class="col-md-9 col-sm-7">
                        <div class="form-group" style="margin-bottom: 0;">
                            <label class="prc-label" for="<%= ddlCourse.ClientID %>">
                                รายวิชา <span class="prc-label-en">(Course)</span>
                            </label>
                            <asp:DropDownList ID="ddlCourse" runat="server" AutoPostBack="True" CssClass="form-control select2">
                            </asp:DropDownList>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <!-- ==================== AVAILABLE LOCATIONS CARD ==================== -->
        <div class="ach-card">
            <div class="ach-card-header">
                <h3 class="ach-card-title">
                    <i class="fa fa-hospital-o"></i>
                    รายชื่อแหล่งฝึกที่เปิดรับในรายวิชานี้
                </h3>
                <span class="ach-count-pill">
                    <i class="fa fa-list-ul"></i>
                    ทั้งหมด <strong><asp:Label ID="lblCount" runat="server"></asp:Label></strong> แห่ง
                </span>
            </div>
            <div class="ach-card-body">

                <div class="prc-toolbar-row">
                    <div class="prc-toolbar-group">
                        <div class="prc-toolbar-field" style="flex: 1 1 280px; max-width: 380px;">
                            <div class="form-group">
                                <label class="prc-label" for="<%= txtSearchStd.ClientID %>">
                                    ค้นหาแหล่งฝึก <span class="prc-label-en">(Keyword)</span>
                                </label>
                                <asp:TextBox ID="txtSearchStd" runat="server" CssClass="form-control"
                                    placeholder="พิมพ์ชื่อแหล่งฝึก หรือจังหวัด..."></asp:TextBox>
                            </div>
                        </div>
                        <div class="prc-toolbar-btns">
                            <asp:Button ID="cmdFindStd" runat="server" CssClass="ach-btn ach-btn-primary" Text="ค้นหา" />
                        </div>
                    </div>
                </div>

                <div class="prc-grid-wrap">
                    <asp:GridView ID="grdStudent" runat="server" CellPadding="0" GridLines="None"
                        AutoGenerateColumns="False" Width="100%" AllowPaging="True" DataKeyNames="LocationID"
                        CssClass="table prc-grid">
                        <RowStyle CssClass="prc-grid-row" />
                        <AlternatingRowStyle CssClass="prc-grid-alt" />
                        <HeaderStyle CssClass="prc-grid-header" Font-Bold="False" VerticalAlign="Middle" />
                        <Columns>
                            <asp:BoundField HeaderText="ชื่อแหล่งฝึก" DataField="LocationName">
                                <HeaderStyle HorizontalAlign="Left" />
                                <ItemStyle HorizontalAlign="Left" VerticalAlign="Middle" CssClass="prc-col-name" />
                            </asp:BoundField>
                            <asp:BoundField DataField="ProvinceName" HeaderText="จังหวัด">
                                <HeaderStyle HorizontalAlign="Left" Width="150px" />
                                <ItemStyle HorizontalAlign="Left" VerticalAlign="Middle" Width="150px" />
                            </asp:BoundField>
                            <asp:BoundField DataField="LocationGroupName" HeaderText="ประเภท">
                                <HeaderStyle HorizontalAlign="Left" Width="180px" />
                                <ItemStyle HorizontalAlign="Left" VerticalAlign="Middle" Width="180px" />
                            </asp:BoundField>
                            <asp:TemplateField HeaderText="รายละเอียด">
                                <ItemTemplate>
                                    <asp:HyperLink ID="hlnkView" runat="server" Target="_blank" CssClass="prc-act-eval">ดูรายละเอียด</asp:HyperLink>
                                </ItemTemplate>
                                <HeaderStyle HorizontalAlign="Center" Width="140px" />
                                <ItemStyle HorizontalAlign="Center" VerticalAlign="Middle" Width="140px" />
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="เลือก" Visible="False">
                                <ItemTemplate>
                                    <asp:LinkButton ID="lnkSelect" runat="server"
                                        CommandArgument='<%# DataBinder.Eval(Container.DataItem, "LocationID") %>'
                                        CssClass="ach-btn ach-btn-primary">เลือก</asp:LinkButton>
                                </ItemTemplate>
                            </asp:TemplateField>
                        </Columns>
                        <FooterStyle BackColor="#f8fafc" Font-Bold="True" ForeColor="#334155" />
                        <PagerStyle HorizontalAlign="Center" CssClass="dc_pagination dc_paginationC dc_paginationC11" />
                        <SelectedRowStyle BackColor="#ebfaf2" Font-Bold="False" ForeColor="#0f172a" />
                        <EditRowStyle BackColor="#eff6ff" />
                    </asp:GridView>
                </div>

                <asp:Label ID="lblNo" runat="server" CssClass="prc-inline-alert prc-alert-warning"
                    Text="ยังไม่พบแหล่งฝึกที่กำหนดให้ในวิชานี้"></asp:Label>
            </div>
        </div>

    </div>
</asp:Content>
