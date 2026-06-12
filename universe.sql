--
-- PostgreSQL database dump
--

-- Dumped from database version 12.22 (Ubuntu 12.22-0ubuntu0.20.04.4)
-- Dumped by pg_dump version 12.22 (Ubuntu 12.22-0ubuntu0.20.04.4)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

DROP DATABASE universe;
--
-- Name: universe; Type: DATABASE; Schema: -; Owner: freecodecamp
--

CREATE DATABASE universe WITH TEMPLATE = template0 ENCODING = 'UTF8' LC_COLLATE = 'C.UTF-8' LC_CTYPE = 'C.UTF-8';


ALTER DATABASE universe OWNER TO freecodecamp;

\connect universe

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: asteroid; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.asteroid (
    asteroid_id integer NOT NULL,
    name character varying(225) NOT NULL,
    orbital_period_days integer NOT NULL,
    absolute_magnitude integer,
    diameter_in_km numeric(10,2),
    composition text,
    is_near_earth_object boolean,
    is_potentially_hazardous boolean,
    star_id integer NOT NULL
);


ALTER TABLE public.asteroid OWNER TO freecodecamp;

--
-- Name: asteroids_asteroid_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.asteroids_asteroid_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.asteroids_asteroid_id_seq OWNER TO freecodecamp;

--
-- Name: asteroids_asteroid_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.asteroids_asteroid_id_seq OWNED BY public.asteroid.asteroid_id;


--
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    galaxy_id integer NOT NULL,
    name character varying(225) NOT NULL,
    major_axis_length integer NOT NULL,
    minor_axis_length integer NOT NULL,
    mass_to_light_ratio numeric(10,5),
    notes text,
    has_active_nucleus boolean,
    is_interacting boolean
);


ALTER TABLE public.galaxy OWNER TO freecodecamp;

--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.galaxy_galaxy_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.galaxy_galaxy_id_seq OWNER TO freecodecamp;

--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.galaxy_galaxy_id_seq OWNED BY public.galaxy.galaxy_id;


--
-- Name: moon; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.moon (
    moon_id integer NOT NULL,
    name character varying(225) NOT NULL,
    planet_id integer,
    orbital_period_hours integer NOT NULL,
    surface_gravity_code integer NOT NULL,
    diameter_in_km numeric(10,2),
    surface_features text,
    has_subsurface_ocean boolean,
    is_geologically_active boolean
);


ALTER TABLE public.moon OWNER TO freecodecamp;

--
-- Name: moons_moon_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.moons_moon_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.moons_moon_id_seq OWNER TO freecodecamp;

--
-- Name: moons_moon_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.moons_moon_id_seq OWNED BY public.moon.moon_id;


--
-- Name: planet; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.planet (
    planet_id integer NOT NULL,
    name character varying(225) NOT NULL,
    orbital_period_days integer NOT NULL,
    number_of_moons integer,
    mass_in_earth_masses numeric(10,2) NOT NULL,
    atmospheric_composition text,
    has_atmosphere boolean,
    is_habitable boolean,
    star_id integer NOT NULL
);


ALTER TABLE public.planet OWNER TO freecodecamp;

--
-- Name: planets_planet_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.planets_planet_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.planets_planet_id_seq OWNER TO freecodecamp;

--
-- Name: planets_planet_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.planets_planet_id_seq OWNED BY public.planet.planet_id;


--
-- Name: star; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.star (
    star_id integer NOT NULL,
    name character varying(225) NOT NULL,
    spectral_type_code integer NOT NULL,
    luminosity_class integer NOT NULL,
    surface_temperature numeric(10,2),
    notes text,
    is_variable boolean,
    is_binary boolean,
    galaxy_id integer NOT NULL
);


ALTER TABLE public.star OWNER TO freecodecamp;

--
-- Name: star_star_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.star_star_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.star_star_id_seq OWNER TO freecodecamp;

--
-- Name: star_star_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.star_star_id_seq OWNED BY public.star.star_id;


--
-- Name: asteroid asteroid_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.asteroid ALTER COLUMN asteroid_id SET DEFAULT nextval('public.asteroids_asteroid_id_seq'::regclass);


--
-- Name: galaxy galaxy_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy ALTER COLUMN galaxy_id SET DEFAULT nextval('public.galaxy_galaxy_id_seq'::regclass);


--
-- Name: moon moon_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon ALTER COLUMN moon_id SET DEFAULT nextval('public.moons_moon_id_seq'::regclass);


--
-- Name: planet planet_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet ALTER COLUMN planet_id SET DEFAULT nextval('public.planets_planet_id_seq'::regclass);


--
-- Name: star star_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star ALTER COLUMN star_id SET DEFAULT nextval('public.star_star_id_seq'::regclass);


--
-- Data for Name: asteroid; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.asteroid VALUES (1, 'Ceres', 1680, 3, 939.40, 'Carbonaceous', false, false, 1);
INSERT INTO public.asteroid VALUES (2, 'Vesta', 1325, 4, 525.40, 'Rocky', false, false, 1);
INSERT INTO public.asteroid VALUES (3, 'Pallas', 1686, 5, 512.00, 'Silicate', false, false, 1);
INSERT INTO public.asteroid VALUES (4, 'Hygiea', 2035, 5, 434.00, 'Carbonaceous', false, false, 1);
INSERT INTO public.asteroid VALUES (5, 'Eros', 643, 11, 16.84, 'Stony', true, false, 1);
INSERT INTO public.asteroid VALUES (6, 'Bennu', 436, 20, 0.49, 'Carbonaceous', true, true, 1);
INSERT INTO public.asteroid VALUES (7, 'Ryugu', 474, 19, 0.87, 'Carbonaceous', true, false, 1);
INSERT INTO public.asteroid VALUES (8, 'Itokawa', 556, 19, 0.33, 'Stony', true, false, 1);
INSERT INTO public.asteroid VALUES (9, 'Apophis', 324, 19, 0.37, 'Stony', true, true, 2);
INSERT INTO public.asteroid VALUES (10, 'Toutatis', 1460, 15, 5.40, 'Stony', true, false, 2);
INSERT INTO public.asteroid VALUES (11, 'Gaspra', 1190, 12, 12.20, 'Rocky', false, false, 2);
INSERT INTO public.asteroid VALUES (12, 'Ida', 1420, 11, 31.40, 'Rocky', false, false, 2);
INSERT INTO public.asteroid VALUES (13, 'Mathilde', 1570, 10, 52.80, 'Carbonaceous', false, false, 2);
INSERT INTO public.asteroid VALUES (14, 'Davida', 2010, 7, 326.00, 'Carbonaceous', false, false, 2);
INSERT INTO public.asteroid VALUES (15, 'Interamnia', 1825, 6, 307.00, 'Rocky', false, false, 2);
INSERT INTO public.asteroid VALUES (16, 'Eunomia', 1570, 7, 268.00, 'Silicate', false, false, 2);
INSERT INTO public.asteroid VALUES (17, 'Psyche', 1824, 6, 226.00, 'Metallic', false, false, 3);
INSERT INTO public.asteroid VALUES (18, 'Juno', 1590, 8, 233.00, 'Rocky', false, false, 3);
INSERT INTO public.asteroid VALUES (19, 'Europa', 2040, 7, 315.00, 'Carbonaceous', false, false, 3);
INSERT INTO public.asteroid VALUES (20, 'Sylvia', 2370, 7, 273.00, 'Carbonaceous', false, false, 3);
INSERT INTO public.asteroid VALUES (21, 'Hektor', 4330, 8, 225.00, 'Dark carbonaceous', false, false, 3);
INSERT INTO public.asteroid VALUES (22, 'Patroclus', 4340, 8, 140.00, 'Dark carbonaceous', false, false, 3);
INSERT INTO public.asteroid VALUES (23, 'Agamemnon', 4335, 9, 167.00, 'Carbonaceous', false, false, 3);
INSERT INTO public.asteroid VALUES (24, 'Anchises', 4325, 10, 126.00, 'Carbonaceous', false, false, 3);
INSERT INTO public.asteroid VALUES (25, 'Icarus', 409, 17, 1.40, 'Stony', true, true, 4);
INSERT INTO public.asteroid VALUES (26, 'Phaethon', 524, 14, 5.10, 'Rocky', true, true, 4);
INSERT INTO public.asteroid VALUES (27, 'Hermes', 778, 17, 0.63, 'Stony', true, false, 4);
INSERT INTO public.asteroid VALUES (28, 'Geographos', 508, 15, 2.50, 'Stony', true, false, 4);
INSERT INTO public.asteroid VALUES (29, 'Adonis', 936, 18, 0.80, 'Rocky', true, false, 4);
INSERT INTO public.asteroid VALUES (30, 'Mithra', 667, 16, 2.00, 'Stony', true, false, 4);
INSERT INTO public.asteroid VALUES (31, 'Orpheus', 730, 17, 1.30, 'Rocky', true, false, 4);
INSERT INTO public.asteroid VALUES (32, 'Castalia', 994, 16, 1.80, 'Rocky', true, false, 4);
INSERT INTO public.asteroid VALUES (33, 'Aten', 346, 17, 1.10, 'Stony', true, false, 5);
INSERT INTO public.asteroid VALUES (34, 'Ra-Shalom', 278, 15, 2.30, 'Rocky', true, false, 5);
INSERT INTO public.asteroid VALUES (35, 'Toro', 584, 14, 3.50, 'Stony', true, false, 5);
INSERT INTO public.asteroid VALUES (36, 'Khufu', 126, 18, 0.70, 'Rocky', true, false, 5);
INSERT INTO public.asteroid VALUES (37, 'Daedalus', 1234, 13, 3.70, 'Rocky', true, true, 5);
INSERT INTO public.asteroid VALUES (38, 'Midas', 462, 15, 2.00, 'Stony', true, false, 5);
INSERT INTO public.asteroid VALUES (39, 'Oljato', 585, 16, 1.80, 'Rocky', true, false, 5);
INSERT INTO public.asteroid VALUES (40, 'Wilson-Harrington', 1540, 12, 3.90, 'Carbonaceous', true, false, 5);
INSERT INTO public.asteroid VALUES (41, 'Kleopatra', 1820, 7, 217.00, 'Metallic', false, false, 6);
INSERT INTO public.asteroid VALUES (42, 'Lutetia', 1510, 8, 100.00, 'Metallic', false, false, 6);
INSERT INTO public.asteroid VALUES (43, 'Egeria', 1490, 9, 203.00, 'Carbonaceous', false, false, 6);
INSERT INTO public.asteroid VALUES (44, 'Themis', 2020, 7, 198.00, 'Carbonaceous', false, false, 6);
INSERT INTO public.asteroid VALUES (45, 'Cybele', 2375, 8, 273.00, 'Carbonaceous', false, false, 6);
INSERT INTO public.asteroid VALUES (46, 'Thisbe', 1600, 9, 232.00, 'Carbonaceous', false, false, 6);
INSERT INTO public.asteroid VALUES (47, 'Fortuna', 1425, 8, 225.00, 'Carbonaceous', false, false, 6);
INSERT INTO public.asteroid VALUES (48, 'Amphitrite', 1490, 8, 212.00, 'Silicate', false, false, 6);
INSERT INTO public.asteroid VALUES (49, 'Nysa', 1340, 10, 70.20, 'Silicate', false, false, 6);
INSERT INTO public.asteroid VALUES (50, 'Flora', 1193, 9, 146.00, 'Silicate', false, false, 6);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Milky Way', 105700, 1000, 3.50000, 'Home galaxy of the Solar System', true, false);
INSERT INTO public.galaxy VALUES (2, 'Andromeda', 220000, 10000, 4.20000, 'Nearest major spiral galaxy', true, false);
INSERT INTO public.galaxy VALUES (3, 'Triangulum', 60000, 2000, 2.80000, 'Third largest member of Local Group', false, false);
INSERT INTO public.galaxy VALUES (4, 'Whirlpool', 76000, 5000, 3.10000, 'Classic grand-design spiral galaxy', true, true);
INSERT INTO public.galaxy VALUES (5, 'Sombrero', 49000, 7000, 5.60000, 'Notable for its bright nucleus', true, false);
INSERT INTO public.galaxy VALUES (6, 'Pinwheel', 170000, 4000, 2.90000, 'One of the largest known spiral galaxies', false, false);
INSERT INTO public.galaxy VALUES (7, 'Cartwheel', 150000, 3000, 4.80000, 'Ring galaxy formed by collision', false, true);
INSERT INTO public.galaxy VALUES (8, 'Messier 87', 240000, 180000, 8.50000, 'Giant elliptical galaxy with supermassive black hole', true, false);
INSERT INTO public.galaxy VALUES (9, 'Centaurus A', 60000, 30000, 6.20000, 'Peculiar galaxy with dust lane', true, true);
INSERT INTO public.galaxy VALUES (10, 'Large Magellanic Cloud', 14000, 7000, 1.80000, 'Satellite galaxy of the Milky Way', false, true);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'Moon', 3, 655, 16, 3474.80, 'Maria and craters', false, false);
INSERT INTO public.moon VALUES (2, 'Phobos', 4, 8, 1, 22.50, 'Heavily cratered', false, false);
INSERT INTO public.moon VALUES (3, 'Deimos', 4, 30, 1, 12.40, 'Small irregular moon', false, false);
INSERT INTO public.moon VALUES (4, 'Io', 5, 42, 18, 3643.20, 'Volcanoes', false, true);
INSERT INTO public.moon VALUES (5, 'Europa', 5, 85, 13, 3121.60, 'Ice surface', true, true);
INSERT INTO public.moon VALUES (6, 'Ganymede', 5, 172, 15, 5268.20, 'Largest moon', true, false);
INSERT INTO public.moon VALUES (7, 'Callisto', 5, 401, 12, 4820.60, 'Ancient craters', true, false);
INSERT INTO public.moon VALUES (8, 'Amalthea', 5, 12, 1, 167.00, 'Irregular shape', false, false);
INSERT INTO public.moon VALUES (9, 'Himalia', 5, 250, 1, 170.00, 'Dark surface', false, false);
INSERT INTO public.moon VALUES (10, 'Elara', 5, 620, 1, 80.00, 'Irregular moon', false, false);
INSERT INTO public.moon VALUES (11, 'Titan', 6, 382, 14, 5149.50, 'Dense atmosphere', true, false);
INSERT INTO public.moon VALUES (12, 'Enceladus', 6, 33, 1, 504.20, 'Ice geysers', true, true);
INSERT INTO public.moon VALUES (13, 'Mimas', 6, 23, 1, 396.40, 'Large crater', false, false);
INSERT INTO public.moon VALUES (14, 'Rhea', 6, 108, 3, 1527.60, 'Icy terrain', false, false);
INSERT INTO public.moon VALUES (15, 'Dione', 6, 65, 2, 1122.80, 'Bright cliffs', false, false);
INSERT INTO public.moon VALUES (16, 'Tethys', 6, 45, 1, 1062.00, 'Huge canyon', false, false);
INSERT INTO public.moon VALUES (17, 'Titania', 7, 209, 4, 1577.80, 'Fault valleys', false, false);
INSERT INTO public.moon VALUES (18, 'Oberon', 7, 323, 3, 1522.80, 'Dark craters', false, false);
INSERT INTO public.moon VALUES (19, 'Triton', 8, 141, 8, 2706.80, 'Nitrogen geysers', true, true);
INSERT INTO public.moon VALUES (20, 'Nereid', 8, 8640, 1, 340.00, 'Highly eccentric orbit', false, false);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Mercury', 88, 0, 0.06, 'Trace gases', false, false, 1);
INSERT INTO public.planet VALUES (2, 'Venus', 225, 0, 0.82, 'CO2 Nitrogen', true, false, 1);
INSERT INTO public.planet VALUES (3, 'Earth', 365, 1, 1.00, 'Nitrogen Oxygen', true, true, 1);
INSERT INTO public.planet VALUES (4, 'Mars', 687, 2, 0.11, 'CO2', true, false, 1);
INSERT INTO public.planet VALUES (5, 'Jupiter', 4333, 95, 317.80, 'Hydrogen Helium', true, false, 1);
INSERT INTO public.planet VALUES (6, 'Saturn', 10759, 146, 95.20, 'Hydrogen Helium', true, false, 1);
INSERT INTO public.planet VALUES (7, 'Uranus', 30687, 27, 14.50, 'Hydrogen Helium Methane', true, false, 2);
INSERT INTO public.planet VALUES (8, 'Neptune', 60190, 14, 17.10, 'Hydrogen Helium Methane', true, false, 2);
INSERT INTO public.planet VALUES (9, 'Kepler-22b', 290, 0, 36.00, 'Unknown', true, true, 3);
INSERT INTO public.planet VALUES (10, 'Proxima b', 11, 0, 1.27, 'Unknown', true, true, 2);
INSERT INTO public.planet VALUES (11, 'Gliese 581g', 37, 0, 3.10, 'Unknown', true, true, 4);
INSERT INTO public.planet VALUES (12, 'HD 209458 b', 4, 0, 220.00, 'Hydrogen', true, false, 5);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Sun', 2, 5, 5778.00, 'Star of the Solar System', false, false, 1);
INSERT INTO public.star VALUES (2, 'Proxima Centauri', 5, 5, 3042.00, 'Nearest star to the Sun', true, false, 1);
INSERT INTO public.star VALUES (3, 'Sirius', 1, 5, 9940.00, 'Brightest night sky star', false, true, 2);
INSERT INTO public.star VALUES (4, 'Betelgeuse', 7, 1, 3500.00, 'Red supergiant', true, false, 3);
INSERT INTO public.star VALUES (5, 'Rigel', 0, 1, 12100.00, 'Blue supergiant', false, false, 4);
INSERT INTO public.star VALUES (6, 'Vega', 1, 5, 9602.00, 'Bright star in Lyra', false, false, 5);


--
-- Name: asteroids_asteroid_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.asteroids_asteroid_id_seq', 50, true);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 10, true);


--
-- Name: moons_moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moons_moon_id_seq', 20, true);


--
-- Name: planets_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planets_planet_id_seq', 12, true);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_id_seq', 6, true);


--
-- Name: asteroid asteroids_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.asteroid
    ADD CONSTRAINT asteroids_name_key UNIQUE (name);


--
-- Name: asteroid asteroids_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.asteroid
    ADD CONSTRAINT asteroids_pkey PRIMARY KEY (asteroid_id);


--
-- Name: galaxy galaxy_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_name_key UNIQUE (name);


--
-- Name: galaxy galaxy_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_pkey PRIMARY KEY (galaxy_id);


--
-- Name: moon moons_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moons_name_key UNIQUE (name);


--
-- Name: moon moons_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moons_pkey PRIMARY KEY (moon_id);


--
-- Name: planet planets_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planets_name_key UNIQUE (name);


--
-- Name: planet planets_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planets_pkey PRIMARY KEY (planet_id);


--
-- Name: star star_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_name_key UNIQUE (name);


--
-- Name: star star_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_pkey PRIMARY KEY (star_id);


--
-- Name: star fk_galaxy_id; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT fk_galaxy_id FOREIGN KEY (galaxy_id) REFERENCES public.galaxy(galaxy_id);


--
-- Name: planet fk_star_id; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT fk_star_id FOREIGN KEY (star_id) REFERENCES public.star(star_id);


--
-- Name: asteroid fk_star_id; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.asteroid
    ADD CONSTRAINT fk_star_id FOREIGN KEY (star_id) REFERENCES public.star(star_id);


--
-- Name: moon moons_planet_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moons_planet_id_fkey FOREIGN KEY (planet_id) REFERENCES public.planet(planet_id);


--
-- PostgreSQL database dump complete
--

