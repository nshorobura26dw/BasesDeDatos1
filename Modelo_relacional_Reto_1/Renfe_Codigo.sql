-- MySQL Workbench Forward Engineering

SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0;
SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0;
SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION';

-- -----------------------------------------------------
-- Schema renfe
-- -----------------------------------------------------

-- -----------------------------------------------------
-- Schema renfe
-- -----------------------------------------------------
CREATE SCHEMA IF NOT EXISTS `renfe` DEFAULT CHARACTER SET utf8 ;
USE `renfe` ;

-- -----------------------------------------------------
-- Table `renfe`.`estacion`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `renfe`.`estacion` (
  `id_estacion` INT NOT NULL AUTO_INCREMENT,
  `nombre` VARCHAR(45) NOT NULL,
  PRIMARY KEY (`id_estacion`))
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `renfe`.`recorrido`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `renfe`.`recorrido` (
  `id_recorrido` INT NOT NULL AUTO_INCREMENT,
  `nombre` VARCHAR(45) NOT NULL,
  PRIMARY KEY (`id_recorrido`))
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `renfe`.`recorrido_has_estacion`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `renfe`.`recorrido_has_estacion` (
  `id_recorrido` INT NOT NULL,
  `id_estacion` INT NOT NULL,
  `orden_parada` INT NOT NULL,
  `tiempo_siguiente_parada_minutos` INT NULL,
  PRIMARY KEY (`id_recorrido`, `id_estacion`),
  INDEX `fk_recorrido_has_estacion_estacion1_idx` (`id_estacion` ASC) VISIBLE,
  INDEX `fk_recorrido_has_estacion_recorrido_idx` (`id_recorrido` ASC) VISIBLE,
  CONSTRAINT `fk_recorrido_has_estacion_recorrido`
    FOREIGN KEY (`id_recorrido`)
    REFERENCES `renfe`.`recorrido` (`id_recorrido`)
    ON DELETE CASCADE
    ON UPDATE CASCADE,
  CONSTRAINT `fk_recorrido_has_estacion_estacion1`
    FOREIGN KEY (`id_estacion`)
    REFERENCES `renfe`.`estacion` (`id_estacion`)
    ON DELETE RESTRICT
    ON UPDATE CASCADE)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `renfe`.`trenes`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `renfe`.`trenes` (
  `id_tren` INT NOT NULL AUTO_INCREMENT,
  `id_recorrido` INT NOT NULL,
  `hora_salida` TIME NOT NULL,
  `num_filas` INT NOT NULL,
  PRIMARY KEY (`id_tren`),
  INDEX `fk_trenes_recorrido1_idx` (`id_recorrido` ASC) VISIBLE,
  CONSTRAINT `fk_trenes_recorrido1`
    FOREIGN KEY (`id_recorrido`)
    REFERENCES `renfe`.`recorrido` (`id_recorrido`)
    ON DELETE RESTRICT
    ON UPDATE CASCADE)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `renfe`.`precios`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `renfe`.`precios` (
  `id_precio` INT NOT NULL AUTO_INCREMENT,
  `id_recorrido` INT NOT NULL,
  `precio` DECIMAL(8,2) NOT NULL,
  `id_estacion_origen` INT NOT NULL,
  `id_estacion_destino` INT NOT NULL,
  PRIMARY KEY (`id_precio`),
  INDEX `fk_precios_recorrido1_idx` (`id_recorrido` ASC) VISIBLE,
  INDEX `fk_precios_estacion_origen_idx` (`id_estacion_origen` ASC) VISIBLE,
  INDEX `fk_precios_estacion_destino_idx` (`id_estacion_destino` ASC) VISIBLE,
  CONSTRAINT `fk_precios_recorrido1`
    FOREIGN KEY (`id_recorrido`)
    REFERENCES `renfe`.`recorrido` (`id_recorrido`)
    ON DELETE RESTRICT
    ON UPDATE CASCADE,
  CONSTRAINT `fk_precios_estacion_origen`
    FOREIGN KEY (`id_estacion_origen`)
    REFERENCES `renfe`.`estacion` (`id_estacion`)
    ON DELETE RESTRICT
    ON UPDATE CASCADE,
  CONSTRAINT `fk_precios_estacion_destino`
    FOREIGN KEY (`id_estacion_destino`)
    REFERENCES `renfe`.`estacion` (`id_estacion`)
    ON DELETE RESTRICT
    ON UPDATE CASCADE)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `renfe`.`asientos`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `renfe`.`asientos` (
  `id_asiento` INT NOT NULL AUTO_INCREMENT,
  `id_tren` INT NOT NULL,
  `fila` INT NOT NULL,
  `letra` CHAR(1) NOT NULL,
  `codigo_asiento` VARCHAR(5) NOT NULL,
  PRIMARY KEY (`id_asiento`),
  INDEX `fk_asientos_trenes1_idx` (`id_tren` ASC) VISIBLE,
  CONSTRAINT `fk_asientos_trenes1`
    FOREIGN KEY (`id_tren`)
    REFERENCES `renfe`.`trenes` (`id_tren`)
    ON DELETE RESTRICT
    ON UPDATE CASCADE)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `renfe`.`pasajeros`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `renfe`.`pasajeros` (
  `id_pasajero` INT NOT NULL AUTO_INCREMENT,
  `nombre` VARCHAR(45) NOT NULL,
  `apellidos` VARCHAR(45) NOT NULL,
  `dni` VARCHAR(45) NOT NULL,
  `email` VARCHAR(45) NOT NULL,
  `password` VARCHAR(255) NOT NULL,
  PRIMARY KEY (`id_pasajero`),
  UNIQUE INDEX `email_UNIQUE` (`email` ASC) VISIBLE)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `renfe`.`reservas`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `renfe`.`reservas` (
  `id_reserva` INT NOT NULL AUTO_INCREMENT,
  `codigo_reserva` VARCHAR(45) NOT NULL,
  `id_pasajero` INT NOT NULL,
  `id_tren` INT NOT NULL,
  `id_estacion_llegada` INT NOT NULL,
  `fecha_hora_reserva` DATETIME NOT NULL,
  `fecha_hora_viaje` DATETIME NOT NULL,
  `id_estacion_salida` INT NOT NULL,
  PRIMARY KEY (`id_reserva`),
  INDEX `fk_reservas_pasajeros1_idx` (`id_pasajero` ASC) VISIBLE,
  INDEX `fk_reservas_trenes1_idx` (`id_tren` ASC) VISIBLE,
  INDEX `fk_reservas_estacion1_idx` (`id_estacion_llegada` ASC) VISIBLE,
  INDEX `fk_reservas_estacion_salida_idx` (`id_estacion_salida` ASC) VISIBLE,
  UNIQUE INDEX `codigo_reserva_UNIQUE` (`codigo_reserva` ASC) VISIBLE,
  CONSTRAINT `fk_reservas_pasajeros1`
    FOREIGN KEY (`id_pasajero`)
    REFERENCES `renfe`.`pasajeros` (`id_pasajero`)
    ON DELETE RESTRICT
    ON UPDATE CASCADE,
  CONSTRAINT `fk_reservas_trenes1`
    FOREIGN KEY (`id_tren`)
    REFERENCES `renfe`.`trenes` (`id_tren`)
    ON DELETE RESTRICT
    ON UPDATE CASCADE,
  CONSTRAINT `fk_reservas_estacion1`
    FOREIGN KEY (`id_estacion_llegada`)
    REFERENCES `renfe`.`estacion` (`id_estacion`)
    ON DELETE RESTRICT
    ON UPDATE CASCADE,
  CONSTRAINT `fk_reservas_estacion_salida`
    FOREIGN KEY (`id_estacion_salida`)
    REFERENCES `renfe`.`estacion` (`id_estacion`)
    ON DELETE RESTRICT
    ON UPDATE CASCADE)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `renfe`.`reserva_asientos`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `renfe`.`reserva_asientos` (
  `reservas_id_reserva` INT NOT NULL,
  `asientos_id_asiento` INT NOT NULL,
  PRIMARY KEY (`reservas_id_reserva`, `asientos_id_asiento`),
  INDEX `fk_reservas_has_asientos_asientos1_idx` (`asientos_id_asiento` ASC) VISIBLE,
  INDEX `fk_reservas_has_asientos_reservas1_idx` (`reservas_id_reserva` ASC) VISIBLE,
  CONSTRAINT `fk_reservas_has_asientos_reservas1`
    FOREIGN KEY (`reservas_id_reserva`)
    REFERENCES `renfe`.`reservas` (`id_reserva`)
    ON DELETE CASCADE
    ON UPDATE CASCADE,
  CONSTRAINT `fk_reservas_has_asientos_asientos1`
    FOREIGN KEY (`asientos_id_asiento`)
    REFERENCES `renfe`.`asientos` (`id_asiento`)
    ON DELETE RESTRICT
    ON UPDATE CASCADE)
ENGINE = InnoDB;


SET SQL_MODE=@OLD_SQL_MODE;
SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS;
SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS;
