using System;
using System.DirectoryServices.AccountManagement;

public partial class Default : System.Web.UI.Page
{
    /*
     * IIS LDAP Login Test
     * By Hossein Masroor (https://github.com/hmasroor)
     */
    protected void btnLogin_Click(object sender, EventArgs e)
    {
        string username = txtUsername.Text.Trim();
        string password = txtPassword.Text;

        string domain = "";
        string user = "";

        string[] parts = username.Split('\\');
        if (parts.Length != 2)
        {
            parts = username.Split('@');
            if (parts.Length != 2)
            {
                lblMessage.Text = "Invalid format. Use domain\\username or username@domain.";
                lblInfo.Text = "";
                return;
            }
            else
            {   
                user = parts[0];
                domain = parts[1];
            }
        }
        else
        {
            domain = parts[0];
            user = parts[1];
        }

        try
        {
            using (PrincipalContext pc = new PrincipalContext(ContextType.Domain, domain))
            {
                bool isValid = pc.ValidateCredentials(user, password);
                if (isValid)
                {
                    Session["User"] = username;
                    Response.Redirect("Welcome.aspx");
                }
                else
                {
                    lblMessage.Text = "Invalid credentials.";
                    lblInfo.Text = "User: " + user + " | Domain: " + domain;
                }
            }
        }
        catch (Exception ex)
        {
            lblMessage.Text = ex.Message;
            lblInfo.Text = "User: " + user + " | Domain: " + domain;
        }
    }
}