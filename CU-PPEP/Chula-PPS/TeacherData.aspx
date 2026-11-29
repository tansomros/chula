<%@ Page Title="จัดการข้อมูลอาจารย์ (Faculty Directory)" Language="vb" AutoEventWireup="false" MasterPageFile="~/Site.Master" CodeBehind="TeacherData.aspx.vb" Inherits=".TeacherData" %>
<%@ Register assembly="FUA" namespace="Subgurim.Controles" tagprefix="cc1" %>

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
                    <i class="fa fa-user-md"></i>
                </div>
                <div>
                    <h1 class="ach-hero-title">
                        จัดการข้อมูลอาจารย์ (Faculty Directory)
                        <span class="ach-mode-badge">
                            <i class="fa fa-tag"></i>
                            <asp:Label ID="lblMode" runat="server" Text="Mode : Add New"></asp:Label>
                        </span>
                    </h1>
                    <p class="ach-hero-subtitle">
                        เพิ่ม แก้ไข ค้นหา และนำเข้าข้อมูลรายชื่ออาจารย์ประจำภาควิชาทั้งหมดในระบบ
                    </p>
                </div>
            </div>
        </div>

        <!-- ==================== IMPORT EXCEL CARD ==================== -->
        <div class="ach-card prc-filter-card">
            <div class="ach-card-header">
                <h3 class="ach-card-title">
                    <i class="fa fa-upload"></i>
                    นำเข้าข้อมูลจากไฟล์ Excel <span class="prc-label-en">(Import from Excel)</span>
                </h3>
            </div>
            <div class="ach-card-body">
                <div class="prc-toolbar-row" style="border-bottom: none; padding-bottom: 0; margin-bottom: 0;">
                    <div class="prc-toolbar-group" style="align-items: center;">
                        <div>
                            <cc1:FileUploaderAJAX ID="FileUploaderAJAX1" runat="server" />
                        </div>
                        <div class="prc-toolbar-btns">
                            <asp:Button ID="cmdImport" CssClass="ach-btn prc-btn-emerald-soft" runat="server" Text="Import Excel" />
                        </div>
                    </div>
                </div>
                <asp:Label ID="lblResult" runat="server" CssClass="prc-inline-alert prc-alert-info"></asp:Label>
            </div>
        </div>

        <!-- ==================== ADD / EDIT TEACHER CARD ==================== -->
        <div class="ach-card prc-filter-card">
            <div class="ach-card-header">
                <h3 class="ach-card-title">
                    <i class="fa fa-user-plus"></i>
                    เพิ่ม / แก้ไข ข้อมูลอาจารย์ <span class="prc-label-en">(Add / Edit Faculty)</span>
                </h3>
                <span class="ach-count-pill">
                    <i class="fa fa-hashtag"></i>
                    ID: <strong><asp:Label ID="lblID" runat="server"></asp:Label></strong>
                    <span class="prc-label-en">(กำหนดอัตโนมัติ)</span>
                </span>
            </div>
            <div class="ach-card-body">
                <div class="row">
                    <div class="col-md-2 col-sm-4">
                        <div class="form-group">
                            <label class="prc-label" for="<%= ddlPrefix.ClientID %>">คำนำหน้า</label>
                            <asp:DropDownList ID="ddlPrefix" runat="server" CssClass="form-control select2"></asp:DropDownList>
                        </div>
                    </div>
                    <div class="col-md-5 col-sm-4">
                        <div class="form-group">
                            <label class="prc-label" for="<%= txtFirstName.ClientID %>">
                                ชื่อ <span class="prc-label-en">(First Name)</span>
                            </label>
                            <asp:TextBox ID="txtFirstName" runat="server" CssClass="form-control" placeholder="ระบุชื่ออาจารย์"></asp:TextBox>
                        </div>
                    </div>
                    <div class="col-md-5 col-sm-4">
                        <div class="form-group">
                            <label class="prc-label" for="<%= txtLastName.ClientID %>">
                                นามสกุล <span class="prc-label-en">(Last Name)</span>
                            </label>
                            <asp:TextBox ID="txtLastName" runat="server" CssClass="form-control" placeholder="ระบุนามสกุลอาจารย์"></asp:TextBox>
                        </div>
                    </div>
                </div>

                <div class="row">
                    <div class="col-md-4 col-sm-6">
                        <div class="form-group">
                            <label class="prc-label" for="<%= ddlPosition.ClientID %>">
                                ตำแหน่ง <span class="prc-label-en">(Position)</span>
                            </label>
                            <asp:DropDownList CssClass="form-control select2" ID="ddlPosition" runat="server"></asp:DropDownList>
                        </div>
                    </div>
                    <div class="col-md-5 col-sm-6">
                        <div class="form-group">
                            <label class="prc-label" for="<%= ddlDepartment.ClientID %>">
                                สังกัดภาควิชา <span class="prc-label-en">(Department)</span>
                            </label>
                            <asp:DropDownList CssClass="form-control select2" ID="ddlDepartment" runat="server"></asp:DropDownList>
                        </div>
                    </div>
                    <div class="col-md-3 col-sm-12">
                        <div class="form-group">
                            <label class="prc-label">สถานะ <span class="prc-label-en">(Status)</span></label>
                            <div style="height: 40px; display: flex; align-items: center; padding: 0 14px; border-radius: 10px; background: #f3fbf7; border: 1px solid #bbe8d3;">
                                <asp:CheckBox ID="chkActive" runat="server" CssClass="prc-na-check" Text=" ใช้งาน (Active)" />
                            </div>
                        </div>
                    </div>
                </div>

                <div class="text-center">
                    <asp:UpdateProgress ID="UpdateProgress1" runat="server" DisplayAfter="0">
                        <ProgressTemplate>
                            <div class="prc-progress-bar">
                                <i class="fa fa-spinner fa-spin"></i> กำลังประมวลผล...
                            </div>
                        </ProgressTemplate>
                    </asp:UpdateProgress>
                </div>
            </div>
            <div class="ach-card-footer">
                <div class="prc-submit-bar">
                    <asp:Button ID="cmdSave" runat="server" CssClass="ach-btn ach-btn-primary" Text="บันทึกข้อมูล" />
                </div>
            </div>
        </div>

        <!-- ==================== TEACHER LIST CARD ==================== -->
        <div class="ach-card">
            <div class="ach-card-header">
                <h3 class="ach-card-title">
                    <i class="fa fa-users"></i>
                    รายชื่ออาจารย์ <span class="prc-label-en">(Faculty List)</span>
                </h3>
                <span class="ach-count-pill">
                    <i class="fa fa-list-ul"></i>
                    <asp:Label ID="lblStudentCount" runat="server"></asp:Label>
                </span>
            </div>
            <div class="ach-card-body">

                <!-- Search Toolbar -->
                <div class="prc-toolbar-row">
                    <div class="prc-toolbar-group">
                        <div class="prc-toolbar-field" style="flex: 1 1 280px; max-width: 380px;">
                            <div class="form-group">
                                <label class="prc-label" for="<%= txtSearch.ClientID %>">
                                    ค้นหา <span class="prc-label-en">(ชื่อ, นามสกุล หรือ ภาควิชา)</span>
                                </label>
                                <asp:TextBox ID="txtSearch" runat="server" CssClass="form-control"
                                    placeholder="พิมพ์ชื่อ, นามสกุล หรือ ภาควิชา..."></asp:TextBox>
                            </div>
                        </div>
                        <div class="prc-toolbar-btns">
                            <asp:Button ID="cmdFind" runat="server" CssClass="ach-btn ach-btn-primary" Text="ค้นหา" />
                            <asp:Button ID="cmdAll" runat="server" CssClass="ach-btn ach-btn-secondary" Text="ดูทั้งหมด" />
                        </div>
                    </div>
                </div>

                <div class="prc-grid-wrap">
                    <asp:GridView ID="grdData" runat="server" CellPadding="0" GridLines="None"
                        AutoGenerateColumns="False" AllowPaging="True" PageSize="10"
                        CssClass="table prc-grid" Font-Bold="False" Width="100%">
                        <RowStyle CssClass="prc-grid-row" />
                        <AlternatingRowStyle CssClass="prc-grid-alt" />
                        <HeaderStyle CssClass="prc-grid-header" Font-Bold="False" />
                        <Columns>
                            <asp:BoundField DataField="PrefixName" HeaderText="คำนำหน้า">
                                <HeaderStyle HorizontalAlign="Left" Width="110px" />
                                <ItemStyle HorizontalAlign="Left" Width="110px" />
                            </asp:BoundField>
                            <asp:BoundField DataField="FirstName" HeaderText="ชื่อ">
                                <HeaderStyle HorizontalAlign="Left" />
                                <ItemStyle HorizontalAlign="Left" CssClass="prc-col-name" />
                            </asp:BoundField>
                            <asp:BoundField DataField="LastName" HeaderText="นามสกุล">
                                <HeaderStyle HorizontalAlign="Left" />
                                <ItemStyle HorizontalAlign="Left" CssClass="prc-col-name" />
                            </asp:BoundField>
                            <asp:BoundField HeaderText="ตำแหน่ง" DataField="PositionName">
                                <HeaderStyle HorizontalAlign="Center" />
                                <ItemStyle HorizontalAlign="Center" VerticalAlign="Middle" />
                            </asp:BoundField>
                            <asp:BoundField DataField="DepartmentName" HeaderText="สังกัดภาควิชา">
                                <HeaderStyle HorizontalAlign="Left" />
                                <ItemStyle HorizontalAlign="Left" />
                            </asp:BoundField>
                            <asp:TemplateField HeaderText="จัดการ">
                                <ItemTemplate>
                                    <asp:ImageButton ID="imgEdit" runat="server" ToolTip="แก้ไข"
                                        CommandArgument='<%# DataBinder.Eval(Container.DataItem, "PersonID") %>'
                                        ImageUrl="images/icon-edit.png" />
                                    &nbsp;
                                    <asp:ImageButton ID="imgDel" runat="server" ToolTip="ลบ"
                                        CommandArgument='<%# DataBinder.Eval(Container.DataItem, "PersonID") %>'
                                        ImageUrl="images/icon-delete.png" />
                                </ItemTemplate>
                                <HeaderStyle HorizontalAlign="Center" Width="100px" />
                                <ItemStyle HorizontalAlign="Center" VerticalAlign="Middle" Width="100px" CssClass="prc-col-edit" />
                            </asp:TemplateField>
                        </Columns>
                        <FooterStyle BackColor="#f8fafc" Font-Bold="True" ForeColor="#334155" />
                        <PagerStyle HorizontalAlign="Center" CssClass="dc_pagination dc_paginationC dc_paginationC11" />
                        <SelectedRowStyle BackColor="#ebfaf2" Font-Bold="False" ForeColor="#0f172a" />
                        <EditRowStyle BackColor="#eff6ff" />
                    </asp:GridView>
                </div>

            </div>
        </div>

    </div>
</asp:Content>
