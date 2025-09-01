package br.com.cafepontos.controller;

import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import utils.Conexao;

import java.io.IOException;
import java.sql.Connection;
import java.sql.SQLException;
import java.util.List;

import br.com.cafepontos.dao.TransacaoDao;
import br.com.cafepontos.model.Transacao;

@WebServlet("/transacao")
public class TransacaoController extends HttpServlet {

    /**
	 * 
	 */
	private static final long serialVersionUID = 1L;

	@Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
        throws ServletException, IOException {

        String acao = request.getParameter("acao");

        try (Connection conn = Conexao.getConexao()) {
            TransacaoDao transacaoDao = new TransacaoDao(conn);

            if ("listarTodas".equals(acao)) {
                List<Transacao> transacoes = transacaoDao.listarTodas();
                request.setAttribute("transacoes", transacoes);
                RequestDispatcher rd = request.getRequestDispatcher("transacoes.jsp");
                rd.forward(request, response);

            } else if ("listarPorCliente".equals(acao)) {
                int clienteId = Integer.parseInt(request.getParameter("clienteId"));
                List<Transacao> transacoes = transacaoDao.listarPorCliente(clienteId);
                request.setAttribute("transacoes", transacoes);
                RequestDispatcher rd = request.getRequestDispatcher("transacoes_cliente.jsp");
                rd.forward(request, response);
            }

        } catch (SQLException e) {
            e.printStackTrace();
            request.setAttribute("erro", "Erro ao listar transaÃ§Ãµes.");
            request.getRequestDispatcher("erro.jsp").forward(request, response);
        }
    }
}