<%@ Page Title="อาจารย์แหล่งฝึก (Preceptor List)" Language="vb" AutoEventWireup="false" MasterPageFile="~/Site.Master" CodeBehind="PreceptorList.aspx.vb" Inherits=".PreceptorList" %>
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
                <div class="ach-hero-icon">
                    <i class="fa fa-user-md"></i>
                </div>
                <div>
                    <h1 class="ach-hero-title">
                        รายชื่ออาจารย์แหล่งฝึก (Preceptor Directory)
                    </h1>
                    <p class="ach-hero-subtitle">
                        ค้นหา ตรวจสอบข้อมูลประวัติ การอบรม CPE และบริหารจัดการข้อมูลอาจารย์แหล่งฝึกทั้งหมดในระบบ
                    </p>
                </div>
            </div>
            <div class="ach-hero-actions">
                <a href="PreceptorData.aspx?ActionType=tch&ItemType=pct" class="ach-btn ach-btn-primary">
                    <i class="fa fa-plus-circle"></i> เพิ่มอาจารย์แหล่งฝึกใหม่
                </a>
            </div>
        </div>

        <!-- ==================== SEARCH & FILTER CARD ==================== -->
        <div class="ach-card prc-filter-card">
            <div class="ach-card-header">
                <h3 class="ach-card-title">
                    <i class="fa fa-filter"></i>
                    ค้นหาและกรองข้อมูล <span class="prc-label-en">(Search &amp; Filter)</span>
                </h3>
            </div>
            <div class="ach-card-body">
                <div class="row">
                    <div class="col-md-4 col-sm-6">
                        <div class="form-group">
                            <label class="prc-label" for="<%= ddlLocationFind.ClientID %>">แหล่งฝึก</label>
                            <asp:DropDownList ID="ddlLocationFind" runat="server" AutoPostBack="true" CssClass="form-control select2">
                            </asp:DropDownList>
                        </div>
                    </div>
                    <div class="col-md-5 col-sm-6">
                        <div class="form-group">
                            <label class="prc-label" for="<%= txtSearch.ClientID %>">คำค้นหา</label>
                            <asp:TextBox ID="txtSearch" runat="server" CssClass="form-control"
                                placeholder="ชื่อ, นามสกุล หรือ ชื่อแหล่งฝึก..."></asp:TextBox>
                        </div>
                    </div>
                    <div class="col-md-3 col-sm-12">
                        <div class="prc-filter-actions">
                            <asp:Button ID="cmdFind" runat="server" CssClass="ach-btn ach-btn-primary" Text="ค้นหา" />
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <!-- ==================== PRECEPTOR DIRECTORY TABLE CARD ==================== -->
        <div class="ach-card">
            <div class="ach-card-header">
                <h3 class="ach-card-title">
                    <i class="fa fa-users"></i>
                    อาจารย์แหล่งฝึกทั้งหมด
                </h3>
                <span class="ach-count-pill">
                    <i class="fa fa-list-ul"></i>
                    ทั้งหมด <strong><%= dtPreceptor.Rows.Count.ToString("#,##0") %></strong> ท่าน
                </span>
            </div>
            <div class="ach-card-body">
                <asp:Image ID="Image1" runat="server" Visible="False" />

                <div class="ach-dt-wrap">
                    <table id="tbPreceptorList" class="table table-hover">
                        <thead>
                            <tr>
                                <th class="text-center">ID</th>
                                <th class="text-left">ชื่อ-นามสกุล</th>
                                <th class="text-left">ตำแหน่ง</th>
                                <th class="text-left">สังกัดแหล่งฝึก</th>
                                <th class="text-left">ส่วนงาน</th>
                                <th class="text-left">E-mail</th>
                                <th class="text-left">เบอร์โทร</th>
                                <th class="text-center">CPE</th>
                                <th class="text-center">อบรม</th>
                                <th class="text-center">CV</th>
                                <th class="text-center">อัปเดตล่าสุด</th>
                                <th class="text-center sorting_disabled">จัดการ</th>
                            </tr>
                        </thead>
                        <tbody>
                            <% For Each row As DataRow In dtPreceptor.Rows %>
                            <tr>
                                <td class="text-center">
                                    <span class="prc-code-text"><%= Server.HtmlEncode(String.Concat(row("PersonID"))) %></span>
                                </td>
                                <td class="text-left">
                                    <span class="prc-student-name"><%= Server.HtmlEncode(String.Concat(row("PrefixName"), row("FirstName"), " ", row("LastName"))) %></span>
                                </td>
                                <td class="text-left"><%= Server.HtmlEncode(String.Concat(row("PositionName"))) %></td>
                                <td class="text-left"><%= Server.HtmlEncode(String.Concat(row("LocationName"))) %></td>
                                <td class="text-left"><%= Server.HtmlEncode(String.Concat(row("WorkName"))) %></td>
                                <td class="text-left"><%= Server.HtmlEncode(String.Concat(row("Email"))) %></td>
                                <td class="text-left"><%= Server.HtmlEncode(String.Concat(row("Telephone"))) %></td>
                                <td class="text-center"><%= Server.HtmlEncode(String.Concat(row("Credits"))) %></td>
                                <td class="text-center">
                                    <% If String.Concat(row("IsTraining")) = "Y" Then %>
                                    <span class="prc-status-pill prc-status-done"><i class="fa fa-check"></i> ผ่าน</span>
                                    <% End If %>
                                </td>
                                <td class="text-center">
                                    <% If String.Concat(row("CvPath")) <> "" Then %>
                                    <a href='<%= String.Concat(row("CvPath")) %>' class="std-act-btn std-act-bio" target="_blank" title="ดู CV">
                                        <i class="fa fa-file-text-o"></i> CV
                                    </a>
                                    <% End If %>
                                </td>
                                <td class="text-center"><%= Server.HtmlEncode(String.Concat(row("MWhen"))) %></td>
                                <td class="text-center">
                                    <a href='PreceptorData?ActionType=tch&ItemType=pct&id=<%= Server.UrlEncode(String.Concat(row("PersonID"))) %>'
                                        class="std-act-btn std-act-edit" title="แก้ไข">
                                        <i class="fa fa-pencil"></i> แก้ไข
                                    </a>
                                </td>
                            </tr>
                            <% Next %>
                        </tbody>
                    </table>
                </div>
            </div>
        </div>

    </div>

    <script type="text/javascript">
        $(function () {
            if ($.fn.DataTable && $('#tbPreceptorList').length) {
                $('#tbPreceptorList').DataTable({
                    paging: true,
                    lengthChange: true,
                    searching: true,
                    ordering: true,
                    info: true,
                    autoWidth: false,
                    pageLength: 10,
                    lengthMenu: [[10, 25, 50, 100, -1], [10, 25, 50, 100, 'ทั้งหมด']],
                    order: [[10, 'desc']],
                    columnDefs: [
                        { orderable: false, searchable: false, targets: [9, 11] }
                    ],
                    language: {
                        search: 'ค้นหา',
                        searchPlaceholder: 'ชื่อ ตำแหน่ง หรือแหล่งฝึก...',
                        lengthMenu: 'แสดง _MENU_ รายการ',
                        info: 'แสดง _START_ ถึง _END_ จากทั้งหมด _TOTAL_ รายการ',
                        infoEmpty: 'แสดง 0 ถึง 0 จากทั้งหมด 0 รายการ',
                        infoFiltered: '(กรองจากทั้งหมด _MAX_ รายการ)',
                        emptyTable: 'ไม่พบข้อมูลอาจารย์แหล่งฝึก',
                        zeroRecords: 'ไม่พบข้อมูลที่ตรงกับคำค้นหา',
                        paginate: { first: '«', previous: '‹', next: '›', last: '»' }
                    }
                });
            }
        });
    </script>
</asp:Content>
