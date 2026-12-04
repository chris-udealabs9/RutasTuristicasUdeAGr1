-- ================================================================
-- PROYECTO: API Rutas Turísticas - Universidad de Antioquia
-- ARCHIVO: 02_DML_Datos_Demostracion.sql
-- OBJETIVO: cargar países, ciudades y rutas turísticas de demostración.
-- EJECUCIÓN: conectado a rutasturisticas, después del DDL.
--
-- Los datos son de demostración. Las coordenadas de ciudades y paradas
-- son aproximadas y sirven para visualizar los puntos en el mapa.
-- ================================================================

BEGIN;

-- 1. TIPOS DE RUTA
INSERT INTO public.tipo (nombre)
VALUES
    ('Fluvial'),
    ('Cultural'),
    ('Histórica'),
    ('Patrimonial'),
    ('Costera'),
    ('Arquitectónica'),
    ('Urbana'),
    ('Natural')
ON CONFLICT (nombre) DO NOTHING;

-- 2. PAÍSES
INSERT INTO public.pais (nombre, codigoalfa2)
VALUES
    ('España', 'ES'),
    ('Colombia', 'CO'),
    ('México', 'MX'),
    ('Perú', 'PE'),
    ('Egipto', 'EG'),
    ('Japón', 'JP'),
    ('Estados Unidos', 'US'),
    ('Francia', 'FR'),
    ('Italia', 'IT'),
    ('Brasil', 'BR'),
    ('Chile', 'CL'),
    ('Reino Unido', 'GB'),
    ('Países Bajos', 'NL'),
    ('Portugal', 'PT')
ON CONFLICT (nombre) DO NOTHING;

-- 3. CIUDADES
-- Longitud y latitud corresponden a ubicaciones centrales aproximadas.
INSERT INTO public.ciudad (nombre, idpais, longitud, latitud)
SELECT datos.nombre, pais.id, datos.longitud, datos.latitud
FROM (VALUES
    ('Barcelona', 'España', 2.1686, 41.3874),
    ('Bogotá', 'Colombia', -74.0721, 4.711),
    ('Cancún', 'México', -86.8515, 21.1619),
    ('Ciudad de México', 'México', -99.1332, 19.4326),
    ('Cusco', 'Perú', -71.9675, -13.5319),
    ('El Cairo', 'Egipto', 31.2357, 30.0444),
    ('Kioto', 'Japón', 135.7681, 35.0116),
    ('Madrid', 'España', -3.7038, 40.4168),
    ('Medellín', 'Colombia', -75.5812, 6.2442),
    ('Nueva York', 'Estados Unidos', -74.006, 40.7128),
    ('París', 'Francia', 2.3522, 48.8566),
    ('Roma', 'Italia', 12.4964, 41.9028),
    ('Tokio', 'Japón', 139.6503, 35.6762),
    ('Venecia', 'Italia', 12.3155, 45.4408),
    ('Cartagena', 'Colombia', -75.5144, 10.391),
    ('Cali', 'Colombia', -76.5325, 3.4516),
    ('Río de Janeiro', 'Brasil', -43.1964, -22.9068),
    ('São Paulo', 'Brasil', -46.6333, -23.5505),
    ('Brasilia', 'Brasil', -47.8825, -15.7942),
    ('Salvador', 'Brasil', -38.5014, -12.9777),
    ('Santiago', 'Chile', -70.6693, -33.4489),
    ('Valparaíso', 'Chile', -71.6127, -33.0472),
    ('Viña del Mar', 'Chile', -71.5518, -33.0245),
    ('Guadalajara', 'México', -103.3496, 20.6597),
    ('Oaxaca', 'México', -96.7266, 17.0732),
    ('Washington D. C.', 'Estados Unidos', -77.0369, 38.9072),
    ('Los Ángeles', 'Estados Unidos', -118.2437, 34.0522),
    ('San Francisco', 'Estados Unidos', -122.4194, 37.7749),
    ('Londres', 'Reino Unido', -0.1276, 51.5072),
    ('Ámsterdam', 'Países Bajos', 4.9041, 52.3676),
    ('Lisboa', 'Portugal', -9.1393, 38.7223)
) AS datos(nombre, nombre_pais, longitud, latitud)
INNER JOIN public.pais AS pais ON pais.nombre = datos.nombre_pais
ON CONFLICT (idpais, nombre) DO NOTHING;

-- 4. RUTA FLUVIAL DE PARÍS QUE APARECE EN LA REFERENCIA DEL EXAMEN
INSERT INTO public.ruta (nombre, idciudad, idtipo, descripcion)
SELECT datos.nombre, ciudad.id, tipo.id, datos.descripcion
FROM (VALUES ('Crucero Histórico por el Sena', 'París', 'Francia', 'Fluvial',
       'Recorrido turístico fluvial por el río Sena, en París.'))
AS datos(nombre, nombre_ciudad, nombre_pais, nombre_tipo, descripcion)
INNER JOIN public.ciudad AS ciudad ON ciudad.nombre = datos.nombre_ciudad
INNER JOIN public.pais AS pais ON pais.id = ciudad.idpais AND pais.nombre = datos.nombre_pais
INNER JOIN public.tipo AS tipo ON tipo.nombre = datos.nombre_tipo
ON CONFLICT (idciudad, nombre) DO NOTHING;

-- 5. RUTAS TURÍSTICAS DE LAS CIUDADES SOLICITADAS
INSERT INTO public.ruta (nombre, idciudad, idtipo, descripcion)
SELECT datos.nombre_ruta, ciudad.id, tipo.id, datos.descripcion
FROM (VALUES
    ('Medellín', 'Colombia', 'Centro Histórico y Arte Urbano', 'Cultural', 'Recorrido peatonal por el centro de Medellín, sus espacios públicos y referentes artísticos.'),
    ('Bogotá', 'Colombia', 'Centro Histórico de Bogotá', 'Histórica', 'Ruta por La Candelaria y los principales espacios históricos del centro de Bogotá.'),
    ('Cartagena', 'Colombia', 'Ciudad Amurallada y Fortificaciones', 'Patrimonial', 'Recorrido por plazas, arquitectura colonial y fortificaciones del centro histórico de Cartagena.'),
    ('Cali', 'Colombia', 'Centro Cultural de Cali', 'Cultural', 'Ruta por espacios emblemáticos del centro y el corredor cultural del río Cali.'),
    ('Río de Janeiro', 'Brasil', 'Miradores y Playas de Río', 'Costera', 'Recorrido por la costa de la zona sur, desde Arpoador hasta Copacabana.'),
    ('São Paulo', 'Brasil', 'Centro Histórico Paulista', 'Histórica', 'Ruta a pie por plazas, templos y edificios históricos del centro de São Paulo.'),
    ('Brasilia', 'Brasil', 'Eje Monumental de Brasilia', 'Arquitectónica', 'Recorrido por edificios cívicos y arquitectónicos del Eje Monumental.'),
    ('Salvador', 'Brasil', 'Pelourinho y Centro Histórico', 'Patrimonial', 'Ruta por el conjunto histórico de Pelourinho y el antiguo centro portuario de Salvador.'),
    ('Santiago', 'Chile', 'Centro Cívico y Cerro Santa Lucía', 'Histórica', 'Recorrido por el centro histórico, el núcleo cívico y un mirador urbano de Santiago.'),
    ('Valparaíso', 'Chile', 'Cerros Patrimoniales', 'Patrimonial', 'Ruta por plazas, ascensores y miradores de los cerros históricos de Valparaíso.'),
    ('Viña del Mar', 'Chile', 'Costanera y Jardines', 'Costera', 'Recorrido por hitos costeros, jardines y edificios patrimoniales de Viña del Mar.'),
    ('Ciudad de México', 'México', 'Corazón Histórico de México', 'Histórica', 'Ruta por los principales espacios históricos y culturales del Centro Histórico capitalino.'),
    ('Cancún', 'México', 'Playas y Zona Arqueológica', 'Costera', 'Ruta por puntos de interés de la zona hotelera de Cancún y su patrimonio maya.'),
    ('Guadalajara', 'México', 'Centro Histórico Tapatío', 'Cultural', 'Recorrido por plazas, templos y edificios históricos del centro de Guadalajara.'),
    ('Oaxaca', 'México', 'Centro Histórico y Tradiciones', 'Cultural', 'Ruta por plazas, mercados y arquitectura tradicional de Oaxaca de Juárez.'),
    ('Nueva York', 'Estados Unidos', 'Iconos de Manhattan', 'Urbana', 'Ruta por algunos de los lugares más conocidos del Midtown y el extremo sur de Central Park.'),
    ('Washington D. C.', 'Estados Unidos', 'Monumentos del National Mall', 'Histórica', 'Recorrido por monumentos y espacios cívicos del eje monumental de Washington D. C.'),
    ('Los Ángeles', 'Estados Unidos', 'Paseo por Hollywood', 'Urbana', 'Ruta por teatros, espacios de entretenimiento y lugares emblemáticos de Hollywood.'),
    ('San Francisco', 'Estados Unidos', 'Embarcadero y Bahía', 'Costera', 'Recorrido costero por el frente marítimo y algunos lugares emblemáticos de San Francisco.'),
    ('Madrid', 'España', 'Madrid de los Austrias', 'Histórica', 'Ruta por plazas y monumentos del Madrid histórico.'),
    ('Barcelona', 'España', 'Modernismo y Barrio Gótico', 'Arquitectónica', 'Recorrido por ejemplos de arquitectura modernista y espacios del centro de Barcelona.'),
    ('Roma', 'Italia', 'Roma Imperial y Barroca', 'Histórica', 'Ruta por monumentos de la Roma antigua y plazas del centro histórico.'),
    ('Venecia', 'Italia', 'Canales y Plazas de Venecia', 'Fluvial', 'Ruta por plazas, edificios históricos y canales del centro de Venecia.'),
    ('Londres', 'Reino Unido', 'Westminster y Londres Real', 'Histórica', 'Recorrido por los principales hitos cívicos y reales del centro de Londres.'),
    ('Ámsterdam', 'Países Bajos', 'Canales y Patrimonio', 'Cultural', 'Ruta por plazas, canales y espacios culturales del centro de Ámsterdam.'),
    ('Lisboa', 'Portugal', 'Colinas y Centro Histórico', 'Histórica', 'Recorrido por plazas, calles peatonales y miradores del centro histórico de Lisboa.')
) AS datos(nombre_ciudad, nombre_pais, nombre_ruta, nombre_tipo, descripcion)
INNER JOIN public.ciudad AS ciudad ON ciudad.nombre = datos.nombre_ciudad
INNER JOIN public.pais AS pais ON pais.id = ciudad.idpais AND pais.nombre = datos.nombre_pais
INNER JOIN public.tipo AS tipo ON tipo.nombre = datos.nombre_tipo
ON CONFLICT (idciudad, nombre) DO NOTHING;

-- 6. PARADAS ORDENADAS DE CADA RECORRIDO
INSERT INTO public.parada
    (nombre, orden, idruta, longitud, latitud, tiempo, descripcion)
SELECT datos.nombre_parada, datos.orden, ruta.id, datos.longitud,
       datos.latitud, datos.tiempo, datos.descripcion
FROM (VALUES
    ('Medellín', 'Colombia', 'Centro Histórico y Arte Urbano', 1, 'Parque Berrío', -75.5668, 6.2515, 20, 'Plaza tradicional del centro, rodeada de actividad comercial y cultural.'),
    ('Medellín', 'Colombia', 'Centro Histórico y Arte Urbano', 2, 'Plaza Botero', -75.5684, 6.2518, 30, 'Espacio público que reúne esculturas monumentales de Fernando Botero.'),
    ('Medellín', 'Colombia', 'Centro Histórico y Arte Urbano', 3, 'Museo de Antioquia', -75.5684, 6.2522, 45, 'Museo de arte e historia ubicado junto a la Plaza Botero.'),
    ('Medellín', 'Colombia', 'Centro Histórico y Arte Urbano', 4, 'Palacio de la Cultura', -75.5686, 6.2529, 25, 'Edificio patrimonial de arquitectura neogótica, frente a la Plaza Botero.'),
    ('Bogotá', 'Colombia', 'Centro Histórico de Bogotá', 1, 'Museo del Oro', -74.07, 4.6018, 45, 'Colección arqueológica dedicada a la orfebrería y las culturas prehispánicas.'),
    ('Bogotá', 'Colombia', 'Centro Histórico de Bogotá', 2, 'Plaza de Bolívar', -74.076, 4.5981, 25, 'Plaza principal rodeada de edificios institucionales e históricos.'),
    ('Bogotá', 'Colombia', 'Centro Histórico de Bogotá', 3, 'Museo Botero', -74.0753, 4.5963, 40, 'Museo que alberga obras de Fernando Botero y de artistas internacionales.'),
    ('Bogotá', 'Colombia', 'Centro Histórico de Bogotá', 4, 'Chorro de Quevedo', -74.0695, 4.5979, 25, 'Plazoleta tradicional asociada con la historia y la vida cultural de La Candelaria.'),
    ('Cartagena', 'Colombia', 'Ciudad Amurallada y Fortificaciones', 1, 'Torre del Reloj', -75.548, 10.4236, 20, 'Entrada emblemática a la ciudad amurallada.'),
    ('Cartagena', 'Colombia', 'Ciudad Amurallada y Fortificaciones', 2, 'Plaza de la Aduana', -75.55, 10.4226, 20, 'Plaza histórica rodeada de arquitectura colonial.'),
    ('Cartagena', 'Colombia', 'Ciudad Amurallada y Fortificaciones', 3, 'Plaza Santo Domingo', -75.5521, 10.4237, 25, 'Plaza tradicional del centro histórico, con terrazas y arquitectura colonial.'),
    ('Cartagena', 'Colombia', 'Ciudad Amurallada y Fortificaciones', 4, 'Castillo San Felipe', -75.5375, 10.422, 60, 'Fortificación histórica que hace parte del sistema defensivo de Cartagena.'),
    ('Cali', 'Colombia', 'Centro Cultural de Cali', 1, 'Iglesia La Ermita', -76.5336, 3.4544, 20, 'Templo de estilo neogótico reconocido como uno de los símbolos de Cali.'),
    ('Cali', 'Colombia', 'Centro Cultural de Cali', 2, 'Bulevar del Río', -76.5348, 3.4523, 25, 'Paseo peatonal junto al río Cali, con espacios públicos y oferta cultural.'),
    ('Cali', 'Colombia', 'Centro Cultural de Cali', 3, 'Plaza de Cayzedo', -76.532, 3.4515, 20, 'Plaza central rodeada de edificios representativos de la ciudad.'),
    ('Cali', 'Colombia', 'Centro Cultural de Cali', 4, 'Museo La Tertulia', -76.543, 3.4443, 45, 'Museo dedicado al arte moderno y contemporáneo.'),
    ('Río de Janeiro', 'Brasil', 'Miradores y Playas de Río', 1, 'Pedra do Arpoador', -43.1915, -22.9883, 30, 'Mirador costero conocido por sus vistas del litoral y del atardecer.'),
    ('Río de Janeiro', 'Brasil', 'Miradores y Playas de Río', 2, 'Playa de Ipanema', -43.2055, -22.9847, 35, 'Playa urbana representativa de la zona sur de Río de Janeiro.'),
    ('Río de Janeiro', 'Brasil', 'Miradores y Playas de Río', 3, 'Playa de Copacabana', -43.187, -22.9711, 35, 'Extensa playa urbana junto a su conocido paseo marítimo.'),
    ('Río de Janeiro', 'Brasil', 'Miradores y Playas de Río', 4, 'Fuerte de Copacabana', -43.1883, -22.9869, 45, 'Complejo histórico y mirador ubicado en el extremo de Copacabana.'),
    ('São Paulo', 'Brasil', 'Centro Histórico Paulista', 1, 'Pátio do Colégio', -46.6308, -23.5476, 25, 'Sitio histórico asociado con la fundación de la ciudad.'),
    ('São Paulo', 'Brasil', 'Centro Histórico Paulista', 2, 'Catedral da Sé', -46.6333, -23.5504, 30, 'Catedral metropolitana situada frente a la Praça da Sé.'),
    ('São Paulo', 'Brasil', 'Centro Histórico Paulista', 3, 'Theatro Municipal', -46.6388, -23.5454, 30, 'Teatro histórico de arquitectura ecléctica.'),
    ('São Paulo', 'Brasil', 'Centro Histórico Paulista', 4, 'Mercado Municipal', -46.6291, -23.5417, 40, 'Mercado tradicional conocido por su arquitectura y gastronomía.'),
    ('Brasilia', 'Brasil', 'Eje Monumental de Brasilia', 1, 'Catedral Metropolitana', -47.875, -15.7981, 30, 'Templo diseñado por Oscar Niemeyer, destacado por su arquitectura moderna.'),
    ('Brasilia', 'Brasil', 'Eje Monumental de Brasilia', 2, 'Congreso Nacional', -47.8615, -15.7998, 30, 'Sede del poder legislativo brasileño y uno de los hitos de la capital.'),
    ('Brasilia', 'Brasil', 'Eje Monumental de Brasilia', 3, 'Praça dos Três Poderes', -47.8635, -15.8005, 25, 'Plaza cívica que reúne los edificios de los tres poderes del Estado.'),
    ('Brasilia', 'Brasil', 'Eje Monumental de Brasilia', 4, 'Palacio Itamaraty', -47.8675, -15.7989, 30, 'Sede del Ministerio de Relaciones Exteriores, de arquitectura moderna.'),
    ('Salvador', 'Brasil', 'Pelourinho y Centro Histórico', 1, 'Largo do Pelourinho', -38.5076, -12.9718, 25, 'Plaza central del barrio histórico de Pelourinho.'),
    ('Salvador', 'Brasil', 'Pelourinho y Centro Histórico', 2, 'Iglesia de San Francisco', -38.5081, -12.971, 35, 'Templo barroco reconocido por su decoración interior.'),
    ('Salvador', 'Brasil', 'Pelourinho y Centro Histórico', 3, 'Elevador Lacerda', -38.5145, -12.9731, 20, 'Elevador urbano que conecta la ciudad alta con la ciudad baja.'),
    ('Salvador', 'Brasil', 'Pelourinho y Centro Histórico', 4, 'Mercado Modelo', -38.514, -12.9741, 35, 'Mercado tradicional de artesanías y productos locales.'),
    ('Santiago', 'Chile', 'Centro Cívico y Cerro Santa Lucía', 1, 'Plaza de Armas', -70.6483, -33.4372, 25, 'Plaza central rodeada de edificios históricos.'),
    ('Santiago', 'Chile', 'Centro Cívico y Cerro Santa Lucía', 2, 'Palacio de La Moneda', -70.6536, -33.4429, 30, 'Edificio sede del gobierno y referente cívico de Chile.'),
    ('Santiago', 'Chile', 'Centro Cívico y Cerro Santa Lucía', 3, 'Cerro Santa Lucía', -70.6442, -33.4408, 40, 'Cerro urbano con jardines, terrazas y miradores.'),
    ('Santiago', 'Chile', 'Centro Cívico y Cerro Santa Lucía', 4, 'Barrio Lastarria', -70.64, -33.4395, 35, 'Sector cultural con arquitectura, cafés, librerías y espacios artísticos.'),
    ('Valparaíso', 'Chile', 'Cerros Patrimoniales', 1, 'Plaza Sotomayor', -71.6273, -33.036, 25, 'Plaza cívica junto al puerto y edificios patrimoniales.'),
    ('Valparaíso', 'Chile', 'Cerros Patrimoniales', 2, 'Ascensor El Peral', -71.6262, -33.0383, 20, 'Ascensor histórico que conecta el plan con el Cerro Alegre.'),
    ('Valparaíso', 'Chile', 'Cerros Patrimoniales', 3, 'Paseo Yugoslavo', -71.627, -33.0393, 25, 'Paseo-mirador con vistas al puerto y a la arquitectura del cerro.'),
    ('Valparaíso', 'Chile', 'Cerros Patrimoniales', 4, 'Cerro Alegre', -71.627, -33.044, 40, 'Barrio patrimonial con fachadas coloridas, arte urbano y miradores.'),
    ('Viña del Mar', 'Chile', 'Costanera y Jardines', 1, 'Reloj de Flores', -71.5518, -33.0204, 20, 'Reloj floral ubicado cerca del borde costero.'),
    ('Viña del Mar', 'Chile', 'Costanera y Jardines', 2, 'Castillo Wulff', -71.558, -33.0173, 25, 'Edificio patrimonial situado sobre las rocas junto al mar.'),
    ('Viña del Mar', 'Chile', 'Costanera y Jardines', 3, 'Palacio Vergara', -71.548, -33.0238, 30, 'Palacio histórico rodeado de jardines.'),
    ('Viña del Mar', 'Chile', 'Costanera y Jardines', 4, 'Quinta Vergara', -71.548, -33.0252, 35, 'Parque y espacio cultural conocido por su anfiteatro y jardines.'),
    ('Ciudad de México', 'México', 'Corazón Histórico de México', 1, 'Zócalo', -99.1332, 19.4326, 25, 'Plaza de la Constitución, centro cívico e histórico de la capital.'),
    ('Ciudad de México', 'México', 'Corazón Histórico de México', 2, 'Catedral Metropolitana', -99.1333, 19.4341, 30, 'Catedral situada en el costado norte del Zócalo.'),
    ('Ciudad de México', 'México', 'Corazón Histórico de México', 3, 'Templo Mayor', -99.1317, 19.4352, 40, 'Zona arqueológica y museo junto al Centro Histórico.'),
    ('Ciudad de México', 'México', 'Corazón Histórico de México', 4, 'Palacio de Bellas Artes', -99.1413, 19.4352, 45, 'Recinto cultural y arquitectónico frente a la Alameda Central.'),
    ('Cancún', 'México', 'Playas y Zona Arqueológica', 1, 'Museo Maya de Cancún', -86.7793, 21.0872, 45, 'Museo dedicado a la cultura maya y su patrimonio arqueológico.'),
    ('Cancún', 'México', 'Playas y Zona Arqueológica', 2, 'Zona Arqueológica El Rey', -86.7805, 21.0608, 40, 'Yacimiento arqueológico maya ubicado en la zona hotelera.'),
    ('Cancún', 'México', 'Playas y Zona Arqueológica', 3, 'Playa Delfines', -86.7775, 21.0601, 35, 'Playa pública conocida por sus vistas del mar Caribe.'),
    ('Cancún', 'México', 'Playas y Zona Arqueológica', 4, 'Playa Marlín', -86.767, 21.09, 30, 'Playa pública de la zona hotelera.'),
    ('Guadalajara', 'México', 'Centro Histórico Tapatío', 1, 'Catedral de Guadalajara', -103.344, 20.6771, 25, 'Catedral metropolitana y uno de los símbolos arquitectónicos de la ciudad.'),
    ('Guadalajara', 'México', 'Centro Histórico Tapatío', 2, 'Plaza de Armas', -103.345, 20.6764, 20, 'Plaza histórica frente a edificios cívicos.'),
    ('Guadalajara', 'México', 'Centro Histórico Tapatío', 3, 'Teatro Degollado', -103.3433, 20.6751, 30, 'Teatro neoclásico dedicado a las artes escénicas.'),
    ('Guadalajara', 'México', 'Centro Histórico Tapatío', 4, 'Hospicio Cabañas', -103.337, 20.6768, 45, 'Complejo cultural y patrimonial con murales de José Clemente Orozco.'),
    ('Oaxaca', 'México', 'Centro Histórico y Tradiciones', 1, 'Plaza de la Constitución', -96.725, 17.0608, 25, 'Plaza principal rodeada de portales y edificios históricos.'),
    ('Oaxaca', 'México', 'Centro Histórico y Tradiciones', 2, 'Mercado 20 de Noviembre', -96.7243, 17.0589, 35, 'Mercado tradicional conocido por su gastronomía regional.'),
    ('Oaxaca', 'México', 'Centro Histórico y Tradiciones', 3, 'Andador Macedonio Alcalá', -96.724, 17.0636, 30, 'Corredor peatonal con comercios, galerías y arquitectura histórica.'),
    ('Oaxaca', 'México', 'Centro Histórico y Tradiciones', 4, 'Templo de Santo Domingo', -96.7253, 17.0655, 40, 'Complejo religioso y cultural de gran valor patrimonial.'),
    ('Nueva York', 'Estados Unidos', 'Iconos de Manhattan', 1, 'Times Square', -73.9855, 40.758, 25, 'Intersección peatonal reconocida por sus pantallas y teatros.'),
    ('Nueva York', 'Estados Unidos', 'Iconos de Manhattan', 2, 'Rockefeller Center', -73.9787, 40.7587, 30, 'Complejo urbano con plazas, arte y miradores.'),
    ('Nueva York', 'Estados Unidos', 'Iconos de Manhattan', 3, 'Catedral de San Patricio', -73.9765, 40.7585, 25, 'Catedral neogótica situada en la Quinta Avenida.'),
    ('Nueva York', 'Estados Unidos', 'Iconos de Manhattan', 4, 'Central Park - zona sur', -73.9712, 40.7644, 40, 'Acceso al parque urbano junto al sector de Midtown.'),
    ('Washington D. C.', 'Estados Unidos', 'Monumentos del National Mall', 1, 'Casa Blanca', -77.0365, 38.8977, 25, 'Residencia y sede de trabajo del presidente de Estados Unidos.'),
    ('Washington D. C.', 'Estados Unidos', 'Monumentos del National Mall', 2, 'Monumento a Washington', -77.0353, 38.8895, 25, 'Obelisco conmemorativo ubicado en el National Mall.'),
    ('Washington D. C.', 'Estados Unidos', 'Monumentos del National Mall', 3, 'Museo Nacional de Historia Natural', -77.0261, 38.8913, 45, 'Museo Smithsonian con colecciones de ciencias naturales.'),
    ('Washington D. C.', 'Estados Unidos', 'Monumentos del National Mall', 4, 'Monumento a Lincoln', -77.0502, 38.8893, 35, 'Monumento conmemorativo situado al extremo oeste del National Mall.'),
    ('Los Ángeles', 'Estados Unidos', 'Paseo por Hollywood', 1, 'Paseo de la Fama', -118.3267, 34.1016, 30, 'Tramo del bulevar Hollywood con estrellas dedicadas a figuras del entretenimiento.'),
    ('Los Ángeles', 'Estados Unidos', 'Paseo por Hollywood', 2, 'TCL Chinese Theatre', -118.3408, 34.1022, 30, 'Sala histórica de cine conocida por las huellas de artistas.'),
    ('Los Ángeles', 'Estados Unidos', 'Paseo por Hollywood', 3, 'Dolby Theatre', -118.339, 34.102, 25, 'Teatro asociado con ceremonias y eventos cinematográficos.'),
    ('Los Ángeles', 'Estados Unidos', 'Paseo por Hollywood', 4, 'Hollywood Bowl', -118.339, 34.1122, 35, 'Anfiteatro al aire libre utilizado para conciertos y espectáculos.'),
    ('San Francisco', 'Estados Unidos', 'Embarcadero y Bahía', 1, 'Ferry Building', -122.3937, 37.7955, 30, 'Edificio histórico y mercado junto al frente marítimo.'),
    ('San Francisco', 'Estados Unidos', 'Embarcadero y Bahía', 2, 'Pier 39', -122.4103, 37.8087, 40, 'Muelle turístico con comercios, restaurantes y vistas de la bahía.'),
    ('San Francisco', 'Estados Unidos', 'Embarcadero y Bahía', 3, 'Ghirardelli Square', -122.423, 37.8059, 30, 'Antiguo complejo industrial transformado en espacio comercial y gastronómico.'),
    ('San Francisco', 'Estados Unidos', 'Embarcadero y Bahía', 4, 'Lombard Street', -122.4185, 37.8021, 25, 'Tramo urbano conocido por su trazado sinuoso y jardines.'),
    ('Madrid', 'España', 'Madrid de los Austrias', 1, 'Puerta del Sol', -3.7038, 40.4169, 20, 'Plaza céntrica y uno de los principales puntos de encuentro de Madrid.'),
    ('Madrid', 'España', 'Madrid de los Austrias', 2, 'Plaza Mayor', -3.7074, 40.4155, 25, 'Plaza porticada del Madrid de los Austrias.'),
    ('Madrid', 'España', 'Madrid de los Austrias', 3, 'Palacio Real', -3.7143, 40.4179, 45, 'Residencia oficial de la monarquía española para ceremonias de Estado.'),
    ('Madrid', 'España', 'Madrid de los Austrias', 4, 'Templo de Debod', -3.7174, 40.4239, 30, 'Templo egipcio antiguo reconstruido en un parque de Madrid.'),
    ('Barcelona', 'España', 'Modernismo y Barrio Gótico', 1, 'Casa Batlló', 2.165, 41.3917, 35, 'Edificio modernista diseñado por Antoni Gaudí.'),
    ('Barcelona', 'España', 'Modernismo y Barrio Gótico', 2, 'Casa Milà - La Pedrera', 2.1619, 41.3952, 35, 'Edificio modernista de Gaudí reconocido por su fachada ondulante.'),
    ('Barcelona', 'España', 'Modernismo y Barrio Gótico', 3, 'Plaza de Cataluña', 2.17, 41.387, 20, 'Plaza que conecta el centro histórico con el Eixample.'),
    ('Barcelona', 'España', 'Modernismo y Barrio Gótico', 4, 'La Rambla', 2.1734, 41.3819, 35, 'Paseo urbano que conecta la plaza de Cataluña con el frente marítimo.'),
    ('Roma', 'Italia', 'Roma Imperial y Barroca', 1, 'Coliseo', 12.4922, 41.8902, 45, 'Anfiteatro romano y uno de los monumentos más conocidos de la ciudad.'),
    ('Roma', 'Italia', 'Roma Imperial y Barroca', 2, 'Foro Romano', 12.4853, 41.8925, 45, 'Área arqueológica que conserva restos de la antigua ciudad romana.'),
    ('Roma', 'Italia', 'Roma Imperial y Barroca', 3, 'Panteón', 12.4769, 41.8986, 30, 'Edificio de época romana conservado como iglesia.'),
    ('Roma', 'Italia', 'Roma Imperial y Barroca', 4, 'Fontana di Trevi', 12.4833, 41.9009, 20, 'Fuente monumental de estilo barroco.'),
    ('Venecia', 'Italia', 'Canales y Plazas de Venecia', 1, 'Plaza de San Marcos', 12.3388, 45.4341, 30, 'Plaza monumental frente a la basílica y el Palacio Ducal.'),
    ('Venecia', 'Italia', 'Canales y Plazas de Venecia', 2, 'Palacio Ducal', 12.34, 45.4337, 45, 'Antigua sede del poder político de la República de Venecia.'),
    ('Venecia', 'Italia', 'Canales y Plazas de Venecia', 3, 'Puente de los Suspiros', 12.3404, 45.4339, 20, 'Puente cubierto que conecta el Palacio Ducal con las antiguas prisiones.'),
    ('Venecia', 'Italia', 'Canales y Plazas de Venecia', 4, 'Puente de Rialto', 12.3359, 45.438, 25, 'Puente histórico sobre el Gran Canal.'),
    ('Londres', 'Reino Unido', 'Westminster y Londres Real', 1, 'Big Ben', -0.1246, 51.5007, 20, 'Torre del reloj del Palacio de Westminster.'),
    ('Londres', 'Reino Unido', 'Westminster y Londres Real', 2, 'Abadía de Westminster', -0.1273, 51.4994, 40, 'Iglesia histórica vinculada a ceremonias de la monarquía británica.'),
    ('Londres', 'Reino Unido', 'Westminster y Londres Real', 3, 'Palacio de Buckingham', -0.1419, 51.5014, 30, 'Residencia real y escenario de ceremonias oficiales.'),
    ('Londres', 'Reino Unido', 'Westminster y Londres Real', 4, 'Trafalgar Square', -0.1281, 51.508, 25, 'Plaza pública rodeada de edificios culturales y monumentos.'),
    ('Ámsterdam', 'Países Bajos', 'Canales y Patrimonio', 1, 'Plaza Dam', 4.8925, 52.3731, 20, 'Plaza central rodeada de edificios históricos.'),
    ('Ámsterdam', 'Países Bajos', 'Canales y Patrimonio', 2, 'Casa de Ana Frank', 4.884, 52.3752, 40, 'Museo ubicado en el edificio donde Ana Frank y su familia permanecieron ocultos.'),
    ('Ámsterdam', 'Países Bajos', 'Canales y Patrimonio', 3, 'Rijksmuseum', 4.8852, 52.36, 50, 'Museo nacional dedicado al arte y la historia de los Países Bajos.'),
    ('Ámsterdam', 'Países Bajos', 'Canales y Patrimonio', 4, 'Museumplein', 4.882, 52.3578, 25, 'Plaza cultural junto a varios museos de la ciudad.'),
    ('Lisboa', 'Portugal', 'Colinas y Centro Histórico', 1, 'Praça do Comércio', -9.1366, 38.7075, 25, 'Plaza monumental abierta hacia el estuario del Tajo.'),
    ('Lisboa', 'Portugal', 'Colinas y Centro Histórico', 2, 'Arco da Rua Augusta', -9.1368, 38.71, 20, 'Arco triunfal que conecta la plaza con la vía peatonal Rua Augusta.'),
    ('Lisboa', 'Portugal', 'Colinas y Centro Histórico', 3, 'Rossio', -9.1393, 38.714, 25, 'Plaza histórica del centro de Lisboa.'),
    ('Lisboa', 'Portugal', 'Colinas y Centro Histórico', 4, 'Castelo de São Jorge', -9.1333, 38.7139, 45, 'Castillo y mirador sobre el centro histórico y el río Tajo.')
) AS datos(nombre_ciudad, nombre_pais, nombre_ruta, orden, nombre_parada,
          longitud, latitud, tiempo, descripcion)
INNER JOIN public.ruta AS ruta ON ruta.nombre = datos.nombre_ruta
INNER JOIN public.ciudad AS ciudad ON ciudad.id = ruta.idciudad
INNER JOIN public.pais AS pais ON pais.id = ciudad.idpais
WHERE ciudad.nombre = datos.nombre_ciudad
  AND pais.nombre = datos.nombre_pais
ON CONFLICT (idruta, nombre) DO NOTHING;

-- 7. PARADAS DE LA RUTA DE PARÍS YA PRESENTE EN LA CAPTURA DEL EXAMEN
INSERT INTO public.parada
    (nombre, orden, idruta, longitud, latitud, tiempo, descripcion)
SELECT datos.nombre, datos.orden, ruta.id, datos.longitud, datos.latitud,
       datos.tiempo, datos.descripcion
FROM (VALUES
    ('Embarcadero Torre Eiffel', 1, 2.2931, 48.8582, 15, 'Punto de inicio de la ruta turística.'),
    ('Museo del Musée d''Orsay', 2, 2.3265, 48.8606, 20, 'Parada para apreciar el entorno del museo.'),
    ('Isla de la Cité - Notre Dame', 3, 2.3499, 48.8532, 25, 'Parada junto a la emblemática catedral.')
) AS datos(nombre, orden, longitud, latitud, tiempo, descripcion)
INNER JOIN public.ruta AS ruta ON ruta.nombre = 'Crucero Histórico por el Sena'
INNER JOIN public.ciudad AS ciudad ON ciudad.id = ruta.idciudad
INNER JOIN public.pais AS pais ON pais.id = ciudad.idpais
WHERE ciudad.nombre = 'París' AND pais.nombre = 'Francia'
ON CONFLICT (idruta, nombre) DO NOTHING;

COMMIT;

-- 8. VERIFICACIÓN DE REGISTROS
SELECT 'tipo' AS tabla, COUNT(*) AS registros FROM public.tipo
UNION ALL SELECT 'pais', COUNT(*) FROM public.pais
UNION ALL SELECT 'ciudad', COUNT(*) FROM public.ciudad
UNION ALL SELECT 'ruta', COUNT(*) FROM public.ruta
UNION ALL SELECT 'parada', COUNT(*) FROM public.parada
ORDER BY tabla;

-- Consulta para inspeccionar los recorridos y sus paradas ordenadas:
-- SELECT pa.nombre AS pais, ci.nombre AS ciudad, ru.nombre AS ruta,
--        pa2.orden, pa2.nombre AS parada, pa2.tiempo
-- FROM public.parada pa2
-- JOIN public.ruta ru ON ru.id = pa2.idruta
-- JOIN public.ciudad ci ON ci.id = ru.idciudad
-- JOIN public.pais pa ON pa.id = ci.idpais
-- ORDER BY pa.nombre, ci.nombre, ru.nombre, pa2.orden;
