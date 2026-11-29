<%@ Page Title="" Language="vb" AutoEventWireup="false" MasterPageFile="~/Site.Master" CodeBehind="Home.aspx.vb" Inherits=".Home" %>
<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" runat="server">
    <link rel="stylesheet" type="text/css" href="css/ppep-home.css?v=4" />
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <div class="home-page">

        <!-- ==================== HERO WELCOME BANNER ==================== -->
        <div class="home-hero">
            <div class="home-hero-left">
                <div class="home-hero-icon">
                    <i class="fa fa-th-large"></i>
                </div>
                <div>
                    <h1 class="home-hero-title">
                        ภาพรวมระบบ (Dashboard)
                        <span class="home-hero-badge" id="homeTodayBadge">
                            <i class="fa fa-calendar-check-o"></i>
                            <span id="homeTodayText">Chula-PPEP</span>
                        </span>
                    </h1>
                    <p class="home-hero-subtitle">
                        ระบบบริหารจัดการการฝึกปฏิบัติงานวิชาชีพเภสัชกรรม คณะเภสัชศาสตร์ จุฬาลงกรณ์มหาวิทยาลัย
                    </p>
                </div>
            </div>

            <div class="home-hero-actions">
                <% If Request.Cookies("ROLE_STD") IsNot Nothing AndAlso Request.Cookies("ROLE_STD").Value = True Then %>
                    <a href="Student_Bio.aspx?ActionType=mnuStudentBio" class="home-action-btn home-action-btn-primary">
                        <i class="fa fa-user"></i> ข้อมูลประวัตินิสิต
                    </a>
                    <a href="StudentAchievement.aspx?ActionType=port" class="home-action-btn">
                        <i class="fa fa-trophy"></i> ผลงานนิสิต
                    </a>
                    <a href="StudentEmployment.aspx?ActionType=employ" class="home-action-btn">
                        <i class="fa fa-briefcase"></i> การได้งานทำ
                    </a>
                <% ElseIf Request.Cookies("ROLE_ADM") IsNot Nothing AndAlso Request.Cookies("ROLE_ADM").Value = True Then %>
                    <a href="Student.aspx?ActionType=std&ItemType=std" class="home-action-btn home-action-btn-primary">
                        <i class="fa fa-users"></i> ข้อมูลนิสิต
                    </a>
                    <a href="NewsAll.aspx" target="_blank" class="home-action-btn">
                        <i class="fa fa-newspaper-o"></i> ข่าวประชาสัมพันธ์ทั้งหมด
                    </a>
                <% Else %>
                    <a href="NewsAll.aspx" target="_blank" class="home-action-btn home-action-btn-primary">
                        <i class="fa fa-newspaper-o"></i> ข่าวประชาสัมพันธ์ทั้งหมด
                    </a>
                <% End If %>
            </div>
        </div>

        <!-- ==================== ADMIN KPI STATS (STUDENT COUNT BY YEAR) ==================== -->
        <% If Request.Cookies("ROLE_ADM") IsNot Nothing AndAlso Request.Cookies("ROLE_ADM").Value = True Then %>
        <section class="home-stats-section">
            <div class="home-section-head">
                <h2 class="home-section-title">
                    <i class="fa fa-graduation-cap"></i>
                    <span>จำนวนนิสิตในระบบแยกตามชั้นปี</span>
                </h2>
                <span class="home-total-pill" id="homeTotalStudentsPill" style="display: none;">
                    <i class="fa fa-users"></i>
                    รวมทั้งหมด <strong id="homeTotalStudentsVal">0</strong> คน
                </span>
            </div>

            <div class="home-kpi-grid">
                <div class="home-kpi-card home-kpi-y1">
                    <div class="home-kpi-body">
                        <div class="home-kpi-label">นิสิตชั้นปีที่ 1</div>
                        <div class="home-kpi-value-row">
                            <span class="home-kpi-value"><asp:Label ID="lblMember1" runat="server" Text="0"></asp:Label></span>
                            <span class="home-kpi-unit">คน</span>
                        </div>
                    </div>
                    <div class="home-kpi-icon">
                        <i class="fa fa-user-o"></i>
                    </div>
                </div>

                <div class="home-kpi-card home-kpi-y2">
                    <div class="home-kpi-body">
                        <div class="home-kpi-label">นิสิตชั้นปีที่ 2</div>
                        <div class="home-kpi-value-row">
                            <span class="home-kpi-value"><asp:Label ID="lblMember2" runat="server" Text="0"></asp:Label></span>
                            <span class="home-kpi-unit">คน</span>
                        </div>
                    </div>
                    <div class="home-kpi-icon">
                        <i class="fa fa-users"></i>
                    </div>
                </div>

                <div class="home-kpi-card home-kpi-y3">
                    <div class="home-kpi-body">
                        <div class="home-kpi-label">นิสิตชั้นปีที่ 3</div>
                        <div class="home-kpi-value-row">
                            <span class="home-kpi-value"><asp:Label ID="lblMember3" runat="server" Text="0"></asp:Label></span>
                            <span class="home-kpi-unit">คน</span>
                        </div>
                    </div>
                    <div class="home-kpi-icon">
                        <i class="fa fa-flask"></i>
                    </div>
                </div>

                <div class="home-kpi-card home-kpi-y4">
                    <div class="home-kpi-body">
                        <div class="home-kpi-label">นิสิตชั้นปีที่ 4</div>
                        <div class="home-kpi-value-row">
                            <span class="home-kpi-value"><asp:Label ID="lblMember4" runat="server" Text="0"></asp:Label></span>
                            <span class="home-kpi-unit">คน</span>
                        </div>
                    </div>
                    <div class="home-kpi-icon">
                        <i class="fa fa-star-o"></i>
                    </div>
                </div>

                <div class="home-kpi-card home-kpi-y5">
                    <div class="home-kpi-body">
                        <div class="home-kpi-label">นิสิตชั้นปีที่ 5</div>
                        <div class="home-kpi-value-row">
                            <span class="home-kpi-value"><asp:Label ID="lblMember5" runat="server" Text="0"></asp:Label></span>
                            <span class="home-kpi-unit">คน</span>
                        </div>
                    </div>
                    <div class="home-kpi-icon">
                        <i class="fa fa-stethoscope"></i>
                    </div>
                </div>

                <div class="home-kpi-card home-kpi-y6">
                    <div class="home-kpi-body">
                        <div class="home-kpi-label">นิสิตชั้นปีที่ 6</div>
                        <div class="home-kpi-value-row">
                            <span class="home-kpi-value"><asp:Label ID="lblMember6" runat="server" Text="0"></asp:Label></span>
                            <span class="home-kpi-unit">คน</span>
                        </div>
                    </div>
                    <div class="home-kpi-icon">
                        <i class="fa fa-hospital-o"></i>
                    </div>
                </div>

                <div class="home-kpi-card home-kpi-y7">
                    <div class="home-kpi-body">
                        <div class="home-kpi-label">นิสิตชั้นปีที่ 7</div>
                        <div class="home-kpi-value-row">
                            <span class="home-kpi-value"><asp:Label ID="lblMember7" runat="server" Text="0"></asp:Label></span>
                            <span class="home-kpi-unit">คน</span>
                        </div>
                    </div>
                    <div class="home-kpi-icon">
                        <i class="fa fa-id-card-o"></i>
                    </div>
                </div>

                <div class="home-kpi-card home-kpi-grad">
                    <div class="home-kpi-body">
                        <div class="home-kpi-label">จบการศึกษา</div>
                        <div class="home-kpi-value-row">
                            <span class="home-kpi-value"><asp:Label ID="lblMember8" runat="server" Text="0"></asp:Label></span>
                            <span class="home-kpi-unit">คน</span>
                        </div>
                    </div>
                    <div class="home-kpi-icon">
                        <i class="fa fa-graduation-cap"></i>
                    </div>
                </div>
            </div>
        </section>
        <% End If %>

        <!-- ==================== MAIN 2-COLUMN DASHBOARD ==================== -->
        <div class="home-main-grid">

            <!-- LEFT COLUMN: Announcements + User Manuals -->
            <div class="home-col-stack">

                <!-- Announcement News Card -->
                <div class="home-card home-card-pink">
                    <div class="home-card-header">
                        <div class="home-card-header-left">
                            <span class="home-card-icon home-card-icon-pink">
                                <i class="fa fa-bullhorn"></i>
                            </span>
                            <div>
                                <h3 class="home-card-title">ข่าวประชาสัมพันธ์ (Announcement News)</h3>
                                <div class="home-card-sub">ประกาศสำคัญ กำหนดการ และเอกสารล่าสุดจากสำนักงานฝึกปฏิบัติงานวิชาชีพ</div>
                            </div>
                        </div>
                        <asp:HyperLink ID="HyperLink2" runat="server" CssClass="home-link-pill" NavigateUrl="NewsAll.aspx" Target="_blank">
                            ดูทั้งหมด <i class="fa fa-angle-right"></i>
                        </asp:HyperLink>
                    </div>

                    <div class="home-card-body home-card-body-flush" id="chat-box">
                        <asp:GridView ID="grdData"
                            runat="server"
                            CssClass="home-news-gridview"
                            CellPadding="0"
                            GridLines="None"
                            AutoGenerateColumns="False"
                            Width="100%"
                            DataKeyNames="NewsID"
                            ShowHeader="False">
                            <Columns>
                                <asp:TemplateField>
                                    <ItemTemplate>
                                        <div class="home-news-item">
                                            <div class="home-news-thumb">
                                                <asp:Image ID="imgNews" runat="server" CssClass="home-news-img" />
                                            </div>
                                            <div class="home-news-content">
                                                <asp:HyperLink ID="hlnkNews" runat="server" CssClass="home-news-link" Target="_blank">[hlnkNews]</asp:HyperLink>
                                                <div class="home-news-meta">
                                                    <span class="home-news-type"></span>
                                                    <span class="home-news-date">
                                                        <i class="fa fa-calendar-o"></i>
                                                        <asp:Label ID="Label1" runat="server" Text='<%# DisplayDateTH(DataBinder.Eval(Container.DataItem, "NewsDate")) %>'></asp:Label>
                                                    </span>
                                                </div>
                                                <asp:Label ID="lblShortNews" runat="server" CssClass="home-news-excerpt" Text=""></asp:Label>
                                            </div>
                                            <span class="home-news-chevron" aria-hidden="true">
                                                <i class="fa fa-angle-right"></i>
                                            </span>
                                        </div>
                                    </ItemTemplate>
                                </asp:TemplateField>
                            </Columns>
                        </asp:GridView>
                    </div>
                </div>

              

            </div>

            <!-- RIGHT COLUMN: Calendar + Online Users -->
            <div class="home-col-stack">

                <!-- Schedule Calendar Card -->
                <div class="home-card home-card-green">
                    <div class="home-card-header">
                        <div class="home-card-header-left">
                            <span class="home-card-icon home-card-icon-green">
                                <i class="fa fa-calendar"></i>
                            </span>
                            <div>
                                <h3 class="home-card-title">ปฏิทินกิจกรรม (Calendar)</h3>
                                <div class="home-card-sub">ตารางกำหนดการและกิจกรรมฝึกปฏิบัติงานวิชาชีพ</div>
                            </div>
                        </div>
                    </div>
                    <div class="home-calendar-wrap">
                        <!-- FullCalendar initialized by Site.Master -->
                        <div id="calendar"></div>
                    </div>
                </div>

  <!-- User Manual & Templates Card -->
                <div class="home-card home-card-green">
                    <div class="home-card-header">
                        <div class="home-card-header-left">
                            <span class="home-card-icon home-card-icon-green">
                                <i class="fa fa-book"></i>
                            </span>
                            <div>
                                <h3 class="home-card-title">คู่มือการใช้งานและเอกสารดาวน์โหลด (User Manual)</h3>
                                <div class="home-card-sub">เอกสารแนะนำการใช้งานระบบและไฟล์ต้นแบบสำหรับผู้ใช้งาน</div>
                            </div>
                        </div>
                    </div>

                    <div class="home-card-body">

                        <!-- General User Manuals (All Roles) -->
                        <div class="home-manual-group">
                            <div class="home-manual-group-head">
                                <div class="home-manual-group-title">
                                    <i class="fa fa-file-pdf-o"></i> คู่มือผู้ใช้งานทั่วไป (User Manual)
                                </div>
                            </div>
                            <div class="home-manual-grid home-manual-grid-3">
                                <a href="Documents/Manual_Student.pdf" target="_blank" class="home-manual-item">
                                    <span class="home-file-badge home-file-pdf"><i class="fa fa-file-pdf-o"></i></span>
                                    <span class="home-manual-item-text">Student Manual</span>
                                    <i class="fa fa-external-link home-manual-item-arrow"></i>
                                </a>
                                <a href="Documents/Manual_Location.pdf" target="_blank" class="home-manual-item">
                                    <span class="home-file-badge home-file-pdf"><i class="fa fa-file-pdf-o"></i></span>
                                    <span class="home-manual-item-text">Organization Manual</span>
                                    <i class="fa fa-external-link home-manual-item-arrow"></i>
                                </a>
                                <a href="Documents/Manual_Advisor.pdf" target="_blank" class="home-manual-item">
                                    <span class="home-file-badge home-file-pdf"><i class="fa fa-file-pdf-o"></i></span>
                                    <span class="home-manual-item-text">Course Cooperation Manual</span>
                                    <i class="fa fa-external-link home-manual-item-arrow"></i>
                                </a>
                            </div>
                        </div>

                        <!-- Admin Manuals & Templates (Admin Only) -->
                        <% If Request.Cookies("ROLE_ADM") IsNot Nothing AndAlso Request.Cookies("ROLE_ADM").Value = True Then %>
                        <div class="home-manual-divider"></div>

                        <div class="home-manual-group">
                            <div class="home-manual-group-head">
                                <div class="home-manual-group-title">
                                    <i class="fa fa-shield"></i> คู่มือและไฟล์ต้นแบบสำหรับผู้ดูแลระบบ (Admin)
                                </div>
                                <div class="home-manual-search">
                                    <i class="fa fa-search"></i>
                                    <input type="text" id="homeManualFilter" placeholder="ค้นหาคู่มือหรือไฟล์..." autocomplete="off" />
                                </div>
                            </div>

                            <!-- Featured All-in-one ZIP -->
                            <a href="Documents/AdminManual.zip" target="_blank" class="home-manual-featured">
                                <div class="home-manual-featured-left">
                                    <span class="home-file-badge home-file-zip">
                                        <i class="fa fa-file-archive-o"></i>
                                    </span>
                                    <div>
                                        <div class="home-manual-featured-title">ดาวน์โหลดคู่มือผู้ดูแลระบบทุกโมดูลรวมในไฟล์เดียว</div>
                                        <div class="home-manual-featured-sub">AdminManual.zip — รวมเอกสารคู่มือ PDF ครบทุกหัวข้อ</div>
                                    </div>
                                </div>
                                <span class="home-manual-dl-tag">
                                    <i class="fa fa-download"></i> ดาวน์โหลด ZIP
                                </span>
                            </a>

                            <!-- Admin PDFs & Templates Grid -->
                            <div class="home-manual-grid" id="homeAdminManualList">
                                <a href="Documents/Admin_Starter.pdf" target="_blank" class="home-manual-item" data-manual-item="1">
                                    <span class="home-file-badge home-file-pdf"><i class="fa fa-file-pdf-o"></i></span>
                                    <span class="home-manual-item-text">เริ่มต้นใช้งาน</span>
                                    <i class="fa fa-angle-right home-manual-item-arrow"></i>
                                </a>
                                <a href="Documents/Admin_Student.pdf" target="_blank" class="home-manual-item" data-manual-item="1">
                                    <span class="home-file-badge home-file-pdf"><i class="fa fa-file-pdf-o"></i></span>
                                    <span class="home-manual-item-text">การจัดการข้อมูลนิสิต</span>
                                    <i class="fa fa-angle-right home-manual-item-arrow"></i>
                                </a>
                                <a href="Documents/Admin_Teacher.pdf" target="_blank" class="home-manual-item" data-manual-item="1">
                                    <span class="home-file-badge home-file-pdf"><i class="fa fa-file-pdf-o"></i></span>
                                    <span class="home-manual-item-text">การจัดการข้อมูลอาจารย์</span>
                                    <i class="fa fa-angle-right home-manual-item-arrow"></i>
                                </a>
                                <a href="Documents/Admin_Subject.pdf" target="_blank" class="home-manual-item" data-manual-item="1">
                                    <span class="home-file-badge home-file-pdf"><i class="fa fa-file-pdf-o"></i></span>
                                    <span class="home-manual-item-text">การจัดการข้อมูลรายวิชา</span>
                                    <i class="fa fa-angle-right home-manual-item-arrow"></i>
                                </a>
                                <a href="Documents/Admin_Location.pdf" target="_blank" class="home-manual-item" data-manual-item="1">
                                    <span class="home-file-badge home-file-pdf"><i class="fa fa-file-pdf-o"></i></span>
                                    <span class="home-manual-item-text">การจัดการข้อมูลแหล่งฝึก</span>
                                    <i class="fa fa-angle-right home-manual-item-arrow"></i>
                                </a>
                                <a href="Documents/Admin_Phase.pdf" target="_blank" class="home-manual-item" data-manual-item="1">
                                    <span class="home-file-badge home-file-pdf"><i class="fa fa-file-pdf-o"></i></span>
                                    <span class="home-manual-item-text">การจัดการข้อมูลผลัดฝึก</span>
                                    <i class="fa fa-angle-right home-manual-item-arrow"></i>
                                </a>
                                <a href="Documents/Admin_SetupDataYearly.pdf" target="_blank" class="home-manual-item" data-manual-item="1">
                                    <span class="home-file-badge home-file-pdf"><i class="fa fa-file-pdf-o"></i></span>
                                    <span class="home-manual-item-text">การกำหนดข้อมูลประจำปี</span>
                                    <i class="fa fa-angle-right home-manual-item-arrow"></i>
                                </a>
                                <a href="Documents/Admin_Selection.pdf" target="_blank" class="home-manual-item" data-manual-item="1">
                                    <span class="home-file-badge home-file-pdf"><i class="fa fa-file-pdf-o"></i></span>
                                    <span class="home-manual-item-text">การจัดการข้อมูลการเลือกแหล่งฝึก</span>
                                    <i class="fa fa-angle-right home-manual-item-arrow"></i>
                                </a>
                                <a href="Documents/Admin_Random.pdf" target="_blank" class="home-manual-item" data-manual-item="1">
                                    <span class="home-file-badge home-file-pdf"><i class="fa fa-file-pdf-o"></i></span>
                                    <span class="home-manual-item-text">การคัดเลือก</span>
                                    <i class="fa fa-angle-right home-manual-item-arrow"></i>
                                </a>
                                <a href="Documents/Admin_Supervisor.pdf" target="_blank" class="home-manual-item" data-manual-item="1">
                                    <span class="home-file-badge home-file-pdf"><i class="fa fa-file-pdf-o"></i></span>
                                    <span class="home-manual-item-text">การนิเทศ</span>
                                    <i class="fa fa-angle-right home-manual-item-arrow"></i>
                                </a>
                                <a href="Documents/Admin_Assessment.pdf" target="_blank" class="home-manual-item" data-manual-item="1">
                                    <span class="home-file-badge home-file-pdf"><i class="fa fa-file-pdf-o"></i></span>
                                    <span class="home-manual-item-text">การจัดการแบบประเมินและผลการประเมิน</span>
                                    <i class="fa fa-angle-right home-manual-item-arrow"></i>
                                </a>
                                <a href="Documents/Admin_Report.pdf" target="_blank" class="home-manual-item" data-manual-item="1">
                                    <span class="home-file-badge home-file-pdf"><i class="fa fa-file-pdf-o"></i></span>
                                    <span class="home-manual-item-text">การออกรายงาน</span>
                                    <i class="fa fa-angle-right home-manual-item-arrow"></i>
                                </a>
                                <a href="Documents/Admin_Setting.pdf" target="_blank" class="home-manual-item" data-manual-item="1">
                                    <span class="home-file-badge home-file-pdf"><i class="fa fa-file-pdf-o"></i></span>
                                    <span class="home-manual-item-text">การตั้งค่าข้อมูลพื้นฐาน</span>
                                    <i class="fa fa-angle-right home-manual-item-arrow"></i>
                                </a>
                                <a href="Documents/Admin_User.pdf" target="_blank" class="home-manual-item" data-manual-item="1">
                                    <span class="home-file-badge home-file-pdf"><i class="fa fa-file-pdf-o"></i></span>
                                    <span class="home-manual-item-text">จัดการผู้ใช้งาน</span>
                                    <i class="fa fa-angle-right home-manual-item-arrow"></i>
                                </a>
                                <a href="Documents/Admin_News.pdf" target="_blank" class="home-manual-item" data-manual-item="1">
                                    <span class="home-file-badge home-file-pdf"><i class="fa fa-file-pdf-o"></i></span>
                                    <span class="home-manual-item-text">การประกาศข่าว</span>
                                    <i class="fa fa-angle-right home-manual-item-arrow"></i>
                                </a>
                                <a href="Documents/MailMergeManual.pdf" target="_blank" class="home-manual-item" data-manual-item="1">
                                    <span class="home-file-badge home-file-pdf"><i class="fa fa-file-pdf-o"></i></span>
                                    <span class="home-manual-item-text">คู่มือการส่งออกและพิมพ์จดหมาย</span>
                                    <i class="fa fa-angle-right home-manual-item-arrow"></i>
                                </a>
                                <a href="Documents/Document.zip" target="_blank" class="home-manual-item" data-manual-item="1">
                                    <span class="home-file-badge home-file-zip"><i class="fa fa-file-archive-o"></i></span>
                                    <span class="home-manual-item-text">ดาวน์โหลดไฟล์จดหมาย (ZIP)</span>
                                    <i class="fa fa-angle-right home-manual-item-arrow"></i>
                                </a>
                                <a href="Documents/Students.xls" target="_blank" class="home-manual-item" data-manual-item="1">
                                    <span class="home-file-badge home-file-xls"><i class="fa fa-file-excel-o"></i></span>
                                    <span class="home-manual-item-text">ไฟล์ Template นิสิต (Excel)</span>
                                    <i class="fa fa-angle-right home-manual-item-arrow"></i>
                                </a>
                                <a href="Documents/Teacher.xls" target="_blank" class="home-manual-item" data-manual-item="1">
                                    <span class="home-file-badge home-file-xls"><i class="fa fa-file-excel-o"></i></span>
                                    <span class="home-manual-item-text">ไฟล์ Template อาจารย์ (Excel)</span>
                                    <i class="fa fa-angle-right home-manual-item-arrow"></i>
                                </a>
                            </div>
                            <div class="home-manual-empty" id="homeManualEmpty">ไม่พบเอกสารที่ตรงกับคำค้นหา</div>
                        </div>
                        <% End If %>
                    </div>
                </div>

                <!-- Online Users Card -->
                <div class="home-card home-card-blue">
                    <div class="home-card-header">
                        <div class="home-card-header-left">
                            <span class="home-card-icon home-card-icon-blue">
                                <i class="fa fa-users"></i>
                            </span>
                            <div>
                                <h3 class="home-card-title">ผู้ใช้งานออนไลน์ (User Online)</h3>
                                <div class="home-card-sub">สมาชิกที่กำลังใช้งานระบบในขณะนี้</div>
                            </div>
                        </div>
                        <span class="home-online-count" id="homeOnlineCountBadge" style="display: none;">
                            <span class="home-live-dot"></span>
                            <span id="homeOnlineCountText">0 ออนไลน์</span>
                        </span>
                    </div>

                    <div class="home-card-body">
                        <div class="home-online-avatars">
                            <asp:DataList ID="dtlMember"
                                runat="server"
                                RepeatDirection="Horizontal"
                                RepeatLayout="Flow">
                                <ItemTemplate>
                                    <span class="home-online-avatar-item">
                                        <asp:Image ID="imgUser"
                                            runat="server"
                                            CssClass="home-online-avatar-img"
                                            Height="44px"
                                            Width="44px"
                                            ToolTip='<%# DataBinder.Eval(Container.DataItem, "Name") %>'
                                            ImageUrl='<%# "~/" + DataBinder.Eval(Container.DataItem, "PicturePath") %>' />
                                        <span class="home-online-avatar-dot"></span>
                                    </span>
                                </ItemTemplate>
                            </asp:DataList>
                        </div>

                        <div class="home-online-tags">
                            <asp:Label ID="lblOnline" runat="server"></asp:Label>
                        </div>
                    </div>
                </div>

            </div>
        </div>
    </div>

    <div class="control-sidebar-bg"></div>

    <script type="text/javascript">
        (function () {
            // 1. Format current Thai Buddhist date in Hero Badge
            try {
                var todayEl = document.getElementById('homeTodayText');
                if (todayEl) {
                    var now = new Date();
                    var thMonths = [
                        'ม.ค.', 'ก.พ.', 'มี.ค.', 'เม.ย.', 'พ.ค.', 'มิ.ย.',
                        'ก.ค.', 'ส.ค.', 'ก.ย.', 'ต.ค.', 'พ.ย.', 'ธ.ค.'
                    ];
                    todayEl.textContent = now.getDate() + ' ' + thMonths[now.getMonth()] + ' ' + (now.getFullYear() + 543);
                }
            } catch (e) { }

            // 2. Sum total student KPI count (Admin section)
            try {
                var totalPill = document.getElementById('homeTotalStudentsPill');
                var totalVal = document.getElementById('homeTotalStudentsVal');
                if (totalPill && totalVal) {
                    var kpiNums = document.querySelectorAll('.home-kpi-value');
                    var sum = 0;
                    for (var i = 0; i < kpiNums.length; i++) {
                        var raw = (kpiNums[i].textContent || '').replace(/,/g, '').trim();
                        var num = parseInt(raw, 10);
                        if (!isNaN(num)) sum += num;
                    }
                    totalVal.textContent = sum.toLocaleString('en-US');
                    totalPill.style.display = 'inline-flex';
                }
            } catch (e) { }

            // 3. Live filter for Admin Manuals
            try {
                var filterInput = document.getElementById('homeManualFilter');
                var listContainer = document.getElementById('homeAdminManualList');
                var emptyNotice = document.getElementById('homeManualEmpty');
                if (filterInput && listContainer) {
                    filterInput.addEventListener('input', function () {
                        var q = (filterInput.value || '').toLowerCase().trim();
                        var items = listContainer.querySelectorAll('[data-manual-item="1"]');
                        var visibleCount = 0;
                        for (var j = 0; j < items.length; j++) {
                            var txt = (items[j].textContent || '').toLowerCase();
                            var match = !q || txt.indexOf(q) !== -1;
                            items[j].style.display = match ? '' : 'none';
                            if (match) visibleCount++;
                        }
                        if (emptyNotice) {
                            emptyNotice.style.display = visibleCount === 0 ? 'block' : 'none';
                        }
                    });
                }
            } catch (e) { }

            // 4. Online user count badge & hide empty avatar strip
            try {
                var onlineTags = document.querySelectorAll('.home-online-tags .label');
                var onlineBadge = document.getElementById('homeOnlineCountBadge');
                var onlineText = document.getElementById('homeOnlineCountText');
                var avatarWrap = document.querySelector('.home-online-avatars');
                if (avatarWrap && avatarWrap.querySelectorAll('img').length === 0) {
                    avatarWrap.style.display = 'none';
                }
                if (onlineBadge && onlineText && onlineTags.length > 0) {
                    onlineText.textContent = onlineTags.length + ' ออนไลน์';
                    onlineBadge.style.display = 'inline-flex';
                }
            } catch (e) { }

            // 5. Enhance News rows with file-type badges & full-row click
            try {
                var newsItems = document.querySelectorAll('.home-news-item');
                for (var n = 0; n < newsItems.length; n++) {
                    (function (row) {
                        var img = row.querySelector('.home-news-img');
                        var badge = row.querySelector('.home-news-type');
                        var link = row.querySelector('.home-news-link');
                        var src = (img && img.getAttribute('src') ? img.getAttribute('src') : '').toLowerCase();
                        if (badge) {
                            if (src.indexOf('pdf') !== -1) {
                                badge.textContent = 'เอกสาร PDF';
                                badge.className = 'home-news-type home-news-type-pdf';
                            } else if (src.indexOf('www') !== -1) {
                                badge.textContent = 'ลิงก์ภายนอก';
                                badge.className = 'home-news-type home-news-type-url';
                            } else if (src.indexOf('word') !== -1) {
                                badge.textContent = 'เอกสาร Word';
                                badge.className = 'home-news-type home-news-type-doc';
                            } else if (src.indexOf('xls') !== -1) {
                                badge.textContent = 'ไฟล์ Excel';
                                badge.className = 'home-news-type home-news-type-xls';
                            } else if (src.indexOf('ppt') !== -1) {
                                badge.textContent = 'สไลด์นำเสนอ';
                                badge.className = 'home-news-type home-news-type-ppt';
                            } else {
                                badge.textContent = 'ข่าวประกาศ';
                                badge.className = 'home-news-type home-news-type-news';
                            }
                        }
                        if (link && link.href) {
                            row.addEventListener('click', function (e) {
                                if (e.target && e.target.closest('a')) return;
                                window.open(link.href, link.target || '_blank');
                            });
                        }
                    })(newsItems[n]);
                }
            } catch (e) { }
        })();
    </script>
</asp:Content>
