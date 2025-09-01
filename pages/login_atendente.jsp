<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="pt-BR">
<head>
    <meta charset="UTF-8">
    <title>Login - Atendente</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #f5f5f5;
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
            margin: 0;
        }
        .login-container {
            background-color: #fff;
            padding: 30px;
            border-radius: 8px;
            box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
            width: 350px;
        }
        h2 {
            text-align: center;
            margin-bottom: 20px;
            color: #333;
        }
        input[type="email"], input[type="password"] {
            width: 100%;
            padding: 10px;
            margin: 10px 0;
            border: 1px solid #ccc;
            border-radius: 4px;
            box-sizing: border-box;
        }
        input[type="submit"] {
            width: 100%;
            background-color: #007bff;
            color: white;
            padding: 12px;
            border: none;
            border-radius: 4px;
            font-size: 16px;
            cursor: pointer;
        }
        input[type="submit"]:hover {
            background-color: #0056b3;
        }
        .mensagem-erro {
            color: red;
            text-align: center;
            margin-bottom: 15px;
        }
        .cadastro {
            text-align: center;
            margin-top: 15px;
        }
        .cadastro a {
            color: #007bff;
            text-decoration: none;
        }
    </style>
</head>
<body>
<div class="login-container">
    <h2>Login Atendente</h2>

    <%-- Mensagem de erro caso o login falhe --%>
    <c:if test="${not empty erro}">
        <div class="mensagem-erro">${erro}</div>
    </c:if>

    <form action="../atendente" method="post">
        <input type="hidden" name="acao" value="login">

        <label for="email">E-mail:</label>
        <input type="email" id="email" name="email" placeholder="Digite seu e-mail" required>

        <label for="senha">Senha:</label>
        <input type="password" id="senha" name="senha" placeholder="Digite sua senha" required>

        <input type="submit" value="Entrar">
    </form>

    <div class="cadastro">
        <p>Não tem uma conta? <a href="cadastro_atendente.jsp">Cadastre-se aqui</a></p>
    </div>
</div>
</body>
</html>
