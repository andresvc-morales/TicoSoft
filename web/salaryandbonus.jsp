<%@ page import="pkg.connection.app.dbconnection" %>
<%@ page import="java.sql.ResultSet" %>

<html>
    <head>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    </head>
    <body>

        <%
            dbconnection db = new dbconnection();

            int IdEmployee = Integer.parseInt(request.getParameter("id"));
            int CurrentYear = Integer.parseInt(request.getParameter("year"));

            double aguinaldo = db.GetBonus(IdEmployee, CurrentYear);
            ResultSet rs = db.GetEmployeeSalary(IdEmployee, CurrentYear);
        %>
        <div class="d-flex justify-content-center mt-5">
            <div class="card shadow-sm" style="max-width: 28rem; width: 100%;">
                <div class="card-body">

                    <div class="alert alert-success mb-3 text-center">
                        <h5 class="mb-1">Aguinaldo calculado</h5>
                        <div class="fs-4 fw-bold"><%= aguinaldo %></div>
                    </div>

                    <div class="text-muted small mb-2 text-center">
                        Meses usados para calcular el aguinaldo
                    </div>

                    <div class="d-flex flex-wrap gap-2 justify-content-center">

                    <%
                        while (rs.next()) {
                    %>
                        <div class="card border-light" style="width: 9rem;">
                            <div class="card-body p-2 text-center">
                                <div class="text-muted small">
                                    <%= rs.getInt("mes") %>/<%= rs.getInt("año") %>
                                </div>
                                <div class="fw-semibold">
                                    <%= rs.getDouble("salario") %>
                                </div>
                            </div>
                        </div>
                    <%
                        }
                        db.Close();
                    %>

                    </div>

                </div>
            </div>
        </div>

    </body>
</html>
