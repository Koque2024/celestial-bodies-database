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
-- Name: cometas; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.cometas (
    cometas_id integer NOT NULL,
    name character varying(30) NOT NULL,
    description text,
    has_life boolean NOT NULL,
    is_spherical boolean NOT NULL,
    age_in_millions_of_years integer,
    planet_types integer,
    galaxy_types integer,
    distance_from_earth numeric
);


ALTER TABLE public.cometas OWNER TO freecodecamp;

--
-- Name: cometas_cometas_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.cometas_cometas_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.cometas_cometas_id_seq OWNER TO freecodecamp;

--
-- Name: cometas_cometas_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.cometas_cometas_id_seq OWNED BY public.cometas.cometas_id;


--
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    galaxy_id integer NOT NULL,
    name character varying(30) NOT NULL,
    description text,
    has_life boolean NOT NULL,
    is_spherical boolean NOT NULL,
    age_in_millions_of_years integer,
    planet_types integer,
    galaxy_types integer,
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
    description text,
    has_life boolean NOT NULL,
    is_spherical boolean NOT NULL,
    age_in_millions_of_years integer,
    planet_types integer,
    galaxy_types integer,
    distance_from_earth numeric,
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
    description text,
    has_life boolean NOT NULL,
    is_spherical boolean NOT NULL,
    age_in_millions_of_years integer,
    planet_types integer,
    galaxy_types integer,
    distance_from_earth numeric,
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
    description text,
    has_life boolean NOT NULL,
    is_spherical boolean NOT NULL,
    age_in_millions_of_years integer,
    planet_types integer,
    galaxy_types integer,
    distance_from_earth numeric,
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
-- Name: cometas cometas_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.cometas ALTER COLUMN cometas_id SET DEFAULT nextval('public.cometas_cometas_id_seq'::regclass);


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
-- Data for Name: cometas; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.cometas VALUES (1, 'Halley', 'Famous comet', false, false, 4600, NULL, NULL, 0.6);
INSERT INTO public.cometas VALUES (2, 'HaleBopp', 'Bright comet', false, false, 4500, NULL, NULL, 7);
INSERT INTO public.cometas VALUES (3, 'Encke', 'Short comet', false, false, 4500, NULL, NULL, 3);
INSERT INTO public.cometas VALUES (4, 'Hyakutake', '1996 comet', false, false, 4500, NULL, NULL, 15);
INSERT INTO public.cometas VALUES (5, 'Tempel1', 'Deep impact target', false, false, 4500, NULL, NULL, 4);
INSERT INTO public.cometas VALUES (6, 'Comet6', 'Example', false, false, 4500, NULL, NULL, 6);
INSERT INTO public.cometas VALUES (7, 'Comet7', 'Example', false, false, 4500, NULL, NULL, 7);
INSERT INTO public.cometas VALUES (8, 'Comet8', 'Example', false, false, 4500, NULL, NULL, 8);
INSERT INTO public.cometas VALUES (9, 'Comet9', 'Example', false, false, 4500, NULL, NULL, 9);
INSERT INTO public.cometas VALUES (10, 'Comet10', 'Example', false, false, 4500, NULL, NULL, 10);
INSERT INTO public.cometas VALUES (11, 'Comet11', 'Example', false, false, 4500, NULL, NULL, 11);
INSERT INTO public.cometas VALUES (12, 'Comet12', 'Example', false, false, 4500, NULL, NULL, 12);
INSERT INTO public.cometas VALUES (13, 'Comet13', 'Example', false, false, 4500, NULL, NULL, 13);
INSERT INTO public.cometas VALUES (14, 'Comet14', 'Example', false, false, 4500, NULL, NULL, 14);
INSERT INTO public.cometas VALUES (15, 'Comet15', 'Example', false, false, 4500, NULL, NULL, 15);
INSERT INTO public.cometas VALUES (16, 'Comet16', 'Example', false, false, 4500, NULL, NULL, 16);
INSERT INTO public.cometas VALUES (17, 'Comet17', 'Example', false, false, 4500, NULL, NULL, 17);
INSERT INTO public.cometas VALUES (18, 'Comet18', 'Example', false, false, 4500, NULL, NULL, 18);
INSERT INTO public.cometas VALUES (19, 'Comet19', 'Example', false, false, 4500, NULL, NULL, 19);
INSERT INTO public.cometas VALUES (20, 'Comet20', 'Example', false, false, 4500, NULL, NULL, 20);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Milky Way', 'Home galaxy', false, true, 13600, NULL, 1, 0);
INSERT INTO public.galaxy VALUES (2, 'Andromeda', 'Nearest big galaxy', false, true, 10000, NULL, 1, 2537000);
INSERT INTO public.galaxy VALUES (3, 'Triangulum', 'Spiral galaxy', false, true, 12000, NULL, 1, 3000000);
INSERT INTO public.galaxy VALUES (4, 'Whirlpool', 'Interacting galaxy', false, true, 11000, NULL, 2, 23000000);
INSERT INTO public.galaxy VALUES (5, 'Sombrero', 'Bright core galaxy', false, true, 13000, NULL, 2, 29000000);
INSERT INTO public.galaxy VALUES (6, 'Pinwheel', 'Face spiral', false, true, 9000, NULL, 1, 21000000);
INSERT INTO public.galaxy VALUES (7, 'Cartwheel', 'Ring galaxy', false, true, 10000, NULL, 3, 500000000);
INSERT INTO public.galaxy VALUES (8, 'BlackEye', 'Dark band galaxy', false, true, 12000, NULL, 2, 17000000);
INSERT INTO public.galaxy VALUES (9, 'NGC1300', 'Barred spiral', false, true, 11000, NULL, 1, 61000000);
INSERT INTO public.galaxy VALUES (10, 'NGC4993', 'Elliptical galaxy', false, true, 11000, NULL, 4, 140000000);
INSERT INTO public.galaxy VALUES (11, 'Hoag', 'Ring galaxy', false, true, 10000, NULL, 3, 600000000);
INSERT INTO public.galaxy VALUES (12, 'LargeMagCloud', 'Satellite galaxy', false, true, 13000, NULL, 5, 163000);
INSERT INTO public.galaxy VALUES (13, 'SmallMagCloud', 'Dwarf galaxy', false, true, 12000, NULL, 5, 200000);
INSERT INTO public.galaxy VALUES (14, 'CentaurusA', 'Peculiar galaxy', false, true, 10000, NULL, 2, 13000000);
INSERT INTO public.galaxy VALUES (15, 'Messier87', 'Supergiant galaxy', false, true, 12000, NULL, 4, 53000000);
INSERT INTO public.galaxy VALUES (16, 'Galaxy16', 'Example galaxy', false, true, 10000, NULL, 2, 90000000);
INSERT INTO public.galaxy VALUES (17, 'Galaxy17', 'Example galaxy', false, true, 10000, NULL, 2, 80000000);
INSERT INTO public.galaxy VALUES (18, 'Galaxy18', 'Example galaxy', false, true, 10000, NULL, 2, 70000000);
INSERT INTO public.galaxy VALUES (19, 'Galaxy19', 'Example galaxy', false, true, 10000, NULL, 2, 60000000);
INSERT INTO public.galaxy VALUES (20, 'Galaxy20', 'Example galaxy', false, true, 10000, NULL, 2, 50000000);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'Moon', 'Earth moon', false, true, 4500, NULL, NULL, 0.384, 3);
INSERT INTO public.moon VALUES (2, 'Phobos', 'Mars moon', false, false, 4500, NULL, NULL, 0.0009, 4);
INSERT INTO public.moon VALUES (3, 'Deimos', 'Mars moon', false, false, 4500, NULL, NULL, 0.0023, 4);
INSERT INTO public.moon VALUES (4, 'Io', 'Jupiter moon', false, true, 4500, NULL, NULL, 628, 5);
INSERT INTO public.moon VALUES (5, 'Europa', 'Ocean moon', false, true, 4500, NULL, NULL, 628, 5);
INSERT INTO public.moon VALUES (6, 'Ganymede', 'Largest moon', false, true, 4500, NULL, NULL, 628, 5);
INSERT INTO public.moon VALUES (7, 'Callisto', 'Crater moon', false, true, 4500, NULL, NULL, 628, 5);
INSERT INTO public.moon VALUES (8, 'Titan', 'Saturn moon', false, true, 4500, NULL, NULL, 1434, 6);
INSERT INTO public.moon VALUES (9, 'Enceladus', 'Ice geysers', false, true, 4500, NULL, NULL, 1434, 6);
INSERT INTO public.moon VALUES (10, 'Mimas', 'Icy moon', false, true, 4500, NULL, NULL, 1434, 6);
INSERT INTO public.moon VALUES (11, 'Triton', 'Neptune moon', false, true, 4500, NULL, NULL, 4495, 8);
INSERT INTO public.moon VALUES (12, 'Charon', 'Pluto moon', false, true, 4500, NULL, NULL, 5900, 9);
INSERT INTO public.moon VALUES (13, 'Oberon', 'Uranus moon', false, true, 4500, NULL, NULL, 2871, 7);
INSERT INTO public.moon VALUES (14, 'Titania', 'Uranus moon', false, true, 4500, NULL, NULL, 2871, 7);
INSERT INTO public.moon VALUES (15, 'Rhea', 'Saturn moon', false, true, 4500, NULL, NULL, 1434, 6);
INSERT INTO public.moon VALUES (16, 'Dione', 'Saturn moon', false, true, 4500, NULL, NULL, 1434, 6);
INSERT INTO public.moon VALUES (17, 'Tethys', 'Saturn moon', false, true, 4500, NULL, NULL, 1434, 6);
INSERT INTO public.moon VALUES (18, 'Hyperion', 'Irregular moon', false, false, 4500, NULL, NULL, 1434, 6);
INSERT INTO public.moon VALUES (19, 'Miranda', 'Uranus moon', false, true, 4500, NULL, NULL, 2871, 7);
INSERT INTO public.moon VALUES (20, 'Ariel', 'Uranus moon', false, true, 4500, NULL, NULL, 2871, 7);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Mercury', 'Rock planet', false, true, 4500, 1, NULL, 77, 1);
INSERT INTO public.planet VALUES (2, 'Venus', 'Hot planet', false, true, 4500, 1, NULL, 261, 1);
INSERT INTO public.planet VALUES (3, 'Earth', 'Life planet', true, true, 4500, 1, NULL, 0, 1);
INSERT INTO public.planet VALUES (4, 'Mars', 'Red planet', false, true, 4500, 1, NULL, 225, 1);
INSERT INTO public.planet VALUES (5, 'Jupiter', 'Gas giant', false, true, 4500, 2, NULL, 778, 1);
INSERT INTO public.planet VALUES (6, 'Saturn', 'Ring planet', false, true, 4500, 2, NULL, 1434, 1);
INSERT INTO public.planet VALUES (7, 'Uranus', 'Ice giant', false, true, 4500, 3, NULL, 2871, 1);
INSERT INTO public.planet VALUES (8, 'Neptune', 'Ice giant', false, true, 4500, 3, NULL, 4495, 1);
INSERT INTO public.planet VALUES (9, 'Planet9', 'Exoplanet', false, true, 4000, 4, NULL, 600, 2);
INSERT INTO public.planet VALUES (10, 'Planet10', 'Exoplanet', false, true, 4800, 4, NULL, 4, 2);
INSERT INTO public.planet VALUES (11, 'Planet11', 'Exoplanet', false, true, 7000, 4, NULL, 20, 3);
INSERT INTO public.planet VALUES (12, 'Planet12', 'Exoplanet', false, true, 4000, 2, NULL, 159, 4);
INSERT INTO public.planet VALUES (13, 'Planet13', 'Exoplanet', false, true, 2000, 2, NULL, 870, 5);
INSERT INTO public.planet VALUES (14, 'Planet14', 'Exoplanet', false, true, 6000, 4, NULL, 1400, 6);
INSERT INTO public.planet VALUES (15, 'Planet15', 'Exoplanet', false, true, 7600, 4, NULL, 39, 7);
INSERT INTO public.planet VALUES (16, 'Planet16', 'Example', false, true, 5000, 1, NULL, 100, 8);
INSERT INTO public.planet VALUES (17, 'Planet17', 'Example', false, true, 5000, 1, NULL, 120, 9);
INSERT INTO public.planet VALUES (18, 'Planet18', 'Example', false, true, 5000, 1, NULL, 140, 10);
INSERT INTO public.planet VALUES (19, 'Planet19', 'Example', false, true, 5000, 1, NULL, 160, 11);
INSERT INTO public.planet VALUES (20, 'Planet20', 'Example', false, true, 5000, 1, NULL, 180, 12);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Sun', 'Solar star', false, true, 4600, NULL, NULL, 0, 1);
INSERT INTO public.star VALUES (2, 'Proxima', 'Closest star', false, true, 4500, NULL, NULL, 4, 1);
INSERT INTO public.star VALUES (3, 'Sirius', 'Bright star', false, true, 300, NULL, NULL, 8, 1);
INSERT INTO public.star VALUES (4, 'Betelgeuse', 'Red giant', false, true, 10000, NULL, NULL, 642, 1);
INSERT INTO public.star VALUES (5, 'Rigel', 'Blue giant', false, true, 8000, NULL, NULL, 860, 1);
INSERT INTO public.star VALUES (6, 'Vega', 'Lyra star', false, true, 455, NULL, NULL, 25, 1);
INSERT INTO public.star VALUES (7, 'Altair', 'Fast star', false, true, 1000, NULL, NULL, 16, 1);
INSERT INTO public.star VALUES (8, 'Polaris', 'North star', false, true, 7000, NULL, NULL, 433, 1);
INSERT INTO public.star VALUES (9, 'Deneb', 'Bright star', false, true, 10000, NULL, NULL, 2600, 1);
INSERT INTO public.star VALUES (10, 'Antares', 'Red giant', false, true, 12000, NULL, NULL, 550, 1);
INSERT INTO public.star VALUES (11, 'Fomalhaut', 'Young star', false, true, 440, NULL, NULL, 25, 2);
INSERT INTO public.star VALUES (12, 'Arcturus', 'Orange giant', false, true, 7300, NULL, NULL, 36, 1);
INSERT INTO public.star VALUES (13, 'Spica', 'Binary star', false, true, 12000, NULL, NULL, 250, 1);
INSERT INTO public.star VALUES (14, 'Aldebaran', 'Red giant', false, true, 6500, NULL, NULL, 65, 1);
INSERT INTO public.star VALUES (15, 'Capella', 'Multi star', false, true, 6000, NULL, NULL, 43, 1);
INSERT INTO public.star VALUES (16, 'Star16', 'Example star', false, true, 5000, NULL, NULL, 100, 3);
INSERT INTO public.star VALUES (17, 'Star17', 'Example star', false, true, 5000, NULL, NULL, 120, 4);
INSERT INTO public.star VALUES (18, 'Star18', 'Example star', false, true, 5000, NULL, NULL, 140, 5);
INSERT INTO public.star VALUES (19, 'Star19', 'Example star', false, true, 5000, NULL, NULL, 160, 6);
INSERT INTO public.star VALUES (20, 'Star20', 'Example star', false, true, 5000, NULL, NULL, 180, 7);


--
-- Name: cometas_cometas_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.cometas_cometas_id_seq', 20, true);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 20, true);


--
-- Name: moon_moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_moon_id_seq', 20, true);


--
-- Name: planet_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_planet_id_seq', 20, true);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_id_seq', 20, true);


--
-- Name: cometas cometas_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.cometas
    ADD CONSTRAINT cometas_name_key UNIQUE (name);


--
-- Name: cometas cometas_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.cometas
    ADD CONSTRAINT cometas_pkey PRIMARY KEY (cometas_id);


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

