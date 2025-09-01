package br.com.cafepontos.controller;

import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import utils.Conexao;

import java.io.IOException;
import java.sql.Connection;
import java.sql.SQLException;
import java.time.LocalDateTime;
import java.util.List;

import br.com.cafepontos.dao.ClienteDao;
import br.com.cafepontos.dao.RecompensaDao;
import br.com.cafepontos.model.Atendente;
import br.com.cafepontos.model.Cliente;
import br.com.cafepontos.model.Recompensa;
import br.com.cafepontos.model.Resgate;

@WebServlet("/recompensa")
public class RecompensaController extends HttpServlet {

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

        try (Connection conn = Conexao.getConexao()) {
            RecompensaDao recompensaDao = new RecompensaDao(conn);

            if ("listar".equals(acao)) {
                List<Recompensa> recompensas = recompensaDao.listarTodas(); // Só recompensas visíveis
                request.setAttribute("recompensas", recompensas);
                request.getRequestDispatcher("lista_recompensas.jsp").forward(request, response);

            } else if ("listarResgates".equals(acao)) {
                List<Resgate> resgates = recompensaDao.listarTodosResgates();
                request.setAttribute("resgates", resgates);
                request.getRequestDispatcher("lista_resgates.jsp").forward(request, response);

            } else if ("meusResgates".equals(acao)) {
                HttpSession sessao = request.getSession();
                Cliente cliente = (Cliente) sessao.getAttribute("clienteLogado");

                if (cliente != null) {
                    List<Resgate> resgates = recompensaDao.listarResgatesPorCliente(cliente.getId());
                    request.setAttribute("resgates", resgates);
                    request.getRequestDispatcher("meus_resgates.jsp").forward(request, response);
                } else {
                    response.sendRedirect("login_cliente.jsp");
                }



            } else if ("reativar".equals(acao)) {
                // Nova funcionalidade para reativar recompensas ocultas
                HttpSession sessao = request.getSession();
                Atendente atendente = (Atendente) sessao.getAttribute("atendenteLogado");
                
                if (atendente == null) {
                    request.setAttribute("erro", "Acesso negado. Apenas atendentes podem reativar recompensas.");
                    request.getRequestDispatcher("erro.jsp").forward(request, response);
                    return;
                }
                
                int recompensaId = Integer.parseInt(request.getParameter("id"));
                recompensaDao.reativar(recompensaId);
                
                request.setAttribute("mensagem", "Recompensa reativada com sucesso!");
                response.sendRedirect(request.getContextPath() + "/recompensa?acao=listar");

            } else if ("listarTodasIncluindoOcultas".equals(acao)) {
                // Para administradores verem todas as recompensas, incluindo ocultas
                HttpSession sessao = request.getSession();
                Atendente atendente = (Atendente) sessao.getAttribute("atendenteLogado");
                
                if (atendente == null) {
                    request.setAttribute("erro", "Acesso negado.");
                    request.getRequestDispatcher("erro.jsp").forward(request, response);
                    return;
                }
                
                List<Recompensa> todasRecompensas = recompensaDao.listarTodasIncluindoInvisiveis();
                request.setAttribute("recompensas", todasRecompensas);
                request.setAttribute("incluindoOcultas", true);
                request.getRequestDispatcher("lista_recompensas.jsp").forward(request, response);
            }

        } catch (SQLException e) {
            e.printStackTrace();
            request.setAttribute("erro", "Erro ao carregar dados.");
            request.getRequestDispatcher("erro.jsp").forward(request, response);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
        throws ServletException, IOException {

        String acao = request.getParameter("acao");

        try (Connection conn = Conexao.getConexao()) {
            RecompensaDao recompensaDao = new RecompensaDao(conn);
            ClienteDao clienteDao = new ClienteDao(conn);

            switch (acao) {

                case "resgatar":
                    int recompensaId = Integer.parseInt(request.getParameter("recompensaId"));

                    HttpSession sessao = request.getSession();
                    Cliente cliente = (Cliente) sessao.getAttribute("clienteLogado");

                    if (cliente == null) {
                        response.sendRedirect("login_cliente.jsp");
                        return;
                    }

                    Recompensa recompensa = recompensaDao.buscarPorId(recompensaId);
                    
                    // Verificar se a recompensa existe e está visível
                    if (recompensa == null || recompensa.isInvisivel()) {
                        request.setAttribute("erro", "Recompensa não encontrada ou não está mais disponível.");
                        request.getRequestDispatcher("lista_recompensas.jsp").forward(request, response);
                        return;
                    }
                    
                    if (cliente.getPontos() < recompensa.getPontosNecessarios()) {
                        request.setAttribute("erro", "Você não tem pontos suficientes.");
                        request.getRequestDispatcher("lista_recompensas.jsp").forward(request, response);
                        return;
                    }

                    // Solicita resgate
                    Resgate resgate = new Resgate();
                    resgate.setClienteId(cliente.getId());
                    resgate.setRecompensaId(recompensaId);
                    resgate.setData(LocalDateTime.now());
                    resgate.setAprovado(false);

                    recompensaDao.solicitarResgate(resgate);

                    // Atualiza pontos do cliente
                    cliente.setPontos(cliente.getPontos() - recompensa.getPontosNecessarios());
                    clienteDao.atualizar(cliente);
                    sessao.setAttribute("clienteLogado", cliente);

                    request.getSession().setAttribute("mensagem", "Resgate solicitado com sucesso!");
                    response.sendRedirect("dashboard_cliente.jsp");
                    break;

                case "cadastrarRecompensa":
                    // Verificar se é atendente
                    HttpSession sessaoPost = request.getSession();
                    Atendente atendentePost = (Atendente) sessaoPost.getAttribute("atendenteLogado");
                    
                    if (atendentePost == null) {
                        request.setAttribute("erro", "Acesso negado. Apenas atendentes podem cadastrar recompensas.");
                        request.getRequestDispatcher("erro.jsp").forward(request, response);
                        return;
                    }

                    Recompensa nova = new Recompensa();
                    nova.setNome(request.getParameter("nome"));
                    nova.setDescricao(request.getParameter("descricao"));
                    nova.setPontosNecessarios(Integer.parseInt(request.getParameter("pontos")));
                    recompensaDao.inserir(nova);

                    request.getSession().setAttribute("mensagem", "Recompensa cadastrada com sucesso!");
                    response.sendRedirect(request.getContextPath() + "/recompensa?acao=listar");
                    break;

                case "aprovarResgate":
                    int resgateId = Integer.parseInt(request.getParameter("resgateId"));
                    recompensaDao.aprovarResgate(resgateId);
                    request.getSession().setAttribute("mensagem", "Resgate aprovado com sucesso!");
                    response.sendRedirect(request.getContextPath() + "/recompensa?acao=listarResgates");
                    break;

                case "atualizarRecompensa":
                    // Verificar se é atendente
                    HttpSession sessaoUpdate = request.getSession();
                    Atendente atendenteUpdate = (Atendente) sessaoUpdate.getAttribute("atendenteLogado");
                    
                    if (atendenteUpdate == null) {
                        request.setAttribute("erro", "Acesso negado. Apenas atendentes podem atualizar recompensas.");
                        request.getRequestDispatcher("erro.jsp").forward(request, response);
                        return;
                    }

                    int id = Integer.parseInt(request.getParameter("id"));
                    Recompensa recompensaAtualizada = new Recompensa();
                    recompensaAtualizada.setId(id);
                    recompensaAtualizada.setNome(request.getParameter("nome"));
                    recompensaAtualizada.setDescricao(request.getParameter("descricao"));
                    recompensaAtualizada.setPontosNecessarios(Integer.parseInt(request.getParameter("pontos")));
                    recompensaDao.atualizar(recompensaAtualizada);

                    request.getSession().setAttribute("mensagem", "Recompensa atualizada com sucesso!");
                    response.sendRedirect(request.getContextPath() + "/recompensa?acao=listar");
                    break;

                case "deletar":
                    // Verificar se é um atendente logado
                    HttpSession sessaoDelete = request.getSession();
                    Atendente atendenteDelete = (Atendente) sessaoDelete.getAttribute("atendenteLogado");
                    
                    if (atendenteDelete == null) {
                        request.getSession().setAttribute("erro", "Acesso negado. Apenas atendentes podem excluir recompensas.");
                        response.sendRedirect(request.getContextPath() + "/recompensa?acao=listar");
                        return;
                    }
                    
                    int recompensaIdDelete = Integer.parseInt(request.getParameter("id"));
                    
                    // Verificar se a recompensa já foi resgatada
                    boolean foiResgatada = recompensaDao.foiResgatada(recompensaIdDelete);
                    
                    // Executar soft delete ou delete físico
                    recompensaDao.deletar(recompensaIdDelete);
                    
                    if (foiResgatada) {
                        request.getSession().setAttribute("mensagem", "Recompensa ocultada do catálogo (já foi resgatada anteriormente).");
                    } else {
                        request.getSession().setAttribute("mensagem", "Recompensa excluída permanentemente.");
                    }
                    
                    response.sendRedirect(request.getContextPath() + "/recompensa?acao=listar");
                    break;

                case "reativar":
                    // Reativar recompensa oculta
                    HttpSession sessaoReativar = request.getSession();
                    Atendente atendenteReativar = (Atendente) sessaoReativar.getAttribute("atendenteLogado");
                    
                    if (atendenteReativar == null) {
                        request.setAttribute("erro", "Acesso negado.");
                        request.getRequestDispatcher("erro.jsp").forward(request, response);
                        return;
                    }
                    
                    int recompensaIdReativar = Integer.parseInt(request.getParameter("id"));
                    recompensaDao.reativar(recompensaIdReativar);
                    
                    request.getSession().setAttribute("mensagem", "Recompensa reativada com sucesso!");
                    response.sendRedirect(request.getContextPath() + "/recompensa?acao=listar");
                    break;

                default:
                    response.sendRedirect("dashboard_atendente.jsp");
            }

        } catch (SQLException e) {
            System.out.println("===============================");
            e.printStackTrace();
            request.getSession().setAttribute("erro", "Erro ao processar ação.");
            response.sendRedirect("erro.jsp");
        }
    }
}

