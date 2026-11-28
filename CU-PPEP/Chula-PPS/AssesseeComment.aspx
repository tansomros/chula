<%@ Page Title="ประเมินจุดเด่น/จุดด้อย นิสิต (Strengths & Weaknesses)" Language="vb" AutoEventWireup="false" MasterPageFile="~/Site.Master" CodeBehind="AssesseeComment.aspx.vb" Inherits=".AssesseeComment" %>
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
                <div class="ach-hero-icon prc-hero-icon-amber">
                    <i class="fa fa-thumbs-o-up"></i>
                </div>
                <div>
                    <h1 class="ach-hero-title">
                        Evaluation of Student&#39;s Strengths / Weaknesses
                        <span class="ach-mode-badge ach-mode-badge-edit">No Score</span>
                    </h1>
                    <p class="ach-hero-subtitle">
                        ประเมินจุดเด่น / จุดด้อย นิสิต (ไม่มีคะแนน) &middot; บันทึกข้อเสนอแนะเพื่อพัฒนานิสิตฝึกปฏิบัติงาน
                    </p>
                </div>
            </div>
            <div class="ach-hero-actions">
                <div class="prc-year-pill">
                    <i class="fa fa-calendar"></i>
                    <span class="prc-year-pill-label">ปีการศึกษา / Year</span>
                    <span class="prc-year-pill-val">
                        <asp:Label ID="lblYear" runat="server"></asp:Label>
                        <asp:Label ID="lblYearEn" runat="server"></asp:Label>
                    </span>
                </div>
            </div>
        </div>

        <!-- ==================== FILTER CARD ==================== -->
        <div class="ach-card prc-filter-card">
            <div class="ach-card-header">
                <h3 class="ach-card-title">
                    <i class="fa fa-filter"></i>
                    ค้นหาและกรองข้อมูล <span class="prc-label-en">(Search &amp; Filter)</span>
                </h3>
            </div>
            <div class="ach-card-body">
                <div class="row">
                    <div class="col-md-5 col-sm-6">
                        <div class="form-group">
                            <label class="prc-label" for="<%= ddlLocation.ClientID %>">
                                แหล่งฝึก <span class="prc-label-en">(Site)</span>
                            </label>
                            <asp:DropDownList ID="ddlLocation" runat="server" CssClass="form-control select2" AutoPostBack="True">
                            </asp:DropDownList>
                        </div>
                    </div>
                    <div class="col-md-4 col-sm-6">
                        <div class="form-group">
                            <label class="prc-label" for="<%= ddlPhase.ClientID %>">
                                ผลัดฝึก <span class="prc-label-en">(Batch)</span>
                            </label>
                            <asp:DropDownList ID="ddlPhase" runat="server" CssClass="form-control select2" AutoPostBack="True">
                            </asp:DropDownList>
                        </div>
                    </div>
                    <div class="col-md-3 col-sm-12">
                        <div class="form-group">
                            <label class="prc-label" for="<%= txtSearch.ClientID %>">
                                คำค้นหา <span class="prc-label-en">(Keyword)</span>
                            </label>
                            <asp:TextBox ID="txtSearch" runat="server" CssClass="form-control" placeholder="รหัสนิสิต หรือ ชื่อ-สกุล..."></asp:TextBox>
                        </div>
                    </div>
                </div>
                <div class="prc-toolbar-btns" style="margin-top: 6px;">
                    <asp:Button ID="cmdFind" runat="server" CssClass="ach-btn ach-btn-primary" Text="ค้นหา" />
                    <asp:Button ID="cmdNoScore" runat="server" CssClass="ach-btn prc-btn-amber-soft" Text="เฉพาะที่ยังไม่ประเมิน" />
                    <asp:Button ID="cmdAll" runat="server" CssClass="ach-btn ach-btn-secondary" Text="ดูทั้งหมด" />
                </div>
            </div>
        </div>

        <!-- ==================== STUDENT LIST CARD ==================== -->
        <div class="ach-card">
            <div class="ach-card-header">
                <h3 class="ach-card-title">
                    <i class="fa fa-user-circle-o"></i>
                    รายชื่อนิสิตที่ต้องประเมิน <span class="prc-label-en">(Student List)</span>
                </h3>
                <span class="ach-count-pill">
                    <i class="fa fa-users"></i>
                    <strong><%= dtSwot.Rows.Count.ToString("#,##0") %></strong>
                </span>
            </div>
            <div class="ach-card-body">

                <asp:Image ID="imgStatus" runat="server" Visible="False" />

                <div class="ach-dt-wrap">
                    <table id="tbAssesseeComment" class="table table-hover">
                        <thead>
                            <tr>
                                <th class="text-center" style="width: 52px;">No.</th>
                                <th class="text-center" style="width: 120px;">รหัสนิสิต (ID)</th>
                                <th class="text-left">ชื่อ-สกุล (Name)</th>
                                <th class="text-left">รายวิชา (Course)</th>
                                <th class="text-center" style="width: 90px;">ผลัด (Batch)</th>
                                <th class="text-center">วันที่ฝึก (Period)</th>
                                <th class="text-center" style="width: 115px;">สถานะ (Status)</th>
                                <th class="text-center sorting_disabled" style="width: 115px;">ประเมิน (Evaluate)</th>
                            </tr>
                        </thead>
                        <tbody>
                            <% For Each row As DataRow In dtSwot.Rows %>
                            <tr>
                                <td class="text-center"><%= Server.HtmlEncode(String.Concat(row("nRow"))) %></td>
                                <td class="text-center">
                                    <span class="prc-code-text"><%= Server.HtmlEncode(String.Concat(row("Student_Code"))) %></span>
                                </td>
                                <td class="text-left">
                                    <span class="prc-student-name"><%= Server.HtmlEncode(String.Concat(row("StudentName"))) %></span>
                                </td>
                                <td class="text-left"><%= Server.HtmlEncode(String.Concat(row("SubjectName"))) %></td>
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
                                    <a href="AssessmentStudentComment.aspx?std=<%= Server.UrlEncode(String.Concat(row("Student_Code"))) %>&sj=<%= Server.UrlEncode(String.Concat(row("SubjectCode"))) %>&tp=<%= Server.UrlEncode(String.Concat(row("TimePhaseID"))) %>&ph=<%= Server.UrlEncode(String.Concat(row("PhaseID"))) %>"
                                        class="prc-act-eval" title="Evaluate / ประเมินจุดเด่น-จุดด้อย" target="_blank">
                                        <i class="fa fa-pencil-square-o" aria-hidden="true"></i> Evaluate
                                    </a>
                                </td>
                            </tr>
                            <% Next %>
                        </tbody>
                    </table>
                </div>

                <!-- Preserved legacy GridView for code-behind compatibility -->
                <div class="prc-grid-wrap" style="margin-top: 12px;">
                    <asp:GridView ID="grdData" CssClass="table prc-grid"
                        runat="server" CellPadding="0" GridLines="None"
                        AutoGenerateColumns="False" Width="100%">
                        <RowStyle CssClass="prc-grid-row" HorizontalAlign="Center" />
                        <AlternatingRowStyle CssClass="prc-grid-alt" HorizontalAlign="Center" />
                        <HeaderStyle CssClass="prc-grid-header" Font-Bold="False" HorizontalAlign="Center" VerticalAlign="Middle" />
                        <Columns>
                            <asp:BoundField HeaderText="No." DataField="nRow">
                                <ItemStyle HorizontalAlign="Center" VerticalAlign="Middle" Width="40px" />
                            </asp:BoundField>
                            <asp:BoundField DataField="Student_Code" HeaderText="รหัสนิสิต (ID)">
                                <ItemStyle Width="100px" CssClass="prc-col-code" />
                            </asp:BoundField>
                            <asp:BoundField DataField="StudentName" HeaderText="ชื่อ-สกุล (Name)">
                                <HeaderStyle HorizontalAlign="Left" />
                                <ItemStyle HorizontalAlign="Left" CssClass="prc-col-name" />
                            </asp:BoundField>
                            <asp:BoundField DataField="PhaseNo" HeaderText="ผลัด (Batch)">
                                <ItemStyle Width="80px" />
                            </asp:BoundField>
                            <asp:BoundField DataField="PhaseName" HeaderText="วันที่ฝึก (Date)" />
                            <asp:TemplateField HeaderText="สถานะ (Status)">
                                <ItemTemplate>
                                    <asp:ImageButton ID="imgStatus" runat="server" ImageUrl="images/icon-ok.png" Visible='<%# ConvertYN2Boolean(DataBinder.Eval(Container.DataItem, "AssessmentStatus")) %>' />
                                </ItemTemplate>
                                <ItemStyle HorizontalAlign="Center" VerticalAlign="Middle" Width="60px" />
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Action">
                                <ItemTemplate>
                                    <asp:ImageButton ID="imgEdit" runat="server" ImageUrl="images/icon-edit.png"
                                        CommandArgument='<%# DataBinder.Eval(Container.DataItem, "Student_Code") %>' />
                                </ItemTemplate>
                                <ItemStyle HorizontalAlign="Center" VerticalAlign="Middle" Width="60px" />
                            </asp:TemplateField>
                        </Columns>
                    </asp:GridView>
                </div>

            </div>
        </div>

    </div>

    <script type="text/javascript">
        $(function () {
            if ($.fn.DataTable && $('#tbAssesseeComment').length) {
                var isEn = '<%= If(Request.Cookies("LANG") IsNot Nothing AndAlso Request.Cookies("LANG").Value.ToLower() = "en", "1", "0") %>' === '1';
                $('#tbAssesseeComment').DataTable({
                    paging: true,
                    lengthChange: true,
                    searching: true,
                    ordering: true,
                    info: true,
                    autoWidth: false,
                    pageLength: 25,
                    lengthMenu: [[10, 25, 50, 100, -1], [10, 25, 50, 100, isEn ? 'All' : 'ทั้งหมด']],
                    order: [[0, 'asc']],
                    columnDefs: [
                        { orderable: false, searchable: false, targets: [7] }
                    ],
                    language: isEn ? {
                        search: 'Filter',
                        searchPlaceholder: 'Student ID, name, course...',
                        lengthMenu: 'Show _MENU_ entries',
                        info: 'Showing _START_ to _END_ of _TOTAL_ entries',
                        infoEmpty: 'Showing 0 to 0 of 0 entries',
                        infoFiltered: '(filtered from _MAX_ total entries)',
                        emptyTable: 'No students found for evaluation.',
                        zeroRecords: 'No matching students found.',
                        paginate: { first: '«', previous: '‹', next: '›', last: '»' }
                    } : {
                        search: 'ค้นหา',
                        searchPlaceholder: 'รหัสนิสิต ชื่อ หรือรายวิชา...',
                        lengthMenu: 'แสดง _MENU_ รายการ',
                        info: 'แสดง _START_ ถึง _END_ จากทั้งหมด _TOTAL_ รายการ',
                        infoEmpty: 'แสดง 0 ถึง 0 จากทั้งหมด 0 รายการ',
                        infoFiltered: '(กรองจากทั้งหมด _MAX_ รายการ)',
                        emptyTable: 'ไม่พบรายชื่อนิสิตตามเงื่อนไขที่เลือก',
                        zeroRecords: 'ไม่พบรายชื่อนิสิตที่ตรงกับคำค้นหา',
                        paginate: { first: '«', previous: '‹', next: '›', last: '»' }
                    }
                });
            }
        });
    </script>
</asp:Content>
