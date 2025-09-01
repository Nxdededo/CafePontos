<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="br.com.cafepontos.model.Cliente" %>
<%@ page import="br.com.cafepontos.model.Transacao" %>
<%@ page import="java.time.format.DateTimeFormatter" %>
<%
    Cliente clienteLogado = (Cliente) session.getAttribute("clienteLogado");
    if (clienteLogado == null) {
        response.sendRedirect("login_cliente.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html lang="pt-br">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Minhas Transações - CafePoints</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
    <style>
        body {
            background: linear-gradient(135deg, #6f4e37 0%, #8b5a3c 100%);
            min-height: 100vh;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }
        .navbar {
            background: rgba(111, 78, 55, 0.95) !important;
            backdrop-filter: blur(10px);
            border-bottom: 2px solid #d4a574;
        }
        .navbar-brand {
            color: #fff !important;
            font-weight: bold;
            font-size: 1.5rem;
        }
        .main-container {
            margin-top: 100px;
            min-height: calc(100vh - 100px);
        }
        .card {
            border: none;
            border-radius: 15px;
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.3);
            background: rgba(255, 255, 255, 0.95);
            backdrop-filter: blur(10px);
        }
        .card-header {
            background: linear-gradient(135deg, #8b5a3c, #6f4e37);
            color: white;
            border-radius: 15px 15px 0 0 !important;
            padding: 1.5rem;
        }
        .table {
            margin-bottom: 0;
        }
        .table thead th {
            background: #f8f9fa;
            color: #6f4e37;
            font-weight: 600;
            border: none;
            padding: 1rem;
        }
        .table tbody td {
            padding: 1rem;
            vertical-align: middle;
            border-color: #dee2e6;
        }
        .table tbody tr:hover {
            background-color: rgba(111, 78, 55, 0.05);
        }
        .btn-outline-coffee {
            color: #6f4e37;
            border-color: #6f4e37;
        }
        .btn-outline-coffee:hover {
            background-color: #6f4e37;
            border-color: #6f4e37;
            color: white;
        }
        .badge-points {
            background: linear-gradient(45deg, #28a745, #20c997);
            font-size: 0.9rem;
            padding: 0.5rem 0.8rem;
        }
        .empty-state {
            text-align: center;
            padding: 3rem;
            color: #6c757d;
        }
        .empty-state i {
            font-size: 4rem;
            margin-bottom: 1rem;
            opacity: 0.3;
        }
        .total-summary {
            background: linear-gradient(135deg, #28a745, #20c997);
            color: white;
            border-radius: 10px;
            padding: 1rem;
            margin-bottom: 1rem;
        }
    </style>
</head>
<body>
    <!-- Navbar -->
    <nav class="navbar navbar-expand-lg navbar-dark fixed-top">
        <div class="container">
            <a class="navbar-brand" href="dashboard_cliente.jsp">
                <i class="fas fa-coffee"></i> CafePoints
            </a>
            <div class="navbar-nav ms-auto">
                <span class="navbar-text me-3">
                    Olá, <%= clienteLogado.getNome() %>! 
                    <span class="badge bg-warning text-dark ms-1">
                        <i class="fas fa-star"></i> <%= clienteLogado.getPontos() %> pontos
                    </span>
                </span>
                <a class="nav-link" href="dashboard_cliente.jsp">
                    <i class="fas fa-arrow-left"></i> Voltar
                </a>
                <a class="nav-link" href="cliente?acao=logout">
                    <i class="fas fa-sign-out-alt"></i> Sair
                </a>
            </div>
        </div>
    </nav>

    <div class="container main-container">
        <div class="row justify-content-center">
            <div class="col-12">
                <div class="card">
                    <div class="card-header">
                        <h4 class="mb-0">
                            <i class="fas fa-receipt"></i> Minhas Transações
                        </h4>
                        <small class="opacity-75">Histórico completo de suas compras</small>
                    </div>
                    <div class="card-body p-0">
                        <%
                            @SuppressWarnings("unchecked")
                            List<Transacao> transacoes = (List<Transacao>) request.getAttribute("transacoes");
                            
                            if (transacoes != null && !transacoes.isEmpty()) {
                                // Calcular totais
                                double totalCompras = 0;
                                int totalPontos = 0;
                                for (Transacao t : transacoes) {
                                    totalCompras += t.getValorCompra();
                                    totalPontos += t.getPontosGanhos();
                                }
                        %>
                        
                        <!-- Resumo Total -->
                        <div class="p-3">
                            <div class="row">
                                <div class="col-md-6">
                                    <div class="total-summary">
                                        <div class="d-flex justify-content-between align-items-center">
                                            <div>
                                                <h6 class="mb-0">Total em Compras</h6>
                                                <h4 class="mb-0">R$ <%= String.format("%.2f", totalCompras) %></h4>
                                            </div>
                                            <i class="fas fa-shopping-cart fa-2x opacity-50"></i>
                                        </div>
                                    </div>
                                </div>
                                <div class="col-md-6">
                                    <div class="total-summary" style="background: linear-gradient(135deg, #ffc107, #fd7e14);">
                                        <div class="d-flex justify-content-between align-items-center">
                                            <div>
                                                <h6 class="mb-0">Pontos Ganhos</h6>
                                                <h4 class="mb-0"><%= totalPontos %> pontos</h4>
                                            </div>
                                            <i class="fas fa-star fa-2x opacity-50"></i>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>

                        <!-- Tabela de Transações -->
                        <div class="table-responsive">
                            <table class="table table-hover">
                                <thead>
                                    <tr>
                                        <th><i class="fas fa-calendar-alt"></i> Data</th>
                                        <th><i class="fas fa-dollar-sign"></i> Valor</th>
                                        <th><i class="fas fa-star"></i> Pontos Ganhos</th>
                                        <th><i class="fas fa-user-tie"></i> Atendente</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <%
                                        DateTimeFormatter formatter = DateTimeFormatter.ofPattern("dd/MM/yyyy HH:mm");
                                        for (Transacao transacao : transacoes) {
                                    %>
                                    <tr>
                                        <td>
                                            <div class="d-flex align-items-center">
                                                <div class="bg-primary text-white rounded-circle d-flex align-items-center justify-content-center me-2" 
                                                     style="width: 35px; height: 35px; font-size: 0.8rem;">
                                                    <%= transacao.getData().getDayOfMonth() %>
                                                </div>
                                                <div>
                                                    <div><%= transacao.getData().format(formatter) %></div>
                                                    <small class="text-muted">ID: #<%= transacao.getId() %></small>
                                                </div>
                                            </div>
                                        </td>
                                        <td>
                                            <strong class="text-success">R$ <%= String.format("%.2f", transacao.getValorCompra()) %></strong>
                                        </td>
                                        <td>
                                            <span class="badge badge-points">
                                                <i class="fas fa-star"></i> +<%= transacao.getPontosGanhos() %> pontos
                                            </span>
                                        </td>
                                        <td>
                                            <span class="text-muted">
                                                <i class="fas fa-user-tie"></i> Atendente #<%= transacao.getAtendenteId() %>
                                            </span>
                                        </td>
                                    </tr>
                                    <%
                                        }
                                    %>
                                </tbody>
                            </table>
                        </div>
                        
                        <%
                            } else {
                        %>
                        <!-- Estado Vazio -->
                        <div class="empty-state">
                            <i class="fas fa-receipt"></i>
                            <h5>Nenhuma transação encontrada</h5>
                            <p class="mb-3">Você ainda não realizou compras em nosso café.</p>
                            <a href="dashboard_cliente.jsp" class="btn btn-outline-coffee">
                                <i class="fas fa-coffee"></i> Fazer primeira compra
                            </a>
                        </div>
                        <%
                            }
                        %>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>