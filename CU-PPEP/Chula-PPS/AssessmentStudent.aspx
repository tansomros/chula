<%@ Page Title="ให้คะแนนประเมิน (Score Evaluation)" Language="vb" AutoEventWireup="false" MasterPageFile="~/Site.Master" CodeBehind="AssessmentStudent.aspx.vb" Inherits=".AssessmentStudent" %>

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
                    <i class="fa fa-pencil-square-o"></i>
                </div>
                <div>
                    <h1 class="ach-hero-title">
                        ให้คะแนนประเมิน
                        <span class="ach-mode-badge">Score Evaluation</span>
                    </h1>
                    <p class="ach-hero-subtitle">
                        กรอกคะแนนประเมินผลการฝึกปฏิบัติงานรายหัวข้อ (Round 1 / Round 2) และบันทึกข้อเสนอแนะ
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

        <!-- ==================== STUDENT PROFILE CARD ==================== -->
        <div class="ach-card">
            <div class="ach-card-header">
                <h3 class="ach-card-title">
                    <i class="fa fa-user-circle"></i>
                    ข้อมูลการประเมิน <span class="prc-label-en">(Evaluation Information)</span>
                </h3>
                <span class="prc-role-tag">
                    <i class="fa fa-id-badge"></i>
                    <asp:Label ID="lblAssessorRole" runat="server"></asp:Label>
                </span>
            </div>
            <div class="ach-card-body">
                <asp:HiddenField ID="hdPhaseID" runat="server" />

                <div class="prc-profile-layout">
                    <div class="prc-avatar-frame">
                        <asp:Image ID="picStudent" runat="server" ImageUrl="images/unpic.jpg" />
                    </div>

                    <div class="prc-info-grid">
                        <div class="prc-info-item">
                            <span class="prc-info-label">รหัสนิสิต (Student ID)</span>
                            <span class="prc-info-value">
                                <span class="prc-code-text"><asp:Label ID="lblStdCode" runat="server"></asp:Label></span>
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
                                <span class="prc-batch-pill">ผลัดที่ <asp:Label ID="lblPhaseNo" runat="server"></asp:Label></span>
                            </span>
                        </div>
                        <div class="prc-info-item prc-info-item-wide">
                            <span class="prc-info-label">แหล่งฝึก (Internship Site)</span>
                            <span class="prc-info-value">
                                <asp:Label ID="lblLocationName" runat="server"></asp:Label>
                                <span class="prc-label-en">(<asp:Label ID="lblLocationID" runat="server"></asp:Label>)</span>
                            </span>
                        </div>
                        <div class="prc-info-item">
                            <span class="prc-info-label">ผู้ประเมิน (Evaluator)</span>
                            <span class="prc-info-value"><asp:Label ID="lblAssessorName" runat="server"></asp:Label></span>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <!-- ==================== EVALUATION SCORING CARD ==================== -->
        <div class="ach-card">
            <div class="ach-card-header">
                <h3 class="ach-card-title">
                    <i class="fa fa-check-circle"></i>
                    <asp:Label ID="lblEvaGroup" runat="server"></asp:Label>
                </h3>
            </div>
            <div class="ach-card-body">

                <div class="prc-remark-banner"><asp:Label ID="lblRemark" runat="server"></asp:Label></div>

                <div class="prc-note-strip" style="margin-bottom: 16px;">
                    <i class="fa fa-info-circle"></i>
                    <div>
                        เลือก <strong>N/A</strong> หากไม่ได้ฝึก/ไม่ได้ประเมินข้อนั้นๆ (ระบบจะไม่นำคะแนนมารวม)<br />
                        <span style="opacity: 0.9;">Select <strong>N/A</strong> if the item was not practiced or not evaluated (excluded from the total score).</span>
                    </div>
                </div>

                <div class="prc-grid-wrap">
                    <asp:GridView ID="grdData" runat="server" CellPadding="0" GridLines="None"
                        AutoGenerateColumns="False" Width="100%" DataKeyNames="EvaluationTopicUID"
                        CssClass="table prc-grid">
                        <RowStyle CssClass="prc-grid-row" HorizontalAlign="Center" />
                        <AlternatingRowStyle CssClass="prc-grid-alt" HorizontalAlign="Center" />
                        <HeaderStyle CssClass="prc-grid-header" Font-Bold="False" HorizontalAlign="Center" VerticalAlign="Middle" />
                        <Columns>
                            <asp:BoundField HeaderText="No." DataField="nRow">
                                <HeaderStyle HorizontalAlign="Center" Width="54px" />
                                <ItemStyle HorizontalAlign="Center" VerticalAlign="Top" Width="54px" />
                            </asp:BoundField>
                            <asp:TemplateField HeaderText="หัวข้อการประเมิน (Topic)">
                                <ItemTemplate>
                                    <asp:Label ID="lblTopicName" runat="server" CssClass="prc-topic-name" Text='<%# DataBinder.Eval(Container.DataItem, "TopicName") %>'></asp:Label>
                                    <asp:Label ID="lblRemark" runat="server" CssClass="prc-topic-remark" Text='<%# DataBinder.Eval(Container.DataItem, "Remark") %>'></asp:Label>
                                </ItemTemplate>
                                <HeaderStyle HorizontalAlign="Left" />
                                <ItemStyle HorizontalAlign="Left" VerticalAlign="Top" />
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Round 1">
                                <ItemTemplate>
                                    <asp:TextBox ID="txtScore1" runat="server" CssClass="prc-qty-input" Text='<%# DataBinder.Eval(Container.DataItem, "Score1") %>' AutoPostBack="True" OnTextChanged="txtScore1_TextChanged"></asp:TextBox>
                                </ItemTemplate>
                                <HeaderStyle HorizontalAlign="Center" Width="108px" />
                                <ItemStyle HorizontalAlign="Center" VerticalAlign="Middle" Width="108px" />
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Round 2">
                                <ItemTemplate>
                                    <asp:TextBox ID="txtScore2" runat="server" CssClass="prc-qty-input" Text='<%# DataBinder.Eval(Container.DataItem, "Score2") %>' AutoPostBack="True" OnTextChanged="txtScore2_TextChanged"></asp:TextBox>
                                </ItemTemplate>
                                <HeaderStyle HorizontalAlign="Center" Width="108px" />
                                <ItemStyle HorizontalAlign="Center" VerticalAlign="Middle" Width="108px" />
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="N/A">
                                <ItemTemplate>
                                    <asp:CheckBox ID="chkNot" runat="server" CssClass="prc-na-check" Checked='<%# ConvertYN2Boolean(String.Concat(DataBinder.Eval(Container.DataItem, "isExclude"))) %>' AutoPostBack="True" OnCheckedChanged="chkNot_CheckedChanged" />
                                </ItemTemplate>
                                <HeaderStyle HorizontalAlign="Center" Width="64px" />
                                <ItemStyle HorizontalAlign="Center" VerticalAlign="Middle" Width="64px" />
                            </asp:TemplateField>
                        </Columns>
                        <FooterStyle BackColor="#f8fafc" Font-Bold="True" ForeColor="#334155" />
                        <PagerStyle CssClass="dc_pagination dc_paginationC dc_paginationC11" HorizontalAlign="Center" />
                        <SelectedRowStyle BackColor="#ebfaf2" Font-Bold="False" ForeColor="#0f172a" />
                        <EditRowStyle BackColor="#eff6ff" />
                    </asp:GridView>
                </div>

                <!-- Live Calculated Score Summary -->
                <asp:UpdatePanel ID="UpdatePanel1" runat="server">
                    <ContentTemplate>
                        <div class="prc-round-summary">
                            <table>
                                <thead>
                                    <tr>
                                        <th>สรุปคะแนนประเมิน (Score Summary)</th>
                                        <th style="width: 130px;">Round 1</th>
                                        <th style="width: 130px;">Round 2</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <tr>
                                        <td>
                                            <strong>คะแนนดิบรวม (Total Raw Score)</strong>
                                        </td>
                                        <td class="prc-round-val">
                                            <asp:Label ID="lblScore1" runat="server"></asp:Label>
                                        </td>
                                        <td class="prc-round-val">
                                            <asp:Label ID="lblScore2" runat="server"></asp:Label>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td>
                                            <strong>รวมคะแนนสุทธิ = (คะแนนที่ได้ &times; น้ำหนัก) / ฐานคะแนนที่มีการประเมินจริง</strong>
                                            <span class="prc-round-formula-en">Total Score = (Score &times; Weight) / Maximum Assessed Score</span>
                                        </td>
                                        <td class="prc-round-val">
                                            <asp:Label ID="lblTotalScore1" runat="server"></asp:Label>
                                        </td>
                                        <td class="prc-round-val">
                                            <asp:Label ID="lblTotalScore2" runat="server"></asp:Label>
                                        </td>
                                    </tr>
                                </tbody>
                            </table>
                        </div>
                    </ContentTemplate>
                    <Triggers>
                        <asp:AsyncPostBackTrigger ControlID="grdData" EventName="SelectedIndexChanged" />
                    </Triggers>
                </asp:UpdatePanel>

                <!-- Overall Comments -->
                <div class="prc-question-block" style="margin-top: 20px; padding-top: 18px; border-top: 1px solid #f1f5f9;">
                    <div class="prc-question-title">
                        โปรดระบุภาพรวมความรู้ ความเข้าใจ ทักษะ กิจกรรม หรือชิ้นงานหลักอื่น ๆ ในการฝึกปฏิบัติงาน
                        <span class="prc-question-en">Please describe the student&#39;s overall knowledge, understanding, skills, activities, or key outputs during the internship.</span>
                    </div>
                    <asp:TextBox ID="txtComments" runat="server" TextMode="MultiLine" CssClass="form-control prc-textarea"
                        placeholder="กรอกรายละเอียดภาพรวมความรู้ ทักษะ กิจกรรม หรือชิ้นงาน..."></asp:TextBox>
                </div>

                <!-- Below-Standard Reason Panel -->
                <asp:UpdatePanel ID="UpdatePanelComment" runat="server">
                    <ContentTemplate>
                        <asp:Panel ID="pnComment" runat="server" style="margin-top: 16px;">
                            <div class="prc-inline-alert prc-alert-danger" style="margin-top: 0; margin-bottom: 10px;">
                                <i class="fa fa-exclamation-triangle"></i>
                                <strong>เนื่องจากท่านประเมินให้นิสิตต่ำกว่าเกณฑ์ที่กำหนด ท่านต้องระบุเหตุผลก่อน แล้วบันทึกอีกครั้ง</strong><br />
                                Evaluation is below the required standard. Please enter a reason before saving.
                            </div>
                            <asp:TextBox ID="txtReason" runat="server" TextMode="MultiLine"
                                CssClass="form-control prc-textarea prc-textarea-reason"
                                placeholder="กรุณาระบุเหตุผล... / Enter reason..."></asp:TextBox>
                        </asp:Panel>
                    </ContentTemplate>
                    <Triggers>
                        <asp:AsyncPostBackTrigger ControlID="cmdSave" EventName="Click" />
                        <asp:AsyncPostBackTrigger ControlID="cmdCal" EventName="Click" />
                    </Triggers>
                </asp:UpdatePanel>

            </div>
        </div>

        <!-- ==================== ACTION FOOTER BAR ==================== -->
        <div class="prc-action-bar">
            <div class="prc-action-group">
                <asp:Button ID="cmdBack" runat="server" CssClass="ach-btn ach-btn-secondary" Text="&lt;&lt; ย้อนกลับ" />
                <asp:Button ID="cmdHome" runat="server" Text="หน้ารายชื่อนิสิต" CssClass="ach-btn prc-btn-amber-soft" />
            </div>
            <div class="prc-action-group">
                <asp:Button ID="cmdCal" runat="server" CssClass="ach-btn prc-btn-emerald-soft" Text="ปรับปรุงคะแนน" />
                <asp:Button ID="cmdSave" runat="server" CssClass="ach-btn ach-btn-primary" Text="บันทึก" />
            </div>
        </div>

    </div>
</asp:Content>
