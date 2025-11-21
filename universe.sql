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
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    name character varying(60) NOT NULL,
    age_in_millions_of_years integer NOT NULL,
    distance_from_earth numeric NOT NULL,
    galaxy_type text,
    is_spherical boolean,
    galaxy_id integer NOT NULL
);


ALTER TABLE public.galaxy OWNER TO freecodecamp;

--
-- Name: moon; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.moon (
    name character varying(60) NOT NULL,
    age_in_millions_of_years integer NOT NULL,
    moon_id integer NOT NULL,
    has_life boolean NOT NULL,
    is_spherical boolean NOT NULL,
    planet_id integer NOT NULL
);


ALTER TABLE public.moon OWNER TO freecodecamp;

--
-- Name: planet; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.planet (
    name character varying(60) NOT NULL,
    age_in_millions_of_years integer NOT NULL,
    moons integer NOT NULL,
    planet_id integer NOT NULL,
    has_life boolean NOT NULL,
    is_spherical boolean NOT NULL,
    star_id integer NOT NULL
);


ALTER TABLE public.planet OWNER TO freecodecamp;

--
-- Name: solar_system; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.solar_system (
    name character varying(60) NOT NULL,
    solar_system_id integer NOT NULL,
    has_life boolean NOT NULL
);


ALTER TABLE public.solar_system OWNER TO freecodecamp;

--
-- Name: star; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.star (
    name character varying(60) NOT NULL,
    age_in_millions_of_years integer NOT NULL,
    star_id integer NOT NULL,
    galaxy_id integer,
    brightness_magnitude integer NOT NULL
);


ALTER TABLE public.star OWNER TO freecodecamp;

--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES ('milkyway', 3000, 0, 'small', false, 1);
INSERT INTO public.galaxy VALUES ('Andromeda', 12000, 2540000, 'Spiral (SA(s)b)', false, 2);
INSERT INTO public.galaxy VALUES ('Triangulum', 12000, 2730000, 'Spiral (SA(s)cd)', false, 3);
INSERT INTO public.galaxy VALUES ('Sombrero', 12500, 29000000, 'Lenticular (SA(s)a)', false, 4);
INSERT INTO public.galaxy VALUES ('Whirlpool', 12000, 23000000, 'Spiral (SA(s)bc)', false, 5);
INSERT INTO public.galaxy VALUES ('Large Magellanic Cloud', 13000, 160000, 'Irregular (SB(s)m)', false, 6);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES ('Luna', 4500, 1, false, true, 3);
INSERT INTO public.moon VALUES ('Phobos', 4500, 2, false, false, 4);
INSERT INTO public.moon VALUES ('Deimos', 4500, 3, false, false, 4);
INSERT INTO public.moon VALUES ('Sirius b I - Alpha', 300, 4, false, true, 5);
INSERT INTO public.moon VALUES ('Sirius b I - Beta', 300, 5, false, false, 5);
INSERT INTO public.moon VALUES ('Sirius b II - Alpha', 300, 6, false, true, 6);
INSERT INTO public.moon VALUES ('Sirius b II - Beta', 300, 7, false, true, 6);
INSERT INTO public.moon VALUES ('Sirius b II - Gamma', 300, 8, false, false, 6);
INSERT INTO public.moon VALUES ('Sirius b III - Alpha', 300, 9, false, true, 7);
INSERT INTO public.moon VALUES ('Sirius b IV - Alpha', 300, 10, false, false, 8);
INSERT INTO public.moon VALUES ('Betelgeuse I - Alpha', 10, 11, false, true, 9);
INSERT INTO public.moon VALUES ('Betelgeuse I - Beta', 10, 12, false, true, 9);
INSERT INTO public.moon VALUES ('Betelgeuse I - Gamma', 10, 13, false, true, 9);
INSERT INTO public.moon VALUES ('Betelgeuse I - Delta', 10, 14, false, false, 9);
INSERT INTO public.moon VALUES ('Betelgeuse I - Epsilon', 10, 15, false, false, 9);
INSERT INTO public.moon VALUES ('Betelgeuse II - Alpha', 10, 16, false, true, 10);
INSERT INTO public.moon VALUES ('Betelgeuse II - Beta', 10, 17, false, true, 10);
INSERT INTO public.moon VALUES ('Betelgeuse II - Gamma', 10, 18, false, true, 10);
INSERT INTO public.moon VALUES ('Betelgeuse III - Alpha', 10, 19, false, false, 11);
INSERT INTO public.moon VALUES ('Betelgeuse IV - Alpha', 10, 20, false, false, 12);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES ('Mercury', 4500, 0, 1, false, true, 2);
INSERT INTO public.planet VALUES ('Venus', 4500, 0, 2, false, true, 2);
INSERT INTO public.planet VALUES ('Earth', 4500, 1, 3, true, true, 2);
INSERT INTO public.planet VALUES ('Mars', 4500, 2, 4, false, true, 2);
INSERT INTO public.planet VALUES ('Sirius b I', 300, 2, 5, false, true, 3);
INSERT INTO public.planet VALUES ('Sirius b II', 300, 3, 6, false, true, 3);
INSERT INTO public.planet VALUES ('Sirius b III', 300, 1, 7, false, true, 3);
INSERT INTO public.planet VALUES ('Sirius b IV', 300, 0, 8, false, true, 3);
INSERT INTO public.planet VALUES ('Betelgeuse I', 10, 5, 9, false, true, 4);
INSERT INTO public.planet VALUES ('Betelgeuse II', 10, 8, 10, false, true, 4);
INSERT INTO public.planet VALUES ('Betelgeuse III', 10, 2, 11, false, true, 4);
INSERT INTO public.planet VALUES ('Betelgeuse IV', 10, 0, 12, false, true, 4);


--
-- Data for Name: solar_system; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.solar_system VALUES ('Sol System', 1, true);
INSERT INTO public.solar_system VALUES ('Sirius System', 2, false);
INSERT INTO public.solar_system VALUES ('Betelgeuse System', 3, false);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES ('Sun', 4600, 2, 1, -27);
INSERT INTO public.star VALUES ('Sirius', 242, 3, 1, -1);
INSERT INTO public.star VALUES ('Betelgeuse', 8, 4, 1, 1);
INSERT INTO public.star VALUES ('Vega', 455, 5, 1, 0);
INSERT INTO public.star VALUES ('Rigel', 8, 6, 1, 0);
INSERT INTO public.star VALUES ('Proxima Centauri', 4500, 7, 1, 11);


--
-- Name: galaxy galaxy_id_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_id_key UNIQUE (galaxy_id);


--
-- Name: galaxy galaxy_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_pkey PRIMARY KEY (galaxy_id);


--
-- Name: moon moon_id_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_id_key UNIQUE (moon_id);


--
-- Name: moon moon_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_pkey PRIMARY KEY (moon_id);


--
-- Name: planet planet_id_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_id_key UNIQUE (planet_id);


--
-- Name: planet planet_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_pkey PRIMARY KEY (planet_id);


--
-- Name: solar_system solar_system_id_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.solar_system
    ADD CONSTRAINT solar_system_id_key UNIQUE (solar_system_id);


--
-- Name: solar_system solar_system_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.solar_system
    ADD CONSTRAINT solar_system_pkey PRIMARY KEY (solar_system_id);


--
-- Name: star star_id_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_id_key UNIQUE (star_id);


--
-- Name: star star_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_pkey PRIMARY KEY (star_id);


--
-- Name: moon moon_planet_orbited_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_planet_orbited_fkey FOREIGN KEY (planet_id) REFERENCES public.planet(planet_id);


--
-- Name: planet planet_closest_star_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_closest_star_fkey FOREIGN KEY (star_id) REFERENCES public.star(star_id);


--
-- Name: star star_galaxy_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_galaxy_id_fkey FOREIGN KEY (galaxy_id) REFERENCES public.galaxy(galaxy_id);


--
-- PostgreSQL database dump complete
--

