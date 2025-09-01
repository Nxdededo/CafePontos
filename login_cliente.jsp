<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="pt-br">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Login Cliente - CafePoints</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
    <style>
        body {
            background: linear-gradient(135deg, #8B4513 0%, #D2691E 100%);
            min-height: 100vh;
            display: flex;
            align-items: center;
        }
        .login-card {
            border: none;
            border-radius: 20px;
            box-shadow: 0 20px 40px rgba(0,0,0,0.2);
            backdrop-filter: blur(10px);
            background: rgba(255,255,255,0.95);
        }
        .btn-coffee {
            background: linear-gradient(45deg, #8B4513, #A0522D);
            border: none;
            color: white;
            padding: 12px 30px;
            border-radius: 25px;
            font-weight: 600;
        }
        .btn-coffee:hover {
            background: linear-gradient(45deg, #A0522D, #CD853F);
            color: white;
        }
        .coffee-icon {
            font-size: 4rem;
            color: #8B4513;
            margin-bottom: 20px;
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
        .tab-pane {
            animation: fadeIn 0.5s ease-in-out;
        }
        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(20px); }
            to { opacity: 1; transform: translateY(0); }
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
                            <div class="coffee-icon">
                                <i class="fas fa-coffee"></i>
                            </div>
                            <h2 class="mb-4">Área do Cliente</h2>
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
                                <form action="cliente" method="post">
                                    <input type="hidden" name="acao" value="login">
                                    
                                    <div class="mb-3">
                                        <label for="email" class="form-label">
                                            <i class="fas fa-envelope"></i> Email/CPF
                                        </label>
                                        <input type="text" class="form-control" id="email" name="email" 
                                               placeholder="Digite seu email ou CPF" required>
                                    </div>
                                    
                                    <div class="mb-4">
                                        <label for="senha" class="form-label">
                                            <i class="fas fa-lock"></i> Senha
                                        </label>
                                        <input type="password" class="form-control" id="senha" name="senha" 
                                               placeholder="Digite sua senha" required>
                                    </div>
                                    
                                    <div class="d-grid">
                                        <button type="submit" class="btn btn-coffee btn-lg">
                                            <i class="fas fa-sign-in-alt"></i> Entrar
                                        </button>
                                    </div>
                                </form>
                            </div>

                            <!-- Register Tab -->
                            <div class="tab-pane fade" id="pills-register" role="tabpanel">
                                <form action="cliente" method="post">
                                    <input type="hidden" name="acao" value="cadastrar">
                                    
                                    <div class="mb-3">
                                        <label for="nome" class="form-label">
                                            <i class="fas fa-user"></i> Nome Completo
                                        </label>
                                        <input type="text" class="form-control" id="nome" name="nome" 
                                               placeholder="Digite seu nome completo" required>
                                    </div>
                                    
                                    <div class="mb-3">
                                        <label for="cpf" class="form-label">
                                            <i class="fas fa-id-card"></i> CPF
                                        </label>
                                        <input type="text" class="form-control" id="cpf" name="cpf" 
                                               placeholder="000.000.000-00" required>
                                    </div>
                                    
                                    <div class="mb-3">
                                        <label for="email_cad" class="form-label">
                                            <i class="fas fa-envelope"></i> Email
                                        </label>
                                        <input type="email" class="form-control" id="email_cad" name="email" 
                                               placeholder="seu@email.com" required>
                                    </div>
                                    
                                    <div class="mb-3">
                                        <label for="telefone" class="form-label">
                                            <i class="fas fa-phone"></i> Telefone
                                        </label>
                                        <input type="tel" class="form-control" id="telefone" name="telefone" 
                                               placeholder="(00) 00000-0000" required>
                                    </div>
                                    
                                    <div class="mb-4">
                                        <label for="senha_cad" class="form-label">
                                            <i class="fas fa-lock"></i> Senha
                                        </label>
                                        <input type="password" class="form-control" id="senha_cad" name="senha" 
                                               placeholder="Digite sua senha" required>
                                    </div>
                                    
                                    <div class="d-grid">
                                        <button type="submit" class="btn btn-coffee btn-lg">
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

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    <script>
        // Máscara para CPF
        document.getElementById('cpf').addEventListener('input', function(e) {
            let value = e.target.value.replace(/\D/g, '');
            value = value.replace(/(\d{3})(\d)/, '$1.$2');
            value = value.replace(/(\d{3})(\d)/, '$1.$2');
            value = value.replace(/(\d{3})(\d{1,2})$/, '$1-$2');
            e.target.value = value;
        });

        // Máscara para telefone
        document.getElementById('telefone').addEventListener('input', function(e) {
            let value = e.target.value.replace(/\D/g, '');
            value = value.replace(/(\d{2})(\d)/, '($1) $2');
            value = value.replace(/(\d{5})(\d)/, '$1-$2');
            e.target.value = value;
        });
    </script>
</body>
</html>