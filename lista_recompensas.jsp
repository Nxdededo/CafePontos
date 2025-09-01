<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="br.com.cafepontos.model.Cliente" %>
<%@ page import="br.com.cafepontos.model.Atendente" %>
<%@ page import="br.com.cafepontos.model.Recompensa" %>
<%@ page import="java.util.List" %>
<%
    Cliente cliente = (Cliente) session.getAttribute("clienteLogado");
    Atendente atendente = (Atendente) session.getAttribute("atendenteLogado");
    List<Recompensa> recompensas = (List<Recompensa>) request.getAttribute("recompensas");
    
    // Determinar se é um atendente logado
    boolean isAtendente = (atendente != null);
    boolean isCliente = (cliente != null);
%>
<!DOCTYPE html>
<html lang="pt-br">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Recompensas - CafePoints</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
    <style>
        body {
            background: linear-gradient(135deg, #f8f9fa 0%, #e9ecef 100%);
            min-height: 100vh;
        }
        .navbar {
            <% if (isAtendente) { %>
            background: linear-gradient(45deg, #2c3e50, #34495e) !important;
            <% } else { %>
            background: linear-gradient(45deg, #8B4513, #A0522D) !important;
            <% } %>
            box-shadow: 0 4px 6px rgba(0,0,0,0.1);
        }
        .reward-card {
            border: none;
            border-radius: 15px;
            box-shadow: 0 5px 15px rgba(0,0,0,0.1);
            transition: all 0.3s ease;
            height: 100%;
        }
        .reward-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 10px 25px rgba(0,0,0,0.15);
        }
        .reward-icon {
            font-size: 3rem;
            margin-bottom: 15px;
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
        .btn-staff {
            background: linear-gradient(45deg, #2c3e50, #34495e);
            border: none;
            color: white;
            border-radius: 25px;
        }
        .btn-staff:hover {
            background: linear-gradient(45deg, #34495e, #3498db);
            color: white;
        }
        .points-badge {
            position: absolute;
            top: 15px;
            right: 15px;
            background: linear-gradient(45deg, #FFD700, #FFA500);
            color: white;
            border: none;
        }
        .available-badge {
            background: linear-gradient(45deg, #27ae60, #2ecc71);
        }
        .unavailable-badge {
            background: linear-gradient(45deg, #95a5a6, #7f8c8d);
        }
        .points-display {
            <% if (isAtendente) { %>
            background: linear-gradient(45deg, #2c3e50, #34495e);
            <% } else { %>
            background: linear-gradient(45deg, #3498db, #2980b9);
            <% } %>
            color: white;
            border-radius: 15px;
            padding: 20px;
            text-align: center;
            margin-bottom: 30px;
        }
        .admin-controls {
            position: absolute;
            top: 10px;
            left: 10px;
        }
        .btn-delete {
            background: linear-gradient(45deg, #e74c3c, #c0392b);
            border: none;
            color: white;
            width: 35px;
            height: 35px;
            border-radius: 50%;
            padding: 0;
            font-size: 0.8rem;
        }
        .btn-delete:hover {
            background: linear-gradient(45deg, #c0392b, #a93226);
            color: white;
            transform: scale(1.1);
        }
        .btn-edit {
            background: linear-gradient(45deg, #f39c12, #e67e22);
            border: none;
            color: white;
            width: 35px;
            height: 35px;
            border-radius: 50%;
            padding: 0;
            font-size: 0.8rem;
            margin-right: 5px;
        }
        .btn-edit:hover {
            background: linear-gradient(45deg, #e67e22, #d68910);
            color: white;
            transform: scale(1.1);
        }
    </style>
</head>
<body>
    <!-- Navbar -->
    <nav class="navbar navbar-expand-lg navbar-dark">
        <div class="container">
            <a class="navbar-brand" href="<%= isAtendente ? "dashboard_atendente.jsp" : "dashboard_cliente.jsp" %>">
                <i class="fas fa-coffee"></i> CafePoints
            </a>
            <div class="navbar-nav ms-auto">
                <% if (isCliente) { %>
                    <span class="navbar-text me-3">
                        <i class="fas fa-star"></i> <%= cliente.getPontos() %> pontos
                    </span>
                    <a class="nav-link" href="dashboard_cliente.jsp">Dashboard</a>
                    <a class="nav-link" href="cliente?acao=logout">Sair</a>
                <% } else if (isAtendente) { %>
                    <span class="navbar-text me-3">
                        Atendente: <%= atendente.getNome() %>
                    </span>
                    <a class="nav-link" href="dashboard_atendente.jsp">Dashboard</a>
                    <a class="nav-link" href="atendente?acao=logout">Sair</a>
                <% } else { %>
                    <a class="nav-link" href="login_cliente.jsp">Login Cliente</a>
                    <a class="nav-link" href="login_atendente.jsp">Login Atendente</a>
                <% } %>
            </div>
        </div>
    </nav>

    <div class="container mt-4">
        <!-- Cabeçalho -->
        <div class="row mb-4">
            <div class="col">
                <h2 class="text-center mb-4">
                    <i class="fas fa-gift"></i> Catálogo de Recompensas
                    <% if (isAtendente) { %>
                        <small class="text-muted">(Modo Administrador)</small>
                    <% } %>
                </h2>
                
                <% if (isCliente) { %>
                    <div class="points-display">
                        <h4>Seus Pontos Disponíveis</h4>
                        <h1 class="display-4 fw-bold"><%= cliente.getPontos() %></h1>
                        <p class="mb-0">Continue acumulando pontos para desbloquear mais recompensas!</p>
                    </div>
                <% } else if (isAtendente) { %>
                    <div class="points-display">
                        <h4><i class="fas fa-tools"></i> Painel Administrativo</h4>
                        <p class="mb-0">Gerencie as recompensas do catálogo</p>
                        <div class="mt-3">
                            <button type="button" class="btn btn-light me-2" data-bs-toggle="modal" data-bs-target="#modalNovaRecompensa">
                                <i class="fas fa-plus"></i> Nova Recompensa
                            </button>
                            <a href="dashboard_atendente.jsp" class="btn btn-outline-light">
                                <i class="fas fa-arrow-left"></i> Voltar ao Dashboard
                            </a>
                        </div>
                    </div>
                <% } %>
            </div>
        </div>

        <!-- Grid de Recompensas -->
        <div class="row g-4">
            <% if (recompensas != null && !recompensas.isEmpty()) { %>
                <% for (Recompensa recompensa : recompensas) { 
                    boolean podeResgatar = isCliente && cliente.getPontos() >= recompensa.getPontosNecessarios();
                    String iconClass = getIconForReward(recompensa.getNome());
                %>
                    <div class="col-md-6 col-lg-4">
                        <div class="card reward-card">
                            <div class="card-body text-center p-4 position-relative">
                                <!-- Controles Administrativos (só para atendentes) -->
                                <% if (isAtendente) { %>
                                    <div class="admin-controls">
                                        <button type="button" class="btn btn-edit me-1" 
                                                data-bs-toggle="modal" 
                                                data-bs-target="#modalEditarRecompensa"
                                                data-id="<%= recompensa.getId() %>"
                                                data-nome="<%= recompensa.getNome() %>"
                                                data-descricao="<%= recompensa.getDescricao() %>"
                                                data-pontos="<%= recompensa.getPontosNecessarios() %>"
                                                title="Editar">
                                            <i class="fas fa-edit"></i>
                                        </button>
                                        <button type="button" class="btn btn-delete" 
                                                onclick="confirmarExclusao(<%= recompensa.getId() %>, '<%= recompensa.getNome() %>')"
                                                title="Excluir">
                                            <i class="fas fa-trash"></i>
                                        </button>
                                    </div>
                                <% } %>
                                
                                <!-- Badge de Pontos -->
                                <span class="badge points-badge">
                                    <%= recompensa.getPontosNecessarios() %> pts
                                </span>
                                
                                <!-- Ícone da Recompensa -->
                                <div class="reward-icon <%= getColorForReward(recompensa.getNome()) %>">
                                    <i class="<%= iconClass %>"></i>
                                </div>
                                
                                <!-- Informações -->
                                <h5 class="card-title mb-3"><%= recompensa.getNome() %></h5>
                                <p class="card-text text-muted mb-4">
                                    <%= recompensa.getDescricao() %>
                                </p>
                                
                                <!-- Status e Ação -->
                                <% if (isCliente) { %>
                                    <% if (podeResgatar) { %>
                                        <div class="mb-3">
                                            <span class="badge available-badge px-3 py-2">
                                                <i class="fas fa-check"></i> Disponível
                                            </span>
                                        </div>
                                        <form action="recompensa" method="post" class="d-inline">
                                            <input type="hidden" name="acao" value="resgatar">
                                            <input type="hidden" name="recompensaId" value="<%= recompensa.getId() %>">
                                            <button type="submit" class="btn btn-coffee btn-lg w-100"
                                                    onclick="return confirm('Deseja resgatar esta recompensa?')">
                                                <i class="fas fa-gift"></i> Resgatar Agora
                                            </button>
                                        </form>
                                    <% } else { %>
                                        <div class="mb-3">
                                            <span class="badge unavailable-badge px-3 py-2">
                                                <i class="fas fa-lock"></i> 
                                                Faltam <%= (recompensa.getPontosNecessarios() - cliente.getPontos()) %> pts
                                            </span>
                                        </div>
                                        <button class="btn btn-secondary btn-lg w-100" disabled>
                                            <i class="fas fa-star"></i> Continue Acumulando
                                        </button>
                                    <% } %>
                                <% } else if (isAtendente) { %>
                                    <div class="mb-3">
                                        <span class="badge bg-info px-3 py-2">
                                            <i class="fas fa-cog"></i> Modo Administrador
                                        </span>
                                    </div>
                                    <small class="text-muted">
                                        Use os botões no canto superior esquerdo para gerenciar
                                    </small>
                                <% } else { %>
                                    <div class="mb-3">
                                        <span class="badge bg-info px-3 py-2">
                                            <i class="fas fa-info"></i> Faça login para resgatar
                                        </span>
                                    </div>
                                    <a href="login_cliente.jsp" class="btn btn-coffee btn-lg w-100">
                                        <i class="fas fa-sign-in-alt"></i> Entrar
                                    </a>
                                <% } %>
                            </div>
                        </div>
                    </div>
                <% } %>
            <% } else { %>
                <div class="col-12">
                    <div class="card">
                        <div class="card-body text-center py-5">
                            <i class="fas fa-gift text-muted mb-3" style="font-size: 4rem; opacity: 0.3;"></i>
                            <h4 class="text-muted">Nenhuma recompensa disponível</h4>
                            <p class="text-muted">
                                <% if (isAtendente) { %>
                                    Clique no botão acima para adicionar a primeira recompensa!
                                <% } else { %>
                                    Em breve teremos recompensas incríveis para você!
                                <% } %>
                            </p>
                        </div>
                    </div>
                </div>
            <% } %>
        </div>

        <!-- Informações Adicionais (só para clientes) -->
        <% if (!isAtendente) { %>
        <div class="row mt-5">
            <div class="col">
                <div class="card">
                    <div class="card-header bg-transparent">
                        <h5 class="mb-0">
                            <i class="fas fa-info-circle"></i> Como Funciona
                        </h5>
                    </div>
                    <div class="card-body">
                        <div class="row">
                            <div class="col-md-4 text-center mb-3">
                                <i class="fas fa-shopping-cart text-primary mb-2" style="font-size: 2rem;"></i>
                                <h6>Faça Compras</h6>
                                <p class="small text-muted">
                                    Ganhe 1 ponto para cada R$ 1,00 gasto
                                </p>
                            </div>
                            <div class="col-md-4 text-center mb-3">
                                <i class="fas fa-star text-warning mb-2" style="font-size: 2rem;"></i>
                                <h6>Acumule Pontos</h6>
                                <p class="small text-muted">
                                    Seus pontos ficam salvos no seu perfil
                                </p>
                            </div>
                            <div class="col-md-4 text-center mb-3">
                                <i class="fas fa-gift text-success mb-2" style="font-size: 2rem;"></i>
                                <h6>Troque por Recompensas</h6>
                                <p class="small text-muted">
                                    Use seus pontos para resgatar produtos
                                </p>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
        <% } %>
    </div>

    <!-- Modal Nova Recompensa (só para atendentes) -->
    <% if (isAtendente) { %>
    <div class="modal fade" id="modalNovaRecompensa" tabindex="-1">
        <div class="modal-dialog">
            <div class="modal-content">
                <div class="modal-header">
                    <h5 class="modal-title">
                        <i class="fas fa-plus-circle"></i> Nova Recompensa
                    </h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                </div>
                <form action="recompensa" method="post">
                    <div class="modal-body">
                        <input type="hidden" name="acao" value="cadastrarRecompensa">
                        
                        <div class="mb-3">
                            <label for="nome_nova" class="form-label">Nome da Recompensa</label>
                            <input type="text" class="form-control" id="nome_nova" name="nome" 
                                   placeholder="Ex: Café Expresso" required>
                        </div>
                        
                        <div class="mb-3">
                            <label for="descricao_nova" class="form-label">Descrição</label>
                            <textarea class="form-control" id="descricao_nova" name="descricao" rows="3" 
                                    placeholder="Descreva a recompensa..." required></textarea>
                        </div>
                        
                        <div class="mb-3">
                            <label for="pontos_nova" class="form-label">Pontos Necessários</label>
                            <input type="number" class="form-control" id="pontos_nova" name="pontos" 
                                   min="1" placeholder="Ex: 50" required>
                        </div>
                    </div>
                    <div class="modal-footer">
                        <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cancelar</button>
                        <button type="submit" class="btn btn-staff">
                            <i class="fas fa-plus"></i> Cadastrar
                        </button>
                    </div>
                </form>
            </div>
        </div>
    </div>

    <!-- Modal Editar Recompensa -->
    <div class="modal fade" id="modalEditarRecompensa" tabindex="-1">
        <div class="modal-dialog">
            <div class="modal-content">
                <div class="modal-header">
                    <h5 class="modal-title">
                        <i class="fas fa-edit"></i> Editar Recompensa
                    </h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                </div>
                <form action="recompensa" method="post">
                    <div class="modal-body">
                        <input type="hidden" name="acao" value="atualizarRecompensa">
                        <input type="hidden" name="id" id="edit_id">
                        
                        <div class="mb-3">
                            <label for="edit_nome" class="form-label">Nome da Recompensa</label>
                            <input type="text" class="form-control" id="edit_nome" name="nome" required>
                        </div>
                        
                        <div class="mb-3">
                            <label for="edit_descricao" class="form-label">Descrição</label>
                            <textarea class="form-control" id="edit_descricao" name="descricao" rows="3" required></textarea>
                        </div>
                        
                        <div class="mb-3">
                            <label for="edit_pontos" class="form-label">Pontos Necessários</label>
                            <input type="number" class="form-control" id="edit_pontos" name="pontos" min="1" required>
                        </div>
                    </div>
                    <div class="modal-footer">
                        <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cancelar</button>
                        <button type="submit" class="btn btn-staff">
                            <i class="fas fa-save"></i> Salvar Alterações
                        </button>
                    </div>
                </form>
            </div>
        </div>
    </div>
    <% } %>

    <!-- Form oculto para exclusão -->
    <form id="formExcluir" action="recompensa" method="post" style="display: none;">
        <input type="hidden" name="acao" value="deletar">
        <input type="hidden" name="id" id="idExcluir">
    </form>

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
        // Função para confirmar exclusão
        function confirmarExclusao(id, nome) {
            if (confirm('Tem certeza que deseja excluir a recompensa "' + nome + '"?\n\nEsta ação não pode ser desfeita.')) {
                document.getElementById('idExcluir').value = id;
                document.getElementById('formExcluir').submit();
            }
        }

        // Função para preencher modal de edição
        document.addEventListener('DOMContentLoaded', function() {
            const editButtons = document.querySelectorAll('[data-bs-target="#modalEditarRecompensa"]');
            editButtons.forEach(button => {
                button.addEventListener('click', function() {
                    document.getElementById('edit_id').value = this.dataset.id;
                    document.getElementById('edit_nome').value = this.dataset.nome;
                    document.getElementById('edit_descricao').value = this.dataset.descricao;
                    document.getElementById('edit_pontos').value = this.dataset.pontos;
                });
            });
        });
    </script>
</body>
</html>

<%!
    // Método para obter ícone baseado no nome da recompensa
    private String getIconForReward(String nome) {
        if (nome == null) return "fas fa-gift";
        
        String nomeLC = nome.toLowerCase();
        if (nomeLC.contains("café") || nomeLC.contains("espresso")) {
            return "fas fa-coffee";
        } else if (nomeLC.contains("cookie") || nomeLC.contains("biscoito")) {
            return "fas fa-cookie-bite";
        } else if (nomeLC.contains("bolo") || nomeLC.contains("torta")) {
            return "fas fa-birthday-cake";
        } else if (nomeLC.contains("sanduiche") || nomeLC.contains("lanche")) {
            return "fas fa-hamburger";
        } else if (nomeLC.contains("suco") || nomeLC.contains("bebida")) {
            return "fas fa-glass-whiskey";
        } else if (nomeLC.contains("doce") || nomeLC.contains("sobremesa")) {
            return "fas fa-candy-cane";
        } else {
            return "fas fa-gift";
        }
    }
    
    // Método para obter cor baseado no nome da recompensa
    private String getColorForReward(String nome) {
        if (nome == null) return "text-primary";
        
        String nomeLC = nome.toLowerCase();
        if (nomeLC.contains("café")) {
            return "text-warning";
        } else if (nomeLC.contains("cookie") || nomeLC.contains("bolo")) {
            return "text-danger";
        } else if (nomeLC.contains("suco") || nomeLC.contains("bebida")) {
            return "text-info";
        } else {
            return "text-primary";
        }
    }
%>