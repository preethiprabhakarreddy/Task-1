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
-- Table `mydb`.`Categeories`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `mydb`.`Categeories` (
  `Category_ID` INT NOT NULL,
  `Category_Name` VARCHAR(45) NOT NULL,
  PRIMARY KEY (`Category_ID`))
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `mydb`.`Books`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `mydb`.`Books` (
  `Book_ID` INT NOT NULL,
  `Title` VARCHAR(45) NULL,
  `ISBN` VARCHAR(45) NULL,
  `Publication_year` INT NULL,
  `Categeories_Category_ID` INT NOT NULL,
  PRIMARY KEY (`Book_ID`),
  INDEX `fk_Books_Categeories1_idx` (`Categeories_Category_ID` ASC) VISIBLE,
  CONSTRAINT `fk_Books_Categeories1`
    FOREIGN KEY (`Categeories_Category_ID`)
    REFERENCES `mydb`.`Categeories` (`Category_ID`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `mydb`.`Students`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `mydb`.`Students` (
  `Student_ID` INT NOT NULL,
  `Student_Name` VARCHAR(45) NULL,
  `Email` VARCHAR(45) NULL,
  PRIMARY KEY (`Student_ID`))
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `mydb`.`Issued_Books`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `mydb`.`Issued_Books` (
  `Issue_ID` INT NOT NULL,
  `Student_ID` INT NULL,
  `Book_ID` INT NULL,
  `Issued_date` DATE NULL,
  `Due_date` DATE NULL,
  PRIMARY KEY (`Issue_ID`),
  INDEX `FK_Student_ID_idx` (`Student_ID` ASC) VISIBLE,
  INDEX `FK_Book_ID_idx` (`Book_ID` ASC) VISIBLE,
  CONSTRAINT `FK_Student_ID`
    FOREIGN KEY (`Student_ID`)
    REFERENCES `mydb`.`Students` (`Student_ID`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `FK_Book_ID`
    FOREIGN KEY (`Book_ID`)
    REFERENCES `mydb`.`Books` (`Book_ID`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


SET SQL_MODE=@OLD_SQL_MODE;
SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS;
SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS;
