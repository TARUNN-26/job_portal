--
-- PostgreSQL database dump
--

\restrict 283soPfwhrBeBobW8LshMRInHXF2xBDN5DTBcI50ANhwJVWnYAq7pEbTB73QyBo

-- Dumped from database version 18.6
-- Dumped by pg_dump version 18.6

-- Started on 2026-12-03 08:59:02

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

--
-- TOC entry 864 (class 1247 OID 16534)
-- Name: application_status; Type: TYPE; Schema: public; Owner: -
--

CREATE TYPE public.application_status AS ENUM (
    'APPLIED',
    'UNDER_REVIEW',
    'SHORTLISTED',
    'REJECTED',
    'SELECTED',
    'HIRED'
);


--
-- TOC entry 867 (class 1247 OID 16546)
-- Name: employment_type; Type: TYPE; Schema: public; Owner: -
--

CREATE TYPE public.employment_type AS ENUM (
    'FULL_TIME',
    'PART_TIME',
    'INTERNSHIP',
    'CONTRACT'
);


--
-- TOC entry 861 (class 1247 OID 16526)
-- Name: user_role; Type: TYPE; Schema: public; Owner: -
--

CREATE TYPE public.user_role AS ENUM (
    'JOB_SEEKER',
    'RECRUITER',
    'ADMIN'
);


SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- TOC entry 228 (class 1259 OID 16632)
-- Name: applications; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.applications (
    application_id integer NOT NULL,
    job_id integer NOT NULL,
    candidate_id integer NOT NULL,
    application_date timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    status public.application_status DEFAULT 'APPLIED'::public.application_status
);


--
-- TOC entry 227 (class 1259 OID 16631)
-- Name: applications_application_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.applications_application_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- TOC entry 5077 (class 0 OID 0)
-- Dependencies: 227
-- Name: applications_application_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.applications_application_id_seq OWNED BY public.applications.application_id;


--
-- TOC entry 222 (class 1259 OID 16573)
-- Name: job_seeker_profiles; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.job_seeker_profiles (
    profile_id integer NOT NULL,
    user_id integer NOT NULL,
    education text,
    skills text,
    experience text,
    phone character varying(20),
    address text,
    resume character varying(500)
);


--
-- TOC entry 221 (class 1259 OID 16572)
-- Name: job_seeker_profiles_profile_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.job_seeker_profiles_profile_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- TOC entry 5078 (class 0 OID 0)
-- Dependencies: 221
-- Name: job_seeker_profiles_profile_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.job_seeker_profiles_profile_id_seq OWNED BY public.job_seeker_profiles.profile_id;


--
-- TOC entry 226 (class 1259 OID 16610)
-- Name: jobs; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.jobs (
    job_id integer NOT NULL,
    recruiter_id integer NOT NULL,
    job_title character varying(200) NOT NULL,
    description text NOT NULL,
    skills text NOT NULL,
    qualification text,
    experience character varying(100),
    location character varying(150),
    salary character varying(100),
    employment_type public.employment_type DEFAULT 'FULL_TIME'::public.employment_type,
    posted_date timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    is_active boolean DEFAULT true,
    company_name character varying(150)
);


--
-- TOC entry 225 (class 1259 OID 16609)
-- Name: jobs_job_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.jobs_job_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- TOC entry 5079 (class 0 OID 0)
-- Dependencies: 225
-- Name: jobs_job_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.jobs_job_id_seq OWNED BY public.jobs.job_id;


--
-- TOC entry 224 (class 1259 OID 16591)
-- Name: recruiters; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.recruiters (
    recruiter_id integer NOT NULL,
    user_id integer NOT NULL,
    company_name character varying(200) NOT NULL,
    company_details text
);


--
-- TOC entry 223 (class 1259 OID 16590)
-- Name: recruiters_recruiter_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.recruiters_recruiter_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- TOC entry 5080 (class 0 OID 0)
-- Dependencies: 223
-- Name: recruiters_recruiter_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.recruiters_recruiter_id_seq OWNED BY public.recruiters.recruiter_id;


--
-- TOC entry 220 (class 1259 OID 16556)
-- Name: users; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.users (
    user_id integer NOT NULL,
    name character varying(100) NOT NULL,
    email character varying(150) NOT NULL,
    password character varying(255) NOT NULL,
    role public.user_role NOT NULL,
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


--
-- TOC entry 219 (class 1259 OID 16555)
-- Name: users_user_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.users_user_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- TOC entry 5081 (class 0 OID 0)
-- Dependencies: 219
-- Name: users_user_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.users_user_id_seq OWNED BY public.users.user_id;


--
-- TOC entry 4893 (class 2604 OID 16635)
-- Name: applications application_id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.applications ALTER COLUMN application_id SET DEFAULT nextval('public.applications_application_id_seq'::regclass);


--
-- TOC entry 4887 (class 2604 OID 16576)
-- Name: job_seeker_profiles profile_id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.job_seeker_profiles ALTER COLUMN profile_id SET DEFAULT nextval('public.job_seeker_profiles_profile_id_seq'::regclass);


--
-- TOC entry 4889 (class 2604 OID 16613)
-- Name: jobs job_id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.jobs ALTER COLUMN job_id SET DEFAULT nextval('public.jobs_job_id_seq'::regclass);


--
-- TOC entry 4888 (class 2604 OID 16594)
-- Name: recruiters recruiter_id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.recruiters ALTER COLUMN recruiter_id SET DEFAULT nextval('public.recruiters_recruiter_id_seq'::regclass);


--
-- TOC entry 4885 (class 2604 OID 16559)
-- Name: users user_id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.users ALTER COLUMN user_id SET DEFAULT nextval('public.users_user_id_seq'::regclass);


--
-- TOC entry 4915 (class 2606 OID 16642)
-- Name: applications applications_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.applications
    ADD CONSTRAINT applications_pkey PRIMARY KEY (application_id);


--
-- TOC entry 4902 (class 2606 OID 16582)
-- Name: job_seeker_profiles job_seeker_profiles_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.job_seeker_profiles
    ADD CONSTRAINT job_seeker_profiles_pkey PRIMARY KEY (profile_id);


--
-- TOC entry 4904 (class 2606 OID 16584)
-- Name: job_seeker_profiles job_seeker_profiles_user_id_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.job_seeker_profiles
    ADD CONSTRAINT job_seeker_profiles_user_id_key UNIQUE (user_id);


--
-- TOC entry 4913 (class 2606 OID 16625)
-- Name: jobs jobs_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.jobs
    ADD CONSTRAINT jobs_pkey PRIMARY KEY (job_id);


--
-- TOC entry 4906 (class 2606 OID 16601)
-- Name: recruiters recruiters_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.recruiters
    ADD CONSTRAINT recruiters_pkey PRIMARY KEY (recruiter_id);


--
-- TOC entry 4908 (class 2606 OID 16603)
-- Name: recruiters recruiters_user_id_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.recruiters
    ADD CONSTRAINT recruiters_user_id_key UNIQUE (user_id);


--
-- TOC entry 4919 (class 2606 OID 16644)
-- Name: applications unique_job_application; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.applications
    ADD CONSTRAINT unique_job_application UNIQUE (job_id, candidate_id);


--
-- TOC entry 4898 (class 2606 OID 16571)
-- Name: users users_email_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_email_key UNIQUE (email);


--
-- TOC entry 4900 (class 2606 OID 16569)
-- Name: users users_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_pkey PRIMARY KEY (user_id);


--
-- TOC entry 4916 (class 1259 OID 16660)
-- Name: idx_applications_candidate; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_applications_candidate ON public.applications USING btree (candidate_id);


--
-- TOC entry 4917 (class 1259 OID 16659)
-- Name: idx_applications_job; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_applications_job ON public.applications USING btree (job_id);


--
-- TOC entry 4909 (class 1259 OID 16657)
-- Name: idx_jobs_location; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_jobs_location ON public.jobs USING btree (location);


--
-- TOC entry 4910 (class 1259 OID 16658)
-- Name: idx_jobs_recruiter; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_jobs_recruiter ON public.jobs USING btree (recruiter_id);


--
-- TOC entry 4911 (class 1259 OID 16656)
-- Name: idx_jobs_title; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_jobs_title ON public.jobs USING btree (job_title);


--
-- TOC entry 4896 (class 1259 OID 16655)
-- Name: idx_users_email; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_users_email ON public.users USING btree (email);


--
-- TOC entry 4923 (class 2606 OID 16650)
-- Name: applications fk_application_candidate; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.applications
    ADD CONSTRAINT fk_application_candidate FOREIGN KEY (candidate_id) REFERENCES public.users(user_id) ON DELETE CASCADE;


--
-- TOC entry 4924 (class 2606 OID 16645)
-- Name: applications fk_application_job; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.applications
    ADD CONSTRAINT fk_application_job FOREIGN KEY (job_id) REFERENCES public.jobs(job_id) ON DELETE CASCADE;


--
-- TOC entry 4922 (class 2606 OID 16626)
-- Name: jobs fk_job_recruiter; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.jobs
    ADD CONSTRAINT fk_job_recruiter FOREIGN KEY (recruiter_id) REFERENCES public.recruiters(recruiter_id) ON DELETE CASCADE;


--
-- TOC entry 4921 (class 2606 OID 16604)
-- Name: recruiters fk_recruiter_user; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.recruiters
    ADD CONSTRAINT fk_recruiter_user FOREIGN KEY (user_id) REFERENCES public.users(user_id) ON DELETE CASCADE;


--
-- TOC entry 4920 (class 2606 OID 16585)
-- Name: job_seeker_profiles fk_seeker_user; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.job_seeker_profiles
    ADD CONSTRAINT fk_seeker_user FOREIGN KEY (user_id) REFERENCES public.users(user_id) ON DELETE CASCADE;


-- Completed on 2026-12-03 08:59:02

--
-- PostgreSQL database dump complete
--

\unrestrict 283soPfwhrBeBobW8LshMRInHXF2xBDN5DTBcI50ANhwJVWnYAq7pEbTB73QyBo

