CREATE TABLE areas (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    descripcion VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

CREATE TABLE users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    password_hash VARCHAR(255) NOT NULL,
    rol ENUM('solicitante', 'agente', 'administrador') NOT NULL,
    area_id INT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_users_area
        FOREIGN KEY (area_id) REFERENCES areas(id)
        ON DELETE SET NULL
) ENGINE=InnoDB;

CREATE TABLE categorias (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    area_id INT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_categorias_area
        FOREIGN KEY (area_id) REFERENCES areas(id)
        ON DELETE CASCADE
) ENGINE=InnoDB;

CREATE TABLE sla_configuracion (
    id INT AUTO_INCREMENT PRIMARY KEY,
    prioridad ENUM('baja', 'media', 'alta', 'urgente') NOT NULL UNIQUE,
    tto_minutos INT NOT NULL,
    ttr_minutos INT NOT NULL,
    tto_interno_minutos INT NOT NULL,
    ttr_interno_minutos INT NOT NULL,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB;

CREATE TABLE tickets (
    id INT AUTO_INCREMENT PRIMARY KEY,
    titulo VARCHAR(200) NOT NULL,
    descripcion TEXT NOT NULL,

    tipo ENUM('incidencia', 'requerimiento') NOT NULL,
    prioridad ENUM('baja', 'media', 'alta', 'urgente') NOT NULL,
    estado ENUM('abierto', 'en_progreso', 'cerrado') NOT NULL DEFAULT 'abierto',

    solicitante_id INT NOT NULL,
    area_id INT NOT NULL,
    categoria_id INT NOT NULL,
    agente_id INT NULL,

    tto_limite DATETIME NOT NULL,
    tto_cumplido DATETIME NULL,
    ttr_limite DATETIME NOT NULL,
    ttr_cumplido DATETIME NULL,
    tto_interno_limite DATETIME NOT NULL,
    ttr_interno_limite DATETIME NOT NULL,

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,

    CONSTRAINT fk_tickets_solicitante
        FOREIGN KEY (solicitante_id) REFERENCES users(id)
        ON DELETE RESTRICT,

    CONSTRAINT fk_tickets_area
        FOREIGN KEY (area_id) REFERENCES areas(id)
        ON DELETE RESTRICT,

    CONSTRAINT fk_tickets_categoria
        FOREIGN KEY (categoria_id) REFERENCES categorias(id)
        ON DELETE RESTRICT,

    CONSTRAINT fk_tickets_agente
        FOREIGN KEY (agente_id) REFERENCES users(id)
        ON DELETE SET NULL
) ENGINE=InnoDB;

CREATE TABLE ticket_log (
    id INT AUTO_INCREMENT PRIMARY KEY,
    ticket_id INT NOT NULL,
    usuario_id INT NOT NULL,
    estado_anterior ENUM('abierto', 'en_progreso', 'cerrado') NULL,
    estado_nuevo ENUM('abierto', 'en_progreso', 'cerrado') NOT NULL,
    fecha TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_log_ticket
        FOREIGN KEY (ticket_id) REFERENCES tickets(id)
        ON DELETE CASCADE,

    CONSTRAINT fk_log_usuario
        FOREIGN KEY (usuario_id) REFERENCES users(id)
        ON DELETE RESTRICT
) ENGINE=InnoDB;
