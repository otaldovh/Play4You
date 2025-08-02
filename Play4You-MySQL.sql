CREATE DATABASE play4you;
USE play4you;

CREATE TABLE Usuario (
    idUsuario INT AUTO_INCREMENT PRIMARY KEY,
    email VARCHAR(100) NOT NULL,
    telefone VARCHAR(20),
    senha VARCHAR(50) NOT NULL
);

CREATE TABLE Cliente (
    idCliente INT AUTO_INCREMENT PRIMARY KEY,
    idUsuario INT NOT NULL,
    categoria VARCHAR(50),
    FOREIGN KEY (idUsuario) REFERENCES Usuario(idUsuario)
);

CREATE TABLE Vendedor (
    idVendedor INT AUTO_INCREMENT PRIMARY KEY,
    idUsuario INT NOT NULL,
    tipo VARCHAR(50),
    FOREIGN KEY (idUsuario) REFERENCES Usuario(idUsuario)
);

CREATE TABLE Plano (
    idPlano INT AUTO_INCREMENT PRIMARY KEY,
    tipo VARCHAR(50)
);

CREATE TABLE ClientePlano (
    idCliente INT NOT NULL,
    idPlano INT NOT NULL,
    PRIMARY KEY (idCliente, idPlano),
    FOREIGN KEY (idCliente) REFERENCES Cliente(idCliente),
    FOREIGN KEY (idPlano) REFERENCES Plano(idPlano)
);

CREATE TABLE VendedorPlano (
    idVendedor INT NOT NULL,
    idPlano INT NOT NULL,
    PRIMARY KEY (idVendedor, idPlano),
    FOREIGN KEY (idVendedor) REFERENCES Vendedor(idVendedor),
    FOREIGN KEY (idPlano) REFERENCES Plano(idPlano)
);

CREATE TABLE Envio (
    idEnvio INT AUTO_INCREMENT PRIMARY KEY,
    idCliente INT NOT NULL,
    idVendedor INT NOT NULL,
    meio VARCHAR(50),
    FOREIGN KEY (idCliente) REFERENCES Cliente(idCliente),
    FOREIGN KEY (idVendedor) REFERENCES Vendedor(idVendedor)
);

CREATE TABLE Avaliacao (
    idAvaliacao INT AUTO_INCREMENT PRIMARY KEY,
    idCliente INT NOT NULL,
    idVendedor INT NOT NULL,
    nota INT,
    comentario TEXT,
    FOREIGN KEY (idCliente) REFERENCES Cliente(idCliente),
    FOREIGN KEY (idVendedor) REFERENCES Vendedor(idVendedor)
);

CREATE TABLE Comunicacao (
    idComunicacao INT AUTO_INCREMENT PRIMARY KEY,
    idCliente INT NOT NULL,
    idVendedor INT NOT NULL,
    mensagem TEXT,
    dataHora TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (idCliente) REFERENCES Cliente(idCliente),
    FOREIGN KEY (idVendedor) REFERENCES Vendedor(idVendedor)
);