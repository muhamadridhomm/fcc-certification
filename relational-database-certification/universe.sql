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
    name character varying(30) NOT NULL,
    asteroid_types text NOT NULL,
    year_found integer,
    possible_year_created integer,
    planet_size numeric,
    is_spherical boolean,
    has_debris boolean,
    description text
);


ALTER TABLE public.asteroid OWNER TO freecodecamp;

--
-- Name: asteroid_asteroid_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.asteroid_asteroid_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.asteroid_asteroid_id_seq OWNER TO freecodecamp;

--
-- Name: asteroid_asteroid_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.asteroid_asteroid_id_seq OWNED BY public.asteroid.asteroid_id;


--
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    galaxy_id integer NOT NULL,
    name character varying(30) NOT NULL,
    galaxy_types text NOT NULL,
    year_found integer,
    possible_year_created integer,
    galaxy_size numeric,
    has_life boolean,
    has_been_explored boolean,
    description text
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
    name character varying(30) NOT NULL,
    moon_types text NOT NULL,
    year_found integer,
    possible_year_created integer,
    moon_size numeric,
    is_spherical boolean,
    only_one_moon boolean,
    planet_id integer,
    description text
);


ALTER TABLE public.moon OWNER TO freecodecamp;

--
-- Name: moon_moon_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.moon_moon_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.moon_moon_id_seq OWNER TO freecodecamp;

--
-- Name: moon_moon_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.moon_moon_id_seq OWNED BY public.moon.moon_id;


--
-- Name: planet; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.planet (
    planet_id integer NOT NULL,
    name character varying(30) NOT NULL,
    planet_types text NOT NULL,
    year_found integer,
    possible_year_created integer,
    planet_size numeric,
    is_spherical boolean,
    has_rings boolean,
    star_id integer,
    description text
);


ALTER TABLE public.planet OWNER TO freecodecamp;

--
-- Name: planet_planet_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.planet_planet_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.planet_planet_id_seq OWNER TO freecodecamp;

--
-- Name: planet_planet_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.planet_planet_id_seq OWNED BY public.planet.planet_id;


--
-- Name: star; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.star (
    star_id integer NOT NULL,
    name character varying(30) NOT NULL,
    star_types text NOT NULL,
    year_found integer,
    possible_year_created integer,
    star_size numeric,
    is_spherical boolean,
    is_alive boolean,
    galaxy_id integer,
    description text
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

ALTER TABLE ONLY public.asteroid ALTER COLUMN asteroid_id SET DEFAULT nextval('public.asteroid_asteroid_id_seq'::regclass);


--
-- Name: galaxy galaxy_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy ALTER COLUMN galaxy_id SET DEFAULT nextval('public.galaxy_galaxy_id_seq'::regclass);


--
-- Name: moon moon_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon ALTER COLUMN moon_id SET DEFAULT nextval('public.moon_moon_id_seq'::regclass);


--
-- Name: planet planet_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet ALTER COLUMN planet_id SET DEFAULT nextval('public.planet_planet_id_seq'::regclass);


--
-- Name: star star_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star ALTER COLUMN star_id SET DEFAULT nextval('public.star_star_id_seq'::regclass);


--
-- Data for Name: asteroid; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.asteroid VALUES (1, 'Ceres', 'Dwarf Planet', 1801, 460000000, 939.40, true, true, 'The largest object in the asteroid belt.');
INSERT INTO public.asteroid VALUES (2, 'Vesta', 'Main Belt', 1807, 460000000, 525.40, false, true, 'A bright differentiated asteroid in the asteroid belt.');
INSERT INTO public.asteroid VALUES (3, 'Pallas', 'Main Belt', 1802, 460000000, 512.00, false, true, 'A large B-type asteroid in the asteroid belt.');


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Milky Way', 'Spiral', 1610, 2000000000, 100000.00, true, true, 'The galaxy containing the Solar System.');
INSERT INTO public.galaxy VALUES (2, 'Andromeda', 'Spiral', 964, 1000000000, 220000.00, false, true, 'The nearest large galaxy to the Milky Way.');
INSERT INTO public.galaxy VALUES (3, 'Triangulum', 'Spiral', 1654, 1200000000, 60000.00, false, false, 'A small spiral galaxy in the Local Group.');
INSERT INTO public.galaxy VALUES (4, 'Whirlpool', 'Spiral', 1773, 1000000000, 60000.00, false, true, 'A classic face-on spiral galaxy.');
INSERT INTO public.galaxy VALUES (5, 'Sombrero', 'Elliptical', 1781, 1320000000, 49000.00, false, true, 'A galaxy known for its prominent dust lane.');
INSERT INTO public.galaxy VALUES (6, 'Cartwheel', 'Lenticular', 1941, 700000000, 150000.00, false, false, 'A ring galaxy formed by a galactic collision.');


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'Moon', 'Natural Satellite', -1, 450000000, 3474.80, true, false, 3, 'Earth''s natural satellite.');
INSERT INTO public.moon VALUES (2, 'Phobos', 'Natural Satellite', 1877, 450000000, 22.50, false, false, 4, 'The larger inner moon of Mars.');
INSERT INTO public.moon VALUES (3, 'Deimos', 'Natural Satellite', 1877, 450000000, 12.40, false, false, 4, 'The smaller outer moon of Mars.');
INSERT INTO public.moon VALUES (4, 'Io', 'Volcanic Moon', 1610, 450000000, 3643.20, true, false, 5, 'A volcanically active moon of Jupiter.');
INSERT INTO public.moon VALUES (5, 'Europa', 'Icy Moon', 1610, 450000000, 3121.60, true, false, 5, 'A moon of Jupiter with a possible subsurface ocean.');
INSERT INTO public.moon VALUES (6, 'Ganymede', 'Icy Moon', 1610, 450000000, 5268.20, true, false, 5, 'The largest moon in the Solar System.');
INSERT INTO public.moon VALUES (7, 'Callisto', 'Icy Moon', 1610, 450000000, 4820.60, true, false, 5, 'A heavily cratered moon of Jupiter.');
INSERT INTO public.moon VALUES (8, 'Titan', 'Atmospheric Moon', 1655, 450000000, 5150.00, true, false, 6, 'Saturn''s largest moon with a dense atmosphere.');
INSERT INTO public.moon VALUES (9, 'Rhea', 'Icy Moon', 1672, 450000000, 1527.60, true, false, 6, 'A large icy moon of Saturn.');
INSERT INTO public.moon VALUES (10, 'Iapetus', 'Icy Moon', 1671, 450000000, 1468.60, true, false, 6, 'Saturn''s two-toned moon.');
INSERT INTO public.moon VALUES (11, 'Dione', 'Icy Moon', 1684, 450000000, 1123.40, true, false, 6, 'A bright icy moon of Saturn.');
INSERT INTO public.moon VALUES (12, 'Enceladus', 'Icy Moon', 1789, 450000000, 504.20, true, false, 6, 'A small icy moon with water-ice geysers.');
INSERT INTO public.moon VALUES (13, 'Tethys', 'Icy Moon', 1684, 450000000, 1062.20, true, false, 6, 'A low-density icy moon of Saturn.');
INSERT INTO public.moon VALUES (14, 'Titania', 'Icy Moon', 1787, 450000000, 1577.80, true, false, 7, 'The largest moon of Uranus.');
INSERT INTO public.moon VALUES (15, 'Oberon', 'Icy Moon', 1787, 450000000, 1522.80, true, false, 7, 'The second-largest moon of Uranus.');
INSERT INTO public.moon VALUES (16, 'Ariel', 'Icy Moon', 1851, 450000000, 1157.80, true, false, 7, 'A bright icy moon of Uranus.');
INSERT INTO public.moon VALUES (17, 'Umbriel', 'Icy Moon', 1851, 450000000, 1169.40, true, false, 7, 'A dark moon of Uranus.');
INSERT INTO public.moon VALUES (18, 'Miranda', 'Icy Moon', 1948, 450000000, 471.60, true, false, 7, 'A moon of Uranus with a varied surface.');
INSERT INTO public.moon VALUES (19, 'Triton', 'Icy Moon', 1846, 450000000, 2706.80, true, false, 8, 'Neptune''s largest moon, which orbits backward.');
INSERT INTO public.moon VALUES (20, 'Proxima c Moon', 'Rocky Moon', 2021, 500000000, 2200.00, true, true, 9, 'A hypothetical moon orbiting Proxima b.');


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Mercury', 'Terrestrial', -1500, 456700000, 4879.40, true, false, 1, 'The smallest planet and closest planet to the Sun.');
INSERT INTO public.planet VALUES (2, 'Venus', 'Terrestrial', -1500, 456700000, 12104.00, true, false, 1, 'A hot terrestrial planet with a dense atmosphere.');
INSERT INTO public.planet VALUES (3, 'Earth', 'Terrestrial', -1, 454300000, 12742.00, true, false, 1, 'The third planet from the Sun and the home of life.');
INSERT INTO public.planet VALUES (4, 'Mars', 'Terrestrial', -100, 460300000, 6779.00, true, false, 1, 'A rocky planet known for its red surface.');
INSERT INTO public.planet VALUES (5, 'Jupiter', 'Gas Giant', -1, 460000000, 139820.00, true, true, 1, 'The largest planet in the Solar System.');
INSERT INTO public.planet VALUES (6, 'Saturn', 'Gas Giant', -700, 460000000, 116460.00, true, true, 1, 'A gas giant surrounded by prominent rings.');
INSERT INTO public.planet VALUES (7, 'Uranus', 'Ice Giant', 1781, 460000000, 50724.00, true, true, 1, 'An ice giant that rotates nearly on its side.');
INSERT INTO public.planet VALUES (8, 'Neptune', 'Ice Giant', 1846, 460000000, 49244.00, true, true, 1, 'A distant ice giant with strong winds.');
INSERT INTO public.planet VALUES (9, 'Proxima b', 'Terrestrial', 2016, 500000000, 14500.00, true, false, 3, 'An exoplanet orbiting Proxima Centauri.');
INSERT INTO public.planet VALUES (10, 'Kepler-452b', 'Super Earth', 2015, 600000000, 18000.00, true, false, 4, 'A possibly rocky exoplanet orbiting Alpheratz.');
INSERT INTO public.planet VALUES (11, 'HD 209458 b', 'Gas Giant', 1999, 500000000, 144000.00, true, true, 5, 'A hot Jupiter exoplanet orbiting Mirach.');
INSERT INTO public.planet VALUES (12, 'M33-X7 I', 'Gas Giant', 2020, 400000000, 125000.00, true, true, 6, 'A hypothetical gas giant in the M33-X7 system.');


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Sun', 'G-type', -1, 460000000, 1.00, true, true, 1, 'The star at the center of the Solar System.');
INSERT INTO public.star VALUES (2, 'Sirius', 'A-type', -100, 242000000, 2.06, true, true, 1, 'The brightest star visible from Earth.');
INSERT INTO public.star VALUES (3, 'Proxima Centauri', 'M-type', 1915, 485000000, 0.14, true, true, 1, 'The closest known star to the Sun.');
INSERT INTO public.star VALUES (4, 'Alpheratz', 'B-type', 964, 600000000, 3.60, true, true, 2, 'A bright star in the Andromeda constellation region.');
INSERT INTO public.star VALUES (5, 'Mirach', 'M-type', 964, 200000000, 100.00, true, true, 2, 'A red giant star in Andromeda.');
INSERT INTO public.star VALUES (6, 'M33-X7', 'X-ray Binary', 2007, 500000000, 15.00, true, true, 3, 'An X-ray binary system in the Triangulum Galaxy.');


--
-- Name: asteroid_asteroid_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.asteroid_asteroid_id_seq', 3, true);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 6, true);


--
-- Name: moon_moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_moon_id_seq', 20, true);


--
-- Name: planet_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_planet_id_seq', 12, true);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_id_seq', 6, true);


--
-- Name: asteroid asteroid_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.asteroid
    ADD CONSTRAINT asteroid_pkey PRIMARY KEY (asteroid_id);


--
-- Name: galaxy galaxy_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_pkey PRIMARY KEY (galaxy_id);


--
-- Name: moon moon_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_pkey PRIMARY KEY (moon_id);


--
-- Name: planet planet_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_pkey PRIMARY KEY (planet_id);


--
-- Name: star star_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_pkey PRIMARY KEY (star_id);


--
-- Name: asteroid unique_asteroid_name; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.asteroid
    ADD CONSTRAINT unique_asteroid_name UNIQUE (name);


--
-- Name: moon unique_moon_name; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT unique_moon_name UNIQUE (name);


--
-- Name: galaxy unique_name; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT unique_name UNIQUE (name);


--
-- Name: planet unique_planet_name; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT unique_planet_name UNIQUE (name);


--
-- Name: star unique_star_name; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT unique_star_name UNIQUE (name);


--
-- Name: moon moon_planet_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_planet_id_fkey FOREIGN KEY (planet_id) REFERENCES public.planet(planet_id);


--
-- Name: planet planet_star_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_star_id_fkey FOREIGN KEY (star_id) REFERENCES public.star(star_id);


--
-- Name: star star_galaxy_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_galaxy_id_fkey FOREIGN KEY (galaxy_id) REFERENCES public.galaxy(galaxy_id);


--
-- PostgreSQL database dump complete
--

