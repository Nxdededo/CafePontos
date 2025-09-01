<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="br.com.cafepontos.model.Cliente" %>
<%@ page import="java.util.List" %>
<%@ page import="br.com.cafepontos.model.Transacao" %>
<%@ page import="br.com.cafepontos.model.Recompensa" %>
<%
    Cliente cliente = (Cliente) session.getAttribute("clienteLogado");
    if (cliente == null) {
        response.sendRedirect("login_cliente.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html lang="pt-br">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Dashboard - CafePoints</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
    <style>
        body {
            background: linear-gradient(135deg, #f8f9fa 0%, #e9ecef 100%);
            min-height: 100vh;
        }
        .navbar {
            background: linear-gradient(45deg, #8B4513, #A0522D) !important;
            box-shadow: 0 4px 6px rgba(0,0,0,0.1);
        }
        .points-card {
            background: linear-gradient(45deg, #FFD700, #FFA500);
            color: white;
            border-radius: 20px;
            border: none;
            box-shadow: 0 10px 30px rgba(255,215,0,0.3);
        }
        .stats-card {
            border: none;
            border-radius: 15px;
            box-shadow: 0 5px 15px rgba(0,0,0,0.1);
            transition: transform 0.3s ease;
        }
        .stats-card:hover {
            transform: translateY(-5px);
        }
        .btn-coffee {
            background: linear-gradient(45deg, #8B4513, #A0522D);
            border: none;
            color: white;
            border-radius: 25px;
        }
        .btn-coffee:hover {
            background: linear-gradient(45deg, #A0522D, #CD853F);
            color: white;
        }
        .reward-card {
            border: none;
            border-radius: 15px;
            box-shadow: 0 5px 15px rgba(0,0,0,0.1);
            transition: all 0.3s ease;
        }
        .reward-card:hover {
            transform: scale(1.02);
            box-shadow: 0 10px 25px rgba(0,0,0,0.15);
        }
        .activity-item {
            border-left: 4px solid #8B4513;
            padding-left: 15px;
            margin-bottom: 15px;
        }
    </style>
</head>
<body>
    <!-- Navbar -->
    <nav class="navbar navbar-expand-lg navbar-dark">
        <div class="container">
            <a class="navbar-brand" href="#">
                <i class="fas fa-coffee"></i> CafePoints
            </a>
            <div class="navbar-nav ms-auto">
                <span class="navbar-text me-3">
                    Olá, <%= cliente.getNome() %>!
                </span>
                <div class="nav-item dropdown">
                    <a class="nav-link dropdown-toggle" href="#" role="button" data-bs-toggle="dropdown">
                        <i class="fas fa-user"></i>
                    </a>
                    <ul class="dropdown-menu">
                        <li><a class="dropdown-item" href="perfil_cliente.jsp">
                            <i class="fas fa-user-edit"></i> Meu Perfil</a></li>
                        <li><a class="dropdown-item" href="recompensa?acao=meusResgates">
                            <i class="fas fa-gift"></i> Meus Resgates</a></li>
                        <li><hr class="dropdown-divider"></li>
                        <li><a class="dropdown-item" href="cliente?acao=logout">
                            <i class="fas fa-sign-out-alt"></i> Sair</a></li>
                    </ul>
                </div>
            </div>
        </div>
    </nav>

    <div class="container mt-4">
        <!-- Header com Pontos -->
        <div class="row mb-4">
            <div class="col-md-8">
                <div class="card points-card">
                    <div class="card-body text-center p-4">
                        <h2 class="mb-3">
                            <i class="fas fa-star"></i> Seus Pontos
                        </h2>
                        <h1 class="display-3 fw-bold mb-3"><%= cliente.getPontos() %></h1>
                        <p class="mb-0">Continue acumulando pontos a cada compra!</p>
                    </div>
                </div>
            </div>
            <div class="col-md-4">
                <div class="card stats-card h-100">
                    <div class="card-body text-center d-flex flex-column justify-content-center">
                        <i class="fas fa-calendar-alt text-primary mb-2" style="font-size: 2rem;"></i>
                        <h5>Membro desde</h5>
                        <p class="text-muted mb-0">
                            <%= cliente.getDataCadastro() != null ? 
                                cliente.getDataCadastro().format(java.time.format.DateTimeFormatter.ofPattern("dd/MM/yyyy")) : 
                                "Data não disponível" %>
                        </p>
                    </div>
                </div>
            </div>
        </div>

        <!-- Ações Rápidas -->
        <div class="row mb-4">
            <div class="col">
                <div class="card">
                    <div class="card-header bg-transparent">
                        <h5 class="mb-0">
                            <i class="fas fa-bolt"></i> Ações Rápidas
                        </h5>
                    </div>
                    <div class="card-body">
                        <div class="row g-3">
                            <div class="col-md-4">
                                <a href="recompensa?acao=listar" class="btn btn-coffee w-100">
                                    <i class="fas fa-gift"></i> Ver Recompensas
                                </a>
                            </div>
                            <div class="col-md-4">
                                <a href="transacao?acao=listarPorCliente&clienteId=<%= cliente.getId() %>" 
                                   class="btn btn-outline-secondary w-100">
                                    <i class="fas fa-history"></i> Meu Histórico
                                </a>
                            </div>
                            <div class="col-md-4">
                                <a href="recompensa?acao=meusResgates" class="btn btn-outline-success w-100">
                                    <i class="fas fa-check-circle"></i> Meus Resgates
                                </a>
                            </div>
                            <div class="col-md-3">
    							<a href="cliente?acao=ranking" class="btn btn-outline-info w-100">
        							<i class="fas fa-trophy"></i> Ver Ranking
    							</a>
							</div>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <!-- Recompensas Disponíveis -->
        <div class="row mb-4">
            <div class="col">
                <div class="card">
                    <div class="card-header bg-transparent d-flex justify-content-between align-items-center">
                        <h5 class="mb-0">
                            <i class="fas fa-gift"></i> Recompensas em Destaque
                        </h5>
                        <a href="recompensa?acao=listar" class="btn btn-sm btn-outline-primary">
                            Ver todas <i class="fas fa-arrow-right"></i>
                        </a>
                    </div>
                    <div class="card-body">
                        <div class="row g-3" id="recompensas-destaque">
                            <!-- Recompensas serão carregadas aqui via AJAX ou JSP -->
                            <div class="col-md-4">
                                <div class="card reward-card">
                                    <div class="card-body text-center">
                                        <i class="fas fa-coffee text-primary mb-3" style="font-size: 2rem;"></i>
                                        <h6>Café Expresso</h6>
                                        <p class="text-muted small">50 pontos</p>
                                        <% if (cliente.getPontos() >= 50) { %>
                                            <span class="badge bg-success">Disponível</span>
                                        <% } else { %>
                                            <span class="badge bg-secondary">
                                                Faltam <%= (50 - cliente.getPontos()) %> pontos
                                            </span>
                                        <% } %>
                                    </div>
                                </div>
                            </div>
                            <div class="col-md-4">
                                <div class="card reward-card">
                                    <div class="card-body text-center">
                                        <i class="fas fa-cookie-bite text-warning mb-3" style="font-size: 2rem;"></i>
                                        <h6>Cookie Artesanal</h6>
                                        <p class="text-muted small">80 pontos</p>
                                        <% if (cliente.getPontos() >= 80) { %>
                                            <span class="badge bg-success">Disponível</span>
                                        <% } else { %>
                                            <span class="badge bg-secondary">
                                                Faltam <%= (80 - cliente.getPontos()) %> pontos
                                            </span>
                                        <% } %>
                                    </div>
                                </div>
                            </div>
                            <div class="col-md-4">
                                <div class="card reward-card">
                                    <div class="card-body text-center">
                                        <i class="fas fa-birthday-cake text-danger mb-3" style="font-size: 2rem;"></i>
                                        <h6>Fatia de Bolo</h6>
                                        <p class="text-muted small">120 pontos</p>
                                        <% if (cliente.getPontos() >= 120) { %>
                                            <span class="badge bg-success">Disponível</span>
                                        <% } else { %>
                                            <span class="badge bg-secondary">
                                                Faltam <%= (120 - cliente.getPontos()) %> pontos
                                            </span>
                                        <% } %>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <!-- Atividade Recente -->
        <div class="row">
            <div class="col-md-12">
                <div class="card">
                    <div class="card-header bg-transparent">
                        <h5 class="mb-0">
                            <i class="fas fa-clock"></i> Atividade Recente
                        </h5>
                    </div>
                    <div class="card-body">
                        <div id="atividades-recentes">
                            <div class="activity-item">
                                <div class="d-flex justify-content-between align-items-center">
                                    <div>
                                        <h6 class="mb-1">Bem-vindo ao CafePoints!</h6>
                                        <p class="text-muted mb-0 small">
                                            <i class="fas fa-calendar"></i> Cadastro realizado
                                        </p>
                                    </div>
                                    <span class="badge bg-success">
                                        <i class="fas fa-user-plus"></i>
                                    </span>
                                </div>
                            </div>
                            
                            <!-- Placeholder para quando não há atividades -->
                            <div class="text-center text-muted py-4">
                                <i class="fas fa-shopping-cart mb-2" style="font-size: 2rem; opacity: 0.5;"></i>
                                <p>Faça sua primeira compra para começar a acumular pontos!</p>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <!-- Alertas -->
    <% if (request.getSession().getAttribute("mensagem") != null) { %>
        <div class="position-fixed top-0 start-50 translate-middle-x mt-3" style="z-index: 9999;">
            <div class="alert alert-success alert-dismissible fade show" role="alert">
                <i class="fas fa-check-circle"></i> <%= request.getSession().getAttribute("mensagem") %>
                <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
            </div>
        </div>
    <% request.getSession().removeAttribute("mensagem"); %>
        <div class="position-fixed top-0 start-50 translate-middle-x mt-3" style="z-index: 9999;">
            <div class="alert alert-success alert-dismissible fade show" role="alert">
                <i class="fas fa-check-circle"></i> <%= request.getAttribute("mensagem") %>
                <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
            </div>
        </div>
    <% } %>

    <% if (request.getSession().getAttribute("erro") != null) { %>
        <div class="position-fixed top-0 start-50 translate-middle-x mt-3" style="z-index: 9999;">
            <div class="alert alert-danger alert-dismissible fade show" role="alert">
                <i class="fas fa-exclamation-triangle"></i> <%= request.getSession().getAttribute("erro") %>
                <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
            </div>
        </div>
    <% request.getSession().removeAttribute("erro"); %>
        <div class="position-fixed top-0 start-50 translate-middle-x mt-3" style="z-index: 9999;">
            <div class="alert alert-danger alert-dismissible fade show" role="alert">
                <i class="fas fa-exclamation-triangle"></i> <%= request.getAttribute("erro") %>
                <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
            </div>
        </div>
    <% } %>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>

