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
-- Name: astroid; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.astroid (
    astroid_id integer NOT NULL,
    description text,
    has_life boolean NOT NULL,
    distance_from_earth integer,
    age_in_million_years integer,
    name character varying(20) NOT NULL
);


ALTER TABLE public.astroid OWNER TO freecodecamp;

--
-- Name: astroid_astroid_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.astroid_astroid_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.astroid_astroid_id_seq OWNER TO freecodecamp;

--
-- Name: astroid_astroid_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.astroid_astroid_id_seq OWNED BY public.astroid.astroid_id;


--
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    galaxy_id integer NOT NULL,
    description text,
    has_life boolean NOT NULL,
    distance_from_earth integer,
    age_in_million_years integer,
    radius numeric,
    name character varying(20) NOT NULL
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
    description text,
    has_life boolean NOT NULL,
    distance_from_earth integer,
    age_in_million_years integer,
    radius numeric,
    name character varying(20) NOT NULL,
    planet_id integer NOT NULL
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
    description text,
    has_life boolean NOT NULL,
    distance_from_earth integer,
    age_in_million_years integer,
    radius numeric,
    name character varying(20) NOT NULL,
    star_id integer NOT NULL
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
    description text,
    has_life boolean NOT NULL,
    distance_from_earth integer,
    age_in_million_years integer,
    radius numeric,
    name character varying(20) NOT NULL,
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
-- Name: astroid astroid_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.astroid ALTER COLUMN astroid_id SET DEFAULT nextval('public.astroid_astroid_id_seq'::regclass);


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
-- Data for Name: astroid; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.astroid VALUES (1, 'hekekelel', true, 1, 1, 'helel');
INSERT INTO public.astroid VALUES (2, 'hekekelel', true, 1, 1, 'helel');
INSERT INTO public.astroid VALUES (3, 'hekekelel', true, 1, 1, 'helel');


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'hellohellohllohllo', true, 1, 1, 1, 'hello');
INSERT INTO public.galaxy VALUES (2, 'hellohellohllohllo', true, 1, 1, 1, 'hello');
INSERT INTO public.galaxy VALUES (3, 'hellohellohllohllo', true, 1, 1, 1, 'hello');
INSERT INTO public.galaxy VALUES (4, 'hellohellohllohllo', true, 1, 1, 1, 'hello');
INSERT INTO public.galaxy VALUES (5, 'hellohellohllohllo', true, 1, 1, 1, 'hello');
INSERT INTO public.galaxy VALUES (6, 'hellohellohllohllo', true, 1, 1, 1, 'hello');
INSERT INTO public.galaxy VALUES (7, 'hellohellohllohllo', true, 1, 1, 1, 'hello');


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'hellohellohllohllo', true, 1, 1, 1, 'hello', 1);
INSERT INTO public.moon VALUES (2, 'hellohellohllohllo', true, 1, 1, 1, 'hello', 1);
INSERT INTO public.moon VALUES (3, 'hellohellohllohllo', true, 1, 1, 1, 'hello', 1);
INSERT INTO public.moon VALUES (4, 'hellohellohllohllo', true, 1, 1, 1, 'hello', 1);
INSERT INTO public.moon VALUES (5, 'hellohellohllohllo', true, 1, 1, 1, 'hello', 1);
INSERT INTO public.moon VALUES (6, 'hellohellohllohllo', true, 1, 1, 1, 'hello', 1);
INSERT INTO public.moon VALUES (7, 'hellohellohllohllo', true, 1, 1, 1, 'hello', 1);
INSERT INTO public.moon VALUES (8, 'hellohellohllohllo', true, 1, 1, 1, 'hello', 1);
INSERT INTO public.moon VALUES (9, 'hellohellohllohllo', true, 1, 1, 1, 'hello', 1);
INSERT INTO public.moon VALUES (10, 'hellohellohllohllo', true, 1, 1, 1, 'hello', 1);
INSERT INTO public.moon VALUES (11, 'hellohellohllohllo', true, 1, 1, 1, 'hello', 1);
INSERT INTO public.moon VALUES (12, 'hellohellohllohllo', true, 1, 1, 1, 'hello', 1);
INSERT INTO public.moon VALUES (13, 'hellohellohllohllo', true, 1, 1, 1, 'hello', 1);
INSERT INTO public.moon VALUES (14, 'hellohellohllohllo', true, 1, 1, 1, 'hello', 1);
INSERT INTO public.moon VALUES (15, 'hellohellohllohllo', true, 1, 1, 1, 'hello', 1);
INSERT INTO public.moon VALUES (16, 'hellohellohllohllo', true, 1, 1, 1, 'hello', 1);
INSERT INTO public.moon VALUES (17, 'hellohellohllohllo', true, 1, 1, 1, 'hello', 1);
INSERT INTO public.moon VALUES (18, 'hellohellohllohllo', true, 1, 1, 1, 'hello', 1);
INSERT INTO public.moon VALUES (19, 'hellohellohllohllo', true, 1, 1, 1, 'hello', 1);
INSERT INTO public.moon VALUES (20, 'hellohellohllohllo', true, 1, 1, 1, 'hello', 1);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'hellohellohllohllo', true, 1, 1, 1, 'hello', 3);
INSERT INTO public.planet VALUES (2, 'hellohellohllohllo', true, 1, 1, 1, 'hello', 3);
INSERT INTO public.planet VALUES (3, 'hellohellohllohllo', true, 1, 1, 1, 'hello', 3);
INSERT INTO public.planet VALUES (4, 'hellohellohllohllo', true, 1, 1, 1, 'hello', 3);
INSERT INTO public.planet VALUES (5, 'hellohellohllohllo', true, 1, 1, 1, 'hello', 3);
INSERT INTO public.planet VALUES (6, 'hellohellohllohllo', true, 1, 1, 1, 'hello', 3);
INSERT INTO public.planet VALUES (7, 'hellohellohllohllo', true, 1, 1, 1, 'hello', 3);
INSERT INTO public.planet VALUES (8, 'hellohellohllohllo', true, 1, 1, 1, 'hello', 3);
INSERT INTO public.planet VALUES (9, 'hellohellohllohllo', true, 1, 1, 1, 'hello', 3);
INSERT INTO public.planet VALUES (10, 'hellohellohllohllo', true, 1, 1, 1, 'hello', 3);
INSERT INTO public.planet VALUES (11, 'hellohellohllohllo', true, 1, 1, 1, 'hello', 3);
INSERT INTO public.planet VALUES (12, 'hellohellohllohllo', true, 1, 1, 1, 'hello', 3);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'hellohellohllohllo', true, 1, 1, 1, 'hello', 2);
INSERT INTO public.star VALUES (2, 'hellohellohllohllo', true, 1, 1, 1, 'hello', 2);
INSERT INTO public.star VALUES (3, 'hellohellohllohllo', true, 1, 1, 1, 'hello', 2);
INSERT INTO public.star VALUES (4, 'hellohellohllohllo', true, 1, 1, 1, 'hello', 2);
INSERT INTO public.star VALUES (5, 'hellohellohllohllo', true, 1, 1, 1, 'hello', 2);
INSERT INTO public.star VALUES (6, 'hellohellohllohllo', true, 1, 1, 1, 'hello', 2);


--
-- Name: astroid_astroid_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.astroid_astroid_id_seq', 3, true);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 7, true);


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
-- Name: astroid astroid_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.astroid
    ADD CONSTRAINT astroid_pkey PRIMARY KEY (astroid_id);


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
-- Name: astroid unique_akey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.astroid
    ADD CONSTRAINT unique_akey UNIQUE (astroid_id);


--
-- Name: galaxy unique_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT unique_key UNIQUE (galaxy_id);


--
-- Name: moon unique_mkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT unique_mkey UNIQUE (moon_id);


--
-- Name: planet unique_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT unique_pkey UNIQUE (planet_id);


--
-- Name: star unique_skey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT unique_skey UNIQUE (star_id);


--
-- Name: star fk_galaxy; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT fk_galaxy FOREIGN KEY (galaxy_id) REFERENCES public.galaxy(galaxy_id);


--
-- Name: moon fk_planet; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT fk_planet FOREIGN KEY (planet_id) REFERENCES public.planet(planet_id);


--
-- Name: planet fk_star; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT fk_star FOREIGN KEY (star_id) REFERENCES public.star(star_id);


--
-- PostgreSQL database dump complete
--

