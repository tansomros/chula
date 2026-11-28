<%@ Page Title="" Language="vb" AutoEventWireup="false" MasterPageFile="~/Site.Master" CodeBehind="StudentSeniorProject.aspx.vb" Inherits=".StudentSeniorProject" %>
<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" runat="server">
    <link rel="stylesheet" type="text/css" href="css/student-achievement.css?v=14" />
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <div class="ach-page">
        <asp:HiddenField ID="hdStudentCode" runat="server" />

        <!-- Hero Header -->
        <div class="ach-hero">
            <div class="ach-hero-left">
                <div class="ach-hero-icon">
                    <i class="fa fa-graduation-cap"></i>
                </div>
                <div>
                    <h1 class="ach-hero-title">โครงการปริญญานิพนธ์</h1>
                    <p class="ach-hero-subtitle">บันทึกชื่อโครงการปริญญานิพนธ์ (ภาษาไทย / ภาษาอังกฤษ) และอาจารย์ที่ปรึกษาโครงการ สำหรับแสดงใน CV นิสิต และระบบ CU-PFIS</p>
                </div>
            </div>
            <div class="ach-hero-actions">
                <asp:HyperLink ID="lnkBackToList" runat="server" CssClass="ach-btn ach-btn-secondary" Visible="False" NavigateUrl="StudentSeniorProject.aspx?ActionType=senior">
                    <i class="fa fa-list"></i> รายการโครงการทั้งหมด
                </asp:HyperLink>
                <asp:HyperLink ID="lnkStudentBio" runat="server" CssClass="ach-btn ach-btn-secondary" NavigateUrl="Student_Bio.aspx?ActionType=mnuStudentBio">
                    <i class="fa fa-user"></i> ข้อมูลประวัตินิสิต
                </asp:HyperLink>
            </div>
        </div>

        <!-- ==================== SINGLE STUDENT MODE (FORM / VIEW) ==================== -->
        <div id="pnStudentMode" runat="server">
            <!-- Student Profile Strip -->
            <div class="ach-profile-strip">
                <div class="ach-profile-identity">
                    <div class="ach-profile-avatar">
                        <i class="fa fa-graduation-cap"></i>
                    </div>
                    <div>
                        <div class="ach-profile-name">
                            <asp:Label ID="lblStudentName" runat="server"></asp:Label>
                        </div>
                        <div class="ach-profile-meta">
                            <span class="ach-meta-chip ach-meta-chip-code">
                                <i class="fa fa-id-badge"></i>
                                <asp:Label ID="lblStudentCode" runat="server"></asp:Label>
                            </span>
                            <span class="ach-meta-chip">
                                <i class="fa fa-flask"></i>
                                <asp:Label ID="lblMajorName" runat="server"></asp:Label>
                            </span>
                            <span class="ach-meta-chip">
                                <i class="fa fa-bookmark-o"></i>
                                <asp:Label ID="lblStudyYear" runat="server"></asp:Label>
                            </span>
                        </div>
                    </div>
                </div>
                <div class="spj-status-wrap">
                    <span id="spStatusPill" runat="server" class="bio-pill bio-pill-amber">
                        <i class="fa fa-clock-o"></i>
                        <asp:Label ID="lblStatusBadge" runat="server" Text="ยังไม่ได้บันทึกข้อมูลโครงการ"></asp:Label>
                    </span>
                    <div class="spj-updated-text">
                        <asp:Label ID="lblLastUpdated" runat="server"></asp:Label>
                    </div>
                </div>
            </div>

            <!-- Inline Validation / Info Alert -->
            <div id="pnAlert" runat="server" class="spj-alert spj-alert-danger" visible="false">
                <i class="fa fa-exclamation-circle"></i>
                <asp:Label ID="lblAlertMsg" runat="server"></asp:Label>
            </div>

            <!-- Main Form Card -->
            <div class="ach-card">
                <div class="ach-card-header">
                    <h3 class="ach-card-title">
                        <i class="fa fa-file-text-o"></i> ข้อมูลโครงการปริญญานิพนธ์ (Senior Project)
                    </h3>
                </div>
                <div class="ach-card-body">
                    <!-- Section 1: อาจารย์ที่ปรึกษาและข้อมูลพื้นฐานโครงการ -->
                    <div class="ach-section">
                        <div class="ach-section-head">
                            <span class="ach-section-num">1</span>
                            <h4 class="ach-section-title">อาจารย์ที่ปรึกษาและรายละเอียดโครงการ</h4>
                            <span class="ach-section-hint">ช่องที่มี <span class="ach-star-red">*</span> จำเป็นต้องระบุ</span>
                        </div>

                        <div class="row">
                            <div class="col-md-4 col-sm-6">
                                <div class="form-group">
                                    <label>ปีการศึกษา (พ.ศ.) <span class="ach-star-red">*</span></label>
                                    <asp:DropDownList ID="ddlAcademicYear" runat="server" CssClass="form-control select2">
                                    </asp:DropDownList>
                                </div>
                            </div>
                            <div class="col-md-8 col-sm-6">
                                <div class="form-group">
                                    <label>รูปแบบโครงการ</label>
                                    <div class="reg-radio-inline">
                                        <asp:RadioButtonList ID="rblProjectType" runat="server" RepeatDirection="Horizontal">
                                            <asp:ListItem Selected="True" Value="รายบุคคล">รายบุคคล (Individual)</asp:ListItem>
                                            <asp:ListItem Value="รายกลุ่ม">รายกลุ่ม (Group)</asp:ListItem>
                                        </asp:RadioButtonList>
                                    </div>
                                </div>
                            </div>
                        </div>

                        <div class="row">
                            <div class="col-md-6 col-sm-12">
                                <div class="form-group">
                                    <label>อาจารย์ที่ปรึกษาหลักโครงการปริญญานิพนธ์ (Senior Project Advisor) <span class="ach-star-red">*</span></label>
                                    <asp:DropDownList ID="ddlSeniorProjectAdvisor" runat="server" CssClass="form-control select2">
                                    </asp:DropDownList>
                                    <span class="reg-field-hint">ข้อมูลอาจารย์ที่ปรึกษาโครงการฯ จะถูกเชื่อมโยงกับข้อมูลประวัตินิสิตและระบบ CU-PFIS โดยอัตโนมัติ</span>
                                </div>
                            </div>
                            <div class="col-md-6 col-sm-12">
                                <div class="form-group">
                                    <label>อาจารย์ที่ปรึกษาร่วม (Co-Advisors) <span class="spj-opt-tag">(เลือกได้มากกว่า 1 ท่าน / ถ้ามี)</span></label>
                                    <asp:ListBox ID="lstCoAdvisors" runat="server" SelectionMode="Multiple" CssClass="form-control select2"
                                        data-placeholder="คลิกเพื่อเลือกอาจารย์ที่ปรึกษาร่วม (เลือกได้มากกว่า 1 ท่าน)"></asp:ListBox>
                                    <span class="reg-field-hint">สามารถพิมพ์ชื่ออาจารย์เพื่อค้นหา และเพิ่มได้มากกว่า 1 ท่าน</span>
                                </div>
                            </div>
                        </div>

                        <div class="row" id="rowGroupMembers">
                            <div class="col-md-12">
                                <div class="form-group" style="margin-bottom:0;">
                                    <label>รายชื่อสมาชิกในกลุ่ม <span class="spj-opt-tag">(กรณีทำเป็นรายกลุ่ม)</span></label>
                                    <asp:TextBox ID="txtGroupMembers" runat="server" CssClass="form-control" MaxLength="1000"
                                        placeholder="ระบุรหัสนิสิต และชื่อ-นามสกุลเพื่อนร่วมกลุ่ม เช่น 6530000133 นายสมชาย ใจดี, 6530000233 นางสาวสมหญิง รักเรียน"></asp:TextBox>
                                </div>
                            </div>
                        </div>
                    </div>

                    <!-- Section 2: ชื่อโครงการภาษาไทย และ ภาษาอังกฤษ (ข้อ 7) -->
                    <div class="ach-section">
                        <div class="ach-section-head">
                            <span class="ach-section-num">2</span>
                            <h4 class="ach-section-title">ชื่อโครงการปริญญานิพนธ์ (ภาษาไทย และ ภาษาอังกฤษ)</h4>
                        </div>

                        <div class="row">
                            <div class="col-md-12">
                                <div class="form-group">
                                    <label>ชื่อโครงการปริญญานิพนธ์ (ภาษาไทย) <span class="ach-star-red">*</span></label>
                                    <asp:RequiredFieldValidator ID="rfvTitleTh" runat="server"
                                        ControlToValidate="txtTitleTh" CssClass="reg-val-msg" ErrorMessage="โปรดกรอกชื่อโครงการภาษาไทย" Display="Dynamic">
                                    </asp:RequiredFieldValidator>
                                    <asp:TextBox ID="txtTitleTh" runat="server" CssClass="form-control" TextMode="MultiLine" Rows="2" MaxLength="500"
                                        placeholder="กรอกชื่อโครงการปริญญานิพนธ์ฉบับเต็มเป็นภาษาไทย..."></asp:TextBox>
                                </div>
                            </div>
                        </div>

                        <div class="row">
                            <div class="col-md-12">
                                <div class="form-group">
                                    <label>ชื่อโครงการปริญญานิพนธ์ (ภาษาอังกฤษ / English Title) <span class="ach-star-red">*</span></label>
                                    <asp:RequiredFieldValidator ID="rfvTitleEn" runat="server"
                                        ControlToValidate="txtTitleEn" CssClass="reg-val-msg" ErrorMessage="โปรดกรอกชื่อโครงการภาษาอังกฤษ" Display="Dynamic">
                                    </asp:RequiredFieldValidator>
                                    <asp:TextBox ID="txtTitleEn" runat="server" CssClass="form-control" TextMode="MultiLine" Rows="2" MaxLength="500"
                                        placeholder="Enter full Senior Project title in English..."></asp:TextBox>
                                </div>
                            </div>
                        </div>

                        <div class="row">
                            <div class="col-md-12">
                                <div class="form-group" style="margin-bottom:0;">
                                    <label>หมายเหตุ / รายละเอียดเพิ่มเติม <span class="spj-opt-tag">(ถ้ามี)</span></label>
                                    <asp:TextBox ID="txtRemark" runat="server" CssClass="form-control" TextMode="MultiLine" Rows="2" MaxLength="1000"
                                        placeholder="หมายเหตุเพิ่มเติมเกี่ยวกับโครงการ (ไม่บังคับ)"></asp:TextBox>
                                </div>
                            </div>
                        </div>
                    </div>

                    <!-- Section 3: ยืนยันความถูกต้อง -->
                    <div class="ach-section">
                        <div class="ach-confirm-card">
                            <div class="ach-confirm-icon">
                                <i class="fa fa-check-square-o"></i>
                            </div>
                            <div>
                                <asp:CheckBox ID="chkSelfConfirm" runat="server" Checked="True"
                                    Text="&nbsp;ข้าพเจ้าขอรับรองว่าชื่อโครงการปริญญานิพนธ์ (ภาษาไทย/ภาษาอังกฤษ) และชื่ออาจารย์ที่ปรึกษาโครงการข้างต้นถูกต้องตรงตามความเป็นจริง เพื่อนำไปแสดงใน CV นิสิต และเชื่อมโยงกับระบบสารสนเทศคณะเภสัชศาสตร์ (CU-PFIS)" />
                            </div>
                        </div>
                    </div>

                    <!-- Form Actions -->
                    <div id="pnFormActions" runat="server" class="ach-form-actions">
                        <div>
                            <asp:LinkButton ID="cmdReset" runat="server" CssClass="ach-btn ach-btn-secondary" CausesValidation="False">
                                <i class="fa fa-undo"></i> คืนค่าล่าสุด
                            </asp:LinkButton>
                        </div>
                        <div class="ach-form-actions-right">
                            <asp:LinkButton ID="cmdSave" runat="server" CssClass="ach-btn ach-btn-primary">
                                <i class="fa fa-save"></i> บันทึกข้อมูลโครงการปริญญานิพนธ์
                            </asp:LinkButton>
                        </div>
                    </div>
                </div>
                <div class="ach-card-footer">
                    <div class="ach-info-banner">
                        <i class="fa fa-info-circle"></i>
                        <span>ข้อมูลชื่อโครงการ (ภาษาไทยและภาษาอังกฤษ) และอาจารย์ที่ปรึกษาโครงการจะถูกส่งต่อไปแสดงใน CV นิสิต และเมนู Senior Project ของระบบ CU-PFIS โดยไฟล์เล่มโครงการฉบับเต็ม (.pdf) เจ้าหน้าที่ฝ่ายวิชาการจะเป็นผู้อัปโหลดในระบบ CU-PFIS</span>
                    </div>
                </div>
            </div>
        </div>

        <!-- ==================== ADMIN LIST MODE (WHEN NO stdcode) ==================== -->
        <div id="pnAdminListMode" runat="server" visible="false">
            <div class="ach-card">
                <div class="ach-card-header">
                    <h3 class="ach-card-title">
                        <i class="fa fa-list-ul"></i> รายการโครงการปริญญานิพนธ์ที่นิสิตบันทึกไว้
                        <span class="ach-count-pill">
                            <asp:Label ID="lblListCount" runat="server" Text="0"></asp:Label>&nbsp;รายการ
                        </span>
                    </h3>
                </div>
                <div class="ach-card-body">
                    <div id="pnListTableWrap" runat="server" class="ach-dt-wrap">
                        <table id="tbSeniorProjects" class="table dataTable">
                            <thead>
                                <tr>
                                    <th class="text-center" style="width:52px;">#</th>
                                    <th class="text-center" style="width:95px;">ปีการศึกษา</th>
                                    <th style="width:170px;">นิสิต</th>
                                    <th>ชื่อโครงการปริญญานิพนธ์ (ไทย / อังกฤษ)</th>
                                    <th style="width:210px;">อาจารย์ที่ปรึกษาหลัก</th>
                                    <th class="text-center" style="width:90px;">จัดการ</th>
                                </tr>
                            </thead>
                            <tbody>
                                <asp:Repeater ID="rptProjects" runat="server">
                                    <ItemTemplate>
                                        <tr>
                                            <td class="text-center"><span class="ach-row-num"><%# Container.ItemIndex + 1 %></span></td>
                                            <td class="text-center" data-order='<%# DataBinder.Eval(Container.DataItem, "AcademicYearBe") %>'>
                                                <span class="ach-year-pill"><%# DataBinder.Eval(Container.DataItem, "AcademicYearBe") %></span>
                                            </td>
                                            <td>
                                                <strong><%# HttpUtility.HtmlEncode(String.Concat(DataBinder.Eval(Container.DataItem, "StudentCode"))) %></strong>
                                                <span class="ach-subtext"><%# HttpUtility.HtmlEncode(String.Concat(DataBinder.Eval(Container.DataItem, "StudentName"))) %></span>
                                            </td>
                                            <td>
                                                <div class="ach-event-title"><%# HttpUtility.HtmlEncode(String.Concat(DataBinder.Eval(Container.DataItem, "TitleTh"))) %></div>
                                                <span class="ach-subtext"><%# HttpUtility.HtmlEncode(String.Concat(DataBinder.Eval(Container.DataItem, "TitleEn"))) %></span>
                                            </td>
                                            <td>
                                                <div><%# HttpUtility.HtmlEncode(String.Concat(DataBinder.Eval(Container.DataItem, "AdvisorName"))) %></div>
                                                <%# FormatCoAdvisorSubtext(DataBinder.Eval(Container.DataItem, "CoAdvisorNames")) %>
                                            </td>
                                            <td class="text-center">
                                                <a href='StudentSeniorProject.aspx?ActionType=senior&stdcode=<%# HttpUtility.UrlEncode(String.Concat(DataBinder.Eval(Container.DataItem, "StudentCode"))) %>'
                                                   class="ach-icon-btn ach-icon-btn-edit" title="ดู / แก้ไขข้อมูลโครงการ">
                                                    <i class="fa fa-pencil"></i>
                                                </a>
                                            </td>
                                        </tr>
                                    </ItemTemplate>
                                </asp:Repeater>
                            </tbody>
                        </table>
                    </div>

                    <div id="pnListEmpty" runat="server" class="ach-empty-state" visible="false">
                        <div class="ach-empty-icon">
                            <i class="fa fa-graduation-cap"></i>
                        </div>
                        <h4 class="ach-empty-title">ยังไม่มีข้อมูลโครงการปริญญานิพนธ์</h4>
                        <p class="ach-empty-desc">เมื่อนิสิตบันทึกข้อมูลโครงการปริญญานิพนธ์ รายการทั้งหมดจะปรากฏที่หน้านี้</p>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <script type="text/javascript">
        $(function () {
            function toggleGroupMembers() {
                var selected = $('#<%= rblProjectType.ClientID %> input[type="radio"]:checked').val();
                if (selected === 'รายกลุ่ม') {
                    $('#rowGroupMembers').stop(true, true).slideDown(160);
                } else {
                    $('#rowGroupMembers').stop(true, true).hide();
                }
            }

            if ($('#<%= rblProjectType.ClientID %>').length) {
                toggleGroupMembers();
                $('#<%= rblProjectType.ClientID %>').on('change', 'input[type="radio"]', toggleGroupMembers);
            }

            var $tbl = $('#tbSeniorProjects');
            if ($tbl.length && $.fn.DataTable) {
                var dt = $tbl.DataTable({
                    destroy: true,
                    autoWidth: false,
                    pageLength: 10,
                    lengthMenu: [[10, 25, 50, 100, -1], [10, 25, 50, 100, 'ทั้งหมด']],
                    order: [[1, 'desc']],
                    columnDefs: [
                        { orderable: false, searchable: false, targets: [0, -1] }
                    ],
                    language: {
                        search: 'ค้นหา',
                        searchPlaceholder: 'พิมพ์รหัสนิสิต ชื่อโครงการ หรืออาจารย์ที่ปรึกษา...',
                        lengthMenu: 'แสดง _MENU_ รายการ',
                        info: 'แสดง _START_ ถึง _END_ จากทั้งหมด _TOTAL_ รายการ',
                        infoEmpty: 'แสดง 0 ถึง 0 จากทั้งหมด 0 รายการ',
                        infoFiltered: '(กรองจากทั้งหมด _MAX_ รายการ)',
                        emptyTable: 'ยังไม่มีข้อมูลโครงการปริญญานิพนธ์',
                        zeroRecords: 'ไม่พบข้อมูลที่ตรงกับคำค้นหา',
                        paginate: { first: '«', previous: '‹', next: '›', last: '»' }
                    }
                });

                dt.on('order.dt search.dt draw.dt', function () {
                    var info = dt.page.info();
                    dt.column(0, { search: 'applied', order: 'applied', page: 'current' }).nodes().each(function (cell, i) {
                        var $badge = $(cell).find('.ach-row-num');
                        if ($badge.length) {
                            $badge.text(info.start + i + 1);
                        }
                    });
                });
            }
        });
    </script>
</asp:Content>
