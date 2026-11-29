<%@ Page Title="" Language="vb" AutoEventWireup="false" MasterPageFile="~/Site.Master" CodeBehind="VPN.aspx.vb" Inherits=".VPN" %>
<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
      <!-- ==================== HERO HEADER ==================== -->
    <div class="ach-hero">
        <div class="ach-hero-left">
            <div class="ach-hero-icon">
                <i class="fa fa-shield"></i>
            </div>
            <div>
                <h1 class="ach-hero-title">VPN Account</h1>
                <p class="ach-hero-subtitle">จัดการข้อมูลบัญชีและการเข้าถึงระบบ VPN</p>
            </div>
        </div>
    </div>

    <!-- Main content -->
<section class="content">
     <div class="error-page">
        <h2 class="headline text-yellow"> VPN</h2>

        <div class="error-content">
          <h3><i class="fa fa-warning text-yellow"></i>สำหรับการใช้งาน Internet คณะเภสัชศาสตร์ จุฬาฯ</h3>

          <p>            
               Username : <asp:Label ID="lblVPNUser" runat="server" Text=""></asp:Label>   
          </p>
            <p>
             Password : <asp:Label ID="lblVPNPass" runat="server" Text=""></asp:Label>
          </p>          
        </div>
        <!-- /.error-content -->
      </div>
</section>
</asp:Content>
