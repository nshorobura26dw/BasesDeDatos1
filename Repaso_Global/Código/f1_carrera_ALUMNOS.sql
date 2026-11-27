-- MySQL Workbench Forward Engineering

SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0;
SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0;
SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION';

-- -----------------------------------------------------
-- Schema mydb
-- -----------------------------------------------------
-- -----------------------------------------------------
-- Schema f1_carreras
-- -----------------------------------------------------

-- -----------------------------------------------------
-- Schema f1_carreras
-- -----------------------------------------------------
CREATE SCHEMA IF NOT EXISTS `f1_carreras` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci ;
USE `f1_carreras` ;

-- -----------------------------------------------------
-- Table `f1_carreras`.`participante`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `f1_carreras`.`participante` (
  `part_ID` VARCHAR(5) NOT NULL,
  `DNI` VARCHAR(9) NULL DEFAULT NULL,
  `nombre` VARCHAR(10) NULL DEFAULT NULL,
  `direccion` VARCHAR(50) NULL DEFAULT NULL,
  `telefono` VARCHAR(9) NULL DEFAULT NULL,
  `tipo` VARCHAR(20) NULL DEFAULT NULL,
  PRIMARY KEY (`part_ID`))
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


-- -----------------------------------------------------
-- Table `f1_carreras`.`piloto`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `f1_carreras`.`piloto` (
  `piloto_ID` VARCHAR(5) NOT NULL,
  `nivel` VARCHAR(10) NULL DEFAULT NULL,
  PRIMARY KEY (`piloto_ID`),
  CONSTRAINT `driver_ibfk_1`
    FOREIGN KEY (`piloto_ID`)
    REFERENCES `f1_carreras`.`participante` (`part_ID`))
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


-- -----------------------------------------------------
-- Table `f1_carreras`.`equipo`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `f1_carreras`.`equipo` (
  `equipo_ID` VARCHAR(5) NOT NULL,
  `nombre` VARCHAR(10) NULL DEFAULT NULL,
  PRIMARY KEY (`equipo_ID`))
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


-- -----------------------------------------------------
-- Table `f1_carreras`.`es_miembro`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `f1_carreras`.`es_miembro` (
  `piloto_ID` VARCHAR(5) NOT NULL,
  `equipo_ID` VARCHAR(5) NOT NULL,
  `temporada` VARCHAR(5) NOT NULL,
  PRIMARY KEY (`piloto_ID`, `equipo_ID`, `temporada`),
  INDEX `team_ID` (`equipo_ID` ASC) VISIBLE,
  CONSTRAINT `be_member_ibfk_1`
    FOREIGN KEY (`piloto_ID`)
    REFERENCES `f1_carreras`.`piloto` (`piloto_ID`),
  CONSTRAINT `be_member_ibfk_2`
    FOREIGN KEY (`equipo_ID`)
    REFERENCES `f1_carreras`.`equipo` (`equipo_ID`))
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


-- -----------------------------------------------------
-- Table `f1_carreras`.`coche`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `f1_carreras`.`coche` (
  `coche_ID` VARCHAR(5) NOT NULL,
  `tipo` VARCHAR(15) NULL DEFAULT NULL,
  `modelo` VARCHAR(10) NULL DEFAULT NULL,
  `equipo_ID` VARCHAR(5) NULL DEFAULT NULL,
  PRIMARY KEY (`coche_ID`),
  INDEX `team_ID` (`equipo_ID` ASC) VISIBLE,
  CONSTRAINT `car_ibfk_1`
    FOREIGN KEY (`equipo_ID`)
    REFERENCES `f1_carreras`.`equipo` (`equipo_ID`))
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


-- -----------------------------------------------------
-- Table `f1_carreras`.`circuito`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `f1_carreras`.`circuito` (
  `circuito_ID` VARCHAR(5) NOT NULL,
  `nombre` VARCHAR(10) NULL DEFAULT NULL,
  `descripcion` VARCHAR(100) NULL DEFAULT NULL,
  PRIMARY KEY (`circuito_ID`))
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


-- -----------------------------------------------------
-- Table `f1_carreras`.`organizador`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `f1_carreras`.`organizador` (
  `organizador_ID` VARCHAR(5) NOT NULL,
  `esPublico` DECIMAL(1,0) NULL DEFAULT NULL,
  `jefe_ID` VARCHAR(5) NULL DEFAULT NULL,
  PRIMARY KEY (`organizador_ID`),
  INDEX `chief_ID` (`jefe_ID` ASC) VISIBLE,
  CONSTRAINT `organiser_ibfk_1`
    FOREIGN KEY (`organizador_ID`)
    REFERENCES `f1_carreras`.`participante` (`part_ID`),
  CONSTRAINT `organiser_ibfk_2`
    FOREIGN KEY (`jefe_ID`)
    REFERENCES `f1_carreras`.`organizador` (`organizador_ID`))
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


-- -----------------------------------------------------
-- Table `f1_carreras`.`carrera`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `f1_carreras`.`carrera` (
  `circuito_ID` VARCHAR(5) NOT NULL,
  `carrera_ID` VARCHAR(5) NOT NULL,
  `fecha_carrera` DATE NULL DEFAULT NULL,
  `coste` INT NULL DEFAULT NULL,
  `organizador_ID` VARCHAR(5) NULL DEFAULT NULL,
  PRIMARY KEY (`circuito_ID`, `carrera_ID`),
  INDEX `organiser_ID` (`organizador_ID` ASC) VISIBLE,
  CONSTRAINT `race_ibfk_1`
    FOREIGN KEY (`circuito_ID`)
    REFERENCES `f1_carreras`.`circuito` (`circuito_ID`),
  CONSTRAINT `race_ibfk_2`
    FOREIGN KEY (`organizador_ID`)
    REFERENCES `f1_carreras`.`organizador` (`organizador_ID`))
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


-- -----------------------------------------------------
-- Table `f1_carreras`.`corre`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `f1_carreras`.`corre` (
  `circuito_ID` VARCHAR(5) NOT NULL,
  `carrera_ID` VARCHAR(5) NOT NULL,
  `coche_ID` VARCHAR(5) NOT NULL,
  PRIMARY KEY (`circuito_ID`, `carrera_ID`, `coche_ID`),
  INDEX `car_ID` (`coche_ID` ASC) VISIBLE,
  CONSTRAINT `competes_ibfk_1`
    FOREIGN KEY (`circuito_ID` , `carrera_ID`)
    REFERENCES `f1_carreras`.`carrera` (`circuito_ID` , `carrera_ID`),
  CONSTRAINT `competes_ibfk_2`
    FOREIGN KEY (`coche_ID`)
    REFERENCES `f1_carreras`.`coche` (`coche_ID`))
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


-- -----------------------------------------------------
-- Table `f1_carreras`.`patrocinador`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `f1_carreras`.`patrocinador` (
  `equipo_ID` VARCHAR(5) NOT NULL,
  `patrocinador` VARCHAR(30) NOT NULL,
  PRIMARY KEY (`equipo_ID`, `patrocinador`),
  CONSTRAINT `sponsors_ibfk_1`
    FOREIGN KEY (`equipo_ID`)
    REFERENCES `f1_carreras`.`equipo` (`equipo_ID`))
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


SET SQL_MODE=@OLD_SQL_MODE;
SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS;
SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS;


/* inserting data */

Insert into participante(part_ID, DNI, nombre, direccion, telefono, tipo)
values (1,'19890724X','Iker', 'Santiago 12, 4.A Eibar', '688646567', 'organiser');
Insert into participante(part_ID, DNI, nombre, direccion, telefono, tipo)
values (2,'16890724A','Mikel', 'Zubitxo 12, 2.A Errenteria', '667411518', 'organiser');
Insert into participante(part_ID, DNI, nombre, direccion, telefono, tipo)
values (3,'19898724V','Pepe', 'Estrada_kalea 3, 2.Esk Irun', '688457585', 'driver');
Insert into participante(part_ID, DNI, nombre, direccion, telefono, tipo)
values (4,'19890728T','Jon', 'Zuazola 43, z/g Azpeitia', '665686968', 'driver');
Insert into participante(part_ID, DNI, nombre, direccion, telefono, tipo)
values (5,'19890723Y','Ione','Floreaga_kalea 2, 3.Ezk Azpeitia','667421215','organiser');
Insert into participante(part_ID, DNI, nombre, direccion, telefono, tipo)
values (6,'29890723W','Unai','San Martin 12, 6.A Azkoitia','667847445', 'driver');
Insert into participante(part_ID, DNI, nombre, direccion, telefono, tipo)
values (7,'39890723W','Julen','Altzibal 23, 1.B Errezil','668454142','driver');
Insert into participante(part_ID, DNI, nombre, direccion, telefono, tipo)
values (8,'49890723Q','Aitor','Etxetxiki z/g Azpeitia','655646768','organiser');
Insert into participante(part_ID, DNI, nombre, direccion, telefono, tipo)
values (9,'59890723D', 'Leire', 'Jaizkibel 28, 3.Esk Pasai Donibane','668412475','organiser');
Insert into participante(part_ID, DNI, nombre, direccion, telefono, tipo)
values (10,'69890723T','Lierni','Olazar 1, 2.D Zumaia', '337858472','driver');


Insert into organizador(organizador_ID, esPublico, jefe_ID) values (1, 1, NULL);
Insert into organizador(organizador_ID, esPublico, jefe_ID) values (2, 0, 1);
Insert into organizador(organizador_ID, esPublico, jefe_ID)values (5, 1, NULL);
Insert into organizador(organizador_ID, esPublico, jefe_ID) values (8, 1, 1);
Insert into organizador(organizador_ID, esPublico, jefe_ID)values (9, 1, NULL);

 Insert into piloto(piloto_ID, nivel) values (3, 'Senior');
 Insert into piloto(piloto_ID, nivel) values (4, 'Senior');
 Insert into piloto(piloto_ID, nivel) values (6, 'Junior');
 Insert into piloto(piloto_ID, nivel) values (7, 'Teen');
 Insert into piloto(piloto_ID, nivel) values (10, 'Senior');

Insert into equipo(equipo_ID, nombre) values ('t1','redbull');
Insert into equipo(equipo_ID, nombre) values ('t2','ferrari');
Insert into equipo(equipo_ID, nombre) values ('t3','mclaren');
Insert into equipo(equipo_ID, nombre)values ('t4','lotus');
Insert into equipo(equipo_ID, nombre)values ('t5','renault');

Insert into es_miembro(piloto_ID, equipo_ID, temporada) values (3,'t3',2019);
Insert into es_miembro(piloto_ID, equipo_ID, temporada) values (3,'t1',2018);
Insert into es_miembro(piloto_ID, equipo_ID, temporada)values (3,'t2',2015);
Insert into es_miembro(piloto_ID, equipo_ID, temporada) values (4,'t4',2017);
Insert into es_miembro(piloto_ID, equipo_ID, temporada) values (4,'t1',2012);
Insert into es_miembro(piloto_ID, equipo_ID, temporada) values (4,'t5',2015);
Insert into es_miembro(piloto_ID, equipo_ID, temporada) values (7,'t4',2016);
Insert into es_miembro(piloto_ID, equipo_ID, temporada) values (7,'t1',2019);
Insert into es_miembro(piloto_ID, equipo_ID, temporada) values (10,'t5',2017);
Insert into es_miembro(piloto_ID, equipo_ID, temporada) values (10,'t3',2013);
Insert into es_miembro(piloto_ID, equipo_ID, temporada) values (10,'t2',2012);

insert into patrocinador(equipo_ID, patrocinador) values ('t1', 'Williams');
insert into patrocinador(equipo_ID, patrocinador) values ('t1', 'Pepsi');
insert into patrocinador(equipo_ID, patrocinador) values ('t1', 'Cola-Cola');
insert into patrocinador(equipo_ID, patrocinador) values ('t1', 'Ray Ban');
insert into patrocinador(equipo_ID, patrocinador) values ('t2', 'Guillette');
insert into patrocinador(equipo_ID, patrocinador) values ('t2', 'Red-Bull');
insert into patrocinador(equipo_ID, patrocinador) values ('t2', 'Oracle');
insert into patrocinador(equipo_ID, patrocinador) values ('t3', 'Google');
insert into patrocinador(equipo_ID, patrocinador) values ('t4', 'Microsoft');
insert into patrocinador(equipo_ID, patrocinador) values ('t4', 'Pepsi');
insert into patrocinador(equipo_ID, patrocinador) values ('t4', 'Zara');
insert into patrocinador(equipo_ID, patrocinador) values ('t5', 'Pepsi');
insert into patrocinador(equipo_ID, patrocinador) values ('t5', 'Zara');
insert into patrocinador(equipo_ID, patrocinador) values ('t5', 'Coca-Cola');
insert into patrocinador(equipo_ID, patrocinador) values ('t5', 'Facebook');

Insert into coche(coche_ID, tipo, modelo, equipo_ID) values ('k1','1000Z','New','t1');
Insert into coche(coche_ID, tipo, modelo, equipo_ID) values ('k2','1000Z','New','t1');
Insert into coche(coche_ID, tipo, modelo, equipo_ID) values ('k3','1500Z','Old','t2');
Insert into coche(coche_ID, tipo, modelo, equipo_ID) values ('k4','1500Z','Old','t2');
Insert into coche(coche_ID, tipo, modelo, equipo_ID) values ('k5','1500Z','New','t3');
Insert into coche(coche_ID, tipo, modelo, equipo_ID) values ('k6','1500Z','Old','t4');
Insert into coche(coche_ID, tipo, modelo, equipo_ID) values ('k7','1300Z','New','t4');
Insert into coche(coche_ID, tipo, modelo, equipo_ID) values ('k8','1000Z','Old','t3');
Insert into coche(coche_ID, tipo, modelo, equipo_ID) values ('k9','1300Z','New','t2');
Insert into coche(coche_ID, tipo, modelo, equipo_ID) values ('k10','1500Z','Old','t5');

Insert into circuito(circuito_ID, nombre, descripcion) values ('z1','Spa','Belgium');
Insert into circuito(circuito_ID, nombre, descripcion) values ('z2','Monza','Italy');
Insert into circuito(circuito_ID, nombre, descripcion) values ('z3','Suzuka','Japan');
Insert into circuito(circuito_ID, nombre, descripcion) values ('z4','Shakir','Bahrein');
Insert into circuito(circuito_ID, nombre, descripcion) values ('z5','Melbourne','Australia');
Insert into circuito(circuito_ID, nombre, descripcion) values ('z6','San Marino','San Marino');

Insert into carrera(circuito_ID, carrera_ID, fecha_carrera, coste, organizador_ID)
values ('z1','l1','2018-01-01', 4500000, 1);
Insert into carrera(circuito_ID, carrera_ID, fecha_carrera, coste, organizador_ID)
values ('z1','l2','2018-03-12', 3000000, 2);
Insert into carrera(circuito_ID, carrera_ID, fecha_carrera, coste, organizador_ID)
values ('z1','l3','2019-01-01', 3500000, 5);
Insert into carrera(circuito_ID, carrera_ID, fecha_carrera, coste, organizador_ID)
values ('z2','l1','2018-05-04', 2500000, 8);
Insert into carrera(circuito_ID, carrera_ID, fecha_carrera, coste, organizador_ID)
values ('z2','l2','2019-05-05', 4000000, 9);
Insert into carrera(circuito_ID, carrera_ID, fecha_carrera, coste, organizador_ID)
values ('z3','l1','2018-06-02', 4500000, 2);
Insert into carrera(circuito_ID, carrera_ID, fecha_carrera, coste, organizador_ID)
values ('z3','l2','2019-06-06', 6000000, 8);
Insert into carrera(circuito_ID, carrera_ID, fecha_carrera, coste, organizador_ID)
values ('z4','l1','2009-05-05', 5500000, 1);
Insert into carrera(circuito_ID, carrera_ID, fecha_carrera, coste, organizador_ID)
values ('z5','l1','2009-06-24', 5000000, 8);
Insert into carrera(circuito_ID, carrera_ID, fecha_carrera, coste, organizador_ID)
values ('z6','l2','2019-04-22', 6500000, 5);

Insert into corre(circuito_ID, carrera_ID, coche_ID) values ('z1','l1', 'k1');
Insert into corre(circuito_ID, carrera_ID, coche_ID) values ('z1','l1', 'k2');
Insert into corre(circuito_ID, carrera_ID, coche_ID) values ('z1','l1', 'k3');
Insert into corre(circuito_ID, carrera_ID, coche_ID) values ('z1','l1', 'k10');
Insert into corre(circuito_ID, carrera_ID, coche_ID) values ('z1','l2', 'k1');
Insert into corre(circuito_ID, carrera_ID, coche_ID) values ('z1','l2', 'k3');
Insert into corre(circuito_ID, carrera_ID, coche_ID) values ('z1','l2', 'k4');
Insert into corre(circuito_ID, carrera_ID, coche_ID) values ('z1','l3', 'k2');
Insert into corre(circuito_ID, carrera_ID, coche_ID) values ('z1','l3', 'k4');
Insert into corre(circuito_ID, carrera_ID, coche_ID) values ('z1','l3', 'k6');
Insert into corre(circuito_ID, carrera_ID, coche_ID) values ('z1','l3', 'k7');
Insert into corre(circuito_ID, carrera_ID, coche_ID) values ('z1','l3', 'k10');
Insert into corre(circuito_ID, carrera_ID, coche_ID) values ('z2','l1', 'k6');
Insert into corre(circuito_ID, carrera_ID, coche_ID) values ('z2','l1', 'k7');
Insert into corre(circuito_ID, carrera_ID, coche_ID) values ('z2','l1', 'k8');
Insert into corre(circuito_ID, carrera_ID, coche_ID) values ('z2','l1', 'k9');
Insert into corre(circuito_ID, carrera_ID, coche_ID) values ('z2','l2', 'k4');
Insert into corre(circuito_ID, carrera_ID, coche_ID) values ('z2','l2', 'k5');
Insert into corre(circuito_ID, carrera_ID, coche_ID) values ('z2','l2', 'k8');
Insert into corre(circuito_ID, carrera_ID, coche_ID) values ('z2','l2', 'k9');
Insert into corre(circuito_ID, carrera_ID, coche_ID) values ('z2','l2', 'k10');
Insert into corre(circuito_ID, carrera_ID, coche_ID) values ('z3','l1', 'k1');
Insert into corre(circuito_ID, carrera_ID, coche_ID) values ('z3','l1', 'k2');
Insert into corre(circuito_ID, carrera_ID, coche_ID) values ('z3','l1', 'k4');
Insert into corre(circuito_ID, carrera_ID, coche_ID) values ('z3','l1', 'k6');
Insert into corre(circuito_ID, carrera_ID, coche_ID) values ('z3','l1', 'k7');
Insert into corre(circuito_ID, carrera_ID, coche_ID) values ('z3','l2', 'k2');
Insert into corre(circuito_ID, carrera_ID, coche_ID) values ('z3','l2', 'k3');
Insert into corre(circuito_ID, carrera_ID, coche_ID) values ('z3','l2', 'k4');
Insert into corre(circuito_ID, carrera_ID, coche_ID) values ('z3','l2', 'k6');
Insert into corre(circuito_ID, carrera_ID, coche_ID) values ('z4','l1', 'k7');
Insert into corre(circuito_ID, carrera_ID, coche_ID) values ('z4','l1', 'k8');
Insert into corre(circuito_ID, carrera_ID, coche_ID) values ('z4','l1', 'k9');
Insert into corre(circuito_ID, carrera_ID, coche_ID) values ('z5','l1', 'k2');
Insert into corre(circuito_ID, carrera_ID, coche_ID) values ('z5','l1', 'k3');
Insert into corre(circuito_ID, carrera_ID, coche_ID) values ('z5','l1', 'k5');
Insert into corre(circuito_ID, carrera_ID, coche_ID) values ('z5','l1', 'k6');
Insert into corre(circuito_ID, carrera_ID, coche_ID) values ('z5','l1', 'k8');
Insert into corre(circuito_ID, carrera_ID, coche_ID) values ('z6','l2', 'k4');
Insert into corre(circuito_ID, carrera_ID, coche_ID) values ('z6','l2', 'k7');
Insert into corre(circuito_ID, carrera_ID, coche_ID) values ('z6','l2', 'k5');
Insert into corre(circuito_ID, carrera_ID, coche_ID) values ('z6','l2', 'k9');