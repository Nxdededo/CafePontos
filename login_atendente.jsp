<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="br.com.cafepontos.model.Atendente" %>
<%
    Atendente atendenteLogado = (Atendente) session.getAttribute("atendenteLogado");
    if (atendenteLogado != null) {
        response.sendRedirect("dashboard_atendente.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html lang="pt-br">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Login Funcionário - CafePoints</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
    <style>
        body {
            background: linear-gradient(135deg, #2c3e50 0%, #3498db 100%);
            min-height: 100vh;
            display: flex;
            align-items: center;
        }
        .login-card {
            border: none;
            border-radius: 20px;
            box-shadow: 0 20px 40px rgba(0,0,0,0.3);
            backdrop-filter: blur(10px);
            background: rgba(255,255,255,0.95);
        }
        .btn-staff {
            background: linear-gradient(45deg, #2c3e50, #34495e);
            border: none;
            color: white;
            padding: 12px 30px;
            border-radius: 25px;
            font-weight: 600;
        }
        .btn-staff:hover {
            background: linear-gradient(45deg, #34495e, #3498db);
            color: white;
        }
        .staff-icon {
            font-size: 4rem;
            color: #2c3e50;
            margin-bottom: 20px;
        }
        .form-control {
            border-radius: 10px;
            padding: 12px 15px;
            border: 2px solid #e0e0e0;
        }
        .form-control:focus {
            border-color: #2c3e50;
            box-shadow: 0 0 0 0.2rem rgba(44, 62, 80, 0.25);
        }
        .tab-pane {
            animation: fadeIn 0.5s ease-in-out;
        }
        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(20px); }
            to { opacity: 1; transform: translateY(0); }
        }
        .nav-pills .nav-link {
            color: #2c3e50;
        }
        .nav-pills .nav-link.active {
            background-color: #2c3e50;
        }
    </style>
</head>
<body>
    <div class="container">
        <div class="row justify-content-center">
            <div class="col-md-6">
                <div class="card login-card">
                    <div class="card-body p-5">
                        <div class="text-center">
                            <div class="staff-icon">
                                <i class="fas fa-users-cog"></i>
                            </div>
                            <h2 class="mb-4">Área do Funcionário</h2>
                        </div>

                        <!-- Nav tabs -->
                        <ul class="nav nav-pills nav-justified mb-4" id="pills-tab" role="tablist">
                            <li class="nav-item" role="presentation">
                                <button class="nav-link active" id="pills-login-tab" data-bs-toggle="pill" 
                                        data-bs-target="#pills-login" type="button" role="tab">
                                    <i class="fas fa-sign-in-alt"></i> Entrar
                                </button>
                            </li>
                            <li class="nav-item" role="presentation">
                                <button class="nav-link" id="pills-register-tab" data-bs-toggle="pill" 
                                        data-bs-target="#pills-register" type="button" role="tab">
                                    <i class="fas fa-user-plus"></i> Cadastrar
                                </button>
                            </li>
                        </ul>

                        <div class="tab-content" id="pills-tabContent">
                            <!-- Login Tab -->
                            <div class="tab-pane fade show active" id="pills-login" role="tabpanel">
                                <form action="atendente" method="post">
                                    <input type="hidden" name="acao" value="login">
                                    
                                    <div class="mb-3">
                                        <label for="email" class="form-label">
                                            <i class="fas fa-envelope"></i> Email
                                        </label>
                                        <input type="email" class="form-control" id="email" name="email" 
                                               placeholder="Digite seu email" required>
                                    </div>
                                    
                                    <div class="mb-4">
                                        <label for="senha" class="form-label">
                                            <i class="fas fa-lock"></i> Senha
                                        </label>
                                        <input type="password" class="form-control" id="senha" name="senha" 
                                               placeholder="Digite sua senha" required>
                                    </div>
                                    
                                    <div class="d-grid">
                                        <button type="submit" class="btn btn-staff btn-lg">
                                            <i class="fas fa-sign-in-alt"></i> Entrar
                                        </button>
                                    </div>
                                </form>
                            </div>

                            <!-- Register Tab -->
                            <div class="tab-pane fade" id="pills-register" role="tabpanel">
                                <form action="atendente" method="post">
                                    <input type="hidden" name="acao" value="cadastrar">
                                    
                                    <div class="mb-3">
                                        <label for="nome" class="form-label">
                                            <i class="fas fa-user"></i> Nome Completo
                                        </label>
                                        <input type="text" class="form-control" id="nome" name="nome" 
                                               placeholder="Digite seu nome completo" required>
                                    </div>
                                    
                                    <div class="mb-3">
                                        <label for="email_cad" class="form-label">
                                            <i class="fas fa-envelope"></i> Email
                                        </label>
                                        <input type="email" class="form-control" id="email_cad" name="email" 
                                               placeholder="seu@email.com" required>
                                    </div>
                                    
                                    <div class="mb-4">
                                        <label for="senha_cad" class="form-label">
                                            <i class="fas fa-lock"></i> Senha
                                        </label>
                                        <input type="password" class="form-control" id="senha_cad" name="senha" 
                                               placeholder="Digite sua senha" required>
                                    </div>
                                    
                                    <div class="alert alert-info" role="alert">
                                        <i class="fas fa-info-circle"></i>
                                        <small>Apenas funcionários autorizados podem criar contas.</small>
                                    </div>
                                    
                                    <div class="d-grid">
                                        <button type="submit" class="btn btn-staff btn-lg">
                                            <i class="fas fa-user-plus"></i> Cadastrar
                                        </button>
                                    </div>
                                </form>
                            </div>
                        </div>

                        <div class="text-center mt-4">
                            <a href="index.jsp" class="text-muted">
                                <i class="fas fa-arrow-left"></i> Voltar ao início
                            </a>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <!-- Alertas -->
    <% if (request.getAttribute("erro") != null) { %>
        <div class="position-fixed top-0 start-50 translate-middle-x mt-3" style="z-index: 9999;">
            <div class="alert alert-danger alert-dismissible fade show" role="alert">
                <i class="fas fa-exclamation-triangle"></i> <%= request.getAttribute("erro") %>
                <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
            </div>
        </div>
    <% } %>

    <% if (request.getAttribute("sucesso") != null) { %>
        <div class="position-fixed top-0 start-50 translate-middle-x mt-3" style="z-index: 9999;">
            <div class="alert alert-success alert-dismissible fade show" role="alert">
                <i class="fas fa-check-circle"></i> <%= request.getAttribute("sucesso") %>
                <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
            </div>
        </div>
    <% } %>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>