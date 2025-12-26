-- Create Database
CREATE DATABASE IF NOT EXISTS gestionsecurite;
USE gestionsecurite;

-- Users
create table if not exists users
(
    username varchar(200) not null primary key,
    password varchar(500) not null,
    enabled boolean not null
);

-- Authorities
create table if not exists authorities
(
    username varchar(200) not null,
    authority varchar(50) not null,
    constraint fk_authorities_users foreign key (username) references users (username),
    constraint username_authority UNIQUE (username, authority)
);

-- Notes
create table if not exists notes
(
    id int PRIMARY KEY AUTO_INCREMENT,
    username varchar(200) not null,
    matiere varchar(50) not null,
    note int,
    constraint fk_note_users foreign key (username) references users (username)
);

-- Insert Data
-- Password is 'password' encoded with BCrypt
INSERT INTO users (username, password, enabled) VALUES ('user', '{bcrypt}$2a$10$8.UnVuG9HHgffUDAlk8qfOuVGkqRkgVKhWzfBcLE5/Ge.X.O.eQ.u', true);
INSERT INTO users (username, password, enabled) VALUES ('admin', '{bcrypt}$2a$10$8.UnVuG9HHgffUDAlk8qfOuVGkqRkgVKhWzfBcLE5/Ge.X.O.eQ.u', true);
INSERT INTO users (username, password, enabled) VALUES ('user1', '{bcrypt}$2a$10$8.UnVuG9HHgffUDAlk8qfOuVGkqRkgVKhWzfBcLE5/Ge.X.O.eQ.u', true);

INSERT INTO authorities (username, authority) VALUES ('user', 'ROLE_USER');
INSERT INTO authorities (username, authority) VALUES ('admin', 'ROLE_USER');
INSERT INTO authorities (username, authority) VALUES ('admin', 'ROLE_ADMIN');
INSERT INTO authorities (username, authority) VALUES ('user1', 'ROLE_USER');

-- Insert Notes (Example Data)
INSERT INTO notes (username, matiere, note) VALUES ('user', 'Java', 15);
INSERT INTO notes (username, matiere, note) VALUES ('user', 'Spring', 18);
INSERT INTO notes (username, matiere, note) VALUES ('admin', 'Architecture', 19);
INSERT INTO notes (username, matiere, note) VALUES ('user1', 'UML', 12);
