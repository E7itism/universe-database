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
-- Name: civilization; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.civilization (
    civilization_id integer NOT NULL,
    name character varying(100) NOT NULL,
    planet_id integer,
    tech_level character varying(50),
    status character varying(50) NOT NULL,
    population bigint NOT NULL,
    code character varying(10)
);


ALTER TABLE public.civilization OWNER TO freecodecamp;

--
-- Name: civilization_civilization_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.civilization_civilization_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.civilization_civilization_id_seq OWNER TO freecodecamp;

--
-- Name: civilization_civilization_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.civilization_civilization_id_seq OWNED BY public.civilization.civilization_id;


--
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    galaxy_id integer NOT NULL,
    name character varying(100),
    type text NOT NULL,
    distance_from_earth bigint NOT NULL,
    has_life boolean NOT NULL,
    code character varying(10)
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
    name character varying(100) NOT NULL,
    shape character varying(30) NOT NULL,
    color character varying(50),
    planet_id integer,
    code character varying(10)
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
    name character varying(100) NOT NULL,
    has_life boolean,
    has_oxygen boolean,
    type character varying(50) NOT NULL,
    population_of_human_life_forms bigint,
    oxygen_level numeric(2,2),
    star_id integer,
    code character varying(10),
    surface_temp integer,
    gravity integer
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
    name character varying(100) NOT NULL,
    galaxy_id integer,
    color character varying(30) NOT NULL,
    type character varying(50),
    code character varying(10)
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
-- Name: civilization civilization_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.civilization ALTER COLUMN civilization_id SET DEFAULT nextval('public.civilization_civilization_id_seq'::regclass);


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
-- Data for Name: civilization; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.civilization VALUES (1, 'Humans', 1, 'Industrial', 'Active', 20000000, 'CIV-001');
INSERT INTO public.civilization VALUES (2, 'Neanderthals', 1, 'Pre-Industrial', 'Extinct', 5000000, 'CIV-002');
INSERT INTO public.civilization VALUES (3, 'Keplerions', 11, 'Interstellar', 'Active', 9000000, 'CIV-003');


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Milky Way', 'Spiral', 0, true, 'GAL-001');
INSERT INTO public.galaxy VALUES (2, 'Andromeda', 'Spiral', 2537000, false, 'GAL-002');
INSERT INTO public.galaxy VALUES (3, 'Triangulum', 'Spiral', 3000000, false, 'GAL-003');
INSERT INTO public.galaxy VALUES (4, 'Whirlpool', 'Spiral', 23000000, false, 'GAL-004');
INSERT INTO public.galaxy VALUES (5, 'Sombrero', 'Elliptical', 28000000, false, 'GAL-005');
INSERT INTO public.galaxy VALUES (6, 'Black Eye', 'Spiral', 17000000, false, 'GAL-006');


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'Moon', 'Spherical', 'Grey', 1, 'MON-001');
INSERT INTO public.moon VALUES (2, 'Phobos', 'Irregular', 'Brown', 2, 'MON-002');
INSERT INTO public.moon VALUES (3, 'Deimos', 'Irregular', 'Tan', 2, 'MON-003');
INSERT INTO public.moon VALUES (4, 'Europa', 'Spherical', 'White', 3, 'MON-004');
INSERT INTO public.moon VALUES (5, 'Ganymede', 'Spherical', 'Grey-Brown', 3, 'MON-005');
INSERT INTO public.moon VALUES (6, 'Callisto', 'Spherical', 'Dark Grey', 3, 'MON-006');
INSERT INTO public.moon VALUES (7, 'Io', 'Spherical', 'Yellow', 3, 'MON-007');
INSERT INTO public.moon VALUES (8, 'Titan', 'Spherical', 'Orange', 4, 'MON-008');
INSERT INTO public.moon VALUES (9, 'Enceladus', 'Spherical', 'White', 4, 'MON-009');
INSERT INTO public.moon VALUES (10, 'Mimas', 'Spherical', 'Grey', 4, 'MON-010');
INSERT INTO public.moon VALUES (11, 'Iapetus', 'Spherical', 'Black-White', 4, 'MON-011');
INSERT INTO public.moon VALUES (12, 'Charon', 'Spherical', 'Grey', 5, 'MON-012');
INSERT INTO public.moon VALUES (13, 'Nix', 'Irregular', 'White', 5, 'MON-013');
INSERT INTO public.moon VALUES (14, 'Hydra', 'Irregular', 'Grey', 5, 'MON-014');
INSERT INTO public.moon VALUES (15, 'Himalia', 'Irregular', 'Brown', 3, 'MON-015');
INSERT INTO public.moon VALUES (16, 'Elara', 'Irregular', 'Dark Brown', 3, 'MON-016');
INSERT INTO public.moon VALUES (17, 'Triton', 'Spherical', 'Pink-Grey', 6, 'MON-017');
INSERT INTO public.moon VALUES (18, 'Nereid', 'Irregular', 'Grey', 6, 'MON-018');
INSERT INTO public.moon VALUES (19, 'Oberon', 'Spherical', 'Dark Grey', 7, 'MON-019');
INSERT INTO public.moon VALUES (20, 'Titania', 'Spherical', 'Grey', 7, 'MON-020');


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Earth', true, true, 'Terrestrial', 8000000000, 0.21, 1, 'PLN-001', NULL, NULL);
INSERT INTO public.planet VALUES (2, 'Mars', false, false, 'Terrestrial', 0, 0.00, 1, 'PLN-002', NULL, NULL);
INSERT INTO public.planet VALUES (3, 'Jupiter', false, false, 'Gas Giant', 0, 0.00, 1, 'PLN-003', NULL, NULL);
INSERT INTO public.planet VALUES (4, 'Saturn', false, false, 'Gas Giant', 0, 0.00, 1, 'PLN-004', NULL, NULL);
INSERT INTO public.planet VALUES (5, 'Titan', false, true, 'Moon-like', 0, 0.05, 1, 'PLN-005', NULL, NULL);
INSERT INTO public.planet VALUES (6, 'Proxima b', true, true, 'Super-Earth', 3100000000, 0.18, 3, 'PLN-006', NULL, NULL);
INSERT INTO public.planet VALUES (7, 'Proxima c', false, false, 'Super-Earth', 0, 0.00, 3, 'PLN-007', NULL, NULL);
INSERT INTO public.planet VALUES (8, 'Sirius III', false, false, 'Gas Giant', 0, 0.00, 2, 'PLN-008', NULL, NULL);
INSERT INTO public.planet VALUES (9, 'Vega Prime', true, true, 'Terrestrial', 1200000000, 0.22, 5, 'PLN-009', NULL, NULL);
INSERT INTO public.planet VALUES (10, 'Venus', false, false, 'Terrestrial', 0, 0.00, 1, 'PLN-010', NULL, NULL);
INSERT INTO public.planet VALUES (11, 'Kepler', true, true, 'Super-Earth', 4200000000, 0.19, 2, 'PLN-011', NULL, NULL);
INSERT INTO public.planet VALUES (12, 'Rigel IV', false, true, 'Ice Giant', 0, 0.03, 6, 'PLN-012', NULL, NULL);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Sun', 1, 'Yellow', 'Main Sequence', 'STR-001');
INSERT INTO public.star VALUES (2, 'Sirius', 1, 'Blue-White', 'Main Sequence', 'STR-002');
INSERT INTO public.star VALUES (3, 'Proxima', 1, 'Red', 'Red Dwarf', 'STR-003');
INSERT INTO public.star VALUES (4, 'Betelgeuse', 1, 'Red', 'Red Supergiant', 'STR-004');
INSERT INTO public.star VALUES (5, 'Vega', 2, 'White', 'Main Sequence', 'STR-005');
INSERT INTO public.star VALUES (6, 'Rigel', 3, 'Blue', 'Blue Supergiant', 'STR-006');


--
-- Name: civilization_civilization_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.civilization_civilization_id_seq', 3, true);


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
-- Name: civilization civilization_code_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.civilization
    ADD CONSTRAINT civilization_code_key UNIQUE (code);


--
-- Name: civilization civilization_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.civilization
    ADD CONSTRAINT civilization_pkey PRIMARY KEY (civilization_id);


--
-- Name: galaxy galaxy_code_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_code_key UNIQUE (code);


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
-- Name: moon moon_code_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_code_key UNIQUE (code);


--
-- Name: moon moon_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_pkey PRIMARY KEY (moon_id);


--
-- Name: planet planet_code_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_code_key UNIQUE (code);


--
-- Name: planet planet_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_pkey PRIMARY KEY (planet_id);


--
-- Name: star star_code_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_code_key UNIQUE (code);


--
-- Name: star star_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_pkey PRIMARY KEY (star_id);


--
-- Name: civilization civilization_planet_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.civilization
    ADD CONSTRAINT civilization_planet_id_fkey FOREIGN KEY (planet_id) REFERENCES public.planet(planet_id);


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

