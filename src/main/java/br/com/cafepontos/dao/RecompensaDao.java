package br.com.cafepontos.dao;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

import br.com.cafepontos.model.Recompensa;
import br.com.cafepontos.model.Resgate;

public class RecompensaDao {

    private Connection conexao;

    public RecompensaDao(Connection conexao) {
        this.conexao = conexao;
    }

    // --- FUNÇÕES DE RECOMPENSA ---

    public void inserir(Recompensa recompensa) throws SQLException {
        String sql = "INSERT INTO Recompensa (nome_rp, descricao_rp, pontos_rp, invisivel_rp) VALUES (?, ?, ?, ?)";
        try (PreparedStatement stmt = conexao.prepareStatement(sql)) {
            stmt.setString(1, recompensa.getNome());
            stmt.setString(2, recompensa.getDescricao());
            stmt.setInt(3, recompensa.getPontosNecessarios());
            stmt.setBoolean(4, false); // Nova recompensa sempre visível
            stmt.executeUpdate();
        }
    }

    public Recompensa buscarPorId(int id) throws SQLException {
        String sql = "SELECT * FROM Recompensa WHERE id_rp = ?";
        try (PreparedStatement stmt = conexao.prepareStatement(sql)) {
            stmt.setInt(1, id);
            ResultSet rs = stmt.executeQuery();

            if (rs.next()) {
                return construirRecompensa(rs);
            }
        }
        return null;
    }

    // Listar apenas recompensas visíveis (não deletadas)
    public List<Recompensa> listarTodas() throws SQLException {
        List<Recompensa> recompensas = new ArrayList<>();
        String sql = "SELECT * FROM Recompensa WHERE invisivel_rp = 0";
        try (PreparedStatement stmt = conexao.prepareStatement(sql);
             ResultSet rs = stmt.executeQuery()) {

            while (rs.next()) {
                recompensas.add(construirRecompensa(rs));
            }
        }
        return recompensas;
    }

    // Listar todas incluindo as invisíveis (para administradores, se necessário)
    public List<Recompensa> listarTodasIncluindoInvisiveis() throws SQLException {
        List<Recompensa> recompensas = new ArrayList<>();
        String sql = "SELECT * FROM Recompensa";
        try (PreparedStatement stmt = conexao.prepareStatement(sql);
             ResultSet rs = stmt.executeQuery()) {

            while (rs.next()) {
                recompensas.add(construirRecompensa(rs));
            }
        }
        return recompensas;
    }

    public void atualizar(Recompensa recompensa) throws SQLException {
        String sql = "UPDATE Recompensa SET nome_rp = ?, descricao_rp = ?, pontos_rp = ? WHERE id_rp = ?";
        try (PreparedStatement stmt = conexao.prepareStatement(sql)) {
            stmt.setString(1, recompensa.getNome());
            stmt.setString(2, recompensa.getDescricao());
            stmt.setInt(3, recompensa.getPontosNecessarios());
            stmt.setInt(4, recompensa.getId());
            stmt.executeUpdate();
        }
    }

    // Verificar se a recompensa já foi resgatada
    public boolean foiResgatada(int recompensaId) throws SQLException {
        String sql = "SELECT COUNT(*) as total FROM Resgate WHERE recompensa_id = ?";
        try (PreparedStatement stmt = conexao.prepareStatement(sql)) {
            stmt.setInt(1, recompensaId);
            ResultSet rs = stmt.executeQuery();
            if (rs.next()) {
                return rs.getInt("total") > 0;
            }
        }
        return false;
    }

    // Soft delete - marcar como invisível se foi resgatada, deletar fisicamente se não foi
    public void deletar(int id) throws SQLException {
        if (foiResgatada(id)) {
            // Soft delete - marcar como invisível
            String sql = "UPDATE Recompensa SET invisivel_rp = 1 WHERE id_rp = ?";
            try (PreparedStatement stmt = conexao.prepareStatement(sql)) {
                stmt.setInt(1, id);
                stmt.executeUpdate();
            }
        } else {
            // Delete físico - pode remover completamente
            String sql = "DELETE FROM Recompensa WHERE id_rp = ?";
            try (PreparedStatement stmt = conexao.prepareStatement(sql)) {
                stmt.setInt(1, id);
                stmt.executeUpdate();
            }
        }
    }

    // Reativar recompensa (tornar visível novamente)
    public void reativar(int id) throws SQLException {
        String sql = "UPDATE Recompensa SET invisivel_rp = 0 WHERE id_rp = ?";
        try (PreparedStatement stmt = conexao.prepareStatement(sql)) {
            stmt.setInt(1, id);
            stmt.executeUpdate();
        }
    }

    private Recompensa construirRecompensa(ResultSet rs) throws SQLException {
        Recompensa recompensa = new Recompensa();
        recompensa.setId(rs.getInt("id_rp"));
        recompensa.setNome(rs.getString("nome_rp"));
        recompensa.setDescricao(rs.getString("descricao_rp"));
        recompensa.setPontosNecessarios(rs.getInt("pontos_rp"));
        recompensa.setInvisivel(rs.getBoolean("invisivel_rp"));
        return recompensa;
    }

    // --- FUNÇÕES DE RESGATE ---

    public void solicitarResgate(Resgate resgate) throws SQLException {
        String sql = "INSERT INTO Resgate (aprovacao_rg, data_rg, cliente_id, recompensa_id) VALUES (?, ?, ?, ?)";
        try (PreparedStatement stmt = conexao.prepareStatement(sql)) {
            stmt.setBoolean(1, resgate.isAprovado());
            stmt.setTimestamp(2, Timestamp.valueOf(resgate.getData()));
            stmt.setInt(3, resgate.getClienteId());
            stmt.setInt(4, resgate.getRecompensaId());
            stmt.executeUpdate();
        }
    }

    public void aprovarResgate(int resgateId) throws SQLException {
        String sql = "UPDATE Resgate SET aprovacao_rg = 1 WHERE id_rg = ?";
        try (PreparedStatement stmt = conexao.prepareStatement(sql)) {
            stmt.setInt(1, resgateId);
            stmt.executeUpdate();
        }
    }

    public List<Resgate> listarResgatesPorCliente(int clienteId) throws SQLException {
        List<Resgate> lista = new ArrayList<>();
        String sql = "SELECT * FROM Resgate WHERE cliente_id = ?";
        try (PreparedStatement stmt = conexao.prepareStatement(sql)) {
            stmt.setInt(1, clienteId);
            ResultSet rs = stmt.executeQuery();
            while (rs.next()) {
                lista.add(construirResgate(rs));
            }
        }
        return lista;
    }

    public List<Resgate> listarTodosResgates() throws SQLException {
        List<Resgate> lista = new ArrayList<>();
        String sql = "SELECT * FROM Resgate";
        try (PreparedStatement stmt = conexao.prepareStatement(sql);
             ResultSet rs = stmt.executeQuery()) {
            while (rs.next()) {
                lista.add(construirResgate(rs));
            }
        }
        return lista;
    }

    private Resgate construirResgate(ResultSet rs) throws SQLException {
        Resgate resgate = new Resgate();
        resgate.setId(rs.getInt("id_rg"));
        resgate.setAprovado(rs.getBoolean("aprovacao_rg"));
        resgate.setData(rs.getTimestamp("data_rg").toLocalDateTime());
        resgate.setClienteId(rs.getInt("cliente_id"));
        resgate.setRecompensaId(rs.getInt("recompensa_id"));
        return resgate;
    }
}