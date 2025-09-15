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
-- Name: items; Type: TABLE; Schema: public; Owner: vlad
--

CREATE TABLE public.items (
    id integer NOT NULL,
    name character varying(100),
    description text
);


ALTER TABLE public.items OWNER TO vlad;

--
-- Name: items_id_seq; Type: SEQUENCE; Schema: public; Owner: vlad
--

CREATE SEQUENCE public.items_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.items_id_seq OWNER TO vlad;

--
-- Name: items_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: vlad
--

ALTER SEQUENCE public.items_id_seq OWNED BY public.items.id;


--
-- Name: points_of_interest; Type: TABLE; Schema: public; Owner: vlad
--

CREATE TABLE public.points_of_interest (
    id integer NOT NULL,
    route_id integer,
    name character varying(255) NOT NULL,
    description text,
    location character varying(255)
);


ALTER TABLE public.points_of_interest OWNER TO vlad;

--
-- Name: points_of_interest_id_seq; Type: SEQUENCE; Schema: public; Owner: vlad
--

CREATE SEQUENCE public.points_of_interest_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.points_of_interest_id_seq OWNER TO vlad;

--
-- Name: points_of_interest_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: vlad
--

ALTER SEQUENCE public.points_of_interest_id_seq OWNED BY public.points_of_interest.id;


--
-- Name: reviews; Type: TABLE; Schema: public; Owner: vlad
--

CREATE TABLE public.reviews (
    id integer NOT NULL,
    route_id integer,
    user_id integer,
    rating integer,
    comment text
);


ALTER TABLE public.reviews OWNER TO vlad;

--
-- Name: reviews_id_seq; Type: SEQUENCE; Schema: public; Owner: vlad
--

CREATE SEQUENCE public.reviews_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.reviews_id_seq OWNER TO vlad;

--
-- Name: reviews_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: vlad
--

ALTER SEQUENCE public.reviews_id_seq OWNED BY public.reviews.id;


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
-- Name: items id; Type: DEFAULT; Schema: public; Owner: vlad
--

ALTER TABLE ONLY public.items ALTER COLUMN id SET DEFAULT nextval('public.items_id_seq'::regclass);


--
-- Name: points_of_interest id; Type: DEFAULT; Schema: public; Owner: vlad
--

ALTER TABLE ONLY public.points_of_interest ALTER COLUMN id SET DEFAULT nextval('public.points_of_interest_id_seq'::regclass);


--
-- Name: reviews id; Type: DEFAULT; Schema: public; Owner: vlad
--

ALTER TABLE ONLY public.reviews ALTER COLUMN id SET DEFAULT nextval('public.reviews_id_seq'::regclass);


--
-- Name: travel_routes id; Type: DEFAULT; Schema: public; Owner: vlad
--

ALTER TABLE ONLY public.travel_routes ALTER COLUMN id SET DEFAULT nextval('public.travel_routes_id_seq'::regclass);


--
-- Name: users id; Type: DEFAULT; Schema: public; Owner: vlad
--

ALTER TABLE ONLY public.users ALTER COLUMN id SET DEFAULT nextval('public.users_id_seq'::regclass);


--
-- Data for Name: items; Type: TABLE DATA; Schema: public; Owner: vlad
--

COPY public.items (id, name, description) FROM stdin;
2	pruvet odin	hello
8	dsa	sad
7	sda	dsadadadasdas
\.


--
-- Data for Name: points_of_interest; Type: TABLE DATA; Schema: public; Owner: vlad
--

COPY public.points_of_interest (id, route_id, name, description, location) FROM stdin;
\.


--
-- Data for Name: reviews; Type: TABLE DATA; Schema: public; Owner: vlad
--

COPY public.reviews (id, route_id, user_id, rating, comment) FROM stdin;
\.


--
-- Data for Name: travel_routes; Type: TABLE DATA; Schema: public; Owner: vlad
--

COPY public.travel_routes (id, name, description, location, duration, rating, user_id) FROM stdin;
2	2	2	2	2	2	\N
\.


--
-- Data for Name: users; Type: TABLE DATA; Schema: public; Owner: vlad
--

COPY public.users (id, username, email, password, preferences) FROM stdin;
1	alo	alo@mail.ru	alo	{}
\.


--
-- Name: items_id_seq; Type: SEQUENCE SET; Schema: public; Owner: vlad
--

SELECT pg_catalog.setval('public.items_id_seq', 8, true);


--
-- Name: points_of_interest_id_seq; Type: SEQUENCE SET; Schema: public; Owner: vlad
--

SELECT pg_catalog.setval('public.points_of_interest_id_seq', 1, false);


--
-- Name: reviews_id_seq; Type: SEQUENCE SET; Schema: public; Owner: vlad
--

SELECT pg_catalog.setval('public.reviews_id_seq', 1, false);


--
-- Name: travel_routes_id_seq; Type: SEQUENCE SET; Schema: public; Owner: vlad
--

SELECT pg_catalog.setval('public.travel_routes_id_seq', 2, true);


--
-- Name: users_id_seq; Type: SEQUENCE SET; Schema: public; Owner: vlad
--

SELECT pg_catalog.setval('public.users_id_seq', 1, true);


--
-- Name: items items_pkey; Type: CONSTRAINT; Schema: public; Owner: vlad
--

ALTER TABLE ONLY public.items
    ADD CONSTRAINT items_pkey PRIMARY KEY (id);


--
-- Name: points_of_interest points_of_interest_pkey; Type: CONSTRAINT; Schema: public; Owner: vlad
--

ALTER TABLE ONLY public.points_of_interest
    ADD CONSTRAINT points_of_interest_pkey PRIMARY KEY (id);


--
-- Name: reviews reviews_pkey; Type: CONSTRAINT; Schema: public; Owner: vlad
--

ALTER TABLE ONLY public.reviews
    ADD CONSTRAINT reviews_pkey PRIMARY KEY (id);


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
-- Name: points_of_interest points_of_interest_route_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: vlad
--

ALTER TABLE ONLY public.points_of_interest
    ADD CONSTRAINT points_of_interest_route_id_fkey FOREIGN KEY (route_id) REFERENCES public.travel_routes(id);


--
-- Name: reviews reviews_route_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: vlad
--

ALTER TABLE ONLY public.reviews
    ADD CONSTRAINT reviews_route_id_fkey FOREIGN KEY (route_id) REFERENCES public.travel_routes(id);


--
-- Name: reviews reviews_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: vlad
--

ALTER TABLE ONLY public.reviews
    ADD CONSTRAINT reviews_user_id_fkey FOREIGN KEY (user_id) REFERENCES public.users(id);


--
-- Name: travel_routes travel_routes_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: vlad
--

ALTER TABLE ONLY public.travel_routes
    ADD CONSTRAINT travel_routes_user_id_fkey FOREIGN KEY (user_id) REFERENCES public.users(id);


--
-- PostgreSQL database dump complete
--

