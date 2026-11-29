<%@ Page Title="ประเมินจุดเด่น/จุดด้อย นิสิต (Strengths & Weaknesses)" Language="vb" AutoEventWireup="false" MasterPageFile="~/Site.Master" CodeBehind="AssessmentStudentComment.aspx.vb" Inherits=".AssessmentStudentComment" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" runat="server">
    <link rel="stylesheet" type="text/css" href="css/student-achievement.css?v=15" />
    <link rel="stylesheet" type="text/css" href="css/ppep-preceptor.css?v=2" />
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <div class="ach-page">

        <!-- ==================== HERO HEADER ==================== -->
        <div class="ach-hero">
            <div class="ach-hero-left">
                <div class="ach-hero-icon prc-hero-icon-amber">
                    <i class="fa fa-thumbs-o-up"></i>
                </div>
                <div>
                    <h1 class="ach-hero-title">
                        Evaluation of Student&#39;s Strengths / Weaknesses
                        <span class="ach-mode-badge ach-mode-badge-edit">No Score</span>
                    </h1>
                    <p class="ach-hero-subtitle">
                        ประเมินจุดเด่น / จุดด้อย นิสิต (ไม่มีคะแนน) &middot; บันทึกกิจกรรม ทักษะที่พัฒนา และข้อเสนอแนะเชิงสร้างสรรค์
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

        <!-- ==================== STUDENT INFORMATION CARD ==================== -->
        <div class="ach-card">
            <div class="ach-card-header">
                <h3 class="ach-card-title">
                    <i class="fa fa-user-circle"></i>
                    ข้อมูลนิสิต <span class="prc-label-en">(Student Information)</span>
                </h3>
                <span class="prc-batch-pill">
                    <asp:Label ID="lblPhaseNo" runat="server"></asp:Label>
                </span>
            </div>
            <div class="ach-card-body">
                <asp:HiddenField ID="hdTimePhaseID" runat="server" />
                <asp:HiddenField ID="hdSubjectCode" runat="server" />
                <asp:HiddenField ID="hdPhaseID" runat="server" />

                <div class="prc-info-grid">
                    <div class="prc-info-item">
                        <span class="prc-info-label">รหัสนิสิต (Student ID)</span>
                        <span class="prc-info-value">
                            <span class="prc-code-text"><asp:Label ID="lblStudentCode" runat="server"></asp:Label></span>
                        </span>
                    </div>
                    <div class="prc-info-item prc-info-item-wide">
                        <span class="prc-info-label">ชื่อ-นามสกุล (Name)</span>
                        <span class="prc-info-value prc-info-value-highlight">
                            <asp:Label ID="lblStudentName" runat="server"></asp:Label>
                            <span class="prc-nickname-tag"><asp:Label ID="lblNickName" runat="server"></asp:Label></span>
                        </span>
                    </div>
                    <div class="prc-info-item prc-info-item-wide">
                        <span class="prc-info-label">สาขาวิชา (Major)</span>
                        <span class="prc-info-value"><asp:Label ID="lblMajorName" runat="server"></asp:Label></span>
                    </div>
                    <div class="prc-info-item">
                        <span class="prc-info-label">ผู้ประเมิน (Evaluator)</span>
                        <span class="prc-info-value"><asp:Label ID="lblAssessorName" runat="server"></asp:Label></span>
                    </div>
                </div>
            </div>
        </div>

        <!-- ==================== SECTION 1: ACTIVITIES & SKILLS ==================== -->
        <div class="ach-card">
            <div class="ach-card-header">
                <h3 class="ach-card-title">
                    <span class="prc-step-badge">1</span>
                    กิจกรรมและการพัฒนาทักษะระหว่างฝึกงาน <span class="prc-label-en">(Activities &amp; Skill Development)</span>
                </h3>
            </div>
            <div class="ach-card-body">
                <div class="prc-question-block">
                    <div class="prc-question-title">
                        กิจกรรมที่นิสิตได้รับการฝึกงานในการฝึกงานนี้
                        <span class="prc-question-en">Activities that students receive in this internship</span>
                    </div>
                    <asp:TextBox ID="txtWorkDetail" runat="server" TextMode="MultiLine" CssClass="form-control prc-textarea"
                        placeholder="ระบุกิจกรรมที่นิสิตได้ปฏิบัติ..."></asp:TextBox>
                </div>

                <div class="prc-question-block">
                    <div class="prc-question-title">
                        นิสิตได้ฝึกปฏิบัติงานที่เป็นประโยชน์ต่อแหล่งฝึก หรือไม่ อย่างไร
                        <span class="prc-question-en">Have students received practical training that is beneficial to the training center or not?</span>
                    </div>
                    <asp:TextBox ID="txtComment1" runat="server" TextMode="MultiLine" CssClass="form-control prc-textarea"
                        placeholder="ระบุรายละเอียด..."></asp:TextBox>
                </div>

                <div class="prc-question-block">
                    <div class="prc-question-title">
                        ทักษะด้านใดที่นิสิตมีการพัฒนาในขณะฝึกงาน : ความรู้ พฤติกรรม และ/หรือ ทักษะทางวิชาชีพ
                        <span class="prc-question-en">What skills do students develop during their internship: knowledge, behavior, and/or professional skills?</span>
                    </div>
                    <asp:TextBox ID="txtComment2" runat="server" TextMode="MultiLine" CssClass="form-control prc-textarea"
                        placeholder="ระบุทักษะที่นิสิตพัฒนาได้..."></asp:TextBox>
                </div>
            </div>
        </div>

        <!-- ==================== SECTION 2: STRENGTHS & WEAKNESSES ==================== -->
        <div class="row">
            <div class="col-md-6">
                <div class="ach-card prc-card-pros">
                    <div class="ach-card-header">
                        <h3 class="ach-card-title">
                            <i class="fa fa-thumbs-up" style="color: #008749;"></i>
                            ประเมินจุดเด่น : นิสิตมีจุดแข็งด้านใด
                        </h3>
                    </div>
                    <div class="ach-card-body">
                        <p class="prc-question-en" style="margin: 0 0 10px 0;">
                            Evaluate strengths: What strengths do you think students have?
                        </p>
                        <asp:CheckBoxList ID="chkPros" runat="server" CssClass="prc-check-list prc-check-pros">
                        </asp:CheckBoxList>
                    </div>
                </div>
            </div>

            <div class="col-md-6">
                <div class="ach-card prc-card-cons">
                    <div class="ach-card-header">
                        <h3 class="ach-card-title">
                            <i class="fa fa-thumbs-down" style="color: #d97706;"></i>
                            ประเมินจุดด้อย : นิสิตควรปรับปรุงด้านใด
                        </h3>
                    </div>
                    <div class="ach-card-body">
                        <p class="prc-question-en" style="margin: 0 0 10px 0;">
                            Evaluate weaknesses: What areas do you think students need to improve?
                        </p>
                        <asp:CheckBoxList ID="chkCons" runat="server" CssClass="prc-check-list prc-check-cons">
                        </asp:CheckBoxList>
                    </div>
                </div>
            </div>
        </div>

        <!-- ==================== SECTION 3: OVERALL GRADE & HIRING ==================== -->
        <div class="ach-card">
            <div class="ach-card-header">
                <h3 class="ach-card-title">
                    <span class="prc-step-badge">2</span>
                    การประเมินภาพรวมและข้อเสนอแนะ <span class="prc-label-en">(Overall Assessment &amp; Recommendations)</span>
                </h3>
            </div>
            <div class="ach-card-body">

                <!-- Overall Grade -->
                <div class="prc-question-block">
                    <div class="prc-question-title">
                        ในภาพรวมท่านให้เกรดการฝึกปฏิบัติงานของนิสิตคนนี้อย่างไร?
                        <span class="prc-question-en">Overall, how would you grade this student&#39;s internship?</span>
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
                    <div class="prc-note-strip" style="margin-top: 12px;">
                        <i class="fa fa-info-circle"></i>
                        <div>
                            การคิดเกรดในรายวิชาฯ จะนำคะแนนที่อาจารย์แหล่งฝึกประเมินด้านพฤติกรรม ด้านทักษะและความรู้ และด้านทักษะการสื่อสาร การนำเสนอ มาคิดตัดเกรด ซึ่งหากไม่สอดคล้องกับเกรดที่อาจารย์แหล่งฝึกให้ อาจารย์ผู้ประสานงานรายวิชาฯ จะติดต่อกับท่าน เพื่อขอความเห็นในการให้เกรด<br />
                            <span style="opacity: 0.9;"><i>Grading in the course will take into account the scores assessed by the training instructor in terms of behavior, skills and knowledge, and communication and presentation skills. If it does not correspond to the grade given by the training instructor, the course coordinator will contact you to ask for your opinion on the grading.</i></span>
                        </div>
                    </div>
                </div>

                <!-- Would Hire -->
                <div class="prc-question-block">
                    <div class="prc-question-title">
                        ในอนาคตหากท่านมีตำแหน่งงานว่างในหน่วยงานของท่าน ท่านจะรับนิสิตคนนี้เข้าทำงานหรือไม่?
                        <span class="prc-question-en">In the future, if you have a job vacancy in your organization, will you hire this student?</span>
                    </div>
                    <asp:RadioButtonList ID="optIsSure" runat="server" RepeatDirection="Horizontal" CssClass="prc-radio-list" style="margin: 4px 0 0 0;">
                        <asp:ListItem Selected="True" Value="Y">รับ / Yes</asp:ListItem>
                        <asp:ListItem Value="N">ไม่รับ / No</asp:ListItem>
                        <asp:ListItem Value="M">ไม่แน่ใจ / Unsure</asp:ListItem>
                    </asp:RadioButtonList>
                </div>

                <!-- Confidence % & Reason -->
                <div class="prc-question-block">
                    <div class="prc-question-title">
                        ท่านมีความมั่นใจที่จะจ้างนิสิตท่านนี้มาเป็นเภสัชกรประจำมากน้อยเพียงใด?
                        <span class="prc-question-en">Are you confident in hiring this student as a full-time pharmacist?</span>
                    </div>
                    <div class="prc-percent-row">
                        <span class="prc-label" style="margin-bottom: 0;">ระบุระดับความมั่นใจ <span class="prc-label-en">(Specify 0–100%)</span></span>
                        <div class="prc-percent-box">
                            <asp:TextBox ID="txtSure" runat="server" CssClass="text-center" placeholder="0-100"></asp:TextBox>
                            <span class="prc-percent-suffix">%</span>
                        </div>
                    </div>
                    <label class="prc-label" for="<%= txtReason.ClientID %>">
                        ระบุเหตุผล <span class="prc-label-en">(State the reason)</span>
                    </label>
                    <asp:TextBox ID="txtReason" runat="server" TextMode="MultiLine" CssClass="form-control prc-textarea"
                        placeholder="ระบุเหตุผลประกอบความมั่นใจ..."></asp:TextBox>
                </div>

                <!-- Other Comments -->
                <div class="prc-question-block">
                    <div class="prc-question-title">
                        คำติชมหรือข้อที่ต้องปรับปรุง อื่นๆ
                        <span class="prc-question-en">Other criticisms or points for improvement</span>
                    </div>
                    <asp:TextBox ID="txtComment" runat="server" TextMode="MultiLine" CssClass="form-control prc-textarea"
                        placeholder="กรอกคำติชมหรือข้อเสนอแนะเพิ่มเติม..."></asp:TextBox>
                </div>

            </div>
        </div>

        <!-- ==================== ACTION FOOTER BAR ==================== -->
        <div class="prc-action-bar">
            <div class="prc-action-group">
                <asp:Button ID="cmdBack" runat="server" Text="Back" CssClass="ach-btn ach-btn-secondary" />
            </div>
            <div class="prc-action-group">
                <asp:Button ID="cmdSave" runat="server" Text="Submit" CssClass="ach-btn ach-btn-primary" />
            </div>
        </div>

        <!-- ==================== DISCUSSION / GUIDELINES CARD ==================== -->
        <div class="ach-card">
            <div class="ach-card-header">
                <h3 class="ach-card-title">
                    <i class="fa fa-info-circle"></i>
                    คำชี้แจง / อภิปราย <span class="prc-label-en">(Guidelines)</span>
                </h3>
            </div>
            <div class="ach-card-body">
                <div class="row">
                    <div class="col-md-6" style="margin-bottom: 14px;">
                        <div class="prc-guide-lang-title">
                            <i class="fa fa-book"></i> ภาษาไทย
                        </div>
                        <ol class="prc-guide-list">
                            <li>แบบประเมินนี้เป็นเพียงกรอบคร่าวๆ ของการประเมินนิสิตเบื้องต้น เพื่อแนะนำนิสิตถึงข้อผิดพลาดในประเด็นต่างๆ ของแต่ละสัปดาห์ เพื่อให้นิสิตมีการพัฒนาการฝึกงานแหล่งฝึกได้อย่างมีประสิทธิภาพ</li>
                            <li>คะแนนของแบบประเมินนี้ไม่มีผลต่อแบบประเมินนิสิต</li>
                            <li>เภสัชกรแหล่งฝึกสามารถประเมินนิสิตรายบุคคล โดยจะคุยเป็นรายบุคคลหรือคุยร่วมกับนิสิตอื่นๆ ก็ได้ ขึ้นอยู่กับดุลยพินิจของแต่ละท่านตามความเหมาะสม <em>(ข้อสังเกต: หากเป็นเรื่องบุคลิกภาพ หรือเรื่องที่คิดว่ากระทบต่อจิตใจนิสิต เภสัชกรแหล่งฝึกควรคุยเป็นรายบุคคล)</em></li>
                            <li>ระวังเรื่องการพูดเชิงลบ (negative) ต่อนิสิต</li>
                            <li>เภสัชกรแหล่งฝึกสามารถประเมินนิสิตทุกสัปดาห์ หรือตามดุลยพินิจและความเหมาะสมแต่ละแหล่งฝึก</li>
                        </ol>
                    </div>
                    <div class="col-md-6">
                        <div class="prc-guide-lang-title">
                            <i class="fa fa-globe"></i> English
                        </div>
                        <ol class="prc-guide-list">
                            <li>This evaluation form is only a rough outline of the initial student evaluation to guide students on mistakes in various issues each week so that students can develop their internship effectively.</li>
                            <li>The score of this evaluation form does not affect the student evaluation.</li>
                            <li>The pharmacist at the training site can evaluate students individually or together with other students, depending on each preceptor&#39;s discretion. <em>(Note: For personality matters or sensitive topics that may affect the student emotionally, preceptors should discuss them individually.)</em></li>
                            <li>Be careful about speaking negatively to students.</li>
                            <li>The pharmacist at the training site can evaluate students&#39; behavior weekly or at the discretion and appropriateness of each training site.</li>
                        </ol>
                    </div>
                </div>
            </div>
        </div>

    </div>
</asp:Content>
