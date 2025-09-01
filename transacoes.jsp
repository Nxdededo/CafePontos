<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="br.com.cafepontos.model.Atendente" %>
<%@ page import="br.com.cafepontos.model.Transacao" %>
<%@ page import="java.time.format.DateTimeFormatter" %>
<%
    Atendente atendenteLogado = (Atendente) session.getAttribute("atendenteLogado");
    if (atendenteLogado == null) {
        response.sendRedirect("login_atendente.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html lang="pt-br">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Transações - CafePoints Admin</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
    <style>
        body {
            background: linear-gradient(135deg, #2c3e50 0%, #34495e 100%);
            min-height: 100vh;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }
        .navbar {
            background: rgba(44, 62, 80, 0.95) !important;
            backdrop-filter: blur(10px);
            border-bottom: 2px solid #3498db;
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
            background: linear-gradient(135deg, #3498db, #2980b9);
            color: white;
            border-radius: 15px 15px 0 0 !important;
            padding: 1.5rem;
        }
        .stats-cards {
            margin-bottom: 2rem;
        }
        .stat-card {
            background: linear-gradient(135deg, #3498db, #2980b9);
            color: white;
            border-radius: 10px;
            padding: 1.5rem;
            margin-bottom: 1rem;
            position: relative;
            overflow: hidden;
        }
        .stat-card::before {
            content: '';
            position: absolute;
            top: 0;
            right: 0;
            width: 100px;
            height: 100px;
            background: rgba(255, 255, 255, 0.1);
            border-radius: 50%;
            transform: translate(30px, -30px);
        }
        .stat-card.success {
            background: linear-gradient(135deg, #27ae60, #229954);
        }
        .stat-card.warning {
            background: linear-gradient(135deg, #f39c12, #e67e22);
        }
        .stat-card.info {
            background: linear-gradient(135deg, #9b59b6, #8e44ad);
        }
        .table {
            margin-bottom: 0;
        }
        .table thead th {
            background: #f8f9fa;
            color: #2c3e50;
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
            background-color: rgba(52, 152, 219, 0.05);
        }
        .btn-outline-admin {
            color: #3498db;
            border-color: #3498db;
        }
        .btn-outline-admin:hover {
            background-color: #3498db;
            border-color: #3498db;
            color: white;
        }
        .search-box {
            position: relative;
            margin-bottom: 1rem;
        }
        .search-box input {
            padding-left: 2.5rem;
            border-radius: 25px;
            border: 1px solid #ddd;
        }
        .search-box .fas {
            position: absolute;
            left: 1rem;
            top: 50%;
            transform: translateY(-50%);
            color: #6c757d;
        }
        .filter-section {
            background: #f8f9fa;
            padding: 1rem;
            border-radius: 10px;
            margin-bottom: 1rem;
        }
        .pagination-wrapper {
            margin-top: 2rem;
            display: flex;
            justify-content: between;
            align-items: center;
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
        .transaction-id {
            font-family: 'Courier New', monospace;
            font-weight: bold;
            color: #3498db;
        }
        .badge-valor {
            background: linear-gradient(45deg, #27ae60, #229954);
            font-size: 0.9rem;
            padding: 0.5rem 0.8rem;
        }
        .badge-pontos {
            background: linear-gradient(45deg, #f39c12, #e67e22);
            font-size: 0.9rem;
            padding: 0.5rem 0.8rem;
        }
    </style>
</head>
<body>
    <!-- Navbar -->
    <nav class="navbar navbar-expand-lg navbar-dark fixed-top">
        <div class="container">
            <a class="navbar-brand" href="dashboard_atendente.jsp">
                <i class="fas fa-coffee"></i> CafePoints Admin
            </a>
            <div class="navbar-nav ms-auto">
                <span class="navbar-text me-3">
                    <i class="fas fa-user-tie"></i> <%= atendenteLogado.getNome() %>
                </span>
                <a class="nav-link" href="dashboard_atendente.jsp">
                    <i class="fas fa-arrow-left"></i> Voltar
                </a>
                <a class="nav-link" href="atendente?acao=logout">
                    <i class="fas fa-sign-out-alt"></i> Sair
                </a>
            </div>
        </div>
    </nav>

    <div class="container-fluid main-container">
        <%
            @SuppressWarnings("unchecked")
            List<Transacao> transacoes = (List<Transacao>) request.getAttribute("transacoes");
        %>
        
        <!-- Cards de Estatísticas -->
        <div class="stats-cards">
            <div class="row">
                <%
                    if (transacoes != null && !transacoes.isEmpty()) {
                        // Calcular estatísticas
                        double totalVendas = 0;
                        int totalPontos = 0;
                        int totalTransacoes = transacoes.size();
                        
                        for (Transacao t : transacoes) {
                            totalVendas += t.getValorCompra();
                            totalPontos += t.getPontosGanhos();
                        }
                        
                        double ticketMedio = totalVendas / totalTransacoes;
                %>
                <div class="col-lg-3 col-md-6">
                    <div class="stat-card">
                        <div class="d-flex justify-content-between align-items-center">
                            <div>
                                <h6 class="mb-0">Total de Transações</h6>
                                <h3 class="mb-0"><%= totalTransacoes %></h3>
                            </div>
                            <i class="fas fa-receipt fa-2x opacity-50"></i>
                        </div>
                    </div>
                </div>
                <div class="col-lg-3 col-md-6">
                    <div class="stat-card success">
                        <div class="d-flex justify-content-between align-items-center">
                            <div>
                                <h6 class="mb-0">Total em Vendas</h6>
                                <h3 class="mb-0">R$ <%= String.format("%.2f", totalVendas) %></h3>
                            </div>
                            <i class="fas fa-dollar-sign fa-2x opacity-50"></i>
                        </div>
                    </div>
                </div>
                <div class="col-lg-3 col-md-6">
                    <div class="stat-card warning">
                        <div class="d-flex justify-content-between align-items-center">
                            <div>
                                <h6 class="mb-0">Pontos Distribuídos</h6>
                                <h3 class="mb-0"><%= totalPontos %></h3>
                            </div>
                            <i class="fas fa-star fa-2x opacity-50"></i>
                        </div>
                    </div>
                </div>
                <div class="col-lg-3 col-md-6">
                    <div class="stat-card info">
                        <div class="d-flex justify-content-between align-items-center">
                            <div>
                                <h6 class="mb-0">Ticket Médio</h6>
                                <h3 class="mb-0">R$ <%= String.format("%.2f", ticketMedio) %></h3>
                            </div>
                            <i class="fas fa-chart-line fa-2x opacity-50"></i>
                        </div>
                    </div>
                </div>
                <%
                    }
                %>
            </div>
        </div>

        <!-- Card Principal -->
        <div class="row">
            <div class="col-12">
                <div class="card">
                    <div class="card-header">
                        <div class="d-flex justify-content-between align-items-center">
                            <div>
                                <h4 class="mb-0">
                                    <i class="fas fa-list-alt"></i> Histórico de Transações
                                </h4>
                                <small class="opacity-75">Gerencie e visualize todas as transações do sistema</small>
                            </div>
                            <div>
                                <button class="btn btn-light" onclick="exportarDados()">
                                    <i class="fas fa-download"></i> Exportar
                                </button>
                            </div>
                        </div>
                    </div>
                    <div class="card-body">
                        <!-- Seção de Filtros -->
                        <div class="filter-section">
                            <div class="row align-items-end">
                                <div class="col-md-4">
                                    <div class="search-box">
                                        <i class="fas fa-search"></i>
                                        <input type="text" class="form-control" id="searchInput" 
                                               placeholder="Buscar por ID, cliente ou atendente...">
                                    </div>
                                </div>
                                <div class="col-md-3">
                                    <label class="form-label">Data Início</label>
                                    <input type="date" class="form-control" id="dataInicio">
                                </div>
                                <div class="col-md-3">
                                    <label class="form-label">Data Fim</label>
                                    <input type="date" class="form-control" id="dataFim">
                                </div>
                                <div class="col-md-2">
                                    <button class="btn btn-outline-admin w-100" onclick="aplicarFiltros()">
                                        <i class="fas fa-filter"></i> Filtrar
                                    </button>
                                </div>
                            </div>
                        </div>

                        <%
                            if (transacoes != null && !transacoes.isEmpty()) {
                        %>
                        
                        <!-- Tabela de Transações -->
                        <div class="table-responsive">
                            <table class="table table-hover" id="transacoesTable">
                                <thead>
                                    <tr>
                                        <th>
                                            <i class="fas fa-hashtag"></i> ID
                                            <button class="btn btn-sm btn-link p-0 ms-1" onclick="sortTable(0)">
                                                <i class="fas fa-sort"></i>
                                            </button>
                                        </th>
                                        <th>
                                            <i class="fas fa-calendar-alt"></i> Data/Hora
                                            <button class="btn btn-sm btn-link p-0 ms-1" onclick="sortTable(1)">
                                                <i class="fas fa-sort"></i>
                                            </button>
                                        </th>
                                        <th>
                                            <i class="fas fa-user"></i> Cliente
                                        </th>
                                        <th>
                                            <i class="fas fa-dollar-sign"></i> Valor
                                            <button class="btn btn-sm btn-link p-0 ms-1" onclick="sortTable(3)">
                                                <i class="fas fa-sort"></i>
                                            </button>
                                        </th>
                                        <th>
                                            <i class="fas fa-star"></i> Pontos
                                        </th>
                                        <th>
                                            <i class="fas fa-user-tie"></i> Atendente
                                        </th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <%
                                        DateTimeFormatter formatter = DateTimeFormatter.ofPattern("dd/MM/yyyy HH:mm");
                                        for (Transacao transacao : transacoes) {
                                    %>
                                    <tr>
                                        <td>
                                            <span class="transaction-id">#<%= transacao.getId() %></span>
                                        </td>
                                        <td>
                                            <div>
                                                <strong><%= transacao.getData().format(DateTimeFormatter.ofPattern("dd/MM/yyyy")) %></strong><br>
                                                <small class="text-muted"><%= transacao.getData().format(DateTimeFormatter.ofPattern("HH:mm:ss")) %></small>
                                            </div>
                                        </td>
                                        <td>
                                            <div class="d-flex align-items-center">
                                                <div class="bg-info text-white rounded-circle d-flex align-items-center justify-content-center me-2" 
                                                     style="width: 35px; height: 35px;">
                                                    <i class="fas fa-user"></i>
                                                </div>
                                                <div>
                                                    <strong>ID: #<%= transacao.getClienteId() %></strong><br>
                                                    <small class="text-muted">Cliente</small>
                                                </div>
                                            </div>
                                        </td>
                                        <td>
                                            <span class="badge badge-valor">
                                                R$ <%= String.format("%.2f", transacao.getValorCompra()) %>
                                            </span>
                                        </td>
                                        <td>
                                            <span class="badge badge-pontos">
                                                <i class="fas fa-star"></i> +<%= transacao.getPontosGanhos() %>
                                            </span>
                                        </td>
                                        <td>
                                            <div class="text-center">
                                                <i class="fas fa-user-tie text-primary"></i><br>
                                                <small>ID: #<%= transacao.getAtendenteId() %></small>
                                            </div>
                                        </td>
                                    </tr>
                                    <%
                                        }
                                    %>
                                </tbody>
                            </table>
                        </div>
                        
                        <!-- Paginação -->
                        <div class="pagination-wrapper">
                            <div class="d-flex justify-content-between w-100 align-items-center">
                                <small class="text-muted">
                                    Mostrando <%= transacoes.size() %> transações
                                </small>
                                <nav>
                                    <ul class="pagination mb-0">
                                        <li class="page-item disabled">
                                            <span class="page-link">Anterior</span>
                                        </li>
                                        <li class="page-item active">
                                            <span class="page-link">1</span>
                                        </li>
                                        <li class="page-item disabled">
                                            <span class="page-link">Próximo</span>
                                        </li>
                                    </ul>
                                </nav>
                            </div>
                        </div>
                        
                        <%
                            } else {
                        %>
                        <!-- Estado Vazio -->
                        <div class="empty-state">
                            <i class="fas fa-receipt"></i>
                            <h5>Nenhuma transação encontrada</h5>
                            <p class="mb-3">Ainda não há transações registradas no sistema.</p>
                            <a href="dashboard_atendente.jsp" class="btn btn-outline-admin">
                                <i class="fas fa-plus"></i> Registrar Nova Transação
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
    <script>
        // Função de busca
        document.getElementById('searchInput').addEventListener('input', function() {
            const searchTerm = this.value.toLowerCase();
            const rows = document.querySelectorAll('#transacoesTable tbody tr');
            
            rows.forEach(row => {
                const text = row.textContent.toLowerCase();
                row.style.display = text.includes(searchTerm) ? '' : 'none';
            });
        });
        
        // Função de ordenação
        function sortTable(columnIndex) {
            const table = document.getElementById('transacoesTable');
            const tbody = table.querySelector('tbody');
            const rows = Array.from(tbody.querySelectorAll('tr'));
            
            rows.sort((a, b) => {
                const aValue = a.children[columnIndex].textContent.trim();
                const bValue = b.children[columnIndex].textContent.trim();
                
                // Se for coluna de valor, converter para número
                if (columnIndex === 3) {
                    return parseFloat(bValue.replace('R$ ', '').replace(',', '.')) - 
                           parseFloat(aValue.replace('R$ ', '').replace(',', '.'));
                }
                
                // Se for coluna de ID, converter para número
                if (columnIndex === 0) {
                    return parseInt(bValue.replace('#', '')) - parseInt(aValue.replace('#', ''));
                }
                
                return aValue.localeCompare(bValue);
            });
            
            // Reordenar as linhas
            rows.forEach(row => tbody.appendChild(row));
        }
        
        // Função para aplicar filtros
        function aplicarFiltros() {
            const dataInicio = document.getElementById('dataInicio').value;
            const dataFim = document.getElementById('dataFim').value;
            
            if (dataInicio && dataFim) {
                // Aqui você implementaria a lógica de filtro por data
                // Por simplificação, apenas mostra um alert
                alert('Filtros aplicados: ' + dataInicio + ' até ' + dataFim);
            }
        }
        
        // Função para exportar dados
        function exportarDados() {
            alert('Funcionalidade de exportação em desenvolvimento');
        }
    </script>
</body>
</html>