<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Default.aspx.cs" Inherits="Default" %>
<!DOCTYPE html>
<html>
<head runat="server">
    <title>LDAP Login Test</title>
    <link rel="stylesheet" href="style.css" />
</head>
<body>
    <form id="loginform" runat="server">
        <div class="container">
            <h1>IIS LDAP Login Test</h1>
            <asp:TextBox ID="txtUsername" runat="server" CssClass="form-input" 
                placeholder="DOMAIN\User"></asp:TextBox>
            <asp:TextBox ID="txtPassword" runat="server" CssClass="form-input" 
                TextMode="Password" placeholder="Password"></asp:TextBox>
            <asp:Button ID="btnLogin" runat="server" CssClass="btn-login" 
                Text="Login" OnClick="btnLogin_Click" />
            <asp:Label ID="lblMessage" runat="server" CssClass="message" ForeColor="Red"></asp:Label>
            <asp:Label ID="lblInfo" runat="server" CssClass="message" ForeColor="Red"></asp:Label>
        </div>
    </form>
</body>
</html>
