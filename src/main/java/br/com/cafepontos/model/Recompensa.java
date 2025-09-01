package br.com.cafepontos.model;

public class Recompensa {

    private int id;
    private String nome;
    private String descricao;
    private int pontosNecessarios;
    private boolean invisivel;

    // Construtores
    public Recompensa() {}

    public Recompensa(int id, String nome, String descricao, int pontosNecessarios, boolean invisivel) {
        this.id = id;
        this.nome = nome;
        this.descricao = descricao;
        this.pontosNecessarios = pontosNecessarios;
        this.invisivel = invisivel;
    }

    public Recompensa(String nome, String descricao, int pontosNecessarios) {
        this.nome = nome;
        this.descricao = descricao;
        this.pontosNecessarios = pontosNecessarios;
        this.invisivel = false; // Por padrão, recompensas são visíveis
    }
    
    // Getters e Setters
    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public String getNome() {
        return nome;
    }

    public void setNome(String nome) {
        this.nome = nome;
    }

    public String getDescricao() {
        return descricao;
    }

    public void setDescricao(String descricao) {
        this.descricao = descricao;
    }

    public int getPontosNecessarios() {
        return pontosNecessarios;
    }

    public void setPontosNecessarios(int pontosNecessarios) {
        this.pontosNecessarios = pontosNecessarios;
    }

    public boolean isInvisivel() {
        return invisivel;
    }

    public void setInvisivel(boolean invisivel) {
        this.invisivel = invisivel;
    }

    @Override
    public String toString() {
        return "Recompensa [id=" + id + ", nome=" + nome +
               ", descricao=" + descricao + ", pontosNecessarios=" + pontosNecessarios + 
               ", invisivel=" + invisivel + "]";
    }
}