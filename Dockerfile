#criando a imagem do docker e a variavel de ambiente env
FROM ubuntu:22.04

ENV DEBIAN_FRONTEND=noninteractive

# Instalação dos serviços que quero que estejam presentes na máquina
# aqui eu posso baixar quais são os seriços que estejam disponíveis na mq
RUN apt-get update && apt-get install -y \
    # baixando o apache
    apache2 \ 
    # baixando o ssh
    openssh-server \ 
    # baixando o ftp
    vsftpd \ 
    # instala o utilitario do supervisor
    supervisor \  
    # baixando a biblioteca pra php
    libapache2-mod-php \ 
    # pacote que inclui os utilitário de rede para descoberta
    net-tools \ 
    # permite que rode comandos como root dentro do container
    sudo \ 
     # baixando a biblioteca pra python 
    python3 \
    # Esse comando serve pra deixar o docker mais leve removendo os arquivos
    # de índice gerados pelo apt-get
    && rm -rf /var/lib/apt/lists/*

# Portas, Supervisor e comando pra inicializar
EXPOSE 2121 2222 8080

# o supervisor age como um gerenciador dos outros processos, ele assume como o
# primeiro processo PID 1 e ele se encarrega de manter os outros serviços
# funcioando, se eles cairem ele poe eles de volta
COPY supervisord.conf /etc/supervisor/conf.d/supervisord.conf

CMD ["/usr/bin/supervisord", "-c", "/etc/supervisor/conf.d/supervisord.conf"]