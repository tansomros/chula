<%@ Page Title="ผลการคัดเลือกและจัดสรรแหล่งฝึก (Placement Results)" Language="vb" AutoEventWireup="false" MasterPageFile="~/Site.Master" CodeBehind="ResultStudent.aspx.vb" Inherits=".ResultStudent" %>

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
                    <i class="fa fa-star"></i>
                </div>
                <div>
                    <h1 class="ach-hero-title">
                        ผลการคัดเลือก / จัดสรรแหล่งฝึก
                    </h1>
                    <p class="ach-hero-subtitle">
                        ตรวจสอบผลการคัดเลือกแหล่งฝึกปฏิบัติงานวิชาชีพ ผลัดฝึก และช่วงวันที่เข้าฝึกในแต่ละปีการศึกษา
                    </p>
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
                <div class="text-center">
                    <asp:UpdateProgress ID="UpdateProgress1" runat="server" DisplayAfter="0">
                        <ProgressTemplate>
                            <div class="prc-progress-bar">
                                <i class="fa fa-spinner fa-spin"></i> กำลังโหลดข้อมูล...
                            </div>
                        </ProgressTemplate>
                    </asp:UpdateProgress>
                </div>
            </div>
        </div>

        <!-- ==================== RESULTS CARD ==================== -->
        <div class="ach-card">
            <div class="ach-card-header">
                <h3 class="ach-card-title">
                    <i class="fa fa-hospital-o"></i>
                    ผลการคัดเลือกแหล่งฝึก <span class="prc-label-en">(Placement Results)</span>
                </h3>
            </div>
            <div class="ach-card-body">
                <div class="prc-grid-wrap">
                    <asp:GridView ID="grdData" runat="server" CellPadding="0" GridLines="None"
                        AutoGenerateColumns="False" Width="100%" DataKeyNames="LocationID"
                        CssClass="table prc-grid">
                        <RowStyle CssClass="prc-grid-row" HorizontalAlign="Center" />
                        <AlternatingRowStyle CssClass="prc-grid-alt" HorizontalAlign="Center" />
                        <HeaderStyle CssClass="prc-grid-header" Font-Bold="False" HorizontalAlign="Center" VerticalAlign="Middle" />
                        <Columns>
                            <asp:BoundField HeaderText="No.">
                                <HeaderStyle HorizontalAlign="Center" Width="54px" />
                                <ItemStyle HorizontalAlign="Center" VerticalAlign="Middle" Width="54px" />
                            </asp:BoundField>
                            <asp:BoundField DataField="SubjectCode" HeaderText="รหัสวิชา">
                                <HeaderStyle HorizontalAlign="Center" Width="105px" />
                                <ItemStyle HorizontalAlign="Center" VerticalAlign="Middle" Width="105px" CssClass="prc-col-code" />
                            </asp:BoundField>
                            <asp:TemplateField HeaderText="ชื่อรายวิชา">
                                <ItemTemplate>
                                    <asp:Label ID="lblTH" runat="server" CssClass="prc-topic-name"></asp:Label>
                                </ItemTemplate>
                                <HeaderStyle HorizontalAlign="Left" />
                                <ItemStyle HorizontalAlign="Left" VerticalAlign="Middle" />
                            </asp:TemplateField>
                            <asp:BoundField DataField="LocationName" HeaderText="แหล่งฝึกที่ได้">
                                <HeaderStyle HorizontalAlign="Left" />
                                <ItemStyle HorizontalAlign="Left" VerticalAlign="Middle" CssClass="prc-col-name" />
                            </asp:BoundField>
                            <asp:BoundField DataField="ProvinceName" HeaderText="จังหวัด">
                                <HeaderStyle HorizontalAlign="Center" Width="120px" />
                                <ItemStyle HorizontalAlign="Center" Width="120px" />
                            </asp:BoundField>
                            <asp:BoundField DataField="TimePhaseName" HeaderText="ผลัดฝึก">
                                <HeaderStyle HorizontalAlign="Center" Width="95px" />
                                <ItemStyle HorizontalAlign="Center" Width="95px" />
                            </asp:BoundField>
                            <asp:BoundField DataField="TimePhaseDesc" HeaderText="วันที่ฝึกปฏิบัติ">
                                <HeaderStyle HorizontalAlign="Center" />
                                <ItemStyle HorizontalAlign="Center" />
                            </asp:BoundField>
                            <asp:TemplateField HeaderText="รายละเอียด">
                                <ItemTemplate>
                                    <asp:HyperLink ID="hlnkView" runat="server" Target="_blank" CssClass="prc-act-eval">ข้อมูลแหล่งฝึก</asp:HyperLink>
                                </ItemTemplate>
                                <HeaderStyle HorizontalAlign="Center" Width="130px" />
                                <ItemStyle HorizontalAlign="Center" VerticalAlign="Middle" Width="130px" />
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Delete" Visible="False">
                                <ItemTemplate>
                                    <asp:ImageButton ID="imgDel" runat="server" ImageUrl="images/icon-delete.png"
                                        CommandArgument='<%# DataBinder.Eval(Container.DataItem, "SubjectCode") %>' />
                                </ItemTemplate>
                                <ItemStyle HorizontalAlign="Center" VerticalAlign="Middle" />
                            </asp:TemplateField>
                        </Columns>
                        <FooterStyle BackColor="#f8fafc" Font-Bold="True" ForeColor="#334155" />
                        <PagerStyle CssClass="dc_pagination dc_paginationC dc_paginationC11" HorizontalAlign="Center" />
                        <SelectedRowStyle BackColor="#ebfaf2" Font-Bold="False" ForeColor="#0f172a" />
                        <EditRowStyle BackColor="#eff6ff" />
                    </asp:GridView>
                </div>

                <asp:Label ID="lblResult" runat="server" CssClass="prc-inline-alert prc-alert-info"
                    Text="ยังไม่ได้รับคัดเลือกแหล่งฝึกให้"></asp:Label>
                <asp:Label ID="lblMsg" runat="server" CssClass="prc-inline-alert prc-alert-warning"
                    Text="ยังไม่ถึงกำหนดวันประกาศผล &lt;br/&gt; แต่ท่านสามารถเลือกดูปีย้อนหลังได้"></asp:Label>
            </div>
        </div>

    </div>
</asp:Content>
