package br.com.cafepontos.dao;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;
import br.com.cafepontos.model.Cliente;

public class ClienteDao {

    private Connection conexao;

    public ClienteDao(Connection conexao) {
        this.conexao = conexao;
    }

    // Inserir novo cliente
    public void inserir(Cliente cliente) throws SQLException {
        String sql = "INSERT INTO Cliente (nome_cl, cpf_cl, email_cl, telefone_cl, senha_cl, pontos_cl, dataCadastro_cl) " +
                     "VALUES (?, ?, ?, ?, ?, ?, ?)";
        try (PreparedStatement stmt = conexao.prepareStatement(sql)) {
            stmt.setString(1, cliente.getNome());
            stmt.setString(2, cliente.getCpf().replaceAll("[^0-9]", "")); // garante sÃ³ nÃºmeros
            stmt.setString(3, cliente.getEmail().trim().toLowerCase());
            stmt.setString(4, cliente.getTelefone());
            stmt.setString(5, cliente.getSenha());
            stmt.setInt(6, cliente.getPontos());
            stmt.setTimestamp(7, Timestamp.valueOf(cliente.getDataCadastro()));
            stmt.executeUpdate();
        }
    }

    // Buscar cliente por ID
    public Cliente buscarPorId(int id) throws SQLException {
        String sql = "SELECT * FROM Cliente WHERE id_cl = ?";
        try (PreparedStatement stmt = conexao.prepareStatement(sql)) {
            stmt.setInt(1, id);
            try (ResultSet rs = stmt.executeQuery()) {
                if (rs.next()) {
                    return construirCliente(rs);
                }
            }
        }
        return null;
    }

    // Buscar todos os clientes
    public List<Cliente> listarTodos() throws SQLException {
        List<Cliente> clientes = new ArrayList<>();
        String sql = "SELECT * FROM Cliente";
        try (PreparedStatement stmt = conexao.prepareStatement(sql);
             ResultSet rs = stmt.executeQuery()) {
            while (rs.next()) {
                clientes.add(construirCliente(rs));
            }
        }
        return clientes;
    }

    // Atualizar cliente
    public void atualizar(Cliente cliente) throws SQLException {
        String sql = "UPDATE Cliente SET nome_cl = ?, cpf_cl = ?, email_cl = ?, telefone_cl = ?, senha_cl = ?, pontos_cl = ? " +
                     "WHERE id_cl = ?";
        try (PreparedStatement stmt = conexao.prepareStatement(sql)) {
            stmt.setString(1, cliente.getNome());
            stmt.setString(2, cliente.getCpf().replaceAll("[^0-9]", ""));
            stmt.setString(3, cliente.getEmail().trim().toLowerCase());
            stmt.setString(4, cliente.getTelefone());
            stmt.setString(5, cliente.getSenha());
            stmt.setInt(6, cliente.getPontos());
            stmt.setInt(7, cliente.getId());
            stmt.executeUpdate();
        }
    }

    // Deletar cliente
    public void deletar(int id) throws SQLException {
        String sql = "DELETE FROM Cliente WHERE id_cl = ?";
        try (PreparedStatement stmt = conexao.prepareStatement(sql)) {
            stmt.setInt(1, id);
            stmt.executeUpdate();
        }
    }

    // Buscar cliente por CPF (corrigido)
    public Cliente buscarPorCpf(String cpf) throws SQLException {
        String sql = "SELECT * FROM Cliente WHERE cpf_cl = ?";
        try (PreparedStatement stmt = conexao.prepareStatement(sql)) {
            stmt.setString(1, cpf.replaceAll("[^0-9]", "")); // garante comparaÃ§Ã£o sem formataÃ§Ã£o
            try (ResultSet rs = stmt.executeQuery()) {
                if (rs.next()) {
                    return construirCliente(rs);
                }
            }
        }
        return null;
    }

    // Buscar cliente por Email (novo mÃ©todo)
    public Cliente buscarPorEmail(String email) throws SQLException {
    	
        String sql = "SELECT * FROM Cliente WHERE LOWER(email_cl) = ?";
        try (PreparedStatement stmt = conexao.prepareStatement(sql)) {
            stmt.setString(1, email.trim().toLowerCase());
            try (ResultSet rs = stmt.executeQuery()) {
                if (rs.next()) {
                    return construirCliente(rs);
                }
            }
        }
        return null;
    }

    // MÃ©todo auxiliar
    private Cliente construirCliente(ResultSet rs) throws SQLException {
        Cliente cliente = new Cliente();
        cliente.setId(rs.getInt("id_cl"));
        cliente.setNome(rs.getString("nome_cl"));
        cliente.setCpf(rs.getString("cpf_cl"));
        cliente.setEmail(rs.getString("email_cl"));
        cliente.setTelefone(rs.getString("telefone_cl"));
        cliente.setSenha(rs.getString("senha_cl"));
        cliente.setPontos(rs.getInt("pontos_cl"));
        Timestamp ts = rs.getTimestamp("dataCadastro_cl");
        if (ts != null) {
            cliente.setDataCadastro(ts.toLocalDateTime());
        }
        return cliente;
    }
    
 // Buscar top 10 clientes por pontos
    public List<Cliente> buscarTop10Clientes() throws SQLException {
        List<Cliente> clientes = new ArrayList<>();
        String sql = "SELECT * FROM Cliente ORDER BY pontos_cl DESC LIMIT 10";
        try (PreparedStatement stmt = conexao.prepareStatement(sql);
             ResultSet rs = stmt.executeQuery()) {
            while (rs.next()) {
                clientes.add(construirCliente(rs));
            }
        }
        return clientes;
    }

    // Buscar posição do cliente no ranking
    public int buscarPosicaoNoRanking(int clienteId) throws SQLException {
        String sql = "SELECT posicao FROM (" +
                     "SELECT id_cl, ROW_NUMBER() OVER (ORDER BY pontos_cl DESC) as posicao " +
                     "FROM Cliente" +
                     ") ranked WHERE id_cl = ?";
        try (PreparedStatement stmt = conexao.prepareStatement(sql)) {
            stmt.setInt(1, clienteId);
            try (ResultSet rs = stmt.executeQuery()) {
                if (rs.next()) {
                    return rs.getInt("posicao");
                }
            }
        }
        return 0; // Caso não encontre
    }

    // Buscar total de clientes cadastrados
    public int contarTotalClientes() throws SQLException {
        String sql = "SELECT COUNT(*) as total FROM Cliente";
        try (PreparedStatement stmt = conexao.prepareStatement(sql);
             ResultSet rs = stmt.executeQuery()) {
            if (rs.next()) {
                return rs.getInt("total");
            }
        }
        return 0;
    }
}