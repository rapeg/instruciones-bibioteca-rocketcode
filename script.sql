
CREATE SEQUENCE LIBROS_SEQ START WITH 1 INCREMENT BY 1;

CREATE TABLE libros (
  id_libro NUMBER PRIMARY KEY,
  titulo VARCHAR2(250),
  autor VARCHAR2(200),
  isbn VARCHAR2(50),
  categoria VARCHAR2(100)
);

CREATE SEQUENCE INVENTARIO_SEQ START WITH 1 INCREMENT BY 1;

CREATE TABLE inventario (
  id_inventario NUMBER PRIMARY KEY,
  id_libro NUMBER REFERENCES libros(id_libro),
  cantidad NUMBER
);

CREATE SEQUENCE ESTUDIANTES_SEQ START WITH 1 INCREMENT BY 1;

CREATE TABLE estudiantes (
  id_estudiante NUMBER PRIMARY KEY,
  nombre VARCHAR2(150),
  apellido VARCHAR2(150),
  matricula VARCHAR2(50) UNIQUE
);

CREATE SEQUENCE PRESTAMOS_SEQ START WITH 1 INCREMENT BY 1;

CREATE TABLE prestamos (
  id_prestamo NUMBER PRIMARY KEY,
  id_estudiante NUMBER REFERENCES estudiantes(id_estudiante),
  id_libro NUMBER REFERENCES libros(id_libro),
  fecha_prestamo DATE,
  fecha_devolucion DATE,
  estado VARCHAR2(30)
);


