<%@ Page Title="รายการแหล่งฝึก (Internship Sites)" Language="vb" AutoEventWireup="false" MasterPageFile="~/Site.Master"
    CodeBehind="LocationList.aspx.vb" Inherits=".LocationList" %>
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
                            <i class="fa fa-hospital-o"></i>
                        </div>
                        <div>
                            <h1 class="ach-hero-title">
                                แหล่งฝึกปฏิบัติงาน (Internship Sites)
                            </h1>
                            <p class="ach-hero-subtitle">
                                ค้นหา ตรวจสอบรายละเอียด
                                และบริหารจัดการข้อมูลแหล่งฝึกปฏิบัติงานวิชาชีพเภสัชกรรมทั้งหมดในระบบ
                            </p>
                        </div>
                    </div>
                    <div class="ach-hero-actions">
                        <asp:Button ID="cmdNew" runat="server" CssClass="ach-btn ach-btn-primary"
                            Text="+ เพิ่มแหล่งฝึกใหม่" />
                    </div>
                </div>

                <!-- ==================== SEARCH & FILTER CARD ==================== -->
                <div class="ach-card prc-filter-card">
                    <div class="ach-card-header">
                        <h3 class="ach-card-title">
                            <i class="fa fa-filter"></i>
                            ค้นหาและกรองแหล่งฝึก <span class="prc-label-en">(Search &amp; Filter)</span>
                        </h3>
                    </div>
                    <div class="ach-card-body">
                        <div class="row">
                            <div class="col-md-4 col-sm-6">
                                <div class="form-group">
                                    <label class="prc-label" for="<%= ddlType.ClientID %>">
                                        ประเภทแหล่งฝึก <span class="prc-label-en">(Category)</span>
                                    </label>
                                    <asp:DropDownList ID="ddlType" runat="server" CssClass="form-control select2"
                                        AutoPostBack="True">
                                    </asp:DropDownList>
                                </div>
                            </div>
                            <div class="col-md-5 col-sm-6">
                                <div class="form-group">
                                    <label class="prc-label" for="<%= txtSearch.ClientID %>">
                                        ชื่อแหล่งฝึก <span class="prc-label-en">(Site Name)</span>
                                    </label>
                                    <asp:TextBox ID="txtSearch" runat="server" CssClass="form-control"
                                        placeholder="พิมพ์ชื่อแหล่งฝึก หรือจังหวัด..."></asp:TextBox>
                                </div>
                            </div>
                            <div class="col-md-3 col-sm-12">
                                <div class="prc-filter-actions">
                                    <asp:Button ID="cmdFind" runat="server" CssClass="ach-btn ach-btn-primary"
                                        Text="ค้นหา" />
                                </div>
                            </div>
                        </div>
                    </div>
                </div>

                <!-- ==================== LOCATION DIRECTORY TABLE CARD ==================== -->
                <div class="ach-card">
                    <div class="ach-card-header">
                        <h3 class="ach-card-title">
                            <i class="fa fa-building-o"></i>
                            รายการแหล่งฝึกทั้งหมด <span class="prc-label-en">(All Sites)</span>
                        </h3>
                        <span class="ach-count-pill">
                            <i class="fa fa-list-ul"></i>
                            ทั้งหมด <strong>
                                <%= dtLoc.Rows.Count.ToString("#,##0") %>
                            </strong> แห่ง
                        </span>
                    </div>

                    <div class="ach-card-body">
                        <asp:Image ID="imgStatus" runat="server" Visible="False" />

                        <div class="ach-dt-wrap">
                            <table id="tbLocationList" class="table table-hover">
                                <thead>
                                    <tr>
                                        <th class="text-center" style="width: 52px;">No.</th>
                                        <th class="text-center" style="width: 82px;">ID</th>
                                        <th class="text-left">ชื่อแหล่งฝึก (Name)</th>
                                        <th class="text-left" style="width: 145px;">จังหวัด (Province)</th>
                                        <th class="text-center" style="width: 155px;">ประเภท (Group)</th>
                                        <th class="text-center" style="width: 84px;">ภาษา</th>
                                        <th class="text-center" style="width: 96px;">สถานะ</th>
                                        <th class="text-right sorting_disabled" style="width: 165px;">การจัดการ</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <% For Each row As DataRow In dtLoc.Rows %>
                                        <tr>
                                            <td class="text-center">
                                                <%= Server.HtmlEncode(String.Concat(row("nRow"))) %>
                                            </td>
                                            <td class="text-center">
                                                <span class="prc-code-text">
                                                    <%= Server.HtmlEncode(String.Concat(row("LocationID"))) %>
                                                </span>
                                            </td>
                                            <td class="text-left">
                                                <span class="prc-student-name">
                                                    <%= Server.HtmlEncode(String.Concat(row("LocationName"))) %>
                                                </span>
                                            </td>
                                            <td class="text-left">
                                                <%= Server.HtmlEncode(String.Concat(row("ProvinceName"))) %>
                                            </td>
                                            <td class="text-center">
                                                <span class="prc-batch-pill">
                                                    <%= Server.HtmlEncode(String.Concat(row("LocationGroupName"))) %>
                                                </span>
                                            </td>
                                            <td class="text-center">
                                                <span
                                                    style="display: inline-flex; align-items: center; gap: 5px; font-size: 12.5px; color: #334155;">
                                                    <% If String.Concat(row("Lang")).ToUpper()="EN" Then %>
                                                        <img src="images/en.png" width="18" alt="EN"
                                                            style="border-radius: 3px;" />
                                                        <% Else %>
                                                            <img src="images/th.png" width="18" alt="TH"
                                                                style="border-radius: 3px;" />
                                                            <% End If %>
                                                                <span>
                                                                    <%= Server.HtmlEncode(String.Concat(row("Lang"))) %>
                                                                </span>
                                                </span>
                                            </td>
                                            <td class="text-center">
                                                <% If String.Concat(row("IsPublic"))="1" Then %>
                                                    <span class="std-status-pill std-status-active">Active</span>
                                                    <% Else %>
                                                        <span
                                                            class="std-status-pill std-status-inactive">Inactive</span>
                                                        <% End If %>
                                            </td>
                                            <td class="text-right">
                                                <div class="std-row-actions">
                                                    <a class="std-act-btn std-act-bio"
                                                        href='LocationDetail.aspx?ActionType=loc&ItemType=l&lid=<%= Server.UrlEncode(String.Concat(row("LocationID"))) %>'
                                                        target="_blank" title="ดูรายละเอียด">
                                                        <i class="fa fa-search"></i> ดูข้อมูล
                                                    </a>
                                                    <% If Request.Cookies("ROLE_ADM") IsNot Nothing AndAlso Request.Cookies("ROLE_ADM").Value = True Then %>
                                                        <a class="std-act-btn std-act-edit"
                                                            href='Location.aspx?ActionType=loc&ItemType=l&lid=<%= Server.UrlEncode(String.Concat(row("LocationID"))) %>'
                                                            target="_blank" title="แก้ไข">
                                                            <i class="fa fa-pencil"></i> แก้ไข
                                                        </a>
                                                    <% End If %>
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
                    if ($.fn.DataTable && $('#tbLocationList').length) {
                        $('#tbLocationList').DataTable({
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
                                { orderable: false, searchable: false, targets: [7] }
                            ],
                            language: {
                                search: 'ค้นหา',
                                searchPlaceholder: 'ชื่อแหล่งฝึก จังหวัด หรือประเภท...',
                                lengthMenu: 'แสดง _MENU_ รายการ',
                                info: 'แสดง _START_ ถึง _END_ จากทั้งหมด _TOTAL_ รายการ',
                                infoEmpty: 'แสดง 0 ถึง 0 จากทั้งหมด 0 รายการ',
                                infoFiltered: '(กรองจากทั้งหมด _MAX_ รายการ)',
                                emptyTable: 'ไม่พบข้อมูลแหล่งฝึกตามเงื่อนไขที่เลือก',
                                zeroRecords: 'ไม่พบข้อมูลแหล่งฝึกที่ตรงกับคำค้นหา',
                                paginate: { first: '«', previous: '‹', next: '›', last: '»' }
                            }
                        });
                    }
                });
            </script>
        </asp:Content>