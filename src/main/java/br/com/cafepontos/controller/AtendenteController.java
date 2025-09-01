package br.com.cafepontos.controller;

import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import utils.Conexao;

import java.io.IOException;
import java.sql.Connection;
import java.sql.SQLException;
import java.time.LocalDateTime;

import br.com.cafepontos.dao.AtendenteDao;
import br.com.cafepontos.dao.ClienteDao;
import br.com.cafepontos.dao.RecompensaDao;
import br.com.cafepontos.dao.TransacaoDao;
import br.com.cafepontos.model.Atendente;
import br.com.cafepontos.model.Cliente;
import br.com.cafepontos.model.Transacao;

@WebServlet("/atendente")
public class AtendenteController extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
        throws ServletException, IOException {

        String acao = request.getParameter("acao");

        if ("logout".equals(acao)) {
            request.getSession().invalidate();
            response.sendRedirect(request.getContextPath() + "/login_atendente.jsp");
            return;
        }

        RequestDispatcher rd = request.getRequestDispatcher("dashboard_atendente.jsp");
        rd.forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
        throws ServletException, IOException {	
        String acao = request.getParameter("acao");

        try (Connection conn = Conexao.getConexao()) {
            AtendenteDao atendenteDao = new AtendenteDao(conn);
            ClienteDao clienteDao = new ClienteDao(conn);
            TransacaoDao transacaoDao = new TransacaoDao(conn);
            RecompensaDao recompensaDao = new RecompensaDao(conn);
        

            switch (acao) {

                case "cadastrar":
                    Atendente novo = new Atendente();
                    novo.setNome(request.getParameter("nome"));
                    novo.setEmail(request.getParameter("email"));
                    novo.setSenha(request.getParameter("senha"));

                    atendenteDao.inserir(novo);
                    response.sendRedirect(request.getContextPath() + "/login_atendente.jsp");
                    break;

                case "login":

                    String email = request.getParameter("email");
                    String senha = request.getParameter("senha");

                    Atendente atendente = atendenteDao.buscarPorEmail(email);
                    if (atendente != null && atendente.getSenha().equals(senha)) {
                        request.getSession().setAttribute("atendenteLogado", atendente);
                        response.sendRedirect("dashboard_atendente.jsp");
                    } else {
                        request.setAttribute("erro", "Email ou senha invÃ¡lidos.");
                        request.getRequestDispatcher("login_atendente.jsp").forward(request, response);
                    }
                    break;

                case "buscarCliente":
                    String cpf = request.getParameter("cpf");
                    Cliente cliente = clienteDao.buscarPorCpf(cpf);
                    if (cliente != null) {
                        request.setAttribute("clienteEncontrado", cliente);
                    } else {
                        request.setAttribute("erro", "Cliente nÃ£o encontrado.");
                    }
                    request.getRequestDispatcher("dashboard_atendente.jsp").forward(request, response);
                    break;

                case "registrarCompra":
                    int clienteId = Integer.parseInt(request.getParameter("clienteId"));
                    int atendenteId = Integer.parseInt(request.getParameter("atendenteId"));
                    double valor = Double.parseDouble(request.getParameter("valor"));

                    int pontos = (int) valor; // 1 ponto por real, por exemplo

                    Transacao transacao = new Transacao();
                    transacao.setClienteId(clienteId);
                    transacao.setAtendenteId(atendenteId);
                    transacao.setValorCompra(valor);
                    transacao.setPontosGanhos(pontos);
                    transacao.setData(LocalDateTime.now());

                    transacaoDao.inserir(transacao);

                    Cliente clienteAtualizado = clienteDao.buscarPorId(clienteId);
                    clienteAtualizado.setPontos(clienteAtualizado.getPontos() + pontos);
                    clienteDao.atualizar(clienteAtualizado);

                    request.setAttribute("mensagem", "Compra registrada com sucesso!");
                    request.getRequestDispatcher("dashboard_atendente.jsp").forward(request, response);
                    break;

                case "aprovarResgate":
                    int resgateId = Integer.parseInt(request.getParameter("resgateId"));
                    recompensaDao.aprovarResgate(resgateId);

                    request.setAttribute("mensagem", "Resgate aprovado com sucesso!");
                    request.getRequestDispatcher("dashboard_atendente.jsp").forward(request, response);
                    break;

                default:
                    response.sendRedirect("dashboard_atendente.jsp");
            }

        } catch (SQLException e) {
            e.printStackTrace();
            request.setAttribute("erro", "Erro ao processar aÃ§Ã£o.");
            request.getRequestDispatcher("erro.jsp").forward(request, response);
        }
    }
}

