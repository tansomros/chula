<%@ Page Title="จัดการแหล่งฝึกที่เลือก (Selected Internship Sites)" Language="vb" AutoEventWireup="false" MasterPageFile="~/Site.Master" CodeBehind="StudentLocation_Manage.aspx.vb" Inherits=".StudentLocation_Manage" %>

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
                    <i class="fa fa-th-list"></i>
                </div>
                <div>
                    <h1 class="ach-hero-title">
                        จัดการแหล่งฝึกที่เลือก
                    </h1>
                    <p class="ach-hero-subtitle">
                        ตรวจสอบ จัดเรียงลำดับความสำคัญ เพิ่ม หรือลบรายการแหล่งฝึกที่นิสิตเลือกไว้ในแต่ละรายวิชา
                    </p>
                </div>
            </div>
        </div>

        <!-- ==================== YEAR & COURSE FILTER ==================== -->
        <asp:Panel ID="pnYear" runat="server">
            <div class="ach-card prc-filter-card">
                <div class="ach-card-header">
                    <h3 class="ach-card-title">
                        <i class="fa fa-filter"></i>
                        เลือกปีการศึกษาและรายวิชา <span class="prc-label-en">(Filter Criteria)</span>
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
        </asp:Panel>

        <!-- ==================== PRIORITY LIST CARD ==================== -->
        <div class="ach-card">
            <div class="ach-card-header">
                <h3 class="ach-card-title">
                    <i class="fa fa-hospital-o"></i>
                    แหล่งฝึกที่เลือกตามลำดับความสำคัญ <span class="prc-label-en">(Priority Order)</span>
                </h3>
            </div>
            <div class="ach-card-body">
                <asp:Panel ID="pnData" runat="server">
                    <div class="prc-grid-wrap">
                        <asp:GridView ID="grdLocation" runat="server" AutoGenerateColumns="False"
                            CellPadding="0" DataKeyNames="itemID" GridLines="None" Width="100%"
                            CssClass="table prc-grid">
                            <RowStyle CssClass="prc-grid-row" HorizontalAlign="Center" />
                            <AlternatingRowStyle CssClass="prc-grid-alt" HorizontalAlign="Center" />
                            <HeaderStyle CssClass="prc-grid-header" Font-Bold="False" HorizontalAlign="Center" VerticalAlign="Middle" />
                            <Columns>
                                <asp:BoundField HeaderText="อันดับ" DataField="DegreeNo">
                                    <HeaderStyle HorizontalAlign="Center" Width="70px" />
                                    <ItemStyle HorizontalAlign="Center" VerticalAlign="Middle" Width="70px" />
                                </asp:BoundField>
                                <asp:BoundField DataField="PhaseNo" HeaderText="ผลัดที่">
                                    <HeaderStyle HorizontalAlign="Center" Width="85px" />
                                    <ItemStyle HorizontalAlign="Center" VerticalAlign="Middle" Width="85px" />
                                </asp:BoundField>
                                <asp:BoundField DataField="Name" HeaderText="วันที่ฝึก">
                                    <HeaderStyle HorizontalAlign="Center" />
                                    <ItemStyle HorizontalAlign="Center" VerticalAlign="Middle" />
                                </asp:BoundField>
                                <asp:BoundField DataField="LocationName" HeaderText="แหล่งฝึก">
                                    <HeaderStyle HorizontalAlign="Left" />
                                    <ItemStyle HorizontalAlign="Left" VerticalAlign="Middle" CssClass="prc-col-name" />
                                </asp:BoundField>
                                <asp:BoundField DataField="ProvinceName" HeaderText="จังหวัด">
                                    <HeaderStyle HorizontalAlign="Center" Width="130px" />
                                    <ItemStyle HorizontalAlign="Center" Width="130px" />
                                </asp:BoundField>
                                <asp:TemplateField HeaderText="จัดลำดับ">
                                    <ItemTemplate>
                                        <asp:ImageButton ID="imgUp" runat="server" ImageUrl="images/arrow-up.png"
                                            ToolTip="เลื่อนขึ้น" CommandArgument='<%# Container.DataItemIndex %>' />
                                        <asp:ImageButton ID="imgDown" runat="server" ImageUrl="images/arrow-down.png"
                                            ToolTip="เลื่อนลง" CommandArgument='<%# Container.DataItemIndex %>' />
                                    </ItemTemplate>
                                    <HeaderStyle HorizontalAlign="Center" Width="100px" />
                                    <ItemStyle HorizontalAlign="Center" VerticalAlign="Middle" Width="100px" CssClass="prc-col-edit" />
                                </asp:TemplateField>
                                <asp:TemplateField HeaderText="ลบ">
                                    <ItemTemplate>
                                        <asp:ImageButton ID="imgDel" runat="server"
                                            ToolTip="ลบแหล่งฝึกนี้"
                                            CommandArgument='<%# Container.DataItemIndex %>'
                                            ImageUrl="images/icon-delete.png" />
                                    </ItemTemplate>
                                    <HeaderStyle HorizontalAlign="Center" Width="64px" />
                                    <ItemStyle HorizontalAlign="Center" VerticalAlign="Middle" Width="64px" CssClass="prc-col-edit" />
                                </asp:TemplateField>
                            </Columns>
                            <FooterStyle BackColor="#f8fafc" Font-Bold="True" ForeColor="#334155" />
                            <PagerStyle CssClass="dc_pagination dc_paginationC dc_paginationC11" HorizontalAlign="Center" />
                            <SelectedRowStyle BackColor="#ebfaf2" Font-Bold="False" ForeColor="#0f172a" />
                            <EditRowStyle BackColor="#eff6ff" />
                        </asp:GridView>
                    </div>

                    <asp:Label ID="lblNo" runat="server" CssClass="prc-inline-alert prc-alert-warning"
                        Text="ยังไม่พบแหล่งฝึกฯ ที่เลือกในรายวิชานี้"></asp:Label>

                    <asp:Label ID="lblFull" runat="server" CssClass="prc-inline-alert prc-alert-info"></asp:Label>

                    <div class="prc-submit-bar prc-submit-bar-center" style="margin-top: 16px;">
                        <asp:LinkButton ID="lnkSelect" runat="server" CssClass="ach-btn ach-btn-primary">
                            <i class="fa fa-plus-circle"></i> เลือกแหล่งฝึกเพิ่มเติม
                        </asp:LinkButton>
                    </div>
                </asp:Panel>

                <asp:Label ID="lblNone" runat="server" CssClass="prc-inline-alert prc-alert-danger"
                    Text="ไม่พบข้อมูลการลงทะเบียนของท่านในระบบ กรุณาติดต่อ จนท.ศูนย์ฝึกฯ"></asp:Label>
            </div>
        </div>

    </div>
</asp:Content>
