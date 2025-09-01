package br.com.cafepontos.model;

import java.time.LocalDateTime;

public class Transacao {

    private int id;
    private double valorCompra;
    private int pontosGanhos;
    private LocalDateTime data;
    private int clienteId;
    private int atendenteId;

    // Construtores
    public Transacao() {}

    public Transacao(int id, double valorCompra, int pontosGanhos, LocalDateTime data, int clienteId, int atendenteId) {
        this.id = id;
        this.valorCompra = valorCompra;
        this.pontosGanhos = pontosGanhos;
        this.data = data;
        this.clienteId = clienteId;
        this.atendenteId = atendenteId;
    }
    
    public Transacao(double valorCompra, int pontosGanhos, LocalDateTime data, int clienteId, int atendenteId) {
        this.valorCompra = valorCompra;
        this.pontosGanhos = pontosGanhos;
        this.data = data;
        this.clienteId = clienteId;
        this.atendenteId = atendenteId;
    }

    // Getters e Setters
    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public double getValorCompra() {
        return valorCompra;
    }

    public void setValorCompra(double valor) {
        this.valorCompra = valor;
    }

    public int getPontosGanhos() {
        return pontosGanhos;
    }

    public void setPontosGanhos(int pontosGanhos) {
        this.pontosGanhos = pontosGanhos;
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

    public int getAtendenteId() {
        return atendenteId;
    }

    public void setAtendenteId(int atendenteId) {
        this.atendenteId = atendenteId;
    }

    @Override
    public String toString() {
        return "Transacao [id=" + id + ", valorCompra=" + valorCompra +
               ", pontosGanhos=" + pontosGanhos + ", data=" + data +
               ", clienteId=" + clienteId + ", atendenteId=" + atendenteId + "]";
    }
}