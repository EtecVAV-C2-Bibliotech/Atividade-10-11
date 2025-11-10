CREATE TABLE IF NOT EXISTS `clientes` (
  `id` int NOT NULL AUTO_INCREMENT,
  `nome` varchar(100) NOT NULL,
  `email` varchar(100),
  `telefone` varchar(20),
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

INSERT INTO `clientes` (`nome`, `email`, `telefone`) VALUES
	('Gusta', 'gustaetec@email.com', '1234-5678'),
	('Arthur', 'analfabetos@email.com', '9876-5432');

CREATE TABLE IF NOT EXISTS `usuarios` (
  `id` int NOT NULL AUTO_INCREMENT,
  `login` varchar(50) NOT NULL,
  `senha` varchar(255) NOT NULL,
  `nome` varchar(100) NOT NULL,
  `tipo` enum('admin','bibliotecario') NOT NULL DEFAULT 'bibliotecario', -- define somente 2 valores possiveis como um boolean so que tu escolhe
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

-- senha do admin, rapa: ronil333
INSERT INTO `usuarios` (`login`, `senha`, `nome`, `tipo`) VALUES
	('admin', '$2y$10$PpQfJbTj2/tsSxWllr6tuerT/pskilsjBPIhD.CO7fQSPe0tfm.GC', 'Bibliotecário Chefe', 'admin'),
	('Gustavo', '$2y$10$q01V./Y2jPYcdaRJ2.SLc.VkQEJLF5h41VVDc01gR.njr91UnHO2S', 'Atendente gustavo', 'bibliotecario');