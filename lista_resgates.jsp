<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List"%>
<%@ page import="br.com.cafepontos.model.Resgate"%>
<%@ page import="br.com.cafepontos.model.Atendente"%>
<%@ page import="java.time.format.DateTimeFormatter"%>
<!DOCTYPE html>
<html lang="pt-BR">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Lista de Resgates - CafePoints</title>
    <link href="https://cdnjs.cloudflare.com/ajax/libs/bootstrap/5.3.0/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet">
    <style>
        :root {
            --primary-color: #8B4513;
            --secondary-color: #D2691E;
            --accent-color: #F4A460;
            --background-color: #FFF8DC;
            --text-color: #5D4037;
        }

        body {
            background: linear-gradient(135deg, var(--background-color) 0%, #F5E6D3 100%);
            min-height: 100vh;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            color: var(--text-color);
        }

        .navbar {
            background: linear-gradient(135deg, var(--primary-color) 0%, var(--secondary-color) 100%);
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
        }

        .navbar-brand {
            font-weight: bold;
            font-size: 1.5rem;
        }

        .container {
            margin-top: 2rem;
        }

        .page-header {
            text-align: center;
            margin-bottom: 2rem;
        }

        .page-header h1 {
            color: var(--primary-color);
            font-weight: bold;
            margin-bottom: 0.5rem;
        }

        .page-header p {
            color: var(--text-color);
            font-size: 1.1rem;
        }

        .card {
            border: none;
            border-radius: 15px;
            box-shadow: 0 8px 25px rgba(0,0,0,0.1);
            margin-bottom: 1.5rem;
            overflow: hidden;
            transition: transform 0.3s ease;
        }

        .card:hover {
            transform: translateY(-5px);
        }

        .card-header {
            background: linear-gradient(135deg, var(--primary-color) 0%, var(--secondary-color) 100%);
            color: white;
            border: none;
            padding: 1rem 1.5rem;
        }

        .card-body {
            padding: 1.5rem;
            background: white;
        }

        .table {
            margin-bottom: 0;
        }

        .table th {
            background-color: var(--accent-color);
            color: var(--primary-color);
            font-weight: 600;
            border: none;
            padding: 1rem;
        }

        .table td {
            padding: 1rem;
            vertical-align: middle;
            border-color: #E0E0E0;
        }

        .table tbody tr:hover {
            background-color: rgba(244, 164, 96, 0.1);
        }

        .btn-custom {
            border-radius: 25px;
            padding: 0.5rem 1.5rem;
            font-weight: 600;
            transition: all 0.3s ease;
            border: none;
        }

        .btn-success {
            background: linear-gradient(135deg, #28a745 0%, #20c997 100%);
        }

        .btn-success:hover {
            background: linear-gradient(135deg, #218838 0%, #1e7e34 100%);
            transform: translateY(-2px);
        }

        .btn-secondary {
            background: linear-gradient(135deg, #6c757d 0%, #5a6268 100%);
        }

        .btn-secondary:hover {
            background: linear-gradient(135deg, #5a6268 0%, #495057 100%);
            transform: translateY(-2px);
        }

        .btn-primary {
            background: linear-gradient(135deg, var(--primary-color) 0%, var(--secondary-color) 100%);
        }

        .btn-primary:hover {
            background: linear-gradient(135deg, #7a3e12 0%, #b8551a 100%);
            transform: translateY(-2px);
        }

        .status-badge {
            padding: 0.5rem 1rem;
            border-radius: 20px;
            font-weight: 600;
            font-size: 0.85rem;
        }

        .status-pendente {
            background-color: #fff3cd;
            color: #856404;
            border: 1px solid #ffeaa7;
        }

        .status-aprovado {
            background-color: #d1edff;
            color: #0c5460;
            border: 1px solid #b8daff;
        }

        .empty-state {
            text-align: center;
            padding: 3rem;
            color: var(--text-color);
        }

        .empty-state i {
            font-size: 4rem;
            color: var(--accent-color);
            margin-bottom: 1rem;
        }

        .actions-col {
            min-width: 150px;
        }

        .resgate-info {
            display: flex;
            flex-direction: column;
            gap: 0.25rem;
        }

        .resgate-id {
            font-weight: 600;
            color: var(--primary-color);
        }

        .resgate-data {
            font-size: 0.9rem;
            color: #6c757d;
        }

        @media (max-width: 768px) {
            .table-responsive {
                font-size: 0.9rem;
            }
            
            .btn-custom {
                padding: 0.4rem 1rem;
                font-size: 0.9rem;
            }
        }
    </style>
</head>
<body>
    <!-- Navbar -->
    <nav class="navbar navbar-expand-lg navbar-dark">
        <div class="container">
            <a class="navbar-brand" href="dashboard_atendente.jsp">
                <i class="fas fa-coffee me-2"></i>CafePoints
            </a>
            
            <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
                <span class="navbar-toggler-icon"></span>
            </button>
            
            <div class="collapse navbar-collapse" id="navbarNav">
                <ul class="navbar-nav me-auto">
                    <li class="nav-item">
                        <a class="nav-link" href="dashboard_atendente.jsp">
                            <i class="fas fa-home me-1"></i>Dashboard
                        </a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="recompensa?acao=listar">
                            <i class="fas fa-gift me-1"></i>Recompensas
                        </a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link active" href="recompensa?acao=listarResgates">
                            <i class="fas fa-list-check me-1"></i>Resgates
                        </a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="transacao?acao=listarTodas">
                            <i class="fas fa-receipt me-1"></i>Transações
                        </a>
                    </li>
                </ul>
                
                <ul class="navbar-nav">
                    <%
                        Atendente atendenteLogado = (Atendente) session.getAttribute("atendenteLogado");
                        if (atendenteLogado != null) {
                    %>
                    <li class="nav-item dropdown">
                        <a class="nav-link dropdown-toggle" href="#" role="button" data-bs-toggle="dropdown">
                            <i class="fas fa-user-circle me-1"></i><%= atendenteLogado.getNome() %>
                        </a>
                        <ul class="dropdown-menu">
                            <li><a class="dropdown-item" href="atendente?acao=logout">
                                <i class="fas fa-sign-out-alt me-1"></i>Sair
                            </a></li>
                        </ul>
                    </li>
                    <% } %>
                </ul>
            </div>
        </div>
    </nav>

    <div class="container">
        <!-- Header da Página -->
        <div class="page-header">
            <h1><i class="fas fa-list-check me-2"></i>Lista de Resgates</h1>
            <p>Gerencie os resgates de recompensas solicitados pelos clientes</p>
        </div>

        <!-- Mensagens de Feedback -->
        <%
            String mensagem = (String) request.getAttribute("mensagem");
            String erro = (String) request.getAttribute("erro");
            
            if (mensagem != null && !mensagem.trim().isEmpty()) {
        %>
        <div class="alert alert-success alert-dismissible fade show" role="alert">
            <i class="fas fa-check-circle me-2"></i><%= mensagem %>
            <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
        </div>
        <% } %>

        <% if (erro != null && !erro.trim().isEmpty()) { %>
        <div class="alert alert-danger alert-dismissible fade show" role="alert">
            <i class="fas fa-exclamation-triangle me-2"></i><%= erro %>
            <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
        </div>
        <% } %>

        <!-- Card com Lista de Resgates -->
        <div class="card">
            <div class="card-header">
                <h5 class="mb-0">
                    <i class="fas fa-clipboard-list me-2"></i>Resgates Solicitados
                </h5>
            </div>
            <div class="card-body p-0">
                <%
                    @SuppressWarnings("unchecked")
                    List<Resgate> resgates = (List<Resgate>) request.getAttribute("resgates");
                    
                    if (resgates != null && !resgates.isEmpty()) {
                        DateTimeFormatter formatter = DateTimeFormatter.ofPattern("dd/MM/yyyy HH:mm");
                %>
                
                <div class="table-responsive">
                    <table class="table table-hover mb-0">
                        <thead>
                            <tr>
                                <th><i class="fas fa-hashtag me-1"></i>ID</th>
                                <th><i class="fas fa-calendar me-1"></i>Data/Hora</th>
                                <th><i class="fas fa-user me-1"></i>Cliente ID</th>
                                <th><i class="fas fa-gift me-1"></i>Recompensa ID</th>
                                <th><i class="fas fa-info-circle me-1"></i>Status</th>
                                <th class="actions-col"><i class="fas fa-cogs me-1"></i>Ações</th>
                            </tr>
                        </thead>
                        <tbody>
                            <% for (Resgate resgate : resgates) { %>
                            <tr>
                                <td>
                                    <div class="resgate-info">
                                        <span class="resgate-id">#<%= resgate.getId() %></span>
                                    </div>
                                </td>
                                <td>
                                    <div class="resgate-info">
                                        <span><%= resgate.getData().format(formatter) %></span>
                                        <small class="resgate-data">
                                            <%= resgate.getData().format(DateTimeFormatter.ofPattern("EEEE", new java.util.Locale("pt", "BR"))) %>
                                        </small>
                                    </div>
                                </td>
                                <td>
                                    <i class="fas fa-user-circle me-1 text-muted"></i>
                                    <%= resgate.getClienteId() %>
                                </td>
                                <td>
                                    <i class="fas fa-gift me-1 text-muted"></i>
                                    <%= resgate.getRecompensaId() %>
                                </td>
                                <td>
                                    <% if (resgate.isAprovado()) { %>
                                        <span class="status-badge status-aprovado">
                                            <i class="fas fa-check-circle me-1"></i>Aprovado
                                        </span>
                                    <% } else { %>
                                        <span class="status-badge status-pendente">
                                            <i class="fas fa-clock me-1"></i>Pendente
                                        </span>
                                    <% } %>
                                </td>
                                <td>
                                    <% if (!resgate.isAprovado()) { %>
                                        <form method="post" action="recompensa" style="display: inline;">
                                            <input type="hidden" name="acao" value="aprovarResgate">
                                            <input type="hidden" name="resgateId" value="<%= resgate.getId() %>">
                                            <button type="submit" class="btn btn-success btn-custom btn-sm" 
                                                    onclick="return confirm('Confirmar aprovação do resgate?')">
                                                <i class="fas fa-check me-1"></i>Aprovar
                                            </button>
                                        </form>
                                    <% } else { %>
                                        <button type="button" class="btn btn-secondary btn-custom btn-sm" disabled>
                                            <i class="fas fa-check-circle me-1"></i>Aprovado
                                        </button>
                                    <% } %>
                                </td>
                            </tr>
                            <% } %>
                        </tbody>
                    </table>
                </div>
                
                <% } else { %>
                
                <div class="empty-state">
                    <i class="fas fa-inbox"></i>
                    <h4>Nenhum resgate encontrado</h4>
                    <p>Não há resgates solicitados no momento.</p>
                    <a href="dashboard_atendente.jsp" class="btn btn-primary btn-custom">
                        <i class="fas fa-arrow-left me-2"></i>Voltar ao Dashboard
                    </a>
                </div>
                
                <% } %>
            </div>
        </div>

        <!-- Botões de Ação -->
        <div class="text-center mt-4">
            <a href="dashboard_atendente.jsp" class="btn btn-secondary btn-custom me-2">
                <i class="fas fa-arrow-left me-2"></i>Voltar ao Dashboard
            </a>
            <a href="recompensa?acao=listar" class="btn btn-primary btn-custom">
                <i class="fas fa-gift me-2"></i>Gerenciar Recompensas
            </a>
        </div>
    </div>

    <!-- Scripts -->
    <script src="https://cdnjs.cloudflare.com/ajax/libs/bootstrap/5.3.0/js/bootstrap.bundle.min.js"></script>
    
    <script>
        // Auto-dismiss alerts after 5 seconds
        document.addEventListener('DOMContentLoaded', function() {
            const alerts = document.querySelectorAll('.alert');
            alerts.forEach(function(alert) {
                setTimeout(function() {
                    if (alert.classList.contains('show')) {
                        bootstrap.Alert.getOrCreateInstance(alert).close();
                    }
                }, 5000);
            });
        });

        // Smooth scroll for anchor links
        document.querySelectorAll('a[href^="#"]').forEach(anchor => {
            anchor.addEventListener('click', function (e) {
                e.preventDefault();
                const target = document.querySelector(this.getAttribute('href'));
                if (target) {
                    target.scrollIntoView({
                        behavior: 'smooth'
                    });
                }
            });
        });

        // Add loading state to buttons
        document.querySelectorAll('form').forEach(form => {
            form.addEventListener('submit', function() {
                const submitBtn = this.querySelector('button[type="submit"]');
                if (submitBtn) {
                    submitBtn.disabled = true;
                    const originalText = submitBtn.innerHTML;
                    submitBtn.innerHTML = '<i class="fas fa-spinner fa-spin me-1"></i>Processando...';
                    
                    // Re-enable after 3 seconds in case of error
                    setTimeout(() => {
                        submitBtn.disabled = false;
                        submitBtn.innerHTML = originalText;
                    }, 3000);
                }
            });
        });
    </script>
</body>
</html>