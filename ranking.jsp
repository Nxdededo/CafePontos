<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="br.com.cafepontos.model.Cliente" %>
<%@ page import="java.util.List" %>
<%
    List<Cliente> top10 = (List<Cliente>) request.getAttribute("top10");
    Cliente clienteLogado = (Cliente) session.getAttribute("clienteLogado");
    Integer posicaoCliente = (Integer) request.getAttribute("posicaoCliente");
    Integer totalClientes = (Integer) request.getAttribute("totalClientes");
%>
<!DOCTYPE html>
<html lang="pt-br">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Ranking - CafePoints</title>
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
        .ranking-card {
            border: none;
            border-radius: 20px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.1);
            overflow: hidden;
        }
        .podium-card {
            background: linear-gradient(135deg, #FFD700, #FFA500);
            color: white;
            border-radius: 20px;
            margin-bottom: 20px;
        }
        .podium-silver {
            background: linear-gradient(135deg, #C0C0C0, #A8A8A8);
        }
        .podium-bronze {
            background: linear-gradient(135deg, #CD7F32, #B8860B);
        }
        .position-badge {
            width: 50px;
            height: 50px;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            font-weight: bold;
            font-size: 1.2rem;
            margin-right: 15px;
        }
        .position-1 { background: linear-gradient(45deg, #FFD700, #FFA500); color: white; }
        .position-2 { background: linear-gradient(45deg, #C0C0C0, #A8A8A8); color: white; }
        .position-3 { background: linear-gradient(45deg, #CD7F32, #B8860B); color: white; }
        .position-other { background: linear-gradient(45deg, #6c757d, #495057); color: white; }
        
        .client-position-card {
            border: 3px solid #FFD700;
            background: linear-gradient(135deg, #FFF8DC, #FFFACD);
            animation: glow 2s ease-in-out infinite alternate;
        }
        
        @keyframes glow {
            from { box-shadow: 0 0 10px rgba(255, 215, 0, 0.3); }
            to { box-shadow: 0 0 20px rgba(255, 215, 0, 0.6); }
        }
        
        .trophy-icon {
            font-size: 2rem;
            margin-bottom: 10px;
        }
        
        .stats-container {
            background: white;
            border-radius: 15px;
            padding: 20px;
            margin-bottom: 30px;
            box-shadow: 0 5px 15px rgba(0,0,0,0.1);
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
    </style>
</head>
<body>
    <!-- Navbar -->
    <nav class="navbar navbar-expand-lg navbar-dark">
        <div class="container">
            <a class="navbar-brand" href="cliente?acao=dashboard">
                <i class="fas fa-coffee"></i> CafePoints
            </a>
            <div class="navbar-nav ms-auto">
                <% if (clienteLogado != null) { %>
                    <span class="navbar-text me-3">
                        <i class="fas fa-star"></i> <%= clienteLogado.getPontos() %> pontos
                    </span>
                    <div class="nav-item dropdown">
                        <a class="nav-link dropdown-toggle" href="#" role="button" data-bs-toggle="dropdown">
                            <i class="fas fa-user"></i> <%= clienteLogado.getNome() %>
                        </a>
                        <ul class="dropdown-menu">
                            <li><a class="dropdown-item" href="dashboard_cliente.jsp">
                                <i class="fas fa-home"></i> Dashboard</a></li>
                            <li><a class="dropdown-item" href="recompensa?acao=listar">
                                <i class="fas fa-gift"></i> Recompensas</a></li>
                            <li><hr class="dropdown-divider"></li>
                            <li><a class="dropdown-item" href="cliente?acao=logout">
                                <i class="fas fa-sign-out-alt"></i> Sair</a></li>
                        </ul>
                    </div>
                <% } else { %>
                    <a class="nav-link" href="login_cliente.jsp">
                        <i class="fas fa-sign-in-alt"></i> Login
                    </a>
                <% } %>
            </div>
        </div>
    </nav>

    <div class="container mt-4">
        <!-- Header -->
        <div class="row mb-4">
            <div class="col">
                <div class="text-center">
                    <h1 class="display-4 mb-3">
                        <i class="fas fa-trophy text-warning"></i> 
                        Ranking CafePoints
                    </h1>
                    <p class="lead text-muted">
                        Os maiores colecionadores de pontos da nossa cafeteria
                    </p>
                </div>
            </div>
        </div>

        <!-- Estatísticas -->
        <div class="stats-container">
            <div class="row text-center">
                <div class="col-md-4">
                    <i class="fas fa-users text-primary" style="font-size: 2rem;"></i>
                    <h4 class="mt-2"><%= totalClientes != null ? totalClientes : 0 %></h4>
                    <p class="text-muted">Clientes Cadastrados</p>
                </div>
                <div class="col-md-4">
                    <i class="fas fa-star text-warning" style="font-size: 2rem;"></i>
                    <h4 class="mt-2">
                        <%= top10 != null && !top10.isEmpty() ? top10.get(0).getPontos() : 0 %>
                    </h4>
                    <p class="text-muted">Pontos do Líder</p>
                </div>
                <div class="col-md-4">
                    <i class="fas fa-award text-success" style="font-size: 2rem;"></i>
                    <h4 class="mt-2">Top 10</h4>
                    <p class="text-muted">Melhores Clientes</p>
                </div>
            </div>
        </div>

        <!-- Pódio (Top 3) -->
        <% if (top10 != null && top10.size() >= 3) { %>
        <div class="row mb-4">
            <!-- 2º Lugar -->
            <div class="col-md-4">
                <div class="card podium-card podium-silver">
                    <div class="card-body text-center py-4">
                        <div class="trophy-icon">
                            <i class="fas fa-medal"></i>
                        </div>
                        <h3 class="mb-2">#2</h3>
                        <h5><%= top10.get(1).getNome() %></h5>
                        <p class="mb-0">
                            <i class="fas fa-star"></i> <%= top10.get(1).getPontos() %> pontos
                        </p>
                    </div>
                </div>
            </div>
            
            <!-- 1º Lugar -->
            <div class="col-md-4">
                <div class="card podium-card">
                    <div class="card-body text-center py-5">
                        <div class="trophy-icon">
                            <i class="fas fa-trophy"></i>
                        </div>
                        <h2 class="mb-2">👑 #1</h2>
                        <h4><%= top10.get(0).getNome() %></h4>
                        <p class="mb-0 h5">
                            <i class="fas fa-star"></i> <%= top10.get(0).getPontos() %> pontos
                        </p>
                    </div>
                </div>
            </div>
            
            <!-- 3º Lugar -->
            <div class="col-md-4">
                <div class="card podium-card podium-bronze">
                    <div class="card-body text-center py-4">
                        <div class="trophy-icon">
                            <i class="fas fa-medal"></i>
                        </div>
                        <h3 class="mb-2">#3</h3>
                        <h5><%= top10.get(2).getNome() %></h5>
                        <p class="mb-0">
                            <i class="fas fa-star"></i> <%= top10.get(2).getPontos() %> pontos
                        </p>
                    </div>
                </div>
            </div>
        </div>
        <% } %>

        <!-- Sua Posição (se logado e não está no top 10) -->
        <% if (clienteLogado != null && posicaoCliente != null && posicaoCliente > 10) { %>
        <div class="row mb-4">
            <div class="col">
                <div class="card client-position-card">
                    <div class="card-header bg-transparent">
                        <h5 class="mb-0 text-center">
                            <i class="fas fa-user-circle"></i> Sua Posição no Ranking
                        </h5>
                    </div>
                    <div class="card-body">
                        <div class="row align-items-center">
                            <div class="col-auto">
                                <div class="position-badge position-other">
                                    #<%= posicaoCliente %>
                                </div>
                            </div>
                            <div class="col">
                                <h5 class="mb-1"><%= clienteLogado.getNome() %></h5>
                                <p class="mb-0 text-muted">
                                    <i class="fas fa-star text-warning"></i> <%= clienteLogado.getPontos() %> pontos
                                </p>
                            </div>
                            <div class="col-auto">
                                <div class="text-end">
                                    <p class="mb-0 small text-muted">
                                        <%= totalClientes - posicaoCliente %> posições acima de você
                                    </p>
                                    <% if (top10 != null && !top10.isEmpty()) { %>
                                        <p class="mb-0 small">
                                            <strong><%= top10.get(0).getPontos() - clienteLogado.getPontos() %></strong> 
                                            pontos para o 1º lugar
                                        </p>
                                    <% } %>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
        <% } %>

        <!-- Top 10 Completo -->
        <div class="row">
            <div class="col">
                <div class="card ranking-card">
                    <div class="card-header bg-transparent">
                        <h5 class="mb-0">
                            <i class="fas fa-list-ol"></i> Top 10 Clientes
                        </h5>
                    </div>
                    <div class="card-body p-0">
                        <% if (top10 != null && !top10.isEmpty()) { %>
                            <% for (int i = 0; i < top10.size(); i++) { 
                                Cliente cliente = top10.get(i);
                                int posicao = i + 1;
                                String badgeClass = "";
                                if (posicao == 1) badgeClass = "position-1";
                                else if (posicao == 2) badgeClass = "position-2";
                                else if (posicao == 3) badgeClass = "position-3";
                                else badgeClass = "position-other";
                                
                                boolean isClienteLogado = clienteLogado != null && 
                                                        cliente.getId() == clienteLogado.getId();
                            %>
                                <div class="p-3 border-bottom <%= isClienteLogado ? "bg-light" : "" %>">
                                    <div class="row align-items-center">
                                        <div class="col-auto">
                                            <div class="position-badge <%= badgeClass %>">
                                                <% if (posicao == 1) { %>
                                                    👑
                                                <% } else { %>
                                                    <%= posicao %>
                                                <% } %>
                                            </div>
                                        </div>
                                        <div class="col">
                                            <h6 class="mb-1">
                                                <%= cliente.getNome() %>
                                                <% if (isClienteLogado) { %>
                                                    <span class="badge bg-warning text-dark ms-2">Você</span>
                                                <% } %>
                                            </h6>
                                            <p class="mb-0 text-muted small">
                                                Cliente desde <%= cliente.getDataCadastro() != null ? 
                                                    cliente.getDataCadastro().format(
                                                        java.time.format.DateTimeFormatter.ofPattern("MMM/yyyy")
                                                    ) : "N/A" %>
                                            </p>
                                        </div>
                                        <div class="col-auto text-end">
                                            <h6 class="mb-0 text-warning">
                                                <i class="fas fa-star"></i> <%= cliente.getPontos() %>
                                            </h6>
                                            <p class="mb-0 small text-muted">pontos</p>
                                        </div>
                                    </div>
                                </div>
                            <% } %>
                        <% } else { %>
                            <div class="text-center py-5">
                                <i class="fas fa-users-slash text-muted" style="font-size: 3rem;"></i>
                                <h5 class="mt-3 text-muted">Nenhum cliente encontrado</h5>
                                <p class="text-muted">Seja o primeiro a acumular pontos!</p>
                            </div>
                        <% } %>
                    </div>
                </div>
            </div>
        </div>

        <!-- Call to Action -->
        <% if (clienteLogado != null) { %>
        <div class="row mt-4">
            <div class="col text-center">
                <div class="card">
                    <div class="card-body py-4">
                        <h5>Quer subir no ranking?</h5>
                        <p class="text-muted mb-3">
                            Acumule mais pontos fazendo suas compras na nossa cafeteria!
                        </p>
                        <div class="row g-2 justify-content-center">
                            <div class="col-auto">
                                <a href="recompensa?acao=listar" class="btn btn-coffee">
                                    <i class="fas fa-gift"></i> Ver Recompensas
                                </a>
                            </div>
                            <div class="col-auto">
                                <a href="dashboard_cliente.jsp" class="btn btn-outline-secondary">
                                    <i class="fas fa-home"></i> Voltar ao Dashboard
                                </a>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
        <% } %>
    </div>

    <!-- Footer -->
    <footer class="mt-5 py-4 bg-light text-center">
        <div class="container">
            <p class="text-muted mb-0">
                <i class="fas fa-coffee text-warning"></i> 
                CafePoints - Acumule pontos, ganhe recompensas
            </p>
        </div>
    </footer>

    <!-- Alertas -->
    <% if (request.getAttribute("erro") != null) { %>
        <div class="position-fixed top-0 start-50 translate-middle-x mt-3" style="z-index: 9999;">
            <div class="alert alert-danger alert-dismissible fade show" role="alert">
                <i class="fas fa-exclamation-triangle"></i> <%= request.getAttribute("erro") %>
                <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
            </div>
        </div>
    <% } %>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    <script>
        // Adicionar efeitos visuais
        document.addEventListener('DOMContentLoaded', function() {
            // Animar os badges de posição
            const badges = document.querySelectorAll('.position-badge');
            badges.forEach((badge, index) => {
                setTimeout(() => {
                    badge.style.transform = 'scale(1.1)';
                    setTimeout(() => {
                        badge.style.transform = 'scale(1)';
                    }, 200);
                }, index * 100);
            });
        });
    </script>
</body>
</html>