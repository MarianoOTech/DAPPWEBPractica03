<%@ page import="java.sql.*" %>
<%@ page import="java.util.*" %>
<%
    // Configuración básica
    String URL = "jdbc:postgresql://localhost:5432/usuarios_crud";
    String USER = "crud";
    String PASS = "moNeda10?";
    String accion = request.getParameter("accion");
    
    Connection conn = null;
    try {
        Class.forName("org.postgresql.Driver");
        conn = DriverManager.getConnection(URL, USER, PASS);
        
        // Procesar acciones
        if ("agregar".equals(accion)) {
            String correo = request.getParameter("correo");
            if (correoExiste(conn, correo, -1)) {
                session.setAttribute("error", "El correo ya está registrado");
            } else {
                PreparedStatement ps = conn.prepareStatement(
                    "INSERT INTO usuarios(nombre, apellidos, celular, correo, direccion) VALUES (?,?,?,?,?)");
                ps.setString(1, request.getParameter("nombre"));
                ps.setString(2, request.getParameter("apellidos"));
                ps.setString(3, request.getParameter("celular"));
                ps.setString(4, correo);
                ps.setString(5, request.getParameter("direccion"));
                ps.executeUpdate();
                session.setAttribute("success", "Usuario agregado correctamente");
            }
        } 
        else if ("eliminar".equals(accion)) {
            int id = Integer.parseInt(request.getParameter("seleccionado"));
            PreparedStatement ps = conn.prepareStatement("DELETE FROM usuarios WHERE id=?");
            ps.setInt(1, id);
            ps.executeUpdate();
            session.setAttribute("success", "Usuario eliminado correctamente");
        } 
        else if ("actualizar".equals(accion)) {
            String correo = request.getParameter("correo");
            int id = Integer.parseInt(request.getParameter("id"));
            
            if (correoExiste(conn, correo, id)) {
                session.setAttribute("error", "El correo ya está registrado por otro usuario");
            } else {
                PreparedStatement ps = conn.prepareStatement(
                    "UPDATE usuarios SET nombre=?, apellidos=?, celular=?, correo=?, direccion=? WHERE id=?");
                ps.setString(1, request.getParameter("nombre"));
                ps.setString(2, request.getParameter("apellidos"));
                ps.setString(3, request.getParameter("celular"));
                ps.setString(4, correo);
                ps.setString(5, request.getParameter("direccion"));
                ps.setInt(6, id);
                ps.executeUpdate();
                session.removeAttribute("editarUsuario");
                session.setAttribute("success", "Usuario actualizado correctamente");
            }
        } 
        else if ("editar".equals(accion)) {
            int id = Integer.parseInt(request.getParameter("seleccionado"));
            session.setAttribute("editarUsuario", obtenerUsuarioPorId(conn, id));
        } 
        else if ("cancelar".equals(accion)) {
            session.removeAttribute("editarUsuario");
        }
        
    } catch (Exception e) {
        session.setAttribute("error", "Error: " + e.getMessage());
    } finally {
        if (conn != null) try { conn.close(); } catch (Exception e) {}
    }
    
    // Siempre redirigir al index
    response.sendRedirect("index.jsp");
%>

<%!
    // Solo métodos esenciales
    
    private Map<String, String> obtenerUsuarioPorId(Connection conn, int id) throws SQLException {
        String sql = "SELECT * FROM usuarios WHERE id = ?";
        Map<String, String> usuario = new HashMap<>();
        try (PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, id);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                usuario.put("id", String.valueOf(rs.getInt("id")));
                usuario.put("nombre", rs.getString("nombre"));
                usuario.put("apellidos", rs.getString("apellidos"));
                usuario.put("celular", rs.getString("celular"));
                usuario.put("correo", rs.getString("correo"));
                usuario.put("direccion", rs.getString("direccion"));
            }
        }
        return usuario;
    }

    private boolean correoExiste(Connection conn, String correo, int idExcluir) throws SQLException {
        String sql = "SELECT COUNT(*) FROM usuarios WHERE correo = ? AND id != ?";
        try (PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, correo);
            ps.setInt(2, idExcluir);
            ResultSet rs = ps.executeQuery();
            return rs.next() && rs.getInt(1) > 0;
        }
    }
%>