<%-- 
    Document   : selectemployee
    Created on : Dec 16, 2025, 7:51:42?PM
    Author     : andres
--%>

<%@ page import="pkg.connection.app.dbconnection" %>
<%@ page import="java.sql.ResultSet" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Seleccionar empleado</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="container mt-5">

<%
    dbconnection db = new dbconnection();
    ResultSet rs = db.GetEmployees();
%>

<div class="d-flex justify-content-center">
    <div class="card shadow-sm" style="max-width: 28rem; width:100%;">
        <div class="card-body">

            <h5 class="text-center mb-3">Calcular Aguinaldo</h5>

            <form action="salaryandbonus.jsp" method="get">

                <div class="mb-3">
                    <label class="form-label">Empleado</label>
                    <select name="id" class="form-select" required>
                        <option value="">Seleccione un empleado</option>
                        <%
                            while (rs.next()) {
                        %>
                        <option value="<%= rs.getInt("id_empleado") %>">
                            <%= rs.getString("nombre") %> <%= rs.getString("apellido") %>
                        </option>
                        <%
                            }
                            db.Close();
                        %>
                    </select>
                </div>

                <div class="mb-3">
                    <label class="form-label">Año</label>
                    <select name="year" class="form-select" required>
                        <%
                            int currentYear = java.time.Year.now().getValue();
                            for (int y = currentYear; y >= currentYear - 25; y--) {
                        %>
                        <option value="<%= y %>"><%= y %></option>
                        <%
                            }
                        %>
                    </select>
                </div>
                    
                <button type="submit" class="w-100 border-0 py-2 fw-bold" style="background-color:#d1e7dd; color:#0f5132;">
                    Calcular
                </button>

            </form>

        </div>
    </div>
</div>

</body>
</html>
