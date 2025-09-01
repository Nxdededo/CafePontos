package br.com.cafepontos.dao;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;
import br.com.cafepontos.model.Transacao;

public class TransacaoDao {

    private Connection conexao;

    public TransacaoDao(Connection conexao) {
        this.conexao = conexao;
    }

    // Inserir nova transaÃ§Ã£o
    public void inserir(Transacao transacao) throws SQLException {
        String sql = "INSERT INTO Transacao (valorCompra_tr, pontosGanhos_tr, data_tr, cliente_id, atendente_id) VALUES (?, ?, ?, ?, ?)";
        try (PreparedStatement stmt = conexao.prepareStatement(sql)) {
            stmt.setDouble(1, transacao.getValorCompra());
            stmt.setInt(2, transacao.getPontosGanhos());
            stmt.setTimestamp(3, Timestamp.valueOf(transacao.getData()));
            stmt.setInt(4, transacao.getClienteId());
            stmt.setInt(5, transacao.getAtendenteId());
            stmt.executeUpdate();
        }
    }

    // Buscar transaÃ§Ã£o por ID
    public Transacao buscarPorId(int id) throws SQLException {
        String sql = "SELECT * FROM Transacao WHERE id_tr = ?";
        try (PreparedStatement stmt = conexao.prepareStatement(sql)) {
            stmt.setInt(1, id);
            ResultSet rs = stmt.executeQuery();

            if (rs.next()) {
                return construirTransacao(rs);
            }
        }
        return null;
    }

    // Listar todas as transaÃ§Ãµes
    public List<Transacao> listarTodas() throws SQLException {
        List<Transacao> transacoes = new ArrayList<>();
        String sql = "SELECT * FROM Transacao";
        try (PreparedStatement stmt = conexao.prepareStatement(sql);
             ResultSet rs = stmt.executeQuery()) {

            while (rs.next()) {
                transacoes.add(construirTransacao(rs));
            }
        }
        return transacoes;
    }

    // Listar transaÃ§Ãµes por cliente
    public List<Transacao> listarPorCliente(int clienteId) throws SQLException {
        List<Transacao> transacoes = new ArrayList<>();
        String sql = "SELECT * FROM Transacao WHERE cliente_id = ?";
        try (PreparedStatement stmt = conexao.prepareStatement(sql)) {
            stmt.setInt(1, clienteId);
            ResultSet rs = stmt.executeQuery();

            while (rs.next()) {
                transacoes.add(construirTransacao(rs));
            }
        }
        return transacoes;
    }

    // MÃ©todo auxiliar para montar objeto
    private Transacao construirTransacao(ResultSet rs) throws SQLException {
        Transacao transacao = new Transacao();
        transacao.setId(rs.getInt("id_tr"));
        transacao.setValorCompra(rs.getDouble("valorCompra_tr"));
        transacao.setPontosGanhos(rs.getInt("pontosGanhos_tr"));
        transacao.setData(rs.getTimestamp("data_tr").toLocalDateTime());
        transacao.setClienteId(rs.getInt("cliente_id"));
        transacao.setAtendenteId(rs.getInt("atendente_id"));
        return transacao;
    }
}