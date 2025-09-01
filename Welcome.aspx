<%@ Page Language="C#" AutoEventWireup="true" %>
<!DOCTYPE html>
<html>
<head>
    <title>Welcome</title>
    <link rel="stylesheet" href="style.css" />
</head>
<body>
    <div class="container">
        <h1>Welcome</h1>
        <p class="message">You are logged in as: <%= Session["User"] ?? "Not logged in" %></p>
        <p><a href="Default.aspx">Test another user</a></p>
    </div>
</body>
</html>