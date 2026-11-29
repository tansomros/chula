<%@ Page Title="รายละเอียดแหล่งฝึก (Internship Site Detail)" Language="vb" AutoEventWireup="false" MasterPageFile="~/Site.Master" CodeBehind="LocationDetail.aspx.vb" Inherits=".LocationDetail" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" runat="server">
    <link rel="stylesheet" type="text/css" href="css/student-achievement.css?v=15" />
    <link rel="stylesheet" type="text/css" href="css/ppep-preceptor.css?v=3" />
    <link rel="stylesheet" type="text/css" href="css/ppep-location.css?v=5" />
    <script async defer
        src="https://maps.googleapis.com/maps/api/js?key=<% ConfigurationSettings.AppSettings("GoogleKey").ToString() %>&callback=initMap">
    </script>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <div class="ach-page loc-page">
        <asp:HiddenField ID="hdLocationID" runat="server" />

        <!-- ==================== HERO HEADER ==================== -->
        <div class="ach-hero">
            <div class="ach-hero-left">
                <div class="ach-hero-icon">
                    <i class="fa fa-hospital-o"></i>
                </div>
                <div>
                    <h1 class="ach-hero-title">
                        <asp:Label ID="lblName" runat="server"></asp:Label>
                    </h1>
                    <p class="ach-hero-subtitle">
                        รายละเอียดแหล่งฝึกปฏิบัติงานวิชาชีพเภสัชกรรม &middot; ข้อมูลการติดต่อ ลักษณะงาน ที่พัก และคำแนะนำจากรุ่นพี่
                    </p>
                </div>
            </div>
            <div class="ach-hero-actions">
                <button type="button" id="btnLocDetailBack" class="ach-btn ach-btn-secondary">
                    <i class="fa fa-arrow-left"></i> ย้อนกลับ / Back
                </button>
            </div>
        </div>

        <!-- ==================== STUDENT PHASE SELECTION (VISIBLE WHEN STUDENT SELECTING) ==================== -->
        <asp:Panel ID="pnSelectPhase" runat="server">
            <div class="ach-card loc-card-header-green">
                <div class="ach-card-header">
                    <h3 class="ach-card-title">
                        <i class="fa fa-leaf"></i>
                        ข้อมูลการรับนิสิตและเลือกผลัดฝึก <span class="prc-label-en">(Internship Quota &amp; Batch Selection)</span>
                    </h3>
                </div>
                <div class="ach-card-body">
                    <div class="prc-grid-wrap">
                        <asp:GridView ID="grdREQ" runat="server" CellPadding="0" GridLines="None"
                            AutoGenerateColumns="False" Width="100%" DataKeyNames="TimePhaseID"
                            CssClass="table prc-grid">
                            <RowStyle CssClass="prc-grid-row" HorizontalAlign="Center" />
                            <AlternatingRowStyle CssClass="prc-grid-alt" HorizontalAlign="Center" />
                            <HeaderStyle CssClass="prc-grid-header" Font-Bold="False" HorizontalAlign="Center" VerticalAlign="Middle" />
                            <Columns>
                                <asp:BoundField HeaderText="ผลัด (Batch)" DataField="PhaseNo">
                                    <HeaderStyle HorizontalAlign="Center" Width="90px" />
                                    <ItemStyle HorizontalAlign="Center" VerticalAlign="Middle" Width="90px" />
                                </asp:BoundField>
                                <asp:BoundField DataField="PhaseName" HeaderText="วันที่ฝึก (Period)">
                                    <HeaderStyle HorizontalAlign="Left" />
                                    <ItemStyle HorizontalAlign="Left" />
                                </asp:BoundField>
                                <asp:BoundField DataField="Man" HeaderText="ชาย (Male)">
                                    <HeaderStyle HorizontalAlign="Center" Width="100px" />
                                    <ItemStyle HorizontalAlign="Center" Width="100px" />
                                </asp:BoundField>
                                <asp:BoundField DataField="Women" HeaderText="หญิง (Female)">
                                    <HeaderStyle HorizontalAlign="Center" Width="100px" />
                                    <ItemStyle HorizontalAlign="Center" Width="100px" />
                                </asp:BoundField>
                                <asp:BoundField DataField="NoSpec" HeaderText="ไม่ระบุเพศ* (Any)">
                                    <HeaderStyle HorizontalAlign="Center" Width="130px" />
                                    <ItemStyle HorizontalAlign="Center" Width="130px" />
                                </asp:BoundField>
                            </Columns>
                            <FooterStyle BackColor="#f8fafc" Font-Bold="True" ForeColor="#334155" />
                            <PagerStyle HorizontalAlign="Center" CssClass="dc_pagination dc_paginationC dc_paginationC11" />
                            <SelectedRowStyle BackColor="#ebfaf2" Font-Bold="False" ForeColor="#0f172a" />
                            <EditRowStyle BackColor="#eff6ff" />
                        </asp:GridView>
                    </div>

                    <div class="prc-same-gender-strip" style="margin-top: 12px; margin-bottom: 16px;">
                        <div class="prc-same-gender-text">
                            * กรณีไม่ระบุเพศ ต้องการนิสิตเพศเดียวกัน :
                            <span style="color: #008749; margin-left: 6px;">
                                <asp:Label ID="lblSameGender" runat="server"></asp:Label>
                            </span>
                        </div>
                    </div>

                    <div class="locd-phase-bar">
                        <div class="locd-phase-select-wrap">
                            <div class="form-group">
                                <label class="prc-label" for="<%= ddlPhase.ClientID %>">
                                    <asp:Label ID="lblselect" runat="server" Text="เลือกผลัดฝึกที่ต้องการ"></asp:Label>
                                </label>
                                <asp:DropDownList ID="ddlPhase" runat="server" CssClass="form-control select2">
                                </asp:DropDownList>
                            </div>
                        </div>
                        <div>
                            <asp:Button ID="lnkSelect" CssClass="ach-btn ach-btn-primary" runat="server" Text="ตกลง / Confirm" />
                        </div>
                    </div>

                    <asp:Label ID="lblMsg" runat="server" Visible="False" CssClass="prc-inline-alert prc-alert-danger"></asp:Label>
                </div>
            </div>
        </asp:Panel>

        <!-- ==================== MAIN 2-COLUMN INFORMATION GRID ==================== -->
        <div class="row">

            <!-- LEFT COLUMN: Info, Organization Type, Courses, Preceptors -->
            <div class="col-lg-6">

                <!-- 1. General & Contact Info -->
                <div class="ach-card loc-card-header-green">
                    <div class="ach-card-header">
                        <h3 class="ach-card-title">
                            <i class="fa fa-hospital-o"></i>
                            ข้อมูลแหล่งฝึกและการติดต่อ <span class="prc-label-en">(General &amp; Contact)</span>
                        </h3>
                    </div>
                    <div class="ach-card-body">
                        <div class="locd-info-grid">
                            <div class="locd-info-item locd-info-item-full">
                                <span class="locd-info-label">ที่อยู่ (Address)</span>
                                <span class="locd-info-value">
                                    <asp:Label ID="lblAddress" runat="server" TextMode="MultiLine"></asp:Label>
                                </span>
                            </div>
                            <div class="locd-info-item">
                                <span class="locd-info-label">จังหวัด / ประเทศ (Province / Country)</span>
                                <span class="locd-info-value">
                                    <asp:Label ID="lblProvince" runat="server"></asp:Label>
                                    <asp:Label ID="lblCountry" runat="server"></asp:Label>
                                </span>
                            </div>
                            <div class="locd-info-item">
                                <span class="locd-info-label">รหัสไปรษณีย์ (Zipcode)</span>
                                <span class="locd-info-value"><asp:Label ID="lblZipCode" runat="server"></asp:Label></span>
                            </div>
                            <div class="locd-info-item">
                                <span class="locd-info-label">โทรศัพท์ (Telephone)</span>
                                <span class="locd-info-value"><asp:Label ID="lblTel" runat="server"></asp:Label></span>
                            </div>
                            <div class="locd-info-item">
                                <span class="locd-info-label">โทรสาร (Fax)</span>
                                <span class="locd-info-value"><asp:Label ID="lblFax" runat="server"></asp:Label></span>
                            </div>
                        </div>

                        <div class="loc-divider"></div>

                        <div class="locd-info-grid">
                            <div class="locd-info-item">
                                <span class="locd-info-label">ชื่อผู้ประสานงาน (Coordinator)</span>
                                <span class="locd-info-value"><asp:Label ID="lblCoName" runat="server"></asp:Label></span>
                            </div>
                            <div class="locd-info-item">
                                <span class="locd-info-label">ตำแหน่ง (Position)</span>
                                <span class="locd-info-value"><asp:Label ID="lblCoPosition" runat="server"></asp:Label></span>
                            </div>
                            <div class="locd-info-item">
                                <span class="locd-info-label">อีเมล (E-mail)</span>
                                <span class="locd-info-value"><asp:Label ID="lblCoMail" runat="server"></asp:Label></span>
                            </div>
                            <div class="locd-info-item">
                                <span class="locd-info-label">โทรศัพท์ผู้ประสานงาน (Tel.)</span>
                                <span class="locd-info-value"><asp:Label ID="lblCoTel" runat="server"></asp:Label></span>
                            </div>
                            <div class="locd-info-item locd-info-item-full">
                                <span class="locd-info-label">ช่องทางออนไลน์ (Website &amp; Social)</span>
                                <div class="locd-link-chips">
                                    <span class="locd-link-chip">
                                        <i class="fa fa-globe"></i>
                                        <asp:HyperLink ID="hplWebsite" runat="server" Target="_blank">[hplWebsite]</asp:HyperLink>
                                    </span>
                                    <span class="locd-link-chip">
                                        <i class="fa fa-facebook-square"></i>
                                        <asp:HyperLink ID="hplFacebook" runat="server" Target="_blank">[hplFacebook]</asp:HyperLink>
                                    </span>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>

                <!-- 2. Organization Type & Details -->
                <div class="ach-card">
                    <div class="ach-card-header">
                        <h3 class="ach-card-title">
                            <i class="fa fa-university"></i>
                            ประเภทและข้อมูลองค์กร <span class="prc-label-en">(Organization Type)</span>
                        </h3>
                    </div>
                    <div class="ach-card-body">
                        <div class="locd-info-grid">
                            <div class="locd-info-item">
                                <span class="locd-info-label">ประเภท (Category)</span>
                                <span class="locd-info-value"><asp:Label ID="lblGroup" runat="server"></asp:Label></span>
                            </div>
                            <div class="locd-info-item">
                                <span class="locd-info-label"><asp:Label ID="lblType" runat="server" Text="กลุ่ม :"></asp:Label></span>
                                <span class="locd-info-value"><asp:Label ID="lblLocationType" runat="server"></asp:Label></span>
                            </div>
                            <div class="locd-info-item">
                                <span class="locd-info-label"><asp:Label ID="lblField" runat="server" Text="จำนวนเตียง :"></asp:Label></span>
                                <span class="locd-info-value"><asp:Label ID="lblFieldCount" runat="server"></asp:Label></span>
                            </div>
                            <div class="locd-info-item">
                                <span class="locd-info-label"><asp:Label ID="lblDepartment" runat="server" Text="สังกัด :"></asp:Label></span>
                                <span class="locd-info-value"><asp:Label ID="lblISO" runat="server"></asp:Label></span>
                            </div>
                            <div class="locd-info-item locd-auto-hide">
                                <span class="locd-info-label"><asp:Label ID="lblOpen" runat="server" Text="เวลาเปิดทำการ :"></asp:Label></span>
                                <span class="locd-info-value"><asp:Label ID="lblOfficeHour" runat="server"></asp:Label></span>
                            </div>
                            <div class="locd-info-item locd-auto-hide">
                                <span class="locd-info-label"><asp:Label ID="lblOfficer" runat="server" Text="จำนวนเภสัชกรที่ปฏิบัติงานเต็มเวลา (ต่อ 1 สาขา) :"></asp:Label></span>
                                <span class="locd-info-value"><asp:Label ID="lblOfficerNo" runat="server"></asp:Label></span>
                            </div>
                        </div>

                        <asp:Panel ID="pnWorkBrunch" runat="server">
                            <div class="loc-branch-box">
                                <div class="locd-text-block-title"><i class="fa fa-sitemap"></i> การหมุนเวียนสาขา (Branch Policy)</div>
                                <div class="locd-text-block-body">
                                    <div><asp:Label ID="lblBranch" runat="server"></asp:Label></div>
                                    <div style="margin-top: 4px;"><asp:Label ID="lblBrunchDetail" runat="server" TextMode="MultiLine"></asp:Label></div>
                                </div>
                            </div>
                        </asp:Panel>
                    </div>
                </div>

                <!-- 3. Course Training -->
                <div class="ach-card">
                    <div class="ach-card-header">
                        <h3 class="ach-card-title">
                            <i class="fa fa-book"></i>
                            รายวิชาที่เปิดฝึก <span class="prc-label-en">(Course Training)</span>
                        </h3>
                    </div>
                    <div class="ach-card-body">
                        <asp:UpdatePanel ID="UpdatePanel1" runat="server"></asp:UpdatePanel>
                        <div class="prc-grid-wrap">
                            <asp:GridView ID="grdSubject" runat="server" AutoGenerateColumns="False" AllowPaging="True"
                                PageSize="10" CellPadding="0" GridLines="None" CssClass="table prc-grid">
                                <RowStyle CssClass="prc-grid-row" />
                                <AlternatingRowStyle CssClass="prc-grid-alt" />
                                <HeaderStyle CssClass="prc-grid-header" HorizontalAlign="Left" />
                                <Columns>
                                    <asp:BoundField DataField="SubjectCode" HeaderText="รหัสวิชา (Code)">
                                        <HeaderStyle Width="130px" />
                                        <ItemStyle Width="130px" CssClass="prc-col-code" />
                                    </asp:BoundField>
                                    <asp:BoundField DataField="SubjectName" HeaderText="ชื่อรายวิชา (Course Name)">
                                        <ItemStyle CssClass="prc-col-name" />
                                    </asp:BoundField>
                                </Columns>
                                <PagerStyle CssClass="dc_pagination dc_paginationC dc_paginationC11" HorizontalAlign="Center" />
                            </asp:GridView>
                        </div>
                        <% If grdSubject.Rows.Count = 0 Then %>
                        <div class="locd-empty-hint">ยังไม่มีข้อมูลรายวิชาที่เปิดฝึก</div>
                        <% End If %>
                    </div>
                </div>

                <!-- 4. Preceptors (Hidden by VB for Students via pnPreceptor.Style("display") = "none") -->
                <div id="pnPreceptor" runat="server" style="display: block" class="ach-card">
                    <div class="ach-card-header">
                        <h3 class="ach-card-title">
                            <i class="fa fa-user-md"></i>
                            อาจารย์แหล่งฝึก <span class="prc-label-en">(Preceptor)</span>
                        </h3>
                    </div>
                    <div class="ach-card-body">
                        <div class="prc-grid-wrap">
                            <asp:GridView ID="grdPreceptor" runat="server" AutoGenerateColumns="False" AllowPaging="True"
                                PageSize="10" CellPadding="0" GridLines="None" CssClass="table prc-grid">
                                <RowStyle CssClass="prc-grid-row" />
                                <AlternatingRowStyle CssClass="prc-grid-alt" />
                                <HeaderStyle CssClass="prc-grid-header" HorizontalAlign="Left" />
                                <Columns>
                                    <asp:BoundField DataField="Name" HeaderText="ชื่อ-นามสกุล (Name)">
                                        <ItemStyle CssClass="prc-col-name" />
                                    </asp:BoundField>
                                    <asp:BoundField DataField="PositionName" HeaderText="ตำแหน่ง (Position)" />
                                    <asp:BoundField DataField="WorkName" HeaderText="ส่วนงาน (Work Field)" />
                                    <asp:BoundField DataField="Email" HeaderText="อีเมล (E-mail)" />
                                    <asp:BoundField DataField="Telephone" HeaderText="เบอร์โทร (Tel.)" />
                                    <asp:BoundField DataField="StatusName" HeaderText="Status" />
                                </Columns>
                                <PagerStyle CssClass="dc_pagination dc_paginationC dc_paginationC11" HorizontalAlign="Center" />
                            </asp:GridView>
                        </div>
                        <% If grdPreceptor.Rows.Count = 0 Then %>
                        <div class="locd-empty-hint">ยังไม่มีข้อมูลอาจารย์แหล่งฝึก</div>
                        <% End If %>
                    </div>
                </div>

            </div>

            <!-- RIGHT COLUMN: Schedule, Tasks, Accommodation, Map -->
            <div class="col-lg-6">

                <!-- 5. Internship Schedule -->
                <div class="ach-card loc-card-header-green">
                    <div class="ach-card-header">
                        <h3 class="ach-card-title">
                            <i class="fa fa-clock-o"></i>
                            วัน-เวลาที่สามารถให้นิสิตฝึกปฏิบัติงาน <span class="prc-label-en">(Schedule)</span>
                        </h3>
                    </div>
                    <div class="ach-card-body">
                        <div class="locd-schedule-grid">
                            <div class="locd-schedule-tile">
                                <div class="locd-schedule-icon"><i class="fa fa-calendar"></i></div>
                                <div class="locd-info-item">
                                    <span class="locd-info-label">วันฝึกปฏิบัติงาน (Days)</span>
                                    <span class="locd-info-value"><asp:Label ID="lblDay" runat="server"></asp:Label></span>
                                </div>
                            </div>
                            <div class="locd-schedule-tile">
                                <div class="locd-schedule-icon"><i class="fa fa-clock-o"></i></div>
                                <div class="locd-info-item">
                                    <span class="locd-info-label">เวลาฝึกปฏิบัติงาน (Hours)</span>
                                    <span class="locd-info-value"><asp:Label ID="lblOfficeTime" runat="server"></asp:Label></span>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>

                <!-- 6. Training Scope & Preparation -->
                <div class="ach-card">
                    <div class="ach-card-header">
                        <h3 class="ach-card-title">
                            <i class="fa fa-medkit"></i>
                            งานที่สามารถให้นิสิตฝึกปฏิบัติได้ <span class="prc-label-en">(Training Scope)</span>
                        </h3>
                    </div>
                    <div class="ach-card-body">
                        <asp:Panel ID="pnWorkList" runat="server">
                            <div class="locd-text-block">
                                <div class="locd-text-block-title"><i class="fa fa-check-square-o"></i> งานที่สามารถให้นิสิตฝึกปฏิบัติได้</div>
                                <div class="locd-text-block-body"><asp:Label ID="lblWork" runat="server"></asp:Label></div>
                            </div>
                            <div class="locd-text-block">
                                <div class="locd-text-block-title"><i class="fa fa-plus-circle"></i> งานอื่นๆ (Other Tasks)</div>
                                <div class="locd-text-block-body"><asp:Label ID="lblOtherWork" runat="server"></asp:Label></div>
                            </div>
                        </asp:Panel>

                        <div class="locd-text-block">
                            <div class="locd-text-block-title"><i class="fa fa-star-o"></i> งานเด่นของแหล่งฝึก (Key Highlights)</div>
                            <div class="locd-text-block-body"><asp:Label ID="lblTopWork" runat="server" TextMode="MultiLine"></asp:Label></div>
                        </div>

                        <div class="locd-text-block">
                            <div class="locd-text-block-title"><i class="fa fa-info-circle"></i> สิ่งอื่นๆ ที่นิสิตควรทราบหรือเตรียมตัวก่อนมาฝึกปฏิบัติงาน (Preparation Notes)</div>
                            <div class="locd-text-block-body"><asp:Label ID="lblRemark" runat="server" TextMode="MultiLine"></asp:Label></div>
                        </div>
                    </div>
                </div>

                <!-- 7. Accommodation -->
                <div class="ach-card">
                    <div class="ach-card-header">
                        <h3 class="ach-card-title">
                            <i class="fa fa-hotel"></i>
                            การจัดหาที่พักสำหรับนิสิต <span class="prc-label-en">(Accommodation)</span>
                        </h3>
                    </div>
                    <div class="ach-card-body">
                        <div class="locd-room-summary"><asp:Label ID="lblRoom" runat="server"></asp:Label></div>

                        <asp:Panel ID="pnRoom1" runat="server" CssClass="loc-apt-card">
                            <div class="loc-apt-title"><i class="fa fa-building-o"></i> ที่พักแนะนำแห่งที่ 1</div>
                            <div class="locd-apt-grid">
                                <div class="locd-info-item">
                                    <span class="locd-info-label">ชื่อที่พัก</span>
                                    <span class="locd-info-value"><asp:Label ID="lblApartmentName1" runat="server"></asp:Label></span>
                                </div>
                                <div class="locd-info-item">
                                    <span class="locd-info-label">เบอร์โทร</span>
                                    <span class="locd-info-value"><asp:Label ID="lblApartmentTel1" runat="server"></asp:Label></span>
                                </div>
                                <div class="locd-info-item locd-info-item-full">
                                    <span class="locd-info-label">ที่อยู่</span>
                                    <span class="locd-info-value"><asp:Label ID="lblApartmentAddress1" runat="server"></asp:Label></span>
                                </div>
                                <div class="locd-info-item">
                                    <span class="locd-info-label">การเดินทาง</span>
                                    <span class="locd-info-value"><asp:Label ID="lblTravel1" runat="server"></asp:Label></span>
                                </div>
                                <div class="locd-info-item">
                                    <span class="locd-info-label">ระยะทาง</span>
                                    <span class="locd-info-value"><asp:Label ID="lblDistance1" runat="server"></asp:Label></span>
                                </div>
                            </div>
                        </asp:Panel>

                        <asp:Panel ID="pnRoom2" runat="server" CssClass="loc-apt-card">
                            <div class="loc-apt-title"><i class="fa fa-building-o"></i> ที่พักแนะนำแห่งที่ 2</div>
                            <div class="locd-apt-grid">
                                <div class="locd-info-item">
                                    <span class="locd-info-label">ชื่อที่พัก</span>
                                    <span class="locd-info-value"><asp:Label ID="lblApartmentName2" runat="server"></asp:Label></span>
                                </div>
                                <div class="locd-info-item">
                                    <span class="locd-info-label">เบอร์โทร</span>
                                    <span class="locd-info-value"><asp:Label ID="lblApartmentTel2" runat="server"></asp:Label></span>
                                </div>
                                <div class="locd-info-item locd-info-item-full">
                                    <span class="locd-info-label">ที่อยู่</span>
                                    <span class="locd-info-value"><asp:Label ID="lblApartmentAddress2" runat="server"></asp:Label></span>
                                </div>
                                <div class="locd-info-item">
                                    <span class="locd-info-label">การเดินทาง</span>
                                    <span class="locd-info-value"><asp:Label ID="lblTravel2" runat="server"></asp:Label></span>
                                </div>
                                <div class="locd-info-item">
                                    <span class="locd-info-label">ระยะทาง</span>
                                    <span class="locd-info-value"><asp:Label ID="lblDistance2" runat="server"></asp:Label></span>
                                </div>
                            </div>
                        </asp:Panel>

                        <asp:Panel ID="pnRoom3" runat="server" CssClass="loc-apt-card">
                            <div class="loc-apt-title"><i class="fa fa-building-o"></i> ที่พักแนะนำแห่งที่ 3</div>
                            <div class="locd-apt-grid">
                                <div class="locd-info-item">
                                    <span class="locd-info-label">ชื่อที่พัก</span>
                                    <span class="locd-info-value"><asp:Label ID="lblApartmentName3" runat="server"></asp:Label></span>
                                </div>
                                <div class="locd-info-item">
                                    <span class="locd-info-label">เบอร์โทร</span>
                                    <span class="locd-info-value"><asp:Label ID="lblApartmentTel3" runat="server"></asp:Label></span>
                                </div>
                                <div class="locd-info-item locd-info-item-full">
                                    <span class="locd-info-label">ที่อยู่</span>
                                    <span class="locd-info-value"><asp:Label ID="lblApartmentAddress3" runat="server"></asp:Label></span>
                                </div>
                                <div class="locd-info-item">
                                    <span class="locd-info-label">การเดินทาง</span>
                                    <span class="locd-info-value"><asp:Label ID="lblTravel3" runat="server"></asp:Label></span>
                                </div>
                                <div class="locd-info-item">
                                    <span class="locd-info-label">ระยะทาง</span>
                                    <span class="locd-info-value"><asp:Label ID="lblDistance3" runat="server"></asp:Label></span>
                                </div>
                            </div>
                        </asp:Panel>
                    </div>
                </div>

                <!-- 8. Location Map -->
                <% If lat > 0 Then %>
                <div class="ach-card">
                    <div class="ach-card-header">
                        <h3 class="ach-card-title">
                            <i class="fa fa-map-marker"></i>
                            แผนที่แหล่งฝึก <span class="prc-label-en">(Location Map)</span>
                        </h3>
                        <a href="https://www.google.com/maps?q=<%= lat %>,<%= lng %>" target="_blank" class="loc-nav-pill">
                            <i class="fa fa-external-link"></i> เปิดใน Google Maps
                        </a>
                    </div>
                    <div class="ach-card-body">
                        <div id="map" class="locd-map-box"></div>
                        <script type="text/javascript">
                            var jsonObj = <%= json %>;
                            function initMap() {
                                var mapOptions = {
                                    center: { lat: <%= lat %>, lng: <%= lng %> },
                                    zoom: 15
                                };
                                var maps = new google.maps.Map(document.getElementById("map"), mapOptions);
                                var marker, info;
                                $.each(jsonObj, function (i, item) {
                                    marker = new google.maps.Marker({
                                        position: new google.maps.LatLng(item.lat, item.lng),
                                        map: maps,
                                        title: item.name
                                    });
                                    info = new google.maps.InfoWindow();
                                    google.maps.event.addListener(marker, 'click', (function (marker, i) {
                                        return function () {
                                            info.setContent(item.name);
                                            info.open(maps, marker);
                                        };
                                    })(marker, i));
                                });
                            }
                        </script>
                    </div>
                </div>
                <% End If %>

            </div>
        </div>

        <!-- ==================== SENIOR RECOMMENDATIONS (2 COLUMNS) ==================== -->
        <div class="row">
            <div class="col-lg-6">
                <div class="ach-card">
                    <div class="ach-card-header">
                        <h3 class="ach-card-title">
                            <i class="fa fa-tags"></i>
                            ที่พักที่รุ่นพี่แนะนำ <span class="prc-label-en">(Recommended Lodging)</span>
                        </h3>
                    </div>
                    <div class="ach-card-body">
                        <asp:GridView ID="grdApartment" runat="server" AutoGenerateColumns="False" AllowPaging="True"
                            PageSize="5" Width="100%" BorderStyle="None" CellPadding="0" GridLines="None"
                            ShowHeader="False" CssClass="locd-review-grid">
                            <Columns>
                                <asp:TemplateField>
                                    <ItemTemplate>
                                        <div class="locd-review-card">
                                            <asp:Image ID="imgUserRecommend" runat="server" CssClass="locd-review-avatar" ImageUrl="imgStudent/nopicm.jpg" />
                                            <div class="locd-review-body">
                                                <div class="locd-review-head">
                                                    <span class="locd-review-user">
                                                        <asp:Label ID="lblUserRecName" runat="server" Text='<%# DataBinder.Eval(Container.DataItem, "StudentCode") %>'></asp:Label>
                                                    </span>
                                                    <span class="locd-review-date">
                                                        <i class="fa fa-clock-o"></i>
                                                        <asp:Label ID="lblRecDate" runat="server" Text='<%# DataBinder.Eval(Container.DataItem, "MWhen") %>'></asp:Label>
                                                    </span>
                                                </div>
                                                <div class="locd-review-text">
                                                    <asp:Label ID="lblRecommend" runat="server" Text='<%# DataBinder.Eval(Container.DataItem, "Recommend") %>'></asp:Label>
                                                </div>
                                            </div>
                                        </div>
                                    </ItemTemplate>
                                </asp:TemplateField>
                            </Columns>
                            <PagerStyle CssClass="dc_pagination dc_paginationC dc_paginationC11" HorizontalAlign="Center" />
                        </asp:GridView>
                        <% If grdApartment.Rows.Count = 0 Then %>
                        <div class="locd-empty-hint">ยังไม่มีข้อมูลที่พักที่รุ่นพี่แนะนำ</div>
                        <% End If %>
                    </div>
                </div>
            </div>

            <div class="col-lg-6">
                <div class="ach-card">
                    <div class="ach-card-header">
                        <h3 class="ach-card-title">
                            <i class="fa fa-graduation-cap"></i>
                            คำแนะนำจากรุ่นพี่ที่เคยไปฝึกผ่านมา <span class="prc-label-en">(Alumni Tips)</span>
                        </h3>
                    </div>
                    <div class="ach-card-body">
                        <asp:GridView ID="grdRecommend" runat="server" AutoGenerateColumns="False" AllowPaging="True"
                            PageSize="5" Width="100%" BorderStyle="None" CellPadding="0" GridLines="None"
                            ShowHeader="False" CssClass="locd-review-grid">
                            <Columns>
                                <asp:TemplateField>
                                    <ItemTemplate>
                                        <div class="locd-review-card">
                                            <asp:Image ID="imgUserRecommend0" runat="server" CssClass="locd-review-avatar" ImageUrl='<%# "imgStudent/" & DataBinder.Eval(Container.DataItem, "StudentCode") & ".jpg" %>' />
                                            <div class="locd-review-body">
                                                <div class="locd-review-head">
                                                    <span class="locd-review-user">
                                                        <asp:Label ID="lblUserRecName0" runat="server" Text='<%# DataBinder.Eval(Container.DataItem, "StudentCode") %>'></asp:Label>
                                                    </span>
                                                    <span class="locd-review-date">
                                                        <i class="fa fa-clock-o"></i>
                                                        <asp:Label ID="lblRecDate0" runat="server" Text='<%# DataBinder.Eval(Container.DataItem, "MWhen") %>'></asp:Label>
                                                    </span>
                                                </div>
                                                <div class="locd-review-text">
                                                    <asp:Label ID="lblRecommend0" runat="server" Text='<%# DataBinder.Eval(Container.DataItem, "Recommend") %>'></asp:Label>
                                                </div>
                                            </div>
                                        </div>
                                    </ItemTemplate>
                                </asp:TemplateField>
                            </Columns>
                            <PagerStyle CssClass="dc_pagination dc_paginationC dc_paginationC11" HorizontalAlign="Center" />
                        </asp:GridView>
                        <% If grdRecommend.Rows.Count = 0 Then %>
                        <div class="locd-empty-hint">ยังไม่มีคำแนะนำจากรุ่นพี่</div>
                        <% End If %>
                    </div>
                </div>
            </div>
        </div>

    </div>

    <script type="text/javascript">
        $(function () {
            $('#btnLocDetailBack').on('click', function () {
                if (window.history.length > 1) {
                    window.history.back();
                } else {
                    window.close();
                }
            });
        });
    </script>
</asp:Content>
