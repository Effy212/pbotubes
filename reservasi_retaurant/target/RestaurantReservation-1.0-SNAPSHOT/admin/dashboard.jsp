<%@ page contentType="text/html;charset=UTF-8" %>
<%
    String role = (String) session.getAttribute("role");
    String email = (String) session.getAttribute("email");

    if (role == null || !role.equals("admin")) {
        response.sendRedirect("../login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <title>Dashboard Admin</title>
    <link rel="stylesheet" href="../style.css">
</head>
<body class="bg-light">

<div class="container mt-5">
    <div class="d-flex justify-content-between align-items-center">
        <h3>Dashboard Admin</h3>
        <a href="<%= request.getContextPath() %>/LogoutServlet" class="btn btn-danger">Logout</a>
    </div>

    <hr>

    <p>Login sebagai: <b><%= email %></b></p>

    <div class="row mt-4">
        <div class="col-md-4">
                <div class="card shadow-sm">
                <div class="card-body">
                    <h5>Kelola Reservasi</h5>
                    <a href="reservasi.jsp" class="btn btn-primary btn-sm">Lihat</a>
                </div>
            </div>
        </div>
    </div>
</div>

</body>
</html>
