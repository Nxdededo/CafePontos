package br.com.cafepontos.dao;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;
import br.com.cafepontos.model.Atendente;

public class AtendenteDao {

    private Connection conexao;

    public AtendenteDao(Connection conexao) {
        this.conexao = conexao;
    }

    // Inserir novo atendente
    public void inserir(Atendente atendente) throws SQLException {
        String sql = "INSERT INTO Atendente (nome_at, email_at, senha_at) VALUES (?, ?, ?)";
        try (PreparedStatement stmt = conexao.prepareStatement(sql)) {
            stmt.setString(1, atendente.getNome());
            stmt.setString(2, atendente.getEmail());
            stmt.setString(3, atendente.getSenha());
            stmt.executeUpdate();
        }
    }

    // Buscar atendente por ID
    public Atendente buscarPorId(int id) throws SQLException {
        String sql = "SELECT * FROM Atendente WHERE id_at = ?";
        try (PreparedStatement stmt = conexao.prepareStatement(sql)) {
            stmt.setInt(1, id);
            ResultSet rs = stmt.executeQuery();

            if (rs.next()) {
                return construirAtendente(rs);
            }
        }
        return null;
    }

    // Buscar todos os atendentes
    public List<Atendente> listarTodos() throws SQLException {
        List<Atendente> atendentes = new ArrayList<>();
        String sql = "SELECT * FROM Atendente";
        try (PreparedStatement stmt = conexao.prepareStatement(sql);
             ResultSet rs = stmt.executeQuery()) {

            while (rs.next()) {
                atendentes.add(construirAtendente(rs));
            }
        }
        return atendentes;
    }

    // Atualizar atendente
    public void atualizar(Atendente atendente) throws SQLException {
        String sql = "UPDATE Atendente SET nome_at = ?, email_at = ?, senha_at = ? WHERE id_at = ?";
        try (PreparedStatement stmt = conexao.prepareStatement(sql)) {
            stmt.setString(1, atendente.getNome());
            stmt.setString(2, atendente.getEmail());
            stmt.setString(3, atendente.getSenha());
            stmt.setInt(4, atendente.getId());
            stmt.executeUpdate();
        }
    }

    // Deletar atendente
    public void deletar(int id) throws SQLException {
        String sql = "DELETE FROM Atendente WHERE id_at = ?";
        try (PreparedStatement stmt = conexao.prepareStatement(sql)) {
            stmt.setInt(1, id);
            stmt.executeUpdate();
        }
    }

    // Buscar atendente por e-mail (Ãºtil para login)
    public Atendente buscarPorEmail(String email) throws SQLException {
        String sql = "SELECT * FROM Atendente WHERE email_at = ?";
        try (PreparedStatement stmt = conexao.prepareStatement(sql)) {
            stmt.setString(1, email);
            ResultSet rs = stmt.executeQuery();
            if (rs.next()) {
                return construirAtendente(rs);
            }
        }
        return null;
    }

    // MÃ©todo auxiliar para montar objeto
    private Atendente construirAtendente(ResultSet rs) throws SQLException {
        Atendente atendente = new Atendente();
        atendente.setId(rs.getInt("id_at"));
        atendente.setNome(rs.getString("nome_at"));
        atendente.setEmail(rs.getString("email_at"));
        atendente.setSenha(rs.getString("senha_at"));
        return atendente;
    }
}