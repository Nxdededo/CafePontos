<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="pt-br">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>CafePoints - Sistema de Fidelidade</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
    <style>
        body {
            background: linear-gradient(135deg, #8B4513 0%, #D2691E 100%);
            min-height: 100vh;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }
        .hero-section {
            padding: 100px 0;
            color: white;
            text-align: center;
        }
        .card {
            border: none;
            border-radius: 15px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.1);
            transition: transform 0.3s ease;
        }
        .card:hover {
            transform: translateY(-5px);
        }
        .btn-coffee {
            background: linear-gradient(45deg, #8B4513, #A0522D);
            border: none;
            color: white;
            padding: 12px 30px;
            border-radius: 25px;
            font-weight: 600;
            transition: all 0.3s ease;
        }
        .btn-coffee:hover {
            background: linear-gradient(45deg, #A0522D, #CD853F);
            color: white;
            transform: translateY(-2px);
        }
        .feature-icon {
            font-size: 3rem;
            color: #8B4513;
            margin-bottom: 20px;
        }
    </style>
</head>
<body>
    <nav class="navbar navbar-expand-lg navbar-dark bg-dark">
        <div class="container">
            <a class="navbar-brand" href="#">
                <i class="fas fa-coffee"></i> CafePoints
            </a>
            <div class="navbar-nav ms-auto">
                <a class="nav-link" href="login_cliente.jsp">Área do Cliente</a>
                <a class="nav-link" href="login_atendente.jsp">Área do Funcionário</a>
            </div>
        </div>
    </nav>

    <section class="hero-section">
        <div class="container">
            <div class="row">
                <div class="col-lg-6 mx-auto">
                    <h1 class="display-4 mb-4">
                        <i class="fas fa-coffee"></i> CafePoints
                    </h1>
                    <p class="lead mb-4">
                        Seu programa de fidelidade favorito! Acumule pontos a cada compra e troque por recompensas incríveis.
                    </p>
                    <div class="d-flex gap-3 justify-content-center">
                        <a href="login_cliente.jsp" class="btn btn-coffee btn-lg">
                            <i class="fas fa-user"></i> Sou Cliente
                        </a>
                        <a href="login_atendente.jsp" class="btn btn-outline-light btn-lg">
                            <i class="fas fa-users"></i> Sou Funcionário
                        </a>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <section class="py-5 bg-light">
        <div class="container">
            <div class="row text-center mb-5">
                <div class="col">
                    <h2 class="mb-4">Como Funciona</h2>
                </div>
            </div>
            <div class="row g-4">
                <div class="col-md-4">
                    <div class="card h-100 text-center p-4">
                        <div class="feature-icon">
                            <i class="fas fa-credit-card"></i>
                        </div>
                        <h5 class="card-title">Compre</h5>
                        <p class="card-text">Faça suas compras normalmente em nossa cafeteria</p>
                    </div>
                </div>
                <div class="col-md-4">
                    <div class="card h-100 text-center p-4">
                        <div class="feature-icon">
                            <i class="fas fa-star"></i>
                        </div>
                        <h5 class="card-title">Acumule Pontos</h5>
                        <p class="card-text">Ganhe 1 ponto para cada R$ 1,00 gasto</p>
                    </div>
                </div>
                <div class="col-md-4">
                    <div class="card h-100 text-center p-4">
                        <div class="feature-icon">
                            <i class="fas fa-gift"></i>
                        </div>
                        <h5 class="card-title">Troque</h5>
                        <p class="card-text">Use seus pontos para resgatar produtos gratuitos</p>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <% if (request.getAttribute("erro") != null) { %>
        <div class="alert alert-danger alert-dismissible fade show" role="alert">
            <i class="fas fa-exclamation-triangle"></i> <%= request.getAttribute("erro") %>
            <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
        </div>
    <% } %>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>