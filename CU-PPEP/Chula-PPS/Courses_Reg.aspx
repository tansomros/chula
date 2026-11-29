<%@ Page Title="รายวิชาที่ลงทะเบียนฝึก (Registered Courses)" Language="vb" AutoEventWireup="false" MasterPageFile="~/Site.Master" CodeBehind="Courses_Reg.aspx.vb" Inherits=".Courses_Reg" %>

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
                    <i class="fa fa-book"></i>
                </div>
                <div>
                    <h1 class="ach-hero-title">
                        รายวิชาฝึกปฏิบัติวิชาชีพ
                    </h1>
                    <p class="ach-hero-subtitle">
                        ตรวจสอบรายวิชาที่ลงทะเบียนฝึกปฏิบัติงานในแต่ละปีการศึกษา และเลือกแหล่งฝึกปฏิบัติงาน
                    </p>
                </div>
            </div>
            <div class="ach-hero-actions">
                <div class="prc-year-pill">
                    <i class="fa fa-calendar"></i>
                    <span class="prc-year-pill-label">ปีการศึกษา</span>
                    <span class="prc-year-pill-val">
                        <asp:Label ID="lblYear" runat="server"></asp:Label>
                    </span>
                </div>
            </div>
        </div>

        <!-- ==================== FILTER CARD ==================== -->
        <div class="ach-card prc-filter-card">
            <div class="ach-card-header">
                <h3 class="ach-card-title">
                    <i class="fa fa-filter"></i>
                    เลือกปีการศึกษา <span class="prc-label-en">(Academic Year)</span>
                </h3>
            </div>
            <div class="ach-card-body">
                <div class="row">
                    <div class="col-md-4 col-sm-6">
                        <div class="form-group" style="margin-bottom: 0;">
                            <label class="prc-label" for="<%= ddlYear.ClientID %>">
                                ปีการศึกษา <span class="prc-label-en">(Year)</span>
                            </label>
                            <asp:DropDownList ID="ddlYear" runat="server" CssClass="form-control select2" AutoPostBack="True">
                            </asp:DropDownList>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <!-- ==================== COURSE LIST CARD ==================== -->
        <div class="ach-card">
            <div class="ach-card-header">
                <h3 class="ach-card-title">
                    <i class="fa fa-list-alt"></i>
                    รายวิชาที่ลงทะเบียนฝึกปฏิบัติงาน <span class="prc-label-en">(Registered Courses)</span>
                </h3>
            </div>
            <div class="ach-card-body">
                <div class="prc-grid-wrap">
                    <asp:GridView ID="grdCourse" runat="server" CellPadding="0" GridLines="None"
                        AutoGenerateColumns="False" Width="100%" CssClass="table prc-grid">
                        <RowStyle CssClass="prc-grid-row" HorizontalAlign="Center" VerticalAlign="Middle" />
                        <AlternatingRowStyle CssClass="prc-grid-alt" HorizontalAlign="Center" VerticalAlign="Middle" />
                        <HeaderStyle CssClass="prc-grid-header" Font-Bold="False" HorizontalAlign="Center" VerticalAlign="Middle" />
                        <Columns>
                            <asp:BoundField HeaderText="No.">
                                <HeaderStyle HorizontalAlign="Center" Width="54px" />
                                <ItemStyle HorizontalAlign="Center" VerticalAlign="Middle" Width="54px" />
                            </asp:BoundField>
                            <asp:BoundField DataField="SubjectCode" HeaderText="รหัสวิชา">
                                <HeaderStyle HorizontalAlign="Center" Width="110px" />
                                <ItemStyle HorizontalAlign="Center" VerticalAlign="Middle" Width="110px" CssClass="prc-col-code" />
                            </asp:BoundField>
                            <asp:TemplateField HeaderText="ชื่อรายวิชา">
                                <ItemTemplate>
                                    <asp:Label ID="lblTH0" runat="server" CssClass="prc-topic-name" Text='<%# DataBinder.Eval(Container.DataItem, "NameTH") %>'></asp:Label>
                                    <asp:Label ID="lblEN0" runat="server" CssClass="prc-label-en" Text='<%# DataBinder.Eval(Container.DataItem, "NameEN") %>'></asp:Label>
                                </ItemTemplate>
                                <HeaderStyle HorizontalAlign="Left" />
                                <ItemStyle HorizontalAlign="Left" VerticalAlign="Middle" />
                            </asp:TemplateField>
                            <asp:BoundField DataField="SubjectUnit" HeaderText="หน่วยกิต">
                                <HeaderStyle HorizontalAlign="Center" Width="90px" />
                                <ItemStyle HorizontalAlign="Center" Width="90px" />
                            </asp:BoundField>
                            <asp:BoundField HeaderText="สถานะ" DataField="Status">
                                <HeaderStyle HorizontalAlign="Center" Width="110px" />
                                <ItemStyle HorizontalAlign="Center" Width="110px" />
                            </asp:BoundField>
                            <asp:TemplateField HeaderText="แหล่งฝึก">
                                <ItemTemplate>
                                    <asp:LinkButton ID="lnkSelect" runat="server" CssClass="prc-act-eval"
                                        CommandArgument='<%# DataBinder.Eval(Container.DataItem, "CourseID") %>'>เลือกแหล่งฝึก</asp:LinkButton>
                                </ItemTemplate>
                                <HeaderStyle HorizontalAlign="Center" Width="140px" />
                                <ItemStyle HorizontalAlign="Center" VerticalAlign="Middle" Width="140px" />
                            </asp:TemplateField>
                        </Columns>
                        <FooterStyle BackColor="#f8fafc" Font-Bold="True" ForeColor="#334155" />
                        <PagerStyle CssClass="dc_pagination dc_paginationC dc_paginationC11" HorizontalAlign="Center" />
                        <SelectedRowStyle BackColor="#ebfaf2" Font-Bold="False" ForeColor="#0f172a" />
                        <EditRowStyle BackColor="#eff6ff" />
                    </asp:GridView>
                </div>

                <asp:Label ID="lblNo" runat="server" CssClass="prc-inline-alert prc-alert-info"
                    Text="ยังไม่พบรายวิชาที่ฝึกฯ ในปีการศึกษานี้"></asp:Label>
            </div>
        </div>

    </div>
</asp:Content>
