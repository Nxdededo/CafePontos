package br.com.cafepontos.model;

import java.time.LocalDateTime;

public class Resgate {

    private int id;
    private boolean aprovado;
    private LocalDateTime data;
    private int clienteId;
    private int recompensaId;

    // Construtores
    public Resgate() {}

    public Resgate(int id, boolean aprovado, LocalDateTime data, int clienteId, int recompensaId) {
        this.id = id;
        this.aprovado = aprovado;
        this.data = data;
        this.clienteId = clienteId;
        this.recompensaId = recompensaId;
    }
    
    public Resgate(boolean aprovado, LocalDateTime data, int clienteId, int recompensaId) {
        this.aprovado = aprovado;
        this.data = data;
        this.clienteId = clienteId;
        this.recompensaId = recompensaId;
    }

    // Getters e Setters
    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public boolean isAprovado() {
        return aprovado;
    }

    public void setAprovado(boolean aprovado) {
        this.aprovado = aprovado;
    }

    public LocalDateTime getData() {
        return data;
    }

    public void setData(LocalDateTime data) {
        this.data = data;
    }

    public int getClienteId() {
        return clienteId;
    }

    public void setClienteId(int clienteId) {
        this.clienteId = clienteId;
    }

    public int getRecompensaId() {
        return recompensaId;
    }

    public void setRecompensaId(int recompensaId) {
        this.recompensaId = recompensaId;
    }

    @Override
    public String toString() {
        return "Resgate [id=" + id + ", aprovado=" + aprovado + ", data=" + data +
               ", clienteId=" + clienteId + ", recompensaId=" + recompensaId + "]";
    }
}