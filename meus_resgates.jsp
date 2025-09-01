<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="br.com.cafepontos.model.Cliente" %>
<%@ page import="br.com.cafepontos.model.Resgate" %>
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
    <title>Meus Resgates - CafePoints</title>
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
        .resgate-card {
            border: 1px solid #dee2e6;
            border-radius: 10px;
            margin-bottom: 1rem;
            transition: all 0.3s ease;
        }
        .resgate-card:hover {
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(0, 0, 0, 0.1);
        }
        .status-badge {
            position: absolute;
            top: 15px;
            right: 15px;
            z-index: 1;
        }
        .badge-aprovado {
            background: linear-gradient(45deg, #28a745, #20c997);
            color: white;
        }
        .badge-pendente {
            background: linear-gradient(45deg, #ffc107, #fd7e14);
            color: white;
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
        .btn-outline-coffee {
            color: #6f4e37;
            border-color: #6f4e37;
        }
        .btn-outline-coffee:hover {
            background-color: #6f4e37;
            border-color: #6f4e37;
            color: white;
        }
        .recompensa-icon {
            width: 60px;
            height: 60px;
            background: linear-gradient(135deg, #6f4e37, #8b5a3c);
            color: white;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content-center;
            font-size: 1.5rem;
        }
        .filter-tabs {
            margin-bottom: 2rem;
        }
        .nav-pills .nav-link {
            color: #6f4e37;
            border-radius: 20px;
            margin-right: 0.5rem;
        }
        .nav-pills .nav-link.active {
            background-color: #6f4e37;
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
                            <i class="fas fa-gift"></i> Meus Resgates
                        </h4>
                        <small class="opacity-75">Acompanhe o status dos seus resgates de recompensas</small>
                    </div>
                    <div class="card-body">
                        <!-- Filtros -->
                        <div class="filter-tabs">
                            <ul class="nav nav-pills justify-content-center" id="statusFilter">
                                <li class="nav-item">
                                    <a class="nav-link active" href="#" data-filter="all">
                                        <i class="fas fa-list"></i> Todos
                                    </a>
                                </li>
                                <li class="nav-item">
                                    <a class="nav-link" href="#" data-filter="aprovado">
                                        <i class="fas fa-check-circle"></i> Aprovados
                                    </a>
                                </li>
                                <li class="nav-item">
                                    <a class="nav-link" href="#" data-filter="pendente">
                                        <i class="fas fa-clock"></i> Pendentes
                                    </a>
                                </li>
                            </ul>
                        </div>

                        <%
                            @SuppressWarnings("unchecked")
                            List<Resgate> resgates = (List<Resgate>) request.getAttribute("resgates");
                            
                            if (resgates != null && !resgates.isEmpty()) {
                                DateTimeFormatter formatter = DateTimeFormatter.ofPattern("dd/MM/yyyy HH:mm");
                        %>
                        
                        <!-- Lista de Resgates -->
                        <div id="resgatesList">
                            <%
                                for (Resgate resgate : resgates) {
                                    String statusClass = resgate.isAprovado() ? "aprovado" : "pendente";
                                    String statusText = resgate.isAprovado() ? "Aprovado" : "Pendente";
                                    String statusIcon = resgate.isAprovado() ? "fa-check-circle" : "fa-clock";
                                    String badgeClass = resgate.isAprovado() ? "badge-aprovado" : "badge-pendente";
                            %>
                            <div class="resgate-card p-3 position-relative" data-status="<%= statusClass %>">
                                <!-- Status Badge -->
                                <span class="badge <%= badgeClass %> status-badge px-3 py-2">
                                    <i class="fas <%= statusIcon %>"></i> <%= statusText %>
                                </span>
                                
                                <div class="row align-items-center">
                                    <div class="col-md-2 text-center">
                                        <div class="recompensa-icon">
                                            <i class="fas fa-gift"></i>
                                        </div>
                                    </div>
                                    <div class="col-md-6">
                                        <h6 class="mb-1">Recompensa ID: #<%= resgate.getRecompensaId() %></h6>
                                        <p class="text-muted mb-1">
                                            <i class="fas fa-calendar-alt"></i> 
                                            Solicitado em: <%= resgate.getData().format(formatter) %>
                                        </p>
                                        <small class="text-muted">
                                            <i class="fas fa-hashtag"></i> Resgate #<%= resgate.getId() %>
                                        </small>
                                    </div>
                                    <div class="col-md-4 text-end">
                                        <% if (resgate.isAprovado()) { %>
                                            <div class="alert alert-success mb-0 py-2">
                                                <i class="fas fa-check-circle"></i>
                                                <strong>Liberado!</strong><br>
                                                <small>Retire no balcão</small>
                                            </div>
                                        <% } else { %>
                                            <div class="alert alert-warning mb-0 py-2">
                                                <i class="fas fa-hourglass-half"></i>
                                                <strong>Em análise</strong><br>
                                                <small>Aguarde aprovação</small>
                                            </div>
                                        <% } %>
                                    </div>
                                </div>
                                
                                <!-- Timeline -->
                                <div class="mt-3">
                                    <div class="d-flex align-items-center">
                                        <div class="timeline-step completed">
                                            <i class="fas fa-shopping-cart"></i>
                                        </div>
                                        <div class="timeline-line completed"></div>
                                        <div class="timeline-step <%= resgate.isAprovado() ? "completed" : "pending" %>">
                                            <i class="fas fa-check"></i>
                                        </div>
                                        <div class="timeline-line <%= resgate.isAprovado() ? "completed" : "pending" %>"></div>
                                        <div class="timeline-step <%= resgate.isAprovado() ? "completed" : "pending" %>">
                                            <i class="fas fa-gift"></i>
                                        </div>
                                    </div>
                                    <div class="d-flex justify-content-between mt-1">
                                        <small class="text-muted">Solicitado</small>
                                        <small class="text-muted">Aprovado</small>
                                        <small class="text-muted">Retirar</small>
                                    </div>
                                </div>
                            </div>
                            <%
                                }
                            %>
                        </div>
                        
                        <%
                            } else {
                        %>
                        <!-- Estado Vazio -->
                        <div class="empty-state">
                            <i class="fas fa-gift"></i>
                            <h5>Nenhum resgate encontrado</h5>
                            <p class="mb-3">Você ainda não resgatou nenhuma recompensa.</p>
                            <a href="recompensa?acao=listar" class="btn btn-outline-coffee">
                                <i class="fas fa-search"></i> Ver Recompensas Disponíveis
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

    <style>
        /* Timeline Styles */
        .timeline-step {
            width: 30px;
            height: 30px;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 0.8rem;
            border: 2px solid #dee2e6;
            background: white;
            color: #6c757d;
        }
        .timeline-step.completed {
            background: #28a745;
            border-color: #28a745;
            color: white;
        }
        .timeline-step.pending {
            background: #ffc107;
            border-color: #ffc107;
            color: white;
        }
        .timeline-line {
            flex: 1;
            height: 2px;
            background: #dee2e6;
            margin: 0 10px;
        }
        .timeline-line.completed {
            background: #28a745;
        }
        .timeline-line.pending {
            background: #ffc107;
        }
    </style>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
    <script>
        // Filtros
        document.addEventListener('DOMContentLoaded', function() {
            const filterLinks = document.querySelectorAll('#statusFilter .nav-link');
            const resgateCards = document.querySelectorAll('.resgate-card');
            
            filterLinks.forEach(link => {
                link.addEventListener('click', function(e) {
                    e.preventDefault();
                    
                    // Remove active class from all links
                    filterLinks.forEach(l => l.classList.remove('active'));
                    // Add active class to clicked link
                    this.classList.add('active');
                    
                    const filter = this.getAttribute('data-filter');
                    
                    resgateCards.forEach(card => {
                        if (filter === 'all' || card.getAttribute('data-status') === filter) {
                            card.style.display = 'block';
                        } else {
                            card.style.display = 'none';
                        }
                    });
                });
            });
        });
    </script>
</body>
</html>