CREATE DATABASE kurs;
GO

USE kurs;
GO

-- 🔐 Роли
CREATE TABLE Roles (
    RoleID INT PRIMARY KEY IDENTITY(1,1),
    RoleName VARCHAR(30) NOT NULL UNIQUE
);

-- 👤 Пользователи
CREATE TABLE Users (
    UserID INT PRIMARY KEY IDENTITY(1,1),
    LastName VARCHAR(50) NOT NULL,
    FirstName VARCHAR(50) NOT NULL,
    MiddleName VARCHAR(50) NULL,
    Email VARCHAR(100) NOT NULL UNIQUE,
    Phone VARCHAR(20),
    Login VARCHAR(50) NOT NULL UNIQUE,
    PasswordHash VARCHAR(255) NOT NULL,
    RoleID INT NOT NULL,
    RegistrationDate DATETIME DEFAULT GETDATE(),
    IsActive BIT DEFAULT 1,

    CONSTRAINT FK_Users_Roles FOREIGN KEY (RoleID) REFERENCES Roles(RoleID)
);

-- 📂 Категории
CREATE TABLE Categories (
    CategoryID INT PRIMARY KEY IDENTITY(1,1),
    CategoryName VARCHAR(50) NOT NULL UNIQUE
);

-- 🎸 Инструменты
CREATE TABLE Instruments (
    InstrumentID INT PRIMARY KEY IDENTITY(1,1),
    Name VARCHAR(100) NOT NULL,
    Description TEXT,
    PricePerDay DECIMAL(10,2) NOT NULL CHECK (PricePerDay > 0),
    CategoryID INT,
    CreatedBy INT,

    CONSTRAINT FK_Instruments_Categories FOREIGN KEY (CategoryID) REFERENCES Categories(CategoryID),
    CONSTRAINT FK_Instruments_Users FOREIGN KEY (CreatedBy) REFERENCES Users(UserID)
);

-- 📊 Статусы заявок
CREATE TABLE Statuses (
    StatusID INT PRIMARY KEY IDENTITY(1,1),
    StatusName VARCHAR(30) NOT NULL UNIQUE
);

-- 📄 Заявки
CREATE TABLE Requests (
    RequestID INT PRIMARY KEY IDENTITY(1,1),
    UserID INT NOT NULL,
    InstrumentID INT NOT NULL,
    StartDate DATE NOT NULL,
    EndDate DATE NOT NULL,
    StatusID INT,
    CreatedAt DATETIME DEFAULT GETDATE(),

    CONSTRAINT FK_Requests_Users FOREIGN KEY (UserID) REFERENCES Users(UserID),
    CONSTRAINT FK_Requests_Instruments FOREIGN KEY (InstrumentID) REFERENCES Instruments(InstrumentID),
    CONSTRAINT FK_Requests_Statuses FOREIGN KEY (StatusID) REFERENCES Statuses(StatusID),
    CONSTRAINT CHK_Dates CHECK (EndDate >= StartDate)
);

-- 💸 Штрафы
CREATE TABLE Fines (
    FineID INT PRIMARY KEY IDENTITY(1,1),
    RequestID INT NOT NULL,
    DaysLate INT CHECK (DaysLate >= 0),
    Amount DECIMAL(10,2) CHECK (Amount > 0),
    AccrualDate DATETIME DEFAULT GETDATE(),
    IsPaid BIT DEFAULT 0,

    CONSTRAINT FK_Fines_Requests FOREIGN KEY (RequestID) REFERENCES Requests(RequestID)
);

-- 🔔 Уведомления
CREATE TABLE Notifications (
    NotificationID INT PRIMARY KEY IDENTITY(1,1),
    UserID INT NOT NULL,
    RequestID INT NULL,
    Message TEXT NOT NULL,
    CreatedAt DATETIME DEFAULT GETDATE(),
    IsRead BIT DEFAULT 0,

    CONSTRAINT FK_Notifications_Users FOREIGN KEY (UserID) REFERENCES Users(UserID),
    CONSTRAINT FK_Notifications_Requests FOREIGN KEY (RequestID) REFERENCES Requests(RequestID)
);
-- Роли
INSERT INTO Roles (RoleName) VALUES ('Admin'), ('User');

-- Статусы
INSERT INTO Statuses (StatusName) 
VALUES ('Создана'), ('Подтверждена'), ('Завершена'), ('Отменена');

-- Категории
INSERT INTO Categories (CategoryName) 
VALUES ('Гитары'), ('Клавишные'), ('Ударные');

INSERT INTO Instruments (Name, Description, PricePerDay, CategoryID, CreatedBy)
VALUES 
('Гитара Yamaha', 'Акустическая гитара', 500, 1, 1),
('Пианино Casio', 'Цифровое пианино', 1000, 2, 1);

INSERT INTO Users (LastName, FirstName, Email, Login, PasswordHash, RoleID)
VALUES ('Иванов', 'Иван', 'test@test.com', 'test', '12345678', 1);

INSERT INTO Categories (CategoryName)
VALUES ('Гитары'), ('Клавишные');

INSERT INTO Users (LastName, FirstName, Email, Login, PasswordHash, RoleID)
VALUES ('Иванов', 'Иван', 'test@test1.com', 'test1', '12345678', 2);
SELECT * FROM Requests
SELECT Email, RoleID FROM Users
SELECT * FROM Instruments
SELECT * FROM Users
DELETE FROM users WHERE UserID = 5;

ALTER TABLE Requests
DROP CONSTRAINT FK_Requests_Users;

ALTER TABLE Requests
ADD CONSTRAINT FK_Requests_Users
FOREIGN KEY (UserId)
REFERENCES Users(UserId)
ON DELETE CASCADE;

ALTER TABLE Notifications
DROP CONSTRAINT FK_Notifications_Users;

ALTER TABLE Notifications
ADD CONSTRAINT FK_Notifications_Users
FOREIGN KEY (UserId)
REFERENCES Users(UserId)
ON DELETE CASCADE;

ALTER TABLE Instruments
ADD Quantity INT NOT NULL DEFAULT 1;

UPDATE Instruments
SET Quantity = 5
WHERE InstrumentId = 2;

UPDATE Instruments
SET Quantity = 3
WHERE InstrumentId = 3;