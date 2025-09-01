<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Cadastro de Cliente</title>
    <style>
        body { font-family: Arial, sans-serif; margin: 20px; }
        h1 { color: #333; }
        form { max-width: 400px; margin: auto; }
        label { display: block; margin-top: 10px; }
        input { width: 100%; padding: 8px; margin-top: 5px; }
        button { margin-top: 15px; padding: 10px; background-color: #4CAF50; color: white; border: none; cursor: pointer; }
        button:hover { background-color: #45a049; }
        .msg { text-align: center; margin-top: 15px; }
    </style>
</head>
<body>

    <h1>Cadastro de Cliente</h1>

    <form action="cliente" method="post">
        <input type="hidden" name="acao" value="cadastrar">

        <label>Nome:</label>
        <input type="text" name="nome" required>

        <label>CPF:</label>
        <input type="text" name="cpf" required>

        <label>Email:</label>
        <input type="email" name="email" required>

        <label>Telefone:</label>
        <input type="text" name="telefone" required>

        <label>Senha:</label>
        <input type="password" name="senha" required>

        <button type="submit">Cadastrar</button>
    </form>

    <div class="msg">
        <% if (request.getAttribute("mensagem") != null) { %>
            <p style="color: green;"><%= request.getAttribute("mensagem") %></p>
        <% } %>

        <% if (request.getAttribute("erro") != null) { %>
            <p style="color: red;"><%= request.getAttribute("erro") %></p>
        <% } %>
    </div>

</body>
</html>