--
-- PostgreSQL database dump
--

-- Dumped from database version 14.17 (Ubuntu 14.17-0ubuntu0.22.04.1)
-- Dumped by pg_dump version 14.17 (Ubuntu 14.17-0ubuntu0.22.04.1)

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
-- Name: travel_routes; Type: TABLE; Schema: public; Owner: vlad
--

CREATE TABLE public.travel_routes (
    id integer NOT NULL,
    name character varying(255) NOT NULL,
    description text,
    location character varying(255),
    duration character varying(255),
    rating integer,
    user_id integer
);


ALTER TABLE public.travel_routes OWNER TO vlad;

--
-- Name: travel_routes_id_seq; Type: SEQUENCE; Schema: public; Owner: vlad
--

CREATE SEQUENCE public.travel_routes_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.travel_routes_id_seq OWNER TO vlad;

--
-- Name: travel_routes_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: vlad
--

ALTER SEQUENCE public.travel_routes_id_seq OWNED BY public.travel_routes.id;


--
-- Name: users; Type: TABLE; Schema: public; Owner: vlad
--

CREATE TABLE public.users (
    id integer NOT NULL,
    username character varying(255) NOT NULL,
    email character varying(255) NOT NULL,
    password character varying(255) NOT NULL,
    preferences jsonb
);


ALTER TABLE public.users OWNER TO vlad;

--
-- Name: users_id_seq; Type: SEQUENCE; Schema: public; Owner: vlad
--

CREATE SEQUENCE public.users_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.users_id_seq OWNER TO vlad;

--
-- Name: users_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: vlad
--

ALTER SEQUENCE public.users_id_seq OWNED BY public.users.id;


--
-- Name: travel_routes id; Type: DEFAULT; Schema: public; Owner: vlad
--

ALTER TABLE ONLY public.travel_routes ALTER COLUMN id SET DEFAULT nextval('public.travel_routes_id_seq'::regclass);


--
-- Name: users id; Type: DEFAULT; Schema: public; Owner: vlad
--

ALTER TABLE ONLY public.users ALTER COLUMN id SET DEFAULT nextval('public.users_id_seq'::regclass);


--
-- Data for Name: travel_routes; Type: TABLE DATA; Schema: public; Owner: vlad
--

COPY public.travel_routes (id, name, description, location, duration, rating, user_id) FROM stdin;
1	1	1	1	1	3	1
7	second route	second one	moscow	7 days	4	2
8	Moscow weekends	222222	Moscow	2	2	2
\.


--
-- Data for Name: users; Type: TABLE DATA; Schema: public; Owner: vlad
--

COPY public.users (id, username, email, password, preferences) FROM stdin;
1	1	1@mail.ru	$2b$10$ZPlbC331MvaE7HE7KU3CBeKeT6okezkFgVN7nY0KAPjLZBvT3Kc62	{}
2	2	2@mail.ru	$2b$10$RJdUbHw4SzlhU24OuFHDsuPkDzNQAJxHQm74Z3YhNfEIjG/sPBW.q	{}
3	3	3@mail.ru	$2b$10$lSBQBPFb44f.YyaI43hMT.WxPawgrp6WKKesh/28BAHuq1iLjBu3a	{}
\.


--
-- Name: travel_routes_id_seq; Type: SEQUENCE SET; Schema: public; Owner: vlad
--

SELECT pg_catalog.setval('public.travel_routes_id_seq', 8, true);


--
-- Name: users_id_seq; Type: SEQUENCE SET; Schema: public; Owner: vlad
--

SELECT pg_catalog.setval('public.users_id_seq', 3, true);


--
-- Name: travel_routes travel_routes_pkey; Type: CONSTRAINT; Schema: public; Owner: vlad
--

ALTER TABLE ONLY public.travel_routes
    ADD CONSTRAINT travel_routes_pkey PRIMARY KEY (id);


--
-- Name: users users_email_key; Type: CONSTRAINT; Schema: public; Owner: vlad
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_email_key UNIQUE (email);


--
-- Name: users users_pkey; Type: CONSTRAINT; Schema: public; Owner: vlad
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_pkey PRIMARY KEY (id);


--
-- Name: travel_routes travel_routes_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: vlad
--

ALTER TABLE ONLY public.travel_routes
    ADD CONSTRAINT travel_routes_user_id_fkey FOREIGN KEY (user_id) REFERENCES public.users(id);


--
-- PostgreSQL database dump complete
--

