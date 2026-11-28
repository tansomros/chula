<%@ Page Title="เลือกแบบประเมิน (Select an Assessment)" Language="vb" AutoEventWireup="false" MasterPageFile="~/Site.Master" CodeBehind="AssesseeEvaluationGroup.aspx.vb" Inherits=".AssesseeEvaluationGroup" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" runat="server">
    <link rel="stylesheet" type="text/css" href="css/student-achievement.css?v=15" />
    <link rel="stylesheet" type="text/css" href="css/ppep-preceptor.css?v=2" />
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
                        Select an Assessment
                    </h1>
                    <p class="ach-hero-subtitle">
                        เลือกแบบประเมินนิสิตฝึกปฏิบัติงาน &middot; บันทึกคะแนน ตรวจสอบคะแนนรวม และยืนยันส่งผลการประเมิน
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

        <!-- ==================== STUDENT PROFILE CARD ==================== -->
        <div class="ach-card">
            <div class="ach-card-header">
                <h3 class="ach-card-title">
                    <i class="fa fa-user-circle"></i>
                    ข้อมูลนิสิต <span class="prc-label-en">(Student Information)</span>
                </h3>
                <span class="prc-role-tag">
                    <i class="fa fa-id-badge"></i>
                    <asp:Label ID="lblAssessorRole" runat="server"></asp:Label>
                </span>
            </div>
            <div class="ach-card-body">
                <asp:HiddenField ID="hdAssessmentID" runat="server" />
                <asp:HiddenField ID="hdTimePhaseID" runat="server" />
                <asp:HiddenField ID="hdPhaseID" runat="server" />

                <div class="prc-profile-layout">
                    <div class="prc-avatar-frame">
                        <asp:Image ID="picStudent" runat="server" ImageUrl="images/unpic.jpg" />
                    </div>

                    <div style="flex: 1; min-width: 0;">
                        <div class="prc-info-grid">
                            <div class="prc-info-item">
                                <span class="prc-info-label">รหัสนิสิต (Student ID)</span>
                                <span class="prc-info-value">
                                    <span class="prc-code-text"><asp:Label ID="lblCode" runat="server"></asp:Label></span>
                                </span>
                            </div>
                            <div class="prc-info-item prc-info-item-wide">
                                <span class="prc-info-label">ชื่อ-นามสกุล (Name)</span>
                                <span class="prc-info-value prc-info-value-highlight">
                                    <asp:Label ID="lblStudentName" runat="server"></asp:Label>
                                    <span class="prc-nickname-tag"><asp:Label ID="lblNickName" runat="server"></asp:Label></span>
                                </span>
                            </div>
                            <div class="prc-info-item">
                                <span class="prc-info-label">สาขาวิชา (Major)</span>
                                <span class="prc-info-value"><asp:Label ID="lblMajorName" runat="server"></asp:Label></span>
                            </div>
                            <div class="prc-info-item">
                                <span class="prc-info-label">รายวิชา (Course)</span>
                                <span class="prc-info-value">
                                    <asp:Label ID="lblSubjectCode" runat="server"></asp:Label>
                                    <asp:Label ID="lblSubjectName" runat="server"></asp:Label>
                                </span>
                            </div>
                            <div class="prc-info-item">
                                <span class="prc-info-label">ผลัดฝึก (Batch)</span>
                                <span class="prc-info-value">
                                    <span class="prc-batch-pill"><asp:Label ID="lblPhaseNo" runat="server"></asp:Label></span>
                                </span>
                            </div>
                            <div class="prc-info-item prc-info-item-full">
                                <span class="prc-info-label">แหล่งฝึก (Internship Site)</span>
                                <span class="prc-info-value">
                                    <asp:Label ID="lblLocationName" runat="server"></asp:Label>
                                    <span class="prc-label-en">(<asp:Label ID="lblLocationID" runat="server"></asp:Label>)</span>
                                </span>
                            </div>
                        </div>

                        <div class="prc-evaluator-bar">
                            <label class="prc-label" for="<%= txtAssessorName.ClientID %>">
                                ชื่อผู้ประเมิน <span class="prc-label-en">(Evaluator)</span>
                            </label>
                            <div class="prc-evaluator-input">
                                <asp:TextBox ID="txtAssessorName" runat="server" CssClass="form-control" placeholder="ระบุชื่อ-นามสกุลผู้ประเมิน / Evaluator Name"></asp:TextBox>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <!-- ==================== ASSESSMENT GROUP LIST CARD ==================== -->
        <div class="ach-card">
            <div class="ach-card-header">
                <h3 class="ach-card-title">
                    <span class="prc-step-badge">1</span>
                    เลือกแบบประเมิน <span class="prc-label-en">(Select an Assessment Form)</span>
                </h3>
            </div>
            <div class="ach-card-body">
                <div class="prc-grid-wrap">
                    <asp:GridView ID="grdData" runat="server" CellPadding="0" CssClass="table prc-grid"
                        GridLines="None" AutoGenerateColumns="False" Width="100%">
                        <RowStyle CssClass="prc-grid-row" HorizontalAlign="Center" />
                        <AlternatingRowStyle CssClass="prc-grid-alt" HorizontalAlign="Center" />
                        <HeaderStyle CssClass="prc-grid-header" Font-Bold="False" HorizontalAlign="Center" VerticalAlign="Middle" />
                        <Columns>
                            <asp:BoundField HeaderText="No." DataField="nRow">
                                <HeaderStyle HorizontalAlign="Center" Width="54px" />
                                <ItemStyle HorizontalAlign="Center" VerticalAlign="Middle" Width="54px" />
                            </asp:BoundField>
                            <asp:BoundField DataField="Name" HeaderText="แบบประเมิน (Evaluation Form)">
                                <HeaderStyle HorizontalAlign="Left" />
                                <ItemStyle HorizontalAlign="Left" CssClass="prc-col-name" />
                            </asp:BoundField>
                            <asp:BoundField DataField="FullScore" HeaderText="คะแนนเต็ม (Full Score)">
                                <HeaderStyle HorizontalAlign="Center" Width="150px" />
                                <ItemStyle HorizontalAlign="Center" Width="150px" />
                            </asp:BoundField>
                            <asp:BoundField HeaderText="คะแนนที่ได้ (Score)" DataField="Score">
                                <HeaderStyle HorizontalAlign="Center" Width="150px" />
                                <ItemStyle HorizontalAlign="Center" Width="150px" CssClass="prc-col-score" />
                            </asp:BoundField>
                            <asp:TemplateField HeaderText="ประเมิน (Edit)">
                                <ItemTemplate>
                                    <asp:ImageButton ID="imgEdit" runat="server" ImageUrl="images/icon-edit.png"
                                        ToolTip="กรอกคะแนน / Evaluate"
                                        CommandArgument='<%# DataBinder.Eval(Container.DataItem, "EvaluationGroupUID") %>' />
                                </ItemTemplate>
                                <HeaderStyle HorizontalAlign="Center" Width="100px" />
                                <ItemStyle HorizontalAlign="Center" VerticalAlign="Middle" Width="100px" CssClass="prc-col-edit" />
                            </asp:TemplateField>
                        </Columns>
                        <FooterStyle BackColor="#f8fafc" Font-Bold="True" ForeColor="#334155" />
                        <PagerStyle CssClass="dc_pagination dc_paginationC dc_paginationC11" HorizontalAlign="Center" />
                        <SelectedRowStyle BackColor="#ebfaf2" Font-Bold="False" ForeColor="#0f172a" />
                        <EditRowStyle BackColor="#eff6ff" />
                    </asp:GridView>
                </div>

                <!-- Score Summary Strip -->
                <div class="prc-score-summary">
                    <div class="prc-score-metric">
                        <span class="prc-score-metric-label">คะแนนเต็มรวม (Full Score)</span>
                        <span class="prc-score-metric-val prc-score-metric-val-muted">
                            <asp:Label ID="lblFullScore" runat="server" Text=""></asp:Label>
                        </span>
                    </div>
                    <div class="prc-score-metric">
                        <span class="prc-score-metric-label">คะแนนที่ได้รวม (Total Score)</span>
                        <span class="prc-score-metric-val">
                            <asp:Label ID="lblScore" runat="server" Text=""></asp:Label>
                        </span>
                    </div>
                </div>

                <div class="prc-note-strip" style="margin-top: 12px;">
                    <i class="fa fa-info-circle"></i>
                    <asp:Label ID="lblNote" runat="server" Text="Note : คะแนนที่แสดง เป็นคะแนนประเมินครั้งที่ 2 เท่านั้น"></asp:Label>
                </div>
            </div>
        </div>

        <!-- ==================== OVERALL GRADE & COMMENTS CARD ==================== -->
        <div class="ach-card">
            <div class="ach-card-header">
                <h3 class="ach-card-title">
                    <span class="prc-step-badge">2</span>
                    เกรดภาพรวมและความคิดเห็น <span class="prc-label-en">(Overall Grade &amp; Comments)</span>
                </h3>
            </div>
            <div class="ach-card-body">
                <div class="prc-question-block">
                    <div class="prc-question-title">
                        ในภาพรวมท่านให้เกรดการฝึกปฏิบัติงานของนิสิตคนนี้อย่างไร?
                        <span class="prc-question-en">Overall, how would you grade this student&#39;s internship performance?</span>
                    </div>
                    <div style="overflow-x: auto; padding-bottom: 4px;">
                        <asp:RadioButtonList ID="optGrade" runat="server" RepeatDirection="Horizontal" CssClass="prc-grade-pills">
                            <asp:ListItem>A</asp:ListItem>
                            <asp:ListItem>B+</asp:ListItem>
                            <asp:ListItem>B</asp:ListItem>
                            <asp:ListItem>C+</asp:ListItem>
                            <asp:ListItem>C</asp:ListItem>
                            <asp:ListItem>D+</asp:ListItem>
                            <asp:ListItem>D</asp:ListItem>
                            <asp:ListItem>F</asp:ListItem>
                        </asp:RadioButtonList>
                    </div>
                </div>

                <div class="prc-question-block">
                    <div class="prc-question-title">
                        ความคิดเห็นและ/หรือข้อเสนอแนะอื่นๆ
                        <span class="prc-question-en">Additional Comments and/or Suggestions</span>
                    </div>
                    <asp:TextBox ID="txtComment" runat="server" TextMode="MultiLine" CssClass="form-control prc-textarea"
                        placeholder="กรอกความคิดเห็นหรือข้อเสนอแนะเพิ่มเติม..."></asp:TextBox>
                </div>
            </div>
        </div>

        <!-- ==================== ACTION FOOTER BAR ==================== -->
        <div class="prc-action-bar">
            <div class="prc-action-group">
                <asp:Button ID="cmdBack" runat="server" Text="หน้ารายชื่อนิสิต" CssClass="ach-btn ach-btn-secondary" />
            </div>
            <div class="prc-action-group">
                <asp:Button ID="cmdSave" runat="server" Text="บันทึกความคิดเห็น" CssClass="ach-btn prc-btn-blue-soft" />
                <asp:Button ID="cmdSend" runat="server" Text="ยืนยันส่งคะแนน" CssClass="ach-btn ach-btn-primary" />
            </div>
        </div>

    </div>
</asp:Content>
