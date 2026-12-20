--
-- PostgreSQL database dump
--

\restrict 2TFeQ0Fy5PYdjFRVDbIRpQYr1amxoGWkggUDbUvCDDPcTCaaqcIfJ4o2yye5p3v

-- Dumped from database version 16.13 (Debian 16.13-1.pgdg13+1)
-- Dumped by pg_dump version 16.14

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
-- Name: blocked_registration_prefixes; Type: TABLE; Schema: public; Owner: work_logs_user
--

CREATE TABLE public.blocked_registration_prefixes (
    id integer NOT NULL,
    prefix text NOT NULL,
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE public.blocked_registration_prefixes OWNER TO work_logs_user;

--
-- Name: blocked_registration_prefixes_id_seq; Type: SEQUENCE; Schema: public; Owner: work_logs_user
--

CREATE SEQUENCE public.blocked_registration_prefixes_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.blocked_registration_prefixes_id_seq OWNER TO work_logs_user;

--
-- Name: blocked_registration_prefixes_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: work_logs_user
--

ALTER SEQUENCE public.blocked_registration_prefixes_id_seq OWNED BY public.blocked_registration_prefixes.id;


--
-- Name: security_events; Type: TABLE; Schema: public; Owner: work_logs_user
--

CREATE TABLE public.security_events (
    id integer NOT NULL,
    event_type text NOT NULL,
    user_id integer,
    ip_address text,
    user_agent text,
    details jsonb,
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE public.security_events OWNER TO work_logs_user;

--
-- Name: security_events_id_seq; Type: SEQUENCE; Schema: public; Owner: work_logs_user
--

CREATE SEQUENCE public.security_events_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.security_events_id_seq OWNER TO work_logs_user;

--
-- Name: security_events_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: work_logs_user
--

ALTER SEQUENCE public.security_events_id_seq OWNED BY public.security_events.id;


--
-- Name: tenant_invites; Type: TABLE; Schema: public; Owner: work_logs_user
--

CREATE TABLE public.tenant_invites (
    id integer NOT NULL,
    tenant_id integer NOT NULL,
    email text NOT NULL,
    token_hash text NOT NULL,
    invited_by_user_id integer,
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    expires_at timestamp without time zone NOT NULL,
    accepted_at timestamp without time zone,
    revoked_at timestamp without time zone
);


ALTER TABLE public.tenant_invites OWNER TO work_logs_user;

--
-- Name: tenant_invites_id_seq; Type: SEQUENCE; Schema: public; Owner: work_logs_user
--

CREATE SEQUENCE public.tenant_invites_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.tenant_invites_id_seq OWNER TO work_logs_user;

--
-- Name: tenant_invites_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: work_logs_user
--

ALTER SEQUENCE public.tenant_invites_id_seq OWNED BY public.tenant_invites.id;


--
-- Name: tenants; Type: TABLE; Schema: public; Owner: work_logs_user
--

CREATE TABLE public.tenants (
    id integer NOT NULL,
    name text DEFAULT 'Default'::text NOT NULL,
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    owner_user_id integer
);


ALTER TABLE public.tenants OWNER TO work_logs_user;

--
-- Name: tenants_id_seq; Type: SEQUENCE; Schema: public; Owner: work_logs_user
--

CREATE SEQUENCE public.tenants_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.tenants_id_seq OWNER TO work_logs_user;

--
-- Name: tenants_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: work_logs_user
--

ALTER SEQUENCE public.tenants_id_seq OWNED BY public.tenants.id;


--
-- Name: users; Type: TABLE; Schema: public; Owner: work_logs_user
--

CREATE TABLE public.users (
    id integer NOT NULL,
    tenant_id integer NOT NULL,
    username text NOT NULL,
    email text NOT NULL,
    password_hash text NOT NULL,
    is_admin boolean DEFAULT false,
    email_verified boolean DEFAULT false,
    verification_token text,
    personal_email text,
    personal_email_verified boolean DEFAULT false,
    personal_email_verification_token text,
    password_reset_token text,
    password_reset_expires timestamp without time zone,
    stripe_customer_id text,
    last_login timestamp without time zone,
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    is_site_admin boolean DEFAULT false
);


ALTER TABLE public.users OWNER TO work_logs_user;

--
-- Name: users_id_seq; Type: SEQUENCE; Schema: public; Owner: work_logs_user
--

CREATE SEQUENCE public.users_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.users_id_seq OWNER TO work_logs_user;

--
-- Name: users_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: work_logs_user
--

ALTER SEQUENCE public.users_id_seq OWNED BY public.users.id;


--
-- Name: work_expense_items; Type: TABLE; Schema: public; Owner: work_logs_user
--

CREATE TABLE public.work_expense_items (
    id integer NOT NULL,
    tenant_id integer NOT NULL,
    session_id integer NOT NULL,
    amount numeric(12,2) NOT NULL,
    description text DEFAULT ''::text NOT NULL,
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    stripe_charge_id text,
    source text,
    is_deductible boolean DEFAULT true NOT NULL
);


ALTER TABLE public.work_expense_items OWNER TO work_logs_user;

--
-- Name: work_expense_items_id_seq; Type: SEQUENCE; Schema: public; Owner: work_logs_user
--

CREATE SEQUENCE public.work_expense_items_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.work_expense_items_id_seq OWNER TO work_logs_user;

--
-- Name: work_expense_items_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: work_logs_user
--

ALTER SEQUENCE public.work_expense_items_id_seq OWNED BY public.work_expense_items.id;


--
-- Name: work_income_items; Type: TABLE; Schema: public; Owner: work_logs_user
--

CREATE TABLE public.work_income_items (
    id integer NOT NULL,
    tenant_id integer NOT NULL,
    session_id integer NOT NULL,
    amount numeric(12,2) NOT NULL,
    description text DEFAULT ''::text NOT NULL,
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    fee_amount numeric(12,2),
    stripe_charge_id text,
    statement_descriptor text,
    currency text,
    customer_email text,
    stripe_status text,
    source text
);


ALTER TABLE public.work_income_items OWNER TO work_logs_user;

--
-- Name: work_income_items_id_seq; Type: SEQUENCE; Schema: public; Owner: work_logs_user
--

CREATE SEQUENCE public.work_income_items_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.work_income_items_id_seq OWNER TO work_logs_user;

--
-- Name: work_income_items_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: work_logs_user
--

ALTER SEQUENCE public.work_income_items_id_seq OWNED BY public.work_income_items.id;


--
-- Name: work_sessions; Type: TABLE; Schema: public; Owner: work_logs_user
--

CREATE TABLE public.work_sessions (
    id integer NOT NULL,
    tenant_id integer NOT NULL,
    user_id integer NOT NULL,
    project text DEFAULT ''::text NOT NULL,
    work_date date NOT NULL,
    start_time time without time zone NOT NULL,
    end_time time without time zone,
    hours_worked numeric(10,2),
    notes text DEFAULT ''::text NOT NULL,
    income numeric(12,2),
    expenses numeric(12,2),
    ended_by_user_id integer,
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE public.work_sessions OWNER TO work_logs_user;

--
-- Name: work_sessions_id_seq; Type: SEQUENCE; Schema: public; Owner: work_logs_user
--

CREATE SEQUENCE public.work_sessions_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.work_sessions_id_seq OWNER TO work_logs_user;

--
-- Name: work_sessions_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: work_logs_user
--

ALTER SEQUENCE public.work_sessions_id_seq OWNED BY public.work_sessions.id;


--
-- Name: work_tasks; Type: TABLE; Schema: public; Owner: work_logs_user
--

CREATE TABLE public.work_tasks (
    id integer NOT NULL,
    tenant_id integer NOT NULL,
    session_id integer NOT NULL,
    user_id integer,
    task_text text NOT NULL,
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE public.work_tasks OWNER TO work_logs_user;

--
-- Name: work_tasks_id_seq; Type: SEQUENCE; Schema: public; Owner: work_logs_user
--

CREATE SEQUENCE public.work_tasks_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.work_tasks_id_seq OWNER TO work_logs_user;

--
-- Name: work_tasks_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: work_logs_user
--

ALTER SEQUENCE public.work_tasks_id_seq OWNED BY public.work_tasks.id;


--
-- Name: blocked_registration_prefixes id; Type: DEFAULT; Schema: public; Owner: work_logs_user
--

ALTER TABLE ONLY public.blocked_registration_prefixes ALTER COLUMN id SET DEFAULT nextval('public.blocked_registration_prefixes_id_seq'::regclass);


--
-- Name: security_events id; Type: DEFAULT; Schema: public; Owner: work_logs_user
--

ALTER TABLE ONLY public.security_events ALTER COLUMN id SET DEFAULT nextval('public.security_events_id_seq'::regclass);


--
-- Name: tenant_invites id; Type: DEFAULT; Schema: public; Owner: work_logs_user
--

ALTER TABLE ONLY public.tenant_invites ALTER COLUMN id SET DEFAULT nextval('public.tenant_invites_id_seq'::regclass);


--
-- Name: tenants id; Type: DEFAULT; Schema: public; Owner: work_logs_user
--

ALTER TABLE ONLY public.tenants ALTER COLUMN id SET DEFAULT nextval('public.tenants_id_seq'::regclass);


--
-- Name: users id; Type: DEFAULT; Schema: public; Owner: work_logs_user
--

ALTER TABLE ONLY public.users ALTER COLUMN id SET DEFAULT nextval('public.users_id_seq'::regclass);


--
-- Name: work_expense_items id; Type: DEFAULT; Schema: public; Owner: work_logs_user
--

ALTER TABLE ONLY public.work_expense_items ALTER COLUMN id SET DEFAULT nextval('public.work_expense_items_id_seq'::regclass);


--
-- Name: work_income_items id; Type: DEFAULT; Schema: public; Owner: work_logs_user
--

ALTER TABLE ONLY public.work_income_items ALTER COLUMN id SET DEFAULT nextval('public.work_income_items_id_seq'::regclass);


--
-- Name: work_sessions id; Type: DEFAULT; Schema: public; Owner: work_logs_user
--

ALTER TABLE ONLY public.work_sessions ALTER COLUMN id SET DEFAULT nextval('public.work_sessions_id_seq'::regclass);


--
-- Name: work_tasks id; Type: DEFAULT; Schema: public; Owner: work_logs_user
--

ALTER TABLE ONLY public.work_tasks ALTER COLUMN id SET DEFAULT nextval('public.work_tasks_id_seq'::regclass);


--
-- Data for Name: blocked_registration_prefixes; Type: TABLE DATA; Schema: public; Owner: work_logs_user
--

COPY public.blocked_registration_prefixes (id, prefix, created_at) FROM stdin;
\.


--
-- Data for Name: security_events; Type: TABLE DATA; Schema: public; Owner: work_logs_user
--

COPY public.security_events (id, event_type, user_id, ip_address, user_agent, details, created_at) FROM stdin;
1	login_failed	\N	10.89.0.1	Mozilla/5.0 (X11; Linux x86_64; rv:150.0) Gecko/20100101 Firefox/150.0	{"email": "rob3662@gmail.com", "reason": "user_not_found"}	2026-05-20 20:23:57.294417
2	user_login	1	10.89.0.1	Mozilla/5.0 (X11; Linux x86_64; rv:150.0) Gecko/20100101 Firefox/150.0	{}	2026-05-20 20:24:09.858426
3	user_login	1	10.89.0.1	Mozilla/5.0 (iPhone; CPU iPhone OS 18_7 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/26.2 Mobile/15E148 Safari/604.1	{}	2026-05-23 13:09:31.685825
4	user_login	1	10.89.0.1	Mozilla/5.0 (iPhone; CPU iPhone OS 18_7 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/26.2 Mobile/15E148 Safari/604.1	{}	2026-05-23 19:33:53.777609
5	login_failed	\N	10.89.0.1	Mozilla/5.0 (X11; Linux x86_64; rv:152.0) Gecko/20100101 Firefox/152.0	{"email": "rob3662@gmail.com", "reason": "user_not_found"}	2026-07-17 20:23:33.033979
6	login_failed	\N	10.89.0.1	Mozilla/5.0 (X11; Linux x86_64; rv:152.0) Gecko/20100101 Firefox/152.0	{"email": "rob3662@gmail.com", "reason": "user_not_found"}	2026-07-17 20:23:42.822167
7	user_login	1	10.89.0.1	Mozilla/5.0 (X11; Linux x86_64; rv:152.0) Gecko/20100101 Firefox/152.0	{}	2026-07-17 20:23:56.420428
8	user_logout	1	10.89.0.1	Mozilla/5.0 (X11; Linux x86_64; rv:152.0) Gecko/20100101 Firefox/152.0	{}	2026-07-17 20:24:45.446356
9	user_created	2	10.89.0.1	Mozilla/5.0 (X11; Linux x86_64; rv:152.0) Gecko/20100101 Firefox/152.0	{"email": "rob3662@gmail.com"}	2026-07-17 20:34:57.452924
10	login_failed	1	10.89.0.1	Mozilla/5.0 (X11; Linux x86_64; rv:152.0) Gecko/20100101 Firefox/152.0	{"email": "brakesystemsca@gmail.com", "reason": "invalid_password"}	2026-07-17 20:43:30.975309
11	user_login	1	10.89.0.1	Mozilla/5.0 (X11; Linux x86_64; rv:152.0) Gecko/20100101 Firefox/152.0	{}	2026-07-17 20:43:45.382236
12	user_logout	1	10.89.0.1	Mozilla/5.0 (X11; Linux x86_64; rv:152.0) Gecko/20100101 Firefox/152.0	{}	2026-07-17 20:43:53.36977
13	user_created	3	10.89.0.1	Mozilla/5.0 (X11; Linux x86_64; rv:152.0) Gecko/20100101 Firefox/152.0	{"email": "rob3662@gmail.com"}	2026-07-17 20:48:23.455714
14	email_verified	3	10.89.0.1	Mozilla/5.0 (X11; Linux x86_64; rv:152.0) Gecko/20100101 Firefox/152.0	{}	2026-07-17 20:48:45.117758
15	user_login	3	10.89.0.1	Mozilla/5.0 (X11; Linux x86_64; rv:152.0) Gecko/20100101 Firefox/152.0	{}	2026-07-17 20:50:06.385992
16	user_login	3	10.89.0.1	Mozilla/5.0 (X11; Linux x86_64; rv:152.0) Gecko/20100101 Firefox/152.0	{}	2026-07-18 03:14:51.149247
17	user_login	3	10.89.0.1	Mozilla/5.0 (iPhone; CPU iPhone OS 18_7 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/26.2 Mobile/15E148 Safari/604.1	{}	2026-07-19 16:39:11.939766
18	user_login	3	10.89.0.1	Mozilla/5.0 (X11; Linux x86_64; rv:153.0) Gecko/20100101 Firefox/153.0	{}	2026-08-12 22:47:13.565966
19	user_login	3	10.89.0.1	Mozilla/5.0 (X11; Linux x86_64; rv:153.0) Gecko/20100101 Firefox/153.0	{}	2026-08-21 22:27:43.022627
20	user_login	3	10.89.0.1	Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36	{}	2026-08-21 22:36:49.796476
21	user_login	3	10.89.0.1	Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36	{}	2026-08-29 15:44:45.82878
22	user_login	3	10.89.0.1	Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36	{}	2026-08-30 11:21:22.721947
23	user_login	3	10.89.0.1	Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36	{}	2026-08-31 13:27:35.804051
24	user_login	3	10.89.0.1	Mozilla/5.0 (X11; Linux x86_64; rv:155.0) Gecko/20100101 Firefox/155.0	{}	2026-09-03 23:38:17.137337
25	user_login	3	10.89.0.1	Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36	{}	2026-09-04 17:30:27.715888
26	user_login	3	10.89.0.1	Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36	{}	2026-09-05 18:31:29.506668
27	user_login	3	10.89.0.1	Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36	{}	2026-09-08 16:34:43.579051
28	user_login	3	10.89.0.1	Mozilla/5.0 (X11; Linux x86_64; rv:155.0) Gecko/20100101 Firefox/155.0	{}	2026-09-08 16:45:47.738716
29	stripe_income_import_applied	3	10.89.0.1	Mozilla/5.0 (X11; Linux x86_64; rv:155.0) Gecko/20100101 Firefox/155.0	{"kind": "combined", "applied": 4, "error_count": 0, "skipped_matched": 0}	2026-09-09 01:45:38.308854
30	work_session_deleted	3	10.89.0.1	Mozilla/5.0 (X11; Linux x86_64; rv:155.0) Gecko/20100101 Firefox/155.0	{"tenant_id": 3, "session_id": 12}	2026-09-09 01:45:54.32472
31	user_login	3	10.89.0.1	Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) SamsungBrowser/30.0 Chrome/143.0.0.0 Mobile Safari/537.36	{}	2026-09-09 10:08:28.124676
32	user_login	1	10.89.0.1	Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36	{}	2026-09-12 19:35:31.424023
33	user_logout	1	10.89.0.1	Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36	{}	2026-09-12 19:35:40.482493
34	user_login	3	10.89.0.1	Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36	{}	2026-09-12 19:35:48.038687
35	user_login	3	10.89.0.1	Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36	{}	2026-09-14 20:26:43.458483
36	user_login	3	10.89.0.1	Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36	{}	2026-09-16 18:58:18.455219
37	user_login	3	10.89.0.1	Mozilla/5.0 (X11; Linux x86_64; rv:156.0) Gecko/20100101 Firefox/156.0	{}	2026-09-17 00:21:34.702603
38	user_login	3	10.89.0.1	Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36	{}	2026-09-19 13:53:19.967716
39	user_login	3	10.89.0.1	Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/154.0.0.0 Safari/537.36	{}	2026-09-23 12:18:16.243254
40	user_login	3	10.89.0.1	Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/154.0.0.0 Safari/537.36	{}	2026-09-23 19:46:33.76996
41	user_login	3	10.89.0.1	Mozilla/5.0 (X11; Linux x86_64; rv:156.0) Gecko/20100101 Firefox/156.0	{}	2026-09-28 01:02:49.995983
42	user_login	3	10.89.0.1	Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/154.0.0.0 Safari/537.36	{}	2026-09-28 20:16:29.172718
43	user_login	3	10.89.0.1	Mozilla/5.0 (X11; Linux x86_64; rv:157.0) Gecko/20100101 Firefox/157.0	{}	2026-10-14 10:43:00.530339
44	stripe_income_import_applied	3	10.89.0.1	Mozilla/5.0 (X11; Linux x86_64; rv:157.0) Gecko/20100101 Firefox/157.0	{"kind": "combined", "applied": 2, "error_count": 0, "skipped_matched": 0}	2026-10-14 10:48:09.401335
45	user_login	3	10.89.0.1	Mozilla/5.0 (X11; Linux x86_64; rv:158.0) Gecko/20100101 Firefox/158.0	{}	2026-10-14 23:44:57.03559
46	user_login	3	10.89.0.1	Mozilla/5.0 (X11; Linux x86_64; rv:157.0) Gecko/20100101 Firefox/157.0	{}	2026-10-18 11:58:26.065723
47	user_login	3	10.89.0.1	Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36	{}	2026-10-19 01:26:45.433576
48	login_failed	3	10.89.0.1	Mozilla/5.0 (X11; Linux x86_64; rv:158.0) Gecko/20100101 Firefox/158.0	{"email": "rob3662@gmail.com", "reason": "invalid_password"}	2026-10-26 02:46:27.096584
49	user_login	3	10.89.0.1	Mozilla/5.0 (X11; Linux x86_64; rv:158.0) Gecko/20100101 Firefox/158.0	{}	2026-10-26 02:46:34.563579
50	user_login	3	10.89.0.1	Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36	{}	2026-10-29 01:52:51.10416
51	user_login	3	10.89.0.1	Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36	{}	2026-11-13 03:15:10.619359
52	stripe_income_import_applied	3	10.89.0.1	Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36	{"kind": "combined", "applied": 2, "error_count": 0, "skipped_matched": 0}	2026-11-13 03:15:53.179847
53	stripe_income_import_applied	3	10.89.0.1	Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36	{"kind": "combined", "applied": 0, "error_count": 0, "skipped_matched": 4}	2026-11-13 03:16:52.180283
54	stripe_income_import_applied	3	10.89.0.1	Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36	{"kind": "unified_payments", "applied": 0, "error_count": 0, "skipped_matched": 2}	2026-11-13 03:18:22.670993
55	work_session_deleted	3	10.89.0.1	Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36	{"tenant_id": 3, "session_id": 42}	2026-11-13 03:18:44.037053
56	work_session_deleted	3	10.89.0.1	Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36	{"tenant_id": 3, "session_id": 43}	2026-11-13 03:18:49.271947
57	stripe_income_import_applied	3	10.89.0.1	Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36	{"kind": "unified_payments", "applied": 0, "error_count": 0, "skipped_matched": 2}	2026-11-13 03:19:40.991778
58	stripe_income_import_applied	3	10.89.0.1	Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36	{"kind": "balance_history", "applied": 2, "error_count": 0, "skipped_matched": 0}	2026-11-13 03:21:29.543388
59	stripe_income_import_applied	3	10.89.0.1	Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36	{"kind": "unified_payments", "applied": 2, "error_count": 0, "skipped_matched": 0}	2026-11-13 03:22:20.696396
60	user_login	3	10.89.0.1	Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) SamsungBrowser/31.0 Chrome/148.0.0.0 Mobile Safari/537.36	{}	2026-11-18 17:00:41.79622
61	user_login	3	10.89.0.1	Mozilla/5.0 (X11; Linux x86_64; rv:160.0) Gecko/20100101 Firefox/160.0	{}	2026-11-18 19:43:00.289497
62	stripe_income_import_applied	3	10.89.0.1	Mozilla/5.0 (X11; Linux x86_64; rv:160.0) Gecko/20100101 Firefox/160.0	{"kind": "unified_payments", "applied": 1, "error_count": 0, "skipped_matched": 0}	2026-11-20 00:45:23.861294
63	user_login	3	10.89.0.1	Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36	{}	2026-11-22 11:04:06.609972
64	user_login	3	10.89.0.1	Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36	{}	2026-12-02 22:03:22.158022
\.


--
-- Data for Name: tenant_invites; Type: TABLE DATA; Schema: public; Owner: work_logs_user
--

COPY public.tenant_invites (id, tenant_id, email, token_hash, invited_by_user_id, created_at, expires_at, accepted_at, revoked_at) FROM stdin;
\.


--
-- Data for Name: tenants; Type: TABLE DATA; Schema: public; Owner: work_logs_user
--

COPY public.tenants (id, name, created_at, updated_at, owner_user_id) FROM stdin;
1	Default	2026-05-20 20:20:10.812715	2026-05-20 20:20:10.812715	1
2	Robert's workspace	2026-07-17 20:34:57.355671	2026-07-17 20:34:57.355387	2
3	Robert's workspace	2026-07-17 20:48:23.286812	2026-07-17 20:48:23.286171	3
\.


--
-- Data for Name: users; Type: TABLE DATA; Schema: public; Owner: work_logs_user
--

COPY public.users (id, tenant_id, username, email, password_hash, is_admin, email_verified, verification_token, personal_email, personal_email_verified, personal_email_verification_token, password_reset_token, password_reset_expires, stripe_customer_id, last_login, created_at, updated_at, is_site_admin) FROM stdin;
3	3	Robert	rob3662@gmail.com	scrypt:32768:8:1$zW0EAEF6LuDfs8ok$666b56f215f4176bd36ee8ee2cd3911dd336b884b4f81958a8ea74996d55b5cb2bf4768f6e864180f9ff04d50acae9b612abaa76c8ecbdcce305addd60c86f1d	t	t	\N	\N	f	\N	\N	\N	\N	2026-12-02 22:03:22.118488	2026-07-17 20:48:23.442244	2026-07-17 20:48:23.442623	f
1	1	admin	brakesystemsca@gmail.com	scrypt:32768:8:1$Ntx9jKlWHndqf4VV$d0bbcb21a54ea29c0d14f9dc69379daf58f0cd840c6aedb723c5f335a1b14712fc32d11bff0aebfddc7f260ad228e5c47db8b7ddcfebb0c7bc7cd245d6af425f	t	t	\N	\N	f	\N	\N	\N	\N	2026-09-12 19:35:31.385862	2026-05-20 20:20:10.914515	2026-05-20 20:20:10.914794	t
\.


--
-- Data for Name: work_expense_items; Type: TABLE DATA; Schema: public; Owner: work_logs_user
--

COPY public.work_expense_items (id, tenant_id, session_id, amount, description, created_at, updated_at, stripe_charge_id, source, is_deductible) FROM stdin;
1	3	13	1.60	Stripe fee (ch_3UByMq4GtJVUaLYj11iC16nA)	2026-09-09 01:45:38.266584	2026-09-09 01:45:38.266584	ch_3UByMq4GtJVUaLYj11iC16nA	stripe_csv	t
2	3	14	0.33	Stripe fee (ch_3UAfOF4GtJVUaLYj028AHmT3)	2026-09-09 01:45:38.289585	2026-09-09 01:45:38.289585	ch_3UAfOF4GtJVUaLYj028AHmT3	stripe_csv	t
3	3	15	0.36	Billing - Usage Fee (2026-09-04)	2026-09-09 01:45:38.29864	2026-09-09 01:45:38.29864	txn_1UC9Qc4GtJVUaLYjBr0vLdms	stripe_balance_csv	t
4	3	16	0.01	Billing - Usage Fee (2026-09-01)	2026-09-09 01:45:38.304198	2026-09-09 01:45:38.304198	txn_1UB3Wg4GtJVUaLYjFRm4WUS4	stripe_balance_csv	t
5	3	29	0.44	Stripe fee (ch_3ULB0X4GtJVUaLYj0U4Kzb0Q)	2026-10-14 10:48:09.383227	2026-10-14 10:48:09.383227	ch_3ULB0X4GtJVUaLYj0U4Kzb0Q	stripe_csv	t
6	3	30	0.04	Billing - Usage Fee (2026-09-30)	2026-10-14 10:48:09.396307	2026-10-14 10:48:09.396307	txn_1ULaAI4GtJVUaLYja0m8SdW1	stripe_balance_csv	t
7	3	33	36.39	google play console account fee	2026-10-19 01:35:54.916973	2026-10-19 01:35:54.916986	\N	\N	t
8	3	34	9.87	Facebook ad	2026-10-19 01:42:14.808636	2026-10-19 01:42:14.80865	\N	\N	t
11	3	44	0.04	Billing - Usage Fee (2026-11-10)	2026-11-13 03:21:29.478791	2026-11-13 03:21:29.478791	txn_1UaRyp4GtJVUaLYjMjYuPa9a	stripe_balance_csv	t
12	3	45	0.04	Billing - Usage Fee (2026-10-30)	2026-11-13 03:21:29.52957	2026-11-13 03:21:29.52957	txn_1UWSHA4GtJVUaLYjvDA9Zlc3	stripe_balance_csv	t
13	3	46	0.44	Stripe fee (ch_3Ua6hV4GtJVUaLYj1rDzRZei)	2026-11-13 03:22:20.610444	2026-11-13 03:22:20.610444	ch_3Ua6hV4GtJVUaLYj1rDzRZei	stripe_csv	t
14	3	47	0.44	Stripe fee (ch_3UW4fe4GtJVUaLYj1Fl7UNVD)	2026-11-13 03:22:20.674446	2026-11-13 03:22:20.674446	ch_3UW4fe4GtJVUaLYj1Fl7UNVD	stripe_csv	t
15	3	48	0.44	Stripe fee (ch_3UdU0g4GtJVUaLYj0fW46oMa)	2026-11-20 00:45:23.844651	2026-11-20 00:45:23.844651	ch_3UdU0g4GtJVUaLYj0fW46oMa	stripe_csv	t
\.


--
-- Data for Name: work_income_items; Type: TABLE DATA; Schema: public; Owner: work_logs_user
--

COPY public.work_income_items (id, tenant_id, session_id, amount, description, created_at, updated_at, fee_amount, stripe_charge_id, statement_descriptor, currency, customer_email, stripe_status, source) FROM stdin;
2	3	13	44.99	Subscription creation	2026-09-09 01:45:38.266584	2026-09-09 01:45:38.266584	1.60	ch_3UByMq4GtJVUaLYj11iC16nA	SUB TRACKER NL	CAD	theodoreoconnor@nlesd.ca	Paid	stripe_csv
3	3	14	0.98	Subscription update	2026-09-09 01:45:38.289585	2026-09-09 01:45:38.289585	0.33	ch_3UAfOF4GtJVUaLYj028AHmT3	SUB TRACKER NL	CAD	rob3662@gmail.com	Paid	stripe_csv
4	3	29	4.99	Subscription creation	2026-10-14 10:48:09.383227	2026-10-14 10:48:09.383227	0.44	ch_3ULB0X4GtJVUaLYj0U4Kzb0Q	SUB TRACKER NL	CAD	allisonmitchell@nlesd.ca	Paid	stripe_csv
5	3	46	4.99	Subscription creation	2026-11-13 03:22:20.610444	2026-11-13 03:22:20.610444	0.44	ch_3Ua6hV4GtJVUaLYj1rDzRZei	SUB TRACKER NL	CAD	williamread@nlesd.ca	Paid	stripe_csv
6	3	47	4.99	Subscription update	2026-11-13 03:22:20.674446	2026-11-13 03:22:20.674446	0.44	ch_3UW4fe4GtJVUaLYj1Fl7UNVD	SUB TRACKER NL	CAD	allisonmitchell@nlesd.ca	Paid	stripe_csv
7	3	48	4.99	Subscription creation	2026-11-20 00:45:23.844651	2026-11-20 00:45:23.844651	0.44	ch_3UdU0g4GtJVUaLYj0fW46oMa	SUB TRACKER NL	CAD	kristennorman@nlesd.ca	Paid	stripe_csv
8	3	49	10.00	sold one elf costume	2026-12-02 22:04:07.00682	2026-12-02 22:04:07.006834	\N	\N	\N	\N	\N	\N	\N
\.


--
-- Data for Name: work_sessions; Type: TABLE DATA; Schema: public; Owner: work_logs_user
--

COPY public.work_sessions (id, tenant_id, user_id, project, work_date, start_time, end_time, hours_worked, notes, income, expenses, ended_by_user_id, created_at, updated_at) FROM stdin;
1	3	3	Sub Tracker NL	2026-05-20	20:00:00	22:00:00	2.00		\N	\N	3	2026-07-17 20:50:59.731681	2026-07-17 20:52:02.444103
2	3	3	Sub Tracker NL	2026-06-11	19:30:00	20:30:00	1.00		\N	\N	3	2026-07-17 20:52:49.49899	2026-07-17 20:54:32.306192
25	3	3	Sub Tracker NL	2026-09-23	17:16:00	17:35:48	0.33		\N	\N	3	2026-09-23 19:46:43.24148	2026-09-24 00:29:39.026734
3	3	3	Sub Tracker NL	2026-08-12	20:45:00	21:28:00	0.72		\N	\N	3	2026-08-12 22:48:30.220203	2026-08-12 23:58:18.960068
4	3	3	Sub Tracker NL	2026-08-21	19:58:00	21:04:00	1.10		\N	\N	3	2026-08-21 22:28:43.871457	2026-08-21 23:59:26.510393
26	3	3	Sub Tracker NL	2026-09-24	20:10:00	21:11:00	1.02		\N	\N	3	2026-09-24 23:40:49.973152	2026-09-24 23:42:00.523871
5	3	3	Sub Tracker NL	2026-08-29	13:14:00	14:27:12	1.22		\N	\N	3	2026-08-29 15:44:56.880657	2026-08-29 18:12:35.413423
6	3	3	Sub Tracker NL	2026-08-29	15:42:00	16:47:00	1.08		\N	\N	3	2026-08-29 18:12:52.908888	2026-08-29 19:17:48.243935
8	3	3	Sub Tracker NL	2026-08-31	10:32:00	10:59:00	0.45		\N	\N	3	2026-08-31 13:28:00.921594	2026-08-31 13:36:54.766299
9	3	3	Sub Tracker NL	2026-09-04	15:00:00	15:25:00	0.42		\N	\N	3	2026-09-04 17:30:35.139177	2026-09-04 18:00:48.378666
10	3	3	Sub Tracker NL	2026-09-04	16:57:00	17:01:00	0.07		\N	\N	3	2026-09-04 19:27:45.682242	2026-09-04 19:31:44.945212
11	3	3	Sub Tracker NL	2026-09-05	17:30:00	18:30:00	1.00		\N	\N	3	2026-09-05 18:31:45.505562	2026-09-05 21:01:01.554977
27	3	3	Sub Tracker NL	2026-09-27	22:30:00	22:49:48	0.33		\N	\N	3	2026-09-28 20:17:04.125322	2026-09-28 20:17:39.207922
28	3	3	Sub Tracker NL	2026-09-28	17:30:00	17:48:00	0.30		\N	\N	3	2026-09-28 20:18:01.978439	2026-09-28 20:18:31.857857
13	3	3	Sub Tracker NL	2026-09-04	00:00:00	00:00:00	0.00	Created from Stripe CSV import	44.99	1.60	3	2026-09-09 01:45:38.26659	2026-09-09 01:45:38.286731
14	3	3	Sub Tracker NL	2026-09-01	00:00:00	00:00:00	0.00	Created from Stripe CSV import	0.98	0.33	3	2026-09-09 01:45:38.28959	2026-09-09 01:45:38.296758
15	3	3	Stripe fees	2026-09-05	00:00:00	00:00:00	0.00	Created from Stripe CSV import	\N	0.36	3	2026-09-09 01:45:38.298645	2026-09-09 01:45:38.302334
16	3	3	Stripe fees	2026-09-02	00:00:00	00:00:00	0.00	Created from Stripe CSV import	\N	0.01	3	2026-09-09 01:45:38.304202	2026-09-09 01:45:38.307535
40	3	3	Sub Tracker NL	2026-10-27	23:46:00	23:55:00	0.15		\N	\N	3	2026-10-29 02:16:58.572823	2026-10-29 02:17:19.287487
29	3	3	Sub Tracker NL	2026-09-30	00:00:00	00:00:00	0.00	Created from Stripe CSV import	4.99	0.44	3	2026-10-14 10:48:09.383233	2026-10-14 10:48:09.393819
30	3	3	Stripe fees	2026-10-01	00:00:00	00:00:00	0.00	Created from Stripe CSV import	\N	0.04	3	2026-10-14 10:48:09.396312	2026-10-14 10:48:09.399903
18	3	3	Sub Tracker NL	2026-09-11	15:00:00	15:40:12	0.67	Social Media	\N	\N	3	2026-09-12 19:37:52.404495	2026-09-12 19:41:17.309508
19	3	3	Sub Tracker NL	2026-09-12	17:11:00	17:21:00	0.17	Instagram profile and first post	\N	\N	3	2026-09-12 19:41:42.553006	2026-09-12 19:51:27.969063
7	3	3	Sub Tracker NL	2026-08-30	08:51:00	10:43:12	1.87	setting up Stripe live account	\N	\N	3	2026-08-30 11:21:51.842076	2026-09-12 20:03:54.873081
17	3	3	Sub Tracker NL	2026-09-10	22:05:00	00:05:00	2.00	Facebook profile	\N	\N	3	2026-09-12 19:36:28.983367	2026-09-12 20:04:49.848449
20	3	3	Sub Tracker NL	2026-09-14	16:56:00	17:57:00	1.02		\N	\N	3	2026-09-14 20:26:59.24996	2026-09-14 20:27:42.836322
21	3	3	Sub Tracker NL	2026-09-14	22:30:00	23:30:00	1.00		\N	\N	3	2026-09-16 19:01:52.887062	2026-09-16 19:03:07.42255
22	3	3	Sub Tracker NL	2026-09-16	16:33:00	17:29:00	0.93		\N	\N	3	2026-09-16 19:03:25.908373	2026-09-16 19:59:49.873799
23	3	3	Sub Tracker NL	2026-09-19	11:20:00	11:50:00	0.50	working on social media posts	\N	\N	3	2026-09-19 13:53:58.674821	2026-09-20 22:37:03.515593
24	3	3	Sub Tracker NL	2026-09-22	10:48:00	11:57:00	1.15		\N	\N	3	2026-09-23 12:18:46.982267	2026-09-23 12:19:59.778898
31	3	3	Sub Tracker NL	2026-10-14	20:50:00	21:15:00	0.42		\N	\N	3	2026-10-14 23:45:29.476832	2026-10-14 23:45:50.991046
32	3	3	Sub Tracker NL	2026-10-17	19:30:00	21:00:00	1.50		\N	\N	3	2026-10-18 11:59:12.666437	2026-10-18 11:59:31.885108
47	3	3	Sub Tracker NL	2026-10-30	00:00:00	00:00:00	0.00	Created from Stripe CSV import	4.99	0.44	3	2026-11-13 03:22:20.674463	2026-11-13 03:22:20.692799
34	3	3	Sub Tracker NL	2026-09-19	23:09:00	23:09:00	0.00	meta ad	\N	9.87	3	2026-10-19 01:42:01.89306	2026-10-19 01:42:18.278378
33	3	3	Sub Tracker NL	2026-10-18	23:04:00	23:04:00	0.00	Google Play Console account fee. Paid with Simplii Financial CC	\N	36.39	3	2026-10-19 01:35:08.505385	2026-10-19 01:46:09.73217
35	3	3	Sub Tracker NL	2026-10-20	23:00:00	00:00:00	1.00	working on app	\N	\N	3	2026-10-21 01:47:27.63265	2026-10-22 02:15:42.357998
36	3	3	Sub Tracker NL	2026-10-21	23:30:00	00:15:00	0.75	Google play console	\N	\N	3	2026-10-22 02:16:33.303679	2026-10-23 00:51:28.413851
37	3	3	Sub Tracker NL	2026-10-22	23:00:00	23:45:00	0.75		\N	\N	3	2026-10-23 21:15:34.803888	2026-10-23 21:15:57.010143
38	3	3	Sub Tracker NL	2026-10-23	20:44:00	20:50:00	0.10		\N	\N	3	2026-10-29 02:15:00.568192	2026-10-29 02:15:22.403053
39	3	3	Sub Tracker NL	2026-10-26	19:45:00	20:45:00	1.00		\N	\N	3	2026-10-29 02:15:50.203596	2026-10-29 02:16:42.12004
48	3	3	Sub Tracker NL	2026-11-19	00:00:00	00:00:00	0.00	Created from Stripe CSV import	4.99	0.44	3	2026-11-20 00:45:23.844665	2026-11-20 00:45:23.859555
41	3	3	Sub Tracker NL	2026-10-28	23:15:00	00:15:00	1.00		\N	\N	3	2026-10-29 02:17:29.715917	2026-11-13 03:20:43.382663
44	3	3	Stripe fees	2026-11-11	00:00:00	00:00:00	0.00	Created from Stripe CSV import	\N	0.04	3	2026-11-13 03:21:29.478807	2026-11-13 03:21:29.523271
45	3	3	Stripe fees	2026-10-31	00:00:00	00:00:00	0.00	Created from Stripe CSV import	\N	0.04	3	2026-11-13 03:21:29.529584	2026-11-13 03:21:29.5395
46	3	3	Sub Tracker NL	2026-11-10	00:00:00	00:00:00	0.00	Created from Stripe CSV import	4.99	0.44	3	2026-11-13 03:22:20.610463	2026-11-13 03:22:20.665998
49	3	3	3D Printing	2026-12-02	18:33:00	18:42:36	0.16	Elf Nee Doh costume print	10.00	\N	3	2026-12-02 22:03:51.459296	2026-12-02 22:04:37.146597
\.


--
-- Data for Name: work_tasks; Type: TABLE DATA; Schema: public; Owner: work_logs_user
--

COPY public.work_tasks (id, tenant_id, session_id, user_id, task_text, created_at, updated_at) FROM stdin;
1	3	1	3	Increased max users that can register	2026-07-17 20:51:19.702966	2026-07-17 20:51:19.702979
2	3	1	3	Fixed database connection issue	2026-07-17 20:51:34.274677	2026-07-17 20:51:34.274692
3	3	1	3	worked on setup script for site containers	2026-07-17 20:51:48.383626	2026-07-17 20:51:48.383638
4	3	2	3	Fixed dashboard summary	2026-07-17 20:53:04.380923	2026-07-17 20:53:04.380937
5	3	2	3	Added yearly summary modal	2026-07-17 20:53:14.079141	2026-07-17 20:53:14.079153
6	3	2	3	moved EI report icon and made ei report modal	2026-07-17 20:53:32.234791	2026-07-17 20:53:32.234805
7	3	2	3	Added job_id column to work_days table in database	2026-07-17 20:53:54.206182	2026-07-17 20:53:54.206194
8	3	2	3	minor changes to ei-guide	2026-07-17 20:54:04.984587	2026-07-17 20:54:04.984601
9	3	2	3	edited mobile layout for calendar, weekly instead of monthly	2026-07-17 20:54:25.799749	2026-07-17 20:54:25.799761
10	3	3	3	updated plans page with pricing and made page public	2026-08-12 23:37:14.699571	2026-08-12 23:37:14.699584
11	3	3	3	deployed update to live site	2026-08-12 23:40:14.609208	2026-08-12 23:40:14.609244
12	3	3	3	Set up environmental variables for Stripe	2026-08-12 23:58:11.227964	2026-08-12 23:58:11.227968
13	3	4	3	created Stripe account	2026-08-21 23:34:07.650213	2026-08-21 23:34:07.650217
14	3	4	3	setting up stripe for subtracker	2026-08-21 23:34:24.506388	2026-08-21 23:34:24.506401
15	3	4	3	testing stripe in sandbox	2026-08-21 23:34:33.347586	2026-08-21 23:34:33.347599
16	3	5	3	created icon and logo for stripe and finished updating the business settings in stripe sandbox	2026-08-29 16:57:03.821018	2026-08-29 16:57:03.821032
17	3	6	3	Add holidays and breaks for 26-27 school year	2026-08-29 18:13:11.715182	2026-08-29 18:13:11.715196
18	3	6	3	added pay days for 26-27 school year	2026-08-29 18:30:43.859291	2026-08-29 18:30:43.859304
19	3	6	3	added in logic to use the last pay schedule if the current one doesn't exist because of an expired contract	2026-08-29 18:47:28.835544	2026-08-29 18:47:28.835556
20	3	6	3	fine tuning stripe webhook actions, testing cancelling subscription by user	2026-08-29 19:17:45.734834	2026-08-29 19:17:45.734839
21	3	7	3	worked on email bugs	2026-08-30 13:26:56.416182	2026-08-30 13:26:56.416195
22	3	7	3	tested daily subscription in sandbox that will trigger the day before the site goes live	2026-08-30 13:27:24.381556	2026-08-30 13:27:24.381569
23	3	7	3	verified .env file for server	2026-08-30 13:27:41.686329	2026-08-30 13:27:41.686342
24	3	7	3	verified stripe webhook actions	2026-08-30 13:28:30.787521	2026-08-30 13:28:30.787535
25	3	8	3	transferred all strip setting to live account	2026-08-31 13:28:19.71208	2026-08-31 13:28:19.712095
26	3	8	3	fixed bug with promo end date and subscriptions	2026-08-31 13:29:07.948024	2026-08-31 13:29:07.948038
27	3	9	3	Archived daily subscription price on Stripe	2026-09-04 17:31:43.970267	2026-09-04 17:31:43.970282
28	3	9	3	got cursor to work on visual upgrades for site	2026-09-04 18:00:36.731867	2026-09-04 18:00:36.73188
29	3	10	3	got cursor to work on secondary visual updates,	2026-09-04 19:31:40.360153	2026-09-04 19:31:40.360164
30	3	11	3	working on pay stub recognition and comparison to work days	2026-09-05 18:32:01.0359	2026-09-05 18:32:01.035913
31	3	11	3	pay stub recognition and updates working and deployed on server	2026-09-05 21:00:38.763822	2026-09-05 21:00:38.763826
32	3	17	3	Worked on AI setting for social media manager	2026-09-12 19:36:46.041123	2026-09-12 19:36:46.041137
33	3	17	3	created facebook page	2026-09-12 19:36:53.405482	2026-09-12 19:36:53.405496
34	3	18	3	First Facebook post	2026-09-12 19:38:03.390324	2026-09-12 19:38:03.390338
35	3	18	3	Create Instagram Account	2026-09-12 19:38:11.485693	2026-09-12 19:38:11.485705
36	3	19	3	First Instagram post	2026-09-12 19:51:20.83679	2026-09-12 19:51:20.836804
37	3	20	3	fixed calendar layout bug	2026-09-14 20:27:13.425329	2026-09-14 20:27:13.425342
38	3	20	3	changed new user creation to now make a school years entry	2026-09-14 20:27:28.294959	2026-09-14 20:27:28.294973
39	3	20	3	changes so yearly subscription only shows in september	2026-09-14 20:27:40.322645	2026-09-14 20:27:40.322658
40	3	21	3	A2 Facebook and Instagram Post	2026-09-16 19:02:09.161784	2026-09-16 19:02:09.161796
41	3	21	3	High rate detection implemented and added to marketing topics	2026-09-16 19:02:35.262318	2026-09-16 19:02:35.262351
42	3	21	3	added missing features to marketing topics	2026-09-16 19:02:45.266047	2026-09-16 19:02:45.26606
43	3	22	3	changed Year of Teaching to Pay Schedule Step to be more clear when updating profiles	2026-09-16 19:23:43.657599	2026-09-16 19:23:43.657612
44	3	22	3	Admin email from site	2026-09-16 19:54:22.189883	2026-09-16 19:54:22.189897
45	3	22	3	total column layout fixed for larger numbers	2026-09-16 19:54:52.873484	2026-09-16 19:54:52.873496
46	3	22	3	Net EI payment estimate on EI Report modal now	2026-09-16 19:55:10.246266	2026-09-16 19:55:10.246279
47	3	22	3	added block feature for registered users, not just new registrations.	2026-09-16 19:57:39.472757	2026-09-16 19:57:39.472761
48	3	23	3	changed how posts and assets are stored	2026-09-19 13:54:19.105653	2026-09-19 13:54:19.105665
49	3	23	3	Had Cursor create all planned posts and images	2026-09-20 22:37:25.172073	2026-09-20 22:37:25.172078
50	3	24	3	proof reading social media posts and fixing images	2026-09-23 12:19:12.647511	2026-09-23 12:19:12.647524
51	3	24	3	changed order of posts and created schedule for posting	2026-09-23 12:19:31.318683	2026-09-23 12:19:31.318697
52	3	24	3	Posted B3 post	2026-09-23 12:19:46.752448	2026-09-23 12:19:46.752461
53	3	25	3	adding detection for replacement in the teachers name to make sure pay estimates are accurate	2026-09-23 19:47:09.434391	2026-09-23 19:47:09.434404
54	3	25	3	Small chat with cursor then let it run	2026-09-24 00:29:30.692849	2026-09-24 00:29:30.692862
55	3	26	3	Added replacements functionality to sub tracker. Can enter replacements and they will show on the calendar and functions like regular sub days for ei, but show accurate pay estimates based on 26 pay period.	2026-09-24 23:41:56.701628	2026-09-24 23:41:56.701641
56	3	27	3	scheduled social media posts	2026-09-28 20:17:14.270144	2026-09-28 20:17:14.270158
57	3	28	3	modified options for certificate level	2026-09-28 20:18:15.783119	2026-09-28 20:18:15.783135
58	3	28	3	added warning banner for level iV or below	2026-09-28 20:18:29.844369	2026-09-28 20:18:29.844382
59	3	31	3	fixed some admin page bugs and added email feature to subsription page	2026-10-14 23:45:48.027635	2026-10-14 23:45:48.027648
60	3	32	3	Created V1 of the mobile app	2026-10-18 11:59:26.932713	2026-10-18 11:59:26.932725
61	3	35	3	tweaked wording for google play store	2026-10-21 01:47:41.089873	2026-10-21 01:47:41.089886
62	3	35	3	tested on live site in expo go	2026-10-21 01:47:52.94933	2026-10-21 01:47:52.949343
63	3	35	3	started on google play console setup for app	2026-10-22 02:16:11.400501	2026-10-22 02:16:11.400505
64	3	37	3	created V1 of android app and uploaded to google play console	2026-10-23 21:15:52.307103	2026-10-23 21:15:52.307116
65	3	38	3	EI report was using high rate for all entries	2026-10-29 02:15:17.440475	2026-10-29 02:15:17.440488
66	3	39	3	modified recent work day layout	2026-10-29 02:16:14.215798	2026-10-29 02:16:14.21581
67	3	39	3	changed indexing for dashboard stats	2026-10-29 02:16:28.264299	2026-10-29 02:16:28.264313
68	3	39	3	added person email to details for admin users	2026-10-29 02:16:37.649552	2026-10-29 02:16:37.649565
69	3	40	3	added mobile tag to security events	2026-10-29 02:17:06.059582	2026-10-29 02:17:06.059594
70	3	41	3	Fixed how replacement pay is calculated for estimates	2026-10-29 02:17:42.817392	2026-10-29 02:17:42.817405
71	3	41	3	updated mobile app	2026-10-29 02:17:49.287271	2026-10-29 02:17:49.287304
72	3	41	3	added email export for admin account	2026-10-29 02:48:02.423061	2026-10-29 02:48:02.423075
73	3	41	3	added instruction for app on site	2026-10-29 02:48:11.87308	2026-10-29 02:48:11.873093
74	3	41	3	added personal email to subscription page	2026-10-29 02:48:21.258189	2026-10-29 02:48:21.258201
75	3	41	3	added database size to server metrics	2026-10-29 02:48:34.561611	2026-10-29 02:48:34.561623
\.


--
-- Name: blocked_registration_prefixes_id_seq; Type: SEQUENCE SET; Schema: public; Owner: work_logs_user
--

SELECT pg_catalog.setval('public.blocked_registration_prefixes_id_seq', 1, false);


--
-- Name: security_events_id_seq; Type: SEQUENCE SET; Schema: public; Owner: work_logs_user
--

SELECT pg_catalog.setval('public.security_events_id_seq', 64, true);


--
-- Name: tenant_invites_id_seq; Type: SEQUENCE SET; Schema: public; Owner: work_logs_user
--

SELECT pg_catalog.setval('public.tenant_invites_id_seq', 1, false);


--
-- Name: tenants_id_seq; Type: SEQUENCE SET; Schema: public; Owner: work_logs_user
--

SELECT pg_catalog.setval('public.tenants_id_seq', 3, true);


--
-- Name: users_id_seq; Type: SEQUENCE SET; Schema: public; Owner: work_logs_user
--

SELECT pg_catalog.setval('public.users_id_seq', 3, true);


--
-- Name: work_expense_items_id_seq; Type: SEQUENCE SET; Schema: public; Owner: work_logs_user
--

SELECT pg_catalog.setval('public.work_expense_items_id_seq', 15, true);


--
-- Name: work_income_items_id_seq; Type: SEQUENCE SET; Schema: public; Owner: work_logs_user
--

SELECT pg_catalog.setval('public.work_income_items_id_seq', 8, true);


--
-- Name: work_sessions_id_seq; Type: SEQUENCE SET; Schema: public; Owner: work_logs_user
--

SELECT pg_catalog.setval('public.work_sessions_id_seq', 49, true);


--
-- Name: work_tasks_id_seq; Type: SEQUENCE SET; Schema: public; Owner: work_logs_user
--

SELECT pg_catalog.setval('public.work_tasks_id_seq', 75, true);


--
-- Name: blocked_registration_prefixes blocked_registration_prefixes_pkey; Type: CONSTRAINT; Schema: public; Owner: work_logs_user
--

ALTER TABLE ONLY public.blocked_registration_prefixes
    ADD CONSTRAINT blocked_registration_prefixes_pkey PRIMARY KEY (id);


--
-- Name: blocked_registration_prefixes blocked_registration_prefixes_prefix_key; Type: CONSTRAINT; Schema: public; Owner: work_logs_user
--

ALTER TABLE ONLY public.blocked_registration_prefixes
    ADD CONSTRAINT blocked_registration_prefixes_prefix_key UNIQUE (prefix);


--
-- Name: security_events security_events_pkey; Type: CONSTRAINT; Schema: public; Owner: work_logs_user
--

ALTER TABLE ONLY public.security_events
    ADD CONSTRAINT security_events_pkey PRIMARY KEY (id);


--
-- Name: tenant_invites tenant_invites_pkey; Type: CONSTRAINT; Schema: public; Owner: work_logs_user
--

ALTER TABLE ONLY public.tenant_invites
    ADD CONSTRAINT tenant_invites_pkey PRIMARY KEY (id);


--
-- Name: tenant_invites tenant_invites_token_hash_key; Type: CONSTRAINT; Schema: public; Owner: work_logs_user
--

ALTER TABLE ONLY public.tenant_invites
    ADD CONSTRAINT tenant_invites_token_hash_key UNIQUE (token_hash);


--
-- Name: tenants tenants_pkey; Type: CONSTRAINT; Schema: public; Owner: work_logs_user
--

ALTER TABLE ONLY public.tenants
    ADD CONSTRAINT tenants_pkey PRIMARY KEY (id);


--
-- Name: users users_pkey; Type: CONSTRAINT; Schema: public; Owner: work_logs_user
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_pkey PRIMARY KEY (id);


--
-- Name: users users_tenant_id_email_key; Type: CONSTRAINT; Schema: public; Owner: work_logs_user
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_tenant_id_email_key UNIQUE (tenant_id, email);


--
-- Name: users users_tenant_id_username_key; Type: CONSTRAINT; Schema: public; Owner: work_logs_user
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_tenant_id_username_key UNIQUE (tenant_id, username);


--
-- Name: work_expense_items work_expense_items_pkey; Type: CONSTRAINT; Schema: public; Owner: work_logs_user
--

ALTER TABLE ONLY public.work_expense_items
    ADD CONSTRAINT work_expense_items_pkey PRIMARY KEY (id);


--
-- Name: work_income_items work_income_items_pkey; Type: CONSTRAINT; Schema: public; Owner: work_logs_user
--

ALTER TABLE ONLY public.work_income_items
    ADD CONSTRAINT work_income_items_pkey PRIMARY KEY (id);


--
-- Name: work_sessions work_sessions_pkey; Type: CONSTRAINT; Schema: public; Owner: work_logs_user
--

ALTER TABLE ONLY public.work_sessions
    ADD CONSTRAINT work_sessions_pkey PRIMARY KEY (id);


--
-- Name: work_tasks work_tasks_pkey; Type: CONSTRAINT; Schema: public; Owner: work_logs_user
--

ALTER TABLE ONLY public.work_tasks
    ADD CONSTRAINT work_tasks_pkey PRIMARY KEY (id);


--
-- Name: idx_tenant_invites_one_pending_per_email; Type: INDEX; Schema: public; Owner: work_logs_user
--

CREATE UNIQUE INDEX idx_tenant_invites_one_pending_per_email ON public.tenant_invites USING btree (tenant_id, lower(TRIM(BOTH FROM email))) WHERE ((accepted_at IS NULL) AND (revoked_at IS NULL));


--
-- Name: idx_tenant_invites_tenant; Type: INDEX; Schema: public; Owner: work_logs_user
--

CREATE INDEX idx_tenant_invites_tenant ON public.tenant_invites USING btree (tenant_id);


--
-- Name: idx_work_expense_items_session; Type: INDEX; Schema: public; Owner: work_logs_user
--

CREATE INDEX idx_work_expense_items_session ON public.work_expense_items USING btree (session_id);


--
-- Name: idx_work_expense_items_tenant_stripe_charge; Type: INDEX; Schema: public; Owner: work_logs_user
--

CREATE UNIQUE INDEX idx_work_expense_items_tenant_stripe_charge ON public.work_expense_items USING btree (tenant_id, stripe_charge_id) WHERE ((stripe_charge_id IS NOT NULL) AND (btrim(stripe_charge_id) <> ''::text));


--
-- Name: idx_work_income_items_session; Type: INDEX; Schema: public; Owner: work_logs_user
--

CREATE INDEX idx_work_income_items_session ON public.work_income_items USING btree (session_id);


--
-- Name: idx_work_income_items_tenant_stripe_charge; Type: INDEX; Schema: public; Owner: work_logs_user
--

CREATE UNIQUE INDEX idx_work_income_items_tenant_stripe_charge ON public.work_income_items USING btree (tenant_id, stripe_charge_id) WHERE ((stripe_charge_id IS NOT NULL) AND (btrim(stripe_charge_id) <> ''::text));


--
-- Name: idx_work_sessions_tenant_user; Type: INDEX; Schema: public; Owner: work_logs_user
--

CREATE INDEX idx_work_sessions_tenant_user ON public.work_sessions USING btree (tenant_id, user_id);


--
-- Name: idx_work_sessions_tenant_work_date; Type: INDEX; Schema: public; Owner: work_logs_user
--

CREATE INDEX idx_work_sessions_tenant_work_date ON public.work_sessions USING btree (tenant_id, work_date DESC);


--
-- Name: idx_work_tasks_session; Type: INDEX; Schema: public; Owner: work_logs_user
--

CREATE INDEX idx_work_tasks_session ON public.work_tasks USING btree (session_id);


--
-- Name: tenant_invites tenant_invites_invited_by_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: work_logs_user
--

ALTER TABLE ONLY public.tenant_invites
    ADD CONSTRAINT tenant_invites_invited_by_user_id_fkey FOREIGN KEY (invited_by_user_id) REFERENCES public.users(id) ON DELETE SET NULL;


--
-- Name: tenant_invites tenant_invites_tenant_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: work_logs_user
--

ALTER TABLE ONLY public.tenant_invites
    ADD CONSTRAINT tenant_invites_tenant_id_fkey FOREIGN KEY (tenant_id) REFERENCES public.tenants(id) ON DELETE CASCADE;


--
-- Name: users users_tenant_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: work_logs_user
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_tenant_id_fkey FOREIGN KEY (tenant_id) REFERENCES public.tenants(id) ON DELETE CASCADE;


--
-- Name: work_expense_items work_expense_items_session_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: work_logs_user
--

ALTER TABLE ONLY public.work_expense_items
    ADD CONSTRAINT work_expense_items_session_id_fkey FOREIGN KEY (session_id) REFERENCES public.work_sessions(id) ON DELETE CASCADE;


--
-- Name: work_expense_items work_expense_items_tenant_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: work_logs_user
--

ALTER TABLE ONLY public.work_expense_items
    ADD CONSTRAINT work_expense_items_tenant_id_fkey FOREIGN KEY (tenant_id) REFERENCES public.tenants(id) ON DELETE CASCADE;


--
-- Name: work_income_items work_income_items_session_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: work_logs_user
--

ALTER TABLE ONLY public.work_income_items
    ADD CONSTRAINT work_income_items_session_id_fkey FOREIGN KEY (session_id) REFERENCES public.work_sessions(id) ON DELETE CASCADE;


--
-- Name: work_income_items work_income_items_tenant_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: work_logs_user
--

ALTER TABLE ONLY public.work_income_items
    ADD CONSTRAINT work_income_items_tenant_id_fkey FOREIGN KEY (tenant_id) REFERENCES public.tenants(id) ON DELETE CASCADE;


--
-- Name: work_sessions work_sessions_ended_by_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: work_logs_user
--

ALTER TABLE ONLY public.work_sessions
    ADD CONSTRAINT work_sessions_ended_by_user_id_fkey FOREIGN KEY (ended_by_user_id) REFERENCES public.users(id) ON DELETE SET NULL;


--
-- Name: work_sessions work_sessions_tenant_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: work_logs_user
--

ALTER TABLE ONLY public.work_sessions
    ADD CONSTRAINT work_sessions_tenant_id_fkey FOREIGN KEY (tenant_id) REFERENCES public.tenants(id) ON DELETE CASCADE;


--
-- Name: work_sessions work_sessions_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: work_logs_user
--

ALTER TABLE ONLY public.work_sessions
    ADD CONSTRAINT work_sessions_user_id_fkey FOREIGN KEY (user_id) REFERENCES public.users(id) ON DELETE CASCADE;


--
-- Name: work_tasks work_tasks_session_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: work_logs_user
--

ALTER TABLE ONLY public.work_tasks
    ADD CONSTRAINT work_tasks_session_id_fkey FOREIGN KEY (session_id) REFERENCES public.work_sessions(id) ON DELETE CASCADE;


--
-- Name: work_tasks work_tasks_tenant_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: work_logs_user
--

ALTER TABLE ONLY public.work_tasks
    ADD CONSTRAINT work_tasks_tenant_id_fkey FOREIGN KEY (tenant_id) REFERENCES public.tenants(id) ON DELETE CASCADE;


--
-- Name: work_tasks work_tasks_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: work_logs_user
--

ALTER TABLE ONLY public.work_tasks
    ADD CONSTRAINT work_tasks_user_id_fkey FOREIGN KEY (user_id) REFERENCES public.users(id) ON DELETE SET NULL;


--
-- Name: SCHEMA public; Type: ACL; Schema: -; Owner: pg_database_owner
--

GRANT ALL ON SCHEMA public TO work_logs_user;


--
-- PostgreSQL database dump complete
--

\unrestrict 2TFeQ0Fy5PYdjFRVDbIRpQYr1amxoGWkggUDbUvCDDPcTCaaqcIfJ4o2yye5p3v

