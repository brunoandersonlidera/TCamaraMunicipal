-- phpMyAdmin SQL Dump
-- version 5.2.2
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1:3306
-- Tempo de geração: 26/10/2025 às 02:13
-- Versão do servidor: 11.8.3-MariaDB-log
-- Versão do PHP: 7.2.34

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Banco de dados: `u700101648_wrcXd`
--

-- --------------------------------------------------------

--
-- Estrutura para tabela `acesso_rapido`
--

CREATE TABLE `acesso_rapido` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `nome` varchar(255) NOT NULL,
  `descricao` varchar(255) DEFAULT NULL,
  `url` varchar(255) NOT NULL,
  `icone` varchar(255) NOT NULL DEFAULT 'fas fa-link',
  `cor_botao` varchar(255) NOT NULL DEFAULT '#007bff',
  `cor_fonte` varchar(255) NOT NULL DEFAULT '#ffffff',
  `ordem` int(11) NOT NULL DEFAULT 0,
  `ativo` tinyint(1) NOT NULL DEFAULT 1,
  `abrir_nova_aba` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `acesso_rapido`
--

INSERT INTO `acesso_rapido` (`id`, `nome`, `descricao`, `url`, `icone`, `cor_botao`, `cor_fonte`, `ordem`, `ativo`, `abrir_nova_aba`, `created_at`, `updated_at`) VALUES
(1, 'Vereadores', 'Conheça os vereadores e suas propostas', '/vereadores', 'fas fa-users', '#2563eb', '#ffffff', 1, 1, 0, '2025-09-26 08:24:31', '2025-09-26 08:24:31'),
(2, 'Projetos de Lei', 'Acompanhe os projetos em tramitação', '/projetos-lei', 'fas fa-gavel', '#059669', '#ffffff', 2, 1, 0, '2025-09-26 08:24:31', '2025-09-26 08:24:31'),
(3, 'Sessões', 'Calendário e atas das sessões plenárias', '/sessoes', 'fas fa-calendar-alt', '#dc2626', '#ffffff', 3, 1, 0, '2025-09-26 08:24:31', '2025-09-26 08:24:31'),
(4, 'Transparência', 'Portal da transparência e acesso à informação', '/transparencia', 'fas fa-eye', '#7c3aed', '#ffffff', 4, 1, 0, '2025-09-26 08:24:31', '2025-09-26 08:24:31'),
(5, 'E-SIC', 'Sistema Eletrônico do Serviço de Informação ao Cidadão', '/esic', 'fas fa-info-circle', '#ea580c', '#ffffff', 5, 1, 0, '2025-09-26 08:24:31', '2025-09-26 08:24:31'),
(6, 'Ouvidoria', 'Canal de comunicação com o cidadão', '/ouvidoria', 'fas fa-comments', '#0891b2', '#ffffff', 6, 1, 0, '2025-09-26 08:24:31', '2025-09-26 08:24:31'),
(7, 'Legislação', 'Consulte leis municipais e regimento interno', '/leis', 'fas fa-book-open', '#8b5cf6', '#ffffff', 7, 1, 0, '2025-09-28 00:52:57', '2025-09-28 00:52:57'),
(8, 'Notícias', 'Últimas notícias e comunicados oficiais', '/noticias', 'fas fa-newspaper', '#f59e0b', '#ffffff', 8, 1, 0, '2025-09-28 00:52:57', '2025-09-28 00:52:57'),
(9, 'Documentos', 'Acesse documentos e publicações oficiais', '/documentos', 'fas fa-file-alt', '#10b981', '#ffffff', 9, 1, 0, '2025-09-28 00:52:57', '2025-09-28 00:52:57'),
(10, 'Agenda', 'Calendário de eventos e atividades', '/agenda', 'fas fa-calendar-check', '#ef4444', '#ffffff', 10, 1, 0, '2025-09-28 00:52:57', '2025-09-28 00:52:57'),
(11, 'Comissões', 'Informações sobre comissões permanentes', '/comissoes', 'fas fa-users-cog', '#6366f1', '#ffffff', 11, 1, 0, '2025-09-28 00:52:57', '2025-09-28 00:52:57'),
(12, 'Contato', 'Entre em contato com a Câmara Municipal', '/contato', 'fas fa-phone', '#06b6d4', '#ffffff', 12, 1, 0, '2025-09-28 00:52:57', '2025-09-28 00:52:57');

-- --------------------------------------------------------

--
-- Estrutura para tabela `assinatura_eletronicas`
--

CREATE TABLE `assinatura_eletronicas` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `comite_iniciativa_popular_id` bigint(20) UNSIGNED NOT NULL,
  `nome_completo` varchar(255) NOT NULL,
  `cpf` varchar(14) NOT NULL,
  `email` varchar(255) NOT NULL,
  `telefone` varchar(255) DEFAULT NULL,
  `data_nascimento` date NOT NULL,
  `titulo_eleitor` varchar(12) NOT NULL,
  `zona_eleitoral` varchar(255) DEFAULT NULL,
  `secao_eleitoral` varchar(255) DEFAULT NULL,
  `endereco` varchar(255) NOT NULL,
  `numero` varchar(255) NOT NULL,
  `complemento` varchar(255) DEFAULT NULL,
  `bairro` varchar(255) NOT NULL,
  `cidade` varchar(255) NOT NULL,
  `estado` varchar(2) NOT NULL,
  `cep` varchar(9) NOT NULL,
  `data_assinatura` timestamp NOT NULL,
  `ip_address` varchar(255) NOT NULL,
  `user_agent` text NOT NULL,
  `hash_assinatura` varchar(255) NOT NULL,
  `status` enum('pendente','validada','rejeitada') NOT NULL DEFAULT 'pendente',
  `motivo_rejeicao` text DEFAULT NULL,
  `data_validacao` timestamp NULL DEFAULT NULL,
  `validado_por` bigint(20) UNSIGNED DEFAULT NULL,
  `ativo` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `assinatura_eletronicas`
--

INSERT INTO `assinatura_eletronicas` (`id`, `comite_iniciativa_popular_id`, `nome_completo`, `cpf`, `email`, `telefone`, `data_nascimento`, `titulo_eleitor`, `zona_eleitoral`, `secao_eleitoral`, `endereco`, `numero`, `complemento`, `bairro`, `cidade`, `estado`, `cep`, `data_assinatura`, `ip_address`, `user_agent`, `hash_assinatura`, `status`, `motivo_rejeicao`, `data_validacao`, `validado_por`, `ativo`, `created_at`, `updated_at`) VALUES
(1, 7, 'BRUNO ANDERSON CRUZ DE ALMEIDA', '00807569135', 'brunoanderson1@gmail.com', '6599205608', '2007-10-24', '560000000012', '0034', '0012', 'Condomínio Rio Cachoeirinha', '480', 'Condomínio Rio Cachoeirinha', 'Jardim Imperial', 'Cuiabá', 'MT', '78075905', '2025-10-24 16:14:48', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', '7fe42e19ffca02e55a22c396fd97158a15e9aeb6ea0c58db2422530a21b53c7f', 'validada', NULL, NULL, NULL, 1, '2025-10-24 16:14:48', '2025-10-24 16:14:48');

-- --------------------------------------------------------

--
-- Estrutura para tabela `cache`
--

CREATE TABLE `cache` (
  `key` varchar(255) NOT NULL,
  `value` mediumtext NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `cache`
--

INSERT INTO `cache` (`key`, `value`, `expiration`) VALUES
('camara_municipal_de_exemplolandia_cache_spatie.permission.cache', 'a:3:{s:5:\"alias\";a:12:{s:1:\"a\";s:2:\"id\";s:1:\"b\";s:4:\"name\";s:1:\"c\";s:12:\"display_name\";s:1:\"d\";s:11:\"description\";s:1:\"e\";s:6:\"module\";s:1:\"f\";s:6:\"action\";s:1:\"g\";s:9:\"is_system\";s:1:\"h\";s:9:\"is_active\";s:8:\"priority\";s:8:\"priority\";s:10:\"guard_name\";s:10:\"guard_name\";s:1:\"r\";s:5:\"roles\";s:1:\"j\";s:5:\"color\";}s:11:\"permissions\";a:115:{i:0;a:11:{s:1:\"a\";i:11;s:1:\"b\";s:9:\"esic.view\";s:1:\"c\";N;s:1:\"d\";N;s:1:\"e\";N;s:1:\"f\";N;s:1:\"g\";i:0;s:1:\"h\";i:1;s:8:\"priority\";i:0;s:10:\"guard_name\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:2;i:1;i:3;}}i:1;a:11:{s:1:\"a\";i:12;s:1:\"b\";s:12:\"esic.respond\";s:1:\"c\";N;s:1:\"d\";N;s:1:\"e\";N;s:1:\"f\";N;s:1:\"g\";i:0;s:1:\"h\";i:1;s:8:\"priority\";i:0;s:10:\"guard_name\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:2;i:1;i:3;}}i:2;a:11:{s:1:\"a\";i:13;s:1:\"b\";s:11:\"esic.manage\";s:1:\"c\";N;s:1:\"d\";N;s:1:\"e\";N;s:1:\"f\";N;s:1:\"g\";i:0;s:1:\"h\";i:1;s:8:\"priority\";i:0;s:10:\"guard_name\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:3;}}i:3;a:11:{s:1:\"a\";i:14;s:1:\"b\";s:14:\"ouvidoria.view\";s:1:\"c\";N;s:1:\"d\";N;s:1:\"e\";N;s:1:\"f\";N;s:1:\"g\";i:0;s:1:\"h\";i:1;s:8:\"priority\";i:0;s:10:\"guard_name\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:2;i:1;i:4;}}i:4;a:11:{s:1:\"a\";i:15;s:1:\"b\";s:17:\"ouvidoria.respond\";s:1:\"c\";N;s:1:\"d\";N;s:1:\"e\";N;s:1:\"f\";N;s:1:\"g\";i:0;s:1:\"h\";i:1;s:8:\"priority\";i:0;s:10:\"guard_name\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:2;i:1;i:4;}}i:5;a:11:{s:1:\"a\";i:16;s:1:\"b\";s:16:\"ouvidoria.manage\";s:1:\"c\";N;s:1:\"d\";N;s:1:\"e\";N;s:1:\"f\";N;s:1:\"g\";i:0;s:1:\"h\";i:1;s:8:\"priority\";i:0;s:10:\"guard_name\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:4;}}i:6;a:11:{s:1:\"a\";i:17;s:1:\"b\";s:15:\"legislacao.view\";s:1:\"c\";N;s:1:\"d\";N;s:1:\"e\";N;s:1:\"f\";N;s:1:\"g\";i:0;s:1:\"h\";i:1;s:8:\"priority\";i:0;s:10:\"guard_name\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:5;i:1;i:6;}}i:7;a:11:{s:1:\"a\";i:18;s:1:\"b\";s:17:\"legislacao.create\";s:1:\"c\";N;s:1:\"d\";N;s:1:\"e\";N;s:1:\"f\";N;s:1:\"g\";i:0;s:1:\"h\";i:1;s:8:\"priority\";i:0;s:10:\"guard_name\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:5;i:1;i:6;}}i:8;a:11:{s:1:\"a\";i:19;s:1:\"b\";s:15:\"legislacao.edit\";s:1:\"c\";N;s:1:\"d\";N;s:1:\"e\";N;s:1:\"f\";N;s:1:\"g\";i:0;s:1:\"h\";i:1;s:8:\"priority\";i:0;s:10:\"guard_name\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:5;i:1;i:6;}}i:9;a:11:{s:1:\"a\";i:20;s:1:\"b\";s:18:\"legislacao.approve\";s:1:\"c\";N;s:1:\"d\";N;s:1:\"e\";N;s:1:\"f\";N;s:1:\"g\";i:0;s:1:\"h\";i:1;s:8:\"priority\";i:0;s:10:\"guard_name\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:6;}}i:10;a:11:{s:1:\"a\";i:29;s:1:\"b\";s:14:\"protocolo.view\";s:1:\"c\";N;s:1:\"d\";N;s:1:\"e\";N;s:1:\"f\";N;s:1:\"g\";i:0;s:1:\"h\";i:1;s:8:\"priority\";i:0;s:10:\"guard_name\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:8;}}i:11;a:11:{s:1:\"a\";i:30;s:1:\"b\";s:16:\"protocolo.create\";s:1:\"c\";N;s:1:\"d\";N;s:1:\"e\";N;s:1:\"f\";N;s:1:\"g\";i:0;s:1:\"h\";i:1;s:8:\"priority\";i:0;s:10:\"guard_name\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:8;}}i:12;a:11:{s:1:\"a\";i:31;s:1:\"b\";s:16:\"protocolo.manage\";s:1:\"c\";N;s:1:\"d\";N;s:1:\"e\";N;s:1:\"f\";N;s:1:\"g\";i:0;s:1:\"h\";i:1;s:8:\"priority\";i:0;s:10:\"guard_name\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:8;}}i:13;a:11:{s:1:\"a\";i:32;s:1:\"b\";s:15:\"admin.dashboard\";s:1:\"c\";N;s:1:\"d\";N;s:1:\"e\";N;s:1:\"f\";N;s:1:\"g\";i:0;s:1:\"h\";i:1;s:8:\"priority\";i:0;s:10:\"guard_name\";s:3:\"web\";s:1:\"r\";a:10:{i:0;i:2;i:1;i:3;i:2;i:4;i:3;i:5;i:4;i:6;i:5;i:7;i:6;i:8;i:7;i:9;i:8;i:10;i:9;i:11;}}i:14;a:10:{s:1:\"a\";i:33;s:1:\"b\";s:12:\"admin.config\";s:1:\"c\";N;s:1:\"d\";N;s:1:\"e\";N;s:1:\"f\";N;s:1:\"g\";i:0;s:1:\"h\";i:1;s:8:\"priority\";i:0;s:10:\"guard_name\";s:3:\"web\";}i:15;a:10:{s:1:\"a\";i:34;s:1:\"b\";s:10:\"admin.logs\";s:1:\"c\";N;s:1:\"d\";N;s:1:\"e\";N;s:1:\"f\";N;s:1:\"g\";i:0;s:1:\"h\";i:1;s:8:\"priority\";i:0;s:10:\"guard_name\";s:3:\"web\";}i:16;a:10:{s:1:\"a\";i:35;s:1:\"b\";s:12:\"system.roles\";s:1:\"c\";N;s:1:\"d\";N;s:1:\"e\";N;s:1:\"f\";N;s:1:\"g\";i:0;s:1:\"h\";i:1;s:8:\"priority\";i:0;s:10:\"guard_name\";s:3:\"web\";}i:17;a:10:{s:1:\"a\";i:36;s:1:\"b\";s:18:\"system.permissions\";s:1:\"c\";N;s:1:\"d\";N;s:1:\"e\";N;s:1:\"f\";N;s:1:\"g\";i:0;s:1:\"h\";i:1;s:8:\"priority\";i:0;s:10:\"guard_name\";s:3:\"web\";}i:18;a:10:{s:1:\"a\";i:37;s:1:\"b\";s:15:\"usuarios.listar\";s:1:\"c\";N;s:1:\"d\";N;s:1:\"e\";N;s:1:\"f\";N;s:1:\"g\";i:0;s:1:\"h\";i:1;s:8:\"priority\";i:0;s:10:\"guard_name\";s:3:\"web\";}i:19;a:11:{s:1:\"a\";i:38;s:1:\"b\";s:14:\"usuarios.criar\";s:1:\"c\";N;s:1:\"d\";N;s:1:\"e\";N;s:1:\"f\";N;s:1:\"g\";i:0;s:1:\"h\";i:1;s:8:\"priority\";i:0;s:10:\"guard_name\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:10;i:1;i:11;}}i:20;a:11:{s:1:\"a\";i:39;s:1:\"b\";s:15:\"usuarios.editar\";s:1:\"c\";N;s:1:\"d\";N;s:1:\"e\";N;s:1:\"f\";N;s:1:\"g\";i:0;s:1:\"h\";i:1;s:8:\"priority\";i:0;s:10:\"guard_name\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:10;i:1;i:11;}}i:21;a:11:{s:1:\"a\";i:40;s:1:\"b\";s:16:\"usuarios.excluir\";s:1:\"c\";N;s:1:\"d\";N;s:1:\"e\";N;s:1:\"f\";N;s:1:\"g\";i:0;s:1:\"h\";i:1;s:8:\"priority\";i:0;s:10:\"guard_name\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:10;i:1;i:11;}}i:22;a:11:{s:1:\"a\";i:41;s:1:\"b\";s:23:\"usuarios.impersonificar\";s:1:\"c\";N;s:1:\"d\";N;s:1:\"e\";N;s:1:\"f\";N;s:1:\"g\";i:0;s:1:\"h\";i:1;s:8:\"priority\";i:0;s:10:\"guard_name\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:10;i:1;i:11;}}i:23;a:10:{s:1:\"a\";i:42;s:1:\"b\";s:24:\"usuarios.gerenciar_roles\";s:1:\"c\";N;s:1:\"d\";N;s:1:\"e\";N;s:1:\"f\";N;s:1:\"g\";i:0;s:1:\"h\";i:1;s:8:\"priority\";i:0;s:10:\"guard_name\";s:3:\"web\";}i:24;a:10:{s:1:\"a\";i:43;s:1:\"b\";s:12:\"roles.listar\";s:1:\"c\";N;s:1:\"d\";N;s:1:\"e\";N;s:1:\"f\";N;s:1:\"g\";i:0;s:1:\"h\";i:1;s:8:\"priority\";i:0;s:10:\"guard_name\";s:3:\"web\";}i:25;a:11:{s:1:\"a\";i:44;s:1:\"b\";s:11:\"roles.criar\";s:1:\"c\";N;s:1:\"d\";N;s:1:\"e\";N;s:1:\"f\";N;s:1:\"g\";i:0;s:1:\"h\";i:1;s:8:\"priority\";i:0;s:10:\"guard_name\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:10;i:1;i:11;}}i:26;a:11:{s:1:\"a\";i:45;s:1:\"b\";s:12:\"roles.editar\";s:1:\"c\";N;s:1:\"d\";N;s:1:\"e\";N;s:1:\"f\";N;s:1:\"g\";i:0;s:1:\"h\";i:1;s:8:\"priority\";i:0;s:10:\"guard_name\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:10;i:1;i:11;}}i:27;a:11:{s:1:\"a\";i:46;s:1:\"b\";s:13:\"roles.excluir\";s:1:\"c\";N;s:1:\"d\";N;s:1:\"e\";N;s:1:\"f\";N;s:1:\"g\";i:0;s:1:\"h\";i:1;s:8:\"priority\";i:0;s:10:\"guard_name\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:10;i:1;i:11;}}i:28;a:10:{s:1:\"a\";i:47;s:1:\"b\";s:17:\"permissoes.listar\";s:1:\"c\";N;s:1:\"d\";N;s:1:\"e\";N;s:1:\"f\";N;s:1:\"g\";i:0;s:1:\"h\";i:1;s:8:\"priority\";i:0;s:10:\"guard_name\";s:3:\"web\";}i:29;a:11:{s:1:\"a\";i:48;s:1:\"b\";s:16:\"permissoes.criar\";s:1:\"c\";N;s:1:\"d\";N;s:1:\"e\";N;s:1:\"f\";N;s:1:\"g\";i:0;s:1:\"h\";i:1;s:8:\"priority\";i:0;s:10:\"guard_name\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:10;i:1;i:11;}}i:30;a:11:{s:1:\"a\";i:49;s:1:\"b\";s:17:\"permissoes.editar\";s:1:\"c\";N;s:1:\"d\";N;s:1:\"e\";N;s:1:\"f\";N;s:1:\"g\";i:0;s:1:\"h\";i:1;s:8:\"priority\";i:0;s:10:\"guard_name\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:10;i:1;i:11;}}i:31;a:11:{s:1:\"a\";i:50;s:1:\"b\";s:18:\"permissoes.excluir\";s:1:\"c\";N;s:1:\"d\";N;s:1:\"e\";N;s:1:\"f\";N;s:1:\"g\";i:0;s:1:\"h\";i:1;s:8:\"priority\";i:0;s:10:\"guard_name\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:10;i:1;i:11;}}i:32;a:11:{s:1:\"a\";i:51;s:1:\"b\";s:17:\"vereadores.listar\";s:1:\"c\";N;s:1:\"d\";N;s:1:\"e\";N;s:1:\"f\";N;s:1:\"g\";i:0;s:1:\"h\";i:1;s:8:\"priority\";i:0;s:10:\"guard_name\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:5;i:1;i:6;}}i:33;a:11:{s:1:\"a\";i:52;s:1:\"b\";s:16:\"vereadores.criar\";s:1:\"c\";N;s:1:\"d\";N;s:1:\"e\";N;s:1:\"f\";N;s:1:\"g\";i:0;s:1:\"h\";i:1;s:8:\"priority\";i:0;s:10:\"guard_name\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:6;i:1;i:10;i:2;i:11;}}i:34;a:11:{s:1:\"a\";i:53;s:1:\"b\";s:17:\"vereadores.editar\";s:1:\"c\";N;s:1:\"d\";N;s:1:\"e\";N;s:1:\"f\";N;s:1:\"g\";i:0;s:1:\"h\";i:1;s:8:\"priority\";i:0;s:10:\"guard_name\";s:3:\"web\";s:1:\"r\";a:4:{i:0;i:5;i:1;i:6;i:2;i:10;i:3;i:11;}}i:35;a:11:{s:1:\"a\";i:54;s:1:\"b\";s:18:\"vereadores.excluir\";s:1:\"c\";N;s:1:\"d\";N;s:1:\"e\";N;s:1:\"f\";N;s:1:\"g\";i:0;s:1:\"h\";i:1;s:8:\"priority\";i:0;s:10:\"guard_name\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:6;i:1;i:10;i:2;i:11;}}i:36;a:11:{s:1:\"a\";i:55;s:1:\"b\";s:15:\"noticias.listar\";s:1:\"c\";N;s:1:\"d\";N;s:1:\"e\";N;s:1:\"f\";N;s:1:\"g\";i:0;s:1:\"h\";i:1;s:8:\"priority\";i:0;s:10:\"guard_name\";s:3:\"web\";s:1:\"r\";a:4:{i:0;i:2;i:1;i:6;i:2;i:7;i:3;i:9;}}i:37;a:11:{s:1:\"a\";i:56;s:1:\"b\";s:14:\"noticias.criar\";s:1:\"c\";N;s:1:\"d\";N;s:1:\"e\";N;s:1:\"f\";N;s:1:\"g\";i:0;s:1:\"h\";i:1;s:8:\"priority\";i:0;s:10:\"guard_name\";s:3:\"web\";s:1:\"r\";a:6:{i:0;i:2;i:1;i:6;i:2;i:7;i:3;i:9;i:4;i:10;i:5;i:11;}}i:38;a:11:{s:1:\"a\";i:57;s:1:\"b\";s:15:\"noticias.editar\";s:1:\"c\";N;s:1:\"d\";N;s:1:\"e\";N;s:1:\"f\";N;s:1:\"g\";i:0;s:1:\"h\";i:1;s:8:\"priority\";i:0;s:10:\"guard_name\";s:3:\"web\";s:1:\"r\";a:6:{i:0;i:2;i:1;i:6;i:2;i:7;i:3;i:9;i:4;i:10;i:5;i:11;}}i:39;a:11:{s:1:\"a\";i:58;s:1:\"b\";s:16:\"noticias.excluir\";s:1:\"c\";N;s:1:\"d\";N;s:1:\"e\";N;s:1:\"f\";N;s:1:\"g\";i:0;s:1:\"h\";i:1;s:8:\"priority\";i:0;s:10:\"guard_name\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:10;i:1;i:11;}}i:40;a:11:{s:1:\"a\";i:59;s:1:\"b\";s:17:\"noticias.publicar\";s:1:\"c\";N;s:1:\"d\";N;s:1:\"e\";N;s:1:\"f\";N;s:1:\"g\";i:0;s:1:\"h\";i:1;s:8:\"priority\";i:0;s:10:\"guard_name\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:6;i:1;i:7;}}i:41;a:11:{s:1:\"a\";i:60;s:1:\"b\";s:14:\"sessoes.listar\";s:1:\"c\";N;s:1:\"d\";N;s:1:\"e\";N;s:1:\"f\";N;s:1:\"g\";i:0;s:1:\"h\";i:1;s:8:\"priority\";i:0;s:10:\"guard_name\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:5;i:1;i:6;}}i:42;a:11:{s:1:\"a\";i:61;s:1:\"b\";s:13:\"sessoes.criar\";s:1:\"c\";N;s:1:\"d\";N;s:1:\"e\";N;s:1:\"f\";N;s:1:\"g\";i:0;s:1:\"h\";i:1;s:8:\"priority\";i:0;s:10:\"guard_name\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:6;i:1;i:10;i:2;i:11;}}i:43;a:11:{s:1:\"a\";i:62;s:1:\"b\";s:14:\"sessoes.editar\";s:1:\"c\";N;s:1:\"d\";N;s:1:\"e\";N;s:1:\"f\";N;s:1:\"g\";i:0;s:1:\"h\";i:1;s:8:\"priority\";i:0;s:10:\"guard_name\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:6;i:1;i:10;i:2;i:11;}}i:44;a:11:{s:1:\"a\";i:63;s:1:\"b\";s:15:\"sessoes.excluir\";s:1:\"c\";N;s:1:\"d\";N;s:1:\"e\";N;s:1:\"f\";N;s:1:\"g\";i:0;s:1:\"h\";i:1;s:8:\"priority\";i:0;s:10:\"guard_name\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:10;i:1;i:11;}}i:45;a:10:{s:1:\"a\";i:64;s:1:\"b\";s:17:\"documentos.listar\";s:1:\"c\";N;s:1:\"d\";N;s:1:\"e\";N;s:1:\"f\";N;s:1:\"g\";i:0;s:1:\"h\";i:1;s:8:\"priority\";i:0;s:10:\"guard_name\";s:3:\"web\";}i:46;a:10:{s:1:\"a\";i:65;s:1:\"b\";s:16:\"documentos.criar\";s:1:\"c\";N;s:1:\"d\";N;s:1:\"e\";N;s:1:\"f\";N;s:1:\"g\";i:0;s:1:\"h\";i:1;s:8:\"priority\";i:0;s:10:\"guard_name\";s:3:\"web\";}i:47;a:10:{s:1:\"a\";i:66;s:1:\"b\";s:17:\"documentos.editar\";s:1:\"c\";N;s:1:\"d\";N;s:1:\"e\";N;s:1:\"f\";N;s:1:\"g\";i:0;s:1:\"h\";i:1;s:8:\"priority\";i:0;s:10:\"guard_name\";s:3:\"web\";}i:48;a:10:{s:1:\"a\";i:67;s:1:\"b\";s:18:\"documentos.excluir\";s:1:\"c\";N;s:1:\"d\";N;s:1:\"e\";N;s:1:\"f\";N;s:1:\"g\";i:0;s:1:\"h\";i:1;s:8:\"priority\";i:0;s:10:\"guard_name\";s:3:\"web\";}i:49;a:11:{s:1:\"a\";i:68;s:1:\"b\";s:20:\"transparencia.listar\";s:1:\"c\";N;s:1:\"d\";N;s:1:\"e\";N;s:1:\"f\";N;s:1:\"g\";i:0;s:1:\"h\";i:1;s:8:\"priority\";i:0;s:10:\"guard_name\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:3;i:1;i:9;}}i:50;a:11:{s:1:\"a\";i:69;s:1:\"b\";s:19:\"transparencia.criar\";s:1:\"c\";N;s:1:\"d\";N;s:1:\"e\";N;s:1:\"f\";N;s:1:\"g\";i:0;s:1:\"h\";i:1;s:8:\"priority\";i:0;s:10:\"guard_name\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:3;i:1;i:9;}}i:51;a:11:{s:1:\"a\";i:70;s:1:\"b\";s:20:\"transparencia.editar\";s:1:\"c\";N;s:1:\"d\";N;s:1:\"e\";N;s:1:\"f\";N;s:1:\"g\";i:0;s:1:\"h\";i:1;s:8:\"priority\";i:0;s:10:\"guard_name\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:3;i:1;i:9;}}i:52;a:11:{s:1:\"a\";i:71;s:1:\"b\";s:21:\"transparencia.excluir\";s:1:\"c\";N;s:1:\"d\";N;s:1:\"e\";N;s:1:\"f\";N;s:1:\"g\";i:0;s:1:\"h\";i:1;s:8:\"priority\";i:0;s:10:\"guard_name\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:3;i:1;i:9;}}i:53;a:11:{s:1:\"a\";i:72;s:1:\"b\";s:24:\"configuracoes.visualizar\";s:1:\"c\";N;s:1:\"d\";N;s:1:\"e\";N;s:1:\"f\";N;s:1:\"g\";i:0;s:1:\"h\";i:1;s:8:\"priority\";i:0;s:10:\"guard_name\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:10;i:1;i:11;}}i:54;a:11:{s:1:\"a\";i:73;s:1:\"b\";s:20:\"configuracoes.editar\";s:1:\"c\";N;s:1:\"d\";N;s:1:\"e\";N;s:1:\"f\";N;s:1:\"g\";i:0;s:1:\"h\";i:1;s:8:\"priority\";i:0;s:10:\"guard_name\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:10;i:1;i:11;}}i:55;a:10:{s:1:\"a\";i:74;s:1:\"b\";s:17:\"dashboard.acessar\";s:1:\"c\";N;s:1:\"d\";N;s:1:\"e\";N;s:1:\"f\";N;s:1:\"g\";i:0;s:1:\"h\";i:1;s:8:\"priority\";i:0;s:10:\"guard_name\";s:3:\"web\";}i:56;a:11:{s:1:\"a\";i:75;s:1:\"b\";s:19:\"usuarios.visualizar\";s:1:\"c\";N;s:1:\"d\";N;s:1:\"e\";N;s:1:\"f\";N;s:1:\"g\";i:0;s:1:\"h\";i:1;s:8:\"priority\";i:0;s:10:\"guard_name\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:10;i:1;i:11;}}i:57;a:10:{s:1:\"a\";i:76;s:1:\"b\";s:18:\"usuarios.gerenciar\";s:1:\"c\";N;s:1:\"d\";N;s:1:\"e\";N;s:1:\"f\";N;s:1:\"g\";i:0;s:1:\"h\";i:1;s:8:\"priority\";i:0;s:10:\"guard_name\";s:3:\"web\";}i:58;a:11:{s:1:\"a\";i:77;s:1:\"b\";s:12:\"admin.acesso\";s:1:\"c\";N;s:1:\"d\";N;s:1:\"e\";N;s:1:\"f\";N;s:1:\"g\";i:0;s:1:\"h\";i:1;s:8:\"priority\";i:0;s:10:\"guard_name\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:10;i:1;i:11;}}i:59;a:11:{s:1:\"a\";i:78;s:1:\"b\";s:14:\"admin.usuarios\";s:1:\"c\";N;s:1:\"d\";N;s:1:\"e\";N;s:1:\"f\";N;s:1:\"g\";i:0;s:1:\"h\";i:1;s:8:\"priority\";i:0;s:10:\"guard_name\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:10;i:1;i:11;}}i:60;a:11:{s:1:\"a\";i:79;s:1:\"b\";s:19:\"admin.configuracoes\";s:1:\"c\";N;s:1:\"d\";N;s:1:\"e\";N;s:1:\"f\";N;s:1:\"g\";i:0;s:1:\"h\";i:1;s:8:\"priority\";i:0;s:10:\"guard_name\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:10;i:1;i:11;}}i:61;a:11:{s:1:\"a\";i:80;s:1:\"b\";s:16:\"admin.relatorios\";s:1:\"c\";N;s:1:\"d\";N;s:1:\"e\";N;s:1:\"f\";N;s:1:\"g\";i:0;s:1:\"h\";i:1;s:8:\"priority\";i:0;s:10:\"guard_name\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:10;i:1;i:11;}}i:62;a:11:{s:1:\"a\";i:81;s:1:\"b\";s:21:\"permissoes.visualizar\";s:1:\"c\";N;s:1:\"d\";N;s:1:\"e\";N;s:1:\"f\";N;s:1:\"g\";i:0;s:1:\"h\";i:1;s:8:\"priority\";i:0;s:10:\"guard_name\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:10;i:1;i:11;}}i:63;a:11:{s:1:\"a\";i:82;s:1:\"b\";s:20:\"permissoes.gerenciar\";s:1:\"c\";N;s:1:\"d\";N;s:1:\"e\";N;s:1:\"f\";N;s:1:\"g\";i:0;s:1:\"h\";i:1;s:8:\"priority\";i:0;s:10:\"guard_name\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:10;i:1;i:11;}}i:64;a:11:{s:1:\"a\";i:83;s:1:\"b\";s:16:\"roles.visualizar\";s:1:\"c\";N;s:1:\"d\";N;s:1:\"e\";N;s:1:\"f\";N;s:1:\"g\";i:0;s:1:\"h\";i:1;s:8:\"priority\";i:0;s:10:\"guard_name\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:10;i:1;i:11;}}i:65;a:11:{s:1:\"a\";i:84;s:1:\"b\";s:15:\"roles.gerenciar\";s:1:\"c\";N;s:1:\"d\";N;s:1:\"e\";N;s:1:\"f\";N;s:1:\"g\";i:0;s:1:\"h\";i:1;s:8:\"priority\";i:0;s:10:\"guard_name\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:10;i:1;i:11;}}i:66;a:11:{s:1:\"a\";i:85;s:1:\"b\";s:21:\"relatorios.visualizar\";s:1:\"c\";s:22:\"Visualizar relatórios\";s:1:\"d\";s:22:\"Visualizar relatórios\";s:1:\"e\";N;s:1:\"f\";N;s:1:\"g\";i:0;s:1:\"h\";i:1;s:8:\"priority\";i:0;s:10:\"guard_name\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:10;i:1;i:11;}}i:67;a:11:{s:1:\"a\";i:86;s:1:\"b\";s:16:\"relatorios.gerar\";s:1:\"c\";s:17:\"Gerar relatórios\";s:1:\"d\";s:17:\"Gerar relatórios\";s:1:\"e\";N;s:1:\"f\";N;s:1:\"g\";i:0;s:1:\"h\";i:1;s:8:\"priority\";i:0;s:10:\"guard_name\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:10;i:1;i:11;}}i:68;a:11:{s:1:\"a\";i:87;s:1:\"b\";s:19:\"noticias.visualizar\";s:1:\"c\";s:20:\"Visualizar notícias\";s:1:\"d\";s:20:\"Visualizar notícias\";s:1:\"e\";N;s:1:\"f\";N;s:1:\"g\";i:0;s:1:\"h\";i:1;s:8:\"priority\";i:0;s:10:\"guard_name\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:10;i:1;i:11;}}i:69;a:11:{s:1:\"a\";i:88;s:1:\"b\";s:18:\"eventos.visualizar\";s:1:\"c\";s:18:\"Visualizar eventos\";s:1:\"d\";s:18:\"Visualizar eventos\";s:1:\"e\";N;s:1:\"f\";N;s:1:\"g\";i:0;s:1:\"h\";i:1;s:8:\"priority\";i:0;s:10:\"guard_name\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:10;i:1;i:11;}}i:70;a:11:{s:1:\"a\";i:89;s:1:\"b\";s:13:\"eventos.criar\";s:1:\"c\";s:13:\"Criar eventos\";s:1:\"d\";s:13:\"Criar eventos\";s:1:\"e\";N;s:1:\"f\";N;s:1:\"g\";i:0;s:1:\"h\";i:1;s:8:\"priority\";i:0;s:10:\"guard_name\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:10;i:1;i:11;}}i:71;a:11:{s:1:\"a\";i:90;s:1:\"b\";s:14:\"eventos.editar\";s:1:\"c\";s:14:\"Editar eventos\";s:1:\"d\";s:14:\"Editar eventos\";s:1:\"e\";N;s:1:\"f\";N;s:1:\"g\";i:0;s:1:\"h\";i:1;s:8:\"priority\";i:0;s:10:\"guard_name\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:10;i:1;i:11;}}i:72;a:11:{s:1:\"a\";i:91;s:1:\"b\";s:15:\"eventos.excluir\";s:1:\"c\";s:15:\"Excluir eventos\";s:1:\"d\";s:15:\"Excluir eventos\";s:1:\"e\";N;s:1:\"f\";N;s:1:\"g\";i:0;s:1:\"h\";i:1;s:8:\"priority\";i:0;s:10:\"guard_name\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:10;i:1;i:11;}}i:73;a:11:{s:1:\"a\";i:92;s:1:\"b\";s:15:\"leis.visualizar\";s:1:\"c\";s:15:\"Visualizar leis\";s:1:\"d\";s:15:\"Visualizar leis\";s:1:\"e\";N;s:1:\"f\";N;s:1:\"g\";i:0;s:1:\"h\";i:1;s:8:\"priority\";i:0;s:10:\"guard_name\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:10;i:1;i:11;}}i:74;a:11:{s:1:\"a\";i:93;s:1:\"b\";s:10:\"leis.criar\";s:1:\"c\";s:10:\"Criar leis\";s:1:\"d\";s:10:\"Criar leis\";s:1:\"e\";N;s:1:\"f\";N;s:1:\"g\";i:0;s:1:\"h\";i:1;s:8:\"priority\";i:0;s:10:\"guard_name\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:10;i:1;i:11;}}i:75;a:11:{s:1:\"a\";i:94;s:1:\"b\";s:11:\"leis.editar\";s:1:\"c\";s:11:\"Editar leis\";s:1:\"d\";s:11:\"Editar leis\";s:1:\"e\";N;s:1:\"f\";N;s:1:\"g\";i:0;s:1:\"h\";i:1;s:8:\"priority\";i:0;s:10:\"guard_name\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:10;i:1;i:11;}}i:76;a:11:{s:1:\"a\";i:95;s:1:\"b\";s:12:\"leis.excluir\";s:1:\"c\";s:12:\"Excluir leis\";s:1:\"d\";s:12:\"Excluir leis\";s:1:\"e\";N;s:1:\"f\";N;s:1:\"g\";i:0;s:1:\"h\";i:1;s:8:\"priority\";i:0;s:10:\"guard_name\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:10;i:1;i:11;}}i:77;a:11:{s:1:\"a\";i:96;s:1:\"b\";s:23:\"projetos_lei.visualizar\";s:1:\"c\";s:26:\"Visualizar projetos de lei\";s:1:\"d\";s:26:\"Visualizar projetos de lei\";s:1:\"e\";N;s:1:\"f\";N;s:1:\"g\";i:0;s:1:\"h\";i:1;s:8:\"priority\";i:0;s:10:\"guard_name\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:10;i:1;i:11;}}i:78;a:11:{s:1:\"a\";i:97;s:1:\"b\";s:18:\"projetos_lei.criar\";s:1:\"c\";s:21:\"Criar projetos de lei\";s:1:\"d\";s:21:\"Criar projetos de lei\";s:1:\"e\";N;s:1:\"f\";N;s:1:\"g\";i:0;s:1:\"h\";i:1;s:8:\"priority\";i:0;s:10:\"guard_name\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:10;i:1;i:11;}}i:79;a:11:{s:1:\"a\";i:98;s:1:\"b\";s:19:\"projetos_lei.editar\";s:1:\"c\";s:22:\"Editar projetos de lei\";s:1:\"d\";s:22:\"Editar projetos de lei\";s:1:\"e\";N;s:1:\"f\";N;s:1:\"g\";i:0;s:1:\"h\";i:1;s:8:\"priority\";i:0;s:10:\"guard_name\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:10;i:1;i:11;}}i:80;a:11:{s:1:\"a\";i:99;s:1:\"b\";s:20:\"projetos_lei.excluir\";s:1:\"c\";s:23:\"Excluir projetos de lei\";s:1:\"d\";s:23:\"Excluir projetos de lei\";s:1:\"e\";N;s:1:\"f\";N;s:1:\"g\";i:0;s:1:\"h\";i:1;s:8:\"priority\";i:0;s:10:\"guard_name\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:10;i:1;i:11;}}i:81;a:11:{s:1:\"a\";i:100;s:1:\"b\";s:21:\"vereadores.visualizar\";s:1:\"c\";s:21:\"Visualizar vereadores\";s:1:\"d\";s:21:\"Visualizar vereadores\";s:1:\"e\";N;s:1:\"f\";N;s:1:\"g\";i:0;s:1:\"h\";i:1;s:8:\"priority\";i:0;s:10:\"guard_name\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:10;i:1;i:11;}}i:82;a:11:{s:1:\"a\";i:101;s:1:\"b\";s:18:\"sessoes.visualizar\";s:1:\"c\";s:19:\"Visualizar sessões\";s:1:\"d\";s:19:\"Visualizar sessões\";s:1:\"e\";N;s:1:\"f\";N;s:1:\"g\";i:0;s:1:\"h\";i:1;s:8:\"priority\";i:0;s:10:\"guard_name\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:10;i:1;i:11;}}i:83;a:11:{s:1:\"a\";i:102;s:1:\"b\";s:20:\"contratos.visualizar\";s:1:\"c\";s:20:\"Visualizar contratos\";s:1:\"d\";s:20:\"Visualizar contratos\";s:1:\"e\";N;s:1:\"f\";N;s:1:\"g\";i:0;s:1:\"h\";i:1;s:8:\"priority\";i:0;s:10:\"guard_name\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:10;i:1;i:11;}}i:84;a:11:{s:1:\"a\";i:103;s:1:\"b\";s:15:\"contratos.criar\";s:1:\"c\";s:15:\"Criar contratos\";s:1:\"d\";s:15:\"Criar contratos\";s:1:\"e\";N;s:1:\"f\";N;s:1:\"g\";i:0;s:1:\"h\";i:1;s:8:\"priority\";i:0;s:10:\"guard_name\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:10;i:1;i:11;}}i:85;a:11:{s:1:\"a\";i:104;s:1:\"b\";s:16:\"contratos.editar\";s:1:\"c\";s:16:\"Editar contratos\";s:1:\"d\";s:16:\"Editar contratos\";s:1:\"e\";N;s:1:\"f\";N;s:1:\"g\";i:0;s:1:\"h\";i:1;s:8:\"priority\";i:0;s:10:\"guard_name\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:10;i:1;i:11;}}i:86;a:11:{s:1:\"a\";i:105;s:1:\"b\";s:17:\"contratos.excluir\";s:1:\"c\";s:17:\"Excluir contratos\";s:1:\"d\";s:17:\"Excluir contratos\";s:1:\"e\";N;s:1:\"f\";N;s:1:\"g\";i:0;s:1:\"h\";i:1;s:8:\"priority\";i:0;s:10:\"guard_name\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:10;i:1;i:11;}}i:87;a:11:{s:1:\"a\";i:106;s:1:\"b\";s:21:\"licitacoes.visualizar\";s:1:\"c\";s:23:\"Visualizar licitações\";s:1:\"d\";s:23:\"Visualizar licitações\";s:1:\"e\";N;s:1:\"f\";N;s:1:\"g\";i:0;s:1:\"h\";i:1;s:8:\"priority\";i:0;s:10:\"guard_name\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:10;i:1;i:11;}}i:88;a:11:{s:1:\"a\";i:107;s:1:\"b\";s:16:\"licitacoes.criar\";s:1:\"c\";s:18:\"Criar licitações\";s:1:\"d\";s:18:\"Criar licitações\";s:1:\"e\";N;s:1:\"f\";N;s:1:\"g\";i:0;s:1:\"h\";i:1;s:8:\"priority\";i:0;s:10:\"guard_name\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:10;i:1;i:11;}}i:89;a:11:{s:1:\"a\";i:108;s:1:\"b\";s:17:\"licitacoes.editar\";s:1:\"c\";s:19:\"Editar licitações\";s:1:\"d\";s:19:\"Editar licitações\";s:1:\"e\";N;s:1:\"f\";N;s:1:\"g\";i:0;s:1:\"h\";i:1;s:8:\"priority\";i:0;s:10:\"guard_name\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:10;i:1;i:11;}}i:90;a:11:{s:1:\"a\";i:109;s:1:\"b\";s:18:\"licitacoes.excluir\";s:1:\"c\";s:20:\"Excluir licitações\";s:1:\"d\";s:20:\"Excluir licitações\";s:1:\"e\";N;s:1:\"f\";N;s:1:\"g\";i:0;s:1:\"h\";i:1;s:8:\"priority\";i:0;s:10:\"guard_name\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:10;i:1;i:11;}}i:91;a:11:{s:1:\"a\";i:110;s:1:\"b\";s:19:\"receitas.visualizar\";s:1:\"c\";s:19:\"Visualizar receitas\";s:1:\"d\";s:19:\"Visualizar receitas\";s:1:\"e\";N;s:1:\"f\";N;s:1:\"g\";i:0;s:1:\"h\";i:1;s:8:\"priority\";i:0;s:10:\"guard_name\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:10;i:1;i:11;}}i:92;a:11:{s:1:\"a\";i:111;s:1:\"b\";s:14:\"receitas.criar\";s:1:\"c\";s:14:\"Criar receitas\";s:1:\"d\";s:14:\"Criar receitas\";s:1:\"e\";N;s:1:\"f\";N;s:1:\"g\";i:0;s:1:\"h\";i:1;s:8:\"priority\";i:0;s:10:\"guard_name\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:10;i:1;i:11;}}i:93;a:11:{s:1:\"a\";i:112;s:1:\"b\";s:15:\"receitas.editar\";s:1:\"c\";s:15:\"Editar receitas\";s:1:\"d\";s:15:\"Editar receitas\";s:1:\"e\";N;s:1:\"f\";N;s:1:\"g\";i:0;s:1:\"h\";i:1;s:8:\"priority\";i:0;s:10:\"guard_name\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:10;i:1;i:11;}}i:94;a:11:{s:1:\"a\";i:113;s:1:\"b\";s:16:\"receitas.excluir\";s:1:\"c\";s:16:\"Excluir receitas\";s:1:\"d\";s:16:\"Excluir receitas\";s:1:\"e\";N;s:1:\"f\";N;s:1:\"g\";i:0;s:1:\"h\";i:1;s:8:\"priority\";i:0;s:10:\"guard_name\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:10;i:1;i:11;}}i:95;a:11:{s:1:\"a\";i:114;s:1:\"b\";s:19:\"despesas.visualizar\";s:1:\"c\";s:19:\"Visualizar despesas\";s:1:\"d\";s:19:\"Visualizar despesas\";s:1:\"e\";N;s:1:\"f\";N;s:1:\"g\";i:0;s:1:\"h\";i:1;s:8:\"priority\";i:0;s:10:\"guard_name\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:10;i:1;i:11;}}i:96;a:11:{s:1:\"a\";i:115;s:1:\"b\";s:14:\"despesas.criar\";s:1:\"c\";s:14:\"Criar despesas\";s:1:\"d\";s:14:\"Criar despesas\";s:1:\"e\";N;s:1:\"f\";N;s:1:\"g\";i:0;s:1:\"h\";i:1;s:8:\"priority\";i:0;s:10:\"guard_name\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:10;i:1;i:11;}}i:97;a:11:{s:1:\"a\";i:116;s:1:\"b\";s:15:\"despesas.editar\";s:1:\"c\";s:15:\"Editar despesas\";s:1:\"d\";s:15:\"Editar despesas\";s:1:\"e\";N;s:1:\"f\";N;s:1:\"g\";i:0;s:1:\"h\";i:1;s:8:\"priority\";i:0;s:10:\"guard_name\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:10;i:1;i:11;}}i:98;a:11:{s:1:\"a\";i:117;s:1:\"b\";s:16:\"despesas.excluir\";s:1:\"c\";s:16:\"Excluir despesas\";s:1:\"d\";s:16:\"Excluir despesas\";s:1:\"e\";N;s:1:\"f\";N;s:1:\"g\";i:0;s:1:\"h\";i:1;s:8:\"priority\";i:0;s:10:\"guard_name\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:10;i:1;i:11;}}i:99;a:11:{s:1:\"a\";i:118;s:1:\"b\";s:15:\"esic.visualizar\";s:1:\"c\";s:30:\"Visualizar solicitações ESIC\";s:1:\"d\";s:30:\"Visualizar solicitações ESIC\";s:1:\"e\";N;s:1:\"f\";N;s:1:\"g\";i:0;s:1:\"h\";i:1;s:8:\"priority\";i:0;s:10:\"guard_name\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:10;i:1;i:11;}}i:100;a:11:{s:1:\"a\";i:119;s:1:\"b\";s:14:\"esic.responder\";s:1:\"c\";s:29:\"Responder solicitações ESIC\";s:1:\"d\";s:29:\"Responder solicitações ESIC\";s:1:\"e\";N;s:1:\"f\";N;s:1:\"g\";i:0;s:1:\"h\";i:1;s:8:\"priority\";i:0;s:10:\"guard_name\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:10;i:1;i:11;}}i:101;a:11:{s:1:\"a\";i:120;s:1:\"b\";s:14:\"esic.gerenciar\";s:1:\"c\";s:14:\"Gerenciar ESIC\";s:1:\"d\";s:14:\"Gerenciar ESIC\";s:1:\"e\";N;s:1:\"f\";N;s:1:\"g\";i:0;s:1:\"h\";i:1;s:8:\"priority\";i:0;s:10:\"guard_name\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:10;i:1;i:11;}}i:102;a:11:{s:1:\"a\";i:121;s:1:\"b\";s:20:\"ouvidoria.visualizar\";s:1:\"c\";s:20:\"Visualizar ouvidoria\";s:1:\"d\";s:20:\"Visualizar ouvidoria\";s:1:\"e\";N;s:1:\"f\";N;s:1:\"g\";i:0;s:1:\"h\";i:1;s:8:\"priority\";i:0;s:10:\"guard_name\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:10;i:1;i:11;}}i:103;a:11:{s:1:\"a\";i:122;s:1:\"b\";s:19:\"ouvidoria.responder\";s:1:\"c\";s:19:\"Responder ouvidoria\";s:1:\"d\";s:19:\"Responder ouvidoria\";s:1:\"e\";N;s:1:\"f\";N;s:1:\"g\";i:0;s:1:\"h\";i:1;s:8:\"priority\";i:0;s:10:\"guard_name\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:10;i:1;i:11;}}i:104;a:11:{s:1:\"a\";i:123;s:1:\"b\";s:19:\"ouvidoria.gerenciar\";s:1:\"c\";s:19:\"Gerenciar ouvidoria\";s:1:\"d\";s:19:\"Gerenciar ouvidoria\";s:1:\"e\";N;s:1:\"f\";N;s:1:\"g\";i:0;s:1:\"h\";i:1;s:8:\"priority\";i:0;s:10:\"guard_name\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:10;i:1;i:11;}}i:105;a:11:{s:1:\"a\";i:124;s:1:\"b\";s:14:\"sistema.backup\";s:1:\"c\";s:23:\"Fazer backup do sistema\";s:1:\"d\";s:23:\"Fazer backup do sistema\";s:1:\"e\";N;s:1:\"f\";N;s:1:\"g\";i:0;s:1:\"h\";i:1;s:8:\"priority\";i:0;s:10:\"guard_name\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:10;i:1;i:11;}}i:106;a:11:{s:1:\"a\";i:125;s:1:\"b\";s:12:\"sistema.logs\";s:1:\"c\";s:26:\"Visualizar logs do sistema\";s:1:\"d\";s:26:\"Visualizar logs do sistema\";s:1:\"e\";N;s:1:\"f\";N;s:1:\"g\";i:0;s:1:\"h\";i:1;s:8:\"priority\";i:0;s:10:\"guard_name\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:10;i:1;i:11;}}i:107;a:11:{s:1:\"a\";i:126;s:1:\"b\";s:18:\"sistema.manutencao\";s:1:\"c\";s:17:\"Modo manutenção\";s:1:\"d\";s:17:\"Modo manutenção\";s:1:\"e\";N;s:1:\"f\";N;s:1:\"g\";i:0;s:1:\"h\";i:1;s:8:\"priority\";i:0;s:10:\"guard_name\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:10;i:1;i:11;}}i:108;a:11:{s:1:\"a\";i:127;s:1:\"b\";s:1:\"*\";s:1:\"c\";s:23:\"Acesso total ao sistema\";s:1:\"d\";s:23:\"Acesso total ao sistema\";s:1:\"e\";N;s:1:\"f\";N;s:1:\"g\";i:0;s:1:\"h\";i:1;s:8:\"priority\";i:0;s:10:\"guard_name\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:10;i:1;i:11;}}i:109;a:10:{s:1:\"a\";i:128;s:1:\"b\";s:12:\"admin.acesso\";s:1:\"c\";s:30:\"Acesso à área administrativa\";s:1:\"d\";s:30:\"Acesso à área administrativa\";s:1:\"e\";N;s:1:\"f\";N;s:1:\"g\";i:0;s:1:\"h\";i:1;s:8:\"priority\";i:0;s:10:\"guard_name\";s:0:\"\";}i:110;a:10:{s:1:\"a\";i:129;s:1:\"b\";s:15:\"admin.dashboard\";s:1:\"c\";s:19:\"Acesso ao dashboard\";s:1:\"d\";s:19:\"Acesso ao dashboard\";s:1:\"e\";N;s:1:\"f\";N;s:1:\"g\";i:0;s:1:\"h\";i:1;s:8:\"priority\";i:0;s:10:\"guard_name\";s:0:\"\";}i:111;a:10:{s:1:\"a\";i:130;s:1:\"b\";s:19:\"usuarios.visualizar\";s:1:\"c\";s:20:\"Visualizar usuários\";s:1:\"d\";s:20:\"Visualizar usuários\";s:1:\"e\";N;s:1:\"f\";N;s:1:\"g\";i:0;s:1:\"h\";i:1;s:8:\"priority\";i:0;s:10:\"guard_name\";s:0:\"\";}i:112;a:11:{s:1:\"a\";i:131;s:1:\"b\";s:23:\"usuarios.impersonificar\";s:1:\"c\";s:24:\"Impersonificar usuários\";s:1:\"d\";s:24:\"Impersonificar usuários\";s:1:\"e\";N;s:1:\"f\";N;s:1:\"g\";i:0;s:1:\"h\";i:1;s:8:\"priority\";i:0;s:10:\"guard_name\";s:0:\"\";s:1:\"r\";a:2:{i:0;i:10;i:1;i:11;}}i:113;a:10:{s:1:\"a\";i:132;s:1:\"b\";s:14:\"admin.usuarios\";s:1:\"c\";s:19:\"Gerenciar usuários\";s:1:\"d\";s:19:\"Gerenciar usuários\";s:1:\"e\";N;s:1:\"f\";N;s:1:\"g\";i:0;s:1:\"h\";i:1;s:8:\"priority\";i:0;s:10:\"guard_name\";s:0:\"\";}i:114;a:10:{s:1:\"a\";i:133;s:1:\"b\";s:1:\"*\";s:1:\"c\";s:12:\"Acesso total\";s:1:\"d\";s:12:\"Acesso total\";s:1:\"e\";N;s:1:\"f\";N;s:1:\"g\";i:0;s:1:\"h\";i:1;s:8:\"priority\";i:0;s:10:\"guard_name\";s:0:\"\";}}s:5:\"roles\";a:10:{i:0;a:9:{s:1:\"a\";i:2;s:1:\"b\";s:10:\"secretario\";s:1:\"c\";N;s:1:\"d\";N;s:1:\"j\";s:7:\"#6B7280\";s:1:\"g\";i:0;s:1:\"h\";i:1;s:8:\"priority\";i:0;s:10:\"guard_name\";s:3:\"web\";}i:1;a:9:{s:1:\"a\";i:3;s:1:\"b\";s:16:\"responsavel_esic\";s:1:\"c\";N;s:1:\"d\";N;s:1:\"j\";s:7:\"#6B7280\";s:1:\"g\";i:0;s:1:\"h\";i:1;s:8:\"priority\";i:0;s:10:\"guard_name\";s:3:\"web\";}i:2;a:9:{s:1:\"a\";i:4;s:1:\"b\";s:7:\"ouvidor\";s:1:\"c\";N;s:1:\"d\";N;s:1:\"j\";s:7:\"#6B7280\";s:1:\"g\";i:0;s:1:\"h\";i:1;s:8:\"priority\";i:0;s:10:\"guard_name\";s:3:\"web\";}i:3;a:9:{s:1:\"a\";i:5;s:1:\"b\";s:8:\"vereador\";s:1:\"c\";N;s:1:\"d\";N;s:1:\"j\";s:7:\"#6B7280\";s:1:\"g\";i:0;s:1:\"h\";i:1;s:8:\"priority\";i:0;s:10:\"guard_name\";s:3:\"web\";}i:4;a:9:{s:1:\"a\";i:6;s:1:\"b\";s:10:\"presidente\";s:1:\"c\";N;s:1:\"d\";N;s:1:\"j\";s:7:\"#6B7280\";s:1:\"g\";i:0;s:1:\"h\";i:1;s:8:\"priority\";i:0;s:10:\"guard_name\";s:3:\"web\";}i:5;a:9:{s:1:\"a\";i:8;s:1:\"b\";s:9:\"protocolo\";s:1:\"c\";N;s:1:\"d\";N;s:1:\"j\";s:7:\"#6B7280\";s:1:\"g\";i:0;s:1:\"h\";i:1;s:8:\"priority\";i:0;s:10:\"guard_name\";s:3:\"web\";}i:6;a:9:{s:1:\"a\";i:7;s:1:\"b\";s:6:\"editor\";s:1:\"c\";N;s:1:\"d\";N;s:1:\"j\";s:7:\"#6B7280\";s:1:\"g\";i:0;s:1:\"h\";i:1;s:8:\"priority\";i:0;s:10:\"guard_name\";s:3:\"web\";}i:7;a:9:{s:1:\"a\";i:9;s:1:\"b\";s:8:\"contador\";s:1:\"c\";N;s:1:\"d\";N;s:1:\"j\";s:7:\"#6B7280\";s:1:\"g\";i:0;s:1:\"h\";i:1;s:8:\"priority\";i:0;s:10:\"guard_name\";s:3:\"web\";}i:8;a:9:{s:1:\"a\";i:10;s:1:\"b\";s:5:\"admin\";s:1:\"c\";s:5:\"admin\";s:1:\"d\";N;s:1:\"j\";s:7:\"#6B7280\";s:1:\"g\";i:0;s:1:\"h\";i:1;s:8:\"priority\";i:1;s:10:\"guard_name\";s:3:\"web\";}i:9;a:9:{s:1:\"a\";i:11;s:1:\"b\";s:11:\"super-admin\";s:1:\"c\";N;s:1:\"d\";N;s:1:\"j\";s:7:\"#6B7280\";s:1:\"g\";i:0;s:1:\"h\";i:1;s:8:\"priority\";i:0;s:10:\"guard_name\";s:3:\"web\";}}}', 1761340014);

-- --------------------------------------------------------

--
-- Estrutura para tabela `cache_locks`
--

CREATE TABLE `cache_locks` (
  `key` varchar(255) NOT NULL,
  `owner` varchar(255) NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `carta_servicos`
--

CREATE TABLE `carta_servicos` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `codigo_servico` varchar(20) NOT NULL,
  `nome_servico` varchar(255) NOT NULL,
  `descricao` text NOT NULL,
  `categoria` enum('acesso_informacao','ouvidoria','transparencia','participacao_social','servicos_administrativos') NOT NULL,
  `base_legal` text NOT NULL,
  `requisitos` text NOT NULL,
  `documentos_necessarios` text NOT NULL,
  `prazo_atendimento_dias` int(11) NOT NULL,
  `custo` decimal(10,2) NOT NULL DEFAULT 0.00,
  `forma_prestacao` text NOT NULL,
  `canais_atendimento` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL CHECK (json_valid(`canais_atendimento`)),
  `horario_funcionamento` text NOT NULL,
  `endereco_atendimento` text DEFAULT NULL,
  `telefone_contato` varchar(255) DEFAULT NULL,
  `email_contato` varchar(255) DEFAULT NULL,
  `orgao_responsavel` varchar(255) NOT NULL,
  `setor_responsavel` varchar(255) NOT NULL,
  `responsavel_tecnico` varchar(255) NOT NULL,
  `responsavel_aprovacao` varchar(255) NOT NULL,
  `compromissos_qualidade` text NOT NULL,
  `mecanismos_comunicacao` text NOT NULL,
  `procedimentos_reclamacao` text NOT NULL,
  `outras_informacoes` text DEFAULT NULL,
  `legislacao_aplicavel` text NOT NULL,
  `versao` varchar(10) NOT NULL DEFAULT '1.0',
  `data_vigencia` date NOT NULL,
  `data_revisao` date DEFAULT NULL,
  `ativo` tinyint(1) NOT NULL DEFAULT 1,
  `publicado` tinyint(1) NOT NULL DEFAULT 0,
  `criado_por` bigint(20) UNSIGNED DEFAULT NULL,
  `atualizado_por` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `carta_servico_avaliacoes`
--

CREATE TABLE `carta_servico_avaliacoes` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `carta_servico_id` bigint(20) UNSIGNED NOT NULL,
  `nome_avaliador` varchar(255) DEFAULT NULL,
  `email_avaliador` varchar(255) DEFAULT NULL,
  `nota` int(10) UNSIGNED NOT NULL,
  `comentario` text DEFAULT NULL,
  `ip_avaliador` varchar(255) DEFAULT NULL,
  `aprovado` tinyint(1) NOT NULL DEFAULT 0,
  `data_aprovacao` datetime DEFAULT NULL,
  `aprovado_por` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `carta_servico_categorias`
--

CREATE TABLE `carta_servico_categorias` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `nome` varchar(255) NOT NULL,
  `descricao` text DEFAULT NULL,
  `icone` varchar(255) DEFAULT NULL,
  `cor` varchar(7) NOT NULL DEFAULT '#007bff',
  `ativo` tinyint(1) NOT NULL DEFAULT 1,
  `ordem_exibicao` int(11) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `comite_iniciativa_populars`
--

CREATE TABLE `comite_iniciativa_populars` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `nome` varchar(255) NOT NULL,
  `cpf` varchar(255) DEFAULT NULL,
  `email` varchar(255) DEFAULT NULL,
  `telefone` varchar(255) DEFAULT NULL,
  `endereco` text DEFAULT NULL,
  `numero_assinaturas` int(11) NOT NULL DEFAULT 0,
  `minimo_assinaturas` int(11) NOT NULL DEFAULT 1000,
  `data_inicio_coleta` date DEFAULT NULL,
  `data_fim_coleta` date DEFAULT NULL,
  `status` enum('aguardando_validacao','ativo','aguardando_alteracoes','validado','rejeitado','arquivado','expirado') DEFAULT 'aguardando_validacao',
  `observacoes` text DEFAULT NULL,
  `descricao` text DEFAULT NULL,
  `objetivo` text DEFAULT NULL,
  `motivo_rejeicao` text DEFAULT NULL,
  `observacoes_admin` text DEFAULT NULL,
  `data_validacao_admin` timestamp NULL DEFAULT NULL,
  `validado_por` bigint(20) UNSIGNED DEFAULT NULL,
  `data_ultima_alteracao` timestamp NULL DEFAULT NULL,
  `ementa` text DEFAULT NULL,
  `texto_projeto_html` longtext DEFAULT NULL,
  `documentos` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`documentos`)),
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `comite_iniciativa_populars`
--

INSERT INTO `comite_iniciativa_populars` (`id`, `nome`, `cpf`, `email`, `telefone`, `endereco`, `numero_assinaturas`, `minimo_assinaturas`, `data_inicio_coleta`, `data_fim_coleta`, `status`, `observacoes`, `descricao`, `objetivo`, `motivo_rejeicao`, `observacoes_admin`, `data_validacao_admin`, `validado_por`, `data_ultima_alteracao`, `ementa`, `texto_projeto_html`, `documentos`, `created_at`, `updated_at`) VALUES
(1, 'Comitê Pró-Ciclovias', NULL, 'contato@priciclovias.org', '(11) 99999-9999', NULL, 1250, 1000, NULL, NULL, 'ativo', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2025-09-27 23:27:13', '2025-09-27 23:27:13'),
(2, 'Movimento Parques Urbanos', NULL, 'contato@parquesurbanos.org', '(11) 88888-8888', NULL, 2100, 1500, NULL, NULL, 'ativo', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2025-09-27 23:28:22', '2025-09-27 23:28:22'),
(3, 'Comitê Teste Automatizado', NULL, 'teste@comite.com.br', '(11) 99999-9999', 'Rua Teste, 123 - Centro', 0, 1000, NULL, NULL, 'aguardando_validacao', 'Comitê criado para teste automatizado', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2025-09-27 23:49:21', '2025-09-27 23:49:21'),
(4, 'Comitê Teste Automatizado', '12345678901', 'teste@comite.com', '(11) 99999-9999', 'Rua Teste, 123', 500, 1000, '2024-01-01', '2024-12-31', 'ativo', 'Comitê atualizado no teste', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '\"{\\\"ata\\\":\\\"ata_teste.pdf\\\"}\"', '2025-09-27 23:53:14', '2025-09-27 23:53:14'),
(6, 'Comitê Projeto de Lei Pró Ciclovias', '00807569135', 'brunoanderson1@gmail.com', '(65) 99920-5608', 'Condomínio Rio Cachoeirinha', 1, 1750, '2025-10-24', '2025-12-31', 'aguardando_validacao', '', 'Um grupo de trabalho multissetorial, composto por cidadãos, especialistas em mobilidade urbana, ativistas da causa ciclística e representantes do poder público, dedicado à articulação, estudo e formulação de uma proposta legislativa robusta para incentivar, regulamentar e expandir a infraestrutura ciclo viária no município.\r\nO comitê pretende estruturar um Projeto de Lei que transforme a bicicleta em um modal de transporte prioritário, seguro e acessível. Para isso, buscará:\r\nDiagnosticar os principais entraves à mobilidade por bicicleta na cidade (falta de vias, insegurança, desconexão).\r\nPropor diretrizes técnicas claras para a construção de ciclovias, ciclofaixas e ciclorrotas, garantindo qualidade e segregação segura do tráfego motorizado.\r\nMapear rotas prioritárias que conectem centros de emprego, terminais de transporte público, escolas e áreas de lazer.\r\nSugerir mecanismos de fomento, como a instalação obrigatória de bicicletários e paraciclos em polos geradores de tráfego.', 'Estruturar e impulsionar a aprovação de um Projeto de Lei que estabeleça a Política Municipal de Incentivo ao Uso da Bicicleta e à Infraestrutura Ciclo viária em lei a criação de uma rede ciclo viária segura, conectada e abrangente. O objetivo é transformar a bicicleta em um modal de transporte viável, saudável e prioritário na política de mobilidade urbana, garantindo infraestrutura adequada e promovendo uma mudança cultural em prol da sustentabilidade e da qualidade de vida dos cidadão.', NULL, NULL, NULL, NULL, NULL, '<p class=\"ql-align-right\"><strong>Institui a Política Municipal de Mobilidade por Bicicleta, cria o Sistema Ciclo viário Municipal, estabelece diretrizes para a implantação de infraestrutura ciclo viária e de apoio ao ciclista, e dá outras providências.</strong></p>', '<p><strong>CAPÍTULO I</strong> <strong>DAS DISPOSIÇÕES PRELIMINARES</strong></p><p>Art. 1º Fica instituída a Política Municipal de Mobilidade por Bicicleta e criado o Sistema Cicloviário Municipal, em consonância com a Política Nacional de Mobilidade Urbana (Lei Federal nº 12.587/2012) e o Plano Diretor Municipal.</p><p>Art. 2º Para os fins desta Lei, consideram-se as seguintes definições: I - Ciclovia: Pista própria destinada à circulação de bicicletas, separada fisicamente do tráfego motorizado e dos pedestres. II - Ciclofaixa: Parte da pista de rolamento destinada à circulação exclusiva de bicicletas, delimitada por sinalização específica. III - Ciclorrota (ou Rota Ciclável): Caminho compartilhado por bicicletas e veículos motorizados, com sinalização específica, indicando a prioridade ou a presença de ciclistas. IV - Bicicletário (ou Paraciclo): Local destinado ao estacionamento de bicicletas, de curta ou longa duração. V - Sistema Cicloviário Municipal: Conjunto da infraestrutura cicloviária existente e planejada, incluindo ciclovias, ciclofaixas, ciclorrotas e bicicletários.</p><p><strong>CAPÍTULO II</strong> <strong>DOS OBJETIVOS E DIRETRIZES</strong></p><p><strong>Art. 3º</strong> São objetivos da Política Municipal de Mobilidade por Bicicleta: I - Promover o uso da bicicleta como modal de transporte regular, contribuindo para a mobilidade sustentável. II - Garantir a segurança e a integridade física dos ciclistas. III - Reduzir as emissões de poluentes atmosféricos e a poluição sonora. IV - Incentivar a prática de atividades físicas e a melhoria da saúde pública. V - Integrar o transporte por bicicleta ao sistema de transporte público coletivo.</p><p><strong>Art. 4º</strong> São diretrizes para a implantação do Sistema Cicloviário Municipal: I - <strong>Conectividade:</strong> As estruturas cicloviárias devem formar uma rede contínua e conectada, ligando prioritariamente zonas residenciais, terminais de transporte, centros de emprego, equipamentos de saúde e educação, e áreas de lazer. II - <strong>Segurança:</strong> A infraestrutura deve priorizar a segregação física do tráfego motorizado em vias de trânsito rápido e a redução de velocidade em vias compartilhadas. III - <strong>Intermodalidade:</strong> O Poder Executivo deverá prover ou incentivar a instalação de bicicletários em todos os terminais de transporte público. IV - <strong>Planejamento:</strong> O desenvolvimento e a expansão do Sistema Cicloviário deverão ser norteadas pelo Plano Diretor Cicloviário Municipal (PDC), a ser elaborado ou revisado pelo Executivo no prazo de 12 (doze) meses a contar da publicação desta Lei.</p><p><strong>CAPÍTULO III</strong> <strong>DA INFRAESTRUTURA DE APOIO</strong></p><p><strong>Art. 5º</strong> As novas edificações de uso público, comercial, de serviços ou industriais, consideradas Polos Geradores de Tráfego (conforme definição no Plano Diretor), deverão prever, em seus projetos, a instalação de bicicletários ou paraciclos em local de fácil acesso. <strong>Parágrafo único.</strong> O Poder Executivo regulamentará o dimensionamento mínimo exigido no <em>caput</em> deste artigo.</p><p><strong>Art. 6º</strong> O Poder Executivo deverá promover a instalação de paraciclos em praças, parques e demais prédios públicos municipais.</p><p><strong>CAPÍTULO IV</strong> <strong>DO FOMENTO E FINANCIAMENTO</strong></p><p><strong>Art. 7º</strong> O Poder Executivo fica autorizado a criar programas de educação e conscientização no trânsito, voltados ao respeito mútuo entre motoristas, ciclistas e pedestres.</p><p><strong>Art. 8º</strong> As despesas decorrentes da execução desta Lei correrão por conta de dotações orçamentárias próprias, suplementadas se necessário, podendo ser oriundas de fundos específicos, como o Fundo Municipal de Mobilidade Urbana (se existente).</p><p><strong>CAPÍTULO V</strong> <strong>DAS DISPOSIÇÕES FINAIS</strong></p><p><strong>Art. 9º</strong> O Poder Executivo regulamentará a presente Lei no que couber, no prazo de 180 (cento e oitenta) dias após sua publicação.</p><p><strong>Art. 10°.</strong> Esta Lei entra em vigor na data de sua publicação.</p>', NULL, '2025-10-24 16:06:08', '2025-10-24 18:17:02'),
(7, 'Comitê Projeto de Lei Pró Ciclovias', '00807569135', 'brunoanderson1@gmail.com', '(65) 99920-5608', 'Condomínio Rio Cachoeirinha', 1, 1750, '2025-10-24', '2025-12-31', 'ativo', '', 'Um grupo de trabalho multissetorial, composto por cidadãos, especialistas em mobilidade urbana, ativistas da causa ciclística e representantes do poder público, dedicado à articulação, estudo e formulação de uma proposta legislativa robusta para incentivar, regulamentar e expandir a infraestrutura ciclo viária no município.\r\nO comitê pretende estruturar um Projeto de Lei que transforme a bicicleta em um modal de transporte prioritário, seguro e acessível. Para isso, buscará:\r\nDiagnosticar os principais entraves à mobilidade por bicicleta na cidade (falta de vias, insegurança, desconexão).\r\nPropor diretrizes técnicas claras para a construção de ciclovias, ciclofaixas e ciclorrotas, garantindo qualidade e segregação segura do tráfego motorizado.\r\nMapear rotas prioritárias que conectem centros de emprego, terminais de transporte público, escolas e áreas de lazer.\r\nSugerir mecanismos de fomento, como a instalação obrigatória de bicicletários e paraciclos em polos geradores de tráfego.', 'Estruturar e impulsionar a aprovação de um Projeto de Lei que estabeleça a Política Municipal de Incentivo ao Uso da Bicicleta e à Infraestrutura Ciclo viária em lei a criação de uma rede ciclo viária segura, conectada e abrangente. O objetivo é transformar a bicicleta em um modal de transporte viável, saudável e prioritário na política de mobilidade urbana, garantindo infraestrutura adequada e promovendo uma mudança cultural em prol da sustentabilidade e da qualidade de vida dos cidadão.', NULL, NULL, '2025-10-24 18:05:59', 11, '2025-10-24 18:05:59', '<p class=\"ql-align-right\"><strong>Institui a Política Municipal de Mobilidade por Bicicleta, cria o Sistema Ciclo viário Municipal, estabelece diretrizes para a implantação de infraestrutura ciclo viária e de apoio ao ciclista, e dá outras providências.</strong></p>', '<p><strong>CAPÍTULO I</strong> <strong>DAS DISPOSIÇÕES PRELIMINARES</strong></p><p>Art. 1º Fica instituída a Política Municipal de Mobilidade por Bicicleta e criado o Sistema Cicloviário Municipal, em consonância com a Política Nacional de Mobilidade Urbana (Lei Federal nº 12.587/2012) e o Plano Diretor Municipal.</p><p>Art. 2º Para os fins desta Lei, consideram-se as seguintes definições: I - Ciclovia: Pista própria destinada à circulação de bicicletas, separada fisicamente do tráfego motorizado e dos pedestres. II - Ciclofaixa: Parte da pista de rolamento destinada à circulação exclusiva de bicicletas, delimitada por sinalização específica. III - Ciclorrota (ou Rota Ciclável): Caminho compartilhado por bicicletas e veículos motorizados, com sinalização específica, indicando a prioridade ou a presença de ciclistas. IV - Bicicletário (ou Paraciclo): Local destinado ao estacionamento de bicicletas, de curta ou longa duração. V - Sistema Cicloviário Municipal: Conjunto da infraestrutura cicloviária existente e planejada, incluindo ciclovias, ciclofaixas, ciclorrotas e bicicletários.</p><p><strong>CAPÍTULO II</strong> <strong>DOS OBJETIVOS E DIRETRIZES</strong></p><p><strong>Art. 3º</strong> São objetivos da Política Municipal de Mobilidade por Bicicleta: I - Promover o uso da bicicleta como modal de transporte regular, contribuindo para a mobilidade sustentável. II - Garantir a segurança e a integridade física dos ciclistas. III - Reduzir as emissões de poluentes atmosféricos e a poluição sonora. IV - Incentivar a prática de atividades físicas e a melhoria da saúde pública. V - Integrar o transporte por bicicleta ao sistema de transporte público coletivo.</p><p><strong>Art. 4º</strong> São diretrizes para a implantação do Sistema Cicloviário Municipal: I - <strong>Conectividade:</strong> As estruturas cicloviárias devem formar uma rede contínua e conectada, ligando prioritariamente zonas residenciais, terminais de transporte, centros de emprego, equipamentos de saúde e educação, e áreas de lazer. II - <strong>Segurança:</strong> A infraestrutura deve priorizar a segregação física do tráfego motorizado em vias de trânsito rápido e a redução de velocidade em vias compartilhadas. III - <strong>Intermodalidade:</strong> O Poder Executivo deverá prover ou incentivar a instalação de bicicletários em todos os terminais de transporte público. IV - <strong>Planejamento:</strong> O desenvolvimento e a expansão do Sistema Cicloviário deverão ser norteadas pelo Plano Diretor Cicloviário Municipal (PDC), a ser elaborado ou revisado pelo Executivo no prazo de 12 (doze) meses a contar da publicação desta Lei.</p><p><strong>CAPÍTULO III</strong> <strong>DA INFRAESTRUTURA DE APOIO</strong></p><p><strong>Art. 5º</strong> As novas edificações de uso público, comercial, de serviços ou industriais, consideradas Polos Geradores de Tráfego (conforme definição no Plano Diretor), deverão prever, em seus projetos, a instalação de bicicletários ou paraciclos em local de fácil acesso. <strong>Parágrafo único.</strong> O Poder Executivo regulamentará o dimensionamento mínimo exigido no <em>caput</em> deste artigo.</p><p><strong>Art. 6º</strong> O Poder Executivo deverá promover a instalação de paraciclos em praças, parques e demais prédios públicos municipais.</p><p><strong>CAPÍTULO IV</strong> <strong>DO FOMENTO E FINANCIAMENTO</strong></p><p><strong>Art. 7º</strong> O Poder Executivo fica autorizado a criar programas de educação e conscientização no trânsito, voltados ao respeito mútuo entre motoristas, ciclistas e pedestres.</p><p><strong>Art. 8º</strong> As despesas decorrentes da execução desta Lei correrão por conta de dotações orçamentárias próprias, suplementadas se necessário, podendo ser oriundas de fundos específicos, como o Fundo Municipal de Mobilidade Urbana (se existente).</p><p><strong>CAPÍTULO V</strong> <strong>DAS DISPOSIÇÕES FINAIS</strong></p><p><strong>Art. 9º</strong> O Poder Executivo regulamentará a presente Lei no que couber, no prazo de 180 (cento e oitenta) dias após sua publicação.</p><p><strong>Art. 10°.</strong> Esta Lei entra em vigor na data de sua publicação.</p>', NULL, '2025-10-24 16:14:48', '2025-10-24 18:17:02');

-- --------------------------------------------------------

--
-- Estrutura para tabela `configuracao_gerais`
--

CREATE TABLE `configuracao_gerais` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `chave` varchar(255) NOT NULL,
  `valor` text DEFAULT NULL,
  `tipo` varchar(255) NOT NULL DEFAULT 'texto',
  `descricao` text DEFAULT NULL,
  `ativo` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `configuracao_gerais`
--

INSERT INTO `configuracao_gerais` (`id`, `chave`, `valor`, `tipo`, `descricao`, `ativo`, `created_at`, `updated_at`) VALUES
(1, 'brasao_camara', 'media//brasao_5BqSNCPk.png', 'imagem', 'Brasão da Câmara Municipal exibido no header', 1, '2025-09-26 07:56:26', '2025-10-14 18:12:27'),
(2, 'logo_footer', 'media//camara-exemplolandia_VmIr7sOu.svg', 'imagem', 'Logo da Câmara Municipal exibida no footer', 1, '2025-09-26 07:56:26', '2025-10-14 18:52:44'),
(3, 'endereco_camara', 'Rua Principal, 123 - Centro - Cidade/UF - CEP: 12345-678', 'texto', 'Endereço completo da Câmara Municipal', 1, '2025-09-26 07:56:26', '2025-09-26 07:56:26'),
(4, 'telefone_camara', '(11) 1234-5678', 'telefone', 'Telefone principal da Câmara Municipal', 1, '2025-09-26 07:56:26', '2025-09-26 07:56:26'),
(5, 'email_camara', 'contato@camara.gov.br', 'email', 'E-mail principal da Câmara Municipal', 1, '2025-09-26 07:56:26', '2025-09-26 07:56:26'),
(6, 'direitos_autorais', '© 2025 Câmara Municipal. Todos os direitos reservados.', 'texto', 'Texto de direitos autorais exibido no footer', 1, '2025-09-26 07:56:26', '2025-09-26 07:56:26'),
(7, 'nome_camara', 'Câmara Municipal de Exemplolândia', 'texto', 'Nome oficial da Câmara Municipal', 1, '2025-09-26 07:56:26', '2025-10-05 07:19:05'),
(8, 'nome_municipio', 'Município Exemplo', 'texto', 'Município de Exemplolândia', 1, '2025-09-28 16:32:13', '2025-10-15 19:10:13'),
(9, 'quantidade_habitantes', '50000', 'numero', 'Quantidade total de habitantes do município', 1, '2025-09-28 16:32:13', '2025-09-28 16:32:13'),
(10, 'quantidade_eleitores', '35000', 'numero', 'Quantidade total de eleitores do município', 1, '2025-09-28 16:32:13', '2025-09-28 16:32:13'),
(11, 'percentual_assinaturas', '5.0', 'numero', 'Percentual de eleitores necessário para iniciativa popular (%)', 1, '2025-09-28 16:32:13', '2025-09-28 16:32:13'),
(12, 'nome_do_estado', 'Estado de Mato Grosso', 'texto', 'Nome oficial do estado', 1, '2025-10-10 14:24:25', '2025-10-10 14:24:25'),
(13, 'brasao_header', 'media//camara-exemplolandia_VmIr7sOu.svg', 'imagem', 'Brasão da Câmara Municipal para o cabeçalho', 1, '2025-10-10 17:09:46', '2025-10-14 18:51:22'),
(14, 'logo_login', 'media//camara-exemplolandia_VmIr7sOu.svg', 'imagem', 'Logo exclusiva para a tela de login', 1, '2025-10-15 18:43:09', '2025-10-15 18:49:51'),
(19, 'favicon_site', '/images/favicon.svg', 'imagem', 'Favicon do site (formato .ico, .png ou .svg)', 1, '2025-10-20 09:36:03', '2025-10-20 09:36:03'),
(20, 'favicon_apple_touch', '/images/apple-touch-icon.svg', 'imagem', 'Ícone para dispositivos Apple (180x180px)', 1, '2025-10-20 09:36:03', '2025-10-20 09:36:03'),
(21, 'favicon_32x32', '/images/favicon-32x32.svg', 'imagem', 'Favicon 32x32 pixels', 1, '2025-10-20 09:36:03', '2025-10-20 09:36:03'),
(22, 'favicon_16x16', '/images/favicon-16x16.svg', 'imagem', 'Favicon 16x16 pixels', 1, '2025-10-20 09:36:03', '2025-10-20 09:36:03');

-- --------------------------------------------------------

--
-- Estrutura para tabela `contratos`
--

CREATE TABLE `contratos` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `tipo_contrato_id` bigint(20) UNSIGNED NOT NULL,
  `numero` varchar(255) NOT NULL,
  `processo` varchar(255) DEFAULT NULL,
  `objeto` text NOT NULL,
  `contratado` varchar(255) NOT NULL,
  `cnpj_cpf_contratado` varchar(255) DEFAULT NULL,
  `valor_inicial` decimal(15,2) NOT NULL,
  `valor_atual` decimal(15,2) NOT NULL,
  `data_assinatura` date NOT NULL,
  `data_inicio` date NOT NULL,
  `data_fim` date NOT NULL,
  `data_fim_atual` date DEFAULT NULL,
  `status` enum('ativo','suspenso','encerrado','rescindido') NOT NULL DEFAULT 'ativo',
  `observacoes` text DEFAULT NULL,
  `observacoes_transparencia` text DEFAULT NULL,
  `arquivo_contrato` varchar(255) DEFAULT NULL,
  `arquivo_contrato_original` varchar(255) DEFAULT NULL,
  `publico` tinyint(1) NOT NULL DEFAULT 1,
  `ano_referencia` int(11) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `contrato_aditivos`
--

CREATE TABLE `contrato_aditivos` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `contrato_id` bigint(20) UNSIGNED NOT NULL,
  `numero` varchar(255) NOT NULL,
  `tipo` enum('prazo','valor','prazo_valor','objeto') NOT NULL,
  `objeto` text NOT NULL,
  `valor_aditivo` decimal(15,2) NOT NULL DEFAULT 0.00,
  `prazo_adicional_dias` int(11) NOT NULL DEFAULT 0,
  `data_assinatura` date NOT NULL,
  `data_inicio_vigencia` date NOT NULL,
  `data_fim_vigencia` date DEFAULT NULL,
  `justificativa` text NOT NULL,
  `observacoes` text DEFAULT NULL,
  `arquivo_aditivo` varchar(255) DEFAULT NULL,
  `arquivo_aditivo_original` varchar(255) DEFAULT NULL,
  `publico` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `contrato_fiscalizacaos`
--

CREATE TABLE `contrato_fiscalizacaos` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `contrato_id` bigint(20) UNSIGNED NOT NULL,
  `numero_relatorio` varchar(255) DEFAULT NULL,
  `data_fiscalizacao` date NOT NULL,
  `data_fim_vigencia` date DEFAULT NULL,
  `fiscal_responsavel` varchar(255) NOT NULL,
  `numero_portaria` varchar(255) DEFAULT NULL,
  `data_portaria` date DEFAULT NULL,
  `tipo_fiscalizacao` enum('rotina','especial','denuncia','auditoria') NOT NULL,
  `objeto_fiscalizacao` text NOT NULL,
  `observacoes_encontradas` text NOT NULL,
  `status_execucao` enum('conforme','nao_conforme','parcialmente_conforme') NOT NULL,
  `recomendacoes` text DEFAULT NULL,
  `providencias_adotadas` text DEFAULT NULL,
  `prazo_regularizacao` date DEFAULT NULL,
  `status_regularizacao` enum('pendente','em_andamento','regularizado','nao_aplicavel') NOT NULL DEFAULT 'nao_aplicavel',
  `arquivo_relatorio` varchar(255) DEFAULT NULL,
  `arquivo_relatorio_original` varchar(255) DEFAULT NULL,
  `arquivo_pdf` varchar(255) DEFAULT NULL,
  `arquivo_pdf_original` varchar(255) DEFAULT NULL,
  `publico` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `despesas`
--

CREATE TABLE `despesas` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `numero_empenho` varchar(255) NOT NULL,
  `codigo_despesa` varchar(255) NOT NULL,
  `descricao` varchar(255) NOT NULL,
  `categoria` varchar(255) NOT NULL,
  `funcao` varchar(255) NOT NULL,
  `subfuncao` varchar(255) DEFAULT NULL,
  `programa` varchar(255) DEFAULT NULL,
  `elemento_despesa` varchar(255) NOT NULL,
  `favorecido` varchar(255) NOT NULL,
  `cnpj_cpf_favorecido` varchar(255) DEFAULT NULL,
  `valor_empenhado` decimal(15,2) NOT NULL,
  `valor_liquidado` decimal(15,2) NOT NULL DEFAULT 0.00,
  `valor_pago` decimal(15,2) NOT NULL DEFAULT 0.00,
  `data_empenho` date NOT NULL,
  `data_liquidacao` date DEFAULT NULL,
  `data_pagamento` date DEFAULT NULL,
  `mes_referencia` int(11) NOT NULL,
  `ano_referencia` int(11) NOT NULL,
  `modalidade_licitacao` varchar(255) DEFAULT NULL,
  `numero_processo` varchar(255) DEFAULT NULL,
  `observacoes` text DEFAULT NULL,
  `status` enum('empenhado','liquidado','pago','cancelado') NOT NULL DEFAULT 'empenhado',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `documentos`
--

CREATE TABLE `documentos` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `titulo` varchar(255) NOT NULL,
  `descricao` text DEFAULT NULL,
  `tipo` enum('ata','lei','decreto','resolucao','portaria','edital','contrato','balancete','relatorio','outros') NOT NULL,
  `categoria` varchar(255) DEFAULT NULL,
  `arquivo_path` varchar(255) NOT NULL,
  `arquivo_nome_original` varchar(255) NOT NULL,
  `arquivo_mime_type` varchar(255) NOT NULL,
  `arquivo_tamanho` bigint(20) NOT NULL,
  `numero_documento` varchar(255) DEFAULT NULL,
  `data_documento` date NOT NULL,
  `data_publicacao` date DEFAULT NULL,
  `status` enum('rascunho','publicado','arquivado') NOT NULL DEFAULT 'publicado',
  `usuario_upload_id` bigint(20) UNSIGNED NOT NULL,
  `downloads` int(11) NOT NULL DEFAULT 0,
  `tags` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`tags`)),
  `observacoes` text DEFAULT NULL,
  `publico` tinyint(1) NOT NULL DEFAULT 1,
  `hash_arquivo` varchar(255) DEFAULT NULL,
  `legislatura` int(11) DEFAULT NULL,
  `metadados` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`metadados`)),
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `esic_mensagens`
--

CREATE TABLE `esic_mensagens` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `esic_solicitacao_id` bigint(20) UNSIGNED NOT NULL,
  `usuario_id` bigint(20) UNSIGNED NOT NULL,
  `tipo_remetente` enum('cidadao','ouvidor') NOT NULL COMMENT 'Quem enviou a mensagem',
  `tipo_comunicacao` enum('mensagem','resposta_oficial','comunicacao_interna') DEFAULT 'mensagem',
  `mensagem` text NOT NULL,
  `canal_comunicacao` enum('sistema','telefone','whatsapp','email','presencial','carta','outro') NOT NULL DEFAULT 'sistema',
  `telefone_contato` varchar(255) DEFAULT NULL COMMENT 'Telefone usado quando canal for telefone/whatsapp',
  `email_contato` varchar(255) DEFAULT NULL COMMENT 'Email usado quando canal for email',
  `observacoes_canal` text DEFAULT NULL COMMENT 'Observações sobre o canal de comunicação',
  `anexos` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL COMMENT 'Array com informações dos arquivos anexados' CHECK (json_valid(`anexos`)),
  `lida` tinyint(1) NOT NULL DEFAULT 0 COMMENT 'Se a mensagem foi lida pelo destinatário',
  `data_leitura` timestamp NULL DEFAULT NULL,
  `interna` tinyint(1) NOT NULL DEFAULT 0 COMMENT 'Mensagem interna (apenas para ouvidores)',
  `ip_usuario` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `esic_mensagens`
--

INSERT INTO `esic_mensagens` (`id`, `esic_solicitacao_id`, `usuario_id`, `tipo_remetente`, `tipo_comunicacao`, `mensagem`, `canal_comunicacao`, `telefone_contato`, `email_contato`, `observacoes_canal`, `anexos`, `lida`, `data_leitura`, `interna`, `ip_usuario`, `created_at`, `updated_at`) VALUES
(2, 1, 2, 'cidadao', 'mensagem', 'Olá, gostaria de saber mais detalhes sobre o andamento da minha solicitação.', 'email', NULL, 'secretario@camara.gov.br', NULL, NULL, 0, NULL, 0, '127.0.0.1', '2025-10-21 17:11:02', '2025-10-21 17:11:02'),
(3, 1, 32, 'ouvidor', 'mensagem', 'Sua solicitação foi analisada e está sendo encaminhada para o setor responsável. Em breve você receberá mais informações.', 'sistema', NULL, NULL, NULL, NULL, 0, NULL, 0, '127.0.0.1', '2025-10-21 17:11:13', '2025-10-21 17:11:13'),
(4, 5, 12, 'cidadao', 'mensagem', 'Ok estou no aguardo', 'sistema', NULL, NULL, NULL, '[]', 1, '2025-10-21 18:25:07', 0, '127.0.0.1', '2025-10-21 18:24:39', '2025-10-21 18:25:07'),
(5, 5, 32, 'ouvidor', 'mensagem', 'Autor: Fabio Rogerio de Oliveira\nTeste de envio de mensagem...5', 'sistema', NULL, NULL, NULL, '[]', 1, '2025-10-21 19:01:47', 0, '127.0.0.1', '2025-10-21 18:43:57', '2025-10-21 19:01:47'),
(6, 5, 32, 'ouvidor', 'mensagem', 'Autor: Fabio Rogerio de Oliveira\nTeste de envio de mensagem...3', 'sistema', NULL, NULL, NULL, '[]', 1, '2025-10-21 19:01:47', 0, '127.0.0.1', '2025-10-21 18:44:32', '2025-10-21 19:01:47'),
(7, 5, 32, 'ouvidor', 'mensagem', 'Autor: Fabio Rogerio de Oliveira\nTeste de envio de mensagem...1', 'sistema', NULL, NULL, NULL, '[]', 1, '2025-10-21 19:01:47', 0, '127.0.0.1', '2025-10-21 19:00:38', '2025-10-21 19:01:47'),
(8, 5, 32, 'ouvidor', 'mensagem', 'Autor: Fabio Rogerio de Oliveira\nTeste de envio de mensagem...2', 'sistema', NULL, NULL, NULL, '[]', 1, '2025-10-21 19:01:47', 0, '127.0.0.1', '2025-10-21 19:01:23', '2025-10-21 19:01:47'),
(9, 5, 32, 'ouvidor', 'mensagem', 'Por favor nos envie mais informações.', 'sistema', NULL, NULL, NULL, '[]', 1, '2025-10-22 14:58:37', 0, '127.0.0.1', '2025-10-22 14:58:28', '2025-10-22 14:58:37'),
(10, 5, 12, 'cidadao', 'mensagem', 'Ok verifique todo o processo.', 'sistema', NULL, NULL, NULL, '[]', 1, '2025-10-22 14:59:39', 0, '127.0.0.1', '2025-10-22 14:59:29', '2025-10-22 14:59:39'),
(11, 5, 12, 'cidadao', 'mensagem', 'Cade o arquivo anexo?', 'sistema', NULL, NULL, NULL, '[{\"nome_original\":\"CONTRARRAZOES_AO_RECURSO_ADMINISTRATIVO_assinado.pdf\",\"nome_arquivo\":\"1761160098_CONTRARRAZOES_AO_RECURSO_ADMINISTRATIVO_assinado.pdf\",\"caminho\":\"esic\\/mensagens\\/1761160098_CONTRARRAZOES_AO_RECURSO_ADMINISTRATIVO_assinado.pdf\",\"tamanho\":334820,\"tipo\":\"application\\/pdf\"}]', 1, '2025-10-22 15:08:54', 0, '127.0.0.1', '2025-10-22 15:08:18', '2025-10-22 15:08:54'),
(12, 5, 32, 'ouvidor', 'mensagem', 'Segue em anexo algumas instruções.', 'sistema', NULL, NULL, NULL, '[{\"nome_original\":\"DOCUMENTO EDITADO 2.docx\",\"nome_arquivo\":\"1761162124_DOCUMENTO EDITADO 2.docx\",\"caminho\":\"esic\\/mensagens\\/1761162124_DOCUMENTO EDITADO 2.docx\",\"tamanho\":116653,\"tipo\":\"application\\/vnd.openxmlformats-officedocument.wordprocessingml.document\"}]', 1, '2025-10-22 15:42:37', 0, '127.0.0.1', '2025-10-22 15:42:04', '2025-10-22 15:42:37'),
(13, 5, 12, 'cidadao', 'mensagem', 'Segue em anexo', 'sistema', NULL, NULL, NULL, '[{\"nome_original\":\"CONTRARRAZOES_AO_RECURSO_ADMINISTRATIVO_assinado.pdf\",\"nome_arquivo\":\"1761162795_CONTRARRAZOES_AO_RECURSO_ADMINISTRATIVO_assinado.pdf\",\"caminho\":\"esic\\/mensagens\\/1761162795_CONTRARRAZOES_AO_RECURSO_ADMINISTRATIVO_assinado.pdf\",\"tamanho\":334820,\"tipo\":\"application\\/pdf\"}]', 1, '2025-10-22 15:57:57', 0, '127.0.0.1', '2025-10-22 15:53:15', '2025-10-22 15:57:57'),
(14, 5, 12, 'cidadao', 'mensagem', 'Por favor nos envie mais informações.\r\nSegue as informações pedidas.', 'sistema', NULL, NULL, NULL, '[]', 1, '2025-10-22 17:16:17', 0, '127.0.0.1', '2025-10-22 17:16:07', '2025-10-22 17:16:17'),
(15, 5, 12, 'cidadao', 'mensagem', 'Teste de mensagem para verificar alteração de status - 2025-10-22 17:22:00', 'sistema', NULL, NULL, NULL, NULL, 1, '2025-10-22 17:43:41', 0, '127.0.0.1', '2025-10-22 17:22:00', '2025-10-22 17:43:41'),
(16, 5, 12, 'cidadao', 'mensagem', 'Teste de mensagem para verificar alteração de status - 2025-10-22 17:23:43', 'sistema', NULL, NULL, NULL, NULL, 1, '2025-10-22 17:43:41', 0, '127.0.0.1', '2025-10-22 17:23:43', '2025-10-22 17:43:41'),
(17, 5, 12, 'cidadao', 'mensagem', 'Teste de mensagem para verificar alteração de status - 2025-10-22 17:24:59', 'sistema', NULL, NULL, NULL, NULL, 1, '2025-10-22 17:43:41', 0, '127.0.0.1', '2025-10-22 17:24:59', '2025-10-22 17:43:41'),
(18, 5, 12, 'cidadao', 'mensagem', 'Teste final - Resposta do cidadão para verificar alteração automática de status - 2025-10-22 17:25:36', 'sistema', NULL, NULL, NULL, NULL, 1, '2025-10-22 17:43:41', 0, '127.0.0.1', '2025-10-22 17:25:36', '2025-10-22 17:43:41'),
(19, 5, 32, 'ouvidor', 'mensagem', 'Ok segue seu pedido, conforme solicitado.', 'sistema', NULL, NULL, NULL, '[]', 1, '2025-10-22 18:35:31', 0, '127.0.0.1', '2025-10-22 18:16:25', '2025-10-22 18:35:31'),
(20, 5, 32, 'ouvidor', 'mensagem', 'Aguardando Informações.', 'sistema', NULL, NULL, NULL, '[]', 1, '2025-10-22 18:35:31', 0, '127.0.0.1', '2025-10-22 18:34:26', '2025-10-22 18:35:31'),
(21, 5, 32, 'ouvidor', 'mensagem', 'Olá, estamos analisando a fundo.\r\nNovamente.', 'sistema', NULL, NULL, NULL, '[]', 1, '2025-10-23 14:15:07', 0, '127.0.0.1', '2025-10-22 18:45:39', '2025-10-23 14:15:07'),
(22, 5, 32, 'ouvidor', 'mensagem', 'Aguardando Informações.\r\nAguardando Informações.\r\nAguardando Informações.', 'sistema', NULL, NULL, NULL, '[]', 1, '2025-10-23 14:15:07', 0, '127.0.0.1', '2025-10-22 18:58:21', '2025-10-23 14:15:07'),
(23, 5, 32, 'ouvidor', 'mensagem', 'Imagem Vetorial sob Encomenda\r\nAguardando Informações.', 'sistema', NULL, NULL, NULL, '[]', 1, '2025-10-23 14:15:07', 0, '127.0.0.1', '2025-10-22 19:02:44', '2025-10-23 14:15:07'),
(24, 5, 32, 'ouvidor', 'mensagem', 'Informações Técnicas\r\nOrigem: Sistema\r\nResponsável: Ouvidor\r\nCriada em: 30/09/2025 08:15\r\nAtualizada em: 22/10/2025 18:41', 'sistema', NULL, NULL, NULL, '[{\"nome_original\":\"Senten\\u00e7a.pdf\",\"nome_arquivo\":\"1761241403_Senten\\u00e7a.pdf\",\"caminho\":\"esic\\/mensagens\\/1761241403_Senten\\u00e7a.pdf\",\"tamanho\":21028,\"tipo\":\"application\\/pdf\"}]', 1, '2025-10-23 14:15:07', 0, '127.0.0.1', '2025-10-23 13:43:23', '2025-10-23 14:15:07'),
(25, 7, 32, 'ouvidor', 'mensagem', 'Estamos analisando sua solicitação, em breve retornaremos com sua solicitação.', 'sistema', NULL, NULL, NULL, '[]', 1, '2025-10-24 14:36:01', 0, '127.0.0.1', '2025-10-23 18:10:46', '2025-10-24 14:36:01'),
(27, 7, 2, 'ouvidor', 'mensagem', 'Teste de mensagem para verificar envio de email', 'sistema', NULL, NULL, NULL, '[]', 1, '2025-10-24 14:36:01', 0, '127.0.0.1', '2025-10-23 18:23:12', '2025-10-24 14:36:01'),
(28, 7, 2, 'ouvidor', 'mensagem', 'Teste de mensagem INTERNA - não deve enviar email', 'sistema', NULL, NULL, NULL, '[]', 1, '2025-10-24 14:36:01', 1, '127.0.0.1', '2025-10-23 18:23:39', '2025-10-24 14:36:01'),
(29, 7, 32, 'ouvidor', 'mensagem', 'Estamos analisando sua solicitação, em breve retornaremos com sua solicitação.', 'sistema', NULL, NULL, NULL, '[]', 1, '2025-10-24 14:36:01', 0, '127.0.0.1', '2025-10-23 18:25:27', '2025-10-24 14:36:01'),
(30, 7, 32, 'ouvidor', 'resposta_oficial', 'Estamos analisando sua solicitação, em breve retornaremos com sua solicitação.', 'sistema', NULL, NULL, NULL, '[{\"nome_original\":\"CERTID\\u00c3O.pdf\",\"nome_arquivo\":\"1761258809_CERTID\\u00c3O.pdf\",\"caminho\":\"esic\\/mensagens\\/1761258809_CERTID\\u00c3O.pdf\",\"tamanho\":430345,\"tipo\":\"application\\/pdf\"}]', 1, '2025-10-24 14:36:01', 0, '127.0.0.1', '2025-10-23 18:33:29', '2025-10-24 14:36:01'),
(31, 7, 32, 'ouvidor', 'comunicacao_interna', 'Teste de mensagem INTERNA 2 - não deve enviar email.', 'sistema', NULL, NULL, NULL, '[]', 1, '2025-10-24 14:36:01', 1, '127.0.0.1', '2025-10-24 13:49:09', '2025-10-24 14:36:01'),
(32, 7, 32, 'ouvidor', 'mensagem', '2 Estamos analisando sua solicitação, em breve retornaremos com sua solicitação. Mensagem', 'sistema', NULL, NULL, NULL, '[]', 1, '2025-10-24 14:36:01', 0, '127.0.0.1', '2025-10-24 14:15:08', '2025-10-24 14:36:01'),
(33, 7, 32, 'ouvidor', 'resposta_oficial', '3 Estamos analisando sua solicitação, em breve retornaremos com sua solicitação.  Resposta Oficial', 'sistema', NULL, NULL, NULL, '[]', 1, '2025-10-24 14:36:01', 0, '127.0.0.1', '2025-10-24 14:15:29', '2025-10-24 14:36:01');

-- --------------------------------------------------------

--
-- Estrutura para tabela `esic_movimentacoes`
--

CREATE TABLE `esic_movimentacoes` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `esic_solicitacao_id` bigint(20) UNSIGNED NOT NULL,
  `usuario_id` bigint(20) UNSIGNED DEFAULT NULL,
  `status` enum('aberta','em_analise','aguardando_informacoes','informacoes_recebidas','respondida','negada','parcialmente_atendida','recurso_solicitado','recurso_em_analise','recurso_deferido','recurso_indeferido','finalizada','finalizacao_solicitada','arquivada') NOT NULL,
  `descricao` text NOT NULL,
  `anexos` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`anexos`)),
  `data_movimentacao` datetime NOT NULL,
  `ip_usuario` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `esic_movimentacoes`
--

INSERT INTO `esic_movimentacoes` (`id`, `esic_solicitacao_id`, `usuario_id`, `status`, `descricao`, `anexos`, `data_movimentacao`, `ip_usuario`, `created_at`, `updated_at`) VALUES
(1, 4, 2, 'aberta', 'Solicitação registrada no sistema', NULL, '2025-09-30 07:59:26', '127.0.0.1', '2025-09-30 07:59:26', '2025-09-30 07:59:26'),
(2, 5, 12, 'aberta', 'Solicitação registrada no sistema', NULL, '2025-09-30 08:15:49', '201.71.169.153', '2025-09-30 08:15:49', '2025-09-30 08:15:49'),
(3, 5, 32, 'aberta', 'Em Análise: Em Análise. Em Análise', NULL, '2025-10-20 18:08:19', '127.0.0.1', '2025-10-20 18:08:19', '2025-10-20 18:08:19'),
(5, 2, 2, 'respondida', 'Solicitação respondida: Esta é uma resposta de teste para verificar se as movimentações estão sendo salvas.', NULL, '2025-10-20 18:16:04', '127.0.0.1', '2025-10-20 18:16:04', '2025-10-20 18:16:04'),
(6, 3, 2, 'respondida', 'Resposta enviada pelo responsável', NULL, '2025-10-20 18:17:36', '127.0.0.1', '2025-10-20 18:17:36', '2025-10-20 18:17:36'),
(7, 4, 2, 'aberta', 'Resposta enviada pelo responsável - Teste completo', NULL, '2025-10-20 18:19:40', NULL, '2025-10-20 18:19:40', '2025-10-20 18:19:40'),
(8, 5, 32, 'parcialmente_atendida', 'Resposta enviada pelo responsável', NULL, '2025-10-20 18:32:28', '127.0.0.1', '2025-10-20 18:32:28', '2025-10-20 18:32:28'),
(9, 5, 32, 'em_analise', 'Status alterado de \'pendente\' para \'em_analise\'', NULL, '2025-10-20 18:38:45', '127.0.0.1', '2025-10-20 18:38:45', '2025-10-20 18:38:45'),
(14, 5, 32, 'respondida', 'Resposta enviada: Esta é uma resposta de teste para a solicitação. A informação solicitada está sendo fornecida ', NULL, '2025-10-20 19:02:49', '127.0.0.1', '2025-10-20 19:02:49', '2025-10-20 19:02:49'),
(16, 5, 32, 'respondida', 'Resposta enviada pelo responsável', NULL, '2025-10-21 15:01:21', '127.0.0.1', '2025-10-21 15:01:21', '2025-10-21 15:01:21'),
(17, 5, 32, 'respondida', 'Resposta enviada pelo responsável', NULL, '2025-10-21 15:05:51', '127.0.0.1', '2025-10-21 15:05:51', '2025-10-21 15:05:51'),
(18, 5, 12, 'respondida', 'Nova mensagem enviada pelo cidadão: Ok estou no aguardo', NULL, '2025-10-21 18:24:39', '127.0.0.1', '2025-10-21 18:24:39', '2025-10-21 18:24:39'),
(19, 5, 32, 'respondida', 'Nova mensagem enviada pelo ouvidor: Autor: Fabio Rogerio de Oliveira\r\nSituação: Em aberto\r\nPrioridade: Normal\r\nAtribuído para: Bruno And...', NULL, '2025-10-21 18:43:57', '127.0.0.1', '2025-10-21 18:43:57', '2025-10-21 18:43:57'),
(20, 5, 32, 'respondida', 'Nova mensagem enviada pelo ouvidor: Autor: Fabio Rogerio de Oliveira\r\nSituação: Em aberto\r\nPrioridade: Normal\r\nAtribuído para: Bruno And...', NULL, '2025-10-21 18:44:32', '127.0.0.1', '2025-10-21 18:44:32', '2025-10-21 18:44:32'),
(21, 5, 32, 'respondida', 'Nova mensagem enviada pelo ouvidor: ouvidor.js:479 Tema alterado para: light\r\nouvidor.js:25 Ouvidor App inicializado\r\nesic-show.js:7 E-S...', NULL, '2025-10-21 19:00:38', '127.0.0.1', '2025-10-21 19:00:38', '2025-10-21 19:00:38'),
(22, 5, 32, 'respondida', 'Nova mensagem enviada pelo ouvidor: ouvidor.js:479 Tema alterado para: light\r\nouvidor.js:25 Ouvidor App inicializado\r\nesic-show.js:7 E-S...', NULL, '2025-10-21 19:01:23', '127.0.0.1', '2025-10-21 19:01:23', '2025-10-21 19:01:23'),
(23, 5, 32, 'aguardando_informacoes', 'Status alterado de \'respondida\' para \'aguardando_informacoes\'', NULL, '2025-10-22 14:31:46', '127.0.0.1', '2025-10-22 14:31:46', '2025-10-22 14:31:46'),
(24, 5, 32, 'aguardando_informacoes', 'Nova mensagem enviada pelo ouvidor: Por favor nos envie mais informações.', NULL, '2025-10-22 14:58:28', '127.0.0.1', '2025-10-22 14:58:28', '2025-10-22 14:58:28'),
(25, 5, 12, 'aguardando_informacoes', 'Nova mensagem enviada pelo cidadão: Ok verifique todo o processo.', NULL, '2025-10-22 14:59:29', '127.0.0.1', '2025-10-22 14:59:29', '2025-10-22 14:59:29'),
(26, 5, 12, 'aguardando_informacoes', 'Nova mensagem enviada pelo cidadão: Cade o arquivo anexo?', NULL, '2025-10-22 15:08:18', '127.0.0.1', '2025-10-22 15:08:18', '2025-10-22 15:08:18'),
(27, 5, 32, 'aguardando_informacoes', 'Nova mensagem enviada pelo ouvidor: Segue em anexo algumas instruções.', NULL, '2025-10-22 15:42:04', '127.0.0.1', '2025-10-22 15:42:04', '2025-10-22 15:42:04'),
(28, 5, 12, 'aguardando_informacoes', 'Nova mensagem enviada pelo cidadão: Segue em anexo', NULL, '2025-10-22 15:53:15', '127.0.0.1', '2025-10-22 15:53:15', '2025-10-22 15:53:15'),
(29, 5, 12, 'informacoes_recebidas', 'Nova mensagem enviada pelo cidadão: Teste de mensagem para verificar alteração de status - 2025-10-22 17:24:59', NULL, '2025-10-22 17:24:59', '127.0.0.1', '2025-10-22 17:24:59', '2025-10-22 17:24:59'),
(30, 5, 12, 'aguardando_informacoes', 'Status resetado para teste de funcionalidade', NULL, '2025-10-22 17:25:36', '127.0.0.1', '2025-10-22 17:25:36', '2025-10-22 17:25:36'),
(31, 5, 12, 'informacoes_recebidas', 'Informações recebidas do cidadão. Status alterado automaticamente para \"Informações Recebidas\". Mensagem: Teste final - Resposta do cidadão para verificar alteração automática de status - 2025-10-22 17:25:3...', NULL, '2025-10-22 17:25:36', '127.0.0.1', '2025-10-22 17:25:36', '2025-10-22 17:25:36'),
(32, 5, 32, 'informacoes_recebidas', 'Nova mensagem enviada pelo ouvidor: Ok segue seu pedido, conforme solicitado.', NULL, '2025-10-22 18:16:25', '127.0.0.1', '2025-10-22 18:16:25', '2025-10-22 18:16:25'),
(33, 5, 32, 'informacoes_recebidas', 'Nova mensagem enviada pelo ouvidor: Aguardando Informações.', NULL, '2025-10-22 18:34:27', '127.0.0.1', '2025-10-22 18:34:27', '2025-10-22 18:34:27'),
(34, 5, 32, 'respondida', 'Status alterado de \'informacoes_recebidas\' para \'respondida\'', NULL, '2025-10-22 18:41:36', '127.0.0.1', '2025-10-22 18:41:36', '2025-10-22 18:41:36'),
(35, 5, 32, 'respondida', 'Nova mensagem enviada pelo ouvidor: Olá, estamos analisando a fundo.\r\nNovamente.', NULL, '2025-10-22 18:45:39', '127.0.0.1', '2025-10-22 18:45:39', '2025-10-22 18:45:39'),
(36, 5, 32, 'respondida', 'Nova mensagem enviada pelo ouvidor: Aguardando Informações.\r\nAguardando Informações.\r\nAguardando Informações.', NULL, '2025-10-22 18:58:21', '127.0.0.1', '2025-10-22 18:58:21', '2025-10-22 18:58:21'),
(37, 5, 32, 'respondida', 'Nova mensagem enviada pelo ouvidor: Imagem Vetorial sob Encomenda\r\nAguardando Informações.', NULL, '2025-10-22 19:02:44', '127.0.0.1', '2025-10-22 19:02:44', '2025-10-22 19:02:44'),
(38, 5, 32, 'respondida', 'Nova mensagem enviada pelo ouvidor: Informações Técnicas\r\nOrigem: Sistema\r\nResponsável: Ouvidor\r\nCriada em: 30/09/2025 08:15\r\nAtualizada...', NULL, '2025-10-23 13:43:23', '127.0.0.1', '2025-10-23 13:43:23', '2025-10-23 13:43:23'),
(39, 5, 32, 'finalizacao_solicitada', 'Finalização solicitada ao cidadão: Prezado(a) solicitante,\r\n\r\nInformamos que sua solicitação foi atendida conforme as informações fornecidas anteriormente.\r\n\r\nCaso considere que sua solicitação foi adequadamente respondida, solicitamos que confirme o encerramento da mesma.\r\n\r\nSe não houver manifestação em 10 (dez) dias corridos, a solicitação será automaticamente encerrada.\r\n\r\nAtenciosamente,\r\nOuvidoria', NULL, '2025-10-23 14:13:44', '127.0.0.1', '2025-10-23 14:13:44', '2025-10-23 14:13:44'),
(40, 5, 12, 'finalizada', 'Solicitação finalizada pelo cidadão', NULL, '2025-10-23 16:55:52', '127.0.0.1', '2025-10-23 16:55:52', '2025-10-23 16:55:52'),
(41, 7, 12, 'aberta', 'Solicitação registrada no sistema', NULL, '2025-10-23 17:44:20', '127.0.0.1', '2025-10-23 17:44:20', '2025-10-23 17:44:20'),
(42, 7, 32, 'em_analise', 'Status alterado de \'pendente\' para \'em_analise\'', NULL, '2025-10-23 18:11:03', '127.0.0.1', '2025-10-23 18:11:03', '2025-10-23 18:11:03'),
(43, 7, 32, 'em_analise', 'Nova mensagem enviada pelo ouvidor: Estamos analisando sua solicitação, em breve retornaremos com sua solicitação.', NULL, '2025-10-23 18:25:27', '127.0.0.1', '2025-10-23 18:25:27', '2025-10-23 18:25:27'),
(44, 7, 32, 'em_analise', 'Nova mensagem enviada pelo ouvidor: Estamos analisando sua solicitação, em breve retornaremos com sua solicitação.', NULL, '2025-10-23 18:33:29', '127.0.0.1', '2025-10-23 18:33:29', '2025-10-23 18:33:29'),
(45, 7, 32, 'em_analise', 'Nova mensagem enviada pelo ouvidor: 2 Estamos analisando sua solicitação, em breve retornaremos com sua solicitação. Mensagem', NULL, '2025-10-24 14:15:08', '127.0.0.1', '2025-10-24 14:15:08', '2025-10-24 14:15:08'),
(46, 7, 32, 'em_analise', 'Nova mensagem enviada pelo ouvidor: 3 Estamos analisando sua solicitação, em breve retornaremos com sua solicitação.  Resposta Oficial', NULL, '2025-10-24 14:15:29', '127.0.0.1', '2025-10-24 14:15:29', '2025-10-24 14:15:29');

-- --------------------------------------------------------

--
-- Estrutura para tabela `esic_solicitacoes`
--

CREATE TABLE `esic_solicitacoes` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `data_solicitacao` timestamp NULL DEFAULT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `protocolo` varchar(255) NOT NULL,
  `nome_solicitante` varchar(255) NOT NULL,
  `email_solicitante` varchar(255) NOT NULL,
  `telefone_solicitante` varchar(255) DEFAULT NULL,
  `cpf_solicitante` varchar(255) DEFAULT NULL,
  `tipo_pessoa` enum('fisica','juridica') NOT NULL DEFAULT 'fisica',
  `cnpj_solicitante` varchar(255) DEFAULT NULL,
  `endereco_solicitante` text DEFAULT NULL,
  `categoria` varchar(50) NOT NULL,
  `assunto` varchar(255) NOT NULL,
  `descricao` longtext NOT NULL,
  `forma_recebimento` enum('email','presencial','correios') NOT NULL DEFAULT 'email',
  `endereco_resposta` text DEFAULT NULL,
  `status` enum('pendente','em_analise','aguardando_informacoes','informacoes_recebidas','respondida','negada','parcialmente_atendida','recurso','finalizada','arquivada') NOT NULL DEFAULT 'pendente',
  `arquivada` tinyint(1) NOT NULL DEFAULT 0,
  `arquivada_em` timestamp NULL DEFAULT NULL,
  `data_limite_resposta` date NOT NULL,
  `resposta` longtext DEFAULT NULL,
  `data_resposta` timestamp NULL DEFAULT NULL,
  `anexos_solicitacao` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`anexos_solicitacao`)),
  `anexos_resposta` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`anexos_resposta`)),
  `responsavel_id` bigint(20) UNSIGNED DEFAULT NULL,
  `justificativa_negativa` text DEFAULT NULL,
  `recurso_solicitado` tinyint(1) NOT NULL DEFAULT 0,
  `recurso_justificativa` text DEFAULT NULL,
  `recurso_resposta` longtext DEFAULT NULL,
  `tramitacao` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`tramitacao`)),
  `observacoes_internas` text DEFAULT NULL,
  `prazo_prorrogacao_dias` int(11) NOT NULL DEFAULT 0,
  `justificativa_prorrogacao` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `data_finalizacao_solicitada` timestamp NULL DEFAULT NULL COMMENT 'Data em que foi solicitada a finalização',
  `data_limite_encerramento` timestamp NULL DEFAULT NULL COMMENT 'Data limite para encerramento automático (10 dias após finalização solicitada)',
  `encerrada_automaticamente` tinyint(1) NOT NULL DEFAULT 0 COMMENT 'Indica se foi encerrada automaticamente pelo sistema'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `esic_solicitacoes`
--

INSERT INTO `esic_solicitacoes` (`id`, `data_solicitacao`, `user_id`, `protocolo`, `nome_solicitante`, `email_solicitante`, `telefone_solicitante`, `cpf_solicitante`, `tipo_pessoa`, `cnpj_solicitante`, `endereco_solicitante`, `categoria`, `assunto`, `descricao`, `forma_recebimento`, `endereco_resposta`, `status`, `arquivada`, `arquivada_em`, `data_limite_resposta`, `resposta`, `data_resposta`, `anexos_solicitacao`, `anexos_resposta`, `responsavel_id`, `justificativa_negativa`, `recurso_solicitado`, `recurso_justificativa`, `recurso_resposta`, `tramitacao`, `observacoes_internas`, `prazo_prorrogacao_dias`, `justificativa_prorrogacao`, `created_at`, `updated_at`, `deleted_at`, `data_finalizacao_solicitada`, `data_limite_encerramento`, `encerrada_automaticamente`) VALUES
(1, '2025-09-30 07:44:17', 2, 'TESTE1759232657', 'João Silva Santos', 'secretario@camara.gov.br', NULL, NULL, 'fisica', NULL, NULL, 'informacao', 'Teste de solicitação', 'Esta é uma solicitação de teste.', 'email', NULL, 'respondida', 0, NULL, '2025-10-20', 'Esta é uma resposta de teste para verificar se as movimentações estão sendo salvas.', '2025-10-20 18:15:07', NULL, NULL, 32, NULL, 0, NULL, NULL, NULL, NULL, 0, NULL, '2025-09-30 07:44:17', '2025-10-20 18:15:07', NULL, NULL, NULL, 0),
(2, '2025-09-30 07:52:56', 2, 'ESIC2025000002', 'João Silva Santos', 'secretario@camara.gov.br', '11999999999', '', 'fisica', NULL, 'Rua Teste, 123', 'transparencia', 'Teste Controller Direto', 'Esta é uma descrição de teste para o controller.', 'email', NULL, 'respondida', 0, NULL, '2025-10-20', 'Esta é uma resposta de teste para verificar se as movimentações estão sendo salvas.', '2025-10-20 18:16:04', NULL, NULL, 32, NULL, 0, NULL, NULL, NULL, NULL, 0, NULL, '2025-09-30 07:52:56', '2025-10-20 18:16:04', NULL, NULL, NULL, 0),
(3, '2025-09-30 07:53:27', 2, 'ESIC2025000003', 'João Silva Santos', 'secretario@camara.gov.br', '11999999999', '', 'fisica', NULL, 'Rua Teste, 123', 'transparencia', 'Teste Controller Direto', 'Esta é uma descrição de teste para o controller.', 'email', NULL, 'respondida', 0, NULL, '2025-10-20', 'Esta é uma resposta de teste para verificar se o sistema está funcionando corretamente após as correções.', '2025-10-20 18:17:36', NULL, NULL, 32, NULL, 0, NULL, NULL, NULL, NULL, 0, NULL, '2025-09-30 07:53:27', '2025-10-20 18:17:36', NULL, NULL, NULL, 0),
(4, '2025-09-30 07:59:26', 2, 'ESIC2025000004', 'João Silva Santos', 'secretario@camara.gov.br', '11999999999', '', 'fisica', NULL, 'Rua Teste, 123', 'transparencia', 'Teste Controller Direto', 'Esta é uma descrição de teste para o controller.', 'email', NULL, 'respondida', 0, NULL, '2025-10-20', 'Resposta completa de teste - 20/10/2025 18:19:40', '2025-10-20 18:19:40', NULL, NULL, 32, NULL, 0, NULL, NULL, NULL, NULL, 0, NULL, '2025-09-30 07:59:26', '2025-10-20 18:19:40', NULL, NULL, NULL, 0),
(5, '2025-09-30 08:15:49', 12, 'ESIC2025000005', 'BRUNO ANDERSON CRUZ DE ALMEIDA', 'brunoanderson1@gmail.com', '(65) 99920-5608', '98765432100', 'fisica', NULL, NULL, 'contratos', 'Imagem Vetorial sob Encomenda', 'Imagem Vetorial sob Encomenda', 'email', NULL, 'finalizada', 0, NULL, '2025-10-20', 'Olá, estamos analisando a fundo.', '2025-10-21 15:05:51', NULL, '[{\"nome_original\":\"CONTRARRAZOES_AO_RECURSO_ADMINISTRATIVO_assinado_assinado.pdf\",\"nome_arquivo\":\"1761073551_CONTRARRAZOES_AO_RECURSO_ADMINISTRATIVO_assinado_assinado.pdf\",\"caminho\":\"esic\\/respostas\\/ESIC2025000005\\/1761073551_CONTRARRAZOES_AO_RECURSO_ADMINISTRATIVO_assinado_assinado.pdf\",\"tipo\":\"resposta\",\"tamanho\":365426,\"mime_type\":\"application\\/pdf\",\"data_upload\":\"2025-10-21 15:05:51\"}]', 32, NULL, 0, NULL, NULL, NULL, NULL, 0, NULL, '2025-09-30 08:15:49', '2025-10-23 16:55:52', NULL, '2025-10-23 14:13:44', '2025-11-02 14:13:44', 0),
(6, '2025-10-20 19:04:44', 34, 'TESTE1761001484', 'Cidadão Teste', 'cidadao@teste.com', NULL, NULL, 'fisica', NULL, NULL, 'informacao', 'Teste de Resposta', 'Solicitação criada para teste de resposta', 'email', NULL, 'pendente', 0, NULL, '2025-11-09', NULL, NULL, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, 0, NULL, '2025-10-20 19:04:44', '2025-10-20 19:04:45', NULL, NULL, NULL, 0),
(7, '2025-10-23 17:44:20', 12, 'ESIC2025000007', 'BRUNO ANDERSON CRUZ DE ALMEIDA', 'brunoanderson1@gmail.com', '(65) 99920-5908', '00807569135', 'fisica', NULL, 'Condomínio Rio Cachoeirinha', 'legislativo', 'Solicito informações sobre a RREO', 'Quero informações sobre os relatórios da RREO e RGF desta entidade.', 'email', NULL, 'em_analise', 0, NULL, '2025-11-12', NULL, NULL, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, 0, NULL, '2025-10-23 17:44:20', '2025-10-23 18:11:02', NULL, NULL, NULL, 0);

-- --------------------------------------------------------

--
-- Estrutura para tabela `esic_usuarios`
--

CREATE TABLE `esic_usuarios` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `nome` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `cpf` varchar(14) NOT NULL,
  `rg` varchar(20) DEFAULT NULL,
  `data_nascimento` date NOT NULL,
  `telefone` varchar(20) DEFAULT NULL,
  `celular` varchar(20) NOT NULL,
  `cep` varchar(10) NOT NULL,
  `logradouro` varchar(255) NOT NULL,
  `numero` varchar(10) NOT NULL,
  `complemento` varchar(255) DEFAULT NULL,
  `bairro` varchar(255) NOT NULL,
  `cidade` varchar(255) NOT NULL,
  `estado` varchar(2) NOT NULL,
  `ativo` tinyint(1) NOT NULL DEFAULT 0,
  `token_ativacao` varchar(255) DEFAULT NULL,
  `token_ativacao_expires_at` timestamp NULL DEFAULT NULL,
  `password_reset_token` varchar(255) DEFAULT NULL,
  `password_reset_expires_at` timestamp NULL DEFAULT NULL,
  `aceite_termos` tinyint(1) NOT NULL DEFAULT 0,
  `aceite_termos_at` timestamp NULL DEFAULT NULL,
  `aceite_lgpd` tinyint(1) NOT NULL DEFAULT 0,
  `aceite_lgpd_at` timestamp NULL DEFAULT NULL,
  `ultimo_acesso` timestamp NULL DEFAULT NULL,
  `ip_cadastro` varchar(45) DEFAULT NULL,
  `user_agent_cadastro` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `eventos`
--

CREATE TABLE `eventos` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `titulo` varchar(255) NOT NULL,
  `descricao` text DEFAULT NULL,
  `tipo` enum('sessao_plenaria','audiencia_publica','reuniao_comissao','votacao','licitacao','agenda_vereador','ato_vereador','data_comemorativa','prazo_esic','outro') NOT NULL,
  `data_evento` date NOT NULL,
  `hora_inicio` time DEFAULT NULL,
  `hora_fim` time DEFAULT NULL,
  `local` varchar(255) DEFAULT NULL,
  `observacoes` text DEFAULT NULL,
  `destaque` tinyint(1) NOT NULL DEFAULT 0,
  `cor_destaque` varchar(7) NOT NULL DEFAULT '#007bff',
  `ativo` tinyint(1) NOT NULL DEFAULT 1,
  `vereador_id` bigint(20) UNSIGNED DEFAULT NULL,
  `sessao_id` bigint(20) UNSIGNED DEFAULT NULL,
  `licitacao_id` bigint(20) UNSIGNED DEFAULT NULL,
  `esic_solicitacao_id` bigint(20) UNSIGNED DEFAULT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `eventos`
--

INSERT INTO `eventos` (`id`, `titulo`, `descricao`, `tipo`, `data_evento`, `hora_inicio`, `hora_fim`, `local`, `observacoes`, `destaque`, `cor_destaque`, `ativo`, `vereador_id`, `sessao_id`, `licitacao_id`, `esic_solicitacao_id`, `user_id`, `created_at`, `updated_at`) VALUES
(1, 'Sessão Ordinária - Discussão do Orçamento 2025', 'Discussão e votação do projeto de lei orçamentária anual para o exercício de 2025.', 'sessao_plenaria', '2025-09-30', '14:00:00', '18:00:00', 'Plenário da Câmara Municipal', NULL, 1, '#dc3545', 1, NULL, 1, NULL, NULL, NULL, '2025-09-27 00:28:01', '2025-09-27 00:28:01'),
(2, 'Sessão Extraordinária - Aprovação de Convênios', 'Sessão extraordinária para aprovação de convênios com o Estado e União.', 'sessao_plenaria', '2025-10-04', '09:00:00', '12:00:00', 'Plenário da Câmara Municipal', NULL, 0, '#007bff', 1, NULL, 2, NULL, NULL, NULL, '2025-09-27 00:28:01', '2025-09-27 00:28:01'),
(3, 'Audiência Pública - Plano Diretor Municipal', 'Audiência pública para discussão das alterações propostas no Plano Diretor Municipal.', 'audiencia_publica', '2025-10-07', '19:00:00', '21:00:00', 'Auditório da Câmara Municipal', NULL, 1, '#fd7e14', 1, NULL, NULL, NULL, NULL, NULL, '2025-09-27 00:28:01', '2025-09-27 00:28:01'),
(4, 'Audiência Pública - Saúde Municipal', 'Prestação de contas e discussão sobre os investimentos em saúde pública municipal.', 'audiencia_publica', '2025-10-12', '14:30:00', '17:00:00', 'Auditório da Câmara Municipal', NULL, 0, '#007bff', 1, NULL, NULL, NULL, NULL, NULL, '2025-09-27 00:28:01', '2025-09-27 00:28:01'),
(5, 'Reunião da Comissão de Finanças', 'Análise dos projetos de lei relacionados ao orçamento e finanças municipais.', 'reuniao_comissao', '2025-09-29', '08:30:00', '11:00:00', 'Sala da Comissão de Finanças', NULL, 0, '#007bff', 1, NULL, NULL, NULL, NULL, NULL, '2025-09-27 00:28:01', '2025-09-27 00:28:01'),
(6, 'Reunião da Comissão de Obras e Serviços Públicos', 'Discussão sobre projetos de infraestrutura e melhorias urbanas.', 'reuniao_comissao', '2025-10-02', '14:00:00', '16:30:00', 'Sala da Comissão de Obras', NULL, 0, '#007bff', 1, NULL, NULL, NULL, NULL, NULL, '2025-09-27 00:28:01', '2025-09-27 00:28:01'),
(7, 'Atendimento ao Público - Vereador João Silva', 'Atendimento aos cidadãos para recebimento de demandas e sugestões.', 'agenda_vereador', '2025-09-28', '08:00:00', '12:00:00', 'Gabinete do Vereador', NULL, 0, '#007bff', 1, 1, NULL, NULL, NULL, NULL, '2025-09-27 00:28:01', '2025-09-27 00:28:01'),
(8, 'Visita Técnica - Escola Municipal', 'Visita técnica à Escola Municipal para verificação das condições de infraestrutura.', 'agenda_vereador', '2025-10-01', '09:00:00', '11:00:00', 'Escola Municipal Centro', NULL, 0, '#007bff', 1, 2, NULL, NULL, NULL, NULL, '2025-09-27 00:28:01', '2025-09-27 00:28:01'),
(9, 'Licitação - Aquisição de Equipamentos de Informática', 'Abertura de licitação para aquisição de equipamentos de informática para a Câmara.', 'licitacao', '2025-10-09', '10:00:00', '12:00:00', 'Sala de Licitações', NULL, 0, '#007bff', 1, NULL, NULL, NULL, NULL, NULL, '2025-09-27 00:28:01', '2025-09-27 00:28:01'),
(10, 'Dia do Servidor Público Municipal', 'Homenagem aos servidores públicos municipais pelos serviços prestados à comunidade.', 'data_comemorativa', '2025-10-17', '10:00:00', '12:00:00', 'Plenário da Câmara Municipal', NULL, 1, '#ffc107', 1, NULL, NULL, NULL, NULL, NULL, '2025-09-27 00:28:01', '2025-09-27 00:28:01'),
(11, 'Semana do Meio Ambiente', 'Abertura da Semana do Meio Ambiente com palestras e atividades educativas.', 'data_comemorativa', '2025-10-22', '14:00:00', '17:00:00', 'Praça Central', NULL, 0, '#007bff', 1, NULL, NULL, NULL, NULL, NULL, '2025-09-27 00:28:01', '2025-09-27 00:28:01'),
(12, 'Votação - Projeto de Lei Complementar nº 001/2024', 'Votação em segundo turno do Projeto de Lei Complementar sobre o Código Tributário Municipal.', 'votacao', '2025-10-05', '15:00:00', '17:00:00', 'Plenário da Câmara Municipal', NULL, 1, '#e83e8c', 1, NULL, NULL, NULL, NULL, NULL, '2025-09-27 00:28:01', '2025-09-27 00:28:01'),
(13, 'Sessão Solene - Posse dos Vereadores', 'Sessão solene de posse dos vereadores eleitos para a legislatura 2021-2024.', 'sessao_plenaria', '2025-08-28', '14:00:00', '18:00:00', 'Plenário da Câmara Municipal', NULL, 0, '#007bff', 1, NULL, 3, NULL, NULL, NULL, '2025-09-27 00:28:01', '2025-09-27 00:28:01'),
(14, 'Confraternização Universal', 'Feriado nacional - Ano Novo', 'data_comemorativa', '2025-01-01', NULL, NULL, 'Nacional', 'Data comemorativa nacional inserida automaticamente', 1, '#28a745', 1, NULL, NULL, NULL, NULL, NULL, '2025-09-27 00:38:43', '2025-09-27 00:38:43'),
(15, 'Aniversário de São Paulo', 'Fundação da cidade de São Paulo', 'data_comemorativa', '2025-01-25', NULL, NULL, 'Nacional', 'Data comemorativa nacional inserida automaticamente', 1, '#28a745', 1, NULL, NULL, NULL, NULL, NULL, '2025-09-27 00:38:44', '2025-09-27 00:38:44'),
(16, 'Dia de Iemanjá', 'Festa popular em homenagem à Rainha do Mar', 'data_comemorativa', '2025-02-02', NULL, NULL, 'Nacional', 'Data comemorativa nacional inserida automaticamente', 0, '#28a745', 1, NULL, NULL, NULL, NULL, NULL, '2025-09-27 00:38:44', '2025-09-27 00:38:44'),
(17, 'Dia Internacional da Mulher', 'Celebração dos direitos da mulher', 'data_comemorativa', '2025-03-08', NULL, NULL, 'Nacional', 'Data comemorativa nacional inserida automaticamente', 0, '#28a745', 1, NULL, NULL, NULL, NULL, NULL, '2025-09-27 00:38:44', '2025-09-27 00:38:44'),
(18, 'Dia da Escola', 'Valorização da educação', 'data_comemorativa', '2025-03-15', NULL, NULL, 'Nacional', 'Data comemorativa nacional inserida automaticamente', 0, '#28a745', 1, NULL, NULL, NULL, NULL, NULL, '2025-09-27 00:38:44', '2025-09-27 00:38:44'),
(19, 'Dia Mundial da Água', 'Conscientização sobre a preservação da água', 'data_comemorativa', '2025-03-22', NULL, NULL, 'Nacional', 'Data comemorativa nacional inserida automaticamente', 0, '#28a745', 1, NULL, NULL, NULL, NULL, NULL, '2025-09-27 00:38:44', '2025-09-27 00:38:44'),
(20, 'Dia Mundial da Saúde', 'Promoção da saúde pública', 'data_comemorativa', '2025-04-07', NULL, NULL, 'Nacional', 'Data comemorativa nacional inserida automaticamente', 1, '#28a745', 1, NULL, NULL, NULL, NULL, NULL, '2025-09-27 00:38:44', '2025-09-27 00:38:44'),
(21, 'Dia Nacional do Livro Infantil', 'Incentivo à leitura infantil', 'data_comemorativa', '2025-04-18', NULL, NULL, 'Nacional', 'Data comemorativa nacional inserida automaticamente', 0, '#28a745', 1, NULL, NULL, NULL, NULL, NULL, '2025-09-27 00:38:44', '2025-09-27 00:38:44'),
(22, 'Dia do Índio', 'Valorização da cultura indígena', 'data_comemorativa', '2025-04-19', NULL, NULL, 'Nacional', 'Data comemorativa nacional inserida automaticamente', 0, '#28a745', 1, NULL, NULL, NULL, NULL, NULL, '2025-09-27 00:38:44', '2025-09-27 00:38:44'),
(23, 'Tiradentes', 'Feriado nacional - Inconfidência Mineira', 'data_comemorativa', '2025-04-21', NULL, NULL, 'Nacional', 'Data comemorativa nacional inserida automaticamente', 1, '#28a745', 1, NULL, NULL, NULL, NULL, NULL, '2025-09-27 00:38:44', '2025-09-27 00:38:44'),
(24, 'Descobrimento do Brasil', 'Chegada dos portugueses ao Brasil', 'data_comemorativa', '2025-04-22', NULL, NULL, 'Nacional', 'Data comemorativa nacional inserida automaticamente', 0, '#28a745', 1, NULL, NULL, NULL, NULL, NULL, '2025-09-27 00:38:44', '2025-09-27 00:38:44'),
(25, 'Dia Mundial do Livro', 'Promoção da leitura e literatura', 'data_comemorativa', '2025-04-23', NULL, NULL, 'Nacional', 'Data comemorativa nacional inserida automaticamente', 0, '#28a745', 1, NULL, NULL, NULL, NULL, NULL, '2025-09-27 00:38:44', '2025-09-27 00:38:44'),
(26, 'Dia do Trabalhador', 'Feriado nacional - Dia do Trabalho', 'data_comemorativa', '2025-05-01', NULL, NULL, 'Nacional', 'Data comemorativa nacional inserida automaticamente', 1, '#28a745', 1, NULL, NULL, NULL, NULL, NULL, '2025-09-27 00:38:44', '2025-09-27 00:38:44'),
(27, 'Dia das Mães', 'Homenagem às mães (segundo domingo de maio)', 'data_comemorativa', '2025-05-08', NULL, NULL, 'Nacional', 'Data comemorativa nacional inserida automaticamente', 0, '#28a745', 1, NULL, NULL, NULL, NULL, NULL, '2025-09-27 00:38:44', '2025-09-27 00:38:44'),
(28, 'Abolição da Escravatura', 'Assinatura da Lei Áurea', 'data_comemorativa', '2025-05-13', NULL, NULL, 'Nacional', 'Data comemorativa nacional inserida automaticamente', 0, '#28a745', 1, NULL, NULL, NULL, NULL, NULL, '2025-09-27 00:38:44', '2025-09-27 00:38:44'),
(29, 'Dia Nacional de Combate ao Abuso Sexual', 'Proteção de crianças e adolescentes', 'data_comemorativa', '2025-05-18', NULL, NULL, 'Nacional', 'Data comemorativa nacional inserida automaticamente', 0, '#28a745', 1, NULL, NULL, NULL, NULL, NULL, '2025-09-27 00:38:44', '2025-09-27 00:38:44'),
(30, 'Dia Mundial sem Tabaco', 'Conscientização sobre os malefícios do tabaco', 'data_comemorativa', '2025-05-31', NULL, NULL, 'Nacional', 'Data comemorativa nacional inserida automaticamente', 0, '#28a745', 1, NULL, NULL, NULL, NULL, NULL, '2025-09-27 00:38:44', '2025-09-27 00:38:44'),
(31, 'Dia Mundial do Meio Ambiente', 'Conscientização ambiental', 'data_comemorativa', '2025-06-05', NULL, NULL, 'Nacional', 'Data comemorativa nacional inserida automaticamente', 0, '#28a745', 1, NULL, NULL, NULL, NULL, NULL, '2025-09-27 00:38:44', '2025-09-27 00:38:44'),
(32, 'Dia dos Namorados', 'Celebração do amor', 'data_comemorativa', '2025-06-12', NULL, NULL, 'Nacional', 'Data comemorativa nacional inserida automaticamente', 0, '#28a745', 1, NULL, NULL, NULL, NULL, NULL, '2025-09-27 00:38:44', '2025-09-27 00:38:44'),
(33, 'Festa Junina - São João', 'Tradição cultural brasileira', 'data_comemorativa', '2025-06-24', NULL, NULL, 'Nacional', 'Data comemorativa nacional inserida automaticamente', 0, '#28a745', 1, NULL, NULL, NULL, NULL, NULL, '2025-09-27 00:38:44', '2025-09-27 00:38:44'),
(34, 'Revolução Constitucionalista', 'Feriado estadual em São Paulo', 'data_comemorativa', '2025-07-09', NULL, NULL, 'Nacional', 'Data comemorativa nacional inserida automaticamente', 1, '#28a745', 1, NULL, NULL, NULL, NULL, NULL, '2025-09-27 00:38:44', '2025-09-27 00:38:44'),
(35, 'Dia do Amigo', 'Celebração da amizade', 'data_comemorativa', '2025-07-20', NULL, NULL, 'Nacional', 'Data comemorativa nacional inserida automaticamente', 0, '#28a745', 1, NULL, NULL, NULL, NULL, NULL, '2025-09-27 00:38:44', '2025-09-27 00:38:44'),
(36, 'Dia do Estudante', 'Valorização da educação', 'data_comemorativa', '2025-08-11', NULL, NULL, 'Nacional', 'Data comemorativa nacional inserida automaticamente', 0, '#28a745', 1, NULL, NULL, NULL, NULL, NULL, '2025-09-27 00:38:44', '2025-09-27 00:38:44'),
(37, 'Dia do Folclore', 'Preservação da cultura popular', 'data_comemorativa', '2025-08-22', NULL, NULL, 'Nacional', 'Data comemorativa nacional inserida automaticamente', 0, '#28a745', 1, NULL, NULL, NULL, NULL, NULL, '2025-09-27 00:38:44', '2025-09-27 00:38:44'),
(38, 'Dia Nacional de Combate ao Fumo', 'Prevenção ao tabagismo', 'data_comemorativa', '2025-08-29', NULL, NULL, 'Nacional', 'Data comemorativa nacional inserida automaticamente', 0, '#28a745', 1, NULL, NULL, NULL, NULL, NULL, '2025-09-27 00:38:44', '2025-09-27 00:38:44'),
(39, 'Independência do Brasil', 'Feriado nacional - Grito do Ipiranga', 'data_comemorativa', '2025-09-07', NULL, NULL, 'Nacional', 'Data comemorativa nacional inserida automaticamente', 1, '#28a745', 1, NULL, NULL, NULL, NULL, NULL, '2025-09-27 00:38:44', '2025-09-27 00:38:44'),
(40, 'Dia da Árvore', 'Conscientização ambiental', 'data_comemorativa', '2025-09-21', NULL, NULL, 'Nacional', 'Data comemorativa nacional inserida automaticamente', 1, '#28a745', 1, NULL, NULL, NULL, NULL, NULL, '2025-09-27 00:38:44', '2025-09-27 00:38:44'),
(41, 'Início da Primavera', 'Equinócio de primavera', 'data_comemorativa', '2025-09-22', NULL, NULL, 'Nacional', 'Data comemorativa nacional inserida automaticamente', 0, '#28a745', 1, NULL, NULL, NULL, NULL, NULL, '2025-09-27 00:38:44', '2025-09-27 00:38:44'),
(42, 'Dia Nacional de Combate ao Câncer Infantil', 'Conscientização sobre o câncer infantil', 'data_comemorativa', '2025-09-23', NULL, NULL, 'Nacional', 'Data comemorativa nacional inserida automaticamente', 0, '#28a745', 1, NULL, NULL, NULL, NULL, NULL, '2025-09-27 00:38:44', '2025-09-27 00:38:44'),
(43, 'Dia Mundial dos Animais', 'Proteção animal', 'data_comemorativa', '2025-10-04', NULL, NULL, 'Nacional', 'Data comemorativa nacional inserida automaticamente', 0, '#28a745', 1, NULL, NULL, NULL, NULL, NULL, '2025-09-27 00:38:44', '2025-09-27 00:38:44'),
(44, 'Dia Mundial dos Professores', 'Valorização do magistério', 'data_comemorativa', '2025-10-05', NULL, NULL, 'Nacional', 'Data comemorativa nacional inserida automaticamente', 0, '#28a745', 1, NULL, NULL, NULL, NULL, NULL, '2025-09-27 00:38:44', '2025-09-27 00:38:44'),
(45, 'Nossa Senhora Aparecida', 'Feriado nacional - Padroeira do Brasil', 'data_comemorativa', '2025-10-12', NULL, NULL, 'Nacional', 'Data comemorativa nacional inserida automaticamente', 1, '#28a745', 1, NULL, NULL, NULL, NULL, NULL, '2025-09-27 00:38:44', '2025-09-27 00:38:44'),
(46, 'Dia do Professor', 'Homenagem aos educadores', 'data_comemorativa', '2025-10-15', NULL, NULL, 'Nacional', 'Data comemorativa nacional inserida automaticamente', 1, '#28a745', 1, NULL, NULL, NULL, NULL, NULL, '2025-09-27 00:38:44', '2025-09-27 00:38:44'),
(47, 'Dia Mundial da Alimentação', 'Combate à fome', 'data_comemorativa', '2025-10-16', NULL, NULL, 'Nacional', 'Data comemorativa nacional inserida automaticamente', 0, '#28a745', 1, NULL, NULL, NULL, NULL, NULL, '2025-09-27 00:38:44', '2025-09-27 00:38:44'),
(48, 'Dia da Indústria', 'Desenvolvimento industrial', 'data_comemorativa', '2025-10-17', NULL, NULL, 'Nacional', 'Data comemorativa nacional inserida automaticamente', 0, '#28a745', 1, NULL, NULL, NULL, NULL, NULL, '2025-09-27 00:38:44', '2025-09-27 00:38:44'),
(49, 'Dia das Bruxas (Halloween)', 'Tradição internacional', 'data_comemorativa', '2025-10-31', NULL, NULL, 'Nacional', 'Data comemorativa nacional inserida automaticamente', 0, '#28a745', 1, NULL, NULL, NULL, NULL, NULL, '2025-09-27 00:38:44', '2025-09-27 00:38:44'),
(50, 'Finados', 'Feriado nacional - Dia dos Mortos', 'data_comemorativa', '2025-11-02', NULL, NULL, 'Nacional', 'Data comemorativa nacional inserida automaticamente', 1, '#28a745', 1, NULL, NULL, NULL, NULL, NULL, '2025-09-27 00:38:44', '2025-09-27 00:38:44'),
(51, 'Proclamação da República', 'Feriado nacional - Fim do Império', 'data_comemorativa', '2025-11-15', NULL, NULL, 'Nacional', 'Data comemorativa nacional inserida automaticamente', 1, '#28a745', 1, NULL, NULL, NULL, NULL, NULL, '2025-09-27 00:38:44', '2025-09-27 00:38:44'),
(52, 'Dia da Bandeira', 'Símbolo nacional', 'data_comemorativa', '2025-11-19', NULL, NULL, 'Nacional', 'Data comemorativa nacional inserida automaticamente', 0, '#28a745', 1, NULL, NULL, NULL, NULL, NULL, '2025-09-27 00:38:44', '2025-09-27 00:38:44'),
(53, 'Dia da Consciência Negra', 'Valorização da cultura afro-brasileira', 'data_comemorativa', '2025-11-20', NULL, NULL, 'Nacional', 'Data comemorativa nacional inserida automaticamente', 0, '#28a745', 1, NULL, NULL, NULL, NULL, NULL, '2025-09-27 00:38:44', '2025-09-27 00:38:44'),
(54, 'Dia Mundial de Combate à AIDS', 'Prevenção e conscientização', 'data_comemorativa', '2025-12-01', NULL, NULL, 'Nacional', 'Data comemorativa nacional inserida automaticamente', 1, '#28a745', 1, NULL, NULL, NULL, NULL, NULL, '2025-09-27 00:38:44', '2025-09-27 00:38:44'),
(55, 'Dia Internacional da Pessoa com Deficiência', 'Inclusão social', 'data_comemorativa', '2025-12-03', NULL, NULL, 'Nacional', 'Data comemorativa nacional inserida automaticamente', 0, '#28a745', 1, NULL, NULL, NULL, NULL, NULL, '2025-09-27 00:38:44', '2025-09-27 00:38:44'),
(56, 'Dia dos Direitos Humanos', 'Declaração Universal dos Direitos Humanos', 'data_comemorativa', '2025-12-10', NULL, NULL, 'Nacional', 'Data comemorativa nacional inserida automaticamente', 0, '#28a745', 1, NULL, NULL, NULL, NULL, NULL, '2025-09-27 00:38:44', '2025-09-27 00:38:44'),
(57, 'Natal', 'Feriado nacional - Nascimento de Jesus Cristo', 'data_comemorativa', '2025-12-25', NULL, NULL, 'Nacional', 'Data comemorativa nacional inserida automaticamente', 1, '#28a745', 1, NULL, NULL, NULL, NULL, NULL, '2025-09-27 00:38:44', '2025-09-27 00:38:44'),
(58, 'Réveillon', 'Passagem de ano', 'data_comemorativa', '2025-12-31', NULL, NULL, 'Nacional', 'Data comemorativa nacional inserida automaticamente', 0, '#28a745', 1, NULL, NULL, NULL, NULL, NULL, '2025-09-27 00:38:44', '2025-09-27 00:38:44'),
(59, 'Aniversário do Município', 'Fundação da cidade - Ajustar data conforme município', 'data_comemorativa', '2025-01-01', NULL, NULL, 'Municipal', 'Data comemorativa municipal - Ajustar conforme necessário', 1, '#007bff', 1, NULL, NULL, NULL, NULL, NULL, '2025-09-27 00:38:44', '2025-09-27 00:38:44'),
(60, 'Dia do Servidor Municipal', 'Homenagem aos servidores públicos municipais', 'data_comemorativa', '2025-03-15', NULL, NULL, 'Municipal', 'Data comemorativa municipal - Ajustar conforme necessário', 1, '#007bff', 1, NULL, NULL, NULL, NULL, NULL, '2025-09-27 00:38:44', '2025-09-27 00:38:44'),
(61, 'Dia do Município', 'Celebração da emancipação política', 'data_comemorativa', '2025-04-23', NULL, NULL, 'Municipal', 'Data comemorativa municipal - Ajustar conforme necessário', 1, '#007bff', 1, NULL, NULL, NULL, NULL, NULL, '2025-09-27 00:38:44', '2025-09-27 00:38:44'),
(62, 'Festa do Padroeiro', 'Celebração religiosa local - Ajustar conforme padroeiro', 'data_comemorativa', '2025-06-29', NULL, NULL, 'Municipal', 'Data comemorativa municipal - Ajustar conforme necessário', 1, '#007bff', 1, NULL, NULL, NULL, NULL, NULL, '2025-09-27 00:38:44', '2025-09-27 00:38:44'),
(63, 'Semana da Pátria Municipal', 'Atividades cívicas locais', 'data_comemorativa', '2025-08-15', NULL, NULL, 'Municipal', 'Data comemorativa municipal - Ajustar conforme necessário', 1, '#007bff', 1, NULL, NULL, NULL, NULL, NULL, '2025-09-27 00:38:45', '2025-09-27 00:38:45'),
(64, 'Semana da Criança', 'Atividades para o público infantil', 'data_comemorativa', '2025-10-01', NULL, NULL, 'Municipal', 'Data comemorativa municipal - Ajustar conforme necessário', 1, '#007bff', 1, NULL, NULL, NULL, NULL, NULL, '2025-09-27 00:38:45', '2025-09-27 00:38:45'),
(65, 'Dia da Música Municipal', 'Valorização da cultura musical local', 'data_comemorativa', '2025-11-22', NULL, NULL, 'Municipal', 'Data comemorativa municipal - Ajustar conforme necessário', 1, '#007bff', 1, NULL, NULL, NULL, NULL, NULL, '2025-09-27 00:38:45', '2025-09-27 00:38:45'),
(66, 'Confraternização Universal', 'Feriado nacional - Ano Novo', 'data_comemorativa', '2026-01-01', NULL, NULL, 'Nacional', 'Data comemorativa nacional inserida automaticamente', 1, '#28a745', 1, NULL, NULL, NULL, NULL, NULL, '2025-09-27 00:38:45', '2025-09-27 00:38:45'),
(67, 'Aniversário de São Paulo', 'Fundação da cidade de São Paulo', 'data_comemorativa', '2026-01-25', NULL, NULL, 'Nacional', 'Data comemorativa nacional inserida automaticamente', 1, '#28a745', 1, NULL, NULL, NULL, NULL, NULL, '2025-09-27 00:38:45', '2025-09-27 00:38:45'),
(68, 'Dia de Iemanjá', 'Festa popular em homenagem à Rainha do Mar', 'data_comemorativa', '2026-02-02', NULL, NULL, 'Nacional', 'Data comemorativa nacional inserida automaticamente', 0, '#28a745', 1, NULL, NULL, NULL, NULL, NULL, '2025-09-27 00:38:45', '2025-09-27 00:38:45'),
(69, 'Dia Internacional da Mulher', 'Celebração dos direitos da mulher', 'data_comemorativa', '2026-03-08', NULL, NULL, 'Nacional', 'Data comemorativa nacional inserida automaticamente', 0, '#28a745', 1, NULL, NULL, NULL, NULL, NULL, '2025-09-27 00:38:45', '2025-09-27 00:38:45'),
(70, 'Dia da Escola', 'Valorização da educação', 'data_comemorativa', '2026-03-15', NULL, NULL, 'Nacional', 'Data comemorativa nacional inserida automaticamente', 0, '#28a745', 1, NULL, NULL, NULL, NULL, NULL, '2025-09-27 00:38:45', '2025-09-27 00:38:45'),
(71, 'Dia Mundial da Água', 'Conscientização sobre a preservação da água', 'data_comemorativa', '2026-03-22', NULL, NULL, 'Nacional', 'Data comemorativa nacional inserida automaticamente', 0, '#28a745', 1, NULL, NULL, NULL, NULL, NULL, '2025-09-27 00:38:45', '2025-09-27 00:38:45'),
(72, 'Dia Mundial da Saúde', 'Promoção da saúde pública', 'data_comemorativa', '2026-04-07', NULL, NULL, 'Nacional', 'Data comemorativa nacional inserida automaticamente', 1, '#28a745', 1, NULL, NULL, NULL, NULL, NULL, '2025-09-27 00:38:45', '2025-09-27 00:38:45'),
(73, 'Dia Nacional do Livro Infantil', 'Incentivo à leitura infantil', 'data_comemorativa', '2026-04-18', NULL, NULL, 'Nacional', 'Data comemorativa nacional inserida automaticamente', 0, '#28a745', 1, NULL, NULL, NULL, NULL, NULL, '2025-09-27 00:38:45', '2025-09-27 00:38:45'),
(74, 'Dia do Índio', 'Valorização da cultura indígena', 'data_comemorativa', '2026-04-19', NULL, NULL, 'Nacional', 'Data comemorativa nacional inserida automaticamente', 0, '#28a745', 1, NULL, NULL, NULL, NULL, NULL, '2025-09-27 00:38:45', '2025-09-27 00:38:45'),
(75, 'Tiradentes', 'Feriado nacional - Inconfidência Mineira', 'data_comemorativa', '2026-04-21', NULL, NULL, 'Nacional', 'Data comemorativa nacional inserida automaticamente', 1, '#28a745', 1, NULL, NULL, NULL, NULL, NULL, '2025-09-27 00:38:45', '2025-09-27 00:38:45'),
(76, 'Descobrimento do Brasil', 'Chegada dos portugueses ao Brasil', 'data_comemorativa', '2026-04-22', NULL, NULL, 'Nacional', 'Data comemorativa nacional inserida automaticamente', 0, '#28a745', 1, NULL, NULL, NULL, NULL, NULL, '2025-09-27 00:38:45', '2025-09-27 00:38:45'),
(77, 'Dia Mundial do Livro', 'Promoção da leitura e literatura', 'data_comemorativa', '2026-04-23', NULL, NULL, 'Nacional', 'Data comemorativa nacional inserida automaticamente', 0, '#28a745', 1, NULL, NULL, NULL, NULL, NULL, '2025-09-27 00:38:45', '2025-09-27 00:38:45'),
(78, 'Dia do Trabalhador', 'Feriado nacional - Dia do Trabalho', 'data_comemorativa', '2026-05-01', NULL, NULL, 'Nacional', 'Data comemorativa nacional inserida automaticamente', 1, '#28a745', 1, NULL, NULL, NULL, NULL, NULL, '2025-09-27 00:38:45', '2025-09-27 00:38:45'),
(79, 'Dia das Mães', 'Homenagem às mães (segundo domingo de maio)', 'data_comemorativa', '2026-05-08', NULL, NULL, 'Nacional', 'Data comemorativa nacional inserida automaticamente', 0, '#28a745', 1, NULL, NULL, NULL, NULL, NULL, '2025-09-27 00:38:45', '2025-09-27 00:38:45'),
(80, 'Abolição da Escravatura', 'Assinatura da Lei Áurea', 'data_comemorativa', '2026-05-13', NULL, NULL, 'Nacional', 'Data comemorativa nacional inserida automaticamente', 0, '#28a745', 1, NULL, NULL, NULL, NULL, NULL, '2025-09-27 00:38:45', '2025-09-27 00:38:45'),
(81, 'Dia Nacional de Combate ao Abuso Sexual', 'Proteção de crianças e adolescentes', 'data_comemorativa', '2026-05-18', NULL, NULL, 'Nacional', 'Data comemorativa nacional inserida automaticamente', 0, '#28a745', 1, NULL, NULL, NULL, NULL, NULL, '2025-09-27 00:38:45', '2025-09-27 00:38:45'),
(82, 'Dia Mundial sem Tabaco', 'Conscientização sobre os malefícios do tabaco', 'data_comemorativa', '2026-05-31', NULL, NULL, 'Nacional', 'Data comemorativa nacional inserida automaticamente', 0, '#28a745', 1, NULL, NULL, NULL, NULL, NULL, '2025-09-27 00:38:45', '2025-09-27 00:38:45'),
(83, 'Dia Mundial do Meio Ambiente', 'Conscientização ambiental', 'data_comemorativa', '2026-06-05', NULL, NULL, 'Nacional', 'Data comemorativa nacional inserida automaticamente', 0, '#28a745', 1, NULL, NULL, NULL, NULL, NULL, '2025-09-27 00:38:45', '2025-09-27 00:38:45'),
(84, 'Dia dos Namorados', 'Celebração do amor', 'data_comemorativa', '2026-06-12', NULL, NULL, 'Nacional', 'Data comemorativa nacional inserida automaticamente', 0, '#28a745', 1, NULL, NULL, NULL, NULL, NULL, '2025-09-27 00:38:45', '2025-09-27 00:38:45'),
(85, 'Festa Junina - São João', 'Tradição cultural brasileira', 'data_comemorativa', '2026-06-24', NULL, NULL, 'Nacional', 'Data comemorativa nacional inserida automaticamente', 0, '#28a745', 1, NULL, NULL, NULL, NULL, NULL, '2025-09-27 00:38:45', '2025-09-27 00:38:45'),
(86, 'Revolução Constitucionalista', 'Feriado estadual em São Paulo', 'data_comemorativa', '2026-07-09', NULL, NULL, 'Nacional', 'Data comemorativa nacional inserida automaticamente', 1, '#28a745', 1, NULL, NULL, NULL, NULL, NULL, '2025-09-27 00:38:45', '2025-09-27 00:38:45'),
(87, 'Dia do Amigo', 'Celebração da amizade', 'data_comemorativa', '2026-07-20', NULL, NULL, 'Nacional', 'Data comemorativa nacional inserida automaticamente', 0, '#28a745', 1, NULL, NULL, NULL, NULL, NULL, '2025-09-27 00:38:45', '2025-09-27 00:38:45'),
(88, 'Dia do Estudante', 'Valorização da educação', 'data_comemorativa', '2026-08-11', NULL, NULL, 'Nacional', 'Data comemorativa nacional inserida automaticamente', 0, '#28a745', 1, NULL, NULL, NULL, NULL, NULL, '2025-09-27 00:38:45', '2025-09-27 00:38:45'),
(89, 'Dia do Folclore', 'Preservação da cultura popular', 'data_comemorativa', '2026-08-22', NULL, NULL, 'Nacional', 'Data comemorativa nacional inserida automaticamente', 0, '#28a745', 1, NULL, NULL, NULL, NULL, NULL, '2025-09-27 00:38:45', '2025-09-27 00:38:45'),
(90, 'Dia Nacional de Combate ao Fumo', 'Prevenção ao tabagismo', 'data_comemorativa', '2026-08-29', NULL, NULL, 'Nacional', 'Data comemorativa nacional inserida automaticamente', 0, '#28a745', 1, NULL, NULL, NULL, NULL, NULL, '2025-09-27 00:38:45', '2025-09-27 00:38:45'),
(91, 'Independência do Brasil', 'Feriado nacional - Grito do Ipiranga', 'data_comemorativa', '2026-09-07', NULL, NULL, 'Nacional', 'Data comemorativa nacional inserida automaticamente', 1, '#28a745', 1, NULL, NULL, NULL, NULL, NULL, '2025-09-27 00:38:45', '2025-09-27 00:38:45'),
(92, 'Dia da Árvore', 'Conscientização ambiental', 'data_comemorativa', '2026-09-21', NULL, NULL, 'Nacional', 'Data comemorativa nacional inserida automaticamente', 1, '#28a745', 1, NULL, NULL, NULL, NULL, NULL, '2025-09-27 00:38:45', '2025-09-27 00:38:45'),
(93, 'Início da Primavera', 'Equinócio de primavera', 'data_comemorativa', '2026-09-22', NULL, NULL, 'Nacional', 'Data comemorativa nacional inserida automaticamente', 0, '#28a745', 1, NULL, NULL, NULL, NULL, NULL, '2025-09-27 00:38:45', '2025-09-27 00:38:45'),
(94, 'Dia Nacional de Combate ao Câncer Infantil', 'Conscientização sobre o câncer infantil', 'data_comemorativa', '2026-09-23', NULL, NULL, 'Nacional', 'Data comemorativa nacional inserida automaticamente', 0, '#28a745', 1, NULL, NULL, NULL, NULL, NULL, '2025-09-27 00:38:45', '2025-09-27 00:38:45'),
(95, 'Dia Mundial dos Animais', 'Proteção animal', 'data_comemorativa', '2026-10-04', NULL, NULL, 'Nacional', 'Data comemorativa nacional inserida automaticamente', 0, '#28a745', 1, NULL, NULL, NULL, NULL, NULL, '2025-09-27 00:38:45', '2025-09-27 00:38:45'),
(96, 'Dia Mundial dos Professores', 'Valorização do magistério', 'data_comemorativa', '2026-10-05', NULL, NULL, 'Nacional', 'Data comemorativa nacional inserida automaticamente', 0, '#28a745', 1, NULL, NULL, NULL, NULL, NULL, '2025-09-27 00:38:45', '2025-09-27 00:38:45'),
(97, 'Nossa Senhora Aparecida', 'Feriado nacional - Padroeira do Brasil', 'data_comemorativa', '2026-10-12', NULL, NULL, 'Nacional', 'Data comemorativa nacional inserida automaticamente', 1, '#28a745', 1, NULL, NULL, NULL, NULL, NULL, '2025-09-27 00:38:45', '2025-09-27 00:38:45'),
(98, 'Dia do Professor', 'Homenagem aos educadores', 'data_comemorativa', '2026-10-15', NULL, NULL, 'Nacional', 'Data comemorativa nacional inserida automaticamente', 1, '#28a745', 1, NULL, NULL, NULL, NULL, NULL, '2025-09-27 00:38:45', '2025-09-27 00:38:45'),
(99, 'Dia Mundial da Alimentação', 'Combate à fome', 'data_comemorativa', '2026-10-16', NULL, NULL, 'Nacional', 'Data comemorativa nacional inserida automaticamente', 0, '#28a745', 1, NULL, NULL, NULL, NULL, NULL, '2025-09-27 00:38:45', '2025-09-27 00:38:45'),
(100, 'Dia da Indústria', 'Desenvolvimento industrial', 'data_comemorativa', '2026-10-17', NULL, NULL, 'Nacional', 'Data comemorativa nacional inserida automaticamente', 0, '#28a745', 1, NULL, NULL, NULL, NULL, NULL, '2025-09-27 00:38:45', '2025-09-27 00:38:45'),
(101, 'Dia das Bruxas (Halloween)', 'Tradição internacional', 'data_comemorativa', '2026-10-31', NULL, NULL, 'Nacional', 'Data comemorativa nacional inserida automaticamente', 0, '#28a745', 1, NULL, NULL, NULL, NULL, NULL, '2025-09-27 00:38:45', '2025-09-27 00:38:45'),
(102, 'Finados', 'Feriado nacional - Dia dos Mortos', 'data_comemorativa', '2026-11-02', NULL, NULL, 'Nacional', 'Data comemorativa nacional inserida automaticamente', 1, '#28a745', 1, NULL, NULL, NULL, NULL, NULL, '2025-09-27 00:38:45', '2025-09-27 00:38:45'),
(103, 'Proclamação da República', 'Feriado nacional - Fim do Império', 'data_comemorativa', '2026-11-15', NULL, NULL, 'Nacional', 'Data comemorativa nacional inserida automaticamente', 1, '#28a745', 1, NULL, NULL, NULL, NULL, NULL, '2025-09-27 00:38:45', '2025-09-27 00:38:45'),
(104, 'Dia da Bandeira', 'Símbolo nacional', 'data_comemorativa', '2026-11-19', NULL, NULL, 'Nacional', 'Data comemorativa nacional inserida automaticamente', 0, '#28a745', 1, NULL, NULL, NULL, NULL, NULL, '2025-09-27 00:38:45', '2025-09-27 00:38:45'),
(105, 'Dia da Consciência Negra', 'Valorização da cultura afro-brasileira', 'data_comemorativa', '2026-11-20', NULL, NULL, 'Nacional', 'Data comemorativa nacional inserida automaticamente', 0, '#28a745', 1, NULL, NULL, NULL, NULL, NULL, '2025-09-27 00:38:45', '2025-09-27 00:38:45'),
(106, 'Dia Mundial de Combate à AIDS', 'Prevenção e conscientização', 'data_comemorativa', '2026-12-01', NULL, NULL, 'Nacional', 'Data comemorativa nacional inserida automaticamente', 1, '#28a745', 1, NULL, NULL, NULL, NULL, NULL, '2025-09-27 00:38:45', '2025-09-27 00:38:45'),
(107, 'Dia Internacional da Pessoa com Deficiência', 'Inclusão social', 'data_comemorativa', '2026-12-03', NULL, NULL, 'Nacional', 'Data comemorativa nacional inserida automaticamente', 0, '#28a745', 1, NULL, NULL, NULL, NULL, NULL, '2025-09-27 00:38:45', '2025-09-27 00:38:45'),
(108, 'Dia dos Direitos Humanos', 'Declaração Universal dos Direitos Humanos', 'data_comemorativa', '2026-12-10', NULL, NULL, 'Nacional', 'Data comemorativa nacional inserida automaticamente', 0, '#28a745', 1, NULL, NULL, NULL, NULL, NULL, '2025-09-27 00:38:45', '2025-09-27 00:38:45'),
(109, 'Natal', 'Feriado nacional - Nascimento de Jesus Cristo', 'data_comemorativa', '2026-12-25', NULL, NULL, 'Nacional', 'Data comemorativa nacional inserida automaticamente', 1, '#28a745', 1, NULL, NULL, NULL, NULL, NULL, '2025-09-27 00:38:45', '2025-09-27 00:38:45'),
(110, 'Réveillon', 'Passagem de ano', 'data_comemorativa', '2026-12-31', NULL, NULL, 'Nacional', 'Data comemorativa nacional inserida automaticamente', 0, '#28a745', 1, NULL, NULL, NULL, NULL, NULL, '2025-09-27 00:38:45', '2025-09-27 00:38:45'),
(111, 'Aniversário do Município', 'Fundação da cidade - Ajustar data conforme município', 'data_comemorativa', '2026-01-01', NULL, NULL, 'Municipal', 'Data comemorativa municipal - Ajustar conforme necessário', 1, '#007bff', 1, NULL, NULL, NULL, NULL, NULL, '2025-09-27 00:38:46', '2025-09-27 00:38:46'),
(112, 'Dia do Servidor Municipal', 'Homenagem aos servidores públicos municipais', 'data_comemorativa', '2026-03-15', NULL, NULL, 'Municipal', 'Data comemorativa municipal - Ajustar conforme necessário', 1, '#007bff', 1, NULL, NULL, NULL, NULL, NULL, '2025-09-27 00:38:46', '2025-09-27 00:38:46'),
(113, 'Dia do Município', 'Celebração da emancipação política', 'data_comemorativa', '2026-04-23', NULL, NULL, 'Municipal', 'Data comemorativa municipal - Ajustar conforme necessário', 1, '#007bff', 1, NULL, NULL, NULL, NULL, NULL, '2025-09-27 00:38:46', '2025-09-27 00:38:46'),
(114, 'Festa do Padroeiro', 'Celebração religiosa local - Ajustar conforme padroeiro', 'data_comemorativa', '2026-06-29', NULL, NULL, 'Municipal', 'Data comemorativa municipal - Ajustar conforme necessário', 1, '#007bff', 1, NULL, NULL, NULL, NULL, NULL, '2025-09-27 00:38:46', '2025-09-27 00:38:46'),
(115, 'Semana da Pátria Municipal', 'Atividades cívicas locais', 'data_comemorativa', '2026-08-15', NULL, NULL, 'Municipal', 'Data comemorativa municipal - Ajustar conforme necessário', 1, '#007bff', 1, NULL, NULL, NULL, NULL, NULL, '2025-09-27 00:38:46', '2025-09-27 00:38:46'),
(116, 'Semana da Criança', 'Atividades para o público infantil', 'data_comemorativa', '2026-10-01', NULL, NULL, 'Municipal', 'Data comemorativa municipal - Ajustar conforme necessário', 1, '#007bff', 1, NULL, NULL, NULL, NULL, NULL, '2025-09-27 00:38:46', '2025-09-27 00:38:46'),
(117, 'Dia da Música Municipal', 'Valorização da cultura musical local', 'data_comemorativa', '2026-11-22', NULL, NULL, 'Municipal', 'Data comemorativa municipal - Ajustar conforme necessário', 1, '#007bff', 1, NULL, NULL, NULL, NULL, NULL, '2025-09-27 00:38:46', '2025-09-27 00:38:46');

-- --------------------------------------------------------

--
-- Estrutura para tabela `failed_jobs`
--

CREATE TABLE `failed_jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `uuid` varchar(255) NOT NULL,
  `connection` text NOT NULL,
  `queue` text NOT NULL,
  `payload` longtext NOT NULL,
  `exception` longtext NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `folha_pagamento`
--

CREATE TABLE `folha_pagamento` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `nome_servidor` varchar(255) NOT NULL,
  `cargo` varchar(255) NOT NULL,
  `lotacao` varchar(255) NOT NULL,
  `vinculo` varchar(255) NOT NULL,
  `regime_juridico` varchar(255) DEFAULT NULL,
  `remuneracao_basica` decimal(10,2) NOT NULL,
  `vantagens_pessoais` decimal(10,2) NOT NULL DEFAULT 0.00,
  `funcao_cargo` decimal(10,2) NOT NULL DEFAULT 0.00,
  `gratificacoes` decimal(10,2) NOT NULL DEFAULT 0.00,
  `adicionais` decimal(10,2) NOT NULL DEFAULT 0.00,
  `indenizacoes` decimal(10,2) NOT NULL DEFAULT 0.00,
  `descontos_obrigatorios` decimal(10,2) NOT NULL DEFAULT 0.00,
  `outros_descontos` decimal(10,2) NOT NULL DEFAULT 0.00,
  `remuneracao_liquida` decimal(10,2) NOT NULL,
  `diarias` decimal(10,2) NOT NULL DEFAULT 0.00,
  `auxilios` decimal(10,2) NOT NULL DEFAULT 0.00,
  `vantagens_indenizatorias` decimal(10,2) NOT NULL DEFAULT 0.00,
  `mes_referencia` int(11) NOT NULL,
  `ano_referencia` int(11) NOT NULL,
  `data_admissao` date DEFAULT NULL,
  `situacao` varchar(255) NOT NULL DEFAULT 'ativo',
  `observacoes` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `hero_configurations`
--

CREATE TABLE `hero_configurations` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `titulo` varchar(255) NOT NULL DEFAULT 'Câmara Municipal',
  `descricao` text NOT NULL DEFAULT 'Transparência, participação e representação democrática para nossa cidade.',
  `botao_primario_texto` varchar(255) NOT NULL DEFAULT 'Transparência',
  `botao_primario_link` varchar(255) NOT NULL DEFAULT '/transparencia',
  `botao_primario_nova_aba` tinyint(1) NOT NULL DEFAULT 0,
  `botao_secundario_texto` varchar(255) NOT NULL DEFAULT 'Vereadores',
  `botao_secundario_link` varchar(255) NOT NULL DEFAULT '/vereadores',
  `botao_secundario_nova_aba` tinyint(1) NOT NULL DEFAULT 0,
  `mostrar_slider` tinyint(1) NOT NULL DEFAULT 1,
  `ativo` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `imagem_topo_id` bigint(20) UNSIGNED DEFAULT NULL,
  `imagem_topo_altura_px` int(10) UNSIGNED DEFAULT NULL,
  `centralizar_imagem_topo` tinyint(1) NOT NULL DEFAULT 1,
  `imagem_descricao_id` bigint(20) UNSIGNED DEFAULT NULL,
  `imagem_descricao_altura_px` int(10) UNSIGNED DEFAULT NULL,
  `imagem_descricao_largura_px` int(10) UNSIGNED DEFAULT NULL,
  `centralizar_imagem_descricao` tinyint(1) NOT NULL DEFAULT 0,
  `intervalo` int(11) NOT NULL DEFAULT 5000,
  `transicao` varchar(255) NOT NULL DEFAULT 'slide',
  `autoplay` tinyint(1) NOT NULL DEFAULT 1,
  `pausar_hover` tinyint(1) NOT NULL DEFAULT 1,
  `mostrar_indicadores` tinyint(1) NOT NULL DEFAULT 1,
  `mostrar_controles` tinyint(1) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `hero_configurations`
--

INSERT INTO `hero_configurations` (`id`, `titulo`, `descricao`, `botao_primario_texto`, `botao_primario_link`, `botao_primario_nova_aba`, `botao_secundario_texto`, `botao_secundario_link`, `botao_secundario_nova_aba`, `mostrar_slider`, `ativo`, `created_at`, `updated_at`, `imagem_topo_id`, `imagem_topo_altura_px`, `centralizar_imagem_topo`, `imagem_descricao_id`, `imagem_descricao_altura_px`, `imagem_descricao_largura_px`, `centralizar_imagem_descricao`, `intervalo`, `transicao`, `autoplay`, `pausar_hover`, `mostrar_indicadores`, `mostrar_controles`) VALUES
(1, '', 'Transparência, participação e representação democrática para nossa cidade. Transparência, participação e representação democrática para nossa cidade. Transparência, participação e representação democrática para nossa cidade. Transparência, participação e representação democrática para nossa cidade, participação e representação democrática.', 'Transparência', '/transparencia', 0, 'Vereadores', '/vereadores', 0, 1, 1, '2025-10-12 15:19:27', '2025-10-14 18:55:20', 77, 130, 0, NULL, 70, NULL, 0, 5000, 'slide', 1, 1, 1, 1);

-- --------------------------------------------------------

--
-- Estrutura para tabela `jobs`
--

CREATE TABLE `jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `queue` varchar(255) NOT NULL,
  `payload` longtext NOT NULL,
  `attempts` tinyint(3) UNSIGNED NOT NULL,
  `reserved_at` int(10) UNSIGNED DEFAULT NULL,
  `available_at` int(10) UNSIGNED NOT NULL,
  `created_at` int(10) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `job_batches`
--

CREATE TABLE `job_batches` (
  `id` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `total_jobs` int(11) NOT NULL,
  `pending_jobs` int(11) NOT NULL,
  `failed_jobs` int(11) NOT NULL,
  `failed_job_ids` longtext NOT NULL,
  `options` mediumtext DEFAULT NULL,
  `cancelled_at` int(11) DEFAULT NULL,
  `created_at` int(11) NOT NULL,
  `finished_at` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `leis`
--

CREATE TABLE `leis` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `numero` varchar(255) NOT NULL,
  `exercicio` year(4) NOT NULL,
  `data` date NOT NULL,
  `tipo` enum('Lei Ordinária','Lei Complementar','Resolução','Decreto Legislativo','Lei Orgânica','Emenda à Lei Orgânica') NOT NULL,
  `titulo` varchar(255) NOT NULL,
  `descricao` text NOT NULL,
  `autoria` varchar(255) DEFAULT NULL,
  `ementa` text DEFAULT NULL,
  `arquivo_pdf` varchar(255) DEFAULT NULL,
  `ativo` tinyint(1) NOT NULL DEFAULT 1,
  `observacoes` text DEFAULT NULL,
  `slug` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `leis`
--

INSERT INTO `leis` (`id`, `numero`, `exercicio`, `data`, `tipo`, `titulo`, `descricao`, `autoria`, `ementa`, `arquivo_pdf`, `ativo`, `observacoes`, `slug`, `created_at`, `updated_at`) VALUES
(1, '1485', '2025', '2025-09-16', 'Lei Ordinária', 'Lei Municipal nº 1.485 de 16 de setembro de 2025', 'Esta lei estabelece diretrizes importantes para o desenvolvimento municipal, abordando aspectos fundamentais da administração pública local e promovendo melhorias na qualidade dos serviços prestados à população.', 'Câmara Municipal', 'Dispõe sobre normas gerais para o município e dá outras providências.', NULL, 1, 'Lei de grande relevância para o município.', 'lei-municipal-1485-2025', '2025-09-26 07:33:43', '2025-09-26 07:33:43'),
(2, '1486', '2025', '2025-09-20', 'Lei Ordinária', 'Dispõe sobre a criação do Programa Municipal de Meio Ambiente', 'Esta lei cria o Programa Municipal de Meio Ambiente com o objetivo de promover a sustentabilidade, a educação ambiental e a preservação dos recursos naturais do município. O programa incluirá ações de reflorestamento, coleta seletiva e conscientização da população sobre a importância da preservação ambiental.', 'Vereador João Silva', 'Institui o Programa Municipal de Meio Ambiente e estabelece diretrizes para a preservação ambiental no município.', NULL, 1, 'Aprovada por unanimidade.', 'programa-municipal-meio-ambiente-1486-2025', '2025-09-26 07:33:43', '2025-09-26 07:33:43'),
(3, '1487', '2025', '2025-09-25', 'Lei Ordinária', 'Altera a Lei Municipal de Trânsito e Transporte', '<p class=\"artigo\"><strong>Art. 1&ordm; </strong>Esta lei promove altera&ccedil;&otilde;es na legisla&ccedil;&atilde;o municipal de tr&acirc;nsito, estabelecendo novas regras para o transporte p&uacute;blico, criando ciclovias e melhorando a <span style=\"color: rgb(255, 0, 0);\"><strong>sinaliza&ccedil;&atilde;o urbana</strong></span>.</p>\r\n<p class=\"paragrafo\"><strong>&sect; 1&ordm; </strong>As mudan&ccedil;as visam reduzir o <span style=\"background-color: rgb(0, 255, 0);\">tr&acirc;nsito e promover meios</span> de transporte mais sustent&aacute;veis.</p>', 'Vereadora Maria Santos', 'Altera dispositivos da Lei Municipal de Trânsito e Transporte para melhorar a mobilidade urbana.', NULL, 1, 'Entrada em vigor em 60 dias.', 'alteracao-lei-transito-1487-2025', '2025-09-26 07:33:43', '2025-09-26 07:37:05'),
(4, '45', '2025', '2025-08-10', 'Lei Complementar', 'Código Tributário Municipal', 'Esta lei complementar estabelece o sistema tributário municipal, definindo os tributos de competência do município, suas bases de cálculo, alíquotas e procedimentos de arrecadação. Inclui disposições sobre IPTU, ISS, taxas municipais e contribuições de melhoria.', 'Poder Executivo', 'Institui o Código Tributário Municipal e estabelece normas gerais de direito tributário aplicáveis ao município.', NULL, 1, 'Substitui a legislação tributária anterior.', 'codigo-tributario-municipal-45-2025', '2025-09-26 07:33:43', '2025-09-26 07:33:43'),
(5, '46', '2025', '2025-08-15', 'Lei Complementar', 'Plano Diretor Municipal', 'O Plano Diretor Municipal é o instrumento básico da política de desenvolvimento e expansão urbana. Esta lei estabelece as diretrizes para o crescimento ordenado da cidade, definindo zonas de uso, parâmetros urbanísticos e instrumentos de política urbana.', 'Comissão Especial', 'Aprova o Plano Diretor Municipal e estabelece diretrizes para o desenvolvimento urbano.', NULL, 1, 'Elaborado com participação popular.', 'plano-diretor-municipal-46-2025', '2025-09-26 07:33:43', '2025-09-26 07:33:43'),
(6, '12', '2025', '2025-09-05', 'Resolução', 'Regimento Interno da Câmara Municipal', 'Esta resolução estabelece as normas de funcionamento da Câmara Municipal, definindo os procedimentos para as sessões, tramitação de projetos, funcionamento das comissões e demais atividades legislativas.', 'Mesa Diretora', 'Aprova o novo Regimento Interno da Câmara Municipal.', NULL, 1, 'Atualização do regimento anterior.', 'regimento-interno-camara-12-2025', '2025-09-26 07:33:43', '2025-09-26 07:33:43'),
(7, '13', '2025', '2025-09-12', 'Resolução', 'Criação da Comissão de Ética e Decoro Parlamentar', 'Esta resolução institui a Comissão de Ética e Decoro Parlamentar, órgão responsável por zelar pela observância dos princípios éticos e das normas de decoro parlamentar pelos membros da Câmara Municipal.', 'Vereador Carlos Oliveira', 'Cria a Comissão de Ética e Decoro Parlamentar e estabelece suas competências.', NULL, 1, 'Comissão permanente.', 'comissao-etica-decoro-13-2025', '2025-09-26 07:33:43', '2025-09-26 07:33:43'),
(8, '8', '2025', '2025-08-30', 'Decreto Legislativo', 'Concessão de Título de Cidadão Honorário', 'Este decreto legislativo reconhece os méritos e a contribuição do Sr. José da Silva para o desenvolvimento do município, concedendo-lhe o título de Cidadão Honorário em reconhecimento aos seus serviços prestados à comunidade.', 'Vereador Pedro Costa', 'Concede o título de Cidadão Honorário ao Sr. José da Silva pelos relevantes serviços prestados ao município.', NULL, 1, 'Cerimônia de entrega agendada.', 'titulo-cidadao-honorario-jose-silva-8-2025', '2025-09-26 07:33:43', '2025-09-26 07:33:43'),
(9, '9', '2025', '2025-09-02', 'Decreto Legislativo', 'Aprovação de Convênio com o Estado', 'Este decreto legislativo aprova o convênio firmado com o governo estadual para a execução de obras de pavimentação, drenagem e saneamento básico em diversos bairros do município, com investimento total de R$ 2.500.000,00.', 'Comissão de Finanças', 'Aprova o convênio celebrado entre o município e o governo estadual para execução de obras de infraestrutura.', NULL, 1, 'Contrapartida municipal de 20%.', 'aprovacao-convenio-estado-obras-9-2025', '2025-09-26 07:33:43', '2025-09-26 07:33:43'),
(10, '1', '2024', '2024-01-15', 'Lei Orgânica', 'Lei Orgânica do Município', 'A Lei Orgânica é a lei fundamental do município, estabelecendo sua organização política, administrativa e territorial. Define os poderes municipais, os direitos e deveres dos cidadãos, as competências do município e os princípios da administração pública local.', 'Câmara Municipal Constituinte', 'Lei Orgânica do Município, estabelecendo sua organização política e administrativa.', NULL, 1, 'Lei fundamental do município.', 'lei-organica-municipio-1-2024', '2025-09-26 07:33:43', '2025-09-26 07:33:43'),
(11, '3', '2025', '2025-07-22', 'Emenda à Lei Orgânica', 'Emenda à Lei Orgânica nº 03/2025', 'Esta emenda à Lei Orgânica Municipal modifica o artigo 45, incluindo novos dispositivos sobre transparência pública, acesso à informação e participação popular na gestão municipal, fortalecendo os mecanismos de controle social.', 'Vereadora Ana Paula', 'Altera o artigo 45 da Lei Orgânica Municipal para incluir disposições sobre transparência pública.', NULL, 1, 'Aprovada em dois turnos.', 'emenda-lei-organica-transparencia-3-2025', '2025-09-26 07:33:43', '2025-09-26 07:33:43'),
(12, '1450', '2024', '2024-12-10', 'Lei Ordinária', 'Lei Orçamentária Anual 2025', 'A Lei Orçamentária Anual estabelece as previsões de receitas e as autorizações de despesas para o exercício de 2025, contemplando os programas e ações do governo municipal para o próximo ano.', 'Poder Executivo', 'Estima a receita e fixa a despesa do município para o exercício financeiro de 2025.', NULL, 1, 'Orçamento aprovado no prazo legal.', 'lei-orcamentaria-anual-2025-1450-2024', '2025-09-26 07:33:43', '2025-09-26 07:33:43'),
(13, '1420', '2024', '2024-06-15', 'Lei Ordinária', 'Estatuto do Servidor Público Municipal', 'Este estatuto estabelece o regime jurídico dos servidores públicos municipais, definindo direitos, deveres, proibições, regime disciplinar e demais aspectos da relação funcional entre o servidor e a administração municipal.', 'Comissão de Administração', 'Dispõe sobre o regime jurídico dos servidores públicos municipais.', NULL, 1, 'Substitui legislação anterior.', 'estatuto-servidor-publico-municipal-1420-2024', '2025-09-26 07:33:43', '2025-09-26 07:33:43'),
(14, '1380', '2023', '2023-11-20', 'Lei Ordinária', 'Criação do Conselho Municipal de Educação', 'Esta lei institui o Conselho Municipal de Educação como órgão normativo, consultivo e de controle social do sistema municipal de ensino, definindo sua composição, competências e funcionamento.', 'Vereadora Lucia Fernandes', 'Cria o Conselho Municipal de Educação e estabelece suas competências.', NULL, 1, 'Órgão de controle social da educação.', 'conselho-municipal-educacao-1380-2023', '2025-09-26 07:33:43', '2025-09-26 07:33:43');

-- --------------------------------------------------------

--
-- Estrutura para tabela `licitacao_documentos`
--

CREATE TABLE `licitacao_documentos` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `licitacao_id` bigint(20) UNSIGNED NOT NULL,
  `nome` varchar(255) NOT NULL,
  `descricao` varchar(255) DEFAULT NULL,
  `arquivo` varchar(255) NOT NULL,
  `arquivo_original` varchar(255) NOT NULL,
  `tipo_mime` varchar(255) NOT NULL,
  `tamanho` int(11) NOT NULL,
  `tipo_documento` enum('edital','anexo_edital','ata_abertura','ata_julgamento','resultado','contrato','termo_referencia','projeto_basico','outros') NOT NULL DEFAULT 'outros',
  `publico` tinyint(1) NOT NULL DEFAULT 1,
  `ordem` int(11) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `licitacoes`
--

CREATE TABLE `licitacoes` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `numero_processo` varchar(255) NOT NULL,
  `numero_edital` varchar(255) DEFAULT NULL,
  `modalidade` varchar(255) NOT NULL,
  `tipo` varchar(255) NOT NULL,
  `objeto` varchar(255) NOT NULL,
  `descricao_detalhada` text DEFAULT NULL,
  `valor_estimado` decimal(15,2) DEFAULT NULL,
  `valor_homologado` decimal(15,2) DEFAULT NULL,
  `data_abertura` date NOT NULL,
  `data_publicacao` date DEFAULT NULL,
  `data_hora_abertura` datetime DEFAULT NULL,
  `data_homologacao` date DEFAULT NULL,
  `local_abertura` varchar(255) DEFAULT NULL,
  `responsavel` varchar(255) DEFAULT NULL,
  `vencedor` varchar(255) DEFAULT NULL,
  `cnpj_vencedor` varchar(255) DEFAULT NULL,
  `valor_vencedor` decimal(15,2) DEFAULT NULL,
  `arquivo_edital` varchar(255) DEFAULT NULL,
  `arquivo_resultado` varchar(255) DEFAULT NULL,
  `ano_referencia` int(11) NOT NULL,
  `observacoes` text DEFAULT NULL,
  `status` enum('publicado','em_andamento','homologado','deserto','fracassado','cancelado') NOT NULL DEFAULT 'publicado',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `manifestacao_anexos`
--

CREATE TABLE `manifestacao_anexos` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `manifestacao_id` bigint(20) UNSIGNED NOT NULL,
  `nome_original` varchar(255) NOT NULL,
  `nome_arquivo` varchar(255) NOT NULL,
  `caminho_arquivo` varchar(255) NOT NULL,
  `tipo_mime` varchar(255) NOT NULL,
  `extensao` varchar(10) NOT NULL,
  `tamanho_bytes` bigint(20) NOT NULL,
  `tipo_anexo` enum('documento','imagem','comprovante','evidencia','outros') NOT NULL DEFAULT 'documento',
  `publico` tinyint(1) NOT NULL DEFAULT 0,
  `confidencial` tinyint(1) NOT NULL DEFAULT 0,
  `hash_arquivo` varchar(64) NOT NULL,
  `descricao` text DEFAULT NULL,
  `metadados` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`metadados`)),
  `ip_upload` varchar(45) DEFAULT NULL,
  `uploaded_by` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `manifestacao_anexos`
--

INSERT INTO `manifestacao_anexos` (`id`, `manifestacao_id`, `nome_original`, `nome_arquivo`, `caminho_arquivo`, `tipo_mime`, `extensao`, `tamanho_bytes`, `tipo_anexo`, `publico`, `confidencial`, `hash_arquivo`, `descricao`, `metadados`, `ip_upload`, `uploaded_by`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 37, 'Carlos_Gaspar_CV_Executivo_SEM_ATS.pdf', '1759963681_oRN70ntR8T.pdf', 'ouvidoria/anexos/1759963681_oRN70ntR8T.pdf', 'application/pdf', 'pdf', 476962, 'documento', 0, 0, 'ea5f5a64f565ff354edf0bffb3200c1f7ee9d7b1b24477c981c74cde967c0f42', NULL, NULL, '127.0.0.1', NULL, '2025-10-08 18:48:02', '2025-10-08 18:48:02', NULL);

-- --------------------------------------------------------

--
-- Estrutura para tabela `media`
--

CREATE TABLE `media` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `file_name` varchar(255) NOT NULL,
  `original_name` varchar(255) NOT NULL,
  `mime_type` varchar(255) NOT NULL,
  `size` bigint(20) NOT NULL,
  `path` varchar(255) NOT NULL,
  `alt_text` varchar(255) DEFAULT NULL,
  `title` varchar(255) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `category_id` bigint(20) UNSIGNED DEFAULT NULL,
  `uploaded_by` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `uuid` char(36) DEFAULT NULL,
  `name` varchar(255) DEFAULT NULL,
  `disk` varchar(255) NOT NULL DEFAULT 'public',
  `conversions_disk` varchar(255) DEFAULT NULL,
  `manipulations` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL DEFAULT '{}' CHECK (json_valid(`manipulations`)),
  `custom_properties` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL DEFAULT '{}' CHECK (json_valid(`custom_properties`)),
  `generated_conversions` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL DEFAULT '{}' CHECK (json_valid(`generated_conversions`)),
  `order_column` int(10) UNSIGNED DEFAULT NULL,
  `model_type` varchar(255) DEFAULT NULL,
  `model_id` bigint(20) UNSIGNED DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `media`
--

INSERT INTO `media` (`id`, `file_name`, `original_name`, `mime_type`, `size`, `path`, `alt_text`, `title`, `description`, `category_id`, `uploaded_by`, `created_at`, `updated_at`, `uuid`, `name`, `disk`, `conversions_disk`, `manipulations`, `custom_properties`, `generated_conversions`, `order_column`, `model_type`, `model_id`) VALUES
(65, '1_r2Z8dg0A.png', '1.png', 'image/png', 1227726, 'media/foto/1_r2Z8dg0A.png', NULL, 'Antônio Carlos', NULL, 4, 11, '2025-10-13 11:35:39', '2025-10-14 15:20:10', '3b1486c9-88ce-4769-98d1-5b634a22de1d', '1', 'public', 'public', '[]', '{\"alt_text\":null,\"title\":\"1.png\",\"description\":null}', '[]', NULL, NULL, NULL),
(66, '2_aQ2VDnht.png', '2.png', 'image/png', 1052898, 'media/foto/2_aQ2VDnht.png', NULL, 'Fernanda', NULL, 4, 11, '2025-10-13 11:35:39', '2025-10-14 15:54:52', '5ab6765a-a8a5-4266-af64-5d55de4e352a', '2', 'public', 'public', '[]', '{\"alt_text\":null,\"title\":\"2.png\",\"description\":null}', '[]', NULL, NULL, NULL),
(67, '3_00BUcFsX.png', '3.png', 'image/png', 1223532, 'media/foto/3_00BUcFsX.png', NULL, 'Carlos Pereira', NULL, 4, 11, '2025-10-13 11:35:39', '2025-10-14 15:52:10', 'be6c938c-28f3-4230-acba-b951b99413c5', '3', 'public', 'public', '[]', '{\"alt_text\":null,\"title\":\"3.png\",\"description\":null}', '[]', NULL, NULL, NULL),
(68, '4_Cs8EAi6A.png', '4.png', 'image/png', 1278667, 'media/foto/4_Cs8EAi6A.png', NULL, 'Marcos Vinícius', NULL, 4, 11, '2025-10-13 11:35:39', '2025-10-14 15:53:00', '573d74b6-3aa7-4e4f-9c00-04cf27aad1e9', '4', 'public', 'public', '[]', '{\"alt_text\":null,\"title\":\"4.png\",\"description\":null}', '[]', NULL, NULL, NULL),
(69, '5_NOtKjvrH.png', '5.png', 'image/png', 1092933, 'media/foto/5_NOtKjvrH.png', NULL, 'Ana Paula', NULL, 4, 11, '2025-10-13 11:35:39', '2025-10-14 15:53:50', '94a4b8ac-d8e1-44ac-9915-8728b2c2a504', '5', 'public', 'public', '[]', '{\"alt_text\":null,\"title\":\"5.png\",\"description\":null}', '[]', NULL, NULL, NULL),
(70, '6_DaYY8u9B.png', '6.png', 'image/png', 1178862, 'media/foto/6_DaYY8u9B.png', NULL, 'Patrícia', NULL, 4, 11, '2025-10-13 11:35:39', '2025-10-14 15:55:11', 'c20df4f1-6b21-4e96-bd2f-c5ba94d4c914', '6', 'public', 'public', '[]', '{\"alt_text\":null,\"title\":\"6.png\",\"description\":null}', '[]', NULL, NULL, NULL),
(71, '7_jv15wM9h.png', '7.png', 'image/png', 1159716, 'media/foto/7_jv15wM9h.png', NULL, 'Roberto Mendes', NULL, 4, 11, '2025-10-13 11:35:39', '2025-10-14 15:53:24', '4ac0de1b-51b2-4504-a87a-e06fad965716', '7', 'public', 'public', '[]', '{\"alt_text\":null,\"title\":\"7.png\",\"description\":null}', '[]', NULL, NULL, NULL),
(72, '8_qaUZDgmu.png', '8.png', 'image/png', 1148723, 'media/foto/8_qaUZDgmu.png', NULL, 'Maria José', NULL, 4, 11, '2025-10-13 11:35:39', '2025-10-14 15:54:38', 'f75ac5b5-aa95-47a3-afc8-33658f32e699', '8', 'public', 'public', '[]', '{\"alt_text\":null,\"title\":\"8.png\",\"description\":null}', '[]', NULL, NULL, NULL),
(74, '021_55IYAE6J.png', '021.png', 'image/png', 1238966, 'media/brasao/021_55IYAE6J.png', NULL, 'João Batista', NULL, 4, 11, '2025-10-13 16:11:50', '2025-10-14 15:52:31', '6e8e9474-b543-4fe9-8969-4f0996df43ac', '021', 'public', 'public', '[]', '{\"alt_text\":null,\"title\":\"021.png\",\"description\":null}', '[]', NULL, NULL, NULL),
(75, '021_46m3pt4y.png', '021.png', 'image/png', 1238966, 'media/foto/021_46m3pt4y.png', NULL, '021.png', NULL, 4, 11, '2025-10-13 18:29:57', '2025-10-13 18:29:57', 'e90ceefa-aebf-45a1-bd81-4f7186b61f6c', '021', 'public', 'public', '[]', '{\"alt_text\":null,\"title\":\"021.png\",\"description\":null}', '[]', NULL, NULL, NULL),
(76, 'brasao_5BqSNCPk.png', 'brasao.png', 'image/png', 1817606, 'media//brasao_5BqSNCPk.png', NULL, 'brasao.png', NULL, 1, 11, '2025-10-14 17:18:33', '2025-10-14 17:18:33', '7241be06-966e-4777-b1f6-85aafb3cdab5', 'brasao', 'public', 'public', '[]', '{\"alt_text\":null,\"title\":\"brasao.png\",\"description\":null}', '[]', NULL, NULL, NULL),
(77, 'camara-exemplolandia_VmIr7sOu.svg', 'camara-exemplolandia.svg', 'image/svg+xml', 50854, 'media//camara-exemplolandia_VmIr7sOu.svg', NULL, 'camara-exemplolandia.svg', NULL, 1, 11, '2025-10-14 17:18:33', '2025-10-14 17:18:33', 'a6c1c02b-3dc1-4e88-bb4f-3f58957547b3', 'camara-exemplolandia', 'public', 'public', '[]', '{\"alt_text\":null,\"title\":\"camara-exemplolandia.svg\",\"description\":null}', '[]', NULL, NULL, NULL);

-- --------------------------------------------------------

--
-- Estrutura para tabela `media_categories`
--

CREATE TABLE `media_categories` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `slug` varchar(255) NOT NULL COMMENT 'Identificador único para a categoria',
  `name` varchar(255) NOT NULL COMMENT 'Nome da categoria',
  `description` text DEFAULT NULL COMMENT 'Descrição da categoria',
  `icon` varchar(255) DEFAULT NULL COMMENT 'Ícone da categoria (FontAwesome)',
  `active` tinyint(1) NOT NULL DEFAULT 1 COMMENT 'Status da categoria',
  `order` int(11) NOT NULL DEFAULT 0 COMMENT 'Ordem de exibição',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `media_categories`
--

INSERT INTO `media_categories` (`id`, `slug`, `name`, `description`, `icon`, `active`, `order`, `created_at`, `updated_at`) VALUES
(1, 'brasao', 'Brasões', 'Brasões e símbolos oficiais', 'fa-shield-alt', 1, 1, '2025-10-13 17:41:04', '2025-10-13 17:41:04'),
(2, 'logo', 'Logos', 'Logotipos e marcas', 'fa-trademark', 1, 2, '2025-10-13 17:41:04', '2025-10-13 17:41:04'),
(3, 'icone', 'Ícones', 'Ícones e símbolos', 'fa-icons', 1, 3, '2025-10-13 17:41:05', '2025-10-13 17:41:05'),
(4, 'foto', 'Fotos', 'Fotografias e imagens', 'fa-image', 1, 4, '2025-10-13 17:41:05', '2025-10-13 17:41:05'),
(5, 'documento', 'Documentos', 'Arquivos de documentos', 'fa-file-alt', 1, 5, '2025-10-13 17:41:05', '2025-10-13 17:41:05'),
(6, 'banner', 'Banners', 'Banners e imagens de destaque', 'fa-images', 1, 6, '2025-10-13 17:41:05', '2025-10-13 17:41:05'),
(7, 'galeria', 'Galeria', 'Imagens para galerias', 'fa-photo-video', 1, 7, '2025-10-13 17:41:05', '2025-10-13 17:41:05'),
(8, 'noticias', 'Notícias', 'Imagens para notícias', 'fa-newspaper', 1, 8, '2025-10-13 17:41:05', '2025-10-13 17:41:05'),
(9, 'outros', 'Outros', 'Outros tipos de mídia', 'fa-folder', 1, 9, '2025-10-13 17:41:05', '2025-10-13 17:41:05');

-- --------------------------------------------------------

--
-- Estrutura para tabela `menus`
--

CREATE TABLE `menus` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `titulo` varchar(255) NOT NULL,
  `slug` varchar(255) NOT NULL,
  `url` varchar(255) DEFAULT NULL,
  `rota` varchar(255) DEFAULT NULL,
  `icone` varchar(255) DEFAULT NULL,
  `posicao` enum('header','footer','ambos') NOT NULL DEFAULT 'header',
  `tipo` enum('link','dropdown','divider') NOT NULL DEFAULT 'link',
  `parent_id` bigint(20) UNSIGNED DEFAULT NULL,
  `ordem` int(11) NOT NULL DEFAULT 0,
  `ativo` tinyint(1) NOT NULL DEFAULT 1,
  `nova_aba` tinyint(1) NOT NULL DEFAULT 0,
  `permissao` varchar(255) DEFAULT NULL,
  `descricao` text DEFAULT NULL,
  `configuracoes` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`configuracoes`)),
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `menus`
--

INSERT INTO `menus` (`id`, `titulo`, `slug`, `url`, `rota`, `icone`, `posicao`, `tipo`, `parent_id`, `ordem`, `ativo`, `nova_aba`, `permissao`, `descricao`, `configuracoes`, `created_at`, `updated_at`) VALUES
(1, 'Início', 'inicio', '/', NULL, 'fas fa-home', 'header', 'link', NULL, 1, 1, 0, NULL, NULL, NULL, '2025-09-26 07:51:57', '2025-09-26 07:51:57'),
(2, 'Sobre', 'sobre', NULL, NULL, 'fas fa-info-circle', 'header', 'dropdown', NULL, 2, 1, 0, NULL, NULL, NULL, '2025-09-26 07:51:57', '2025-09-26 07:51:57'),
(3, 'História', 'historia', '/sobre/historia', NULL, 'fas fa-book', 'header', 'link', 2, 1, 1, 0, NULL, NULL, NULL, '2025-09-26 07:51:57', '2025-09-26 07:51:57'),
(4, 'Estrutura', 'estrutura', '/sobre/estrutura', NULL, 'fas fa-building', 'header', 'link', 2, 2, 1, 0, NULL, NULL, NULL, '2025-09-26 07:51:57', '2025-09-26 07:51:57'),
(5, 'Regimento Interno', 'regimento-interno', '/sobre/regimento', NULL, 'fas fa-gavel', 'header', 'link', 2, 3, 1, 0, NULL, NULL, NULL, '2025-09-26 07:51:57', '2025-09-26 07:51:57'),
(6, 'Missão, Visão e Valores', 'missao-visao-valores', '/sobre/missao', NULL, 'fas fa-bullseye', 'header', 'link', 2, 4, 1, 0, NULL, NULL, NULL, '2025-09-26 07:51:57', '2025-09-26 07:51:57'),
(7, 'Legislativo', 'legislativo', NULL, NULL, 'fas fa-university', 'header', 'dropdown', NULL, 3, 1, 0, NULL, NULL, NULL, '2025-09-26 07:51:57', '2025-09-26 07:51:57'),
(8, 'Vereadores', 'vereadores', NULL, 'vereadores.index', 'fas fa-users', 'header', 'link', 7, 1, 1, 0, NULL, NULL, NULL, '2025-09-26 07:51:57', '2025-09-26 07:51:57'),
(9, 'Projetos de Lei', 'projetos-lei', '/projetos-lei', NULL, 'fas fa-file-alt', 'header', 'link', 7, 2, 1, 0, NULL, NULL, NULL, '2025-09-26 07:51:57', '2025-09-28 00:33:27'),
(10, 'Sessões', 'sessoes', NULL, 'sessoes.index', 'fas fa-calendar-alt', 'header', 'link', 7, 3, 1, 0, NULL, NULL, NULL, '2025-09-26 07:51:57', '2025-09-26 07:51:57'),
(11, 'Transparência', 'transparencia', NULL, NULL, 'fas fa-eye', 'header', 'dropdown', NULL, 4, 1, 0, NULL, NULL, NULL, '2025-09-26 07:51:57', '2025-09-26 07:51:57'),
(12, 'Portal da Transparência', 'portal-transparencia', 'https://sigesp.tce.mt.gov.br/aplictransparencia/tce/#/inicio', NULL, 'fas fa-globe', 'header', 'link', 11, 1, 1, 1, NULL, NULL, NULL, '2025-09-26 07:51:57', '2025-09-28 00:47:37'),
(13, 'Receitas e Despesas', 'receitas-despesas', '/transparencia/financeiro', NULL, 'fas fa-dollar-sign', 'header', 'link', 11, 2, 1, 0, NULL, NULL, NULL, '2025-09-26 07:51:57', '2025-09-26 07:51:57'),
(14, 'Licitações', 'licitacoes', '/transparencia/licitacoes', NULL, 'fas fa-file-contract', 'header', 'link', 11, 3, 1, 0, NULL, NULL, NULL, '2025-09-26 07:51:57', '2025-09-26 07:51:57'),
(15, 'Contratos', 'contratos', '/transparencia/contratos', NULL, 'fas fa-handshake', 'header', 'link', 11, 4, 1, 0, NULL, NULL, NULL, '2025-09-26 07:51:57', '2025-09-26 07:51:57'),
(16, 'Ouvidoria', 'ouvidoria', NULL, 'ouvidoria.index', 'fas fa-comments', 'header', 'link', 11, 5, 1, 0, NULL, NULL, NULL, '2025-09-26 07:51:57', '2025-09-26 07:51:57'),
(17, 'Contato', 'contato', '/contato', NULL, 'fas fa-envelope', 'header', 'link', NULL, 5, 0, 0, NULL, NULL, NULL, '2025-09-26 07:51:57', '2025-09-26 08:07:32'),
(18, 'Entrar', 'entrar', NULL, 'login', 'fas fa-sign-in-alt', 'header', 'link', NULL, 6, 0, 0, NULL, NULL, '\"{\\\"visibilidade\\\":\\\"guest_only\\\",\\\"classe_css\\\":\\\"nav-link-auth\\\"}\"', '2025-09-26 07:51:57', '2025-09-26 08:16:10'),
(19, 'Cadastrar', 'cadastrar', NULL, 'register', 'fas fa-user-plus', 'header', 'link', NULL, 7, 0, 0, NULL, NULL, '\"{\\\"visibilidade\\\":\\\"guest_only\\\",\\\"classe_css\\\":\\\"nav-link-auth\\\"}\"', '2025-09-26 07:51:57', '2025-09-26 08:16:11'),
(20, 'Vereadores', 'footer-vereadores', NULL, 'vereadores.index', NULL, 'footer', 'link', NULL, 1, 1, 0, NULL, NULL, '\"{\\\"grupo_footer\\\":\\\"Links R\\\\u00e1pidos\\\"}\"', '2025-09-26 07:51:57', '2025-09-26 07:51:57'),
(21, 'Projetos de Lei', 'footer-projetos-lei', '#', NULL, NULL, 'footer', 'link', NULL, 2, 1, 0, NULL, NULL, '\"{\\\"grupo_footer\\\":\\\"Links R\\\\u00e1pidos\\\"}\"', '2025-09-26 07:51:57', '2025-09-26 07:51:57'),
(22, 'Sessões', 'footer-sessoes', NULL, 'sessoes.index', NULL, 'footer', 'link', NULL, 3, 1, 0, NULL, NULL, '\"{\\\"grupo_footer\\\":\\\"Links R\\\\u00e1pidos\\\"}\"', '2025-09-26 07:51:57', '2025-09-26 07:51:57'),
(23, 'Atas', 'footer-atas', '#', NULL, NULL, 'footer', 'link', NULL, 4, 1, 0, NULL, NULL, '\"{\\\"grupo_footer\\\":\\\"Links R\\\\u00e1pidos\\\"}\"', '2025-09-26 07:51:57', '2025-09-26 07:51:57'),
(24, 'Portal da Transparência', 'footer-portal-transparencia', 'https://sigesp.tce.mt.gov.br/aplictransparencia/tce/#/inicio', NULL, NULL, 'footer', 'link', NULL, 11, 1, 1, NULL, NULL, '\"{\\\"grupo_footer\\\":\\\"Transpar\\\\u00eancia\\\"}\"', '2025-09-26 07:51:57', '2025-09-28 00:46:57'),
(25, 'e-SIC', 'footer-esic', NULL, 'esic.public', NULL, 'footer', 'link', NULL, 12, 1, 0, NULL, NULL, '\"{\\\"grupo_footer\\\":\\\"Transpar\\\\u00eancia\\\"}\"', '2025-09-26 07:51:57', '2025-09-26 07:51:57'),
(26, 'Lei de Acesso', 'lei-acesso', 'https://www.planalto.gov.br/ccivil_03/_ato2011-2014/2011/lei/l12527.htm', NULL, 'fas fa-balance-scale', 'ambos', 'link', 7, 13, 1, 1, NULL, NULL, '\"{\\\"grupo_footer\\\":\\\"Transpar\\\\u00eancia\\\"}\"', '2025-09-26 07:51:57', '2025-09-28 00:38:07'),
(27, 'Ouvidoria', 'footer-ouvidoria', NULL, 'ouvidoria.index', NULL, 'footer', 'link', NULL, 14, 1, 0, NULL, NULL, '\"{\\\"grupo_footer\\\":\\\"Transpar\\\\u00eancia\\\"}\"', '2025-09-26 07:51:57', '2025-09-26 07:51:57'),
(28, 'Leis', 'leis', '/leis', NULL, 'fas fa-gavel', 'header', 'link', 7, 4, 1, 0, NULL, NULL, NULL, '2025-09-26 08:05:50', '2025-09-26 08:07:25'),
(29, 'História de Exemplolândia', 'histria-de-exemplolandia', '/pagina/histria-de-exemplolandia', NULL, 'fas fa-book', 'header', 'link', 2, 1, 1, 0, NULL, NULL, NULL, '2025-10-05 10:24:08', '2025-10-05 10:28:11'),
(30, 'Sala de Imprensa', 'sala_de_imprensa', NULL, 'noticias.index', 'fas fa-newspaper', 'header', 'dropdown', NULL, 8, 1, 0, NULL, NULL, NULL, '2025-10-12 11:03:01', '2025-10-12 11:03:01'),
(31, 'Notícias', 'noticias', NULL, 'noticias.index', 'fas fa-id-card', 'header', 'link', 30, 1, 1, 0, NULL, NULL, NULL, '2025-10-12 11:05:26', '2025-10-12 11:05:26'),
(32, 'Tv Câmara', 'tv_camara', NULL, 'tv-camara', 'fas fa-broadcast-tower', 'header', 'link', 30, 2, 1, 0, NULL, NULL, NULL, '2025-10-12 11:08:56', '2025-10-12 11:08:56');

-- --------------------------------------------------------

--
-- Estrutura para tabela `migrations`
--

CREATE TABLE `migrations` (
  `id` int(10) UNSIGNED NOT NULL,
  `migration` varchar(255) NOT NULL,
  `batch` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '0001_01_01_000000_create_users_table', 1),
(2, '0001_01_01_000001_create_cache_table', 1),
(3, '0001_01_01_000002_create_jobs_table', 1),
(4, '2025_09_17_161629_create_vereadores_table', 1),
(5, '2025_09_17_161649_create_noticias_table', 1),
(6, '2025_09_17_161658_create_sessoes_table', 1),
(7, '2025_09_17_161707_create_projetos_lei_table', 1),
(8, '2025_09_17_161716_create_documentos_table', 1),
(9, '2025_09_17_161726_create_esic_solicitacoes_table', 1),
(10, '2025_09_17_162110_create_permission_tables', 1),
(11, '2025_09_18_175819_add_comissoes_to_vereadores_table', 1),
(12, '2025_09_18_190931_update_vereadores_partido_field_size', 1),
(13, '2025_09_18_195036_add_role_to_users_table', 1),
(14, '2025_09_19_121900_add_arquivada_fields_to_esic_solicitacoes_table', 1),
(15, '2025_09_19_150105_add_deleted_at_to_esic_solicitacoes_table', 1),
(16, '2025_09_19_151458_add_deleted_at_to_projetos_lei_table', 1),
(17, '2025_09_19_153535_create_sessao_projeto_lei_table', 1),
(18, '2025_09_19_153545_create_projeto_lei_coautor_table', 1),
(19, '2025_09_19_153554_create_sessao_vereador_table', 1),
(20, '2025_09_19_154035_add_deleted_at_to_documentos_table', 1),
(21, '2025_09_19_154211_add_deleted_at_to_sessoes_table', 1),
(22, '2025_09_19_154221_add_deleted_at_to_noticias_table', 1),
(23, '2025_09_20_122149_add_video_fields_to_sessoes_table', 1),
(24, '2025_09_20_130244_add_presidente_secretario_to_sessoes_table', 1),
(25, '2025_09_20_135715_rename_numero_projeto_to_numero_in_projetos_lei_table', 1),
(26, '2025_09_20_144144_create_tipo_sessaos_table', 1),
(27, '2025_09_20_144833_add_tipo_sessao_id_to_sessoes_table', 1),
(28, '2025_09_20_220409_create_esic_usuarios_table', 1),
(29, '2025_09_20_220418_create_ouvidores_table', 1),
(30, '2025_09_20_220428_create_ouvidoria_manifestacoes_table', 1),
(31, '2025_09_20_220438_create_manifestacao_anexos_table', 1),
(32, '2025_09_20_220705_create_carta_servicos_table', 1),
(33, '2025_09_20_220715_create_notificacoes_table', 1),
(34, '2025_09_20_231843_create_esic_movimentacoes_table', 1),
(35, '2025_09_20_232000_create_ouvidoria_movimentacoes_table', 1),
(36, '2025_09_20_232019_create_carta_servico_categorias_table', 1),
(37, '2025_09_20_232139_create_carta_servico_avaliacoes_table', 1),
(38, '2025_09_21_113657_add_verification_fields_to_users_table', 1),
(39, '2025_09_21_115359_add_profile_fields_to_users_table', 2),
(40, '2025_09_21_165141_create_menus_table', 2),
(41, '2025_09_21_171752_add_data_resposta_to_esic_solicitacoes_table', 2),
(42, '2025_09_21_235354_create_receitas_table', 2),
(43, '2025_09_21_235404_create_despesas_table', 2),
(44, '2025_09_21_235413_create_licitacoes_table', 2),
(45, '2025_09_21_235422_create_folha_pagamento_table', 2),
(46, '2025_09_22_002014_add_data_publicacao_to_licitacoes_table', 2),
(47, '2025_09_22_123335_create_licitacao_documentos_table', 2),
(48, '2025_09_22_141407_create_acesso_rapido_table', 2),
(49, '2025_09_23_112848_add_user_id_to_esic_solicitacoes_table', 2),
(50, '2025_09_23_153842_create_eventos_table', 2),
(51, '2025_09_23_162210_fix_eventos_tipo_enum', 2),
(52, '2025_09_24_131658_create_paginas_conteudo_table', 2),
(53, '2025_09_24_155007_create_tipo_contratos_table', 2),
(54, '2025_09_24_155050_create_contratos_table', 2),
(55, '2025_09_24_155153_create_contrato_aditivos_table', 2),
(56, '2025_09_24_155248_create_contrato_fiscalizacaos_table', 2),
(57, '2025_09_25_004253_add_observacoes_transparencia_to_contratos_table', 2),
(58, '2025_09_25_015143_fix_numero_relatorio_field_in_contrato_fiscalizacaos_table', 2),
(59, '2025_09_26_012038_create_configuracao_gerais_table', 2),
(60, '2025_09_26_015517_create_slides_table', 2),
(61, '2025_09_26_020714_create_hero_configurations_table', 2),
(62, '2025_09_26_050741_create_leis_table', 2),
(63, '2025_09_27_163821_add_escolaridade_endereco_observacoes_to_vereadores_table', 3),
(64, '2025_09_27_190912_add_slug_to_projetos_lei_table', 3),
(65, '2025_09_27_195749_add_destaque_to_projetos_lei_table', 3),
(66, '2025_09_27_205306_add_tipo_autoria_to_projetos_lei_table', 3),
(67, '2025_09_27_205630_create_comite_iniciativa_populars_table', 4),
(68, '2025_09_27_212835_add_comite_iniciativa_popular_id_to_projetos_lei_table', 5),
(69, '2025_09_27_215229_make_autor_id_nullable_in_projetos_lei_table', 5),
(72, '2025_09_28_105835_add_custom_fields_to_roles_table', 6),
(73, '2025_09_28_105844_add_custom_fields_to_permissions_table', 6),
(74, '2025_09_28_152506_add_sli_fields_to_projetos_lei_table_safe', 7),
(75, '2025_09_28_163534_create_assinatura_eletronicas_table', 8),
(76, '2025_09_28_163710_create_cidadaos_table', 9),
(77, '2025_09_28_201023_add_user_id_to_cidadaos_table_temp', 10),
(78, '2025_09_28_201234_update_users_role_enum_add_cidadao', 11),
(79, '2025_09_28_200930_refactor_cidadaos_table_remove_auth_fields', 12),
(80, '2025_09_28_213244_update_cpf_field_size_in_cidadaos_table', 13),
(81, '2025_12_30_000001_update_users_role_enum_camara_municipal', 14),
(82, '2025_09_29_122854_add_permissions_to_users_table', 15),
(83, '2025_09_30_074053_add_data_solicitacao_to_esic_solicitacoes_table', 16),
(84, '2025_09_30_075208_update_categoria_column_in_esic_solicitacoes_table', 17),
(85, '2025_09_30_194906_add_cargo_setor_observacoes_to_users_table', 18),
(88, '2025_10_01_075243_create_media_table', 19),
(89, '2025_10_01_202000_modify_media_table_for_spatie', 19),
(90, '2025_10_02_120000_make_media_model_morphs_nullable', 20),
(91, '2025_10_05_120000_add_mandato_presidente_vice_dates_to_vereadores_table', 21),
(92, '2025_10_05_121500_add_ementa_texto_to_comite_iniciativa_populars_table', 22),
(93, '2025_10_07_170758_add_categoria_to_ouvidoria_manifestacoes_table', 23),
(94, '2025_10_09_152154_update_ouvidoria_manifestacoes_status_enum', 24),
(95, '2025_10_09_170047_update_ouvidoria_movimentacoes_status_enum', 25),
(96, '2025_10_11_000000_create_themes_table', 26),
(97, '2025_10_11_010600_add_extended_theme_variables_to_themes_table', 27),
(98, '2025_10_12_000000_add_ribbon_fields_to_themes_table', 28),
(99, '2025_10_12_010000_add_mourning_enabled_to_themes_table', 29),
(100, '2025_10_12_020000_add_ribbon_label_and_link_to_themes_table', 30),
(101, '2025_10_12_030000_add_specific_ribbon_fields_to_themes_table', 31),
(102, '2025_10_12_050500_add_images_to_hero_configurations_table', 32),
(103, '2025_10_12_151300_add_slider_fields_to_hero_configurations_table', 33),
(104, '2025_10_12_153500_add_top_image_options_to_hero_configurations_table', 34),
(105, '2025_10_12_154400_add_desc_image_height_to_hero_configurations_table', 35),
(106, '2025_10_12_160000_add_desc_image_width_and_center_to_hero_configurations_table', 36),
(107, '2025_10_13_153411_add_foto_tipo_to_vereadores_table', 37),
(108, '2025_10_13_172857_create_media_categories_table', 38),
(109, '2025_10_13_173010_populate_media_categories_table', 38),
(110, '2025_10_13_175420_add_category_id_to_media_table', 39),
(111, '2025_10_13_175521_populate_category_id_in_media_table', 39),
(112, '2025_10_13_183809_remove_category_fields_from_media_table', 40),
(113, '2025_10_17_143754_unify_ouvidores_with_users_system', 41),
(115, '2025_10_20_093326_add_favicon_configurations', 42),
(117, '2025_10_21_133624_add_finalization_fields_to_esic_solicitacoes_table', 43),
(118, '2025_10_21_163734_create_esic_mensagens_table', 44),
(119, '2025_10_22_135533_add_aguardando_informacoes_to_esic_solicitacoes_status', 45),
(120, '2025_10_22_172253_add_informacoes_recebidas_status_to_esic_solicitacoes_table', 46),
(121, '2025_10_22_172426_add_informacoes_recebidas_status_to_esic_movimentacoes_table', 47),
(122, '2025_01_20_000000_add_arquivada_status_to_esic_solicitacoes_table', 48),
(123, '2025_10_22_183802_add_tipo_comunicacao_to_esic_mensagens_table', 49),
(124, '2025_10_23_135611_add_finalizacao_solicitada_status_to_esic_movimentacoes_table', 50),
(125, '2025_10_24_134642_add_comunicacao_interna_to_esic_mensagens_tipo_comunicacao', 51),
(126, '2025_10_24_164500_update_comite_status_flow', 52),
(127, '2025_10_24_181624_add_descricao_objetivo_to_comite_iniciativa_populars_table', 53);

-- --------------------------------------------------------

--
-- Estrutura para tabela `model_has_permissions`
--

CREATE TABLE `model_has_permissions` (
  `permission_id` bigint(20) UNSIGNED NOT NULL,
  `model_type` varchar(255) NOT NULL,
  `model_id` bigint(20) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `model_has_permissions`
--

INSERT INTO `model_has_permissions` (`permission_id`, `model_type`, `model_id`) VALUES
(32, 'App\\Models\\User', 11),
(37, 'App\\Models\\User', 11),
(38, 'App\\Models\\User', 11),
(39, 'App\\Models\\User', 11),
(40, 'App\\Models\\User', 11),
(41, 'App\\Models\\User', 11),
(44, 'App\\Models\\User', 11),
(45, 'App\\Models\\User', 11),
(46, 'App\\Models\\User', 11),
(48, 'App\\Models\\User', 11),
(49, 'App\\Models\\User', 11),
(50, 'App\\Models\\User', 11),
(52, 'App\\Models\\User', 11),
(53, 'App\\Models\\User', 11),
(54, 'App\\Models\\User', 11),
(56, 'App\\Models\\User', 11),
(57, 'App\\Models\\User', 11),
(58, 'App\\Models\\User', 11),
(61, 'App\\Models\\User', 11),
(62, 'App\\Models\\User', 11),
(63, 'App\\Models\\User', 11),
(72, 'App\\Models\\User', 11),
(73, 'App\\Models\\User', 11),
(75, 'App\\Models\\User', 11),
(77, 'App\\Models\\User', 11),
(78, 'App\\Models\\User', 11),
(79, 'App\\Models\\User', 11),
(80, 'App\\Models\\User', 11),
(81, 'App\\Models\\User', 11),
(82, 'App\\Models\\User', 11),
(83, 'App\\Models\\User', 11),
(84, 'App\\Models\\User', 11),
(85, 'App\\Models\\User', 11),
(86, 'App\\Models\\User', 11),
(87, 'App\\Models\\User', 11),
(88, 'App\\Models\\User', 11),
(89, 'App\\Models\\User', 11),
(90, 'App\\Models\\User', 11),
(91, 'App\\Models\\User', 11),
(92, 'App\\Models\\User', 11),
(93, 'App\\Models\\User', 11),
(94, 'App\\Models\\User', 11),
(95, 'App\\Models\\User', 11),
(96, 'App\\Models\\User', 11),
(97, 'App\\Models\\User', 11),
(98, 'App\\Models\\User', 11),
(99, 'App\\Models\\User', 11),
(100, 'App\\Models\\User', 11),
(101, 'App\\Models\\User', 11),
(102, 'App\\Models\\User', 11),
(103, 'App\\Models\\User', 11),
(104, 'App\\Models\\User', 11),
(105, 'App\\Models\\User', 11),
(106, 'App\\Models\\User', 11),
(107, 'App\\Models\\User', 11),
(108, 'App\\Models\\User', 11),
(109, 'App\\Models\\User', 11),
(110, 'App\\Models\\User', 11),
(111, 'App\\Models\\User', 11),
(112, 'App\\Models\\User', 11),
(113, 'App\\Models\\User', 11),
(114, 'App\\Models\\User', 11),
(115, 'App\\Models\\User', 11),
(116, 'App\\Models\\User', 11),
(117, 'App\\Models\\User', 11),
(118, 'App\\Models\\User', 11),
(119, 'App\\Models\\User', 11),
(120, 'App\\Models\\User', 11),
(121, 'App\\Models\\User', 11),
(122, 'App\\Models\\User', 11),
(123, 'App\\Models\\User', 11),
(124, 'App\\Models\\User', 11),
(125, 'App\\Models\\User', 11),
(126, 'App\\Models\\User', 11),
(127, 'App\\Models\\User', 11);

-- --------------------------------------------------------

--
-- Estrutura para tabela `model_has_roles`
--

CREATE TABLE `model_has_roles` (
  `role_id` bigint(20) UNSIGNED NOT NULL,
  `model_type` varchar(255) NOT NULL,
  `model_id` bigint(20) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `model_has_roles`
--

INSERT INTO `model_has_roles` (`role_id`, `model_type`, `model_id`) VALUES
(1, 'App\\Models\\User', 2),
(1, 'App\\Models\\User', 3),
(1, 'App\\Models\\User', 4),
(1, 'App\\Models\\User', 5),
(1, 'App\\Models\\User', 6),
(1, 'App\\Models\\User', 7),
(7, 'App\\Models\\User', 8),
(10, 'App\\Models\\User', 11),
(11, 'App\\Models\\User', 11),
(1, 'App\\Models\\User', 12),
(4, 'App\\Models\\User', 32);

-- --------------------------------------------------------

--
-- Estrutura para tabela `noticias`
--

CREATE TABLE `noticias` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `titulo` varchar(255) NOT NULL,
  `slug` varchar(255) NOT NULL,
  `resumo` text NOT NULL,
  `conteudo` longtext NOT NULL,
  `imagem_destaque` varchar(255) DEFAULT NULL,
  `galeria_imagens` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`galeria_imagens`)),
  `autor_id` bigint(20) UNSIGNED NOT NULL,
  `status` enum('rascunho','publicado','arquivado') NOT NULL DEFAULT 'rascunho',
  `destaque` tinyint(1) NOT NULL DEFAULT 0,
  `visualizacoes` int(11) NOT NULL DEFAULT 0,
  `tags` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`tags`)),
  `categoria` varchar(255) DEFAULT NULL,
  `data_publicacao` timestamp NULL DEFAULT NULL,
  `meta_description` text DEFAULT NULL,
  `meta_keywords` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `noticias`
--

INSERT INTO `noticias` (`id`, `titulo`, `slug`, `resumo`, `conteudo`, `imagem_destaque`, `galeria_imagens`, `autor_id`, `status`, `destaque`, `visualizacoes`, `tags`, `categoria`, `data_publicacao`, `meta_description`, `meta_keywords`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 'Câmara Municipal aprova novo projeto de lei para melhorias urbanas', 'camara-aprova-projeto-melhorias-urbanas', 'O projeto prevê investimentos em infraestrutura e mobilidade urbana para os próximos dois anos.', '<p>A Câmara Municipal aprovou por unanimidade o projeto de lei que destina recursos para melhorias na infraestrutura urbana da cidade. O projeto, de autoria do vereador João Silva, prevê investimentos em pavimentação, iluminação pública e mobilidade urbana.</p><p>As obras devem começar no próximo trimestre e beneficiarão diretamente mais de 50 mil moradores da região central e dos bairros periféricos.</p><p>\"Este é um marco importante para nossa cidade\", declarou o presidente da Câmara durante a sessão.</p>', 'media/noticias/ad0ebcac-46be-4368-a2c4-eac66255fbe9_ILvKbJEu.jpg', '[\"media\\/noticias\\/24eaf65a-ce29-42c7-92c0-2a8e5c503bf1_phJ3nqtI.jpg\",\"media\\/noticias\\/31b9a81b-9fce-4244-b3ca-b5b4eb5f1ea4_yCamsBrz.jpg\"]', 11, 'publicado', 1, 16, '[\"infraestrutura\",\"mobilidade\",\"aprova\\u00e7\\u00e3o\"]', 'legislativo', '2025-09-25 08:24:00', 'Câmara Municipal aprova projeto para melhorias urbanas com investimentos em infraestrutura.', 'câmara municipal, projeto de lei, infraestrutura, melhorias urbanas', '2025-09-26 08:24:22', '2025-10-23 02:17:15', NULL),
(2, 'Sessão extraordinária discutirá orçamento municipal para 2024', 'sessao-extraordinaria-orcamento-2024', 'Vereadores se reunirão na próxima semana para debater a proposta orçamentária do município.', '<p>A Câmara Municipal convocou uma sessão extraordinária para a próxima terça-feira (15) para discussão e votação da Lei Orçamentária Anual (LOA) de 2024.</p><p>A proposta, enviada pelo Executivo, prevê um orçamento de R$ 120 milhões, com foco em educação, saúde e obras públicas.</p><p>A sessão será aberta ao público e transmitida ao vivo pelos canais oficiais da Câmara.</p>', 'media/noticias/d78cf34a-0578-47dc-a87d-bc540a942a47_Rfg9hnEl.jpg', '[\"media\\/noticias\\/236bd949-0367-4853-8fed-bc5c15c575f1_krkuSU1Q.jpg\",\"media\\/noticias\\/8a815b55-e7de-44c9-b157-66c862878a6a_x9jJjgM7.jpg\"]', 11, 'publicado', 1, 27, '[\"or\\u00e7amento\",\"sess\\u00e3o extraordin\\u00e1ria\",\"LOA\"]', 'legislativo', '2025-09-23 08:24:00', 'Sessão extraordinária da Câmara discutirá orçamento municipal de 2024.', 'sessão extraordinária, orçamento municipal, LOA 2024', '2025-09-26 08:24:22', '2025-10-23 21:09:56', NULL),
(3, 'Câmara promove audiência pública sobre meio ambiente', 'audiencia-publica-meio-ambiente', 'Evento debaterá políticas ambientais e sustentabilidade no município.', '<p>A Câmara Municipal realizará na próxima sexta-feira (18) uma audiência pública para discutir políticas ambientais e sustentabilidade no município.</p><p>O evento contará com a participação de especialistas, representantes de ONGs ambientais e da sociedade civil organizada.</p><p>Entre os temas abordados estão: gestão de resíduos sólidos, preservação de áreas verdes e políticas de sustentabilidade urbana.</p><p>A audiência será realizada no Plenário da Câmara, às 19h, com entrada gratuita.</p>', 'media/noticias/gemini-generated-image-10x3dn10x3dn10x3_AtFXuyuW.png', '[\"media\\/noticias\\/ad0ebcac-46be-4368-a2c4-eac66255fbe9_ILvKbJEu.jpg\"]', 11, 'publicado', 1, 16, '[\"meio ambiente\",\"audi\\u00eancia p\\u00fablica\",\"sustentabilidade\",\"infraestrutura\"]', 'eventos', '2025-09-21 08:24:00', 'Câmara promove audiência pública sobre políticas ambientais e sustentabilidade.', 'audiência pública, meio ambiente, sustentabilidade, políticas ambientais', '2025-09-26 08:24:22', '2025-10-25 20:20:51', NULL),
(4, 'Transparência: Câmara publica relatório de atividades do 1º semestre', 'relatorio-atividades-primeiro-semestre', 'Documento apresenta dados sobre projetos aprovados, sessões realizadas e investimentos.', '<p>A Câmara Municipal publicou o relatório de atividades do primeiro semestre de 2024, demonstrando seu compromisso com a transparência pública.</p><p>O documento apresenta dados detalhados sobre:</p><ul><li>25 projetos de lei analisados</li><li>48 sessões ordinárias realizadas</li><li>12 audiências públicas promovidas</li><li>R$ 2,8 milhões em investimentos</li></ul><p>O relatório está disponível no portal da transparência da Câmara e pode ser acessado gratuitamente por todos os cidadãos.</p>', 'media/noticias/3f7dda6f-f80b-4ae9-a5b2-3a55cef86281_cHDqYdpk.jpg', '[\"media\\/noticias\\/58348891-37c8-4419-ac27-82d03f927c69_fBelWcBk.webp\",\"media\\/noticias\\/download_dZSiYife.png\",\"media\\/noticias\\/gemini-generated-image-10x3dn10x3dn10x3_AtFXuyuW.png\"]', 11, 'publicado', 1, 11, '[\"transpar\\u00eancia\",\"relat\\u00f3rio\",\"atividades\"]', 'transparencia', '2025-09-19 08:24:00', 'Câmara publica relatório de atividades do 1º semestre com dados de transparência.', 'relatório de atividades, transparência, câmara municipal', '2025-09-26 08:24:22', '2025-10-23 03:22:35', NULL),
(5, 'Homenagem aos professores marca sessão solene da Câmara', 'homenagem-professores-sessao-solene', 'Evento reconheceu o trabalho de educadores que se destacaram no município.', '<p>A Câmara Municipal realizou uma sessão solene em homenagem aos professores da rede municipal de ensino. O evento reconheceu o trabalho de 15 educadores que se destacaram por suas práticas inovadoras e dedicação.</p><p>Durante a cerimônia, foram entregues certificados de reconhecimento e medalhas de honra ao mérito educacional.</p><p>\"Os professores são os verdadeiros construtores do futuro da nossa cidade\", destacou o presidente da Câmara durante seu discurso.</p><p>A sessão contou com a presença de familiares, colegas de trabalho e autoridades municipais.</p>', 'media/noticias/93de999c-ead7-4889-8176-be79cb4a1b4d_s20RNRO8.jpg', '[\"media\\/noticias\\/93de999c-ead7-4889-8176-be79cb4a1b4d_s20RNRO8.jpg\",\"media\\/noticias\\/8a815b55-e7de-44c9-b157-66c862878a6a_x9jJjgM7.jpg\"]', 11, 'publicado', 1, 50, '[\"educa\\u00e7\\u00e3o\",\"professores\",\"homenagem\"]', 'eventos', '2025-09-16 08:24:00', 'Câmara realiza sessão solene em homenagem aos professores municipais.', 'sessão solene, professores, educação, homenagem', '2025-09-26 08:24:22', '2025-10-23 03:40:40', NULL),
(6, 'teste', 'teste', 'teste', 'teste', NULL, NULL, 11, 'rascunho', 0, 0, '[\"teste\"]', 'teste', '2025-10-05 22:20:00', 'teste', 'teste', '2025-10-05 22:22:12', '2025-10-05 22:22:40', '2025-10-05 22:22:40');

-- --------------------------------------------------------

--
-- Estrutura para tabela `notificacoes`
--

CREATE TABLE `notificacoes` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `notificavel_type` varchar(255) NOT NULL,
  `notificavel_id` bigint(20) UNSIGNED NOT NULL,
  `manifestacao_id` bigint(20) UNSIGNED DEFAULT NULL,
  `tipo` enum('nova_manifestacao','resposta_manifestacao','prazo_vencendo','prazo_vencido','manifestacao_avaliada','status_alterado','confirmacao_email','recuperacao_senha','sistema_geral') NOT NULL,
  `titulo` varchar(255) NOT NULL,
  `mensagem` text NOT NULL,
  `dados_extras` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`dados_extras`)),
  `canal` enum('sistema','email','sms','push') NOT NULL DEFAULT 'sistema',
  `lida` tinyint(1) NOT NULL DEFAULT 0,
  `lida_em` timestamp NULL DEFAULT NULL,
  `enviada` tinyint(1) NOT NULL DEFAULT 0,
  `enviada_em` timestamp NULL DEFAULT NULL,
  `erro_envio` text DEFAULT NULL,
  `tentativas_envio` int(11) NOT NULL DEFAULT 0,
  `prioridade` enum('baixa','normal','alta','urgente') NOT NULL DEFAULT 'normal',
  `agendada_para` timestamp NULL DEFAULT NULL,
  `acoes` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`acoes`)),
  `url_acao` varchar(255) DEFAULT NULL,
  `expira_em` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `ouvidoria_manifestacoes`
--

CREATE TABLE `ouvidoria_manifestacoes` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `protocolo` varchar(20) NOT NULL,
  `esic_usuario_id` bigint(20) UNSIGNED DEFAULT NULL,
  `ouvidor_responsavel_id` bigint(20) UNSIGNED DEFAULT NULL,
  `tipo` enum('solicitacao_informacao','reclamacao','sugestao','elogio','denuncia','ouvidoria_geral') NOT NULL,
  `categoria` enum('atendimento','legislativo','administrativo','transparencia','infraestrutura','tecnologia','outros') DEFAULT NULL,
  `nome_manifestante` varchar(255) DEFAULT NULL,
  `email_manifestante` varchar(255) DEFAULT NULL,
  `telefone_manifestante` varchar(255) DEFAULT NULL,
  `manifestacao_anonima` tinyint(1) NOT NULL DEFAULT 0,
  `assunto` varchar(255) NOT NULL,
  `descricao` text NOT NULL,
  `orgao_destinatario` varchar(255) DEFAULT NULL,
  `setor_destinatario` varchar(255) DEFAULT NULL,
  `categoria_esic` enum('acesso_informacao','dados_pessoais','transparencia_ativa','transparencia_passiva','outros') DEFAULT NULL,
  `status` enum('recebida','em_analise_inicial','aguardando_informacoes_complementares','encaminhada','em_investigacao','pendente_de_providencias','aguardando_parecer_tecnico','resposta_parcial','concluida','nao_acatada','arquivada','redirecionada','em_mediacao','aguardando_prazo_legal','reaberta','em_recurso','suspensa','elogio_registrado','sugestao_em_analise','encerrada_sem_resposta','nova','em_analise','em_tramitacao','aguardando_informacoes','respondida','finalizada') DEFAULT 'recebida',
  `justificativa_status` text DEFAULT NULL,
  `data_mudanca_status` timestamp NULL DEFAULT NULL,
  `usuario_mudanca_status` bigint(20) UNSIGNED DEFAULT NULL,
  `prazo_resposta` date NOT NULL,
  `prazo_prorrogado` date DEFAULT NULL,
  `justificativa_prorrogacao` text DEFAULT NULL,
  `resposta` text DEFAULT NULL,
  `respondida_em` timestamp NULL DEFAULT NULL,
  `respondida_por` bigint(20) UNSIGNED DEFAULT NULL,
  `avaliacao_atendimento` int(11) DEFAULT NULL,
  `comentario_avaliacao` text DEFAULT NULL,
  `avaliada_em` timestamp NULL DEFAULT NULL,
  `prioridade` enum('baixa','media','alta','urgente') NOT NULL DEFAULT 'media',
  `requer_resposta` tinyint(1) NOT NULL DEFAULT 1,
  `informacao_sigilosa` tinyint(1) NOT NULL DEFAULT 0,
  `observacoes_internas` text DEFAULT NULL,
  `ip_origem` varchar(45) DEFAULT NULL,
  `user_agent` varchar(255) DEFAULT NULL,
  `historico_status` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`historico_status`)),
  `historico_status_detalhado` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`historico_status_detalhado`)),
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `ouvidoria_manifestacoes`
--

INSERT INTO `ouvidoria_manifestacoes` (`id`, `protocolo`, `esic_usuario_id`, `ouvidor_responsavel_id`, `tipo`, `categoria`, `nome_manifestante`, `email_manifestante`, `telefone_manifestante`, `manifestacao_anonima`, `assunto`, `descricao`, `orgao_destinatario`, `setor_destinatario`, `categoria_esic`, `status`, `justificativa_status`, `data_mudanca_status`, `usuario_mudanca_status`, `prazo_resposta`, `prazo_prorrogado`, `justificativa_prorrogacao`, `resposta`, `respondida_em`, `respondida_por`, `avaliacao_atendimento`, `comentario_avaliacao`, `avaliada_em`, `prioridade`, `requer_resposta`, `informacao_sigilosa`, `observacoes_internas`, `ip_origem`, `user_agent`, `historico_status`, `historico_status_detalhado`, `created_at`, `updated_at`, `deleted_at`) VALUES
(2, 'OUV2025000002', NULL, 33, 'reclamacao', NULL, 'Bruno', 'bruno@bruno.com', NULL, 0, 'Teste de manifestação', 'Esta é uma manifestação de teste para verificar o funcionamento do sistema.', NULL, NULL, NULL, 'respondida', NULL, NULL, NULL, '2025-11-06', NULL, NULL, 'Esta é uma resposta de teste do sistema unificado.', '2025-10-17 15:25:16', 33, NULL, NULL, NULL, 'media', 1, 0, NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Trae/1.100.3 Chrome/132.0.6834.210 Electron/34.5.1 Safari/537.36', NULL, NULL, '2025-10-07 17:08:23', '2025-10-17 15:25:16', NULL),
(3, 'OUV2025000003', NULL, NULL, 'denuncia', 'atendimento', 'BRUNO ANDERSON CRUZ DE ALMEIDA', 'brunoanderson1@gmail.com', '(65) 99920-5608', 0, 'Imagem Vetorial sob Encomenda', 'Imagem Vetorial sob Encomenda', NULL, NULL, NULL, 'recebida', NULL, NULL, NULL, '2025-11-06', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'media', 1, 0, NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36', NULL, NULL, '2025-10-07 17:15:59', '2025-10-07 17:15:59', NULL),
(4, 'OUV2025000004', NULL, NULL, 'denuncia', 'legislativo', 'BRUNO ANDERSON CRUZ DE ALMEIDA', 'brunoanderson1@gmail.com', '(65) 99920-5608', 0, 'Teste de manifestação', 'Teste de manifestação', NULL, NULL, NULL, 'recebida', NULL, NULL, NULL, '2025-11-06', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'media', 1, 0, NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36', NULL, NULL, '2025-10-07 18:32:53', '2025-10-07 18:32:53', NULL),
(5, 'OUV2025000005', NULL, NULL, 'denuncia', 'legislativo', 'BRUNO ANDERSON CRUZ DE ALMEIDA', 'brunoanderson1@gmail.com', '(65) 99920-5608', 0, 'Teste de manifestação', 'Teste de manifestação', NULL, NULL, NULL, 'recebida', NULL, NULL, NULL, '2025-11-06', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'media', 1, 0, NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36', NULL, NULL, '2025-10-07 18:42:39', '2025-10-07 18:42:39', NULL),
(6, 'OUV2025000006', NULL, NULL, 'denuncia', 'transparencia', 'BRUNO ANDERSON CRUZ DE ALMEIDA', 'brunoanderson1@gmail.com', '(65) 99920-5608', 0, 'Imagem Vetorial sob Encomenda', 'v\r\nImagem Vetorial sob Encomenda', NULL, NULL, NULL, 'recebida', NULL, NULL, NULL, '2025-11-06', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'media', 1, 0, NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36', NULL, NULL, '2025-10-07 19:05:08', '2025-10-07 19:05:08', NULL),
(7, 'OUV2025000007', NULL, NULL, 'denuncia', 'tecnologia', 'BRUNO ANDERSON CRUZ DE ALMEIDA', 'brunoanderson1@gmail.com', '(65) 99920-5608', 0, 'Teste de manifestação', 'Encontrei o problema! Há uma inconsistência entre o ID do campo ( anonima ) e o que o JavaScript está tentando acessar ( anonimo ). Vou corrigir isso:', NULL, NULL, NULL, 'recebida', NULL, NULL, NULL, '2025-11-06', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'media', 1, 0, NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36', NULL, NULL, '2025-10-07 19:08:55', '2025-10-07 19:08:55', NULL),
(8, 'OUV2025000008', NULL, NULL, 'reclamacao', 'atendimento', 'Teste', 'teste@teste.com', NULL, 0, 'Teste', 'Teste de funcionamento', NULL, NULL, NULL, 'recebida', NULL, NULL, NULL, '2025-11-06', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'media', 1, 0, NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT; Windows NT 10.0; pt-BR) WindowsPowerShell/5.1.26100.6584', NULL, NULL, '2025-10-07 19:09:58', '2025-10-07 19:09:58', NULL),
(9, 'OUV2025000009', NULL, NULL, 'reclamacao', 'atendimento', 'Teste', 'teste@teste.com', NULL, 0, 'Teste', 'Teste de funcionamento', NULL, NULL, NULL, 'recebida', NULL, NULL, NULL, '2025-11-07', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'media', 1, 0, NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT; Windows NT 10.0; pt-BR) WindowsPowerShell/5.1.26100.6584', NULL, NULL, '2025-10-08 13:10:12', '2025-10-08 13:10:12', NULL),
(10, 'OUV2025000010', NULL, NULL, 'reclamacao', 'atendimento', 'Teste', 'teste@teste.com', NULL, 0, 'Teste', 'Teste de funcionamento', NULL, NULL, NULL, 'recebida', NULL, NULL, NULL, '2025-11-07', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'media', 1, 0, NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT; Windows NT 10.0; pt-BR) WindowsPowerShell/5.1.26100.6584', NULL, NULL, '2025-10-08 13:11:22', '2025-10-08 13:11:22', NULL),
(11, 'OUV2025000011', NULL, NULL, 'reclamacao', 'atendimento', 'Teste', 'teste@teste.com', NULL, 0, 'Teste', 'Teste de funcionamento', NULL, NULL, NULL, 'recebida', NULL, NULL, NULL, '2025-11-07', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'media', 1, 0, NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT; Windows NT 10.0; pt-BR) WindowsPowerShell/5.1.26100.6584', NULL, NULL, '2025-10-08 13:12:52', '2025-10-08 13:12:52', NULL),
(12, 'OUV2025000012', NULL, NULL, 'reclamacao', 'atendimento', 'Teste', 'teste@teste.com', NULL, 0, 'Teste', 'Teste', NULL, NULL, NULL, 'recebida', NULL, NULL, NULL, '2025-11-07', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'media', 1, 0, NULL, '127.0.0.1', 'test', NULL, NULL, '2025-10-08 13:14:08', '2025-10-08 13:14:08', NULL),
(13, 'OUV2025000013', NULL, NULL, 'reclamacao', 'atendimento', 'João Silva', 'joao.silva@email.com', '(11) 99999-9999', 0, 'Teste de formulário', 'Esta é uma descrição de teste para verificar se o formulário está funcionando corretamente.', NULL, NULL, NULL, 'recebida', NULL, NULL, NULL, '2025-11-07', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'media', 1, 0, NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT; Windows NT 10.0; pt-BR) WindowsPowerShell/5.1.26100.6584', NULL, NULL, '2025-10-08 13:15:50', '2025-10-08 13:15:50', NULL),
(14, 'TEST002', NULL, NULL, 'reclamacao', 'atendimento', NULL, NULL, NULL, 0, 'Teste', 'Teste de inserção', NULL, NULL, NULL, 'recebida', NULL, NULL, NULL, '2025-10-28', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'media', 1, 0, NULL, NULL, NULL, NULL, NULL, '2025-10-08 14:06:09', '2025-10-08 14:06:09', NULL),
(15, 'OUV2025836924', NULL, NULL, 'reclamacao', 'atendimento', 'Joao Silva', 'joao@teste.com', NULL, 0, 'Teste', 'Esta e uma manifestacao de teste.', NULL, NULL, NULL, 'recebida', NULL, NULL, NULL, '2025-11-05', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'media', 1, 0, NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT; Windows NT 10.0; pt-BR) WindowsPowerShell/5.1.26100.6584', NULL, NULL, '2025-10-08 14:15:11', '2025-10-08 14:15:11', NULL),
(16, 'OUV2025607462', NULL, NULL, 'reclamacao', 'atendimento', 'Teste', 'teste@teste.com', NULL, 0, 'Teste', 'Teste de descricao', NULL, NULL, NULL, 'recebida', NULL, NULL, NULL, '2025-11-05', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'media', 1, 0, NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT; Windows NT 10.0; pt-BR) WindowsPowerShell/5.1.26100.6584', '[{\"status\":\"nova\",\"data\":\"2025-10-08T18:17:46.003721Z\",\"descricao\":\"Manifestacao criada pelo cidadao\"}]', NULL, '2025-10-08 14:17:46', '2025-10-08 14:17:46', NULL),
(17, 'OUV2025218529', NULL, NULL, 'reclamacao', 'atendimento', 'Teste', 'teste@teste.com', NULL, 0, 'Teste', 'Teste de descricao', NULL, NULL, NULL, 'recebida', NULL, NULL, NULL, '2025-11-05', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'media', 1, 0, NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT; Windows NT 10.0; pt-BR) WindowsPowerShell/5.1.26100.6584', '[{\"status\":\"nova\",\"data\":\"2025-10-08T18:18:27.793224Z\",\"descricao\":\"Manifestacao criada pelo cidadao\"}]', NULL, '2025-10-08 14:18:27', '2025-10-08 14:18:27', NULL),
(23, 'OUV-2025-685304', NULL, NULL, 'reclamacao', NULL, 'João da Silva Teste', 'joao.teste@exemplo.com', NULL, 0, 'Teste completo do sistema de ouvidoria', 'Esta é uma manifestação de teste para verificar se todo o processo está funcionando corretamente, incluindo validação, inserção no banco, geração de protocolo e envio de email.', NULL, NULL, NULL, 'recebida', NULL, NULL, NULL, '2025-11-07', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'media', 1, 0, NULL, NULL, NULL, NULL, NULL, '2025-10-08 14:30:01', '2025-10-08 14:30:01', NULL),
(26, 'OUV-2025-378232', NULL, NULL, 'reclamacao', NULL, 'João da Silva Teste', 'joao.teste@exemplo.com', NULL, 0, 'Teste completo do sistema de ouvidoria', 'Esta é uma manifestação de teste para verificar se todo o processo está funcionando corretamente, incluindo validação, inserção no banco, geração de protocolo e envio de email.', NULL, NULL, NULL, 'recebida', NULL, NULL, NULL, '2025-11-07', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'media', 1, 0, NULL, NULL, NULL, NULL, NULL, '2025-10-08 14:31:58', '2025-10-08 14:31:58', NULL),
(27, 'OUV2025246438', NULL, NULL, 'reclamacao', 'atendimento', 'Maria Santos', 'maria.santos@email.com', '11987654321', 0, 'Teste final - Formulário da Ouvidoria', 'Este é um teste final para verificar se o formulário da ouvidoria está funcionando corretamente após todas as correções implementadas. O teste inclui validação de dados, geração de protocolo, cálculo de prazo de resposta, inserção no banco de dados, criação de movimentação e envio de email de confirmação.', 'Câmara Municipal', 'Ouvidoria', NULL, 'recebida', NULL, NULL, NULL, '2025-11-05', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'media', 1, 0, NULL, '127.0.0.1', 'Test Agent', '[{\"status\":\"nova\",\"data\":\"2025-10-08T18:35:51.082186Z\",\"descricao\":\"Manifesta\\u00e7\\u00e3o criada pelo cidad\\u00e3o\"}]', NULL, '2025-10-08 14:35:51', '2025-10-08 14:35:51', NULL),
(28, 'OUV2025456530', NULL, NULL, 'reclamacao', 'atendimento', 'Maria Santos', 'maria.santos@email.com', '11987654321', 0, 'Teste final - Formulário da Ouvidoria', 'Este é um teste final para verificar se o formulário da ouvidoria está funcionando corretamente após todas as correções implementadas. O teste inclui validação de dados, geração de protocolo, cálculo de prazo de resposta, inserção no banco de dados, criação de movimentação e envio de email de confirmação.', 'Câmara Municipal', 'Ouvidoria', NULL, 'recebida', NULL, NULL, NULL, '2025-11-05', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'media', 1, 0, NULL, '127.0.0.1', 'Test Agent', '[{\"status\":\"nova\",\"data\":\"2025-10-08T18:55:31.699850Z\",\"descricao\":\"Manifesta\\u00e7\\u00e3o criada pelo cidad\\u00e3o\"}]', NULL, '2025-10-08 14:55:31', '2025-10-08 14:55:31', NULL),
(29, 'OUV2025650779', NULL, NULL, 'reclamacao', 'atendimento', 'João Silva', 'joao@teste.com', '(11) 99999-9999', 0, 'Teste direto do formulário', 'Testando submissão direta para verificar se funciona', 'Câmara Municipal', 'Ouvidoria', NULL, 'recebida', NULL, NULL, NULL, '2025-11-05', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'media', 1, 0, NULL, NULL, NULL, '[{\"status\":\"nova\",\"data\":\"2025-10-08T19:04:42.032267Z\",\"descricao\":\"Manifesta\\u00e7\\u00e3o criada pelo cidad\\u00e3o\"}]', NULL, '2025-10-08 15:04:42', '2025-10-08 15:04:42', NULL),
(30, 'OUV2025246079', NULL, NULL, 'sugestao', 'transparencia', 'BRUNO ANDERSON CRUZ DE ALMEIDA', 'brunoanderson1@gmail.com', '65999205608', 0, 'Teste de envio 003', 'Teste de envio 003', 'Prefeitura', 'Saúde', NULL, 'recebida', NULL, NULL, NULL, '2025-11-05', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'media', 1, 0, NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36', '[{\"status\":\"nova\",\"data\":\"2025-10-08T20:07:03.930368Z\",\"descricao\":\"Manifesta\\u00e7\\u00e3o criada pelo cidad\\u00e3o\"}]', NULL, '2025-10-08 16:07:03', '2025-10-08 16:07:03', NULL),
(31, 'OUV2025321165', NULL, NULL, 'elogio', 'legislativo', 'PRUNO ANDERSON CRUZ DE ALMEIDA', 'brunoanderson1@gmail.com', '65999205608', 0, 'Teste de envio 002', 'Teste de envio 002', 'Câmara', 'Vereadores', NULL, 'recebida', NULL, NULL, NULL, '2025-11-05', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'media', 1, 0, NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36', '[{\"status\":\"nova\",\"data\":\"2025-10-08T20:22:51.424247Z\",\"descricao\":\"Manifesta\\u00e7\\u00e3o criada pelo cidad\\u00e3o\"}]', NULL, '2025-10-08 16:22:51', '2025-10-08 16:22:51', NULL),
(32, 'OUV2025383251', NULL, NULL, 'elogio', 'administrativo', 'GISELE FERNANDA FRANCO DE ALMEIDA', 'gisele.fernanda.franco@gmail.com', '65999887646', 0, 'Teste de manifestação', 'Teste de manifestação', 'Prefeitura', 'Vereadores', NULL, 'recebida', NULL, NULL, NULL, '2025-11-05', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'media', 1, 0, NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36', '[{\"status\":\"nova\",\"data\":\"2025-10-08T20:41:51.761379Z\",\"descricao\":\"Manifesta\\u00e7\\u00e3o criada pelo cidad\\u00e3o\"}]', NULL, '2025-10-08 16:41:51', '2025-10-08 16:41:51', NULL),
(33, 'OUV2025327299', NULL, NULL, 'elogio', 'administrativo', 'GISELE FERNANDA FRANCO DE ALMEIDA', 'gisele.fernanda.franco@gmail.com', '65999887646', 0, 'Teste de manifestação', 'Teste de manifestação', 'Prefeitura', 'Vereadores', NULL, 'recebida', NULL, NULL, NULL, '2025-11-05', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'media', 1, 0, NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36', '[{\"status\":\"nova\",\"data\":\"2025-10-08T20:54:07.352307Z\",\"descricao\":\"Manifesta\\u00e7\\u00e3o criada pelo cidad\\u00e3o\"}]', NULL, '2025-10-08 16:54:07', '2025-10-08 16:54:07', NULL),
(34, 'TEST-20251008205610', NULL, NULL, 'reclamacao', NULL, NULL, NULL, NULL, 1, 'Teste de inserção', 'Descrição do teste', NULL, NULL, NULL, 'em_analise', 'Resposta fornecida: Estamos investigando', '2025-10-09 18:16:52', 11, '2025-11-07', NULL, NULL, 'O status selecionado é inválido.', '2025-10-17 18:43:49', 32, NULL, NULL, NULL, 'media', 1, 0, NULL, '127.0.0.1', 'Test Agent', '[{\"status_anterior\":\"em_investigacao\",\"status_novo\":\"em_analise\",\"data_alteracao\":\"2025-10-17T21:54:36.374102Z\",\"ouvidor_id\":32,\"observacao\":null}]', '[{\"status_anterior\":\"concluida\",\"status_novo\":\"reaberta\",\"data_mudanca\":\"2025-10-09T21:04:04.401856Z\",\"usuario_id\":11,\"justificativa\":\"Teste de altera\\u00e7\\u00e3o via script\"},{\"status_anterior\":\"reaberta\",\"status_novo\":\"em_analise_inicial\",\"data_mudanca\":\"2025-10-09T21:32:17.494282Z\",\"usuario_id\":11,\"justificativa\":\"Resposta fornecida: Em an\\u00e1lise\"},{\"status_anterior\":\"em_analise_inicial\",\"status_novo\":\"aguardando_informacoes_complementares\",\"data_mudanca\":\"2025-10-09T21:35:25.913417Z\",\"usuario_id\":11,\"justificativa\":\"Resposta fornecida: Estamos tratando do assunto\"},{\"status_anterior\":\"aguardando_informacoes_complementares\",\"status_novo\":\"em_analise_inicial\",\"data_mudanca\":\"2025-10-09T21:36:20.240645Z\",\"usuario_id\":11,\"justificativa\":\"Resposta fornecida: Em analise\"},{\"status_anterior\":\"em_analise_inicial\",\"status_novo\":\"em_investigacao\",\"data_mudanca\":\"2025-10-09T22:16:52.958668Z\",\"usuario_id\":11,\"justificativa\":\"Resposta fornecida: Estamos investigando\"}]', '2025-10-08 20:56:10', '2025-10-17 18:43:49', NULL),
(35, 'OUV2025650120', NULL, NULL, 'reclamacao', NULL, NULL, NULL, NULL, 1, 'Teste Anônimo', 'Esta é uma manifestação anônima de teste', NULL, NULL, NULL, 'recebida', NULL, NULL, NULL, '2025-11-05', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'media', 1, 0, NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Trae/1.100.3 Chrome/132.0.6834.210 Electron/34.5.1 Safari/537.36', '[{\"status\":\"nova\",\"data\":\"2025-10-08T21:09:53.103118Z\",\"descricao\":\"Manifesta\\u00e7\\u00e3o criada pelo cidad\\u00e3o\"}]', NULL, '2025-10-08 17:09:53', '2025-10-08 17:09:53', NULL),
(36, 'OUV2025470241', NULL, NULL, 'denuncia', 'infraestrutura', 'BRUNO ANDERSON CRUZ DE ALMEIDA', 'brunoanderson1@gmail.com', '65999205608', 0, 'Teste de manifestação', 'Teste de envio 002', 'Câmara M', 'Vereadores M', NULL, 'recebida', NULL, NULL, NULL, '2025-11-05', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'media', 1, 0, NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36', '[{\"status\":\"nova\",\"data\":\"2025-10-08T22:21:17.649188Z\",\"descricao\":\"Manifesta\\u00e7\\u00e3o criada pelo cidad\\u00e3o\"}]', NULL, '2025-10-08 18:21:17', '2025-10-08 18:21:17', NULL),
(37, 'OUV2025073460', NULL, NULL, 'elogio', 'administrativo', 'GISELE FERNANDA FRANCO DE ALMEIDA', 'gisele.fernanda.franco@gmail.com', '65999887646', 0, 'Imagem Vetorial sob Encomenda', 'Imagem Vetorial sob Encomenda', 'Câmara M', 'Vereadores M', NULL, 'concluida', NULL, NULL, NULL, '2025-11-05', NULL, NULL, 'Em andamento', NULL, NULL, NULL, NULL, NULL, 'media', 1, 0, NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36', '[{\"status\":\"nova\",\"data\":\"2025-10-08T22:48:02.003922Z\",\"descricao\":\"Manifesta\\u00e7\\u00e3o criada pelo cidad\\u00e3o\"}]', NULL, '2025-10-08 18:48:02', '2025-10-09 15:13:58', NULL),
(38, 'OUV2025440711', NULL, NULL, 'reclamacao', 'administrativo', 'Bruno Anderson Cruz de Almeida', 'financeiro@lideratecnologia.com.br', '65998163769', 0, 'Reclamação', 'Reclamação', 'Atendimento da camara', 'Secretaria', NULL, 'nova', NULL, NULL, NULL, '2025-11-06', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'media', 1, 0, NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36', '[{\"status\":\"nova\",\"data\":\"2025-10-09T21:15:49.570530Z\",\"descricao\":\"Manifesta\\u00e7\\u00e3o criada pelo cidad\\u00e3o\"}]', NULL, '2025-10-09 17:15:49', '2025-10-09 17:15:49', NULL),
(39, 'OUV2025000031', NULL, NULL, 'reclamacao', NULL, 'A', 'a@b.com', '(65) 99920-5608', 0, '0001 - SAÚDE', '0001 - SAÚDE', NULL, NULL, NULL, 'nova', NULL, NULL, NULL, '2025-11-05', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'media', 1, 0, NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Trae/1.104.3 Chrome/138.0.7204.235 Electron/37.3.1 Safari/537.36', NULL, NULL, '2025-10-16 16:17:01', '2025-10-16 16:17:01', NULL),
(40, 'OUV2025000032', NULL, NULL, 'denuncia', NULL, 'Bruninho', 'Bruninho@alta.com.br', '(64) 99999-9999', 0, 'Nova Manifestação', 'Nova Manifestação', NULL, NULL, NULL, 'nova', NULL, NULL, NULL, '2025-11-05', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'media', 1, 0, NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', NULL, NULL, '2025-10-16 18:49:29', '2025-10-16 18:49:29', NULL);

-- --------------------------------------------------------

--
-- Estrutura para tabela `ouvidoria_movimentacoes`
--

CREATE TABLE `ouvidoria_movimentacoes` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `ouvidoria_manifestacao_id` bigint(20) UNSIGNED NOT NULL,
  `usuario_id` bigint(20) UNSIGNED DEFAULT NULL,
  `status` enum('aberta','em_analise','aguardando_informacoes','em_apuracao','respondida','procedente','improcedente','parcialmente_procedente','finalizada','arquivada','recebida','em_analise_inicial','aguardando_informacoes_complementares','encaminhada','em_investigacao','pendente_de_providencias','aguardando_parecer_tecnico','resposta_parcial','concluida','nao_acatada','redirecionada','em_mediacao','aguardando_prazo_legal','reaberta','em_recurso','suspensa','elogio_registrado','sugestao_em_analise','encerrada_sem_resposta') DEFAULT NULL,
  `descricao` text NOT NULL,
  `anexos` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`anexos`)),
  `data_movimentacao` datetime NOT NULL,
  `ip_usuario` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `ouvidoria_movimentacoes`
--

INSERT INTO `ouvidoria_movimentacoes` (`id`, `ouvidoria_manifestacao_id`, `usuario_id`, `status`, `descricao`, `anexos`, `data_movimentacao`, `ip_usuario`, `created_at`, `updated_at`) VALUES
(1, 17, NULL, 'aberta', 'Manifestação recebida e registrada no sistema.', NULL, '2025-10-08 14:18:27', '127.0.0.1', '2025-10-08 14:18:27', '2025-10-08 14:18:27'),
(2, 26, NULL, 'aberta', 'Manifestação criada pelo cidadão através do formulário web', NULL, '2025-10-08 14:31:58', NULL, '2025-10-08 14:31:58', '2025-10-08 14:31:58'),
(3, 27, NULL, 'aberta', 'Manifestação recebida e registrada no sistema.', NULL, '2025-10-08 14:35:51', '127.0.0.1', '2025-10-08 14:35:51', '2025-10-08 14:35:51'),
(4, 28, NULL, 'aberta', 'Manifestação recebida e registrada no sistema.', NULL, '2025-10-08 14:55:31', '127.0.0.1', '2025-10-08 14:55:31', '2025-10-08 14:55:31'),
(5, 29, NULL, 'aberta', 'Manifestação recebida e registrada no sistema.', NULL, '2025-10-08 15:04:42', NULL, '2025-10-08 15:04:42', '2025-10-08 15:04:42'),
(6, 30, NULL, 'aberta', 'Manifestação recebida e registrada no sistema.', NULL, '2025-10-08 16:07:04', '127.0.0.1', '2025-10-08 16:07:04', '2025-10-08 16:07:04'),
(7, 31, NULL, 'aberta', 'Manifestação recebida e registrada no sistema.', NULL, '2025-10-08 16:22:51', '127.0.0.1', '2025-10-08 16:22:51', '2025-10-08 16:22:51'),
(8, 32, NULL, 'aberta', 'Manifestação recebida e registrada no sistema.', NULL, '2025-10-08 16:41:51', '127.0.0.1', '2025-10-08 16:41:51', '2025-10-08 16:41:51'),
(9, 33, NULL, 'aberta', 'Manifestação recebida e registrada no sistema.', NULL, '2025-10-08 16:54:07', '127.0.0.1', '2025-10-08 16:54:07', '2025-10-08 16:54:07'),
(10, 35, NULL, 'aberta', 'Manifestação recebida e registrada no sistema.', NULL, '2025-10-08 17:09:53', '127.0.0.1', '2025-10-08 17:09:53', '2025-10-08 17:09:53'),
(11, 36, NULL, 'aberta', 'Manifestação recebida e registrada no sistema.', NULL, '2025-10-08 18:21:17', '127.0.0.1', '2025-10-08 18:21:17', '2025-10-08 18:21:17'),
(12, 37, NULL, 'aberta', 'Manifestação recebida e registrada no sistema.', NULL, '2025-10-08 18:48:02', '127.0.0.1', '2025-10-08 18:48:02', '2025-10-08 18:48:02'),
(13, 34, 11, 'reaberta', 'Teste de alteração via script', NULL, '2025-10-09 17:04:04', NULL, '2025-10-09 17:04:04', '2025-10-09 17:04:04'),
(14, 38, NULL, 'aberta', 'Manifestação recebida e registrada no sistema.', NULL, '2025-10-09 17:15:49', '127.0.0.1', '2025-10-09 17:15:49', '2025-10-09 17:15:49'),
(15, 34, 11, 'em_analise_inicial', 'Resposta fornecida: Em análise', NULL, '2025-10-09 17:32:17', NULL, '2025-10-09 17:32:17', '2025-10-09 17:32:17'),
(16, 34, 11, 'aguardando_informacoes_complementares', 'Resposta fornecida: Estamos tratando do assunto', NULL, '2025-10-09 17:35:25', NULL, '2025-10-09 17:35:25', '2025-10-09 17:35:25'),
(17, 34, 11, 'em_analise_inicial', 'Resposta fornecida: Em analise', NULL, '2025-10-09 17:36:20', NULL, '2025-10-09 17:36:20', '2025-10-09 17:36:20'),
(18, 34, 11, 'em_investigacao', 'Resposta fornecida: Estamos investigando', NULL, '2025-10-09 18:16:53', NULL, '2025-10-09 18:16:53', '2025-10-09 18:16:53'),
(19, 39, NULL, 'aberta', 'Manifestação registrada no sistema', NULL, '2025-10-16 16:17:01', NULL, '2025-10-16 16:17:01', '2025-10-16 16:17:01'),
(20, 40, NULL, 'aberta', 'Manifestação registrada no sistema', NULL, '2025-10-16 18:49:29', NULL, '2025-10-16 18:49:29', '2025-10-16 18:49:29'),
(21, 34, 32, 'em_investigacao', 'Em Análise - Em Análise | Observações: Em Análise', NULL, '2025-10-17 17:39:20', NULL, '2025-10-17 17:39:20', '2025-10-17 17:39:20'),
(22, 34, 32, 'em_analise', 'Status alterado de \'em_investigacao\' para \'em_analise\'', NULL, '2025-10-17 17:54:36', '127.0.0.1', '2025-10-17 17:54:36', '2025-10-17 17:54:36'),
(23, 34, 32, 'em_analise', 'Resposta enviada pelo ouvidor', NULL, '2025-10-17 18:43:49', NULL, '2025-10-17 18:43:49', '2025-10-17 18:43:49');

-- --------------------------------------------------------

--
-- Estrutura para tabela `paginas_conteudo`
--

CREATE TABLE `paginas_conteudo` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `slug` varchar(255) NOT NULL,
  `titulo` varchar(255) NOT NULL,
  `descricao` text DEFAULT NULL,
  `conteudo` longtext NOT NULL,
  `configuracoes` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`configuracoes`)),
  `ativo` tinyint(1) NOT NULL DEFAULT 1,
  `ordem` int(11) NOT NULL DEFAULT 0,
  `template` varchar(255) NOT NULL DEFAULT 'default',
  `seo` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`seo`)),
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `paginas_conteudo`
--

INSERT INTO `paginas_conteudo` (`id`, `slug`, `titulo`, `descricao`, `conteudo`, `configuracoes`, `ativo`, `ordem`, `template`, `seo`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 'historia', 'História da Câmara Municipal', 'Conheça a trajetória e evolução da nossa Câmara Municipal ao longo dos anos.', '<div class=\"historia-content\">\n                    <h2>Nossa História</h2>\n                    <p>A Câmara Municipal tem uma rica história de representação democrática e serviço à comunidade. Desde sua fundação, tem sido o centro das decisões legislativas que moldam o desenvolvimento de nossa cidade.</p>\n                    \n                    <h3>Fundação e Primeiros Anos</h3>\n                    <p>Estabelecida com o objetivo de representar os interesses da população local, nossa Câmara Municipal iniciou suas atividades focada na criação de leis que promovessem o bem-estar social e o desenvolvimento econômico sustentável.</p>\n                    \n                    <h3>Marcos Importantes</h3>\n                    <ul>\n                        <li>Criação das primeiras leis municipais</li>\n                        <li>Implementação de políticas públicas inovadoras</li>\n                        <li>Modernização dos processos legislativos</li>\n                        <li>Digitalização e transparência dos dados públicos</li>\n                    </ul>\n                    \n                    <h3>Evolução Institucional</h3>\n                    <p>Ao longo dos anos, a Câmara Municipal evoluiu constantemente, adaptando-se às necessidades da população e incorporando novas tecnologias para melhor servir aos cidadãos.</p>\n                </div>', NULL, 1, 1, 'default', '{\"title\":\"Hist\\u00f3ria da C\\u00e2mara Municipal - Conhe\\u00e7a Nossa Trajet\\u00f3ria\",\"description\":\"Descubra a rica hist\\u00f3ria da C\\u00e2mara Municipal, seus marcos importantes e evolu\\u00e7\\u00e3o institucional ao longo dos anos.\",\"keywords\":\"hist\\u00f3ria, c\\u00e2mara municipal, trajet\\u00f3ria, evolu\\u00e7\\u00e3o, marcos hist\\u00f3ricos\"}', '2025-09-26 07:52:04', '2025-09-26 07:52:04', NULL),
(2, 'estrutura', 'Estrutura Organizacional', 'Conheça a organização institucional e a estrutura administrativa da Câmara Municipal.', '<div class=\"estrutura-content\">\n                    <h2>Estrutura Organizacional</h2>\n                    <p>A Câmara Municipal está organizada de forma a garantir eficiência, transparência e representatividade em todas as suas atividades legislativas e administrativas.</p>\n                    \n                    <h3>Mesa Diretora</h3>\n                    <p>Responsável pela direção dos trabalhos legislativos e pela administração da Câmara Municipal.</p>\n                    <ul>\n                        <li>Presidente da Câmara</li>\n                        <li>Vice-Presidente</li>\n                        <li>1º Secretário</li>\n                        <li>2º Secretário</li>\n                    </ul>\n                    \n                    <h3>Comissões Permanentes</h3>\n                    <p>Órgãos técnicos especializados que analisam as matérias de sua competência:</p>\n                    <ul>\n                        <li>Comissão de Constituição, Justiça e Redação</li>\n                        <li>Comissão de Finanças e Orçamento</li>\n                        <li>Comissão de Obras, Serviços Públicos e Meio Ambiente</li>\n                        <li>Comissão de Educação, Cultura e Assistência Social</li>\n                    </ul>\n                    \n                    <h3>Estrutura Administrativa</h3>\n                    <p>Setor responsável pelo apoio técnico e administrativo às atividades legislativas:</p>\n                    <ul>\n                        <li>Secretaria Geral</li>\n                        <li>Departamento Legislativo</li>\n                        <li>Departamento Administrativo</li>\n                        <li>Assessoria Jurídica</li>\n                        <li>Departamento de Comunicação</li>\n                    </ul>\n                </div>', NULL, 1, 2, 'default', '{\"title\":\"Estrutura Organizacional - C\\u00e2mara Municipal\",\"description\":\"Conhe\\u00e7a a organiza\\u00e7\\u00e3o institucional, mesa diretora, comiss\\u00f5es e estrutura administrativa da C\\u00e2mara Municipal.\",\"keywords\":\"estrutura, organiza\\u00e7\\u00e3o, mesa diretora, comiss\\u00f5es, administra\\u00e7\\u00e3o\"}', '2025-09-26 07:52:04', '2025-09-26 07:52:04', NULL),
(3, 'regimento', 'Regimento Interno', 'Consulte as normas internas que regem o funcionamento da Câmara Municipal.', '<div class=\"regimento-content\">\n                    <h2>Regimento Interno</h2>\n                    <p>O Regimento Interno estabelece as normas e procedimentos que regem o funcionamento da Câmara Municipal, garantindo ordem, transparência e eficiência nos trabalhos legislativos.</p>\n                    \n                    <h3>Disposições Gerais</h3>\n                    <p>O Regimento Interno da Câmara Municipal disciplina a organização, a direção dos trabalhos, a ordem dos debates e o processo de votação, bem como a polícia interna da Casa.</p>\n                    \n                    <h3>Principais Capítulos</h3>\n                    <ul>\n                        <li><strong>Capítulo I:</strong> Da Câmara Municipal e suas atribuições</li>\n                        <li><strong>Capítulo II:</strong> Da Mesa Diretora</li>\n                        <li><strong>Capítulo III:</strong> Das Comissões</li>\n                        <li><strong>Capítulo IV:</strong> Das Sessões</li>\n                        <li><strong>Capítulo V:</strong> Dos Projetos e Proposições</li>\n                        <li><strong>Capítulo VI:</strong> Da Votação</li>\n                        <li><strong>Capítulo VII:</strong> Da Disciplina e Polícia Interna</li>\n                    </ul>\n                    \n                    <h3>Sessões Ordinárias</h3>\n                    <p>As sessões ordinárias realizam-se conforme calendário estabelecido, seguindo a seguinte ordem:</p>\n                    <ol>\n                        <li>Abertura da sessão</li>\n                        <li>Verificação de presença</li>\n                        <li>Leitura da ata da sessão anterior</li>\n                        <li>Expediente</li>\n                        <li>Ordem do dia</li>\n                        <li>Explicações pessoais</li>\n                        <li>Encerramento</li>\n                    </ol>\n                    \n                    <h3>Acesso ao Regimento Completo</h3>\n                    <p>O texto completo do Regimento Interno está disponível para consulta pública e pode ser acessado através da Secretaria da Câmara ou solicitado via Lei de Acesso à Informação.</p>\n                </div>', NULL, 1, 3, 'default', '{\"title\":\"Regimento Interno - Normas da C\\u00e2mara Municipal\",\"description\":\"Consulte o regimento interno com as normas e procedimentos que regem o funcionamento da C\\u00e2mara Municipal.\",\"keywords\":\"regimento interno, normas, procedimentos, funcionamento, legislativo\"}', '2025-09-26 07:52:04', '2025-09-26 07:52:04', NULL),
(4, 'missao', 'Missão, Visão e Valores', 'Conheça os princípios fundamentais que orientam as ações da Câmara Municipal.', '<div class=\"missao-content\">\n                    <h2>Nossos Princípios Institucionais</h2>\n                    <p>A Câmara Municipal pauta suas ações em princípios sólidos que garantem uma atuação ética, transparente e comprometida com o bem-estar da população.</p>\n                    \n                    <div class=\"principio-box missao-box\">\n                        <h3>🎯 Nossa Missão</h3>\n                        <p>Exercer com excelência a função legislativa municipal, representando os interesses da população através da elaboração de leis justas e eficazes, fiscalizando o Poder Executivo e promovendo o desenvolvimento sustentável e a qualidade de vida dos cidadãos.</p>\n                    </div>\n                    \n                    <div class=\"principio-box visao-box\">\n                        <h3>🔭 Nossa Visão</h3>\n                        <p>Ser reconhecida como uma instituição legislativa moderna, transparente e eficiente, referência em participação democrática e inovação nos processos legislativos, contribuindo para o desenvolvimento de uma cidade próspera, justa e sustentável.</p>\n                    </div>\n                    \n                    <div class=\"principio-box valores-box\">\n                        <h3>⭐ Nossos Valores</h3>\n                        <ul>\n                            <li><strong>Transparência:</strong> Atuamos com clareza e abertura em todos os processos</li>\n                            <li><strong>Ética:</strong> Pautamos nossas ações pela integridade e honestidade</li>\n                            <li><strong>Responsabilidade:</strong> Assumimos o compromisso com o bem público</li>\n                            <li><strong>Participação:</strong> Valorizamos o envolvimento da sociedade nas decisões</li>\n                            <li><strong>Inovação:</strong> Buscamos constantemente melhorar nossos processos</li>\n                            <li><strong>Respeito:</strong> Tratamos todos com dignidade e consideração</li>\n                            <li><strong>Eficiência:</strong> Otimizamos recursos para maximizar resultados</li>\n                            <li><strong>Sustentabilidade:</strong> Promovemos o desenvolvimento responsável</li>\n                        </ul>\n                    </div>\n                    \n                    <h3>Compromisso com a Sociedade</h3>\n                    <p>Estes princípios orientam todas as nossas ações e decisões, garantindo que a Câmara Municipal cumpra seu papel constitucional de forma exemplar, sempre priorizando o interesse público e o bem-estar da comunidade.</p>\n                </div>', NULL, 1, 4, 'default', '{\"title\":\"Miss\\u00e3o, Vis\\u00e3o e Valores - C\\u00e2mara Municipal\",\"description\":\"Conhe\\u00e7a a miss\\u00e3o, vis\\u00e3o e valores que orientam as a\\u00e7\\u00f5es da C\\u00e2mara Municipal em prol da sociedade.\",\"keywords\":\"miss\\u00e3o, vis\\u00e3o, valores, princ\\u00edpios, \\u00e9tica, transpar\\u00eancia\"}', '2025-09-26 07:52:04', '2025-09-26 07:52:04', NULL),
(5, 'histria-de-exemplolandia', 'História do Município de Exemplolândia', 'História do Município de Exemplolândia', '<h2>🏞️ <strong>História e Geografia do Município de Exemplolândia</strong></h2><h3>🌅 <strong>História de Exemplolândia</strong></h3><p>O Município de <strong>Exemplolândia</strong> nasceu do espírito trabalhador e da união de seus primeiros habitantes, que chegaram à região no início do século XX em busca de terras férteis e novas oportunidades. Conta-se que o nome “Exemplolândia” foi escolhido por um grupo de colonos que desejavam fundar uma comunidade modelo — um <strong>exemplo</strong> de cooperação, progresso e harmonia entre os povos.</p><p>Os primeiros registros datam de <strong>1912</strong>, quando famílias vindas de várias regiões do país — sobretudo do interior de Minas Gerais e São Paulo — se estabeleceram às margens do <strong>Rio Esperança</strong>, atraídas pela abundância de água e pelas terras férteis. Com o passar dos anos, o pequeno povoado cresceu em torno de uma capela dedicada a <strong>São Benedito</strong>, santo padroeiro do município.</p><p>Durante a década de <strong>1940</strong>, Exemplolândia tornou-se um importante ponto comercial da região, graças à produção de café, milho e leite. Em <strong>1955</strong>, foi oficialmente elevada à categoria de município, emancipando-se do antigo distrito de Aurora das Veredas. Desde então, o município tem se destacado pela agricultura diversificada, pela hospitalidade de seu povo e pelo forte compromisso com a educação e o meio ambiente.</p><p>Hoje, Exemplolândia é reconhecida como uma cidade acolhedora, com qualidade de vida exemplar e um patrimônio cultural que mescla tradição e modernidade. Seu brasão, símbolo de orgulho municipal, representa a força do trabalho, a fertilidade da terra e a fé que une seus cidadãos.</p><p><br></p><h3>🌎 <strong>Geografia do Município de Exemplolândia</strong></h3><p>Exemplolândia está situada no <strong>centro-sul do estado de [coloque o estado fictício ou real, se desejar]</strong>, ocupando uma área aproximada de <strong>420 km²</strong>. O território é caracterizado por <strong>colinas suaves</strong>, <strong>vales férteis</strong> e uma <strong>vegetação de transição entre o cerrado e a mata atlântica</strong>, formando paisagens de rara beleza.</p><p>O município é banhado por dois importantes cursos d’água — o <strong>Rio Esperança</strong> e o <strong>Córrego das Flores</strong> — que, além de embelezarem a região, são fundamentais para o abastecimento e a irrigação agrícola. O clima predominante é o <strong>tropical de altitude</strong>, com verões chuvosos e invernos amenos e secos, apresentando temperatura média anual de <strong>21 °C</strong>.</p><p>As atividades econômicas principais são a <strong>agricultura familiar</strong>, com destaque para o cultivo de milho, café, soja e hortaliças, e a <strong>pecuária leiteira</strong>, além de um setor de <strong>turismo rural</strong> em expansão. A região também abriga pequenas indústrias de laticínios, móveis e produtos artesanais.</p><p>O município faz divisa com:</p><ul><li><strong>Norte:</strong> Santa Esperança</li><li><strong>Sul:</strong> Vale Verde</li><li><strong>Leste:</strong> Nova Harmonia</li><li><strong>Oeste:</strong> Campo Sereno</li></ul><p>A sede municipal está localizada a <strong>780 metros de altitude</strong>, oferecendo belas vistas panorâmicas da região. Entre seus pontos turísticos destacam-se o <strong>Mirante do Sol Dourado</strong>, a <strong>Cachoeira da Amizade</strong>, o <strong>Museu Histórico Municipal</strong> e a tradicional <strong>Feira da Colheita</strong>, realizada anualmente no mês de julho.</p><p><br></p><h3>🌻 <strong>Identidade e Orgulho</strong></h3><p>Mais que um nome, <strong>Exemplolândia</strong> representa o ideal de uma comunidade que valoriza o trabalho, a educação e o respeito à natureza. Seus moradores têm orgulho de preservar as tradições e, ao mesmo tempo, investir em inovação e desenvolvimento sustentável.</p><p>Com suas ruas arborizadas, praças bem cuidadas e um povo acolhedor, o município é, de fato, um <strong>exemplo de prosperidade e união</strong> — fiel ao seu nome e à sua história.</p>', NULL, 1, 1, 'default', '{\"title\":\"Hist\\u00f3ria e Geografia de Exemplol\\u00e2ndia \\u2013 Cultura, Natureza e Desenvolvimento do Munic\\u00edpio\",\"description\":\"Descubra a hist\\u00f3ria e a geografia de Exemplol\\u00e2ndia, um munic\\u00edpio acolhedor conhecido pela agricultura, belezas naturais e tradi\\u00e7\\u00e3o cultural. Saiba tudo sobre sua origem, clima, rios, economia e pontos tur\\u00edsticos.\",\"keywords\":\"Exemplol\\u00e2ndia, hist\\u00f3ria de Exemplol\\u00e2ndia, geografia de Exemplol\\u00e2ndia, munic\\u00edpio de Exemplol\\u00e2ndia, turismo, cultura, economia, clima, natureza\"}', '2025-10-05 10:19:42', '2025-10-05 10:19:42', NULL);

-- --------------------------------------------------------

--
-- Estrutura para tabela `password_reset_tokens`
--

CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) NOT NULL,
  `token` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `permissions`
--

CREATE TABLE `permissions` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `display_name` varchar(100) DEFAULT NULL COMMENT 'Nome para exibição (ex: Criar Notícias)',
  `description` text DEFAULT NULL COMMENT 'Descrição detalhada da permissão',
  `module` varchar(50) DEFAULT NULL COMMENT 'Módulo da permissão (ex: noticias, usuarios, esic)',
  `action` varchar(20) DEFAULT NULL COMMENT 'Ação da permissão (view, create, edit, delete, manage)',
  `is_system` tinyint(1) NOT NULL DEFAULT 0 COMMENT 'Permissão do sistema (não pode ser excluída)',
  `is_active` tinyint(1) NOT NULL DEFAULT 1 COMMENT 'Permissão ativa/inativa',
  `priority` int(11) NOT NULL DEFAULT 0 COMMENT 'Prioridade para ordenação dentro do módulo',
  `guard_name` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `permissions`
--

INSERT INTO `permissions` (`id`, `name`, `display_name`, `description`, `module`, `action`, `is_system`, `is_active`, `priority`, `guard_name`, `created_at`, `updated_at`) VALUES
(11, 'esic.view', NULL, NULL, NULL, NULL, 0, 1, 0, 'web', '2025-09-28 11:07:19', '2025-09-28 11:07:19'),
(12, 'esic.respond', NULL, NULL, NULL, NULL, 0, 1, 0, 'web', '2025-09-28 11:07:19', '2025-09-28 11:07:19'),
(13, 'esic.manage', NULL, NULL, NULL, NULL, 0, 1, 0, 'web', '2025-09-28 11:07:19', '2025-09-28 11:07:19'),
(14, 'ouvidoria.view', NULL, NULL, NULL, NULL, 0, 1, 0, 'web', '2025-09-28 11:07:19', '2025-09-28 11:07:19'),
(15, 'ouvidoria.respond', NULL, NULL, NULL, NULL, 0, 1, 0, 'web', '2025-09-28 11:07:19', '2025-09-28 11:07:19'),
(16, 'ouvidoria.manage', NULL, NULL, NULL, NULL, 0, 1, 0, 'web', '2025-09-28 11:07:19', '2025-09-28 11:07:19'),
(17, 'legislacao.view', NULL, NULL, NULL, NULL, 0, 1, 0, 'web', '2025-09-28 11:07:20', '2025-09-28 11:07:20'),
(18, 'legislacao.create', NULL, NULL, NULL, NULL, 0, 1, 0, 'web', '2025-09-28 11:07:20', '2025-09-28 11:07:20'),
(19, 'legislacao.edit', NULL, NULL, NULL, NULL, 0, 1, 0, 'web', '2025-09-28 11:07:20', '2025-09-28 11:07:20'),
(20, 'legislacao.approve', NULL, NULL, NULL, NULL, 0, 1, 0, 'web', '2025-09-28 11:07:20', '2025-09-28 11:07:20'),
(29, 'protocolo.view', NULL, NULL, NULL, NULL, 0, 1, 0, 'web', '2025-09-28 11:07:20', '2025-09-28 11:07:20'),
(30, 'protocolo.create', NULL, NULL, NULL, NULL, 0, 1, 0, 'web', '2025-09-28 11:07:20', '2025-09-28 11:07:20'),
(31, 'protocolo.manage', NULL, NULL, NULL, NULL, 0, 1, 0, 'web', '2025-09-28 11:07:20', '2025-09-28 11:07:20'),
(32, 'admin.dashboard', NULL, NULL, NULL, NULL, 0, 1, 0, 'web', '2025-09-28 11:07:20', '2025-09-28 11:07:20'),
(33, 'admin.config', NULL, NULL, NULL, NULL, 0, 1, 0, 'web', '2025-09-28 11:07:20', '2025-09-28 11:07:20'),
(34, 'admin.logs', NULL, NULL, NULL, NULL, 0, 1, 0, 'web', '2025-09-28 11:07:20', '2025-09-28 11:07:20'),
(35, 'system.roles', NULL, NULL, NULL, NULL, 0, 1, 0, 'web', '2025-09-28 11:07:20', '2025-09-28 11:07:20'),
(36, 'system.permissions', NULL, NULL, NULL, NULL, 0, 1, 0, 'web', '2025-09-28 11:07:20', '2025-09-28 11:07:20'),
(37, 'usuarios.listar', NULL, NULL, NULL, NULL, 0, 1, 0, 'web', '2025-09-28 12:17:22', '2025-09-28 12:17:22'),
(38, 'usuarios.criar', NULL, NULL, NULL, NULL, 0, 1, 0, 'web', '2025-09-28 12:17:22', '2025-09-28 12:17:22'),
(39, 'usuarios.editar', NULL, NULL, NULL, NULL, 0, 1, 0, 'web', '2025-09-28 12:17:22', '2025-09-28 12:17:22'),
(40, 'usuarios.excluir', NULL, NULL, NULL, NULL, 0, 1, 0, 'web', '2025-09-28 12:17:22', '2025-09-28 12:17:22'),
(41, 'usuarios.impersonificar', NULL, NULL, NULL, NULL, 0, 1, 0, 'web', '2025-09-28 12:17:22', '2025-09-28 12:17:22'),
(42, 'usuarios.gerenciar_roles', NULL, NULL, NULL, NULL, 0, 1, 0, 'web', '2025-09-28 12:17:22', '2025-09-28 12:17:22'),
(43, 'roles.listar', NULL, NULL, NULL, NULL, 0, 1, 0, 'web', '2025-09-28 12:17:22', '2025-09-28 12:17:22'),
(44, 'roles.criar', NULL, NULL, NULL, NULL, 0, 1, 0, 'web', '2025-09-28 12:17:22', '2025-09-28 12:17:22'),
(45, 'roles.editar', NULL, NULL, NULL, NULL, 0, 1, 0, 'web', '2025-09-28 12:17:22', '2025-09-28 12:17:22'),
(46, 'roles.excluir', NULL, NULL, NULL, NULL, 0, 1, 0, 'web', '2025-09-28 12:17:22', '2025-09-28 12:17:22'),
(47, 'permissoes.listar', NULL, NULL, NULL, NULL, 0, 1, 0, 'web', '2025-09-28 12:17:22', '2025-09-28 12:17:22'),
(48, 'permissoes.criar', NULL, NULL, NULL, NULL, 0, 1, 0, 'web', '2025-09-28 12:17:22', '2025-09-28 12:17:22'),
(49, 'permissoes.editar', NULL, NULL, NULL, NULL, 0, 1, 0, 'web', '2025-09-28 12:17:22', '2025-09-28 12:17:22'),
(50, 'permissoes.excluir', NULL, NULL, NULL, NULL, 0, 1, 0, 'web', '2025-09-28 12:17:22', '2025-09-28 12:17:22'),
(51, 'vereadores.listar', NULL, NULL, NULL, NULL, 0, 1, 0, 'web', '2025-09-28 12:17:22', '2025-09-28 12:17:22'),
(52, 'vereadores.criar', NULL, NULL, NULL, NULL, 0, 1, 0, 'web', '2025-09-28 12:17:22', '2025-09-28 12:17:22'),
(53, 'vereadores.editar', NULL, NULL, NULL, NULL, 0, 1, 0, 'web', '2025-09-28 12:17:22', '2025-09-28 12:17:22'),
(54, 'vereadores.excluir', NULL, NULL, NULL, NULL, 0, 1, 0, 'web', '2025-09-28 12:17:22', '2025-09-28 12:17:22'),
(55, 'noticias.listar', NULL, NULL, NULL, NULL, 0, 1, 0, 'web', '2025-09-28 12:17:22', '2025-09-28 12:17:22'),
(56, 'noticias.criar', NULL, NULL, NULL, NULL, 0, 1, 0, 'web', '2025-09-28 12:17:22', '2025-09-28 12:17:22'),
(57, 'noticias.editar', NULL, NULL, NULL, NULL, 0, 1, 0, 'web', '2025-09-28 12:17:22', '2025-09-28 12:17:22'),
(58, 'noticias.excluir', NULL, NULL, NULL, NULL, 0, 1, 0, 'web', '2025-09-28 12:17:22', '2025-09-28 12:17:22'),
(59, 'noticias.publicar', NULL, NULL, NULL, NULL, 0, 1, 0, 'web', '2025-09-28 12:17:22', '2025-09-28 12:17:22'),
(60, 'sessoes.listar', NULL, NULL, NULL, NULL, 0, 1, 0, 'web', '2025-09-28 12:17:22', '2025-09-28 12:17:22'),
(61, 'sessoes.criar', NULL, NULL, NULL, NULL, 0, 1, 0, 'web', '2025-09-28 12:17:22', '2025-09-28 12:17:22'),
(62, 'sessoes.editar', NULL, NULL, NULL, NULL, 0, 1, 0, 'web', '2025-09-28 12:17:22', '2025-09-28 12:17:22'),
(63, 'sessoes.excluir', NULL, NULL, NULL, NULL, 0, 1, 0, 'web', '2025-09-28 12:17:22', '2025-09-28 12:17:22'),
(64, 'documentos.listar', NULL, NULL, NULL, NULL, 0, 1, 0, 'web', '2025-09-28 12:17:22', '2025-09-28 12:17:22'),
(65, 'documentos.criar', NULL, NULL, NULL, NULL, 0, 1, 0, 'web', '2025-09-28 12:17:23', '2025-09-28 12:17:23'),
(66, 'documentos.editar', NULL, NULL, NULL, NULL, 0, 1, 0, 'web', '2025-09-28 12:17:23', '2025-09-28 12:17:23'),
(67, 'documentos.excluir', NULL, NULL, NULL, NULL, 0, 1, 0, 'web', '2025-09-28 12:17:23', '2025-09-28 12:17:23'),
(68, 'transparencia.listar', NULL, NULL, NULL, NULL, 0, 1, 0, 'web', '2025-09-28 12:17:23', '2025-09-28 12:17:23'),
(69, 'transparencia.criar', NULL, NULL, NULL, NULL, 0, 1, 0, 'web', '2025-09-28 12:17:23', '2025-09-28 12:17:23'),
(70, 'transparencia.editar', NULL, NULL, NULL, NULL, 0, 1, 0, 'web', '2025-09-28 12:17:23', '2025-09-28 12:17:23'),
(71, 'transparencia.excluir', NULL, NULL, NULL, NULL, 0, 1, 0, 'web', '2025-09-28 12:17:23', '2025-09-28 12:17:23'),
(72, 'configuracoes.visualizar', NULL, NULL, NULL, NULL, 0, 1, 0, 'web', '2025-09-28 12:17:23', '2025-09-28 12:17:23'),
(73, 'configuracoes.editar', NULL, NULL, NULL, NULL, 0, 1, 0, 'web', '2025-09-28 12:17:23', '2025-09-28 12:17:23'),
(74, 'dashboard.acessar', NULL, NULL, NULL, NULL, 0, 1, 0, 'web', '2025-09-28 12:17:23', '2025-09-28 12:17:23'),
(75, 'usuarios.visualizar', NULL, NULL, NULL, NULL, 0, 1, 0, 'web', '2025-09-30 20:32:40', '2025-09-30 20:32:40'),
(76, 'usuarios.gerenciar', NULL, NULL, NULL, NULL, 0, 1, 0, 'web', '2025-09-30 20:32:41', '2025-09-30 20:32:41'),
(77, 'admin.acesso', NULL, NULL, NULL, NULL, 0, 1, 0, 'web', '2025-09-30 20:32:41', '2025-09-30 20:32:41'),
(78, 'admin.usuarios', NULL, NULL, NULL, NULL, 0, 1, 0, 'web', '2025-09-30 20:32:41', '2025-09-30 20:32:41'),
(79, 'admin.configuracoes', NULL, NULL, NULL, NULL, 0, 1, 0, 'web', '2025-09-30 20:32:41', '2025-09-30 20:32:41'),
(80, 'admin.relatorios', NULL, NULL, NULL, NULL, 0, 1, 0, 'web', '2025-09-30 20:32:41', '2025-09-30 20:32:41'),
(81, 'permissoes.visualizar', NULL, NULL, NULL, NULL, 0, 1, 0, 'web', '2025-09-30 20:32:42', '2025-09-30 20:32:42'),
(82, 'permissoes.gerenciar', NULL, NULL, NULL, NULL, 0, 1, 0, 'web', '2025-09-30 20:32:42', '2025-09-30 20:32:42'),
(83, 'roles.visualizar', NULL, NULL, NULL, NULL, 0, 1, 0, 'web', '2025-09-30 20:32:42', '2025-09-30 20:32:42'),
(84, 'roles.gerenciar', NULL, NULL, NULL, NULL, 0, 1, 0, 'web', '2025-09-30 20:32:42', '2025-09-30 20:32:42'),
(85, 'relatorios.visualizar', 'Visualizar relatórios', 'Visualizar relatórios', NULL, NULL, 0, 1, 0, 'web', '2025-09-30 20:35:31', '2025-09-30 20:35:31'),
(86, 'relatorios.gerar', 'Gerar relatórios', 'Gerar relatórios', NULL, NULL, 0, 1, 0, 'web', '2025-09-30 20:35:31', '2025-09-30 20:35:31'),
(87, 'noticias.visualizar', 'Visualizar notícias', 'Visualizar notícias', NULL, NULL, 0, 1, 0, 'web', '2025-09-30 20:35:31', '2025-09-30 20:35:31'),
(88, 'eventos.visualizar', 'Visualizar eventos', 'Visualizar eventos', NULL, NULL, 0, 1, 0, 'web', '2025-09-30 20:35:31', '2025-09-30 20:35:31'),
(89, 'eventos.criar', 'Criar eventos', 'Criar eventos', NULL, NULL, 0, 1, 0, 'web', '2025-09-30 20:35:31', '2025-09-30 20:35:31'),
(90, 'eventos.editar', 'Editar eventos', 'Editar eventos', NULL, NULL, 0, 1, 0, 'web', '2025-09-30 20:35:31', '2025-09-30 20:35:31'),
(91, 'eventos.excluir', 'Excluir eventos', 'Excluir eventos', NULL, NULL, 0, 1, 0, 'web', '2025-09-30 20:35:31', '2025-09-30 20:35:31'),
(92, 'leis.visualizar', 'Visualizar leis', 'Visualizar leis', NULL, NULL, 0, 1, 0, 'web', '2025-09-30 20:35:31', '2025-09-30 20:35:31'),
(93, 'leis.criar', 'Criar leis', 'Criar leis', NULL, NULL, 0, 1, 0, 'web', '2025-09-30 20:35:31', '2025-09-30 20:35:31'),
(94, 'leis.editar', 'Editar leis', 'Editar leis', NULL, NULL, 0, 1, 0, 'web', '2025-09-30 20:35:31', '2025-09-30 20:35:31'),
(95, 'leis.excluir', 'Excluir leis', 'Excluir leis', NULL, NULL, 0, 1, 0, 'web', '2025-09-30 20:35:31', '2025-09-30 20:35:31'),
(96, 'projetos_lei.visualizar', 'Visualizar projetos de lei', 'Visualizar projetos de lei', NULL, NULL, 0, 1, 0, 'web', '2025-09-30 20:35:31', '2025-09-30 20:35:31'),
(97, 'projetos_lei.criar', 'Criar projetos de lei', 'Criar projetos de lei', NULL, NULL, 0, 1, 0, 'web', '2025-09-30 20:35:31', '2025-09-30 20:35:31'),
(98, 'projetos_lei.editar', 'Editar projetos de lei', 'Editar projetos de lei', NULL, NULL, 0, 1, 0, 'web', '2025-09-30 20:35:31', '2025-09-30 20:35:31'),
(99, 'projetos_lei.excluir', 'Excluir projetos de lei', 'Excluir projetos de lei', NULL, NULL, 0, 1, 0, 'web', '2025-09-30 20:35:31', '2025-09-30 20:35:31'),
(100, 'vereadores.visualizar', 'Visualizar vereadores', 'Visualizar vereadores', NULL, NULL, 0, 1, 0, 'web', '2025-09-30 20:35:31', '2025-09-30 20:35:31'),
(101, 'sessoes.visualizar', 'Visualizar sessões', 'Visualizar sessões', NULL, NULL, 0, 1, 0, 'web', '2025-09-30 20:35:31', '2025-09-30 20:35:31'),
(102, 'contratos.visualizar', 'Visualizar contratos', 'Visualizar contratos', NULL, NULL, 0, 1, 0, 'web', '2025-09-30 20:35:31', '2025-09-30 20:35:31'),
(103, 'contratos.criar', 'Criar contratos', 'Criar contratos', NULL, NULL, 0, 1, 0, 'web', '2025-09-30 20:35:31', '2025-09-30 20:35:31'),
(104, 'contratos.editar', 'Editar contratos', 'Editar contratos', NULL, NULL, 0, 1, 0, 'web', '2025-09-30 20:35:31', '2025-09-30 20:35:31'),
(105, 'contratos.excluir', 'Excluir contratos', 'Excluir contratos', NULL, NULL, 0, 1, 0, 'web', '2025-09-30 20:35:32', '2025-09-30 20:35:32'),
(106, 'licitacoes.visualizar', 'Visualizar licitações', 'Visualizar licitações', NULL, NULL, 0, 1, 0, 'web', '2025-09-30 20:35:32', '2025-09-30 20:35:32'),
(107, 'licitacoes.criar', 'Criar licitações', 'Criar licitações', NULL, NULL, 0, 1, 0, 'web', '2025-09-30 20:35:32', '2025-09-30 20:35:32'),
(108, 'licitacoes.editar', 'Editar licitações', 'Editar licitações', NULL, NULL, 0, 1, 0, 'web', '2025-09-30 20:35:32', '2025-09-30 20:35:32'),
(109, 'licitacoes.excluir', 'Excluir licitações', 'Excluir licitações', NULL, NULL, 0, 1, 0, 'web', '2025-09-30 20:35:32', '2025-09-30 20:35:32'),
(110, 'receitas.visualizar', 'Visualizar receitas', 'Visualizar receitas', NULL, NULL, 0, 1, 0, 'web', '2025-09-30 20:35:32', '2025-09-30 20:35:32'),
(111, 'receitas.criar', 'Criar receitas', 'Criar receitas', NULL, NULL, 0, 1, 0, 'web', '2025-09-30 20:35:32', '2025-09-30 20:35:32'),
(112, 'receitas.editar', 'Editar receitas', 'Editar receitas', NULL, NULL, 0, 1, 0, 'web', '2025-09-30 20:35:32', '2025-09-30 20:35:32'),
(113, 'receitas.excluir', 'Excluir receitas', 'Excluir receitas', NULL, NULL, 0, 1, 0, 'web', '2025-09-30 20:35:32', '2025-09-30 20:35:32'),
(114, 'despesas.visualizar', 'Visualizar despesas', 'Visualizar despesas', NULL, NULL, 0, 1, 0, 'web', '2025-09-30 20:35:32', '2025-09-30 20:35:32'),
(115, 'despesas.criar', 'Criar despesas', 'Criar despesas', NULL, NULL, 0, 1, 0, 'web', '2025-09-30 20:35:32', '2025-09-30 20:35:32'),
(116, 'despesas.editar', 'Editar despesas', 'Editar despesas', NULL, NULL, 0, 1, 0, 'web', '2025-09-30 20:35:32', '2025-09-30 20:35:32'),
(117, 'despesas.excluir', 'Excluir despesas', 'Excluir despesas', NULL, NULL, 0, 1, 0, 'web', '2025-09-30 20:35:32', '2025-09-30 20:35:32'),
(118, 'esic.visualizar', 'Visualizar solicitações ESIC', 'Visualizar solicitações ESIC', NULL, NULL, 0, 1, 0, 'web', '2025-09-30 20:35:32', '2025-09-30 20:35:32'),
(119, 'esic.responder', 'Responder solicitações ESIC', 'Responder solicitações ESIC', NULL, NULL, 0, 1, 0, 'web', '2025-09-30 20:35:32', '2025-09-30 20:35:32'),
(120, 'esic.gerenciar', 'Gerenciar ESIC', 'Gerenciar ESIC', NULL, NULL, 0, 1, 0, 'web', '2025-09-30 20:35:32', '2025-09-30 20:35:32'),
(121, 'ouvidoria.visualizar', 'Visualizar ouvidoria', 'Visualizar ouvidoria', NULL, NULL, 0, 1, 0, 'web', '2025-09-30 20:35:32', '2025-09-30 20:35:32'),
(122, 'ouvidoria.responder', 'Responder ouvidoria', 'Responder ouvidoria', NULL, NULL, 0, 1, 0, 'web', '2025-09-30 20:35:32', '2025-09-30 20:35:32'),
(123, 'ouvidoria.gerenciar', 'Gerenciar ouvidoria', 'Gerenciar ouvidoria', NULL, NULL, 0, 1, 0, 'web', '2025-09-30 20:35:32', '2025-09-30 20:35:32'),
(124, 'sistema.backup', 'Fazer backup do sistema', 'Fazer backup do sistema', NULL, NULL, 0, 1, 0, 'web', '2025-09-30 20:35:32', '2025-09-30 20:35:32'),
(125, 'sistema.logs', 'Visualizar logs do sistema', 'Visualizar logs do sistema', NULL, NULL, 0, 1, 0, 'web', '2025-09-30 20:35:32', '2025-09-30 20:35:32'),
(126, 'sistema.manutencao', 'Modo manutenção', 'Modo manutenção', NULL, NULL, 0, 1, 0, 'web', '2025-09-30 20:35:32', '2025-09-30 20:35:32'),
(127, '*', 'Acesso total ao sistema', 'Acesso total ao sistema', NULL, NULL, 0, 1, 0, 'web', '2025-09-30 20:35:32', '2025-09-30 20:35:32'),
(128, 'admin.acesso', 'Acesso à área administrativa', 'Acesso à área administrativa', NULL, NULL, 0, 1, 0, '', '2025-09-30 20:37:28', '2025-09-30 20:37:28'),
(129, 'admin.dashboard', 'Acesso ao dashboard', 'Acesso ao dashboard', NULL, NULL, 0, 1, 0, '', '2025-09-30 20:37:28', '2025-09-30 20:37:28'),
(130, 'usuarios.visualizar', 'Visualizar usuários', 'Visualizar usuários', NULL, NULL, 0, 1, 0, '', '2025-09-30 20:37:28', '2025-09-30 20:37:28'),
(131, 'usuarios.impersonificar', 'Impersonificar usuários', 'Impersonificar usuários', NULL, NULL, 0, 1, 0, '', '2025-09-30 20:37:28', '2025-09-30 20:37:28'),
(132, 'admin.usuarios', 'Gerenciar usuários', 'Gerenciar usuários', NULL, NULL, 0, 1, 0, '', '2025-09-30 20:37:28', '2025-09-30 20:37:28'),
(133, '*', 'Acesso total', 'Acesso total', NULL, NULL, 0, 1, 0, '', '2025-09-30 20:37:28', '2025-09-30 20:37:28');

-- --------------------------------------------------------

--
-- Estrutura para tabela `permission_role`
--

CREATE TABLE `permission_role` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `role_id` bigint(20) UNSIGNED NOT NULL,
  `permission_id` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `permission_user`
--

CREATE TABLE `permission_user` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `permission_id` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `permission_user`
--

INSERT INTO `permission_user` (`id`, `user_id`, `permission_id`, `created_at`, `updated_at`) VALUES
(116, 11, 11, '2025-09-30 20:39:05', '2025-09-30 20:39:05'),
(117, 11, 12, '2025-09-30 20:39:05', '2025-09-30 20:39:05'),
(118, 11, 13, '2025-09-30 20:39:05', '2025-09-30 20:39:05'),
(119, 11, 14, '2025-09-30 20:39:05', '2025-09-30 20:39:05'),
(120, 11, 15, '2025-09-30 20:39:05', '2025-09-30 20:39:05'),
(121, 11, 16, '2025-09-30 20:39:05', '2025-09-30 20:39:05'),
(122, 11, 17, '2025-09-30 20:39:05', '2025-09-30 20:39:05'),
(123, 11, 18, '2025-09-30 20:39:05', '2025-09-30 20:39:05'),
(124, 11, 19, '2025-09-30 20:39:05', '2025-09-30 20:39:05'),
(125, 11, 20, '2025-09-30 20:39:05', '2025-09-30 20:39:05'),
(126, 11, 29, '2025-09-30 20:39:05', '2025-09-30 20:39:05'),
(127, 11, 30, '2025-09-30 20:39:05', '2025-09-30 20:39:05'),
(128, 11, 31, '2025-09-30 20:39:05', '2025-09-30 20:39:05'),
(129, 11, 32, '2025-09-30 20:39:05', '2025-09-30 20:39:05'),
(130, 11, 33, '2025-09-30 20:39:06', '2025-09-30 20:39:06'),
(131, 11, 34, '2025-09-30 20:39:06', '2025-09-30 20:39:06'),
(132, 11, 35, '2025-09-30 20:39:06', '2025-09-30 20:39:06'),
(133, 11, 36, '2025-09-30 20:39:06', '2025-09-30 20:39:06'),
(134, 11, 37, '2025-09-30 20:39:06', '2025-09-30 20:39:06'),
(135, 11, 38, '2025-09-30 20:39:06', '2025-09-30 20:39:06'),
(136, 11, 39, '2025-09-30 20:39:06', '2025-09-30 20:39:06'),
(137, 11, 40, '2025-09-30 20:39:06', '2025-09-30 20:39:06'),
(138, 11, 41, '2025-09-30 20:39:06', '2025-09-30 20:39:06'),
(139, 11, 42, '2025-09-30 20:39:06', '2025-09-30 20:39:06'),
(140, 11, 43, '2025-09-30 20:39:06', '2025-09-30 20:39:06'),
(141, 11, 44, '2025-09-30 20:39:06', '2025-09-30 20:39:06'),
(142, 11, 45, '2025-09-30 20:39:06', '2025-09-30 20:39:06'),
(143, 11, 46, '2025-09-30 20:39:06', '2025-09-30 20:39:06'),
(144, 11, 47, '2025-09-30 20:39:06', '2025-09-30 20:39:06'),
(145, 11, 48, '2025-09-30 20:39:06', '2025-09-30 20:39:06'),
(146, 11, 49, '2025-09-30 20:39:06', '2025-09-30 20:39:06'),
(147, 11, 50, '2025-09-30 20:39:06', '2025-09-30 20:39:06'),
(148, 11, 51, '2025-09-30 20:39:06', '2025-09-30 20:39:06'),
(149, 11, 52, '2025-09-30 20:39:06', '2025-09-30 20:39:06'),
(150, 11, 53, '2025-09-30 20:39:06', '2025-09-30 20:39:06'),
(151, 11, 54, '2025-09-30 20:39:06', '2025-09-30 20:39:06'),
(152, 11, 55, '2025-09-30 20:39:06', '2025-09-30 20:39:06'),
(153, 11, 56, '2025-09-30 20:39:06', '2025-09-30 20:39:06'),
(154, 11, 57, '2025-09-30 20:39:06', '2025-09-30 20:39:06'),
(155, 11, 58, '2025-09-30 20:39:06', '2025-09-30 20:39:06'),
(156, 11, 59, '2025-09-30 20:39:06', '2025-09-30 20:39:06'),
(157, 11, 60, '2025-09-30 20:39:06', '2025-09-30 20:39:06'),
(158, 11, 61, '2025-09-30 20:39:06', '2025-09-30 20:39:06'),
(159, 11, 62, '2025-09-30 20:39:06', '2025-09-30 20:39:06'),
(160, 11, 63, '2025-09-30 20:39:06', '2025-09-30 20:39:06'),
(161, 11, 64, '2025-09-30 20:39:06', '2025-09-30 20:39:06'),
(162, 11, 65, '2025-09-30 20:39:06', '2025-09-30 20:39:06'),
(163, 11, 66, '2025-09-30 20:39:06', '2025-09-30 20:39:06'),
(164, 11, 67, '2025-09-30 20:39:06', '2025-09-30 20:39:06'),
(165, 11, 68, '2025-09-30 20:39:06', '2025-09-30 20:39:06'),
(166, 11, 69, '2025-09-30 20:39:06', '2025-09-30 20:39:06'),
(167, 11, 70, '2025-09-30 20:39:06', '2025-09-30 20:39:06'),
(168, 11, 71, '2025-09-30 20:39:06', '2025-09-30 20:39:06'),
(169, 11, 72, '2025-09-30 20:39:06', '2025-09-30 20:39:06'),
(170, 11, 73, '2025-09-30 20:39:06', '2025-09-30 20:39:06'),
(171, 11, 74, '2025-09-30 20:39:06', '2025-09-30 20:39:06'),
(172, 11, 75, '2025-09-30 20:39:06', '2025-09-30 20:39:06'),
(173, 11, 76, '2025-09-30 20:39:06', '2025-09-30 20:39:06'),
(174, 11, 77, '2025-09-30 20:39:06', '2025-09-30 20:39:06'),
(175, 11, 78, '2025-09-30 20:39:06', '2025-09-30 20:39:06'),
(176, 11, 79, '2025-09-30 20:39:06', '2025-09-30 20:39:06'),
(177, 11, 80, '2025-09-30 20:39:06', '2025-09-30 20:39:06'),
(178, 11, 81, '2025-09-30 20:39:06', '2025-09-30 20:39:06'),
(179, 11, 82, '2025-09-30 20:39:06', '2025-09-30 20:39:06'),
(180, 11, 83, '2025-09-30 20:39:06', '2025-09-30 20:39:06'),
(181, 11, 84, '2025-09-30 20:39:06', '2025-09-30 20:39:06'),
(182, 11, 85, '2025-09-30 20:39:06', '2025-09-30 20:39:06'),
(183, 11, 86, '2025-09-30 20:39:06', '2025-09-30 20:39:06'),
(184, 11, 87, '2025-09-30 20:39:06', '2025-09-30 20:39:06'),
(185, 11, 88, '2025-09-30 20:39:06', '2025-09-30 20:39:06'),
(186, 11, 89, '2025-09-30 20:39:06', '2025-09-30 20:39:06'),
(187, 11, 90, '2025-09-30 20:39:06', '2025-09-30 20:39:06'),
(188, 11, 91, '2025-09-30 20:39:06', '2025-09-30 20:39:06'),
(189, 11, 92, '2025-09-30 20:39:06', '2025-09-30 20:39:06'),
(190, 11, 93, '2025-09-30 20:39:06', '2025-09-30 20:39:06'),
(191, 11, 94, '2025-09-30 20:39:06', '2025-09-30 20:39:06'),
(192, 11, 95, '2025-09-30 20:39:06', '2025-09-30 20:39:06'),
(193, 11, 96, '2025-09-30 20:39:06', '2025-09-30 20:39:06'),
(194, 11, 97, '2025-09-30 20:39:06', '2025-09-30 20:39:06'),
(195, 11, 98, '2025-09-30 20:39:06', '2025-09-30 20:39:06'),
(196, 11, 99, '2025-09-30 20:39:06', '2025-09-30 20:39:06'),
(197, 11, 100, '2025-09-30 20:39:06', '2025-09-30 20:39:06'),
(198, 11, 101, '2025-09-30 20:39:06', '2025-09-30 20:39:06'),
(199, 11, 102, '2025-09-30 20:39:06', '2025-09-30 20:39:06'),
(200, 11, 103, '2025-09-30 20:39:06', '2025-09-30 20:39:06'),
(201, 11, 104, '2025-09-30 20:39:06', '2025-09-30 20:39:06'),
(202, 11, 105, '2025-09-30 20:39:06', '2025-09-30 20:39:06'),
(203, 11, 106, '2025-09-30 20:39:06', '2025-09-30 20:39:06'),
(204, 11, 107, '2025-09-30 20:39:06', '2025-09-30 20:39:06'),
(205, 11, 108, '2025-09-30 20:39:06', '2025-09-30 20:39:06'),
(206, 11, 109, '2025-09-30 20:39:06', '2025-09-30 20:39:06'),
(207, 11, 110, '2025-09-30 20:39:06', '2025-09-30 20:39:06'),
(208, 11, 111, '2025-09-30 20:39:06', '2025-09-30 20:39:06'),
(209, 11, 112, '2025-09-30 20:39:06', '2025-09-30 20:39:06'),
(210, 11, 113, '2025-09-30 20:39:06', '2025-09-30 20:39:06'),
(211, 11, 114, '2025-09-30 20:39:06', '2025-09-30 20:39:06'),
(212, 11, 115, '2025-09-30 20:39:06', '2025-09-30 20:39:06'),
(213, 11, 116, '2025-09-30 20:39:06', '2025-09-30 20:39:06'),
(214, 11, 117, '2025-09-30 20:39:06', '2025-09-30 20:39:06'),
(215, 11, 118, '2025-09-30 20:39:06', '2025-09-30 20:39:06'),
(216, 11, 119, '2025-09-30 20:39:06', '2025-09-30 20:39:06'),
(217, 11, 120, '2025-09-30 20:39:06', '2025-09-30 20:39:06'),
(218, 11, 121, '2025-09-30 20:39:06', '2025-09-30 20:39:06'),
(219, 11, 122, '2025-09-30 20:39:06', '2025-09-30 20:39:06'),
(220, 11, 123, '2025-09-30 20:39:06', '2025-09-30 20:39:06'),
(221, 11, 124, '2025-09-30 20:39:06', '2025-09-30 20:39:06'),
(222, 11, 125, '2025-09-30 20:39:06', '2025-09-30 20:39:06'),
(223, 11, 126, '2025-09-30 20:39:06', '2025-09-30 20:39:06'),
(224, 11, 127, '2025-09-30 20:39:06', '2025-09-30 20:39:06'),
(225, 11, 128, '2025-09-30 20:39:06', '2025-09-30 20:39:06'),
(226, 11, 129, '2025-09-30 20:39:06', '2025-09-30 20:39:06'),
(227, 11, 130, '2025-09-30 20:39:06', '2025-09-30 20:39:06'),
(228, 11, 131, '2025-09-30 20:39:06', '2025-09-30 20:39:06'),
(229, 11, 132, '2025-09-30 20:39:06', '2025-09-30 20:39:06'),
(230, 11, 133, '2025-09-30 20:39:07', '2025-09-30 20:39:07');

-- --------------------------------------------------------

--
-- Estrutura para tabela `projetos_lei`
--

CREATE TABLE `projetos_lei` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `numero` varchar(255) NOT NULL,
  `ano` int(11) NOT NULL,
  `tipo` enum('projeto_lei','projeto_resolucao','projeto_decreto','emenda','indicacao','mocao','requerimento') NOT NULL,
  `titulo` varchar(255) NOT NULL,
  `slug` varchar(255) NOT NULL,
  `ementa` text NOT NULL,
  `texto_integral` longtext NOT NULL,
  `autor_id` bigint(20) UNSIGNED DEFAULT NULL,
  `tipo_autoria` enum('vereador','prefeito','comissao','iniciativa_popular') NOT NULL DEFAULT 'vereador',
  `autor_nome` varchar(255) DEFAULT NULL,
  `dados_iniciativa_popular` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`dados_iniciativa_popular`)),
  `coautores` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`coautores`)),
  `status` enum('protocolado','em_tramitacao','aprovado','rejeitado','arquivado','retirado') NOT NULL DEFAULT 'protocolado',
  `data_protocolo` date NOT NULL,
  `data_aprovacao` date DEFAULT NULL,
  `comissao_atual` varchar(255) DEFAULT NULL,
  `tramitacao` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`tramitacao`)),
  `justificativa` text DEFAULT NULL,
  `arquivo_original` varchar(255) DEFAULT NULL,
  `arquivo_aprovado` varchar(255) DEFAULT NULL,
  `votacoes` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`votacoes`)),
  `observacoes` text DEFAULT NULL,
  `categoria` varchar(255) DEFAULT NULL,
  `tags` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`tags`)),
  `legislatura` int(11) NOT NULL,
  `protocolo_numero` varchar(255) DEFAULT NULL,
  `protocolo_ano` int(11) DEFAULT NULL,
  `protocolo_sequencial` int(11) DEFAULT NULL,
  `data_distribuicao` date DEFAULT NULL,
  `data_primeira_votacao` date DEFAULT NULL,
  `data_segunda_votacao` date DEFAULT NULL,
  `data_envio_executivo` date DEFAULT NULL,
  `data_retorno_executivo` date DEFAULT NULL,
  `data_veto` date DEFAULT NULL,
  `data_promulgacao` date DEFAULT NULL,
  `prazo_consulta_publica` int(11) DEFAULT NULL,
  `data_inicio_consulta` date DEFAULT NULL,
  `data_fim_consulta` date DEFAULT NULL,
  `participacao_cidada` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`participacao_cidada`)),
  `termometro_popular` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`termometro_popular`)),
  `impacto_orcamentario` decimal(15,2) DEFAULT NULL,
  `relatorio_impacto` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`relatorio_impacto`)),
  `quorum_necessario` int(11) DEFAULT NULL,
  `votos_favoraveis` int(11) DEFAULT NULL,
  `votos_contrarios` int(11) DEFAULT NULL,
  `abstencoes` int(11) DEFAULT NULL,
  `ausencias` int(11) DEFAULT NULL,
  `resultado_primeira_votacao` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`resultado_primeira_votacao`)),
  `resultado_segunda_votacao` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`resultado_segunda_votacao`)),
  `motivo_veto` text DEFAULT NULL,
  `fundamentacao_veto` text DEFAULT NULL,
  `urgencia` tinyint(1) NOT NULL DEFAULT 0,
  `destaque` tinyint(1) NOT NULL DEFAULT 0,
  `parecer_juridico` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `comite_iniciativa_popular_id` bigint(20) UNSIGNED DEFAULT NULL,
  `parecer_tecnico` text DEFAULT NULL,
  `audiencias_publicas` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`audiencias_publicas`)),
  `emendas_apresentadas` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`emendas_apresentadas`)),
  `substitutivos` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`substitutivos`)),
  `historico_tramitacao` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`historico_tramitacao`)),
  `documentos_anexos` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`documentos_anexos`)),
  `consulta_publica_ativa` tinyint(1) NOT NULL DEFAULT 0,
  `permite_participacao_cidada` tinyint(1) NOT NULL DEFAULT 1,
  `exige_audiencia_publica` tinyint(1) NOT NULL DEFAULT 0,
  `exige_maioria_absoluta` tinyint(1) NOT NULL DEFAULT 0,
  `exige_dois_turnos` tinyint(1) NOT NULL DEFAULT 0,
  `bypass_executivo` tinyint(1) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `projetos_lei`
--

INSERT INTO `projetos_lei` (`id`, `numero`, `ano`, `tipo`, `titulo`, `slug`, `ementa`, `texto_integral`, `autor_id`, `tipo_autoria`, `autor_nome`, `dados_iniciativa_popular`, `coautores`, `status`, `data_protocolo`, `data_aprovacao`, `comissao_atual`, `tramitacao`, `justificativa`, `arquivo_original`, `arquivo_aprovado`, `votacoes`, `observacoes`, `categoria`, `tags`, `legislatura`, `protocolo_numero`, `protocolo_ano`, `protocolo_sequencial`, `data_distribuicao`, `data_primeira_votacao`, `data_segunda_votacao`, `data_envio_executivo`, `data_retorno_executivo`, `data_veto`, `data_promulgacao`, `prazo_consulta_publica`, `data_inicio_consulta`, `data_fim_consulta`, `participacao_cidada`, `termometro_popular`, `impacto_orcamentario`, `relatorio_impacto`, `quorum_necessario`, `votos_favoraveis`, `votos_contrarios`, `abstencoes`, `ausencias`, `resultado_primeira_votacao`, `resultado_segunda_votacao`, `motivo_veto`, `fundamentacao_veto`, `urgencia`, `destaque`, `parecer_juridico`, `created_at`, `updated_at`, `deleted_at`, `comite_iniciativa_popular_id`, `parecer_tecnico`, `audiencias_publicas`, `emendas_apresentadas`, `substitutivos`, `historico_tramitacao`, `documentos_anexos`, `consulta_publica_ativa`, `permite_participacao_cidada`, `exige_audiencia_publica`, `exige_maioria_absoluta`, `exige_dois_turnos`, `bypass_executivo`) VALUES
(1, '101', 2024, 'projeto_lei', 'Institui o Programa Municipal de Coleta Seletiva', '1012024-dispoe-sobre-a-criacao-do-programa-municipal-de-co', 'Dispõe sobre a criação do Programa Municipal de Coleta Seletiva de resíduos sólidos e dá outras providências.', 'Art. 1º Fica instituído o Programa Municipal de Coleta Seletiva...', 1, 'vereador', NULL, NULL, NULL, 'protocolado', '2025-08-28', NULL, NULL, NULL, 'A implementação da coleta seletiva é fundamental para a preservação do meio ambiente e para o desenvolvimento sustentável do município.', NULL, NULL, NULL, 'Projeto em análise pela Comissão de Meio Ambiente', NULL, '\"meio ambiente,sustentabilidade,coleta seletiva\"', 2024, 'PL101/2025', 2025, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, 0, NULL, '2025-09-27 23:13:44', '2025-09-28 15:49:00', NULL, NULL, NULL, NULL, NULL, NULL, '\"[{\\\"data\\\":\\\"2025-07-10 15:49:00\\\",\\\"evento\\\":\\\"Protocolo\\\",\\\"descricao\\\":\\\"Projeto de lei protocolado na C\\\\u00e2mara Municipal\\\",\\\"responsavel\\\":\\\"Secretaria Legislativa\\\",\\\"status\\\":\\\"protocolado\\\"}]\"', NULL, 0, 1, 0, 0, 0, 0),
(3, '102', 2024, 'projeto_lei', 'Cria o Programa de Auxílio Alimentar para Famílias em Situação de Vulnerabilidade', '1022024-institui-o-programa-municipal-de-auxilio-alimentar', 'Institui o Programa Municipal de Auxílio Alimentar destinado às famílias em situação de vulnerabilidade social.', 'Art. 1º Fica instituído o Programa Municipal de Auxílio Alimentar...', NULL, 'prefeito', 'Prefeito Municipal', NULL, NULL, 'em_tramitacao', '2025-07-29', '2025-09-17', NULL, NULL, 'É necessário criar mecanismos de apoio às famílias que se encontram em situação de insegurança alimentar.', NULL, NULL, NULL, 'Projeto aprovado por unanimidade', NULL, '\"assist\\u00eancia social,alimenta\\u00e7\\u00e3o,vulnerabilidade\"', 2024, 'PL102/2025', 2025, 102, '2025-06-19', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2025-06-10', '2025-07-07', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, 0, NULL, '2025-09-27 23:27:13', '2025-09-28 15:49:00', NULL, NULL, NULL, NULL, NULL, NULL, '\"[{\\\"data\\\":\\\"2025-05-22 15:49:00\\\",\\\"evento\\\":\\\"Protocolo\\\",\\\"descricao\\\":\\\"Projeto de lei protocolado na C\\\\u00e2mara Municipal\\\",\\\"responsavel\\\":\\\"Secretaria Legislativa\\\",\\\"status\\\":\\\"protocolado\\\"},{\\\"data\\\":\\\"2025-06-21 15:49:00\\\",\\\"evento\\\":\\\"Em Tramita\\\\u00e7\\\\u00e3o\\\",\\\"descricao\\\":\\\"Projeto em tramita\\\\u00e7\\\\u00e3o nas comiss\\\\u00f5es\\\",\\\"responsavel\\\":\\\"Comiss\\\\u00e3o Competente\\\",\\\"status\\\":\\\"em_tramitacao\\\"}]\"', NULL, 1, 1, 0, 0, 0, 0),
(4, '103', 2024, 'projeto_resolucao', 'Regulamenta o Funcionamento das Sessões Virtuais da Câmara Municipal', '1032024-estabelece-normas-para-a-realizacao-de-sessoes-ord', 'Estabelece normas para a realização de sessões ordinárias e extraordinárias em formato virtual.', 'Art. 1º As sessões da Câmara Municipal poderão ser realizadas virtualmente...', NULL, 'comissao', 'Comissão de Constituição e Justiça', NULL, NULL, 'aprovado', '2025-09-12', '2025-08-01', NULL, NULL, 'A modernização dos processos legislativos requer a regulamentação das sessões virtuais.', NULL, NULL, NULL, 'Em análise pela Mesa Diretora', NULL, '\"moderniza\\u00e7\\u00e3o,tecnologia,sess\\u00f5es virtuais\"', 2024, 'PL103/2025', 2025, 103, NULL, '2025-07-31', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, 0, NULL, '2025-09-27 23:27:13', '2025-09-28 15:49:00', NULL, NULL, NULL, NULL, NULL, NULL, '\"[{\\\"data\\\":\\\"2025-07-29 15:49:00\\\",\\\"evento\\\":\\\"Protocolo\\\",\\\"descricao\\\":\\\"Projeto de lei protocolado na C\\\\u00e2mara Municipal\\\",\\\"responsavel\\\":\\\"Secretaria Legislativa\\\",\\\"status\\\":\\\"protocolado\\\"},{\\\"data\\\":\\\"2025-08-01 15:49:00\\\",\\\"evento\\\":\\\"Aprovado\\\",\\\"descricao\\\":\\\"Projeto aprovado pelo plen\\\\u00e1rio\\\",\\\"responsavel\\\":\\\"Plen\\\\u00e1rio\\\",\\\"status\\\":\\\"aprovado\\\"}]\"', NULL, 0, 1, 0, 0, 0, 0),
(5, '104', 2024, 'projeto_lei', 'Dispõe sobre a Criação de Ciclovias no Município', '1042024-institui-o-plano-municipal-de-mobilidade-urbana-su', 'Institui o Plano Municipal de Mobilidade Urbana Sustentável com foco na criação de ciclovias.', 'Art. 1º Fica instituído o Plano Municipal de Mobilidade Urbana Sustentável...', NULL, 'iniciativa_popular', NULL, NULL, NULL, 'rejeitado', '2025-08-13', NULL, NULL, NULL, 'A mobilidade urbana sustentável é essencial para reduzir a poluição e melhorar a qualidade de vida.', NULL, NULL, NULL, 'Projeto de iniciativa popular com 1.250 assinaturas válidas', NULL, '\"mobilidade urbana,ciclovias,sustentabilidade\"', 2024, 'PL104/2025', 2025, 104, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, 0, NULL, '2025-09-27 23:28:22', '2025-09-28 15:49:00', NULL, 1, NULL, NULL, NULL, NULL, '\"[{\\\"data\\\":\\\"2025-08-03 15:49:00\\\",\\\"evento\\\":\\\"Protocolo\\\",\\\"descricao\\\":\\\"Projeto de lei protocolado na C\\\\u00e2mara Municipal\\\",\\\"responsavel\\\":\\\"Secretaria Legislativa\\\",\\\"status\\\":\\\"protocolado\\\"},{\\\"data\\\":\\\"2025-08-18 15:49:00\\\",\\\"evento\\\":\\\"Rejeitado\\\",\\\"descricao\\\":\\\"Projeto rejeitado pelos vereadores\\\",\\\"responsavel\\\":\\\"Plen\\\\u00e1rio\\\",\\\"status\\\":\\\"rejeitado\\\"}]\"', NULL, 0, 1, 0, 0, 0, 0),
(6, '105', 2024, 'indicacao', 'Solicita Melhorias na Iluminação Pública do Bairro Centro', '1052024-indica-ao-poder-executivo-a-necessidade-de-melhori', 'Indica ao Poder Executivo a necessidade de melhorias na iluminação pública do Bairro Centro.', 'Considerando a necessidade de melhorar a segurança pública...', 2, 'vereador', NULL, NULL, NULL, 'arquivado', '2025-09-07', NULL, NULL, NULL, 'A iluminação inadequada compromete a segurança dos munícipes.', NULL, NULL, NULL, 'Encaminhado ao Executivo', NULL, '\"ilumina\\u00e7\\u00e3o p\\u00fablica,seguran\\u00e7a,infraestrutura\"', 2024, 'PL105/2025', 2025, 105, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, 0, NULL, '2025-09-27 23:28:22', '2025-09-28 15:49:00', NULL, NULL, NULL, NULL, NULL, NULL, '\"[{\\\"data\\\":\\\"2025-05-01 15:49:00\\\",\\\"evento\\\":\\\"Protocolo\\\",\\\"descricao\\\":\\\"Projeto de lei protocolado na C\\\\u00e2mara Municipal\\\",\\\"responsavel\\\":\\\"Secretaria Legislativa\\\",\\\"status\\\":\\\"protocolado\\\"},{\\\"data\\\":\\\"2025-05-17 15:49:00\\\",\\\"evento\\\":\\\"Arquivado\\\",\\\"descricao\\\":\\\"Projeto arquivado\\\",\\\"responsavel\\\":\\\"Mesa Diretora\\\",\\\"status\\\":\\\"arquivado\\\"}]\"', NULL, 0, 1, 0, 0, 0, 0),
(7, '106', 2024, 'projeto_lei', 'Institui a Semana Municipal de Conscientização sobre Autismo', '1062024-cria-a-semana-municipal-de-conscientizacao-sobre-o', 'Cria a Semana Municipal de Conscientização sobre o Transtorno do Espectro Autista.', 'Art. 1º Fica instituída a Semana Municipal de Conscientização sobre Autismo...', NULL, 'comissao', 'Comissão de Saúde e Assistência Social', NULL, NULL, 'protocolado', '2025-06-29', '2025-08-28', NULL, NULL, 'É importante promover a conscientização e inclusão das pessoas com autismo.', NULL, NULL, NULL, 'Lei sancionada pelo Prefeito', NULL, '\"inclus\\u00e3o,autismo,conscientiza\\u00e7\\u00e3o\"', 2024, 'PL106/2025', 2025, 106, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, 0, NULL, '2025-09-27 23:28:22', '2025-09-28 15:49:00', NULL, NULL, NULL, NULL, NULL, NULL, '\"[{\\\"data\\\":\\\"2025-04-21 15:49:00\\\",\\\"evento\\\":\\\"Protocolo\\\",\\\"descricao\\\":\\\"Projeto de lei protocolado na C\\\\u00e2mara Municipal\\\",\\\"responsavel\\\":\\\"Secretaria Legislativa\\\",\\\"status\\\":\\\"protocolado\\\"}]\"', NULL, 0, 1, 0, 0, 0, 0),
(8, '107', 2024, 'projeto_lei', 'Cria o Sistema Municipal de Parques Urbanos', '1072024-institui-o-sistema-municipal-de-parques-urbanos-pa', 'Institui o Sistema Municipal de Parques Urbanos para preservação de áreas verdes e lazer.', 'Art. 1º Fica instituído o Sistema Municipal de Parques Urbanos...', NULL, 'iniciativa_popular', NULL, NULL, NULL, 'em_tramitacao', '2025-09-02', NULL, NULL, NULL, 'A criação de parques urbanos é fundamental para a qualidade de vida e preservação ambiental.', NULL, NULL, NULL, 'Projeto de iniciativa popular com 2.100 assinaturas válidas', NULL, '\"parques,meio ambiente,lazer,qualidade de vida\"', 2024, 'PL107/2025', 2025, 107, '2025-08-11', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2025-08-05', '2025-08-29', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, 0, NULL, '2025-09-27 23:28:22', '2025-09-28 15:49:00', NULL, 2, NULL, NULL, NULL, NULL, '\"[{\\\"data\\\":\\\"2025-07-24 15:49:00\\\",\\\"evento\\\":\\\"Protocolo\\\",\\\"descricao\\\":\\\"Projeto de lei protocolado na C\\\\u00e2mara Municipal\\\",\\\"responsavel\\\":\\\"Secretaria Legislativa\\\",\\\"status\\\":\\\"protocolado\\\"},{\\\"data\\\":\\\"2025-08-16 15:49:00\\\",\\\"evento\\\":\\\"Em Tramita\\\\u00e7\\\\u00e3o\\\",\\\"descricao\\\":\\\"Projeto em tramita\\\\u00e7\\\\u00e3o nas comiss\\\\u00f5es\\\",\\\"responsavel\\\":\\\"Comiss\\\\u00e3o Competente\\\",\\\"status\\\":\\\"em_tramitacao\\\"}]\"', NULL, 1, 1, 0, 0, 0, 0);

-- --------------------------------------------------------

--
-- Estrutura para tabela `projeto_lei_coautor`
--

CREATE TABLE `projeto_lei_coautor` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `projeto_lei_id` bigint(20) UNSIGNED NOT NULL,
  `vereador_id` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `projeto_lei_coautor`
--

INSERT INTO `projeto_lei_coautor` (`id`, `projeto_lei_id`, `vereador_id`, `created_at`, `updated_at`) VALUES
(1, 1, 2, '2025-09-27 23:13:44', '2025-09-27 23:13:44'),
(2, 1, 3, '2025-09-27 23:13:44', '2025-09-27 23:13:44');

-- --------------------------------------------------------

--
-- Estrutura para tabela `receitas`
--

CREATE TABLE `receitas` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `codigo_receita` varchar(255) NOT NULL,
  `descricao` varchar(255) NOT NULL,
  `categoria` varchar(255) NOT NULL,
  `subcategoria` varchar(255) DEFAULT NULL,
  `fonte_recurso` varchar(255) DEFAULT NULL,
  `valor_previsto` decimal(15,2) NOT NULL,
  `valor_arrecadado` decimal(15,2) NOT NULL DEFAULT 0.00,
  `data_arrecadacao` date DEFAULT NULL,
  `mes_referencia` int(11) NOT NULL,
  `ano_referencia` int(11) NOT NULL,
  `observacoes` text DEFAULT NULL,
  `status` enum('previsto','arrecadado','cancelado') NOT NULL DEFAULT 'previsto',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `roles`
--

CREATE TABLE `roles` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `display_name` varchar(100) DEFAULT NULL COMMENT 'Nome para exibição (ex: Administrador, Secretário)',
  `description` text DEFAULT NULL COMMENT 'Descrição detalhada do tipo de usuário',
  `color` varchar(7) NOT NULL DEFAULT '#6B7280' COMMENT 'Cor para identificação visual (hex)',
  `is_system` tinyint(1) NOT NULL DEFAULT 0 COMMENT 'Role do sistema (não pode ser excluído)',
  `is_active` tinyint(1) NOT NULL DEFAULT 1 COMMENT 'Role ativo/inativo',
  `priority` int(11) NOT NULL DEFAULT 0 COMMENT 'Prioridade para ordenação (maior = mais importante)',
  `guard_name` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `roles`
--

INSERT INTO `roles` (`id`, `name`, `display_name`, `description`, `color`, `is_system`, `is_active`, `priority`, `guard_name`, `created_at`, `updated_at`) VALUES
(1, 'cidadao', NULL, NULL, '#6B7280', 0, 1, 0, 'web', '2025-09-28 11:07:20', '2025-09-28 11:07:20'),
(2, 'secretario', NULL, NULL, '#6B7280', 0, 1, 0, 'web', '2025-09-28 11:07:20', '2025-09-28 11:07:20'),
(3, 'responsavel_esic', NULL, NULL, '#6B7280', 0, 1, 0, 'web', '2025-09-28 11:07:20', '2025-09-28 11:07:20'),
(4, 'ouvidor', NULL, NULL, '#6B7280', 0, 1, 0, 'web', '2025-09-28 11:07:20', '2025-09-28 11:07:20'),
(5, 'vereador', NULL, NULL, '#6B7280', 0, 1, 0, 'web', '2025-09-28 11:07:20', '2025-09-28 11:07:20'),
(6, 'presidente', NULL, NULL, '#6B7280', 0, 1, 0, 'web', '2025-09-28 11:07:20', '2025-09-28 11:07:20'),
(7, 'editor', NULL, NULL, '#6B7280', 0, 1, 0, 'web', '2025-09-28 11:07:20', '2025-09-28 11:07:20'),
(8, 'protocolo', NULL, NULL, '#6B7280', 0, 1, 0, 'web', '2025-09-28 11:07:20', '2025-09-28 11:07:20'),
(9, 'contador', NULL, NULL, '#6B7280', 0, 1, 0, 'web', '2025-09-28 11:07:20', '2025-09-28 11:07:20'),
(10, 'admin', 'admin', NULL, '#6B7280', 0, 1, 1, 'web', '2025-09-28 11:07:20', '2025-09-28 17:54:47'),
(11, 'super-admin', NULL, NULL, '#6B7280', 0, 1, 0, 'web', '2025-09-28 12:17:23', '2025-09-28 12:17:23'),
(12, 'super-admin', 'Super Administrador', 'Acesso total ao sistema', '#6B7280', 0, 1, 0, '', '2025-09-30 20:37:28', '2025-09-30 20:37:28'),
(13, 'admin', 'Administrador', 'Administrador do sistema', '#6B7280', 0, 1, 0, '', '2025-09-30 20:37:28', '2025-09-30 20:37:28');

-- --------------------------------------------------------

--
-- Estrutura para tabela `role_has_permissions`
--

CREATE TABLE `role_has_permissions` (
  `permission_id` bigint(20) UNSIGNED NOT NULL,
  `role_id` bigint(20) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `role_has_permissions`
--

INSERT INTO `role_has_permissions` (`permission_id`, `role_id`) VALUES
(11, 2),
(12, 2),
(14, 2),
(15, 2),
(32, 2),
(55, 2),
(56, 2),
(57, 2),
(11, 3),
(12, 3),
(13, 3),
(32, 3),
(68, 3),
(69, 3),
(70, 3),
(71, 3),
(14, 4),
(15, 4),
(16, 4),
(32, 4),
(17, 5),
(18, 5),
(19, 5),
(32, 5),
(51, 5),
(53, 5),
(60, 5),
(17, 6),
(18, 6),
(19, 6),
(20, 6),
(32, 6),
(51, 6),
(52, 6),
(53, 6),
(54, 6),
(55, 6),
(56, 6),
(57, 6),
(59, 6),
(60, 6),
(61, 6),
(62, 6),
(32, 7),
(55, 7),
(56, 7),
(57, 7),
(59, 7),
(29, 8),
(30, 8),
(31, 8),
(32, 8),
(32, 9),
(55, 9),
(56, 9),
(57, 9),
(68, 9),
(69, 9),
(70, 9),
(71, 9),
(32, 10),
(38, 10),
(39, 10),
(40, 10),
(41, 10),
(44, 10),
(45, 10),
(46, 10),
(48, 10),
(49, 10),
(50, 10),
(52, 10),
(53, 10),
(54, 10),
(56, 10),
(57, 10),
(58, 10),
(61, 10),
(62, 10),
(63, 10),
(72, 10),
(73, 10),
(75, 10),
(77, 10),
(78, 10),
(79, 10),
(80, 10),
(81, 10),
(82, 10),
(83, 10),
(84, 10),
(85, 10),
(86, 10),
(87, 10),
(88, 10),
(89, 10),
(90, 10),
(91, 10),
(92, 10),
(93, 10),
(94, 10),
(95, 10),
(96, 10),
(97, 10),
(98, 10),
(99, 10),
(100, 10),
(101, 10),
(102, 10),
(103, 10),
(104, 10),
(105, 10),
(106, 10),
(107, 10),
(108, 10),
(109, 10),
(110, 10),
(111, 10),
(112, 10),
(113, 10),
(114, 10),
(115, 10),
(116, 10),
(117, 10),
(118, 10),
(119, 10),
(120, 10),
(121, 10),
(122, 10),
(123, 10),
(124, 10),
(125, 10),
(126, 10),
(127, 10),
(131, 10),
(32, 11),
(38, 11),
(39, 11),
(40, 11),
(41, 11),
(44, 11),
(45, 11),
(46, 11),
(48, 11),
(49, 11),
(50, 11),
(52, 11),
(53, 11),
(54, 11),
(56, 11),
(57, 11),
(58, 11),
(61, 11),
(62, 11),
(63, 11),
(72, 11),
(73, 11),
(75, 11),
(77, 11),
(78, 11),
(79, 11),
(80, 11),
(81, 11),
(82, 11),
(83, 11),
(84, 11),
(85, 11),
(86, 11),
(87, 11),
(88, 11),
(89, 11),
(90, 11),
(91, 11),
(92, 11),
(93, 11),
(94, 11),
(95, 11),
(96, 11),
(97, 11),
(98, 11),
(99, 11),
(100, 11),
(101, 11),
(102, 11),
(103, 11),
(104, 11),
(105, 11),
(106, 11),
(107, 11),
(108, 11),
(109, 11),
(110, 11),
(111, 11),
(112, 11),
(113, 11),
(114, 11),
(115, 11),
(116, 11),
(117, 11),
(118, 11),
(119, 11),
(120, 11),
(121, 11),
(122, 11),
(123, 11),
(124, 11),
(125, 11),
(126, 11),
(127, 11),
(131, 11);

-- --------------------------------------------------------

--
-- Estrutura para tabela `role_user`
--

CREATE TABLE `role_user` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `role_id` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `role_user`
--

INSERT INTO `role_user` (`id`, `user_id`, `role_id`, `created_at`, `updated_at`) VALUES
(3, 11, 12, '2025-09-30 20:39:05', '2025-09-30 20:39:05');

-- --------------------------------------------------------

--
-- Estrutura para tabela `sessao_projeto_lei`
--

CREATE TABLE `sessao_projeto_lei` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `sessao_id` bigint(20) UNSIGNED NOT NULL,
  `projeto_lei_id` bigint(20) UNSIGNED NOT NULL,
  `ordem_pauta` int(11) DEFAULT NULL,
  `resultado_votacao` varchar(255) DEFAULT NULL,
  `observacoes` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `sessao_vereador`
--

CREATE TABLE `sessao_vereador` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `sessao_id` bigint(20) UNSIGNED NOT NULL,
  `vereador_id` bigint(20) UNSIGNED NOT NULL,
  `presente` tinyint(1) NOT NULL DEFAULT 1,
  `justificativa_ausencia` varchar(255) DEFAULT NULL,
  `observacoes` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `sessions`
--

CREATE TABLE `sessions` (
  `id` varchar(255) NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` text DEFAULT NULL,
  `payload` longtext NOT NULL,
  `last_activity` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `sessions`
--

INSERT INTO `sessions` (`id`, `user_id`, `ip_address`, `user_agent`, `payload`, `last_activity`) VALUES
('5PMmQcyfE0XtBKdq8NiYR0LKmiNQW0Xrw88vLJCz', NULL, '185.191.171.16', 'Mozilla/5.0 (compatible; SemrushBot/7~bl; +http://www.semrush.com/bot.html)', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiSjI4YkJHR2hhbE56dUV3b0lUdk80a2VKc1VUbWFHdEx6YnZFTmtnbSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzM6Imh0dHBzOi8vY2FtYXJhLmxpZGVyYS5zcnYuYnIvbGVpcyI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1761442763),
('6g5gztQtdQHWdrCNHqQ7SsY6ZCTln18TsYLRrkAV', 11, '201.71.146.7', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'YTo0OntzOjY6Il90b2tlbiI7czo0MDoiWDlrbjQ4dU8wNjlCWDVRU2Y0RmZzd0JzZ1RSTnR5T1ZBYVA1VkxFYSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6NDU6Imh0dHA6Ly9jYW1hcmEubGlkZXJhLmFwcC5ici9hZG1pbi9sZWlzLzMvZWRpdCI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fXM6NTA6ImxvZ2luX3dlYl81OWJhMzZhZGRjMmIyZjk0MDE1ODBmMDE0YzdmNThlYTRlMzA5ODlkIjtpOjExO30=', 1761443738),
('aOq0r0OASRuTJY3YxNL6DWwk8lEm6QvMubxcr2CK', NULL, '204.76.203.211', 'Hello World/1.0', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiY3lSMTVjQTRjeU9rdm84OG01V1NGcVdHSW1NR3dJWGUwb1VReWVWQSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MjE6Imh0dHA6Ly8xODYuMTk0LjQ4LjIxOCI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1761443563),
('DTtI0tsg527mNSsL7S4DjcEnMnEErEbfRbsifRV5', NULL, '201.71.146.7', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiV0p2a3ZKekl0a2I1M2t0aTNucUtzVWdYM0J6TFN1eG1TSjQ1cGdLaCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MjA6Imh0dHA6Ly9saWRlcmEuYXBwLmJyIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1761443058),
('jC9ZILasqcwFo7SYBN4yLxUNBn2fkTulhM08GQOL', NULL, '66.249.77.105', 'Mozilla/5.0 (Linux; Android 6.0.1; Nexus 5X Build/MMB29P) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.7390.122 Mobile Safari/537.36 (compatible; Googlebot/2.1; +http://www.google.com/bot.html)', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTjZCNXJMQmJXcklPRllmZ0tvMTJidmtrV2lzS29WRVo1SUJPRTZ5NSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Njk6Imh0dHBzOi8vY2FtYXJhLmxpZGVyYS5zcnYuYnIvbm90aWNpYXMvYXVkaWVuY2lhLXB1YmxpY2EtbWVpby1hbWJpZW50ZSI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1761438051),
('m9JqsBXKjVeR59l7CNT4x2cI3FWfsHENOcq9Tx3k', NULL, '87.120.191.92', 'Hello World/1.0', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiSnQxWGJ2dUFWVjZGVjlWMFZ1andCcXdPdTlNeWxpZHZRTU5lR0VBeiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MjE6Imh0dHA6Ly8xODYuMTk0LjQ4LjIxOCI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1761443231),
('qgw6FpfdzMpG8wO4WXAnslQ3ticzDgxRfOMMfg0k', NULL, '201.71.146.7', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTEN5c0w4N3pyV2E0YUFncUlMeVF5NkdNNFFNNTFnWWZVVWFuMnA3QyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6NTk6Imh0dHA6Ly9jYW1hcmEubGlkZXJhLmFwcC5ici9jYWxlbmRhcmlvL21pbmk/YW5vPTIwMjUmbWVzPTEwIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1761443482),
('zm7civhdtsEzsDXqWwMQepVC2i2gJO6qhZzCfnJx', NULL, '201.71.146.7', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoibjVNNFdrS01weFpXVFI0dDBhV2lqY3d6WDFjMDF5ZndPakxmZWtreSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6NDE6Imh0dHA6Ly9saWRlcmEuYXBwLmJyL21lZGlhLzZfRGFZWTh1OUIucG5nIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1761443529);

-- --------------------------------------------------------

--
-- Estrutura para tabela `sessoes`
--

CREATE TABLE `sessoes` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `numero_sessao` varchar(255) NOT NULL,
  `tipo` enum('ordinaria','extraordinaria','solene','especial') NOT NULL,
  `tipo_sessao_id` bigint(20) UNSIGNED DEFAULT NULL,
  `data_sessao` date NOT NULL,
  `hora_inicio` time NOT NULL,
  `hora_fim` time DEFAULT NULL,
  `status` enum('agendada','em_andamento','finalizada','cancelada') NOT NULL DEFAULT 'agendada',
  `pauta` text DEFAULT NULL,
  `ata` longtext DEFAULT NULL,
  `local` varchar(255) NOT NULL DEFAULT 'Plenário da Câmara Municipal',
  `presencas` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`presencas`)),
  `votacoes` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`votacoes`)),
  `arquivo_ata` varchar(255) DEFAULT NULL,
  `arquivo_audio` varchar(255) DEFAULT NULL,
  `arquivo_video` varchar(255) DEFAULT NULL,
  `observacoes` text DEFAULT NULL,
  `legislatura` int(11) NOT NULL,
  `transmissao_online` tinyint(1) NOT NULL DEFAULT 0,
  `link_transmissao` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `video_url` text DEFAULT NULL COMMENT 'URL do vídeo gravado (YouTube, Vimeo, Facebook)',
  `plataforma_video` enum('youtube','vimeo','facebook','outro') DEFAULT NULL COMMENT 'Plataforma do vídeo',
  `thumbnail_url` text DEFAULT NULL COMMENT 'URL da thumbnail do vídeo',
  `duracao_video` int(11) DEFAULT NULL COMMENT 'Duração do vídeo em segundos',
  `descricao_video` text DEFAULT NULL COMMENT 'Descrição do vídeo gravado',
  `video_disponivel` tinyint(1) NOT NULL DEFAULT 0 COMMENT 'Se o vídeo está disponível para visualização',
  `data_gravacao` timestamp NULL DEFAULT NULL COMMENT 'Data e hora da gravação',
  `presidente_id` bigint(20) UNSIGNED DEFAULT NULL,
  `secretario_id` bigint(20) UNSIGNED DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `sessoes`
--

INSERT INTO `sessoes` (`id`, `numero_sessao`, `tipo`, `tipo_sessao_id`, `data_sessao`, `hora_inicio`, `hora_fim`, `status`, `pauta`, `ata`, `local`, `presencas`, `votacoes`, `arquivo_ata`, `arquivo_audio`, `arquivo_video`, `observacoes`, `legislatura`, `transmissao_online`, `link_transmissao`, `created_at`, `updated_at`, `deleted_at`, `video_url`, `plataforma_video`, `thumbnail_url`, `duracao_video`, `descricao_video`, `video_disponivel`, `data_gravacao`, `presidente_id`, `secretario_id`) VALUES
(1, '001/2024', 'ordinaria', 1, '2024-02-05', '19:00:00', '21:30:00', 'finalizada', NULL, NULL, 'Plenário da Câmara Municipal', NULL, NULL, NULL, NULL, NULL, 'Primeira sessão do ano legislativo de 2024', 2024, 0, NULL, '2025-09-26 08:29:43', '2025-09-26 08:29:43', NULL, 'https://www.youtube.com/watch?v=example1', 'youtube', 'https://img.youtube.com/vi/example1/maxresdefault.jpg', NULL, '1ª Sessão Ordinária de 2024 - Câmara Municipal', 1, '2024-02-05 19:00:00', NULL, NULL),
(2, '002/2024', 'ordinaria', 1, '2024-02-19', '19:00:00', '20:45:00', 'finalizada', NULL, NULL, 'Plenário da Câmara Municipal', NULL, NULL, NULL, NULL, NULL, 'Discussão de projetos de lei municipais', 2024, 0, NULL, '2025-09-26 08:29:43', '2025-09-26 08:29:43', NULL, 'https://www.youtube.com/watch?v=example2', 'youtube', 'https://img.youtube.com/vi/example2/maxresdefault.jpg', NULL, '2ª Sessão Ordinária de 2024 - Câmara Municipal', 1, '2024-02-19 19:00:00', NULL, NULL),
(3, '003/2024', 'extraordinaria', 2, '2024-03-01', '14:00:00', '16:30:00', 'finalizada', NULL, NULL, 'Plenário da Câmara Municipal', NULL, NULL, NULL, NULL, NULL, 'Sessão especial para aprovação do orçamento', 2024, 0, NULL, '2025-09-26 08:29:43', '2025-09-26 08:29:43', NULL, 'https://www.youtube.com/watch?v=example3', 'youtube', 'https://img.youtube.com/vi/example3/maxresdefault.jpg', NULL, 'Sessão Extraordinária - Orçamento Municipal 2024', 1, '2024-03-01 14:00:00', NULL, NULL),
(4, '004/2024', 'ordinaria', 1, '2024-03-18', '19:00:00', '21:15:00', 'finalizada', NULL, NULL, 'Plenário da Câmara Municipal', NULL, NULL, NULL, NULL, NULL, 'Votação de projetos em segunda discussão', 2024, 0, NULL, '2025-09-26 08:29:43', '2025-09-26 08:29:43', NULL, 'https://www.youtube.com/watch?v=example4', 'youtube', 'https://img.youtube.com/vi/example4/maxresdefault.jpg', NULL, '4ª Sessão Ordinária de 2024 - Câmara Municipal', 1, '2024-03-18 19:00:00', NULL, NULL),
(5, '005/2024', 'solene', 3, '2024-04-22', '10:00:00', '12:00:00', 'finalizada', NULL, NULL, 'Plenário da Câmara Municipal', NULL, NULL, NULL, NULL, NULL, 'Sessão comemorativa ao Dia do Descobrimento do Brasil', 2024, 0, NULL, '2025-09-26 08:29:44', '2025-09-27 13:17:06', NULL, NULL, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL),
(6, '006/2024', 'ordinaria', 1, '2024-05-06', '19:00:00', '20:30:00', 'finalizada', NULL, NULL, 'Plenário da Câmara Municipal', NULL, NULL, NULL, NULL, NULL, 'Discussão sobre obras públicas municipais', 2024, 0, NULL, '2025-09-26 08:29:44', '2025-09-27 13:17:06', NULL, NULL, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL),
(7, '007/2024', 'ordinaria', 1, '2024-05-20', '19:00:00', '21:45:00', 'finalizada', NULL, NULL, 'Plenário da Câmara Municipal', NULL, NULL, NULL, NULL, NULL, 'Prestação de contas do primeiro quadrimestre', 2024, 0, NULL, '2025-09-26 08:29:44', '2025-09-27 13:17:06', NULL, NULL, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL),
(8, '008/2024', 'extraordinaria', 2, '2024-06-10', '15:00:00', '17:20:00', 'finalizada', NULL, NULL, 'Plenário da Câmara Municipal', NULL, NULL, NULL, NULL, NULL, 'Discussão e votação do novo Plano Diretor', 2024, 0, NULL, '2025-09-26 08:29:44', '2025-09-27 13:17:06', NULL, NULL, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL);

-- --------------------------------------------------------

--
-- Estrutura para tabela `slides`
--

CREATE TABLE `slides` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `titulo` varchar(255) NOT NULL,
  `descricao` text DEFAULT NULL,
  `imagem` varchar(255) NOT NULL,
  `link` varchar(255) DEFAULT NULL,
  `nova_aba` tinyint(1) NOT NULL DEFAULT 0,
  `ordem` int(11) NOT NULL DEFAULT 0,
  `ativo` tinyint(1) NOT NULL DEFAULT 1,
  `velocidade` int(11) NOT NULL DEFAULT 5000,
  `transicao` varchar(255) NOT NULL DEFAULT 'fade',
  `direcao` varchar(255) NOT NULL DEFAULT 'left',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `slides`
--

INSERT INTO `slides` (`id`, `titulo`, `descricao`, `imagem`, `link`, `nova_aba`, `ordem`, `ativo`, `velocidade`, `transicao`, `direcao`, `created_at`, `updated_at`) VALUES
(1, 'Transparência e Participação', 'Acompanhe as atividades da Câmara Municipal e participe das decisões que afetam nossa cidade.', 'https://images.unsplash.com/photo-1560472354-b33ff0c44a43?w=800&h=400&fit=crop&crop=center', 'https://camara.lidera.srv.br/transparencia', 0, 1, 1, 5, 'slide', 'ltr', '2025-09-26 07:52:24', '2025-09-26 07:52:24'),
(2, 'Conheça Nossos Vereadores', 'Representantes eleitos trabalhando pelo desenvolvimento e bem-estar da população.', 'https://images.unsplash.com/photo-1577962917302-cd874c4e31d2?w=800&h=400&fit=crop&crop=center', 'https://camara.lidera.srv.br/vereadores', 0, 2, 1, 4, 'slide', 'ltr', '2025-09-26 07:52:24', '2025-09-26 07:52:24'),
(3, 'Sessões da Câmara', 'Assista às sessões ao vivo e acompanhe as discussões sobre projetos de lei e políticas públicas.', 'https://images.unsplash.com/photo-1589829545856-d10d557cf95f?w=800&h=400&fit=crop&crop=center', 'https://camara.lidera.srv.br/sessoes', 0, 3, 1, 6, 'fade', 'ltr', '2025-09-26 07:52:24', '2025-09-26 07:52:24'),
(4, 'Portal da Transparência', 'Acesse informações sobre gastos públicos, contratos e prestação de contas da administração.', 'https://images.unsplash.com/photo-1454165804606-c3d57bc86b40?w=800&h=400&fit=crop&crop=center', '#', 1, 4, 1, 5, 'slide', 'ltr', '2025-09-26 07:52:24', '2025-09-26 07:52:24'),
(5, 'Ouvidoria Municipal', 'Canal direto para sugestões, reclamações e elogios. Sua voz é importante para nós.', 'https://images.unsplash.com/photo-1556761175-b413da4baf72?w=800&h=400&fit=crop&crop=center', 'https://camara.lidera.srv.br/ouvidoria', 0, 5, 1, 4, 'slide', 'ltr', '2025-09-26 07:52:24', '2025-09-26 07:52:24');

-- --------------------------------------------------------

--
-- Estrutura para tabela `themes`
--

CREATE TABLE `themes` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `slug` varchar(255) NOT NULL,
  `primary_color` varchar(255) NOT NULL DEFAULT '#6f42c1',
  `secondary_color` varchar(255) NOT NULL DEFAULT '#e83e8c',
  `accent_color` varchar(255) DEFAULT NULL,
  `primary_dark` varchar(255) DEFAULT NULL,
  `light` varchar(255) DEFAULT NULL,
  `border` varchar(255) DEFAULT NULL,
  `text_muted` varchar(255) DEFAULT NULL,
  `success_bg` varchar(255) DEFAULT NULL,
  `success_text` varchar(255) DEFAULT NULL,
  `info_bg` varchar(255) DEFAULT NULL,
  `info_text` varchar(255) DEFAULT NULL,
  `warning_bg` varchar(255) DEFAULT NULL,
  `warning_text` varchar(255) DEFAULT NULL,
  `danger_bg` varchar(255) DEFAULT NULL,
  `danger_text` varchar(255) DEFAULT NULL,
  `secondary_bg` varchar(255) DEFAULT NULL,
  `secondary_text` varchar(255) DEFAULT NULL,
  `menu_bg` varchar(255) DEFAULT NULL,
  `footer_bg` varchar(255) DEFAULT NULL,
  `section_bg` varchar(255) DEFAULT NULL,
  `start_date` date DEFAULT NULL,
  `end_date` date DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 0,
  `is_scheduled` tinyint(1) NOT NULL DEFAULT 0,
  `ribbon_enabled` tinyint(1) NOT NULL DEFAULT 0,
  `ribbon_variant` varchar(255) DEFAULT NULL,
  `ribbon_campaign_label` varchar(255) DEFAULT NULL,
  `ribbon_campaign_link_url` varchar(255) DEFAULT NULL,
  `ribbon_campaign_link_external` tinyint(1) NOT NULL DEFAULT 0,
  `ribbon_label` varchar(255) DEFAULT NULL,
  `ribbon_link_url` varchar(255) DEFAULT NULL,
  `ribbon_link_external` tinyint(1) NOT NULL DEFAULT 0,
  `ribbon_primary` varchar(255) DEFAULT NULL,
  `ribbon_base` varchar(255) DEFAULT NULL,
  `ribbon_stroke` varchar(255) DEFAULT NULL,
  `mourning_enabled` tinyint(1) NOT NULL DEFAULT 0,
  `ribbon_mourning_label` varchar(255) DEFAULT NULL,
  `ribbon_mourning_link_url` varchar(255) DEFAULT NULL,
  `ribbon_mourning_link_external` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `themes`
--

INSERT INTO `themes` (`id`, `name`, `slug`, `primary_color`, `secondary_color`, `accent_color`, `primary_dark`, `light`, `border`, `text_muted`, `success_bg`, `success_text`, `info_bg`, `info_text`, `warning_bg`, `warning_text`, `danger_bg`, `danger_text`, `secondary_bg`, `secondary_text`, `menu_bg`, `footer_bg`, `section_bg`, `start_date`, `end_date`, `is_active`, `is_scheduled`, `ribbon_enabled`, `ribbon_variant`, `ribbon_campaign_label`, `ribbon_campaign_link_url`, `ribbon_campaign_link_external`, `ribbon_label`, `ribbon_link_url`, `ribbon_link_external`, `ribbon_primary`, `ribbon_base`, `ribbon_stroke`, `mourning_enabled`, `ribbon_mourning_label`, `ribbon_mourning_link_url`, `ribbon_mourning_link_external`, `created_at`, `updated_at`) VALUES
(1, 'Outubro Rosa', 'outubro-rosa', '#e83e8c', '#ff6fa8', '#d63384', '#1e3a5f', '#f8f9fa', '#e9ecef', '#6c757d', '#d1e7dd', '#0f5132', '#cff4fc', '#055160', '#fff3cd', '#664d03', '#f8d7da', '#842029', '#e2e3e5', '#41464b', 'linear-gradient(135deg, #e83e8c 0%, #ff6fa8 100%)', 'linear-gradient(135deg, #e83e8c 0%, #ff6fa8 100%)', '#fff0f6', '2025-10-13', '2025-10-31', 0, 0, 1, NULL, 'Outubro Rosa', NULL, 0, NULL, NULL, 0, '#000000', '#000000', '#000000', 1, 'Luto Oficial por Luiz da Silva', NULL, 0, '2025-10-11 09:47:05', '2025-10-13 13:46:27'),
(2, 'Novembro Azul', 'novembro-azul', '#007bff', '#0056b3', '#0d6efd', '#1e3a5f', '#f8f9fa', '#e9ecef', '#6c757d', '#d1e7dd', '#0f5132', '#cff4fc', '#055160', '#fff3cd', '#664d03', '#f8d7da', '#842029', '#e2e3e5', '#41464b', 'linear-gradient(135deg, #007bff 0%, #0056b3 100%)', 'linear-gradient(135deg, #007bff 0%, #0056b3 100%)', '#f0f7ff', '2025-11-01', '2025-11-30', 0, 1, 1, NULL, NULL, NULL, 0, NULL, NULL, 0, '#000000', '#000000', '#000000', 0, NULL, NULL, 0, '2025-10-11 09:47:05', '2025-10-12 10:26:56'),
(3, 'Setembro Amarelo', 'setembro-amarelo', '#ffc107', '#e0a800', '#ffcd39', '#1e3a5f', '#f8f9fa', '#e9ecef', '#6c757d', '#d1e7dd', '#0f5132', '#cff4fc', '#055160', '#fff3cd', '#664d03', '#f8d7da', '#842029', '#e2e3e5', '#41464b', 'linear-gradient(135deg, #ffc107 0%, #e0a800 100%)', 'linear-gradient(135deg, #ffc107 0%, #e0a800 100%)', '#fff9e6', '2025-09-01', '2025-09-30', 0, 1, 1, NULL, NULL, NULL, 0, NULL, NULL, 0, '#000000', '#000000', '#000000', 0, NULL, NULL, 0, '2025-10-11 09:47:05', '2025-10-12 10:26:56'),
(4, 'Natal', 'natal', '#dc3545', '#28a745', '#c82333', '#1e3a5f', '#f8f9fa', '#e9ecef', '#6c757d', '#d1e7dd', '#0f5132', '#cff4fc', '#055160', '#fff3cd', '#664d03', '#f8d7da', '#842029', '#e2e3e5', '#41464b', 'linear-gradient(135deg, #dc3545 0%, #28a745 100%)', 'linear-gradient(135deg, #dc3545 0%, #28a745 100%)', '#fff5f5', '2025-12-01', '2025-12-31', 0, 1, 1, NULL, NULL, NULL, 0, NULL, NULL, 0, '#000000', '#000000', '#000000', 0, NULL, NULL, 0, '2025-10-11 09:47:05', '2025-10-12 10:26:56'),
(5, 'Padrão Verde', 'padrao-verde', '#28a745', '#20c997', '#2ecc71', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'linear-gradient(135deg, #28a745 0%, #20c997 100%)', 'linear-gradient(135deg, #28a745 0%, #20c997 100%)', '#f3fff6', '2025-10-13', NULL, 1, 0, 0, NULL, NULL, NULL, 0, NULL, NULL, 0, NULL, NULL, NULL, 0, NULL, NULL, 0, '2025-10-12 10:26:56', '2025-10-13 13:46:27'),
(6, 'Padrão Vermelho', 'padrao-vermelho', '#dc3545', '#c82333', '#ff4d4f', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'linear-gradient(135deg, #dc3545 0%, #c82333 100%)', 'linear-gradient(135deg, #dc3545 0%, #c82333 100%)', '#fff5f5', NULL, NULL, 0, 0, 0, NULL, NULL, NULL, 0, NULL, NULL, 0, NULL, NULL, NULL, 0, NULL, NULL, 0, '2025-10-12 10:26:56', '2025-10-12 10:26:56'),
(7, 'Padrão Azul', 'padrao-azul', '#0d6efd', '#0b5ed7', '#1e90ff', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'linear-gradient(135deg, #0d6efd 0%, #0b5ed7 100%)', 'linear-gradient(135deg, #0d6efd 0%, #0b5ed7 100%)', '#f0f7ff', NULL, NULL, 0, 0, 0, NULL, NULL, NULL, 0, NULL, NULL, 0, NULL, NULL, NULL, 0, NULL, NULL, 0, '2025-10-12 10:26:56', '2025-10-12 10:26:56'),
(8, 'Padrão Luto', 'padrao-luto', '#000000', '#343a40', '#212529', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'linear-gradient(135deg, #000000 0%, #343a40 100%)', 'linear-gradient(135deg, #000000 0%, #343a40 100%)', '#f8f9fa', NULL, NULL, 0, 0, 1, 'mourning_black', NULL, NULL, 0, NULL, NULL, 0, NULL, NULL, NULL, 0, NULL, NULL, 0, '2025-10-12 10:26:56', '2025-10-12 10:26:56');

-- --------------------------------------------------------

--
-- Estrutura para tabela `tipo_contratos`
--

CREATE TABLE `tipo_contratos` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `nome` varchar(255) NOT NULL,
  `descricao` text DEFAULT NULL,
  `ativo` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `tipo_sessaos`
--

CREATE TABLE `tipo_sessaos` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `nome` varchar(100) NOT NULL,
  `slug` varchar(100) NOT NULL,
  `descricao` text DEFAULT NULL,
  `cor` varchar(7) NOT NULL DEFAULT '#007bff',
  `icone` varchar(50) NOT NULL DEFAULT 'fas fa-gavel',
  `ativo` tinyint(1) NOT NULL DEFAULT 1,
  `ordem` int(11) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `tipo_sessaos`
--

INSERT INTO `tipo_sessaos` (`id`, `nome`, `slug`, `descricao`, `cor`, `icone`, `ativo`, `ordem`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 'Sessão Ordinária', 'sessao-ordinaria', 'Sessões regulares realizadas conforme calendário oficial da Câmara Municipal.', '#3b82f6', 'fas fa-calendar-alt', 1, 1, '2025-09-26 07:52:14', '2025-09-26 07:52:14', NULL),
(2, 'Sessão Extraordinária', 'sessao-extraordinaria', 'Sessões especiais convocadas para tratar de assuntos urgentes ou específicos.', '#ef4444', 'fas fa-exclamation-triangle', 1, 2, '2025-09-26 07:52:14', '2025-09-26 07:52:14', NULL),
(3, 'Sessão Solene', 'sessao-solene', 'Sessões cerimoniais para homenagens, outorga de títulos e eventos especiais.', '#8b5cf6', 'fas fa-award', 1, 3, '2025-09-26 07:52:14', '2025-09-26 07:52:14', NULL),
(4, 'Audiência Pública', 'audiencia-publica', 'Sessões abertas para participação e manifestação da população sobre temas específicos.', '#10b981', 'fas fa-users', 1, 4, '2025-09-26 07:52:14', '2025-09-26 07:52:14', NULL),
(5, 'Sessão Especial', 'sessao-especial', 'Sessões temáticas ou comemorativas sobre assuntos de interesse público.', '#f59e0b', 'fas fa-star', 1, 5, '2025-09-26 07:52:14', '2025-09-26 07:52:14', NULL);

-- --------------------------------------------------------

--
-- Estrutura para tabela `users`
--

CREATE TABLE `users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `phone` varchar(255) DEFAULT NULL,
  `birth_date` date DEFAULT NULL,
  `address` text DEFAULT NULL,
  `last_login_at` timestamp NULL DEFAULT NULL,
  `role` enum('admin','cidadao','secretario','vereador','presidente','funcionario','ouvidor') DEFAULT 'cidadao',
  `especialidade` varchar(255) DEFAULT NULL,
  `bio` text DEFAULT NULL,
  `foto` varchar(255) DEFAULT NULL,
  `pode_gerenciar_esic` tinyint(1) NOT NULL DEFAULT 0,
  `pode_gerenciar_ouvidoria` tinyint(1) NOT NULL DEFAULT 0,
  `pode_visualizar_relatorios` tinyint(1) NOT NULL DEFAULT 0,
  `pode_responder_manifestacoes` tinyint(1) NOT NULL DEFAULT 0,
  `recebe_notificacao_email` tinyint(1) NOT NULL DEFAULT 1,
  `recebe_notificacao_sistema` tinyint(1) NOT NULL DEFAULT 1,
  `data_inicio_ouvidor` date DEFAULT NULL,
  `data_fim_ouvidor` date DEFAULT NULL,
  `ramal` varchar(255) DEFAULT NULL,
  `tipo_ouvidor` enum('geral','especializado','setorial') DEFAULT NULL,
  `cargo` varchar(255) DEFAULT NULL,
  `setor` varchar(255) DEFAULT NULL,
  `observacoes` text DEFAULT NULL,
  `active` tinyint(1) NOT NULL DEFAULT 1,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `email_verification_token` varchar(255) DEFAULT NULL,
  `terms_accepted_at` timestamp NULL DEFAULT NULL,
  `privacy_accepted_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `remember_token` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `cpf` varchar(255) DEFAULT NULL,
  `rg` varchar(255) DEFAULT NULL,
  `data_nascimento` date DEFAULT NULL,
  `sexo` varchar(255) DEFAULT NULL,
  `estado_civil` varchar(255) DEFAULT NULL,
  `profissao` varchar(255) DEFAULT NULL,
  `telefone` varchar(255) DEFAULT NULL,
  `celular` varchar(255) DEFAULT NULL,
  `cep` varchar(255) DEFAULT NULL,
  `endereco` varchar(255) DEFAULT NULL,
  `numero` varchar(255) DEFAULT NULL,
  `complemento` varchar(255) DEFAULT NULL,
  `bairro` varchar(255) DEFAULT NULL,
  `cidade` varchar(255) DEFAULT NULL,
  `estado` varchar(255) DEFAULT NULL,
  `titulo_eleitor` varchar(255) DEFAULT NULL,
  `zona_eleitoral` varchar(255) DEFAULT NULL,
  `secao_eleitoral` varchar(255) DEFAULT NULL,
  `status_verificacao` varchar(255) DEFAULT NULL,
  `motivo_rejeicao` text DEFAULT NULL,
  `verificado_em` datetime DEFAULT NULL,
  `verificado_por` bigint(20) UNSIGNED DEFAULT NULL,
  `pode_assinar` tinyint(1) NOT NULL DEFAULT 0,
  `pode_criar_comite` tinyint(1) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `phone`, `birth_date`, `address`, `last_login_at`, `role`, `especialidade`, `bio`, `foto`, `pode_gerenciar_esic`, `pode_gerenciar_ouvidoria`, `pode_visualizar_relatorios`, `pode_responder_manifestacoes`, `recebe_notificacao_email`, `recebe_notificacao_sistema`, `data_inicio_ouvidor`, `data_fim_ouvidor`, `ramal`, `tipo_ouvidor`, `cargo`, `setor`, `observacoes`, `active`, `email_verified_at`, `email_verification_token`, `terms_accepted_at`, `privacy_accepted_at`, `password`, `remember_token`, `created_at`, `updated_at`, `cpf`, `rg`, `data_nascimento`, `sexo`, `estado_civil`, `profissao`, `telefone`, `celular`, `cep`, `endereco`, `numero`, `complemento`, `bairro`, `cidade`, `estado`, `titulo_eleitor`, `zona_eleitoral`, `secao_eleitoral`, `status_verificacao`, `motivo_rejeicao`, `verificado_em`, `verificado_por`, `pode_assinar`, `pode_criar_comite`) VALUES
(2, 'Teste Cidadão Atualizado', 'secretario@camara.gov.br', '(11) 88888-8888', '1990-01-01', 'Rua Teste Atualizada, 456', NULL, 'cidadao', NULL, NULL, NULL, 0, 0, 0, 0, 1, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, '2025-09-26 07:51:52', NULL, NULL, NULL, '$2y$12$v6v04JXI0DUH7CfCiNC2G.AhKTEM5f9xiZt8uKaCiU5jyPrTLd7We', NULL, '2025-09-26 07:12:31', '2025-09-30 12:36:21', '12345678900', '12.345.678-9', NULL, 'M', 'solteiro', 'Desenvolvedor', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, 0),
(3, 'Maria Oliveira Costa', 'editor@camara.gov.br', NULL, NULL, NULL, NULL, 'cidadao', NULL, NULL, NULL, 0, 0, 0, 0, 1, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, '2025-09-26 07:51:53', NULL, NULL, NULL, '$2y$12$aNMhTd2FfMREIpaevs.Rj.ufiozjicgaoh/d.PNIcKc6NMtwzzS4W', NULL, '2025-09-26 07:12:32', '2025-09-28 20:41:44', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, 0),
(4, 'Carlos Eduardo Pereira', 'carlos.pereira@camara.gov.br', NULL, NULL, NULL, NULL, 'cidadao', NULL, NULL, NULL, 0, 0, 0, 0, 1, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, '2025-09-26 07:51:54', NULL, NULL, NULL, '$2y$12$0ib07maSdnrEzDm4IdRlru3WdlmAOSevXgd12noRJsU.eBJYQ0P8u', NULL, '2025-09-26 07:12:33', '2025-09-28 20:41:44', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, 0),
(5, 'Ana Paula Rodrigues', 'ana.rodrigues@camara.gov.br', NULL, NULL, NULL, NULL, 'cidadao', NULL, NULL, NULL, 0, 0, 0, 0, 1, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, '2025-09-26 07:51:54', NULL, NULL, NULL, '$2y$12$RPmXMQ2GfePbxlN7YGOly.8mhEsOcOcxqFqijPhHQOX6EpbNdb3NK', NULL, '2025-09-26 07:12:33', '2025-09-28 20:41:44', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, 0),
(6, 'José da Silva', 'jose.silva@email.com', NULL, NULL, NULL, NULL, 'cidadao', NULL, NULL, NULL, 0, 0, 0, 0, 1, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, '2025-09-26 07:51:55', NULL, NULL, NULL, '$2y$12$21cg74RenX9Rnbjs/bHklOXGCmMRqVsZCM7uOuRGNyQylSS1xYwq6', NULL, '2025-09-26 07:12:34', '2025-09-28 20:41:44', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, 0),
(7, 'Pedro Santos Oliveira', 'pedro.santos@email.com', NULL, NULL, NULL, NULL, 'cidadao', NULL, NULL, NULL, 0, 0, 0, 0, 1, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, '2025-09-26 07:51:56', NULL, NULL, NULL, '$2y$12$SNptL/uqFzqnP3BnTqIrV.ARqKIboeFbj4rNJgUNz0qZJACxJJ7Vi', NULL, '2025-09-26 07:12:35', '2025-09-28 20:41:44', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, 0),
(8, 'Fernanda Lima Costa', 'esic@camara.gov.br', NULL, NULL, NULL, NULL, 'cidadao', NULL, NULL, NULL, 0, 0, 0, 0, 1, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, '2025-09-26 07:51:57', NULL, NULL, NULL, '$2y$12$O.IpGVBEWC0ND9fo8cPkTe5emZigWfCZj9zTQk/pUsDog7.4EGwki', NULL, '2025-09-26 07:12:36', '2025-09-28 20:41:44', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, 0),
(11, 'Administrador do Sistema', 'admin@camara.gov.br', NULL, NULL, NULL, NULL, 'admin', NULL, NULL, NULL, 0, 0, 0, 0, 1, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, '2025-09-26 07:51:51', NULL, NULL, NULL, '$2y$12$Y7G6UzpbYUaPIiYNb./h.OHwrsFSx1w0HN4a78A3FpWEsgG0AaEj2', 'tjeF8OH4BieA5RBKy3GA7GGbISW1iN85SGkTyEy0YpwoRt1yV4eIU8nbg9bf', '2025-09-26 07:20:44', '2025-09-30 10:36:50', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, 0),
(12, 'BRUNO ANDERSON CRUZ DE ALMEIDA', 'brunoanderson1@gmail.com', '(65) 99920-5908', '1986-05-10', 'Condomínio Rio Cachoeirinha, 480, Condomínio Rio Cachoeirinha - Jardim Imperial, Cuiabá/MT - CEP: 78075905', NULL, 'cidadao', NULL, NULL, NULL, 0, 0, 0, 0, 1, 1, NULL, NULL, NULL, NULL, 'Professor Licenciatura', 'Educação', 'Professor Licenciatura', 1, '2025-09-28 09:12:15', NULL, '2025-09-28 09:11:21', '2025-09-28 09:11:21', '$2y$12$Y7G6UzpbYUaPIiYNb./h.OHwrsFSx1w0HN4a78A3FpWEsgG0AaEj2', 'pCbQbif2bu1y4PBbIlaDhttRyK5t32in8y9ac9NCcZF5QPdoYnP8FbgeBzlL', '2025-09-28 09:11:21', '2025-09-30 19:59:08', '00807569135', '15801462', NULL, 'M', 'casado', 'Lenhador', '6599205608', '(65) 99920-5908', '78075905', 'Condomínio Rio Cachoeirinha', '480', 'Condomínio Rio Cachoeirinha', 'Jardim Imperial', 'Cuiabá', 'MT', '560000000012', '0034', '0012', 'verificado', NULL, '2025-09-30 05:45:50', 12, 1, 1),
(14, 'Teste Usuario', 'teste@teste.com', NULL, NULL, NULL, NULL, 'cidadao', NULL, NULL, NULL, 0, 0, 0, 0, 1, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, '2025-09-29 11:33:45', NULL, NULL, NULL, '$2y$12$7JavCfcoUih39V4LSZiJEuvNHqMmu7/a6bFGmGZW5BDoofwYGNodW', NULL, '2025-09-29 11:33:46', '2025-09-29 11:59:14', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, 0),
(15, 'João Silva Santos', 'cidadao_6@temp.com', NULL, NULL, NULL, NULL, 'cidadao', NULL, NULL, NULL, 0, 0, 0, 0, 1, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, '$2y$12$YECb5RWKMEqLZoB2p5tUCuBC.jxW4Fz08OKSfnkxjh67JXh2anYra', NULL, '2025-09-29 11:48:17', '2025-09-29 11:48:17', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, 0),
(16, 'Maria Oliveira Costa', 'cidadao_14@temp.com', NULL, NULL, NULL, NULL, 'cidadao', NULL, NULL, NULL, 0, 0, 0, 0, 1, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, '$2y$12$AHAzxXsBYQA6zqKzmKmDoujvwoN7u48ImvdqKb3V4pttEKaLN4Uqm', NULL, '2025-09-29 11:48:18', '2025-09-29 11:48:18', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, 0),
(17, 'Carlos Eduardo Pereira', 'cidadao_15@temp.com', NULL, NULL, NULL, NULL, 'cidadao', NULL, NULL, NULL, 0, 0, 0, 0, 1, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, '$2y$12$vpvu6PwzR/9Ikv7ntVimEeUurKLgpUStC1bT2NTpI7.m//th7Rh5K', NULL, '2025-09-29 11:48:19', '2025-09-29 11:48:19', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, 0),
(18, 'Ana Paula Rodrigues', 'cidadao_16@temp.com', NULL, NULL, NULL, NULL, 'cidadao', NULL, NULL, NULL, 0, 0, 0, 0, 1, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, '$2y$12$N1qId6VjBk3qy1146AANSOUGeiIL72CNTrr3YrrJ.JAnNVf/aKhwe', NULL, '2025-09-29 11:48:20', '2025-09-29 11:48:20', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, 0),
(19, 'José da Silva', 'cidadao_17@temp.com', NULL, NULL, NULL, NULL, 'cidadao', NULL, NULL, NULL, 0, 0, 0, 0, 1, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, '$2y$12$dm215YN34dOOEUaS9x/t/u6cGCrrpmAoZxBJke.C0YgL4wNm9TUvO', NULL, '2025-09-29 11:48:21', '2025-09-29 11:48:21', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, 0),
(20, 'Pedro Santos Oliveira', 'cidadao_18@temp.com', NULL, NULL, NULL, NULL, 'cidadao', NULL, NULL, NULL, 0, 0, 0, 0, 1, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, '$2y$12$tjQqaRRR6xF/EUUvgDqIZOqCcbvfWSikl3lXTdSI52KAkrbXvk7BC', NULL, '2025-09-29 11:48:21', '2025-09-29 11:48:21', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, 0),
(21, 'Fernanda Lima Costa', 'cidadao_19@temp.com', NULL, NULL, NULL, NULL, 'cidadao', NULL, NULL, NULL, 0, 0, 0, 0, 1, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, '$2y$12$WwUEECttEz/IP9eLgv1/Reh.n1wI7rgNpRB.TjKtMW2cEOZXcyQG2', NULL, '2025-09-29 11:48:23', '2025-09-29 11:48:23', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, 0),
(22, 'BRUNO ANDERSON CRUZ DE ALMEIDA', 'cidadao_20@temp.com', NULL, NULL, NULL, NULL, 'cidadao', NULL, NULL, NULL, 0, 0, 0, 0, 1, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, '$2y$12$wu4fHJNk9uu1iTGfonfNw./VqjWrxdz.G6mSq9Re4tLNJeAwm7NDu', NULL, '2025-09-29 11:48:24', '2025-09-29 11:48:24', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, 0),
(24, 'Secretário Teste', 'secretario@teste.com', NULL, NULL, NULL, NULL, 'secretario', NULL, NULL, NULL, 0, 0, 0, 0, 1, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, '2025-09-29 12:01:44', NULL, NULL, NULL, '$2y$12$ePH1R9QiLdLCZVn8ieu0zebf.DNipE2P133XquskB7jmZs5wQPw0K', NULL, '2025-09-29 12:01:44', '2025-09-29 12:01:44', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, 0),
(25, 'Vereador Teste', 'vereador@teste.com', NULL, NULL, NULL, NULL, 'vereador', NULL, NULL, NULL, 0, 0, 0, 0, 1, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, '2025-09-29 12:01:44', NULL, NULL, NULL, '$2y$12$VtcZc3MiU0nM2FE7XIT6SOd/A04wnlC8wW7yFAp2ajvLA6fBbXIVC', NULL, '2025-09-29 12:01:44', '2025-09-29 12:01:44', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, 0),
(26, 'Presidente Teste', 'presidente@teste.com', NULL, NULL, NULL, NULL, 'presidente', NULL, NULL, NULL, 0, 0, 0, 0, 1, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, '2025-09-29 12:01:45', NULL, NULL, NULL, '$2y$12$3PKfE9tNYyepqFw3ccMSOuw./iJ7w06iG4kaH73/B1nqNc3SE5Toe', NULL, '2025-09-29 12:01:45', '2025-09-29 12:01:45', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, 0),
(27, 'Funcionário Teste', 'funcionario@teste.com', NULL, NULL, NULL, NULL, 'funcionario', NULL, NULL, NULL, 0, 0, 0, 0, 1, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, '2025-09-29 12:01:45', NULL, NULL, NULL, '$2y$12$JT5B3SjNQQJTysiRt5py0uUth86ccqo.Yxz55EptiwcNkRbARXxTK', NULL, '2025-09-29 12:01:45', '2025-09-29 12:01:45', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, 0),
(29, 'Admin Teste', 'admin@teste.com', NULL, NULL, NULL, NULL, 'admin', NULL, NULL, NULL, 0, 0, 0, 0, 1, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, '2025-10-01 08:05:45', NULL, NULL, NULL, '$2y$12$.zm40Av4XLF9UBYoHiaXSu3Dk7AsixBFzgkBSIvIUyizW3nF5xj2y', NULL, '2025-10-01 08:05:45', '2025-10-01 08:05:45', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, 0),
(30, 'Admin', 'admin@test.com', NULL, NULL, NULL, NULL, 'admin', NULL, NULL, NULL, 0, 0, 0, 0, 1, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, '2025-10-03 10:32:32', NULL, NULL, NULL, '$2y$12$DIj0AxkOzOfWVKChhDa35eRdyUBZKx2EFszJhHhRh2g53otCTEaF2', NULL, '2025-10-03 10:32:32', '2025-10-03 10:32:32', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, 0),
(31, 'GISELE FERNANDA', 'bruno@lideratecnologia.com.br', NULL, NULL, NULL, NULL, 'cidadao', NULL, NULL, NULL, 0, 0, 0, 0, 1, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, '2025-10-14 07:35:20', NULL, '2025-10-14 07:34:41', '2025-10-14 07:34:41', '$2y$12$3mWvqI3Ov/uCef/l3h6TN.cmCfcAXGdx68aI8ZwMjJ4K6d3m9hrTq', NULL, '2025-10-14 07:34:41', '2025-10-14 07:38:05', '01704264162', NULL, '2000-10-10', 'F', NULL, NULL, NULL, '(65) 99920-5608', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'pendente', NULL, NULL, NULL, 0, 0),
(32, 'Ouvidor', 'ouvidor@camara.gov.br', NULL, NULL, NULL, NULL, 'ouvidor', NULL, NULL, NULL, 1, 1, 1, 1, 1, 1, NULL, NULL, NULL, NULL, 'Ouvidor', 'Ouvidoria', 'Ouvidor\r\nouvidor@camara.gov.br\r\nadmin123', 1, '2025-10-17 14:23:17', NULL, NULL, NULL, '$2y$12$dKROveeGWkjqnxxS70TnKOxwPAdv7HdmEg2NAPxQvGCoRYkmQgq3G', NULL, '2025-10-17 14:23:18', '2025-10-22 13:22:31', NULL, NULL, '1986-01-10', NULL, NULL, NULL, '65999205608', NULL, NULL, 'AV. das Palmeiras, SN, Condomínio Rio Cachoeirinha, 480', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, 0),
(33, 'Ouvidor Teste', 'ouvidor@teste.com', NULL, NULL, NULL, NULL, 'ouvidor', 'geral', NULL, NULL, 1, 0, 0, 1, 1, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, '2025-10-17 15:24:03', NULL, NULL, NULL, '$2y$12$OTlgevyfV688EBSCwHfm7eYDfHUs8PVo5yqwpys8XZsZvgm4NxCMi', NULL, '2025-10-17 15:24:03', '2025-10-20 17:38:56', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, 0),
(34, 'Cidadão Teste', 'cidadao@teste.com', NULL, NULL, NULL, NULL, 'cidadao', NULL, NULL, NULL, 0, 0, 0, 0, 1, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, '2025-10-20 19:03:55', NULL, NULL, NULL, '$2y$12$aCFCc4Tx/zP8Z47WeejNaui1jdyzSNKkOLYVt7vTDQwoCmK18o8lC', NULL, '2025-10-20 19:03:56', '2025-10-20 19:03:56', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, 0);

-- --------------------------------------------------------

--
-- Estrutura para tabela `vereadores`
--

CREATE TABLE `vereadores` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `nome` varchar(255) NOT NULL,
  `nome_parlamentar` varchar(255) DEFAULT NULL,
  `partido` varchar(20) NOT NULL,
  `email` varchar(255) NOT NULL,
  `telefone` varchar(255) DEFAULT NULL,
  `biografia` text DEFAULT NULL,
  `foto` varchar(255) DEFAULT NULL,
  `foto_tipo` varchar(255) DEFAULT 'path',
  `data_nascimento` date DEFAULT NULL,
  `profissao` varchar(255) DEFAULT NULL,
  `escolaridade` varchar(255) DEFAULT NULL,
  `endereco` text DEFAULT NULL,
  `observacoes` text DEFAULT NULL,
  `status` enum('ativo','inativo','licenciado') NOT NULL DEFAULT 'ativo',
  `inicio_mandato` date NOT NULL,
  `fim_mandato` date NOT NULL,
  `legislatura` int(11) NOT NULL,
  `comissoes` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`comissoes`)),
  `presidente` tinyint(1) NOT NULL DEFAULT 0,
  `vice_presidente` tinyint(1) NOT NULL DEFAULT 0,
  `presidente_inicio` date DEFAULT NULL,
  `presidente_fim` date DEFAULT NULL,
  `vice_inicio` date DEFAULT NULL,
  `vice_fim` date DEFAULT NULL,
  `redes_sociais` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`redes_sociais`)),
  `proposicoes` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `vereadores`
--

INSERT INTO `vereadores` (`id`, `nome`, `nome_parlamentar`, `partido`, `email`, `telefone`, `biografia`, `foto`, `foto_tipo`, `data_nascimento`, `profissao`, `escolaridade`, `endereco`, `observacoes`, `status`, `inicio_mandato`, `fim_mandato`, `legislatura`, `comissoes`, `presidente`, `vice_presidente`, `presidente_inicio`, `presidente_fim`, `vice_inicio`, `vice_fim`, `redes_sociais`, `proposicoes`, `created_at`, `updated_at`) VALUES
(1, 'Carlos Eduardo Pereira', 'Vereador Carlos Pereira', 'PSDB', 'carlos.pereira@camara.gov.br', '11966666666', 'Formado em Administração Pública, Carlos Eduardo Pereira tem 15 anos de experiência em gestão municipal. Durante seu mandato, tem focado em projetos de educação, saúde pública e desenvolvimento urbano sustentável. Atualmente exerce a função de Presidente da Câmara Municipal.', '67', 'media_id', NULL, NULL, NULL, NULL, NULL, 'ativo', '2021-01-01', '2024-12-31', 2021, '[\"comissao-educacao\"]', 1, 0, '2023-01-01', NULL, NULL, NULL, '{\"facebook\":\"https:\\/\\/facebook.com\\/vereadorcarlospereira\",\"instagram\":\"@vereadorcarlospereira\",\"twitter\":\"@carlospereira_vr\"}', 'PL 001/2021 - Programa Municipal de Alfabetização Digital; PL 015/2022 - Criação de Centros de Saúde Comunitários; PL 028/2023 - Incentivo ao Transporte Sustentável', '2025-09-26 07:51:57', '2025-10-14 15:56:50'),
(2, 'Ana Paula Rodrigues', 'Vereadora Ana Paula', 'PL', 'ana.rodrigues@camara.gov.br', '11955555555', 'Assistente Social com mestrado em Políticas Sociais, Ana Paula Rodrigues é uma defensora incansável dos direitos das mulheres e das políticas de inclusão social. Atua há 12 anos no terceiro setor.', '69', 'media_id', NULL, NULL, NULL, NULL, NULL, 'ativo', '2021-01-01', '2024-12-31', 2021, '[\"comissao-direitos-humanos\",\"comissao-saude\"]', 0, 1, NULL, NULL, NULL, NULL, '{\"facebook\":\"https:\\/\\/facebook.com\\/vereadoraanapaula\",\"instagram\":\"@vereadoraanapaula\",\"linkedin\":\"ana-paula-rodrigues-vereadora\"}', 'PL 008/2021 - Casa de Apoio à Mulher Vítima de Violência; PL 022/2022 - Programa Municipal de Capacitação Profissional Feminina; PL 035/2023 - Creches Noturnas para Mães Trabalhadoras', '2025-09-26 07:51:57', '2025-10-14 16:03:51'),
(3, 'Roberto Silva Mendes', 'Vereador Roberto Mendes', 'MDB', 'roberto.mendes@camara.gov.br', '11911111111', 'Empresário do setor de construção civil, Roberto Silva Mendes dedica-se às questões de infraestrutura urbana e desenvolvimento econômico do município.', '71', 'media_id', NULL, NULL, NULL, NULL, NULL, 'ativo', '2021-01-01', '2024-12-31', 2021, '[\"comissao-obras\",\"comissao-financas\"]', 0, 0, NULL, NULL, NULL, NULL, '{\"facebook\":\"https:\\/\\/facebook.com\\/vereadorrobertomendes\",\"instagram\":\"@robertomendes_vereador\"}', 'PL 012/2021 - Modernização da Infraestrutura Viária; PL 025/2022 - Incentivos para Pequenas Empresas Locais; PL 031/2023 - Programa de Construção Sustentável', '2025-09-26 07:51:57', '2025-10-14 15:58:03'),
(4, 'Maria José Santos', 'Vereadora Maria José', 'PDT', 'maria.santos@camara.gov.br', '11922222222', 'Professora aposentada com 30 anos de magistério, Maria José Santos é especialista em educação infantil e políticas educacionais. Dedica seu mandato à melhoria da qualidade do ensino público municipal.', '72', 'media_id', NULL, NULL, NULL, NULL, NULL, 'ativo', '2021-01-01', '2024-12-31', 2021, '[\"comissao-educacao\",\"comissao-cultura\"]', 0, 0, NULL, NULL, NULL, NULL, '{\"facebook\":\"https:\\/\\/facebook.com\\/vereadoramariajose\",\"instagram\":\"@mariajose_vereadora\"}', 'PL 005/2021 - Ampliação do Ensino Integral; PL 018/2022 - Biblioteca Comunitária em Cada Bairro; PL 029/2023 - Programa de Alfabetização de Adultos', '2025-09-26 07:51:57', '2025-10-14 16:04:37'),
(5, 'João Batista Lima', 'Vereador João Batista', 'PP', 'joao.lima@camara.gov.br', '11933333333', 'Agricultor familiar e líder comunitário, João Batista Lima representa os interesses da zona rural do município. Atua na defesa da agricultura sustentável e do desenvolvimento rural.', '74', 'media_id', NULL, NULL, NULL, NULL, NULL, 'ativo', '2021-01-01', '2024-12-31', 2021, '[\"comissao-agricultura\",\"comissao-meio-ambiente\"]', 0, 0, NULL, NULL, NULL, NULL, '{\"facebook\":\"https:\\/\\/facebook.com\\/vereadorjoaobatista\",\"instagram\":\"@joaobatista_rural\"}', 'PL 007/2021 - Incentivo à Agricultura Familiar; PL 020/2022 - Programa de Reflorestamento Municipal; PL 033/2023 - Centro de Comercialização de Produtos Rurais', '2025-09-26 07:51:57', '2025-10-14 15:57:17'),
(6, 'Fernanda Costa', 'Vereadora Fernanda', 'PSOL', 'fernanda.costa@camara.gov.br', '11944444444', 'Advogada especializada em direitos humanos e ativista social. Fernanda Costa luta pelos direitos da juventude, LGBTQIA+ e pela transparência na gestão pública.', '66', 'media_id', NULL, NULL, NULL, NULL, NULL, 'ativo', '2021-01-01', '2024-12-31', 2021, '[\"comissao-direitos-humanos\",\"comissao-juventude\"]', 0, 0, NULL, NULL, NULL, NULL, '{\"facebook\":\"https:\\/\\/facebook.com\\/vereadorafernanda\",\"instagram\":\"@fernanda_vereadora\",\"twitter\":\"@fernandacosta_vr\"}', 'PL 010/2021 - Centro de Referência LGBTQIA+; PL 024/2022 - Programa Jovem Empreendedor; PL 037/2023 - Portal da Transparência Cidadã', '2025-09-26 07:51:57', '2025-10-14 16:04:14'),
(7, 'Antônio Carlos Oliveira', 'Vereador Antônio Carlos', 'PL', 'antonio.oliveira@camara.gov.br', '11977777777', 'Ex-policial militar e especialista em segurança pública. Antônio Carlos Oliveira dedica seu mandato às questões de segurança urbana, trânsito e proteção civil.', '65', 'media_id', NULL, NULL, NULL, NULL, NULL, 'ativo', '2021-01-01', '2024-12-31', 2021, '[\"comissao-seguranca\",\"comissao-transito\"]', 0, 0, NULL, NULL, NULL, NULL, '{\"facebook\":\"https:\\/\\/facebook.com\\/vereadorantoniocarlos\",\"instagram\":\"@antoniocarlos_seguranca\",\"linkedin\":\"antonio-carlos-oliveira-vereador\"}', 'PL 003/2021 - Ampliação do Sistema de Videomonitoramento; PL 016/2022 - Programa Ronda Escolar; PL 030/2023 - Central de Emergências Integrada', '2025-09-26 07:51:57', '2025-10-13 15:37:35'),
(8, 'Patrícia Almeida', 'Vereadora Patrícia', 'REPUBLICANOS', 'patricia.almeida@camara.gov.br', '11988888888', 'Enfermeira com especialização em saúde pública. Patrícia Almeida atua na defesa da saúde municipal, com foco na atenção básica e na saúde da mulher e da criança.', '70', 'media_id', NULL, NULL, NULL, NULL, NULL, 'ativo', '2021-01-01', '2024-12-31', 2021, '[\"comissao-saude\",\"comissao-assistencia-social\"]', 0, 0, NULL, NULL, NULL, NULL, '{\"facebook\":\"https:\\/\\/facebook.com\\/vereadorapatricia\",\"instagram\":\"@patricia_saude\"}', 'PL 006/2021 - Ampliação das UBS; PL 019/2022 - Programa Saúde da Mulher; PL 032/2023 - Centro de Especialidades Médicas', '2025-09-26 07:51:57', '2025-10-14 16:04:54'),
(9, 'Marcos Vinícius Silva', 'Vereador Marcos Vinícius', 'UNIÃO', 'marcos.silva@camara.gov.br', '11999999999', 'Jovem empreendedor e especialista em tecnologia. Marcos Vinícius Silva trabalha pela modernização da gestão pública e pelo desenvolvimento da economia digital no município.', '68', 'media_id', NULL, NULL, NULL, NULL, NULL, 'ativo', '2021-01-01', '2024-12-31', 2021, '[\"comissao-tecnologia\",\"comissao-desenvolvimento-economico\"]', 0, 0, NULL, NULL, NULL, NULL, '{\"facebook\":\"https:\\/\\/facebook.com\\/vereadormarcosvinicius\",\"instagram\":\"@marcosvinicius_tech\",\"twitter\":\"@marcosvinicius_vr\",\"linkedin\":\"marcos-vinicius-silva-vereador\"}', 'PL 004/2021 - Cidade Inteligente Digital; PL 017/2022 - Hub de Inovação Municipal; PL 034/2023 - Programa de Inclusão Digital para Idosos', '2025-09-26 07:51:57', '2025-10-14 15:57:46');

--
-- Índices para tabelas despejadas
--

--
-- Índices de tabela `acesso_rapido`
--
ALTER TABLE `acesso_rapido`
  ADD PRIMARY KEY (`id`);

--
-- Índices de tabela `assinatura_eletronicas`
--
ALTER TABLE `assinatura_eletronicas`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `assinatura_eletronicas_cpf_unique` (`cpf`),
  ADD UNIQUE KEY `assinatura_eletronicas_hash_assinatura_unique` (`hash_assinatura`),
  ADD KEY `assinatura_eletronicas_validado_por_foreign` (`validado_por`),
  ADD KEY `assinatura_eletronicas_comite_iniciativa_popular_id_status_index` (`comite_iniciativa_popular_id`,`status`),
  ADD KEY `assinatura_eletronicas_cpf_comite_iniciativa_popular_id_index` (`cpf`,`comite_iniciativa_popular_id`),
  ADD KEY `assinatura_eletronicas_data_assinatura_index` (`data_assinatura`);

--
-- Índices de tabela `cache`
--
ALTER TABLE `cache`
  ADD PRIMARY KEY (`key`);

--
-- Índices de tabela `cache_locks`
--
ALTER TABLE `cache_locks`
  ADD PRIMARY KEY (`key`);

--
-- Índices de tabela `carta_servicos`
--
ALTER TABLE `carta_servicos`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `carta_servicos_codigo_servico_unique` (`codigo_servico`),
  ADD KEY `carta_servicos_criado_por_foreign` (`criado_por`),
  ADD KEY `carta_servicos_atualizado_por_foreign` (`atualizado_por`),
  ADD KEY `carta_servicos_categoria_ativo_index` (`categoria`,`ativo`),
  ADD KEY `carta_servicos_codigo_servico_index` (`codigo_servico`),
  ADD KEY `carta_servicos_publicado_ativo_index` (`publicado`,`ativo`);

--
-- Índices de tabela `carta_servico_avaliacoes`
--
ALTER TABLE `carta_servico_avaliacoes`
  ADD PRIMARY KEY (`id`),
  ADD KEY `carta_servico_avaliacoes_aprovado_por_foreign` (`aprovado_por`),
  ADD KEY `carta_servico_avaliacoes_carta_servico_id_aprovado_index` (`carta_servico_id`,`aprovado`),
  ADD KEY `carta_servico_avaliacoes_nota_index` (`nota`);

--
-- Índices de tabela `carta_servico_categorias`
--
ALTER TABLE `carta_servico_categorias`
  ADD PRIMARY KEY (`id`),
  ADD KEY `carta_servico_categorias_ativo_index` (`ativo`),
  ADD KEY `carta_servico_categorias_ordem_exibicao_index` (`ordem_exibicao`);

--
-- Índices de tabela `comite_iniciativa_populars`
--
ALTER TABLE `comite_iniciativa_populars`
  ADD PRIMARY KEY (`id`),
  ADD KEY `comite_iniciativa_populars_validado_por_foreign` (`validado_por`);

--
-- Índices de tabela `configuracao_gerais`
--
ALTER TABLE `configuracao_gerais`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `configuracao_gerais_chave_unique` (`chave`);

--
-- Índices de tabela `contratos`
--
ALTER TABLE `contratos`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `contratos_numero_unique` (`numero`),
  ADD KEY `contratos_tipo_contrato_id_foreign` (`tipo_contrato_id`),
  ADD KEY `contratos_status_publico_index` (`status`,`publico`),
  ADD KEY `contratos_ano_referencia_index` (`ano_referencia`),
  ADD KEY `contratos_data_inicio_data_fim_index` (`data_inicio`,`data_fim`);

--
-- Índices de tabela `contrato_aditivos`
--
ALTER TABLE `contrato_aditivos`
  ADD PRIMARY KEY (`id`),
  ADD KEY `contrato_aditivos_contrato_id_numero_index` (`contrato_id`,`numero`),
  ADD KEY `contrato_aditivos_tipo_index` (`tipo`),
  ADD KEY `contrato_aditivos_data_assinatura_index` (`data_assinatura`);

--
-- Índices de tabela `contrato_fiscalizacaos`
--
ALTER TABLE `contrato_fiscalizacaos`
  ADD PRIMARY KEY (`id`),
  ADD KEY `contrato_fiscalizacaos_contrato_id_data_fiscalizacao_index` (`contrato_id`,`data_fiscalizacao`),
  ADD KEY `contrato_fiscalizacaos_tipo_fiscalizacao_index` (`tipo_fiscalizacao`),
  ADD KEY `contrato_fiscalizacaos_status_execucao_index` (`status_execucao`),
  ADD KEY `contrato_fiscalizacaos_status_regularizacao_index` (`status_regularizacao`);

--
-- Índices de tabela `despesas`
--
ALTER TABLE `despesas`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `despesas_numero_empenho_unique` (`numero_empenho`),
  ADD KEY `despesas_ano_referencia_mes_referencia_index` (`ano_referencia`,`mes_referencia`),
  ADD KEY `despesas_categoria_index` (`categoria`),
  ADD KEY `despesas_favorecido_index` (`favorecido`),
  ADD KEY `despesas_status_index` (`status`),
  ADD KEY `despesas_data_empenho_index` (`data_empenho`);

--
-- Índices de tabela `documentos`
--
ALTER TABLE `documentos`
  ADD PRIMARY KEY (`id`),
  ADD KEY `documentos_usuario_upload_id_foreign` (`usuario_upload_id`),
  ADD KEY `documentos_tipo_status_index` (`tipo`,`status`),
  ADD KEY `documentos_data_documento_publico_index` (`data_documento`,`publico`),
  ADD KEY `documentos_categoria_index` (`categoria`),
  ADD KEY `documentos_numero_documento_index` (`numero_documento`);

--
-- Índices de tabela `esic_mensagens`
--
ALTER TABLE `esic_mensagens`
  ADD PRIMARY KEY (`id`),
  ADD KEY `esic_mensagens_esic_solicitacao_id_created_at_index` (`esic_solicitacao_id`,`created_at`),
  ADD KEY `esic_mensagens_usuario_id_tipo_remetente_index` (`usuario_id`,`tipo_remetente`),
  ADD KEY `esic_mensagens_canal_comunicacao_index` (`canal_comunicacao`),
  ADD KEY `esic_mensagens_lida_index` (`lida`);

--
-- Índices de tabela `esic_movimentacoes`
--
ALTER TABLE `esic_movimentacoes`
  ADD PRIMARY KEY (`id`),
  ADD KEY `esic_movimentacoes_usuario_id_foreign` (`usuario_id`),
  ADD KEY `esic_movimentacoes_esic_solicitacao_id_data_movimentacao_index` (`esic_solicitacao_id`,`data_movimentacao`),
  ADD KEY `esic_movimentacoes_status_index` (`status`);

--
-- Índices de tabela `esic_solicitacoes`
--
ALTER TABLE `esic_solicitacoes`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `esic_solicitacoes_protocolo_unique` (`protocolo`),
  ADD KEY `esic_solicitacoes_responsavel_id_foreign` (`responsavel_id`),
  ADD KEY `esic_solicitacoes_status_data_limite_resposta_index` (`status`,`data_limite_resposta`),
  ADD KEY `esic_solicitacoes_categoria_status_index` (`categoria`,`status`),
  ADD KEY `esic_solicitacoes_tipo_pessoa_index` (`tipo_pessoa`),
  ADD KEY `esic_solicitacoes_user_id_foreign` (`user_id`);

--
-- Índices de tabela `esic_usuarios`
--
ALTER TABLE `esic_usuarios`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `esic_usuarios_email_unique` (`email`),
  ADD UNIQUE KEY `esic_usuarios_cpf_unique` (`cpf`),
  ADD KEY `esic_usuarios_email_ativo_index` (`email`,`ativo`),
  ADD KEY `esic_usuarios_cpf_ativo_index` (`cpf`,`ativo`);

--
-- Índices de tabela `eventos`
--
ALTER TABLE `eventos`
  ADD PRIMARY KEY (`id`),
  ADD KEY `eventos_data_evento_index` (`data_evento`),
  ADD KEY `eventos_tipo_index` (`tipo`),
  ADD KEY `eventos_data_evento_tipo_index` (`data_evento`,`tipo`),
  ADD KEY `eventos_ativo_data_evento_index` (`ativo`,`data_evento`),
  ADD KEY `eventos_vereador_id_foreign` (`vereador_id`),
  ADD KEY `eventos_sessao_id_foreign` (`sessao_id`),
  ADD KEY `eventos_licitacao_id_foreign` (`licitacao_id`),
  ADD KEY `eventos_esic_solicitacao_id_foreign` (`esic_solicitacao_id`),
  ADD KEY `eventos_user_id_foreign` (`user_id`);

--
-- Índices de tabela `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

--
-- Índices de tabela `folha_pagamento`
--
ALTER TABLE `folha_pagamento`
  ADD PRIMARY KEY (`id`),
  ADD KEY `folha_pagamento_ano_referencia_mes_referencia_index` (`ano_referencia`,`mes_referencia`),
  ADD KEY `folha_pagamento_cargo_index` (`cargo`),
  ADD KEY `folha_pagamento_lotacao_index` (`lotacao`),
  ADD KEY `folha_pagamento_vinculo_index` (`vinculo`),
  ADD KEY `folha_pagamento_situacao_index` (`situacao`);

--
-- Índices de tabela `hero_configurations`
--
ALTER TABLE `hero_configurations`
  ADD PRIMARY KEY (`id`),
  ADD KEY `hero_configurations_imagem_topo_id_foreign` (`imagem_topo_id`),
  ADD KEY `hero_configurations_imagem_descricao_id_foreign` (`imagem_descricao_id`);

--
-- Índices de tabela `jobs`
--
ALTER TABLE `jobs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `jobs_queue_index` (`queue`);

--
-- Índices de tabela `job_batches`
--
ALTER TABLE `job_batches`
  ADD PRIMARY KEY (`id`);

--
-- Índices de tabela `leis`
--
ALTER TABLE `leis`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `leis_slug_unique` (`slug`),
  ADD KEY `leis_tipo_exercicio_index` (`tipo`,`exercicio`),
  ADD KEY `leis_numero_exercicio_index` (`numero`,`exercicio`),
  ADD KEY `leis_data_index` (`data`),
  ADD KEY `leis_ativo_index` (`ativo`);

--
-- Índices de tabela `licitacao_documentos`
--
ALTER TABLE `licitacao_documentos`
  ADD PRIMARY KEY (`id`),
  ADD KEY `licitacao_documentos_licitacao_id_publico_index` (`licitacao_id`,`publico`),
  ADD KEY `licitacao_documentos_tipo_documento_index` (`tipo_documento`);

--
-- Índices de tabela `licitacoes`
--
ALTER TABLE `licitacoes`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `licitacoes_numero_processo_unique` (`numero_processo`),
  ADD KEY `licitacoes_ano_referencia_index` (`ano_referencia`),
  ADD KEY `licitacoes_modalidade_index` (`modalidade`),
  ADD KEY `licitacoes_status_index` (`status`),
  ADD KEY `licitacoes_data_abertura_index` (`data_abertura`),
  ADD KEY `licitacoes_data_publicacao_index` (`data_publicacao`);

--
-- Índices de tabela `manifestacao_anexos`
--
ALTER TABLE `manifestacao_anexos`
  ADD PRIMARY KEY (`id`),
  ADD KEY `manifestacao_anexos_uploaded_by_foreign` (`uploaded_by`),
  ADD KEY `manifestacao_anexos_manifestacao_id_tipo_anexo_index` (`manifestacao_id`,`tipo_anexo`),
  ADD KEY `manifestacao_anexos_nome_arquivo_index` (`nome_arquivo`),
  ADD KEY `manifestacao_anexos_hash_arquivo_index` (`hash_arquivo`);

--
-- Índices de tabela `media`
--
ALTER TABLE `media`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `media_filename_unique` (`file_name`),
  ADD UNIQUE KEY `media_uuid_unique` (`uuid`),
  ADD KEY `media_mime_type_index` (`mime_type`),
  ADD KEY `media_uploaded_by_index` (`uploaded_by`),
  ADD KEY `media_created_at_index` (`created_at`),
  ADD KEY `media_order_column_index` (`order_column`),
  ADD KEY `media_model_type_model_id_index` (`model_type`,`model_id`),
  ADD KEY `media_category_id_foreign` (`category_id`);

--
-- Índices de tabela `media_categories`
--
ALTER TABLE `media_categories`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `media_categories_slug_unique` (`slug`);

--
-- Índices de tabela `menus`
--
ALTER TABLE `menus`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `menus_slug_unique` (`slug`),
  ADD KEY `menus_posicao_ativo_ordem_index` (`posicao`,`ativo`,`ordem`),
  ADD KEY `menus_parent_id_ordem_index` (`parent_id`,`ordem`);

--
-- Índices de tabela `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Índices de tabela `model_has_permissions`
--
ALTER TABLE `model_has_permissions`
  ADD PRIMARY KEY (`permission_id`,`model_id`,`model_type`),
  ADD KEY `model_has_permissions_model_id_model_type_index` (`model_id`,`model_type`);

--
-- Índices de tabela `model_has_roles`
--
ALTER TABLE `model_has_roles`
  ADD PRIMARY KEY (`role_id`,`model_id`,`model_type`),
  ADD KEY `model_has_roles_model_id_model_type_index` (`model_id`,`model_type`);

--
-- Índices de tabela `noticias`
--
ALTER TABLE `noticias`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `noticias_slug_unique` (`slug`),
  ADD KEY `noticias_autor_id_foreign` (`autor_id`),
  ADD KEY `noticias_status_data_publicacao_index` (`status`,`data_publicacao`),
  ADD KEY `noticias_destaque_status_index` (`destaque`,`status`),
  ADD KEY `noticias_categoria_index` (`categoria`);

--
-- Índices de tabela `notificacoes`
--
ALTER TABLE `notificacoes`
  ADD PRIMARY KEY (`id`),
  ADD KEY `notificacoes_notificavel_type_notificavel_id_index` (`notificavel_type`,`notificavel_id`),
  ADD KEY `notificacoes_notificavel_type_notificavel_id_lida_index` (`notificavel_type`,`notificavel_id`,`lida`),
  ADD KEY `notificacoes_tipo_enviada_index` (`tipo`,`enviada`),
  ADD KEY `notificacoes_agendada_para_enviada_index` (`agendada_para`,`enviada`),
  ADD KEY `notificacoes_manifestacao_id_index` (`manifestacao_id`);

--
-- Índices de tabela `ouvidoria_manifestacoes`
--
ALTER TABLE `ouvidoria_manifestacoes`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `ouvidoria_manifestacoes_protocolo_unique` (`protocolo`),
  ADD KEY `ouvidoria_manifestacoes_ouvidor_responsavel_id_foreign` (`ouvidor_responsavel_id`),
  ADD KEY `ouvidoria_manifestacoes_respondida_por_foreign` (`respondida_por`),
  ADD KEY `ouvidoria_manifestacoes_protocolo_index` (`protocolo`),
  ADD KEY `ouvidoria_manifestacoes_tipo_status_index` (`tipo`,`status`),
  ADD KEY `ouvidoria_manifestacoes_status_prazo_resposta_index` (`status`,`prazo_resposta`),
  ADD KEY `ouvidoria_manifestacoes_esic_usuario_id_status_index` (`esic_usuario_id`,`status`),
  ADD KEY `ouvidoria_manifestacoes_created_at_tipo_index` (`created_at`,`tipo`),
  ADD KEY `ouvidoria_manifestacoes_status_data_mudanca_status_index` (`status`,`data_mudanca_status`);

--
-- Índices de tabela `ouvidoria_movimentacoes`
--
ALTER TABLE `ouvidoria_movimentacoes`
  ADD PRIMARY KEY (`id`),
  ADD KEY `ouvidoria_movimentacoes_usuario_id_foreign` (`usuario_id`),
  ADD KEY `idx_ouv_mov_manifest_data` (`ouvidoria_manifestacao_id`,`data_movimentacao`),
  ADD KEY `idx_ouv_mov_status` (`status`);

--
-- Índices de tabela `paginas_conteudo`
--
ALTER TABLE `paginas_conteudo`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `paginas_conteudo_slug_unique` (`slug`),
  ADD KEY `paginas_conteudo_slug_index` (`slug`),
  ADD KEY `paginas_conteudo_ativo_index` (`ativo`),
  ADD KEY `paginas_conteudo_ordem_index` (`ordem`);

--
-- Índices de tabela `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  ADD PRIMARY KEY (`email`);

--
-- Índices de tabela `permissions`
--
ALTER TABLE `permissions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `permissions_name_guard_name_unique` (`name`,`guard_name`),
  ADD KEY `permissions_module_action_index` (`module`,`action`),
  ADD KEY `permissions_is_active_module_index` (`is_active`,`module`),
  ADD KEY `permissions_is_system_index` (`is_system`);

--
-- Índices de tabela `permission_role`
--
ALTER TABLE `permission_role`
  ADD PRIMARY KEY (`id`),
  ADD KEY `permission_role_role_id_foreign` (`role_id`),
  ADD KEY `permission_role_permission_id_foreign` (`permission_id`);

--
-- Índices de tabela `permission_user`
--
ALTER TABLE `permission_user`
  ADD PRIMARY KEY (`id`),
  ADD KEY `permission_user_user_id_foreign` (`user_id`),
  ADD KEY `permission_user_permission_id_foreign` (`permission_id`);

--
-- Índices de tabela `projetos_lei`
--
ALTER TABLE `projetos_lei`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `projetos_lei_numero_projeto_ano_tipo_unique` (`numero`,`ano`,`tipo`),
  ADD UNIQUE KEY `projetos_lei_slug_unique` (`slug`),
  ADD KEY `projetos_lei_autor_id_foreign` (`autor_id`),
  ADD KEY `projetos_lei_status_legislatura_index` (`status`,`legislatura`),
  ADD KEY `projetos_lei_tipo_ano_index` (`tipo`,`ano`),
  ADD KEY `projetos_lei_categoria_index` (`categoria`),
  ADD KEY `projetos_lei_comite_iniciativa_popular_id_foreign` (`comite_iniciativa_popular_id`),
  ADD KEY `idx_protocolo_ano_tipo` (`protocolo_ano`,`tipo`),
  ADD KEY `idx_status_data_protocolo` (`status`,`data_protocolo`),
  ADD KEY `idx_consulta_publica_ativa` (`consulta_publica_ativa`);

--
-- Índices de tabela `projeto_lei_coautor`
--
ALTER TABLE `projeto_lei_coautor`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `projeto_lei_coautor_projeto_lei_id_vereador_id_unique` (`projeto_lei_id`,`vereador_id`),
  ADD KEY `projeto_lei_coautor_vereador_id_foreign` (`vereador_id`);

--
-- Índices de tabela `receitas`
--
ALTER TABLE `receitas`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `receitas_codigo_receita_unique` (`codigo_receita`),
  ADD KEY `receitas_ano_referencia_mes_referencia_index` (`ano_referencia`,`mes_referencia`),
  ADD KEY `receitas_categoria_index` (`categoria`),
  ADD KEY `receitas_status_index` (`status`);

--
-- Índices de tabela `roles`
--
ALTER TABLE `roles`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `roles_name_guard_name_unique` (`name`,`guard_name`),
  ADD KEY `roles_is_active_priority_index` (`is_active`,`priority`),
  ADD KEY `roles_is_system_index` (`is_system`);

--
-- Índices de tabela `role_has_permissions`
--
ALTER TABLE `role_has_permissions`
  ADD PRIMARY KEY (`permission_id`,`role_id`),
  ADD KEY `role_has_permissions_role_id_foreign` (`role_id`);

--
-- Índices de tabela `role_user`
--
ALTER TABLE `role_user`
  ADD PRIMARY KEY (`id`),
  ADD KEY `role_user_user_id_foreign` (`user_id`),
  ADD KEY `role_user_role_id_foreign` (`role_id`);

--
-- Índices de tabela `sessao_projeto_lei`
--
ALTER TABLE `sessao_projeto_lei`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `sessao_projeto_lei_sessao_id_projeto_lei_id_unique` (`sessao_id`,`projeto_lei_id`),
  ADD KEY `sessao_projeto_lei_projeto_lei_id_foreign` (`projeto_lei_id`),
  ADD KEY `sessao_projeto_lei_ordem_pauta_index` (`ordem_pauta`);

--
-- Índices de tabela `sessao_vereador`
--
ALTER TABLE `sessao_vereador`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `sessao_vereador_sessao_id_vereador_id_unique` (`sessao_id`,`vereador_id`),
  ADD KEY `sessao_vereador_vereador_id_foreign` (`vereador_id`),
  ADD KEY `sessao_vereador_presente_index` (`presente`);

--
-- Índices de tabela `sessions`
--
ALTER TABLE `sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sessions_user_id_index` (`user_id`),
  ADD KEY `sessions_last_activity_index` (`last_activity`);

--
-- Índices de tabela `sessoes`
--
ALTER TABLE `sessoes`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `sessoes_numero_sessao_legislatura_unique` (`numero_sessao`,`legislatura`),
  ADD KEY `sessoes_data_sessao_tipo_index` (`data_sessao`,`tipo`),
  ADD KEY `sessoes_status_legislatura_index` (`status`,`legislatura`),
  ADD KEY `sessoes_presidente_id_foreign` (`presidente_id`),
  ADD KEY `sessoes_secretario_id_foreign` (`secretario_id`),
  ADD KEY `sessoes_tipo_sessao_id_index` (`tipo_sessao_id`);

--
-- Índices de tabela `slides`
--
ALTER TABLE `slides`
  ADD PRIMARY KEY (`id`);

--
-- Índices de tabela `themes`
--
ALTER TABLE `themes`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `themes_slug_unique` (`slug`);

--
-- Índices de tabela `tipo_contratos`
--
ALTER TABLE `tipo_contratos`
  ADD PRIMARY KEY (`id`);

--
-- Índices de tabela `tipo_sessaos`
--
ALTER TABLE `tipo_sessaos`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `tipo_sessaos_nome_unique` (`nome`),
  ADD UNIQUE KEY `tipo_sessaos_slug_unique` (`slug`),
  ADD KEY `tipo_sessaos_ativo_ordem_index` (`ativo`,`ordem`),
  ADD KEY `tipo_sessaos_slug_index` (`slug`);

--
-- Índices de tabela `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_unique` (`email`),
  ADD UNIQUE KEY `users_cpf_unique` (`cpf`),
  ADD UNIQUE KEY `users_titulo_eleitor_unique` (`titulo_eleitor`);

--
-- Índices de tabela `vereadores`
--
ALTER TABLE `vereadores`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `vereadores_email_unique` (`email`),
  ADD KEY `vereadores_status_legislatura_index` (`status`,`legislatura`),
  ADD KEY `vereadores_partido_index` (`partido`),
  ADD KEY `vereadores_presidente_index` (`presidente`,`presidente_inicio`,`presidente_fim`),
  ADD KEY `vereadores_vice_index` (`vice_presidente`,`vice_inicio`,`vice_fim`);

--
-- AUTO_INCREMENT para tabelas despejadas
--

--
-- AUTO_INCREMENT de tabela `acesso_rapido`
--
ALTER TABLE `acesso_rapido`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT de tabela `assinatura_eletronicas`
--
ALTER TABLE `assinatura_eletronicas`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT de tabela `carta_servicos`
--
ALTER TABLE `carta_servicos`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `carta_servico_avaliacoes`
--
ALTER TABLE `carta_servico_avaliacoes`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `carta_servico_categorias`
--
ALTER TABLE `carta_servico_categorias`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `comite_iniciativa_populars`
--
ALTER TABLE `comite_iniciativa_populars`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT de tabela `configuracao_gerais`
--
ALTER TABLE `configuracao_gerais`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=23;

--
-- AUTO_INCREMENT de tabela `contratos`
--
ALTER TABLE `contratos`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `contrato_aditivos`
--
ALTER TABLE `contrato_aditivos`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `contrato_fiscalizacaos`
--
ALTER TABLE `contrato_fiscalizacaos`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `despesas`
--
ALTER TABLE `despesas`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `documentos`
--
ALTER TABLE `documentos`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `esic_mensagens`
--
ALTER TABLE `esic_mensagens`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=34;

--
-- AUTO_INCREMENT de tabela `esic_movimentacoes`
--
ALTER TABLE `esic_movimentacoes`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=47;

--
-- AUTO_INCREMENT de tabela `esic_solicitacoes`
--
ALTER TABLE `esic_solicitacoes`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT de tabela `esic_usuarios`
--
ALTER TABLE `esic_usuarios`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `eventos`
--
ALTER TABLE `eventos`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=118;

--
-- AUTO_INCREMENT de tabela `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `folha_pagamento`
--
ALTER TABLE `folha_pagamento`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `hero_configurations`
--
ALTER TABLE `hero_configurations`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT de tabela `jobs`
--
ALTER TABLE `jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `leis`
--
ALTER TABLE `leis`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT de tabela `licitacao_documentos`
--
ALTER TABLE `licitacao_documentos`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `licitacoes`
--
ALTER TABLE `licitacoes`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `manifestacao_anexos`
--
ALTER TABLE `manifestacao_anexos`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT de tabela `media`
--
ALTER TABLE `media`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=78;

--
-- AUTO_INCREMENT de tabela `media_categories`
--
ALTER TABLE `media_categories`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT de tabela `menus`
--
ALTER TABLE `menus`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=33;

--
-- AUTO_INCREMENT de tabela `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=128;

--
-- AUTO_INCREMENT de tabela `noticias`
--
ALTER TABLE `noticias`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT de tabela `notificacoes`
--
ALTER TABLE `notificacoes`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `ouvidoria_manifestacoes`
--
ALTER TABLE `ouvidoria_manifestacoes`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=41;

--
-- AUTO_INCREMENT de tabela `ouvidoria_movimentacoes`
--
ALTER TABLE `ouvidoria_movimentacoes`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=24;

--
-- AUTO_INCREMENT de tabela `paginas_conteudo`
--
ALTER TABLE `paginas_conteudo`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT de tabela `permissions`
--
ALTER TABLE `permissions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=134;

--
-- AUTO_INCREMENT de tabela `permission_role`
--
ALTER TABLE `permission_role`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `permission_user`
--
ALTER TABLE `permission_user`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=231;

--
-- AUTO_INCREMENT de tabela `projetos_lei`
--
ALTER TABLE `projetos_lei`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT de tabela `projeto_lei_coautor`
--
ALTER TABLE `projeto_lei_coautor`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT de tabela `receitas`
--
ALTER TABLE `receitas`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `roles`
--
ALTER TABLE `roles`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT de tabela `role_user`
--
ALTER TABLE `role_user`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT de tabela `sessao_projeto_lei`
--
ALTER TABLE `sessao_projeto_lei`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `sessao_vereador`
--
ALTER TABLE `sessao_vereador`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `sessoes`
--
ALTER TABLE `sessoes`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT de tabela `slides`
--
ALTER TABLE `slides`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT de tabela `themes`
--
ALTER TABLE `themes`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT de tabela `tipo_contratos`
--
ALTER TABLE `tipo_contratos`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `tipo_sessaos`
--
ALTER TABLE `tipo_sessaos`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT de tabela `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=35;

--
-- AUTO_INCREMENT de tabela `vereadores`
--
ALTER TABLE `vereadores`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- Restrições para tabelas despejadas
--

--
-- Restrições para tabelas `assinatura_eletronicas`
--
ALTER TABLE `assinatura_eletronicas`
  ADD CONSTRAINT `assinatura_eletronicas_comite_iniciativa_popular_id_foreign` FOREIGN KEY (`comite_iniciativa_popular_id`) REFERENCES `comite_iniciativa_populars` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `assinatura_eletronicas_validado_por_foreign` FOREIGN KEY (`validado_por`) REFERENCES `users` (`id`);

--
-- Restrições para tabelas `carta_servicos`
--
ALTER TABLE `carta_servicos`
  ADD CONSTRAINT `carta_servicos_atualizado_por_foreign` FOREIGN KEY (`atualizado_por`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `carta_servicos_criado_por_foreign` FOREIGN KEY (`criado_por`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Restrições para tabelas `carta_servico_avaliacoes`
--
ALTER TABLE `carta_servico_avaliacoes`
  ADD CONSTRAINT `carta_servico_avaliacoes_aprovado_por_foreign` FOREIGN KEY (`aprovado_por`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `carta_servico_avaliacoes_carta_servico_id_foreign` FOREIGN KEY (`carta_servico_id`) REFERENCES `carta_servicos` (`id`) ON DELETE CASCADE;

--
-- Restrições para tabelas `comite_iniciativa_populars`
--
ALTER TABLE `comite_iniciativa_populars`
  ADD CONSTRAINT `comite_iniciativa_populars_validado_por_foreign` FOREIGN KEY (`validado_por`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Restrições para tabelas `contratos`
--
ALTER TABLE `contratos`
  ADD CONSTRAINT `contratos_tipo_contrato_id_foreign` FOREIGN KEY (`tipo_contrato_id`) REFERENCES `tipo_contratos` (`id`) ON DELETE CASCADE;

--
-- Restrições para tabelas `contrato_aditivos`
--
ALTER TABLE `contrato_aditivos`
  ADD CONSTRAINT `contrato_aditivos_contrato_id_foreign` FOREIGN KEY (`contrato_id`) REFERENCES `contratos` (`id`) ON DELETE CASCADE;

--
-- Restrições para tabelas `contrato_fiscalizacaos`
--
ALTER TABLE `contrato_fiscalizacaos`
  ADD CONSTRAINT `contrato_fiscalizacaos_contrato_id_foreign` FOREIGN KEY (`contrato_id`) REFERENCES `contratos` (`id`) ON DELETE CASCADE;

--
-- Restrições para tabelas `documentos`
--
ALTER TABLE `documentos`
  ADD CONSTRAINT `documentos_usuario_upload_id_foreign` FOREIGN KEY (`usuario_upload_id`) REFERENCES `users` (`id`);

--
-- Restrições para tabelas `esic_mensagens`
--
ALTER TABLE `esic_mensagens`
  ADD CONSTRAINT `esic_mensagens_esic_solicitacao_id_foreign` FOREIGN KEY (`esic_solicitacao_id`) REFERENCES `esic_solicitacoes` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `esic_mensagens_usuario_id_foreign` FOREIGN KEY (`usuario_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Restrições para tabelas `esic_movimentacoes`
--
ALTER TABLE `esic_movimentacoes`
  ADD CONSTRAINT `esic_movimentacoes_esic_solicitacao_id_foreign` FOREIGN KEY (`esic_solicitacao_id`) REFERENCES `esic_solicitacoes` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `esic_movimentacoes_usuario_id_foreign` FOREIGN KEY (`usuario_id`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Restrições para tabelas `esic_solicitacoes`
--
ALTER TABLE `esic_solicitacoes`
  ADD CONSTRAINT `esic_solicitacoes_responsavel_id_foreign` FOREIGN KEY (`responsavel_id`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `esic_solicitacoes_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Restrições para tabelas `eventos`
--
ALTER TABLE `eventos`
  ADD CONSTRAINT `eventos_esic_solicitacao_id_foreign` FOREIGN KEY (`esic_solicitacao_id`) REFERENCES `esic_solicitacoes` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `eventos_licitacao_id_foreign` FOREIGN KEY (`licitacao_id`) REFERENCES `licitacoes` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `eventos_sessao_id_foreign` FOREIGN KEY (`sessao_id`) REFERENCES `sessoes` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `eventos_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `eventos_vereador_id_foreign` FOREIGN KEY (`vereador_id`) REFERENCES `vereadores` (`id`) ON DELETE SET NULL;

--
-- Restrições para tabelas `hero_configurations`
--
ALTER TABLE `hero_configurations`
  ADD CONSTRAINT `hero_configurations_imagem_descricao_id_foreign` FOREIGN KEY (`imagem_descricao_id`) REFERENCES `media` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `hero_configurations_imagem_topo_id_foreign` FOREIGN KEY (`imagem_topo_id`) REFERENCES `media` (`id`) ON DELETE SET NULL;

--
-- Restrições para tabelas `licitacao_documentos`
--
ALTER TABLE `licitacao_documentos`
  ADD CONSTRAINT `licitacao_documentos_licitacao_id_foreign` FOREIGN KEY (`licitacao_id`) REFERENCES `licitacoes` (`id`) ON DELETE CASCADE;

--
-- Restrições para tabelas `manifestacao_anexos`
--
ALTER TABLE `manifestacao_anexos`
  ADD CONSTRAINT `manifestacao_anexos_manifestacao_id_foreign` FOREIGN KEY (`manifestacao_id`) REFERENCES `ouvidoria_manifestacoes` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `manifestacao_anexos_uploaded_by_foreign` FOREIGN KEY (`uploaded_by`) REFERENCES `esic_usuarios` (`id`) ON DELETE SET NULL;

--
-- Restrições para tabelas `media`
--
ALTER TABLE `media`
  ADD CONSTRAINT `media_category_id_foreign` FOREIGN KEY (`category_id`) REFERENCES `media_categories` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `media_uploaded_by_foreign` FOREIGN KEY (`uploaded_by`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Restrições para tabelas `menus`
--
ALTER TABLE `menus`
  ADD CONSTRAINT `menus_parent_id_foreign` FOREIGN KEY (`parent_id`) REFERENCES `menus` (`id`) ON DELETE CASCADE;

--
-- Restrições para tabelas `model_has_permissions`
--
ALTER TABLE `model_has_permissions`
  ADD CONSTRAINT `model_has_permissions_permission_id_foreign` FOREIGN KEY (`permission_id`) REFERENCES `permissions` (`id`) ON DELETE CASCADE;

--
-- Restrições para tabelas `model_has_roles`
--
ALTER TABLE `model_has_roles`
  ADD CONSTRAINT `model_has_roles_role_id_foreign` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON DELETE CASCADE;

--
-- Restrições para tabelas `noticias`
--
ALTER TABLE `noticias`
  ADD CONSTRAINT `noticias_autor_id_foreign` FOREIGN KEY (`autor_id`) REFERENCES `users` (`id`);

--
-- Restrições para tabelas `notificacoes`
--
ALTER TABLE `notificacoes`
  ADD CONSTRAINT `notificacoes_manifestacao_id_foreign` FOREIGN KEY (`manifestacao_id`) REFERENCES `ouvidoria_manifestacoes` (`id`) ON DELETE CASCADE;

--
-- Restrições para tabelas `ouvidoria_manifestacoes`
--
ALTER TABLE `ouvidoria_manifestacoes`
  ADD CONSTRAINT `ouvidoria_manifestacoes_esic_usuario_id_foreign` FOREIGN KEY (`esic_usuario_id`) REFERENCES `esic_usuarios` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `ouvidoria_manifestacoes_ouvidor_responsavel_id_foreign` FOREIGN KEY (`ouvidor_responsavel_id`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `ouvidoria_manifestacoes_respondida_por_foreign` FOREIGN KEY (`respondida_por`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Restrições para tabelas `ouvidoria_movimentacoes`
--
ALTER TABLE `ouvidoria_movimentacoes`
  ADD CONSTRAINT `ouvidoria_movimentacoes_ouvidoria_manifestacao_id_foreign` FOREIGN KEY (`ouvidoria_manifestacao_id`) REFERENCES `ouvidoria_manifestacoes` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `ouvidoria_movimentacoes_usuario_id_foreign` FOREIGN KEY (`usuario_id`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Restrições para tabelas `projetos_lei`
--
ALTER TABLE `projetos_lei`
  ADD CONSTRAINT `projetos_lei_autor_id_foreign` FOREIGN KEY (`autor_id`) REFERENCES `vereadores` (`id`),
  ADD CONSTRAINT `projetos_lei_comite_iniciativa_popular_id_foreign` FOREIGN KEY (`comite_iniciativa_popular_id`) REFERENCES `comite_iniciativa_populars` (`id`) ON DELETE SET NULL;

--
-- Restrições para tabelas `projeto_lei_coautor`
--
ALTER TABLE `projeto_lei_coautor`
  ADD CONSTRAINT `projeto_lei_coautor_projeto_lei_id_foreign` FOREIGN KEY (`projeto_lei_id`) REFERENCES `projetos_lei` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `projeto_lei_coautor_vereador_id_foreign` FOREIGN KEY (`vereador_id`) REFERENCES `vereadores` (`id`) ON DELETE CASCADE;

--
-- Restrições para tabelas `role_has_permissions`
--
ALTER TABLE `role_has_permissions`
  ADD CONSTRAINT `role_has_permissions_permission_id_foreign` FOREIGN KEY (`permission_id`) REFERENCES `permissions` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `role_has_permissions_role_id_foreign` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON DELETE CASCADE;

--
-- Restrições para tabelas `sessao_projeto_lei`
--
ALTER TABLE `sessao_projeto_lei`
  ADD CONSTRAINT `sessao_projeto_lei_projeto_lei_id_foreign` FOREIGN KEY (`projeto_lei_id`) REFERENCES `projetos_lei` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `sessao_projeto_lei_sessao_id_foreign` FOREIGN KEY (`sessao_id`) REFERENCES `sessoes` (`id`) ON DELETE CASCADE;

--
-- Restrições para tabelas `sessao_vereador`
--
ALTER TABLE `sessao_vereador`
  ADD CONSTRAINT `sessao_vereador_sessao_id_foreign` FOREIGN KEY (`sessao_id`) REFERENCES `sessoes` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `sessao_vereador_vereador_id_foreign` FOREIGN KEY (`vereador_id`) REFERENCES `vereadores` (`id`) ON DELETE CASCADE;

--
-- Restrições para tabelas `sessoes`
--
ALTER TABLE `sessoes`
  ADD CONSTRAINT `sessoes_presidente_id_foreign` FOREIGN KEY (`presidente_id`) REFERENCES `vereadores` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `sessoes_secretario_id_foreign` FOREIGN KEY (`secretario_id`) REFERENCES `vereadores` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `sessoes_tipo_sessao_id_foreign` FOREIGN KEY (`tipo_sessao_id`) REFERENCES `tipo_sessaos` (`id`) ON DELETE SET NULL;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
