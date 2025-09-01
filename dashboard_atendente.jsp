<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="br.com.cafepontos.model.Atendente" %>
<%@ page import="br.com.cafepontos.model.Cliente" %>
<%
    Atendente atendente = (Atendente) session.getAttribute("atendenteLogado");
    if (atendente == null) {
        response.sendRedirect("login_atendente.jsp");
        return;
    }
    
    Cliente clienteEncontrado = (Cliente) request.getAttribute("clienteEncontrado");
%>
<!DOCTYPE html>
<html lang="pt-br">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Dashboard Atendente - CafePoints</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
    <style>
        body {
            background: linear-gradient(135deg, #f8f9fa 0%, #e9ecef 100%);
            min-height: 100vh;
        }
        .navbar {
            background: linear-gradient(45deg, #2c3e50, #34495e) !important;
            box-shadow: 0 4px 6px rgba(0,0,0,0.1);
        }
        .action-card {
            border: none;
            border-radius: 15px;
            box-shadow: 0 5px 15px rgba(0,0,0,0.1);
            transition: all 0.3s ease;
            height: 100%;
        }
        .action-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 10px 25px rgba(0,0,0,0.15);
        }
        .btn-staff {
            background: linear-gradient(45deg, #2c3e50, #34495e);
            border: none;
            color: white;
            border-radius: 25px;
            padding: 10px 20px;
        }
        .btn-staff:hover {
            background: linear-gradient(45deg, #34495e, #3498db);
            color: white;
        }
        .search-section {
            background: linear-gradient(45deg, #3498db, #2980b9);
            border-radius: 15px;
            padding: 20px;
            color: white;
            margin-bottom: 30px;
        }
        .client-card {
            background: linear-gradient(45deg, #27ae60, #2ecc71);
            color: white;
            border-radius: 15px;
            border: none;
        }
        .stats-icon {
            font-size: 2.5rem;
            margin-bottom: 15px;
        }
    </style>
</head>
<body>
    <!-- Navbar -->
    <nav class="navbar navbar-expand-lg navbar-dark">
        <div class="container">
            <a class="navbar-brand" href="#">
                <i class="fas fa-coffee"></i> CafePoints - Atendimento
            </a>
            <div class="navbar-nav ms-auto">
                <span class="navbar-text me-3">
                    Funcionário: <%= atendente.getNome() %>
                </span>
                <div class="nav-item dropdown">
                    <a class="nav-link dropdown-toggle" href="#" role="button" data-bs-toggle="dropdown">
                        <i class="fas fa-user-cog"></i>
                    </a>
                    <ul class="dropdown-menu">
                        <li><a class="dropdown-item" href="transacao?acao=listarTodas">
                            <i class="fas fa-history"></i> Ver Transações</a></li>
                        <li><a class="dropdown-item" href="recompensa?acao=listarResgates">
                            <i class="fas fa-gift"></i> Gerenciar Resgates</a></li>
                        <li><hr class="dropdown-divider"></li>
                        <li><a class="dropdown-item" href="atendente?acao=logout">
                            <i class="fas fa-sign-out-alt"></i> Sair</a></li>
                    </ul>
                </div>
            </div>
        </div>
    </nav>

    <div class="container mt-4">
        <!-- Seção de Busca de Cliente -->
        <div class="search-section">
            <h4 class="mb-3">
                <i class="fas fa-search"></i> Buscar Cliente
            </h4>
            <form action="atendente" method="post">
                <input type="hidden" name="acao" value="buscarCliente">
                <div class="row g-3">
                    <div class="col-md-8">
                        <input type="text" class="form-control form-control-lg" name="cpf" 
                               placeholder="Digite o CPF do cliente (000.000.000-00)" required>
                    </div>
                    <div class="col-md-4">
                        <button type="submit" class="btn btn-light btn-lg w-100">
                            <i class="fas fa-search"></i> Buscar
                        </button>
                    </div>
                </div>
            </form>
        </div>

        <!-- Informações do Cliente Encontrado -->
        <% if (clienteEncontrado != null) { %>
            <div class="row mb-4">
                <div class="col">
                    <div class="card client-card">
                        <div class="card-body">
                            <div class="row align-items-center">
                                <div class="col-md-8">
                                    <h4 class="mb-2">
                                        <i class="fas fa-user"></i> <%= clienteEncontrado.getNome() %>
                                    </h4>
                                    <p class="mb-1">
                                        <strong>CPF:</strong> <%= clienteEncontrado.getCpf() %> | 
                                        <strong>Email:</strong> <%= clienteEncontrado.getEmail() %>
                                    </p>
                                    <p class="mb-0">
                                        <strong>Telefone:</strong> <%= clienteEncontrado.getTelefone() %>
                                    </p>
                                </div>
                                <div class="col-md-4 text-end">
                                    <h2 class="mb-0">
                                        <i class="fas fa-star"></i> <%= clienteEncontrado.getPontos() %> pontos
                                    </h2>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Registrar Compra -->
            <div class="row mb-4">
                <div class="col">
                    <div class="card action-card">
                        <div class="card-header bg-success text-white">
                            <h5 class="mb-0">
                                <i class="fas fa-shopping-cart"></i> Registrar Nova Compra
                            </h5>
                        </div>
                        <div class="card-body">
                            <form action="atendente" method="post">
                                <input type="hidden" name="acao" value="registrarCompra">
                                <input type="hidden" name="clienteId" value="<%= clienteEncontrado.getId() %>">
                                <input type="hidden" name="atendenteId" value="<%= atendente.getId() %>">
                                
                                <div class="row g-3">
                                    <div class="col-md-6">
                                        <label for="valor" class="form-label">Valor da Compra (R$)</label>
                                        <input type="number" class="form-control form-control-lg" 
                                               id="valor" name="valor" step="0.01" min="0.01" 
                                               placeholder="0,00" required>
                                    </div>
                                    <div class="col-md-6">
                                        <label class="form-label">Pontos a Ganhar</label>
                                        <input type="text" class="form-control form-control-lg" 
                                               id="pontosPreview" readonly 
                                               placeholder="Digite o valor para ver os pontos">
                                    </div>
                                </div>
                                
                                <div class="mt-3">
                                    <button type="submit" class="btn btn-success btn-lg">
                                        <i class="fas fa-plus"></i> Registrar Compra
                                    </button>
                                </div>
                            </form>
                        </div>
                    </div>
                </div>
            </div>
        <% } %>

        <!-- Ações Administrativas -->
        <div class="row g-4 mb-4">
            <div class="col-md-3">
                <div class="card action-card text-center">
                    <div class="card-body">
                        <div class="stats-icon text-primary">
                            <i class="fas fa-history"></i>
                        </div>
                        <h5>Transações</h5>
                        <p class="text-muted">Ver todas as transações realizadas</p>
                        <a href="transacao?acao=listarTodas" class="btn btn-staff">
                            Ver Transações
                        </a>
                    </div>
                </div>
            </div>
            
            <div class="col-md-3">
                <div class="card action-card text-center">
                    <div class="card-body">
                        <div class="stats-icon text-warning">
                            <i class="fas fa-gift"></i>
                        </div>
                        <h5>Resgates</h5>
                        <p class="text-muted">Gerenciar pedidos de resgate</p>
                        <a href="recompensa?acao=listarResgates" class="btn btn-staff">
                            Ver Resgates
                        </a>
                    </div>
                </div>
            </div>
            
            <div class="col-md-3">
                <div class="card action-card text-center">
                    <div class="card-body">
                        <div class="stats-icon text-info">
                            <i class="fas fa-list"></i>
                        </div>
                        <h5>Recompensas</h5>
                        <p class="text-muted">Gerenciar catálogo completo</p>
                        <a href="recompensa?acao=listar" class="btn btn-staff">
                            Gerenciar Catálogo
                        </a>
                    </div>
                </div>
            </div>
            
            <div class="col-md-3">
                <div class="card action-card text-center">
                    <div class="card-body">
                        <div class="stats-icon text-success">
                            <i class="fas fa-trophy"></i>
                        </div>
                        <h5>Ranking</h5>
                        <p class="text-muted">Ver ranking dos clientes</p>
                        <a href="cliente?acao=ranking" class="btn btn-staff">
                            Ver Ranking
                        </a>
                    </div>
                </div>
            </div>
        </div>

        <!-- Instruções -->
        <% if (clienteEncontrado == null) { %>
            <div class="row">
                <div class="col">
                    <div class="card">
                        <div class="card-body text-center py-5">
                            <i class="fas fa-info-circle text-muted mb-3" style="font-size: 3rem;"></i>
                            <h5 class="text-muted">Como usar o sistema</h5>
                            <div class="row mt-4">
                                <div class="col-md-3">
                                    <div class="mb-3">
                                        <i class="fas fa-search text-primary mb-2" style="font-size: 2rem;"></i>
                                        <h6>1. Buscar Cliente</h6>
                                        <p class="small text-muted">Digite o CPF do cliente no campo acima</p>
                                    </div>
                                </div>
                                <div class="col-md-3">
                                    <div class="mb-3">
                                        <i class="fas fa-shopping-cart text-success mb-2" style="font-size: 2rem;"></i>
                                        <h6>2. Registrar Compra</h6>
                                        <p class="small text-muted">Informe o valor da compra para gerar pontos</p>
                                    </div>
                                </div>
                                <div class="col-md-3">
                                    <div class="mb-3">
                                        <i class="fas fa-check-circle text-warning mb-2" style="font-size: 2rem;"></i>
                                        <h6>3. Aprovar Resgates</h6>
                                        <p class="small text-muted">Gerencie os pedidos de resgate dos clientes</p>
                                    </div>
                                </div>
                                <div class="col-md-3">
                                    <div class="mb-3">
                                        <i class="fas fa-gift text-info mb-2" style="font-size: 2rem;"></i>
                                        <h6>4. Gerenciar Recompensas</h6>
                                        <p class="small text-muted">Acesse o catálogo para criar e editar recompensas</p>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        <% } %>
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
    <% } %>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    <script>
        // Calcular pontos em tempo real
        document.getElementById("valor").addEventListener("input", function() {
            const valor = parseFloat(this.value) || 0;
            const pontos = Math.floor(valor); // 1 ponto por real
            document.getElementById("pontosPreview").value = pontos + " pontos";
        });

        // Máscara para CPF no campo de busca
        document.querySelector("input[name=\"cpf\"]").addEventListener("input", function(e) {
            let value = e.target.value.replace(/\D/g, "");
            value = value.replace(/(\d{3})(\d)/, "$1.$2");
            value = value.replace(/(\d{3})(\d)/, "$1.$2");
            value = value.replace(/(\d{3})(\d{1,2})$/, "$1-$2");
            e.target.value = value;
        });
    </script>
</body>
</html>
