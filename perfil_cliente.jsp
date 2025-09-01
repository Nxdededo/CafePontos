<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="br.com.cafepontos.model.Cliente" %>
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
    <title>Meu Perfil - CafePoints</title>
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
        .profile-card {
            border: none;
            border-radius: 20px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.1);
        }
        .profile-header {
            background: linear-gradient(45deg, #8B4513, #A0522D);
            color: white;
            border-radius: 20px 20px 0 0;
            padding: 30px;
            text-align: center;
        }
        .profile-avatar {
            width: 100px;
            height: 100px;
            border-radius: 50%;
            background: rgba(255,255,255,0.2);
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 2.5rem;
            margin: 0 auto 20px;
            border: 4px solid rgba(255,255,255,0.3);
        }
        .btn-coffee {
            background: linear-gradient(45deg, #8B4513, #A0522D);
            border: none;
            color: white;
            border-radius: 25px;
            padding: 10px 25px;
        }
        .btn-coffee:hover {
            background: linear-gradient(45deg, #A0522D, #CD853F);
            color: white;
        }
        .stats-card {
            border: none;
            border-radius: 15px;
            box-shadow: 0 5px 15px rgba(0,0,0,0.1);
            text-align: center;
            padding: 20px;
        }
        .stat-icon {
            font-size: 2.5rem;
            margin-bottom: 15px;
        }
        .form-control {
            border-radius: 10px;
            padding: 12px 15px;
            border: 2px solid #e0e0e0;
        }
        .form-control:focus {
            border-color: #8B4513;
            box-shadow: 0 0 0 0.2rem rgba(139, 69, 19, 0.25);
        }
        .danger-zone {
            border: 2px dashed #dc3545;
            border-radius: 15px;
            background: rgba(220, 53, 69, 0.05);
        }
    </style>
</head>
<body>
    <!-- Navbar -->
    <nav class="navbar navbar-expand-lg navbar-dark">
        <div class="container">
            <a class="navbar-brand" href="dashboard_cliente.jsp">
                <i class="fas fa-coffee"></i> CafePoints
            </a>
            <div class="navbar-nav ms-auto">
                <span class="navbar-text me-3">
                    <i class="fas fa-star"></i> <%= cliente.getPontos() %> pontos
                </span>
                <a class="nav-link" href="dashboard_cliente.jsp">Dashboard</a>
                <a class="nav-link" href="cliente?acao=logout">Sair</a>
            </div>
        </div>
    </nav>

    <div class="container mt-4">
        <!-- Header do Perfil -->
        <div class="row mb-4">
            <div class="col-md-8 mx-auto">
                <div class="card profile-card">
                    <div class="profile-header">
                        <div class="profile-avatar">
                            <i class="fas fa-user"></i>
                        </div>
                        <h2 class="mb-2"><%= cliente.getNome() %></h2>
                        <p class="mb-0">Membro desde <%= cliente.getDataCadastro() != null ? 
                            cliente.getDataCadastro().format(java.time.format.DateTimeFormatter.ofPattern("dd/MM/yyyy")) : 
                            "Data não disponível" %>
                        </p>
                    </div>
                </div>
            </div>
        </div>

        <!-- Estatísticas -->
        <div class="row g-4 mb-4">
            <div class="col-md-4">
                <div class="card stats-card">
                    <div class="stat-icon text-warning">
                        <i class="fas fa-star"></i>
                    </div>
                    <h3 class="fw-bold"><%= cliente.getPontos() %></h3>
                    <p class="text-muted mb-0">Pontos Totais</p>
                </div>
            </div>
            <div class="col-md-4">
                <div class="card stats-card">
                    <div class="stat-icon text-success">
                        <i class="fas fa-shopping-cart"></i>
                    </div>
                    <h3 class="fw-bold">-</h3>
                    <p class="text-muted mb-0">Compras Realizadas</p>
                </div>
            </div>
            <div class="col-md-4">
                <div class="card stats-card">
                    <div class="stat-icon text-info">
                        <i class="fas fa-gift"></i>
                    </div>
                    <h3 class="fw-bold">-</h3>
                    <p class="text-muted mb-0">Recompensas Resgatadas</p>
                </div>
            </div>
        </div>

        <!-- Formulário de Edição -->
        <div class="row">
            <div class="col-md-8 mx-auto">
                <div class="card">
                    <div class="card-header bg-transparent">
                        <h5 class="mb-0">
                            <i class="fas fa-edit"></i> Editar Perfil
                        </h5>
                    </div>
                    <div class="card-body">
                        <form action="cliente" method="post">
                            <input type="hidden" name="acao" value="atualizar">
                            <input type="hidden" name="id" value="<%= cliente.getId() %>">
                            
                            <div class="row g-3">
                                <div class="col-md-6">
                                    <label for="nome" class="form-label">
                                        <i class="fas fa-user"></i> Nome Completo
                                    </label>
                                    <input type="text" class="form-control" id="nome" name="nome" 
                                           value="<%= cliente.getNome() %>" required>
                                </div>
                                
                                <div class="col-md-6">
                                    <label for="cpf" class="form-label">
                                        <i class="fas fa-id-card"></i> CPF
                                    </label>
                                    <input type="text" class="form-control" id="cpf" name="cpf" 
                                           value="<%= cliente.getCpf() %>" readonly 
                                           style="background-color: #f8f9fa;">
                                    <small class="text-muted">CPF não pode ser alterado</small>
                                </div>
                                
                                <div class="col-md-6">
                                    <label for="email" class="form-label">
                                        <i class="fas fa-envelope"></i> Email
                                    </label>
                                    <input type="email" class="form-control" id="email" name="email" 
                                           value="<%= cliente.getEmail() %>" readonly 
                                           style="background-color: #f8f9fa;">
                                    <small class="text-muted">Email não pode ser alterado</small>
                                </div>
                                
                                <div class="col-md-6">
                                    <label for="telefone" class="form-label">
                                        <i class="fas fa-phone"></i> Telefone
                                    </label>
                                    <input type="tel" class="form-control" id="telefone" name="telefone" 
                                           value="<%= cliente.getTelefone() %>" required>
                                </div>
                                
                                <div class="col-12">
                                    <label for="senha" class="form-label">
                                        <i class="fas fa-lock"></i> Nova Senha
                                    </label>
                                    <input type="password" class="form-control" id="senha" name="senha" 
                                           placeholder="Digite a nova senha (deixe em branco para manter a atual)">
                                    <small class="text-muted">Deixe em branco se não quiser alterar a senha</small>
                                </div>
                            </div>
                            
                            <div class="mt-4">
                                <button type="submit" class="btn btn-coffee btn-lg me-2">
                                    <i class="fas fa-save"></i> Salvar Alterações
                                </button>
                                <a href="dashboard_cliente.jsp" class="btn btn-outline-secondary btn-lg">
                                    <i class="fas fa-times"></i> Cancelar
                                </a>
                            </div>
                        </form>
                    </div>
                </div>
            </div>
        </div>

        <!-- Zona de Perigo -->
        <div class="row mt-4">
            <div class="col-md-8 mx-auto">
                <div class="card danger-zone">
                    <div class="card-body">
                        <h5 class="text-danger mb-3">
                            <i class="fas fa-exclamation-triangle"></i> Zona de Perigo
                        </h5>
                        <p class="text-muted mb-3">
                            Esta ação é irreversível. Ao excluir sua conta, todos os seus dados, 
                            pontos e histórico de compras serão perdidos permanentemente.
                        </p>
                        <button type="button" class="btn btn-outline-danger" data-bs-toggle="modal" data-bs-target="#modalExcluir">
                            <i class="fas fa-trash-alt"></i> Excluir Conta
                        </button>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <!-- Modal Confirmar Exclusão -->
    <div class="modal fade" id="modalExcluir" tabindex="-1">
        <div class="modal-dialog">
            <div class="modal-content">
                <div class="modal-header bg-danger text-white">
                    <h5 class="modal-title">
                        <i class="fas fa-exclamation-triangle"></i> Confirmar Exclusão
                    </h5>
                    <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal"></button>
                </div>
                <div class="modal-body">
                    <p class="mb-3">
                        <strong>Tem certeza que deseja excluir sua conta?</strong>
                    </p>
                    <p class="text-muted mb-3">
                        Esta ação é irreversível e você perderá:
                    </p>
                    <ul class="text-muted">
                        <li>Todos os seus pontos acumulados (<%= cliente.getPontos() %> pontos)</li>
                        <li>Histórico de compras</li>
                        <li>Histórico de resgates</li>
                        <li>Dados pessoais</li>
                    </ul>
                    <p class="text-danger fw-bold">
                        Digite "EXCLUIR" no campo abaixo para confirmar:
                    </p>
                    <input type="text" class="form-control" id="confirmacao" placeholder="Digite EXCLUIR">
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">
                        Cancelar
                    </button>
                    <form action="cliente" method="post" class="d-inline" id="formExcluir">
                        <input type="hidden" name="acao" value="deletar">
                        <input type="hidden" name="id" value="<%= cliente.getId() %>">
                        <button type="submit" class="btn btn-danger" id="btnConfirmarExclusao" disabled>
                            <i class="fas fa-trash-alt"></i> Excluir Conta
                        </button>
                    </form>
                </div>
            </div>
        </div>
    </div>

    <!-- Alertas -->
    <% if (request.getAttribute("mensagem") != null) { %>
        <div class="position-fixed top-0 start-50 translate-middle-x mt-3" style="z-index: 9999;">
            <div class="alert alert-success alert-dismissible fade show" role="alert">
                <i class="fas fa-check-circle"></i> <%= request.getAttribute("mensagem") %>
                <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
            </div>
        </div>
    <% } %>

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
        // Máscara para telefone
        document.getElementById('telefone').addEventListener('input', function(e) {
            let value = e.target.value.replace(/\D/g, '');
            value = value.replace(/(\d{2})(\d)/, '($1) $2');
            value = value.replace(/(\d{5})(\d)/, '$1-$2');
            e.target.value = value;
        });

        // Confirmação para exclusão de conta
        document.getElementById('confirmacao').addEventListener('input', function() {
            const confirmacao = this.value.toUpperCase();
            const btnExcluir = document.getElementById('btnConfirmarExclusao');
            
            if (confirmacao === 'EXCLUIR') {
                btnExcluir.disabled = false;
                btnExcluir.classList.remove('btn-secondary');
                btnExcluir.classList.add('btn-danger');
            } else {
                btnExcluir.disabled = true;
                btnExcluir.classList.remove('btn-danger');
                btnExcluir.classList.add('btn-secondary');
            }
        });

        // Confirmação final antes de excluir
        document.getElementById('formExcluir').addEventListener('submit', function(e) {
            if (!confirm('ÚLTIMA CONFIRMAÇÃO: Tem certeza absoluta que deseja excluir sua conta?')) {
                e.preventDefault();
            }
        });
    </script>
</body>
</html>