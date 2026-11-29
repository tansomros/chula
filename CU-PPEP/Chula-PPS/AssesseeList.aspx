<%@ Page Title="ประเมินผลการฝึกปฏิบัติงาน (Evaluate Student Internship)" Language="vb" AutoEventWireup="false" MasterPageFile="~/Site.Master" CodeBehind="AssesseeList.aspx.vb" Inherits=".AssesseeList" %>
<%@ Import Namespace="System.Data" %>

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
                    <i class="fa fa-check-square-o"></i>
                </div>
                <div>
                    <h1 class="ach-hero-title">
                        Evaluate Student Internship
                    </h1>
                    <p class="ach-hero-subtitle">
                        <asp:Label ID="lblFor" runat="server"></asp:Label>
                    </p>
                </div>
            </div>
            <div class="ach-hero-actions">
                <div class="prc-year-pill">
                    <i class="fa fa-calendar"></i>
                    <span class="prc-year-pill-label">ปีการศึกษา / Year</span>
                    <span class="prc-year-pill-val">
                        <asp:Label ID="lblYearEn" runat="server"></asp:Label>
                        <asp:Label ID="lblYear" runat="server"></asp:Label>
                    </span>
                </div>
            </div>
        </div>

        <!-- ==================== COURSE & BATCH FILTER CARD ==================== -->
        <div class="ach-card prc-filter-card">
            <div class="ach-card-header">
                <h3 class="ach-card-title">
                    <i class="fa fa-filter"></i>
                    เลือกรายวิชาและผลัดฝึก <span class="prc-label-en">(Select Batch &amp; Course)</span>
                </h3>
            </div>
            <div class="ach-card-body">
                <div class="row">
                    <div class="col-md-5 col-sm-6">
                        <div class="form-group">
                            <label class="prc-label" for="<%= ddlPhase.ClientID %>">
                                ผลัดฝึก <span class="prc-label-en">(Batch)</span>
                            </label>
                            <asp:DropDownList ID="ddlPhase" runat="server" CssClass="form-control select2" AutoPostBack="True">
                            </asp:DropDownList>
                        </div>
                    </div>
                    <div class="col-md-7 col-sm-6">
                        <div class="form-group">
                            <label class="prc-label" for="<%= ddlCourse.ClientID %>">
                                รายวิชา <span class="prc-label-en">(Course)</span>
                            </label>
                            <asp:DropDownList ID="ddlCourse" runat="server" CssClass="form-control select2" AutoPostBack="True">
                            </asp:DropDownList>
                        </div>
                    </div>
                </div>
                <div class="prc-note-strip">
                    <i class="fa fa-info-circle"></i>
                    <asp:Label ID="lblNote" runat="server" Text="เลือกผลัด/รายวิชา เพื่อดูรายชื่อนิสิตที่ต้องการทำประเมิน และจะแสดงเฉพาะรายวิชาที่รับฝึก/รับผิดชอบ"></asp:Label>
                </div>
            </div>
        </div>

        <!-- ==================== STUDENT EVALUATION LIST CARD ==================== -->
        <div class="ach-card">
            <div class="ach-card-header">
                <h3 class="ach-card-title">
                    <i class="fa fa-user-circle-o"></i>
                    รายชื่อนิสิตที่ต้องประเมิน <span class="prc-label-en">(Students to be Evaluated)</span>
                </h3>
                <span class="ach-count-pill">
                    <i class="fa fa-users"></i>
                    <strong><%= dtAssessee.Rows.Count.ToString("#,##0") %></strong>
                </span>
            </div>
            <div class="ach-card-body">

                <!-- Inline Status & Keyword Filter Toolbar -->
                <div class="prc-toolbar-row">
                    <div class="prc-toolbar-group">
                        <div class="prc-toolbar-field">
                            <div class="form-group">
                                <label class="prc-label" for="<%= ddlStatus.ClientID %>">
                                    สถานะ <span class="prc-label-en">(Status)</span>
                                </label>
                                <asp:DropDownList ID="ddlStatus" runat="server" CssClass="form-control select2" AutoPostBack="True">
                                    <asp:ListItem Value="A" Selected="True">All</asp:ListItem>
                                    <asp:ListItem Value="P">Pending</asp:ListItem>
                                    <asp:ListItem Value="C">Completed</asp:ListItem>
                                </asp:DropDownList>
                            </div>
                        </div>
                        <div class="prc-toolbar-field" style="flex: 1 1 260px;">
                            <div class="form-group">
                                <label class="prc-label" for="<%= txtSearch.ClientID %>">
                                    คำค้นหา <span class="prc-label-en">(Search)</span>
                                </label>
                                <asp:TextBox ID="txtSearch" runat="server" CssClass="form-control" placeholder="รหัสนิสิต หรือ ชื่อ-สกุล / Student ID or Name..."></asp:TextBox>
                            </div>
                        </div>
                        <div class="prc-toolbar-btns">
                            <asp:Button ID="cmdFind" runat="server" CssClass="ach-btn ach-btn-primary" Text="Search" />
                        </div>
                    </div>
                </div>

                <asp:Image ID="imgStatus" runat="server" Visible="False" />

                <div class="ach-dt-wrap">
                    <table id="tbAssesseeList" class="table table-hover">
                        <thead>
                            <tr>
                                <th class="text-center" style="width: 52px;">No.</th>
                                <th class="text-center" style="width: 120px;">รหัสนิสิต (ID)</th>
                                <th class="text-left">ชื่อ-สกุล (Name)</th>
                                <th class="text-left">แหล่งฝึก (Internship Site)</th>
                                <th class="text-center" style="width: 90px;">ผลัด (Batch)</th>
                                <th class="text-center">วันที่ฝึก (Period)</th>
                                <th class="text-center" style="width: 115px;">สถานะ (Status)</th>
                                <th class="text-center sorting_disabled" style="width: 115px;">ประเมิน (Evaluate)</th>
                            </tr>
                        </thead>
                        <tbody>
                            <% For Each row As DataRow In dtAssessee.Rows %>
                            <tr>
                                <td class="text-center"><%= Server.HtmlEncode(String.Concat(row("nRow"))) %></td>
                                <td class="text-center">
                                    <span class="prc-code-text"><%= Server.HtmlEncode(String.Concat(row("Student_Code"))) %></span>
                                </td>
                                <td class="text-left">
                                    <span class="prc-student-name"><%= Server.HtmlEncode(String.Concat(row("StudentName"))) %></span>
                                </td>
                                <td class="text-left"><%= Server.HtmlEncode(String.Concat(row("LocationName"))) %></td>
                                <td class="text-center">
                                    <span class="prc-batch-pill"><%= Server.HtmlEncode(String.Concat(row("PhaseNo"))) %></span>
                                </td>
                                <td class="text-center"><%= Server.HtmlEncode(String.Concat(row("PhaseName"))) %></td>
                                <td class="text-center">
                                    <% If String.Concat(row("AssessmentStatus")) = "Y" Then %>
                                    <span class="prc-status-pill prc-status-done">
                                        <i class="fa fa-check-circle"></i> Completed
                                    </span>
                                    <% Else %>
                                    <span class="prc-status-pill prc-status-pending">
                                        <i class="fa fa-clock-o"></i> Pending
                                    </span>
                                    <% End If %>
                                </td>
                                <td class="text-center">
                                    <a href='AssesseeEvaluationGroup.aspx?p=a&std=<%= Server.UrlEncode(String.Concat(row("Student_Code"))) %>&sj=<%= Server.UrlEncode(String.Concat(row("SubjectCode"))) %>'
                                        class="prc-act-eval" title="Evaluate / ประเมินนิสิต" target="_blank">
                                        <i class="fa fa-pencil-square-o" aria-hidden="true"></i> Evaluate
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
            if ($.fn.DataTable && $('#tbAssesseeList').length) {
                var isEn = '<%= If(Request.Cookies("LANG") IsNot Nothing AndAlso Request.Cookies("LANG").Value.ToLower() = "en", "1", "0") %>' === '1';
                $('#tbAssesseeList').DataTable({
                    paging: true,
                    lengthChange: true,
                    searching: true,
                    ordering: true,
                    info: true,
                    autoWidth: false,
                    pageLength: 10,
                    lengthMenu: [[10, 25, 50, 100, -1], [10, 25, 50, 100, isEn ? 'All' : 'ทั้งหมด']],
                    order: [[0, 'asc']],
                    columnDefs: [
                        { orderable: false, searchable: false, targets: [7] }
                    ],
                    language: isEn ? {
                        search: 'Filter',
                        searchPlaceholder: 'Student ID, name, site...',
                        lengthMenu: 'Show _MENU_ entries',
                        info: 'Showing _START_ to _END_ of _TOTAL_ entries',
                        infoEmpty: 'Showing 0 to 0 of 0 entries',
                        infoFiltered: '(filtered from _MAX_ total entries)',
                        emptyTable: 'No students found for evaluation.',
                        zeroRecords: 'No matching students found.',
                        paginate: { first: '«', previous: '‹', next: '›', last: '»' }
                    } : {
                        search: 'ค้นหา',
                        searchPlaceholder: 'รหัสนิสิต ชื่อ หรือแหล่งฝึก...',
                        lengthMenu: 'แสดง _MENU_ รายการ',
                        info: 'แสดง _START_ ถึง _END_ จากทั้งหมด _TOTAL_ รายการ',
                        infoEmpty: 'แสดง 0 ถึง 0 จากทั้งหมด 0 รายการ',
                        infoFiltered: '(กรองจากทั้งหมด _MAX_ รายการ)',
                        emptyTable: 'ไม่พบรายชื่อนิสิตที่ต้องประเมินตามเงื่อนไขที่เลือก',
                        zeroRecords: 'ไม่พบรายชื่อนิสิตที่ตรงกับคำค้นหา',
                        paginate: { first: '«', previous: '‹', next: '›', last: '»' }
                    }
                });
            }
        });
    </script>
</asp:Content>
