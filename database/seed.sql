-- GymTrack | MySQL 8.4 | Seleccionar la base al conectar.
-- Ejecutar en una sola sesión, sin --force. Ante un error, hacer ROLLBACK.
-- Conserva las filas existentes y agrega las asociaciones que falten.
SET NAMES utf8mb4 COLLATE utf8mb4_0900_ai_ci;

SET @gt_permisos = '["EJERCICIO_VER","EJERCICIO_GESTIONAR","GRUPO_MUSCULAR_VER","GRUPO_MUSCULAR_GESTIONAR","PERMISO_VER","PERMISO_GESTIONAR","ROL_VER","ROL_GESTIONAR","USUARIO_VER","USUARIO_GESTIONAR"]';
SET @gt_catalogo = '[
  {"nombre":"Press de banca con barra","grupos":["Pectorales","Tríceps","Hombros"]},
  {"nombre":"Press de banca con mancuernas","grupos":["Pectorales","Tríceps","Hombros"]},
  {"nombre":"Press inclinado con barra","grupos":["Pectorales","Tríceps","Hombros"]},
  {"nombre":"Press inclinado con mancuernas","grupos":["Pectorales","Tríceps","Hombros"]},
  {"nombre":"Press declinado con barra","grupos":["Pectorales","Tríceps","Hombros"]},
  {"nombre":"Press de pecho en máquina","grupos":["Pectorales","Tríceps","Hombros"]},
  {"nombre":"Flexiones de brazos","grupos":["Pectorales","Tríceps","Hombros"]},
  {"nombre":"Fondos en paralelas con inclinación","grupos":["Pectorales","Tríceps","Hombros"]},
  {"nombre":"Aperturas con mancuernas","grupos":["Pectorales"]},
  {"nombre":"Cruces de poleas","grupos":["Pectorales"]},
  {"nombre":"Aperturas en máquina","grupos":["Pectorales"]},
  {"nombre":"Dominadas pronas","grupos":["Dorsales","Bíceps"]},
  {"nombre":"Dominadas supinas","grupos":["Dorsales","Bíceps"]},
  {"nombre":"Dominadas asistidas","grupos":["Dorsales","Bíceps"]},
  {"nombre":"Jalón al pecho","grupos":["Dorsales","Bíceps"]},
  {"nombre":"Jalón con agarre neutro","grupos":["Dorsales","Bíceps"]},
  {"nombre":"Pullover en polea","grupos":["Dorsales"]},
  {"nombre":"Pullover con mancuerna","grupos":["Dorsales"]},
  {"nombre":"Remo con barra","grupos":["Espalda media","Dorsales","Bíceps"]},
  {"nombre":"Remo unilateral con mancuerna","grupos":["Espalda media","Dorsales","Bíceps"]},
  {"nombre":"Remo sentado en polea","grupos":["Espalda media","Dorsales","Bíceps"]},
  {"nombre":"Remo en barra T","grupos":["Espalda media","Dorsales","Bíceps"]},
  {"nombre":"Remo invertido","grupos":["Espalda media","Dorsales","Bíceps"]},
  {"nombre":"Remo con apoyo de pecho","grupos":["Espalda media","Dorsales","Bíceps"]},
  {"nombre":"Encogimientos con barra","grupos":["Trapecios"]},
  {"nombre":"Encogimientos con mancuernas","grupos":["Trapecios"]},
  {"nombre":"Press militar con barra","grupos":["Hombros","Tríceps"]},
  {"nombre":"Press de hombros con mancuernas","grupos":["Hombros","Tríceps"]},
  {"nombre":"Press Arnold","grupos":["Hombros","Tríceps"]},
  {"nombre":"Press de hombros en máquina","grupos":["Hombros","Tríceps"]},
  {"nombre":"Elevaciones laterales con mancuernas","grupos":["Hombros"]},
  {"nombre":"Elevaciones laterales en polea","grupos":["Hombros"]},
  {"nombre":"Elevaciones frontales con disco","grupos":["Hombros"]},
  {"nombre":"Face pull","grupos":["Hombros","Espalda media","Trapecios"]},
  {"nombre":"Aperturas inversas en máquina","grupos":["Hombros","Espalda media","Trapecios"]},
  {"nombre":"Pájaros con mancuernas","grupos":["Hombros","Espalda media","Trapecios"]},
  {"nombre":"Curl con barra","grupos":["Bíceps"]},
  {"nombre":"Curl con barra Z","grupos":["Bíceps"]},
  {"nombre":"Curl alterno con mancuernas","grupos":["Bíceps"]},
  {"nombre":"Curl predicador","grupos":["Bíceps"]},
  {"nombre":"Curl inclinado","grupos":["Bíceps"]},
  {"nombre":"Curl concentrado","grupos":["Bíceps"]},
  {"nombre":"Curl en polea baja","grupos":["Bíceps"]},
  {"nombre":"Curl inverso","grupos":["Antebrazos","Bíceps"]},
  {"nombre":"Curl martillo","grupos":["Antebrazos","Bíceps"]},
  {"nombre":"Flexión de muñecas con barra","grupos":["Antebrazos"]},
  {"nombre":"Extensión de muñecas con barra","grupos":["Antebrazos"]},
  {"nombre":"Extensión en polea con cuerda","grupos":["Tríceps"]},
  {"nombre":"Extensión en polea con barra","grupos":["Tríceps"]},
  {"nombre":"Press francés con barra Z","grupos":["Tríceps"]},
  {"nombre":"Patada de tríceps","grupos":["Tríceps"]},
  {"nombre":"Extensión por encima de la cabeza con mancuerna","grupos":["Tríceps"]},
  {"nombre":"Press de banca con agarre cerrado","grupos":["Tríceps","Pectorales","Hombros"]},
  {"nombre":"Flexiones diamante","grupos":["Tríceps","Pectorales","Hombros"]},
  {"nombre":"Sentadilla trasera","grupos":["Cuádriceps","Glúteos"]},
  {"nombre":"Sentadilla frontal","grupos":["Cuádriceps","Glúteos"]},
  {"nombre":"Sentadilla goblet","grupos":["Cuádriceps","Glúteos"]},
  {"nombre":"Sentadilla búlgara","grupos":["Cuádriceps","Glúteos"]},
  {"nombre":"Sentadilla hack","grupos":["Cuádriceps","Glúteos"]},
  {"nombre":"Prensa inclinada","grupos":["Cuádriceps","Glúteos"]},
  {"nombre":"Prensa horizontal","grupos":["Cuádriceps","Glúteos"]},
  {"nombre":"Zancadas caminando","grupos":["Cuádriceps","Glúteos"]},
  {"nombre":"Zancada inversa","grupos":["Cuádriceps","Glúteos"]},
  {"nombre":"Subida al banco","grupos":["Cuádriceps","Glúteos"]},
  {"nombre":"Extensión de rodillas en máquina","grupos":["Cuádriceps"]},
  {"nombre":"Sentadilla isométrica en pared","grupos":["Cuádriceps"]},
  {"nombre":"Peso muerto rumano con barra","grupos":["Isquiotibiales","Glúteos","Lumbares"]},
  {"nombre":"Peso muerto rumano con mancuernas","grupos":["Isquiotibiales","Glúteos","Lumbares"]},
  {"nombre":"Buenos días con barra","grupos":["Isquiotibiales","Glúteos","Lumbares"]},
  {"nombre":"Curl femoral sentado","grupos":["Isquiotibiales"]},
  {"nombre":"Curl femoral tumbado","grupos":["Isquiotibiales"]},
  {"nombre":"Curl femoral de pie","grupos":["Isquiotibiales"]},
  {"nombre":"Curl nórdico","grupos":["Isquiotibiales"]},
  {"nombre":"Hip thrust con barra","grupos":["Glúteos","Isquiotibiales"]},
  {"nombre":"Puente de glúteos","grupos":["Glúteos","Isquiotibiales"]},
  {"nombre":"Puente de glúteos unilateral","grupos":["Glúteos","Isquiotibiales"]},
  {"nombre":"Pull through en polea","grupos":["Glúteos","Isquiotibiales"]},
  {"nombre":"Patada de glúteo en polea","grupos":["Glúteos"]},
  {"nombre":"Extensión de cadera en máquina","grupos":["Glúteos"]},
  {"nombre":"Peso muerto convencional","grupos":["Glúteos","Isquiotibiales","Lumbares","Cuádriceps"]},
  {"nombre":"Peso muerto con barra hexagonal","grupos":["Glúteos","Isquiotibiales","Lumbares","Cuádriceps"]},
  {"nombre":"Sentadilla sumo","grupos":["Aductores","Glúteos","Cuádriceps"]},
  {"nombre":"Zancada lateral","grupos":["Aductores","Glúteos","Cuádriceps"]},
  {"nombre":"Aducción en máquina","grupos":["Aductores"]},
  {"nombre":"Aducción de cadera en polea","grupos":["Aductores"]},
  {"nombre":"Abducción en máquina","grupos":["Abductores","Glúteos"]},
  {"nombre":"Abducción en polea","grupos":["Abductores","Glúteos"]},
  {"nombre":"Caminata lateral con banda","grupos":["Abductores","Glúteos"]},
  {"nombre":"Elevación de talones de pie","grupos":["Pantorrillas"]},
  {"nombre":"Elevación de talones sentado","grupos":["Pantorrillas"]},
  {"nombre":"Elevación de talones en prensa","grupos":["Pantorrillas"]},
  {"nombre":"Elevación de talón unilateral","grupos":["Pantorrillas"]},
  {"nombre":"Extensiones de espalda en banco","grupos":["Lumbares","Glúteos","Isquiotibiales"]},
  {"nombre":"Superman","grupos":["Lumbares","Glúteos","Isquiotibiales"]},
  {"nombre":"Plancha frontal","grupos":["Abdominales"]},
  {"nombre":"Crunch en suelo","grupos":["Abdominales"]},
  {"nombre":"Crunch en polea","grupos":["Abdominales"]},
  {"nombre":"Crunch inverso","grupos":["Abdominales"]},
  {"nombre":"Rueda abdominal","grupos":["Abdominales"]},
  {"nombre":"Dead bug","grupos":["Abdominales"]},
  {"nombre":"Hollow hold","grupos":["Abdominales"]},
  {"nombre":"Plancha lateral","grupos":["Oblicuos","Abdominales"]},
  {"nombre":"Press Pallof","grupos":["Oblicuos","Abdominales"]},
  {"nombre":"Giro ruso","grupos":["Oblicuos","Abdominales"]},
  {"nombre":"Leñador en polea","grupos":["Oblicuos","Abdominales"]},
  {"nombre":"Crunch bicicleta","grupos":["Oblicuos","Abdominales"]}
]';

START TRANSACTION;

INSERT INTO roles (nombre, fecha_creacion, fecha_actualizacion)
SELECT s.nombre, NOW(6), NOW(6)
FROM (SELECT 'ADMIN' AS nombre UNION ALL SELECT 'USUARIO') s
WHERE NOT EXISTS (SELECT 1 FROM roles r WHERE r.nombre = s.nombre);

INSERT INTO permisos (permiso, fecha_creacion, fecha_actualizacion)
SELECT s.permiso, NOW(6), NOW(6)
FROM JSON_TABLE(@gt_permisos, '$[*]' COLUMNS (permiso VARCHAR(50) PATH '$')) s
WHERE NOT EXISTS (SELECT 1 FROM permisos p WHERE p.permiso = s.permiso);

-- ADMIN recibe solo los permisos enumerados en este archivo.
INSERT INTO roles_permisos (rol_id, permiso_id)
SELECT r.id, p.id
FROM roles r
CROSS JOIN JSON_TABLE(@gt_permisos, '$[*]' COLUMNS (permiso VARCHAR(50) PATH '$')) s
JOIN permisos p ON p.permiso = s.permiso
WHERE (r.nombre = 'ADMIN' OR
       (r.nombre = 'USUARIO' AND p.permiso IN ('EJERCICIO_VER', 'GRUPO_MUSCULAR_VER')))
  AND NOT EXISTS (SELECT 1 FROM roles_permisos rp
                  WHERE rp.rol_id = r.id AND rp.permiso_id = p.id);

INSERT INTO grupo_musculares (nombre, fecha_creacion, fecha_actualizacion)
SELECT DISTINCT s.grupo, NOW(6), NOW(6)
FROM JSON_TABLE(@gt_catalogo, '$[*].grupos[*]' COLUMNS (grupo VARCHAR(50) PATH '$')) s
WHERE NOT EXISTS (SELECT 1 FROM grupo_musculares g WHERE g.nombre = s.grupo);

INSERT INTO ejercicios (nombre, fecha_creacion, fecha_actualizacion)
SELECT s.nombre, NOW(6), NOW(6)
FROM JSON_TABLE(@gt_catalogo, '$[*]' COLUMNS (nombre VARCHAR(100) PATH '$.nombre')) s
WHERE NOT EXISTS (SELECT 1 FROM ejercicios e WHERE e.nombre = s.nombre);

INSERT INTO ejercicios_grupos_musculares (ejercicio_id, grupo_muscular_id)
SELECT e.id, g.id
FROM JSON_TABLE(@gt_catalogo, '$[*]' COLUMNS (
    nombre VARCHAR(100) PATH '$.nombre',
    NESTED PATH '$.grupos[*]' COLUMNS (grupo VARCHAR(50) PATH '$')
)) s
JOIN ejercicios e ON e.nombre = s.nombre
JOIN grupo_musculares g ON g.nombre = s.grupo
WHERE NOT EXISTS (SELECT 1 FROM ejercicios_grupos_musculares eg
                  WHERE eg.ejercicio_id = e.id AND eg.grupo_muscular_id = g.id);

COMMIT;
