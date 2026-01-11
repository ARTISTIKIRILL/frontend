-- MySQL Workbench Forward Engineering

SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0;
SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0;
SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION';

-- -----------------------------------------------------
-- Schema mydb
-- -----------------------------------------------------

-- -----------------------------------------------------
-- Schema mydb
-- -----------------------------------------------------
CREATE SCHEMA IF NOT EXISTS `mydb` DEFAULT CHARACTER SET utf8 ;
USE `mydb` ;

-- -----------------------------------------------------
-- Table `mydb`.`Пользователь`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `mydb`.`Пользователь` (
  `id` INT NOT NULL AUTO_INCREMENT,
  `имя` VARCHAR(45) NOT NULL,
  `фамилия` VARCHAR(45) NOT NULL,
  `класс` VARCHAR(10) NOT NULL,
  `логин` VARCHAR(45) NOT NULL,
  `хэш_пароля` VARCHAR(200) NOT NULL,
  `дата_регистрации` DATETIME NOT NULL,
  `количество_очков` INT NOT NULL,
  `учеба` INT NOT NULL,
  `развлечения` INT NOT NULL,
  `здоровье` INT NOT NULL,
  `роль` ENUM('admin', 'user') NOT NULL,
  PRIMARY KEY (`id`))
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `mydb`.`Таймер`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `mydb`.`Таймер` (
  `id` INT NOT NULL,
  `статус` ENUM('активен', 'истёк') NOT NULL,
  `время_начала` DATETIME NOT NULL,
  `время_окончания` DATETIME NOT NULL,
  `id_пользователя` INT NOT NULL,
  PRIMARY KEY (`id`),
  INDEX `fk_Таймер_Пользователь_idx` (`id_пользователя` ASC) VISIBLE,
  CONSTRAINT `fk_Таймер_Пользователь`
    FOREIGN KEY (`id_пользователя`)
    REFERENCES `mydb`.`Пользователь` (`id`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `mydb`.`Уровень`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `mydb`.`Уровень` (
  `id` INT NOT NULL AUTO_INCREMENT,
  `название_уровня` VARCHAR(45) NULL,
  `количество_очков` INT NOT NULL,
  `id_пользователя` INT NOT NULL,
  PRIMARY KEY (`id`),
  INDEX `fk_Уровень_Пользователь1_idx` (`id_пользователя` ASC) VISIBLE,
  CONSTRAINT `fk_Уровень_Пользователь1`
    FOREIGN KEY (`id_пользователя`)
    REFERENCES `mydb`.`Пользователь` (`id`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `mydb`.`Категория`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `mydb`.`Категория` (
  `id` INT NOT NULL AUTO_INCREMENT,
  `название` VARCHAR(45) NOT NULL,
  `id_админа` INT NOT NULL,
  PRIMARY KEY (`id`),
  INDEX `fk_Категория_Пользователь1_idx` (`id_админа` ASC) VISIBLE,
  CONSTRAINT `fk_Категория_Пользователь1`
    FOREIGN KEY (`id_админа`)
    REFERENCES `mydb`.`Пользователь` (`id`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `mydb`.`Вопросы`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `mydb`.`Вопросы` (
  `id` INT NOT NULL AUTO_INCREMENT,
  `текст` VARCHAR(150) NOT NULL,
  `дата_создания` DATETIME NOT NULL,
  `id_категории` INT NOT NULL,
  `id_пользователя` INT NOT NULL,
  PRIMARY KEY (`id`),
  INDEX `fk_Вопросы_Категория1_idx` (`id_категории` ASC) VISIBLE,
  INDEX `fk_Вопросы_Пользователь1_idx` (`id_пользователя` ASC) VISIBLE,
  CONSTRAINT `fk_Вопросы_Категория1`
    FOREIGN KEY (`id_категории`)
    REFERENCES `mydb`.`Категория` (`id`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_Вопросы_Пользователь1`
    FOREIGN KEY (`id_пользователя`)
    REFERENCES `mydb`.`Пользователь` (`id`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `mydb`.`Вариант_ответа`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `mydb`.`Вариант_ответа` (
  `id` INT NOT NULL AUTO_INCREMENT,
  `текст_ответа` VARCHAR(45) NOT NULL,
  `изм_учеба` INT NOT NULL,
  `изм_развлечения` INT NOT NULL,
  `изм_здоровье` INT NOT NULL,
  `id_вопроса` INT NOT NULL,
  PRIMARY KEY (`id`),
  INDEX `fk_Вариант_ответа_Вопросы1_idx` (`id_вопроса` ASC) VISIBLE,
  CONSTRAINT `fk_Вариант_ответа_Вопросы1`
    FOREIGN KEY (`id_вопроса`)
    REFERENCES `mydb`.`Вопросы` (`id`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `mydb`.`Логи_авторизации`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `mydb`.`Логи_авторизации` (
  `id` INT NOT NULL AUTO_INCREMENT,
  `дата_события` DATETIME NOT NULL,
  `Пользователь_id` INT NOT NULL,
  PRIMARY KEY (`id`),
  INDEX `fk_Логи_авторизации_Пользователь_idx` (`Пользователь_id` ASC) VISIBLE,
  CONSTRAINT `fk_Логи_авторизации_Пользователь1`
    FOREIGN KEY (`Пользователь_id`)
    REFERENCES `mydb`.`Пользователь` (`id`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `mydb`.`Логи_действий`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `mydb`.`Логи_действий` (
  `id` INT NOT NULL AUTO_INCREMENT,
  `дата_события` DATETIME NOT NULL,
  `наименование_действия` VARCHAR(45) NOT NULL,
  `Пользователь_id` INT NOT NULL,
  PRIMARY KEY (`id`),
  INDEX `fk_Логи_действий_Пользователь1_idx` (`Пользователь_id` ASC) VISIBLE,
  CONSTRAINT `fk_Логи_действий_Пользователь1`
    FOREIGN KEY (`Пользователь_id`)
    REFERENCES `mydb`.`Пользователь` (`id`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


SET SQL_MODE=@OLD_SQL_MODE;
SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS;
SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS;
