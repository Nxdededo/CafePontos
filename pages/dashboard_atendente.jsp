<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="br.com.cafepontos.model.Atendente" %>
<%@ page import="br.com.cafepontos.model.Cliente" %>
<%@ page import="java.util.List" %>

<%
    Atendente atendenteLogado = (Atendente) session.getAttribute("atendenteLogado");
    if (atendenteLogado == null) {
        response.sendRedirect("pages/login_atendente.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Dashboard - Atendente</title>
    <style>
        body { font-family: Arial, sans-serif; margin: 20px; }
        h1 { color: #333; }
        .section { border: 1px solid #ccc; padding: 15px; margin-bottom: 20px; border-radius: 8px; }
        label { display: block; margin-top: 10px; }
        input, button { padding: 5px; margin-top: 5px; }
    </style>
</head>
<body>

    <h1>Bem-vindo, <%= atendenteLogado.getNome() %>!</h1>
    <form action="atendente" method="get" style="display:inline;">
        <input type="hidden" name="acao" value="logout">
        <button type="submit">Sair</button>
    </form>

    <div class="section">
        <h2>Buscar Cliente</h2>
        <form action="atendente" method="post">
            <input type="hidden" name="acao" value="buscarCliente">
            <label>CPF do Cliente:</label>
            <input type="text" name="cpf" required>
            <button type="submit">Buscar</button>
        </form>
        <%
            Cliente clienteEncontrado = (Cliente) request.getAttribute("clienteEncontrado");
            if (clienteEncontrado != null) {
        %>
            <p><strong>Cliente:</strong> <%= clienteEncontrado.getNome() %> - Pontos: <%= clienteEncontrado.getPontos() %></p>
        <% } else if (request.getAttribute("erro") != null) { %>
            <p style="color:red;"><%= request.getAttribute("erro") %></p>
        <% } %>
    </div>

    <div class="section">
        <h2>Registrar Compra</h2>
        <form action="atendente" method="post">
            <input type="hidden" name="acao" value="registrarCompra">
            <label>ID do Cliente:</label>
            <input type="number" name="clienteId" required>
            <label>ID do Atendente:</label>
            <input type="number" name="atendenteId" value="<%= atendenteLogado.getId() %>" readonly>
            <label>Valor da Compra:</label>
            <input type="number" step="0.01" name="valor" required>
            <button type="submit">Registrar</button>
        </form>
    </div>

    <div class="section">
        <h2>Resgates Pendentes</h2>
        <%
            List<Object[]> resgatesPendentes = (List<Object[]>) request.getAttribute("resgatesPendentes");
            if (resgatesPendentes != null && !resgatesPendentes.isEmpty()) {
        %>
            <table border="1" cellpadding="5">
                <tr>
                    <th>ID Resgate</th>
                    <th>Cliente</th>
                    <th>Recompensa</th>
                    <th>Ação</th>
                </tr>
                <% for (Object[] resgate : resgatesPendentes) { %>
                    <tr>
                        <td><%= resgate[0] %></td>
                        <td><%= resgate[1] %></td>
                        <td><%= resgate[2] %></td>
                        <td>
                            <form action="atendente" method="post" style="display:inline;">
                                <input type="hidden" name="acao" value="aprovarResgate">
                                <input type="hidden" name="resgateId" value="<%= resgate[0] %>">
                                <button type="submit">Aprovar</button>
                            </form>
                        </td>
                    </tr>
                <% } %>
            </table>
        <% } else { %>
            <p>Não há resgates pendentes.</p>
        <% } %>
    </div>

</body>
</html>
