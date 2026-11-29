<%@ Page Title="บัญชีผู้ใช้งาน (User Accounts)" Language="vb" AutoEventWireup="false" MasterPageFile="~/Site.Master" CodeBehind="Users.aspx.vb" Inherits=".Users" %>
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
                    <i class="fa fa-users"></i>
                </div>
                <div>
                    <h1 class="ach-hero-title">
                        บัญชีผู้ใช้งาน (User Accounts)
                    </h1>
                    <p class="ach-hero-subtitle">
                        จัดการบัญชีผู้ใช้งาน สิทธิ์การเข้าถึง ภาษาที่แสดงผล และตรวจสอบการเข้าสู่ระบบล่าสุด
                    </p>
                </div>
            </div>
            <div class="ach-hero-actions">
                <a href="UserModify?m=u&s=u" class="ach-btn ach-btn-primary">
                    <i class="fa fa-plus-circle"></i> เพิ่มผู้ใช้งานใหม่
                </a>
            </div>
        </div>

        <!-- ==================== FILTER CARD ==================== -->
        <div class="ach-card prc-filter-card">
            <div class="ach-card-header">
                <h3 class="ach-card-title">
                    <i class="fa fa-filter"></i>
                    ค้นหาและกรองผู้ใช้งาน <span class="prc-label-en">(Search &amp; Filter)</span>
                </h3>
            </div>
            <div class="ach-card-body">
                <div class="row">
                    <div class="col-md-3 col-sm-6">
                        <div class="form-group">
                            <label class="prc-label" for="<%= ddlGroupFind.ClientID %>">
                                กลุ่มผู้ใช้งาน <span class="prc-label-en">(User Group)</span>
                            </label>
                            <asp:DropDownList ID="ddlGroupFind" runat="server" AutoPostBack="true" CssClass="form-control select2">
                            </asp:DropDownList>
                        </div>
                    </div>
                    <div class="col-md-6 col-sm-6">
                        <div class="form-group">
                            <label class="prc-label" for="<%= txtSearch.ClientID %>">
                                คำค้นหา <span class="prc-label-en">(Keyword)</span>
                            </label>
                            <asp:TextBox ID="txtSearch" runat="server" CssClass="form-control"
                                placeholder="ค้นหาจาก Username, ชื่อ-สกุล หรือชื่อแหล่งฝึก..."></asp:TextBox>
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

        <!-- ==================== USERS DIRECTORY TABLE CARD ==================== -->
        <div class="ach-card">
            <div class="ach-card-header">
                <h3 class="ach-card-title">
                    <i class="fa fa-id-card-o"></i>
                    ผู้ใช้งานทั้งหมด
                </h3>
                <span class="ach-count-pill">
                    <i class="fa fa-list-ul"></i>
                    ทั้งหมด <strong><%= dtUser.Rows.Count.ToString("#,##0") %></strong> บัญชี
                </span>
            </div>
            <div class="ach-card-body">
                <asp:Image ID="imgEn" runat="server" Visible="False" />
                <asp:Image ID="imgTh" runat="server" Visible="False" />
                <asp:Image ID="imgStatus" runat="server" Visible="False" />

                <div class="ach-dt-wrap">
                    <table id="tbUserAccounts" class="table table-hover">
                        <thead>
                            <tr>
                                <th class="text-left">Username</th>
                                <th class="text-left">Person Name</th>
                                <th class="text-left">Display Name</th>
                                <th class="text-left">E-mail</th>
                                <th class="text-left">Organization</th>
                                <th class="text-center">Role</th>
                                <th class="text-center">Last Login</th>
                                <th class="text-center">Lang</th>
                                <th class="text-center">Status</th>
                                <th class="text-center sorting_disabled">จัดการ</th>
                            </tr>
                        </thead>
                        <tbody>
                            <% For Each row As DataRow In dtUser.Rows %>
                            <tr>
                                <td class="text-left">
                                    <span class="prc-code-text"><%= Server.HtmlEncode(String.Concat(row("Username"))) %></span>
                                </td>
                                <td class="text-left">
                                    <a href='UserModify?ActionType=user&ItemType=add&uid=<%= Server.UrlEncode(String.Concat(row("UserID"))) %>'
                                        class="prc-student-name" style="text-decoration: none;">
                                        <%= Server.HtmlEncode(String.Concat(row("PersonName"))) %>
                                    </a>
                                </td>
                                <td class="text-left">
                                    <span class="prc-student-name"><%= Server.HtmlEncode(String.Concat(row("DisplayName"))) %></span>
                                </td>
                                <td class="text-left"><%= Server.HtmlEncode(String.Concat(row("Email"))) %></td>
                                <td class="text-left"><%= Server.HtmlEncode(String.Concat(row("LocationName"))) %></td>
                                <td class="text-center">
                                    <span class="prc-batch-pill"><%= Server.HtmlEncode(String.Concat(row("ProfileName"))) %></span>
                                </td>
                                <td class="text-center"><%= Server.HtmlEncode(String.Concat(row("LastLogin"))) %></td>
                                <td class="text-center">
                                    <span style="display: inline-flex; align-items: center; gap: 5px; font-size: 12.5px; color: #334155;">
                                        <% If String.Concat(row("Lang")).ToUpper() = "EN" Then %>
                                        <img src="images/en.png" width="18" alt="EN" style="border-radius: 3px;" />
                                        <% Else %>
                                        <img src="images/th.png" width="18" alt="TH" style="border-radius: 3px;" />
                                        <% End If %>
                                        <span><%= Server.HtmlEncode(String.Concat(row("Lang"))) %></span>
                                    </span>
                                </td>
                                <td class="text-center">
                                    <% If String.Concat(row("StatusFlag")) = "A" Then %>
                                    <span class="std-status-pill std-status-active">Active</span>
                                    <% Else %>
                                    <span class="std-status-pill std-status-inactive">Inactive</span>
                                    <% End If %>
                                </td>
                                <td class="text-center">
                                    <a href='UserModify?ActionType=user&ItemType=add&uid=<%= Server.UrlEncode(String.Concat(row("UserID"))) %>'
                                        class="std-act-btn std-act-edit" title="แก้ไข" target="_blank">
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
            if ($.fn.DataTable && $('#tbUserAccounts').length) {
                $('#tbUserAccounts').DataTable({
                    paging: true,
                    lengthChange: true,
                    searching: true,
                    ordering: true,
                    info: true,
                    autoWidth: false,
                    pageLength: 10,
                    lengthMenu: [[10, 25, 50, 100, -1], [10, 25, 50, 100, 'ทั้งหมด']],
                    order: [[6, 'desc']],
                    columnDefs: [
                        { orderable: false, searchable: false, targets: [9] }
                    ],
                    language: {
                        search: 'ค้นหา',
                        searchPlaceholder: 'Username ชื่อ หรือแหล่งฝึก...',
                        lengthMenu: 'แสดง _MENU_ รายการ',
                        info: 'แสดง _START_ ถึง _END_ จากทั้งหมด _TOTAL_ รายการ',
                        infoEmpty: 'แสดง 0 ถึง 0 จากทั้งหมด 0 รายการ',
                        infoFiltered: '(กรองจากทั้งหมด _MAX_ รายการ)',
                        emptyTable: 'ไม่พบข้อมูลผู้ใช้งาน',
                        zeroRecords: 'ไม่พบข้อมูลที่ตรงกับคำค้นหา',
                        paginate: { first: '«', previous: '‹', next: '›', last: '»' }
                    }
                });
            }
        });
    </script>
</asp:Content>
