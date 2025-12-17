/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package pkg.connection.app;
import java.sql.*;
/**
 *
 * @author andres
 */
public class dbconnection {
 Connection conn;   
 
    public dbconnection() {
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            conn = DriverManager.getConnection("jdbc:mysql://localhost/ticosoft", "root", "Admin$1234");
        } catch (ClassNotFoundException ex) {
            throw new RuntimeException("Class not found", ex);
        } catch (SQLException ex) {
            throw new RuntimeException("SQL Exception", ex);
        }
    }
    
   public void Close() throws SQLException {
        try {
            conn.close();
        } catch (SQLException ex) {
            throw ex;
        }
    }
    public ResultSet GetEmployees() {
        try {
            Statement cmd = conn.createStatement();
            return cmd.executeQuery("SELECT * FROM empleados");
        } catch (SQLException ex) {
            throw new RuntimeException("SQL Exception", ex);
        }
    }
public ResultSet GetEmployeeSalary(int idEmployee, int currentYear) {
    try {
        String sql = """
            SELECT mes, `año`, salario
            FROM salarios
            WHERE id_empleado = ?
              AND (
                    (`año` = ? - 1 AND mes = 12)
                 OR (`año` = ? AND mes BETWEEN 1 AND 11)
              )
            ORDER BY `año`, mes
            """;

        PreparedStatement ps = conn.prepareStatement(sql);
        ps.setInt(1, idEmployee);
        ps.setInt(2, currentYear);
        ps.setInt(3, currentYear);

        return ps.executeQuery();
    } catch (SQLException ex) {
        throw new RuntimeException("SQL Exception", ex);
    }
}
public double GetBonus (int idEmployee, int currentYear) {
    try {
        String sql =
            "SELECT AVG(salario) AS aguinaldo " +
            "FROM salarios " +
            "WHERE id_empleado = ? " +
            "AND ( (`año` = ? - 1 AND mes = 12) " +
            "   OR (`año` = ? AND mes BETWEEN 1 AND 11) )";

        PreparedStatement ps = conn.prepareStatement(sql);
        ps.setInt(1, idEmployee);
        ps.setInt(2, currentYear);
        ps.setInt(3, currentYear);

        ResultSet rs = ps.executeQuery();
        if (rs.next()) {
            return rs.getDouble("aguinaldo");
        }
        return 0;

    } catch (SQLException ex) {
        throw new RuntimeException("SQL Exception", ex);
    }
}

}
