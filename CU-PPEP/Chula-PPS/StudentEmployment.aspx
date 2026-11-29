<%@ Page Title="" Language="vb" AutoEventWireup="false" MasterPageFile="~/Site.Master" CodeBehind="StudentEmployment.aspx.vb" Inherits=".StudentEmployment" %>
<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" runat="server">
    <link rel="stylesheet" type="text/css" href="css/student-achievement.css?v=13" />
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <div class="ach-page">
        <asp:HiddenField ID="hdStudentCode" runat="server" />

        <!-- Hero Header -->
        <div class="ach-hero">
            <div class="ach-hero-left">
                <div class="ach-hero-icon">
                    <i class="fa fa-briefcase"></i>
                </div>
                <div>
                    <h1 class="ach-hero-title">ข้อมูลการได้งานทำ</h1>
                    <p class="ach-hero-subtitle">บันทึกสถานะการทำงาน ตำแหน่งงาน และสถานที่ทำงานภายหลังสำเร็จการศึกษา (ครั้งที่ 1 — รอบคณะ) เพื่อเชื่อมโยงสู่ CV นิสิต และระบบ CU-PFIS</p>
                </div>
            </div>
            <div class="ach-hero-actions">
                <asp:HyperLink ID="lnkBackToList" runat="server" CssClass="ach-btn ach-btn-secondary" Visible="False" NavigateUrl="StudentEmployment.aspx?ActionType=employ">
                    <i class="fa fa-list"></i> รายการทั้งหมด
                </asp:HyperLink>
                <asp:HyperLink ID="lnkStudentBio" runat="server" CssClass="ach-btn ach-btn-secondary" NavigateUrl="Student_Bio.aspx?ActionType=mnuStudentBio">
                    <i class="fa fa-user"></i> ข้อมูลประวัตินิสิต
                </asp:HyperLink>
            </div>
        </div>

        <!-- ==================== SINGLE STUDENT MODE ==================== -->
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
                        <asp:Label ID="lblStatusBadge" runat="server" Text="ยังไม่ได้บันทึกข้อมูลการได้งานทำ"></asp:Label>
                    </span>
                    <div class="spj-updated-text">
                        <asp:Label ID="lblLastUpdated" runat="server"></asp:Label>
                    </div>
                </div>
            </div>

            <!-- Inline Error Alert -->
            <div id="pnAlert" runat="server" class="spj-alert spj-alert-danger" visible="false">
                <i class="fa fa-exclamation-circle"></i>
                <asp:Label ID="lblAlertMsg" runat="server"></asp:Label>
            </div>

            <!-- Main Form Card -->
            <div class="ach-card">
                <div class="ach-card-header">
                    <h3 class="ach-card-title">
                        <i class="fa fa-file-text-o"></i> แบบสำรวจข้อมูลการได้งานทำ (ครั้งที่ 1 — รอบคณะเภสัชศาสตร์)
                    </h3>
                </div>
                <div class="ach-card-body">
                    <!-- Section 1: สถานะการทำงานและปีที่จบ -->
                    <div class="ach-section">
                        <div class="ach-section-head">
                            <span class="ach-section-num">1</span>
                            <h4 class="ach-section-title">สถานะการมีงานทำและปีการศึกษาที่สำเร็จการศึกษา</h4>
                            <span class="ach-section-hint">ช่องที่มี <span class="ach-star-red">*</span> จำเป็นต้องระบุ</span>
                        </div>

                        <div class="row">
                            <div class="col-md-4 col-sm-6">
                                <div class="form-group">
                                    <label>ปีการศึกษาที่สำเร็จการศึกษา (พ.ศ.) <span class="ach-star-red">*</span></label>
                                    <asp:DropDownList ID="ddlGraduationYear" runat="server" CssClass="form-control select2">
                                    </asp:DropDownList>
                                </div>
                            </div>
                            <div class="col-md-8 col-sm-6">
                                <div class="form-group">
                                    <label>สถานะการมีงานทำปัจจุบัน <span class="ach-star-red">*</span></label>
                                    <asp:DropDownList ID="ddlEmploymentStatus" runat="server" CssClass="form-control select2">
                                        <asp:ListItem Value="ได้งานทำแล้ว">ได้งานทำแล้ว (Employed)</asp:ListItem>
                                        <asp:ListItem Value="ได้งานทำแล้วและกำลังศึกษาต่อ">ได้งานทำแล้ว และกำลังศึกษาต่อ (Employed &amp; Studying)</asp:ListItem>
                                        <asp:ListItem Value="ประกอบอาชีพอิสระ / กิจการส่วนตัว">ประกอบอาชีพอิสระ / กิจการส่วนตัว (Self-employed)</asp:ListItem>
                                        <asp:ListItem Value="กำลังศึกษาต่อ">กำลังศึกษาต่อ (Further Study)</asp:ListItem>
                                        <asp:ListItem Value="กำลังหางานทำ / รอผลสัมภาษณ์">กำลังหางานทำ / รอผลสัมภาษณ์ (Job Seeking)</asp:ListItem>
                                        <asp:ListItem Value="ยังไม่ประสงค์ทำงาน">ยังไม่ประสงค์ทำงาน (Not Seeking Employment)</asp:ListItem>
                                    </asp:DropDownList>
                                </div>
                            </div>
                        </div>
                    </div>

                    <!-- Section 2A: รายละเอียดงานและสถานที่ทำงาน (แสดงเมื่อมีงานทำ / กิจการส่วนตัว) -->
                    <div class="ach-section" id="secJobDetails">
                        <div class="ach-section-head">
                            <span class="ach-section-num">2</span>
                            <h4 class="ach-section-title">รายละเอียดงานและสถานที่ทำงาน</h4>
                        </div>

                        <div class="row">
                            <div class="col-md-6 col-sm-12">
                                <div class="form-group">
                                    <label>ชื่องาน / ตำแหน่งงาน (ภาษาไทย) <span class="ach-star-red">*</span></label>
                                    <asp:TextBox ID="txtJobTitle" runat="server" CssClass="form-control" MaxLength="300"
                                        placeholder="เช่น เภสัชกรปฏิบัติการ, เภสัชกรฝ่ายประกันคุณภาพ, ผู้แทนยา"></asp:TextBox>
                                </div>
                            </div>
                            <div class="col-md-6 col-sm-12">
                                <div class="form-group">
                                    <label>ชื่องาน / ตำแหน่งงาน (ภาษาอังกฤษ) <span class="spj-opt-tag">(ถ้ามี)</span></label>
                                    <asp:TextBox ID="txtJobTitleEn" runat="server" CssClass="form-control" MaxLength="300"
                                        placeholder="e.g. Clinical Pharmacist, QA Pharmacist, Medical Representative"></asp:TextBox>
                                </div>
                            </div>
                        </div>

                        <div class="row">
                            <div class="col-md-6 col-sm-12">
                                <div class="form-group">
                                    <label>ชื่อที่ทำงาน / หน่วยงาน (ภาษาไทย) <span class="ach-star-red">*</span></label>
                                    <asp:TextBox ID="txtWorkplaceName" runat="server" CssClass="form-control" MaxLength="300"
                                        placeholder="ระบุชื่อโรงพยาบาล บริษัท ร้านยา หรือหน่วยงานต้นสังกัด"></asp:TextBox>
                                </div>
                            </div>
                            <div class="col-md-6 col-sm-12">
                                <div class="form-group">
                                    <label>ชื่อที่ทำงาน / หน่วยงาน (ภาษาอังกฤษ) <span class="spj-opt-tag">(ถ้ามี)</span></label>
                                    <asp:TextBox ID="txtWorkplaceNameEn" runat="server" CssClass="form-control" MaxLength="300"
                                        placeholder="Organization / Company name in English (optional)"></asp:TextBox>
                                </div>
                            </div>
                        </div>

                        <div class="row">
                            <div class="col-md-4 col-sm-6">
                                <div class="form-group">
                                    <label>ประเภทหน่วยงาน</label>
                                    <asp:DropDownList ID="ddlWorkplaceType" runat="server" CssClass="form-control select2">
                                        <asp:ListItem Value="">-- เลือกประเภทหน่วยงาน --</asp:ListItem>
                                        <asp:ListItem Value="โรงพยาบาลรัฐ / มหาวิทยาลัย">โรงพยาบาลรัฐ / มหาวิทยาลัย</asp:ListItem>
                                        <asp:ListItem Value="โรงพยาบาลเอกชน">โรงพยาบาลเอกชน</asp:ListItem>
                                        <asp:ListItem Value="ร้านยา / เภสัชกรรมชุมชน">ร้านยา / เภสัชกรรมชุมชน</asp:ListItem>
                                        <asp:ListItem Value="โรงงานผลิตยา / เครื่องสำอาง / ผลิตภัณฑ์สุขภาพ">โรงงานผลิตยา / เครื่องสำอาง / ผลิตภัณฑ์สุขภาพ</asp:ListItem>
                                        <asp:ListItem Value="บริษัทนำเข้า / การตลาด / วิจัยทางคลินิก (CRO)">บริษัทนำเข้า / การตลาด / วิจัยทางคลินิก (CRO)</asp:ListItem>
                                        <asp:ListItem Value="หน่วยงานราชการ / รัฐวิสาหกิจ (อย., สสจ., อภ.)">หน่วยงานราชการ / รัฐวิสาหกิจ (อย., สสจ., อภ.)</asp:ListItem>
                                        <asp:ListItem Value="สถาบันการศึกษา / สถาบันวิจัย">สถาบันการศึกษา / สถาบันวิจัย</asp:ListItem>
                                        <asp:ListItem Value="ธุรกิจส่วนตัว / อาชีพอิสระ">ธุรกิจส่วนตัว / อาชีพอิสระ</asp:ListItem>
                                        <asp:ListItem Value="อื่นๆ">อื่นๆ</asp:ListItem>
                                    </asp:DropDownList>
                                </div>
                            </div>
                            <div class="col-md-4 col-sm-6">
                                <div class="form-group">
                                    <label>จังหวัดที่ตั้งสถานที่ทำงาน</label>
                                    <asp:DropDownList ID="ddlWorkplaceProvince" runat="server" CssClass="form-control select2">
                                    </asp:DropDownList>
                                </div>
                            </div>
                            <div class="col-md-4 col-sm-6">
                                <div class="form-group">
                                    <label>วันที่เริ่มงาน <span class="spj-opt-tag">(พ.ศ. วว/ดด/ปปปป)</span></label>
                                    <div class="input-group">
                                        <div class="input-group-addon">
                                            <i class="fa fa-calendar"></i>
                                        </div>
                                        <asp:TextBox ID="txtStartDate" runat="server" CssClass="form-control emp-datepicker" MaxLength="10" placeholder="เช่น 01/06/2569"></asp:TextBox>
                                    </div>
                                </div>
                            </div>
                        </div>

                        <div class="row">
                            <div class="col-md-4 col-sm-6">
                                <div class="form-group">
                                    <label>ช่วงรายได้เฉลี่ยต่อเดือน <span class="spj-opt-tag">(ไม่บังคับ)</span></label>
                                    <asp:DropDownList ID="ddlSalaryRange" runat="server" CssClass="form-control select2">
                                        <asp:ListItem Value="">-- ไม่ประสงค์ระบุ --</asp:ListItem>
                                        <asp:ListItem Value="ต่ำกว่า 20,000 บาท">ต่ำกว่า 20,000 บาท</asp:ListItem>
                                        <asp:ListItem Value="20,000 - 30,000 บาท">20,000 - 30,000 บาท</asp:ListItem>
                                        <asp:ListItem Value="30,001 - 40,000 บาท">30,001 - 40,000 บาท</asp:ListItem>
                                        <asp:ListItem Value="40,001 - 50,000 บาท">40,001 - 50,000 บาท</asp:ListItem>
                                        <asp:ListItem Value="มากกว่า 50,000 บาท">มากกว่า 50,000 บาท</asp:ListItem>
                                    </asp:DropDownList>
                                </div>
                            </div>
                            <div class="col-md-8 col-sm-6">
                                <div class="form-group">
                                    <label>ลักษณะงานตรงกับสาขาวิชาที่สำเร็จการศึกษาหรือไม่</label>
                                    <div class="reg-radio-inline">
                                        <asp:RadioButtonList ID="rblWorkMatchMajor" runat="server" RepeatDirection="Horizontal">
                                            <asp:ListItem Selected="True" Value="1">ตรงกับสาขาวิชาที่เรียน</asp:ListItem>
                                            <asp:ListItem Value="0">ไม่ตรงกับสาขาวิชาที่เรียน</asp:ListItem>
                                        </asp:RadioButtonList>
                                    </div>
                                </div>
                            </div>
                        </div>

                        <div class="emp-sub-panel">
                            <div class="emp-sub-title">
                                <i class="fa fa-user-tie fa-user-md"></i> ข้อมูลผู้บังคับบัญชา / หัวหน้างาน <span class="spj-opt-tag">(ไม่บังคับ — เพื่อประกอบการประสานงานแบบสำรวจผู้ใช้บัณฑิต)</span>
                            </div>
                            <div class="row">
                                <div class="col-md-4 col-sm-6">
                                    <div class="form-group" style="margin-bottom:0;">
                                        <label>ชื่อ-นามสกุล หัวหน้างาน</label>
                                        <asp:TextBox ID="txtSupervisorName" runat="server" CssClass="form-control" MaxLength="200" placeholder="ชื่อ-นามสกุลผู้บังคับบัญชา"></asp:TextBox>
                                    </div>
                                </div>
                                <div class="col-md-4 col-sm-6">
                                    <div class="form-group" style="margin-bottom:0;">
                                        <label>อีเมลหัวหน้างาน</label>
                                        <asp:TextBox ID="txtSupervisorEmail" runat="server" CssClass="form-control" MaxLength="200" placeholder="example@company.com"></asp:TextBox>
                                    </div>
                                </div>
                                <div class="col-md-4 col-sm-12">
                                    <div class="form-group" style="margin-bottom:0;">
                                        <label>เบอร์โทรศัพท์ที่ติดต่อได้</label>
                                        <asp:TextBox ID="txtSupervisorPhone" runat="server" CssClass="form-control" MaxLength="50" placeholder="เบอร์โทรศัพท์หน่วยงาน / หัวหน้างาน"></asp:TextBox>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>

                    <!-- Section 2B: รายละเอียดการศึกษาต่อ -->
                    <div class="ach-section" id="secFurtherStudy" style="display:none;">
                        <div class="ach-section-head">
                            <span class="ach-section-num"><i class="fa fa-graduation-cap"></i></span>
                            <h4 class="ach-section-title">ข้อมูลการศึกษาต่อ</h4>
                        </div>
                        <div class="row">
                            <div class="col-md-12">
                                <div class="form-group" style="margin-bottom:0;">
                                    <label>ระดับการศึกษา / สาขาวิชา / สถาบันที่ศึกษาต่อ <span class="ach-star-red">*</span></label>
                                    <asp:TextBox ID="txtFurtherStudyDetail" runat="server" CssClass="form-control" TextMode="MultiLine" Rows="2" MaxLength="500"
                                        placeholder="เช่น ปริญญาโท สาขาเภสัชศาสตร์สังคมและการบริหาร จุฬาลงกรณ์มหาวิทยาลัย"></asp:TextBox>
                                </div>
                            </div>
                        </div>
                    </div>

                    <!-- Section 2C: กรณียังไม่ได้ทำงาน -->
                    <div class="ach-section" id="secUnemployed" style="display:none;">
                        <div class="ach-section-head">
                            <span class="ach-section-num"><i class="fa fa-comment-o"></i></span>
                            <h4 class="ach-section-title">รายละเอียดเพิ่มเติม (กรณียังไม่ได้ทำงาน)</h4>
                        </div>
                        <div class="row">
                            <div class="col-md-12">
                                <div class="form-group" style="margin-bottom:0;">
                                    <label>เหตุผลหรือแผนการดำเนินงานปัจจุบัน</label>
                                    <asp:TextBox ID="txtUnemployedReason" runat="server" CssClass="form-control" TextMode="MultiLine" Rows="2" MaxLength="500"
                                        placeholder="เช่น เตรียมสอบใบประกอบวิชาชีพ, รอผลสัมภาษณ์งาน, เตรียมศึกษาต่อ"></asp:TextBox>
                                </div>
                            </div>
                        </div>
                    </div>

                    <!-- Section 3: หมายเหตุ & การยืนยันข้อมูล -->
                    <div class="ach-section">
                        <div class="ach-section-head">
                            <span class="ach-section-num">3</span>
                            <h4 class="ach-section-title">ข้อเสนอแนะและการยืนยันข้อมูล</h4>
                        </div>

                        <div class="row">
                            <div class="col-md-12">
                                <div class="form-group">
                                    <label>หมายเหตุ / ข้อเสนอแนะเพิ่มเติม <span class="spj-opt-tag">(ถ้ามี)</span></label>
                                    <asp:TextBox ID="txtRemark" runat="server" CssClass="form-control" TextMode="MultiLine" Rows="2" MaxLength="1000"
                                        placeholder="ข้อมูลหรือข้อเสนอแนะเพิ่มเติมสำหรับคณะ (ไม่บังคับ)"></asp:TextBox>
                                </div>
                            </div>
                        </div>

                        <div class="ach-confirm-card">
                            <div class="ach-confirm-icon">
                                <i class="fa fa-check-square-o"></i>
                            </div>
                            <div>
                                <asp:CheckBox ID="chkSelfConfirm" runat="server" Checked="True"
                                    Text="&nbsp;ข้าพเจ้าขอรับรองว่าข้อมูลการได้งานทำข้างต้น (ครั้งที่ 1 — รอบคณะ) ถูกต้องตรงตามความเป็นจริง และยินยอมให้คณะนำไปบันทึกใน CV นิสิตและเชื่อมโยงกับระบบสารสนเทศคณะเภสัชศาสตร์ (CU-PFIS)" />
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
                                <i class="fa fa-save"></i> บันทึกข้อมูลการได้งานทำ
                            </asp:LinkButton>
                        </div>
                    </div>
                </div>
                <div class="ach-card-footer">
                    <div class="ach-info-banner">
                        <i class="fa fa-info-circle"></i>
                        <span>ข้อมูลในหน้านี้คือการบันทึกข้อมูลการได้งานทำ <strong>ครั้งที่ 1 (รอบคณะ)</strong> ซึ่งจะถูกส่งต่อไปยังระบบ CU-PFIS เพื่อให้เจ้าหน้าที่ตรวจสอบเปรียบเทียบ (Recheck) กับข้อมูล <strong>ครั้งที่ 2 (ชุด Final ของจุฬาลงกรณ์มหาวิทยาลัย)</strong> ต่อไป</span>
                    </div>
                </div>
            </div>
        </div>

        <!-- ==================== ADMIN LIST MODE ==================== -->
        <div id="pnAdminListMode" runat="server" visible="false">
            <div class="ach-card">
                <div class="ach-card-header">
                    <h3 class="ach-card-title">
                        <i class="fa fa-list-ul"></i> รายการข้อมูลการได้งานทำที่นิสิตบันทึกไว้ (ครั้งที่ 1 — รอบคณะ)
                        <span class="ach-count-pill">
                            <asp:Label ID="lblListCount" runat="server" Text="0"></asp:Label>&nbsp;รายการ
                        </span>
                    </h3>
                </div>
                <div class="ach-card-body">
                    <div id="pnListTableWrap" runat="server" class="ach-dt-wrap">
                        <table id="tbStudentEmployment" class="table dataTable">
                            <thead>
                                <tr>
                                    <th class="text-center" style="width:52px;">#</th>
                                    <th class="text-center" style="width:95px;">ปีที่จบ</th>
                                    <th style="width:175px;">นิสิต</th>
                                    <th style="width:185px;">สถานะการมีงานทำ</th>
                                    <th>ชื่องาน / ตำแหน่งงาน</th>
                                    <th>ชื่อที่ทำงาน / หน่วยงาน</th>
                                    <th class="text-center" style="width:90px;">จัดการ</th>
                                </tr>
                            </thead>
                            <tbody>
                                <asp:Repeater ID="rptEmployment" runat="server">
                                    <ItemTemplate>
                                        <tr>
                                            <td class="text-center"><span class="ach-row-num"><%# Container.ItemIndex + 1 %></span></td>
                                            <td class="text-center" data-order='<%# DataBinder.Eval(Container.DataItem, "GraduationYearBe") %>'>
                                                <span class="ach-year-pill"><%# DataBinder.Eval(Container.DataItem, "GraduationYearBe") %></span>
                                            </td>
                                            <td>
                                                <strong><%# HttpUtility.HtmlEncode(String.Concat(DataBinder.Eval(Container.DataItem, "StudentCode"))) %></strong>
                                                <span class="ach-subtext"><%# HttpUtility.HtmlEncode(String.Concat(DataBinder.Eval(Container.DataItem, "StudentName"))) %></span>
                                            </td>
                                            <td>
                                                <span class="ach-cat-pill"><%# HttpUtility.HtmlEncode(String.Concat(DataBinder.Eval(Container.DataItem, "EmploymentStatus"))) %></span>
                                            </td>
                                            <td>
                                                <div class="ach-event-title"><%# HttpUtility.HtmlEncode(If(String.Concat(DataBinder.Eval(Container.DataItem, "JobTitle")).Trim() <> "", String.Concat(DataBinder.Eval(Container.DataItem, "JobTitle")), "-")) %></div>
                                            </td>
                                            <td>
                                                <%# HttpUtility.HtmlEncode(If(String.Concat(DataBinder.Eval(Container.DataItem, "WorkplaceName")).Trim() <> "", String.Concat(DataBinder.Eval(Container.DataItem, "WorkplaceName")), "-")) %>
                                                <%# FormatWorkplaceTypeSubtext(DataBinder.Eval(Container.DataItem, "WorkplaceType")) %>
                                            </td>
                                            <td class="text-center">
                                                <a href='StudentEmployment.aspx?ActionType=employ&stdcode=<%# HttpUtility.UrlEncode(String.Concat(DataBinder.Eval(Container.DataItem, "StudentCode"))) %>'
                                                   class="ach-icon-btn ach-icon-btn-edit" title="ดู / แก้ไขข้อมูลการได้งานทำ">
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
                            <i class="fa fa-briefcase"></i>
                        </div>
                        <h4 class="ach-empty-title">ยังไม่มีข้อมูลการได้งานทำ</h4>
                        <p class="ach-empty-desc">เมื่อนิสิตบันทึกข้อมูลการได้งานทำ รายการทั้งหมดจะปรากฏที่หน้านี้</p>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <script type="text/javascript">
        $(function () {
            function syncEmploymentSections() {
                var status = $('#<%= ddlEmploymentStatus.ClientID %>').val() || '';
                var hasJob = (status === 'ได้งานทำแล้ว' || status === 'ได้งานทำแล้วและกำลังศึกษาต่อ' || status === 'ประกอบอาชีพอิสระ / กิจการส่วนตัว');
                var hasStudy = (status === 'กำลังศึกษาต่อ' || status === 'ได้งานทำแล้วและกำลังศึกษาต่อ');
                var isUnemployed = (status === 'กำลังหางานทำ / รอผลสัมภาษณ์' || status === 'ยังไม่ประสงค์ทำงาน');

                if (hasJob) {
                    $('#secJobDetails').stop(true, true).slideDown(160);
                } else {
                    $('#secJobDetails').stop(true, true).hide();
                }

                if (hasStudy) {
                    $('#secFurtherStudy').stop(true, true).slideDown(160);
                } else {
                    $('#secFurtherStudy').stop(true, true).hide();
                }

                if (isUnemployed) {
                    $('#secUnemployed').stop(true, true).slideDown(160);
                } else {
                    $('#secUnemployed').stop(true, true).hide();
                }
            }

            if ($('#<%= ddlEmploymentStatus.ClientID %>').length) {
                syncEmploymentSections();
                $('#<%= ddlEmploymentStatus.ClientID %>').on('change', syncEmploymentSections);
            }

            if ($.fn.datepicker) {
                $('.emp-datepicker').datepicker({
                    format: 'dd/mm/yyyy',
                    language: 'th-th',
                    autoclose: true,
                    todayHighlight: true
                });
            }

            var $tbl = $('#tbStudentEmployment');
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
                        searchPlaceholder: 'พิมพ์รหัสนิสิต ตำแหน่งงาน หรือชื่อที่ทำงาน...',
                        lengthMenu: 'แสดง _MENU_ รายการ',
                        info: 'แสดง _START_ ถึง _END_ จากทั้งหมด _TOTAL_ รายการ',
                        infoEmpty: 'แสดง 0 ถึง 0 จากทั้งหมด 0 รายการ',
                        infoFiltered: '(กรองจากทั้งหมด _MAX_ รายการ)',
                        emptyTable: 'ยังไม่มีข้อมูลการได้งานทำ',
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
