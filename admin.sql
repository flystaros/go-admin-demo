CREATE TABLE IF NOT EXISTS goadmin_menu (
  id integer PRIMARY KEY AUTOINCREMENT,
  parent_id integer NOT NULL DEFAULT 0,
  type integer NOT NULL DEFAULT 0,
  "order" integer NOT NULL DEFAULT 0,
  title text NOT NULL,
  icon text NOT NULL,
  uri text NOT NULL DEFAULT '',
  header text DEFAULT NULL,
  plugin_name text NOT NULL DEFAULT '',
  uuid text DEFAULT NULL,
  created_at timestamp DEFAULT CURRENT_TIMESTAMP,
  updated_at timestamp DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO goadmin_menu (id, parent_id, type, "order", title, icon, uri, plugin_name, header)
VALUES
	(1,0,1,2,'Admin','fa-tasks','','',NULL),
	(2,1,1,2,'Users','fa-users','/info/manager','',NULL),
	(3,1,1,3,'Roles','fa-user','/info/roles','',NULL),
	(4,1,1,4,'Permission','fa-ban','/info/permission','',NULL),
	(5,1,1,5,'Menu','fa-bars','/menu','',NULL),
	(6,1,1,6,'Operation log','fa-history','/info/op','',NULL),
	(7,0,1,1,'Dashboard','fa-bar-chart','/','',NULL),
    (8,0,1,8,'Products','fa-shopping-cart','/info/products','',NULL);

CREATE TABLE IF NOT EXISTS goadmin_operation_log (
  id integer PRIMARY KEY AUTOINCREMENT,
  user_id integer NOT NULL,
  path text NOT NULL,
  method text NOT NULL,
  ip text NOT NULL,
  input text NOT NULL,
  created_at timestamp DEFAULT CURRENT_TIMESTAMP,
  updated_at timestamp DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS goadmin_site (
  id integer PRIMARY KEY AUTOINCREMENT,
  "key" text DEFAULT NULL,
  value text,
  description text DEFAULT NULL,
  state integer NOT NULL DEFAULT 0,
  created_at timestamp DEFAULT CURRENT_TIMESTAMP,
  updated_at timestamp DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS goadmin_permissions (
  id integer PRIMARY KEY AUTOINCREMENT,
  name text NOT NULL,
  slug text NOT NULL,
  http_method text DEFAULT NULL,
  http_path text NOT NULL,
  created_at timestamp DEFAULT CURRENT_TIMESTAMP,
  updated_at timestamp DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO goadmin_permissions (id, name, slug, http_method, http_path)
VALUES
	(1,'All permission','*','','*'),
	(2,'Dashboard','dashboard','GET,PUT,POST,DELETE','/');

CREATE TABLE IF NOT EXISTS goadmin_role_menu (
  role_id integer NOT NULL,
  menu_id integer NOT NULL,
  created_at timestamp DEFAULT CURRENT_TIMESTAMP,
  updated_at timestamp DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO goadmin_role_menu (role_id, menu_id)
VALUES
	(1,1),
	(1,7),
	(2,7),
	(1,8),
	(2,8);

CREATE TABLE IF NOT EXISTS goadmin_role_permissions (
  role_id integer NOT NULL,
  permission_id integer NOT NULL,
  created_at timestamp DEFAULT CURRENT_TIMESTAMP,
  updated_at timestamp DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO goadmin_role_permissions (role_id, permission_id)
VALUES
	(1,1),
	(1,2),
	(2,2);

CREATE TABLE IF NOT EXISTS goadmin_role_users (
  role_id integer NOT NULL,
  user_id integer NOT NULL,
  created_at timestamp DEFAULT CURRENT_TIMESTAMP,
  updated_at timestamp DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO goadmin_role_users (role_id, user_id)
VALUES
	(1,1),
	(2,2);

CREATE TABLE IF NOT EXISTS goadmin_roles (
  id integer PRIMARY KEY AUTOINCREMENT,
  name text NOT NULL,
  slug text NOT NULL,
  created_at timestamp DEFAULT CURRENT_TIMESTAMP,
  updated_at timestamp DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO goadmin_roles (id, name, slug)
VALUES
	(1,'Administrator','administrator'),
	(2,'Operator','operator');

CREATE TABLE IF NOT EXISTS goadmin_session (
  id integer PRIMARY KEY AUTOINCREMENT,
  sid text NOT NULL DEFAULT '',
  "values" text NOT NULL DEFAULT '',
  created_at timestamp DEFAULT CURRENT_TIMESTAMP,
  updated_at timestamp DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS goadmin_user_permissions (
  user_id integer NOT NULL,
  permission_id integer NOT NULL,
  created_at timestamp DEFAULT CURRENT_TIMESTAMP,
  updated_at timestamp DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO goadmin_user_permissions (user_id, permission_id)
VALUES
	(1,1),
	(2,2);

CREATE TABLE IF NOT EXISTS goadmin_users (
  id integer PRIMARY KEY AUTOINCREMENT,
  username text NOT NULL,
  password text NOT NULL DEFAULT '',
  name text NOT NULL,
  avatar text DEFAULT NULL,
  remember_token text DEFAULT NULL,
  created_at timestamp DEFAULT CURRENT_TIMESTAMP,
  updated_at timestamp DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO goadmin_users (id, username, password, name, avatar, remember_token)
VALUES
	(1,'admin','$2a$10$U3F/NSaf2kaVbyXTBp7ppOn0jZFyRqXRnYXB.AMioCjXl3Ciaj4oy','admin','','tlNcBVK9AvfYH7WEnwB1RKvocJu8FfRy4um3DJtwdHuJy0dwFsLOgAc0xUfh'),
	(2,'operator','$2a$10$rVqkOzHjN2MdlEprRflb1eGP0oZXuSrbJLOmJagFsCd81YZm0bsh.','Operator','',NULL);

CREATE TABLE IF NOT EXISTS products (
    id integer PRIMARY KEY AUTOINCREMENT,
    name text NOT NULL,
    price real NOT NULL DEFAULT 0.0,
    description text,
    created_at timestamp DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO products (name, price, description) VALUES
('Example Laptop', 1200.00, 'A high-end laptop'),
('Wireless Mouse', 25.50, 'Ergonomic wireless mouse');
