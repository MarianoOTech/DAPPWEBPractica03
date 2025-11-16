<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%@ page import="java.util.Map" %>
<%
    Map<String, String> editarUsuario = (Map<String, String>) request.getAttribute("editarUsuario");
    boolean estaEditando = editarUsuario != null;
%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>CRUD Usuarios</title>
</head>
<body>
    <h2><%= estaEditando ? "Editar Usuario" : "Agregar Usuario" %></h2>
    <form method="post" action="usuarios">
        <input type="hidden" name="accion" value="<%= estaEditando ? "actualizar" : "agregar" %>">
        <% if (estaEditando) { %>
            <input type="hidden" name="id" value="<%= editarUsuario.get("id") %>">
        <% } %>
        
        <label>Nombre: <input type="text" name="nombre" required value="<%= estaEditando ? editarUsuario.get("nombre") : "" %>"></label>
        <br><br>
        <label>Apellidos: <input type="text" name="apellidos" required value="<%= estaEditando ? editarUsuario.get("apellidos") : "" %>"></label>
        <br><br>
        <label>Celular: <input type="text" name="celular" required value="<%= estaEditando ? editarUsuario.get("celular") : "" %>"></label>
        <br><br>
        <label>Correo: <input type="email" name="correo" required value="<%= estaEditando ? editarUsuario.get("correo") : "" %>"></label>
        <br><br>
        <label>Dirección: <input type="text" name="direccion" required value="<%= estaEditando ? editarUsuario.get("direccion") : "" %>"></label>
        <br><br>
        <button type="submit"><%= estaEditando ? "Actualizar" : "Guardar" %></button>
        <% if (estaEditando) { %>
            <a href="index.jsp">Cancelar</a>
        <% } %>
    </form>

    <h2>Usuarios Registrados</h2>
    <form method="post" action="usuarios">
        <table>
            <tr>
                <th></th>
                <th>ID</th>
                <th>Nombre</th>
                <th>Apellidos</th>
                <th>Celular</th>
                <th>Correo</th>
                <th>Dirección</th>
            </tr>
            <%
                List<Map<String, String>> usuarios = (List<Map<String, String>>) request.getAttribute("usuarios");
                if (usuarios != null) {
                    for (Map<String, String> usuario : usuarios) {
            %>
            <tr>
                <td><input type="radio" name="seleccionado" value="<%= usuario.get("id") %>" required></td>
                <td><%= usuario.get("id") %></td>
                <td><%= usuario.get("nombre") %></td>
                <td><%= usuario.get("apellidos") %></td>
                <td><%= usuario.get("celular") %></td>
                <td><%= usuario.get("correo") %></td>
                <td><%= usuario.get("direccion") %></td>
            </tr>
            <%
                    }
                }
            %>
        </table>
        <br>
        <button type="submit" name="accion" value="editar">Editar</button>
        <button type="submit" name="accion" value="eliminar" onclick="return confirm('¿Estás seguro de eliminar este usuario?')">Eliminar</button>
    </form>
</body>
</html>