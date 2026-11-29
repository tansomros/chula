<%@ Page Title="เปลี่ยนรหัสผ่าน (Change Password)" Language="vb" AutoEventWireup="false" MasterPageFile="~/Site.Master" CodeBehind="ChangePassword.aspx.vb" Inherits=".ChangePassword" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" runat="server">
    <link rel="stylesheet" type="text/css" href="css/student-achievement.css?v=15" />
    <link rel="stylesheet" type="text/css" href="css/ppep-preceptor.css?v=1" />
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <div class="ach-page">

        <!-- ==================== HERO HEADER ==================== -->
        <div class="ach-hero">
            <div class="ach-hero-left">
                <div class="ach-hero-icon prc-hero-icon-pink">
                    <i class="fa fa-key"></i>
                </div>
                <div>
                    <h1 class="ach-hero-title">
                        Change Password
                    </h1>
                    <p class="ach-hero-subtitle">
                        เปลี่ยนรหัสผ่านเข้าสู่ระบบ &middot; Update your account password for better security
                    </p>
                </div>
            </div>
        </div>

        <div class="prc-centered-wrap">

            <!-- ==================== PASSWORD FORM PANEL ==================== -->
            <asp:Panel ID="pnForm" runat="server">
                <div class="ach-card">
                    <div class="ach-card-header">
                        <h3 class="ach-card-title">
                            <i class="fa fa-lock"></i>
                            กำหนดรหัสผ่านใหม่ <span class="prc-label-en">(Update Password)</span>
                        </h3>
                    </div>
                    <div class="ach-card-body">
                        <div class="form-group">
                            <label class="prc-label" for="<%= txtOld.ClientID %>">
                                รหัสผ่านเดิม <span class="prc-label-en">(Old Password)</span>
                            </label>
                            <div class="prc-pw-group">
                                <asp:TextBox ID="txtOld" runat="server" CssClass="form-control" TextMode="Password"
                                    placeholder="กรอกรหัสผ่านปัจจุบัน / Enter current password"></asp:TextBox>
                                <button type="button" class="prc-pw-toggle" data-target="<%= txtOld.ClientID %>" aria-label="Toggle password visibility">
                                    <i class="fa fa-eye"></i>
                                </button>
                            </div>
                        </div>

                        <div class="form-group">
                            <label class="prc-label" for="<%= txtNew.ClientID %>">
                                รหัสผ่านใหม่ <span class="prc-label-en">(New Password)</span>
                            </label>
                            <div class="prc-pw-group">
                                <asp:TextBox ID="txtNew" runat="server" CssClass="form-control" TextMode="Password"
                                    placeholder="กรอกรหัสผ่านใหม่ / Enter new password"></asp:TextBox>
                                <button type="button" class="prc-pw-toggle" data-target="<%= txtNew.ClientID %>" aria-label="Toggle password visibility">
                                    <i class="fa fa-eye"></i>
                                </button>
                            </div>
                        </div>

                        <div class="form-group" style="margin-bottom: 4px;">
                            <label class="prc-label" for="<%= txtRe.ClientID %>">
                                ยืนยันรหัสผ่านใหม่ <span class="prc-label-en">(Confirm New Password)</span>
                            </label>
                            <div class="prc-pw-group">
                                <asp:TextBox ID="txtRe" runat="server" CssClass="form-control" TextMode="Password"
                                    placeholder="กรอกรหัสผ่านใหม่อีกครั้ง / Re-enter new password"></asp:TextBox>
                                <button type="button" class="prc-pw-toggle" data-target="<%= txtRe.ClientID %>" aria-label="Toggle password visibility">
                                    <i class="fa fa-eye"></i>
                                </button>
                            </div>
                            <asp:CompareValidator ID="CompareValidator1" runat="server"
                                ControlToCompare="txtNew" ControlToValidate="txtRe"
                                Display="Dynamic"
                                ErrorMessage="รหัสผ่านใหม่ไม่ตรงกัน / The new password confirmation does not match."
                                CssClass="prc-validator-msg"></asp:CompareValidator>
                        </div>

                        <div class="prc-pw-tips">
                            <i class="fa fa-shield"></i>
                            <div>
                                แนะนำให้ตั้งรหัสผ่านที่มีความยาวอย่างน้อย 6–8 ตัวอักษร ผสมตัวอักษรและตัวเลขเพื่อความปลอดภัยของบัญชี<br />
                                <span style="color: #64748b;">For security, use at least 6–8 characters combining letters and numbers.</span>
                            </div>
                        </div>
                    </div>
                    <div class="ach-card-footer">
                        <div class="prc-submit-bar">
                            <a href="Home.aspx" class="ach-btn ach-btn-secondary">
                                <i class="fa fa-arrow-left"></i> ยกเลิก / Cancel
                            </a>
                            <asp:LinkButton ID="cmdSave" CssClass="ach-btn ach-btn-primary" runat="server">
                                <i class="fa fa-check"></i> บันทึก / Submit
                            </asp:LinkButton>
                        </div>
                    </div>
                </div>
            </asp:Panel>

            <!-- ==================== SUCCESS RESULT PANEL ==================== -->
            <asp:Panel ID="pnResult" runat="server">
                <div class="ach-card">
                    <div class="prc-success-card">
                        <div class="prc-success-icon">
                            <i class="fa fa-check"></i>
                        </div>
                        <h2 class="prc-success-title">
                            เปลี่ยนรหัสผ่านเรียบร้อยแล้ว
                        </h2>
                        <p class="prc-success-desc">
                            Your password has been updated successfully.<br />
                            กรุณาใช้รหัสผ่านใหม่ในการเข้าสู่ระบบครั้งถัดไป (You will need to use the new password for your next login.)
                        </p>
                        <a href="Home.aspx" class="ach-btn ach-btn-primary">
                            <i class="fa fa-home"></i> กลับหน้าหลัก / Back to Home
                        </a>
                    </div>
                </div>
            </asp:Panel>

        </div>
    </div>

    <script type="text/javascript">
        $(function () {
            $('.prc-pw-toggle').on('click', function () {
                var targetId = $(this).data('target');
                var $input = $('#' + targetId);
                var $icon = $(this).find('i');
                if ($input.attr('type') === 'password') {
                    $input.attr('type', 'text');
                    $icon.removeClass('fa-eye').addClass('fa-eye-slash');
                } else {
                    $input.attr('type', 'password');
                    $icon.removeClass('fa-eye-slash').addClass('fa-eye');
                }
            });
        });
    </script>
</asp:Content>
