<%@ Page Title="สถานะการประเมิน (Evaluation Status)" Language="vb" AutoEventWireup="false" MasterPageFile="~/Site.Master" CodeBehind="StudentAsmStatus.aspx.vb" Inherits=".StudentAsmStatus" %>
<%@ Import Namespace="System.Data" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" runat="server">
    <link rel="stylesheet" type="text/css" href="css/student-achievement.css?v=15" />
    <link rel="stylesheet" type="text/css" href="css/ppep-preceptor.css?v=3" />
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <div class="ach-page">

        <!-- ==================== HERO HEADER ==================== -->
        <div class="ach-hero">
            <div class="ach-hero-left">
                <div class="ach-hero-icon prc-hero-icon-pink">
                    <i class="fa fa-heartbeat"></i>
                </div>
                <div>
                    <h1 class="ach-hero-title">
                        สถานะการประเมิน (Evaluation Status)
                    </h1>
                    <p class="ach-hero-subtitle">
                        ติดตามสถานะการส่งผลการประเมินการฝึกปฏิบัติงานจากอาจารย์ประจำรายวิชา (Advisor) และอาจารย์แหล่งฝึก (Preceptor)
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

        <!-- ==================== EVALUATION STATUS TABLE CARD ==================== -->
        <div class="ach-card">
            <div class="ach-card-header">
                <h3 class="ach-card-title">
                    <i class="fa fa-check-circle"></i>
                    รายการสถานะการประเมิน <span class="prc-label-en">(Status Overview)</span>
                </h3>
                <span class="ach-count-pill">
                    <i class="fa fa-list-ul"></i>
                    <strong><%= dtAsm.Rows.Count.ToString("#,##0") %></strong> รายการ
                </span>
            </div>
            <div class="ach-card-body">
                <div class="ach-dt-wrap">
                    <table id="tbStudentAsmStatus" class="table table-hover">
                        <thead>
                            <tr>
                                <th class="text-center" style="width: 52px;">No.</th>
                                <th class="text-center" style="width: 105px;">รหัสวิชา</th>
                                <th class="text-left">ชื่อรายวิชา</th>
                                <th class="text-left">แหล่งฝึก</th>
                                <th class="text-center" style="width: 120px;">จังหวัด</th>
                                <th class="text-center" style="width: 120px;">ผลัดฝึก</th>
                                <th class="text-center" style="width: 115px;">Advisor</th>
                                <th class="text-center" style="width: 115px;">Preceptor</th>
                            </tr>
                        </thead>
                        <tbody>
                            <% For Each row As DataRow In dtAsm.Rows %>
                            <tr>
                                <td class="text-center"><%= Server.HtmlEncode(String.Concat(row("nRow"))) %></td>
                                <td class="text-center">
                                    <span class="prc-code-text"><%= Server.HtmlEncode(String.Concat(row("SubjectCode"))) %></span>
                                </td>
                                <td class="text-left">
                                    <span class="prc-student-name"><%= Server.HtmlEncode(String.Concat(row("SubjectName"))) %></span>
                                </td>
                                <td class="text-left"><%= Server.HtmlEncode(String.Concat(row("LocationName"))) %></td>
                                <td class="text-center"><%= Server.HtmlEncode(String.Concat(row("ProvinceName"))) %></td>
                                <td class="text-center">
                                    <span class="prc-batch-pill"><%= Server.HtmlEncode(String.Concat(row("PhaseName"))) %></span>
                                </td>
                                <td class="text-center">
                                    <% If String.Concat(row("AStatus")) = "Y" Then %>
                                    <span class="prc-status-pill prc-status-done"><i class="fa fa-check-circle"></i> ประเมินแล้ว</span>
                                    <% Else %>
                                    <span class="prc-status-pill prc-status-pending"><i class="fa fa-clock-o"></i> รอประเมิน</span>
                                    <% End If %>
                                </td>
                                <td class="text-center">
                                    <% If String.Concat(row("PStatus")) = "Y" Then %>
                                    <span class="prc-status-pill prc-status-done"><i class="fa fa-check-circle"></i> ประเมินแล้ว</span>
                                    <% Else %>
                                    <span class="prc-status-pill prc-status-pending"><i class="fa fa-clock-o"></i> รอประเมิน</span>
                                    <% End If %>
                                </td>
                            </tr>
                            <% Next %>
                        </tbody>
                    </table>
                </div>

                <!-- Preserved legacy GridView for code-behind compatibility -->
                <div class="prc-grid-wrap">
                    <asp:GridView ID="grdData" runat="server" CellPadding="0" GridLines="None"
                        AutoGenerateColumns="False" Width="100%" DataKeyNames="LocationID" CssClass="table prc-grid">
                        <Columns>
                            <asp:BoundField HeaderText="No." />
                            <asp:BoundField DataField="SubjectCode" HeaderText="รหัส" />
                            <asp:TemplateField HeaderText="ชื่อรายวิชา">
                                <ItemTemplate>
                                    <asp:Label ID="lblTH" runat="server" CssClass="NameTH"></asp:Label>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:BoundField DataField="LocationName" HeaderText="แหล่งฝึกที่ได้" />
                            <asp:BoundField DataField="ProvinceName" HeaderText="จังหวัด" />
                            <asp:BoundField DataField="TimePhaseName" HeaderText="ผลัดฝึก" />
                            <asp:BoundField DataField="TimePhaseDesc" HeaderText="วันที่ฝึกปฏิบัติ" />
                            <asp:TemplateField HeaderText="รายละเอียด">
                                <ItemTemplate>
                                    <asp:HyperLink ID="hlnkView" runat="server" Target="_blank">ข้อมูลแหล่งฝึก</asp:HyperLink>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Delete" Visible="False">
                                <ItemTemplate>
                                    <asp:ImageButton ID="imgDel" runat="server" ImageUrl="images/icon-delete.png"
                                        CommandArgument='<%# DataBinder.Eval(Container.DataItem, "SubjectCode") %>' />
                                </ItemTemplate>
                            </asp:TemplateField>
                        </Columns>
                    </asp:GridView>
                </div>

                <asp:Label ID="lblResult" runat="server" CssClass="prc-inline-alert prc-alert-info"
                    Text="ไม่พบข้อมูลการฝึกของท่าน"></asp:Label>
            </div>
        </div>

    </div>

    <script type="text/javascript">
        $(function () {
            if ($.fn.DataTable && $('#tbStudentAsmStatus').length) {
                $('#tbStudentAsmStatus').DataTable({
                    paging: true,
                    lengthChange: true,
                    searching: true,
                    ordering: true,
                    info: true,
                    autoWidth: false,
                    pageLength: 10,
                    lengthMenu: [[10, 25, 50, -1], [10, 25, 50, 'ทั้งหมด']],
                    order: [[0, 'asc']],
                    language: {
                        search: 'ค้นหา',
                        searchPlaceholder: 'รหัสวิชา รายวิชา หรือแหล่งฝึก...',
                        lengthMenu: 'แสดง _MENU_ รายการ',
                        info: 'แสดง _START_ ถึง _END_ จากทั้งหมด _TOTAL_ รายการ',
                        infoEmpty: 'แสดง 0 ถึง 0 จากทั้งหมด 0 รายการ',
                        infoFiltered: '(กรองจากทั้งหมด _MAX_ รายการ)',
                        emptyTable: 'ไม่พบข้อมูลสถานะการประเมินในปีการศึกษานี้',
                        zeroRecords: 'ไม่พบข้อมูลที่ตรงกับคำค้นหา',
                        paginate: { first: '«', previous: '‹', next: '›', last: '»' }
                    }
                });
            }
        });
    </script>
</asp:Content>
