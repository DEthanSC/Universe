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
-- Name: comet; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.comet (
    comet_id integer NOT NULL,
    name character varying(100) NOT NULL,
    is_spherical boolean NOT NULL,
    age_in_millions_of_years integer NOT NULL,
    description text NOT NULL
);


ALTER TABLE public.comet OWNER TO freecodecamp;

--
-- Name: comet_comet_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.comet_comet_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.comet_comet_id_seq OWNER TO freecodecamp;

--
-- Name: comet_comet_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.comet_comet_id_seq OWNED BY public.comet.comet_id;


--
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    galaxy_id integer NOT NULL,
    name character varying(100) NOT NULL,
    has_life boolean,
    age_in_millions_of_years integer,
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
    name character varying(100) NOT NULL,
    planet_id integer NOT NULL,
    is_spherical boolean NOT NULL,
    age_in_millions_of_years integer NOT NULL,
    description text NOT NULL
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
    star_id integer NOT NULL,
    planet_types character varying(50) NOT NULL,
    has_life boolean NOT NULL,
    is_spherical boolean NOT NULL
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
    is_spherical boolean,
    age_in_millions_of_years integer,
    distance_from_earth numeric,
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
-- Name: comet comet_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.comet ALTER COLUMN comet_id SET DEFAULT nextval('public.comet_comet_id_seq'::regclass);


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
-- Data for Name: comet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.comet VALUES (1, 'Halley', false, 4500, 'The most famous periodic comet, visible from Earth every 75-76 years.');
INSERT INTO public.comet VALUES (2, 'Hale-Bopp', false, 4500, 'One of the brightest comets of the 20th century, visible to the naked eye for 18 months.');
INSERT INTO public.comet VALUES (3, 'Encke', false, 4500, 'A periodic comet that completes an orbit of the Sun once every 3.3 years.');
INSERT INTO public.comet VALUES (4, 'Shoemaker-Levy 9', false, 4500, 'Famous for colliding with the planet Jupiter in 1994.');
INSERT INTO public.comet VALUES (5, 'Andromeda-Drifter', false, 5000, 'A hypothetical interstellar comet originating from the Andromeda galaxy.');
INSERT INTO public.comet VALUES (6, 'Comet-Tail-X1', false, 10, 'A young comet composed of debris from the Comet Galaxys intense gas stripping.');


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Milky Way', true, 13800, 'The Milky Way is the barred spiral galaxy that contains our Solar System. Its name derives from its appearance as a dim, milky band of light arching across the night sky, visible in dark locations. At the very center of our galaxy, there is a supermassive black hole known as Sagittarius A.');
INSERT INTO public.galaxy VALUES (2, 'Black Eye', false, 13200, 'Named for the spectacular dark band of light-absorbing dust in front of its bright nucleus.');
INSERT INTO public.galaxy VALUES (3, 'Andromeda', false, 10000, 'It is the closest spiral galaxy to the Milky Way and the most distant object visible to the naked eye. Andromeda and the Milky Way are on a collision course; they will merge into a single galaxy in about 4.5 billion years.');
INSERT INTO public.galaxy VALUES (4, 'Triangulum', false, 12000, 'A spiral galaxy located in the constellation Triangulum, known for its intense star formation. It is one of the most distant objects that can be seen with the naked eye under extremely dark sky conditions.');
INSERT INTO public.galaxy VALUES (5, 'Comet', false, 12000, 'A spiral galaxy being stretched by the ram pressure of the Abell 2667 galaxy cluster. It travels at over 3.5 million km/h, creating a tail of stars and gas similar to that of a comet.');
INSERT INTO public.galaxy VALUES (6, 'Abell 2667', false, 12000, 'A massive galaxy cluster that acts as a gravitational lens, distorting the light from distant objects. Its gravity is so strong that it amplifies light from galaxies located far behind it, acting as a natural telescope.');


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'Moon', 1, true, 4500, 'The Earth''s only natural satellite.');
INSERT INTO public.moon VALUES (2, 'Phobos', 2, false, 4000, 'The larger and inner of the two natural satellites of Mars.');
INSERT INTO public.moon VALUES (3, 'Deimos', 2, false, 4000, 'The smaller and outermost of the two natural satellites of Mars.');
INSERT INTO public.moon VALUES (4, 'Io', 3, true, 4500, 'The innermost and third-largest of the four Galilean moons of Jupiter.');
INSERT INTO public.moon VALUES (5, 'Europa', 3, true, 4500, 'The smallest of the four Galilean moons orbiting Jupiter.');
INSERT INTO public.moon VALUES (6, 'Ganymede', 3, true, 4500, 'The largest and most massive natural satellite of Jupiter and in the Solar System.');
INSERT INTO public.moon VALUES (7, 'Callisto', 3, true, 4500, 'The second-largest moon of Jupiter and the third-largest in the Solar System.');
INSERT INTO public.moon VALUES (8, 'Titan', 10, true, 4500, 'The largest moon of Saturn and the only known moon to have a dense atmosphere.');
INSERT INTO public.moon VALUES (9, 'Enceladus', 10, true, 4500, 'A small, icy moon of Saturn known for its geysers of water ice.');
INSERT INTO public.moon VALUES (10, 'Mimas', 10, true, 4500, 'A moon of Saturn with a massive crater, making it resemble the Death Star.');
INSERT INTO public.moon VALUES (11, 'Iapetus', 10, true, 4500, 'Saturns third-largest moon, known for its distinct two-toned coloring.');
INSERT INTO public.moon VALUES (12, 'Rhea', 10, true, 4500, 'The second-largest moon of Saturn, composed mostly of water ice.');
INSERT INTO public.moon VALUES (13, 'Dione', 10, true, 4500, 'A moon of Saturn with a heavily cratered surface and bright ice cliffs.');
INSERT INTO public.moon VALUES (14, 'Tethys', 10, true, 4500, 'A mid-sized icy moon of Saturn with a giant impact crater named Odysseus.');
INSERT INTO public.moon VALUES (15, 'Titania', 11, true, 4500, 'The largest moon of Uranus, named after the Queen of the Fairies.');
INSERT INTO public.moon VALUES (16, 'Oberon', 11, true, 4500, 'The outermost major moon of Uranus, heavily cratered and ancient.');
INSERT INTO public.moon VALUES (17, 'Umbriel', 11, true, 4500, 'A dark moon of Uranus, reflecting only half as much light as Ariel.');
INSERT INTO public.moon VALUES (18, 'Ariel', 11, true, 4500, 'The brightest and possibly youngest moon of Uranus.');
INSERT INTO public.moon VALUES (19, 'Miranda', 11, true, 4500, 'A small moon of Uranus with the most extreme and varied topography known.');
INSERT INTO public.moon VALUES (20, 'Triton', 12, true, 4500, 'The largest moon of Neptune, which orbits in the opposite direction of its planets rotation.');
INSERT INTO public.moon VALUES (21, 'Proteus', 12, false, 4500, 'A large, irregularly shaped moon of Neptune.');
INSERT INTO public.moon VALUES (22, 'Nereid', 12, false, 4500, 'A moon of Neptune with one of the most eccentric orbits in the Solar System.');
INSERT INTO public.moon VALUES (23, 'Charon', 13, true, 4500, 'The largest satellite of the dwarf planet Pluto (ID 13 assuming Pluto).');
INSERT INTO public.moon VALUES (24, 'Sirius-Prime-Alpha', 4, true, 300, 'A hypothetical volcanic moon orbiting Sirius b-1.');
INSERT INTO public.moon VALUES (25, 'Andromeda-Shadow', 5, false, 5000, 'An irregular rocky moon captured by the gravity of PA-99-N2 b.');
INSERT INTO public.moon VALUES (26, 'Triangulum-Ice', 6, true, 100, 'A young, frozen moon orbiting the gas giant M33-Blue-P1.');


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Earth', 1, 'Terrestrial', true, true);
INSERT INTO public.planet VALUES (2, 'Mars', 1, 'Terrestrial', false, true);
INSERT INTO public.planet VALUES (3, 'Jupiter', 1, 'Gas Giant', false, true);
INSERT INTO public.planet VALUES (4, 'Sirius b-1', 2, 'Gas Giant', false, true);
INSERT INTO public.planet VALUES (5, 'PA-99-N2 b', 3, 'Super-Earth', false, true);
INSERT INTO public.planet VALUES (6, 'M33-Blue-P1', 4, 'Gas Giant', false, true);
INSERT INTO public.planet VALUES (7, 'M64-Dust-P1', 5, 'Rocky', false, true);
INSERT INTO public.planet VALUES (8, 'Comet-Tail-P1', 6, 'Protoplanet', false, true);
INSERT INTO public.planet VALUES (9, 'Venus', 1, 'Terrestrial', false, true);
INSERT INTO public.planet VALUES (10, 'Saturn', 1, 'Gas Giant', false, true);
INSERT INTO public.planet VALUES (11, 'Uranus', 1, 'Ice Giant', false, true);
INSERT INTO public.planet VALUES (12, 'Neptune', 1, 'Ice Giant', false, true);
INSERT INTO public.planet VALUES (13, 'Sirius b-2', 2, 'Rocky', false, true);
INSERT INTO public.planet VALUES (14, 'Sirius b-3', 2, 'Ice Giant', false, true);
INSERT INTO public.planet VALUES (15, 'PA-99-N2 c', 3, 'Gas Giant', false, true);
INSERT INTO public.planet VALUES (16, 'PA-99-N2 d', 3, 'Rocky', false, true);
INSERT INTO public.planet VALUES (17, 'M33-Blue-P2', 4, 'Gas Giant', false, true);
INSERT INTO public.planet VALUES (18, 'M64-Dust-P2', 5, 'Ice Giant', false, true);
INSERT INTO public.planet VALUES (19, 'Comet-Tail-P2', 6, 'Protoplanet', false, true);
INSERT INTO public.planet VALUES (20, 'Betelgeuse-b', 7, 'Gas Giant', false, true);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Sun', true, 4600, 0, 1);
INSERT INTO public.star VALUES (2, 'Sirius', true, 300, 8.6, 1);
INSERT INTO public.star VALUES (3, 'PA-99-N2', true, 5000, 2500000, 3);
INSERT INTO public.star VALUES (4, 'B-Type Supergiant', true, 100, 2700000, 4);
INSERT INTO public.star VALUES (5, 'Striped Stars', true, 5000, 17000000, 2);
INSERT INTO public.star VALUES (6, 'Young Blue Stars', true, 50, 3200000000, 5);
INSERT INTO public.star VALUES (7, 'Betelgeuse', true, 10, 642, 1);


--
-- Name: comet_comet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.comet_comet_id_seq', 6, true);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 6, true);


--
-- Name: moon_moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_moon_id_seq', 26, true);


--
-- Name: planet_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_planet_id_seq', 20, true);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_id_seq', 7, true);


--
-- Name: comet comet_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.comet
    ADD CONSTRAINT comet_name_key UNIQUE (name);


--
-- Name: comet comet_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.comet
    ADD CONSTRAINT comet_pkey PRIMARY KEY (comet_id);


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

