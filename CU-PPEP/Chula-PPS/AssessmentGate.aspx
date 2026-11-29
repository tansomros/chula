<%@ Page Title="สิทธิในการทำแบบประเมิน (Assessment Access)" Language="vb" AutoEventWireup="false" MasterPageFile="~/Site.Master" CodeBehind="AssessmentGate.aspx.vb" Inherits=".AssessmentGate" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" runat="server">
    <link rel="stylesheet" type="text/css" href="css/student-achievement.css?v=15" />
    <link rel="stylesheet" type="text/css" href="css/ppep-preceptor.css?v=3" />
    <style type="text/css">
        .gate-list table { width: 100%; border-collapse: separate; border-spacing: 12px; }
        .gate-list td { width: 25%; vertical-align: top; }
        .gate-tile-btn {
            width: 100%;
            min-height: 72px;
            padding: 14px 18px !important;
            border-radius: 14px !important;
            background: linear-gradient(135deg, #ffffff 0%, #f3fbf7 100%) !important;
            border: 1px solid #bbe8d3 !important;
            color: #006b3a !important;
            font-size: 14px !important;
            font-weight: 600 !important;
            white-space: normal !important;
            line-height: 1.45 !important;
            text-align: center !important;
            box-shadow: 0 3px 10px rgba(0, 135, 73, 0.08);
            transition: all 0.16s ease;
            cursor: pointer;
        }
        .gate-tile-btn:hover {
            background: linear-gradient(135deg, #008749 0%, #006b3a 100%) !important;
            border-color: #008749 !important;
            color: #ffffff !important;
            transform: translateY(-2px);
            box-shadow: 0 8px 20px rgba(0, 135, 73, 0.25);
        }
        .gate-tile-btn-blue {
            background: linear-gradient(135deg, #ffffff 0%, #eff6ff 100%) !important;
            border-color: #bfdbfe !important;
            color: #1d4ed8 !important;
            box-shadow: 0 3px 10px rgba(37, 99, 235, 0.08);
        }
        .gate-tile-btn-blue:hover {
            background: linear-gradient(135deg, #2563eb 0%, #1d4ed8 100%) !important;
            border-color: #2563eb !important;
            color: #ffffff !important;
            box-shadow: 0 8px 20px rgba(37, 99, 235, 0.25);
        }
        @media (max-width: 991px) {
            .gate-list td { display: block; width: 100%; padding-bottom: 10px; }
        }
    </style>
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
                        สิทธิในการทำแบบประเมิน (Assessment Portal)
                    </h1>
                    <p class="ach-hero-subtitle">
                        เลือกรายวิชาหรือแหล่งฝึกที่ท่านรับผิดชอบ เพื่อเข้าสู่หน้าประเมินผลการฝึกปฏิบัติงานของนิสิต
                    </p>
                </div>
            </div>
            <div class="ach-hero-actions">
                <div class="prc-year-pill">
                    <i class="fa fa-calendar"></i>
                    <span class="prc-year-pill-label">ปีการศึกษา / Year</span>
                    <span class="prc-year-pill-val">
                        <asp:Label ID="lblYear" runat="server"></asp:Label>
                    </span>
                </div>
            </div>
        </div>

        <!-- ==================== ADVISOR COURSES PANEL ==================== -->
        <asp:Panel ID="pnAdv" runat="server">
            <div class="ach-card">
                <div class="ach-card-header">
                    <h3 class="ach-card-title">
                        <i class="fa fa-user-circle-o"></i>
                        แบบประเมินสำหรับอาจารย์ประจำรายวิชา <span class="prc-label-en">(Course Coordinator / Advisor)</span>
                    </h3>
                </div>
                <div class="ach-card-body gate-list">
                    <asp:DataList ID="dlAdvisor" runat="server" RepeatColumns="4" RepeatDirection="Horizontal">
                        <ItemTemplate>
                            <asp:Button ID="cmdSubj" runat="server" CssClass="gate-tile-btn gate-tile-btn-blue"
                                Text='<%# DataBinder.Eval(Container.DataItem, "SubjectTXT") %>'
                                CommandArgument='<%# DataBinder.Eval(Container.DataItem, "CourseID") %>' />
                        </ItemTemplate>
                    </asp:DataList>
                </div>
            </div>
        </asp:Panel>

        <!-- ==================== PRECEPTOR LOCATIONS PANEL ==================== -->
        <asp:Panel ID="pnPct" runat="server">
            <div class="ach-card">
                <div class="ach-card-header">
                    <h3 class="ach-card-title">
                        <i class="fa fa-user-md"></i>
                        แบบประเมินสำหรับอาจารย์แหล่งฝึก <span class="prc-label-en">(Preceptor / Training Site)</span>
                    </h3>
                </div>
                <div class="ach-card-body gate-list">
                    <asp:DataList ID="dlLocation" runat="server" RepeatColumns="4" RepeatDirection="Horizontal">
                        <ItemTemplate>
                            <asp:Button ID="cmdLoc" runat="server" CssClass="gate-tile-btn"
                                Text='<%# DataBinder.Eval(Container.DataItem, "LocationName") %>'
                                CommandArgument='<%# DataBinder.Eval(Container.DataItem, "LocationID") %>' />
                        </ItemTemplate>
                    </asp:DataList>
                </div>
            </div>
        </asp:Panel>

    </div>
</asp:Content>
