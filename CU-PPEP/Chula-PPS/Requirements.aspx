<%@ Page Title="ความต้องการส่งนิสิตฝึกปฏิบัติงานฯ (Internship Quota)" Language="vb" AutoEventWireup="false" MasterPageFile="~/Site.Master" CodeBehind="Requirements.aspx.vb" Inherits=".Requirements" %>
<%@ Register assembly="DevExpress.Web.v23.2, Version=23.2.15.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" namespace="DevExpress.Web" tagprefix="dx" %>
<%@ Register namespace="Microsoft.AspNet.EntityDataSource" tagprefix="EntityDataSource" %>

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
                    <i class="fa fa-calendar-check-o"></i>
                </div>
                <div>
                    <h1 class="ach-hero-title">
                        Internship Quota
                        <span class="ach-mode-badge">ความต้องการรับนิสิต</span>
                    </h1>
                    <p class="ach-hero-subtitle">
                        ความต้องการส่งนิสิตฝึกปฏิบัติงานฯ &middot; ระบุจำนวนนิสิตที่แหล่งฝึกสามารถรับได้ในแต่ละส่วนงาน
                    </p>
                </div>
            </div>
        </div>

        <!-- ==================== STEP 1: SELECT CRITERIA ==================== -->
        <div class="ach-card prc-filter-card">
            <div class="ach-card-header">
                <h3 class="ach-card-title">
                    <span class="prc-step-badge">1</span>
                    เลือกเงื่อนไขการกำหนดความต้องการ
                    <span class="prc-label-en">(Select Requirement Criteria)</span>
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
                            <label class="prc-label" for="<%= ddlLocation.ClientID %>">
                                แหล่งฝึก <span class="prc-label-en">(Site)</span>
                            </label>
                            <asp:DropDownList ID="ddlLocation" runat="server" AutoPostBack="True" CssClass="form-control select2">
                            </asp:DropDownList>
                        </div>
                    </div>
                </div>
                <asp:Label ID="lblValidate" runat="server" Visible="False" CssClass="prc-inline-alert prc-alert-warning">กรุณากำหนดผลัดฝึกของปีที่ต้องการก่อน</asp:Label>
            </div>
        </div>

        <!-- ==================== STEP 2: INTERNSHIP SLOTS TABLE ==================== -->
        <div class="ach-card">
            <div class="ach-card-header">
                <h3 class="ach-card-title">
                    <span class="prc-step-badge">2</span>
                    ระบุจำนวนนิสิตแต่ละส่วนงาน
                    <span class="prc-label-en">(Available Internship Slots)</span>
                </h3>
            </div>
            <div class="ach-card-body">
                <div class="prc-grid-wrap">
                    <asp:GridView ID="grdData" runat="server" CellPadding="0" GridLines="None"
                        AutoGenerateColumns="False" Width="100%" DataKeyNames="WorkID"
                        CssClass="table prc-grid">
                        <RowStyle CssClass="prc-grid-row" HorizontalAlign="Center" />
                        <AlternatingRowStyle CssClass="prc-grid-alt" HorizontalAlign="Center" />
                        <HeaderStyle CssClass="prc-grid-header" Font-Bold="false" HorizontalAlign="Center" VerticalAlign="Middle" />
                        <Columns>
                            <asp:BoundField HeaderText="No." DataField="nRow">
                                <HeaderStyle HorizontalAlign="Center" Width="56px" />
                                <ItemStyle HorizontalAlign="Center" Width="56px" />
                            </asp:BoundField>
                            <asp:BoundField HeaderText="ส่วนงาน / Work Field" DataField="WorkName">
                                <HeaderStyle HorizontalAlign="Left" />
                                <ItemStyle HorizontalAlign="Left" CssClass="prc-col-name" />
                            </asp:BoundField>
                            <asp:TemplateField HeaderText="ร้องขอจากคณะ / Faculty Request">
                                <ItemTemplate>
                                    <asp:TextBox ID="txtQTY1" runat="server" CssClass="prc-qty-input" Text='<%# DataBinder.Eval(Container.DataItem, "QTY1") %>'></asp:TextBox>
                                </ItemTemplate>
                                <HeaderStyle HorizontalAlign="Center" Width="180px" />
                                <ItemStyle HorizontalAlign="Center" VerticalAlign="Middle" Width="180px" />
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="แหล่งฝึกรับได้ / Available Quota">
                                <ItemTemplate>
                                    <asp:TextBox ID="txtQTY2" runat="server" CssClass="prc-qty-input" Text='<%# DataBinder.Eval(Container.DataItem, "QTY2") %>'></asp:TextBox>
                                </ItemTemplate>
                                <HeaderStyle HorizontalAlign="Center" Width="180px" />
                                <ItemStyle HorizontalAlign="Center" VerticalAlign="Middle" Width="180px" />
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="ต้องการเพศ / Gender">
                                <ItemTemplate>
                                    <asp:RadioButtonList ID="optSex" runat="server" RepeatDirection="Horizontal" CssClass="prc-radio-list">
                                        <asp:ListItem Value="M">Male</asp:ListItem>
                                        <asp:ListItem Value="F">Female</asp:ListItem>
                                        <asp:ListItem Selected="True" Value="N">Unspecified</asp:ListItem>
                                    </asp:RadioButtonList>
                                </ItemTemplate>
                                <HeaderStyle HorizontalAlign="Center" Width="260px" />
                                <ItemStyle HorizontalAlign="Center" VerticalAlign="Middle" Width="260px" />
                            </asp:TemplateField>
                        </Columns>
                        <FooterStyle BackColor="#f8fafc" Font-Bold="True" ForeColor="#334155" />
                        <PagerStyle CssClass="dc_pagination dc_paginationC dc_paginationC11" HorizontalAlign="Center" />
                        <SelectedRowStyle BackColor="#ebfaf2" Font-Bold="False" ForeColor="#0f172a" />
                        <EditRowStyle BackColor="#eff6ff" />
                    </asp:GridView>
                </div>

                <div class="prc-same-gender-strip" style="margin-top: 16px;">
                    <div class="prc-same-gender-text">
                        * กรณีไม่ระบุเพศ ต้องการนิสิตเพศเดียวกันหรือไม่
                        <span class="prc-same-gender-sub">If gender is not specified, do you want students of the same gender?</span>
                    </div>
                    <div>
                        <asp:RadioButtonList ID="optGender" runat="server" RepeatDirection="Horizontal" CssClass="prc-radio-list">
                            <asp:ListItem Value="Y">Yes</asp:ListItem>
                            <asp:ListItem Selected="True" Value="N">No</asp:ListItem>
                        </asp:RadioButtonList>
                    </div>
                </div>
            </div>
            <div class="ach-card-footer">
                <div class="prc-submit-bar">
                    <asp:Button ID="cmdSave" runat="server" CssClass="ach-btn ach-btn-primary" Text="Submit" />
                </div>
            </div>
        </div>

        <!-- Legacy commented server controls preserved for designer compatibility
        <asp:RadioButtonList ID="optDay" runat="server" RepeatDirection="Horizontal">
            <asp:ListItem Value="1" Selected="True">จันทร์-ศุกร์</asp:ListItem>
            <asp:ListItem Value="2">จันทร์-เสาร์</asp:ListItem>
            <asp:ListItem Value="3">อื่นๆ (โปรดระบุ)</asp:ListItem>
        </asp:RadioButtonList>
        <asp:TextBox ID="txtDay" runat="server" Width="150px"></asp:TextBox>
        <asp:RadioButtonList ID="optTime" runat="server" RepeatDirection="Horizontal">
            <asp:ListItem Value="1" Selected="True">08.00-16.00 น.</asp:ListItem>
            <asp:ListItem Value="2">09.00-17.00 น.</asp:ListItem>
            <asp:ListItem Value="3">อื่นๆ (โปรดระบุ)</asp:ListItem>
        </asp:RadioButtonList>
        <asp:TextBox ID="txtOfficeTime" runat="server" Width="150px"></asp:TextBox>
        <asp:RadioButton ID="optResidence1" runat="server" Text="แหล่งฝึกมีที่พักให้" AutoPostBack="True" />
        <asp:Panel ID="pnRes1" runat="server" HorizontalAlign="Left" class="block_step1">
            <asp:RadioButtonList ID="optIsPay" runat="server" RepeatDirection="Horizontal">
                <asp:ListItem Value="0" Selected="True">ไม่ต้องเสียค่าใช้จ่าย</asp:ListItem>
                <asp:ListItem Value="1">เสียค่าเช่าโดยประมาณ</asp:ListItem>
            </asp:RadioButtonList>
            <asp:TextBox ID="txtPay" runat="server" Width="60px" CssClass="NumberCenter"></asp:TextBox>
            <asp:RadioButtonList ID="optForce" runat="server" RepeatDirection="Horizontal">
                <asp:ListItem Value="1">ใช่</asp:ListItem>
                <asp:ListItem Value="0" Selected="True">ไม่ใช่</asp:ListItem>
            </asp:RadioButtonList>
            <asp:TextBox ID="txtConfirm" runat="server" Width="50px" CssClass="NumberCenter"></asp:TextBox>
        </asp:Panel>
        <asp:RadioButton ID="optResidence2" runat="server" Text="แหล่งฝึกไม่มีที่พักให้" AutoPostBack="True" />
        <asp:RadioButton ID="optResidence3" runat="server" Text="แหล่งฝึกไม่มีที่พักให้ แต่สามารถประสานงานจัดหาให้ได้" AutoPostBack="True" />
        <asp:RadioButton ID="optResidence4" runat="server" Text="แหล่งฝึกไม่มีที่พักให้ แต่สามารถแนะนำที่พักให้ได้" AutoPostBack="True" />
        <asp:Panel ID="pnRes4" runat="server" class="block_step1">
            <asp:TextBox ID="txtApartmentName" runat="server" Width="200px"></asp:TextBox>
            <asp:TextBox ID="txtApartmentTel" runat="server" Width="200px"></asp:TextBox>
            <asp:TextBox ID="txtApartmentAddress" runat="server" Width="90%"></asp:TextBox>
            <asp:TextBox ID="txtTravel" runat="server" Width="200px"></asp:TextBox>
            <asp:TextBox ID="txtDistance" runat="server" Width="200px"></asp:TextBox>
        </asp:Panel>
        <asp:Label ID="lblStep5" runat="server" Text="งานที่สามารถให้นิสิตฝึกปฏิบัติได้"></asp:Label>
        <asp:Panel ID="pnWorkBrunch" runat="server">
            <asp:RadioButtonList ID="optWorkBrunch" runat="server" RepeatDirection="Horizontal">
                <asp:ListItem Value="1">นิสิตต้องหมุนเวียนฝึกทุกสาขา</asp:ListItem>
                <asp:ListItem Value="2" Selected="True">อยู่ประจำสาขาเดียว</asp:ListItem>
            </asp:RadioButtonList>
            <asp:TextBox ID="txtBrunchDetail" runat="server" Width="600px" Height="55px" TextMode="MultiLine"></asp:TextBox>
        </asp:Panel>
        <asp:Panel ID="pnWorkList" runat="server">
            <asp:CheckBoxList ID="chkWorkList" runat="server">
                <asp:ListItem Value="1">งานบริการผู้ป่วยนอกและผู้ป่วยใน</asp:ListItem>
                <asp:ListItem Value="2">งานด้านเภสัชกรรมคลีนิก</asp:ListItem>
                <asp:ListItem Value="3">งานด้านคลับเวชภัณฑ์</asp:ListItem>
                <asp:ListItem Value="4">งานบริการวิชาการ</asp:ListItem>
                <asp:ListItem Value="5">งานการผลิตยา</asp:ListItem>
                <asp:ListItem Value="6">งานคุ้มครองผู้บริโภคในหน่วยงาน</asp:ListItem>
                <asp:ListItem Value="7">ศึกษาดูงานคุ้มครองผู้บริโภค ณ สำนักงานสาธารณสุขจังหวัด</asp:ListItem>
                <asp:ListItem Value="8">อื่นๆ (โปรดระบุ)</asp:ListItem>
            </asp:CheckBoxList>
            <asp:TextBox ID="txtSpecWork" runat="server" Width="600px"></asp:TextBox>
        </asp:Panel>
        <asp:TextBox ID="txtTopWork" runat="server" Width="600px" TextMode="MultiLine" Height="55px"></asp:TextBox>
        <asp:TextBox ID="txtRemark" runat="server" Width="600px" Height="55px" TextMode="MultiLine"></asp:TextBox>
        <asp:CheckBox ID="chkStatus" runat="server" Checked="True" Text="Active" />
        -->

    </div>
</asp:Content>
