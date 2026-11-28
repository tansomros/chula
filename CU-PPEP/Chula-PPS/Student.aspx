<%@ Page Title="ข้อมูลนิสิต" Language="vb" AutoEventWireup="false" MasterPageFile="~/Site.Master"
    CodeBehind="Student.aspx.vb" Inherits=".Student" %>
    <%@ Import Namespace="System.Data" %>
        <asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" runat="server">
            <link rel="stylesheet" type="text/css" href="css/student-achievement.css?v=15" />
        </asp:Content>

        <asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
            <div class="ach-page">

                <!-- ==================== HERO HEADER ==================== -->
                <div class="ach-hero">
                    <div class="ach-hero-left">
                        <div class="ach-hero-icon">
                            <i class="fa fa-graduation-cap"></i>
                        </div>
                        <div>
                            <h1 class="ach-hero-title">
                                ข้อมูลนิสิต (Student Directory)
                            </h1>
                            <p class="ach-hero-subtitle">
                                ค้นหา ตรวจสอบข้อมูลประวัตินิสิต ประวัติการฝึกปฏิบัติงานวิชาชีพ
                                และปรับปรุงข้อมูลทะเบียนนิสิตในระบบ
                            </p>
                        </div>
                    </div>

                    <div class="ach-hero-actions">
                        <a href="StudentPrintBio.aspx?ActionType=std&ItemType=bio" class="ach-btn ach-btn-secondary">
                            <i class="fa fa-print"></i> พิมพ์ประวัตินิสิต
                        </a>
                        <a href="StudentPrintCert.aspx?ActionType=std&ItemType=cert&m=cert"
                            class="ach-btn ach-btn-secondary">
                            <i class="fa fa-certificate"></i> พิมพ์ใบรับรอง
                        </a>
                    </div>
                </div>

                <!-- ==================== SEARCH & FILTER CARD ==================== -->
                <div class="ach-card std-filter-card">
                    <div class="ach-card-header">
                        <h3 class="ach-card-title">
                            <i class="fa fa-filter"></i> ค้นหาและกรองข้อมูลนิสิต
                        </h3>
                    </div>
                    <div class="ach-card-body">
                        <div class="row">
                            <div class="col-md-4 col-sm-6">
                                <div class="form-group">
                                    <label for="<%= ddlMajor.ClientID %>">สาขาวิชา</label>
                                    <asp:DropDownList ID="ddlMajor" runat="server" CssClass="form-control select2">
                                    </asp:DropDownList>
                                </div>
                            </div>

                            <div class="col-md-2 col-sm-6">
                                <div class="form-group">
                                    <label for="<%= ddlLevel.ClientID %>">ชั้นปี</label>
                                    <asp:DropDownList ID="ddlLevel" runat="server" CssClass="form-control select2">
                                        <asp:ListItem Selected="True" Value="0">ทั้งหมด</asp:ListItem>
                                        <asp:ListItem Value="1">ปี 1</asp:ListItem>
                                        <asp:ListItem Value="2">ปี 2</asp:ListItem>
                                        <asp:ListItem Value="3">ปี 3</asp:ListItem>
                                        <asp:ListItem Value="4">ปี 4</asp:ListItem>
                                        <asp:ListItem Value="5">ปี 5</asp:ListItem>
                                        <asp:ListItem Value="6">ปี 6</asp:ListItem>
                                        <asp:ListItem Value="7">ปี 7</asp:ListItem>
                                        <asp:ListItem Value="40">สำเร็จการศึกษา</asp:ListItem>
                                    </asp:DropDownList>
                                </div>
                            </div>

                            <div class="col-md-3 col-sm-6">
                                <div class="form-group">
                                    <label for="<%= txtSearch.ClientID %>">คำค้นหา</label>
                                    <asp:TextBox ID="txtSearch" runat="server" CssClass="form-control"
                                        placeholder="รหัสนิสิต หรือ ชื่อ-นามสกุล..."></asp:TextBox>
                                </div>
                            </div>

                            <div class="col-md-3 col-sm-6">
                                <div class="std-filter-actions">
                                    <asp:Button ID="cmdFind" runat="server" CssClass="ach-btn ach-btn-primary"
                                        Text="ค้นหา" />
                                    <asp:Button ID="cmdAll" runat="server" CssClass="ach-btn ach-btn-secondary"
                                        Text="ดูทั้งหมด" />
                                </div>
                            </div>
                        </div>
                    </div>
                </div>

                <!-- ==================== STUDENT DIRECTORY TABLE CARD ==================== -->
                <div class="ach-card">
                    <div class="ach-card-header">
                        <h3 class="ach-card-title">
                            <i class="fa fa-users"></i> รายชื่อนิสิต
                        </h3>
                        <span class="ach-count-pill">
                            <i class="fa fa-list-ul"></i>
                            ทั้งหมด <strong>
                                <%= dtStd.Rows.Count.ToString("#,##0") %>
                            </strong> คน
                        </span>
                    </div>

                    <div class="ach-card-body">
                        <div class="ach-dt-wrap">
                            <table id="tbStudentList" class="table table-hover">
                                <thead>
                                    <tr>
                                        <th class="text-center" style="width: 130px;">รหัสนิสิต</th>
                                        <th>ชื่อ-นามสกุลนิสิต</th>
                                        <th>สาขาวิชา</th>
                                        <th class="text-center" style="width: 120px;">ชั้นปี</th>
                                        <th class="text-center" style="width: 110px;">สถานะ</th>
                                        <th class="text-right sorting_disabled" style="width: 245px;">การจัดการ</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <% For Each row As DataRow In dtStd.Rows %>
                                        <tr>
                                            <td class="text-center">
                                                <span class="std-code-badge">
                                                    <%= Server.HtmlEncode(String.Concat(row("Student_Code"))) %>
                                                </span>
                                            </td>
                                            <td>
                                                <span class="std-name-text">
                                                    <%= Server.HtmlEncode(String.Concat(row("StudentName"))) %>
                                                </span>
                                            </td>
                                            <td>
                                                <span class="std-major-text">
                                                    <%= Server.HtmlEncode(String.Concat(row("MajorName"))) %>
                                                </span>
                                            </td>
                                            <td class="text-center">
                                                <% If String.Concat(row("ClassName")).Contains("จบ") OrElse
                                                    String.Concat(row("ClassName")).Contains("สำเร็จ") OrElse
                                                    String.Concat(row("ClassName"))="40" Then %>
                                                    <span class="std-year-pill std-year-pill-grad">
                                                        <%= Server.HtmlEncode(String.Concat(row("ClassName"))) %>
                                                    </span>
                                                    <% Else %>
                                                        <span class="std-year-pill">
                                                            <%= Server.HtmlEncode(String.Concat(row("ClassName"))) %>
                                                        </span>
                                                        <% End If %>
                                            </td>
                                            <td class="text-center">
                                                <% If String.Concat(row("StatusFlag"))="A" Then %>
                                                    <span class="std-status-pill std-status-active">Active</span>
                                                    <% Else %>
                                                        <span
                                                            class="std-status-pill std-status-inactive">Inactive</span>
                                                        <% End If %>
                                            </td>
                                            <td class="text-right">
                                                <div class="std-row-actions">
                                                    <a class="std-act-btn std-act-bio"
                                                        href="Student_Bio?ActionType=std&stdcode=<%= Server.UrlEncode(String.Concat(row("Student_Code")))%>"
                                                        target="_blank" title="ดูประวัตินิสิต">
                                                        <i class="fa fa-user"></i> ประวัติ
                                                    </a>
                                                    <a class="std-act-btn std-act-practice"
                                                        href="PracticeHistory?ActionType=std&ItemType=pthistory&stdcode=<%= Server.UrlEncode(String.Concat(row("Student_Code"))) %>"
                                                        target="_blank" title="ดูประวัติการฝึกปฏิบัติงานวิชาชีพ">
                                                        <i class="fa fa-hospital-o"></i> ฝึกงาน
                                                    </a>
                                                    <a class="std-act-btn std-act-edit"
                                                        href="Student_Reg?ActionType=std&ItemType=std&stdcode=<%= Server.UrlEncode(String.Concat(row("Student_Code"))) %>"
                                                        target="_blank" title="แก้ไขข้อมูลนิสิต">
                                                        <i class="fa fa-pencil"></i> แก้ไข
                                                    </a>
                                                </div>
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
                    if ($.fn.DataTable && $('#tbStudentList').length) {
                        $('#tbStudentList').DataTable({
                            paging: true,
                            lengthChange: true,
                            searching: true,
                            ordering: true,
                            info: true,
                            autoWidth: false,
                            pageLength: 10,
                            lengthMenu: [[10, 25, 50, 100, -1], [10, 25, 50, 100, 'ทั้งหมด']],
                            order: [[0, 'asc']],
                            columnDefs: [
                                { orderable: false, searchable: false, targets: [5] }
                            ],
                            language: {
                                search: 'ค้นหา',
                                searchPlaceholder: 'พิมพ์รหัสนิสิต ชื่อ หรือสาขา...',
                                lengthMenu: 'แสดง _MENU_ รายการ',
                                info: 'แสดง _START_ ถึง _END_ จากทั้งหมด _TOTAL_ รายการ',
                                infoEmpty: 'แสดง 0 ถึง 0 จากทั้งหมด 0 รายการ',
                                infoFiltered: '(กรองจากทั้งหมด _MAX_ รายการ)',
                                emptyTable: 'ไม่พบข้อมูลนิสิตตามเงื่อนไขที่เลือก',
                                zeroRecords: 'ไม่พบข้อมูลนิสิตที่ตรงกับคำค้นหา',
                                paginate: {
                                    first: '«',
                                    previous: '‹',
                                    next: '›',
                                    last: '»'
                                }
                            }
                        });
                    }
                });
            </script>
        </asp:Content>