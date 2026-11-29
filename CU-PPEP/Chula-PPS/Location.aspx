<%@ Page Title="จัดการข้อมูลแหล่งฝึก" Language="vb" AutoEventWireup="false" MasterPageFile="~/Site.Master" CodeBehind="Location.aspx.vb" Inherits=".Location" %>
<%@ Register assembly="DevExpress.Web.v23.2, Version=23.2.15.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" namespace="DevExpress.Web" tagprefix="dx" %>
<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" runat="server">
    <link rel="stylesheet" type="text/css" href="css/student-achievement.css?v=15" />
    <link rel="stylesheet" type="text/css" href="css/ppep-location.css?v=5" />
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <div class="ach-page loc-page">
        <input type="hidden" id="hdActiveLocTab" name="hdActiveLocTab" value="#tabLocGeneral" />

        <!-- ==================== HERO HEADER ==================== -->
        <div class="ach-hero">
            <div class="ach-hero-left">
                <div class="ach-hero-icon">
                    <i class="fa fa-hospital-o"></i>
                </div>
                <div>
                    <h1 class="ach-hero-title">
                        จัดการข้อมูลแหล่งฝึก (Internship Site)
                        <span class="ach-mode-badge">
                            <i class="fa fa-tag"></i>
                            <asp:Label ID="lblMode" runat="server" Text="Mode : Add New"></asp:Label>
                        </span>
                        <span class="loc-id-badge">
                            ID: <asp:Label ID="lblID" runat="server"></asp:Label>
                            <asp:Label ID="lblAuto" runat="server">(Auto Id)</asp:Label>
                        </span>
                    </h1>
                    <p class="ach-hero-subtitle">
                        เลือกแท็บด้านล่างเพื่อกรอกหรือปรับปรุงข้อมูลแหล่งฝึกในแต่ละหมวดหมู่ให้ครบถ้วน แล้วกดปุ่มบันทึกข้อมูล &middot; Select tabs below to update site information
                    </p>
                </div>
            </div>

            <div class="ach-hero-actions">
                <% If lblID.Text <> "" Then %>
                    <a href="LocationDetail.aspx?lid=<%= Server.UrlEncode(lblID.Text) %>" target="_blank" class="ach-btn ach-btn-secondary">
                        <i class="fa fa-eye"></i> ดูรายละเอียด / Preview
                    </a>
                <% End If %>
                <% If Request.Cookies("ROLE_ADM") IsNot Nothing AndAlso Request.Cookies("ROLE_ADM").Value = True Then %>
                    <a href="LocationList.aspx?ActionType=loc&ItemType=l" class="ach-btn ach-btn-secondary">
                        <i class="fa fa-arrow-left"></i> กลับหน้ารายชื่อแหล่งฝึก
                    </a>
                <% End If %>
            </div>
        </div>

        <!-- ==================== VALIDATION ALERT ==================== -->
        <div class="loc-validate-wrap">
            <asp:Label ID="lblValidate" runat="server" Visible="False" CssClass="validateAlert"></asp:Label>
        </div>

        <!-- ==================== TABBED FORM CARD ==================== -->
        <div class="reg-tabs-card">
            <ul id="locTabs" class="nav nav-tabs reg-tabs-nav loc-tabs-bilingual" role="tablist">
                <li role="presentation" class="active">
                    <a href="#tabLocGeneral" aria-controls="tabLocGeneral" role="tab" data-toggle="tab">
                        <i class="fa fa-hospital-o"></i>
                        <span class="loc-tab-label">
                            <span class="loc-tab-th">1. ข้อมูลทั่วไป &amp; ติดต่อ</span>
                            <span class="loc-tab-en">General &amp; Contact</span>
                        </span>
                    </a>
                </li>
                <li role="presentation">
                    <a href="#tabLocType" aria-controls="tabLocType" role="tab" data-toggle="tab">
                        <i class="fa fa-university"></i>
                        <span class="loc-tab-label">
                            <span class="loc-tab-th">2. ประเภท โซน &amp; ค่าตอบแทน</span>
                            <span class="loc-tab-en">Type, Zone &amp; Compensation</span>
                        </span>
                    </a>
                </li>
                <li role="presentation">
                    <a href="#tabLocWork" aria-controls="tabLocWork" role="tab" data-toggle="tab">
                        <i class="fa fa-medkit"></i>
                        <span class="loc-tab-label">
                            <span class="loc-tab-th">3. วัน-เวลา &amp; งานฝึกปฏิบัติ</span>
                            <span class="loc-tab-en">Schedule &amp; Tasks</span>
                        </span>
                    </a>
                </li>
                <li role="presentation">
                    <a href="#tabLocAccommodation" aria-controls="tabLocAccommodation" role="tab" data-toggle="tab">
                        <i class="fa fa-hotel"></i>
                        <span class="loc-tab-label">
                            <span class="loc-tab-th">4. ที่พักสำหรับนิสิต</span>
                            <span class="loc-tab-en">Accommodation</span>
                        </span>
                    </a>
                </li>
                <li role="presentation">
                    <a href="#tabLocCourses" aria-controls="tabLocCourses" role="tab" data-toggle="tab">
                        <i class="fa fa-book"></i>
                        <span class="loc-tab-label">
                            <span class="loc-tab-th">5. รายวิชาที่เปิดฝึก</span>
                            <span class="loc-tab-en">Course Training</span>
                        </span>
                    </a>
                </li>
                <li role="presentation">
                    <a href="#tabLocStaff" aria-controls="tabLocStaff" role="tab" data-toggle="tab">
                        <i class="fa fa-user-md"></i>
                        <span class="loc-tab-label">
                            <span class="loc-tab-th">6. อาจารย์แหล่งฝึก &amp; ประสานงาน</span>
                            <span class="loc-tab-en">Preceptors &amp; Coordinator</span>
                        </span>
                    </a>
                </li>
            </ul>

            <div class="tab-content reg-tab-content">

                <!-- ==================== TAB 1: ข้อมูลทั่วไป & ติดต่อ ==================== -->
                <div role="tabpanel" class="tab-pane active" id="tabLocGeneral">
                    <div class="ach-section">
                        <div class="ach-section-head">
                            <span class="ach-section-num">1</span>
                            <h4 class="ach-section-title">ข้อมูลชื่อและที่ตั้งของแหล่งฝึก (Organization Information)</h4>
                            <span class="ach-section-hint">ช่องที่มี <span class="ach-star-red">*</span> จำเป็นต้องระบุ</span>
                        </div>

                        <div class="row">
                            <div class="col-md-7 col-sm-12">
                                <div class="form-group">
                                    <label for="<%= txtName.ClientID %>">ชื่อแหล่งฝึก <span class="loc-label-en">(Name)</span> <span class="loc-req">*</span></label>
                                    <asp:TextBox ID="txtName" runat="server" CssClass="form-control" placeholder="ระบุชื่อโรงพยาบาล ร้านยา บริษัท หรือหน่วยงาน"></asp:TextBox>
                                </div>
                            </div>

                            <div class="col-md-3 col-sm-6">
                                <div class="form-group">
                                    <label>ภาษาที่แสดงผล <span class="loc-label-en">(Display Language)</span></label>
                                    <div class="loc-radio-inline" style="padding-top: 4px;">
                                        <asp:RadioButtonList ID="optLang" runat="server" RepeatDirection="Horizontal">
                                            <asp:ListItem Value="TH" Selected="True">ภาษาไทย</asp:ListItem>
                                            <asp:ListItem Value="EN">English</asp:ListItem>
                                        </asp:RadioButtonList>
                                    </div>
                                </div>
                            </div>

                            <div class="col-md-2 col-sm-6">
                                <div class="form-group">
                                    <label><asp:Label ID="lblStatus" runat="server" Text="สถานะ (Status)"></asp:Label></label>
                                    <div class="loc-check-single" style="padding-top: 6px;">
                                        <asp:CheckBox ID="chkStatus" runat="server" Checked="True" Text="Active" />
                                    </div>
                                </div>
                            </div>
                        </div>

                        <div class="row">
                            <div class="col-md-12">
                                <div class="form-group">
                                    <label for="<%= txtAddress.ClientID %>">ที่อยู่ <span class="loc-label-en">(Address)</span></label>
                                    <asp:TextBox ID="txtAddress" runat="server" CssClass="form-control" placeholder="เลขที่ อาคาร ถนน แขวง/ตำบล เขต/อำเภอ"></asp:TextBox>
                                </div>
                            </div>
                        </div>

                        <div class="row">
                            <div class="col-md-5 col-sm-6">
                                <div class="form-group">
                                    <label>จังหวัด / เมือง <span class="loc-label-en">(Province / City)</span></label>
                                    <div class="loc-inline-control-row">
                                        <asp:DropDownList ID="ddlProvince" runat="server" CssClass="form-control select2"></asp:DropDownList>
                                        <asp:TextBox ID="txtStat" runat="server" CssClass="form-control" placeholder="Specify state/city (ระบุรัฐ/เมือง กรณีต่างประเทศ)"></asp:TextBox>
                                    </div>
                                </div>
                            </div>
                            <div class="col-md-4 col-sm-6">
                                <div class="form-group">
                                    <label for="<%= txtCountry.ClientID %>">ประเทศ <span class="loc-label-en">(Country)</span></label>
                                    <asp:TextBox ID="txtCountry" runat="server" CssClass="form-control">ประเทศไทย</asp:TextBox>
                                </div>
                            </div>
                            <div class="col-md-3 col-sm-6">
                                <div class="form-group">
                                    <label for="<%= txtZipCode.ClientID %>">รหัสไปรษณีย์ <span class="loc-label-en">(Zipcode)</span></label>
                                    <asp:TextBox ID="txtZipCode" runat="server" MaxLength="5" CssClass="form-control text-center" placeholder="เช่น 10330"></asp:TextBox>
                                </div>
                            </div>
                        </div>
                    </div>

                    <div class="ach-section" style="margin-bottom: 0;">
                        <div class="ach-section-head">
                            <span class="ach-section-num">2</span>
                            <h4 class="ach-section-title">ข้อมูลการติดต่อ เอกสารราชการ และพิกัด (Contact &amp; Location)</h4>
                        </div>

                        <div class="row">
                            <div class="col-md-4 col-sm-6">
                                <div class="form-group">
                                    <label for="<%= txtTel.ClientID %>">เบอร์โทรศัพท์ <span class="loc-label-en">(Telephone)</span></label>
                                    <asp:TextBox ID="txtTel" runat="server" CssClass="form-control" placeholder="02-xxx-xxxx"></asp:TextBox>
                                </div>
                            </div>
                            <div class="col-md-4 col-sm-6">
                                <div class="form-group">
                                    <label for="<%= txtFax.ClientID %>">แฟกซ์ <span class="loc-label-en">(Fax)</span></label>
                                    <asp:TextBox ID="txtFax" runat="server" CssClass="form-control" placeholder="02-xxx-xxxx"></asp:TextBox>
                                </div>
                            </div>
                            <div class="col-md-4 col-sm-12">
                                <div class="form-group">
                                    <label for="<%= txtMail.ClientID %>">อีเมลหลัก <span class="loc-label-en">(Email primary)</span></label>
                                    <asp:TextBox ID="txtMail" runat="server" CssClass="form-control" placeholder="contact@organization.com"></asp:TextBox>
                                </div>
                            </div>
                        </div>

                        <div class="row">
                            <div class="col-md-6 col-sm-12">
                                <div class="form-group">
                                    <label for="<%= txtReceiveName.ClientID %>">ชื่อผู้รับเช็ค <span class="loc-label-en">(Check Payee Name)</span></label>
                                    <asp:TextBox ID="txtReceiveName" runat="server" CssClass="form-control" placeholder="ระบุชื่อบุคคลหรือหน่วยงานผู้รับเช็ค"></asp:TextBox>
                                </div>
                            </div>
                            <div class="col-md-6 col-sm-12">
                                <div class="form-group">
                                    <label for="<%= txtLetterName.ClientID %>">ผู้รับจดหมาย / หนังสือราชการ <span class="loc-label-en">(Addressee / Recipient Name)</span></label>
                                    <asp:TextBox ID="txtLetterName" runat="server" CssClass="form-control" placeholder="เช่น ผู้อำนวยการโรงพยาบาล..."></asp:TextBox>
                                </div>
                            </div>
                        </div>

                        <div class="row">
                            <div class="col-md-4 col-sm-6">
                                <div class="form-group" style="margin-bottom: 0;">
                                    <label for="<%= txtWebsite.ClientID %>">เว็บไซต์ <span class="loc-label-en">(Website)</span></label>
                                    <asp:TextBox ID="txtWebsite" runat="server" CssClass="form-control" placeholder="https://..."></asp:TextBox>
                                </div>
                            </div>
                            <div class="col-md-4 col-sm-6">
                                <div class="form-group" style="margin-bottom: 0;">
                                    <label for="<%= txtFacebook.ClientID %>">Facebook</label>
                                    <asp:TextBox ID="txtFacebook" runat="server" CssClass="form-control" placeholder="ชื่อเพจ หรือ URL"></asp:TextBox>
                                </div>
                            </div>
                            <div class="col-md-2 col-sm-6">
                                <div class="form-group" style="margin-bottom: 0;">
                                    <label for="<%= txtLat.ClientID %>">ละติจูด <span class="loc-label-en">(Lat)</span></label>
                                    <asp:TextBox ID="txtLat" runat="server" CssClass="form-control" placeholder="13.74..."></asp:TextBox>
                                </div>
                            </div>
                            <div class="col-md-2 col-sm-6">
                                <div class="form-group" style="margin-bottom: 0;">
                                    <label for="<%= txtLng.ClientID %>">ลองจิจูด <span class="loc-label-en">(Lng)</span></label>
                                    <asp:TextBox ID="txtLng" runat="server" CssClass="form-control" placeholder="100.53..."></asp:TextBox>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>

                <!-- ==================== TAB 2: ประเภท โซน & ค่าตอบแทน ==================== -->
                <div role="tabpanel" class="tab-pane" id="tabLocType">
                    <div class="ach-section">
                        <div class="ach-section-head">
                            <span class="ach-section-num">1</span>
                            <h4 class="ach-section-title">ประเภทแหล่งฝึกและข้อมูลการดำเนินงาน (Internship Site Type)</h4>
                        </div>

                        <div class="row">
                            <div class="col-md-4 col-sm-6">
                                <div class="form-group">
                                    <label for="<%= ddlLocationGroup.ClientID %>">ประเภท <span class="loc-label-en">(Organization Type)</span> <span class="loc-req">*</span></label>
                                    <asp:DropDownList ID="ddlLocationGroup" runat="server" AutoPostBack="True" CssClass="form-control select2"></asp:DropDownList>
                                </div>
                            </div>

                            <div class="col-md-4 col-sm-6">
                                <asp:UpdatePanel ID="UpdatePanel4" runat="server">
                                    <ContentTemplate>
                                        <div class="form-group">
                                            <label><asp:Label ID="lblType" runat="server" Text="กลุ่ม (Category)"></asp:Label></label>
                                            <asp:DropDownList ID="ddlType" runat="server" CssClass="form-control select2"></asp:DropDownList>
                                        </div>
                                    </ContentTemplate>
                                    <Triggers>
                                        <asp:AsyncPostBackTrigger ControlID="ddlLocationGroup" EventName="SelectedIndexChanged" />
                                    </Triggers>
                                </asp:UpdatePanel>
                            </div>

                            <div class="col-md-4 col-sm-6">
                                <asp:UpdatePanel ID="UpdatePanel6" runat="server">
                                    <ContentTemplate>
                                        <div class="form-group">
                                            <label><asp:Label ID="lblLevel" runat="server" Text="ประเภทร้านยา (Pharmacy Type)"></asp:Label></label>
                                            <asp:DropDownList ID="ddlLevel" runat="server" CssClass="form-control select2">
                                                <asp:ListItem Selected="True" Value="1">ร้านยาทั่วไป</asp:ListItem>
                                                <asp:ListItem Value="2">ร้านยาคุณภาพ</asp:ListItem>
                                            </asp:DropDownList>
                                        </div>
                                    </ContentTemplate>
                                    <Triggers>
                                        <asp:AsyncPostBackTrigger ControlID="ddlLocationGroup" EventName="SelectedIndexChanged" />
                                    </Triggers>
                                </asp:UpdatePanel>
                            </div>
                        </div>

                        <div class="row">
                            <div class="col-md-6 col-sm-6">
                                <asp:UpdatePanel ID="UpdatePanel5" runat="server">
                                    <ContentTemplate>
                                        <div class="form-group">
                                            <label><asp:Label ID="lblDepartment" runat="server" Text="สังกัด (Affiliation)"></asp:Label></label>
                                            <asp:DropDownList ID="ddlDepartment" runat="server" AutoPostBack="True" CssClass="form-control select2"></asp:DropDownList>
                                        </div>
                                    </ContentTemplate>
                                    <Triggers>
                                        <asp:AsyncPostBackTrigger ControlID="ddlLocationGroup" EventName="SelectedIndexChanged" />
                                    </Triggers>
                                </asp:UpdatePanel>
                            </div>

                            <div class="col-md-6 col-sm-6">
                                <asp:UpdatePanel ID="UpdatePanel7" runat="server">
                                    <ContentTemplate>
                                        <div class="form-group">
                                            <label><asp:Label ID="lblSpecDept" runat="server" Text="ระบุสังกัดเพิ่มเติม"></asp:Label></label>
                                            <asp:TextBox ID="txtDepartment" runat="server" CssClass="form-control" placeholder="ระบุสังกัด..."></asp:TextBox>
                                        </div>
                                    </ContentTemplate>
                                    <Triggers>
                                        <asp:AsyncPostBackTrigger ControlID="ddlDepartment" EventName="SelectedIndexChanged" />
                                    </Triggers>
                                </asp:UpdatePanel>
                            </div>
                        </div>

                        <div class="row">
                            <div class="col-md-2 col-sm-6">
                                <div class="form-group">
                                    <label for="<%= txtBed.ClientID %>">จำนวนเตียง <span class="loc-label-en">(Bed)</span></label>
                                    <asp:TextBox ID="txtBed" runat="server" CssClass="form-control text-center" placeholder="0"></asp:TextBox>
                                </div>
                            </div>
                            <div class="col-md-2 col-sm-6">
                                <div class="form-group">
                                    <label for="<%= txtBranch.ClientID %>">จำนวนสาขา <span class="loc-label-en">(Branch)</span></label>
                                    <asp:TextBox ID="txtBranch" runat="server" CssClass="form-control text-center" placeholder="0"></asp:TextBox>
                                </div>
                            </div>
                            <div class="col-md-3 col-sm-6">
                                <div class="form-group">
                                    <label for="<%= txtOfficerNo.ClientID %>">เภสัชกรเต็มเวลา / 1 สาขา</label>
                                    <asp:TextBox ID="txtOfficerNo" runat="server" CssClass="form-control text-center" placeholder="จำนวนคน"></asp:TextBox>
                                </div>
                            </div>
                            <div class="col-md-5 col-sm-6">
                                <div class="form-group">
                                    <label for="<%= txtOfficeHour.ClientID %>">เวลาเปิดทำการ <span class="loc-label-en">(Business Hours)</span></label>
                                    <asp:TextBox ID="txtOfficeHour" runat="server" CssClass="form-control" placeholder="เช่น จันทร์–ศุกร์ 08:30–16:30 น."></asp:TextBox>
                                </div>
                            </div>
                        </div>
                    </div>

                    <div class="ach-section">
                        <div class="ach-section-head">
                            <span class="ach-section-num">2</span>
                            <h4 class="ach-section-title">โซนและกลุ่มแหล่งฝึก (Zone &amp; Group)</h4>
                        </div>

                        <div class="row">
                            <div class="col-md-6">
                                <div class="form-group" style="margin-bottom: 0;">
                                    <label for="<%= ddlZone.ClientID %>">โซนมหาวิทยาลัย <span class="loc-label-en">(Zone)</span></label>
                                    <asp:DropDownList ID="ddlZone" runat="server" CssClass="form-control select2"></asp:DropDownList>
                                </div>
                            </div>
                            <div class="col-md-6">
                                <div class="form-group" style="margin-bottom: 0;">
                                    <label for="<%= ddlOfficeGroup.ClientID %>">กลุ่มแหล่งฝึก <span class="loc-label-en">(Group)</span></label>
                                    <asp:DropDownList ID="ddlOfficeGroup" runat="server" CssClass="form-control select2"></asp:DropDownList>
                                </div>
                            </div>
                        </div>
                    </div>

                    <div class="ach-section" style="margin-bottom: 0;">
                        <div class="ach-section-head">
                            <span class="ach-section-num">3</span>
                            <h4 class="ach-section-title">ค่าตอบแทน (Compensation)</h4>
                        </div>

                        <div class="loc-comp-item">
                            <div class="loc-comp-q">
                                <div class="loc-comp-q-th">แหล่งฝึกประสงค์ต้องการรับค่าตอบแทนจากคณะ</div>
                                <div class="loc-comp-q-en">Would the training site like to receive compensation from the faculty?</div>
                            </div>
                            <div class="loc-radio-inline">
                                <asp:RadioButtonList ID="optReceive" runat="server" RepeatDirection="Horizontal">
                                    <asp:ListItem Value="Y">รับ / Yes</asp:ListItem>
                                    <asp:ListItem Selected="True" Value="N">ไม่รับ / No</asp:ListItem>
                                </asp:RadioButtonList>
                            </div>
                        </div>

                        <div class="loc-comp-item">
                            <div class="loc-comp-q">
                                <div class="loc-comp-q-th">แหล่งฝึกมีค่าตอบแทนให้นิสิต</div>
                                <div class="loc-comp-q-en">Does the training site provide compensation to students?</div>
                            </div>
                            <div class="loc-radio-inline">
                                <asp:RadioButtonList ID="optPay" runat="server" RepeatDirection="Horizontal">
                                    <asp:ListItem Value="Y">มี / Yes</asp:ListItem>
                                    <asp:ListItem Selected="True" Value="N">ไม่มี / No</asp:ListItem>
                                </asp:RadioButtonList>
                            </div>
                        </div>
                    </div>
                </div>

                <!-- ==================== TAB 3: วัน-เวลา & งานฝึกปฏิบัติ ==================== -->
                <div role="tabpanel" class="tab-pane" id="tabLocWork">
                    <div class="ach-section">
                        <div class="ach-section-head">
                            <span class="ach-section-num">1</span>
                            <h4 class="ach-section-title">วัน-เวลาที่สามารถให้นิสิตฝึกปฏิบัติงาน (Available Days / Hours)</h4>
                        </div>

                        <div class="row">
                            <div class="col-md-6" style="margin-bottom: 12px;">
                                <div class="loc-schedule-pane">
                                    <div class="loc-schedule-pane-title">
                                        <i class="fa fa-calendar"></i> วันฝึกปฏิบัติงาน (Days)
                                    </div>
                                    <div class="loc-radio-vertical">
                                        <asp:RadioButtonList ID="optDay" runat="server">
                                            <asp:ListItem Value="1" Selected="True">จันทร์–ศุกร์ (Mon - Fri)</asp:ListItem>
                                            <asp:ListItem Value="2">จันทร์–เสาร์ (Mon - Sat)</asp:ListItem>
                                            <asp:ListItem Value="3">อื่นๆ (โปรดระบุ) / Others (Please Specify)</asp:ListItem>
                                        </asp:RadioButtonList>
                                    </div>
                                    <div class="form-group" style="margin-top: 10px; margin-bottom: 0;">
                                        <label for="<%= txtDay.ClientID %>">ระบุวันเพิ่มเติม <span class="loc-label-en">(Please Specify)</span></label>
                                        <asp:TextBox ID="txtDay" runat="server" CssClass="form-control" placeholder="ระบุวันกรณีเลือกอื่นๆ"></asp:TextBox>
                                    </div>
                                </div>
                            </div>

                            <div class="col-md-6" style="margin-bottom: 12px;">
                                <div class="loc-schedule-pane">
                                    <div class="loc-schedule-pane-title">
                                        <i class="fa fa-clock-o"></i> เวลาฝึกปฏิบัติงาน (Time)
                                    </div>
                                    <div class="loc-radio-vertical">
                                        <asp:RadioButtonList ID="optTime" runat="server" RepeatDirection="Vertical">
                                            <asp:ListItem Value="1" Selected="True">08.00–16.00 น.</asp:ListItem>
                                            <asp:ListItem Value="2">09.00–17.00 น.</asp:ListItem>
                                            <asp:ListItem Value="3">อื่นๆ (โปรดระบุ) / Others (Please Specify)</asp:ListItem>
                                        </asp:RadioButtonList>
                                    </div>
                                    <div class="form-group" style="margin-top: 10px; margin-bottom: 0;">
                                        <label for="<%= txtOfficeTime.ClientID %>">ระบุเวลาเพิ่มเติม <span class="loc-label-en">(Please Specify)</span></label>
                                        <asp:TextBox ID="txtOfficeTime" runat="server" CssClass="form-control" placeholder="ระบุช่วงเวลากรณีเลือกอื่นๆ"></asp:TextBox>
                                    </div>
                                </div>
                            </div>
                        </div>

                        <asp:Panel ID="pnWorkBrunch" runat="server" CssClass="loc-branch-box">
                            <div class="loc-radio-inline" style="margin-bottom: 10px;">
                                <asp:RadioButtonList ID="optWorkBrunch" runat="server" RepeatDirection="Horizontal">
                                    <asp:ListItem Value="1">นิสิตต้องหมุนเวียนฝึกทุกสาขา (Rotation Through All Branches Required)</asp:ListItem>
                                    <asp:ListItem Value="2" Selected="True">อยู่ประจำสาขาเดียว (Stationed at a Single Branch)</asp:ListItem>
                                </asp:RadioButtonList>
                            </div>
                            <div class="form-group" style="margin-bottom: 0;">
                                <label for="<%= txtBrunchDetail.ClientID %>">ระบุรายละเอียดการหมุนเวียนสาขา <span class="loc-label-en">(Detail)</span></label>
                                <asp:TextBox ID="txtBrunchDetail" runat="server" CssClass="form-control" TextMode="MultiLine" Rows="2"></asp:TextBox>
                            </div>
                        </asp:Panel>
                    </div>

                    <div class="ach-section" style="margin-bottom: 0;">
                        <div class="ach-section-head">
                            <span class="ach-section-num">2</span>
                            <h4 class="ach-section-title">งานที่สามารถให้นิสิตฝึกปฏิบัติได้ (Training Tasks)</h4>
                        </div>

                        <asp:Panel ID="pnWorkList" runat="server">
                            <div class="loc-worklist-box">
                                <asp:UpdatePanel ID="UpdatePanel2" runat="server">
                                    <ContentTemplate>
                                        <asp:CheckBoxList ID="chkWorkList" runat="server"></asp:CheckBoxList>
                                    </ContentTemplate>
                                    <Triggers>
                                        <asp:AsyncPostBackTrigger ControlID="ddlLocationGroup" EventName="SelectedIndexChanged" />
                                    </Triggers>
                                </asp:UpdatePanel>
                            </div>
                            <div class="loc-hint-banner">
                                <i class="fa fa-info-circle"></i>
                                <div>
                                    ถ้ามีงานอื่น ๆ นอกจากตัวเลือกข้างต้น กรุณาเพิ่มรายการที่เมนู <strong>ส่วนงานของแหล่งฝึก</strong> ก่อน
                                    (If there are other tasks besides the options above, please add them first in the &ldquo;Department Tasks&rdquo; menu.)
                                </div>
                            </div>
                        </asp:Panel>

                        <div class="row">
                            <div class="col-md-6">
                                <div class="form-group" style="margin-bottom: 0;">
                                    <label for="<%= txtTopWork.ClientID %>">งานเด่นของแหล่งฝึก <span class="loc-label-en">(Key Tasks of the Training Site)</span></label>
                                    <asp:TextBox ID="txtTopWork" runat="server" CssClass="form-control" TextMode="MultiLine" Rows="3" placeholder="ระบุลักษณะงานเด่นหรือความเชี่ยวชาญของแหล่งฝึก"></asp:TextBox>
                                </div>
                            </div>
                            <div class="col-md-6">
                                <div class="form-group" style="margin-bottom: 0;">
                                    <label for="<%= txtRemark.ClientID %>">สิ่งอื่นๆ ที่นิสิตควรทราบหรือเตรียมตัวก่อนมาฝึก <span class="loc-label-en">(Preparation &amp; Notes)</span></label>
                                    <asp:TextBox ID="txtRemark" runat="server" CssClass="form-control" TextMode="MultiLine" Rows="3" placeholder="เช่น การแต่งกาย เอกสารที่ต้องเตรียม ระเบียบข้อปฏิบัติ"></asp:TextBox>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>

                <!-- ==================== TAB 4: ที่พักสำหรับนิสิต ==================== -->
                <div role="tabpanel" class="tab-pane" id="tabLocAccommodation">
                    <div class="ach-section" style="margin-bottom: 0;">
                        <div class="ach-section-head">
                            <span class="ach-section-num">1</span>
                            <h4 class="ach-section-title">การจัดหาที่พักสำหรับนิสิต (Student Accommodation)</h4>
                        </div>

                        <!-- Option 1: Provided -->
                        <div class="loc-res-option">
                            <asp:RadioButton ID="optResidence1" runat="server" Text="แหล่งฝึกมีที่พักให้ (Provided)" AutoPostBack="True" />
                        </div>

                        <asp:Panel ID="pnRes1" runat="server" CssClass="loc-res-subpanel">
                            <div class="row">
                                <div class="col-md-6">
                                    <div class="form-group">
                                        <label>ค่าใช้จ่ายที่พัก <span class="loc-label-en">(Cost)</span></label>
                                        <div class="loc-radio-inline">
                                            <asp:RadioButtonList ID="optIsPay" runat="server" RepeatDirection="Horizontal">
                                                <asp:ListItem Value="0" Selected="True">ไม่ต้องเสียค่าใช้จ่าย (No Cost)</asp:ListItem>
                                                <asp:ListItem Value="1">เสียค่าเช่าโดยประมาณ (Approximate Rent)</asp:ListItem>
                                            </asp:RadioButtonList>
                                        </div>
                                    </div>
                                </div>
                                <div class="col-md-6">
                                    <div class="form-group">
                                        <label for="<%= txtPay.ClientID %>">อัตราค่าเช่าโดยประมาณ <span class="loc-label-en">(per month)</span></label>
                                        <div class="loc-inline-unit">
                                            <asp:TextBox ID="txtPay" runat="server" CssClass="form-control NumberCenter" placeholder="0"></asp:TextBox>
                                            <span>บาท / เดือน (THB / month)</span>
                                        </div>
                                    </div>
                                </div>
                            </div>

                            <div class="row">
                                <div class="col-md-6">
                                    <div class="form-group" style="margin-bottom: 0;">
                                        <label>นิสิตต้องเข้าพัก ณ ที่พักที่แหล่งฝึกจัดหาให้ <span class="loc-label-en">(Mandatory stay?)</span></label>
                                        <div class="loc-radio-inline">
                                            <asp:RadioButtonList ID="optForce" runat="server" RepeatDirection="Horizontal">
                                                <asp:ListItem Value="1">ใช่ / Yes</asp:ListItem>
                                                <asp:ListItem Value="0" Selected="True">ไม่ใช่ / No</asp:ListItem>
                                            </asp:RadioButtonList>
                                        </div>
                                    </div>
                                </div>
                                <div class="col-md-6">
                                    <div class="form-group" style="margin-bottom: 0;">
                                        <label for="<%= txtConfirm.ClientID %>">ติดต่อเพื่อเข้าพักล่วงหน้า <span class="loc-label-en">(Advance notice)</span></label>
                                        <div class="loc-inline-unit">
                                            <asp:TextBox ID="txtConfirm" runat="server" CssClass="form-control NumberCenter" placeholder="0"></asp:TextBox>
                                            <span>เดือน (Month)</span>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </asp:Panel>

                        <!-- Option 2: Not Provided -->
                        <div class="loc-res-option">
                            <asp:RadioButton ID="optResidence2" runat="server" Text="แหล่งฝึกไม่มีที่พักให้ (Not provided)" AutoPostBack="True" />
                        </div>

                        <!-- Option 3: Recommendations Available -->
                        <div class="loc-res-option">
                            <asp:RadioButton ID="optResidence3" runat="server" Text="แหล่งฝึกไม่มีที่พักให้ แต่สามารถแนะนำที่พักให้ได้ (Recommendations available)" AutoPostBack="True" />
                        </div>

                        <asp:Panel ID="pnRes3" runat="server" CssClass="loc-res-subpanel">
                            <!-- Apartment 1 -->
                            <div class="loc-apt-card">
                                <div class="loc-apt-title"><i class="fa fa-building-o"></i> ที่พักแนะนำแห่งที่ 1 (Recommended Accommodation #1)</div>
                                <div class="row">
                                    <div class="col-md-6">
                                        <div class="form-group">
                                            <label for="<%= txtApartmentName1.ClientID %>">ชื่อที่พัก <span class="loc-label-en">(Accommodation Name)</span></label>
                                            <asp:TextBox ID="txtApartmentName1" runat="server" CssClass="form-control"></asp:TextBox>
                                        </div>
                                    </div>
                                    <div class="col-md-6">
                                        <div class="form-group">
                                            <label for="<%= txtApartmentTel1.ClientID %>">เบอร์โทรศัพท์ <span class="loc-label-en">(Tel.)</span></label>
                                            <asp:TextBox ID="txtApartmentTel1" runat="server" CssClass="form-control"></asp:TextBox>
                                        </div>
                                    </div>
                                    <div class="col-md-12">
                                        <div class="form-group">
                                            <label for="<%= txtApartmentAddress1.ClientID %>">ที่อยู่ <span class="loc-label-en">(Address)</span></label>
                                            <asp:TextBox ID="txtApartmentAddress1" runat="server" CssClass="form-control"></asp:TextBox>
                                        </div>
                                    </div>
                                    <div class="col-md-6">
                                        <div class="form-group" style="margin-bottom: 0;">
                                            <label for="<%= txtTravel1.ClientID %>">การเดินทาง <span class="loc-label-en">(Transportation)</span></label>
                                            <asp:TextBox ID="txtTravel1" runat="server" CssClass="form-control"></asp:TextBox>
                                        </div>
                                    </div>
                                    <div class="col-md-6">
                                        <div class="form-group" style="margin-bottom: 0;">
                                            <label for="<%= txtDistance1.ClientID %>">ระยะทางถึงแหล่งฝึก <span class="loc-label-en">(Distance)</span></label>
                                            <asp:TextBox ID="txtDistance1" runat="server" CssClass="form-control"></asp:TextBox>
                                        </div>
                                    </div>
                                </div>
                            </div>

                            <!-- Apartment 2 -->
                            <div class="loc-apt-card">
                                <div class="loc-apt-title"><i class="fa fa-building-o"></i> ที่พักแนะนำแห่งที่ 2 (Recommended Accommodation #2)</div>
                                <div class="row">
                                    <div class="col-md-6">
                                        <div class="form-group">
                                            <label for="<%= txtApartmentName2.ClientID %>">ชื่อที่พัก <span class="loc-label-en">(Accommodation Name)</span></label>
                                            <asp:TextBox ID="txtApartmentName2" runat="server" CssClass="form-control"></asp:TextBox>
                                        </div>
                                    </div>
                                    <div class="col-md-6">
                                        <div class="form-group">
                                            <label for="<%= txtApartmentTel2.ClientID %>">เบอร์โทรศัพท์ <span class="loc-label-en">(Tel.)</span></label>
                                            <asp:TextBox ID="txtApartmentTel2" runat="server" CssClass="form-control"></asp:TextBox>
                                        </div>
                                    </div>
                                    <div class="col-md-12">
                                        <div class="form-group">
                                            <label for="<%= txtApartmentAddress2.ClientID %>">ที่อยู่ <span class="loc-label-en">(Address)</span></label>
                                            <asp:TextBox ID="txtApartmentAddress2" runat="server" CssClass="form-control"></asp:TextBox>
                                        </div>
                                    </div>
                                    <div class="col-md-6">
                                        <div class="form-group" style="margin-bottom: 0;">
                                            <label for="<%= txtTravel2.ClientID %>">การเดินทาง <span class="loc-label-en">(Transportation)</span></label>
                                            <asp:TextBox ID="txtTravel2" runat="server" CssClass="form-control"></asp:TextBox>
                                        </div>
                                    </div>
                                    <div class="col-md-6">
                                        <div class="form-group" style="margin-bottom: 0;">
                                            <label for="<%= txtDistance2.ClientID %>">ระยะทางถึงแหล่งฝึก <span class="loc-label-en">(Distance)</span></label>
                                            <asp:TextBox ID="txtDistance2" runat="server" CssClass="form-control"></asp:TextBox>
                                        </div>
                                    </div>
                                </div>
                            </div>

                            <!-- Apartment 3 -->
                            <div class="loc-apt-card">
                                <div class="loc-apt-title"><i class="fa fa-building-o"></i> ที่พักแนะนำแห่งที่ 3 (Recommended Accommodation #3)</div>
                                <div class="row">
                                    <div class="col-md-6">
                                        <div class="form-group">
                                            <label for="<%= txtApartmentName3.ClientID %>">ชื่อที่พัก <span class="loc-label-en">(Accommodation Name)</span></label>
                                            <asp:TextBox ID="txtApartmentName3" runat="server" CssClass="form-control"></asp:TextBox>
                                        </div>
                                    </div>
                                    <div class="col-md-6">
                                        <div class="form-group">
                                            <label for="<%= txtApartmentTel3.ClientID %>">เบอร์โทรศัพท์ <span class="loc-label-en">(Tel.)</span></label>
                                            <asp:TextBox ID="txtApartmentTel3" runat="server" CssClass="form-control"></asp:TextBox>
                                        </div>
                                    </div>
                                    <div class="col-md-12">
                                        <div class="form-group">
                                            <label for="<%= txtApartmentAddress3.ClientID %>">ที่อยู่ <span class="loc-label-en">(Address)</span></label>
                                            <asp:TextBox ID="txtApartmentAddress3" runat="server" CssClass="form-control"></asp:TextBox>
                                        </div>
                                    </div>
                                    <div class="col-md-6">
                                        <div class="form-group" style="margin-bottom: 0;">
                                            <label for="<%= txtTravel3.ClientID %>">การเดินทาง <span class="loc-label-en">(Transportation)</span></label>
                                            <asp:TextBox ID="txtTravel3" runat="server" CssClass="form-control"></asp:TextBox>
                                        </div>
                                    </div>
                                    <div class="col-md-6">
                                        <div class="form-group" style="margin-bottom: 0;">
                                            <label for="<%= txtDistance3.ClientID %>">ระยะทางถึงแหล่งฝึก <span class="loc-label-en">(Distance)</span></label>
                                            <asp:TextBox ID="txtDistance3" runat="server" CssClass="form-control"></asp:TextBox>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </asp:Panel>
                    </div>
                </div>

                <!-- ==================== TAB 5: รายวิชาที่เปิดฝึก ==================== -->
                <div role="tabpanel" class="tab-pane" id="tabLocCourses">
                    <div class="ach-section" style="margin-bottom: 0;">
                        <div class="ach-section-head">
                            <span class="ach-section-num">1</span>
                            <h4 class="ach-section-title">รายวิชาที่เปิดฝึก (Course Training)</h4>
                        </div>

                        <div class="loc-add-bar">
                            <div class="loc-add-grow">
                                <div class="form-group">
                                    <label for="<%= ddlCourse.ClientID %>">เลือกรายวิชาที่ต้องการเพิ่ม <span class="loc-label-en">(Course)</span></label>
                                    <asp:DropDownList ID="ddlCourse" runat="server" CssClass="form-control select2"></asp:DropDownList>
                                </div>
                            </div>
                            <div>
                                <asp:Button ID="cmdAddSubject" runat="server" CssClass="ach-btn ach-btn-primary" Text="เพิ่มรายวิชา / Add" />
                            </div>
                        </div>

                        <div class="loc-dx-wrap">
                            <asp:UpdatePanel ID="UpdatePanel9" runat="server">
                                <ContentTemplate>
                                    <dx:ASPxGridView ID="grdSubject" ClientInstanceName="grdSubject" runat="server" KeyFieldName="PersonID" OnCustomButtonCallback="grdSubject_CustomButtonCallback" Width="100%" AutoGenerateColumns="False" Theme="Office2010Blue" CssClass="table table-hover">
                                        <Settings GridLines="None" GroupFormat="{0} {1} {2}" />
                                        <SettingsDataSecurity AllowDelete="False" AllowEdit="False" AllowInsert="False" />
                                        <SettingsSearchPanel Visible="True" />
                                        <Columns>
                                            <dx:GridViewCommandColumn ShowNewButton="true" VisibleIndex="2" ButtonRenderMode="Image" Caption="ลบ/Del" Width="55px">
                                                <CustomButtons>
                                                    <dx:GridViewCommandColumnCustomButton ID="DelSubject">
                                                        <Image ToolTip="ลบรายวิชา" Url="images/icon-delete.png" />
                                                    </dx:GridViewCommandColumnCustomButton>
                                                </CustomButtons>
                                            </dx:GridViewCommandColumn>
                                            <dx:GridViewDataColumn FieldName="SubjectCode" VisibleIndex="0" Caption="รหัสวิชา / Code" Width="150px" />
                                            <dx:GridViewDataColumn FieldName="SubjectName" VisibleIndex="1" Caption="ชื่อรายวิชา / Name" />
                                        </Columns>
                                        <Styles>
                                            <Header Font-Bold="True" Font-Size="13px" HorizontalAlign="Center" />
                                            <Row Font-Size="13px" />
                                            <AlternatingRow BackColor="#f8fafc" />
                                        </Styles>
                                    </dx:ASPxGridView>
                                </ContentTemplate>
                                <Triggers>
                                    <asp:AsyncPostBackTrigger ControlID="cmdAddSubject" EventName="Click" />
                                    <asp:AsyncPostBackTrigger ControlID="grdSubject" EventName="CustomButtonCallback" />
                                </Triggers>
                            </asp:UpdatePanel>
                        </div>
                    </div>
                </div>

                <!-- ==================== TAB 6: อาจารย์แหล่งฝึก & ประสานงาน ==================== -->
                <div role="tabpanel" class="tab-pane" id="tabLocStaff">
                    <div id="pnPreceptor" class="ach-section">
                        <div class="ach-section-head">
                            <span class="ach-section-num">1</span>
                            <h4 class="ach-section-title">อาจารย์แหล่งฝึก (Preceptor)</h4>
                        </div>

                        <div class="loc-preceptor-form">
                            <div class="row">
                                <div class="col-md-2 col-sm-4">
                                    <div class="form-group">
                                        <label for="<%= ddlPPrefix.ClientID %>">คำนำหน้า</label>
                                        <asp:DropDownList ID="ddlPPrefix" runat="server" CssClass="form-control select2"></asp:DropDownList>
                                    </div>
                                </div>
                                <div class="col-md-3 col-sm-4">
                                    <div class="form-group">
                                        <label for="<%= txtPFname.ClientID %>">ชื่อ <span class="loc-label-en">(First Name)</span></label>
                                        <asp:TextBox ID="txtPFname" runat="server" CssClass="form-control" placeholder="ชื่อ"></asp:TextBox>
                                    </div>
                                </div>
                                <div class="col-md-3 col-sm-4">
                                    <div class="form-group">
                                        <label for="<%= txtPLname.ClientID %>">นามสกุล <span class="loc-label-en">(Last Name)</span></label>
                                        <asp:TextBox ID="txtPLname" runat="server" CssClass="form-control" placeholder="นามสกุล"></asp:TextBox>
                                    </div>
                                </div>
                                <div class="col-md-4 col-sm-12">
                                    <div class="form-group">
                                        <label for="<%= txtPposition.ClientID %>">ตำแหน่ง <span class="loc-label-en">(Position)</span></label>
                                        <asp:TextBox ID="txtPposition" runat="server" CssClass="form-control" placeholder="ตำแหน่งงาน"></asp:TextBox>
                                    </div>
                                </div>
                            </div>

                            <div class="row">
                                <div class="col-md-4 col-sm-6">
                                    <div class="form-group" style="margin-bottom: 0;">
                                        <label>ส่วนงาน <span class="loc-label-en">(Work Field)</span></label>
                                        <asp:UpdatePanel ID="UpdatePanel8" runat="server">
                                            <ContentTemplate>
                                                <asp:DropDownList ID="ddlWork" runat="server" CssClass="form-control select2"></asp:DropDownList>
                                                <asp:Label ID="lblNoWork" runat="server" CssClass="loc-warn-inline" Text="ยังไม่ได้กำหนดส่วนงาน กรุณาไปกำหนดก่อน" Visible="False"></asp:Label>
                                            </ContentTemplate>
                                            <Triggers>
                                                <asp:AsyncPostBackTrigger ControlID="ddlLocationGroup" EventName="SelectedIndexChanged" />
                                            </Triggers>
                                        </asp:UpdatePanel>
                                    </div>
                                </div>
                                <div class="col-md-3 col-sm-6">
                                    <div class="form-group" style="margin-bottom: 0;">
                                        <label for="<%= txtPmail.ClientID %>">อีเมล <span class="loc-label-en">(E-mail)</span></label>
                                        <asp:TextBox ID="txtPmail" runat="server" CssClass="form-control" placeholder="email@example.com"></asp:TextBox>
                                    </div>
                                </div>
                                <div class="col-md-3 col-sm-6">
                                    <div class="form-group" style="margin-bottom: 0;">
                                        <label for="<%= txtPtel.ClientID %>">เบอร์โทรศัพท์ <span class="loc-label-en">(Tel.)</span></label>
                                        <asp:TextBox ID="txtPtel" runat="server" CssClass="form-control" placeholder="08x-xxx-xxxx"></asp:TextBox>
                                    </div>
                                </div>
                                <div class="col-md-2 col-sm-6">
                                    <div style="margin-top: 24px;">
                                        <asp:Button ID="cmdAddPreceptor" runat="server" CssClass="ach-btn ach-btn-primary" style="width: 100%; height: 39px; padding: 0 12px !important;" Text="เพิ่ม / Add" />
                                    </div>
                                </div>
                            </div>
                        </div>

                        <div class="loc-dx-wrap">
                            <asp:UpdatePanel ID="UpdatePanel10" runat="server">
                                <ContentTemplate>
                                    <dx:ASPxGridView ID="grdPreceptor" ClientInstanceName="grdPreceptor" runat="server" KeyFieldName="PersonID" OnCustomButtonCallback="grdPreceptor_CustomButtonCallback" Width="100%" AutoGenerateColumns="False" Theme="Office2010Blue" CssClass="table table-hover">
                                        <Settings GridLines="None" GroupFormat="{0} {1} {2}" />
                                        <SettingsDataSecurity AllowDelete="False" AllowEdit="False" AllowInsert="False" />
                                        <SettingsSearchPanel Visible="True" />
                                        <Columns>
                                            <dx:GridViewCommandColumn ShowNewButton="true" VisibleIndex="7" ButtonRenderMode="Image" Caption="ลบ/Del" Width="55px">
                                                <CustomButtons>
                                                    <dx:GridViewCommandColumnCustomButton ID="DelPreceptor">
                                                        <Image ToolTip="ลบรายชื่อ" Url="images/icon-delete.png" />
                                                    </dx:GridViewCommandColumnCustomButton>
                                                </CustomButtons>
                                            </dx:GridViewCommandColumn>
                                            <dx:GridViewDataColumn FieldName="nRow" VisibleIndex="0" Caption="#" SortIndex="0" SortOrder="Ascending" Width="45px" />
                                            <dx:GridViewDataColumn FieldName="Name" VisibleIndex="1" Caption="ชื่อ-นามสกุล / Name" />
                                            <dx:GridViewDataColumn FieldName="PositionName" VisibleIndex="2" Caption="ตำแหน่ง / Position" />
                                            <dx:GridViewDataColumn FieldName="WorkName" VisibleIndex="3" Caption="ส่วนงานที่ดูแล / Work Field" />
                                            <dx:GridViewDataColumn FieldName="Email" VisibleIndex="4" Caption="อีเมล / E-mail" />
                                            <dx:GridViewDataColumn FieldName="Telephone" VisibleIndex="5" Caption="เบอร์โทร / Tel." />
                                            <dx:GridViewDataColumn FieldName="StatusName" VisibleIndex="6" Caption="Status" CellStyle-HorizontalAlign="Center" />
                                        </Columns>
                                        <Styles>
                                            <Header Font-Bold="True" Font-Size="13px" HorizontalAlign="Center" />
                                            <Row Font-Size="13px" />
                                            <AlternatingRow BackColor="#f8fafc" />
                                        </Styles>
                                    </dx:ASPxGridView>
                                </ContentTemplate>
                                <Triggers>
                                    <asp:AsyncPostBackTrigger ControlID="cmdAddPreceptor" EventName="Click" />
                                    <asp:AsyncPostBackTrigger ControlID="grdPreceptor" EventName="CustomButtonCallback" />
                                </Triggers>
                            </asp:UpdatePanel>
                        </div>
                    </div>

                    <div class="ach-section" style="margin-bottom: 0;">
                        <div class="ach-section-head">
                            <span class="ach-section-num">2</span>
                            <h4 class="ach-section-title">อาจารย์ประสานงานแหล่งฝึก (CU Coordinator)</h4>
                        </div>

                        <div class="row">
                            <div class="col-md-4 col-sm-12">
                                <div class="form-group" style="margin-bottom: 0;">
                                    <label for="<%= ddlPerson.ClientID %>">ชื่อ-สกุลอาจารย์ผู้ประสานงาน <span class="loc-label-en">(Name)</span></label>
                                    <asp:DropDownList ID="ddlPerson" runat="server" CssClass="form-control select2" AutoPostBack="True"></asp:DropDownList>
                                </div>
                            </div>

                            <div class="col-md-8 col-sm-12">
                                <asp:UpdatePanel ID="UpdatePanelCoor" runat="server">
                                    <ContentTemplate>
                                        <div class="row">
                                            <div class="col-md-4 col-sm-6">
                                                <div class="form-group" style="margin-bottom: 0;">
                                                    <label>ตำแหน่ง <span class="loc-label-en">(Position)</span></label>
                                                    <asp:TextBox ID="txtCuPosition" runat="server" ReadOnly="True" CssClass="form-control"></asp:TextBox>
                                                </div>
                                            </div>
                                            <div class="col-md-4 col-sm-6">
                                                <div class="form-group" style="margin-bottom: 0;">
                                                    <label>อีเมล <span class="loc-label-en">(E-mail)</span></label>
                                                    <asp:TextBox ID="txtCuMail" runat="server" ReadOnly="True" CssClass="form-control"></asp:TextBox>
                                                </div>
                                            </div>
                                            <div class="col-md-4 col-sm-12">
                                                <div class="form-group" style="margin-bottom: 0;">
                                                    <label>เบอร์โทรศัพท์ <span class="loc-label-en">(Tel.)</span></label>
                                                    <asp:TextBox ID="txtCuTel" runat="server" ReadOnly="True" CssClass="form-control"></asp:TextBox>
                                                </div>
                                            </div>
                                        </div>
                                    </ContentTemplate>
                                    <Triggers>
                                        <asp:AsyncPostBackTrigger ControlID="ddlPerson" EventName="SelectedIndexChanged" />
                                    </Triggers>
                                </asp:UpdatePanel>
                            </div>
                        </div>
                    </div>
                </div>

            </div>
        </div>

        <!-- ==================== BOTTOM TAB NAVIGATION & SAVE BAR ==================== -->
        <div class="reg-action-bar">
            <div class="reg-action-group">
                <button type="button" id="btnLocPrevTab" class="ach-btn ach-btn-secondary">
                    <i class="fa fa-chevron-left"></i> ก่อนหน้า / Prev
                </button>
                <button type="button" id="btnLocNextTab" class="ach-btn ach-btn-secondary">
                    ถัดไป / Next <i class="fa fa-chevron-right"></i>
                </button>
            </div>
            <div class="reg-action-group">
                <asp:Button ID="cmdClear" runat="server" CausesValidation="False" CssClass="ach-btn ach-btn-secondary" Text="ยกเลิก / Cancel" />
                <asp:Button ID="cmdSave" runat="server" CssClass="ach-btn ach-btn-primary" Text="บันทึกข้อมูล / Save" />
            </div>
        </div>

    </div>

    <script type="text/javascript">
        function locActivateTab(tabSelector) {
            var $link = $('#locTabs a[href="' + tabSelector + '"]');
            if ($link.length) {
                $link.tab('show');
            }
        }

        function locUpdateStepButtons() {
            var $tabs = $('#locTabs > li');
            var activeIdx = $tabs.index($tabs.filter('.active'));
            $('#btnLocPrevTab').prop('disabled', activeIdx <= 0);
            $('#btnLocNextTab').prop('disabled', activeIdx >= $tabs.length - 1);
        }

        function locRefreshSelect2($scope) {
            if ($.fn.select2) {
                $scope.find('select.select2').each(function () {
                    var $el = $(this);
                    if ($el.hasClass('select2-hidden-accessible')) {
                        $el.select2('destroy');
                    }
                    $el.select2({ width: '100%' });
                });
            }
        }

        function locAdjustDxGrids(target) {
            try {
                if (target === '#tabLocCourses' && typeof grdSubject !== 'undefined' && grdSubject.AdjustControl) {
                    grdSubject.AdjustControl();
                }
                if (target === '#tabLocStaff' && typeof grdPreceptor !== 'undefined' && grdPreceptor.AdjustControl) {
                    grdPreceptor.AdjustControl();
                }
            } catch (e) { }
        }

        $(function () {
            var locId = ($('#<%= lblID.ClientID %>').text() || 'new').trim();
            var storageKey = 'cu_ppep_location_tab_' + locId;

            // Restore active tab after postback (e.g. AutoPostBack on Residence / LocationGroup)
            var savedTab = sessionStorage.getItem(storageKey);
            if (savedTab && $('#locTabs a[href="' + savedTab + '"]').length) {
                locActivateTab(savedTab);
            }
            locUpdateStepButtons();
            locRefreshSelect2($('.tab-pane.active'));

            $('#locTabs a[data-toggle="tab"]').on('shown.bs.tab', function (e) {
                var target = $(e.target).attr('href');
                $('#hdActiveLocTab').val(target);
                sessionStorage.setItem(storageKey, target);
                locRefreshSelect2($(target));
                locAdjustDxGrids(target);
                locUpdateStepButtons();
            });

            $('#btnLocPrevTab').on('click', function () {
                var $tabs = $('#locTabs > li');
                var idx = $tabs.index($tabs.filter('.active'));
                if (idx > 0) {
                    $tabs.eq(idx - 1).find('a').tab('show');
                }
            });

            $('#btnLocNextTab').on('click', function () {
                var $tabs = $('#locTabs > li');
                var idx = $tabs.index($tabs.filter('.active'));
                if (idx < $tabs.length - 1) {
                    $tabs.eq(idx + 1).find('a').tab('show');
                }
            });

            if (typeof Sys !== 'undefined' && Sys.WebForms && Sys.WebForms.PageRequestManager) {
                Sys.WebForms.PageRequestManager.getInstance().add_endRequest(function () {
                    locRefreshSelect2($('.tab-pane.active'));
                });
            }
        });
    </script>
</asp:Content>
