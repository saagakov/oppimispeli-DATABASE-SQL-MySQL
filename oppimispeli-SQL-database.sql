-- MySQL Workbench Forward Engineering

SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0;
SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0;
SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION';

-- -----------------------------------------------------
-- Schema mydb
-- -----------------------------------------------------
-- -----------------------------------------------------
-- Schema oppimispeli
-- -----------------------------------------------------
DROP SCHEMA IF EXISTS `oppimispeli` ;

-- -----------------------------------------------------
-- Schema oppimispeli
-- -----------------------------------------------------
CREATE SCHEMA IF NOT EXISTS `oppimispeli` DEFAULT CHARACTER SET utf8mb3 ;
USE `oppimispeli` ;

-- -----------------------------------------------------
-- Table `oppimispeli`.`asetukset`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `oppimispeli`.`asetukset` (
  `id` INT NOT NULL AUTO_INCREMENT,
  `opettaja_salasana` VARCHAR(255) NOT NULL,
  PRIMARY KEY (`id`))
ENGINE = InnoDB
AUTO_INCREMENT = 2
DEFAULT CHARACTER SET = utf8mb3;


-- -----------------------------------------------------
-- Table `oppimispeli`.`avatar`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `oppimispeli`.`avatar` (
  `avatarID` INT NOT NULL AUTO_INCREMENT,
  `avatar_nimi` VARCHAR(45) NULL DEFAULT NULL,
  `kuva_url` VARCHAR(45) NULL DEFAULT NULL,
  `avatar_vaihto` TIMESTAMP NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`avatarID`))
ENGINE = InnoDB
AUTO_INCREMENT = 4
DEFAULT CHARACTER SET = utf8mb3;


-- -----------------------------------------------------
-- Table `oppimispeli`.`user`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `oppimispeli`.`user` (
  `userID` INT NOT NULL AUTO_INCREMENT,
  `etunimi` VARCHAR(45) NULL DEFAULT NULL,
  `sukunimi` VARCHAR(45) NOT NULL,
  `kirjautumistunnus` VARCHAR(45) NULL DEFAULT NULL,
  `salasana` VARCHAR(255) NOT NULL,
  `created_at` TIMESTAMP NULL DEFAULT CURRENT_TIMESTAMP,
  `rooli` ENUM('oppilas', 'opettaja', 'admin') NOT NULL DEFAULT 'oppilas',
  PRIMARY KEY (`userID`),
  UNIQUE INDEX `userID_UNIQUE` (`userID` ASC) VISIBLE,
  UNIQUE INDEX `kirjautumistunnus` (`kirjautumistunnus` ASC) VISIBLE)
ENGINE = InnoDB
AUTO_INCREMENT = 28
DEFAULT CHARACTER SET = utf8mb3;


-- -----------------------------------------------------
-- Table `oppimispeli`.`kirjautumisloki`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `oppimispeli`.`kirjautumisloki` (
  `lokiID` INT NOT NULL AUTO_INCREMENT,
  `User_userID` INT NOT NULL,
  `kirjautumisaika` TIMESTAMP NULL DEFAULT CURRENT_TIMESTAMP,
  `status` ENUM('onnistui', 'epaonnistui') NOT NULL DEFAULT 'onnistui',
  PRIMARY KEY (`lokiID`),
  INDEX `fk_Kirjautumisloki_User1_idx` (`User_userID` ASC) VISIBLE,
  CONSTRAINT `fk_Kirjautumisloki_User1`
    FOREIGN KEY (`User_userID`)
    REFERENCES `oppimispeli`.`user` (`userID`))
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb3;


-- -----------------------------------------------------
-- Table `oppimispeli`.`opettaja`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `oppimispeli`.`opettaja` (
  `opettajaID` INT NOT NULL AUTO_INCREMENT,
  `User_userID` INT NOT NULL,
  `oppilaitos` VARCHAR(45) NULL DEFAULT NULL,
  PRIMARY KEY (`opettajaID`),
  INDEX `fk_Opettaja_User1_idx` (`User_userID` ASC) VISIBLE,
  CONSTRAINT `fk_Opettaja_User1`
    FOREIGN KEY (`User_userID`)
    REFERENCES `oppimispeli`.`user` (`userID`))
ENGINE = InnoDB
AUTO_INCREMENT = 7
DEFAULT CHARACTER SET = utf8mb3;


-- -----------------------------------------------------
-- Table `oppimispeli`.`luokka`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `oppimispeli`.`luokka` (
  `luokkaID` INT NOT NULL AUTO_INCREMENT,
  `luokka_nimi` VARCHAR(255) NULL DEFAULT NULL,
  `Opettaja_opettajaID` INT NOT NULL,
  PRIMARY KEY (`luokkaID`),
  INDEX `fk_ryhma_Opettaja1_idx` (`Opettaja_opettajaID` ASC) VISIBLE,
  CONSTRAINT `fk_ryhma_Opettaja1`
    FOREIGN KEY (`Opettaja_opettajaID`)
    REFERENCES `oppimispeli`.`opettaja` (`opettajaID`))
ENGINE = InnoDB
AUTO_INCREMENT = 5
DEFAULT CHARACTER SET = utf8mb3;


-- -----------------------------------------------------
-- Table `oppimispeli`.`oppilas`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `oppimispeli`.`oppilas` (
  `oppilasID` INT NOT NULL AUTO_INCREMENT,
  `User_userID` INT NOT NULL,
  `syntymapaiva` DATE NULL DEFAULT NULL,
  `luokka` VARCHAR(45) NULL DEFAULT NULL,
  `Avatar_avatarID` INT NULL DEFAULT NULL,
  `luokkaID` INT NULL DEFAULT NULL,
  PRIMARY KEY (`oppilasID`),
  INDEX `fk_Oppilas_User1_idx` (`User_userID` ASC) VISIBLE,
  INDEX `fk_Oppilas_Avatar1_idx` (`Avatar_avatarID` ASC) VISIBLE,
  INDEX `fk_luokkaID` (`luokkaID` ASC) VISIBLE,
  CONSTRAINT `fk_luokkaID`
    FOREIGN KEY (`luokkaID`)
    REFERENCES `oppimispeli`.`luokka` (`luokkaID`),
  CONSTRAINT `fk_Oppilas_Avatar1`
    FOREIGN KEY (`Avatar_avatarID`)
    REFERENCES `oppimispeli`.`avatar` (`avatarID`),
  CONSTRAINT `fk_Oppilas_User1`
    FOREIGN KEY (`User_userID`)
    REFERENCES `oppimispeli`.`user` (`userID`))
ENGINE = InnoDB
AUTO_INCREMENT = 20
DEFAULT CHARACTER SET = utf8mb3;


-- -----------------------------------------------------
-- Table `oppimispeli`.`opettaja_oppilas`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `oppimispeli`.`opettaja_oppilas` (
  `opettajaID` INT NOT NULL,
  `oppilasID` INT NOT NULL,
  PRIMARY KEY (`opettajaID`, `oppilasID`),
  INDEX `fk_opettajaID_idx` (`opettajaID` ASC) VISIBLE,
  INDEX `fk_oppilasID_idx` (`oppilasID` ASC) VISIBLE,
  CONSTRAINT `fk_opettajaID`
    FOREIGN KEY (`opettajaID`)
    REFERENCES `oppimispeli`.`opettaja` (`opettajaID`)
    ON DELETE CASCADE
    ON UPDATE CASCADE,
  CONSTRAINT `fk_oppilasID`
    FOREIGN KEY (`oppilasID`)
    REFERENCES `oppimispeli`.`oppilas` (`oppilasID`)
    ON DELETE CASCADE
    ON UPDATE CASCADE)
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb3;


-- -----------------------------------------------------
-- Table `oppimispeli`.`pelit`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `oppimispeli`.`pelit` (
  `peliID` INT NOT NULL AUTO_INCREMENT,
  `peli_nimi` VARCHAR(45) NOT NULL,
  `oppiaine` ENUM('matikka', 'äidinkieli', 'englanti', 'yleistieto') NOT NULL,
  `maskotti` ENUM('koira', 'kissa', 'capybara', 'kani') NULL DEFAULT NULL,
  `luokka` ENUM('3-luokka', '4-luokka', '5-luokka', '6-luokka') NOT NULL DEFAULT '3-luokka',
  `ohje` TEXT NULL DEFAULT NULL,
  PRIMARY KEY (`peliID`))
ENGINE = InnoDB
AUTO_INCREMENT = 37
DEFAULT CHARACTER SET = utf8mb3;


-- -----------------------------------------------------
-- Table `oppimispeli`.`pelitulos`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `oppimispeli`.`pelitulos` (
  `pelitulosID` INT NOT NULL AUTO_INCREMENT,
  `Pelit_peliID` INT NOT NULL,
  `Oppilas_oppilasID` INT NOT NULL,
  `pisteet` INT NOT NULL,
  `kysymys_maara` INT NOT NULL,
  `oikeat_vastaukset` INT NOT NULL,
  `pvm` TIMESTAMP NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`pelitulosID`),
  INDEX `fk_Pelitulos_Pelit1_idx` (`Pelit_peliID` ASC) VISIBLE,
  INDEX `fk_Pelitulos_Oppilas1_idx` (`Oppilas_oppilasID` ASC) VISIBLE,
  CONSTRAINT `fk_Pelitulos_Oppilas1`
    FOREIGN KEY (`Oppilas_oppilasID`)
    REFERENCES `oppimispeli`.`oppilas` (`oppilasID`),
  CONSTRAINT `fk_Pelitulos_Pelit1`
    FOREIGN KEY (`Pelit_peliID`)
    REFERENCES `oppimispeli`.`pelit` (`peliID`))
ENGINE = InnoDB
AUTO_INCREMENT = 86
DEFAULT CHARACTER SET = utf8mb3;


-- -----------------------------------------------------
-- Table `oppimispeli`.`tehtava`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `oppimispeli`.`tehtava` (
  `tehtavaID` INT NOT NULL AUTO_INCREMENT,
  `Pelit_peliID` INT NOT NULL,
  `kysymys` TEXT NOT NULL,
  `oikea_vastaus` TEXT NOT NULL,
  `vastaustyyppi` ENUM('numero', 'teksti') NOT NULL,
  PRIMARY KEY (`tehtavaID`),
  INDEX `fk_Tehtava_Pelit1_idx` (`Pelit_peliID` ASC) VISIBLE,
  CONSTRAINT `fk_Tehtava_Pelit1`
    FOREIGN KEY (`Pelit_peliID`)
    REFERENCES `oppimispeli`.`pelit` (`peliID`))
ENGINE = InnoDB
AUTO_INCREMENT = 1061
DEFAULT CHARACTER SET = utf8mb3;


-- -----------------------------------------------------
-- Table `oppimispeli`.`pelaajan_vastaus`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `oppimispeli`.`pelaajan_vastaus` (
  `vastausID` INT NOT NULL AUTO_INCREMENT,
  `Pelitulos_pelitulosID` INT NOT NULL,
  `Tehtava_tehtavaID` INT NOT NULL,
  `pelaajan_vastaus` VARCHAR(255) NULL DEFAULT NULL,
  `pelaajan_vastaus_JSON` JSON NULL DEFAULT NULL,
  `onko_oikein` TINYINT(1) NOT NULL,
  `aikaleima` TIMESTAMP NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`vastausID`),
  INDEX `fk_Pelaajan_vastaus_Tehtava1_idx` (`Tehtava_tehtavaID` ASC) VISIBLE,
  INDEX `fk_Pelaajan_vastaus_Pelitulos1_idx` (`Pelitulos_pelitulosID` ASC) VISIBLE,
  CONSTRAINT `fk_Pelaajan_vastaus_Pelitulos1`
    FOREIGN KEY (`Pelitulos_pelitulosID`)
    REFERENCES `oppimispeli`.`pelitulos` (`pelitulosID`)
    ON DELETE CASCADE,
  CONSTRAINT `fk_Pelaajan_vastaus_Tehtava1`
    FOREIGN KEY (`Tehtava_tehtavaID`)
    REFERENCES `oppimispeli`.`tehtava` (`tehtavaID`))
ENGINE = InnoDB
AUTO_INCREMENT = 332
DEFAULT CHARACTER SET = utf8mb3;


SET SQL_MODE=@OLD_SQL_MODE;
SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS;
SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS;
