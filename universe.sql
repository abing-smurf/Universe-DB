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
    description text NOT NULL,
    size integer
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
    description text NOT NULL,
    is_bright boolean,
    size integer,
    distance_from_earth numeric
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
    description text NOT NULL,
    is_spherical boolean,
    size integer,
    surface_type text,
    planet_id integer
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
    description text NOT NULL,
    has_water boolean,
    age integer,
    size numeric,
    star_id integer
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
    description text NOT NULL,
    size integer,
    age integer,
    color text,
    galaxy_id integer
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

INSERT INTO public.asteroid VALUES (1, 'Ceres', 'The largest object in the main asteroid belt.', 940);
INSERT INTO public.asteroid VALUES (2, 'Pallas', 'The second asteroid ever discovered in history.', 512);
INSERT INTO public.asteroid VALUES (3, 'Vesta', 'A massive asteroid and one of the largest in our system.', 525);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Milky Way', 'Our home spiral galaxy.', true, 100000, 0);
INSERT INTO public.galaxy VALUES (2, 'Andromeda', 'The nearest major galaxy to us.', true, 220000, 2.5);
INSERT INTO public.galaxy VALUES (3, 'Triangulum', 'A smaller spiral in the Local Group.', true, 60000, 3.0);
INSERT INTO public.galaxy VALUES (4, 'Sombrero', 'Known for its bright nucleus.', true, 50000, 29.3);
INSERT INTO public.galaxy VALUES (5, 'Whirlpool', 'A classic spiral galaxy.', true, 60000, 23.5);
INSERT INTO public.galaxy VALUES (6, 'Black Eye', 'Has a dark band of absorbing dust.', true, 52000, 17.0);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'Luna', 'Earths only natural satellite', true, 1737, 'Regolith', 1);
INSERT INTO public.moon VALUES (2, 'Phobos', 'Larger moon of Mars', false, 11, 'Dusty', 2);
INSERT INTO public.moon VALUES (3, 'Deimos', 'Smaller moon of Mars', false, 6, 'Smooth', 2);
INSERT INTO public.moon VALUES (4, 'Io', 'Most volcanically active body', true, 1821, 'Sulfuric', 3);
INSERT INTO public.moon VALUES (5, 'Europa', 'Icy moon with subsurface ocean', true, 1560, 'Ice', 3);
INSERT INTO public.moon VALUES (6, 'Ganymede', 'Largest moon in solar system', true, 2634, 'Silicate rock', 3);
INSERT INTO public.moon VALUES (7, 'Callisto', 'Heavily cratered moon', true, 2410, 'Ice/Rock', 3);
INSERT INTO public.moon VALUES (8, 'Titan', 'Moon with thick atmosphere', true, 2574, 'Nitrogen ice', 4);
INSERT INTO public.moon VALUES (9, 'Enceladus', 'Has water-rich plumes', true, 252, 'Ice', 4);
INSERT INTO public.moon VALUES (10, 'Mimas', 'Looks like the Death Star', true, 198, 'Cratered', 4);
INSERT INTO public.moon VALUES (11, 'Triton', 'Orbits backwards', true, 1353, 'Nitrogen frost', 5);
INSERT INTO public.moon VALUES (12, 'Proteus', 'Highly irregular shape', false, 210, 'Icy', 5);
INSERT INTO public.moon VALUES (13, 'Nereid', 'Highly eccentric orbit', false, 170, 'Rocky', 5);
INSERT INTO public.moon VALUES (14, 'Charon', 'Plutos largest moon', true, 606, 'Water ice', 6);
INSERT INTO public.moon VALUES (15, 'Hydra', 'Outer moon of Pluto', false, 25, 'Icy', 6);
INSERT INTO public.moon VALUES (16, 'Nix', 'Smallest moon of Pluto', false, 23, 'Icy', 6);
INSERT INTO public.moon VALUES (17, 'Titania', 'Largest moon of Uranus', true, 788, 'Ice/Rock', 7);
INSERT INTO public.moon VALUES (18, 'Oberon', 'Oldest surface of Uranus moons', true, 761, 'Cratered', 7);
INSERT INTO public.moon VALUES (19, 'Umbriel', 'Darkest of the large moons', true, 584, 'Dark rock', 7);
INSERT INTO public.moon VALUES (20, 'Ariel', 'Brightest moon of Uranus', true, 578, 'Ice', 7);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Tatooine', 'Desert planet with two suns.', false, 5000, 10465, 1);
INSERT INTO public.planet VALUES (2, 'Hoth', 'Remote ice planet.', true, 4000, 7200, 1);
INSERT INTO public.planet VALUES (3, 'Dagobah', 'World of swamps and forests.', true, 6000, 8900, 2);
INSERT INTO public.planet VALUES (4, 'Bespin', 'Gas giant with a Cloud City.', false, 8000, 118000, 2);
INSERT INTO public.planet VALUES (5, 'Endor', 'Forest planet-like body.', true, 3500, 4900, 3);
INSERT INTO public.planet VALUES (6, 'Naboo', 'Planet with a plasma core.', true, 4500, 12120, 3);
INSERT INTO public.planet VALUES (7, 'Coruscant', 'City-covered planet.', false, 9000, 12240, 4);
INSERT INTO public.planet VALUES (8, 'Kamino', 'Ocean world.', true, 2000, 19720, 4);
INSERT INTO public.planet VALUES (9, 'Geonosis', 'Desert planet with rings.', false, 5500, 11370, 5);
INSERT INTO public.planet VALUES (10, 'Mustafar', 'Volcanic world.', false, 1000, 4200, 5);
INSERT INTO public.planet VALUES (11, 'Alderaan', 'Mountainous planet.', true, 4800, 12500, 6);
INSERT INTO public.planet VALUES (12, 'Jakku', 'Desert junkyard.', false, 3000, 6400, 6);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Sun', 'Yellow dwarf', 1392700, 4600, 'Yellow', 1);
INSERT INTO public.star VALUES (2, 'Sirius', 'Brightest star', 2381000, 242, 'White', 1);
INSERT INTO public.star VALUES (3, 'Betelgeuse', 'Red supergiant', 900000000, 10, 'Red', 1);
INSERT INTO public.star VALUES (4, 'Rigel', 'Blue supergiant', 100000000, 8, 'Blue', 1);
INSERT INTO public.star VALUES (5, 'Vega', 'Blue-white star', 3800000, 455, 'White', 1);
INSERT INTO public.star VALUES (6, 'Antares', 'Red supergiant', 700000000, 12, 'Red', 1);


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
-- Name: asteroid asteroid_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.asteroid
    ADD CONSTRAINT asteroid_name_key UNIQUE (name);


--
-- Name: asteroid asteroid_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.asteroid
    ADD CONSTRAINT asteroid_pkey PRIMARY KEY (asteroid_id);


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
-- Name: moon moon_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_name_key UNIQUE (name);


--
-- Name: moon moon_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_pkey PRIMARY KEY (moon_id);


--
-- Name: planet planet_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_name_key UNIQUE (name);


--
-- Name: planet planet_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_pkey PRIMARY KEY (planet_id);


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

