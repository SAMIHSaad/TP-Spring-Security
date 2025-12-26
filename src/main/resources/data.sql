INSERT INTO users (username, password, enabled) VALUES ('user', '{bcrypt}$2a$10$8.UnVuG9HHgffUDAlk8qfOuVGkqRkgVKhWzfBcLE5/Ge.X.O.eQ.u', 1);
INSERT INTO users (username, password, enabled) VALUES ('admin', '{bcrypt}$2a$10$8.UnVuG9HHgffUDAlk8qfOuVGkqRkgVKhWzfBcLE5/Ge.X.O.eQ.u', 1);
INSERT INTO users (username, password, enabled) VALUES ('user1', '{bcrypt}$2a$10$8.UnVuG9HHgffUDAlk8qfOuVGkqRkgVKhWzfBcLE5/Ge.X.O.eQ.u', 1);

INSERT INTO authorities (username, authority) VALUES ('user', 'ROLE_USER');
INSERT INTO authorities (username, authority) VALUES ('admin', 'ROLE_USER');
INSERT INTO authorities (username, authority) VALUES ('admin', 'ROLE_ADMIN');
INSERT INTO authorities (username, authority) VALUES ('user1', 'ROLE_USER');

INSERT INTO notes (username, matiere, note) VALUES ('user', 'Java', 15);
INSERT INTO notes (username, matiere, note) VALUES ('user', 'Spring', 18);
INSERT INTO notes (username, matiere, note) VALUES ('admin', 'Architecture', 19);
INSERT INTO notes (username, matiere, note) VALUES ('user1', 'UML', 12);
