package com.jhonatanteles.notificacao.infraestructure.exeptions;

public class EmailExeption extends RuntimeException{
    public EmailExeption(String mensagem){
        super(mensagem);
    }
    public EmailExeption(String mensagem, Throwable throwable){
        super(mensagem, throwable);
    }
}
