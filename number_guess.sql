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

DROP DATABASE number_guess;
--
-- Name: number_guess; Type: DATABASE; Schema: -; Owner: freecodecamp
--

CREATE DATABASE number_guess WITH TEMPLATE = template0 ENCODING = 'UTF8' LC_COLLATE = 'C.UTF-8' LC_CTYPE = 'C.UTF-8';


ALTER DATABASE number_guess OWNER TO freecodecamp;

\connect number_guess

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
-- Name: games; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.games (
    game_id integer NOT NULL,
    user_id integer,
    guesses integer NOT NULL
);


ALTER TABLE public.games OWNER TO freecodecamp;

--
-- Name: games_game_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.games_game_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.games_game_id_seq OWNER TO freecodecamp;

--
-- Name: games_game_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.games_game_id_seq OWNED BY public.games.game_id;


--
-- Name: users; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.users (
    user_id integer NOT NULL,
    username character varying(22) NOT NULL
);


ALTER TABLE public.users OWNER TO freecodecamp;

--
-- Name: users_user_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.users_user_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.users_user_id_seq OWNER TO freecodecamp;

--
-- Name: users_user_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.users_user_id_seq OWNED BY public.users.user_id;


--
-- Name: games game_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.games ALTER COLUMN game_id SET DEFAULT nextval('public.games_game_id_seq'::regclass);


--
-- Name: users user_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.users ALTER COLUMN user_id SET DEFAULT nextval('public.users_user_id_seq'::regclass);


--
-- Data for Name: games; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.games VALUES (1, 1, 769);
INSERT INTO public.games VALUES (2, 1, 163);
INSERT INTO public.games VALUES (3, 2, 597);
INSERT INTO public.games VALUES (4, 2, 45);
INSERT INTO public.games VALUES (5, 1, 74);
INSERT INTO public.games VALUES (6, 1, 916);
INSERT INTO public.games VALUES (7, 1, 474);
INSERT INTO public.games VALUES (8, 3, 347);
INSERT INTO public.games VALUES (9, 3, 896);
INSERT INTO public.games VALUES (10, 4, 367);
INSERT INTO public.games VALUES (11, 4, 364);
INSERT INTO public.games VALUES (12, 3, 216);
INSERT INTO public.games VALUES (13, 3, 210);
INSERT INTO public.games VALUES (14, 3, 160);
INSERT INTO public.games VALUES (15, 5, 468);
INSERT INTO public.games VALUES (16, 5, 736);
INSERT INTO public.games VALUES (17, 6, 682);
INSERT INTO public.games VALUES (18, 6, 724);
INSERT INTO public.games VALUES (19, 5, 483);
INSERT INTO public.games VALUES (20, 5, 149);
INSERT INTO public.games VALUES (21, 5, 34);
INSERT INTO public.games VALUES (22, 7, 658);
INSERT INTO public.games VALUES (23, 7, 477);
INSERT INTO public.games VALUES (24, 8, 81);
INSERT INTO public.games VALUES (25, 8, 171);
INSERT INTO public.games VALUES (26, 7, 572);
INSERT INTO public.games VALUES (27, 7, 703);
INSERT INTO public.games VALUES (28, 7, 990);
INSERT INTO public.games VALUES (29, 9, 507);
INSERT INTO public.games VALUES (30, 9, 849);
INSERT INTO public.games VALUES (31, 10, 520);
INSERT INTO public.games VALUES (32, 10, 436);
INSERT INTO public.games VALUES (33, 9, 812);
INSERT INTO public.games VALUES (34, 9, 982);
INSERT INTO public.games VALUES (35, 9, 993);
INSERT INTO public.games VALUES (36, 11, 955);
INSERT INTO public.games VALUES (37, 11, 878);
INSERT INTO public.games VALUES (38, 12, 806);
INSERT INTO public.games VALUES (39, 12, 306);
INSERT INTO public.games VALUES (40, 11, 624);
INSERT INTO public.games VALUES (41, 11, 908);
INSERT INTO public.games VALUES (42, 11, 582);
INSERT INTO public.games VALUES (43, 13, 359);
INSERT INTO public.games VALUES (44, 13, 727);
INSERT INTO public.games VALUES (45, 14, 771);
INSERT INTO public.games VALUES (46, 14, 251);
INSERT INTO public.games VALUES (47, 13, 165);
INSERT INTO public.games VALUES (48, 13, 429);
INSERT INTO public.games VALUES (49, 13, 249);
INSERT INTO public.games VALUES (50, 15, 740);
INSERT INTO public.games VALUES (51, 15, 929);
INSERT INTO public.games VALUES (52, 16, 160);
INSERT INTO public.games VALUES (53, 16, 507);
INSERT INTO public.games VALUES (54, 15, 485);
INSERT INTO public.games VALUES (55, 15, 380);
INSERT INTO public.games VALUES (56, 15, 196);
INSERT INTO public.games VALUES (57, 17, 664);
INSERT INTO public.games VALUES (58, 17, 215);
INSERT INTO public.games VALUES (59, 18, 434);
INSERT INTO public.games VALUES (60, 18, 397);
INSERT INTO public.games VALUES (61, 17, 629);
INSERT INTO public.games VALUES (62, 17, 221);
INSERT INTO public.games VALUES (63, 17, 748);
INSERT INTO public.games VALUES (64, 19, 693);
INSERT INTO public.games VALUES (65, 19, 617);
INSERT INTO public.games VALUES (66, 20, 264);
INSERT INTO public.games VALUES (67, 20, 339);
INSERT INTO public.games VALUES (68, 19, 502);
INSERT INTO public.games VALUES (69, 19, 416);
INSERT INTO public.games VALUES (70, 19, 512);
INSERT INTO public.games VALUES (71, 21, 631);
INSERT INTO public.games VALUES (72, 21, 845);
INSERT INTO public.games VALUES (73, 22, 541);
INSERT INTO public.games VALUES (74, 22, 611);
INSERT INTO public.games VALUES (75, 21, 507);
INSERT INTO public.games VALUES (76, 21, 919);
INSERT INTO public.games VALUES (77, 21, 746);
INSERT INTO public.games VALUES (78, 23, 158);
INSERT INTO public.games VALUES (79, 23, 423);
INSERT INTO public.games VALUES (80, 24, 356);
INSERT INTO public.games VALUES (81, 24, 412);
INSERT INTO public.games VALUES (82, 23, 305);
INSERT INTO public.games VALUES (83, 23, 792);
INSERT INTO public.games VALUES (84, 23, 958);
INSERT INTO public.games VALUES (85, 25, 560);
INSERT INTO public.games VALUES (86, 25, 483);
INSERT INTO public.games VALUES (87, 26, 266);
INSERT INTO public.games VALUES (88, 26, 477);
INSERT INTO public.games VALUES (89, 25, 957);
INSERT INTO public.games VALUES (90, 25, 473);
INSERT INTO public.games VALUES (91, 25, 653);
INSERT INTO public.games VALUES (92, 27, 507);
INSERT INTO public.games VALUES (93, 27, 788);
INSERT INTO public.games VALUES (94, 28, 433);
INSERT INTO public.games VALUES (95, 28, 503);
INSERT INTO public.games VALUES (96, 27, 853);
INSERT INTO public.games VALUES (97, 27, 454);
INSERT INTO public.games VALUES (98, 27, 912);
INSERT INTO public.games VALUES (99, 29, 753);
INSERT INTO public.games VALUES (100, 29, 961);
INSERT INTO public.games VALUES (101, 30, 465);
INSERT INTO public.games VALUES (102, 30, 797);
INSERT INTO public.games VALUES (103, 29, 142);
INSERT INTO public.games VALUES (104, 29, 697);
INSERT INTO public.games VALUES (105, 29, 632);
INSERT INTO public.games VALUES (106, 31, 509);
INSERT INTO public.games VALUES (107, 31, 539);
INSERT INTO public.games VALUES (108, 32, 943);
INSERT INTO public.games VALUES (109, 32, 243);
INSERT INTO public.games VALUES (110, 31, 679);
INSERT INTO public.games VALUES (111, 31, 93);
INSERT INTO public.games VALUES (112, 31, 650);
INSERT INTO public.games VALUES (113, 33, 702);
INSERT INTO public.games VALUES (114, 33, 844);
INSERT INTO public.games VALUES (115, 34, 585);
INSERT INTO public.games VALUES (116, 34, 756);
INSERT INTO public.games VALUES (117, 33, 546);
INSERT INTO public.games VALUES (118, 33, 671);
INSERT INTO public.games VALUES (119, 33, 544);
INSERT INTO public.games VALUES (120, 35, 211);
INSERT INTO public.games VALUES (121, 35, 652);
INSERT INTO public.games VALUES (122, 36, 369);
INSERT INTO public.games VALUES (123, 36, 696);
INSERT INTO public.games VALUES (124, 35, 970);
INSERT INTO public.games VALUES (125, 35, 786);
INSERT INTO public.games VALUES (126, 35, 565);
INSERT INTO public.games VALUES (127, 37, 829);
INSERT INTO public.games VALUES (128, 37, 929);
INSERT INTO public.games VALUES (129, 38, 427);
INSERT INTO public.games VALUES (130, 38, 194);
INSERT INTO public.games VALUES (131, 37, 374);
INSERT INTO public.games VALUES (132, 37, 193);
INSERT INTO public.games VALUES (133, 37, 311);
INSERT INTO public.games VALUES (134, 39, 797);
INSERT INTO public.games VALUES (135, 39, 780);
INSERT INTO public.games VALUES (136, 40, 714);
INSERT INTO public.games VALUES (137, 40, 444);
INSERT INTO public.games VALUES (138, 39, 806);
INSERT INTO public.games VALUES (139, 39, 307);
INSERT INTO public.games VALUES (140, 39, 703);
INSERT INTO public.games VALUES (141, 41, 436);
INSERT INTO public.games VALUES (142, 41, 875);
INSERT INTO public.games VALUES (143, 42, 4);
INSERT INTO public.games VALUES (144, 42, 62);
INSERT INTO public.games VALUES (145, 41, 444);
INSERT INTO public.games VALUES (146, 41, 464);
INSERT INTO public.games VALUES (147, 41, 459);
INSERT INTO public.games VALUES (148, 43, 106);
INSERT INTO public.games VALUES (149, 43, 267);
INSERT INTO public.games VALUES (150, 44, 826);
INSERT INTO public.games VALUES (151, 44, 953);
INSERT INTO public.games VALUES (152, 43, 442);
INSERT INTO public.games VALUES (153, 43, 881);
INSERT INTO public.games VALUES (154, 43, 923);


--
-- Data for Name: users; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.users VALUES (1, 'user_1768924049455');
INSERT INTO public.users VALUES (2, 'user_1768924049454');
INSERT INTO public.users VALUES (3, 'user_1768924123796');
INSERT INTO public.users VALUES (4, 'user_1768924123795');
INSERT INTO public.users VALUES (5, 'user_1768924219412');
INSERT INTO public.users VALUES (6, 'user_1768924219411');
INSERT INTO public.users VALUES (7, 'user_1768924229044');
INSERT INTO public.users VALUES (8, 'user_1768924229043');
INSERT INTO public.users VALUES (9, 'user_1768924323581');
INSERT INTO public.users VALUES (10, 'user_1768924323580');
INSERT INTO public.users VALUES (11, 'user_1768924374595');
INSERT INTO public.users VALUES (12, 'user_1768924374594');
INSERT INTO public.users VALUES (13, 'user_1768924420155');
INSERT INTO public.users VALUES (14, 'user_1768924420154');
INSERT INTO public.users VALUES (15, 'user_1768924424509');
INSERT INTO public.users VALUES (16, 'user_1768924424508');
INSERT INTO public.users VALUES (17, 'user_1768924458096');
INSERT INTO public.users VALUES (18, 'user_1768924458095');
INSERT INTO public.users VALUES (19, 'user_1768924521033');
INSERT INTO public.users VALUES (20, 'user_1768924521032');
INSERT INTO public.users VALUES (21, 'user_1768924575127');
INSERT INTO public.users VALUES (22, 'user_1768924575126');
INSERT INTO public.users VALUES (23, 'user_1768924754973');
INSERT INTO public.users VALUES (24, 'user_1768924754972');
INSERT INTO public.users VALUES (25, 'user_1768924837451');
INSERT INTO public.users VALUES (26, 'user_1768924837450');
INSERT INTO public.users VALUES (27, 'user_1768924894194');
INSERT INTO public.users VALUES (28, 'user_1768924894193');
INSERT INTO public.users VALUES (29, 'user_1768925446368');
INSERT INTO public.users VALUES (30, 'user_1768925446367');
INSERT INTO public.users VALUES (31, 'user_1768925487832');
INSERT INTO public.users VALUES (32, 'user_1768925487831');
INSERT INTO public.users VALUES (33, 'user_1768926133387');
INSERT INTO public.users VALUES (34, 'user_1768926133386');
INSERT INTO public.users VALUES (35, 'user_1768926208864');
INSERT INTO public.users VALUES (36, 'user_1768926208863');
INSERT INTO public.users VALUES (37, 'user_1768926290824');
INSERT INTO public.users VALUES (38, 'user_1768926290823');
INSERT INTO public.users VALUES (39, 'user_1768926341106');
INSERT INTO public.users VALUES (40, 'user_1768926341105');
INSERT INTO public.users VALUES (41, 'user_1768926348774');
INSERT INTO public.users VALUES (42, 'user_1768926348773');
INSERT INTO public.users VALUES (43, 'user_1768926403515');
INSERT INTO public.users VALUES (44, 'user_1768926403514');


--
-- Name: games_game_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.games_game_id_seq', 154, true);


--
-- Name: users_user_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.users_user_id_seq', 44, true);


--
-- Name: games games_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.games
    ADD CONSTRAINT games_pkey PRIMARY KEY (game_id);


--
-- Name: users users_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_pkey PRIMARY KEY (user_id);


--
-- Name: users users_username_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_username_key UNIQUE (username);


--
-- Name: games games_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.games
    ADD CONSTRAINT games_user_id_fkey FOREIGN KEY (user_id) REFERENCES public.users(user_id);


--
-- PostgreSQL database dump complete
--

