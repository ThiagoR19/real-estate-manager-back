-- Esquema MySQL para importar en DrawSQL o drawDB. Fuente: db/db.sql.

CREATE TABLE IF NOT EXISTS `inmobiliaria` (
    `id` int NOT NULL AUTO_INCREMENT,
    `nombre` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
    `telefono` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
    `ubicacion` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
    `dominio` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
    `imagenLogo` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
    `imagenBanner` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
    `imagenPrincipal` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
    `fechaCreacion` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (`id`),
    UNIQUE KEY `uq_Inmobiliaria_1` (`dominio`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `roles` (
    `id` int NOT NULL AUTO_INCREMENT,
    `nombre` varchar(80) COLLATE utf8mb4_unicode_ci NOT NULL,
    `ambito` enum('PLATAFORMA','INMOBILIARIA') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'INMOBILIARIA',
    PRIMARY KEY (`id`),
    UNIQUE KEY `uq_Roles_1` (`nombre`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `estadosComerciales` (
    `id` int NOT NULL AUTO_INCREMENT,
    `nombre` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
    PRIMARY KEY (`id`),
    UNIQUE KEY `uq_EstadosComerciales_1` (`nombre`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `servicios` (
    `id` int NOT NULL AUTO_INCREMENT,
    `nombre` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
    PRIMARY KEY (`id`),
    UNIQUE KEY `uq_Servicios_1` (`nombre`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `tiposNotificaciones` (
    `id` int NOT NULL AUTO_INCREMENT,
    `nombre` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
    PRIMARY KEY (`id`),
    UNIQUE KEY `uq_TiposNotificaciones_1` (`nombre`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `estadosVisitas` (
    `id` int NOT NULL AUTO_INCREMENT,
    `nombre` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
    PRIMARY KEY (`id`),
    UNIQUE KEY `uq_Estados_visitas_1` (`nombre`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `categorias` (
    `id` int NOT NULL AUTO_INCREMENT,
    `nombre` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
    PRIMARY KEY (`id`),
    UNIQUE KEY `uq_Categorías_1` (`nombre`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `tiposPropiedades` (
    `id` int NOT NULL AUTO_INCREMENT,
    `nombre` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
    PRIMARY KEY (`id`),
    UNIQUE KEY `uq_TiposPropiedades_1` (`nombre`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `tiposParticipacion` (
    `id` int NOT NULL AUTO_INCREMENT,
    `nombre` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
    PRIMARY KEY (`id`),
    UNIQUE KEY `uq_TiposParticipacion_1` (`nombre`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `estadosContratos` (
    `id` int NOT NULL AUTO_INCREMENT,
    `nombre` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
    PRIMARY KEY (`id`),
    UNIQUE KEY `uq_EstadosContratos_1` (`nombre`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `tiposContratos` (
    `id` int NOT NULL AUTO_INCREMENT,
    `nombre` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
    PRIMARY KEY (`id`),
    UNIQUE KEY `uq_TiposContratos_1` (`nombre`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `estadosPagos` (
    `id` int NOT NULL AUTO_INCREMENT,
    `nombre` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
    PRIMARY KEY (`id`),
    UNIQUE KEY `uq_Estados_pagos_1` (`nombre`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `estadosReportes` (
    `id` int NOT NULL AUTO_INCREMENT,
    `nombre` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
    PRIMARY KEY (`id`),
    UNIQUE KEY `uq_Estados_reportes_1` (`nombre`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `estadosCobros` (
    `id` int NOT NULL AUTO_INCREMENT,
    `nombre` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
    PRIMARY KEY (`id`),
    UNIQUE KEY `uq_Estados_cobros_1` (`nombre`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `conceptosPago` (
    `id` int NOT NULL AUTO_INCREMENT,
    `idInmobiliaria` int DEFAULT NULL,
    `tenantClave` int GENERATED ALWAYS AS (coalesce(`idInmobiliaria`,0)) STORED,
    `nombre` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
    `descripcion` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
    PRIMARY KEY (`id`),
    UNIQUE KEY `uq_ConceptosPago_tenant_id` (`id`,`tenantClave`),
    UNIQUE KEY `uq_ConceptosPago_1` (`tenantClave`,`nombre`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE INDEX `fk_ConceptosPago_inmobiliaria` ON `conceptosPago` (`idInmobiliaria`);

CREATE TABLE IF NOT EXISTS `ciudades` (
    `id` int NOT NULL AUTO_INCREMENT,
    `nombre` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
    PRIMARY KEY (`id`),
    UNIQUE KEY `uq_Ciudades_nombre` (`nombre`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `areas` (
    `id` int NOT NULL AUTO_INCREMENT,
    `idInmobiliaria` int NOT NULL,
    `idCiudad` int NOT NULL,
    PRIMARY KEY (`id`),
    UNIQUE KEY `uq_Areas_tenant_id` (`idInmobiliaria`,`id`),
    UNIQUE KEY `uq_Areas_tenant_ciudad` (`idInmobiliaria`,`idCiudad`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE INDEX `fk_Areas_ciudad` ON `areas` (`idCiudad`);

CREATE TABLE IF NOT EXISTS `personas` (
    `id` int NOT NULL AUTO_INCREMENT,
    `idInmobiliaria` int DEFAULT NULL,
    `tenantClave` int GENERATED ALWAYS AS (coalesce(`idInmobiliaria`,0)) STORED,
    `nombre` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
    `apellido` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
    `correo` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
    `dni` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
    `telefono` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
    `direccion` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
    `fotoPerfil` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
    `fechaCreacion` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (`id`),
    UNIQUE KEY `uq_Personas_tenant_id` (`idInmobiliaria`,`id`),
    UNIQUE KEY `uq_Personas_id_namespace` (`id`,`tenantClave`),
    UNIQUE KEY `uq_Personas_1` (`tenantClave`,`dni`),
    UNIQUE KEY `uq_Personas_2` (`tenantClave`,`correo`),
    CONSTRAINT `ck_Personas_id_inmobiliaria_positiva` CHECK (`idInmobiliaria` IS NULL OR `idInmobiliaria` > 0)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE INDEX `idx_Personas_1` ON `personas` (`apellido`,`nombre`);

CREATE TABLE IF NOT EXISTS `usuarios` (
    `id` int NOT NULL AUTO_INCREMENT,
    `idInmobiliaria` int DEFAULT NULL,
    `tenantClave` int GENERATED ALWAYS AS (coalesce(`idInmobiliaria`,0)) STORED,
    `idPersona` int NOT NULL,
    `idRol` int NOT NULL,
    `usuario` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
    `passwordHash` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
    `googleSub` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
    `fechaActivacion` datetime DEFAULT NULL,
    `ultimoAcceso` datetime DEFAULT NULL,
    `fechaCreacion` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (`id`),
    UNIQUE KEY `uq_Usuarios_1` (`idPersona`),
    UNIQUE KEY `uq_Usuarios_tenant_id` (`idInmobiliaria`,`id`),
    UNIQUE KEY `uq_Usuarios_2` (`tenantClave`,`usuario`),
    UNIQUE KEY `uq_Usuarios_3` (`tenantClave`,`googleSub`),
    CONSTRAINT `ck_Usuarios_id_inmobiliaria_positiva` CHECK (`idInmobiliaria` IS NULL OR `idInmobiliaria` > 0)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE INDEX `idx_Usuarios_1` ON `usuarios` (`idRol`);
CREATE INDEX `fk_005` ON `usuarios` (`idPersona`,`tenantClave`);

CREATE TABLE IF NOT EXISTS `tokensAcceso` (
    `id` int NOT NULL AUTO_INCREMENT,
    `idUsuario` int NOT NULL,
    `tokenHash` char(64) COLLATE utf8mb4_unicode_ci NOT NULL,
    `proposito` enum('ACTIVACION','RECUPERACION') COLLATE utf8mb4_unicode_ci NOT NULL,
    `fechaCreacion` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `fechaExpiracion` datetime NOT NULL,
    `fechaUso` datetime DEFAULT NULL,
    `intentosDni` tinyint UNSIGNED NOT NULL DEFAULT '0',
    PRIMARY KEY (`id`),
    UNIQUE KEY `uq_TokensAcceso_1` (`tokenHash`),
    CONSTRAINT `ck_19_1` CHECK (`fechaExpiracion` > `fechaCreacion`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE INDEX `idx_TokensAcceso_1` ON `tokensAcceso` (`idUsuario`,`proposito`,`fechaExpiracion`);

CREATE TABLE IF NOT EXISTS `sesionesRevocadas` (
    `tokenHash` char(64) COLLATE utf8mb4_unicode_ci NOT NULL,
    `idUsuario` int NOT NULL,
    `fechaExpiracion` datetime NOT NULL,
    `fechaRevocacion` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (`tokenHash`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE INDEX `idx_SesionesRevocadas_1` ON `sesionesRevocadas` (`fechaExpiracion`);
CREATE INDEX `fk_SesionesRevocadas_usuario` ON `sesionesRevocadas` (`idUsuario`);

CREATE TABLE IF NOT EXISTS `agentes` (
    `id` int NOT NULL AUTO_INCREMENT,
    `idInmobiliaria` int NOT NULL,
    `idPersona` int NOT NULL,
    `idArea` int DEFAULT NULL,
    PRIMARY KEY (`id`),
    UNIQUE KEY `uq_Agentes_tenant_id` (`idInmobiliaria`,`id`),
    UNIQUE KEY `uq_Agentes_1` (`idPersona`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE INDEX `fk_009` ON `agentes` (`idInmobiliaria`,`idPersona`);
CREATE INDEX `fk_010` ON `agentes` (`idInmobiliaria`,`idArea`);

CREATE TABLE IF NOT EXISTS `propietarios` (
    `id` int NOT NULL AUTO_INCREMENT,
    `idInmobiliaria` int NOT NULL,
    `idPersona` int NOT NULL,
    `cbu` varchar(22) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
    `alias` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
    `activo` tinyint(1) NOT NULL DEFAULT '1',
    PRIMARY KEY (`id`),
    UNIQUE KEY `uq_Propietarios_tenant_id` (`idInmobiliaria`,`id`),
    UNIQUE KEY `uq_Propietarios_1` (`idPersona`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE INDEX `fk_012` ON `propietarios` (`idInmobiliaria`,`idPersona`);

CREATE TABLE IF NOT EXISTS `inquilinos` (
    `id` int NOT NULL AUTO_INCREMENT,
    `idInmobiliaria` int NOT NULL,
    `idPersona` int NOT NULL,
    `activo` tinyint(1) NOT NULL DEFAULT '1',
    `idPropiedad` int DEFAULT NULL,
    PRIMARY KEY (`id`),
    UNIQUE KEY `uq_Inquilinos_tenant_id` (`idInmobiliaria`,`id`),
    UNIQUE KEY `uq_Inquilinos_persona` (`idPersona`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE INDEX `fk_Inquilinos_persona` ON `inquilinos` (`idInmobiliaria`,`idPersona`);
CREATE INDEX `fk_Inquilinos_propiedad` ON `inquilinos` (`idInmobiliaria`,`idPropiedad`);

CREATE TABLE IF NOT EXISTS `profesionales` (
    `id` int NOT NULL AUTO_INCREMENT,
    `idInmobiliaria` int NOT NULL,
    `idPersona` int NOT NULL,
    `profesion` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
    PRIMARY KEY (`id`),
    UNIQUE KEY `uq_Profesionales_tenant_id` (`idInmobiliaria`,`id`),
    UNIQUE KEY `uq_Profesionales_1` (`idPersona`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE INDEX `fk_016` ON `profesionales` (`idInmobiliaria`,`idPersona`);

CREATE TABLE IF NOT EXISTS `propiedades` (
    `id` int NOT NULL AUTO_INCREMENT,
    `idInmobiliaria` int NOT NULL,
    `idEstadoComercial` int NOT NULL,
    `idTipo` int NOT NULL,
    `operacion` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Venta',
    `idAgente` int DEFAULT NULL,
    `nombre` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
    `descripcion` text COLLATE utf8mb4_unicode_ci,
    `ubicacion` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
    `precio` decimal(12,2) DEFAULT NULL,
    `moneda` char(3) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'ARS',
    `publicada` tinyint(1) NOT NULL DEFAULT '0',
    `tamanio` decimal(10,2) DEFAULT NULL,
    `antiguedad` int DEFAULT NULL,
    `banios` int DEFAULT NULL,
    `habitaciones` int DEFAULT NULL,
    `datosContrato` json DEFAULT NULL,
    `fechaCreacion` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (`id`),
    UNIQUE KEY `uq_Propiedades_tenant_id` (`idInmobiliaria`,`id`),
    CONSTRAINT `ck_24_1` CHECK (`moneda` IN ('ARS','USD')),
    CONSTRAINT `ck_24_2` CHECK (`precio` IS NULL OR `precio` >= 0),
    CONSTRAINT `ck_24_3` CHECK (`tamanio` IS NULL OR `tamanio` > 0),
    CONSTRAINT `ck_24_4` CHECK (`operacion` IN ('Venta','Alquiler'))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE INDEX `idx_Propiedades_1` ON `propiedades` (`idInmobiliaria`,`publicada`);
CREATE INDEX `fk_018` ON `propiedades` (`idEstadoComercial`);
CREATE INDEX `fk_019` ON `propiedades` (`idTipo`);
CREATE INDEX `fk_020` ON `propiedades` (`idInmobiliaria`,`idAgente`);

CREATE TABLE IF NOT EXISTS `clientes` (
    `id` int NOT NULL AUTO_INCREMENT,
    `idInmobiliaria` int NOT NULL,
    `idPersona` int NOT NULL,
    `interes` enum('COMPRA','ALQUILER','AMBOS') COLLATE utf8mb4_unicode_ci NOT NULL,
    `idPropiedadInteres` int DEFAULT NULL,
    `estadoSeguimiento` varchar(80) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'NUEVO',
    `observaciones` text COLLATE utf8mb4_unicode_ci,
    `fechaContacto` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (`id`),
    UNIQUE KEY `uq_Clientes_tenant_id` (`idInmobiliaria`,`id`),
    UNIQUE KEY `uq_Clientes_1` (`idPersona`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE INDEX `fk_014` ON `clientes` (`idInmobiliaria`,`idPersona`);
CREATE INDEX `fk_clientes_propiedad_interes` ON `clientes` (`idInmobiliaria`,`idPropiedadInteres`);

CREATE TABLE IF NOT EXISTS `propiedadesPersonas` (
    `id` int NOT NULL AUTO_INCREMENT,
    `idInmobiliaria` int NOT NULL,
    `idPropiedad` int NOT NULL,
    `idPersona` int NOT NULL,
    `idTipoParticipacion` int NOT NULL,
    `porcentajeTitularidad` decimal(7,4) DEFAULT NULL,
    PRIMARY KEY (`id`),
    UNIQUE KEY `uq_propiedades_personas_tenant_id` (`idInmobiliaria`,`id`),
    UNIQUE KEY `uq_propiedades_personas_1` (`idPropiedad`,`idPersona`,`idTipoParticipacion`),
    CONSTRAINT `ck_25_1` CHECK (`porcentajeTitularidad` IS NULL OR (`porcentajeTitularidad` >= 0 AND `porcentajeTitularidad` <= 100))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE INDEX `fk_022` ON `propiedadesPersonas` (`idInmobiliaria`,`idPropiedad`);
CREATE INDEX `fk_023` ON `propiedadesPersonas` (`idInmobiliaria`,`idPersona`);
CREATE INDEX `fk_024` ON `propiedadesPersonas` (`idTipoParticipacion`);

CREATE TABLE IF NOT EXISTS `propiedadesImagenes` (
    `id` int NOT NULL AUTO_INCREMENT,
    `idInmobiliaria` int NOT NULL,
    `idPropiedad` int NOT NULL,
    `nombre` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
    `orden` int NOT NULL DEFAULT '0',
    PRIMARY KEY (`id`),
    UNIQUE KEY `uq_propiedades_imagenes_tenant_id` (`idInmobiliaria`,`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE INDEX `fk_026` ON `propiedadesImagenes` (`idInmobiliaria`,`idPropiedad`);

CREATE TABLE IF NOT EXISTS `propiedadesServicios` (
    `id` int NOT NULL AUTO_INCREMENT,
    `idInmobiliaria` int NOT NULL,
    `idPropiedad` int NOT NULL,
    `idServicio` int NOT NULL,
    PRIMARY KEY (`id`),
    UNIQUE KEY `uq_propiedades_servicios_tenant_id` (`idInmobiliaria`,`id`),
    UNIQUE KEY `uq_propiedades_servicios_1` (`idPropiedad`,`idServicio`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE INDEX `fk_028` ON `propiedadesServicios` (`idInmobiliaria`,`idPropiedad`);
CREATE INDEX `fk_029` ON `propiedadesServicios` (`idServicio`);

CREATE TABLE IF NOT EXISTS `visitas` (
    `id` int NOT NULL AUTO_INCREMENT,
    `idInmobiliaria` int NOT NULL,
    `idPersona` int NOT NULL,
    `idPropiedad` int NOT NULL,
    `idAgente` int DEFAULT NULL,
    `idEstado` int NOT NULL,
    `fecha` datetime NOT NULL,
    `motivoCancelacion` varchar(500) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
    `fechaCancelacion` datetime DEFAULT NULL,
    `fechaCreacion` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (`id`),
    UNIQUE KEY `uq_Visitas_tenant_id` (`idInmobiliaria`,`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE INDEX `idx_Visitas_1` ON `visitas` (`idInmobiliaria`,`fecha`);
CREATE INDEX `fk_031` ON `visitas` (`idInmobiliaria`,`idPersona`);
CREATE INDEX `fk_032` ON `visitas` (`idInmobiliaria`,`idPropiedad`);
CREATE INDEX `fk_033` ON `visitas` (`idInmobiliaria`,`idAgente`);
CREATE INDEX `fk_034` ON `visitas` (`idEstado`);

CREATE TABLE IF NOT EXISTS `reportes` (
    `id` int NOT NULL AUTO_INCREMENT,
    `idInmobiliaria` int NOT NULL,
    `idPropiedad` int NOT NULL,
    `idCategoria` int NOT NULL,
    `idEstado` int NOT NULL,
    `idPersonaReporta` int NOT NULL,
    `idProfesional` int DEFAULT NULL,
    `titulo` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
    `descripcion` text COLLATE utf8mb4_unicode_ci,
    `fecha` date NOT NULL,
    PRIMARY KEY (`id`),
    UNIQUE KEY `uq_Reportes_tenant_id` (`idInmobiliaria`,`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE INDEX `idx_Reportes_1` ON `reportes` (`idInmobiliaria`,`idEstado`);
CREATE INDEX `fk_036` ON `reportes` (`idInmobiliaria`,`idPropiedad`);
CREATE INDEX `fk_037` ON `reportes` (`idCategoria`);
CREATE INDEX `fk_038` ON `reportes` (`idEstado`);
CREATE INDEX `fk_039` ON `reportes` (`idInmobiliaria`,`idPersonaReporta`);
CREATE INDEX `fk_040` ON `reportes` (`idInmobiliaria`,`idProfesional`);

CREATE TABLE IF NOT EXISTS `reportesImagenes` (
    `id` int NOT NULL AUTO_INCREMENT,
    `idInmobiliaria` int NOT NULL,
    `idReporte` int NOT NULL,
    `nombre` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
    PRIMARY KEY (`id`),
    UNIQUE KEY `uq_reportes_imagenes_tenant_id` (`idInmobiliaria`,`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE INDEX `fk_042` ON `reportesImagenes` (`idInmobiliaria`,`idReporte`);

CREATE TABLE IF NOT EXISTS `valoracionesProfesionales` (
    `id` int NOT NULL AUTO_INCREMENT,
    `idInmobiliaria` int NOT NULL,
    `idProfesional` int NOT NULL,
    `idPersonaAutora` int NOT NULL,
    `idReporte` int DEFAULT NULL,
    `puntuacion` tinyint NOT NULL,
    `comentario` text COLLATE utf8mb4_unicode_ci,
    `fecha` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (`id`),
    UNIQUE KEY `uq_ValoracionesProfesionales_tenant_id` (`idInmobiliaria`,`id`),
    UNIQUE KEY `uq_ValoracionesProfesionales_1` (`idReporte`,`idPersonaAutora`),
    CONSTRAINT `ck_31_1` CHECK (`puntuacion` BETWEEN 1 AND 5)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE INDEX `fk_044` ON `valoracionesProfesionales` (`idInmobiliaria`,`idProfesional`);
CREATE INDEX `fk_045` ON `valoracionesProfesionales` (`idInmobiliaria`,`idPersonaAutora`);
CREATE INDEX `fk_046` ON `valoracionesProfesionales` (`idInmobiliaria`,`idReporte`);

CREATE TABLE IF NOT EXISTS `votosProfesionales` (
    `id` int NOT NULL AUTO_INCREMENT,
    `idInmobiliaria` int NOT NULL,
    `idProfesional` int NOT NULL,
    `idUsuarioAgente` int NOT NULL,
    `puntuacion` tinyint NOT NULL,
    `fecha` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (`id`),
    UNIQUE KEY `uq_votos_profesionales_agente` (`idInmobiliaria`,`idProfesional`,`idUsuarioAgente`),
    CONSTRAINT `ck_votos_profesionales_puntuacion` CHECK (`puntuacion` BETWEEN 1 AND 5)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE INDEX `idx_votos_profesionales_usuario` ON `votosProfesionales` (`idInmobiliaria`,`idUsuarioAgente`);

CREATE TABLE IF NOT EXISTS `contratos` (
    `id` int NOT NULL AUTO_INCREMENT,
    `idInmobiliaria` int NOT NULL,
    `idTipoContrato` int NOT NULL,
    `idEstadoContrato` int NOT NULL,
    `idPropiedad` int NOT NULL,
    `idContratoAnterior` int DEFAULT NULL,
    `fechaFirma` date DEFAULT NULL,
    `fechaInicio` date DEFAULT NULL,
    `fechaFin` date DEFAULT NULL,
    `mesesDeAviso` int NOT NULL DEFAULT '0',
    `mesesAumento` int DEFAULT NULL,
    `tipoAumento` enum('FIJO','INDEC') COLLATE utf8mb4_unicode_ci DEFAULT NULL,
    `valorAumentoFijo` decimal(12,2) DEFAULT NULL,
    `condiciones` text COLLATE utf8mb4_unicode_ci,
    `montoAcordado` decimal(12,2) NOT NULL,
    `moneda` char(3) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'ARS',
    `periodicidadPago` enum('UNICO','MENSUAL') COLLATE utf8mb4_unicode_ci NOT NULL,
    `fechaAnulacion` datetime DEFAULT NULL,
    `motivoAnulacion` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
    `fechaRescision` date DEFAULT NULL,
    `motivoRescision` varchar(500) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
    PRIMARY KEY (`id`),
    UNIQUE KEY `uq_Contratos_tenant_id` (`idInmobiliaria`,`id`),
    UNIQUE KEY `uq_Contratos_1` (`idInmobiliaria`,`idPropiedad`,`id`),
    CONSTRAINT `ck_32_1` CHECK (`moneda` IN ('ARS','USD')),
    CONSTRAINT `ck_32_2` CHECK (`mesesDeAviso` >= 0),
    CONSTRAINT `ck_32_3` CHECK (`montoAcordado` >= 0),
    CONSTRAINT `ck_32_4` CHECK (`fechaFin` IS NULL OR `fechaInicio` IS NULL OR `fechaFin` >= `fechaInicio`),
    CONSTRAINT `ck_32_5` CHECK (`mesesAumento` IS NULL OR `mesesAumento` > 0),
    CONSTRAINT `ck_32_6` CHECK (`valorAumentoFijo` IS NULL OR `valorAumentoFijo` >= 0),
    CONSTRAINT `ck_32_7` CHECK (`fechaRescision` IS NULL OR `fechaInicio` IS NULL OR `fechaRescision` >= `fechaInicio`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE INDEX `fk_048` ON `contratos` (`idTipoContrato`);
CREATE INDEX `fk_049` ON `contratos` (`idEstadoContrato`);
CREATE INDEX `fk_051` ON `contratos` (`idInmobiliaria`,`idPropiedad`,`idContratoAnterior`);

CREATE TABLE IF NOT EXISTS `contratosPersonas` (
    `id` int NOT NULL AUTO_INCREMENT,
    `idInmobiliaria` int NOT NULL,
    `idContrato` int NOT NULL,
    `idPersona` int NOT NULL,
    `idTipoParticipacion` int NOT NULL,
    PRIMARY KEY (`id`),
    UNIQUE KEY `uq_contratos_personas_tenant_id` (`idInmobiliaria`,`id`),
    UNIQUE KEY `uq_contratos_personas_1` (`idContrato`,`idPersona`,`idTipoParticipacion`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE INDEX `fk_053` ON `contratosPersonas` (`idInmobiliaria`,`idContrato`);
CREATE INDEX `fk_054` ON `contratosPersonas` (`idInmobiliaria`,`idPersona`);
CREATE INDEX `fk_055` ON `contratosPersonas` (`idTipoParticipacion`);

CREATE TABLE IF NOT EXISTS `indec` (
    `id` int NOT NULL AUTO_INCREMENT,
    `idInmobiliaria` int NOT NULL,
    `anio` smallint NOT NULL,
    `mes` tinyint NOT NULL,
    `valor` decimal(9,4) NOT NULL,
    `fechaRegistro` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (`id`),
    UNIQUE KEY `uq_Indec_tenant_id` (`idInmobiliaria`,`id`),
    UNIQUE KEY `uq_Indec_1` (`idInmobiliaria`,`anio`,`mes`),
    CONSTRAINT `ck_34_1` CHECK (`mes` BETWEEN 1 AND 12)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `ajustesAlquiler` (
    `id` int NOT NULL AUTO_INCREMENT,
    `idInmobiliaria` int NOT NULL,
    `idContrato` int NOT NULL,
    `fechaAplicacion` date NOT NULL,
    `montoAnterior` decimal(12,2) NOT NULL,
    `porcentajeAplicado` decimal(9,4) NOT NULL,
    `montoNuevo` decimal(12,2) NOT NULL,
    `observaciones` varchar(500) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
    `fechaRegistro` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (`id`),
    UNIQUE KEY `uq_AjustesAlquiler_tenant_id` (`idInmobiliaria`,`id`),
    UNIQUE KEY `uq_AjustesAlquiler_1` (`idContrato`,`fechaAplicacion`),
    CONSTRAINT `ck_35_1` CHECK (`montoAnterior` >= 0),
    CONSTRAINT `ck_35_2` CHECK (`montoNuevo` >= 0)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE INDEX `fk_058` ON `ajustesAlquiler` (`idInmobiliaria`,`idContrato`);

CREATE TABLE IF NOT EXISTS `ajustesIndec` (
    `id` int NOT NULL AUTO_INCREMENT,
    `idInmobiliaria` int NOT NULL,
    `idAjuste` int NOT NULL,
    `idIndec` int NOT NULL,
    PRIMARY KEY (`id`),
    UNIQUE KEY `uq_ajustes_indec_tenant_id` (`idInmobiliaria`,`id`),
    UNIQUE KEY `uq_ajustes_indec_1` (`idAjuste`,`idIndec`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE INDEX `fk_060` ON `ajustesIndec` (`idInmobiliaria`,`idAjuste`);
CREATE INDEX `fk_061` ON `ajustesIndec` (`idInmobiliaria`,`idIndec`);

CREATE TABLE IF NOT EXISTS `pagos` (
    `id` int NOT NULL AUTO_INCREMENT,
    `idInmobiliaria` int NOT NULL,
    `idContrato` int NOT NULL,
    `idPersona` int NOT NULL,
    `idEstado` int NOT NULL,
    `periodo` date NOT NULL,
    `monto` decimal(12,2) NOT NULL,
    `medioPago` enum('TRANSFERENCIA','EFECTIVO','OTRO') COLLATE utf8mb4_unicode_ci DEFAULT NULL,
    `fechaVencimiento` datetime NOT NULL,
    `fechaPago` date DEFAULT NULL,
    `fechaRegistro` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `detalle` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
    `fechaAnulacion` datetime DEFAULT NULL,
    `motivoAnulacion` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
    PRIMARY KEY (`id`),
    UNIQUE KEY `uq_Pagos_tenant_id` (`idInmobiliaria`,`id`),
    UNIQUE KEY `uq_Pagos_contrato_periodo` (`idInmobiliaria`,`idContrato`,`periodo`),
    CONSTRAINT `ck_37_1` CHECK (`monto` >= 0),
    CONSTRAINT `ck_Pagos_periodo` CHECK (DAYOFMONTH(`periodo`) = 1)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE INDEX `idx_Pagos_1` ON `pagos` (`idInmobiliaria`,`fechaVencimiento`);
CREATE INDEX `fk_064` ON `pagos` (`idInmobiliaria`,`idPersona`);
CREATE INDEX `fk_065` ON `pagos` (`idEstado`);

CREATE TABLE IF NOT EXISTS `pagosConceptos` (
    `id` int NOT NULL AUTO_INCREMENT,
    `idInmobiliaria` int NOT NULL,
    `idConcepto` int NOT NULL,
    `conceptoTenantClave` int NOT NULL DEFAULT '0',
    `idPago` int NOT NULL,
    `monto` decimal(12,2) NOT NULL,
    `detalle` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
    PRIMARY KEY (`id`),
    UNIQUE KEY `uq_pagos_conceptos_tenant_id` (`idInmobiliaria`,`id`),
    UNIQUE KEY `uq_pagos_conceptos_1` (`idConcepto`,`idPago`),
    CONSTRAINT `ck_38_1` CHECK (`monto` >= 0),
    CONSTRAINT `ck_PagosConceptos_tenant` CHECK (`conceptoTenantClave` = 0 OR `conceptoTenantClave` = `idInmobiliaria`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE INDEX `fk_067` ON `pagosConceptos` (`idInmobiliaria`,`idPago`);
CREATE INDEX `idx_PagosConceptos_concepto_tenant` ON `pagosConceptos` (`idConcepto`,`conceptoTenantClave`);

CREATE TABLE IF NOT EXISTS `comprobantes` (
    `id` int NOT NULL AUTO_INCREMENT,
    `idInmobiliaria` int NOT NULL,
    `idPago` int NOT NULL,
    `idPersonaCarga` int NOT NULL,
    `idPersonaRevisora` int DEFAULT NULL,
    `nombreArchivo` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
    `rutaArchivo` varchar(1024) COLLATE utf8mb4_unicode_ci NOT NULL,
    `estado` enum('PENDIENTE','APROBADO','RECHAZADO') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'PENDIENTE',
    `idPagoAprobado` int GENERATED ALWAYS AS ((case when (`estado` = 'APROBADO') then `idPago` else NULL end)) STORED,
    `motivoRechazo` varchar(500) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
    `fechaCarga` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `fechaRevision` datetime DEFAULT NULL,
    PRIMARY KEY (`id`),
    UNIQUE KEY `uq_Comprobantes_tenant_id` (`idInmobiliaria`,`id`),
    UNIQUE KEY `uq_Comprobantes_aprobado` (`idPagoAprobado`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE INDEX `idx_Comprobantes_1` ON `comprobantes` (`idPago`,`fechaCarga`);
CREATE INDEX `fk_070` ON `comprobantes` (`idInmobiliaria`,`idPago`);
CREATE INDEX `fk_071` ON `comprobantes` (`idInmobiliaria`,`idPersonaCarga`);
CREATE INDEX `fk_072` ON `comprobantes` (`idInmobiliaria`,`idPersonaRevisora`);

CREATE TABLE IF NOT EXISTS `cobros` (
    `id` int NOT NULL AUTO_INCREMENT,
    `idInmobiliaria` int NOT NULL,
    `idPago` int NOT NULL,
    `idPropietario` int NOT NULL,
    `idEstado` int NOT NULL,
    `montoBruto` decimal(12,2) NOT NULL,
    `comision` decimal(12,2) NOT NULL DEFAULT '0.00',
    `descuentos` decimal(12,2) NOT NULL DEFAULT '0.00',
    `detalleDescuentos` varchar(500) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
    `porcentajeComision` decimal(7,4) DEFAULT NULL,
    `montoNeto` decimal(12,2) GENERATED ALWAYS AS (((`montoBruto` - `comision`) - `descuentos`)) STORED,
    `fechaGeneracion` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `fechaCobro` datetime DEFAULT NULL,
    `detalle` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
    `nombreArchivo` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
    `rutaArchivo` varchar(1024) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
    `fechaComprobante` datetime DEFAULT NULL,
    PRIMARY KEY (`id`),
    UNIQUE KEY `uq_Cobros_tenant_id` (`idInmobiliaria`,`id`),
    UNIQUE KEY `uq_Cobros_pago_propietario` (`idInmobiliaria`,`idPago`,`idPropietario`),
    CONSTRAINT `ck_40_1` CHECK (`montoBruto` >= 0),
    CONSTRAINT `ck_40_2` CHECK (`comision` >= 0 AND `comision` <= `montoBruto`),
    CONSTRAINT `ck_40_3` CHECK (`porcentajeComision` IS NULL OR (`porcentajeComision` >= 0 AND `porcentajeComision` <= 100)),
    CONSTRAINT `ck_Cobros_descuentos` CHECK (`descuentos` >= 0 AND `comision` + `descuentos` <= `montoBruto`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE INDEX `idx_Cobros_1` ON `cobros` (`idInmobiliaria`,`idPropietario`,`idEstado`);
CREATE INDEX `fk_076` ON `cobros` (`idEstado`);

CREATE TABLE IF NOT EXISTS `cobrosConceptos` (
    `id` int NOT NULL AUTO_INCREMENT,
    `idInmobiliaria` int NOT NULL,
    `idCobro` int NOT NULL,
    `idConcepto` int NOT NULL,
    `conceptoTenantClave` int NOT NULL DEFAULT '0',
    `monto` decimal(12,2) NOT NULL,
    PRIMARY KEY (`id`),
    UNIQUE KEY `uq_CobrosConceptos_tenant_id` (`idInmobiliaria`,`id`),
    UNIQUE KEY `uq_CobrosConceptos_1` (`idCobro`,`idConcepto`),
    CONSTRAINT `ck_CobrosConceptos_tenant` CHECK (`conceptoTenantClave` = 0 OR `conceptoTenantClave` = `idInmobiliaria`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE INDEX `idx_CobrosConceptos_concepto_tenant` ON `cobrosConceptos` (`idConcepto`,`conceptoTenantClave`);
CREATE INDEX `fk_CobrosConceptos_cobro` ON `cobrosConceptos` (`idInmobiliaria`,`idCobro`);

CREATE TABLE IF NOT EXISTS `notificaciones` (
    `id` int NOT NULL AUTO_INCREMENT,
    `idInmobiliaria` int NOT NULL,
    `idTipo` int NOT NULL,
    `titulo` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
    `contenido` text COLLATE utf8mb4_unicode_ci NOT NULL,
    `fechaCreacion` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (`id`),
    UNIQUE KEY `uq_Notificaciones_tenant_id` (`idInmobiliaria`,`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE INDEX `fk_078` ON `notificaciones` (`idTipo`);

CREATE TABLE IF NOT EXISTS `personasNotificaciones` (
    `id` int NOT NULL AUTO_INCREMENT,
    `idInmobiliaria` int NOT NULL,
    `idPersona` int NOT NULL,
    `idNotificacion` int NOT NULL,
    `leida` tinyint(1) NOT NULL DEFAULT '0',
    `fechaLectura` datetime DEFAULT NULL,
    PRIMARY KEY (`id`),
    UNIQUE KEY `uq_personas_notificaciones_tenant_id` (`idInmobiliaria`,`id`),
    UNIQUE KEY `uq_personas_notificaciones_1` (`idPersona`,`idNotificacion`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE INDEX `fk_081` ON `personasNotificaciones` (`idInmobiliaria`,`idNotificacion`);
CREATE INDEX `fk_personas_notificaciones_persona` ON `personasNotificaciones` (`idInmobiliaria`,`idPersona`);

CREATE TABLE IF NOT EXISTS `conversaciones` (
    `id` int NOT NULL AUTO_INCREMENT,
    `idInmobiliaria` int NOT NULL,
    `idPersona1` int DEFAULT NULL,
    `idPersona2` int DEFAULT NULL,
    `fechaCreacion` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (`id`),
    UNIQUE KEY `uq_Conversaciones_tenant_id` (`idInmobiliaria`,`id`),
    UNIQUE KEY `uq_Conversaciones_1` (`idInmobiliaria`,`idPersona1`,`idPersona2`),
    CONSTRAINT `ck_43_1` CHECK (`idPersona1` <> `idPersona2`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE INDEX `fk_084` ON `conversaciones` (`idInmobiliaria`,`idPersona2`);

CREATE TABLE IF NOT EXISTS `conversacionesEstado` (
    `id` int NOT NULL AUTO_INCREMENT,
    `idInmobiliaria` int NOT NULL,
    `idConversacion` int NOT NULL,
    `idPersona` int NOT NULL,
    `fechaUltimaLectura` datetime DEFAULT NULL,
    `idUltimoMensajeLeido` int DEFAULT NULL,
    PRIMARY KEY (`id`),
    UNIQUE KEY `uq_conversaciones_estado_tenant_id` (`idInmobiliaria`,`id`),
    UNIQUE KEY `uq_conversaciones_estado_1` (`idConversacion`,`idPersona`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE INDEX `fk_086` ON `conversacionesEstado` (`idInmobiliaria`,`idConversacion`);
CREATE INDEX `fk_087` ON `conversacionesEstado` (`idInmobiliaria`,`idPersona`);

CREATE TABLE IF NOT EXISTS `mensajes` (
    `id` int NOT NULL AUTO_INCREMENT,
    `idInmobiliaria` int NOT NULL,
    `idPersona` int DEFAULT NULL,
    `idConversacion` int NOT NULL,
    `fecha` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `contenido` text COLLATE utf8mb4_unicode_ci,
    PRIMARY KEY (`id`),
    UNIQUE KEY `uq_Mensajes_tenant_id` (`idInmobiliaria`,`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE INDEX `idx_Mensajes_1` ON `mensajes` (`idConversacion`,`fecha`);
CREATE INDEX `fk_089` ON `mensajes` (`idInmobiliaria`,`idPersona`);
CREATE INDEX `fk_090` ON `mensajes` (`idInmobiliaria`,`idConversacion`);

CREATE TABLE IF NOT EXISTS `mensajesAdjuntos` (
    `id` int NOT NULL AUTO_INCREMENT,
    `idInmobiliaria` int NOT NULL,
    `idMensaje` int NOT NULL,
    `nombreArchivo` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
    `rutaArchivo` varchar(1024) COLLATE utf8mb4_unicode_ci NOT NULL,
    `mimeType` varchar(150) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
    `tamanioBytes` bigint DEFAULT NULL,
    PRIMARY KEY (`id`),
    UNIQUE KEY `uq_mensajes_adjuntos_tenant_id` (`idInmobiliaria`,`id`),
    CONSTRAINT `ck_46_1` CHECK (`tamanioBytes` IS NULL OR `tamanioBytes` >= 0)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE INDEX `fk_092` ON `mensajesAdjuntos` (`idInmobiliaria`,`idMensaje`);

CREATE TABLE IF NOT EXISTS `documentos` (
    `id` int NOT NULL AUTO_INCREMENT,
    `idInmobiliaria` int NOT NULL,
    `idPropiedad` int DEFAULT NULL,
    `idContrato` int DEFAULT NULL,
    `idPersona` int DEFAULT NULL,
    `idReporte` int DEFAULT NULL,
    `idCobro` int DEFAULT NULL,
    `titulo` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
    `tipo` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
    `visibilidad` enum('INTERNA','PARTES') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'INTERNA',
    `fechaCreacion` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `fechaArchivado` datetime DEFAULT NULL,
    `motivoArchivo` varchar(500) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
    PRIMARY KEY (`id`),
    UNIQUE KEY `uq_Documentos_tenant_id` (`idInmobiliaria`,`id`),
    CONSTRAINT `ck_48_1` CHECK (`idPropiedad` IS NOT NULL OR `idContrato` IS NOT NULL OR `idPersona` IS NOT NULL OR `idReporte` IS NOT NULL OR `idCobro` IS NOT NULL)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE INDEX `fk_097` ON `documentos` (`idInmobiliaria`,`idPropiedad`);
CREATE INDEX `fk_098` ON `documentos` (`idInmobiliaria`,`idContrato`);
CREATE INDEX `fk_099` ON `documentos` (`idInmobiliaria`,`idPersona`);
CREATE INDEX `fk_100` ON `documentos` (`idInmobiliaria`,`idReporte`);
CREATE INDEX `fk_101` ON `documentos` (`idInmobiliaria`,`idCobro`);

CREATE TABLE IF NOT EXISTS `versionesDocumentos` (
    `id` int NOT NULL AUTO_INCREMENT,
    `idInmobiliaria` int NOT NULL,
    `idDocumento` int NOT NULL,
    `numeroVersion` int NOT NULL,
    `nombreArchivo` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
    `rutaArchivo` varchar(1024) COLLATE utf8mb4_unicode_ci NOT NULL,
    `mimeType` varchar(150) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
    `tamanioBytes` bigint DEFAULT NULL,
    `idUsuarioAutor` int DEFAULT NULL,
    `fechaCreacion` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `comentario` varchar(500) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
    PRIMARY KEY (`id`),
    UNIQUE KEY `uq_VersionesDocumentos_tenant_id` (`idInmobiliaria`,`id`),
    UNIQUE KEY `uq_VersionesDocumentos_1` (`idDocumento`,`numeroVersion`),
    CONSTRAINT `ck_49_1` CHECK (`numeroVersion` > 0),
    CONSTRAINT `ck_49_2` CHECK (`tamanioBytes` IS NULL OR `tamanioBytes` >= 0)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE INDEX `fk_103` ON `versionesDocumentos` (`idInmobiliaria`,`idDocumento`);
CREATE INDEX `fk_104` ON `versionesDocumentos` (`idInmobiliaria`,`idUsuarioAutor`);

CREATE TABLE IF NOT EXISTS `contVisitas` (
    `idInmobiliaria` int NOT NULL,
    `fecha` date NOT NULL,
    `cantidad` int NOT NULL DEFAULT '0',
    PRIMARY KEY (`idInmobiliaria`,`fecha`),
    CONSTRAINT `ck_ContVisitas_1` CHECK (`cantidad` >= 0)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Claves foráneas

ALTER TABLE `conceptosPago`
    ADD CONSTRAINT `fk_ConceptosPago_inmobiliaria` FOREIGN KEY (`idInmobiliaria`) REFERENCES `inmobiliaria` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT;

ALTER TABLE `areas`
    ADD CONSTRAINT `fk_001` FOREIGN KEY (`idInmobiliaria`) REFERENCES `inmobiliaria` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
    ADD CONSTRAINT `fk_Areas_ciudad` FOREIGN KEY (`idCiudad`) REFERENCES `ciudades` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT;

ALTER TABLE `personas`
    ADD CONSTRAINT `fk_002` FOREIGN KEY (`idInmobiliaria`) REFERENCES `inmobiliaria` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT;

ALTER TABLE `usuarios`
    ADD CONSTRAINT `fk_003` FOREIGN KEY (`idInmobiliaria`) REFERENCES `inmobiliaria` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
    ADD CONSTRAINT `fk_004` FOREIGN KEY (`idPersona`) REFERENCES `personas` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
    ADD CONSTRAINT `fk_005` FOREIGN KEY (`idPersona`,`tenantClave`) REFERENCES `personas` (`id`, `tenantClave`) ON DELETE RESTRICT ON UPDATE RESTRICT,
    ADD CONSTRAINT `fk_006` FOREIGN KEY (`idRol`) REFERENCES `roles` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT;

ALTER TABLE `tokensAcceso`
    ADD CONSTRAINT `fk_007` FOREIGN KEY (`idUsuario`) REFERENCES `usuarios` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT;

ALTER TABLE `sesionesRevocadas`
    ADD CONSTRAINT `fk_SesionesRevocadas_usuario` FOREIGN KEY (`idUsuario`) REFERENCES `usuarios` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT;

ALTER TABLE `agentes`
    ADD CONSTRAINT `fk_008` FOREIGN KEY (`idInmobiliaria`) REFERENCES `inmobiliaria` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
    ADD CONSTRAINT `fk_009` FOREIGN KEY (`idInmobiliaria`,`idPersona`) REFERENCES `personas` (`idInmobiliaria`, `id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
    ADD CONSTRAINT `fk_010` FOREIGN KEY (`idInmobiliaria`,`idArea`) REFERENCES `areas` (`idInmobiliaria`, `id`) ON DELETE RESTRICT ON UPDATE RESTRICT;

ALTER TABLE `propietarios`
    ADD CONSTRAINT `fk_011` FOREIGN KEY (`idInmobiliaria`) REFERENCES `inmobiliaria` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
    ADD CONSTRAINT `fk_012` FOREIGN KEY (`idInmobiliaria`,`idPersona`) REFERENCES `personas` (`idInmobiliaria`, `id`) ON DELETE RESTRICT ON UPDATE RESTRICT;

ALTER TABLE `inquilinos`
    ADD CONSTRAINT `fk_Inquilinos_inmobiliaria` FOREIGN KEY (`idInmobiliaria`) REFERENCES `inmobiliaria` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
    ADD CONSTRAINT `fk_Inquilinos_persona` FOREIGN KEY (`idInmobiliaria`,`idPersona`) REFERENCES `personas` (`idInmobiliaria`, `id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
    ADD CONSTRAINT `fk_Inquilinos_propiedad` FOREIGN KEY (`idInmobiliaria`,`idPropiedad`) REFERENCES `propiedades` (`idInmobiliaria`, `id`) ON DELETE RESTRICT ON UPDATE RESTRICT;

ALTER TABLE `profesionales`
    ADD CONSTRAINT `fk_015` FOREIGN KEY (`idInmobiliaria`) REFERENCES `inmobiliaria` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
    ADD CONSTRAINT `fk_016` FOREIGN KEY (`idInmobiliaria`,`idPersona`) REFERENCES `personas` (`idInmobiliaria`, `id`) ON DELETE RESTRICT ON UPDATE RESTRICT;

ALTER TABLE `propiedades`
    ADD CONSTRAINT `fk_017` FOREIGN KEY (`idInmobiliaria`) REFERENCES `inmobiliaria` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
    ADD CONSTRAINT `fk_018` FOREIGN KEY (`idEstadoComercial`) REFERENCES `estadosComerciales` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
    ADD CONSTRAINT `fk_019` FOREIGN KEY (`idTipo`) REFERENCES `tiposPropiedades` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
    ADD CONSTRAINT `fk_020` FOREIGN KEY (`idInmobiliaria`,`idAgente`) REFERENCES `agentes` (`idInmobiliaria`, `id`) ON DELETE RESTRICT ON UPDATE RESTRICT;

ALTER TABLE `clientes`
    ADD CONSTRAINT `fk_013` FOREIGN KEY (`idInmobiliaria`) REFERENCES `inmobiliaria` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
    ADD CONSTRAINT `fk_014` FOREIGN KEY (`idInmobiliaria`,`idPersona`) REFERENCES `personas` (`idInmobiliaria`, `id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
    ADD CONSTRAINT `fk_clientes_propiedad_interes` FOREIGN KEY (`idInmobiliaria`,`idPropiedadInteres`) REFERENCES `propiedades` (`idInmobiliaria`, `id`) ON DELETE RESTRICT ON UPDATE RESTRICT;

ALTER TABLE `propiedadesPersonas`
    ADD CONSTRAINT `fk_021` FOREIGN KEY (`idInmobiliaria`) REFERENCES `inmobiliaria` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
    ADD CONSTRAINT `fk_022` FOREIGN KEY (`idInmobiliaria`,`idPropiedad`) REFERENCES `propiedades` (`idInmobiliaria`, `id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
    ADD CONSTRAINT `fk_023` FOREIGN KEY (`idInmobiliaria`,`idPersona`) REFERENCES `personas` (`idInmobiliaria`, `id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
    ADD CONSTRAINT `fk_024` FOREIGN KEY (`idTipoParticipacion`) REFERENCES `tiposParticipacion` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT;

ALTER TABLE `propiedadesImagenes`
    ADD CONSTRAINT `fk_025` FOREIGN KEY (`idInmobiliaria`) REFERENCES `inmobiliaria` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
    ADD CONSTRAINT `fk_026` FOREIGN KEY (`idInmobiliaria`,`idPropiedad`) REFERENCES `propiedades` (`idInmobiliaria`, `id`) ON DELETE RESTRICT ON UPDATE RESTRICT;

ALTER TABLE `propiedadesServicios`
    ADD CONSTRAINT `fk_027` FOREIGN KEY (`idInmobiliaria`) REFERENCES `inmobiliaria` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
    ADD CONSTRAINT `fk_028` FOREIGN KEY (`idInmobiliaria`,`idPropiedad`) REFERENCES `propiedades` (`idInmobiliaria`, `id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
    ADD CONSTRAINT `fk_029` FOREIGN KEY (`idServicio`) REFERENCES `servicios` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT;

ALTER TABLE `visitas`
    ADD CONSTRAINT `fk_030` FOREIGN KEY (`idInmobiliaria`) REFERENCES `inmobiliaria` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
    ADD CONSTRAINT `fk_031` FOREIGN KEY (`idInmobiliaria`,`idPersona`) REFERENCES `personas` (`idInmobiliaria`, `id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
    ADD CONSTRAINT `fk_032` FOREIGN KEY (`idInmobiliaria`,`idPropiedad`) REFERENCES `propiedades` (`idInmobiliaria`, `id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
    ADD CONSTRAINT `fk_033` FOREIGN KEY (`idInmobiliaria`,`idAgente`) REFERENCES `agentes` (`idInmobiliaria`, `id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
    ADD CONSTRAINT `fk_034` FOREIGN KEY (`idEstado`) REFERENCES `estadosVisitas` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT;

ALTER TABLE `reportes`
    ADD CONSTRAINT `fk_035` FOREIGN KEY (`idInmobiliaria`) REFERENCES `inmobiliaria` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
    ADD CONSTRAINT `fk_036` FOREIGN KEY (`idInmobiliaria`,`idPropiedad`) REFERENCES `propiedades` (`idInmobiliaria`, `id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
    ADD CONSTRAINT `fk_037` FOREIGN KEY (`idCategoria`) REFERENCES `categorias` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
    ADD CONSTRAINT `fk_038` FOREIGN KEY (`idEstado`) REFERENCES `estadosReportes` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
    ADD CONSTRAINT `fk_039` FOREIGN KEY (`idInmobiliaria`,`idPersonaReporta`) REFERENCES `personas` (`idInmobiliaria`, `id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
    ADD CONSTRAINT `fk_040` FOREIGN KEY (`idInmobiliaria`,`idProfesional`) REFERENCES `profesionales` (`idInmobiliaria`, `id`) ON DELETE RESTRICT ON UPDATE RESTRICT;

ALTER TABLE `reportesImagenes`
    ADD CONSTRAINT `fk_041` FOREIGN KEY (`idInmobiliaria`) REFERENCES `inmobiliaria` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
    ADD CONSTRAINT `fk_042` FOREIGN KEY (`idInmobiliaria`,`idReporte`) REFERENCES `reportes` (`idInmobiliaria`, `id`) ON DELETE CASCADE ON UPDATE RESTRICT;

ALTER TABLE `valoracionesProfesionales`
    ADD CONSTRAINT `fk_043` FOREIGN KEY (`idInmobiliaria`) REFERENCES `inmobiliaria` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
    ADD CONSTRAINT `fk_044` FOREIGN KEY (`idInmobiliaria`,`idProfesional`) REFERENCES `profesionales` (`idInmobiliaria`, `id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
    ADD CONSTRAINT `fk_045` FOREIGN KEY (`idInmobiliaria`,`idPersonaAutora`) REFERENCES `personas` (`idInmobiliaria`, `id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
    ADD CONSTRAINT `fk_046` FOREIGN KEY (`idInmobiliaria`,`idReporte`) REFERENCES `reportes` (`idInmobiliaria`, `id`) ON DELETE RESTRICT ON UPDATE RESTRICT;

ALTER TABLE `votosProfesionales`
    ADD CONSTRAINT `fk_votos_profesionales_profesional` FOREIGN KEY (`idInmobiliaria`,`idProfesional`) REFERENCES `profesionales` (`idInmobiliaria`, `id`) ON DELETE CASCADE ON UPDATE RESTRICT,
    ADD CONSTRAINT `fk_votos_profesionales_usuario` FOREIGN KEY (`idInmobiliaria`,`idUsuarioAgente`) REFERENCES `usuarios` (`idInmobiliaria`, `id`) ON DELETE CASCADE ON UPDATE RESTRICT;

ALTER TABLE `contratos`
    ADD CONSTRAINT `fk_047` FOREIGN KEY (`idInmobiliaria`) REFERENCES `inmobiliaria` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
    ADD CONSTRAINT `fk_048` FOREIGN KEY (`idTipoContrato`) REFERENCES `tiposContratos` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
    ADD CONSTRAINT `fk_049` FOREIGN KEY (`idEstadoContrato`) REFERENCES `estadosContratos` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
    ADD CONSTRAINT `fk_050` FOREIGN KEY (`idInmobiliaria`,`idPropiedad`) REFERENCES `propiedades` (`idInmobiliaria`, `id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
    ADD CONSTRAINT `fk_051` FOREIGN KEY (`idInmobiliaria`,`idPropiedad`,`idContratoAnterior`) REFERENCES `contratos` (`idInmobiliaria`, `idPropiedad`, `id`) ON DELETE RESTRICT ON UPDATE RESTRICT;

ALTER TABLE `contratosPersonas`
    ADD CONSTRAINT `fk_052` FOREIGN KEY (`idInmobiliaria`) REFERENCES `inmobiliaria` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
    ADD CONSTRAINT `fk_053` FOREIGN KEY (`idInmobiliaria`,`idContrato`) REFERENCES `contratos` (`idInmobiliaria`, `id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
    ADD CONSTRAINT `fk_054` FOREIGN KEY (`idInmobiliaria`,`idPersona`) REFERENCES `personas` (`idInmobiliaria`, `id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
    ADD CONSTRAINT `fk_055` FOREIGN KEY (`idTipoParticipacion`) REFERENCES `tiposParticipacion` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT;

ALTER TABLE `indec`
    ADD CONSTRAINT `fk_056` FOREIGN KEY (`idInmobiliaria`) REFERENCES `inmobiliaria` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT;

ALTER TABLE `ajustesAlquiler`
    ADD CONSTRAINT `fk_057` FOREIGN KEY (`idInmobiliaria`) REFERENCES `inmobiliaria` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
    ADD CONSTRAINT `fk_058` FOREIGN KEY (`idInmobiliaria`,`idContrato`) REFERENCES `contratos` (`idInmobiliaria`, `id`) ON DELETE RESTRICT ON UPDATE RESTRICT;

ALTER TABLE `ajustesIndec`
    ADD CONSTRAINT `fk_059` FOREIGN KEY (`idInmobiliaria`) REFERENCES `inmobiliaria` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
    ADD CONSTRAINT `fk_060` FOREIGN KEY (`idInmobiliaria`,`idAjuste`) REFERENCES `ajustesAlquiler` (`idInmobiliaria`, `id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
    ADD CONSTRAINT `fk_061` FOREIGN KEY (`idInmobiliaria`,`idIndec`) REFERENCES `indec` (`idInmobiliaria`, `id`) ON DELETE RESTRICT ON UPDATE RESTRICT;

ALTER TABLE `pagos`
    ADD CONSTRAINT `fk_062` FOREIGN KEY (`idInmobiliaria`) REFERENCES `inmobiliaria` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
    ADD CONSTRAINT `fk_063` FOREIGN KEY (`idInmobiliaria`,`idContrato`) REFERENCES `contratos` (`idInmobiliaria`, `id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
    ADD CONSTRAINT `fk_064` FOREIGN KEY (`idInmobiliaria`,`idPersona`) REFERENCES `personas` (`idInmobiliaria`, `id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
    ADD CONSTRAINT `fk_065` FOREIGN KEY (`idEstado`) REFERENCES `estadosPagos` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT;

ALTER TABLE `pagosConceptos`
    ADD CONSTRAINT `fk_066` FOREIGN KEY (`idInmobiliaria`) REFERENCES `inmobiliaria` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
    ADD CONSTRAINT `fk_067` FOREIGN KEY (`idInmobiliaria`,`idPago`) REFERENCES `pagos` (`idInmobiliaria`, `id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
    ADD CONSTRAINT `fk_068` FOREIGN KEY (`idConcepto`,`conceptoTenantClave`) REFERENCES `conceptosPago` (`id`, `tenantClave`) ON DELETE RESTRICT ON UPDATE RESTRICT;

ALTER TABLE `comprobantes`
    ADD CONSTRAINT `fk_069` FOREIGN KEY (`idInmobiliaria`) REFERENCES `inmobiliaria` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
    ADD CONSTRAINT `fk_070` FOREIGN KEY (`idInmobiliaria`,`idPago`) REFERENCES `pagos` (`idInmobiliaria`, `id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
    ADD CONSTRAINT `fk_071` FOREIGN KEY (`idInmobiliaria`,`idPersonaCarga`) REFERENCES `personas` (`idInmobiliaria`, `id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
    ADD CONSTRAINT `fk_072` FOREIGN KEY (`idInmobiliaria`,`idPersonaRevisora`) REFERENCES `personas` (`idInmobiliaria`, `id`) ON DELETE RESTRICT ON UPDATE RESTRICT;

ALTER TABLE `cobros`
    ADD CONSTRAINT `fk_073` FOREIGN KEY (`idInmobiliaria`) REFERENCES `inmobiliaria` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
    ADD CONSTRAINT `fk_074` FOREIGN KEY (`idInmobiliaria`,`idPago`) REFERENCES `pagos` (`idInmobiliaria`, `id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
    ADD CONSTRAINT `fk_075` FOREIGN KEY (`idInmobiliaria`,`idPropietario`) REFERENCES `propietarios` (`idInmobiliaria`, `id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
    ADD CONSTRAINT `fk_076` FOREIGN KEY (`idEstado`) REFERENCES `estadosCobros` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT;

ALTER TABLE `cobrosConceptos`
    ADD CONSTRAINT `fk_CobrosConceptos_cobro` FOREIGN KEY (`idInmobiliaria`,`idCobro`) REFERENCES `cobros` (`idInmobiliaria`, `id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
    ADD CONSTRAINT `fk_CobrosConceptos_concepto` FOREIGN KEY (`idConcepto`,`conceptoTenantClave`) REFERENCES `conceptosPago` (`id`, `tenantClave`) ON DELETE RESTRICT ON UPDATE RESTRICT,
    ADD CONSTRAINT `fk_CobrosConceptos_inmobiliaria` FOREIGN KEY (`idInmobiliaria`) REFERENCES `inmobiliaria` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT;

ALTER TABLE `notificaciones`
    ADD CONSTRAINT `fk_077` FOREIGN KEY (`idInmobiliaria`) REFERENCES `inmobiliaria` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
    ADD CONSTRAINT `fk_078` FOREIGN KEY (`idTipo`) REFERENCES `tiposNotificaciones` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT;

ALTER TABLE `personasNotificaciones`
    ADD CONSTRAINT `fk_079` FOREIGN KEY (`idInmobiliaria`) REFERENCES `inmobiliaria` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
    ADD CONSTRAINT `fk_081` FOREIGN KEY (`idInmobiliaria`,`idNotificacion`) REFERENCES `notificaciones` (`idInmobiliaria`, `id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
    ADD CONSTRAINT `fk_personas_notificaciones_persona` FOREIGN KEY (`idInmobiliaria`,`idPersona`) REFERENCES `personas` (`idInmobiliaria`, `id`) ON DELETE CASCADE ON UPDATE RESTRICT;

ALTER TABLE `conversaciones`
    ADD CONSTRAINT `fk_082` FOREIGN KEY (`idInmobiliaria`) REFERENCES `inmobiliaria` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
    ADD CONSTRAINT `fk_083` FOREIGN KEY (`idInmobiliaria`,`idPersona1`) REFERENCES `personas` (`idInmobiliaria`, `id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
    ADD CONSTRAINT `fk_084` FOREIGN KEY (`idInmobiliaria`,`idPersona2`) REFERENCES `personas` (`idInmobiliaria`, `id`) ON DELETE RESTRICT ON UPDATE RESTRICT;

ALTER TABLE `conversacionesEstado`
    ADD CONSTRAINT `fk_085` FOREIGN KEY (`idInmobiliaria`) REFERENCES `inmobiliaria` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
    ADD CONSTRAINT `fk_086` FOREIGN KEY (`idInmobiliaria`,`idConversacion`) REFERENCES `conversaciones` (`idInmobiliaria`, `id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
    ADD CONSTRAINT `fk_087` FOREIGN KEY (`idInmobiliaria`,`idPersona`) REFERENCES `personas` (`idInmobiliaria`, `id`) ON DELETE RESTRICT ON UPDATE RESTRICT;

ALTER TABLE `mensajes`
    ADD CONSTRAINT `fk_088` FOREIGN KEY (`idInmobiliaria`) REFERENCES `inmobiliaria` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
    ADD CONSTRAINT `fk_089` FOREIGN KEY (`idInmobiliaria`,`idPersona`) REFERENCES `personas` (`idInmobiliaria`, `id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
    ADD CONSTRAINT `fk_090` FOREIGN KEY (`idInmobiliaria`,`idConversacion`) REFERENCES `conversaciones` (`idInmobiliaria`, `id`) ON DELETE RESTRICT ON UPDATE RESTRICT;

ALTER TABLE `mensajesAdjuntos`
    ADD CONSTRAINT `fk_091` FOREIGN KEY (`idInmobiliaria`) REFERENCES `inmobiliaria` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
    ADD CONSTRAINT `fk_092` FOREIGN KEY (`idInmobiliaria`,`idMensaje`) REFERENCES `mensajes` (`idInmobiliaria`, `id`) ON DELETE RESTRICT ON UPDATE RESTRICT;

ALTER TABLE `documentos`
    ADD CONSTRAINT `fk_096` FOREIGN KEY (`idInmobiliaria`) REFERENCES `inmobiliaria` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
    ADD CONSTRAINT `fk_097` FOREIGN KEY (`idInmobiliaria`,`idPropiedad`) REFERENCES `propiedades` (`idInmobiliaria`, `id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
    ADD CONSTRAINT `fk_098` FOREIGN KEY (`idInmobiliaria`,`idContrato`) REFERENCES `contratos` (`idInmobiliaria`, `id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
    ADD CONSTRAINT `fk_099` FOREIGN KEY (`idInmobiliaria`,`idPersona`) REFERENCES `personas` (`idInmobiliaria`, `id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
    ADD CONSTRAINT `fk_100` FOREIGN KEY (`idInmobiliaria`,`idReporte`) REFERENCES `reportes` (`idInmobiliaria`, `id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
    ADD CONSTRAINT `fk_101` FOREIGN KEY (`idInmobiliaria`,`idCobro`) REFERENCES `cobros` (`idInmobiliaria`, `id`) ON DELETE RESTRICT ON UPDATE RESTRICT;

ALTER TABLE `versionesDocumentos`
    ADD CONSTRAINT `fk_102` FOREIGN KEY (`idInmobiliaria`) REFERENCES `inmobiliaria` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
    ADD CONSTRAINT `fk_103` FOREIGN KEY (`idInmobiliaria`,`idDocumento`) REFERENCES `documentos` (`idInmobiliaria`, `id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
    ADD CONSTRAINT `fk_104` FOREIGN KEY (`idInmobiliaria`,`idUsuarioAutor`) REFERENCES `usuarios` (`idInmobiliaria`, `id`) ON DELETE RESTRICT ON UPDATE RESTRICT;

ALTER TABLE `contVisitas`
    ADD CONSTRAINT `fk_ContVisitas_inmobiliaria` FOREIGN KEY (`idInmobiliaria`) REFERENCES `inmobiliaria` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT;
