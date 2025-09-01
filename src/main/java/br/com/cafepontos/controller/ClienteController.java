package br.com.cafepontos.controller;

import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import jakarta.servlet.http.HttpSession;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.Cookie;
import java.net.URLEncoder;
import java.nio.charset.StandardCharsets;
import utils.Conexao;

import java.io.IOException;
import java.sql.Connection;
import java.sql.SQLException;
import java.time.LocalDateTime;
import java.util.List;

import br.com.cafepontos.dao.ClienteDao;
import br.com.cafepontos.model.Cliente;

@WebServlet("/cliente")
public class ClienteController extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
        throws ServletException, IOException {

        String acao = request.getParameter("acao");

        // Exibir mensagens flash
        if (request.getSession().getAttribute("mensagem") != null) {
            request.setAttribute("mensagem", request.getSession().getAttribute("mensagem"));
            request.getSession().removeAttribute("mensagem");
        }
        if (request.getSession().getAttribute("erro") != null) {
            request.setAttribute("erro", request.getSession().getAttribute("erro"));
            request.getSession().removeAttribute("erro");
        }

        if ("logout".equals(acao)) {
            request.getSession().invalidate();
            response.sendRedirect(request.getContextPath() + "/login_cliente.jsp");
            
        } else if ("ranking".equals(acao)) {
            // NOVA FUNCIONALIDADE - Ranking dos clientes
            try (Connection conn = Conexao.getConexao()) {
                ClienteDao clienteDao = new ClienteDao(conn);
                
                // Buscar top 10 clientes
                List<Cliente> top10 = clienteDao.buscarTop10Clientes();
                request.setAttribute("top10", top10);
                
                // Verificar se há cliente logado
                HttpSession session = request.getSession();
                Cliente clienteLogado = (Cliente) session.getAttribute("clienteLogado");
                
                if (clienteLogado != null) {
                    // Buscar posição do cliente logado
                    int posicaoCliente = clienteDao.buscarPosicaoNoRanking(clienteLogado.getId());
                    request.setAttribute("posicaoCliente", posicaoCliente);
                    
                    // Atualizar dados do cliente logado (caso os pontos tenham sido atualizados)
                    Cliente clienteAtualizado = clienteDao.buscarPorId(clienteLogado.getId());
                    if (clienteAtualizado != null) {
                        session.setAttribute("clienteLogado", clienteAtualizado);
                        request.setAttribute("clienteLogado", clienteAtualizado);
                    }
                }
                
                // Buscar total de clientes para estatísticas
                int totalClientes = clienteDao.contarTotalClientes();
                request.setAttribute("totalClientes", totalClientes);
                
                RequestDispatcher rd = request.getRequestDispatcher("ranking.jsp");
                rd.forward(request, response);
                
            } catch (SQLException e) {
                e.printStackTrace();
                request.setAttribute("erro", "Erro ao carregar ranking dos clientes.");
                request.getRequestDispatcher("erro.jsp").forward(request, response);
            }
            
        } else {
            // Redireciona para a tela de perfil por padrão
            RequestDispatcher rd = request.getRequestDispatcher("perfil_cliente.jsp");
            rd.forward(request, response);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String acao = request.getParameter("acao");
        
        try (Connection conn = Conexao.getConexao()) {
            ClienteDao dao = new ClienteDao(conn);

            switch (acao) {
                case "cadastrar": {
                    Cliente cliente = new Cliente();
                    cliente.setNome(request.getParameter("nome"));
                    cliente.setCpf(request.getParameter("cpf"));
                    cliente.setEmail(request.getParameter("email"));
                    cliente.setTelefone(request.getParameter("telefone"));
                    cliente.setSenha(request.getParameter("senha")); // Em produção: aplicar hash
                    cliente.setPontos(0);
                    cliente.setDataCadastro(LocalDateTime.now());

                    dao.inserir(cliente);
                    request.getSession().setAttribute("mensagem", "Cadastro realizado com sucesso! Faça login para continuar.");
                    response.sendRedirect(request.getContextPath() + "/login_cliente.jsp");
                    break;
                }

                case "login": {
                    String email = request.getParameter("email");
                    String senha = request.getParameter("senha");

                    Cliente cliente = dao.buscarPorEmail(email);

                    if (cliente != null && cliente.getSenha().equals(senha)) {
                        request.getSession().setAttribute("clienteLogado", cliente);
                        response.sendRedirect(request.getContextPath() + "/dashboard_cliente.jsp");
                    } else {
                        request.getSession().setAttribute("erro", "Email ou senha inválidos");
                        response.sendRedirect(request.getContextPath() + "/login_cliente.jsp");
                    }
                    break;
                }

                case "atualizar": {
                    int id = Integer.parseInt(request.getParameter("id"));
                    Cliente cliente = dao.buscarPorId(id);
                    if (cliente != null) {
                        cliente.setNome(request.getParameter("nome"));
                        cliente.setTelefone(request.getParameter("telefone"));
                        cliente.setSenha(request.getParameter("senha"));
                        dao.atualizar(cliente);
                        request.getSession().setAttribute("clienteLogado", cliente);
                    }
                    request.getSession().setAttribute("mensagem", "Perfil atualizado com sucesso!");
                    response.sendRedirect(request.getContextPath() + "/perfil_cliente.jsp");
                    break;
                }

                case "deletar": {
                    int id = Integer.parseInt(request.getParameter("id"));
                    dao.deletar(id);
                    request.getSession().invalidate();
                    request.getSession().setAttribute("mensagem", "Sua conta foi excluída com sucesso.");
                    response.sendRedirect(request.getContextPath() + "/login_cliente.jsp");
                    break;
                }

                default: {
                    request.setAttribute("erro", "Ação inválida");
                    request.getRequestDispatcher("erro.jsp").forward(request, response);
                    break;
                }
            }

        } catch (SQLException e) {
            e.printStackTrace();
            request.setAttribute("erro", "Erro ao processar solicitação");
            request.getRequestDispatcher("erro.jsp").forward(request, response);
        }
    }
}