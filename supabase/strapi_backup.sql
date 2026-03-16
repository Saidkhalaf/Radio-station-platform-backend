--
-- PostgreSQL database dump
--

\restrict hLzJ9kkj3SRK2JquFmQbjKQYyde4do4rB5INSFE3e4pM1Qc1mkbtJ6x7ExwZ3y4

-- Dumped from database version 17.6
-- Dumped by pg_dump version 17.9 (Ubuntu 17.9-0ubuntu0.25.10.1)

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
-- Name: strapi; Type: SCHEMA; Schema: -; Owner: postgres
--

CREATE SCHEMA strapi;


ALTER SCHEMA strapi OWNER TO postgres;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: admin_permissions; Type: TABLE; Schema: strapi; Owner: strapi_user
--

CREATE TABLE strapi.admin_permissions (
    id integer NOT NULL,
    document_id character varying(255),
    action character varying(255),
    action_parameters jsonb,
    subject character varying(255),
    properties jsonb,
    conditions jsonb,
    created_at timestamp(6) without time zone,
    updated_at timestamp(6) without time zone,
    published_at timestamp(6) without time zone,
    created_by_id integer,
    updated_by_id integer,
    locale character varying(255)
);


ALTER TABLE strapi.admin_permissions OWNER TO strapi_user;

--
-- Name: admin_permissions_id_seq; Type: SEQUENCE; Schema: strapi; Owner: strapi_user
--

CREATE SEQUENCE strapi.admin_permissions_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE strapi.admin_permissions_id_seq OWNER TO strapi_user;

--
-- Name: admin_permissions_id_seq; Type: SEQUENCE OWNED BY; Schema: strapi; Owner: strapi_user
--

ALTER SEQUENCE strapi.admin_permissions_id_seq OWNED BY strapi.admin_permissions.id;


--
-- Name: admin_permissions_role_lnk; Type: TABLE; Schema: strapi; Owner: strapi_user
--

CREATE TABLE strapi.admin_permissions_role_lnk (
    id integer NOT NULL,
    permission_id integer,
    role_id integer,
    permission_ord double precision
);


ALTER TABLE strapi.admin_permissions_role_lnk OWNER TO strapi_user;

--
-- Name: admin_permissions_role_lnk_id_seq; Type: SEQUENCE; Schema: strapi; Owner: strapi_user
--

CREATE SEQUENCE strapi.admin_permissions_role_lnk_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE strapi.admin_permissions_role_lnk_id_seq OWNER TO strapi_user;

--
-- Name: admin_permissions_role_lnk_id_seq; Type: SEQUENCE OWNED BY; Schema: strapi; Owner: strapi_user
--

ALTER SEQUENCE strapi.admin_permissions_role_lnk_id_seq OWNED BY strapi.admin_permissions_role_lnk.id;


--
-- Name: admin_roles; Type: TABLE; Schema: strapi; Owner: strapi_user
--

CREATE TABLE strapi.admin_roles (
    id integer NOT NULL,
    document_id character varying(255),
    name character varying(255),
    code character varying(255),
    description character varying(255),
    created_at timestamp(6) without time zone,
    updated_at timestamp(6) without time zone,
    published_at timestamp(6) without time zone,
    created_by_id integer,
    updated_by_id integer,
    locale character varying(255)
);


ALTER TABLE strapi.admin_roles OWNER TO strapi_user;

--
-- Name: admin_roles_id_seq; Type: SEQUENCE; Schema: strapi; Owner: strapi_user
--

CREATE SEQUENCE strapi.admin_roles_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE strapi.admin_roles_id_seq OWNER TO strapi_user;

--
-- Name: admin_roles_id_seq; Type: SEQUENCE OWNED BY; Schema: strapi; Owner: strapi_user
--

ALTER SEQUENCE strapi.admin_roles_id_seq OWNED BY strapi.admin_roles.id;


--
-- Name: admin_users; Type: TABLE; Schema: strapi; Owner: strapi_user
--

CREATE TABLE strapi.admin_users (
    id integer NOT NULL,
    document_id character varying(255),
    firstname character varying(255),
    lastname character varying(255),
    username character varying(255),
    email character varying(255),
    password character varying(255),
    reset_password_token character varying(255),
    registration_token character varying(255),
    is_active boolean,
    blocked boolean,
    prefered_language character varying(255),
    created_at timestamp(6) without time zone,
    updated_at timestamp(6) without time zone,
    published_at timestamp(6) without time zone,
    created_by_id integer,
    updated_by_id integer,
    locale character varying(255)
);


ALTER TABLE strapi.admin_users OWNER TO strapi_user;

--
-- Name: admin_users_id_seq; Type: SEQUENCE; Schema: strapi; Owner: strapi_user
--

CREATE SEQUENCE strapi.admin_users_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE strapi.admin_users_id_seq OWNER TO strapi_user;

--
-- Name: admin_users_id_seq; Type: SEQUENCE OWNED BY; Schema: strapi; Owner: strapi_user
--

ALTER SEQUENCE strapi.admin_users_id_seq OWNED BY strapi.admin_users.id;


--
-- Name: admin_users_roles_lnk; Type: TABLE; Schema: strapi; Owner: strapi_user
--

CREATE TABLE strapi.admin_users_roles_lnk (
    id integer NOT NULL,
    user_id integer,
    role_id integer,
    role_ord double precision,
    user_ord double precision
);


ALTER TABLE strapi.admin_users_roles_lnk OWNER TO strapi_user;

--
-- Name: admin_users_roles_lnk_id_seq; Type: SEQUENCE; Schema: strapi; Owner: strapi_user
--

CREATE SEQUENCE strapi.admin_users_roles_lnk_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE strapi.admin_users_roles_lnk_id_seq OWNER TO strapi_user;

--
-- Name: admin_users_roles_lnk_id_seq; Type: SEQUENCE OWNED BY; Schema: strapi; Owner: strapi_user
--

ALTER SEQUENCE strapi.admin_users_roles_lnk_id_seq OWNED BY strapi.admin_users_roles_lnk.id;


--
-- Name: donations; Type: TABLE; Schema: strapi; Owner: strapi_user
--

CREATE TABLE strapi.donations (
    id integer NOT NULL,
    document_id character varying(255),
    amount numeric(10,2),
    processed_at timestamp(6) without time zone,
    donor_email character varying(255),
    donor_name character varying(255),
    stripe_payment_intent_id character varying(255),
    created_at timestamp(6) without time zone,
    updated_at timestamp(6) without time zone,
    published_at timestamp(6) without time zone,
    created_by_id integer,
    updated_by_id integer,
    locale character varying(255)
);


ALTER TABLE strapi.donations OWNER TO strapi_user;

--
-- Name: donations_id_seq; Type: SEQUENCE; Schema: strapi; Owner: strapi_user
--

CREATE SEQUENCE strapi.donations_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE strapi.donations_id_seq OWNER TO strapi_user;

--
-- Name: donations_id_seq; Type: SEQUENCE OWNED BY; Schema: strapi; Owner: strapi_user
--

ALTER SEQUENCE strapi.donations_id_seq OWNED BY strapi.donations.id;


--
-- Name: donations_user_id_lnk; Type: TABLE; Schema: strapi; Owner: strapi_user
--

CREATE TABLE strapi.donations_user_id_lnk (
    id integer NOT NULL,
    donation_id integer,
    user_id integer
);


ALTER TABLE strapi.donations_user_id_lnk OWNER TO strapi_user;

--
-- Name: donations_user_id_lnk_id_seq; Type: SEQUENCE; Schema: strapi; Owner: strapi_user
--

CREATE SEQUENCE strapi.donations_user_id_lnk_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE strapi.donations_user_id_lnk_id_seq OWNER TO strapi_user;

--
-- Name: donations_user_id_lnk_id_seq; Type: SEQUENCE OWNED BY; Schema: strapi; Owner: strapi_user
--

ALTER SEQUENCE strapi.donations_user_id_lnk_id_seq OWNED BY strapi.donations_user_id_lnk.id;


--
-- Name: episodes; Type: TABLE; Schema: strapi; Owner: strapi_user
--

CREATE TABLE strapi.episodes (
    id integer NOT NULL,
    document_id character varying(255),
    title character varying(255),
    created_at timestamp(6) without time zone,
    updated_at timestamp(6) without time zone,
    published_at timestamp(6) without time zone,
    created_by_id integer,
    updated_by_id integer,
    locale character varying(255),
    description text,
    start_time timestamp(6) without time zone,
    end_time timestamp(6) without time zone
);


ALTER TABLE strapi.episodes OWNER TO strapi_user;

--
-- Name: episodes_id_seq; Type: SEQUENCE; Schema: strapi; Owner: strapi_user
--

CREATE SEQUENCE strapi.episodes_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE strapi.episodes_id_seq OWNER TO strapi_user;

--
-- Name: episodes_id_seq; Type: SEQUENCE OWNED BY; Schema: strapi; Owner: strapi_user
--

ALTER SEQUENCE strapi.episodes_id_seq OWNED BY strapi.episodes.id;


--
-- Name: episodes_show_id_lnk; Type: TABLE; Schema: strapi; Owner: strapi_user
--

CREATE TABLE strapi.episodes_show_id_lnk (
    id integer NOT NULL,
    episode_id integer,
    show_id integer,
    episode_ord double precision
);


ALTER TABLE strapi.episodes_show_id_lnk OWNER TO strapi_user;

--
-- Name: episodes_show_id_lnk_id_seq; Type: SEQUENCE; Schema: strapi; Owner: strapi_user
--

CREATE SEQUENCE strapi.episodes_show_id_lnk_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE strapi.episodes_show_id_lnk_id_seq OWNER TO strapi_user;

--
-- Name: episodes_show_id_lnk_id_seq; Type: SEQUENCE OWNED BY; Schema: strapi; Owner: strapi_user
--

ALTER SEQUENCE strapi.episodes_show_id_lnk_id_seq OWNED BY strapi.episodes_show_id_lnk.id;


--
-- Name: files; Type: TABLE; Schema: strapi; Owner: strapi_user
--

CREATE TABLE strapi.files (
    id integer NOT NULL,
    document_id character varying(255),
    name character varying(255),
    alternative_text text,
    caption text,
    focal_point jsonb,
    width integer,
    height integer,
    formats jsonb,
    hash character varying(255),
    ext character varying(255),
    mime character varying(255),
    size numeric(10,2),
    url text,
    preview_url text,
    provider character varying(255),
    provider_metadata jsonb,
    folder_path character varying(255),
    created_at timestamp(6) without time zone,
    updated_at timestamp(6) without time zone,
    published_at timestamp(6) without time zone,
    created_by_id integer,
    updated_by_id integer,
    locale character varying(255)
);


ALTER TABLE strapi.files OWNER TO strapi_user;

--
-- Name: files_folder_lnk; Type: TABLE; Schema: strapi; Owner: strapi_user
--

CREATE TABLE strapi.files_folder_lnk (
    id integer NOT NULL,
    file_id integer,
    folder_id integer,
    file_ord double precision
);


ALTER TABLE strapi.files_folder_lnk OWNER TO strapi_user;

--
-- Name: files_folder_lnk_id_seq; Type: SEQUENCE; Schema: strapi; Owner: strapi_user
--

CREATE SEQUENCE strapi.files_folder_lnk_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE strapi.files_folder_lnk_id_seq OWNER TO strapi_user;

--
-- Name: files_folder_lnk_id_seq; Type: SEQUENCE OWNED BY; Schema: strapi; Owner: strapi_user
--

ALTER SEQUENCE strapi.files_folder_lnk_id_seq OWNED BY strapi.files_folder_lnk.id;


--
-- Name: files_id_seq; Type: SEQUENCE; Schema: strapi; Owner: strapi_user
--

CREATE SEQUENCE strapi.files_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE strapi.files_id_seq OWNER TO strapi_user;

--
-- Name: files_id_seq; Type: SEQUENCE OWNED BY; Schema: strapi; Owner: strapi_user
--

ALTER SEQUENCE strapi.files_id_seq OWNED BY strapi.files.id;


--
-- Name: files_related_mph; Type: TABLE; Schema: strapi; Owner: strapi_user
--

CREATE TABLE strapi.files_related_mph (
    id integer NOT NULL,
    file_id integer,
    related_id integer,
    related_type character varying(255),
    field character varying(255),
    "order" double precision
);


ALTER TABLE strapi.files_related_mph OWNER TO strapi_user;

--
-- Name: files_related_mph_id_seq; Type: SEQUENCE; Schema: strapi; Owner: strapi_user
--

CREATE SEQUENCE strapi.files_related_mph_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE strapi.files_related_mph_id_seq OWNER TO strapi_user;

--
-- Name: files_related_mph_id_seq; Type: SEQUENCE OWNED BY; Schema: strapi; Owner: strapi_user
--

ALTER SEQUENCE strapi.files_related_mph_id_seq OWNED BY strapi.files_related_mph.id;


--
-- Name: i18n_locale; Type: TABLE; Schema: strapi; Owner: strapi_user
--

CREATE TABLE strapi.i18n_locale (
    id integer NOT NULL,
    document_id character varying(255),
    name character varying(255),
    code character varying(255),
    created_at timestamp(6) without time zone,
    updated_at timestamp(6) without time zone,
    published_at timestamp(6) without time zone,
    created_by_id integer,
    updated_by_id integer,
    locale character varying(255)
);


ALTER TABLE strapi.i18n_locale OWNER TO strapi_user;

--
-- Name: i18n_locale_id_seq; Type: SEQUENCE; Schema: strapi; Owner: strapi_user
--

CREATE SEQUENCE strapi.i18n_locale_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE strapi.i18n_locale_id_seq OWNER TO strapi_user;

--
-- Name: i18n_locale_id_seq; Type: SEQUENCE OWNED BY; Schema: strapi; Owner: strapi_user
--

ALTER SEQUENCE strapi.i18n_locale_id_seq OWNED BY strapi.i18n_locale.id;


--
-- Name: media_links; Type: TABLE; Schema: strapi; Owner: strapi_user
--

CREATE TABLE strapi.media_links (
    id integer NOT NULL,
    document_id character varying(255),
    type character varying(255),
    url jsonb,
    title character varying(255),
    created_at timestamp(6) without time zone,
    updated_at timestamp(6) without time zone,
    published_at timestamp(6) without time zone,
    created_by_id integer,
    updated_by_id integer,
    locale character varying(255)
);


ALTER TABLE strapi.media_links OWNER TO strapi_user;

--
-- Name: media_links_episode_lnk; Type: TABLE; Schema: strapi; Owner: strapi_user
--

CREATE TABLE strapi.media_links_episode_lnk (
    id integer NOT NULL,
    media_link_id integer,
    episode_id integer,
    media_link_ord double precision
);


ALTER TABLE strapi.media_links_episode_lnk OWNER TO strapi_user;

--
-- Name: media_links_episode_lnk_id_seq; Type: SEQUENCE; Schema: strapi; Owner: strapi_user
--

CREATE SEQUENCE strapi.media_links_episode_lnk_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE strapi.media_links_episode_lnk_id_seq OWNER TO strapi_user;

--
-- Name: media_links_episode_lnk_id_seq; Type: SEQUENCE OWNED BY; Schema: strapi; Owner: strapi_user
--

ALTER SEQUENCE strapi.media_links_episode_lnk_id_seq OWNED BY strapi.media_links_episode_lnk.id;


--
-- Name: media_links_id_seq; Type: SEQUENCE; Schema: strapi; Owner: strapi_user
--

CREATE SEQUENCE strapi.media_links_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE strapi.media_links_id_seq OWNER TO strapi_user;

--
-- Name: media_links_id_seq; Type: SEQUENCE OWNED BY; Schema: strapi; Owner: strapi_user
--

ALTER SEQUENCE strapi.media_links_id_seq OWNED BY strapi.media_links.id;


--
-- Name: shows; Type: TABLE; Schema: strapi; Owner: strapi_user
--

CREATE TABLE strapi.shows (
    id integer NOT NULL,
    document_id character varying(255),
    title character varying(255),
    start date,
    ends date,
    created_at timestamp(6) without time zone,
    updated_at timestamp(6) without time zone,
    published_at timestamp(6) without time zone,
    created_by_id integer,
    updated_by_id integer,
    locale character varying(255),
    description text,
    artists character varying(255)
);


ALTER TABLE strapi.shows OWNER TO strapi_user;

--
-- Name: shows_id_seq; Type: SEQUENCE; Schema: strapi; Owner: strapi_user
--

CREATE SEQUENCE strapi.shows_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE strapi.shows_id_seq OWNER TO strapi_user;

--
-- Name: shows_id_seq; Type: SEQUENCE OWNED BY; Schema: strapi; Owner: strapi_user
--

ALTER SEQUENCE strapi.shows_id_seq OWNED BY strapi.shows.id;


--
-- Name: shows_tags_lnk; Type: TABLE; Schema: strapi; Owner: strapi_user
--

CREATE TABLE strapi.shows_tags_lnk (
    id integer NOT NULL,
    show_id integer,
    tag_id integer,
    tag_ord double precision
);


ALTER TABLE strapi.shows_tags_lnk OWNER TO strapi_user;

--
-- Name: shows_tags_lnk_id_seq; Type: SEQUENCE; Schema: strapi; Owner: strapi_user
--

CREATE SEQUENCE strapi.shows_tags_lnk_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE strapi.shows_tags_lnk_id_seq OWNER TO strapi_user;

--
-- Name: shows_tags_lnk_id_seq; Type: SEQUENCE OWNED BY; Schema: strapi; Owner: strapi_user
--

ALTER SEQUENCE strapi.shows_tags_lnk_id_seq OWNED BY strapi.shows_tags_lnk.id;


--
-- Name: strapi_ai_localization_jobs; Type: TABLE; Schema: strapi; Owner: strapi_user
--

CREATE TABLE strapi.strapi_ai_localization_jobs (
    id integer NOT NULL,
    content_type character varying(255) NOT NULL,
    related_document_id character varying(255) NOT NULL,
    source_locale character varying(255) NOT NULL,
    target_locales jsonb NOT NULL,
    status character varying(255) NOT NULL,
    created_at timestamp(6) without time zone,
    updated_at timestamp(6) without time zone
);


ALTER TABLE strapi.strapi_ai_localization_jobs OWNER TO strapi_user;

--
-- Name: strapi_ai_localization_jobs_id_seq; Type: SEQUENCE; Schema: strapi; Owner: strapi_user
--

CREATE SEQUENCE strapi.strapi_ai_localization_jobs_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE strapi.strapi_ai_localization_jobs_id_seq OWNER TO strapi_user;

--
-- Name: strapi_ai_localization_jobs_id_seq; Type: SEQUENCE OWNED BY; Schema: strapi; Owner: strapi_user
--

ALTER SEQUENCE strapi.strapi_ai_localization_jobs_id_seq OWNED BY strapi.strapi_ai_localization_jobs.id;


--
-- Name: strapi_ai_metadata_jobs; Type: TABLE; Schema: strapi; Owner: strapi_user
--

CREATE TABLE strapi.strapi_ai_metadata_jobs (
    id integer NOT NULL,
    status character varying(255) NOT NULL,
    created_at timestamp(6) without time zone,
    completed_at timestamp(6) without time zone
);


ALTER TABLE strapi.strapi_ai_metadata_jobs OWNER TO strapi_user;

--
-- Name: strapi_ai_metadata_jobs_id_seq; Type: SEQUENCE; Schema: strapi; Owner: strapi_user
--

CREATE SEQUENCE strapi.strapi_ai_metadata_jobs_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE strapi.strapi_ai_metadata_jobs_id_seq OWNER TO strapi_user;

--
-- Name: strapi_ai_metadata_jobs_id_seq; Type: SEQUENCE OWNED BY; Schema: strapi; Owner: strapi_user
--

ALTER SEQUENCE strapi.strapi_ai_metadata_jobs_id_seq OWNED BY strapi.strapi_ai_metadata_jobs.id;


--
-- Name: strapi_api_token_permissions; Type: TABLE; Schema: strapi; Owner: strapi_user
--

CREATE TABLE strapi.strapi_api_token_permissions (
    id integer NOT NULL,
    document_id character varying(255),
    action character varying(255),
    created_at timestamp(6) without time zone,
    updated_at timestamp(6) without time zone,
    published_at timestamp(6) without time zone,
    created_by_id integer,
    updated_by_id integer,
    locale character varying(255)
);


ALTER TABLE strapi.strapi_api_token_permissions OWNER TO strapi_user;

--
-- Name: strapi_api_token_permissions_id_seq; Type: SEQUENCE; Schema: strapi; Owner: strapi_user
--

CREATE SEQUENCE strapi.strapi_api_token_permissions_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE strapi.strapi_api_token_permissions_id_seq OWNER TO strapi_user;

--
-- Name: strapi_api_token_permissions_id_seq; Type: SEQUENCE OWNED BY; Schema: strapi; Owner: strapi_user
--

ALTER SEQUENCE strapi.strapi_api_token_permissions_id_seq OWNED BY strapi.strapi_api_token_permissions.id;


--
-- Name: strapi_api_token_permissions_token_lnk; Type: TABLE; Schema: strapi; Owner: strapi_user
--

CREATE TABLE strapi.strapi_api_token_permissions_token_lnk (
    id integer NOT NULL,
    api_token_permission_id integer,
    api_token_id integer,
    api_token_permission_ord double precision
);


ALTER TABLE strapi.strapi_api_token_permissions_token_lnk OWNER TO strapi_user;

--
-- Name: strapi_api_token_permissions_token_lnk_id_seq; Type: SEQUENCE; Schema: strapi; Owner: strapi_user
--

CREATE SEQUENCE strapi.strapi_api_token_permissions_token_lnk_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE strapi.strapi_api_token_permissions_token_lnk_id_seq OWNER TO strapi_user;

--
-- Name: strapi_api_token_permissions_token_lnk_id_seq; Type: SEQUENCE OWNED BY; Schema: strapi; Owner: strapi_user
--

ALTER SEQUENCE strapi.strapi_api_token_permissions_token_lnk_id_seq OWNED BY strapi.strapi_api_token_permissions_token_lnk.id;


--
-- Name: strapi_api_tokens; Type: TABLE; Schema: strapi; Owner: strapi_user
--

CREATE TABLE strapi.strapi_api_tokens (
    id integer NOT NULL,
    document_id character varying(255),
    name character varying(255),
    description character varying(255),
    type character varying(255),
    access_key character varying(255),
    encrypted_key text,
    last_used_at timestamp(6) without time zone,
    expires_at timestamp(6) without time zone,
    lifespan bigint,
    created_at timestamp(6) without time zone,
    updated_at timestamp(6) without time zone,
    published_at timestamp(6) without time zone,
    created_by_id integer,
    updated_by_id integer,
    locale character varying(255)
);


ALTER TABLE strapi.strapi_api_tokens OWNER TO strapi_user;

--
-- Name: strapi_api_tokens_id_seq; Type: SEQUENCE; Schema: strapi; Owner: strapi_user
--

CREATE SEQUENCE strapi.strapi_api_tokens_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE strapi.strapi_api_tokens_id_seq OWNER TO strapi_user;

--
-- Name: strapi_api_tokens_id_seq; Type: SEQUENCE OWNED BY; Schema: strapi; Owner: strapi_user
--

ALTER SEQUENCE strapi.strapi_api_tokens_id_seq OWNED BY strapi.strapi_api_tokens.id;


--
-- Name: strapi_audit_logs; Type: TABLE; Schema: strapi; Owner: strapi_user
--

CREATE TABLE strapi.strapi_audit_logs (
    id integer NOT NULL,
    document_id character varying(255),
    action character varying(255),
    date timestamp(6) without time zone,
    payload jsonb,
    created_at timestamp(6) without time zone,
    updated_at timestamp(6) without time zone,
    published_at timestamp(6) without time zone,
    created_by_id integer,
    updated_by_id integer,
    locale character varying(255)
);


ALTER TABLE strapi.strapi_audit_logs OWNER TO strapi_user;

--
-- Name: strapi_audit_logs_id_seq; Type: SEQUENCE; Schema: strapi; Owner: strapi_user
--

CREATE SEQUENCE strapi.strapi_audit_logs_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE strapi.strapi_audit_logs_id_seq OWNER TO strapi_user;

--
-- Name: strapi_audit_logs_id_seq; Type: SEQUENCE OWNED BY; Schema: strapi; Owner: strapi_user
--

ALTER SEQUENCE strapi.strapi_audit_logs_id_seq OWNED BY strapi.strapi_audit_logs.id;


--
-- Name: strapi_audit_logs_user_lnk; Type: TABLE; Schema: strapi; Owner: strapi_user
--

CREATE TABLE strapi.strapi_audit_logs_user_lnk (
    id integer NOT NULL,
    audit_log_id integer,
    user_id integer
);


ALTER TABLE strapi.strapi_audit_logs_user_lnk OWNER TO strapi_user;

--
-- Name: strapi_audit_logs_user_lnk_id_seq; Type: SEQUENCE; Schema: strapi; Owner: strapi_user
--

CREATE SEQUENCE strapi.strapi_audit_logs_user_lnk_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE strapi.strapi_audit_logs_user_lnk_id_seq OWNER TO strapi_user;

--
-- Name: strapi_audit_logs_user_lnk_id_seq; Type: SEQUENCE OWNED BY; Schema: strapi; Owner: strapi_user
--

ALTER SEQUENCE strapi.strapi_audit_logs_user_lnk_id_seq OWNED BY strapi.strapi_audit_logs_user_lnk.id;


--
-- Name: strapi_core_store_settings; Type: TABLE; Schema: strapi; Owner: strapi_user
--

CREATE TABLE strapi.strapi_core_store_settings (
    id integer NOT NULL,
    key character varying(255),
    value text,
    type character varying(255),
    environment character varying(255),
    tag character varying(255)
);


ALTER TABLE strapi.strapi_core_store_settings OWNER TO strapi_user;

--
-- Name: strapi_core_store_settings_id_seq; Type: SEQUENCE; Schema: strapi; Owner: strapi_user
--

CREATE SEQUENCE strapi.strapi_core_store_settings_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE strapi.strapi_core_store_settings_id_seq OWNER TO strapi_user;

--
-- Name: strapi_core_store_settings_id_seq; Type: SEQUENCE OWNED BY; Schema: strapi; Owner: strapi_user
--

ALTER SEQUENCE strapi.strapi_core_store_settings_id_seq OWNED BY strapi.strapi_core_store_settings.id;


--
-- Name: strapi_database_schema; Type: TABLE; Schema: strapi; Owner: strapi_user
--

CREATE TABLE strapi.strapi_database_schema (
    id integer NOT NULL,
    schema json,
    "time" timestamp without time zone,
    hash character varying(255)
);


ALTER TABLE strapi.strapi_database_schema OWNER TO strapi_user;

--
-- Name: strapi_database_schema_id_seq; Type: SEQUENCE; Schema: strapi; Owner: strapi_user
--

CREATE SEQUENCE strapi.strapi_database_schema_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE strapi.strapi_database_schema_id_seq OWNER TO strapi_user;

--
-- Name: strapi_database_schema_id_seq; Type: SEQUENCE OWNED BY; Schema: strapi; Owner: strapi_user
--

ALTER SEQUENCE strapi.strapi_database_schema_id_seq OWNED BY strapi.strapi_database_schema.id;


--
-- Name: strapi_history_versions; Type: TABLE; Schema: strapi; Owner: strapi_user
--

CREATE TABLE strapi.strapi_history_versions (
    id integer NOT NULL,
    content_type character varying(255) NOT NULL,
    related_document_id character varying(255),
    locale character varying(255),
    status character varying(255),
    data jsonb,
    schema jsonb,
    created_at timestamp(6) without time zone,
    created_by_id integer
);


ALTER TABLE strapi.strapi_history_versions OWNER TO strapi_user;

--
-- Name: strapi_history_versions_id_seq; Type: SEQUENCE; Schema: strapi; Owner: strapi_user
--

CREATE SEQUENCE strapi.strapi_history_versions_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE strapi.strapi_history_versions_id_seq OWNER TO strapi_user;

--
-- Name: strapi_history_versions_id_seq; Type: SEQUENCE OWNED BY; Schema: strapi; Owner: strapi_user
--

ALTER SEQUENCE strapi.strapi_history_versions_id_seq OWNED BY strapi.strapi_history_versions.id;


--
-- Name: strapi_migrations; Type: TABLE; Schema: strapi; Owner: strapi_user
--

CREATE TABLE strapi.strapi_migrations (
    id integer NOT NULL,
    name character varying(255),
    "time" timestamp without time zone
);


ALTER TABLE strapi.strapi_migrations OWNER TO strapi_user;

--
-- Name: strapi_migrations_id_seq; Type: SEQUENCE; Schema: strapi; Owner: strapi_user
--

CREATE SEQUENCE strapi.strapi_migrations_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE strapi.strapi_migrations_id_seq OWNER TO strapi_user;

--
-- Name: strapi_migrations_id_seq; Type: SEQUENCE OWNED BY; Schema: strapi; Owner: strapi_user
--

ALTER SEQUENCE strapi.strapi_migrations_id_seq OWNED BY strapi.strapi_migrations.id;


--
-- Name: strapi_migrations_internal; Type: TABLE; Schema: strapi; Owner: strapi_user
--

CREATE TABLE strapi.strapi_migrations_internal (
    id integer NOT NULL,
    name character varying(255),
    "time" timestamp without time zone
);


ALTER TABLE strapi.strapi_migrations_internal OWNER TO strapi_user;

--
-- Name: strapi_migrations_internal_id_seq; Type: SEQUENCE; Schema: strapi; Owner: strapi_user
--

CREATE SEQUENCE strapi.strapi_migrations_internal_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE strapi.strapi_migrations_internal_id_seq OWNER TO strapi_user;

--
-- Name: strapi_migrations_internal_id_seq; Type: SEQUENCE OWNED BY; Schema: strapi; Owner: strapi_user
--

ALTER SEQUENCE strapi.strapi_migrations_internal_id_seq OWNED BY strapi.strapi_migrations_internal.id;


--
-- Name: strapi_release_actions; Type: TABLE; Schema: strapi; Owner: strapi_user
--

CREATE TABLE strapi.strapi_release_actions (
    id integer NOT NULL,
    document_id character varying(255),
    type character varying(255),
    content_type character varying(255),
    entry_document_id character varying(255),
    locale character varying(255),
    is_entry_valid boolean,
    created_at timestamp(6) without time zone,
    updated_at timestamp(6) without time zone,
    published_at timestamp(6) without time zone,
    created_by_id integer,
    updated_by_id integer
);


ALTER TABLE strapi.strapi_release_actions OWNER TO strapi_user;

--
-- Name: strapi_release_actions_id_seq; Type: SEQUENCE; Schema: strapi; Owner: strapi_user
--

CREATE SEQUENCE strapi.strapi_release_actions_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE strapi.strapi_release_actions_id_seq OWNER TO strapi_user;

--
-- Name: strapi_release_actions_id_seq; Type: SEQUENCE OWNED BY; Schema: strapi; Owner: strapi_user
--

ALTER SEQUENCE strapi.strapi_release_actions_id_seq OWNED BY strapi.strapi_release_actions.id;


--
-- Name: strapi_release_actions_release_lnk; Type: TABLE; Schema: strapi; Owner: strapi_user
--

CREATE TABLE strapi.strapi_release_actions_release_lnk (
    id integer NOT NULL,
    release_action_id integer,
    release_id integer,
    release_action_ord double precision
);


ALTER TABLE strapi.strapi_release_actions_release_lnk OWNER TO strapi_user;

--
-- Name: strapi_release_actions_release_lnk_id_seq; Type: SEQUENCE; Schema: strapi; Owner: strapi_user
--

CREATE SEQUENCE strapi.strapi_release_actions_release_lnk_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE strapi.strapi_release_actions_release_lnk_id_seq OWNER TO strapi_user;

--
-- Name: strapi_release_actions_release_lnk_id_seq; Type: SEQUENCE OWNED BY; Schema: strapi; Owner: strapi_user
--

ALTER SEQUENCE strapi.strapi_release_actions_release_lnk_id_seq OWNED BY strapi.strapi_release_actions_release_lnk.id;


--
-- Name: strapi_releases; Type: TABLE; Schema: strapi; Owner: strapi_user
--

CREATE TABLE strapi.strapi_releases (
    id integer NOT NULL,
    document_id character varying(255),
    name character varying(255),
    released_at timestamp(6) without time zone,
    scheduled_at timestamp(6) without time zone,
    timezone character varying(255),
    status character varying(255),
    created_at timestamp(6) without time zone,
    updated_at timestamp(6) without time zone,
    published_at timestamp(6) without time zone,
    created_by_id integer,
    updated_by_id integer,
    locale character varying(255)
);


ALTER TABLE strapi.strapi_releases OWNER TO strapi_user;

--
-- Name: strapi_releases_id_seq; Type: SEQUENCE; Schema: strapi; Owner: strapi_user
--

CREATE SEQUENCE strapi.strapi_releases_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE strapi.strapi_releases_id_seq OWNER TO strapi_user;

--
-- Name: strapi_releases_id_seq; Type: SEQUENCE OWNED BY; Schema: strapi; Owner: strapi_user
--

ALTER SEQUENCE strapi.strapi_releases_id_seq OWNED BY strapi.strapi_releases.id;


--
-- Name: strapi_sessions; Type: TABLE; Schema: strapi; Owner: strapi_user
--

CREATE TABLE strapi.strapi_sessions (
    id integer NOT NULL,
    document_id character varying(255),
    user_id character varying(255),
    session_id character varying(255),
    child_id character varying(255),
    device_id character varying(255),
    origin character varying(255),
    expires_at timestamp(6) without time zone,
    absolute_expires_at timestamp(6) without time zone,
    status character varying(255),
    type character varying(255),
    created_at timestamp(6) without time zone,
    updated_at timestamp(6) without time zone,
    published_at timestamp(6) without time zone,
    created_by_id integer,
    updated_by_id integer,
    locale character varying(255)
);


ALTER TABLE strapi.strapi_sessions OWNER TO strapi_user;

--
-- Name: strapi_sessions_id_seq; Type: SEQUENCE; Schema: strapi; Owner: strapi_user
--

CREATE SEQUENCE strapi.strapi_sessions_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE strapi.strapi_sessions_id_seq OWNER TO strapi_user;

--
-- Name: strapi_sessions_id_seq; Type: SEQUENCE OWNED BY; Schema: strapi; Owner: strapi_user
--

ALTER SEQUENCE strapi.strapi_sessions_id_seq OWNED BY strapi.strapi_sessions.id;


--
-- Name: strapi_transfer_token_permissions; Type: TABLE; Schema: strapi; Owner: strapi_user
--

CREATE TABLE strapi.strapi_transfer_token_permissions (
    id integer NOT NULL,
    document_id character varying(255),
    action character varying(255),
    created_at timestamp(6) without time zone,
    updated_at timestamp(6) without time zone,
    published_at timestamp(6) without time zone,
    created_by_id integer,
    updated_by_id integer,
    locale character varying(255)
);


ALTER TABLE strapi.strapi_transfer_token_permissions OWNER TO strapi_user;

--
-- Name: strapi_transfer_token_permissions_id_seq; Type: SEQUENCE; Schema: strapi; Owner: strapi_user
--

CREATE SEQUENCE strapi.strapi_transfer_token_permissions_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE strapi.strapi_transfer_token_permissions_id_seq OWNER TO strapi_user;

--
-- Name: strapi_transfer_token_permissions_id_seq; Type: SEQUENCE OWNED BY; Schema: strapi; Owner: strapi_user
--

ALTER SEQUENCE strapi.strapi_transfer_token_permissions_id_seq OWNED BY strapi.strapi_transfer_token_permissions.id;


--
-- Name: strapi_transfer_token_permissions_token_lnk; Type: TABLE; Schema: strapi; Owner: strapi_user
--

CREATE TABLE strapi.strapi_transfer_token_permissions_token_lnk (
    id integer NOT NULL,
    transfer_token_permission_id integer,
    transfer_token_id integer,
    transfer_token_permission_ord double precision
);


ALTER TABLE strapi.strapi_transfer_token_permissions_token_lnk OWNER TO strapi_user;

--
-- Name: strapi_transfer_token_permissions_token_lnk_id_seq; Type: SEQUENCE; Schema: strapi; Owner: strapi_user
--

CREATE SEQUENCE strapi.strapi_transfer_token_permissions_token_lnk_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE strapi.strapi_transfer_token_permissions_token_lnk_id_seq OWNER TO strapi_user;

--
-- Name: strapi_transfer_token_permissions_token_lnk_id_seq; Type: SEQUENCE OWNED BY; Schema: strapi; Owner: strapi_user
--

ALTER SEQUENCE strapi.strapi_transfer_token_permissions_token_lnk_id_seq OWNED BY strapi.strapi_transfer_token_permissions_token_lnk.id;


--
-- Name: strapi_transfer_tokens; Type: TABLE; Schema: strapi; Owner: strapi_user
--

CREATE TABLE strapi.strapi_transfer_tokens (
    id integer NOT NULL,
    document_id character varying(255),
    name character varying(255),
    description character varying(255),
    access_key character varying(255),
    last_used_at timestamp(6) without time zone,
    expires_at timestamp(6) without time zone,
    lifespan bigint,
    created_at timestamp(6) without time zone,
    updated_at timestamp(6) without time zone,
    published_at timestamp(6) without time zone,
    created_by_id integer,
    updated_by_id integer,
    locale character varying(255)
);


ALTER TABLE strapi.strapi_transfer_tokens OWNER TO strapi_user;

--
-- Name: strapi_transfer_tokens_id_seq; Type: SEQUENCE; Schema: strapi; Owner: strapi_user
--

CREATE SEQUENCE strapi.strapi_transfer_tokens_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE strapi.strapi_transfer_tokens_id_seq OWNER TO strapi_user;

--
-- Name: strapi_transfer_tokens_id_seq; Type: SEQUENCE OWNED BY; Schema: strapi; Owner: strapi_user
--

ALTER SEQUENCE strapi.strapi_transfer_tokens_id_seq OWNED BY strapi.strapi_transfer_tokens.id;


--
-- Name: strapi_webhooks; Type: TABLE; Schema: strapi; Owner: strapi_user
--

CREATE TABLE strapi.strapi_webhooks (
    id integer NOT NULL,
    name character varying(255),
    url text,
    headers jsonb,
    events jsonb,
    enabled boolean
);


ALTER TABLE strapi.strapi_webhooks OWNER TO strapi_user;

--
-- Name: strapi_webhooks_id_seq; Type: SEQUENCE; Schema: strapi; Owner: strapi_user
--

CREATE SEQUENCE strapi.strapi_webhooks_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE strapi.strapi_webhooks_id_seq OWNER TO strapi_user;

--
-- Name: strapi_webhooks_id_seq; Type: SEQUENCE OWNED BY; Schema: strapi; Owner: strapi_user
--

ALTER SEQUENCE strapi.strapi_webhooks_id_seq OWNED BY strapi.strapi_webhooks.id;


--
-- Name: strapi_workflows; Type: TABLE; Schema: strapi; Owner: strapi_user
--

CREATE TABLE strapi.strapi_workflows (
    id integer NOT NULL,
    document_id character varying(255),
    name character varying(255),
    content_types jsonb,
    created_at timestamp(6) without time zone,
    updated_at timestamp(6) without time zone,
    published_at timestamp(6) without time zone,
    created_by_id integer,
    updated_by_id integer,
    locale character varying(255)
);


ALTER TABLE strapi.strapi_workflows OWNER TO strapi_user;

--
-- Name: strapi_workflows_id_seq; Type: SEQUENCE; Schema: strapi; Owner: strapi_user
--

CREATE SEQUENCE strapi.strapi_workflows_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE strapi.strapi_workflows_id_seq OWNER TO strapi_user;

--
-- Name: strapi_workflows_id_seq; Type: SEQUENCE OWNED BY; Schema: strapi; Owner: strapi_user
--

ALTER SEQUENCE strapi.strapi_workflows_id_seq OWNED BY strapi.strapi_workflows.id;


--
-- Name: strapi_workflows_stage_required_to_publish_lnk; Type: TABLE; Schema: strapi; Owner: strapi_user
--

CREATE TABLE strapi.strapi_workflows_stage_required_to_publish_lnk (
    id integer NOT NULL,
    workflow_id integer,
    workflow_stage_id integer
);


ALTER TABLE strapi.strapi_workflows_stage_required_to_publish_lnk OWNER TO strapi_user;

--
-- Name: strapi_workflows_stage_required_to_publish_lnk_id_seq; Type: SEQUENCE; Schema: strapi; Owner: strapi_user
--

CREATE SEQUENCE strapi.strapi_workflows_stage_required_to_publish_lnk_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE strapi.strapi_workflows_stage_required_to_publish_lnk_id_seq OWNER TO strapi_user;

--
-- Name: strapi_workflows_stage_required_to_publish_lnk_id_seq; Type: SEQUENCE OWNED BY; Schema: strapi; Owner: strapi_user
--

ALTER SEQUENCE strapi.strapi_workflows_stage_required_to_publish_lnk_id_seq OWNED BY strapi.strapi_workflows_stage_required_to_publish_lnk.id;


--
-- Name: strapi_workflows_stages; Type: TABLE; Schema: strapi; Owner: strapi_user
--

CREATE TABLE strapi.strapi_workflows_stages (
    id integer NOT NULL,
    document_id character varying(255),
    name character varying(255),
    color character varying(255),
    created_at timestamp(6) without time zone,
    updated_at timestamp(6) without time zone,
    published_at timestamp(6) without time zone,
    created_by_id integer,
    updated_by_id integer,
    locale character varying(255)
);


ALTER TABLE strapi.strapi_workflows_stages OWNER TO strapi_user;

--
-- Name: strapi_workflows_stages_id_seq; Type: SEQUENCE; Schema: strapi; Owner: strapi_user
--

CREATE SEQUENCE strapi.strapi_workflows_stages_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE strapi.strapi_workflows_stages_id_seq OWNER TO strapi_user;

--
-- Name: strapi_workflows_stages_id_seq; Type: SEQUENCE OWNED BY; Schema: strapi; Owner: strapi_user
--

ALTER SEQUENCE strapi.strapi_workflows_stages_id_seq OWNED BY strapi.strapi_workflows_stages.id;


--
-- Name: strapi_workflows_stages_permissions_lnk; Type: TABLE; Schema: strapi; Owner: strapi_user
--

CREATE TABLE strapi.strapi_workflows_stages_permissions_lnk (
    id integer NOT NULL,
    workflow_stage_id integer,
    permission_id integer,
    permission_ord double precision
);


ALTER TABLE strapi.strapi_workflows_stages_permissions_lnk OWNER TO strapi_user;

--
-- Name: strapi_workflows_stages_permissions_lnk_id_seq; Type: SEQUENCE; Schema: strapi; Owner: strapi_user
--

CREATE SEQUENCE strapi.strapi_workflows_stages_permissions_lnk_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE strapi.strapi_workflows_stages_permissions_lnk_id_seq OWNER TO strapi_user;

--
-- Name: strapi_workflows_stages_permissions_lnk_id_seq; Type: SEQUENCE OWNED BY; Schema: strapi; Owner: strapi_user
--

ALTER SEQUENCE strapi.strapi_workflows_stages_permissions_lnk_id_seq OWNED BY strapi.strapi_workflows_stages_permissions_lnk.id;


--
-- Name: strapi_workflows_stages_workflow_lnk; Type: TABLE; Schema: strapi; Owner: strapi_user
--

CREATE TABLE strapi.strapi_workflows_stages_workflow_lnk (
    id integer NOT NULL,
    workflow_stage_id integer,
    workflow_id integer,
    workflow_stage_ord double precision
);


ALTER TABLE strapi.strapi_workflows_stages_workflow_lnk OWNER TO strapi_user;

--
-- Name: strapi_workflows_stages_workflow_lnk_id_seq; Type: SEQUENCE; Schema: strapi; Owner: strapi_user
--

CREATE SEQUENCE strapi.strapi_workflows_stages_workflow_lnk_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE strapi.strapi_workflows_stages_workflow_lnk_id_seq OWNER TO strapi_user;

--
-- Name: strapi_workflows_stages_workflow_lnk_id_seq; Type: SEQUENCE OWNED BY; Schema: strapi; Owner: strapi_user
--

ALTER SEQUENCE strapi.strapi_workflows_stages_workflow_lnk_id_seq OWNED BY strapi.strapi_workflows_stages_workflow_lnk.id;


--
-- Name: subscriptions; Type: TABLE; Schema: strapi; Owner: strapi_user
--

CREATE TABLE strapi.subscriptions (
    id integer NOT NULL,
    document_id character varying(255),
    supporter_status character varying(255),
    price integer,
    period_start timestamp(6) without time zone,
    period_end timestamp(6) without time zone,
    stripe_subscription_id character varying(255),
    stripe_customer_id character varying(255),
    cancel_at_period_end boolean,
    created_at timestamp(6) without time zone,
    updated_at timestamp(6) without time zone,
    published_at timestamp(6) without time zone,
    created_by_id integer,
    updated_by_id integer,
    locale character varying(255)
);


ALTER TABLE strapi.subscriptions OWNER TO strapi_user;

--
-- Name: subscriptions_id_seq; Type: SEQUENCE; Schema: strapi; Owner: strapi_user
--

CREATE SEQUENCE strapi.subscriptions_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE strapi.subscriptions_id_seq OWNER TO strapi_user;

--
-- Name: subscriptions_id_seq; Type: SEQUENCE OWNED BY; Schema: strapi; Owner: strapi_user
--

ALTER SEQUENCE strapi.subscriptions_id_seq OWNED BY strapi.subscriptions.id;


--
-- Name: subscriptions_user_id_lnk; Type: TABLE; Schema: strapi; Owner: strapi_user
--

CREATE TABLE strapi.subscriptions_user_id_lnk (
    id integer NOT NULL,
    subscription_id integer,
    user_id integer
);


ALTER TABLE strapi.subscriptions_user_id_lnk OWNER TO strapi_user;

--
-- Name: subscriptions_user_id_lnk_id_seq; Type: SEQUENCE; Schema: strapi; Owner: strapi_user
--

CREATE SEQUENCE strapi.subscriptions_user_id_lnk_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE strapi.subscriptions_user_id_lnk_id_seq OWNER TO strapi_user;

--
-- Name: subscriptions_user_id_lnk_id_seq; Type: SEQUENCE OWNED BY; Schema: strapi; Owner: strapi_user
--

ALTER SEQUENCE strapi.subscriptions_user_id_lnk_id_seq OWNED BY strapi.subscriptions_user_id_lnk.id;


--
-- Name: tags; Type: TABLE; Schema: strapi; Owner: strapi_user
--

CREATE TABLE strapi.tags (
    id integer NOT NULL,
    document_id character varying(255),
    name character varying(255),
    created_at timestamp(6) without time zone,
    updated_at timestamp(6) without time zone,
    published_at timestamp(6) without time zone,
    created_by_id integer,
    updated_by_id integer,
    locale character varying(255)
);


ALTER TABLE strapi.tags OWNER TO strapi_user;

--
-- Name: tags_id_seq; Type: SEQUENCE; Schema: strapi; Owner: strapi_user
--

CREATE SEQUENCE strapi.tags_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE strapi.tags_id_seq OWNER TO strapi_user;

--
-- Name: tags_id_seq; Type: SEQUENCE OWNED BY; Schema: strapi; Owner: strapi_user
--

ALTER SEQUENCE strapi.tags_id_seq OWNED BY strapi.tags.id;


--
-- Name: tracklist_items; Type: TABLE; Schema: strapi; Owner: strapi_user
--

CREATE TABLE strapi.tracklist_items (
    id integer NOT NULL,
    document_id character varying(255),
    "order" integer,
    title character varying(255),
    artist character varying(255),
    album character varying(255),
    player integer,
    source character varying(255),
    started timestamp(6) without time zone,
    stopped timestamp(6) without time zone,
    play_time integer,
    created_at timestamp(6) without time zone,
    updated_at timestamp(6) without time zone,
    published_at timestamp(6) without time zone,
    created_by_id integer,
    updated_by_id integer,
    locale character varying(255)
);


ALTER TABLE strapi.tracklist_items OWNER TO strapi_user;

--
-- Name: tracklist_items_id_seq; Type: SEQUENCE; Schema: strapi; Owner: strapi_user
--

CREATE SEQUENCE strapi.tracklist_items_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE strapi.tracklist_items_id_seq OWNER TO strapi_user;

--
-- Name: tracklist_items_id_seq; Type: SEQUENCE OWNED BY; Schema: strapi; Owner: strapi_user
--

ALTER SEQUENCE strapi.tracklist_items_id_seq OWNED BY strapi.tracklist_items.id;


--
-- Name: tracklist_items_track_id_lnk; Type: TABLE; Schema: strapi; Owner: strapi_user
--

CREATE TABLE strapi.tracklist_items_track_id_lnk (
    id integer NOT NULL,
    tracklist_item_id integer,
    track_id integer,
    tracklist_item_ord double precision
);


ALTER TABLE strapi.tracklist_items_track_id_lnk OWNER TO strapi_user;

--
-- Name: tracklist_items_track_id_lnk_id_seq; Type: SEQUENCE; Schema: strapi; Owner: strapi_user
--

CREATE SEQUENCE strapi.tracklist_items_track_id_lnk_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE strapi.tracklist_items_track_id_lnk_id_seq OWNER TO strapi_user;

--
-- Name: tracklist_items_track_id_lnk_id_seq; Type: SEQUENCE OWNED BY; Schema: strapi; Owner: strapi_user
--

ALTER SEQUENCE strapi.tracklist_items_track_id_lnk_id_seq OWNED BY strapi.tracklist_items_track_id_lnk.id;


--
-- Name: tracks; Type: TABLE; Schema: strapi; Owner: strapi_user
--

CREATE TABLE strapi.tracks (
    id integer NOT NULL,
    document_id character varying(255),
    title character varying(255),
    created_at timestamp(6) without time zone,
    updated_at timestamp(6) without time zone,
    published_at timestamp(6) without time zone,
    created_by_id integer,
    updated_by_id integer,
    locale character varying(255)
);


ALTER TABLE strapi.tracks OWNER TO strapi_user;

--
-- Name: tracks_episode_id_lnk; Type: TABLE; Schema: strapi; Owner: strapi_user
--

CREATE TABLE strapi.tracks_episode_id_lnk (
    id integer NOT NULL,
    track_id integer,
    episode_id integer
);


ALTER TABLE strapi.tracks_episode_id_lnk OWNER TO strapi_user;

--
-- Name: tracks_episode_id_lnk_id_seq; Type: SEQUENCE; Schema: strapi; Owner: strapi_user
--

CREATE SEQUENCE strapi.tracks_episode_id_lnk_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE strapi.tracks_episode_id_lnk_id_seq OWNER TO strapi_user;

--
-- Name: tracks_episode_id_lnk_id_seq; Type: SEQUENCE OWNED BY; Schema: strapi; Owner: strapi_user
--

ALTER SEQUENCE strapi.tracks_episode_id_lnk_id_seq OWNED BY strapi.tracks_episode_id_lnk.id;


--
-- Name: tracks_id_seq; Type: SEQUENCE; Schema: strapi; Owner: strapi_user
--

CREATE SEQUENCE strapi.tracks_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE strapi.tracks_id_seq OWNER TO strapi_user;

--
-- Name: tracks_id_seq; Type: SEQUENCE OWNED BY; Schema: strapi; Owner: strapi_user
--

ALTER SEQUENCE strapi.tracks_id_seq OWNED BY strapi.tracks.id;


--
-- Name: up_permissions; Type: TABLE; Schema: strapi; Owner: strapi_user
--

CREATE TABLE strapi.up_permissions (
    id integer NOT NULL,
    document_id character varying(255),
    action character varying(255),
    created_at timestamp(6) without time zone,
    updated_at timestamp(6) without time zone,
    published_at timestamp(6) without time zone,
    created_by_id integer,
    updated_by_id integer,
    locale character varying(255)
);


ALTER TABLE strapi.up_permissions OWNER TO strapi_user;

--
-- Name: up_permissions_id_seq; Type: SEQUENCE; Schema: strapi; Owner: strapi_user
--

CREATE SEQUENCE strapi.up_permissions_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE strapi.up_permissions_id_seq OWNER TO strapi_user;

--
-- Name: up_permissions_id_seq; Type: SEQUENCE OWNED BY; Schema: strapi; Owner: strapi_user
--

ALTER SEQUENCE strapi.up_permissions_id_seq OWNED BY strapi.up_permissions.id;


--
-- Name: up_permissions_role_lnk; Type: TABLE; Schema: strapi; Owner: strapi_user
--

CREATE TABLE strapi.up_permissions_role_lnk (
    id integer NOT NULL,
    permission_id integer,
    role_id integer,
    permission_ord double precision
);


ALTER TABLE strapi.up_permissions_role_lnk OWNER TO strapi_user;

--
-- Name: up_permissions_role_lnk_id_seq; Type: SEQUENCE; Schema: strapi; Owner: strapi_user
--

CREATE SEQUENCE strapi.up_permissions_role_lnk_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE strapi.up_permissions_role_lnk_id_seq OWNER TO strapi_user;

--
-- Name: up_permissions_role_lnk_id_seq; Type: SEQUENCE OWNED BY; Schema: strapi; Owner: strapi_user
--

ALTER SEQUENCE strapi.up_permissions_role_lnk_id_seq OWNED BY strapi.up_permissions_role_lnk.id;


--
-- Name: up_roles; Type: TABLE; Schema: strapi; Owner: strapi_user
--

CREATE TABLE strapi.up_roles (
    id integer NOT NULL,
    document_id character varying(255),
    name character varying(255),
    description character varying(255),
    type character varying(255),
    created_at timestamp(6) without time zone,
    updated_at timestamp(6) without time zone,
    published_at timestamp(6) without time zone,
    created_by_id integer,
    updated_by_id integer,
    locale character varying(255)
);


ALTER TABLE strapi.up_roles OWNER TO strapi_user;

--
-- Name: up_roles_id_seq; Type: SEQUENCE; Schema: strapi; Owner: strapi_user
--

CREATE SEQUENCE strapi.up_roles_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE strapi.up_roles_id_seq OWNER TO strapi_user;

--
-- Name: up_roles_id_seq; Type: SEQUENCE OWNED BY; Schema: strapi; Owner: strapi_user
--

ALTER SEQUENCE strapi.up_roles_id_seq OWNED BY strapi.up_roles.id;


--
-- Name: up_users; Type: TABLE; Schema: strapi; Owner: strapi_user
--

CREATE TABLE strapi.up_users (
    id integer NOT NULL,
    document_id character varying(255),
    username character varying(255),
    email character varying(255),
    provider character varying(255),
    password character varying(255),
    reset_password_token character varying(255),
    confirmation_token character varying(255),
    confirmed boolean,
    blocked boolean,
    created_at timestamp(6) without time zone,
    updated_at timestamp(6) without time zone,
    published_at timestamp(6) without time zone,
    created_by_id integer,
    updated_by_id integer,
    locale character varying(255),
    first_name character varying(255),
    last_name character varying(255),
    phone_number character varying(255),
    user_status character varying(255)
);


ALTER TABLE strapi.up_users OWNER TO strapi_user;

--
-- Name: up_users_id_seq; Type: SEQUENCE; Schema: strapi; Owner: strapi_user
--

CREATE SEQUENCE strapi.up_users_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE strapi.up_users_id_seq OWNER TO strapi_user;

--
-- Name: up_users_id_seq; Type: SEQUENCE OWNED BY; Schema: strapi; Owner: strapi_user
--

ALTER SEQUENCE strapi.up_users_id_seq OWNED BY strapi.up_users.id;


--
-- Name: up_users_role_lnk; Type: TABLE; Schema: strapi; Owner: strapi_user
--

CREATE TABLE strapi.up_users_role_lnk (
    id integer NOT NULL,
    user_id integer,
    role_id integer,
    user_ord double precision
);


ALTER TABLE strapi.up_users_role_lnk OWNER TO strapi_user;

--
-- Name: up_users_role_lnk_id_seq; Type: SEQUENCE; Schema: strapi; Owner: strapi_user
--

CREATE SEQUENCE strapi.up_users_role_lnk_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE strapi.up_users_role_lnk_id_seq OWNER TO strapi_user;

--
-- Name: up_users_role_lnk_id_seq; Type: SEQUENCE OWNED BY; Schema: strapi; Owner: strapi_user
--

ALTER SEQUENCE strapi.up_users_role_lnk_id_seq OWNED BY strapi.up_users_role_lnk.id;


--
-- Name: upload_folders; Type: TABLE; Schema: strapi; Owner: strapi_user
--

CREATE TABLE strapi.upload_folders (
    id integer NOT NULL,
    document_id character varying(255),
    name character varying(255),
    path_id integer,
    path character varying(255),
    created_at timestamp(6) without time zone,
    updated_at timestamp(6) without time zone,
    published_at timestamp(6) without time zone,
    created_by_id integer,
    updated_by_id integer,
    locale character varying(255)
);


ALTER TABLE strapi.upload_folders OWNER TO strapi_user;

--
-- Name: upload_folders_id_seq; Type: SEQUENCE; Schema: strapi; Owner: strapi_user
--

CREATE SEQUENCE strapi.upload_folders_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE strapi.upload_folders_id_seq OWNER TO strapi_user;

--
-- Name: upload_folders_id_seq; Type: SEQUENCE OWNED BY; Schema: strapi; Owner: strapi_user
--

ALTER SEQUENCE strapi.upload_folders_id_seq OWNED BY strapi.upload_folders.id;


--
-- Name: upload_folders_parent_lnk; Type: TABLE; Schema: strapi; Owner: strapi_user
--

CREATE TABLE strapi.upload_folders_parent_lnk (
    id integer NOT NULL,
    folder_id integer,
    inv_folder_id integer,
    folder_ord double precision
);


ALTER TABLE strapi.upload_folders_parent_lnk OWNER TO strapi_user;

--
-- Name: upload_folders_parent_lnk_id_seq; Type: SEQUENCE; Schema: strapi; Owner: strapi_user
--

CREATE SEQUENCE strapi.upload_folders_parent_lnk_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE strapi.upload_folders_parent_lnk_id_seq OWNER TO strapi_user;

--
-- Name: upload_folders_parent_lnk_id_seq; Type: SEQUENCE OWNED BY; Schema: strapi; Owner: strapi_user
--

ALTER SEQUENCE strapi.upload_folders_parent_lnk_id_seq OWNED BY strapi.upload_folders_parent_lnk.id;


--
-- Name: admin_permissions id; Type: DEFAULT; Schema: strapi; Owner: strapi_user
--

ALTER TABLE ONLY strapi.admin_permissions ALTER COLUMN id SET DEFAULT nextval('strapi.admin_permissions_id_seq'::regclass);


--
-- Name: admin_permissions_role_lnk id; Type: DEFAULT; Schema: strapi; Owner: strapi_user
--

ALTER TABLE ONLY strapi.admin_permissions_role_lnk ALTER COLUMN id SET DEFAULT nextval('strapi.admin_permissions_role_lnk_id_seq'::regclass);


--
-- Name: admin_roles id; Type: DEFAULT; Schema: strapi; Owner: strapi_user
--

ALTER TABLE ONLY strapi.admin_roles ALTER COLUMN id SET DEFAULT nextval('strapi.admin_roles_id_seq'::regclass);


--
-- Name: admin_users id; Type: DEFAULT; Schema: strapi; Owner: strapi_user
--

ALTER TABLE ONLY strapi.admin_users ALTER COLUMN id SET DEFAULT nextval('strapi.admin_users_id_seq'::regclass);


--
-- Name: admin_users_roles_lnk id; Type: DEFAULT; Schema: strapi; Owner: strapi_user
--

ALTER TABLE ONLY strapi.admin_users_roles_lnk ALTER COLUMN id SET DEFAULT nextval('strapi.admin_users_roles_lnk_id_seq'::regclass);


--
-- Name: donations id; Type: DEFAULT; Schema: strapi; Owner: strapi_user
--

ALTER TABLE ONLY strapi.donations ALTER COLUMN id SET DEFAULT nextval('strapi.donations_id_seq'::regclass);


--
-- Name: donations_user_id_lnk id; Type: DEFAULT; Schema: strapi; Owner: strapi_user
--

ALTER TABLE ONLY strapi.donations_user_id_lnk ALTER COLUMN id SET DEFAULT nextval('strapi.donations_user_id_lnk_id_seq'::regclass);


--
-- Name: episodes id; Type: DEFAULT; Schema: strapi; Owner: strapi_user
--

ALTER TABLE ONLY strapi.episodes ALTER COLUMN id SET DEFAULT nextval('strapi.episodes_id_seq'::regclass);


--
-- Name: episodes_show_id_lnk id; Type: DEFAULT; Schema: strapi; Owner: strapi_user
--

ALTER TABLE ONLY strapi.episodes_show_id_lnk ALTER COLUMN id SET DEFAULT nextval('strapi.episodes_show_id_lnk_id_seq'::regclass);


--
-- Name: files id; Type: DEFAULT; Schema: strapi; Owner: strapi_user
--

ALTER TABLE ONLY strapi.files ALTER COLUMN id SET DEFAULT nextval('strapi.files_id_seq'::regclass);


--
-- Name: files_folder_lnk id; Type: DEFAULT; Schema: strapi; Owner: strapi_user
--

ALTER TABLE ONLY strapi.files_folder_lnk ALTER COLUMN id SET DEFAULT nextval('strapi.files_folder_lnk_id_seq'::regclass);


--
-- Name: files_related_mph id; Type: DEFAULT; Schema: strapi; Owner: strapi_user
--

ALTER TABLE ONLY strapi.files_related_mph ALTER COLUMN id SET DEFAULT nextval('strapi.files_related_mph_id_seq'::regclass);


--
-- Name: i18n_locale id; Type: DEFAULT; Schema: strapi; Owner: strapi_user
--

ALTER TABLE ONLY strapi.i18n_locale ALTER COLUMN id SET DEFAULT nextval('strapi.i18n_locale_id_seq'::regclass);


--
-- Name: media_links id; Type: DEFAULT; Schema: strapi; Owner: strapi_user
--

ALTER TABLE ONLY strapi.media_links ALTER COLUMN id SET DEFAULT nextval('strapi.media_links_id_seq'::regclass);


--
-- Name: media_links_episode_lnk id; Type: DEFAULT; Schema: strapi; Owner: strapi_user
--

ALTER TABLE ONLY strapi.media_links_episode_lnk ALTER COLUMN id SET DEFAULT nextval('strapi.media_links_episode_lnk_id_seq'::regclass);


--
-- Name: shows id; Type: DEFAULT; Schema: strapi; Owner: strapi_user
--

ALTER TABLE ONLY strapi.shows ALTER COLUMN id SET DEFAULT nextval('strapi.shows_id_seq'::regclass);


--
-- Name: shows_tags_lnk id; Type: DEFAULT; Schema: strapi; Owner: strapi_user
--

ALTER TABLE ONLY strapi.shows_tags_lnk ALTER COLUMN id SET DEFAULT nextval('strapi.shows_tags_lnk_id_seq'::regclass);


--
-- Name: strapi_ai_localization_jobs id; Type: DEFAULT; Schema: strapi; Owner: strapi_user
--

ALTER TABLE ONLY strapi.strapi_ai_localization_jobs ALTER COLUMN id SET DEFAULT nextval('strapi.strapi_ai_localization_jobs_id_seq'::regclass);


--
-- Name: strapi_ai_metadata_jobs id; Type: DEFAULT; Schema: strapi; Owner: strapi_user
--

ALTER TABLE ONLY strapi.strapi_ai_metadata_jobs ALTER COLUMN id SET DEFAULT nextval('strapi.strapi_ai_metadata_jobs_id_seq'::regclass);


--
-- Name: strapi_api_token_permissions id; Type: DEFAULT; Schema: strapi; Owner: strapi_user
--

ALTER TABLE ONLY strapi.strapi_api_token_permissions ALTER COLUMN id SET DEFAULT nextval('strapi.strapi_api_token_permissions_id_seq'::regclass);


--
-- Name: strapi_api_token_permissions_token_lnk id; Type: DEFAULT; Schema: strapi; Owner: strapi_user
--

ALTER TABLE ONLY strapi.strapi_api_token_permissions_token_lnk ALTER COLUMN id SET DEFAULT nextval('strapi.strapi_api_token_permissions_token_lnk_id_seq'::regclass);


--
-- Name: strapi_api_tokens id; Type: DEFAULT; Schema: strapi; Owner: strapi_user
--

ALTER TABLE ONLY strapi.strapi_api_tokens ALTER COLUMN id SET DEFAULT nextval('strapi.strapi_api_tokens_id_seq'::regclass);


--
-- Name: strapi_audit_logs id; Type: DEFAULT; Schema: strapi; Owner: strapi_user
--

ALTER TABLE ONLY strapi.strapi_audit_logs ALTER COLUMN id SET DEFAULT nextval('strapi.strapi_audit_logs_id_seq'::regclass);


--
-- Name: strapi_audit_logs_user_lnk id; Type: DEFAULT; Schema: strapi; Owner: strapi_user
--

ALTER TABLE ONLY strapi.strapi_audit_logs_user_lnk ALTER COLUMN id SET DEFAULT nextval('strapi.strapi_audit_logs_user_lnk_id_seq'::regclass);


--
-- Name: strapi_core_store_settings id; Type: DEFAULT; Schema: strapi; Owner: strapi_user
--

ALTER TABLE ONLY strapi.strapi_core_store_settings ALTER COLUMN id SET DEFAULT nextval('strapi.strapi_core_store_settings_id_seq'::regclass);


--
-- Name: strapi_database_schema id; Type: DEFAULT; Schema: strapi; Owner: strapi_user
--

ALTER TABLE ONLY strapi.strapi_database_schema ALTER COLUMN id SET DEFAULT nextval('strapi.strapi_database_schema_id_seq'::regclass);


--
-- Name: strapi_history_versions id; Type: DEFAULT; Schema: strapi; Owner: strapi_user
--

ALTER TABLE ONLY strapi.strapi_history_versions ALTER COLUMN id SET DEFAULT nextval('strapi.strapi_history_versions_id_seq'::regclass);


--
-- Name: strapi_migrations id; Type: DEFAULT; Schema: strapi; Owner: strapi_user
--

ALTER TABLE ONLY strapi.strapi_migrations ALTER COLUMN id SET DEFAULT nextval('strapi.strapi_migrations_id_seq'::regclass);


--
-- Name: strapi_migrations_internal id; Type: DEFAULT; Schema: strapi; Owner: strapi_user
--

ALTER TABLE ONLY strapi.strapi_migrations_internal ALTER COLUMN id SET DEFAULT nextval('strapi.strapi_migrations_internal_id_seq'::regclass);


--
-- Name: strapi_release_actions id; Type: DEFAULT; Schema: strapi; Owner: strapi_user
--

ALTER TABLE ONLY strapi.strapi_release_actions ALTER COLUMN id SET DEFAULT nextval('strapi.strapi_release_actions_id_seq'::regclass);


--
-- Name: strapi_release_actions_release_lnk id; Type: DEFAULT; Schema: strapi; Owner: strapi_user
--

ALTER TABLE ONLY strapi.strapi_release_actions_release_lnk ALTER COLUMN id SET DEFAULT nextval('strapi.strapi_release_actions_release_lnk_id_seq'::regclass);


--
-- Name: strapi_releases id; Type: DEFAULT; Schema: strapi; Owner: strapi_user
--

ALTER TABLE ONLY strapi.strapi_releases ALTER COLUMN id SET DEFAULT nextval('strapi.strapi_releases_id_seq'::regclass);


--
-- Name: strapi_sessions id; Type: DEFAULT; Schema: strapi; Owner: strapi_user
--

ALTER TABLE ONLY strapi.strapi_sessions ALTER COLUMN id SET DEFAULT nextval('strapi.strapi_sessions_id_seq'::regclass);


--
-- Name: strapi_transfer_token_permissions id; Type: DEFAULT; Schema: strapi; Owner: strapi_user
--

ALTER TABLE ONLY strapi.strapi_transfer_token_permissions ALTER COLUMN id SET DEFAULT nextval('strapi.strapi_transfer_token_permissions_id_seq'::regclass);


--
-- Name: strapi_transfer_token_permissions_token_lnk id; Type: DEFAULT; Schema: strapi; Owner: strapi_user
--

ALTER TABLE ONLY strapi.strapi_transfer_token_permissions_token_lnk ALTER COLUMN id SET DEFAULT nextval('strapi.strapi_transfer_token_permissions_token_lnk_id_seq'::regclass);


--
-- Name: strapi_transfer_tokens id; Type: DEFAULT; Schema: strapi; Owner: strapi_user
--

ALTER TABLE ONLY strapi.strapi_transfer_tokens ALTER COLUMN id SET DEFAULT nextval('strapi.strapi_transfer_tokens_id_seq'::regclass);


--
-- Name: strapi_webhooks id; Type: DEFAULT; Schema: strapi; Owner: strapi_user
--

ALTER TABLE ONLY strapi.strapi_webhooks ALTER COLUMN id SET DEFAULT nextval('strapi.strapi_webhooks_id_seq'::regclass);


--
-- Name: strapi_workflows id; Type: DEFAULT; Schema: strapi; Owner: strapi_user
--

ALTER TABLE ONLY strapi.strapi_workflows ALTER COLUMN id SET DEFAULT nextval('strapi.strapi_workflows_id_seq'::regclass);


--
-- Name: strapi_workflows_stage_required_to_publish_lnk id; Type: DEFAULT; Schema: strapi; Owner: strapi_user
--

ALTER TABLE ONLY strapi.strapi_workflows_stage_required_to_publish_lnk ALTER COLUMN id SET DEFAULT nextval('strapi.strapi_workflows_stage_required_to_publish_lnk_id_seq'::regclass);


--
-- Name: strapi_workflows_stages id; Type: DEFAULT; Schema: strapi; Owner: strapi_user
--

ALTER TABLE ONLY strapi.strapi_workflows_stages ALTER COLUMN id SET DEFAULT nextval('strapi.strapi_workflows_stages_id_seq'::regclass);


--
-- Name: strapi_workflows_stages_permissions_lnk id; Type: DEFAULT; Schema: strapi; Owner: strapi_user
--

ALTER TABLE ONLY strapi.strapi_workflows_stages_permissions_lnk ALTER COLUMN id SET DEFAULT nextval('strapi.strapi_workflows_stages_permissions_lnk_id_seq'::regclass);


--
-- Name: strapi_workflows_stages_workflow_lnk id; Type: DEFAULT; Schema: strapi; Owner: strapi_user
--

ALTER TABLE ONLY strapi.strapi_workflows_stages_workflow_lnk ALTER COLUMN id SET DEFAULT nextval('strapi.strapi_workflows_stages_workflow_lnk_id_seq'::regclass);


--
-- Name: subscriptions id; Type: DEFAULT; Schema: strapi; Owner: strapi_user
--

ALTER TABLE ONLY strapi.subscriptions ALTER COLUMN id SET DEFAULT nextval('strapi.subscriptions_id_seq'::regclass);


--
-- Name: subscriptions_user_id_lnk id; Type: DEFAULT; Schema: strapi; Owner: strapi_user
--

ALTER TABLE ONLY strapi.subscriptions_user_id_lnk ALTER COLUMN id SET DEFAULT nextval('strapi.subscriptions_user_id_lnk_id_seq'::regclass);


--
-- Name: tags id; Type: DEFAULT; Schema: strapi; Owner: strapi_user
--

ALTER TABLE ONLY strapi.tags ALTER COLUMN id SET DEFAULT nextval('strapi.tags_id_seq'::regclass);


--
-- Name: tracklist_items id; Type: DEFAULT; Schema: strapi; Owner: strapi_user
--

ALTER TABLE ONLY strapi.tracklist_items ALTER COLUMN id SET DEFAULT nextval('strapi.tracklist_items_id_seq'::regclass);


--
-- Name: tracklist_items_track_id_lnk id; Type: DEFAULT; Schema: strapi; Owner: strapi_user
--

ALTER TABLE ONLY strapi.tracklist_items_track_id_lnk ALTER COLUMN id SET DEFAULT nextval('strapi.tracklist_items_track_id_lnk_id_seq'::regclass);


--
-- Name: tracks id; Type: DEFAULT; Schema: strapi; Owner: strapi_user
--

ALTER TABLE ONLY strapi.tracks ALTER COLUMN id SET DEFAULT nextval('strapi.tracks_id_seq'::regclass);


--
-- Name: tracks_episode_id_lnk id; Type: DEFAULT; Schema: strapi; Owner: strapi_user
--

ALTER TABLE ONLY strapi.tracks_episode_id_lnk ALTER COLUMN id SET DEFAULT nextval('strapi.tracks_episode_id_lnk_id_seq'::regclass);


--
-- Name: up_permissions id; Type: DEFAULT; Schema: strapi; Owner: strapi_user
--

ALTER TABLE ONLY strapi.up_permissions ALTER COLUMN id SET DEFAULT nextval('strapi.up_permissions_id_seq'::regclass);


--
-- Name: up_permissions_role_lnk id; Type: DEFAULT; Schema: strapi; Owner: strapi_user
--

ALTER TABLE ONLY strapi.up_permissions_role_lnk ALTER COLUMN id SET DEFAULT nextval('strapi.up_permissions_role_lnk_id_seq'::regclass);


--
-- Name: up_roles id; Type: DEFAULT; Schema: strapi; Owner: strapi_user
--

ALTER TABLE ONLY strapi.up_roles ALTER COLUMN id SET DEFAULT nextval('strapi.up_roles_id_seq'::regclass);


--
-- Name: up_users id; Type: DEFAULT; Schema: strapi; Owner: strapi_user
--

ALTER TABLE ONLY strapi.up_users ALTER COLUMN id SET DEFAULT nextval('strapi.up_users_id_seq'::regclass);


--
-- Name: up_users_role_lnk id; Type: DEFAULT; Schema: strapi; Owner: strapi_user
--

ALTER TABLE ONLY strapi.up_users_role_lnk ALTER COLUMN id SET DEFAULT nextval('strapi.up_users_role_lnk_id_seq'::regclass);


--
-- Name: upload_folders id; Type: DEFAULT; Schema: strapi; Owner: strapi_user
--

ALTER TABLE ONLY strapi.upload_folders ALTER COLUMN id SET DEFAULT nextval('strapi.upload_folders_id_seq'::regclass);


--
-- Name: upload_folders_parent_lnk id; Type: DEFAULT; Schema: strapi; Owner: strapi_user
--

ALTER TABLE ONLY strapi.upload_folders_parent_lnk ALTER COLUMN id SET DEFAULT nextval('strapi.upload_folders_parent_lnk_id_seq'::regclass);


--
-- Data for Name: admin_permissions; Type: TABLE DATA; Schema: strapi; Owner: strapi_user
--

COPY strapi.admin_permissions (id, document_id, action, action_parameters, subject, properties, conditions, created_at, updated_at, published_at, created_by_id, updated_by_id, locale) FROM stdin;
451	y78rfwbdlv3bsovxg6pq9g6w	plugin::content-manager.explorer.create	{}	api::donation.donation	{"fields": ["userId", "amount", "processed_at", "donor_email", "donor_name", "stripe_payment_intent_id"]}	[]	2026-02-26 21:21:17.857	2026-02-26 21:21:17.857	2026-02-26 21:21:17.857	\N	\N	\N
452	j3ok18b6c4wrouut5xlwpnp2	plugin::content-manager.explorer.create	{}	api::subscription.subscription	{"fields": ["user_id", "supporter_status", "price", "period_start", "period_end", "stripe_subscription_id", "stripe_customer_id", "cancel_at_period_end"]}	[]	2026-02-26 21:21:18.096	2026-02-26 21:21:18.096	2026-02-26 21:21:18.096	\N	\N	\N
454	udek36xrc1za9inz7xpxb6ev	plugin::content-manager.explorer.read	{}	api::donation.donation	{"fields": ["userId", "amount", "processed_at", "donor_email", "donor_name", "stripe_payment_intent_id"]}	[]	2026-02-26 21:21:18.575	2026-02-26 21:21:18.575	2026-02-26 21:21:18.575	\N	\N	\N
455	hei4etdj52pauab7pr3f9us4	plugin::content-manager.explorer.read	{}	api::subscription.subscription	{"fields": ["user_id", "supporter_status", "price", "period_start", "period_end", "stripe_subscription_id", "stripe_customer_id", "cancel_at_period_end"]}	[]	2026-02-26 21:21:18.815	2026-02-26 21:21:18.815	2026-02-26 21:21:18.815	\N	\N	\N
457	e88lcevmm5hil93m6ptmcj1q	plugin::content-manager.explorer.update	{}	api::donation.donation	{"fields": ["userId", "amount", "processed_at", "donor_email", "donor_name", "stripe_payment_intent_id"]}	[]	2026-02-26 21:21:19.305	2026-02-26 21:21:19.305	2026-02-26 21:21:19.306	\N	\N	\N
458	tgegwon4y0rjvhpoko3ysey4	plugin::content-manager.explorer.update	{}	api::subscription.subscription	{"fields": ["user_id", "supporter_status", "price", "period_start", "period_end", "stripe_subscription_id", "stripe_customer_id", "cancel_at_period_end"]}	[]	2026-02-26 21:21:19.584	2026-02-26 21:21:19.584	2026-02-26 21:21:19.584	\N	\N	\N
459	rnf6jn7fmpw6osw9hwyk3fuv	plugin::content-manager.explorer.delete	{}	api::donation.donation	{}	[]	2026-02-26 21:21:19.823	2026-02-26 21:21:19.823	2026-02-26 21:21:19.824	\N	\N	\N
460	g2ekqcr101icajli6s7jsq2c	plugin::content-manager.explorer.delete	{}	api::subscription.subscription	{}	[]	2026-02-26 21:21:20.054	2026-02-26 21:21:20.054	2026-02-26 21:21:20.055	\N	\N	\N
461	tjytzy35sfjnu1u9w2nq59bo	plugin::content-manager.explorer.publish	{}	api::donation.donation	{}	[]	2026-02-26 21:21:20.289	2026-02-26 21:21:20.289	2026-02-26 21:21:20.289	\N	\N	\N
462	tthjrgbipc9rwd15r8pc6tg8	plugin::content-manager.explorer.publish	{}	api::subscription.subscription	{}	[]	2026-02-26 21:21:20.529	2026-02-26 21:21:20.529	2026-02-26 21:21:20.529	\N	\N	\N
780	xxyw38ft54b2c85xxst6i1nu	admin::api-tokens.regenerate	{}	\N	{}	[]	2026-03-04 21:26:19.232	2026-03-04 21:26:19.232	2026-03-04 21:26:19.232	\N	\N	\N
869	j3p8ynlh59n4x8q66q9ad94v	plugin::content-manager.explorer.create	{}	plugin::users-permissions.user	{"fields": ["username", "email", "provider", "password", "resetPasswordToken", "confirmationToken", "confirmed", "blocked", "role", "first_name", "last_name", "phone_number", "userStatus"]}	[]	2026-03-07 00:36:11.192	2026-03-07 00:36:11.192	2026-03-07 00:36:11.195	\N	\N	\N
870	s5wthy9bo489jrt728j0ynef	plugin::content-manager.explorer.read	{}	plugin::users-permissions.user	{"fields": ["username", "email", "provider", "password", "resetPasswordToken", "confirmationToken", "confirmed", "blocked", "role", "first_name", "last_name", "phone_number", "userStatus"]}	[]	2026-03-07 00:36:11.469	2026-03-07 00:36:11.469	2026-03-07 00:36:11.469	\N	\N	\N
871	jfogrg1anspaojij8ju1hdyn	plugin::content-manager.explorer.update	{}	plugin::users-permissions.user	{"fields": ["username", "email", "provider", "password", "resetPasswordToken", "confirmationToken", "confirmed", "blocked", "role", "first_name", "last_name", "phone_number", "userStatus"]}	[]	2026-03-07 00:36:11.731	2026-03-07 00:36:11.731	2026-03-07 00:36:11.732	\N	\N	\N
818	dg2vrhmpwqyjy2gdcmjxg3rt	plugin::upload.settings.read	{}	\N	{}	["admin::is-creator"]	2026-03-05 15:30:30.042	2026-03-05 15:30:30.042	2026-03-05 15:30:30.042	\N	\N	\N
1243	mi5f4n9u41csdxbavtjm3dw3	plugin::content-releases.read	{}	\N	{}	[]	2026-03-16 04:33:41.986	2026-03-16 04:33:41.986	2026-03-16 04:33:41.986	\N	\N	\N
395	ad5yxzk90ds9fsf2dj136an4	plugin::content-manager.explorer.delete	{}	api::episode.episode	{}	["admin::is-creator"]	2026-02-26 16:13:00.757	2026-02-26 16:13:00.757	2026-02-26 16:13:00.757	\N	\N	\N
396	qylesbz71ly08kh0xd2nsgx8	plugin::content-manager.explorer.publish	{}	api::episode.episode	{}	["admin::is-creator"]	2026-02-26 16:13:00.992	2026-02-26 16:13:00.992	2026-02-26 16:13:00.992	\N	\N	\N
1244	mve32htnzl5ojmy00kpin94u	plugin::content-releases.create	{}	\N	{}	[]	2026-03-16 04:33:42.224	2026-03-16 04:33:42.224	2026-03-16 04:33:42.224	\N	\N	\N
1245	ykxl84ah511ls69dk88b5q6t	plugin::content-releases.update	{}	\N	{}	[]	2026-03-16 04:33:42.443	2026-03-16 04:33:42.443	2026-03-16 04:33:42.443	\N	\N	\N
399	y9mlgddx6t9vp4tlry31vjey	plugin::content-manager.explorer.delete	{}	api::show.show	{}	["admin::is-creator"]	2026-02-26 16:13:01.717	2026-02-26 16:13:01.717	2026-02-26 16:13:01.718	\N	\N	\N
400	leb8owvnmj5lxtuohkr53u4s	plugin::content-manager.explorer.publish	{}	api::show.show	{}	["admin::is-creator"]	2026-02-26 16:13:01.974	2026-02-26 16:13:01.974	2026-02-26 16:13:01.975	\N	\N	\N
895	tn7b6km72cdkncmlzddfqhs6	plugin::content-manager.explorer.create	{}	api::track.track	{"fields": ["Title", "episode_id", "tracklist_items", "tracklist_items_import"]}	["admin::is-creator", "admin::has-same-role-as-creator"]	2026-03-07 16:39:46.814	2026-03-07 16:39:46.814	2026-03-07 16:39:46.815	\N	\N	\N
896	fxbqgeq67045l9ozjqwr272i	plugin::content-manager.explorer.read	{}	api::track.track	{"fields": ["Title", "episode_id", "tracklist_items", "tracklist_items_import"]}	["admin::is-creator"]	2026-03-07 16:39:47.042	2026-03-07 16:39:47.042	2026-03-07 16:39:47.043	\N	\N	\N
897	t67c3w1epw4zcbongalykw65	plugin::content-manager.explorer.update	{}	api::track.track	{"fields": ["Title", "episode_id", "tracklist_items", "tracklist_items_import"]}	["admin::is-creator"]	2026-03-07 16:39:47.27	2026-03-07 16:39:47.27	2026-03-07 16:39:47.271	\N	\N	\N
898	h5b9lri7sbs9wdy80qh7s1mn	plugin::content-manager.explorer.delete	{}	api::track.track	{}	[]	2026-03-07 16:39:47.499	2026-03-07 16:39:47.499	2026-03-07 16:39:47.5	\N	\N	\N
406	zbkwjldvu5szf9tqg6eqprrj	plugin::content-manager.explorer.delete	{}	api::tag.tag	{}	["admin::is-creator"]	2026-02-26 16:13:03.525	2026-02-26 16:13:03.525	2026-02-26 16:13:03.525	\N	\N	\N
407	zd97nyg4g6p6c4992j7hga7t	plugin::content-manager.explorer.publish	{}	api::tag.tag	{}	["admin::is-creator"]	2026-02-26 16:13:03.757	2026-02-26 16:13:03.757	2026-02-26 16:13:03.757	\N	\N	\N
1246	ybtp4jvh6ow0e70wqbwdyig7	plugin::content-releases.delete	{}	\N	{}	[]	2026-03-16 04:33:42.66	2026-03-16 04:33:42.66	2026-03-16 04:33:42.66	\N	\N	\N
1247	qzohxc2h7fldarpr8v0yhn7p	plugin::content-releases.publish	{}	\N	{}	[]	2026-03-16 04:33:42.881	2026-03-16 04:33:42.881	2026-03-16 04:33:42.881	\N	\N	\N
1248	enn84zki666kd559fviy7hk4	plugin::content-releases.delete-action	{}	\N	{}	[]	2026-03-16 04:33:43.099	2026-03-16 04:33:43.099	2026-03-16 04:33:43.099	\N	\N	\N
1108	xl393rk5lox8hisrp19lcvm7	plugin::content-manager.explorer.create	{}	api::show.show	{"fields": ["Title", "episodes", "Image", "Start", "Ends", "tags", "artists", "Description"]}	["admin::is-creator", "admin::has-same-role-as-creator"]	2026-03-11 20:43:38.711	2026-03-11 20:43:38.711	2026-03-11 20:43:38.712	\N	\N	\N
412	g0qqq62jnjhxe4bynysxfe4o	plugin::content-manager.explorer.publish	{}	api::track.track	{}	["admin::is-creator"]	2026-02-26 16:13:04.947	2026-02-26 16:13:04.947	2026-02-26 16:13:04.947	\N	\N	\N
1109	u4fyxj2la77v1duaf3bzojl0	plugin::content-manager.explorer.read	{}	api::show.show	{"fields": ["Title", "episodes", "Image", "Start", "Ends", "tags", "artists", "Description"]}	["admin::is-creator"]	2026-03-11 20:43:39.116	2026-03-11 20:43:39.116	2026-03-11 20:43:39.117	\N	\N	\N
753	xg8vu04kqvbzklnye6j0okpu	plugin::content-manager.explorer.read	{}	api::tag.tag	{"fields": ["name"]}	["admin::is-creator", "admin::has-same-role-as-creator"]	2026-03-04 00:17:24.225	2026-03-04 00:17:24.225	2026-03-04 00:17:24.226	\N	\N	\N
1100	fw5uqta89p9nds7mzu6qzjy9	plugin::content-manager.explorer.create	{}	api::episode.episode	{"fields": ["Title", "showId", "track_id", "media_links", "Description", "StartTime", "EndTime", "Image"]}	["admin::is-creator", "admin::has-same-role-as-creator"]	2026-03-11 20:43:35.489	2026-03-11 20:43:35.489	2026-03-11 20:43:35.49	\N	\N	\N
1101	ep4mrnidero2z6n26klehc20	plugin::content-manager.explorer.read	{}	api::episode.episode	{"fields": ["Title", "showId", "track_id", "media_links", "Description", "StartTime", "EndTime", "Image"]}	["admin::is-creator"]	2026-03-11 20:43:35.934	2026-03-11 20:43:35.934	2026-03-11 20:43:35.935	\N	\N	\N
1102	lb7r37eilwp3x6tahxv10udk	plugin::content-manager.explorer.update	{}	api::episode.episode	{"fields": ["Title", "showId", "track_id", "media_links", "Description", "StartTime", "EndTime", "Image"]}	["admin::is-creator"]	2026-03-11 20:43:36.371	2026-03-11 20:43:36.371	2026-03-11 20:43:36.372	\N	\N	\N
1106	s9h9omsc34wkgdab6g8tc0j1	plugin::content-manager.explorer.delete	{}	api::media-link.media-link	{}	["admin::is-creator"]	2026-03-11 20:43:37.969	2026-03-11 20:43:37.969	2026-03-11 20:43:37.969	\N	\N	\N
1107	wh9eb36r3pedi6b3ikos3j2v	plugin::content-manager.explorer.publish	{}	api::media-link.media-link	{}	["admin::is-creator"]	2026-03-11 20:43:38.354	2026-03-11 20:43:38.354	2026-03-11 20:43:38.355	\N	\N	\N
1110	q17o63p3dd9amqv3kdwv7st8	plugin::content-manager.explorer.update	{}	api::show.show	{"fields": ["Title", "episodes", "Image", "Start", "Ends", "tags", "artists", "Description"]}	["admin::is-creator"]	2026-03-11 20:43:39.535	2026-03-11 20:43:39.535	2026-03-11 20:43:39.535	\N	\N	\N
1249	f6wb5mqweyq47rnq90xsgsfm	plugin::content-releases.create-action	{}	\N	{}	[]	2026-03-16 04:33:43.326	2026-03-16 04:33:43.326	2026-03-16 04:33:43.326	\N	\N	\N
73	uwpk2ia9243j5lrd59vzf7nb	plugin::content-manager.explorer.create	{}	api::tracklist-item.tracklist-item	{"fields": ["Order", "Title", "Artist", "Album", "Player", "Source", "Started", "Stopped", "PlayTime", "track_id"]}	[]	2026-02-25 01:27:07.238	2026-02-25 01:27:07.238	2026-02-25 01:27:07.238	\N	\N	\N
1250	chcaebvej65sjlvh3esfs2el	plugin::content-releases.settings.read	{}	\N	{}	[]	2026-03-16 04:33:43.544	2026-03-16 04:33:43.544	2026-03-16 04:33:43.544	\N	\N	\N
1251	v1swoifrrz7s46qr49jmfqtb	plugin::content-releases.settings.update	{}	\N	{}	[]	2026-03-16 04:33:43.756	2026-03-16 04:33:43.756	2026-03-16 04:33:43.756	\N	\N	\N
1252	d5gjrjutoin9xxq2ogfhjpek	admin::provider-login.read	{}	\N	{}	[]	2026-03-16 04:33:43.972	2026-03-16 04:33:43.972	2026-03-16 04:33:43.972	\N	\N	\N
1253	md6bz5sk3bgq09pvkqbcjp2m	admin::provider-login.update	{}	\N	{}	[]	2026-03-16 04:33:44.211	2026-03-16 04:33:44.211	2026-03-16 04:33:44.211	\N	\N	\N
405	oyv3x1qgnloyyxsm1znzkhsd	plugin::content-manager.explorer.update	{}	api::tag.tag	{"fields": ["name"]}	["admin::is-creator"]	2026-02-26 16:13:03.266	2026-03-02 22:48:09.887	2026-02-26 16:13:03.267	\N	\N	\N
899	d6srsee6gjwbw4ofgx3lc4eu	plugin::content-manager.explorer.read	{}	plugin::users-permissions.user	{"fields": ["username", "email", "provider", "password", "resetPasswordToken", "confirmationToken", "confirmed", "blocked", "role", "first_name", "last_name", "phone_number", "userStatus"]}	[]	2026-03-07 16:39:52.828	2026-03-07 16:39:52.828	2026-03-07 16:39:52.828	\N	\N	\N
1254	f4w4pl9lvbtj31av8ed2e3vf	plugin::content-manager.explorer.create	{}	api::media-link.media-link	{"fields": ["Type", "url", "Title", "episode"]}	["admin::is-creator", "admin::has-same-role-as-creator"]	2026-03-16 04:36:37.325	2026-03-16 04:36:37.325	2026-03-16 04:36:37.325	\N	\N	\N
1255	n3oqz9p4hu6nbxhmzfovwc9c	plugin::content-manager.explorer.read	{}	api::media-link.media-link	{"fields": ["Type", "url", "Title", "episode"]}	["admin::is-creator"]	2026-03-16 04:36:37.58	2026-03-16 04:36:37.58	2026-03-16 04:36:37.58	\N	\N	\N
80	ggvchp1anq1g2izn3aavum2k	plugin::content-manager.explorer.read	{}	api::tracklist-item.tracklist-item	{"fields": ["Order", "Title", "Artist", "Album", "Player", "Source", "Started", "Stopped", "PlayTime", "track_id"]}	[]	2026-02-25 01:27:09.055	2026-02-25 01:27:09.055	2026-02-25 01:27:09.056	\N	\N	\N
1256	ece7cm7hd63rijus0ow22sz9	plugin::content-manager.explorer.update	{}	api::media-link.media-link	{"fields": ["Type", "url", "Title", "episode"]}	["admin::is-creator"]	2026-03-16 04:36:37.797	2026-03-16 04:36:37.797	2026-03-16 04:36:37.797	\N	\N	\N
854	nhnzfdfy8uusqm9n4ei0to43	plugin::upload.assets.create	{}	\N	{}	["admin::is-creator", "admin::has-same-role-as-creator"]	2026-03-06 15:46:51.222	2026-03-06 15:46:51.222	2026-03-06 15:46:51.222	\N	\N	\N
87	pz13pklm6nrtdm25esvkztxz	plugin::content-manager.explorer.update	{}	api::tracklist-item.tracklist-item	{"fields": ["Order", "Title", "Artist", "Album", "Player", "Source", "Started", "Stopped", "PlayTime", "track_id"]}	[]	2026-02-25 01:27:10.835	2026-02-25 01:27:10.835	2026-02-25 01:27:10.835	\N	\N	\N
88	zx0245hv0a2mybt2zj48tesa	plugin::content-manager.explorer.delete	{}	plugin::users-permissions.user	{}	[]	2026-02-25 01:27:11.085	2026-02-25 01:27:11.085	2026-02-25 01:27:11.085	\N	\N	\N
89	jh8s0jnkembq5fqrzxi93qqd	plugin::content-manager.explorer.delete	{}	api::episode.episode	{}	[]	2026-02-25 01:27:11.341	2026-02-25 01:27:11.341	2026-02-25 01:27:11.341	\N	\N	\N
90	soq3fj9e868xkmabcazd97n6	plugin::content-manager.explorer.delete	{}	api::show.show	{}	[]	2026-02-25 01:27:11.586	2026-02-25 01:27:11.586	2026-02-25 01:27:11.587	\N	\N	\N
857	s6c3y0lk5omdsdslt46tdfcb	plugin::content-manager.explorer.create	{}	api::tag.tag	{"fields": ["name"]}	["admin::is-creator", "admin::has-same-role-as-creator"]	2026-03-06 15:46:51.912	2026-03-06 15:46:51.912	2026-03-06 15:46:51.912	\N	\N	\N
92	skubdvw4lujsm30batwwynla	plugin::content-manager.explorer.delete	{}	api::tag.tag	{}	[]	2026-02-25 01:27:12.312	2026-02-25 01:27:12.312	2026-02-25 01:27:12.312	\N	\N	\N
93	z4qha9meimdvm305ni80lawq	plugin::content-manager.explorer.delete	{}	api::track.track	{}	[]	2026-02-25 01:27:12.573	2026-02-25 01:27:12.573	2026-02-25 01:27:12.573	\N	\N	\N
94	iu5rjrjq3tiopibmjxz6ex7q	plugin::content-manager.explorer.delete	{}	api::tracklist-item.tracklist-item	{}	[]	2026-02-25 01:27:12.826	2026-02-25 01:27:12.826	2026-02-25 01:27:12.828	\N	\N	\N
95	g24zwde0gjqs2izjldy1genk	plugin::content-manager.explorer.publish	{}	plugin::users-permissions.user	{}	[]	2026-02-25 01:27:13.082	2026-02-25 01:27:13.082	2026-02-25 01:27:13.082	\N	\N	\N
96	fm2f9cow9ap9uxfft2jgutbj	plugin::content-manager.explorer.publish	{}	api::episode.episode	{}	[]	2026-02-25 01:27:13.337	2026-02-25 01:27:13.337	2026-02-25 01:27:13.337	\N	\N	\N
97	jozz3ystsz6erobcyxl1r51k	plugin::content-manager.explorer.publish	{}	api::show.show	{}	[]	2026-02-25 01:27:13.593	2026-02-25 01:27:13.593	2026-02-25 01:27:13.593	\N	\N	\N
99	z4fhaea78qnhey8232ps8liz	plugin::content-manager.explorer.publish	{}	api::tag.tag	{}	[]	2026-02-25 01:27:14.086	2026-02-25 01:27:14.086	2026-02-25 01:27:14.086	\N	\N	\N
100	zfzc5lrqpv8mklxd3v3zdviu	plugin::content-manager.explorer.publish	{}	api::track.track	{}	[]	2026-02-25 01:27:14.331	2026-02-25 01:27:14.331	2026-02-25 01:27:14.332	\N	\N	\N
101	kaaueb8uzrehxvn5c6qb1tl0	plugin::content-manager.explorer.publish	{}	api::tracklist-item.tracklist-item	{}	[]	2026-02-25 01:27:14.606	2026-02-25 01:27:14.606	2026-02-25 01:27:14.606	\N	\N	\N
102	ak72asn5psbbkkspc07p9lmu	plugin::content-manager.single-types.configure-view	{}	\N	{}	[]	2026-02-25 01:27:14.911	2026-02-25 01:27:14.911	2026-02-25 01:27:14.911	\N	\N	\N
103	vtftj67rkt3vgrqvufn3rujh	plugin::content-manager.collection-types.configure-view	{}	\N	{}	[]	2026-02-25 01:27:15.178	2026-02-25 01:27:15.178	2026-02-25 01:27:15.178	\N	\N	\N
104	zli4swi3ijiwrwuyr2a9d2y1	plugin::content-manager.components.configure-layout	{}	\N	{}	[]	2026-02-25 01:27:15.425	2026-02-25 01:27:15.425	2026-02-25 01:27:15.425	\N	\N	\N
105	f3va9x3xakmd6ijuv2iex8a4	plugin::content-type-builder.read	{}	\N	{}	[]	2026-02-25 01:27:15.675	2026-02-25 01:27:15.675	2026-02-25 01:27:15.676	\N	\N	\N
106	b27j8vv0hd2er7arocgbmgnf	plugin::email.settings.read	{}	\N	{}	[]	2026-02-25 01:27:15.923	2026-02-25 01:27:15.923	2026-02-25 01:27:15.923	\N	\N	\N
107	wjblugaa7ecoa4hncdkm1vt2	plugin::upload.read	{}	\N	{}	[]	2026-02-25 01:27:16.178	2026-02-25 01:27:16.178	2026-02-25 01:27:16.178	\N	\N	\N
108	qm03cs7u2bi0ivdoity57o7e	plugin::upload.assets.create	{}	\N	{}	[]	2026-02-25 01:27:16.429	2026-02-25 01:27:16.429	2026-02-25 01:27:16.429	\N	\N	\N
109	f2d53emaa21wczniza5lzcu7	plugin::upload.assets.update	{}	\N	{}	[]	2026-02-25 01:27:16.679	2026-02-25 01:27:16.679	2026-02-25 01:27:16.679	\N	\N	\N
110	rxqypzpxx5kvfcc5fuu43qri	plugin::upload.assets.download	{}	\N	{}	[]	2026-02-25 01:27:16.928	2026-02-25 01:27:16.928	2026-02-25 01:27:16.928	\N	\N	\N
111	w7zwk7f4zlh6gjcfadcfjq24	plugin::upload.assets.copy-link	{}	\N	{}	[]	2026-02-25 01:27:17.181	2026-02-25 01:27:17.181	2026-02-25 01:27:17.181	\N	\N	\N
112	za7y8n0abzrk1ckhr2wuykbw	plugin::upload.configure-view	{}	\N	{}	[]	2026-02-25 01:27:17.436	2026-02-25 01:27:17.436	2026-02-25 01:27:17.436	\N	\N	\N
113	myw54waq9jwstx0j86judfka	plugin::upload.settings.read	{}	\N	{}	[]	2026-02-25 01:27:17.683	2026-02-25 01:27:17.683	2026-02-25 01:27:17.683	\N	\N	\N
114	hyf72es2ocsduu4k3x9l0754	plugin::i18n.locale.create	{}	\N	{}	[]	2026-02-25 01:27:17.93	2026-02-25 01:27:17.93	2026-02-25 01:27:17.93	\N	\N	\N
115	u4vbuv4tqw8o9hrr8ekbs095	plugin::i18n.locale.read	{}	\N	{}	[]	2026-02-25 01:27:18.189	2026-02-25 01:27:18.189	2026-02-25 01:27:18.19	\N	\N	\N
116	x0k7ih897nogs3rzh1x3ynsz	plugin::i18n.locale.update	{}	\N	{}	[]	2026-02-25 01:27:18.436	2026-02-25 01:27:18.436	2026-02-25 01:27:18.436	\N	\N	\N
117	dou38p6gtfv3iv9v505eq3yb	plugin::i18n.locale.delete	{}	\N	{}	[]	2026-02-25 01:27:18.695	2026-02-25 01:27:18.695	2026-02-25 01:27:18.695	\N	\N	\N
118	muavkopx1qp1tlt3sj0q9ujs	plugin::users-permissions.roles.create	{}	\N	{}	[]	2026-02-25 01:27:18.957	2026-02-25 01:27:18.957	2026-02-25 01:27:18.957	\N	\N	\N
119	w2jtzo0xlrfrqda7is32jegj	plugin::users-permissions.roles.read	{}	\N	{}	[]	2026-02-25 01:27:19.237	2026-02-25 01:27:19.237	2026-02-25 01:27:19.237	\N	\N	\N
120	v1isdity3ik1geoyfipqpiy7	plugin::users-permissions.roles.update	{}	\N	{}	[]	2026-02-25 01:27:19.486	2026-02-25 01:27:19.486	2026-02-25 01:27:19.486	\N	\N	\N
121	hifl6o990su316x45jhpbkue	plugin::users-permissions.roles.delete	{}	\N	{}	[]	2026-02-25 01:27:19.76	2026-02-25 01:27:19.76	2026-02-25 01:27:19.76	\N	\N	\N
122	wrjv1i12pqqktgbdvkbjbj3i	plugin::users-permissions.providers.read	{}	\N	{}	[]	2026-02-25 01:27:20.026	2026-02-25 01:27:20.026	2026-02-25 01:27:20.026	\N	\N	\N
123	acupwzk236yhu5lox6rhqysy	plugin::users-permissions.providers.update	{}	\N	{}	[]	2026-02-25 01:27:20.285	2026-02-25 01:27:20.285	2026-02-25 01:27:20.285	\N	\N	\N
124	zwybuh7h7eku9grqxiyon5d4	plugin::users-permissions.email-templates.read	{}	\N	{}	[]	2026-02-25 01:27:20.538	2026-02-25 01:27:20.538	2026-02-25 01:27:20.539	\N	\N	\N
125	tc9i5wfmd4lcay7kolc1vhtf	plugin::users-permissions.email-templates.update	{}	\N	{}	[]	2026-02-25 01:27:20.791	2026-02-25 01:27:20.791	2026-02-25 01:27:20.791	\N	\N	\N
126	ggpbsn4jvqnsfs81ciffassq	plugin::users-permissions.advanced-settings.read	{}	\N	{}	[]	2026-02-25 01:27:21.062	2026-02-25 01:27:21.062	2026-02-25 01:27:21.062	\N	\N	\N
127	a41p7hoix8jukx5vz4jz4w9g	plugin::users-permissions.advanced-settings.update	{}	\N	{}	[]	2026-02-25 01:27:21.325	2026-02-25 01:27:21.325	2026-02-25 01:27:21.325	\N	\N	\N
128	ahrvh3clne0js9n5zsmobsll	admin::marketplace.read	{}	\N	{}	[]	2026-02-25 01:27:21.584	2026-02-25 01:27:21.584	2026-02-25 01:27:21.585	\N	\N	\N
129	dhv02iyfmsslvuh57zgggui2	admin::webhooks.create	{}	\N	{}	[]	2026-02-25 01:27:21.84	2026-02-25 01:27:21.84	2026-02-25 01:27:21.841	\N	\N	\N
130	qvjs9ld5borr1f4lzn87rxiq	admin::webhooks.read	{}	\N	{}	[]	2026-02-25 01:27:22.098	2026-02-25 01:27:22.098	2026-02-25 01:27:22.098	\N	\N	\N
131	eklgimov4ynpsxjrs7cytjib	admin::webhooks.update	{}	\N	{}	[]	2026-02-25 01:27:22.365	2026-02-25 01:27:22.365	2026-02-25 01:27:22.365	\N	\N	\N
132	w9nfsaj3izenula3qkdpihtp	admin::webhooks.delete	{}	\N	{}	[]	2026-02-25 01:27:22.631	2026-02-25 01:27:22.631	2026-02-25 01:27:22.631	\N	\N	\N
133	unnw23n7mf3r2nj0h69zj5un	admin::users.create	{}	\N	{}	[]	2026-02-25 01:27:22.883	2026-02-25 01:27:22.883	2026-02-25 01:27:22.884	\N	\N	\N
134	zc5yku19b72oc009olomyfnp	admin::users.read	{}	\N	{}	[]	2026-02-25 01:27:23.139	2026-02-25 01:27:23.139	2026-02-25 01:27:23.139	\N	\N	\N
135	eddauycnpbxcpsgbftkiz7wy	admin::users.update	{}	\N	{}	[]	2026-02-25 01:27:23.409	2026-02-25 01:27:23.409	2026-02-25 01:27:23.41	\N	\N	\N
136	qcdi0a4075ket7oqsaz03zn2	admin::users.delete	{}	\N	{}	[]	2026-02-25 01:27:23.661	2026-02-25 01:27:23.661	2026-02-25 01:27:23.662	\N	\N	\N
137	nukvt9cvy1nigwbhmqj0ylxr	admin::roles.create	{}	\N	{}	[]	2026-02-25 01:27:23.933	2026-02-25 01:27:23.933	2026-02-25 01:27:23.933	\N	\N	\N
138	wam70rir0wae1n86fl5j2hxp	admin::roles.read	{}	\N	{}	[]	2026-02-25 01:27:24.2	2026-02-25 01:27:24.2	2026-02-25 01:27:24.2	\N	\N	\N
139	boitptygwm7h16d0vi1sc1a6	admin::roles.update	{}	\N	{}	[]	2026-02-25 01:27:24.468	2026-02-25 01:27:24.468	2026-02-25 01:27:24.468	\N	\N	\N
140	r47gigaol0m9dxnws75aq522	admin::roles.delete	{}	\N	{}	[]	2026-02-25 01:27:24.773	2026-02-25 01:27:24.773	2026-02-25 01:27:24.773	\N	\N	\N
141	pedmno6x7skuhj5mo1bj1kxj	admin::api-tokens.access	{}	\N	{}	[]	2026-02-25 01:27:25.046	2026-02-25 01:27:25.046	2026-02-25 01:27:25.047	\N	\N	\N
142	tteypn0nngnkp4g2fdenb2kn	admin::api-tokens.create	{}	\N	{}	[]	2026-02-25 01:27:25.311	2026-02-25 01:27:25.311	2026-02-25 01:27:25.311	\N	\N	\N
143	spf4nx7uhjwd4107k6q7c0z8	admin::api-tokens.read	{}	\N	{}	[]	2026-02-25 01:27:25.589	2026-02-25 01:27:25.589	2026-02-25 01:27:25.589	\N	\N	\N
144	ksdg1w29c3gpi7zfj9ked1dv	admin::api-tokens.update	{}	\N	{}	[]	2026-02-25 01:27:25.848	2026-02-25 01:27:25.848	2026-02-25 01:27:25.848	\N	\N	\N
145	b91m859pga0ynfvm784qln2e	admin::api-tokens.regenerate	{}	\N	{}	[]	2026-02-25 01:27:26.105	2026-02-25 01:27:26.105	2026-02-25 01:27:26.105	\N	\N	\N
146	h9ls2s53efunav502noh2ioh	admin::api-tokens.delete	{}	\N	{}	[]	2026-02-25 01:27:26.355	2026-02-25 01:27:26.355	2026-02-25 01:27:26.355	\N	\N	\N
147	zafdf350o3hr9omuy4n534ri	admin::project-settings.update	{}	\N	{}	[]	2026-02-25 01:27:26.616	2026-02-25 01:27:26.616	2026-02-25 01:27:26.616	\N	\N	\N
148	ehcgesoovs32gggv63a4loqm	admin::project-settings.read	{}	\N	{}	[]	2026-02-25 01:27:26.866	2026-02-25 01:27:26.866	2026-02-25 01:27:26.866	\N	\N	\N
149	gj1zfcd1o7lhvvkqs4dtqcad	admin::transfer.tokens.access	{}	\N	{}	[]	2026-02-25 01:27:27.121	2026-02-25 01:27:27.121	2026-02-25 01:27:27.122	\N	\N	\N
150	sea10mp9jh28f6vk7kf9l9t2	admin::transfer.tokens.create	{}	\N	{}	[]	2026-02-25 01:27:27.374	2026-02-25 01:27:27.374	2026-02-25 01:27:27.374	\N	\N	\N
151	m84k2hzgenk1tkeeccqch2mj	admin::transfer.tokens.read	{}	\N	{}	[]	2026-02-25 01:27:27.661	2026-02-25 01:27:27.661	2026-02-25 01:27:27.662	\N	\N	\N
152	knmtmwwhxycer0zt0bu88wn6	admin::transfer.tokens.update	{}	\N	{}	[]	2026-02-25 01:27:27.905	2026-02-25 01:27:27.905	2026-02-25 01:27:27.905	\N	\N	\N
153	qi42jxqteagejd1b5nlxjwek	admin::transfer.tokens.regenerate	{}	\N	{}	[]	2026-02-25 01:27:28.164	2026-02-25 01:27:28.164	2026-02-25 01:27:28.164	\N	\N	\N
154	p6y5mplh6rxjtvlooanx3i46	admin::transfer.tokens.delete	{}	\N	{}	[]	2026-02-25 01:27:28.424	2026-02-25 01:27:28.424	2026-02-25 01:27:28.424	\N	\N	\N
1055	pp1rjbeowly8nwm97ut46tcf	plugin::content-manager.explorer.create	{}	api::episode.episode	{"fields": ["Title", "showId", "track_id", "media_links", "Description", "StartTime", "EndTime", "Image"]}	[]	2026-03-11 15:53:41.415	2026-03-11 15:53:41.415	2026-03-11 15:53:41.416	\N	\N	\N
1058	ur487mckad1a1yw6z397ro0s	plugin::content-manager.explorer.read	{}	api::episode.episode	{"fields": ["Title", "showId", "track_id", "media_links", "Description", "StartTime", "EndTime", "Image"]}	[]	2026-03-11 15:53:42.019	2026-03-11 15:53:42.019	2026-03-11 15:53:42.02	\N	\N	\N
859	lzg71ncv9ib7kj5982v0gyfn	plugin::content-manager.explorer.create	{}	api::tracklist-item.tracklist-item	{"fields": ["Order", "Title", "Artist", "Album", "Player", "Source", "Started", "Stopped", "PlayTime", "track_id"]}	["admin::is-creator", "admin::has-same-role-as-creator"]	2026-03-06 15:46:52.409	2026-03-06 15:46:52.409	2026-03-06 15:46:52.409	\N	\N	\N
1061	u86onivffov44krh5tvtl9rj	plugin::content-manager.explorer.update	{}	api::episode.episode	{"fields": ["Title", "showId", "track_id", "media_links", "Description", "StartTime", "EndTime", "Image"]}	[]	2026-03-11 15:53:42.605	2026-03-11 15:53:42.605	2026-03-11 15:53:42.605	\N	\N	\N
1064	y2iuavhyfr6gfuvk2d2t4l35	plugin::content-manager.explorer.delete	{}	api::media-link.media-link	{}	[]	2026-03-11 15:53:43.193	2026-03-11 15:53:43.193	2026-03-11 15:53:43.193	\N	\N	\N
1065	i032eqgvfa8ttqt3mewnlv3r	plugin::content-manager.explorer.publish	{}	api::media-link.media-link	{}	[]	2026-03-11 15:53:43.386	2026-03-11 15:53:43.386	2026-03-11 15:53:43.386	\N	\N	\N
1086	b1w93hacpl8buv1776mtd8gl	plugin::content-manager.explorer.create	{}	api::show.show	{"fields": ["Title", "episodes", "Image", "Start", "Ends", "tags", "artists", "Description"]}	[]	2026-03-11 16:28:50.114	2026-03-11 16:28:50.114	2026-03-11 16:28:50.115	\N	\N	\N
1087	rkllqfyblt553vwmkyxborsh	plugin::content-manager.explorer.read	{}	api::show.show	{"fields": ["Title", "episodes", "Image", "Start", "Ends", "tags", "artists", "Description"]}	[]	2026-03-11 16:28:50.363	2026-03-11 16:28:50.363	2026-03-11 16:28:50.364	\N	\N	\N
746	qp37nnywl051a4gidphv4iwo	plugin::content-manager.explorer.create	{}	api::tag.tag	{"fields": ["name"]}	[]	2026-03-03 11:54:45.357	2026-03-03 11:54:45.357	2026-03-03 11:54:45.357	\N	\N	\N
1088	cos36fzk2thldqkt9xqq2b6d	plugin::content-manager.explorer.update	{}	api::show.show	{"fields": ["Title", "episodes", "Image", "Start", "Ends", "tags", "artists", "Description"]}	[]	2026-03-11 16:28:50.698	2026-03-11 16:28:50.698	2026-03-11 16:28:50.699	\N	\N	\N
748	y5cwnp8033lh6vnesx88007q	plugin::content-manager.explorer.read	{}	api::tag.tag	{"fields": ["name"]}	[]	2026-03-03 11:54:45.821	2026-03-03 11:54:45.821	2026-03-03 11:54:45.821	\N	\N	\N
750	r3w40mcq9v5fcy549a584y2x	plugin::content-manager.explorer.update	{}	api::tag.tag	{"fields": ["name"]}	[]	2026-03-03 11:54:46.285	2026-03-03 11:54:46.285	2026-03-03 11:54:46.285	\N	\N	\N
773	pj15k1pkwr0y9n6ojppn2par	admin::api-tokens.access	{}	\N	{}	[]	2026-03-04 21:20:41.983	2026-03-04 21:20:41.983	2026-03-04 21:20:41.983	\N	\N	\N
774	k6wpzg3xpcwecvfks4u02tmh	admin::api-tokens.create	{}	\N	{}	[]	2026-03-04 21:20:42.257	2026-03-04 21:20:42.257	2026-03-04 21:20:42.257	\N	\N	\N
775	ek9tjsmabwcgrg088u6y8l83	admin::api-tokens.read	{}	\N	{}	[]	2026-03-04 21:20:42.511	2026-03-04 21:20:42.511	2026-03-04 21:20:42.512	\N	\N	\N
790	dioxrmha138srccfj3vc2ooh	plugin::upload.read	{}	\N	{}	["admin::is-creator"]	2026-03-04 22:09:32.941	2026-03-04 22:09:32.941	2026-03-04 22:09:32.942	\N	\N	\N
792	p575axj5cc4thmocpk1z2aci	plugin::upload.assets.update	{}	\N	{}	["admin::is-creator"]	2026-03-04 22:09:33.466	2026-03-04 22:09:33.466	2026-03-04 22:09:33.466	\N	\N	\N
793	nxf9kz6zqsg8chwj05k5omus	plugin::upload.assets.download	{}	\N	{}	["admin::is-creator"]	2026-03-04 22:09:33.727	2026-03-04 22:09:33.727	2026-03-04 22:09:33.727	\N	\N	\N
794	q9jflv907ljhlx0xs1d0e1fm	plugin::upload.assets.copy-link	{}	\N	{}	["admin::is-creator"]	2026-03-04 22:09:33.988	2026-03-04 22:09:33.988	2026-03-04 22:09:33.989	\N	\N	\N
840	mg4p1w56ql2hjytb3w78bqt8	plugin::content-manager.explorer.update	{}	api::tracklist-item.tracklist-item	{"fields": ["Order", "Title", "Artist", "Album", "Player", "Source", "Started", "Stopped", "PlayTime", "track_id"]}	["admin::is-creator"]	2026-03-06 15:38:36.104	2026-03-06 15:38:36.104	2026-03-06 15:38:36.105	\N	\N	\N
841	svjecmd2vu8laq2z57bbfjzl	plugin::content-manager.explorer.delete	{}	api::tracklist-item.tracklist-item	{}	["admin::is-creator"]	2026-03-06 15:38:36.342	2026-03-06 15:38:36.342	2026-03-06 15:38:36.342	\N	\N	\N
842	pbaknyijb8dgubylva8s4u92	plugin::content-manager.explorer.publish	{}	api::tracklist-item.tracklist-item	{}	["admin::is-creator"]	2026-03-06 15:38:36.58	2026-03-06 15:38:36.58	2026-03-06 15:38:36.58	\N	\N	\N
860	kk8nhw2s10k9e7b2ruc8f49j	plugin::i18n.locale.read	{}	\N	{}	[]	2026-03-06 16:22:53.733	2026-03-06 16:22:53.733	2026-03-06 16:22:53.733	\N	\N	\N
868	l4p8j9sjgyujpxknhol6lnca	plugin::content-manager.explorer.read	{}	api::tracklist-item.tracklist-item	{"fields": ["Order", "Title", "Artist", "Album", "Player", "Source", "Started", "Stopped", "PlayTime", "track_id"]}	["admin::is-creator"]	2026-03-06 21:53:34.125	2026-03-06 21:53:34.125	2026-03-06 21:53:34.125	\N	\N	\N
881	oahrius6p5xuk0xf49jj90qf	plugin::content-manager.explorer.create	{}	api::track.track	{"fields": ["Title", "episode_id", "tracklist_items", "tracklist_items_import"]}	[]	2026-03-07 16:08:51.322	2026-03-07 16:08:51.322	2026-03-07 16:08:51.323	\N	\N	\N
882	vi2ffmkqneb5mw9f0xiw9frg	plugin::content-manager.explorer.read	{}	api::track.track	{"fields": ["Title", "episode_id", "tracklist_items", "tracklist_items_import"]}	[]	2026-03-07 16:08:51.732	2026-03-07 16:08:51.732	2026-03-07 16:08:51.732	\N	\N	\N
883	lt27lq3f6cx0v39cd9e5lpfe	plugin::content-manager.explorer.update	{}	api::track.track	{"fields": ["Title", "episode_id", "tracklist_items", "tracklist_items_import"]}	[]	2026-03-07 16:08:52.39	2026-03-07 16:08:52.39	2026-03-07 16:08:52.39	\N	\N	\N
1229	m9oaf1feifbawo8bbp57xvxh	plugin::content-manager.explorer.create	{}	api::media-link.media-link	{"fields": ["Type", "url", "Title", "episode"]}	[]	2026-03-16 04:16:25.535	2026-03-16 04:16:25.535	2026-03-16 04:16:25.536	\N	\N	\N
1230	mmqurocidb90y8hrhzn2q3c3	plugin::content-manager.explorer.read	{}	api::media-link.media-link	{"fields": ["Type", "url", "Title", "episode"]}	[]	2026-03-16 04:16:25.759	2026-03-16 04:16:25.759	2026-03-16 04:16:25.759	\N	\N	\N
1231	arlv33nzodkavkwku3a67hq8	plugin::content-manager.explorer.update	{}	api::media-link.media-link	{"fields": ["Type", "url", "Title", "episode"]}	[]	2026-03-16 04:16:25.979	2026-03-16 04:16:25.979	2026-03-16 04:16:25.98	\N	\N	\N
\.


--
-- Data for Name: admin_permissions_role_lnk; Type: TABLE DATA; Schema: strapi; Owner: strapi_user
--

COPY strapi.admin_permissions_role_lnk (id, permission_id, role_id, permission_ord) FROM stdin;
451	451	1	90
452	452	1	91
454	454	1	93
455	455	1	94
457	457	1	96
458	458	1	97
459	459	1	98
460	460	1	99
461	461	1	100
462	462	1	101
899	899	4	105
1254	1254	4	117
1255	1255	4	118
1256	1256	4	119
1086	1086	1	186
1087	1087	1	187
1088	1088	1	188
1100	1100	4	106
1101	1101	4	107
1102	1102	4	108
1106	1106	4	112
1107	1107	4	113
1108	1108	4	114
1109	1109	4	115
1110	1110	4	116
746	746	1	122
748	748	1	124
750	750	1	126
773	773	4	54
774	774	4	55
775	775	4	56
840	840	4	80
841	841	4	81
842	842	4	82
860	860	4	96
868	868	4	100
73	73	1	7
80	80	1	14
881	881	1	150
882	882	1	151
883	883	1	152
87	87	1	21
88	88	1	22
89	89	1	23
90	90	1	24
92	92	1	26
93	93	1	27
94	94	1	28
95	95	1	29
96	96	1	30
97	97	1	31
99	99	1	33
100	100	1	34
101	101	1	35
102	102	1	36
103	103	1	37
104	104	1	38
105	105	1	39
106	106	1	40
107	107	1	41
108	108	1	42
109	109	1	43
110	110	1	44
111	111	1	45
112	112	1	46
113	113	1	47
114	114	1	48
115	115	1	49
116	116	1	50
117	117	1	51
118	118	1	52
119	119	1	53
120	120	1	54
121	121	1	55
122	122	1	56
123	123	1	57
124	124	1	58
125	125	1	59
126	126	1	60
127	127	1	61
128	128	1	62
129	129	1	63
130	130	1	64
131	131	1	65
132	132	1	66
133	133	1	67
134	134	1	68
135	135	1	69
136	136	1	70
137	137	1	71
138	138	1	72
139	139	1	73
140	140	1	74
141	141	1	75
142	142	1	76
143	143	1	77
144	144	1	78
145	145	1	79
146	146	1	80
147	147	1	81
148	148	1	82
149	149	1	83
150	150	1	84
151	151	1	85
152	152	1	86
153	153	1	87
154	154	1	88
1055	1055	1	175
1058	1058	1	178
1061	1061	1	181
1064	1064	1	184
1065	1065	1	185
818	818	4	69
895	895	4	101
896	896	4	102
897	897	4	103
898	898	4	104
1243	1243	1	206
1244	1244	1	207
1245	1245	1	208
1246	1246	1	209
395	395	4	30
396	396	4	31
1247	1247	1	210
1248	1248	1	211
399	399	4	34
400	400	4	35
1249	1249	1	212
1250	1250	1	213
1251	1251	1	214
1252	1252	1	215
1253	1253	1	216
753	753	4	51
405	405	4	40
406	406	4	41
407	407	4	42
854	854	4	90
412	412	4	47
1229	1229	1	203
857	857	4	93
1230	1230	1	204
859	859	4	95
1231	1231	1	205
869	869	1	147
870	870	1	148
871	871	1	149
780	780	4	58
790	790	4	64
792	792	4	66
793	793	4	67
794	794	4	68
\.


--
-- Data for Name: admin_roles; Type: TABLE DATA; Schema: strapi; Owner: strapi_user
--

COPY strapi.admin_roles (id, document_id, name, code, description, created_at, updated_at, published_at, created_by_id, updated_by_id, locale) FROM stdin;
1	xwxc2redbj79oljejb2am3ch	Super Admin	strapi-super-admin	Super Admins can access and manage all features and settings.	2026-02-25 01:26:46.838	2026-02-25 01:26:46.838	2026-02-25 01:26:46.838	\N	\N	\N
4	mw9asnwg3uqnhuzj3sesugzz	Moderator	moderator-mm3lnoeh	Created February 26th, 2026	2026-02-26 16:09:56.681	2026-03-16 04:36:36.12	2026-02-26 16:09:56.681	\N	\N	\N
\.


--
-- Data for Name: admin_users; Type: TABLE DATA; Schema: strapi; Owner: strapi_user
--

COPY strapi.admin_users (id, document_id, firstname, lastname, username, email, password, reset_password_token, registration_token, is_active, blocked, prefered_language, created_at, updated_at, published_at, created_by_id, updated_by_id, locale) FROM stdin;
1	esfjf8kwutboqwj85guca60i	Said	Khalaf	\N	said.khalaf@student.kdg.be	$2a$10$2phHJvnRd7VeFSfnr3Scr.qs4InB7dYrhOr3AkPThmdOFgLDQzAvm	\N	\N	t	f	\N	2026-02-25 01:31:10.169	2026-02-25 01:31:10.169	2026-02-25 01:31:10.172	\N	\N	\N
2	h3hkco98pkc5odjczos1ezmd	Omar	Hammad	\N	omar.hammad@student.kdg.be	$2a$10$DBa.gX0nuSO19yKrHBoVZOgCneCSnaijh9QWooDreTedkZNKUXdTe	b082060b705f82c2c2f83106e3fd333239cf4793	\N	t	f	\N	2026-03-03 10:41:06.026	2026-03-04 21:21:03.895	2026-03-03 10:41:06.035	\N	\N	\N
3	rdtztmfd5ydlsqoxkujpvxe7	Saif	Qudaih	\N	saif.qudaih@student.kdg.be	$2a$10$yDBWoH/wRCKdlGcWkKvIXOtVJd8nwtAUY0DYz2lddQr75yRTF3yEi	\N	\N	t	f	\N	2026-03-06 15:17:37.217	2026-03-06 15:18:20.023	2026-03-06 15:17:37.217	\N	\N	\N
\.


--
-- Data for Name: admin_users_roles_lnk; Type: TABLE DATA; Schema: strapi; Owner: strapi_user
--

COPY strapi.admin_users_roles_lnk (id, user_id, role_id, role_ord, user_ord) FROM stdin;
1	1	1	1	1
8	2	4	1	1
9	3	4	1	2
\.


--
-- Data for Name: donations; Type: TABLE DATA; Schema: strapi; Owner: strapi_user
--

COPY strapi.donations (id, document_id, amount, processed_at, donor_email, donor_name, stripe_payment_intent_id, created_at, updated_at, published_at, created_by_id, updated_by_id, locale) FROM stdin;
11	cqaupleij6uid4bs0nq4r172	10.00	2026-03-10 22:56:22.661	saif@example.com	saif002	pi_3T9YGFE4nyeJkaR11mIKk98c	2026-03-10 22:56:22.837	2026-03-10 22:56:22.837	2026-03-10 22:56:22.716	\N	\N	\N
12	sunesj4gq43xza6hqir1hl4j	50.00	2026-03-10 23:18:33.29	saif@example.com	saif002	pi_3T9YbiE4nyeJkaR11k9jTI6S	2026-03-10 23:18:33.463	2026-03-10 23:18:33.463	2026-03-10 23:18:33.366	\N	\N	\N
13	lzik9f91dw02rrp9jb7f8c8r	10.00	2026-03-10 23:46:09.128	saif@example.com	saif002	pi_3T9Z2QE4nyeJkaR10TmRsvPh	2026-03-10 23:46:09.261	2026-03-10 23:46:09.261	2026-03-10 23:46:09.169	\N	\N	\N
14	p50rzaqv6fwvpqi4dyryvmgm	10.00	2026-03-11 16:31:22.874	omar@example.com	omarhammad	pi_3T9ojEE4nyeJkaR11YmUleyL	2026-03-11 16:31:22.997	2026-03-11 16:31:22.997	2026-03-11 16:31:22.907	\N	\N	\N
15	ojwrfm0xio3ggd6ro7970lza	100.00	2026-03-11 16:40:14.36	omar@example.com	omarhammad	pi_3T9oroE4nyeJkaR11wYiYSoW	2026-03-11 16:40:14.463	2026-03-11 16:40:14.463	2026-03-11 16:40:14.393	\N	\N	\N
16	a5w76yqci1fs1miqayayz1er	10.00	2026-03-11 16:40:14.361	omar@example.com	omarhammad	pi_3T9oroE4nyeJkaR11OkMGfYQ	2026-03-11 16:40:14.468	2026-03-11 16:40:14.468	2026-03-11 16:40:14.398	\N	\N	\N
17	hkfj6uewgknc7gf6pp252p6h	50.00	2026-03-11 16:45:25.27	omar@example.com	omarhammad	pi_3T9owpE4nyeJkaR10kN8jyZ8	2026-03-11 16:45:25.384	2026-03-11 16:45:25.384	2026-03-11 16:45:25.306	\N	\N	\N
18	n6w8l4wk37io1a07avb11876	50.00	2026-03-11 16:57:41.573	omar@example.com	omarhammad	pi_3T9p8gE4nyeJkaR11LEW1d87	2026-03-11 16:57:41.696	2026-03-11 16:57:41.696	2026-03-11 16:57:41.61	\N	\N	\N
19	desp0p1b4z3pmcqs1wdh3k1t	10.00	2026-03-11 17:05:53.416	omar@example.com	omarhammad	pi_3T9pGdE4nyeJkaR104jk0HIX	2026-03-11 17:05:53.522	2026-03-11 17:05:53.522	2026-03-11 17:05:53.449	\N	\N	\N
20	ex9ecrf1pfdnsx3s3ncs88bv	10.00	2026-03-11 17:08:21.841	omar@example.com	omarhammad	pi_3T9pIgE4nyeJkaR11qZSZUtr	2026-03-11 17:08:21.954	2026-03-11 17:08:21.954	2026-03-11 17:08:21.883	\N	\N	\N
21	go63hmijsqamxohqi6g38emq	10.00	2026-03-11 17:35:03.773	omar@example.com	omarhammad	pi_3T9pirE4nyeJkaR10txVWGT0	2026-03-11 17:35:03.889	2026-03-11 17:35:03.889	2026-03-11 17:35:03.807	\N	\N	\N
22	gopfb0exsl0xwgh2awooh23k	10.00	2026-03-11 17:35:39.103	omar@example.com	omarhammad	pi_3T9pjQE4nyeJkaR11C01eDHZ	2026-03-11 17:35:39.232	2026-03-11 17:35:39.232	2026-03-11 17:35:39.151	\N	\N	\N
\.


--
-- Data for Name: donations_user_id_lnk; Type: TABLE DATA; Schema: strapi; Owner: strapi_user
--

COPY strapi.donations_user_id_lnk (id, donation_id, user_id) FROM stdin;
11	11	36
12	12	36
13	13	36
14	14	29
15	16	29
16	15	29
17	17	29
18	18	29
19	19	29
20	20	29
21	21	29
22	22	29
\.


--
-- Data for Name: episodes; Type: TABLE DATA; Schema: strapi; Owner: strapi_user
--

COPY strapi.episodes (id, document_id, title, created_at, updated_at, published_at, created_by_id, updated_by_id, locale, description, start_time, end_time) FROM stdin;
8	rmcw3topbs76yo6d2er5zhhi	sadas	2026-03-11 15:28:14.244	2026-03-12 16:42:42.252	\N	1	1	\N	This is the second Episode 	2026-03-19 12:00:00	\N
11	rmcw3topbs76yo6d2er5zhhi	sadas	2026-03-11 15:28:14.244	2026-03-12 16:42:42.252	2026-03-12 16:42:43.104	1	1	\N	This is the second Episode 	2026-03-19 12:00:00	\N
5	ajsow3iunezzyccqss6r711j	001 episode 	2026-03-06 15:50:53.618	2026-03-16 04:25:44.516	\N	2	1	\N	\N	2026-03-16 10:00:00	\N
21	ajsow3iunezzyccqss6r711j	001 episode 	2026-03-06 15:50:53.618	2026-03-16 04:25:44.516	2026-03-16 04:25:45.814	2	1	\N	\N	2026-03-16 10:00:00	\N
13	opkuiwplcpf5x9rhe0cybgc4	002 episode	2026-03-13 12:42:05.024	2026-03-16 04:26:17.965	\N	2	1	\N	sdfsdf	2026-03-13 00:30:00	2026-03-13 18:00:00
22	opkuiwplcpf5x9rhe0cybgc4	002 episode	2026-03-13 12:42:05.024	2026-03-16 04:26:17.965	2026-03-16 04:26:19.087	2	1	\N	sdfsdf	2026-03-13 00:30:00	2026-03-13 18:00:00
\.


--
-- Data for Name: episodes_show_id_lnk; Type: TABLE DATA; Schema: strapi; Owner: strapi_user
--

COPY strapi.episodes_show_id_lnk (id, episode_id, show_id, episode_ord) FROM stdin;
11	8	9	0
12	5	9	1
18	11	12	1
20	13	6	1
28	21	12	2
29	22	11	1
\.


--
-- Data for Name: files; Type: TABLE DATA; Schema: strapi; Owner: strapi_user
--

COPY strapi.files (id, document_id, name, alternative_text, caption, focal_point, width, height, formats, hash, ext, mime, size, url, preview_url, provider, provider_metadata, folder_path, created_at, updated_at, published_at, created_by_id, updated_by_id, locale) FROM stdin;
1	n2zgw0f250pedv6r4f5fkstg	WhatsApp Image 2026-01-07 at 4.07.27 PM.jpeg	\N	\N	\N	1080	1273	{"large": {"ext": ".jpeg", "url": "/uploads/large_Whats_App_Image_2026_01_07_at_4_07_27_PM_d1bc0b4b11.jpeg", "hash": "large_Whats_App_Image_2026_01_07_at_4_07_27_PM_d1bc0b4b11", "mime": "image/jpeg", "name": "large_WhatsApp Image 2026-01-07 at 4.07.27 PM.jpeg", "path": null, "size": 81.19, "width": 848, "height": 1000, "sizeInBytes": 81192}, "small": {"ext": ".jpeg", "url": "/uploads/small_Whats_App_Image_2026_01_07_at_4_07_27_PM_d1bc0b4b11.jpeg", "hash": "small_Whats_App_Image_2026_01_07_at_4_07_27_PM_d1bc0b4b11", "mime": "image/jpeg", "name": "small_WhatsApp Image 2026-01-07 at 4.07.27 PM.jpeg", "path": null, "size": 30.41, "width": 424, "height": 500, "sizeInBytes": 30413}, "medium": {"ext": ".jpeg", "url": "/uploads/medium_Whats_App_Image_2026_01_07_at_4_07_27_PM_d1bc0b4b11.jpeg", "hash": "medium_Whats_App_Image_2026_01_07_at_4_07_27_PM_d1bc0b4b11", "mime": "image/jpeg", "name": "medium_WhatsApp Image 2026-01-07 at 4.07.27 PM.jpeg", "path": null, "size": 54.63, "width": 636, "height": 750, "sizeInBytes": 54626}, "thumbnail": {"ext": ".jpeg", "url": "/uploads/thumbnail_Whats_App_Image_2026_01_07_at_4_07_27_PM_d1bc0b4b11.jpeg", "hash": "thumbnail_Whats_App_Image_2026_01_07_at_4_07_27_PM_d1bc0b4b11", "mime": "image/jpeg", "name": "thumbnail_WhatsApp Image 2026-01-07 at 4.07.27 PM.jpeg", "path": null, "size": 4.86, "width": 132, "height": 156, "sizeInBytes": 4861}}	Whats_App_Image_2026_01_07_at_4_07_27_PM_d1bc0b4b11	.jpeg	image/jpeg	97.58	/uploads/Whats_App_Image_2026_01_07_at_4_07_27_PM_d1bc0b4b11.jpeg	\N	local	\N	/	2026-03-02 13:03:29.81	2026-03-02 13:03:29.81	2026-03-02 13:03:29.811	1	1	\N
7	rlbwiv50wjkxxd1qwjlkgbnl	djtest2.csv	\N	\N	\N	\N	\N	\N	djtest2_17ffd1a051	.csv	text/csv	1.08	/uploads/djtest2_17ffd1a051.csv	\N	local	\N	/	2026-03-07 16:54:43.981	2026-03-07 16:54:43.981	2026-03-07 16:54:43.981	2	2	\N
8	uhzrtjguhvnvamerja562gcq	djtest3.csv	\N	\N	\N	\N	\N	\N	djtest3_fdc608b901	.csv	text/csv	1.08	/uploads/djtest3_fdc608b901.csv	\N	local	\N	/	2026-03-07 16:55:50.466	2026-03-07 16:55:50.466	2026-03-07 16:55:50.467	2	2	\N
9	z1w2idenc2gh60g5ud179joa	djtest.csv	\N	\N	\N	\N	\N	\N	djtest_e3683d1aca	.csv	text/csv	0.44	/uploads/djtest_e3683d1aca.csv	\N	local	\N	/	2026-03-07 17:00:29.403	2026-03-07 17:00:29.403	2026-03-07 17:00:29.404	2	2	\N
10	vxwu3c52neyh7xbllz6m4naw	man-beautiful-unicorn-nature (1).jpg	\N	\N	\N	5824	3264	{"large": {"ext": ".jpg", "url": "/uploads/large_man_beautiful_unicorn_nature_1_df8fbef2f2.jpg", "hash": "large_man_beautiful_unicorn_nature_1_df8fbef2f2", "mime": "image/jpeg", "name": "large_man-beautiful-unicorn-nature (1).jpg", "path": null, "size": 45.52, "width": 1000, "height": 560, "sizeInBytes": 45520}, "small": {"ext": ".jpg", "url": "/uploads/small_man_beautiful_unicorn_nature_1_df8fbef2f2.jpg", "hash": "small_man_beautiful_unicorn_nature_1_df8fbef2f2", "mime": "image/jpeg", "name": "small_man-beautiful-unicorn-nature (1).jpg", "path": null, "size": 15.78, "width": 500, "height": 280, "sizeInBytes": 15776}, "medium": {"ext": ".jpg", "url": "/uploads/medium_man_beautiful_unicorn_nature_1_df8fbef2f2.jpg", "hash": "medium_man_beautiful_unicorn_nature_1_df8fbef2f2", "mime": "image/jpeg", "name": "medium_man-beautiful-unicorn-nature (1).jpg", "path": null, "size": 29.72, "width": 750, "height": 420, "sizeInBytes": 29717}, "thumbnail": {"ext": ".jpg", "url": "/uploads/thumbnail_man_beautiful_unicorn_nature_1_df8fbef2f2.jpg", "hash": "thumbnail_man_beautiful_unicorn_nature_1_df8fbef2f2", "mime": "image/jpeg", "name": "thumbnail_man-beautiful-unicorn-nature (1).jpg", "path": null, "size": 5.39, "width": 245, "height": 137, "sizeInBytes": 5394}}	man_beautiful_unicorn_nature_1_df8fbef2f2	.jpg	image/jpeg	760.99	/uploads/man_beautiful_unicorn_nature_1_df8fbef2f2.jpg	\N	local	\N	/	2026-03-11 17:02:20.906	2026-03-11 17:02:20.906	2026-03-11 17:02:20.907	1	1	\N
11	tw2yksmroy32r05u5ygkjsc9	images.jpeg	\N	\N	\N	225	225	{"thumbnail": {"ext": ".jpeg", "url": "/uploads/thumbnail_images_27e76502ce.jpeg", "hash": "thumbnail_images_27e76502ce", "mime": "image/jpeg", "name": "thumbnail_images.jpeg", "path": null, "size": 7.64, "width": 156, "height": 156, "sizeInBytes": 7642}}	images_27e76502ce	.jpeg	image/jpeg	12.23	/uploads/images_27e76502ce.jpeg	\N	local	\N	/	2026-03-12 15:50:45.699	2026-03-12 15:50:45.699	2026-03-12 15:50:45.703	1	1	\N
12	x6vii2kmgny83h6sb3wzsikl	artworks-dyJEJaCyttMAYoe0-a5PjjA-t1080x1080.jpg	\N	\N	\N	1080	1080	{"large": {"ext": ".jpg", "url": "/uploads/large_artworks_dy_JE_Ja_Cytt_MA_Yoe0_a5_Pjj_A_t1080x1080_8d02ba1808.jpg", "hash": "large_artworks_dy_JE_Ja_Cytt_MA_Yoe0_a5_Pjj_A_t1080x1080_8d02ba1808", "mime": "image/jpeg", "name": "large_artworks-dyJEJaCyttMAYoe0-a5PjjA-t1080x1080.jpg", "path": null, "size": 178.12, "width": 1000, "height": 1000, "sizeInBytes": 178118}, "small": {"ext": ".jpg", "url": "/uploads/small_artworks_dy_JE_Ja_Cytt_MA_Yoe0_a5_Pjj_A_t1080x1080_8d02ba1808.jpg", "hash": "small_artworks_dy_JE_Ja_Cytt_MA_Yoe0_a5_Pjj_A_t1080x1080_8d02ba1808", "mime": "image/jpeg", "name": "small_artworks-dyJEJaCyttMAYoe0-a5PjjA-t1080x1080.jpg", "path": null, "size": 45.03, "width": 500, "height": 500, "sizeInBytes": 45033}, "medium": {"ext": ".jpg", "url": "/uploads/medium_artworks_dy_JE_Ja_Cytt_MA_Yoe0_a5_Pjj_A_t1080x1080_8d02ba1808.jpg", "hash": "medium_artworks_dy_JE_Ja_Cytt_MA_Yoe0_a5_Pjj_A_t1080x1080_8d02ba1808", "mime": "image/jpeg", "name": "medium_artworks-dyJEJaCyttMAYoe0-a5PjjA-t1080x1080.jpg", "path": null, "size": 102.92, "width": 750, "height": 750, "sizeInBytes": 102920}, "thumbnail": {"ext": ".jpg", "url": "/uploads/thumbnail_artworks_dy_JE_Ja_Cytt_MA_Yoe0_a5_Pjj_A_t1080x1080_8d02ba1808.jpg", "hash": "thumbnail_artworks_dy_JE_Ja_Cytt_MA_Yoe0_a5_Pjj_A_t1080x1080_8d02ba1808", "mime": "image/jpeg", "name": "thumbnail_artworks-dyJEJaCyttMAYoe0-a5PjjA-t1080x1080.jpg", "path": null, "size": 4.81, "width": 156, "height": 156, "sizeInBytes": 4809}}	artworks_dy_JE_Ja_Cytt_MA_Yoe0_a5_Pjj_A_t1080x1080_8d02ba1808	.jpg	image/jpeg	205.73	/uploads/artworks_dy_JE_Ja_Cytt_MA_Yoe0_a5_Pjj_A_t1080x1080_8d02ba1808.jpg	\N	local	\N	/	2026-03-12 16:32:45.571	2026-03-12 16:32:45.571	2026-03-12 16:32:45.572	1	1	\N
13	px698ejlgxeik6pplbdebaz5	unnamed.png	\N	\N	\N	512	512	{"small": {"ext": ".png", "url": "/uploads/small_unnamed_bedef24165.png", "hash": "small_unnamed_bedef24165", "mime": "image/png", "name": "small_unnamed.png", "path": null, "size": 307.66, "width": 500, "height": 500, "sizeInBytes": 307658}, "thumbnail": {"ext": ".png", "url": "/uploads/thumbnail_unnamed_bedef24165.png", "hash": "thumbnail_unnamed_bedef24165", "mime": "image/png", "name": "thumbnail_unnamed.png", "path": null, "size": 49.33, "width": 156, "height": 156, "sizeInBytes": 49329}}	unnamed_bedef24165	.png	image/png	69.04	/uploads/unnamed_bedef24165.png	\N	local	\N	/	2026-03-12 16:42:05.284	2026-03-12 16:42:05.284	2026-03-12 16:42:05.285	1	1	\N
\.


--
-- Data for Name: files_folder_lnk; Type: TABLE DATA; Schema: strapi; Owner: strapi_user
--

COPY strapi.files_folder_lnk (id, file_id, folder_id, file_ord) FROM stdin;
\.


--
-- Data for Name: files_related_mph; Type: TABLE DATA; Schema: strapi; Owner: strapi_user
--

COPY strapi.files_related_mph (id, file_id, related_id, related_type, field, "order") FROM stdin;
1	1	1	api::show.show	ImageUrl	1
58	8	35	api::track.track	tracklist_items_import	1
65	10	8	api::show.show	Image	1
67	10	10	api::show.show	Image	1
69	1	6	api::show.show	Image	1
70	1	11	api::show.show	Image	1
72	11	9	api::show.show	Image	1
73	11	12	api::show.show	Image	1
77	12	10	api::episode.episode	Image	1
81	13	8	api::episode.episode	Image	1
82	13	11	api::episode.episode	Image	1
85	12	12	api::episode.episode	Image	1
88	12	15	api::episode.episode	Image	1
91	12	17	api::episode.episode	Image	1
94	12	19	api::episode.episode	Image	1
96	12	5	api::episode.episode	Image	1
97	12	21	api::episode.episode	Image	1
50	8	32	api::track.track	tracklist_items_import	1
53	9	33	api::track.track	tracklist_items_import	1
55	9	34	api::track.track	tracklist_items_import	1
\.


--
-- Data for Name: i18n_locale; Type: TABLE DATA; Schema: strapi; Owner: strapi_user
--

COPY strapi.i18n_locale (id, document_id, name, code, created_at, updated_at, published_at, created_by_id, updated_by_id, locale) FROM stdin;
1	aswmwdenwwutovxcnfse5642	English (en)	en	2026-02-25 01:26:44.401	2026-02-25 01:26:44.401	2026-02-25 01:26:44.402	\N	\N	\N
\.


--
-- Data for Name: media_links; Type: TABLE DATA; Schema: strapi; Owner: strapi_user
--

COPY strapi.media_links (id, document_id, type, url, title, created_at, updated_at, published_at, created_by_id, updated_by_id, locale) FROM stdin;
1	ewwotmjvfzfh0r1wx309gxqh	youtube	{"url": "https://www.youtube.com/watch?v=DUUCNS5dybc&list=RDDUUCNS5dybc&start_radio=1", "oembed": {"html": "<iframe width=\\"200\\" height=\\"113\\" src=\\"https://www.youtube.com/embed/DUUCNS5dybc?feature=oembed\\" frameborder=\\"0\\" allow=\\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture; web-share\\" referrerpolicy=\\"strict-origin-when-cross-origin\\" allowfullscreen title=\\"Massari &amp; Mohammed Assaf - Roll With It (Official Music Video)\\"></iframe>", "type": "video", "title": "Massari & Mohammed Assaf - Roll With It (Official Music Video)", "width": 200, "height": 113, "method": "provider-api", "version": "1.0", "author_url": "https://www.youtube.com/@MassariVEVO", "author_name": "MassariVEVO", "provider_url": "https://www.youtube.com/", "provider_name": "YouTube", "thumbnail_url": "https://i.ytimg.com/vi/DUUCNS5dybc/maxresdefault.jpg", "thumbnail_width": 480, "thumbnail_height": 360}, "thumbnail": "data:image/jpeg;base64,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"}	youtube link	2026-03-12 17:04:38.024	2026-03-12 17:27:16.347	2026-03-12 17:27:16.074	1	1	\N
2	z2c9cw61lr3wk2auac6y9xur	spotify	{"url": "https://open.spotify.com/track/36OpC3NK7kQzcOo8qiCHaA?flow_ctx=24fd5ff8-cd10-4e61-b4d2-5b7e5c0811ac:1773643728&creation_point=https://open.spotify.com/#login?flow_ctx=24fd5ff8-cd10-4e61-b4d2-5b7e5c0811ac:1773643726", "oembed": {"html": "<iframe style=\\"border-radius: 12px\\" width=\\"100%\\" height=\\"152\\" title=\\"Spotify Embed: The Visitor\\" frameborder=\\"0\\" allowfullscreen allow=\\"autoplay; clipboard-write; encrypted-media; fullscreen; picture-in-picture\\" loading=\\"lazy\\" src=\\"https://open.spotify.com/embed/track/36OpC3NK7kQzcOo8qiCHaA?flow_ctx=24fd5ff8-cd10-4e61-b4d2-5b7e5c0811ac%3A1773643728&amp;creation_point=https%3A%2F%2Fopen.spotify.com%2F&amp;utm_source=oembed\\"></iframe>", "type": "rich", "title": "The Visitor", "width": 456, "height": 152, "method": "provider-api", "version": "1.0", "iframe_url": "https://open.spotify.com/embed/track/36OpC3NK7kQzcOo8qiCHaA?flow_ctx=24fd5ff8-cd10-4e61-b4d2-5b7e5c0811ac%3A1773643728&creation_point=https%3A%2F%2Fopen.spotify.com%2F&utm_source=oembed", "provider_url": "https://spotify.com", "provider_name": "Spotify", "thumbnail_url": "https://image-cdn-fa.spotifycdn.com/image/ab67616d00001e022211aea789b9010379e43726", "thumbnail_width": 300, "thumbnail_height": 300}, "thumbnail": "data:image/jpeg;base64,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"}	Spotify link	2026-03-16 01:49:40.503	2026-03-16 01:49:40.503	2026-03-16 01:49:40.273	1	1	\N
3	tgxsotyp7j32nvajqj1mxovt	soundcloud	{"url": "https://soundcloud.com/imarwankhoury/marwan-khoury-albak-ala-albi-official-audio", "oembed": {"html": "<iframe width=\\"100%\\" height=\\"400\\" scrolling=\\"no\\" frameborder=\\"no\\" src=\\"https://w.soundcloud.com/player/?visual=true&url=https%3A%2F%2Fapi.soundcloud.com%2Ftracks%2F834044614&show_artwork=true\\"></iframe>", "type": "rich", "title": "Marwan Khoury - Albak Ala Albi (Official Audio) - (مروان خوري - قلبك على قلبي (النسخة الأصلية by Marwan Khoury | مروان خوري", "width": "100%", "height": 400, "method": "provider-api", "version": 1, "author_url": "https://soundcloud.com/imarwankhoury", "author_name": "Marwan Khoury | مروان خوري", "description": "(Marwan Khoury - Albak Ala Albi (Official Audio\\nمروان خوري - قلبك على قلبي \\n\\n:كلمات الأغنية\\nطلع بعنيى اطلع بعد شوى اتامل بعينى شو بتقول\\nبحبك او ما بحبك طيب دقة قلبك قلي هية شو بتقول\\nاحساس جديد اخدنى بعيد وما بعرف قلبك شو مخبى\\nيافرحة عمرى واحلى زمان لو حاسس مثلى كمان\\nوقلبك على قلبى\\nلو قادر على قلبي تفوت عمّرتلّك جوّا بيوت \\nمن أشواقي وناري وسهري \\nلو مرّة بمطرحي بتكون وبتسكن جوّا لعيون\\nكنت بتعرف انتَ بنظري شو يا عمري !\\nاحساس جديد اخدنى بعيد وما بعرف قلبك شو مخبى\\nيافرحى عمرى واحلى زمان لو حاسس مثلى كمان\\nوقلبك على قلبى\\nاطلع بعنيى اطلع بعد شوى اتامل بعينى شو بتقول\\nبحبك او ما بحبك طيب دقة قلبك اللى هيي شو بتقول؟!\\nـــــــــــــ", "provider_url": "https://soundcloud.com", "provider_name": "SoundCloud", "thumbnail_url": "https://i1.sndcdn.com/artworks-3zzIlq2X9QCOCRvt-zutUKQ-t500x500.jpg"}, "thumbnail": "data:image/jpeg;base64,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"}	Soundcloud link 	2026-03-16 01:59:45.712	2026-03-16 01:59:45.712	2026-03-16 01:59:45.477	1	1	\N
\.


--
-- Data for Name: media_links_episode_lnk; Type: TABLE DATA; Schema: strapi; Owner: strapi_user
--

COPY strapi.media_links_episode_lnk (id, media_link_id, episode_id, media_link_ord) FROM stdin;
1	1	5	1
2	2	5	2
3	1	21	1
4	2	21	2
5	3	13	1
6	3	22	1
\.


--
-- Data for Name: shows; Type: TABLE DATA; Schema: strapi; Owner: strapi_user
--

COPY strapi.shows (id, document_id, title, start, ends, created_at, updated_at, published_at, created_by_id, updated_by_id, locale, description, artists) FROM stdin;
8	oejrlmddfhb5xejnjamhg9ei	KDG	2026-03-12	2026-03-13	2026-03-11 17:02:41.659	2026-03-11 17:02:41.659	\N	1	1	\N	This is a test desc	\N
6	vrumqvrc64fn3xkvoyn0c32w	The Morning Show	2026-03-06	\N	2026-03-06 15:50:15.083	2026-03-11 17:17:35.366	\N	2	1	\N	\N	\N
11	vrumqvrc64fn3xkvoyn0c32w	The Morning Show	2026-03-06	\N	2026-03-06 15:50:15.083	2026-03-11 17:17:35.366	2026-03-11 17:17:36.127	2	1	\N	\N	\N
9	va9nt8ueg4qv26hgdcnort79	KDG	2026-03-12	2026-03-13	2026-03-11 17:02:42.423	2026-03-12 15:51:03.952	\N	1	1	\N	This is a test desc	\N
12	va9nt8ueg4qv26hgdcnort79	KDG	2026-03-12	2026-03-13	2026-03-11 17:02:42.423	2026-03-12 15:51:03.952	2026-03-12 15:51:04.822	1	1	\N	This is a test desc	\N
\.


--
-- Data for Name: shows_tags_lnk; Type: TABLE DATA; Schema: strapi; Owner: strapi_user
--

COPY strapi.shows_tags_lnk (id, show_id, tag_id, tag_ord) FROM stdin;
8	8	6	0
9	9	6	0
11	12	6	1
\.


--
-- Data for Name: strapi_ai_localization_jobs; Type: TABLE DATA; Schema: strapi; Owner: strapi_user
--

COPY strapi.strapi_ai_localization_jobs (id, content_type, related_document_id, source_locale, target_locales, status, created_at, updated_at) FROM stdin;
\.


--
-- Data for Name: strapi_ai_metadata_jobs; Type: TABLE DATA; Schema: strapi; Owner: strapi_user
--

COPY strapi.strapi_ai_metadata_jobs (id, status, created_at, completed_at) FROM stdin;
\.


--
-- Data for Name: strapi_api_token_permissions; Type: TABLE DATA; Schema: strapi; Owner: strapi_user
--

COPY strapi.strapi_api_token_permissions (id, document_id, action, created_at, updated_at, published_at, created_by_id, updated_by_id, locale) FROM stdin;
\.


--
-- Data for Name: strapi_api_token_permissions_token_lnk; Type: TABLE DATA; Schema: strapi; Owner: strapi_user
--

COPY strapi.strapi_api_token_permissions_token_lnk (id, api_token_permission_id, api_token_id, api_token_permission_ord) FROM stdin;
\.


--
-- Data for Name: strapi_api_tokens; Type: TABLE DATA; Schema: strapi; Owner: strapi_user
--

COPY strapi.strapi_api_tokens (id, document_id, name, description, type, access_key, encrypted_key, last_used_at, expires_at, lifespan, created_at, updated_at, published_at, created_by_id, updated_by_id, locale) FROM stdin;
1	hqi33m2bs7r4gjw6rqjq19ai	Read Only	A default API token with read-only permissions, only used for accessing resources	read-only	aea3e84a937c7794eabf38dbcca56b22230aec31874f41ac4648a04c5da87812931b8a5b168673a38b8f21d8e9cec51bcdbf842bd19e3e5ecec59b9f1a74d7eb	v1:ab13145554ce068e12ff93e8ee863e9c:d7fd9a7f9507383de91a3d89c8caf83f7cc46d6d859cdba93e76d50572e003b4ddc570cecf0d6948e235f9bd5fc9c7170f9bf0358e9894496053f26f5dd99ad631c94a218c8365af7a45b2fb4aa90ef502e49ef71b9ec1e52af8491a41994a79d5f444cf05e426211b2b1fa5bd7c4b1f6e67818e1aab9102ac1929ba6edc96517cd2d26568feca4bab5b33ad3a2f149e389d50b59060a04732e358813c1f97799e7471bde64869de90125b09b96557ea15bd80b0a899374b1eb7ce8ecaad78cc9332f4669d09f8288a77fc74e50492c9158cbb9fb51b3c0d9a3bf104b7c8e1c605b364cc3eb551cc1f5833060e4754956c7f863dfa02af58e7c88c4fafa647d2:0ea21e9f828f3a4d632302f9fa7d432b	\N	\N	\N	2026-02-25 01:27:29.65	2026-02-25 01:27:29.65	2026-02-25 01:27:29.651	\N	\N	\N
2	hkawytzludgtppmy4l33i86t	Full Access	A default API token with full access permissions, used for accessing or modifying resources	full-access	845f1c815cd30654c862014c9a125d72d4820b8ba28ca6b7bf28b067b098d8bdfd422a309cc058ec48b57424ad06f012cf4ae6bea68e89da540df5b1bf789b95	v1:cd2f05d029cf6ad68ac8cd844f10aa2a:d12603f0b23f94907d257a0456d6317ff889de8e7ea7bc2a1fc521ed560a7e64301f0ab706b42e74d91b38892a15ed88ed5f995f9c47d82f293615375ad17e2373578ccf5c55957c0d32ae625969e12437e9777196b1bcee2324115d4917dc2fb90a46742aba21d7118b9a1a5796ea227c1342fc4046bd4837943d39c5af38894c9222e5e653b80ade1d29902a605126c57ec6dcdc7a2ca9820ecdc7d1e72868f33888b9254c5a1e15f550c73196187fdc6301980f67b5acf127fe2b30a030005ae47bf37658f2905f944f21b7656287a6bce96002ccd9178bff944310c603ae3540ccfeb1ee6074d882afbcf06f9372c2c3942842f2ccb58865db295ab31df8:272881a131fb13884107a3629241b051	\N	\N	\N	2026-02-25 01:27:29.907	2026-03-04 21:27:38.414	2026-02-25 01:27:29.908	\N	\N	\N
3	aubf0a7cmn0rxwaadpnw8dbt	tracklist_items_token	This token is mainly used by Moderators to request to add new tracklists and tracklist items, so they have full control on thoses content types	custom	dde048637cfe950fc2313271b413f8022ba5d4873d8fe5ff92b7ac215e893b674f3fe61e2f312d52f07415bf3caebd6389b650e403433e03fb6fb51d069125ae	v1:d9c286af1f07c3f83dbaccb9bb1c4725:b22a502d3a3e7dd5c4372cbb872711158b25c351715ae219f032c0ce4ce3200edafdfb1d62b4cb9c0a21453a6c806c1f9ed41ef1d76408b468c891ff811bf0c7aab8659e30754837426980ab12aae9c4b2b51fbd8af4a74e0690c85d374d21d2de92cb1c44f203730065dd7cc012e09b3c858f377b7db3573bb1ddfd78ea6af142bd09fd894af6e38cf61f72411cd31150ee1b7d4c5e3c892c4d839528569a5e2bf01aa5c37cad7d120b028bacb3fbe1dfe293e3db7350c1112a13ce6845ca2902e29d6dba6567dedeef18add5794710df90604a15ab2edfbae21077f5b2f82538573c55a7b9083543148d947d1ea0be6a3472cd2552cdb1fe476900f6da9eb8:20851c5017bfa7d2e2b6c308ce587089	2026-03-13 14:50:16.928	\N	\N	2026-03-04 21:23:36.243	2026-03-13 14:50:16.93	2026-03-04 21:23:36.244	\N	\N	\N
\.


--
-- Data for Name: strapi_audit_logs; Type: TABLE DATA; Schema: strapi; Owner: strapi_user
--

COPY strapi.strapi_audit_logs (id, document_id, action, date, payload, created_at, updated_at, published_at, created_by_id, updated_by_id, locale) FROM stdin;
\.


--
-- Data for Name: strapi_audit_logs_user_lnk; Type: TABLE DATA; Schema: strapi; Owner: strapi_user
--

COPY strapi.strapi_audit_logs_user_lnk (id, audit_log_id, user_id) FROM stdin;
\.


--
-- Data for Name: strapi_core_store_settings; Type: TABLE DATA; Schema: strapi; Owner: strapi_user
--

COPY strapi.strapi_core_store_settings (id, key, value, type, environment, tag) FROM stdin;
1	strapi_unidirectional-join-table-repair-ran	true	boolean	\N	\N
3	plugin_content_manager_configuration_content_types::plugin::i18n.locale	{"settings":{"bulkable":true,"filterable":true,"searchable":true,"pageSize":10,"mainField":"name","defaultSortBy":"name","defaultSortOrder":"ASC"},"metadatas":{"id":{"edit":{},"list":{"label":"id","searchable":true,"sortable":true}},"name":{"edit":{"label":"name","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"name","searchable":true,"sortable":true}},"code":{"edit":{"label":"code","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"code","searchable":true,"sortable":true}},"createdAt":{"edit":{"label":"createdAt","description":"","placeholder":"","visible":false,"editable":true},"list":{"label":"createdAt","searchable":true,"sortable":true}},"updatedAt":{"edit":{"label":"updatedAt","description":"","placeholder":"","visible":false,"editable":true},"list":{"label":"updatedAt","searchable":true,"sortable":true}},"createdBy":{"edit":{"label":"createdBy","description":"","placeholder":"","visible":false,"editable":true,"mainField":"firstname"},"list":{"label":"createdBy","searchable":true,"sortable":true}},"updatedBy":{"edit":{"label":"updatedBy","description":"","placeholder":"","visible":false,"editable":true,"mainField":"firstname"},"list":{"label":"updatedBy","searchable":true,"sortable":true}},"documentId":{"edit":{},"list":{"label":"documentId","searchable":true,"sortable":true}}},"layouts":{"list":["id","name","code","createdAt"],"edit":[[{"name":"name","size":6},{"name":"code","size":6}]]},"uid":"plugin::i18n.locale"}	object	\N	\N
4	plugin_content_manager_configuration_content_types::plugin::content-releases.release	{"settings":{"bulkable":true,"filterable":true,"searchable":true,"pageSize":10,"mainField":"name","defaultSortBy":"name","defaultSortOrder":"ASC"},"metadatas":{"id":{"edit":{},"list":{"label":"id","searchable":true,"sortable":true}},"name":{"edit":{"label":"name","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"name","searchable":true,"sortable":true}},"releasedAt":{"edit":{"label":"releasedAt","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"releasedAt","searchable":true,"sortable":true}},"scheduledAt":{"edit":{"label":"scheduledAt","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"scheduledAt","searchable":true,"sortable":true}},"timezone":{"edit":{"label":"timezone","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"timezone","searchable":true,"sortable":true}},"status":{"edit":{"label":"status","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"status","searchable":true,"sortable":true}},"actions":{"edit":{"label":"actions","description":"","placeholder":"","visible":true,"editable":true,"mainField":"contentType"},"list":{"label":"actions","searchable":false,"sortable":false}},"createdAt":{"edit":{"label":"createdAt","description":"","placeholder":"","visible":false,"editable":true},"list":{"label":"createdAt","searchable":true,"sortable":true}},"updatedAt":{"edit":{"label":"updatedAt","description":"","placeholder":"","visible":false,"editable":true},"list":{"label":"updatedAt","searchable":true,"sortable":true}},"createdBy":{"edit":{"label":"createdBy","description":"","placeholder":"","visible":false,"editable":true,"mainField":"firstname"},"list":{"label":"createdBy","searchable":true,"sortable":true}},"updatedBy":{"edit":{"label":"updatedBy","description":"","placeholder":"","visible":false,"editable":true,"mainField":"firstname"},"list":{"label":"updatedBy","searchable":true,"sortable":true}},"documentId":{"edit":{},"list":{"label":"documentId","searchable":true,"sortable":true}}},"layouts":{"list":["id","name","releasedAt","scheduledAt"],"edit":[[{"name":"name","size":6},{"name":"releasedAt","size":6}],[{"name":"scheduledAt","size":6},{"name":"timezone","size":6}],[{"name":"status","size":6},{"name":"actions","size":6}]]},"uid":"plugin::content-releases.release"}	object	\N	\N
5	plugin_content_manager_configuration_content_types::plugin::upload.file	{"settings":{"bulkable":true,"filterable":true,"searchable":true,"pageSize":10,"mainField":"name","defaultSortBy":"name","defaultSortOrder":"ASC"},"metadatas":{"id":{"edit":{},"list":{"label":"id","searchable":true,"sortable":true}},"name":{"edit":{"label":"name","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"name","searchable":true,"sortable":true}},"alternativeText":{"edit":{"label":"alternativeText","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"alternativeText","searchable":true,"sortable":true}},"caption":{"edit":{"label":"caption","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"caption","searchable":true,"sortable":true}},"focalPoint":{"edit":{"label":"focalPoint","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"focalPoint","searchable":false,"sortable":false}},"width":{"edit":{"label":"width","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"width","searchable":true,"sortable":true}},"height":{"edit":{"label":"height","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"height","searchable":true,"sortable":true}},"formats":{"edit":{"label":"formats","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"formats","searchable":false,"sortable":false}},"hash":{"edit":{"label":"hash","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"hash","searchable":true,"sortable":true}},"ext":{"edit":{"label":"ext","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"ext","searchable":true,"sortable":true}},"mime":{"edit":{"label":"mime","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"mime","searchable":true,"sortable":true}},"size":{"edit":{"label":"size","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"size","searchable":true,"sortable":true}},"url":{"edit":{"label":"url","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"url","searchable":true,"sortable":true}},"previewUrl":{"edit":{"label":"previewUrl","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"previewUrl","searchable":true,"sortable":true}},"provider":{"edit":{"label":"provider","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"provider","searchable":true,"sortable":true}},"provider_metadata":{"edit":{"label":"provider_metadata","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"provider_metadata","searchable":false,"sortable":false}},"folder":{"edit":{"label":"folder","description":"","placeholder":"","visible":true,"editable":true,"mainField":"name"},"list":{"label":"folder","searchable":true,"sortable":true}},"folderPath":{"edit":{"label":"folderPath","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"folderPath","searchable":true,"sortable":true}},"createdAt":{"edit":{"label":"createdAt","description":"","placeholder":"","visible":false,"editable":true},"list":{"label":"createdAt","searchable":true,"sortable":true}},"updatedAt":{"edit":{"label":"updatedAt","description":"","placeholder":"","visible":false,"editable":true},"list":{"label":"updatedAt","searchable":true,"sortable":true}},"createdBy":{"edit":{"label":"createdBy","description":"","placeholder":"","visible":false,"editable":true,"mainField":"firstname"},"list":{"label":"createdBy","searchable":true,"sortable":true}},"updatedBy":{"edit":{"label":"updatedBy","description":"","placeholder":"","visible":false,"editable":true,"mainField":"firstname"},"list":{"label":"updatedBy","searchable":true,"sortable":true}},"documentId":{"edit":{},"list":{"label":"documentId","searchable":true,"sortable":true}}},"layouts":{"list":["id","name","alternativeText","caption"],"edit":[[{"name":"name","size":6},{"name":"alternativeText","size":6}],[{"name":"caption","size":6}],[{"name":"focalPoint","size":12}],[{"name":"width","size":4},{"name":"height","size":4}],[{"name":"formats","size":12}],[{"name":"hash","size":6},{"name":"ext","size":6}],[{"name":"mime","size":6},{"name":"size","size":4}],[{"name":"url","size":6},{"name":"previewUrl","size":6}],[{"name":"provider","size":6}],[{"name":"provider_metadata","size":12}],[{"name":"folder","size":6},{"name":"folderPath","size":6}]]},"uid":"plugin::upload.file"}	object	\N	\N
6	plugin_content_manager_configuration_content_types::plugin::review-workflows.workflow	{"settings":{"bulkable":true,"filterable":true,"searchable":true,"pageSize":10,"mainField":"name","defaultSortBy":"name","defaultSortOrder":"ASC"},"metadatas":{"id":{"edit":{},"list":{"label":"id","searchable":true,"sortable":true}},"name":{"edit":{"label":"name","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"name","searchable":true,"sortable":true}},"stages":{"edit":{"label":"stages","description":"","placeholder":"","visible":true,"editable":true,"mainField":"name"},"list":{"label":"stages","searchable":false,"sortable":false}},"stageRequiredToPublish":{"edit":{"label":"stageRequiredToPublish","description":"","placeholder":"","visible":true,"editable":true,"mainField":"name"},"list":{"label":"stageRequiredToPublish","searchable":true,"sortable":true}},"contentTypes":{"edit":{"label":"contentTypes","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"contentTypes","searchable":false,"sortable":false}},"createdAt":{"edit":{"label":"createdAt","description":"","placeholder":"","visible":false,"editable":true},"list":{"label":"createdAt","searchable":true,"sortable":true}},"updatedAt":{"edit":{"label":"updatedAt","description":"","placeholder":"","visible":false,"editable":true},"list":{"label":"updatedAt","searchable":true,"sortable":true}},"createdBy":{"edit":{"label":"createdBy","description":"","placeholder":"","visible":false,"editable":true,"mainField":"firstname"},"list":{"label":"createdBy","searchable":true,"sortable":true}},"updatedBy":{"edit":{"label":"updatedBy","description":"","placeholder":"","visible":false,"editable":true,"mainField":"firstname"},"list":{"label":"updatedBy","searchable":true,"sortable":true}},"documentId":{"edit":{},"list":{"label":"documentId","searchable":true,"sortable":true}}},"layouts":{"list":["id","name","stages","stageRequiredToPublish"],"edit":[[{"name":"name","size":6},{"name":"stages","size":6}],[{"name":"stageRequiredToPublish","size":6}],[{"name":"contentTypes","size":12}]]},"uid":"plugin::review-workflows.workflow"}	object	\N	\N
7	plugin_content_manager_configuration_content_types::plugin::upload.folder	{"settings":{"bulkable":true,"filterable":true,"searchable":true,"pageSize":10,"mainField":"name","defaultSortBy":"name","defaultSortOrder":"ASC"},"metadatas":{"id":{"edit":{},"list":{"label":"id","searchable":true,"sortable":true}},"name":{"edit":{"label":"name","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"name","searchable":true,"sortable":true}},"pathId":{"edit":{"label":"pathId","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"pathId","searchable":true,"sortable":true}},"parent":{"edit":{"label":"parent","description":"","placeholder":"","visible":true,"editable":true,"mainField":"name"},"list":{"label":"parent","searchable":true,"sortable":true}},"children":{"edit":{"label":"children","description":"","placeholder":"","visible":true,"editable":true,"mainField":"name"},"list":{"label":"children","searchable":false,"sortable":false}},"files":{"edit":{"label":"files","description":"","placeholder":"","visible":true,"editable":true,"mainField":"name"},"list":{"label":"files","searchable":false,"sortable":false}},"path":{"edit":{"label":"path","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"path","searchable":true,"sortable":true}},"createdAt":{"edit":{"label":"createdAt","description":"","placeholder":"","visible":false,"editable":true},"list":{"label":"createdAt","searchable":true,"sortable":true}},"updatedAt":{"edit":{"label":"updatedAt","description":"","placeholder":"","visible":false,"editable":true},"list":{"label":"updatedAt","searchable":true,"sortable":true}},"createdBy":{"edit":{"label":"createdBy","description":"","placeholder":"","visible":false,"editable":true,"mainField":"firstname"},"list":{"label":"createdBy","searchable":true,"sortable":true}},"updatedBy":{"edit":{"label":"updatedBy","description":"","placeholder":"","visible":false,"editable":true,"mainField":"firstname"},"list":{"label":"updatedBy","searchable":true,"sortable":true}},"documentId":{"edit":{},"list":{"label":"documentId","searchable":true,"sortable":true}}},"layouts":{"list":["id","name","pathId","parent"],"edit":[[{"name":"name","size":6},{"name":"pathId","size":4}],[{"name":"parent","size":6},{"name":"children","size":6}],[{"name":"files","size":6},{"name":"path","size":6}]]},"uid":"plugin::upload.folder"}	object	\N	\N
8	plugin_content_manager_configuration_content_types::plugin::content-releases.release-action	{"settings":{"bulkable":true,"filterable":true,"searchable":true,"pageSize":10,"mainField":"contentType","defaultSortBy":"contentType","defaultSortOrder":"ASC"},"metadatas":{"id":{"edit":{},"list":{"label":"id","searchable":true,"sortable":true}},"type":{"edit":{"label":"type","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"type","searchable":true,"sortable":true}},"contentType":{"edit":{"label":"contentType","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"contentType","searchable":true,"sortable":true}},"entryDocumentId":{"edit":{"label":"entryDocumentId","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"entryDocumentId","searchable":true,"sortable":true}},"release":{"edit":{"label":"release","description":"","placeholder":"","visible":true,"editable":true,"mainField":"name"},"list":{"label":"release","searchable":true,"sortable":true}},"isEntryValid":{"edit":{"label":"isEntryValid","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"isEntryValid","searchable":true,"sortable":true}},"createdAt":{"edit":{"label":"createdAt","description":"","placeholder":"","visible":false,"editable":true},"list":{"label":"createdAt","searchable":true,"sortable":true}},"updatedAt":{"edit":{"label":"updatedAt","description":"","placeholder":"","visible":false,"editable":true},"list":{"label":"updatedAt","searchable":true,"sortable":true}},"createdBy":{"edit":{"label":"createdBy","description":"","placeholder":"","visible":false,"editable":true,"mainField":"firstname"},"list":{"label":"createdBy","searchable":true,"sortable":true}},"updatedBy":{"edit":{"label":"updatedBy","description":"","placeholder":"","visible":false,"editable":true,"mainField":"firstname"},"list":{"label":"updatedBy","searchable":true,"sortable":true}},"documentId":{"edit":{},"list":{"label":"documentId","searchable":true,"sortable":true}}},"layouts":{"list":["id","type","contentType","entryDocumentId"],"edit":[[{"name":"type","size":6},{"name":"contentType","size":6}],[{"name":"entryDocumentId","size":6},{"name":"release","size":6}],[{"name":"isEntryValid","size":4}]]},"uid":"plugin::content-releases.release-action"}	object	\N	\N
9	plugin_content_manager_configuration_content_types::plugin::users-permissions.permission	{"settings":{"bulkable":true,"filterable":true,"searchable":true,"pageSize":10,"mainField":"action","defaultSortBy":"action","defaultSortOrder":"ASC"},"metadatas":{"id":{"edit":{},"list":{"label":"id","searchable":true,"sortable":true}},"action":{"edit":{"label":"action","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"action","searchable":true,"sortable":true}},"role":{"edit":{"label":"role","description":"","placeholder":"","visible":true,"editable":true,"mainField":"name"},"list":{"label":"role","searchable":true,"sortable":true}},"createdAt":{"edit":{"label":"createdAt","description":"","placeholder":"","visible":false,"editable":true},"list":{"label":"createdAt","searchable":true,"sortable":true}},"updatedAt":{"edit":{"label":"updatedAt","description":"","placeholder":"","visible":false,"editable":true},"list":{"label":"updatedAt","searchable":true,"sortable":true}},"createdBy":{"edit":{"label":"createdBy","description":"","placeholder":"","visible":false,"editable":true,"mainField":"firstname"},"list":{"label":"createdBy","searchable":true,"sortable":true}},"updatedBy":{"edit":{"label":"updatedBy","description":"","placeholder":"","visible":false,"editable":true,"mainField":"firstname"},"list":{"label":"updatedBy","searchable":true,"sortable":true}},"documentId":{"edit":{},"list":{"label":"documentId","searchable":true,"sortable":true}}},"layouts":{"list":["id","action","role","createdAt"],"edit":[[{"name":"action","size":6},{"name":"role","size":6}]]},"uid":"plugin::users-permissions.permission"}	object	\N	\N
10	plugin_content_manager_configuration_content_types::plugin::review-workflows.workflow-stage	{"settings":{"bulkable":true,"filterable":true,"searchable":true,"pageSize":10,"mainField":"name","defaultSortBy":"name","defaultSortOrder":"ASC"},"metadatas":{"id":{"edit":{},"list":{"label":"id","searchable":true,"sortable":true}},"name":{"edit":{"label":"name","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"name","searchable":true,"sortable":true}},"color":{"edit":{"label":"color","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"color","searchable":true,"sortable":true}},"workflow":{"edit":{"label":"workflow","description":"","placeholder":"","visible":true,"editable":true,"mainField":"name"},"list":{"label":"workflow","searchable":true,"sortable":true}},"permissions":{"edit":{"label":"permissions","description":"","placeholder":"","visible":true,"editable":true,"mainField":"action"},"list":{"label":"permissions","searchable":false,"sortable":false}},"createdAt":{"edit":{"label":"createdAt","description":"","placeholder":"","visible":false,"editable":true},"list":{"label":"createdAt","searchable":true,"sortable":true}},"updatedAt":{"edit":{"label":"updatedAt","description":"","placeholder":"","visible":false,"editable":true},"list":{"label":"updatedAt","searchable":true,"sortable":true}},"createdBy":{"edit":{"label":"createdBy","description":"","placeholder":"","visible":false,"editable":true,"mainField":"firstname"},"list":{"label":"createdBy","searchable":true,"sortable":true}},"updatedBy":{"edit":{"label":"updatedBy","description":"","placeholder":"","visible":false,"editable":true,"mainField":"firstname"},"list":{"label":"updatedBy","searchable":true,"sortable":true}},"documentId":{"edit":{},"list":{"label":"documentId","searchable":true,"sortable":true}}},"layouts":{"list":["id","name","color","workflow"],"edit":[[{"name":"name","size":6},{"name":"color","size":6}],[{"name":"workflow","size":6},{"name":"permissions","size":6}]]},"uid":"plugin::review-workflows.workflow-stage"}	object	\N	\N
2	strapi_content_types_schema	{"plugin::upload.file":{"collectionName":"files","info":{"singularName":"file","pluralName":"files","displayName":"File","description":""},"options":{"draftAndPublish":false},"pluginOptions":{"content-manager":{"visible":false},"content-type-builder":{"visible":false}},"attributes":{"name":{"type":"string","configurable":false,"required":true},"alternativeText":{"type":"text","configurable":false},"caption":{"type":"text","configurable":false},"focalPoint":{"type":"json","configurable":false},"width":{"type":"integer","configurable":false},"height":{"type":"integer","configurable":false},"formats":{"type":"json","configurable":false},"hash":{"type":"string","configurable":false,"required":true},"ext":{"type":"string","configurable":false},"mime":{"type":"string","configurable":false,"required":true},"size":{"type":"decimal","configurable":false,"required":true},"url":{"type":"text","configurable":false,"required":true},"previewUrl":{"type":"text","configurable":false},"provider":{"type":"string","configurable":false,"required":true},"provider_metadata":{"type":"json","configurable":false},"related":{"type":"relation","relation":"morphToMany","configurable":false},"folder":{"type":"relation","relation":"manyToOne","target":"plugin::upload.folder","inversedBy":"files","private":true},"folderPath":{"type":"string","minLength":1,"required":true,"private":true,"searchable":false},"createdAt":{"type":"datetime"},"updatedAt":{"type":"datetime"},"publishedAt":{"type":"datetime","configurable":false,"writable":true,"visible":true},"createdBy":{"type":"relation","relation":"oneToOne","target":"admin::user","configurable":false,"writable":false,"visible":false,"useJoinTable":false,"private":true},"updatedBy":{"type":"relation","relation":"oneToOne","target":"admin::user","configurable":false,"writable":false,"visible":false,"useJoinTable":false,"private":true},"locale":{"writable":true,"private":true,"configurable":false,"visible":false,"type":"string"},"localizations":{"type":"relation","relation":"oneToMany","target":"plugin::upload.file","writable":false,"private":true,"configurable":false,"visible":false,"unstable_virtual":true,"joinColumn":{"name":"document_id","referencedColumn":"document_id","referencedTable":"files"}}},"indexes":[{"name":"upload_files_folder_path_index","columns":["folder_path"],"type":null},{"name":"upload_files_created_at_index","columns":["created_at"],"type":null},{"name":"upload_files_updated_at_index","columns":["updated_at"],"type":null},{"name":"upload_files_name_index","columns":["name"],"type":null},{"name":"upload_files_size_index","columns":["size"],"type":null},{"name":"upload_files_ext_index","columns":["ext"],"type":null}],"plugin":"upload","globalId":"UploadFile","uid":"plugin::upload.file","modelType":"contentType","kind":"collectionType","__schema__":{"collectionName":"files","info":{"singularName":"file","pluralName":"files","displayName":"File","description":""},"options":{},"pluginOptions":{"content-manager":{"visible":false},"content-type-builder":{"visible":false}},"attributes":{"name":{"type":"string","configurable":false,"required":true},"alternativeText":{"type":"text","configurable":false},"caption":{"type":"text","configurable":false},"focalPoint":{"type":"json","configurable":false},"width":{"type":"integer","configurable":false},"height":{"type":"integer","configurable":false},"formats":{"type":"json","configurable":false},"hash":{"type":"string","configurable":false,"required":true},"ext":{"type":"string","configurable":false},"mime":{"type":"string","configurable":false,"required":true},"size":{"type":"decimal","configurable":false,"required":true},"url":{"type":"text","configurable":false,"required":true},"previewUrl":{"type":"text","configurable":false},"provider":{"type":"string","configurable":false,"required":true},"provider_metadata":{"type":"json","configurable":false},"related":{"type":"relation","relation":"morphToMany","configurable":false},"folder":{"type":"relation","relation":"manyToOne","target":"plugin::upload.folder","inversedBy":"files","private":true},"folderPath":{"type":"string","minLength":1,"required":true,"private":true,"searchable":false}},"kind":"collectionType"},"modelName":"file"},"plugin::upload.folder":{"collectionName":"upload_folders","info":{"singularName":"folder","pluralName":"folders","displayName":"Folder"},"options":{"draftAndPublish":false},"pluginOptions":{"content-manager":{"visible":false},"content-type-builder":{"visible":false}},"attributes":{"name":{"type":"string","minLength":1,"required":true},"pathId":{"type":"integer","unique":true,"required":true},"parent":{"type":"relation","relation":"manyToOne","target":"plugin::upload.folder","inversedBy":"children"},"children":{"type":"relation","relation":"oneToMany","target":"plugin::upload.folder","mappedBy":"parent"},"files":{"type":"relation","relation":"oneToMany","target":"plugin::upload.file","mappedBy":"folder"},"path":{"type":"string","minLength":1,"required":true},"createdAt":{"type":"datetime"},"updatedAt":{"type":"datetime"},"publishedAt":{"type":"datetime","configurable":false,"writable":true,"visible":true},"createdBy":{"type":"relation","relation":"oneToOne","target":"admin::user","configurable":false,"writable":false,"visible":false,"useJoinTable":false,"private":true},"updatedBy":{"type":"relation","relation":"oneToOne","target":"admin::user","configurable":false,"writable":false,"visible":false,"useJoinTable":false,"private":true},"locale":{"writable":true,"private":true,"configurable":false,"visible":false,"type":"string"},"localizations":{"type":"relation","relation":"oneToMany","target":"plugin::upload.folder","writable":false,"private":true,"configurable":false,"visible":false,"unstable_virtual":true,"joinColumn":{"name":"document_id","referencedColumn":"document_id","referencedTable":"upload_folders"}}},"indexes":[{"name":"upload_folders_path_id_index","columns":["path_id"],"type":"unique"},{"name":"upload_folders_path_index","columns":["path"],"type":"unique"}],"plugin":"upload","globalId":"UploadFolder","uid":"plugin::upload.folder","modelType":"contentType","kind":"collectionType","__schema__":{"collectionName":"upload_folders","info":{"singularName":"folder","pluralName":"folders","displayName":"Folder"},"options":{},"pluginOptions":{"content-manager":{"visible":false},"content-type-builder":{"visible":false}},"attributes":{"name":{"type":"string","minLength":1,"required":true},"pathId":{"type":"integer","unique":true,"required":true},"parent":{"type":"relation","relation":"manyToOne","target":"plugin::upload.folder","inversedBy":"children"},"children":{"type":"relation","relation":"oneToMany","target":"plugin::upload.folder","mappedBy":"parent"},"files":{"type":"relation","relation":"oneToMany","target":"plugin::upload.file","mappedBy":"folder"},"path":{"type":"string","minLength":1,"required":true}},"kind":"collectionType"},"modelName":"folder"},"plugin::i18n.locale":{"info":{"singularName":"locale","pluralName":"locales","collectionName":"locales","displayName":"Locale","description":""},"options":{"draftAndPublish":false},"pluginOptions":{"content-manager":{"visible":false},"content-type-builder":{"visible":false}},"attributes":{"name":{"type":"string","min":1,"max":50,"configurable":false},"code":{"type":"string","unique":true,"configurable":false},"createdAt":{"type":"datetime"},"updatedAt":{"type":"datetime"},"publishedAt":{"type":"datetime","configurable":false,"writable":true,"visible":true},"createdBy":{"type":"relation","relation":"oneToOne","target":"admin::user","configurable":false,"writable":false,"visible":false,"useJoinTable":false,"private":true},"updatedBy":{"type":"relation","relation":"oneToOne","target":"admin::user","configurable":false,"writable":false,"visible":false,"useJoinTable":false,"private":true},"locale":{"writable":true,"private":true,"configurable":false,"visible":false,"type":"string"},"localizations":{"type":"relation","relation":"oneToMany","target":"plugin::i18n.locale","writable":false,"private":true,"configurable":false,"visible":false,"unstable_virtual":true,"joinColumn":{"name":"document_id","referencedColumn":"document_id","referencedTable":"i18n_locale"}}},"plugin":"i18n","collectionName":"i18n_locale","globalId":"I18NLocale","uid":"plugin::i18n.locale","modelType":"contentType","kind":"collectionType","__schema__":{"collectionName":"i18n_locale","info":{"singularName":"locale","pluralName":"locales","collectionName":"locales","displayName":"Locale","description":""},"options":{},"pluginOptions":{"content-manager":{"visible":false},"content-type-builder":{"visible":false}},"attributes":{"name":{"type":"string","min":1,"max":50,"configurable":false},"code":{"type":"string","unique":true,"configurable":false}},"kind":"collectionType"},"modelName":"locale"},"plugin::content-releases.release":{"collectionName":"strapi_releases","info":{"singularName":"release","pluralName":"releases","displayName":"Release"},"options":{"draftAndPublish":false},"pluginOptions":{"content-manager":{"visible":false},"content-type-builder":{"visible":false}},"attributes":{"name":{"type":"string","required":true},"releasedAt":{"type":"datetime"},"scheduledAt":{"type":"datetime"},"timezone":{"type":"string"},"status":{"type":"enumeration","enum":["ready","blocked","failed","done","empty"],"required":true},"actions":{"type":"relation","relation":"oneToMany","target":"plugin::content-releases.release-action","mappedBy":"release"},"createdAt":{"type":"datetime"},"updatedAt":{"type":"datetime"},"publishedAt":{"type":"datetime","configurable":false,"writable":true,"visible":true},"createdBy":{"type":"relation","relation":"oneToOne","target":"admin::user","configurable":false,"writable":false,"visible":false,"useJoinTable":false,"private":true},"updatedBy":{"type":"relation","relation":"oneToOne","target":"admin::user","configurable":false,"writable":false,"visible":false,"useJoinTable":false,"private":true},"locale":{"writable":true,"private":true,"configurable":false,"visible":false,"type":"string"},"localizations":{"type":"relation","relation":"oneToMany","target":"plugin::content-releases.release","writable":false,"private":true,"configurable":false,"visible":false,"unstable_virtual":true,"joinColumn":{"name":"document_id","referencedColumn":"document_id","referencedTable":"strapi_releases"}}},"plugin":"content-releases","globalId":"ContentReleasesRelease","uid":"plugin::content-releases.release","modelType":"contentType","kind":"collectionType","__schema__":{"collectionName":"strapi_releases","info":{"singularName":"release","pluralName":"releases","displayName":"Release"},"options":{"draftAndPublish":false},"pluginOptions":{"content-manager":{"visible":false},"content-type-builder":{"visible":false}},"attributes":{"name":{"type":"string","required":true},"releasedAt":{"type":"datetime"},"scheduledAt":{"type":"datetime"},"timezone":{"type":"string"},"status":{"type":"enumeration","enum":["ready","blocked","failed","done","empty"],"required":true},"actions":{"type":"relation","relation":"oneToMany","target":"plugin::content-releases.release-action","mappedBy":"release"}},"kind":"collectionType"},"modelName":"release"},"plugin::content-releases.release-action":{"collectionName":"strapi_release_actions","info":{"singularName":"release-action","pluralName":"release-actions","displayName":"Release Action"},"options":{"draftAndPublish":false},"pluginOptions":{"content-manager":{"visible":false},"content-type-builder":{"visible":false}},"attributes":{"type":{"type":"enumeration","enum":["publish","unpublish"],"required":true},"contentType":{"type":"string","required":true},"entryDocumentId":{"type":"string"},"locale":{"writable":true,"private":true,"configurable":false,"visible":false,"type":"string"},"release":{"type":"relation","relation":"manyToOne","target":"plugin::content-releases.release","inversedBy":"actions"},"isEntryValid":{"type":"boolean"},"createdAt":{"type":"datetime"},"updatedAt":{"type":"datetime"},"publishedAt":{"type":"datetime","configurable":false,"writable":true,"visible":true},"createdBy":{"type":"relation","relation":"oneToOne","target":"admin::user","configurable":false,"writable":false,"visible":false,"useJoinTable":false,"private":true},"updatedBy":{"type":"relation","relation":"oneToOne","target":"admin::user","configurable":false,"writable":false,"visible":false,"useJoinTable":false,"private":true},"localizations":{"type":"relation","relation":"oneToMany","target":"plugin::content-releases.release-action","writable":false,"private":true,"configurable":false,"visible":false,"unstable_virtual":true,"joinColumn":{"name":"document_id","referencedColumn":"document_id","referencedTable":"strapi_release_actions"}}},"plugin":"content-releases","globalId":"ContentReleasesReleaseAction","uid":"plugin::content-releases.release-action","modelType":"contentType","kind":"collectionType","__schema__":{"collectionName":"strapi_release_actions","info":{"singularName":"release-action","pluralName":"release-actions","displayName":"Release Action"},"options":{"draftAndPublish":false},"pluginOptions":{"content-manager":{"visible":false},"content-type-builder":{"visible":false}},"attributes":{"type":{"type":"enumeration","enum":["publish","unpublish"],"required":true},"contentType":{"type":"string","required":true},"entryDocumentId":{"type":"string"},"locale":{"type":"string"},"release":{"type":"relation","relation":"manyToOne","target":"plugin::content-releases.release","inversedBy":"actions"},"isEntryValid":{"type":"boolean"}},"kind":"collectionType"},"modelName":"release-action"},"plugin::review-workflows.workflow":{"collectionName":"strapi_workflows","info":{"name":"Workflow","description":"","singularName":"workflow","pluralName":"workflows","displayName":"Workflow"},"options":{"draftAndPublish":false},"pluginOptions":{"content-manager":{"visible":false},"content-type-builder":{"visible":false}},"attributes":{"name":{"type":"string","required":true,"unique":true},"stages":{"type":"relation","target":"plugin::review-workflows.workflow-stage","relation":"oneToMany","mappedBy":"workflow"},"stageRequiredToPublish":{"type":"relation","target":"plugin::review-workflows.workflow-stage","relation":"oneToOne","required":false},"contentTypes":{"type":"json","required":true,"default":"[]"},"createdAt":{"type":"datetime"},"updatedAt":{"type":"datetime"},"publishedAt":{"type":"datetime","configurable":false,"writable":true,"visible":true},"createdBy":{"type":"relation","relation":"oneToOne","target":"admin::user","configurable":false,"writable":false,"visible":false,"useJoinTable":false,"private":true},"updatedBy":{"type":"relation","relation":"oneToOne","target":"admin::user","configurable":false,"writable":false,"visible":false,"useJoinTable":false,"private":true},"locale":{"writable":true,"private":true,"configurable":false,"visible":false,"type":"string"},"localizations":{"type":"relation","relation":"oneToMany","target":"plugin::review-workflows.workflow","writable":false,"private":true,"configurable":false,"visible":false,"unstable_virtual":true,"joinColumn":{"name":"document_id","referencedColumn":"document_id","referencedTable":"strapi_workflows"}}},"plugin":"review-workflows","globalId":"ReviewWorkflowsWorkflow","uid":"plugin::review-workflows.workflow","modelType":"contentType","kind":"collectionType","__schema__":{"collectionName":"strapi_workflows","info":{"name":"Workflow","description":"","singularName":"workflow","pluralName":"workflows","displayName":"Workflow"},"options":{},"pluginOptions":{"content-manager":{"visible":false},"content-type-builder":{"visible":false}},"attributes":{"name":{"type":"string","required":true,"unique":true},"stages":{"type":"relation","target":"plugin::review-workflows.workflow-stage","relation":"oneToMany","mappedBy":"workflow"},"stageRequiredToPublish":{"type":"relation","target":"plugin::review-workflows.workflow-stage","relation":"oneToOne","required":false},"contentTypes":{"type":"json","required":true,"default":"[]"}},"kind":"collectionType"},"modelName":"workflow"},"plugin::review-workflows.workflow-stage":{"collectionName":"strapi_workflows_stages","info":{"name":"Workflow Stage","description":"","singularName":"workflow-stage","pluralName":"workflow-stages","displayName":"Stages"},"options":{"version":"1.1.0","draftAndPublish":false},"pluginOptions":{"content-manager":{"visible":false},"content-type-builder":{"visible":false}},"attributes":{"name":{"type":"string","configurable":false},"color":{"type":"string","configurable":false,"default":"#4945FF"},"workflow":{"type":"relation","target":"plugin::review-workflows.workflow","relation":"manyToOne","inversedBy":"stages","configurable":false},"permissions":{"type":"relation","target":"admin::permission","relation":"manyToMany","configurable":false},"createdAt":{"type":"datetime"},"updatedAt":{"type":"datetime"},"publishedAt":{"type":"datetime","configurable":false,"writable":true,"visible":true},"createdBy":{"type":"relation","relation":"oneToOne","target":"admin::user","configurable":false,"writable":false,"visible":false,"useJoinTable":false,"private":true},"updatedBy":{"type":"relation","relation":"oneToOne","target":"admin::user","configurable":false,"writable":false,"visible":false,"useJoinTable":false,"private":true},"locale":{"writable":true,"private":true,"configurable":false,"visible":false,"type":"string"},"localizations":{"type":"relation","relation":"oneToMany","target":"plugin::review-workflows.workflow-stage","writable":false,"private":true,"configurable":false,"visible":false,"unstable_virtual":true,"joinColumn":{"name":"document_id","referencedColumn":"document_id","referencedTable":"strapi_workflows_stages"}}},"plugin":"review-workflows","globalId":"ReviewWorkflowsWorkflowStage","uid":"plugin::review-workflows.workflow-stage","modelType":"contentType","kind":"collectionType","__schema__":{"collectionName":"strapi_workflows_stages","info":{"name":"Workflow Stage","description":"","singularName":"workflow-stage","pluralName":"workflow-stages","displayName":"Stages"},"options":{"version":"1.1.0"},"pluginOptions":{"content-manager":{"visible":false},"content-type-builder":{"visible":false}},"attributes":{"name":{"type":"string","configurable":false},"color":{"type":"string","configurable":false,"default":"#4945FF"},"workflow":{"type":"relation","target":"plugin::review-workflows.workflow","relation":"manyToOne","inversedBy":"stages","configurable":false},"permissions":{"type":"relation","target":"admin::permission","relation":"manyToMany","configurable":false}},"kind":"collectionType"},"modelName":"workflow-stage"},"plugin::users-permissions.permission":{"collectionName":"up_permissions","info":{"name":"permission","description":"","singularName":"permission","pluralName":"permissions","displayName":"Permission"},"pluginOptions":{"content-manager":{"visible":false},"content-type-builder":{"visible":false}},"attributes":{"action":{"type":"string","required":true,"configurable":false},"role":{"type":"relation","relation":"manyToOne","target":"plugin::users-permissions.role","inversedBy":"permissions","configurable":false},"createdAt":{"type":"datetime"},"updatedAt":{"type":"datetime"},"publishedAt":{"type":"datetime","configurable":false,"writable":true,"visible":true},"createdBy":{"type":"relation","relation":"oneToOne","target":"admin::user","configurable":false,"writable":false,"visible":false,"useJoinTable":false,"private":true},"updatedBy":{"type":"relation","relation":"oneToOne","target":"admin::user","configurable":false,"writable":false,"visible":false,"useJoinTable":false,"private":true},"locale":{"writable":true,"private":true,"configurable":false,"visible":false,"type":"string"},"localizations":{"type":"relation","relation":"oneToMany","target":"plugin::users-permissions.permission","writable":false,"private":true,"configurable":false,"visible":false,"unstable_virtual":true,"joinColumn":{"name":"document_id","referencedColumn":"document_id","referencedTable":"up_permissions"}}},"plugin":"users-permissions","globalId":"UsersPermissionsPermission","uid":"plugin::users-permissions.permission","modelType":"contentType","kind":"collectionType","__schema__":{"collectionName":"up_permissions","info":{"name":"permission","description":"","singularName":"permission","pluralName":"permissions","displayName":"Permission"},"pluginOptions":{"content-manager":{"visible":false},"content-type-builder":{"visible":false}},"attributes":{"action":{"type":"string","required":true,"configurable":false},"role":{"type":"relation","relation":"manyToOne","target":"plugin::users-permissions.role","inversedBy":"permissions","configurable":false}},"kind":"collectionType"},"modelName":"permission","options":{"draftAndPublish":false}},"plugin::users-permissions.role":{"collectionName":"up_roles","info":{"name":"role","description":"","singularName":"role","pluralName":"roles","displayName":"Role"},"pluginOptions":{"content-manager":{"visible":false},"content-type-builder":{"visible":false}},"attributes":{"name":{"type":"string","minLength":3,"required":true,"configurable":false},"description":{"type":"string","configurable":false},"type":{"type":"string","unique":true,"configurable":false},"permissions":{"type":"relation","relation":"oneToMany","target":"plugin::users-permissions.permission","mappedBy":"role","configurable":false},"users":{"type":"relation","relation":"oneToMany","target":"plugin::users-permissions.user","mappedBy":"role","configurable":false},"createdAt":{"type":"datetime"},"updatedAt":{"type":"datetime"},"publishedAt":{"type":"datetime","configurable":false,"writable":true,"visible":true},"createdBy":{"type":"relation","relation":"oneToOne","target":"admin::user","configurable":false,"writable":false,"visible":false,"useJoinTable":false,"private":true},"updatedBy":{"type":"relation","relation":"oneToOne","target":"admin::user","configurable":false,"writable":false,"visible":false,"useJoinTable":false,"private":true},"locale":{"writable":true,"private":true,"configurable":false,"visible":false,"type":"string"},"localizations":{"type":"relation","relation":"oneToMany","target":"plugin::users-permissions.role","writable":false,"private":true,"configurable":false,"visible":false,"unstable_virtual":true,"joinColumn":{"name":"document_id","referencedColumn":"document_id","referencedTable":"up_roles"}}},"plugin":"users-permissions","globalId":"UsersPermissionsRole","uid":"plugin::users-permissions.role","modelType":"contentType","kind":"collectionType","__schema__":{"collectionName":"up_roles","info":{"name":"role","description":"","singularName":"role","pluralName":"roles","displayName":"Role"},"pluginOptions":{"content-manager":{"visible":false},"content-type-builder":{"visible":false}},"attributes":{"name":{"type":"string","minLength":3,"required":true,"configurable":false},"description":{"type":"string","configurable":false},"type":{"type":"string","unique":true,"configurable":false},"permissions":{"type":"relation","relation":"oneToMany","target":"plugin::users-permissions.permission","mappedBy":"role","configurable":false},"users":{"type":"relation","relation":"oneToMany","target":"plugin::users-permissions.user","mappedBy":"role","configurable":false}},"kind":"collectionType"},"modelName":"role","options":{"draftAndPublish":false}},"plugin::users-permissions.user":{"collectionName":"up_users","info":{"name":"user","description":"","singularName":"user","pluralName":"users","displayName":"User"},"options":{"draftAndPublish":false},"attributes":{"username":{"type":"string","minLength":3,"unique":true,"configurable":false,"required":true},"email":{"type":"email","minLength":6,"configurable":false,"required":true},"provider":{"type":"string","configurable":false},"password":{"type":"password","minLength":6,"configurable":false,"private":true,"searchable":false},"resetPasswordToken":{"type":"string","configurable":false,"private":true,"searchable":false},"confirmationToken":{"type":"string","configurable":false,"private":true,"searchable":false},"confirmed":{"type":"boolean","default":false,"configurable":false},"blocked":{"type":"boolean","default":false,"configurable":false},"role":{"type":"relation","relation":"manyToOne","target":"plugin::users-permissions.role","inversedBy":"users","configurable":false},"first_name":{"type":"string","required":true},"last_name":{"type":"string","required":true},"phone_number":{"type":"string","required":true},"userStatus":{"type":"enumeration","default":"inactive","enum":["inactive","active","past_due","canceled"]},"createdAt":{"type":"datetime"},"updatedAt":{"type":"datetime"},"publishedAt":{"type":"datetime","configurable":false,"writable":true,"visible":true},"createdBy":{"type":"relation","relation":"oneToOne","target":"admin::user","configurable":false,"writable":false,"visible":false,"useJoinTable":false,"private":true},"updatedBy":{"type":"relation","relation":"oneToOne","target":"admin::user","configurable":false,"writable":false,"visible":false,"useJoinTable":false,"private":true},"locale":{"writable":true,"private":true,"configurable":false,"visible":false,"type":"string"},"localizations":{"type":"relation","relation":"oneToMany","target":"plugin::users-permissions.user","writable":false,"private":true,"configurable":false,"visible":false,"unstable_virtual":true,"joinColumn":{"name":"document_id","referencedColumn":"document_id","referencedTable":"up_users"}}},"config":{"attributes":{"resetPasswordToken":{"hidden":true},"confirmationToken":{"hidden":true},"provider":{"hidden":true}}},"plugin":"users-permissions","globalId":"UsersPermissionsUser","kind":"collectionType","pluginOptions":{},"__filename__":"schema.json","uid":"plugin::users-permissions.user","modelType":"contentType","__schema__":{"collectionName":"up_users","info":{"name":"user","description":"","singularName":"user","pluralName":"users","displayName":"User"},"options":{"draftAndPublish":false},"pluginOptions":{},"attributes":{"username":{"type":"string","minLength":3,"unique":true,"configurable":false,"required":true},"email":{"type":"email","minLength":6,"configurable":false,"required":true},"provider":{"type":"string","configurable":false},"password":{"type":"password","minLength":6,"configurable":false,"private":true,"searchable":false},"resetPasswordToken":{"type":"string","configurable":false,"private":true,"searchable":false},"confirmationToken":{"type":"string","configurable":false,"private":true,"searchable":false},"confirmed":{"type":"boolean","default":false,"configurable":false},"blocked":{"type":"boolean","default":false,"configurable":false},"role":{"type":"relation","relation":"manyToOne","target":"plugin::users-permissions.role","inversedBy":"users","configurable":false},"first_name":{"type":"string","required":true},"last_name":{"type":"string","required":true},"phone_number":{"type":"string","required":true},"userStatus":{"type":"enumeration","default":"inactive","enum":["inactive","active","past_due","canceled"]}},"kind":"collectionType"},"modelName":"user"},"api::donation.donation":{"kind":"collectionType","collectionName":"donations","info":{"singularName":"donation","pluralName":"donations","displayName":"Donation"},"options":{"draftAndPublish":false},"pluginOptions":{},"attributes":{"userId":{"type":"relation","relation":"oneToOne","target":"plugin::users-permissions.user"},"amount":{"type":"decimal","required":true},"processed_at":{"type":"datetime","required":true},"donor_email":{"type":"email","required":true},"donor_name":{"type":"string","required":true},"stripe_payment_intent_id":{"type":"uid","required":true},"createdAt":{"type":"datetime"},"updatedAt":{"type":"datetime"},"publishedAt":{"type":"datetime","configurable":false,"writable":true,"visible":true},"createdBy":{"type":"relation","relation":"oneToOne","target":"admin::user","configurable":false,"writable":false,"visible":false,"useJoinTable":false,"private":true},"updatedBy":{"type":"relation","relation":"oneToOne","target":"admin::user","configurable":false,"writable":false,"visible":false,"useJoinTable":false,"private":true},"locale":{"writable":true,"private":true,"configurable":false,"visible":false,"type":"string"},"localizations":{"type":"relation","relation":"oneToMany","target":"api::donation.donation","writable":false,"private":true,"configurable":false,"visible":false,"unstable_virtual":true,"joinColumn":{"name":"document_id","referencedColumn":"document_id","referencedTable":"donations"}}},"apiName":"donation","globalId":"Donation","uid":"api::donation.donation","modelType":"contentType","__schema__":{"collectionName":"donations","info":{"singularName":"donation","pluralName":"donations","displayName":"Donation"},"options":{"draftAndPublish":false},"pluginOptions":{},"attributes":{"userId":{"type":"relation","relation":"oneToOne","target":"plugin::users-permissions.user"},"amount":{"type":"decimal","required":true},"processed_at":{"type":"datetime","required":true},"donor_email":{"type":"email","required":true},"donor_name":{"type":"string","required":true},"stripe_payment_intent_id":{"type":"uid","required":true}},"kind":"collectionType"},"modelName":"donation","actions":{},"lifecycles":{}},"api::episode.episode":{"kind":"collectionType","collectionName":"episodes","info":{"singularName":"episode","pluralName":"episodes","displayName":"Episode"},"options":{"draftAndPublish":true},"pluginOptions":{},"attributes":{"Title":{"type":"string"},"showId":{"type":"relation","relation":"manyToOne","target":"api::show.show","inversedBy":"episodes"},"track_id":{"type":"relation","relation":"oneToOne","target":"api::track.track","mappedBy":"episode_id"},"media_links":{"type":"relation","relation":"oneToMany","target":"api::media-link.media-link","mappedBy":"episode"},"Description":{"type":"text"},"StartTime":{"type":"datetime","required":true},"EndTime":{"type":"datetime"},"Image":{"type":"media","multiple":false,"allowedTypes":["images","files","videos","audios"]},"createdAt":{"type":"datetime"},"updatedAt":{"type":"datetime"},"publishedAt":{"type":"datetime","configurable":false,"writable":true,"visible":true},"createdBy":{"type":"relation","relation":"oneToOne","target":"admin::user","configurable":false,"writable":false,"visible":false,"useJoinTable":false,"private":true},"updatedBy":{"type":"relation","relation":"oneToOne","target":"admin::user","configurable":false,"writable":false,"visible":false,"useJoinTable":false,"private":true},"locale":{"writable":true,"private":true,"configurable":false,"visible":false,"type":"string"},"localizations":{"type":"relation","relation":"oneToMany","target":"api::episode.episode","writable":false,"private":true,"configurable":false,"visible":false,"unstable_virtual":true,"joinColumn":{"name":"document_id","referencedColumn":"document_id","referencedTable":"episodes"}}},"apiName":"episode","globalId":"Episode","uid":"api::episode.episode","modelType":"contentType","__schema__":{"collectionName":"episodes","info":{"singularName":"episode","pluralName":"episodes","displayName":"Episode"},"options":{"draftAndPublish":true},"pluginOptions":{},"attributes":{"Title":{"type":"string"},"showId":{"type":"relation","relation":"manyToOne","target":"api::show.show","inversedBy":"episodes"},"track_id":{"type":"relation","relation":"oneToOne","target":"api::track.track","mappedBy":"episode_id"},"media_links":{"type":"relation","relation":"oneToMany","target":"api::media-link.media-link","mappedBy":"episode"},"Description":{"type":"text"},"StartTime":{"type":"datetime","required":true},"EndTime":{"type":"datetime"},"Image":{"type":"media","multiple":false,"allowedTypes":["images","files","videos","audios"]}},"kind":"collectionType"},"modelName":"episode","actions":{},"lifecycles":{}},"api::media-link.media-link":{"kind":"collectionType","collectionName":"media_links","info":{"singularName":"media-link","pluralName":"media-links","displayName":"Media Link"},"options":{"draftAndPublish":false},"pluginOptions":{},"attributes":{"Type":{"type":"enumeration","required":true,"enum":["youtube","mixcloud","soundcloud","vimeo","spotify"]},"url":{"type":"json","customField":"plugin::oembed.oembed"},"Title":{"type":"string"},"episode":{"type":"relation","relation":"manyToOne","target":"api::episode.episode","inversedBy":"media_links"},"createdAt":{"type":"datetime"},"updatedAt":{"type":"datetime"},"publishedAt":{"type":"datetime","configurable":false,"writable":true,"visible":true},"createdBy":{"type":"relation","relation":"oneToOne","target":"admin::user","configurable":false,"writable":false,"visible":false,"useJoinTable":false,"private":true},"updatedBy":{"type":"relation","relation":"oneToOne","target":"admin::user","configurable":false,"writable":false,"visible":false,"useJoinTable":false,"private":true},"locale":{"writable":true,"private":true,"configurable":false,"visible":false,"type":"string"},"localizations":{"type":"relation","relation":"oneToMany","target":"api::media-link.media-link","writable":false,"private":true,"configurable":false,"visible":false,"unstable_virtual":true,"joinColumn":{"name":"document_id","referencedColumn":"document_id","referencedTable":"media_links"}}},"apiName":"media-link","globalId":"MediaLink","uid":"api::media-link.media-link","modelType":"contentType","__schema__":{"collectionName":"media_links","info":{"singularName":"media-link","pluralName":"media-links","displayName":"Media Link"},"options":{"draftAndPublish":false},"pluginOptions":{},"attributes":{"Type":{"type":"enumeration","required":true,"enum":["youtube","mixcloud","soundcloud","vimeo","spotify"]},"url":{"type":"customField","customField":"plugin::oembed.oembed"},"Title":{"type":"string"},"episode":{"type":"relation","relation":"manyToOne","target":"api::episode.episode","inversedBy":"media_links"}},"kind":"collectionType"},"modelName":"media-link","actions":{},"lifecycles":{}},"api::show.show":{"kind":"collectionType","collectionName":"shows","info":{"singularName":"show","pluralName":"shows","displayName":"Show"},"options":{"draftAndPublish":true},"pluginOptions":{},"attributes":{"Title":{"type":"string","required":true},"episodes":{"type":"relation","relation":"oneToMany","target":"api::episode.episode","mappedBy":"showId"},"Image":{"type":"media","multiple":false,"allowedTypes":["images","files","videos","audios"]},"Start":{"type":"date"},"Ends":{"type":"date"},"tags":{"type":"relation","relation":"oneToMany","target":"api::tag.tag"},"artists":{"type":"string"},"Description":{"type":"richtext"},"createdAt":{"type":"datetime"},"updatedAt":{"type":"datetime"},"publishedAt":{"type":"datetime","configurable":false,"writable":true,"visible":true},"createdBy":{"type":"relation","relation":"oneToOne","target":"admin::user","configurable":false,"writable":false,"visible":false,"useJoinTable":false,"private":true},"updatedBy":{"type":"relation","relation":"oneToOne","target":"admin::user","configurable":false,"writable":false,"visible":false,"useJoinTable":false,"private":true},"locale":{"writable":true,"private":true,"configurable":false,"visible":false,"type":"string"},"localizations":{"type":"relation","relation":"oneToMany","target":"api::show.show","writable":false,"private":true,"configurable":false,"visible":false,"unstable_virtual":true,"joinColumn":{"name":"document_id","referencedColumn":"document_id","referencedTable":"shows"}}},"apiName":"show","globalId":"Show","uid":"api::show.show","modelType":"contentType","__schema__":{"collectionName":"shows","info":{"singularName":"show","pluralName":"shows","displayName":"Show"},"options":{"draftAndPublish":true},"pluginOptions":{},"attributes":{"Title":{"type":"string","required":true},"episodes":{"type":"relation","relation":"oneToMany","target":"api::episode.episode","mappedBy":"showId"},"Image":{"type":"media","multiple":false,"allowedTypes":["images","files","videos","audios"]},"Start":{"type":"date"},"Ends":{"type":"date"},"tags":{"type":"relation","relation":"oneToMany","target":"api::tag.tag"},"artists":{"type":"string"},"Description":{"type":"richtext"}},"kind":"collectionType"},"modelName":"show","actions":{},"lifecycles":{}},"api::subscription.subscription":{"kind":"collectionType","collectionName":"subscriptions","info":{"singularName":"subscription","pluralName":"subscriptions","displayName":"Subscription"},"options":{"draftAndPublish":false},"pluginOptions":{},"attributes":{"user_id":{"type":"relation","relation":"oneToOne","target":"plugin::users-permissions.user"},"supporter_status":{"type":"enumeration","required":true,"enum":["ACTIVE","PAST_DUE","CANCELED"]},"price":{"type":"integer","required":true},"period_start":{"type":"datetime","required":true},"period_end":{"type":"datetime","required":true},"stripe_subscription_id":{"type":"uid","required":true},"stripe_customer_id":{"type":"uid","required":true},"cancel_at_period_end":{"type":"boolean","required":true,"default":false},"createdAt":{"type":"datetime"},"updatedAt":{"type":"datetime"},"publishedAt":{"type":"datetime","configurable":false,"writable":true,"visible":true},"createdBy":{"type":"relation","relation":"oneToOne","target":"admin::user","configurable":false,"writable":false,"visible":false,"useJoinTable":false,"private":true},"updatedBy":{"type":"relation","relation":"oneToOne","target":"admin::user","configurable":false,"writable":false,"visible":false,"useJoinTable":false,"private":true},"locale":{"writable":true,"private":true,"configurable":false,"visible":false,"type":"string"},"localizations":{"type":"relation","relation":"oneToMany","target":"api::subscription.subscription","writable":false,"private":true,"configurable":false,"visible":false,"unstable_virtual":true,"joinColumn":{"name":"document_id","referencedColumn":"document_id","referencedTable":"subscriptions"}}},"apiName":"subscription","globalId":"Subscription","uid":"api::subscription.subscription","modelType":"contentType","__schema__":{"collectionName":"subscriptions","info":{"singularName":"subscription","pluralName":"subscriptions","displayName":"Subscription"},"options":{"draftAndPublish":false},"pluginOptions":{},"attributes":{"user_id":{"type":"relation","relation":"oneToOne","target":"plugin::users-permissions.user"},"supporter_status":{"type":"enumeration","required":true,"enum":["ACTIVE","PAST_DUE","CANCELED"]},"price":{"type":"integer","required":true},"period_start":{"type":"datetime","required":true},"period_end":{"type":"datetime","required":true},"stripe_subscription_id":{"type":"uid","required":true},"stripe_customer_id":{"type":"uid","required":true},"cancel_at_period_end":{"type":"boolean","required":true,"default":false}},"kind":"collectionType"},"modelName":"subscription","actions":{},"lifecycles":{}},"api::tag.tag":{"kind":"collectionType","collectionName":"tags","info":{"singularName":"tag","pluralName":"tags","displayName":"Tag"},"options":{"draftAndPublish":false},"pluginOptions":{},"attributes":{"name":{"type":"string"},"createdAt":{"type":"datetime"},"updatedAt":{"type":"datetime"},"publishedAt":{"type":"datetime","configurable":false,"writable":true,"visible":true},"createdBy":{"type":"relation","relation":"oneToOne","target":"admin::user","configurable":false,"writable":false,"visible":false,"useJoinTable":false,"private":true},"updatedBy":{"type":"relation","relation":"oneToOne","target":"admin::user","configurable":false,"writable":false,"visible":false,"useJoinTable":false,"private":true},"locale":{"writable":true,"private":true,"configurable":false,"visible":false,"type":"string"},"localizations":{"type":"relation","relation":"oneToMany","target":"api::tag.tag","writable":false,"private":true,"configurable":false,"visible":false,"unstable_virtual":true,"joinColumn":{"name":"document_id","referencedColumn":"document_id","referencedTable":"tags"}}},"apiName":"tag","globalId":"Tag","uid":"api::tag.tag","modelType":"contentType","__schema__":{"collectionName":"tags","info":{"singularName":"tag","pluralName":"tags","displayName":"Tag"},"options":{"draftAndPublish":false},"pluginOptions":{},"attributes":{"name":{"type":"string"}},"kind":"collectionType"},"modelName":"tag","actions":{},"lifecycles":{}},"api::track.track":{"kind":"collectionType","collectionName":"tracks","info":{"singularName":"track","pluralName":"tracks","displayName":"TrackList"},"options":{"draftAndPublish":false},"pluginOptions":{},"attributes":{"Title":{"type":"string","required":true},"episode_id":{"type":"relation","relation":"oneToOne","target":"api::episode.episode","inversedBy":"track_id"},"tracklist_items":{"type":"relation","relation":"oneToMany","target":"api::tracklist-item.tracklist-item","mappedBy":"track_id"},"tracklist_items_import":{"type":"media","multiple":false,"allowedTypes":["files"]},"createdAt":{"type":"datetime"},"updatedAt":{"type":"datetime"},"publishedAt":{"type":"datetime","configurable":false,"writable":true,"visible":true},"createdBy":{"type":"relation","relation":"oneToOne","target":"admin::user","configurable":false,"writable":false,"visible":false,"useJoinTable":false,"private":true},"updatedBy":{"type":"relation","relation":"oneToOne","target":"admin::user","configurable":false,"writable":false,"visible":false,"useJoinTable":false,"private":true},"locale":{"writable":true,"private":true,"configurable":false,"visible":false,"type":"string"},"localizations":{"type":"relation","relation":"oneToMany","target":"api::track.track","writable":false,"private":true,"configurable":false,"visible":false,"unstable_virtual":true,"joinColumn":{"name":"document_id","referencedColumn":"document_id","referencedTable":"tracks"}}},"apiName":"track","globalId":"Track","uid":"api::track.track","modelType":"contentType","__schema__":{"collectionName":"tracks","info":{"singularName":"track","pluralName":"tracks","displayName":"TrackList"},"options":{"draftAndPublish":false},"pluginOptions":{},"attributes":{"Title":{"type":"string","required":true},"episode_id":{"type":"relation","relation":"oneToOne","target":"api::episode.episode","inversedBy":"track_id"},"tracklist_items":{"type":"relation","relation":"oneToMany","target":"api::tracklist-item.tracklist-item","mappedBy":"track_id"},"tracklist_items_import":{"type":"media","multiple":false,"allowedTypes":["files"]}},"kind":"collectionType"},"modelName":"track","actions":{},"lifecycles":{}},"api::tracklist-item.tracklist-item":{"kind":"collectionType","collectionName":"tracklist_items","info":{"singularName":"tracklist-item","pluralName":"tracklist-items","displayName":"TracklistItem"},"options":{"draftAndPublish":false},"pluginOptions":{},"attributes":{"Order":{"type":"integer","required":true},"Title":{"type":"string","required":true},"Artist":{"type":"string","required":true},"Album":{"type":"string","required":true},"Player":{"type":"integer","required":true},"Source":{"type":"string","required":true},"Started":{"type":"datetime","required":true},"Stopped":{"type":"datetime","required":true},"PlayTime":{"type":"integer","required":true},"track_id":{"type":"relation","relation":"manyToOne","target":"api::track.track","inversedBy":"tracklist_items"},"createdAt":{"type":"datetime"},"updatedAt":{"type":"datetime"},"publishedAt":{"type":"datetime","configurable":false,"writable":true,"visible":true},"createdBy":{"type":"relation","relation":"oneToOne","target":"admin::user","configurable":false,"writable":false,"visible":false,"useJoinTable":false,"private":true},"updatedBy":{"type":"relation","relation":"oneToOne","target":"admin::user","configurable":false,"writable":false,"visible":false,"useJoinTable":false,"private":true},"locale":{"writable":true,"private":true,"configurable":false,"visible":false,"type":"string"},"localizations":{"type":"relation","relation":"oneToMany","target":"api::tracklist-item.tracklist-item","writable":false,"private":true,"configurable":false,"visible":false,"unstable_virtual":true,"joinColumn":{"name":"document_id","referencedColumn":"document_id","referencedTable":"tracklist_items"}}},"apiName":"tracklist-item","globalId":"TracklistItem","uid":"api::tracklist-item.tracklist-item","modelType":"contentType","__schema__":{"collectionName":"tracklist_items","info":{"singularName":"tracklist-item","pluralName":"tracklist-items","displayName":"TracklistItem"},"options":{"draftAndPublish":false},"pluginOptions":{},"attributes":{"Order":{"type":"integer","required":true},"Title":{"type":"string","required":true},"Artist":{"type":"string","required":true},"Album":{"type":"string","required":true},"Player":{"type":"integer","required":true},"Source":{"type":"string","required":true},"Started":{"type":"datetime","required":true},"Stopped":{"type":"datetime","required":true},"PlayTime":{"type":"integer","required":true},"track_id":{"type":"relation","relation":"manyToOne","target":"api::track.track","inversedBy":"tracklist_items"}},"kind":"collectionType"},"modelName":"tracklist-item","actions":{},"lifecycles":{}},"admin::permission":{"collectionName":"admin_permissions","info":{"name":"Permission","description":"","singularName":"permission","pluralName":"permissions","displayName":"Permission"},"options":{"draftAndPublish":false},"pluginOptions":{"content-manager":{"visible":false},"content-type-builder":{"visible":false}},"attributes":{"action":{"type":"string","minLength":1,"configurable":false,"required":true},"actionParameters":{"type":"json","configurable":false,"required":false,"default":{}},"subject":{"type":"string","minLength":1,"configurable":false,"required":false},"properties":{"type":"json","configurable":false,"required":false,"default":{}},"conditions":{"type":"json","configurable":false,"required":false,"default":[]},"role":{"configurable":false,"type":"relation","relation":"manyToOne","inversedBy":"permissions","target":"admin::role"},"createdAt":{"type":"datetime"},"updatedAt":{"type":"datetime"},"publishedAt":{"type":"datetime","configurable":false,"writable":true,"visible":true},"createdBy":{"type":"relation","relation":"oneToOne","target":"admin::user","configurable":false,"writable":false,"visible":false,"useJoinTable":false,"private":true},"updatedBy":{"type":"relation","relation":"oneToOne","target":"admin::user","configurable":false,"writable":false,"visible":false,"useJoinTable":false,"private":true},"locale":{"writable":true,"private":true,"configurable":false,"visible":false,"type":"string"},"localizations":{"type":"relation","relation":"oneToMany","target":"admin::permission","writable":false,"private":true,"configurable":false,"visible":false,"unstable_virtual":true,"joinColumn":{"name":"document_id","referencedColumn":"document_id","referencedTable":"admin_permissions"}}},"plugin":"admin","globalId":"AdminPermission","uid":"admin::permission","modelType":"contentType","kind":"collectionType","__schema__":{"collectionName":"admin_permissions","info":{"name":"Permission","description":"","singularName":"permission","pluralName":"permissions","displayName":"Permission"},"options":{},"pluginOptions":{"content-manager":{"visible":false},"content-type-builder":{"visible":false}},"attributes":{"action":{"type":"string","minLength":1,"configurable":false,"required":true},"actionParameters":{"type":"json","configurable":false,"required":false,"default":{}},"subject":{"type":"string","minLength":1,"configurable":false,"required":false},"properties":{"type":"json","configurable":false,"required":false,"default":{}},"conditions":{"type":"json","configurable":false,"required":false,"default":[]},"role":{"configurable":false,"type":"relation","relation":"manyToOne","inversedBy":"permissions","target":"admin::role"}},"kind":"collectionType"},"modelName":"permission"},"admin::user":{"collectionName":"admin_users","info":{"name":"User","description":"","singularName":"user","pluralName":"users","displayName":"User"},"pluginOptions":{"content-manager":{"visible":false},"content-type-builder":{"visible":false}},"attributes":{"firstname":{"type":"string","unique":false,"minLength":1,"configurable":false,"required":false},"lastname":{"type":"string","unique":false,"minLength":1,"configurable":false,"required":false},"username":{"type":"string","unique":false,"configurable":false,"required":false},"email":{"type":"email","minLength":6,"configurable":false,"required":true,"unique":true,"private":true},"password":{"type":"password","minLength":6,"configurable":false,"required":false,"private":true,"searchable":false},"resetPasswordToken":{"type":"string","configurable":false,"private":true,"searchable":false},"registrationToken":{"type":"string","configurable":false,"private":true,"searchable":false},"isActive":{"type":"boolean","default":false,"configurable":false,"private":true},"roles":{"configurable":false,"private":true,"type":"relation","relation":"manyToMany","inversedBy":"users","target":"admin::role","collectionName":"strapi_users_roles"},"blocked":{"type":"boolean","default":false,"configurable":false,"private":true},"preferedLanguage":{"type":"string","configurable":false,"required":false,"searchable":false},"createdAt":{"type":"datetime"},"updatedAt":{"type":"datetime"},"publishedAt":{"type":"datetime","configurable":false,"writable":true,"visible":true},"createdBy":{"type":"relation","relation":"oneToOne","target":"admin::user","configurable":false,"writable":false,"visible":false,"useJoinTable":false,"private":true},"updatedBy":{"type":"relation","relation":"oneToOne","target":"admin::user","configurable":false,"writable":false,"visible":false,"useJoinTable":false,"private":true},"locale":{"writable":true,"private":true,"configurable":false,"visible":false,"type":"string"},"localizations":{"type":"relation","relation":"oneToMany","target":"admin::user","writable":false,"private":true,"configurable":false,"visible":false,"unstable_virtual":true,"joinColumn":{"name":"document_id","referencedColumn":"document_id","referencedTable":"admin_users"}}},"config":{"attributes":{"resetPasswordToken":{"hidden":true},"registrationToken":{"hidden":true}}},"plugin":"admin","globalId":"AdminUser","uid":"admin::user","modelType":"contentType","kind":"collectionType","__schema__":{"collectionName":"admin_users","info":{"name":"User","description":"","singularName":"user","pluralName":"users","displayName":"User"},"pluginOptions":{"content-manager":{"visible":false},"content-type-builder":{"visible":false}},"attributes":{"firstname":{"type":"string","unique":false,"minLength":1,"configurable":false,"required":false},"lastname":{"type":"string","unique":false,"minLength":1,"configurable":false,"required":false},"username":{"type":"string","unique":false,"configurable":false,"required":false},"email":{"type":"email","minLength":6,"configurable":false,"required":true,"unique":true,"private":true},"password":{"type":"password","minLength":6,"configurable":false,"required":false,"private":true,"searchable":false},"resetPasswordToken":{"type":"string","configurable":false,"private":true,"searchable":false},"registrationToken":{"type":"string","configurable":false,"private":true,"searchable":false},"isActive":{"type":"boolean","default":false,"configurable":false,"private":true},"roles":{"configurable":false,"private":true,"type":"relation","relation":"manyToMany","inversedBy":"users","target":"admin::role","collectionName":"strapi_users_roles"},"blocked":{"type":"boolean","default":false,"configurable":false,"private":true},"preferedLanguage":{"type":"string","configurable":false,"required":false,"searchable":false}},"kind":"collectionType"},"modelName":"user","options":{"draftAndPublish":false}},"admin::role":{"collectionName":"admin_roles","info":{"name":"Role","description":"","singularName":"role","pluralName":"roles","displayName":"Role"},"options":{"draftAndPublish":false},"pluginOptions":{"content-manager":{"visible":false},"content-type-builder":{"visible":false}},"attributes":{"name":{"type":"string","minLength":1,"unique":true,"configurable":false,"required":true},"code":{"type":"string","minLength":1,"unique":true,"configurable":false,"required":true},"description":{"type":"string","configurable":false},"users":{"configurable":false,"type":"relation","relation":"manyToMany","mappedBy":"roles","target":"admin::user"},"permissions":{"configurable":false,"type":"relation","relation":"oneToMany","mappedBy":"role","target":"admin::permission"},"createdAt":{"type":"datetime"},"updatedAt":{"type":"datetime"},"publishedAt":{"type":"datetime","configurable":false,"writable":true,"visible":true},"createdBy":{"type":"relation","relation":"oneToOne","target":"admin::user","configurable":false,"writable":false,"visible":false,"useJoinTable":false,"private":true},"updatedBy":{"type":"relation","relation":"oneToOne","target":"admin::user","configurable":false,"writable":false,"visible":false,"useJoinTable":false,"private":true},"locale":{"writable":true,"private":true,"configurable":false,"visible":false,"type":"string"},"localizations":{"type":"relation","relation":"oneToMany","target":"admin::role","writable":false,"private":true,"configurable":false,"visible":false,"unstable_virtual":true,"joinColumn":{"name":"document_id","referencedColumn":"document_id","referencedTable":"admin_roles"}}},"plugin":"admin","globalId":"AdminRole","uid":"admin::role","modelType":"contentType","kind":"collectionType","__schema__":{"collectionName":"admin_roles","info":{"name":"Role","description":"","singularName":"role","pluralName":"roles","displayName":"Role"},"options":{},"pluginOptions":{"content-manager":{"visible":false},"content-type-builder":{"visible":false}},"attributes":{"name":{"type":"string","minLength":1,"unique":true,"configurable":false,"required":true},"code":{"type":"string","minLength":1,"unique":true,"configurable":false,"required":true},"description":{"type":"string","configurable":false},"users":{"configurable":false,"type":"relation","relation":"manyToMany","mappedBy":"roles","target":"admin::user"},"permissions":{"configurable":false,"type":"relation","relation":"oneToMany","mappedBy":"role","target":"admin::permission"}},"kind":"collectionType"},"modelName":"role"},"admin::api-token":{"collectionName":"strapi_api_tokens","info":{"name":"Api Token","singularName":"api-token","pluralName":"api-tokens","displayName":"Api Token","description":""},"options":{"draftAndPublish":false},"pluginOptions":{"content-manager":{"visible":false},"content-type-builder":{"visible":false}},"attributes":{"name":{"type":"string","minLength":1,"configurable":false,"required":true,"unique":true},"description":{"type":"string","minLength":1,"configurable":false,"required":false,"default":""},"type":{"type":"enumeration","enum":["read-only","full-access","custom"],"configurable":false,"required":true,"default":"read-only"},"accessKey":{"type":"string","minLength":1,"configurable":false,"required":true,"searchable":false},"encryptedKey":{"type":"text","minLength":1,"configurable":false,"required":false,"searchable":false},"lastUsedAt":{"type":"datetime","configurable":false,"required":false},"permissions":{"type":"relation","target":"admin::api-token-permission","relation":"oneToMany","mappedBy":"token","configurable":false,"required":false},"expiresAt":{"type":"datetime","configurable":false,"required":false},"lifespan":{"type":"biginteger","configurable":false,"required":false},"createdAt":{"type":"datetime"},"updatedAt":{"type":"datetime"},"publishedAt":{"type":"datetime","configurable":false,"writable":true,"visible":true},"createdBy":{"type":"relation","relation":"oneToOne","target":"admin::user","configurable":false,"writable":false,"visible":false,"useJoinTable":false,"private":true},"updatedBy":{"type":"relation","relation":"oneToOne","target":"admin::user","configurable":false,"writable":false,"visible":false,"useJoinTable":false,"private":true},"locale":{"writable":true,"private":true,"configurable":false,"visible":false,"type":"string"},"localizations":{"type":"relation","relation":"oneToMany","target":"admin::api-token","writable":false,"private":true,"configurable":false,"visible":false,"unstable_virtual":true,"joinColumn":{"name":"document_id","referencedColumn":"document_id","referencedTable":"strapi_api_tokens"}}},"plugin":"admin","globalId":"AdminApiToken","uid":"admin::api-token","modelType":"contentType","kind":"collectionType","__schema__":{"collectionName":"strapi_api_tokens","info":{"name":"Api Token","singularName":"api-token","pluralName":"api-tokens","displayName":"Api Token","description":""},"options":{},"pluginOptions":{"content-manager":{"visible":false},"content-type-builder":{"visible":false}},"attributes":{"name":{"type":"string","minLength":1,"configurable":false,"required":true,"unique":true},"description":{"type":"string","minLength":1,"configurable":false,"required":false,"default":""},"type":{"type":"enumeration","enum":["read-only","full-access","custom"],"configurable":false,"required":true,"default":"read-only"},"accessKey":{"type":"string","minLength":1,"configurable":false,"required":true,"searchable":false},"encryptedKey":{"type":"text","minLength":1,"configurable":false,"required":false,"searchable":false},"lastUsedAt":{"type":"datetime","configurable":false,"required":false},"permissions":{"type":"relation","target":"admin::api-token-permission","relation":"oneToMany","mappedBy":"token","configurable":false,"required":false},"expiresAt":{"type":"datetime","configurable":false,"required":false},"lifespan":{"type":"biginteger","configurable":false,"required":false}},"kind":"collectionType"},"modelName":"api-token"},"admin::api-token-permission":{"collectionName":"strapi_api_token_permissions","info":{"name":"API Token Permission","description":"","singularName":"api-token-permission","pluralName":"api-token-permissions","displayName":"API Token Permission"},"options":{"draftAndPublish":false},"pluginOptions":{"content-manager":{"visible":false},"content-type-builder":{"visible":false}},"attributes":{"action":{"type":"string","minLength":1,"configurable":false,"required":true},"token":{"configurable":false,"type":"relation","relation":"manyToOne","inversedBy":"permissions","target":"admin::api-token"},"createdAt":{"type":"datetime"},"updatedAt":{"type":"datetime"},"publishedAt":{"type":"datetime","configurable":false,"writable":true,"visible":true},"createdBy":{"type":"relation","relation":"oneToOne","target":"admin::user","configurable":false,"writable":false,"visible":false,"useJoinTable":false,"private":true},"updatedBy":{"type":"relation","relation":"oneToOne","target":"admin::user","configurable":false,"writable":false,"visible":false,"useJoinTable":false,"private":true},"locale":{"writable":true,"private":true,"configurable":false,"visible":false,"type":"string"},"localizations":{"type":"relation","relation":"oneToMany","target":"admin::api-token-permission","writable":false,"private":true,"configurable":false,"visible":false,"unstable_virtual":true,"joinColumn":{"name":"document_id","referencedColumn":"document_id","referencedTable":"strapi_api_token_permissions"}}},"plugin":"admin","globalId":"AdminApiTokenPermission","uid":"admin::api-token-permission","modelType":"contentType","kind":"collectionType","__schema__":{"collectionName":"strapi_api_token_permissions","info":{"name":"API Token Permission","description":"","singularName":"api-token-permission","pluralName":"api-token-permissions","displayName":"API Token Permission"},"options":{},"pluginOptions":{"content-manager":{"visible":false},"content-type-builder":{"visible":false}},"attributes":{"action":{"type":"string","minLength":1,"configurable":false,"required":true},"token":{"configurable":false,"type":"relation","relation":"manyToOne","inversedBy":"permissions","target":"admin::api-token"}},"kind":"collectionType"},"modelName":"api-token-permission"},"admin::transfer-token":{"collectionName":"strapi_transfer_tokens","info":{"name":"Transfer Token","singularName":"transfer-token","pluralName":"transfer-tokens","displayName":"Transfer Token","description":""},"options":{"draftAndPublish":false},"pluginOptions":{"content-manager":{"visible":false},"content-type-builder":{"visible":false}},"attributes":{"name":{"type":"string","minLength":1,"configurable":false,"required":true,"unique":true},"description":{"type":"string","minLength":1,"configurable":false,"required":false,"default":""},"accessKey":{"type":"string","minLength":1,"configurable":false,"required":true},"lastUsedAt":{"type":"datetime","configurable":false,"required":false},"permissions":{"type":"relation","target":"admin::transfer-token-permission","relation":"oneToMany","mappedBy":"token","configurable":false,"required":false},"expiresAt":{"type":"datetime","configurable":false,"required":false},"lifespan":{"type":"biginteger","configurable":false,"required":false},"createdAt":{"type":"datetime"},"updatedAt":{"type":"datetime"},"publishedAt":{"type":"datetime","configurable":false,"writable":true,"visible":true},"createdBy":{"type":"relation","relation":"oneToOne","target":"admin::user","configurable":false,"writable":false,"visible":false,"useJoinTable":false,"private":true},"updatedBy":{"type":"relation","relation":"oneToOne","target":"admin::user","configurable":false,"writable":false,"visible":false,"useJoinTable":false,"private":true},"locale":{"writable":true,"private":true,"configurable":false,"visible":false,"type":"string"},"localizations":{"type":"relation","relation":"oneToMany","target":"admin::transfer-token","writable":false,"private":true,"configurable":false,"visible":false,"unstable_virtual":true,"joinColumn":{"name":"document_id","referencedColumn":"document_id","referencedTable":"strapi_transfer_tokens"}}},"plugin":"admin","globalId":"AdminTransferToken","uid":"admin::transfer-token","modelType":"contentType","kind":"collectionType","__schema__":{"collectionName":"strapi_transfer_tokens","info":{"name":"Transfer Token","singularName":"transfer-token","pluralName":"transfer-tokens","displayName":"Transfer Token","description":""},"options":{},"pluginOptions":{"content-manager":{"visible":false},"content-type-builder":{"visible":false}},"attributes":{"name":{"type":"string","minLength":1,"configurable":false,"required":true,"unique":true},"description":{"type":"string","minLength":1,"configurable":false,"required":false,"default":""},"accessKey":{"type":"string","minLength":1,"configurable":false,"required":true},"lastUsedAt":{"type":"datetime","configurable":false,"required":false},"permissions":{"type":"relation","target":"admin::transfer-token-permission","relation":"oneToMany","mappedBy":"token","configurable":false,"required":false},"expiresAt":{"type":"datetime","configurable":false,"required":false},"lifespan":{"type":"biginteger","configurable":false,"required":false}},"kind":"collectionType"},"modelName":"transfer-token"},"admin::transfer-token-permission":{"collectionName":"strapi_transfer_token_permissions","info":{"name":"Transfer Token Permission","description":"","singularName":"transfer-token-permission","pluralName":"transfer-token-permissions","displayName":"Transfer Token Permission"},"options":{"draftAndPublish":false},"pluginOptions":{"content-manager":{"visible":false},"content-type-builder":{"visible":false}},"attributes":{"action":{"type":"string","minLength":1,"configurable":false,"required":true},"token":{"configurable":false,"type":"relation","relation":"manyToOne","inversedBy":"permissions","target":"admin::transfer-token"},"createdAt":{"type":"datetime"},"updatedAt":{"type":"datetime"},"publishedAt":{"type":"datetime","configurable":false,"writable":true,"visible":true},"createdBy":{"type":"relation","relation":"oneToOne","target":"admin::user","configurable":false,"writable":false,"visible":false,"useJoinTable":false,"private":true},"updatedBy":{"type":"relation","relation":"oneToOne","target":"admin::user","configurable":false,"writable":false,"visible":false,"useJoinTable":false,"private":true},"locale":{"writable":true,"private":true,"configurable":false,"visible":false,"type":"string"},"localizations":{"type":"relation","relation":"oneToMany","target":"admin::transfer-token-permission","writable":false,"private":true,"configurable":false,"visible":false,"unstable_virtual":true,"joinColumn":{"name":"document_id","referencedColumn":"document_id","referencedTable":"strapi_transfer_token_permissions"}}},"plugin":"admin","globalId":"AdminTransferTokenPermission","uid":"admin::transfer-token-permission","modelType":"contentType","kind":"collectionType","__schema__":{"collectionName":"strapi_transfer_token_permissions","info":{"name":"Transfer Token Permission","description":"","singularName":"transfer-token-permission","pluralName":"transfer-token-permissions","displayName":"Transfer Token Permission"},"options":{},"pluginOptions":{"content-manager":{"visible":false},"content-type-builder":{"visible":false}},"attributes":{"action":{"type":"string","minLength":1,"configurable":false,"required":true},"token":{"configurable":false,"type":"relation","relation":"manyToOne","inversedBy":"permissions","target":"admin::transfer-token"}},"kind":"collectionType"},"modelName":"transfer-token-permission"},"admin::session":{"collectionName":"strapi_sessions","info":{"name":"Session","description":"Session Manager storage","singularName":"session","pluralName":"sessions","displayName":"Session"},"options":{"draftAndPublish":false},"pluginOptions":{"content-manager":{"visible":false},"content-type-builder":{"visible":false},"i18n":{"localized":false}},"attributes":{"userId":{"type":"string","required":true,"configurable":false,"private":true,"searchable":false},"sessionId":{"type":"string","unique":true,"required":true,"configurable":false,"private":true,"searchable":false},"childId":{"type":"string","configurable":false,"private":true,"searchable":false},"deviceId":{"type":"string","required":true,"configurable":false,"private":true,"searchable":false},"origin":{"type":"string","required":true,"configurable":false,"private":true,"searchable":false},"expiresAt":{"type":"datetime","required":true,"configurable":false,"private":true,"searchable":false},"absoluteExpiresAt":{"type":"datetime","configurable":false,"private":true,"searchable":false},"status":{"type":"string","configurable":false,"private":true,"searchable":false},"type":{"type":"string","configurable":false,"private":true,"searchable":false},"createdAt":{"type":"datetime"},"updatedAt":{"type":"datetime"},"publishedAt":{"type":"datetime","configurable":false,"writable":true,"visible":true},"createdBy":{"type":"relation","relation":"oneToOne","target":"admin::user","configurable":false,"writable":false,"visible":false,"useJoinTable":false,"private":true},"updatedBy":{"type":"relation","relation":"oneToOne","target":"admin::user","configurable":false,"writable":false,"visible":false,"useJoinTable":false,"private":true},"locale":{"writable":true,"private":true,"configurable":false,"visible":false,"type":"string"},"localizations":{"type":"relation","relation":"oneToMany","target":"admin::session","writable":false,"private":true,"configurable":false,"visible":false,"unstable_virtual":true,"joinColumn":{"name":"document_id","referencedColumn":"document_id","referencedTable":"strapi_sessions"}}},"plugin":"admin","globalId":"AdminSession","uid":"admin::session","modelType":"contentType","kind":"collectionType","__schema__":{"collectionName":"strapi_sessions","info":{"name":"Session","description":"Session Manager storage","singularName":"session","pluralName":"sessions","displayName":"Session"},"options":{"draftAndPublish":false},"pluginOptions":{"content-manager":{"visible":false},"content-type-builder":{"visible":false},"i18n":{"localized":false}},"attributes":{"userId":{"type":"string","required":true,"configurable":false,"private":true,"searchable":false},"sessionId":{"type":"string","unique":true,"required":true,"configurable":false,"private":true,"searchable":false},"childId":{"type":"string","configurable":false,"private":true,"searchable":false},"deviceId":{"type":"string","required":true,"configurable":false,"private":true,"searchable":false},"origin":{"type":"string","required":true,"configurable":false,"private":true,"searchable":false},"expiresAt":{"type":"datetime","required":true,"configurable":false,"private":true,"searchable":false},"absoluteExpiresAt":{"type":"datetime","configurable":false,"private":true,"searchable":false},"status":{"type":"string","configurable":false,"private":true,"searchable":false},"type":{"type":"string","configurable":false,"private":true,"searchable":false}},"kind":"collectionType"},"modelName":"session"},"admin::audit-log":{"kind":"collectionType","collectionName":"strapi_audit_logs","info":{"singularName":"audit-log","pluralName":"audit-logs","displayName":"Audit Log"},"options":{"timestamps":false,"draftAndPublish":false},"pluginOptions":{"content-manager":{"visible":false},"content-type-builder":{"visible":false}},"attributes":{"action":{"type":"string","required":true},"date":{"type":"datetime","required":true},"user":{"type":"relation","relation":"oneToOne","target":"admin::user"},"payload":{"type":"json"},"createdAt":{"type":"datetime"},"updatedAt":{"type":"datetime"},"publishedAt":{"type":"datetime","configurable":false,"writable":true,"visible":true},"createdBy":{"type":"relation","relation":"oneToOne","target":"admin::user","configurable":false,"writable":false,"visible":false,"useJoinTable":false,"private":true},"updatedBy":{"type":"relation","relation":"oneToOne","target":"admin::user","configurable":false,"writable":false,"visible":false,"useJoinTable":false,"private":true},"locale":{"writable":true,"private":true,"configurable":false,"visible":false,"type":"string"},"localizations":{"type":"relation","relation":"oneToMany","target":"admin::audit-log","writable":false,"private":true,"configurable":false,"visible":false,"unstable_virtual":true,"joinColumn":{"name":"document_id","referencedColumn":"document_id","referencedTable":"strapi_audit_logs"}}},"plugin":"admin","globalId":"AdminAuditLog","uid":"admin::audit-log","modelType":"contentType","__schema__":{"collectionName":"strapi_audit_logs","info":{"singularName":"audit-log","pluralName":"audit-logs","displayName":"Audit Log"},"options":{"timestamps":false},"pluginOptions":{"content-manager":{"visible":false},"content-type-builder":{"visible":false}},"attributes":{"action":{"type":"string","required":true},"date":{"type":"datetime","required":true},"user":{"type":"relation","relation":"oneToOne","target":"admin::user"},"payload":{"type":"json"}},"kind":"collectionType"},"modelName":"audit-log"}}	object	\N	\N
11	plugin_content_manager_configuration_content_types::plugin::users-permissions.role	{"settings":{"bulkable":true,"filterable":true,"searchable":true,"pageSize":10,"mainField":"name","defaultSortBy":"name","defaultSortOrder":"ASC"},"metadatas":{"id":{"edit":{},"list":{"label":"id","searchable":true,"sortable":true}},"name":{"edit":{"label":"name","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"name","searchable":true,"sortable":true}},"description":{"edit":{"label":"description","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"description","searchable":true,"sortable":true}},"type":{"edit":{"label":"type","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"type","searchable":true,"sortable":true}},"permissions":{"edit":{"label":"permissions","description":"","placeholder":"","visible":true,"editable":true,"mainField":"action"},"list":{"label":"permissions","searchable":false,"sortable":false}},"users":{"edit":{"label":"users","description":"","placeholder":"","visible":true,"editable":true,"mainField":"username"},"list":{"label":"users","searchable":false,"sortable":false}},"createdAt":{"edit":{"label":"createdAt","description":"","placeholder":"","visible":false,"editable":true},"list":{"label":"createdAt","searchable":true,"sortable":true}},"updatedAt":{"edit":{"label":"updatedAt","description":"","placeholder":"","visible":false,"editable":true},"list":{"label":"updatedAt","searchable":true,"sortable":true}},"createdBy":{"edit":{"label":"createdBy","description":"","placeholder":"","visible":false,"editable":true,"mainField":"firstname"},"list":{"label":"createdBy","searchable":true,"sortable":true}},"updatedBy":{"edit":{"label":"updatedBy","description":"","placeholder":"","visible":false,"editable":true,"mainField":"firstname"},"list":{"label":"updatedBy","searchable":true,"sortable":true}},"documentId":{"edit":{},"list":{"label":"documentId","searchable":true,"sortable":true}}},"layouts":{"list":["id","name","description","type"],"edit":[[{"name":"name","size":6},{"name":"description","size":6}],[{"name":"type","size":6},{"name":"permissions","size":6}],[{"name":"users","size":6}]]},"uid":"plugin::users-permissions.role"}	object	\N	\N
21	plugin_content_manager_configuration_content_types::admin::transfer-token	{"settings":{"bulkable":true,"filterable":true,"searchable":true,"pageSize":10,"mainField":"name","defaultSortBy":"name","defaultSortOrder":"ASC"},"metadatas":{"id":{"edit":{},"list":{"label":"id","searchable":true,"sortable":true}},"name":{"edit":{"label":"name","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"name","searchable":true,"sortable":true}},"description":{"edit":{"label":"description","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"description","searchable":true,"sortable":true}},"accessKey":{"edit":{"label":"accessKey","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"accessKey","searchable":true,"sortable":true}},"lastUsedAt":{"edit":{"label":"lastUsedAt","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"lastUsedAt","searchable":true,"sortable":true}},"permissions":{"edit":{"label":"permissions","description":"","placeholder":"","visible":true,"editable":true,"mainField":"action"},"list":{"label":"permissions","searchable":false,"sortable":false}},"expiresAt":{"edit":{"label":"expiresAt","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"expiresAt","searchable":true,"sortable":true}},"lifespan":{"edit":{"label":"lifespan","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"lifespan","searchable":true,"sortable":true}},"createdAt":{"edit":{"label":"createdAt","description":"","placeholder":"","visible":false,"editable":true},"list":{"label":"createdAt","searchable":true,"sortable":true}},"updatedAt":{"edit":{"label":"updatedAt","description":"","placeholder":"","visible":false,"editable":true},"list":{"label":"updatedAt","searchable":true,"sortable":true}},"createdBy":{"edit":{"label":"createdBy","description":"","placeholder":"","visible":false,"editable":true,"mainField":"firstname"},"list":{"label":"createdBy","searchable":true,"sortable":true}},"updatedBy":{"edit":{"label":"updatedBy","description":"","placeholder":"","visible":false,"editable":true,"mainField":"firstname"},"list":{"label":"updatedBy","searchable":true,"sortable":true}},"documentId":{"edit":{},"list":{"label":"documentId","searchable":true,"sortable":true}}},"layouts":{"list":["id","name","description","accessKey"],"edit":[[{"name":"name","size":6},{"name":"description","size":6}],[{"name":"accessKey","size":6},{"name":"lastUsedAt","size":6}],[{"name":"permissions","size":6},{"name":"expiresAt","size":6}],[{"name":"lifespan","size":4}]]},"uid":"admin::transfer-token"}	object	\N	\N
22	plugin_content_manager_configuration_content_types::admin::api-token-permission	{"settings":{"bulkable":true,"filterable":true,"searchable":true,"pageSize":10,"mainField":"action","defaultSortBy":"action","defaultSortOrder":"ASC"},"metadatas":{"id":{"edit":{},"list":{"label":"id","searchable":true,"sortable":true}},"action":{"edit":{"label":"action","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"action","searchable":true,"sortable":true}},"token":{"edit":{"label":"token","description":"","placeholder":"","visible":true,"editable":true,"mainField":"name"},"list":{"label":"token","searchable":true,"sortable":true}},"createdAt":{"edit":{"label":"createdAt","description":"","placeholder":"","visible":false,"editable":true},"list":{"label":"createdAt","searchable":true,"sortable":true}},"updatedAt":{"edit":{"label":"updatedAt","description":"","placeholder":"","visible":false,"editable":true},"list":{"label":"updatedAt","searchable":true,"sortable":true}},"createdBy":{"edit":{"label":"createdBy","description":"","placeholder":"","visible":false,"editable":true,"mainField":"firstname"},"list":{"label":"createdBy","searchable":true,"sortable":true}},"updatedBy":{"edit":{"label":"updatedBy","description":"","placeholder":"","visible":false,"editable":true,"mainField":"firstname"},"list":{"label":"updatedBy","searchable":true,"sortable":true}},"documentId":{"edit":{},"list":{"label":"documentId","searchable":true,"sortable":true}}},"layouts":{"list":["id","action","token","createdAt"],"edit":[[{"name":"action","size":6},{"name":"token","size":6}]]},"uid":"admin::api-token-permission"}	object	\N	\N
23	plugin_content_manager_configuration_content_types::admin::transfer-token-permission	{"settings":{"bulkable":true,"filterable":true,"searchable":true,"pageSize":10,"mainField":"action","defaultSortBy":"action","defaultSortOrder":"ASC"},"metadatas":{"id":{"edit":{},"list":{"label":"id","searchable":true,"sortable":true}},"action":{"edit":{"label":"action","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"action","searchable":true,"sortable":true}},"token":{"edit":{"label":"token","description":"","placeholder":"","visible":true,"editable":true,"mainField":"name"},"list":{"label":"token","searchable":true,"sortable":true}},"createdAt":{"edit":{"label":"createdAt","description":"","placeholder":"","visible":false,"editable":true},"list":{"label":"createdAt","searchable":true,"sortable":true}},"updatedAt":{"edit":{"label":"updatedAt","description":"","placeholder":"","visible":false,"editable":true},"list":{"label":"updatedAt","searchable":true,"sortable":true}},"createdBy":{"edit":{"label":"createdBy","description":"","placeholder":"","visible":false,"editable":true,"mainField":"firstname"},"list":{"label":"createdBy","searchable":true,"sortable":true}},"updatedBy":{"edit":{"label":"updatedBy","description":"","placeholder":"","visible":false,"editable":true,"mainField":"firstname"},"list":{"label":"updatedBy","searchable":true,"sortable":true}},"documentId":{"edit":{},"list":{"label":"documentId","searchable":true,"sortable":true}}},"layouts":{"list":["id","action","token","createdAt"],"edit":[[{"name":"action","size":6},{"name":"token","size":6}]]},"uid":"admin::transfer-token-permission"}	object	\N	\N
13	plugin_content_manager_configuration_content_types::api::show.show	{"settings":{"bulkable":true,"filterable":true,"searchable":true,"pageSize":10,"mainField":"Title","defaultSortBy":"Title","defaultSortOrder":"ASC"},"metadatas":{"id":{"edit":{},"list":{"label":"id","searchable":true,"sortable":true}},"Title":{"edit":{"label":"Title","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"Title","searchable":true,"sortable":true}},"episodes":{"edit":{"label":"episodes","description":"","placeholder":"","visible":true,"editable":true,"mainField":"Title"},"list":{"label":"episodes","searchable":false,"sortable":false}},"Image":{"edit":{"label":"Image","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"Image","searchable":false,"sortable":false}},"Start":{"edit":{"label":"Start","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"Start","searchable":true,"sortable":true}},"Ends":{"edit":{"label":"Ends","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"Ends","searchable":true,"sortable":true}},"tags":{"edit":{"label":"tags","description":"","placeholder":"","visible":true,"editable":true,"mainField":"name"},"list":{"label":"tags","searchable":false,"sortable":false}},"artists":{"edit":{"label":"artists","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"artists","searchable":true,"sortable":true}},"Description":{"edit":{"label":"Description","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"Description","searchable":false,"sortable":false}},"createdAt":{"edit":{"label":"createdAt","description":"","placeholder":"","visible":false,"editable":true},"list":{"label":"createdAt","searchable":true,"sortable":true}},"updatedAt":{"edit":{"label":"updatedAt","description":"","placeholder":"","visible":false,"editable":true},"list":{"label":"updatedAt","searchable":true,"sortable":true}},"createdBy":{"edit":{"label":"createdBy","description":"","placeholder":"","visible":false,"editable":true,"mainField":"firstname"},"list":{"label":"createdBy","searchable":true,"sortable":true}},"updatedBy":{"edit":{"label":"updatedBy","description":"","placeholder":"","visible":false,"editable":true,"mainField":"firstname"},"list":{"label":"updatedBy","searchable":true,"sortable":true}},"documentId":{"edit":{},"list":{"label":"documentId","searchable":true,"sortable":true}}},"layouts":{"list":["id","Title","episodes","artists"],"edit":[[{"name":"Title","size":6}],[{"name":"episodes","size":6}],[{"name":"Start","size":6},{"name":"Ends","size":6}],[{"name":"tags","size":6},{"name":"Image","size":6}],[{"name":"Description","size":12}],[{"name":"artists","size":6}]]},"uid":"api::show.show"}	object	\N	\N
34	core_admin_auth	{"providers":{"autoRegister":false,"defaultRole":null,"ssoLockedRoles":null}}	object	\N	\N
24	plugin_content_manager_configuration_content_types::admin::role	{"settings":{"bulkable":true,"filterable":true,"searchable":true,"pageSize":10,"mainField":"name","defaultSortBy":"name","defaultSortOrder":"ASC"},"metadatas":{"id":{"edit":{},"list":{"label":"id","searchable":true,"sortable":true}},"name":{"edit":{"label":"name","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"name","searchable":true,"sortable":true}},"code":{"edit":{"label":"code","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"code","searchable":true,"sortable":true}},"description":{"edit":{"label":"description","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"description","searchable":true,"sortable":true}},"users":{"edit":{"label":"users","description":"","placeholder":"","visible":true,"editable":true,"mainField":"firstname"},"list":{"label":"users","searchable":false,"sortable":false}},"permissions":{"edit":{"label":"permissions","description":"","placeholder":"","visible":true,"editable":true,"mainField":"action"},"list":{"label":"permissions","searchable":false,"sortable":false}},"createdAt":{"edit":{"label":"createdAt","description":"","placeholder":"","visible":false,"editable":true},"list":{"label":"createdAt","searchable":true,"sortable":true}},"updatedAt":{"edit":{"label":"updatedAt","description":"","placeholder":"","visible":false,"editable":true},"list":{"label":"updatedAt","searchable":true,"sortable":true}},"createdBy":{"edit":{"label":"createdBy","description":"","placeholder":"","visible":false,"editable":true,"mainField":"firstname"},"list":{"label":"createdBy","searchable":true,"sortable":true}},"updatedBy":{"edit":{"label":"updatedBy","description":"","placeholder":"","visible":false,"editable":true,"mainField":"firstname"},"list":{"label":"updatedBy","searchable":true,"sortable":true}},"documentId":{"edit":{},"list":{"label":"documentId","searchable":true,"sortable":true}}},"layouts":{"list":["id","name","code","description"],"edit":[[{"name":"name","size":6},{"name":"code","size":6}],[{"name":"description","size":6},{"name":"users","size":6}],[{"name":"permissions","size":6}]]},"uid":"admin::role"}	object	\N	\N
14	plugin_content_manager_configuration_content_types::api::tag.tag	{"settings":{"bulkable":true,"filterable":true,"searchable":true,"pageSize":10,"mainField":"name","defaultSortBy":"name","defaultSortOrder":"ASC"},"metadatas":{"id":{"edit":{},"list":{"label":"id","searchable":true,"sortable":true}},"name":{"edit":{"label":"name","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"name","searchable":true,"sortable":true}},"createdAt":{"edit":{"label":"createdAt","description":"","placeholder":"","visible":false,"editable":true},"list":{"label":"createdAt","searchable":true,"sortable":true}},"updatedAt":{"edit":{"label":"updatedAt","description":"","placeholder":"","visible":false,"editable":true},"list":{"label":"updatedAt","searchable":true,"sortable":true}},"createdBy":{"edit":{"label":"createdBy","description":"","placeholder":"","visible":false,"editable":true,"mainField":"firstname"},"list":{"label":"createdBy","searchable":true,"sortable":true}},"updatedBy":{"edit":{"label":"updatedBy","description":"","placeholder":"","visible":false,"editable":true,"mainField":"firstname"},"list":{"label":"updatedBy","searchable":true,"sortable":true}},"documentId":{"edit":{},"list":{"label":"documentId","searchable":true,"sortable":true}}},"layouts":{"list":["id","name","createdAt"],"edit":[[{"name":"name","size":6}]]},"uid":"api::tag.tag"}	object	\N	\N
35	ee_information	{"lastCheckAt":1773632018315,"license":"Z0F4dUxVbHlUQU95UGJKOUpqNmFHN0JKM284Qk0zamsvYklURGNrbi81OEhya0QwYzArNlNiNVdpK0l4WHA4YWwyb21kWmgzT2FNa3BuZWdFME9Td0tLMHg3UVMveTVuczBISnJKT3RjZlZBM1B5dEc2OCtzYUt2bUtYb0tMZ05uSnM1RmlhcUttRmhZNlpQekJmd2hacnptd3hjaWp5Y0Nqb1dRVkloSmo3VWdrRGhpNmV5a1ZPK0d2VW82emtNWmhnMnJickk2bEoyTjdKUDgyYkIwVlJhc040VCtxdGpZSzc1U3lUcmlaWGJMc0lER2hGQWViUEJIRjI0ZzMyd0NlUlUwNkRzdzR5bnU2c0g0WlNBVmFQNFNyZTMvYVdRWXJ0dTl4bEZodnFhOFNuU3FtRFlabkUwNyttU0M5ZkpqbHQ1NFo1akpBSjloeG5Nb1dtTEd3PT0KZXlKc2FXTmxibk5sUzJWNUlqb2laV0UyTjJZNU1EUXRaV1E1TnkwME5qTTNMV0ZqWWpndE5HSXdaR1V5Tm1WaE4yRm1JaXdpZEhsd1pTSTZJbk5wYkhabGNpSXNJbWx6VkhKcFlXd2lPblJ5ZFdVc0ltVjRjR2x5WlVGMElqb3hOemN6T0RBME9ERTRPVEF5TENKelpXRjBjeUk2TVRBd01Dd2labVZoZEhWeVpYTWlPbHQ3SW01aGJXVWlPaUp6YzI4aWZTeDdJbTVoYldVaU9pSmpiWE10WVdraUxDSnZjSFJwYjI1eklqcDdJbU55WldScGRITkNZWE5sSWpveE1Dd2lZM0psWkdsMGMwMWhlRlZ6WVdkbElqb3hNSDE5TEhzaWJtRnRaU0k2SW1OdGN5MWpiMjUwWlc1MExXaHBjM1J2Y25raUxDSnZjSFJwYjI1eklqcDdJbkpsZEdWdWRHbHZia1JoZVhNaU9qTXdmWDBzZXlKdVlXMWxJam9pWTIxekxXRmtkbUZ1WTJWa0xYQnlaWFpwWlhjaWZTeDdJbTVoYldVaU9pSmpiWE10WTI5dWRHVnVkQzF5Wld4bFlYTmxjeUlzSW05d2RHbHZibk1pT25zaWJXRjRhVzExYlZKbGJHVmhjMlZ6SWpvNU9UazVPVGw5ZlYwc0ltTjFjM1J2YldWeVNXUWlPaUpCZWxwM2JWWldRa1ZRY25ReU5rSnZkaUlzSW5OMVluTmpjbWx3ZEdsdmJrbGtJam9pTVRaQ1YxSkVWa0pGWW1ZeVREWnZVVTBpTENKd2JHRnVVSEpwWTJWSlpDSTZJbWR5YjNkMGFDMXpjMjh0WTJ4cExYWXlMVlZUUkMxTmIyNTBhR3g1SW4wPQ=="}	\N	\N	\N
118	plugin_content_manager_configuration_content_types::admin::audit-log	{"settings":{"bulkable":true,"filterable":true,"searchable":true,"pageSize":10,"mainField":"action","defaultSortBy":"action","defaultSortOrder":"ASC"},"metadatas":{"id":{"edit":{},"list":{"label":"id","searchable":true,"sortable":true}},"action":{"edit":{"label":"action","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"action","searchable":true,"sortable":true}},"date":{"edit":{"label":"date","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"date","searchable":true,"sortable":true}},"user":{"edit":{"label":"user","description":"","placeholder":"","visible":true,"editable":true,"mainField":"firstname"},"list":{"label":"user","searchable":true,"sortable":true}},"payload":{"edit":{"label":"payload","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"payload","searchable":false,"sortable":false}},"createdAt":{"edit":{"label":"createdAt","description":"","placeholder":"","visible":false,"editable":true},"list":{"label":"createdAt","searchable":true,"sortable":true}},"updatedAt":{"edit":{"label":"updatedAt","description":"","placeholder":"","visible":false,"editable":true},"list":{"label":"updatedAt","searchable":true,"sortable":true}},"createdBy":{"edit":{"label":"createdBy","description":"","placeholder":"","visible":false,"editable":true,"mainField":"firstname"},"list":{"label":"createdBy","searchable":true,"sortable":true}},"updatedBy":{"edit":{"label":"updatedBy","description":"","placeholder":"","visible":false,"editable":true,"mainField":"firstname"},"list":{"label":"updatedBy","searchable":true,"sortable":true}},"documentId":{"edit":{},"list":{"label":"documentId","searchable":true,"sortable":true}}},"layouts":{"list":["id","action","date","user"],"edit":[[{"name":"action","size":6},{"name":"date","size":6}],[{"name":"user","size":6}],[{"name":"payload","size":12}]]},"uid":"admin::audit-log"}	object	\N	\N
25	plugin_content_manager_configuration_content_types::admin::api-token	{"settings":{"bulkable":true,"filterable":true,"searchable":true,"pageSize":10,"mainField":"name","defaultSortBy":"name","defaultSortOrder":"ASC"},"metadatas":{"id":{"edit":{},"list":{"label":"id","searchable":true,"sortable":true}},"name":{"edit":{"label":"name","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"name","searchable":true,"sortable":true}},"description":{"edit":{"label":"description","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"description","searchable":true,"sortable":true}},"type":{"edit":{"label":"type","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"type","searchable":true,"sortable":true}},"accessKey":{"edit":{"label":"accessKey","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"accessKey","searchable":true,"sortable":true}},"encryptedKey":{"edit":{"label":"encryptedKey","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"encryptedKey","searchable":true,"sortable":true}},"lastUsedAt":{"edit":{"label":"lastUsedAt","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"lastUsedAt","searchable":true,"sortable":true}},"permissions":{"edit":{"label":"permissions","description":"","placeholder":"","visible":true,"editable":true,"mainField":"action"},"list":{"label":"permissions","searchable":false,"sortable":false}},"expiresAt":{"edit":{"label":"expiresAt","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"expiresAt","searchable":true,"sortable":true}},"lifespan":{"edit":{"label":"lifespan","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"lifespan","searchable":true,"sortable":true}},"createdAt":{"edit":{"label":"createdAt","description":"","placeholder":"","visible":false,"editable":true},"list":{"label":"createdAt","searchable":true,"sortable":true}},"updatedAt":{"edit":{"label":"updatedAt","description":"","placeholder":"","visible":false,"editable":true},"list":{"label":"updatedAt","searchable":true,"sortable":true}},"createdBy":{"edit":{"label":"createdBy","description":"","placeholder":"","visible":false,"editable":true,"mainField":"firstname"},"list":{"label":"createdBy","searchable":true,"sortable":true}},"updatedBy":{"edit":{"label":"updatedBy","description":"","placeholder":"","visible":false,"editable":true,"mainField":"firstname"},"list":{"label":"updatedBy","searchable":true,"sortable":true}},"documentId":{"edit":{},"list":{"label":"documentId","searchable":true,"sortable":true}}},"layouts":{"list":["id","name","description","type"],"edit":[[{"name":"name","size":6},{"name":"description","size":6}],[{"name":"type","size":6},{"name":"accessKey","size":6}],[{"name":"encryptedKey","size":6},{"name":"lastUsedAt","size":6}],[{"name":"permissions","size":6},{"name":"expiresAt","size":6}],[{"name":"lifespan","size":4}]]},"uid":"admin::api-token"}	object	\N	\N
15	plugin_content_manager_configuration_content_types::api::episode.episode	{"settings":{"bulkable":true,"filterable":true,"searchable":true,"pageSize":10,"mainField":"Title","defaultSortBy":"Title","defaultSortOrder":"ASC"},"metadatas":{"id":{"edit":{},"list":{"label":"id","searchable":true,"sortable":true}},"Title":{"edit":{"label":"Title","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"Title","searchable":true,"sortable":true}},"showId":{"edit":{"label":"showId","description":"","placeholder":"","visible":true,"editable":true,"mainField":"Title"},"list":{"label":"showId","searchable":true,"sortable":true}},"track_id":{"edit":{"label":"track_id","description":"","placeholder":"","visible":true,"editable":true,"mainField":"Title"},"list":{"label":"track_id","searchable":true,"sortable":true}},"media_links":{"edit":{"label":"media_links","description":"","placeholder":"","visible":true,"editable":true,"mainField":"Title"},"list":{"label":"media_links","searchable":false,"sortable":false}},"Description":{"edit":{"label":"Description","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"Description","searchable":true,"sortable":true}},"StartTime":{"edit":{"label":"StartTime","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"StartTime","searchable":true,"sortable":true}},"EndTime":{"edit":{"label":"EndTime","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"EndTime","searchable":true,"sortable":true}},"Image":{"edit":{"label":"Image","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"Image","searchable":false,"sortable":false}},"createdAt":{"edit":{"label":"createdAt","description":"","placeholder":"","visible":false,"editable":true},"list":{"label":"createdAt","searchable":true,"sortable":true}},"updatedAt":{"edit":{"label":"updatedAt","description":"","placeholder":"","visible":false,"editable":true},"list":{"label":"updatedAt","searchable":true,"sortable":true}},"createdBy":{"edit":{"label":"createdBy","description":"","placeholder":"","visible":false,"editable":true,"mainField":"firstname"},"list":{"label":"createdBy","searchable":true,"sortable":true}},"updatedBy":{"edit":{"label":"updatedBy","description":"","placeholder":"","visible":false,"editable":true,"mainField":"firstname"},"list":{"label":"updatedBy","searchable":true,"sortable":true}},"documentId":{"edit":{},"list":{"label":"documentId","searchable":true,"sortable":true}}},"layouts":{"list":["id","Title","showId","track_id"],"edit":[[{"name":"Title","size":6},{"name":"showId","size":6}],[{"name":"track_id","size":6},{"name":"media_links","size":6}],[{"name":"Description","size":6},{"name":"StartTime","size":6}],[{"name":"EndTime","size":6},{"name":"Image","size":6}]]},"uid":"api::episode.episode"}	object	\N	\N
16	plugin_content_manager_configuration_content_types::api::tracklist-item.tracklist-item	{"settings":{"bulkable":true,"filterable":true,"searchable":true,"pageSize":10,"mainField":"Title","defaultSortBy":"Title","defaultSortOrder":"ASC"},"metadatas":{"id":{"edit":{},"list":{"label":"id","searchable":true,"sortable":true}},"Order":{"edit":{"label":"Order","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"Order","searchable":true,"sortable":true}},"Title":{"edit":{"label":"Title","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"Title","searchable":true,"sortable":true}},"Artist":{"edit":{"label":"Artist","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"Artist","searchable":true,"sortable":true}},"Album":{"edit":{"label":"Album","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"Album","searchable":true,"sortable":true}},"Player":{"edit":{"label":"Player","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"Player","searchable":true,"sortable":true}},"Source":{"edit":{"label":"Source","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"Source","searchable":true,"sortable":true}},"Started":{"edit":{"label":"Started","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"Started","searchable":true,"sortable":true}},"Stopped":{"edit":{"label":"Stopped","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"Stopped","searchable":true,"sortable":true}},"PlayTime":{"edit":{"label":"PlayTime","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"PlayTime","searchable":true,"sortable":true}},"track_id":{"edit":{"label":"track_id","description":"","placeholder":"","visible":true,"editable":true,"mainField":"Title"},"list":{"label":"track_id","searchable":true,"sortable":true}},"createdAt":{"edit":{"label":"createdAt","description":"","placeholder":"","visible":false,"editable":true},"list":{"label":"createdAt","searchable":true,"sortable":true}},"updatedAt":{"edit":{"label":"updatedAt","description":"","placeholder":"","visible":false,"editable":true},"list":{"label":"updatedAt","searchable":true,"sortable":true}},"createdBy":{"edit":{"label":"createdBy","description":"","placeholder":"","visible":false,"editable":true,"mainField":"firstname"},"list":{"label":"createdBy","searchable":true,"sortable":true}},"updatedBy":{"edit":{"label":"updatedBy","description":"","placeholder":"","visible":false,"editable":true,"mainField":"firstname"},"list":{"label":"updatedBy","searchable":true,"sortable":true}},"documentId":{"edit":{},"list":{"label":"documentId","searchable":true,"sortable":true}}},"layouts":{"list":["id","Order","Title","Artist"],"edit":[[{"name":"Order","size":4},{"name":"Title","size":6}],[{"name":"Artist","size":6},{"name":"Album","size":6}],[{"name":"Player","size":4},{"name":"Source","size":6}],[{"name":"Started","size":6},{"name":"Stopped","size":6}],[{"name":"PlayTime","size":4},{"name":"track_id","size":6}]]},"uid":"api::tracklist-item.tracklist-item"}	object	\N	\N
106	plugin_content_manager_configuration_content_types::api::media-link.media-link	{"settings":{"bulkable":true,"filterable":true,"searchable":true,"pageSize":10,"mainField":"Title","defaultSortBy":"Title","defaultSortOrder":"ASC"},"metadatas":{"id":{"edit":{},"list":{"label":"id","searchable":true,"sortable":true}},"Type":{"edit":{"label":"Type","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"Type","searchable":true,"sortable":true}},"url":{"edit":{"label":"url","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"url","searchable":false,"sortable":false}},"Title":{"edit":{"label":"Title","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"Title","searchable":true,"sortable":true}},"episode":{"edit":{"label":"episode","description":"","placeholder":"","visible":true,"editable":true,"mainField":"Title"},"list":{"label":"episode","searchable":true,"sortable":true}},"createdAt":{"edit":{"label":"createdAt","description":"","placeholder":"","visible":false,"editable":true},"list":{"label":"createdAt","searchable":true,"sortable":true}},"updatedAt":{"edit":{"label":"updatedAt","description":"","placeholder":"","visible":false,"editable":true},"list":{"label":"updatedAt","searchable":true,"sortable":true}},"createdBy":{"edit":{"label":"createdBy","description":"","placeholder":"","visible":false,"editable":true,"mainField":"firstname"},"list":{"label":"createdBy","searchable":true,"sortable":true}},"updatedBy":{"edit":{"label":"updatedBy","description":"","placeholder":"","visible":false,"editable":true,"mainField":"firstname"},"list":{"label":"updatedBy","searchable":true,"sortable":true}},"documentId":{"edit":{},"list":{"label":"documentId","searchable":true,"sortable":true}}},"layouts":{"list":["id","Type","Title","createdAt"],"edit":[[{"name":"Type","size":6},{"name":"url","size":6}],[{"name":"Title","size":6},{"name":"episode","size":6}]]},"uid":"api::media-link.media-link"}	object	\N	\N
83	core_admin_homepage-layout:1	{"version":1,"widgets":[{"uid":"plugin::content-manager.last-edited-entries","width":6},{"uid":"plugin::content-manager.last-published-entries","width":6},{"uid":"plugin::admin.profile-info","width":6},{"uid":"plugin::content-manager.chart-entries","width":6},{"uid":"plugin::admin.key-statistics","width":12}],"updatedAt":"2026-03-12T14:00:13.774Z"}	object	\N	\N
26	plugin_content_manager_configuration_content_types::admin::session	{"settings":{"bulkable":true,"filterable":true,"searchable":true,"pageSize":10,"mainField":"userId","defaultSortBy":"userId","defaultSortOrder":"ASC"},"metadatas":{"id":{"edit":{},"list":{"label":"id","searchable":true,"sortable":true}},"userId":{"edit":{"label":"userId","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"userId","searchable":true,"sortable":true}},"sessionId":{"edit":{"label":"sessionId","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"sessionId","searchable":true,"sortable":true}},"childId":{"edit":{"label":"childId","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"childId","searchable":true,"sortable":true}},"deviceId":{"edit":{"label":"deviceId","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"deviceId","searchable":true,"sortable":true}},"origin":{"edit":{"label":"origin","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"origin","searchable":true,"sortable":true}},"expiresAt":{"edit":{"label":"expiresAt","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"expiresAt","searchable":true,"sortable":true}},"absoluteExpiresAt":{"edit":{"label":"absoluteExpiresAt","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"absoluteExpiresAt","searchable":true,"sortable":true}},"status":{"edit":{"label":"status","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"status","searchable":true,"sortable":true}},"type":{"edit":{"label":"type","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"type","searchable":true,"sortable":true}},"createdAt":{"edit":{"label":"createdAt","description":"","placeholder":"","visible":false,"editable":true},"list":{"label":"createdAt","searchable":true,"sortable":true}},"updatedAt":{"edit":{"label":"updatedAt","description":"","placeholder":"","visible":false,"editable":true},"list":{"label":"updatedAt","searchable":true,"sortable":true}},"createdBy":{"edit":{"label":"createdBy","description":"","placeholder":"","visible":false,"editable":true,"mainField":"firstname"},"list":{"label":"createdBy","searchable":true,"sortable":true}},"updatedBy":{"edit":{"label":"updatedBy","description":"","placeholder":"","visible":false,"editable":true,"mainField":"firstname"},"list":{"label":"updatedBy","searchable":true,"sortable":true}},"documentId":{"edit":{},"list":{"label":"documentId","searchable":true,"sortable":true}}},"layouts":{"list":["id","userId","sessionId","childId"],"edit":[[{"name":"userId","size":6},{"name":"sessionId","size":6}],[{"name":"childId","size":6},{"name":"deviceId","size":6}],[{"name":"origin","size":6},{"name":"expiresAt","size":6}],[{"name":"absoluteExpiresAt","size":6},{"name":"status","size":6}],[{"name":"type","size":6}]]},"uid":"admin::session"}	object	\N	\N
17	plugin_content_manager_configuration_content_types::api::track.track	{"settings":{"bulkable":true,"filterable":true,"searchable":true,"pageSize":10,"mainField":"Title","defaultSortBy":"Title","defaultSortOrder":"ASC"},"metadatas":{"id":{"edit":{},"list":{"label":"id","searchable":true,"sortable":true}},"Title":{"edit":{"label":"Title","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"Title","searchable":true,"sortable":true}},"episode_id":{"edit":{"label":"episode_id","description":"","placeholder":"","visible":true,"editable":true,"mainField":"Title"},"list":{"label":"episode_id","searchable":true,"sortable":true}},"tracklist_items":{"edit":{"label":"tracklist_items","description":"","placeholder":"","visible":true,"editable":true,"mainField":"Title"},"list":{"label":"tracklist_items","searchable":false,"sortable":false}},"tracklist_items_import":{"edit":{"label":"tracklist_items_import","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"tracklist_items_import","searchable":false,"sortable":false}},"createdAt":{"edit":{"label":"createdAt","description":"","placeholder":"","visible":false,"editable":true},"list":{"label":"createdAt","searchable":true,"sortable":true}},"updatedAt":{"edit":{"label":"updatedAt","description":"","placeholder":"","visible":false,"editable":true},"list":{"label":"updatedAt","searchable":true,"sortable":true}},"createdBy":{"edit":{"label":"createdBy","description":"","placeholder":"","visible":false,"editable":true,"mainField":"firstname"},"list":{"label":"createdBy","searchable":true,"sortable":true}},"updatedBy":{"edit":{"label":"updatedBy","description":"","placeholder":"","visible":false,"editable":true,"mainField":"firstname"},"list":{"label":"updatedBy","searchable":true,"sortable":true}},"documentId":{"edit":{},"list":{"label":"documentId","searchable":true,"sortable":true}}},"layouts":{"list":["id","Title","episode_id","tracklist_items"],"edit":[[{"name":"Title","size":6},{"name":"episode_id","size":6}],[{"name":"tracklist_items","size":6},{"name":"tracklist_items_import","size":6}]]},"uid":"api::track.track"}	object	\N	\N
18	plugin_content_manager_configuration_content_types::plugin::users-permissions.user	{"settings":{"bulkable":true,"filterable":true,"searchable":true,"pageSize":10,"mainField":"username","defaultSortBy":"username","defaultSortOrder":"ASC"},"metadatas":{"id":{"edit":{},"list":{"label":"id","searchable":true,"sortable":true}},"username":{"edit":{"label":"username","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"username","searchable":true,"sortable":true}},"email":{"edit":{"label":"email","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"email","searchable":true,"sortable":true}},"provider":{"edit":{"label":"provider","description":"","placeholder":"","visible":false,"editable":true},"list":{"label":"provider","searchable":true,"sortable":true}},"password":{"edit":{"label":"password","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"password","searchable":true,"sortable":true}},"resetPasswordToken":{"edit":{"label":"resetPasswordToken","description":"","placeholder":"","visible":false,"editable":true},"list":{"label":"resetPasswordToken","searchable":true,"sortable":true}},"confirmationToken":{"edit":{"label":"confirmationToken","description":"","placeholder":"","visible":false,"editable":true},"list":{"label":"confirmationToken","searchable":true,"sortable":true}},"confirmed":{"edit":{"label":"confirmed","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"confirmed","searchable":true,"sortable":true}},"blocked":{"edit":{"label":"blocked","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"blocked","searchable":true,"sortable":true}},"role":{"edit":{"label":"role","description":"","placeholder":"","visible":true,"editable":true,"mainField":"name"},"list":{"label":"role","searchable":true,"sortable":true}},"first_name":{"edit":{"label":"first_name","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"first_name","searchable":true,"sortable":true}},"last_name":{"edit":{"label":"last_name","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"last_name","searchable":true,"sortable":true}},"phone_number":{"edit":{"label":"phone_number","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"phone_number","searchable":true,"sortable":true}},"userStatus":{"edit":{"label":"userStatus","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"userStatus","searchable":true,"sortable":true}},"createdAt":{"edit":{"label":"createdAt","description":"","placeholder":"","visible":false,"editable":true},"list":{"label":"createdAt","searchable":true,"sortable":true}},"updatedAt":{"edit":{"label":"updatedAt","description":"","placeholder":"","visible":false,"editable":true},"list":{"label":"updatedAt","searchable":true,"sortable":true}},"createdBy":{"edit":{"label":"createdBy","description":"","placeholder":"","visible":false,"editable":true,"mainField":"firstname"},"list":{"label":"createdBy","searchable":true,"sortable":true}},"updatedBy":{"edit":{"label":"updatedBy","description":"","placeholder":"","visible":false,"editable":true,"mainField":"firstname"},"list":{"label":"updatedBy","searchable":true,"sortable":true}},"documentId":{"edit":{},"list":{"label":"documentId","searchable":true,"sortable":true}}},"layouts":{"list":["id","username","email","confirmed"],"edit":[[{"name":"username","size":6},{"name":"email","size":6}],[{"name":"password","size":6},{"name":"confirmed","size":4}],[{"name":"blocked","size":4},{"name":"role","size":6}],[{"name":"first_name","size":6},{"name":"last_name","size":6}],[{"name":"phone_number","size":6},{"name":"userStatus","size":6}]]},"uid":"plugin::users-permissions.user"}	object	\N	\N
19	plugin_content_manager_configuration_content_types::admin::permission	{"settings":{"bulkable":true,"filterable":true,"searchable":true,"pageSize":10,"mainField":"action","defaultSortBy":"action","defaultSortOrder":"ASC"},"metadatas":{"id":{"edit":{},"list":{"label":"id","searchable":true,"sortable":true}},"action":{"edit":{"label":"action","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"action","searchable":true,"sortable":true}},"actionParameters":{"edit":{"label":"actionParameters","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"actionParameters","searchable":false,"sortable":false}},"subject":{"edit":{"label":"subject","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"subject","searchable":true,"sortable":true}},"properties":{"edit":{"label":"properties","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"properties","searchable":false,"sortable":false}},"conditions":{"edit":{"label":"conditions","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"conditions","searchable":false,"sortable":false}},"role":{"edit":{"label":"role","description":"","placeholder":"","visible":true,"editable":true,"mainField":"name"},"list":{"label":"role","searchable":true,"sortable":true}},"createdAt":{"edit":{"label":"createdAt","description":"","placeholder":"","visible":false,"editable":true},"list":{"label":"createdAt","searchable":true,"sortable":true}},"updatedAt":{"edit":{"label":"updatedAt","description":"","placeholder":"","visible":false,"editable":true},"list":{"label":"updatedAt","searchable":true,"sortable":true}},"createdBy":{"edit":{"label":"createdBy","description":"","placeholder":"","visible":false,"editable":true,"mainField":"firstname"},"list":{"label":"createdBy","searchable":true,"sortable":true}},"updatedBy":{"edit":{"label":"updatedBy","description":"","placeholder":"","visible":false,"editable":true,"mainField":"firstname"},"list":{"label":"updatedBy","searchable":true,"sortable":true}},"documentId":{"edit":{},"list":{"label":"documentId","searchable":true,"sortable":true}}},"layouts":{"list":["id","action","subject","role"],"edit":[[{"name":"action","size":6}],[{"name":"actionParameters","size":12}],[{"name":"subject","size":6}],[{"name":"properties","size":12}],[{"name":"conditions","size":12}],[{"name":"role","size":6}]]},"uid":"admin::permission"}	object	\N	\N
27	plugin_upload_settings	{"sizeOptimization":true,"responsiveDimensions":true,"autoOrientation":false,"aiMetadata":true}	object	\N	\N
28	plugin_upload_view_configuration	{"pageSize":10,"sort":"createdAt:DESC"}	object	\N	\N
30	plugin_i18n_default_locale	"en"	string	\N	\N
31	plugin_users-permissions_grant	{"email":{"icon":"envelope","enabled":true},"discord":{"icon":"discord","enabled":false,"key":"","secret":"","callbackUrl":"api/auth/discord/callback","scope":["identify","email"]},"facebook":{"icon":"facebook-square","enabled":false,"key":"","secret":"","callbackUrl":"api/auth/facebook/callback","scope":["email"]},"google":{"icon":"google","enabled":false,"key":"","secret":"","callbackUrl":"api/auth/google/callback","scope":["email"]},"github":{"icon":"github","enabled":false,"key":"","secret":"","callbackUrl":"api/auth/github/callback","scope":["user","user:email"]},"microsoft":{"icon":"windows","enabled":false,"key":"","secret":"","callbackUrl":"api/auth/microsoft/callback","scope":["user.read"]},"twitter":{"icon":"twitter","enabled":false,"key":"","secret":"","callbackUrl":"api/auth/twitter/callback"},"instagram":{"icon":"instagram","enabled":false,"key":"","secret":"","callbackUrl":"api/auth/instagram/callback","scope":["user_profile"]},"vk":{"icon":"vk","enabled":false,"key":"","secret":"","callbackUrl":"api/auth/vk/callback","scope":["email"]},"twitch":{"icon":"twitch","enabled":false,"key":"","secret":"","callbackUrl":"api/auth/twitch/callback","scope":["user:read:email"]},"linkedin":{"icon":"linkedin","enabled":false,"key":"","secret":"","callbackUrl":"api/auth/linkedin/callback","scope":["r_liteprofile","r_emailaddress"]},"cognito":{"icon":"aws","enabled":false,"key":"","secret":"","subdomain":"my.subdomain.com","callback":"api/auth/cognito/callback","scope":["email","openid","profile"]},"reddit":{"icon":"reddit","enabled":false,"key":"","secret":"","callback":"api/auth/reddit/callback","scope":["identity"]},"auth0":{"icon":"","enabled":false,"key":"","secret":"","subdomain":"my-tenant.eu","callback":"api/auth/auth0/callback","scope":["openid","email","profile"]},"cas":{"icon":"book","enabled":false,"key":"","secret":"","callback":"api/auth/cas/callback","scope":["openid email"],"subdomain":"my.subdomain.com/cas"},"patreon":{"icon":"","enabled":false,"key":"","secret":"","callback":"api/auth/patreon/callback","scope":["identity","identity[email]"]},"keycloak":{"icon":"","enabled":false,"key":"","secret":"","subdomain":"myKeycloakProvider.com/realms/myrealm","callback":"api/auth/keycloak/callback","scope":["openid","email","profile"]}}	object	\N	\N
32	plugin_users-permissions_email	{"reset_password":{"display":"Email.template.reset_password","icon":"sync","options":{"from":{"name":"Administration Panel","email":"no-reply@strapi.io"},"response_email":"","object":"Reset password","message":"<p>We heard that you lost your password. Sorry about that!</p>\\n\\n<p>But don’t worry! You can use the following link to reset your password:</p>\\n<p><%= URL %>?code=<%= TOKEN %></p>\\n\\n<p>Thanks.</p>"}},"email_confirmation":{"display":"Email.template.email_confirmation","icon":"check-square","options":{"from":{"name":"Administration Panel","email":"no-reply@strapi.io"},"response_email":"","object":"Account confirmation","message":"<p>Thank you for registering!</p>\\n\\n<p>You have to confirm your email address. Please click on the link below.</p>\\n\\n<p><%= URL %>?confirmation=<%= CODE %></p>\\n\\n<p>Thanks.</p>"}}}	object	\N	\N
33	plugin_users-permissions_advanced	{"unique_email":true,"allow_register":true,"email_confirmation":false,"email_reset_password":null,"email_confirmation_redirection":null,"default_role":"authenticated"}	object	\N	\N
62	plugin_content_manager_configuration_content_types::api::donation.donation	{"settings":{"bulkable":true,"filterable":true,"searchable":true,"pageSize":10,"mainField":"donor_name","defaultSortBy":"donor_name","defaultSortOrder":"ASC"},"metadatas":{"id":{"edit":{},"list":{"label":"id","searchable":true,"sortable":true}},"userId":{"edit":{"label":"userId","description":"","placeholder":"","visible":true,"editable":true,"mainField":"username"},"list":{"label":"userId","searchable":true,"sortable":true}},"amount":{"edit":{"label":"amount","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"amount","searchable":true,"sortable":true}},"processed_at":{"edit":{"label":"processed_at","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"processed_at","searchable":true,"sortable":true}},"donor_email":{"edit":{"label":"donor_email","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"donor_email","searchable":true,"sortable":true}},"donor_name":{"edit":{"label":"donor_name","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"donor_name","searchable":true,"sortable":true}},"stripe_payment_intent_id":{"edit":{"label":"stripe_payment_intent_id","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"stripe_payment_intent_id","searchable":true,"sortable":true}},"createdAt":{"edit":{"label":"createdAt","description":"","placeholder":"","visible":false,"editable":true},"list":{"label":"createdAt","searchable":true,"sortable":true}},"updatedAt":{"edit":{"label":"updatedAt","description":"","placeholder":"","visible":false,"editable":true},"list":{"label":"updatedAt","searchable":true,"sortable":true}},"createdBy":{"edit":{"label":"createdBy","description":"","placeholder":"","visible":false,"editable":true,"mainField":"firstname"},"list":{"label":"createdBy","searchable":true,"sortable":true}},"updatedBy":{"edit":{"label":"updatedBy","description":"","placeholder":"","visible":false,"editable":true,"mainField":"firstname"},"list":{"label":"updatedBy","searchable":true,"sortable":true}},"documentId":{"edit":{},"list":{"label":"documentId","searchable":true,"sortable":true}}},"layouts":{"list":["id","userId","amount","processed_at"],"edit":[[{"name":"userId","size":6},{"name":"amount","size":4}],[{"name":"processed_at","size":6},{"name":"donor_email","size":6}],[{"name":"donor_name","size":6},{"name":"stripe_payment_intent_id","size":6}]]},"uid":"api::donation.donation"}	object	\N	\N
29	plugin_upload_metrics	{"weeklySchedule":"57 9 2 * * 3","lastWeeklyUpdate":1773191621782}	object	\N	\N
20	plugin_content_manager_configuration_content_types::admin::user	{"settings":{"bulkable":true,"filterable":true,"searchable":true,"pageSize":10,"mainField":"firstname","defaultSortBy":"firstname","defaultSortOrder":"ASC"},"metadatas":{"id":{"edit":{},"list":{"label":"id","searchable":true,"sortable":true}},"firstname":{"edit":{"label":"firstname","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"firstname","searchable":true,"sortable":true}},"lastname":{"edit":{"label":"lastname","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"lastname","searchable":true,"sortable":true}},"username":{"edit":{"label":"username","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"username","searchable":true,"sortable":true}},"email":{"edit":{"label":"email","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"email","searchable":true,"sortable":true}},"password":{"edit":{"label":"password","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"password","searchable":true,"sortable":true}},"resetPasswordToken":{"edit":{"label":"resetPasswordToken","description":"","placeholder":"","visible":false,"editable":true},"list":{"label":"resetPasswordToken","searchable":true,"sortable":true}},"registrationToken":{"edit":{"label":"registrationToken","description":"","placeholder":"","visible":false,"editable":true},"list":{"label":"registrationToken","searchable":true,"sortable":true}},"isActive":{"edit":{"label":"isActive","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"isActive","searchable":true,"sortable":true}},"roles":{"edit":{"label":"roles","description":"","placeholder":"","visible":true,"editable":true,"mainField":"name"},"list":{"label":"roles","searchable":false,"sortable":false}},"blocked":{"edit":{"label":"blocked","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"blocked","searchable":true,"sortable":true}},"preferedLanguage":{"edit":{"label":"preferedLanguage","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"preferedLanguage","searchable":true,"sortable":true}},"createdAt":{"edit":{"label":"createdAt","description":"","placeholder":"","visible":false,"editable":true},"list":{"label":"createdAt","searchable":true,"sortable":true}},"updatedAt":{"edit":{"label":"updatedAt","description":"","placeholder":"","visible":false,"editable":true},"list":{"label":"updatedAt","searchable":true,"sortable":true}},"createdBy":{"edit":{"label":"createdBy","description":"","placeholder":"","visible":false,"editable":true,"mainField":"firstname"},"list":{"label":"createdBy","searchable":true,"sortable":true}},"updatedBy":{"edit":{"label":"updatedBy","description":"","placeholder":"","visible":false,"editable":true,"mainField":"firstname"},"list":{"label":"updatedBy","searchable":true,"sortable":true}},"documentId":{"edit":{},"list":{"label":"documentId","searchable":true,"sortable":true}}},"layouts":{"list":["id","firstname","lastname","username"],"edit":[[{"name":"firstname","size":6},{"name":"lastname","size":6}],[{"name":"username","size":6},{"name":"email","size":6}],[{"name":"password","size":6},{"name":"isActive","size":4}],[{"name":"roles","size":6},{"name":"blocked","size":4}],[{"name":"preferedLanguage","size":6}]]},"uid":"admin::user"}	object	\N	\N
40	ee_disabled_users	[]	object	\N	\N
39	core_persisted_tables	[{"name":"strapi_history_versions"}]	object	\N	\N
64	plugin_content_manager_configuration_content_types::api::subscription.subscription	{"settings":{"bulkable":true,"filterable":true,"searchable":true,"pageSize":10,"mainField":"documentId","defaultSortBy":"documentId","defaultSortOrder":"ASC"},"metadatas":{"id":{"edit":{},"list":{"label":"id","searchable":true,"sortable":true}},"user_id":{"edit":{"label":"user_id","description":"","placeholder":"","visible":true,"editable":true,"mainField":"username"},"list":{"label":"user_id","searchable":true,"sortable":true}},"supporter_status":{"edit":{"label":"supporter_status","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"supporter_status","searchable":true,"sortable":true}},"price":{"edit":{"label":"price","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"price","searchable":true,"sortable":true}},"period_start":{"edit":{"label":"period_start","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"period_start","searchable":true,"sortable":true}},"period_end":{"edit":{"label":"period_end","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"period_end","searchable":true,"sortable":true}},"stripe_subscription_id":{"edit":{"label":"stripe_subscription_id","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"stripe_subscription_id","searchable":true,"sortable":true}},"stripe_customer_id":{"edit":{"label":"stripe_customer_id","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"stripe_customer_id","searchable":true,"sortable":true}},"cancel_at_period_end":{"edit":{"label":"cancel_at_period_end","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"cancel_at_period_end","searchable":true,"sortable":true}},"createdAt":{"edit":{"label":"createdAt","description":"","placeholder":"","visible":false,"editable":true},"list":{"label":"createdAt","searchable":true,"sortable":true}},"updatedAt":{"edit":{"label":"updatedAt","description":"","placeholder":"","visible":false,"editable":true},"list":{"label":"updatedAt","searchable":true,"sortable":true}},"createdBy":{"edit":{"label":"createdBy","description":"","placeholder":"","visible":false,"editable":true,"mainField":"firstname"},"list":{"label":"createdBy","searchable":true,"sortable":true}},"updatedBy":{"edit":{"label":"updatedBy","description":"","placeholder":"","visible":false,"editable":true,"mainField":"firstname"},"list":{"label":"updatedBy","searchable":true,"sortable":true}},"documentId":{"edit":{},"list":{"label":"documentId","searchable":true,"sortable":true}}},"layouts":{"list":["id","user_id","supporter_status","price"],"edit":[[{"name":"user_id","size":6},{"name":"supporter_status","size":6}],[{"name":"price","size":4},{"name":"period_start","size":6}],[{"name":"period_end","size":6},{"name":"stripe_subscription_id","size":6}],[{"name":"stripe_customer_id","size":6},{"name":"cancel_at_period_end","size":4}]]},"uid":"api::subscription.subscription"}	object	\N	\N
52	plugin_documentation_config	{"restrictedAccess":false}	object	\N	\N
\.


--
-- Data for Name: strapi_database_schema; Type: TABLE DATA; Schema: strapi; Owner: strapi_user
--

COPY strapi.strapi_database_schema (id, schema, "time", hash) FROM stdin;
157	{"tables":[{"name":"files","indexes":[{"name":"upload_files_folder_path_index","columns":["folder_path"],"type":null},{"name":"upload_files_created_at_index","columns":["created_at"],"type":null},{"name":"upload_files_updated_at_index","columns":["updated_at"],"type":null},{"name":"upload_files_name_index","columns":["name"],"type":null},{"name":"upload_files_size_index","columns":["size"],"type":null},{"name":"upload_files_ext_index","columns":["ext"],"type":null},{"name":"files_documents_idx","columns":["document_id","locale","published_at"]},{"name":"files_created_by_id_fk","columns":["created_by_id"]},{"name":"files_updated_by_id_fk","columns":["updated_by_id"]}],"foreignKeys":[{"name":"files_created_by_id_fk","columns":["created_by_id"],"referencedTable":"admin_users","referencedColumns":["id"],"onDelete":"SET NULL"},{"name":"files_updated_by_id_fk","columns":["updated_by_id"],"referencedTable":"admin_users","referencedColumns":["id"],"onDelete":"SET NULL"}],"columns":[{"name":"id","type":"increments","args":[{"primary":true,"primaryKey":true}],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"document_id","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"name","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"alternative_text","type":"text","args":["longtext"],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"caption","type":"text","args":["longtext"],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"focal_point","type":"jsonb","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"width","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"height","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"formats","type":"jsonb","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"hash","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"ext","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"mime","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"size","type":"decimal","args":[10,2],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"url","type":"text","args":["longtext"],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"preview_url","type":"text","args":["longtext"],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"provider","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"provider_metadata","type":"jsonb","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"folder_path","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"created_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"updated_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"published_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"created_by_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"updated_by_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"locale","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false}]},{"name":"upload_folders","indexes":[{"name":"upload_folders_path_id_index","columns":["path_id"],"type":"unique"},{"name":"upload_folders_path_index","columns":["path"],"type":"unique"},{"name":"upload_folders_documents_idx","columns":["document_id","locale","published_at"]},{"name":"upload_folders_created_by_id_fk","columns":["created_by_id"]},{"name":"upload_folders_updated_by_id_fk","columns":["updated_by_id"]}],"foreignKeys":[{"name":"upload_folders_created_by_id_fk","columns":["created_by_id"],"referencedTable":"admin_users","referencedColumns":["id"],"onDelete":"SET NULL"},{"name":"upload_folders_updated_by_id_fk","columns":["updated_by_id"],"referencedTable":"admin_users","referencedColumns":["id"],"onDelete":"SET NULL"}],"columns":[{"name":"id","type":"increments","args":[{"primary":true,"primaryKey":true}],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"document_id","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"name","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"path_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"path","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"created_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"updated_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"published_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"created_by_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"updated_by_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"locale","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false}]},{"name":"i18n_locale","indexes":[{"name":"i18n_locale_documents_idx","columns":["document_id","locale","published_at"]},{"name":"i18n_locale_created_by_id_fk","columns":["created_by_id"]},{"name":"i18n_locale_updated_by_id_fk","columns":["updated_by_id"]}],"foreignKeys":[{"name":"i18n_locale_created_by_id_fk","columns":["created_by_id"],"referencedTable":"admin_users","referencedColumns":["id"],"onDelete":"SET NULL"},{"name":"i18n_locale_updated_by_id_fk","columns":["updated_by_id"],"referencedTable":"admin_users","referencedColumns":["id"],"onDelete":"SET NULL"}],"columns":[{"name":"id","type":"increments","args":[{"primary":true,"primaryKey":true}],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"document_id","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"name","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"code","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"created_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"updated_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"published_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"created_by_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"updated_by_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"locale","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false}]},{"name":"strapi_releases","indexes":[{"name":"strapi_releases_documents_idx","columns":["document_id","locale","published_at"]},{"name":"strapi_releases_created_by_id_fk","columns":["created_by_id"]},{"name":"strapi_releases_updated_by_id_fk","columns":["updated_by_id"]}],"foreignKeys":[{"name":"strapi_releases_created_by_id_fk","columns":["created_by_id"],"referencedTable":"admin_users","referencedColumns":["id"],"onDelete":"SET NULL"},{"name":"strapi_releases_updated_by_id_fk","columns":["updated_by_id"],"referencedTable":"admin_users","referencedColumns":["id"],"onDelete":"SET NULL"}],"columns":[{"name":"id","type":"increments","args":[{"primary":true,"primaryKey":true}],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"document_id","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"name","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"released_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"scheduled_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"timezone","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"status","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"created_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"updated_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"published_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"created_by_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"updated_by_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"locale","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false}]},{"name":"strapi_release_actions","indexes":[{"name":"strapi_release_actions_documents_idx","columns":["document_id","locale","published_at"]},{"name":"strapi_release_actions_created_by_id_fk","columns":["created_by_id"]},{"name":"strapi_release_actions_updated_by_id_fk","columns":["updated_by_id"]}],"foreignKeys":[{"name":"strapi_release_actions_created_by_id_fk","columns":["created_by_id"],"referencedTable":"admin_users","referencedColumns":["id"],"onDelete":"SET NULL"},{"name":"strapi_release_actions_updated_by_id_fk","columns":["updated_by_id"],"referencedTable":"admin_users","referencedColumns":["id"],"onDelete":"SET NULL"}],"columns":[{"name":"id","type":"increments","args":[{"primary":true,"primaryKey":true}],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"document_id","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"type","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"content_type","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"entry_document_id","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"locale","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"is_entry_valid","type":"boolean","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"created_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"updated_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"published_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"created_by_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"updated_by_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true}]},{"name":"strapi_workflows","indexes":[{"name":"strapi_workflows_documents_idx","columns":["document_id","locale","published_at"]},{"name":"strapi_workflows_created_by_id_fk","columns":["created_by_id"]},{"name":"strapi_workflows_updated_by_id_fk","columns":["updated_by_id"]}],"foreignKeys":[{"name":"strapi_workflows_created_by_id_fk","columns":["created_by_id"],"referencedTable":"admin_users","referencedColumns":["id"],"onDelete":"SET NULL"},{"name":"strapi_workflows_updated_by_id_fk","columns":["updated_by_id"],"referencedTable":"admin_users","referencedColumns":["id"],"onDelete":"SET NULL"}],"columns":[{"name":"id","type":"increments","args":[{"primary":true,"primaryKey":true}],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"document_id","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"name","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"content_types","type":"jsonb","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"created_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"updated_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"published_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"created_by_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"updated_by_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"locale","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false}]},{"name":"strapi_workflows_stages","indexes":[{"name":"strapi_workflows_stages_documents_idx","columns":["document_id","locale","published_at"]},{"name":"strapi_workflows_stages_created_by_id_fk","columns":["created_by_id"]},{"name":"strapi_workflows_stages_updated_by_id_fk","columns":["updated_by_id"]}],"foreignKeys":[{"name":"strapi_workflows_stages_created_by_id_fk","columns":["created_by_id"],"referencedTable":"admin_users","referencedColumns":["id"],"onDelete":"SET NULL"},{"name":"strapi_workflows_stages_updated_by_id_fk","columns":["updated_by_id"],"referencedTable":"admin_users","referencedColumns":["id"],"onDelete":"SET NULL"}],"columns":[{"name":"id","type":"increments","args":[{"primary":true,"primaryKey":true}],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"document_id","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"name","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"color","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"created_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"updated_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"published_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"created_by_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"updated_by_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"locale","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false}]},{"name":"up_permissions","indexes":[{"name":"up_permissions_documents_idx","columns":["document_id","locale","published_at"]},{"name":"up_permissions_created_by_id_fk","columns":["created_by_id"]},{"name":"up_permissions_updated_by_id_fk","columns":["updated_by_id"]}],"foreignKeys":[{"name":"up_permissions_created_by_id_fk","columns":["created_by_id"],"referencedTable":"admin_users","referencedColumns":["id"],"onDelete":"SET NULL"},{"name":"up_permissions_updated_by_id_fk","columns":["updated_by_id"],"referencedTable":"admin_users","referencedColumns":["id"],"onDelete":"SET NULL"}],"columns":[{"name":"id","type":"increments","args":[{"primary":true,"primaryKey":true}],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"document_id","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"action","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"created_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"updated_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"published_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"created_by_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"updated_by_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"locale","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false}]},{"name":"up_roles","indexes":[{"name":"up_roles_documents_idx","columns":["document_id","locale","published_at"]},{"name":"up_roles_created_by_id_fk","columns":["created_by_id"]},{"name":"up_roles_updated_by_id_fk","columns":["updated_by_id"]}],"foreignKeys":[{"name":"up_roles_created_by_id_fk","columns":["created_by_id"],"referencedTable":"admin_users","referencedColumns":["id"],"onDelete":"SET NULL"},{"name":"up_roles_updated_by_id_fk","columns":["updated_by_id"],"referencedTable":"admin_users","referencedColumns":["id"],"onDelete":"SET NULL"}],"columns":[{"name":"id","type":"increments","args":[{"primary":true,"primaryKey":true}],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"document_id","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"name","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"description","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"type","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"created_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"updated_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"published_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"created_by_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"updated_by_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"locale","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false}]},{"name":"up_users","indexes":[{"name":"up_users_documents_idx","columns":["document_id","locale","published_at"]},{"name":"up_users_created_by_id_fk","columns":["created_by_id"]},{"name":"up_users_updated_by_id_fk","columns":["updated_by_id"]}],"foreignKeys":[{"name":"up_users_created_by_id_fk","columns":["created_by_id"],"referencedTable":"admin_users","referencedColumns":["id"],"onDelete":"SET NULL"},{"name":"up_users_updated_by_id_fk","columns":["updated_by_id"],"referencedTable":"admin_users","referencedColumns":["id"],"onDelete":"SET NULL"}],"columns":[{"name":"id","type":"increments","args":[{"primary":true,"primaryKey":true}],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"document_id","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"username","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"email","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"provider","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"password","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"reset_password_token","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"confirmation_token","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"confirmed","type":"boolean","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"blocked","type":"boolean","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"first_name","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"last_name","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"phone_number","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"user_status","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"created_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"updated_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"published_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"created_by_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"updated_by_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"locale","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false}]},{"name":"donations","indexes":[{"name":"donations_documents_idx","columns":["document_id","locale","published_at"]},{"name":"donations_created_by_id_fk","columns":["created_by_id"]},{"name":"donations_updated_by_id_fk","columns":["updated_by_id"]}],"foreignKeys":[{"name":"donations_created_by_id_fk","columns":["created_by_id"],"referencedTable":"admin_users","referencedColumns":["id"],"onDelete":"SET NULL"},{"name":"donations_updated_by_id_fk","columns":["updated_by_id"],"referencedTable":"admin_users","referencedColumns":["id"],"onDelete":"SET NULL"}],"columns":[{"name":"id","type":"increments","args":[{"primary":true,"primaryKey":true}],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"document_id","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"amount","type":"decimal","args":[10,2],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"processed_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"donor_email","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"donor_name","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"stripe_payment_intent_id","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"created_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"updated_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"published_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"created_by_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"updated_by_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"locale","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false}]},{"name":"episodes","indexes":[{"name":"episodes_documents_idx","columns":["document_id","locale","published_at"]},{"name":"episodes_created_by_id_fk","columns":["created_by_id"]},{"name":"episodes_updated_by_id_fk","columns":["updated_by_id"]}],"foreignKeys":[{"name":"episodes_created_by_id_fk","columns":["created_by_id"],"referencedTable":"admin_users","referencedColumns":["id"],"onDelete":"SET NULL"},{"name":"episodes_updated_by_id_fk","columns":["updated_by_id"],"referencedTable":"admin_users","referencedColumns":["id"],"onDelete":"SET NULL"}],"columns":[{"name":"id","type":"increments","args":[{"primary":true,"primaryKey":true}],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"document_id","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"title","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"description","type":"text","args":["longtext"],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"start_time","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"end_time","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"created_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"updated_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"published_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"created_by_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"updated_by_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"locale","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false}]},{"name":"media_links","indexes":[{"name":"media_links_documents_idx","columns":["document_id","locale","published_at"]},{"name":"media_links_created_by_id_fk","columns":["created_by_id"]},{"name":"media_links_updated_by_id_fk","columns":["updated_by_id"]}],"foreignKeys":[{"name":"media_links_created_by_id_fk","columns":["created_by_id"],"referencedTable":"admin_users","referencedColumns":["id"],"onDelete":"SET NULL"},{"name":"media_links_updated_by_id_fk","columns":["updated_by_id"],"referencedTable":"admin_users","referencedColumns":["id"],"onDelete":"SET NULL"}],"columns":[{"name":"id","type":"increments","args":[{"primary":true,"primaryKey":true}],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"document_id","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"type","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"url","type":"jsonb","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"title","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"created_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"updated_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"published_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"created_by_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"updated_by_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"locale","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false}]},{"name":"shows","indexes":[{"name":"shows_documents_idx","columns":["document_id","locale","published_at"]},{"name":"shows_created_by_id_fk","columns":["created_by_id"]},{"name":"shows_updated_by_id_fk","columns":["updated_by_id"]}],"foreignKeys":[{"name":"shows_created_by_id_fk","columns":["created_by_id"],"referencedTable":"admin_users","referencedColumns":["id"],"onDelete":"SET NULL"},{"name":"shows_updated_by_id_fk","columns":["updated_by_id"],"referencedTable":"admin_users","referencedColumns":["id"],"onDelete":"SET NULL"}],"columns":[{"name":"id","type":"increments","args":[{"primary":true,"primaryKey":true}],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"document_id","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"title","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"start","type":"date","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"ends","type":"date","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"artists","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"description","type":"text","args":["longtext"],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"created_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"updated_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"published_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"created_by_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"updated_by_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"locale","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false}]},{"name":"subscriptions","indexes":[{"name":"subscriptions_documents_idx","columns":["document_id","locale","published_at"]},{"name":"subscriptions_created_by_id_fk","columns":["created_by_id"]},{"name":"subscriptions_updated_by_id_fk","columns":["updated_by_id"]}],"foreignKeys":[{"name":"subscriptions_created_by_id_fk","columns":["created_by_id"],"referencedTable":"admin_users","referencedColumns":["id"],"onDelete":"SET NULL"},{"name":"subscriptions_updated_by_id_fk","columns":["updated_by_id"],"referencedTable":"admin_users","referencedColumns":["id"],"onDelete":"SET NULL"}],"columns":[{"name":"id","type":"increments","args":[{"primary":true,"primaryKey":true}],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"document_id","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"supporter_status","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"price","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"period_start","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"period_end","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"stripe_subscription_id","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"stripe_customer_id","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"cancel_at_period_end","type":"boolean","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"created_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"updated_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"published_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"created_by_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"updated_by_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"locale","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false}]},{"name":"tags","indexes":[{"name":"tags_documents_idx","columns":["document_id","locale","published_at"]},{"name":"tags_created_by_id_fk","columns":["created_by_id"]},{"name":"tags_updated_by_id_fk","columns":["updated_by_id"]}],"foreignKeys":[{"name":"tags_created_by_id_fk","columns":["created_by_id"],"referencedTable":"admin_users","referencedColumns":["id"],"onDelete":"SET NULL"},{"name":"tags_updated_by_id_fk","columns":["updated_by_id"],"referencedTable":"admin_users","referencedColumns":["id"],"onDelete":"SET NULL"}],"columns":[{"name":"id","type":"increments","args":[{"primary":true,"primaryKey":true}],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"document_id","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"name","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"created_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"updated_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"published_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"created_by_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"updated_by_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"locale","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false}]},{"name":"tracks","indexes":[{"name":"tracks_documents_idx","columns":["document_id","locale","published_at"]},{"name":"tracks_created_by_id_fk","columns":["created_by_id"]},{"name":"tracks_updated_by_id_fk","columns":["updated_by_id"]}],"foreignKeys":[{"name":"tracks_created_by_id_fk","columns":["created_by_id"],"referencedTable":"admin_users","referencedColumns":["id"],"onDelete":"SET NULL"},{"name":"tracks_updated_by_id_fk","columns":["updated_by_id"],"referencedTable":"admin_users","referencedColumns":["id"],"onDelete":"SET NULL"}],"columns":[{"name":"id","type":"increments","args":[{"primary":true,"primaryKey":true}],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"document_id","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"title","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"created_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"updated_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"published_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"created_by_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"updated_by_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"locale","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false}]},{"name":"tracklist_items","indexes":[{"name":"tracklist_items_documents_idx","columns":["document_id","locale","published_at"]},{"name":"tracklist_items_created_by_id_fk","columns":["created_by_id"]},{"name":"tracklist_items_updated_by_id_fk","columns":["updated_by_id"]}],"foreignKeys":[{"name":"tracklist_items_created_by_id_fk","columns":["created_by_id"],"referencedTable":"admin_users","referencedColumns":["id"],"onDelete":"SET NULL"},{"name":"tracklist_items_updated_by_id_fk","columns":["updated_by_id"],"referencedTable":"admin_users","referencedColumns":["id"],"onDelete":"SET NULL"}],"columns":[{"name":"id","type":"increments","args":[{"primary":true,"primaryKey":true}],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"document_id","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"order","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"title","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"artist","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"album","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"player","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"source","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"started","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"stopped","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"play_time","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"created_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"updated_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"published_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"created_by_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"updated_by_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"locale","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false}]},{"name":"admin_permissions","indexes":[{"name":"admin_permissions_documents_idx","columns":["document_id","locale","published_at"]},{"name":"admin_permissions_created_by_id_fk","columns":["created_by_id"]},{"name":"admin_permissions_updated_by_id_fk","columns":["updated_by_id"]}],"foreignKeys":[{"name":"admin_permissions_created_by_id_fk","columns":["created_by_id"],"referencedTable":"admin_users","referencedColumns":["id"],"onDelete":"SET NULL"},{"name":"admin_permissions_updated_by_id_fk","columns":["updated_by_id"],"referencedTable":"admin_users","referencedColumns":["id"],"onDelete":"SET NULL"}],"columns":[{"name":"id","type":"increments","args":[{"primary":true,"primaryKey":true}],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"document_id","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"action","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"action_parameters","type":"jsonb","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"subject","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"properties","type":"jsonb","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"conditions","type":"jsonb","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"created_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"updated_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"published_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"created_by_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"updated_by_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"locale","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false}]},{"name":"admin_users","indexes":[{"name":"admin_users_documents_idx","columns":["document_id","locale","published_at"]},{"name":"admin_users_created_by_id_fk","columns":["created_by_id"]},{"name":"admin_users_updated_by_id_fk","columns":["updated_by_id"]}],"foreignKeys":[{"name":"admin_users_created_by_id_fk","columns":["created_by_id"],"referencedTable":"admin_users","referencedColumns":["id"],"onDelete":"SET NULL"},{"name":"admin_users_updated_by_id_fk","columns":["updated_by_id"],"referencedTable":"admin_users","referencedColumns":["id"],"onDelete":"SET NULL"}],"columns":[{"name":"id","type":"increments","args":[{"primary":true,"primaryKey":true}],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"document_id","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"firstname","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"lastname","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"username","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"email","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"password","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"reset_password_token","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"registration_token","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"is_active","type":"boolean","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"blocked","type":"boolean","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"prefered_language","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"created_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"updated_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"published_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"created_by_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"updated_by_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"locale","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false}]},{"name":"admin_roles","indexes":[{"name":"admin_roles_documents_idx","columns":["document_id","locale","published_at"]},{"name":"admin_roles_created_by_id_fk","columns":["created_by_id"]},{"name":"admin_roles_updated_by_id_fk","columns":["updated_by_id"]}],"foreignKeys":[{"name":"admin_roles_created_by_id_fk","columns":["created_by_id"],"referencedTable":"admin_users","referencedColumns":["id"],"onDelete":"SET NULL"},{"name":"admin_roles_updated_by_id_fk","columns":["updated_by_id"],"referencedTable":"admin_users","referencedColumns":["id"],"onDelete":"SET NULL"}],"columns":[{"name":"id","type":"increments","args":[{"primary":true,"primaryKey":true}],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"document_id","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"name","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"code","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"description","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"created_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"updated_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"published_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"created_by_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"updated_by_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"locale","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false}]},{"name":"strapi_api_tokens","indexes":[{"name":"strapi_api_tokens_documents_idx","columns":["document_id","locale","published_at"]},{"name":"strapi_api_tokens_created_by_id_fk","columns":["created_by_id"]},{"name":"strapi_api_tokens_updated_by_id_fk","columns":["updated_by_id"]}],"foreignKeys":[{"name":"strapi_api_tokens_created_by_id_fk","columns":["created_by_id"],"referencedTable":"admin_users","referencedColumns":["id"],"onDelete":"SET NULL"},{"name":"strapi_api_tokens_updated_by_id_fk","columns":["updated_by_id"],"referencedTable":"admin_users","referencedColumns":["id"],"onDelete":"SET NULL"}],"columns":[{"name":"id","type":"increments","args":[{"primary":true,"primaryKey":true}],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"document_id","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"name","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"description","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"type","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"access_key","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"encrypted_key","type":"text","args":["longtext"],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"last_used_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"expires_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"lifespan","type":"bigInteger","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"created_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"updated_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"published_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"created_by_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"updated_by_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"locale","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false}]},{"name":"strapi_api_token_permissions","indexes":[{"name":"strapi_api_token_permissions_documents_idx","columns":["document_id","locale","published_at"]},{"name":"strapi_api_token_permissions_created_by_id_fk","columns":["created_by_id"]},{"name":"strapi_api_token_permissions_updated_by_id_fk","columns":["updated_by_id"]}],"foreignKeys":[{"name":"strapi_api_token_permissions_created_by_id_fk","columns":["created_by_id"],"referencedTable":"admin_users","referencedColumns":["id"],"onDelete":"SET NULL"},{"name":"strapi_api_token_permissions_updated_by_id_fk","columns":["updated_by_id"],"referencedTable":"admin_users","referencedColumns":["id"],"onDelete":"SET NULL"}],"columns":[{"name":"id","type":"increments","args":[{"primary":true,"primaryKey":true}],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"document_id","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"action","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"created_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"updated_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"published_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"created_by_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"updated_by_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"locale","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false}]},{"name":"strapi_transfer_tokens","indexes":[{"name":"strapi_transfer_tokens_documents_idx","columns":["document_id","locale","published_at"]},{"name":"strapi_transfer_tokens_created_by_id_fk","columns":["created_by_id"]},{"name":"strapi_transfer_tokens_updated_by_id_fk","columns":["updated_by_id"]}],"foreignKeys":[{"name":"strapi_transfer_tokens_created_by_id_fk","columns":["created_by_id"],"referencedTable":"admin_users","referencedColumns":["id"],"onDelete":"SET NULL"},{"name":"strapi_transfer_tokens_updated_by_id_fk","columns":["updated_by_id"],"referencedTable":"admin_users","referencedColumns":["id"],"onDelete":"SET NULL"}],"columns":[{"name":"id","type":"increments","args":[{"primary":true,"primaryKey":true}],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"document_id","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"name","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"description","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"access_key","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"last_used_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"expires_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"lifespan","type":"bigInteger","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"created_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"updated_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"published_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"created_by_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"updated_by_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"locale","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false}]},{"name":"strapi_transfer_token_permissions","indexes":[{"name":"strapi_transfer_token_permissions_documents_idx","columns":["document_id","locale","published_at"]},{"name":"strapi_transfer_token_permissions_created_by_id_fk","columns":["created_by_id"]},{"name":"strapi_transfer_token_permissions_updated_by_id_fk","columns":["updated_by_id"]}],"foreignKeys":[{"name":"strapi_transfer_token_permissions_created_by_id_fk","columns":["created_by_id"],"referencedTable":"admin_users","referencedColumns":["id"],"onDelete":"SET NULL"},{"name":"strapi_transfer_token_permissions_updated_by_id_fk","columns":["updated_by_id"],"referencedTable":"admin_users","referencedColumns":["id"],"onDelete":"SET NULL"}],"columns":[{"name":"id","type":"increments","args":[{"primary":true,"primaryKey":true}],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"document_id","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"action","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"created_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"updated_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"published_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"created_by_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"updated_by_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"locale","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false}]},{"name":"strapi_sessions","indexes":[{"name":"strapi_sessions_documents_idx","columns":["document_id","locale","published_at"]},{"name":"strapi_sessions_created_by_id_fk","columns":["created_by_id"]},{"name":"strapi_sessions_updated_by_id_fk","columns":["updated_by_id"]}],"foreignKeys":[{"name":"strapi_sessions_created_by_id_fk","columns":["created_by_id"],"referencedTable":"admin_users","referencedColumns":["id"],"onDelete":"SET NULL"},{"name":"strapi_sessions_updated_by_id_fk","columns":["updated_by_id"],"referencedTable":"admin_users","referencedColumns":["id"],"onDelete":"SET NULL"}],"columns":[{"name":"id","type":"increments","args":[{"primary":true,"primaryKey":true}],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"document_id","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"user_id","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"session_id","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"child_id","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"device_id","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"origin","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"expires_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"absolute_expires_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"status","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"type","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"created_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"updated_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"published_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"created_by_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"updated_by_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"locale","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false}]},{"name":"strapi_audit_logs","indexes":[{"name":"strapi_audit_logs_documents_idx","columns":["document_id","locale","published_at"]},{"name":"strapi_audit_logs_created_by_id_fk","columns":["created_by_id"]},{"name":"strapi_audit_logs_updated_by_id_fk","columns":["updated_by_id"]}],"foreignKeys":[{"name":"strapi_audit_logs_created_by_id_fk","columns":["created_by_id"],"referencedTable":"admin_users","referencedColumns":["id"],"onDelete":"SET NULL"},{"name":"strapi_audit_logs_updated_by_id_fk","columns":["updated_by_id"],"referencedTable":"admin_users","referencedColumns":["id"],"onDelete":"SET NULL"}],"columns":[{"name":"id","type":"increments","args":[{"primary":true,"primaryKey":true}],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"document_id","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"action","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"date","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"payload","type":"jsonb","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"created_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"updated_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"published_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"created_by_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"updated_by_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"locale","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false}]},{"name":"strapi_core_store_settings","indexes":[],"foreignKeys":[],"columns":[{"name":"id","type":"increments","args":[{"primary":true,"primaryKey":true}],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"key","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"value","type":"text","args":["longtext"],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"type","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"environment","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"tag","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false}]},{"name":"strapi_webhooks","indexes":[],"foreignKeys":[],"columns":[{"name":"id","type":"increments","args":[{"primary":true,"primaryKey":true}],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"name","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"url","type":"text","args":["longtext"],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"headers","type":"jsonb","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"events","type":"jsonb","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"enabled","type":"boolean","args":[],"defaultTo":null,"notNullable":false,"unsigned":false}]},{"name":"strapi_history_versions","indexes":[{"name":"strapi_history_versions_created_by_id_fk","columns":["created_by_id"]}],"foreignKeys":[{"name":"strapi_history_versions_created_by_id_fk","columns":["created_by_id"],"referencedTable":"admin_users","referencedColumns":["id"],"onDelete":"SET NULL"}],"columns":[{"name":"id","type":"increments","args":[{"primary":true,"primaryKey":true}],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"content_type","type":"string","args":[],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"related_document_id","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"locale","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"status","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"data","type":"jsonb","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"schema","type":"jsonb","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"created_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"created_by_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true}]},{"name":"strapi_ai_metadata_jobs","indexes":[],"foreignKeys":[],"columns":[{"name":"id","type":"increments","args":[{"primary":true,"primaryKey":true}],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"status","type":"string","args":[],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"created_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"completed_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false}]},{"name":"strapi_ai_localization_jobs","indexes":[],"foreignKeys":[],"columns":[{"name":"id","type":"increments","args":[{"primary":true,"primaryKey":true}],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"content_type","type":"string","args":[],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"related_document_id","type":"string","args":[],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"source_locale","type":"string","args":[],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"target_locales","type":"jsonb","args":[],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"status","type":"string","args":[],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"created_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"updated_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false}]},{"name":"files_related_mph","indexes":[{"name":"files_related_mph_fk","columns":["file_id"]},{"name":"files_related_mph_oidx","columns":["order"]},{"name":"files_related_mph_idix","columns":["related_id"]}],"foreignKeys":[{"name":"files_related_mph_fk","columns":["file_id"],"referencedColumns":["id"],"referencedTable":"files","onDelete":"CASCADE"}],"columns":[{"name":"id","type":"increments","args":[{"primary":true,"primaryKey":true}],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"file_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"related_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"related_type","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"field","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"order","type":"double","args":[],"defaultTo":null,"notNullable":false,"unsigned":true}]},{"name":"files_folder_lnk","indexes":[{"name":"files_folder_lnk_fk","columns":["file_id"]},{"name":"files_folder_lnk_ifk","columns":["folder_id"]},{"name":"files_folder_lnk_uq","columns":["file_id","folder_id"],"type":"unique"},{"name":"files_folder_lnk_oifk","columns":["file_ord"]}],"foreignKeys":[{"name":"files_folder_lnk_fk","columns":["file_id"],"referencedColumns":["id"],"referencedTable":"files","onDelete":"CASCADE"},{"name":"files_folder_lnk_ifk","columns":["folder_id"],"referencedColumns":["id"],"referencedTable":"upload_folders","onDelete":"CASCADE"}],"columns":[{"name":"id","type":"increments","args":[{"primary":true,"primaryKey":true}],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"file_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"folder_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"file_ord","type":"double","args":[],"defaultTo":null,"notNullable":false,"unsigned":true}]},{"name":"upload_folders_parent_lnk","indexes":[{"name":"upload_folders_parent_lnk_fk","columns":["folder_id"]},{"name":"upload_folders_parent_lnk_ifk","columns":["inv_folder_id"]},{"name":"upload_folders_parent_lnk_uq","columns":["folder_id","inv_folder_id"],"type":"unique"},{"name":"upload_folders_parent_lnk_oifk","columns":["folder_ord"]}],"foreignKeys":[{"name":"upload_folders_parent_lnk_fk","columns":["folder_id"],"referencedColumns":["id"],"referencedTable":"upload_folders","onDelete":"CASCADE"},{"name":"upload_folders_parent_lnk_ifk","columns":["inv_folder_id"],"referencedColumns":["id"],"referencedTable":"upload_folders","onDelete":"CASCADE"}],"columns":[{"name":"id","type":"increments","args":[{"primary":true,"primaryKey":true}],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"folder_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"inv_folder_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"folder_ord","type":"double","args":[],"defaultTo":null,"notNullable":false,"unsigned":true}]},{"name":"strapi_release_actions_release_lnk","indexes":[{"name":"strapi_release_actions_release_lnk_fk","columns":["release_action_id"]},{"name":"strapi_release_actions_release_lnk_ifk","columns":["release_id"]},{"name":"strapi_release_actions_release_lnk_uq","columns":["release_action_id","release_id"],"type":"unique"},{"name":"strapi_release_actions_release_lnk_oifk","columns":["release_action_ord"]}],"foreignKeys":[{"name":"strapi_release_actions_release_lnk_fk","columns":["release_action_id"],"referencedColumns":["id"],"referencedTable":"strapi_release_actions","onDelete":"CASCADE"},{"name":"strapi_release_actions_release_lnk_ifk","columns":["release_id"],"referencedColumns":["id"],"referencedTable":"strapi_releases","onDelete":"CASCADE"}],"columns":[{"name":"id","type":"increments","args":[{"primary":true,"primaryKey":true}],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"release_action_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"release_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"release_action_ord","type":"double","args":[],"defaultTo":null,"notNullable":false,"unsigned":true}]},{"name":"strapi_workflows_stage_required_to_publish_lnk","indexes":[{"name":"strapi_workflows_stage_required_to_publish_lnk_fk","columns":["workflow_id"]},{"name":"strapi_workflows_stage_required_to_publish_lnk_ifk","columns":["workflow_stage_id"]},{"name":"strapi_workflows_stage_required_to_publish_lnk_uq","columns":["workflow_id","workflow_stage_id"],"type":"unique"}],"foreignKeys":[{"name":"strapi_workflows_stage_required_to_publish_lnk_fk","columns":["workflow_id"],"referencedColumns":["id"],"referencedTable":"strapi_workflows","onDelete":"CASCADE"},{"name":"strapi_workflows_stage_required_to_publish_lnk_ifk","columns":["workflow_stage_id"],"referencedColumns":["id"],"referencedTable":"strapi_workflows_stages","onDelete":"CASCADE"}],"columns":[{"name":"id","type":"increments","args":[{"primary":true,"primaryKey":true}],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"workflow_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"workflow_stage_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true}]},{"name":"strapi_workflows_stages_workflow_lnk","indexes":[{"name":"strapi_workflows_stages_workflow_lnk_fk","columns":["workflow_stage_id"]},{"name":"strapi_workflows_stages_workflow_lnk_ifk","columns":["workflow_id"]},{"name":"strapi_workflows_stages_workflow_lnk_uq","columns":["workflow_stage_id","workflow_id"],"type":"unique"},{"name":"strapi_workflows_stages_workflow_lnk_oifk","columns":["workflow_stage_ord"]}],"foreignKeys":[{"name":"strapi_workflows_stages_workflow_lnk_fk","columns":["workflow_stage_id"],"referencedColumns":["id"],"referencedTable":"strapi_workflows_stages","onDelete":"CASCADE"},{"name":"strapi_workflows_stages_workflow_lnk_ifk","columns":["workflow_id"],"referencedColumns":["id"],"referencedTable":"strapi_workflows","onDelete":"CASCADE"}],"columns":[{"name":"id","type":"increments","args":[{"primary":true,"primaryKey":true}],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"workflow_stage_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"workflow_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"workflow_stage_ord","type":"double","args":[],"defaultTo":null,"notNullable":false,"unsigned":true}]},{"name":"strapi_workflows_stages_permissions_lnk","indexes":[{"name":"strapi_workflows_stages_permissions_lnk_fk","columns":["workflow_stage_id"]},{"name":"strapi_workflows_stages_permissions_lnk_ifk","columns":["permission_id"]},{"name":"strapi_workflows_stages_permissions_lnk_uq","columns":["workflow_stage_id","permission_id"],"type":"unique"},{"name":"strapi_workflows_stages_permissions_lnk_ofk","columns":["permission_ord"]}],"foreignKeys":[{"name":"strapi_workflows_stages_permissions_lnk_fk","columns":["workflow_stage_id"],"referencedColumns":["id"],"referencedTable":"strapi_workflows_stages","onDelete":"CASCADE"},{"name":"strapi_workflows_stages_permissions_lnk_ifk","columns":["permission_id"],"referencedColumns":["id"],"referencedTable":"admin_permissions","onDelete":"CASCADE"}],"columns":[{"name":"id","type":"increments","args":[{"primary":true,"primaryKey":true}],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"workflow_stage_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"permission_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"permission_ord","type":"double","args":[],"defaultTo":null,"notNullable":false,"unsigned":true}]},{"name":"up_permissions_role_lnk","indexes":[{"name":"up_permissions_role_lnk_fk","columns":["permission_id"]},{"name":"up_permissions_role_lnk_ifk","columns":["role_id"]},{"name":"up_permissions_role_lnk_uq","columns":["permission_id","role_id"],"type":"unique"},{"name":"up_permissions_role_lnk_oifk","columns":["permission_ord"]}],"foreignKeys":[{"name":"up_permissions_role_lnk_fk","columns":["permission_id"],"referencedColumns":["id"],"referencedTable":"up_permissions","onDelete":"CASCADE"},{"name":"up_permissions_role_lnk_ifk","columns":["role_id"],"referencedColumns":["id"],"referencedTable":"up_roles","onDelete":"CASCADE"}],"columns":[{"name":"id","type":"increments","args":[{"primary":true,"primaryKey":true}],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"permission_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"role_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"permission_ord","type":"double","args":[],"defaultTo":null,"notNullable":false,"unsigned":true}]},{"name":"up_users_role_lnk","indexes":[{"name":"up_users_role_lnk_fk","columns":["user_id"]},{"name":"up_users_role_lnk_ifk","columns":["role_id"]},{"name":"up_users_role_lnk_uq","columns":["user_id","role_id"],"type":"unique"},{"name":"up_users_role_lnk_oifk","columns":["user_ord"]}],"foreignKeys":[{"name":"up_users_role_lnk_fk","columns":["user_id"],"referencedColumns":["id"],"referencedTable":"up_users","onDelete":"CASCADE"},{"name":"up_users_role_lnk_ifk","columns":["role_id"],"referencedColumns":["id"],"referencedTable":"up_roles","onDelete":"CASCADE"}],"columns":[{"name":"id","type":"increments","args":[{"primary":true,"primaryKey":true}],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"user_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"role_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"user_ord","type":"double","args":[],"defaultTo":null,"notNullable":false,"unsigned":true}]},{"name":"donations_user_id_lnk","indexes":[{"name":"donations_user_id_lnk_fk","columns":["donation_id"]},{"name":"donations_user_id_lnk_ifk","columns":["user_id"]},{"name":"donations_user_id_lnk_uq","columns":["donation_id","user_id"],"type":"unique"}],"foreignKeys":[{"name":"donations_user_id_lnk_fk","columns":["donation_id"],"referencedColumns":["id"],"referencedTable":"donations","onDelete":"CASCADE"},{"name":"donations_user_id_lnk_ifk","columns":["user_id"],"referencedColumns":["id"],"referencedTable":"up_users","onDelete":"CASCADE"}],"columns":[{"name":"id","type":"increments","args":[{"primary":true,"primaryKey":true}],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"donation_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"user_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true}]},{"name":"episodes_show_id_lnk","indexes":[{"name":"episodes_show_id_lnk_fk","columns":["episode_id"]},{"name":"episodes_show_id_lnk_ifk","columns":["show_id"]},{"name":"episodes_show_id_lnk_uq","columns":["episode_id","show_id"],"type":"unique"},{"name":"episodes_show_id_lnk_oifk","columns":["episode_ord"]}],"foreignKeys":[{"name":"episodes_show_id_lnk_fk","columns":["episode_id"],"referencedColumns":["id"],"referencedTable":"episodes","onDelete":"CASCADE"},{"name":"episodes_show_id_lnk_ifk","columns":["show_id"],"referencedColumns":["id"],"referencedTable":"shows","onDelete":"CASCADE"}],"columns":[{"name":"id","type":"increments","args":[{"primary":true,"primaryKey":true}],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"episode_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"show_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"episode_ord","type":"double","args":[],"defaultTo":null,"notNullable":false,"unsigned":true}]},{"name":"media_links_episode_lnk","indexes":[{"name":"media_links_episode_lnk_fk","columns":["media_link_id"]},{"name":"media_links_episode_lnk_ifk","columns":["episode_id"]},{"name":"media_links_episode_lnk_uq","columns":["media_link_id","episode_id"],"type":"unique"},{"name":"media_links_episode_lnk_oifk","columns":["media_link_ord"]}],"foreignKeys":[{"name":"media_links_episode_lnk_fk","columns":["media_link_id"],"referencedColumns":["id"],"referencedTable":"media_links","onDelete":"CASCADE"},{"name":"media_links_episode_lnk_ifk","columns":["episode_id"],"referencedColumns":["id"],"referencedTable":"episodes","onDelete":"CASCADE"}],"columns":[{"name":"id","type":"increments","args":[{"primary":true,"primaryKey":true}],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"media_link_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"episode_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"media_link_ord","type":"double","args":[],"defaultTo":null,"notNullable":false,"unsigned":true}]},{"name":"shows_tags_lnk","indexes":[{"name":"shows_tags_lnk_fk","columns":["show_id"]},{"name":"shows_tags_lnk_ifk","columns":["tag_id"]},{"name":"shows_tags_lnk_uq","columns":["show_id","tag_id"],"type":"unique"},{"name":"shows_tags_lnk_ofk","columns":["tag_ord"]}],"foreignKeys":[{"name":"shows_tags_lnk_fk","columns":["show_id"],"referencedColumns":["id"],"referencedTable":"shows","onDelete":"CASCADE"},{"name":"shows_tags_lnk_ifk","columns":["tag_id"],"referencedColumns":["id"],"referencedTable":"tags","onDelete":"CASCADE"}],"columns":[{"name":"id","type":"increments","args":[{"primary":true,"primaryKey":true}],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"show_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"tag_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"tag_ord","type":"double","args":[],"defaultTo":null,"notNullable":false,"unsigned":true}]},{"name":"subscriptions_user_id_lnk","indexes":[{"name":"subscriptions_user_id_lnk_fk","columns":["subscription_id"]},{"name":"subscriptions_user_id_lnk_ifk","columns":["user_id"]},{"name":"subscriptions_user_id_lnk_uq","columns":["subscription_id","user_id"],"type":"unique"}],"foreignKeys":[{"name":"subscriptions_user_id_lnk_fk","columns":["subscription_id"],"referencedColumns":["id"],"referencedTable":"subscriptions","onDelete":"CASCADE"},{"name":"subscriptions_user_id_lnk_ifk","columns":["user_id"],"referencedColumns":["id"],"referencedTable":"up_users","onDelete":"CASCADE"}],"columns":[{"name":"id","type":"increments","args":[{"primary":true,"primaryKey":true}],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"subscription_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"user_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true}]},{"name":"tracks_episode_id_lnk","indexes":[{"name":"tracks_episode_id_lnk_fk","columns":["track_id"]},{"name":"tracks_episode_id_lnk_ifk","columns":["episode_id"]},{"name":"tracks_episode_id_lnk_uq","columns":["track_id","episode_id"],"type":"unique"}],"foreignKeys":[{"name":"tracks_episode_id_lnk_fk","columns":["track_id"],"referencedColumns":["id"],"referencedTable":"tracks","onDelete":"CASCADE"},{"name":"tracks_episode_id_lnk_ifk","columns":["episode_id"],"referencedColumns":["id"],"referencedTable":"episodes","onDelete":"CASCADE"}],"columns":[{"name":"id","type":"increments","args":[{"primary":true,"primaryKey":true}],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"track_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"episode_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true}]},{"name":"tracklist_items_track_id_lnk","indexes":[{"name":"tracklist_items_track_id_lnk_fk","columns":["tracklist_item_id"]},{"name":"tracklist_items_track_id_lnk_ifk","columns":["track_id"]},{"name":"tracklist_items_track_id_lnk_uq","columns":["tracklist_item_id","track_id"],"type":"unique"},{"name":"tracklist_items_track_id_lnk_oifk","columns":["tracklist_item_ord"]}],"foreignKeys":[{"name":"tracklist_items_track_id_lnk_fk","columns":["tracklist_item_id"],"referencedColumns":["id"],"referencedTable":"tracklist_items","onDelete":"CASCADE"},{"name":"tracklist_items_track_id_lnk_ifk","columns":["track_id"],"referencedColumns":["id"],"referencedTable":"tracks","onDelete":"CASCADE"}],"columns":[{"name":"id","type":"increments","args":[{"primary":true,"primaryKey":true}],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"tracklist_item_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"track_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"tracklist_item_ord","type":"double","args":[],"defaultTo":null,"notNullable":false,"unsigned":true}]},{"name":"admin_permissions_role_lnk","indexes":[{"name":"admin_permissions_role_lnk_fk","columns":["permission_id"]},{"name":"admin_permissions_role_lnk_ifk","columns":["role_id"]},{"name":"admin_permissions_role_lnk_uq","columns":["permission_id","role_id"],"type":"unique"},{"name":"admin_permissions_role_lnk_oifk","columns":["permission_ord"]}],"foreignKeys":[{"name":"admin_permissions_role_lnk_fk","columns":["permission_id"],"referencedColumns":["id"],"referencedTable":"admin_permissions","onDelete":"CASCADE"},{"name":"admin_permissions_role_lnk_ifk","columns":["role_id"],"referencedColumns":["id"],"referencedTable":"admin_roles","onDelete":"CASCADE"}],"columns":[{"name":"id","type":"increments","args":[{"primary":true,"primaryKey":true}],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"permission_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"role_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"permission_ord","type":"double","args":[],"defaultTo":null,"notNullable":false,"unsigned":true}]},{"name":"admin_users_roles_lnk","indexes":[{"name":"admin_users_roles_lnk_fk","columns":["user_id"]},{"name":"admin_users_roles_lnk_ifk","columns":["role_id"]},{"name":"admin_users_roles_lnk_uq","columns":["user_id","role_id"],"type":"unique"},{"name":"admin_users_roles_lnk_ofk","columns":["role_ord"]},{"name":"admin_users_roles_lnk_oifk","columns":["user_ord"]}],"foreignKeys":[{"name":"admin_users_roles_lnk_fk","columns":["user_id"],"referencedColumns":["id"],"referencedTable":"admin_users","onDelete":"CASCADE"},{"name":"admin_users_roles_lnk_ifk","columns":["role_id"],"referencedColumns":["id"],"referencedTable":"admin_roles","onDelete":"CASCADE"}],"columns":[{"name":"id","type":"increments","args":[{"primary":true,"primaryKey":true}],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"user_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"role_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"role_ord","type":"double","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"user_ord","type":"double","args":[],"defaultTo":null,"notNullable":false,"unsigned":true}]},{"name":"strapi_api_token_permissions_token_lnk","indexes":[{"name":"strapi_api_token_permissions_token_lnk_fk","columns":["api_token_permission_id"]},{"name":"strapi_api_token_permissions_token_lnk_ifk","columns":["api_token_id"]},{"name":"strapi_api_token_permissions_token_lnk_uq","columns":["api_token_permission_id","api_token_id"],"type":"unique"},{"name":"strapi_api_token_permissions_token_lnk_oifk","columns":["api_token_permission_ord"]}],"foreignKeys":[{"name":"strapi_api_token_permissions_token_lnk_fk","columns":["api_token_permission_id"],"referencedColumns":["id"],"referencedTable":"strapi_api_token_permissions","onDelete":"CASCADE"},{"name":"strapi_api_token_permissions_token_lnk_ifk","columns":["api_token_id"],"referencedColumns":["id"],"referencedTable":"strapi_api_tokens","onDelete":"CASCADE"}],"columns":[{"name":"id","type":"increments","args":[{"primary":true,"primaryKey":true}],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"api_token_permission_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"api_token_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"api_token_permission_ord","type":"double","args":[],"defaultTo":null,"notNullable":false,"unsigned":true}]},{"name":"strapi_transfer_token_permissions_token_lnk","indexes":[{"name":"strapi_transfer_token_permissions_token_lnk_fk","columns":["transfer_token_permission_id"]},{"name":"strapi_transfer_token_permissions_token_lnk_ifk","columns":["transfer_token_id"]},{"name":"strapi_transfer_token_permissions_token_lnk_uq","columns":["transfer_token_permission_id","transfer_token_id"],"type":"unique"},{"name":"strapi_transfer_token_permissions_token_lnk_oifk","columns":["transfer_token_permission_ord"]}],"foreignKeys":[{"name":"strapi_transfer_token_permissions_token_lnk_fk","columns":["transfer_token_permission_id"],"referencedColumns":["id"],"referencedTable":"strapi_transfer_token_permissions","onDelete":"CASCADE"},{"name":"strapi_transfer_token_permissions_token_lnk_ifk","columns":["transfer_token_id"],"referencedColumns":["id"],"referencedTable":"strapi_transfer_tokens","onDelete":"CASCADE"}],"columns":[{"name":"id","type":"increments","args":[{"primary":true,"primaryKey":true}],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"transfer_token_permission_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"transfer_token_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"transfer_token_permission_ord","type":"double","args":[],"defaultTo":null,"notNullable":false,"unsigned":true}]},{"name":"strapi_audit_logs_user_lnk","indexes":[{"name":"strapi_audit_logs_user_lnk_fk","columns":["audit_log_id"]},{"name":"strapi_audit_logs_user_lnk_ifk","columns":["user_id"]},{"name":"strapi_audit_logs_user_lnk_uq","columns":["audit_log_id","user_id"],"type":"unique"}],"foreignKeys":[{"name":"strapi_audit_logs_user_lnk_fk","columns":["audit_log_id"],"referencedColumns":["id"],"referencedTable":"strapi_audit_logs","onDelete":"CASCADE"},{"name":"strapi_audit_logs_user_lnk_ifk","columns":["user_id"],"referencedColumns":["id"],"referencedTable":"admin_users","onDelete":"CASCADE"}],"columns":[{"name":"id","type":"increments","args":[{"primary":true,"primaryKey":true}],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"audit_log_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"user_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true}]}]}	2026-03-16 04:33:38.045	12e12e1fe95c84390f21f9045173070d8c7b53c01528d6b086418296a631243e
\.


--
-- Data for Name: strapi_history_versions; Type: TABLE DATA; Schema: strapi; Owner: strapi_user
--

COPY strapi.strapi_history_versions (id, content_type, related_document_id, locale, status, data, schema, created_at, created_by_id) FROM stdin;
1	api::tag.tag	jhc1w6tw09wz2u8ue2gupc50	\N	published	{"id": 1, "name": "Deep House", "shows": [], "locale": null, "documentId": "jhc1w6tw09wz2u8ue2gupc50"}	{"name": {"type": "string"}, "shows": {"type": "relation", "target": "api::show.show", "mappedBy": "tags", "relation": "manyToMany"}, "locale": {"type": "string", "private": true, "visible": false, "writable": true, "configurable": false}, "localizations": {"type": "relation", "target": "api::tag.tag", "private": true, "visible": false, "relation": "oneToMany", "writable": false, "joinColumn": {"name": "document_id", "referencedTable": "tags", "referencedColumn": "document_id"}, "configurable": false, "unstable_virtual": true}}	2026-03-02 22:30:06.35	1
2	api::tag.tag	jhc1w6tw09wz2u8ue2gupc50	\N	published	{"id": 1, "name": "Deep House", "shows": [], "locale": null, "documentId": "jhc1w6tw09wz2u8ue2gupc50"}	{"name": {"type": "string"}, "shows": {"type": "relation", "target": "api::show.show", "mappedBy": "tags", "relation": "manyToMany"}, "locale": {"type": "string", "private": true, "visible": false, "writable": true, "configurable": false}, "localizations": {"type": "relation", "target": "api::tag.tag", "private": true, "visible": false, "relation": "oneToMany", "writable": false, "joinColumn": {"name": "document_id", "referencedTable": "tags", "referencedColumn": "document_id"}, "configurable": false, "unstable_virtual": true}}	2026-03-02 22:30:06.388	1
3	api::show.show	ui1bqwqnh2u6eax13zbuogpf	\N	published	{"id": 2, "Ends": "2026-03-06T17:00:00.000Z", "tags": [{"locale": null, "documentId": "jhc1w6tw09wz2u8ue2gupc50", "publishedAt": null}], "Start": "2026-03-06T15:00:00.000Z", "Title": "Midnight Frequency", "locale": null, "tracks": [], "ImageUrl": null, "episodes": [], "documentId": "ui1bqwqnh2u6eax13zbuogpf", "Description": "A late-night electronic radio show featuring deep house, melodic techno, and atmospheric soundscapes curated for night drives and coding sessions."}	{"Ends": {"type": "datetime"}, "tags": {"type": "relation", "target": "api::tag.tag", "relation": "manyToMany", "inversedBy": "shows"}, "Start": {"type": "datetime"}, "Title": {"type": "string", "required": true}, "locale": {"type": "string", "private": true, "visible": false, "writable": true, "configurable": false}, "tracks": {"type": "relation", "target": "api::track.track", "relation": "oneToMany"}, "ImageUrl": {"type": "media", "multiple": false, "allowedTypes": ["images", "files", "videos", "audios"]}, "episodes": {"type": "relation", "target": "api::episode.episode", "mappedBy": "showId", "relation": "oneToMany"}, "Description": {"type": "text", "required": true}, "localizations": {"type": "relation", "target": "api::show.show", "private": true, "visible": false, "relation": "oneToMany", "writable": false, "joinColumn": {"name": "document_id", "referencedTable": "shows", "referencedColumn": "document_id"}, "configurable": false, "unstable_virtual": true}}	2026-03-02 22:33:11.411	1
4	api::show.show	ui1bqwqnh2u6eax13zbuogpf	\N	published	{"id": 2, "Ends": "2026-03-06T17:00:00.000Z", "tags": [{"locale": null, "documentId": "jhc1w6tw09wz2u8ue2gupc50", "publishedAt": null}], "Start": "2026-03-06T15:00:00.000Z", "Title": "Midnight Frequency", "locale": null, "tracks": [], "ImageUrl": null, "episodes": [], "documentId": "ui1bqwqnh2u6eax13zbuogpf", "Description": "A late-night electronic radio show featuring deep house, melodic techno, and atmospheric soundscapes curated for night drives and coding sessions."}	{"Ends": {"type": "datetime"}, "tags": {"type": "relation", "target": "api::tag.tag", "relation": "manyToMany", "inversedBy": "shows"}, "Start": {"type": "datetime"}, "Title": {"type": "string", "required": true}, "locale": {"type": "string", "private": true, "visible": false, "writable": true, "configurable": false}, "tracks": {"type": "relation", "target": "api::track.track", "relation": "oneToMany"}, "ImageUrl": {"type": "media", "multiple": false, "allowedTypes": ["images", "files", "videos", "audios"]}, "episodes": {"type": "relation", "target": "api::episode.episode", "mappedBy": "showId", "relation": "oneToMany"}, "Description": {"type": "text", "required": true}, "localizations": {"type": "relation", "target": "api::show.show", "private": true, "visible": false, "relation": "oneToMany", "writable": false, "joinColumn": {"name": "document_id", "referencedTable": "shows", "referencedColumn": "document_id"}, "configurable": false, "unstable_virtual": true}}	2026-03-02 22:33:11.427	1
5	api::episode.episode	fms71ltbvopzguz8qt8hltgt	\N	published	{"id": 1, "Title": "Episode 001 Tracklist", "locale": null, "showId": {"locale": null, "documentId": "ui1bqwqnh2u6eax13zbuogpf", "publishedAt": null}, "track_id": null, "documentId": "fms71ltbvopzguz8qt8hltgt"}	{"Title": {"type": "string"}, "locale": {"type": "string", "private": true, "visible": false, "writable": true, "configurable": false}, "showId": {"type": "relation", "target": "api::show.show", "relation": "manyToOne", "inversedBy": "episodes"}, "track_id": {"type": "relation", "target": "api::track.track", "mappedBy": "episode_id", "relation": "oneToOne"}, "localizations": {"type": "relation", "target": "api::episode.episode", "private": true, "visible": false, "relation": "oneToMany", "writable": false, "joinColumn": {"name": "document_id", "referencedTable": "episodes", "referencedColumn": "document_id"}, "configurable": false, "unstable_virtual": true}}	2026-03-02 22:35:04.132	1
6	api::episode.episode	fms71ltbvopzguz8qt8hltgt	\N	published	{"id": 1, "Title": "Episode 001 Tracklist", "locale": null, "showId": {"locale": null, "documentId": "ui1bqwqnh2u6eax13zbuogpf", "publishedAt": null}, "track_id": null, "documentId": "fms71ltbvopzguz8qt8hltgt"}	{"Title": {"type": "string"}, "locale": {"type": "string", "private": true, "visible": false, "writable": true, "configurable": false}, "showId": {"type": "relation", "target": "api::show.show", "relation": "manyToOne", "inversedBy": "episodes"}, "track_id": {"type": "relation", "target": "api::track.track", "mappedBy": "episode_id", "relation": "oneToOne"}, "localizations": {"type": "relation", "target": "api::episode.episode", "private": true, "visible": false, "relation": "oneToMany", "writable": false, "joinColumn": {"name": "document_id", "referencedTable": "episodes", "referencedColumn": "document_id"}, "configurable": false, "unstable_virtual": true}}	2026-03-02 22:35:04.182	1
14	api::tag.tag	l2qzcpdymf06unkjg56fnjlp	\N	published	{"id": 3, "name": "Rock", "locale": null, "documentId": "l2qzcpdymf06unkjg56fnjlp"}	{"name": {"type": "string"}, "locale": {"type": "string", "private": true, "visible": false, "writable": true, "configurable": false}, "localizations": {"type": "relation", "target": "api::tag.tag", "private": true, "visible": false, "relation": "oneToMany", "writable": false, "joinColumn": {"name": "document_id", "referencedTable": "tags", "referencedColumn": "document_id"}, "configurable": false, "unstable_virtual": true}}	2026-03-02 22:51:14.226	1
7	api::show.show	ui1bqwqnh2u6eax13zbuogpf	\N	published	{"id": 2, "Ends": null, "tags": [{"locale": null, "documentId": "jhc1w6tw09wz2u8ue2gupc50", "publishedAt": null}], "Start": "2026-03-06T15:00:00.000Z", "Title": "Midnight Frequency", "locale": null, "tracks": [], "ImageUrl": null, "episodes": [{"locale": null, "documentId": "fms71ltbvopzguz8qt8hltgt", "publishedAt": null}], "documentId": "ui1bqwqnh2u6eax13zbuogpf", "Description": "A late-night electronic radio show featuring deep house, melodic techno, and atmospheric soundscapes curated for night drives and coding sessions."}	{"Ends": {"type": "datetime"}, "tags": {"type": "relation", "target": "api::tag.tag", "relation": "manyToMany", "inversedBy": "shows"}, "Start": {"type": "datetime"}, "Title": {"type": "string", "required": true}, "locale": {"type": "string", "private": true, "visible": false, "writable": true, "configurable": false}, "tracks": {"type": "relation", "target": "api::track.track", "relation": "oneToMany"}, "ImageUrl": {"type": "media", "multiple": false, "allowedTypes": ["images", "files", "videos", "audios"]}, "episodes": {"type": "relation", "target": "api::episode.episode", "mappedBy": "showId", "relation": "oneToMany"}, "Description": {"type": "text", "required": true}, "localizations": {"type": "relation", "target": "api::show.show", "private": true, "visible": false, "relation": "oneToMany", "writable": false, "joinColumn": {"name": "document_id", "referencedTable": "shows", "referencedColumn": "document_id"}, "configurable": false, "unstable_virtual": true}}	2026-03-02 22:35:36.216	1
8	api::show.show	ui1bqwqnh2u6eax13zbuogpf	\N	published	{"id": 2, "Ends": null, "tags": [{"locale": null, "documentId": "jhc1w6tw09wz2u8ue2gupc50", "publishedAt": null}], "Start": "2026-03-06T15:00:00.000Z", "Title": "Midnight Frequency", "locale": null, "tracks": [], "ImageUrl": null, "episodes": [{"locale": null, "documentId": "fms71ltbvopzguz8qt8hltgt", "publishedAt": null}], "documentId": "ui1bqwqnh2u6eax13zbuogpf", "Description": "A late-night electronic radio show featuring deep house, melodic techno, and atmospheric soundscapes curated for night drives and coding sessions."}	{"Ends": {"type": "datetime"}, "tags": {"type": "relation", "target": "api::tag.tag", "relation": "manyToMany", "inversedBy": "shows"}, "Start": {"type": "datetime"}, "Title": {"type": "string", "required": true}, "locale": {"type": "string", "private": true, "visible": false, "writable": true, "configurable": false}, "tracks": {"type": "relation", "target": "api::track.track", "relation": "oneToMany"}, "ImageUrl": {"type": "media", "multiple": false, "allowedTypes": ["images", "files", "videos", "audios"]}, "episodes": {"type": "relation", "target": "api::episode.episode", "mappedBy": "showId", "relation": "oneToMany"}, "Description": {"type": "text", "required": true}, "localizations": {"type": "relation", "target": "api::show.show", "private": true, "visible": false, "relation": "oneToMany", "writable": false, "joinColumn": {"name": "document_id", "referencedTable": "shows", "referencedColumn": "document_id"}, "configurable": false, "unstable_virtual": true}}	2026-03-02 22:35:36.272	1
9	api::tracklist-item.tracklist-item	s2iqmd8zwx1x102pssxisd5g	\N	published	{"id": 1, "Album": "Neon Hours", "Order": 1, "Title": "Episode 001 Tracklist", "Artist": "Kairo", "Player": 1, "Source": "Spotify", "locale": null, "Started": "2026-03-06T15:00:00.000Z", "Stopped": "2026-03-02T15:04:15.627Z", "PlayTime": 270, "track_id": null, "documentId": "s2iqmd8zwx1x102pssxisd5g"}	{"Album": {"type": "string", "required": true}, "Order": {"type": "integer", "required": true}, "Title": {"type": "string", "required": true}, "Artist": {"type": "string", "required": true}, "Player": {"type": "integer", "required": true}, "Source": {"type": "string", "required": true}, "locale": {"type": "string", "private": true, "visible": false, "writable": true, "configurable": false}, "Started": {"type": "datetime", "required": true}, "Stopped": {"type": "datetime", "required": true}, "PlayTime": {"type": "integer", "required": true}, "track_id": {"type": "relation", "target": "api::track.track", "relation": "manyToOne", "inversedBy": "tracklist_items"}, "localizations": {"type": "relation", "target": "api::tracklist-item.tracklist-item", "private": true, "visible": false, "relation": "oneToMany", "writable": false, "joinColumn": {"name": "document_id", "referencedTable": "tracklist_items", "referencedColumn": "document_id"}, "configurable": false, "unstable_virtual": true}}	2026-03-02 22:37:45.418	1
10	api::tracklist-item.tracklist-item	s2iqmd8zwx1x102pssxisd5g	\N	published	{"id": 1, "Album": "Neon Hours", "Order": 1, "Title": "Episode 001 Tracklist", "Artist": "Kairo", "Player": 1, "Source": "Spotify", "locale": null, "Started": "2026-03-06T15:00:00.000Z", "Stopped": "2026-03-02T15:04:15.627Z", "PlayTime": 270, "track_id": null, "documentId": "s2iqmd8zwx1x102pssxisd5g"}	{"Album": {"type": "string", "required": true}, "Order": {"type": "integer", "required": true}, "Title": {"type": "string", "required": true}, "Artist": {"type": "string", "required": true}, "Player": {"type": "integer", "required": true}, "Source": {"type": "string", "required": true}, "locale": {"type": "string", "private": true, "visible": false, "writable": true, "configurable": false}, "Started": {"type": "datetime", "required": true}, "Stopped": {"type": "datetime", "required": true}, "PlayTime": {"type": "integer", "required": true}, "track_id": {"type": "relation", "target": "api::track.track", "relation": "manyToOne", "inversedBy": "tracklist_items"}, "localizations": {"type": "relation", "target": "api::tracklist-item.tracklist-item", "private": true, "visible": false, "relation": "oneToMany", "writable": false, "joinColumn": {"name": "document_id", "referencedTable": "tracklist_items", "referencedColumn": "document_id"}, "configurable": false, "unstable_virtual": true}}	2026-03-02 22:37:45.466	1
11	api::track.track	t4au1sxh3opa2lqgb71l6q79	\N	published	{"id": 1, "Title": "Episode 001 Tracklist", "locale": null, "documentId": "t4au1sxh3opa2lqgb71l6q79", "episode_id": {"locale": null, "documentId": "fms71ltbvopzguz8qt8hltgt", "publishedAt": null}, "tracklist_items": [{"locale": null, "documentId": "s2iqmd8zwx1x102pssxisd5g", "publishedAt": null}]}	{"Title": {"type": "string", "required": true}, "locale": {"type": "string", "private": true, "visible": false, "writable": true, "configurable": false}, "episode_id": {"type": "relation", "target": "api::episode.episode", "relation": "oneToOne", "inversedBy": "track_id"}, "localizations": {"type": "relation", "target": "api::track.track", "private": true, "visible": false, "relation": "oneToMany", "writable": false, "joinColumn": {"name": "document_id", "referencedTable": "tracks", "referencedColumn": "document_id"}, "configurable": false, "unstable_virtual": true}, "tracklist_items": {"type": "relation", "target": "api::tracklist-item.tracklist-item", "mappedBy": "track_id", "relation": "oneToMany"}}	2026-03-02 22:39:02.093	1
12	api::track.track	t4au1sxh3opa2lqgb71l6q79	\N	published	{"id": 1, "Title": "Episode 001 Tracklist", "locale": null, "documentId": "t4au1sxh3opa2lqgb71l6q79", "episode_id": {"locale": null, "documentId": "fms71ltbvopzguz8qt8hltgt", "publishedAt": null}, "tracklist_items": [{"locale": null, "documentId": "s2iqmd8zwx1x102pssxisd5g", "publishedAt": null}]}	{"Title": {"type": "string", "required": true}, "locale": {"type": "string", "private": true, "visible": false, "writable": true, "configurable": false}, "episode_id": {"type": "relation", "target": "api::episode.episode", "relation": "oneToOne", "inversedBy": "track_id"}, "localizations": {"type": "relation", "target": "api::track.track", "private": true, "visible": false, "relation": "oneToMany", "writable": false, "joinColumn": {"name": "document_id", "referencedTable": "tracks", "referencedColumn": "document_id"}, "configurable": false, "unstable_virtual": true}, "tracklist_items": {"type": "relation", "target": "api::tracklist-item.tracklist-item", "mappedBy": "track_id", "relation": "oneToMany"}}	2026-03-02 22:39:02.148	1
13	api::tag.tag	l2qzcpdymf06unkjg56fnjlp	\N	published	{"id": 3, "name": "Rock", "locale": null, "documentId": "l2qzcpdymf06unkjg56fnjlp"}	{"name": {"type": "string"}, "locale": {"type": "string", "private": true, "visible": false, "writable": true, "configurable": false}, "localizations": {"type": "relation", "target": "api::tag.tag", "private": true, "visible": false, "relation": "oneToMany", "writable": false, "joinColumn": {"name": "document_id", "referencedTable": "tags", "referencedColumn": "document_id"}, "configurable": false, "unstable_virtual": true}}	2026-03-02 22:51:14.18	1
15	api::show.show	ui1bqwqnh2u6eax13zbuogpf	\N	published	{"id": 2, "Ends": null, "tags": [{"locale": null, "documentId": "jhc1w6tw09wz2u8ue2gupc50", "publishedAt": null}, {"locale": null, "documentId": "l2qzcpdymf06unkjg56fnjlp", "publishedAt": null}], "Start": "2026-03-06T15:00:00.000Z", "Title": "Midnight Frequency", "locale": null, "ImageUrl": null, "episodes": [{"locale": null, "documentId": "fms71ltbvopzguz8qt8hltgt", "publishedAt": null}], "documentId": "ui1bqwqnh2u6eax13zbuogpf", "Description": "A late-night electronic radio show featuring deep house, melodic techno, and atmospheric soundscapes curated for night drives and coding sessions."}	{"Ends": {"type": "datetime"}, "tags": {"type": "relation", "target": "api::tag.tag", "relation": "oneToMany"}, "Start": {"type": "datetime"}, "Title": {"type": "string", "required": true}, "locale": {"type": "string", "private": true, "visible": false, "writable": true, "configurable": false}, "ImageUrl": {"type": "media", "multiple": false, "allowedTypes": ["images", "files", "videos", "audios"]}, "episodes": {"type": "relation", "target": "api::episode.episode", "mappedBy": "showId", "relation": "oneToMany"}, "Description": {"type": "text", "required": true}, "localizations": {"type": "relation", "target": "api::show.show", "private": true, "visible": false, "relation": "oneToMany", "writable": false, "joinColumn": {"name": "document_id", "referencedTable": "shows", "referencedColumn": "document_id"}, "configurable": false, "unstable_virtual": true}}	2026-03-02 22:51:28.13	1
16	api::show.show	ui1bqwqnh2u6eax13zbuogpf	\N	published	{"id": 2, "Ends": null, "tags": [{"locale": null, "documentId": "jhc1w6tw09wz2u8ue2gupc50", "publishedAt": null}, {"locale": null, "documentId": "l2qzcpdymf06unkjg56fnjlp", "publishedAt": null}], "Start": "2026-03-06T15:00:00.000Z", "Title": "Midnight Frequency", "locale": null, "ImageUrl": null, "episodes": [{"locale": null, "documentId": "fms71ltbvopzguz8qt8hltgt", "publishedAt": null}], "documentId": "ui1bqwqnh2u6eax13zbuogpf", "Description": "A late-night electronic radio show featuring deep house, melodic techno, and atmospheric soundscapes curated for night drives and coding sessions."}	{"Ends": {"type": "datetime"}, "tags": {"type": "relation", "target": "api::tag.tag", "relation": "oneToMany"}, "Start": {"type": "datetime"}, "Title": {"type": "string", "required": true}, "locale": {"type": "string", "private": true, "visible": false, "writable": true, "configurable": false}, "ImageUrl": {"type": "media", "multiple": false, "allowedTypes": ["images", "files", "videos", "audios"]}, "episodes": {"type": "relation", "target": "api::episode.episode", "mappedBy": "showId", "relation": "oneToMany"}, "Description": {"type": "text", "required": true}, "localizations": {"type": "relation", "target": "api::show.show", "private": true, "visible": false, "relation": "oneToMany", "writable": false, "joinColumn": {"name": "document_id", "referencedTable": "shows", "referencedColumn": "document_id"}, "configurable": false, "unstable_virtual": true}}	2026-03-02 22:51:28.141	1
17	api::track.track	one09qqssopjqe18nld2aedc	\N	published	{"id": 3, "Title": "fsdf", "import": {"id": 2}, "locale": null, "documentId": "one09qqssopjqe18nld2aedc", "episode_id": null, "tracklist_items": []}	{"Title": {"type": "string", "required": true}, "import": {"type": "media", "multiple": false, "allowedTypes": ["files"]}, "locale": {"type": "string", "private": true, "visible": false, "writable": true, "configurable": false}, "episode_id": {"type": "relation", "target": "api::episode.episode", "relation": "oneToOne", "inversedBy": "track_id"}, "localizations": {"type": "relation", "target": "api::track.track", "private": true, "visible": false, "relation": "oneToMany", "writable": false, "joinColumn": {"name": "document_id", "referencedTable": "tracks", "referencedColumn": "document_id"}, "configurable": false, "unstable_virtual": true}, "tracklist_items": {"type": "relation", "target": "api::tracklist-item.tracklist-item", "mappedBy": "track_id", "relation": "oneToMany"}}	2026-03-05 15:32:32.266	2
18	api::track.track	one09qqssopjqe18nld2aedc	\N	published	{"id": 3, "Title": "fsdf", "import": {"id": 2}, "locale": null, "documentId": "one09qqssopjqe18nld2aedc", "episode_id": null, "tracklist_items": []}	{"Title": {"type": "string", "required": true}, "import": {"type": "media", "multiple": false, "allowedTypes": ["files"]}, "locale": {"type": "string", "private": true, "visible": false, "writable": true, "configurable": false}, "episode_id": {"type": "relation", "target": "api::episode.episode", "relation": "oneToOne", "inversedBy": "track_id"}, "localizations": {"type": "relation", "target": "api::track.track", "private": true, "visible": false, "relation": "oneToMany", "writable": false, "joinColumn": {"name": "document_id", "referencedTable": "tracks", "referencedColumn": "document_id"}, "configurable": false, "unstable_virtual": true}, "tracklist_items": {"type": "relation", "target": "api::tracklist-item.tracklist-item", "mappedBy": "track_id", "relation": "oneToMany"}}	2026-03-05 15:32:32.32	2
19	api::episode.episode	a8ipuupq9tp8d438vv7zp7c0	\N	draft	{"id": 3, "Title": "SOSCODE - 1", "locale": null, "showId": null, "track_id": null, "documentId": "a8ipuupq9tp8d438vv7zp7c0"}	{"Title": {"type": "string"}, "locale": {"type": "string", "private": true, "visible": false, "writable": true, "configurable": false}, "showId": {"type": "relation", "target": "api::show.show", "relation": "manyToOne", "inversedBy": "episodes"}, "track_id": {"type": "relation", "target": "api::track.track", "mappedBy": "episode_id", "relation": "oneToOne"}, "localizations": {"type": "relation", "target": "api::episode.episode", "private": true, "visible": false, "relation": "oneToMany", "writable": false, "joinColumn": {"name": "document_id", "referencedTable": "episodes", "referencedColumn": "document_id"}, "configurable": false, "unstable_virtual": true}}	2026-03-05 17:45:09.602	2
20	api::track.track	one09qqssopjqe18nld2aedc	\N	modified	{"id": 3, "Title": "fsdf", "import": {"id": 2}, "locale": null, "documentId": "one09qqssopjqe18nld2aedc", "episode_id": {"locale": null, "documentId": "a8ipuupq9tp8d438vv7zp7c0", "publishedAt": null}, "tracklist_items": []}	{"Title": {"type": "string", "required": true}, "import": {"type": "media", "multiple": false, "allowedTypes": ["files"]}, "locale": {"type": "string", "private": true, "visible": false, "writable": true, "configurable": false}, "episode_id": {"type": "relation", "target": "api::episode.episode", "relation": "oneToOne", "inversedBy": "track_id"}, "localizations": {"type": "relation", "target": "api::track.track", "private": true, "visible": false, "relation": "oneToMany", "writable": false, "joinColumn": {"name": "document_id", "referencedTable": "tracks", "referencedColumn": "document_id"}, "configurable": false, "unstable_virtual": true}, "tracklist_items": {"type": "relation", "target": "api::tracklist-item.tracklist-item", "mappedBy": "track_id", "relation": "oneToMany"}}	2026-03-05 17:45:11.845	2
21	api::track.track	one09qqssopjqe18nld2aedc	\N	modified	{"id": 3, "Title": "SOSCODE - 1", "import": {"id": 2}, "locale": null, "documentId": "one09qqssopjqe18nld2aedc", "episode_id": {"locale": null, "documentId": "a8ipuupq9tp8d438vv7zp7c0", "publishedAt": null}, "tracklist_items": []}	{"Title": {"type": "string", "required": true}, "import": {"type": "media", "multiple": false, "allowedTypes": ["files"]}, "locale": {"type": "string", "private": true, "visible": false, "writable": true, "configurable": false}, "episode_id": {"type": "relation", "target": "api::episode.episode", "relation": "oneToOne", "inversedBy": "track_id"}, "localizations": {"type": "relation", "target": "api::track.track", "private": true, "visible": false, "relation": "oneToMany", "writable": false, "joinColumn": {"name": "document_id", "referencedTable": "tracks", "referencedColumn": "document_id"}, "configurable": false, "unstable_virtual": true}, "tracklist_items": {"type": "relation", "target": "api::tracklist-item.tracklist-item", "mappedBy": "track_id", "relation": "oneToMany"}}	2026-03-05 17:45:32.575	2
22	api::track.track	one09qqssopjqe18nld2aedc	\N	modified	{"id": 3, "Title": "SOSCODE - 1", "import": {"id": 2}, "locale": null, "documentId": "one09qqssopjqe18nld2aedc", "episode_id": null, "tracklist_items": []}	{"Title": {"type": "string", "required": true}, "import": {"type": "media", "multiple": false, "allowedTypes": ["files"]}, "locale": {"type": "string", "private": true, "visible": false, "writable": true, "configurable": false}, "episode_id": {"type": "relation", "target": "api::episode.episode", "relation": "oneToOne", "inversedBy": "track_id"}, "localizations": {"type": "relation", "target": "api::track.track", "private": true, "visible": false, "relation": "oneToMany", "writable": false, "joinColumn": {"name": "document_id", "referencedTable": "tracks", "referencedColumn": "document_id"}, "configurable": false, "unstable_virtual": true}, "tracklist_items": {"type": "relation", "target": "api::tracklist-item.tracklist-item", "mappedBy": "track_id", "relation": "oneToMany"}}	2026-03-05 17:46:01.585	2
23	api::track.track	one09qqssopjqe18nld2aedc	\N	published	{"id": 3, "Title": "SOSCODE - 1", "import": {"id": 2}, "locale": null, "documentId": "one09qqssopjqe18nld2aedc", "episode_id": null, "tracklist_items": []}	{"Title": {"type": "string", "required": true}, "import": {"type": "media", "multiple": false, "allowedTypes": ["files"]}, "locale": {"type": "string", "private": true, "visible": false, "writable": true, "configurable": false}, "episode_id": {"type": "relation", "target": "api::episode.episode", "relation": "oneToOne", "inversedBy": "track_id"}, "localizations": {"type": "relation", "target": "api::track.track", "private": true, "visible": false, "relation": "oneToMany", "writable": false, "joinColumn": {"name": "document_id", "referencedTable": "tracks", "referencedColumn": "document_id"}, "configurable": false, "unstable_virtual": true}, "tracklist_items": {"type": "relation", "target": "api::tracklist-item.tracklist-item", "mappedBy": "track_id", "relation": "oneToMany"}}	2026-03-05 17:46:10.112	2
24	api::track.track	one09qqssopjqe18nld2aedc	\N	published	{"id": 3, "Title": "SOSCODE - 1", "import": {"id": 2}, "locale": null, "documentId": "one09qqssopjqe18nld2aedc", "episode_id": null, "tracklist_items": []}	{"Title": {"type": "string", "required": true}, "import": {"type": "media", "multiple": false, "allowedTypes": ["files"]}, "locale": {"type": "string", "private": true, "visible": false, "writable": true, "configurable": false}, "episode_id": {"type": "relation", "target": "api::episode.episode", "relation": "oneToOne", "inversedBy": "track_id"}, "localizations": {"type": "relation", "target": "api::track.track", "private": true, "visible": false, "relation": "oneToMany", "writable": false, "joinColumn": {"name": "document_id", "referencedTable": "tracks", "referencedColumn": "document_id"}, "configurable": false, "unstable_virtual": true}, "tracklist_items": {"type": "relation", "target": "api::tracklist-item.tracklist-item", "mappedBy": "track_id", "relation": "oneToMany"}}	2026-03-05 17:46:10.121	2
25	api::track.track	one09qqssopjqe18nld2aedc	\N	modified	{"id": 3, "Title": "SOSCODE - 1", "import": {"id": 2}, "locale": null, "documentId": "one09qqssopjqe18nld2aedc", "episode_id": {"locale": null, "documentId": "a8ipuupq9tp8d438vv7zp7c0", "publishedAt": null}, "tracklist_items": []}	{"Title": {"type": "string", "required": true}, "import": {"type": "media", "multiple": false, "allowedTypes": ["files"]}, "locale": {"type": "string", "private": true, "visible": false, "writable": true, "configurable": false}, "episode_id": {"type": "relation", "target": "api::episode.episode", "relation": "oneToOne", "inversedBy": "track_id"}, "localizations": {"type": "relation", "target": "api::track.track", "private": true, "visible": false, "relation": "oneToMany", "writable": false, "joinColumn": {"name": "document_id", "referencedTable": "tracks", "referencedColumn": "document_id"}, "configurable": false, "unstable_virtual": true}, "tracklist_items": {"type": "relation", "target": "api::tracklist-item.tracklist-item", "mappedBy": "track_id", "relation": "oneToMany"}}	2026-03-06 15:16:05.377	2
26	api::track.track	vys5rt2i7osbbbr5e7alu0qt	\N	draft	{"id": 6, "Title": "Nothing", "import": {"id": 2}, "locale": null, "documentId": "vys5rt2i7osbbbr5e7alu0qt", "episode_id": {"locale": null, "documentId": "a8ipuupq9tp8d438vv7zp7c0", "publishedAt": null}, "tracklist_items": []}	{"Title": {"type": "string", "required": true}, "import": {"type": "media", "multiple": false, "allowedTypes": ["files"]}, "locale": {"type": "string", "private": true, "visible": false, "writable": true, "configurable": false}, "episode_id": {"type": "relation", "target": "api::episode.episode", "relation": "oneToOne", "inversedBy": "track_id"}, "localizations": {"type": "relation", "target": "api::track.track", "private": true, "visible": false, "relation": "oneToMany", "writable": false, "joinColumn": {"name": "document_id", "referencedTable": "tracks", "referencedColumn": "document_id"}, "configurable": false, "unstable_virtual": true}, "tracklist_items": {"type": "relation", "target": "api::tracklist-item.tracklist-item", "mappedBy": "track_id", "relation": "oneToMany"}}	2026-03-06 15:25:55.13	2
27	api::track.track	d34qgd57ssz3vjpovps8rdyd	\N	draft	{"id": 7, "Title": "Nothing", "import": {"id": 3}, "locale": null, "documentId": "d34qgd57ssz3vjpovps8rdyd", "episode_id": {"locale": null, "documentId": "a8ipuupq9tp8d438vv7zp7c0", "publishedAt": null}, "tracklist_items": []}	{"Title": {"type": "string", "required": true}, "import": {"type": "media", "multiple": false, "allowedTypes": ["files"]}, "locale": {"type": "string", "private": true, "visible": false, "writable": true, "configurable": false}, "episode_id": {"type": "relation", "target": "api::episode.episode", "relation": "oneToOne", "inversedBy": "track_id"}, "localizations": {"type": "relation", "target": "api::track.track", "private": true, "visible": false, "relation": "oneToMany", "writable": false, "joinColumn": {"name": "document_id", "referencedTable": "tracks", "referencedColumn": "document_id"}, "configurable": false, "unstable_virtual": true}, "tracklist_items": {"type": "relation", "target": "api::tracklist-item.tracklist-item", "mappedBy": "track_id", "relation": "oneToMany"}}	2026-03-06 15:30:59.452	2
28	api::track.track	d34qgd57ssz3vjpovps8rdyd	\N	published	{"id": 7, "Title": "Nothing", "import": {"id": 3}, "locale": null, "documentId": "d34qgd57ssz3vjpovps8rdyd", "episode_id": {"locale": null, "documentId": "a8ipuupq9tp8d438vv7zp7c0", "publishedAt": null}, "tracklist_items": []}	{"Title": {"type": "string", "required": true}, "import": {"type": "media", "multiple": false, "allowedTypes": ["files"]}, "locale": {"type": "string", "private": true, "visible": false, "writable": true, "configurable": false}, "episode_id": {"type": "relation", "target": "api::episode.episode", "relation": "oneToOne", "inversedBy": "track_id"}, "localizations": {"type": "relation", "target": "api::track.track", "private": true, "visible": false, "relation": "oneToMany", "writable": false, "joinColumn": {"name": "document_id", "referencedTable": "tracks", "referencedColumn": "document_id"}, "configurable": false, "unstable_virtual": true}, "tracklist_items": {"type": "relation", "target": "api::tracklist-item.tracklist-item", "mappedBy": "track_id", "relation": "oneToMany"}}	2026-03-06 15:39:12.777	2
29	api::track.track	d34qgd57ssz3vjpovps8rdyd	\N	published	{"id": 7, "Title": "Nothing", "import": {"id": 3}, "locale": null, "documentId": "d34qgd57ssz3vjpovps8rdyd", "episode_id": {"locale": null, "documentId": "a8ipuupq9tp8d438vv7zp7c0", "publishedAt": null}, "tracklist_items": []}	{"Title": {"type": "string", "required": true}, "import": {"type": "media", "multiple": false, "allowedTypes": ["files"]}, "locale": {"type": "string", "private": true, "visible": false, "writable": true, "configurable": false}, "episode_id": {"type": "relation", "target": "api::episode.episode", "relation": "oneToOne", "inversedBy": "track_id"}, "localizations": {"type": "relation", "target": "api::track.track", "private": true, "visible": false, "relation": "oneToMany", "writable": false, "joinColumn": {"name": "document_id", "referencedTable": "tracks", "referencedColumn": "document_id"}, "configurable": false, "unstable_virtual": true}, "tracklist_items": {"type": "relation", "target": "api::tracklist-item.tracklist-item", "mappedBy": "track_id", "relation": "oneToMany"}}	2026-03-06 15:39:12.812	2
30	api::track.track	d34qgd57ssz3vjpovps8rdyd	\N	modified	{"id": 7, "Title": "Nothing", "import": null, "locale": null, "documentId": "d34qgd57ssz3vjpovps8rdyd", "episode_id": {"locale": null, "documentId": "a8ipuupq9tp8d438vv7zp7c0", "publishedAt": null}, "tracklist_items": []}	{"Title": {"type": "string", "required": true}, "import": {"type": "media", "multiple": false, "allowedTypes": ["files"]}, "locale": {"type": "string", "private": true, "visible": false, "writable": true, "configurable": false}, "episode_id": {"type": "relation", "target": "api::episode.episode", "relation": "oneToOne", "inversedBy": "track_id"}, "localizations": {"type": "relation", "target": "api::track.track", "private": true, "visible": false, "relation": "oneToMany", "writable": false, "joinColumn": {"name": "document_id", "referencedTable": "tracks", "referencedColumn": "document_id"}, "configurable": false, "unstable_virtual": true}, "tracklist_items": {"type": "relation", "target": "api::tracklist-item.tracklist-item", "mappedBy": "track_id", "relation": "oneToMany"}}	2026-03-06 15:39:24.193	2
31	api::episode.episode	a8ipuupq9tp8d438vv7zp7c0	\N	published	{"id": 3, "Title": "SOSCODE - 1", "locale": null, "showId": null, "track_id": {"locale": null, "documentId": "d34qgd57ssz3vjpovps8rdyd", "publishedAt": null}, "documentId": "a8ipuupq9tp8d438vv7zp7c0"}	{"Title": {"type": "string"}, "locale": {"type": "string", "private": true, "visible": false, "writable": true, "configurable": false}, "showId": {"type": "relation", "target": "api::show.show", "relation": "manyToOne", "inversedBy": "episodes"}, "track_id": {"type": "relation", "target": "api::track.track", "mappedBy": "episode_id", "relation": "oneToOne"}, "localizations": {"type": "relation", "target": "api::episode.episode", "private": true, "visible": false, "relation": "oneToMany", "writable": false, "joinColumn": {"name": "document_id", "referencedTable": "episodes", "referencedColumn": "document_id"}, "configurable": false, "unstable_virtual": true}}	2026-03-06 15:39:41.287	2
32	api::episode.episode	a8ipuupq9tp8d438vv7zp7c0	\N	published	{"id": 3, "Title": "SOSCODE - 1", "locale": null, "showId": null, "track_id": {"locale": null, "documentId": "d34qgd57ssz3vjpovps8rdyd", "publishedAt": null}, "documentId": "a8ipuupq9tp8d438vv7zp7c0"}	{"Title": {"type": "string"}, "locale": {"type": "string", "private": true, "visible": false, "writable": true, "configurable": false}, "showId": {"type": "relation", "target": "api::show.show", "relation": "manyToOne", "inversedBy": "episodes"}, "track_id": {"type": "relation", "target": "api::track.track", "mappedBy": "episode_id", "relation": "oneToOne"}, "localizations": {"type": "relation", "target": "api::episode.episode", "private": true, "visible": false, "relation": "oneToMany", "writable": false, "joinColumn": {"name": "document_id", "referencedTable": "episodes", "referencedColumn": "document_id"}, "configurable": false, "unstable_virtual": true}}	2026-03-06 15:39:41.324	2
33	api::tag.tag	vc3efigz7wwfbd4ttfhf0wmu	\N	published	{"id": 5, "name": "News", "locale": null, "documentId": "vc3efigz7wwfbd4ttfhf0wmu"}	{"name": {"type": "string"}, "locale": {"type": "string", "private": true, "visible": false, "writable": true, "configurable": false}, "localizations": {"type": "relation", "target": "api::tag.tag", "private": true, "visible": false, "relation": "oneToMany", "writable": false, "joinColumn": {"name": "document_id", "referencedTable": "tags", "referencedColumn": "document_id"}, "configurable": false, "unstable_virtual": true}}	2026-03-06 15:50:06.613	2
34	api::tag.tag	vc3efigz7wwfbd4ttfhf0wmu	\N	published	{"id": 5, "name": "News", "locale": null, "documentId": "vc3efigz7wwfbd4ttfhf0wmu"}	{"name": {"type": "string"}, "locale": {"type": "string", "private": true, "visible": false, "writable": true, "configurable": false}, "localizations": {"type": "relation", "target": "api::tag.tag", "private": true, "visible": false, "relation": "oneToMany", "writable": false, "joinColumn": {"name": "document_id", "referencedTable": "tags", "referencedColumn": "document_id"}, "configurable": false, "unstable_virtual": true}}	2026-03-06 15:50:06.645	2
35	api::show.show	vrumqvrc64fn3xkvoyn0c32w	\N	draft	{"id": 6, "Ends": null, "tags": [{"locale": null, "documentId": "vc3efigz7wwfbd4ttfhf0wmu", "publishedAt": null}], "Start": "2026-03-05T23:00:00.000Z", "Title": "The Morning Show", "locale": null, "ImageUrl": {"id": 4}, "episodes": [], "documentId": "vrumqvrc64fn3xkvoyn0c32w", "Description": "News from all over the world "}	{"Ends": {"type": "datetime"}, "tags": {"type": "relation", "target": "api::tag.tag", "relation": "oneToMany"}, "Start": {"type": "datetime"}, "Title": {"type": "string", "required": true}, "locale": {"type": "string", "private": true, "visible": false, "writable": true, "configurable": false}, "ImageUrl": {"type": "media", "multiple": false, "allowedTypes": ["images", "files", "videos", "audios"]}, "episodes": {"type": "relation", "target": "api::episode.episode", "mappedBy": "showId", "relation": "oneToMany"}, "Description": {"type": "text", "required": true}, "localizations": {"type": "relation", "target": "api::show.show", "private": true, "visible": false, "relation": "oneToMany", "writable": false, "joinColumn": {"name": "document_id", "referencedTable": "shows", "referencedColumn": "document_id"}, "configurable": false, "unstable_virtual": true}}	2026-03-06 15:50:16.148	2
36	api::episode.episode	ajsow3iunezzyccqss6r711j	\N	draft	{"id": 5, "Title": "001 episode ", "locale": null, "showId": {"locale": null, "documentId": "vrumqvrc64fn3xkvoyn0c32w", "publishedAt": null}, "track_id": null, "documentId": "ajsow3iunezzyccqss6r711j"}	{"Title": {"type": "string"}, "locale": {"type": "string", "private": true, "visible": false, "writable": true, "configurable": false}, "showId": {"type": "relation", "target": "api::show.show", "relation": "manyToOne", "inversedBy": "episodes"}, "track_id": {"type": "relation", "target": "api::track.track", "mappedBy": "episode_id", "relation": "oneToOne"}, "localizations": {"type": "relation", "target": "api::episode.episode", "private": true, "visible": false, "relation": "oneToMany", "writable": false, "joinColumn": {"name": "document_id", "referencedTable": "episodes", "referencedColumn": "document_id"}, "configurable": false, "unstable_virtual": true}}	2026-03-06 15:50:54.42	2
37	api::track.track	jyu85kwe0pqcbooin8rnl226	\N	draft	{"id": 9, "Title": "001 episode track", "import": {"id": 2}, "locale": null, "documentId": "jyu85kwe0pqcbooin8rnl226", "episode_id": {"locale": null, "documentId": "ajsow3iunezzyccqss6r711j", "publishedAt": null}, "tracklist_items": []}	{"Title": {"type": "string", "required": true}, "import": {"type": "media", "multiple": false, "allowedTypes": ["files"]}, "locale": {"type": "string", "private": true, "visible": false, "writable": true, "configurable": false}, "episode_id": {"type": "relation", "target": "api::episode.episode", "relation": "oneToOne", "inversedBy": "track_id"}, "localizations": {"type": "relation", "target": "api::track.track", "private": true, "visible": false, "relation": "oneToMany", "writable": false, "joinColumn": {"name": "document_id", "referencedTable": "tracks", "referencedColumn": "document_id"}, "configurable": false, "unstable_virtual": true}, "tracklist_items": {"type": "relation", "target": "api::tracklist-item.tracklist-item", "mappedBy": "track_id", "relation": "oneToMany"}}	2026-03-06 15:51:49.076	2
38	api::track.track	jyu85kwe0pqcbooin8rnl226	\N	published	{"id": 9, "Title": "001 episode track", "import": {"id": 2}, "locale": null, "documentId": "jyu85kwe0pqcbooin8rnl226", "episode_id": {"locale": null, "documentId": "ajsow3iunezzyccqss6r711j", "publishedAt": null}, "tracklist_items": []}	{"Title": {"type": "string", "required": true}, "import": {"type": "media", "multiple": false, "allowedTypes": ["files"]}, "locale": {"type": "string", "private": true, "visible": false, "writable": true, "configurable": false}, "episode_id": {"type": "relation", "target": "api::episode.episode", "relation": "oneToOne", "inversedBy": "track_id"}, "localizations": {"type": "relation", "target": "api::track.track", "private": true, "visible": false, "relation": "oneToMany", "writable": false, "joinColumn": {"name": "document_id", "referencedTable": "tracks", "referencedColumn": "document_id"}, "configurable": false, "unstable_virtual": true}, "tracklist_items": {"type": "relation", "target": "api::tracklist-item.tracklist-item", "mappedBy": "track_id", "relation": "oneToMany"}}	2026-03-06 16:23:04.372	2
39	api::track.track	jyu85kwe0pqcbooin8rnl226	\N	published	{"id": 9, "Title": "001 episode track", "import": {"id": 2}, "locale": null, "documentId": "jyu85kwe0pqcbooin8rnl226", "episode_id": {"locale": null, "documentId": "ajsow3iunezzyccqss6r711j", "publishedAt": null}, "tracklist_items": []}	{"Title": {"type": "string", "required": true}, "import": {"type": "media", "multiple": false, "allowedTypes": ["files"]}, "locale": {"type": "string", "private": true, "visible": false, "writable": true, "configurable": false}, "episode_id": {"type": "relation", "target": "api::episode.episode", "relation": "oneToOne", "inversedBy": "track_id"}, "localizations": {"type": "relation", "target": "api::track.track", "private": true, "visible": false, "relation": "oneToMany", "writable": false, "joinColumn": {"name": "document_id", "referencedTable": "tracks", "referencedColumn": "document_id"}, "configurable": false, "unstable_virtual": true}, "tracklist_items": {"type": "relation", "target": "api::tracklist-item.tracklist-item", "mappedBy": "track_id", "relation": "oneToMany"}}	2026-03-06 16:23:04.409	2
40	api::track.track	jyu85kwe0pqcbooin8rnl226	\N	draft	{"id": 9, "Title": "001 episode track", "import": {"id": 2}, "locale": null, "documentId": "jyu85kwe0pqcbooin8rnl226", "episode_id": {"locale": null, "documentId": "ajsow3iunezzyccqss6r711j", "publishedAt": null}, "tracklist_items": []}	{"Title": {"type": "string", "required": true}, "import": {"type": "media", "multiple": false, "allowedTypes": ["files"]}, "locale": {"type": "string", "private": true, "visible": false, "writable": true, "configurable": false}, "episode_id": {"type": "relation", "target": "api::episode.episode", "relation": "oneToOne", "inversedBy": "track_id"}, "localizations": {"type": "relation", "target": "api::track.track", "private": true, "visible": false, "relation": "oneToMany", "writable": false, "joinColumn": {"name": "document_id", "referencedTable": "tracks", "referencedColumn": "document_id"}, "configurable": false, "unstable_virtual": true}, "tracklist_items": {"type": "relation", "target": "api::tracklist-item.tracklist-item", "mappedBy": "track_id", "relation": "oneToMany"}}	2026-03-06 16:23:28.518	2
41	api::episode.episode	ajsow3iunezzyccqss6r711j	\N	published	{"id": 5, "Title": "001 episode ", "locale": null, "showId": {"locale": null, "documentId": "vrumqvrc64fn3xkvoyn0c32w", "publishedAt": null}, "track_id": {"locale": null, "documentId": "jyu85kwe0pqcbooin8rnl226", "publishedAt": null}, "documentId": "ajsow3iunezzyccqss6r711j"}	{"Title": {"type": "string"}, "locale": {"type": "string", "private": true, "visible": false, "writable": true, "configurable": false}, "showId": {"type": "relation", "target": "api::show.show", "relation": "manyToOne", "inversedBy": "episodes"}, "track_id": {"type": "relation", "target": "api::track.track", "mappedBy": "episode_id", "relation": "oneToOne"}, "localizations": {"type": "relation", "target": "api::episode.episode", "private": true, "visible": false, "relation": "oneToMany", "writable": false, "joinColumn": {"name": "document_id", "referencedTable": "episodes", "referencedColumn": "document_id"}, "configurable": false, "unstable_virtual": true}}	2026-03-06 16:24:20.124	2
42	api::episode.episode	ajsow3iunezzyccqss6r711j	\N	published	{"id": 5, "Title": "001 episode ", "locale": null, "showId": {"locale": null, "documentId": "vrumqvrc64fn3xkvoyn0c32w", "publishedAt": null}, "track_id": {"locale": null, "documentId": "jyu85kwe0pqcbooin8rnl226", "publishedAt": null}, "documentId": "ajsow3iunezzyccqss6r711j"}	{"Title": {"type": "string"}, "locale": {"type": "string", "private": true, "visible": false, "writable": true, "configurable": false}, "showId": {"type": "relation", "target": "api::show.show", "relation": "manyToOne", "inversedBy": "episodes"}, "track_id": {"type": "relation", "target": "api::track.track", "mappedBy": "episode_id", "relation": "oneToOne"}, "localizations": {"type": "relation", "target": "api::episode.episode", "private": true, "visible": false, "relation": "oneToMany", "writable": false, "joinColumn": {"name": "document_id", "referencedTable": "episodes", "referencedColumn": "document_id"}, "configurable": false, "unstable_virtual": true}}	2026-03-06 16:24:20.162	2
43	api::track.track	jyu85kwe0pqcbooin8rnl226	\N	published	{"id": 9, "Title": "001 episode track", "import": {"id": 2}, "locale": null, "documentId": "jyu85kwe0pqcbooin8rnl226", "episode_id": {"locale": null, "documentId": "ajsow3iunezzyccqss6r711j", "publishedAt": null}, "tracklist_items": []}	{"Title": {"type": "string", "required": true}, "import": {"type": "media", "multiple": false, "allowedTypes": ["files"]}, "locale": {"type": "string", "private": true, "visible": false, "writable": true, "configurable": false}, "episode_id": {"type": "relation", "target": "api::episode.episode", "relation": "oneToOne", "inversedBy": "track_id"}, "localizations": {"type": "relation", "target": "api::track.track", "private": true, "visible": false, "relation": "oneToMany", "writable": false, "joinColumn": {"name": "document_id", "referencedTable": "tracks", "referencedColumn": "document_id"}, "configurable": false, "unstable_virtual": true}, "tracklist_items": {"type": "relation", "target": "api::tracklist-item.tracklist-item", "mappedBy": "track_id", "relation": "oneToMany"}}	2026-03-06 16:25:02.476	2
44	api::track.track	jyu85kwe0pqcbooin8rnl226	\N	published	{"id": 9, "Title": "001 episode track", "import": {"id": 2}, "locale": null, "documentId": "jyu85kwe0pqcbooin8rnl226", "episode_id": {"locale": null, "documentId": "ajsow3iunezzyccqss6r711j", "publishedAt": null}, "tracklist_items": []}	{"Title": {"type": "string", "required": true}, "import": {"type": "media", "multiple": false, "allowedTypes": ["files"]}, "locale": {"type": "string", "private": true, "visible": false, "writable": true, "configurable": false}, "episode_id": {"type": "relation", "target": "api::episode.episode", "relation": "oneToOne", "inversedBy": "track_id"}, "localizations": {"type": "relation", "target": "api::track.track", "private": true, "visible": false, "relation": "oneToMany", "writable": false, "joinColumn": {"name": "document_id", "referencedTable": "tracks", "referencedColumn": "document_id"}, "configurable": false, "unstable_virtual": true}, "tracklist_items": {"type": "relation", "target": "api::tracklist-item.tracklist-item", "mappedBy": "track_id", "relation": "oneToMany"}}	2026-03-06 16:25:02.513	2
45	api::track.track	jyu85kwe0pqcbooin8rnl226	\N	published	{"id": 9, "Title": "001 episode track", "import": null, "locale": null, "documentId": "jyu85kwe0pqcbooin8rnl226", "episode_id": {"locale": null, "documentId": "ajsow3iunezzyccqss6r711j", "publishedAt": null}, "tracklist_items": []}	{"Title": {"type": "string", "required": true}, "import": {"type": "media", "multiple": false, "allowedTypes": ["files"]}, "locale": {"type": "string", "private": true, "visible": false, "writable": true, "configurable": false}, "episode_id": {"type": "relation", "target": "api::episode.episode", "relation": "oneToOne", "inversedBy": "track_id"}, "localizations": {"type": "relation", "target": "api::track.track", "private": true, "visible": false, "relation": "oneToMany", "writable": false, "joinColumn": {"name": "document_id", "referencedTable": "tracks", "referencedColumn": "document_id"}, "configurable": false, "unstable_virtual": true}, "tracklist_items": {"type": "relation", "target": "api::tracklist-item.tracklist-item", "mappedBy": "track_id", "relation": "oneToMany"}}	2026-03-06 16:36:35.887	2
46	api::track.track	jyu85kwe0pqcbooin8rnl226	\N	published	{"id": 9, "Title": "001 episode track", "import": null, "locale": null, "documentId": "jyu85kwe0pqcbooin8rnl226", "episode_id": {"locale": null, "documentId": "ajsow3iunezzyccqss6r711j", "publishedAt": null}, "tracklist_items": []}	{"Title": {"type": "string", "required": true}, "import": {"type": "media", "multiple": false, "allowedTypes": ["files"]}, "locale": {"type": "string", "private": true, "visible": false, "writable": true, "configurable": false}, "episode_id": {"type": "relation", "target": "api::episode.episode", "relation": "oneToOne", "inversedBy": "track_id"}, "localizations": {"type": "relation", "target": "api::track.track", "private": true, "visible": false, "relation": "oneToMany", "writable": false, "joinColumn": {"name": "document_id", "referencedTable": "tracks", "referencedColumn": "document_id"}, "configurable": false, "unstable_virtual": true}, "tracklist_items": {"type": "relation", "target": "api::tracklist-item.tracklist-item", "mappedBy": "track_id", "relation": "oneToMany"}}	2026-03-06 16:36:35.934	2
47	api::track.track	jyu85kwe0pqcbooin8rnl226	\N	modified	{"id": 9, "Title": "001 episode track", "import": {"id": 3}, "locale": null, "documentId": "jyu85kwe0pqcbooin8rnl226", "episode_id": {"locale": null, "documentId": "ajsow3iunezzyccqss6r711j", "publishedAt": null}, "tracklist_items": []}	{"Title": {"type": "string", "required": true}, "import": {"type": "media", "multiple": false, "allowedTypes": ["files"]}, "locale": {"type": "string", "private": true, "visible": false, "writable": true, "configurable": false}, "episode_id": {"type": "relation", "target": "api::episode.episode", "relation": "oneToOne", "inversedBy": "track_id"}, "localizations": {"type": "relation", "target": "api::track.track", "private": true, "visible": false, "relation": "oneToMany", "writable": false, "joinColumn": {"name": "document_id", "referencedTable": "tracks", "referencedColumn": "document_id"}, "configurable": false, "unstable_virtual": true}, "tracklist_items": {"type": "relation", "target": "api::tracklist-item.tracklist-item", "mappedBy": "track_id", "relation": "oneToMany"}}	2026-03-06 16:42:21.359	2
48	api::track.track	nc5cwlg9n0flu44htwebm2di	\N	draft	{"id": 13, "Title": "001 episode track", "locale": null, "documentId": "nc5cwlg9n0flu44htwebm2di", "episode_id": {"locale": null, "documentId": "ajsow3iunezzyccqss6r711j", "publishedAt": null}, "tracklist_items": [], "tracklist_items_import": {"id": 2}}	{"Title": {"type": "string", "required": true}, "locale": {"type": "string", "private": true, "visible": false, "writable": true, "configurable": false}, "episode_id": {"type": "relation", "target": "api::episode.episode", "relation": "oneToOne", "inversedBy": "track_id"}, "localizations": {"type": "relation", "target": "api::track.track", "private": true, "visible": false, "relation": "oneToMany", "writable": false, "joinColumn": {"name": "document_id", "referencedTable": "tracks", "referencedColumn": "document_id"}, "configurable": false, "unstable_virtual": true}, "tracklist_items": {"type": "relation", "target": "api::tracklist-item.tracklist-item", "mappedBy": "track_id", "relation": "oneToMany"}, "tracklist_items_import": {"type": "media", "multiple": false, "allowedTypes": ["files"]}}	2026-03-06 16:46:16.611	2
49	api::track.track	nc5cwlg9n0flu44htwebm2di	\N	published	{"id": 13, "Title": "001 episode track", "locale": null, "documentId": "nc5cwlg9n0flu44htwebm2di", "episode_id": {"locale": null, "documentId": "ajsow3iunezzyccqss6r711j", "publishedAt": null}, "tracklist_items": [], "tracklist_items_import": {"id": 2}}	{"Title": {"type": "string", "required": true}, "locale": {"type": "string", "private": true, "visible": false, "writable": true, "configurable": false}, "episode_id": {"type": "relation", "target": "api::episode.episode", "relation": "oneToOne", "inversedBy": "track_id"}, "localizations": {"type": "relation", "target": "api::track.track", "private": true, "visible": false, "relation": "oneToMany", "writable": false, "joinColumn": {"name": "document_id", "referencedTable": "tracks", "referencedColumn": "document_id"}, "configurable": false, "unstable_virtual": true}, "tracklist_items": {"type": "relation", "target": "api::tracklist-item.tracklist-item", "mappedBy": "track_id", "relation": "oneToMany"}, "tracklist_items_import": {"type": "media", "multiple": false, "allowedTypes": ["files"]}}	2026-03-06 16:47:09.689	2
50	api::track.track	nc5cwlg9n0flu44htwebm2di	\N	published	{"id": 13, "Title": "001 episode track", "locale": null, "documentId": "nc5cwlg9n0flu44htwebm2di", "episode_id": {"locale": null, "documentId": "ajsow3iunezzyccqss6r711j", "publishedAt": null}, "tracklist_items": [], "tracklist_items_import": {"id": 2}}	{"Title": {"type": "string", "required": true}, "locale": {"type": "string", "private": true, "visible": false, "writable": true, "configurable": false}, "episode_id": {"type": "relation", "target": "api::episode.episode", "relation": "oneToOne", "inversedBy": "track_id"}, "localizations": {"type": "relation", "target": "api::track.track", "private": true, "visible": false, "relation": "oneToMany", "writable": false, "joinColumn": {"name": "document_id", "referencedTable": "tracks", "referencedColumn": "document_id"}, "configurable": false, "unstable_virtual": true}, "tracklist_items": {"type": "relation", "target": "api::tracklist-item.tracklist-item", "mappedBy": "track_id", "relation": "oneToMany"}, "tracklist_items_import": {"type": "media", "multiple": false, "allowedTypes": ["files"]}}	2026-03-06 16:47:09.721	2
51	api::track.track	mo6x72gq0b857h2d8pwz9fe7	\N	draft	{"id": 15, "Title": "001 episode - track", "locale": null, "documentId": "mo6x72gq0b857h2d8pwz9fe7", "episode_id": {"locale": null, "documentId": "ajsow3iunezzyccqss6r711j", "publishedAt": null}, "tracklist_items": [], "tracklist_items_import": {"id": 3}}	{"Title": {"type": "string", "required": true}, "locale": {"type": "string", "private": true, "visible": false, "writable": true, "configurable": false}, "episode_id": {"type": "relation", "target": "api::episode.episode", "relation": "oneToOne", "inversedBy": "track_id"}, "localizations": {"type": "relation", "target": "api::track.track", "private": true, "visible": false, "relation": "oneToMany", "writable": false, "joinColumn": {"name": "document_id", "referencedTable": "tracks", "referencedColumn": "document_id"}, "configurable": false, "unstable_virtual": true}, "tracklist_items": {"type": "relation", "target": "api::tracklist-item.tracklist-item", "mappedBy": "track_id", "relation": "oneToMany"}, "tracklist_items_import": {"type": "media", "multiple": false, "allowedTypes": ["files"]}}	2026-03-06 17:01:21.741	2
52	api::track.track	mo6x72gq0b857h2d8pwz9fe7	\N	draft	{"id": 15, "Title": "001 episode - track", "locale": null, "documentId": "mo6x72gq0b857h2d8pwz9fe7", "episode_id": {"locale": null, "documentId": "ajsow3iunezzyccqss6r711j", "publishedAt": null}, "tracklist_items": [], "tracklist_items_import": {"id": 3}}	{"Title": {"type": "string", "required": true}, "locale": {"type": "string", "private": true, "visible": false, "writable": true, "configurable": false}, "episode_id": {"type": "relation", "target": "api::episode.episode", "relation": "oneToOne", "inversedBy": "track_id"}, "localizations": {"type": "relation", "target": "api::track.track", "private": true, "visible": false, "relation": "oneToMany", "writable": false, "joinColumn": {"name": "document_id", "referencedTable": "tracks", "referencedColumn": "document_id"}, "configurable": false, "unstable_virtual": true}, "tracklist_items": {"type": "relation", "target": "api::tracklist-item.tracklist-item", "mappedBy": "track_id", "relation": "oneToMany"}, "tracklist_items_import": {"type": "media", "multiple": false, "allowedTypes": ["files"]}}	2026-03-06 17:16:23.235	2
53	api::track.track	ytofts168e94caju1atwfv0i	\N	draft	{"id": 16, "Title": "001 episode - track", "locale": null, "documentId": "ytofts168e94caju1atwfv0i", "episode_id": {"locale": null, "documentId": "ajsow3iunezzyccqss6r711j", "publishedAt": null}, "tracklist_items": [], "tracklist_items_import": {"id": 3}}	{"Title": {"type": "string", "required": true}, "locale": {"type": "string", "private": true, "visible": false, "writable": true, "configurable": false}, "episode_id": {"type": "relation", "target": "api::episode.episode", "relation": "oneToOne", "inversedBy": "track_id"}, "localizations": {"type": "relation", "target": "api::track.track", "private": true, "visible": false, "relation": "oneToMany", "writable": false, "joinColumn": {"name": "document_id", "referencedTable": "tracks", "referencedColumn": "document_id"}, "configurable": false, "unstable_virtual": true}, "tracklist_items": {"type": "relation", "target": "api::tracklist-item.tracklist-item", "mappedBy": "track_id", "relation": "oneToMany"}, "tracklist_items_import": {"type": "media", "multiple": false, "allowedTypes": ["files"]}}	2026-03-06 17:17:49.471	2
54	api::track.track	ekp6fekqc2c8z4iw2ad5nm89	\N	draft	{"id": 17, "Title": "001 episode - track", "locale": null, "documentId": "ekp6fekqc2c8z4iw2ad5nm89", "episode_id": {"locale": null, "documentId": "ajsow3iunezzyccqss6r711j", "publishedAt": null}, "tracklist_items": [], "tracklist_items_import": {"id": 2}}	{"Title": {"type": "string", "required": true}, "locale": {"type": "string", "private": true, "visible": false, "writable": true, "configurable": false}, "episode_id": {"type": "relation", "target": "api::episode.episode", "relation": "oneToOne", "inversedBy": "track_id"}, "localizations": {"type": "relation", "target": "api::track.track", "private": true, "visible": false, "relation": "oneToMany", "writable": false, "joinColumn": {"name": "document_id", "referencedTable": "tracks", "referencedColumn": "document_id"}, "configurable": false, "unstable_virtual": true}, "tracklist_items": {"type": "relation", "target": "api::tracklist-item.tracklist-item", "mappedBy": "track_id", "relation": "oneToMany"}, "tracklist_items_import": {"type": "media", "multiple": false, "allowedTypes": ["files"]}}	2026-03-06 17:24:43.248	2
55	api::tracklist-item.tracklist-item	etvzpvgfeweq6ld39agfn11b	\N	draft	{"id": 3, "Album": "Wavefile_Dayjob", "Order": 2, "Title": "Wavefile_Dayjob", "Artist": "Client_03", "Player": 1, "Source": "Player 1 USB", "locale": null, "Started": "2026-02-12T16:53:32.000Z", "Stopped": "2026-02-12T16:53:44.000Z", "PlayTime": 11, "track_id": {"locale": null, "documentId": "ahl7vb11a9ty6knq983qt61w", "publishedAt": null}, "documentId": "etvzpvgfeweq6ld39agfn11b"}	{"Album": {"type": "string", "required": true}, "Order": {"type": "integer", "required": true}, "Title": {"type": "string", "required": true}, "Artist": {"type": "string", "required": true}, "Player": {"type": "integer", "required": true}, "Source": {"type": "string", "required": true}, "locale": {"type": "string", "private": true, "visible": false, "writable": true, "configurable": false}, "Started": {"type": "datetime", "required": true}, "Stopped": {"type": "datetime", "required": true}, "PlayTime": {"type": "integer", "required": true}, "track_id": {"type": "relation", "target": "api::track.track", "relation": "manyToOne", "inversedBy": "tracklist_items"}, "localizations": {"type": "relation", "target": "api::tracklist-item.tracklist-item", "private": true, "visible": false, "relation": "oneToMany", "writable": false, "joinColumn": {"name": "document_id", "referencedTable": "tracklist_items", "referencedColumn": "document_id"}, "configurable": false, "unstable_virtual": true}}	2026-03-06 17:31:39.835	2
56	api::tracklist-item.tracklist-item	lnxukdahas6i5x0u57kvyld6	\N	draft	{"id": 4, "Album": "Wavefile_Dayjob", "Order": 3, "Title": "Wavefile_Dayjob", "Artist": "Client_03", "Player": 2, "Source": "Player 1 USB", "locale": null, "Started": "2026-02-12T16:53:23.000Z", "Stopped": "2026-02-12T16:53:44.000Z", "PlayTime": 21, "track_id": {"locale": null, "documentId": "ahl7vb11a9ty6knq983qt61w", "publishedAt": null}, "documentId": "lnxukdahas6i5x0u57kvyld6"}	{"Album": {"type": "string", "required": true}, "Order": {"type": "integer", "required": true}, "Title": {"type": "string", "required": true}, "Artist": {"type": "string", "required": true}, "Player": {"type": "integer", "required": true}, "Source": {"type": "string", "required": true}, "locale": {"type": "string", "private": true, "visible": false, "writable": true, "configurable": false}, "Started": {"type": "datetime", "required": true}, "Stopped": {"type": "datetime", "required": true}, "PlayTime": {"type": "integer", "required": true}, "track_id": {"type": "relation", "target": "api::track.track", "relation": "manyToOne", "inversedBy": "tracklist_items"}, "localizations": {"type": "relation", "target": "api::tracklist-item.tracklist-item", "private": true, "visible": false, "relation": "oneToMany", "writable": false, "joinColumn": {"name": "document_id", "referencedTable": "tracklist_items", "referencedColumn": "document_id"}, "configurable": false, "unstable_virtual": true}}	2026-03-06 17:31:39.897	2
57	api::track.track	ahl7vb11a9ty6knq983qt61w	\N	draft	{"id": 18, "Title": "001 episode - track", "locale": null, "documentId": "ahl7vb11a9ty6knq983qt61w", "episode_id": {"locale": null, "documentId": "ajsow3iunezzyccqss6r711j", "publishedAt": null}, "tracklist_items": [{"locale": null, "documentId": "etvzpvgfeweq6ld39agfn11b", "publishedAt": null}, {"locale": null, "documentId": "lnxukdahas6i5x0u57kvyld6", "publishedAt": null}], "tracklist_items_import": {"id": 2}}	{"Title": {"type": "string", "required": true}, "locale": {"type": "string", "private": true, "visible": false, "writable": true, "configurable": false}, "episode_id": {"type": "relation", "target": "api::episode.episode", "relation": "oneToOne", "inversedBy": "track_id"}, "localizations": {"type": "relation", "target": "api::track.track", "private": true, "visible": false, "relation": "oneToMany", "writable": false, "joinColumn": {"name": "document_id", "referencedTable": "tracks", "referencedColumn": "document_id"}, "configurable": false, "unstable_virtual": true}, "tracklist_items": {"type": "relation", "target": "api::tracklist-item.tracklist-item", "mappedBy": "track_id", "relation": "oneToMany"}, "tracklist_items_import": {"type": "media", "multiple": false, "allowedTypes": ["files"]}}	2026-03-06 17:31:40.697	2
58	api::track.track	yzzrj5ig0kt1eyj7714756b7	\N	draft	{"id": 19, "Title": "001 episode - track ", "locale": null, "documentId": "yzzrj5ig0kt1eyj7714756b7", "episode_id": {"locale": null, "documentId": "ajsow3iunezzyccqss6r711j", "publishedAt": null}, "tracklist_items": [{"locale": null, "documentId": "w7mnvx9fu31d8s892b206d0c", "publishedAt": "2026-03-06T16:47:33.527Z"}, {"locale": null, "documentId": "rxc7altie72x6c467oc247bz", "publishedAt": "2026-03-06T16:47:33.785Z"}], "tracklist_items_import": {"id": 2}}	{"Title": {"type": "string", "required": true}, "locale": {"type": "string", "private": true, "visible": false, "writable": true, "configurable": false}, "episode_id": {"type": "relation", "target": "api::episode.episode", "relation": "oneToOne", "inversedBy": "track_id"}, "localizations": {"type": "relation", "target": "api::track.track", "private": true, "visible": false, "relation": "oneToMany", "writable": false, "joinColumn": {"name": "document_id", "referencedTable": "tracks", "referencedColumn": "document_id"}, "configurable": false, "unstable_virtual": true}, "tracklist_items": {"type": "relation", "target": "api::tracklist-item.tracklist-item", "mappedBy": "track_id", "relation": "oneToMany"}, "tracklist_items_import": {"type": "media", "multiple": false, "allowedTypes": ["files"]}}	2026-03-06 17:47:34.562	2
59	api::tracklist-item.tracklist-item	xiuscbwpnly737rr63s2ottj	\N	draft	{"id": 7, "Album": "testAlbum", "Order": 3, "Title": "testItem", "Artist": "testArtist", "Player": 2, "Source": "Spotify", "locale": null, "Started": "2026-03-12T23:30:00.000Z", "Stopped": "2026-03-22T23:30:00.000Z", "PlayTime": 270, "track_id": {"locale": null, "documentId": "yzzrj5ig0kt1eyj7714756b7", "publishedAt": null}, "documentId": "xiuscbwpnly737rr63s2ottj"}	{"Album": {"type": "string", "required": true}, "Order": {"type": "integer", "required": true}, "Title": {"type": "string", "required": true}, "Artist": {"type": "string", "required": true}, "Player": {"type": "integer", "required": true}, "Source": {"type": "string", "required": true}, "locale": {"type": "string", "private": true, "visible": false, "writable": true, "configurable": false}, "Started": {"type": "datetime", "required": true}, "Stopped": {"type": "datetime", "required": true}, "PlayTime": {"type": "integer", "required": true}, "track_id": {"type": "relation", "target": "api::track.track", "relation": "manyToOne", "inversedBy": "tracklist_items"}, "localizations": {"type": "relation", "target": "api::tracklist-item.tracklist-item", "private": true, "visible": false, "relation": "oneToMany", "writable": false, "joinColumn": {"name": "document_id", "referencedTable": "tracklist_items", "referencedColumn": "document_id"}, "configurable": false, "unstable_virtual": true}}	2026-03-06 21:41:25.647	2
60	api::track.track	yzzrj5ig0kt1eyj7714756b7	\N	draft	{"id": 19, "Title": "001 episode - track ", "locale": null, "documentId": "yzzrj5ig0kt1eyj7714756b7", "episode_id": {"locale": null, "documentId": "ajsow3iunezzyccqss6r711j", "publishedAt": null}, "tracklist_items": [{"locale": null, "documentId": "n3g3vf85gjjrc7p8o2v1p6p3", "publishedAt": "2026-03-06T20:41:27.850Z"}, {"locale": null, "documentId": "vrth3settkvwv4aiwsrflb7f", "publishedAt": "2026-03-06T20:41:28.069Z"}], "tracklist_items_import": {"id": 2}}	{"Title": {"type": "string", "required": true}, "locale": {"type": "string", "private": true, "visible": false, "writable": true, "configurable": false}, "episode_id": {"type": "relation", "target": "api::episode.episode", "relation": "oneToOne", "inversedBy": "track_id"}, "localizations": {"type": "relation", "target": "api::track.track", "private": true, "visible": false, "relation": "oneToMany", "writable": false, "joinColumn": {"name": "document_id", "referencedTable": "tracks", "referencedColumn": "document_id"}, "configurable": false, "unstable_virtual": true}, "tracklist_items": {"type": "relation", "target": "api::tracklist-item.tracklist-item", "mappedBy": "track_id", "relation": "oneToMany"}, "tracklist_items_import": {"type": "media", "multiple": false, "allowedTypes": ["files"]}}	2026-03-06 21:41:28.923	2
61	api::tracklist-item.tracklist-item	vlmkyv2vsu4t24b2rlg6je5e	\N	draft	{"id": 10, "Album": "sadfas", "Order": 5, "Title": "asfdasd", "Artist": "safdasf", "Player": 2, "Source": "sadasd", "locale": null, "Started": "2026-03-24T23:30:00.000Z", "Stopped": "2026-03-28T23:15:00.000Z", "PlayTime": 270, "track_id": {"locale": null, "documentId": "yzzrj5ig0kt1eyj7714756b7", "publishedAt": null}, "documentId": "vlmkyv2vsu4t24b2rlg6je5e"}	{"Album": {"type": "string", "required": true}, "Order": {"type": "integer", "required": true}, "Title": {"type": "string", "required": true}, "Artist": {"type": "string", "required": true}, "Player": {"type": "integer", "required": true}, "Source": {"type": "string", "required": true}, "locale": {"type": "string", "private": true, "visible": false, "writable": true, "configurable": false}, "Started": {"type": "datetime", "required": true}, "Stopped": {"type": "datetime", "required": true}, "PlayTime": {"type": "integer", "required": true}, "track_id": {"type": "relation", "target": "api::track.track", "relation": "manyToOne", "inversedBy": "tracklist_items"}, "localizations": {"type": "relation", "target": "api::tracklist-item.tracklist-item", "private": true, "visible": false, "relation": "oneToMany", "writable": false, "joinColumn": {"name": "document_id", "referencedTable": "tracklist_items", "referencedColumn": "document_id"}, "configurable": false, "unstable_virtual": true}}	2026-03-06 21:42:10.92	2
62	api::tracklist-item.tracklist-item	gvhlc8073hxxek4u10huyoav	\N	published	{"id": 11, "Album": "Wavefile_Dayjob", "Order": 2, "Title": "Wavefile_Dayjob", "Artist": "Client_03", "Player": 1, "Source": "Player 1 USB", "locale": null, "Started": "2026-02-12T16:53:32.000Z", "Stopped": "2026-02-12T16:53:44.000Z", "PlayTime": 11, "track_id": {"locale": null, "documentId": "hf8ly8j41cbv850s2i9tugtg", "publishedAt": null}, "documentId": "gvhlc8073hxxek4u10huyoav"}	{"Album": {"type": "string", "required": true}, "Order": {"type": "integer", "required": true}, "Title": {"type": "string", "required": true}, "Artist": {"type": "string", "required": true}, "Player": {"type": "integer", "required": true}, "Source": {"type": "string", "required": true}, "locale": {"type": "string", "private": true, "visible": false, "writable": true, "configurable": false}, "Started": {"type": "datetime", "required": true}, "Stopped": {"type": "datetime", "required": true}, "PlayTime": {"type": "integer", "required": true}, "track_id": {"type": "relation", "target": "api::track.track", "relation": "manyToOne", "inversedBy": "tracklist_items"}, "localizations": {"type": "relation", "target": "api::tracklist-item.tracklist-item", "private": true, "visible": false, "relation": "oneToMany", "writable": false, "joinColumn": {"name": "document_id", "referencedTable": "tracklist_items", "referencedColumn": "document_id"}, "configurable": false, "unstable_virtual": true}}	2026-03-06 22:16:04.72	2
63	api::tracklist-item.tracklist-item	i03v2ob0jz8gmxggvnsleud8	\N	published	{"id": 13, "Album": "Wavefile_Dayjob", "Order": 3, "Title": "Wavefile_Dayjob", "Artist": "Client_03", "Player": 2, "Source": "Player 1 USB", "locale": null, "Started": "2026-02-12T16:53:23.000Z", "Stopped": "2026-02-12T16:53:44.000Z", "PlayTime": 21, "track_id": {"locale": null, "documentId": "hf8ly8j41cbv850s2i9tugtg", "publishedAt": null}, "documentId": "i03v2ob0jz8gmxggvnsleud8"}	{"Album": {"type": "string", "required": true}, "Order": {"type": "integer", "required": true}, "Title": {"type": "string", "required": true}, "Artist": {"type": "string", "required": true}, "Player": {"type": "integer", "required": true}, "Source": {"type": "string", "required": true}, "locale": {"type": "string", "private": true, "visible": false, "writable": true, "configurable": false}, "Started": {"type": "datetime", "required": true}, "Stopped": {"type": "datetime", "required": true}, "PlayTime": {"type": "integer", "required": true}, "track_id": {"type": "relation", "target": "api::track.track", "relation": "manyToOne", "inversedBy": "tracklist_items"}, "localizations": {"type": "relation", "target": "api::tracklist-item.tracklist-item", "private": true, "visible": false, "relation": "oneToMany", "writable": false, "joinColumn": {"name": "document_id", "referencedTable": "tracklist_items", "referencedColumn": "document_id"}, "configurable": false, "unstable_virtual": true}}	2026-03-06 22:16:04.786	2
64	api::track.track	hf8ly8j41cbv850s2i9tugtg	\N	draft	{"id": 20, "Title": "001 episode - track", "locale": null, "documentId": "hf8ly8j41cbv850s2i9tugtg", "episode_id": {"locale": null, "documentId": "ajsow3iunezzyccqss6r711j", "publishedAt": null}, "tracklist_items": [{"locale": null, "documentId": "gvhlc8073hxxek4u10huyoav", "publishedAt": null}, {"locale": null, "documentId": "i03v2ob0jz8gmxggvnsleud8", "publishedAt": null}], "tracklist_items_import": {"id": 2}}	{"Title": {"type": "string", "required": true}, "locale": {"type": "string", "private": true, "visible": false, "writable": true, "configurable": false}, "episode_id": {"type": "relation", "target": "api::episode.episode", "relation": "oneToOne", "inversedBy": "track_id"}, "localizations": {"type": "relation", "target": "api::track.track", "private": true, "visible": false, "relation": "oneToMany", "writable": false, "joinColumn": {"name": "document_id", "referencedTable": "tracks", "referencedColumn": "document_id"}, "configurable": false, "unstable_virtual": true}, "tracklist_items": {"type": "relation", "target": "api::tracklist-item.tracklist-item", "mappedBy": "track_id", "relation": "oneToMany"}, "tracklist_items_import": {"type": "media", "multiple": false, "allowedTypes": ["files"]}}	2026-03-06 22:16:05.4	2
65	api::track.track	hf8ly8j41cbv850s2i9tugtg	\N	draft	{"id": 20, "Title": "001 episode - track", "locale": null, "documentId": "hf8ly8j41cbv850s2i9tugtg", "episode_id": {"locale": null, "documentId": "ajsow3iunezzyccqss6r711j", "publishedAt": null}, "tracklist_items": [{"locale": null, "documentId": "gvhlc8073hxxek4u10huyoav", "publishedAt": null}, {"locale": null, "documentId": "i03v2ob0jz8gmxggvnsleud8", "publishedAt": null}], "tracklist_items_import": null}	{"Title": {"type": "string", "required": true}, "locale": {"type": "string", "private": true, "visible": false, "writable": true, "configurable": false}, "episode_id": {"type": "relation", "target": "api::episode.episode", "relation": "oneToOne", "inversedBy": "track_id"}, "localizations": {"type": "relation", "target": "api::track.track", "private": true, "visible": false, "relation": "oneToMany", "writable": false, "joinColumn": {"name": "document_id", "referencedTable": "tracks", "referencedColumn": "document_id"}, "configurable": false, "unstable_virtual": true}, "tracklist_items": {"type": "relation", "target": "api::tracklist-item.tracklist-item", "mappedBy": "track_id", "relation": "oneToMany"}, "tracklist_items_import": {"type": "media", "multiple": false, "allowedTypes": ["files"]}}	2026-03-06 22:23:17.381	2
66	api::tracklist-item.tracklist-item	z4miy3cixpdccvgjhxgqp6l4	\N	published	{"id": 15, "Album": "Wavefile_Dayjob", "Order": 2, "Title": "Wavefile_Dayjob", "Artist": "Client_03", "Player": 1, "Source": "Player 1 USB", "locale": null, "Started": "2026-02-12T16:53:32.000Z", "Stopped": "2026-02-12T16:53:44.000Z", "PlayTime": 11, "track_id": {"locale": null, "documentId": "hf8ly8j41cbv850s2i9tugtg", "publishedAt": null}, "documentId": "z4miy3cixpdccvgjhxgqp6l4"}	{"Album": {"type": "string", "required": true}, "Order": {"type": "integer", "required": true}, "Title": {"type": "string", "required": true}, "Artist": {"type": "string", "required": true}, "Player": {"type": "integer", "required": true}, "Source": {"type": "string", "required": true}, "locale": {"type": "string", "private": true, "visible": false, "writable": true, "configurable": false}, "Started": {"type": "datetime", "required": true}, "Stopped": {"type": "datetime", "required": true}, "PlayTime": {"type": "integer", "required": true}, "track_id": {"type": "relation", "target": "api::track.track", "relation": "manyToOne", "inversedBy": "tracklist_items"}, "localizations": {"type": "relation", "target": "api::tracklist-item.tracklist-item", "private": true, "visible": false, "relation": "oneToMany", "writable": false, "joinColumn": {"name": "document_id", "referencedTable": "tracklist_items", "referencedColumn": "document_id"}, "configurable": false, "unstable_virtual": true}}	2026-03-06 22:23:32.705	2
67	api::tracklist-item.tracklist-item	xrmcgz2e3h26yxeqffw1aqqz	\N	published	{"id": 17, "Album": "Wavefile_Dayjob", "Order": 3, "Title": "Wavefile_Dayjob", "Artist": "Client_03", "Player": 2, "Source": "Player 1 USB", "locale": null, "Started": "2026-02-12T16:53:23.000Z", "Stopped": "2026-02-12T16:53:44.000Z", "PlayTime": 21, "track_id": {"locale": null, "documentId": "hf8ly8j41cbv850s2i9tugtg", "publishedAt": null}, "documentId": "xrmcgz2e3h26yxeqffw1aqqz"}	{"Album": {"type": "string", "required": true}, "Order": {"type": "integer", "required": true}, "Title": {"type": "string", "required": true}, "Artist": {"type": "string", "required": true}, "Player": {"type": "integer", "required": true}, "Source": {"type": "string", "required": true}, "locale": {"type": "string", "private": true, "visible": false, "writable": true, "configurable": false}, "Started": {"type": "datetime", "required": true}, "Stopped": {"type": "datetime", "required": true}, "PlayTime": {"type": "integer", "required": true}, "track_id": {"type": "relation", "target": "api::track.track", "relation": "manyToOne", "inversedBy": "tracklist_items"}, "localizations": {"type": "relation", "target": "api::tracklist-item.tracklist-item", "private": true, "visible": false, "relation": "oneToMany", "writable": false, "joinColumn": {"name": "document_id", "referencedTable": "tracklist_items", "referencedColumn": "document_id"}, "configurable": false, "unstable_virtual": true}}	2026-03-06 22:23:32.794	2
68	api::track.track	hf8ly8j41cbv850s2i9tugtg	\N	draft	{"id": 20, "Title": "001 episode - track", "locale": null, "documentId": "hf8ly8j41cbv850s2i9tugtg", "episode_id": {"locale": null, "documentId": "ajsow3iunezzyccqss6r711j", "publishedAt": null}, "tracklist_items": [{"locale": null, "documentId": "z4miy3cixpdccvgjhxgqp6l4", "publishedAt": null}, {"locale": null, "documentId": "xrmcgz2e3h26yxeqffw1aqqz", "publishedAt": null}], "tracklist_items_import": {"id": 2}}	{"Title": {"type": "string", "required": true}, "locale": {"type": "string", "private": true, "visible": false, "writable": true, "configurable": false}, "episode_id": {"type": "relation", "target": "api::episode.episode", "relation": "oneToOne", "inversedBy": "track_id"}, "localizations": {"type": "relation", "target": "api::track.track", "private": true, "visible": false, "relation": "oneToMany", "writable": false, "joinColumn": {"name": "document_id", "referencedTable": "tracks", "referencedColumn": "document_id"}, "configurable": false, "unstable_virtual": true}, "tracklist_items": {"type": "relation", "target": "api::tracklist-item.tracklist-item", "mappedBy": "track_id", "relation": "oneToMany"}, "tracklist_items_import": {"type": "media", "multiple": false, "allowedTypes": ["files"]}}	2026-03-06 22:23:33.577	2
69	api::track.track	hf8ly8j41cbv850s2i9tugtg	\N	draft	{"id": 20, "Title": "001 episode - track", "locale": null, "documentId": "hf8ly8j41cbv850s2i9tugtg", "episode_id": {"locale": null, "documentId": "ajsow3iunezzyccqss6r711j", "publishedAt": null}, "tracklist_items": [], "tracklist_items_import": null}	{"Title": {"type": "string", "required": true}, "locale": {"type": "string", "private": true, "visible": false, "writable": true, "configurable": false}, "episode_id": {"type": "relation", "target": "api::episode.episode", "relation": "oneToOne", "inversedBy": "track_id"}, "localizations": {"type": "relation", "target": "api::track.track", "private": true, "visible": false, "relation": "oneToMany", "writable": false, "joinColumn": {"name": "document_id", "referencedTable": "tracks", "referencedColumn": "document_id"}, "configurable": false, "unstable_virtual": true}, "tracklist_items": {"type": "relation", "target": "api::tracklist-item.tracklist-item", "mappedBy": "track_id", "relation": "oneToMany"}, "tracklist_items_import": {"type": "media", "multiple": false, "allowedTypes": ["files"]}}	2026-03-06 22:31:07.107	2
70	api::tracklist-item.tracklist-item	ar0cw9vn0h0wlsfcj5jt8omi	\N	published	{"id": 19, "Album": "Wavefile_Dayjob", "Order": 2, "Title": "Wavefile_Dayjob", "Artist": "Client_03", "Player": 1, "Source": "Player 1 USB", "locale": null, "Started": "2026-02-12T16:53:32.000Z", "Stopped": "2026-02-12T16:53:44.000Z", "PlayTime": 11, "track_id": {"locale": null, "documentId": "hf8ly8j41cbv850s2i9tugtg", "publishedAt": null}, "documentId": "ar0cw9vn0h0wlsfcj5jt8omi"}	{"Album": {"type": "string", "required": true}, "Order": {"type": "integer", "required": true}, "Title": {"type": "string", "required": true}, "Artist": {"type": "string", "required": true}, "Player": {"type": "integer", "required": true}, "Source": {"type": "string", "required": true}, "locale": {"type": "string", "private": true, "visible": false, "writable": true, "configurable": false}, "Started": {"type": "datetime", "required": true}, "Stopped": {"type": "datetime", "required": true}, "PlayTime": {"type": "integer", "required": true}, "track_id": {"type": "relation", "target": "api::track.track", "relation": "manyToOne", "inversedBy": "tracklist_items"}, "localizations": {"type": "relation", "target": "api::tracklist-item.tracklist-item", "private": true, "visible": false, "relation": "oneToMany", "writable": false, "joinColumn": {"name": "document_id", "referencedTable": "tracklist_items", "referencedColumn": "document_id"}, "configurable": false, "unstable_virtual": true}}	2026-03-06 22:31:36.346	2
71	api::tracklist-item.tracklist-item	dy05ie3tdkxoy5qzurcchxv5	\N	published	{"id": 21, "Album": "Wavefile_Dayjob", "Order": 3, "Title": "Wavefile_Dayjob", "Artist": "Client_03", "Player": 2, "Source": "Player 1 USB", "locale": null, "Started": "2026-02-12T16:53:23.000Z", "Stopped": "2026-02-12T16:53:44.000Z", "PlayTime": 21, "track_id": {"locale": null, "documentId": "hf8ly8j41cbv850s2i9tugtg", "publishedAt": null}, "documentId": "dy05ie3tdkxoy5qzurcchxv5"}	{"Album": {"type": "string", "required": true}, "Order": {"type": "integer", "required": true}, "Title": {"type": "string", "required": true}, "Artist": {"type": "string", "required": true}, "Player": {"type": "integer", "required": true}, "Source": {"type": "string", "required": true}, "locale": {"type": "string", "private": true, "visible": false, "writable": true, "configurable": false}, "Started": {"type": "datetime", "required": true}, "Stopped": {"type": "datetime", "required": true}, "PlayTime": {"type": "integer", "required": true}, "track_id": {"type": "relation", "target": "api::track.track", "relation": "manyToOne", "inversedBy": "tracklist_items"}, "localizations": {"type": "relation", "target": "api::tracklist-item.tracklist-item", "private": true, "visible": false, "relation": "oneToMany", "writable": false, "joinColumn": {"name": "document_id", "referencedTable": "tracklist_items", "referencedColumn": "document_id"}, "configurable": false, "unstable_virtual": true}}	2026-03-06 22:31:36.421	2
72	api::track.track	hf8ly8j41cbv850s2i9tugtg	\N	draft	{"id": 20, "Title": "001 episode - track", "locale": null, "documentId": "hf8ly8j41cbv850s2i9tugtg", "episode_id": {"locale": null, "documentId": "ajsow3iunezzyccqss6r711j", "publishedAt": null}, "tracklist_items": [{"locale": null, "documentId": "ar0cw9vn0h0wlsfcj5jt8omi", "publishedAt": null}, {"locale": null, "documentId": "dy05ie3tdkxoy5qzurcchxv5", "publishedAt": null}], "tracklist_items_import": {"id": 5}}	{"Title": {"type": "string", "required": true}, "locale": {"type": "string", "private": true, "visible": false, "writable": true, "configurable": false}, "episode_id": {"type": "relation", "target": "api::episode.episode", "relation": "oneToOne", "inversedBy": "track_id"}, "localizations": {"type": "relation", "target": "api::track.track", "private": true, "visible": false, "relation": "oneToMany", "writable": false, "joinColumn": {"name": "document_id", "referencedTable": "tracks", "referencedColumn": "document_id"}, "configurable": false, "unstable_virtual": true}, "tracklist_items": {"type": "relation", "target": "api::tracklist-item.tracklist-item", "mappedBy": "track_id", "relation": "oneToMany"}, "tracklist_items_import": {"type": "media", "multiple": false, "allowedTypes": ["files"]}}	2026-03-06 22:31:37.12	2
73	api::tracklist-item.tracklist-item	w5as3hu3q9x62pt92a96aoe3	\N	draft	{"id": 23, "Album": "Wavefile_Dayjob", "Order": 2, "Title": "Wavefile_Dayjob", "Artist": "Client_03", "Player": 1, "Source": "Player 1 USB", "locale": null, "Started": "2026-02-12T16:53:32.000Z", "Stopped": "2026-02-12T16:53:44.000Z", "PlayTime": 11, "track_id": {"locale": null, "documentId": "hf8ly8j41cbv850s2i9tugtg", "publishedAt": null}, "documentId": "w5as3hu3q9x62pt92a96aoe3"}	{"Album": {"type": "string", "required": true}, "Order": {"type": "integer", "required": true}, "Title": {"type": "string", "required": true}, "Artist": {"type": "string", "required": true}, "Player": {"type": "integer", "required": true}, "Source": {"type": "string", "required": true}, "locale": {"type": "string", "private": true, "visible": false, "writable": true, "configurable": false}, "Started": {"type": "datetime", "required": true}, "Stopped": {"type": "datetime", "required": true}, "PlayTime": {"type": "integer", "required": true}, "track_id": {"type": "relation", "target": "api::track.track", "relation": "manyToOne", "inversedBy": "tracklist_items"}, "localizations": {"type": "relation", "target": "api::tracklist-item.tracklist-item", "private": true, "visible": false, "relation": "oneToMany", "writable": false, "joinColumn": {"name": "document_id", "referencedTable": "tracklist_items", "referencedColumn": "document_id"}, "configurable": false, "unstable_virtual": true}}	2026-03-06 22:34:01.166	2
74	api::tracklist-item.tracklist-item	n26q4ayl76n77wd1enzyatl0	\N	draft	{"id": 25, "Album": "Wavefile_Dayjob", "Order": 3, "Title": "Wavefile_Dayjob", "Artist": "Client_03", "Player": 2, "Source": "Player 1 USB", "locale": null, "Started": "2026-02-12T16:53:23.000Z", "Stopped": "2026-02-12T16:53:44.000Z", "PlayTime": 21, "track_id": {"locale": null, "documentId": "hf8ly8j41cbv850s2i9tugtg", "publishedAt": null}, "documentId": "n26q4ayl76n77wd1enzyatl0"}	{"Album": {"type": "string", "required": true}, "Order": {"type": "integer", "required": true}, "Title": {"type": "string", "required": true}, "Artist": {"type": "string", "required": true}, "Player": {"type": "integer", "required": true}, "Source": {"type": "string", "required": true}, "locale": {"type": "string", "private": true, "visible": false, "writable": true, "configurable": false}, "Started": {"type": "datetime", "required": true}, "Stopped": {"type": "datetime", "required": true}, "PlayTime": {"type": "integer", "required": true}, "track_id": {"type": "relation", "target": "api::track.track", "relation": "manyToOne", "inversedBy": "tracklist_items"}, "localizations": {"type": "relation", "target": "api::tracklist-item.tracklist-item", "private": true, "visible": false, "relation": "oneToMany", "writable": false, "joinColumn": {"name": "document_id", "referencedTable": "tracklist_items", "referencedColumn": "document_id"}, "configurable": false, "unstable_virtual": true}}	2026-03-06 22:34:01.28	2
75	api::tracklist-item.tracklist-item	mnqapn3e0oldchypfoh92ujl	\N	published	{"id": 27, "Album": "Wavefile_Dayjob", "Order": 2, "Title": "Wavefile_Dayjob", "Artist": "Client_03", "Player": 1, "Source": "Player 1 USB", "locale": null, "Started": "2026-02-12T16:53:32.000Z", "Stopped": "2026-02-12T16:53:44.000Z", "PlayTime": 11, "track_id": {"locale": null, "documentId": "hf8ly8j41cbv850s2i9tugtg", "publishedAt": "2026-03-06T21:33:57.361Z"}, "documentId": "mnqapn3e0oldchypfoh92ujl"}	{"Album": {"type": "string", "required": true}, "Order": {"type": "integer", "required": true}, "Title": {"type": "string", "required": true}, "Artist": {"type": "string", "required": true}, "Player": {"type": "integer", "required": true}, "Source": {"type": "string", "required": true}, "locale": {"type": "string", "private": true, "visible": false, "writable": true, "configurable": false}, "Started": {"type": "datetime", "required": true}, "Stopped": {"type": "datetime", "required": true}, "PlayTime": {"type": "integer", "required": true}, "track_id": {"type": "relation", "target": "api::track.track", "relation": "manyToOne", "inversedBy": "tracklist_items"}, "localizations": {"type": "relation", "target": "api::tracklist-item.tracklist-item", "private": true, "visible": false, "relation": "oneToMany", "writable": false, "joinColumn": {"name": "document_id", "referencedTable": "tracklist_items", "referencedColumn": "document_id"}, "configurable": false, "unstable_virtual": true}}	2026-03-06 22:34:01.985	2
76	api::tracklist-item.tracklist-item	b2dmgs29leo0ezvlulnkc4az	\N	published	{"id": 29, "Album": "Wavefile_Dayjob", "Order": 3, "Title": "Wavefile_Dayjob", "Artist": "Client_03", "Player": 2, "Source": "Player 1 USB", "locale": null, "Started": "2026-02-12T16:53:23.000Z", "Stopped": "2026-02-12T16:53:44.000Z", "PlayTime": 21, "track_id": {"locale": null, "documentId": "hf8ly8j41cbv850s2i9tugtg", "publishedAt": "2026-03-06T21:33:57.361Z"}, "documentId": "b2dmgs29leo0ezvlulnkc4az"}	{"Album": {"type": "string", "required": true}, "Order": {"type": "integer", "required": true}, "Title": {"type": "string", "required": true}, "Artist": {"type": "string", "required": true}, "Player": {"type": "integer", "required": true}, "Source": {"type": "string", "required": true}, "locale": {"type": "string", "private": true, "visible": false, "writable": true, "configurable": false}, "Started": {"type": "datetime", "required": true}, "Stopped": {"type": "datetime", "required": true}, "PlayTime": {"type": "integer", "required": true}, "track_id": {"type": "relation", "target": "api::track.track", "relation": "manyToOne", "inversedBy": "tracklist_items"}, "localizations": {"type": "relation", "target": "api::tracklist-item.tracklist-item", "private": true, "visible": false, "relation": "oneToMany", "writable": false, "joinColumn": {"name": "document_id", "referencedTable": "tracklist_items", "referencedColumn": "document_id"}, "configurable": false, "unstable_virtual": true}}	2026-03-06 22:34:02.031	2
77	api::track.track	hf8ly8j41cbv850s2i9tugtg	\N	published	{"id": 20, "Title": "001 episode - track", "locale": null, "documentId": "hf8ly8j41cbv850s2i9tugtg", "episode_id": {"locale": null, "documentId": "ajsow3iunezzyccqss6r711j", "publishedAt": null}, "tracklist_items": [{"locale": null, "documentId": "w5as3hu3q9x62pt92a96aoe3", "publishedAt": null}, {"locale": null, "documentId": "n26q4ayl76n77wd1enzyatl0", "publishedAt": null}], "tracklist_items_import": {"id": 5}}	{"Title": {"type": "string", "required": true}, "locale": {"type": "string", "private": true, "visible": false, "writable": true, "configurable": false}, "episode_id": {"type": "relation", "target": "api::episode.episode", "relation": "oneToOne", "inversedBy": "track_id"}, "localizations": {"type": "relation", "target": "api::track.track", "private": true, "visible": false, "relation": "oneToMany", "writable": false, "joinColumn": {"name": "document_id", "referencedTable": "tracks", "referencedColumn": "document_id"}, "configurable": false, "unstable_virtual": true}, "tracklist_items": {"type": "relation", "target": "api::tracklist-item.tracklist-item", "mappedBy": "track_id", "relation": "oneToMany"}, "tracklist_items_import": {"type": "media", "multiple": false, "allowedTypes": ["files"]}}	2026-03-06 22:34:02.38	2
78	api::track.track	hf8ly8j41cbv850s2i9tugtg	\N	published	{"id": 20, "Title": "001 episode - track", "locale": null, "documentId": "hf8ly8j41cbv850s2i9tugtg", "episode_id": {"locale": null, "documentId": "ajsow3iunezzyccqss6r711j", "publishedAt": null}, "tracklist_items": [], "tracklist_items_import": {"id": 5}}	{"Title": {"type": "string", "required": true}, "locale": {"type": "string", "private": true, "visible": false, "writable": true, "configurable": false}, "episode_id": {"type": "relation", "target": "api::episode.episode", "relation": "oneToOne", "inversedBy": "track_id"}, "localizations": {"type": "relation", "target": "api::track.track", "private": true, "visible": false, "relation": "oneToMany", "writable": false, "joinColumn": {"name": "document_id", "referencedTable": "tracks", "referencedColumn": "document_id"}, "configurable": false, "unstable_virtual": true}, "tracklist_items": {"type": "relation", "target": "api::tracklist-item.tracklist-item", "mappedBy": "track_id", "relation": "oneToMany"}, "tracklist_items_import": {"type": "media", "multiple": false, "allowedTypes": ["files"]}}	2026-03-06 22:34:02.488	2
80	api::tracklist-item.tracklist-item	ykqpf7d6vdqt52su8op0pkow	\N	draft	{"id": 31, "Album": "Wavefile_Dayjob", "Order": 2, "Title": "Wavefile_Dayjob", "Artist": "Client_03", "Player": 1, "Source": "Player 1 USB", "locale": null, "Started": "2026-02-12T16:53:32.000Z", "Stopped": "2026-02-12T16:53:44.000Z", "PlayTime": 11, "track_id": {"locale": null, "documentId": "hf8ly8j41cbv850s2i9tugtg", "publishedAt": null}, "documentId": "ykqpf7d6vdqt52su8op0pkow"}	{"Album": {"type": "string", "required": true}, "Order": {"type": "integer", "required": true}, "Title": {"type": "string", "required": true}, "Artist": {"type": "string", "required": true}, "Player": {"type": "integer", "required": true}, "Source": {"type": "string", "required": true}, "locale": {"type": "string", "private": true, "visible": false, "writable": true, "configurable": false}, "Started": {"type": "datetime", "required": true}, "Stopped": {"type": "datetime", "required": true}, "PlayTime": {"type": "integer", "required": true}, "track_id": {"type": "relation", "target": "api::track.track", "relation": "manyToOne", "inversedBy": "tracklist_items"}, "localizations": {"type": "relation", "target": "api::tracklist-item.tracklist-item", "private": true, "visible": false, "relation": "oneToMany", "writable": false, "joinColumn": {"name": "document_id", "referencedTable": "tracklist_items", "referencedColumn": "document_id"}, "configurable": false, "unstable_virtual": true}}	2026-03-06 22:35:56.595	2
83	api::tracklist-item.tracklist-item	oyuvvqsd2wkkr39ki5r08gxq	\N	published	{"id": 37, "Album": "Wavefile_Dayjob", "Order": 3, "Title": "Wavefile_Dayjob", "Artist": "Client_03", "Player": 2, "Source": "Player 1 USB", "locale": null, "Started": "2026-02-12T16:53:23.000Z", "Stopped": "2026-02-12T16:53:44.000Z", "PlayTime": 21, "track_id": {"locale": null, "documentId": "hf8ly8j41cbv850s2i9tugtg", "publishedAt": "2026-03-06T21:35:52.841Z"}, "documentId": "oyuvvqsd2wkkr39ki5r08gxq"}	{"Album": {"type": "string", "required": true}, "Order": {"type": "integer", "required": true}, "Title": {"type": "string", "required": true}, "Artist": {"type": "string", "required": true}, "Player": {"type": "integer", "required": true}, "Source": {"type": "string", "required": true}, "locale": {"type": "string", "private": true, "visible": false, "writable": true, "configurable": false}, "Started": {"type": "datetime", "required": true}, "Stopped": {"type": "datetime", "required": true}, "PlayTime": {"type": "integer", "required": true}, "track_id": {"type": "relation", "target": "api::track.track", "relation": "manyToOne", "inversedBy": "tracklist_items"}, "localizations": {"type": "relation", "target": "api::tracklist-item.tracklist-item", "private": true, "visible": false, "relation": "oneToMany", "writable": false, "joinColumn": {"name": "document_id", "referencedTable": "tracklist_items", "referencedColumn": "document_id"}, "configurable": false, "unstable_virtual": true}}	2026-03-06 22:35:57.358	2
79	api::track.track	hf8ly8j41cbv850s2i9tugtg	\N	draft	{"id": 20, "Title": "001 episode - track", "locale": null, "documentId": "hf8ly8j41cbv850s2i9tugtg", "episode_id": {"locale": null, "documentId": "ajsow3iunezzyccqss6r711j", "publishedAt": null}, "tracklist_items": [], "tracklist_items_import": {"id": 5}}	{"Title": {"type": "string", "required": true}, "locale": {"type": "string", "private": true, "visible": false, "writable": true, "configurable": false}, "episode_id": {"type": "relation", "target": "api::episode.episode", "relation": "oneToOne", "inversedBy": "track_id"}, "localizations": {"type": "relation", "target": "api::track.track", "private": true, "visible": false, "relation": "oneToMany", "writable": false, "joinColumn": {"name": "document_id", "referencedTable": "tracks", "referencedColumn": "document_id"}, "configurable": false, "unstable_virtual": true}, "tracklist_items": {"type": "relation", "target": "api::tracklist-item.tracklist-item", "mappedBy": "track_id", "relation": "oneToMany"}, "tracklist_items_import": {"type": "media", "multiple": false, "allowedTypes": ["files"]}}	2026-03-06 22:35:16.018	2
81	api::tracklist-item.tracklist-item	y5smdpoz5zg5cvbzsdoeoi34	\N	draft	{"id": 33, "Album": "Wavefile_Dayjob", "Order": 3, "Title": "Wavefile_Dayjob", "Artist": "Client_03", "Player": 2, "Source": "Player 1 USB", "locale": null, "Started": "2026-02-12T16:53:23.000Z", "Stopped": "2026-02-12T16:53:44.000Z", "PlayTime": 21, "track_id": {"locale": null, "documentId": "hf8ly8j41cbv850s2i9tugtg", "publishedAt": null}, "documentId": "y5smdpoz5zg5cvbzsdoeoi34"}	{"Album": {"type": "string", "required": true}, "Order": {"type": "integer", "required": true}, "Title": {"type": "string", "required": true}, "Artist": {"type": "string", "required": true}, "Player": {"type": "integer", "required": true}, "Source": {"type": "string", "required": true}, "locale": {"type": "string", "private": true, "visible": false, "writable": true, "configurable": false}, "Started": {"type": "datetime", "required": true}, "Stopped": {"type": "datetime", "required": true}, "PlayTime": {"type": "integer", "required": true}, "track_id": {"type": "relation", "target": "api::track.track", "relation": "manyToOne", "inversedBy": "tracklist_items"}, "localizations": {"type": "relation", "target": "api::tracklist-item.tracklist-item", "private": true, "visible": false, "relation": "oneToMany", "writable": false, "joinColumn": {"name": "document_id", "referencedTable": "tracklist_items", "referencedColumn": "document_id"}, "configurable": false, "unstable_virtual": true}}	2026-03-06 22:35:56.639	2
82	api::tracklist-item.tracklist-item	us70vbwkdj4r8tclnusvugn6	\N	published	{"id": 35, "Album": "Wavefile_Dayjob", "Order": 2, "Title": "Wavefile_Dayjob", "Artist": "Client_03", "Player": 1, "Source": "Player 1 USB", "locale": null, "Started": "2026-02-12T16:53:32.000Z", "Stopped": "2026-02-12T16:53:44.000Z", "PlayTime": 11, "track_id": {"locale": null, "documentId": "hf8ly8j41cbv850s2i9tugtg", "publishedAt": "2026-03-06T21:35:52.841Z"}, "documentId": "us70vbwkdj4r8tclnusvugn6"}	{"Album": {"type": "string", "required": true}, "Order": {"type": "integer", "required": true}, "Title": {"type": "string", "required": true}, "Artist": {"type": "string", "required": true}, "Player": {"type": "integer", "required": true}, "Source": {"type": "string", "required": true}, "locale": {"type": "string", "private": true, "visible": false, "writable": true, "configurable": false}, "Started": {"type": "datetime", "required": true}, "Stopped": {"type": "datetime", "required": true}, "PlayTime": {"type": "integer", "required": true}, "track_id": {"type": "relation", "target": "api::track.track", "relation": "manyToOne", "inversedBy": "tracklist_items"}, "localizations": {"type": "relation", "target": "api::tracklist-item.tracklist-item", "private": true, "visible": false, "relation": "oneToMany", "writable": false, "joinColumn": {"name": "document_id", "referencedTable": "tracklist_items", "referencedColumn": "document_id"}, "configurable": false, "unstable_virtual": true}}	2026-03-06 22:35:57.31	2
84	api::track.track	hf8ly8j41cbv850s2i9tugtg	\N	published	{"id": 20, "Title": "001 episode - track", "locale": null, "documentId": "hf8ly8j41cbv850s2i9tugtg", "episode_id": {"locale": null, "documentId": "ajsow3iunezzyccqss6r711j", "publishedAt": null}, "tracklist_items": [{"locale": null, "documentId": "ykqpf7d6vdqt52su8op0pkow", "publishedAt": null}, {"locale": null, "documentId": "y5smdpoz5zg5cvbzsdoeoi34", "publishedAt": null}], "tracklist_items_import": {"id": 5}}	{"Title": {"type": "string", "required": true}, "locale": {"type": "string", "private": true, "visible": false, "writable": true, "configurable": false}, "episode_id": {"type": "relation", "target": "api::episode.episode", "relation": "oneToOne", "inversedBy": "track_id"}, "localizations": {"type": "relation", "target": "api::track.track", "private": true, "visible": false, "relation": "oneToMany", "writable": false, "joinColumn": {"name": "document_id", "referencedTable": "tracks", "referencedColumn": "document_id"}, "configurable": false, "unstable_virtual": true}, "tracklist_items": {"type": "relation", "target": "api::tracklist-item.tracklist-item", "mappedBy": "track_id", "relation": "oneToMany"}, "tracklist_items_import": {"type": "media", "multiple": false, "allowedTypes": ["files"]}}	2026-03-06 22:35:57.705	2
85	api::track.track	hf8ly8j41cbv850s2i9tugtg	\N	published	{"id": 20, "Title": "001 episode - track", "locale": null, "documentId": "hf8ly8j41cbv850s2i9tugtg", "episode_id": {"locale": null, "documentId": "ajsow3iunezzyccqss6r711j", "publishedAt": null}, "tracklist_items": [], "tracklist_items_import": {"id": 5}}	{"Title": {"type": "string", "required": true}, "locale": {"type": "string", "private": true, "visible": false, "writable": true, "configurable": false}, "episode_id": {"type": "relation", "target": "api::episode.episode", "relation": "oneToOne", "inversedBy": "track_id"}, "localizations": {"type": "relation", "target": "api::track.track", "private": true, "visible": false, "relation": "oneToMany", "writable": false, "joinColumn": {"name": "document_id", "referencedTable": "tracks", "referencedColumn": "document_id"}, "configurable": false, "unstable_virtual": true}, "tracklist_items": {"type": "relation", "target": "api::tracklist-item.tracklist-item", "mappedBy": "track_id", "relation": "oneToMany"}, "tracklist_items_import": {"type": "media", "multiple": false, "allowedTypes": ["files"]}}	2026-03-06 22:35:57.825	2
86	api::tracklist-item.tracklist-item	ptgi92xvpfz6vrs5so09kopv	\N	published	{"id": 39, "Album": "Wavefile_Dayjob", "Order": 2, "Title": "Wavefile_Dayjob", "Artist": "Client_03", "Player": 1, "Source": "Player 1 USB", "locale": null, "Started": "2026-02-12T16:53:32.000Z", "Stopped": "2026-02-12T16:53:44.000Z", "PlayTime": 11, "track_id": {"locale": null, "documentId": "hf8ly8j41cbv850s2i9tugtg", "publishedAt": null}, "documentId": "ptgi92xvpfz6vrs5so09kopv"}	{"Album": {"type": "string", "required": true}, "Order": {"type": "integer", "required": true}, "Title": {"type": "string", "required": true}, "Artist": {"type": "string", "required": true}, "Player": {"type": "integer", "required": true}, "Source": {"type": "string", "required": true}, "locale": {"type": "string", "private": true, "visible": false, "writable": true, "configurable": false}, "Started": {"type": "datetime", "required": true}, "Stopped": {"type": "datetime", "required": true}, "PlayTime": {"type": "integer", "required": true}, "track_id": {"type": "relation", "target": "api::track.track", "relation": "manyToOne", "inversedBy": "tracklist_items"}, "localizations": {"type": "relation", "target": "api::tracklist-item.tracklist-item", "private": true, "visible": false, "relation": "oneToMany", "writable": false, "joinColumn": {"name": "document_id", "referencedTable": "tracklist_items", "referencedColumn": "document_id"}, "configurable": false, "unstable_virtual": true}}	2026-03-06 22:44:44.394	2
87	api::tracklist-item.tracklist-item	v4oy2mr7mui7xffvlni8c8dv	\N	published	{"id": 41, "Album": "Wavefile_Dayjob", "Order": 3, "Title": "Wavefile_Dayjob", "Artist": "Client_03", "Player": 2, "Source": "Player 1 USB", "locale": null, "Started": "2026-02-12T16:53:23.000Z", "Stopped": "2026-02-12T16:53:44.000Z", "PlayTime": 21, "track_id": {"locale": null, "documentId": "hf8ly8j41cbv850s2i9tugtg", "publishedAt": null}, "documentId": "v4oy2mr7mui7xffvlni8c8dv"}	{"Album": {"type": "string", "required": true}, "Order": {"type": "integer", "required": true}, "Title": {"type": "string", "required": true}, "Artist": {"type": "string", "required": true}, "Player": {"type": "integer", "required": true}, "Source": {"type": "string", "required": true}, "locale": {"type": "string", "private": true, "visible": false, "writable": true, "configurable": false}, "Started": {"type": "datetime", "required": true}, "Stopped": {"type": "datetime", "required": true}, "PlayTime": {"type": "integer", "required": true}, "track_id": {"type": "relation", "target": "api::track.track", "relation": "manyToOne", "inversedBy": "tracklist_items"}, "localizations": {"type": "relation", "target": "api::tracklist-item.tracklist-item", "private": true, "visible": false, "relation": "oneToMany", "writable": false, "joinColumn": {"name": "document_id", "referencedTable": "tracklist_items", "referencedColumn": "document_id"}, "configurable": false, "unstable_virtual": true}}	2026-03-06 22:44:44.717	2
88	api::track.track	hf8ly8j41cbv850s2i9tugtg	\N	modified	{"id": 20, "Title": "001 episode - track", "locale": null, "documentId": "hf8ly8j41cbv850s2i9tugtg", "episode_id": {"locale": null, "documentId": "ajsow3iunezzyccqss6r711j", "publishedAt": null}, "tracklist_items": [{"locale": null, "documentId": "ptgi92xvpfz6vrs5so09kopv", "publishedAt": null}, {"locale": null, "documentId": "v4oy2mr7mui7xffvlni8c8dv", "publishedAt": null}], "tracklist_items_import": {"id": 5}}	{"Title": {"type": "string", "required": true}, "locale": {"type": "string", "private": true, "visible": false, "writable": true, "configurable": false}, "episode_id": {"type": "relation", "target": "api::episode.episode", "relation": "oneToOne", "inversedBy": "track_id"}, "localizations": {"type": "relation", "target": "api::track.track", "private": true, "visible": false, "relation": "oneToMany", "writable": false, "joinColumn": {"name": "document_id", "referencedTable": "tracks", "referencedColumn": "document_id"}, "configurable": false, "unstable_virtual": true}, "tracklist_items": {"type": "relation", "target": "api::tracklist-item.tracklist-item", "mappedBy": "track_id", "relation": "oneToMany"}, "tracklist_items_import": {"type": "media", "multiple": false, "allowedTypes": ["files"]}}	2026-03-06 22:44:46.768	2
89	api::tracklist-item.tracklist-item	ppvxrchbr0b9roq12rxsgag1	\N	draft	{"id": 43, "Album": "Wavefile_Dayjob", "Order": 2, "Title": "Wavefile_Dayjob", "Artist": "Client_03", "Player": 1, "Source": "Player 1 USB", "locale": null, "Started": "2026-02-12T16:53:32.000Z", "Stopped": "2026-02-12T16:53:44.000Z", "PlayTime": 11, "track_id": {"locale": null, "documentId": "ybsrc00mi764i6gr8rcqxlz0", "publishedAt": null}, "documentId": "ppvxrchbr0b9roq12rxsgag1"}	{"Album": {"type": "string", "required": true}, "Order": {"type": "integer", "required": true}, "Title": {"type": "string", "required": true}, "Artist": {"type": "string", "required": true}, "Player": {"type": "integer", "required": true}, "Source": {"type": "string", "required": true}, "locale": {"type": "string", "private": true, "visible": false, "writable": true, "configurable": false}, "Started": {"type": "datetime", "required": true}, "Stopped": {"type": "datetime", "required": true}, "PlayTime": {"type": "integer", "required": true}, "track_id": {"type": "relation", "target": "api::track.track", "relation": "manyToOne", "inversedBy": "tracklist_items"}, "localizations": {"type": "relation", "target": "api::tracklist-item.tracklist-item", "private": true, "visible": false, "relation": "oneToMany", "writable": false, "joinColumn": {"name": "document_id", "referencedTable": "tracklist_items", "referencedColumn": "document_id"}, "configurable": false, "unstable_virtual": true}}	2026-03-06 23:49:20.076	2
90	api::tracklist-item.tracklist-item	oiwhz5srttbiamriw3gshrxn	\N	draft	{"id": 44, "Album": "Wavefile_Dayjob", "Order": 3, "Title": "Wavefile_Dayjob", "Artist": "Client_03", "Player": 2, "Source": "Player 1 USB", "locale": null, "Started": "2026-02-12T16:53:23.000Z", "Stopped": "2026-02-12T16:53:44.000Z", "PlayTime": 21, "track_id": {"locale": null, "documentId": "ybsrc00mi764i6gr8rcqxlz0", "publishedAt": null}, "documentId": "oiwhz5srttbiamriw3gshrxn"}	{"Album": {"type": "string", "required": true}, "Order": {"type": "integer", "required": true}, "Title": {"type": "string", "required": true}, "Artist": {"type": "string", "required": true}, "Player": {"type": "integer", "required": true}, "Source": {"type": "string", "required": true}, "locale": {"type": "string", "private": true, "visible": false, "writable": true, "configurable": false}, "Started": {"type": "datetime", "required": true}, "Stopped": {"type": "datetime", "required": true}, "PlayTime": {"type": "integer", "required": true}, "track_id": {"type": "relation", "target": "api::track.track", "relation": "manyToOne", "inversedBy": "tracklist_items"}, "localizations": {"type": "relation", "target": "api::tracklist-item.tracklist-item", "private": true, "visible": false, "relation": "oneToMany", "writable": false, "joinColumn": {"name": "document_id", "referencedTable": "tracklist_items", "referencedColumn": "document_id"}, "configurable": false, "unstable_virtual": true}}	2026-03-06 23:49:20.173	2
91	api::track.track	ybsrc00mi764i6gr8rcqxlz0	\N	draft	{"id": 23, "Title": "001 episdoe - traclist", "locale": null, "documentId": "ybsrc00mi764i6gr8rcqxlz0", "episode_id": {"locale": null, "documentId": "ajsow3iunezzyccqss6r711j", "publishedAt": null}, "tracklist_items": [{"locale": null, "documentId": "ppvxrchbr0b9roq12rxsgag1", "publishedAt": null}, {"locale": null, "documentId": "oiwhz5srttbiamriw3gshrxn", "publishedAt": null}], "tracklist_items_import": {"id": 5}}	{"Title": {"type": "string", "required": true}, "locale": {"type": "string", "private": true, "visible": false, "writable": true, "configurable": false}, "episode_id": {"type": "relation", "target": "api::episode.episode", "relation": "oneToOne", "inversedBy": "track_id"}, "localizations": {"type": "relation", "target": "api::track.track", "private": true, "visible": false, "relation": "oneToMany", "writable": false, "joinColumn": {"name": "document_id", "referencedTable": "tracks", "referencedColumn": "document_id"}, "configurable": false, "unstable_virtual": true}, "tracklist_items": {"type": "relation", "target": "api::tracklist-item.tracklist-item", "mappedBy": "track_id", "relation": "oneToMany"}, "tracklist_items_import": {"type": "media", "multiple": false, "allowedTypes": ["files"]}}	2026-03-06 23:49:20.818	2
92	api::track.track	ybsrc00mi764i6gr8rcqxlz0	\N	draft	{"id": 23, "Title": "001 episdoe - traclist", "locale": null, "documentId": "ybsrc00mi764i6gr8rcqxlz0", "episode_id": {"locale": null, "documentId": "ajsow3iunezzyccqss6r711j", "publishedAt": null}, "tracklist_items": [{"locale": null, "documentId": "ppvxrchbr0b9roq12rxsgag1", "publishedAt": null}, {"locale": null, "documentId": "oiwhz5srttbiamriw3gshrxn", "publishedAt": null}], "tracklist_items_import": {"id": 5}}	{"Title": {"type": "string", "required": true}, "locale": {"type": "string", "private": true, "visible": false, "writable": true, "configurable": false}, "episode_id": {"type": "relation", "target": "api::episode.episode", "relation": "oneToOne", "inversedBy": "track_id"}, "localizations": {"type": "relation", "target": "api::track.track", "private": true, "visible": false, "relation": "oneToMany", "writable": false, "joinColumn": {"name": "document_id", "referencedTable": "tracks", "referencedColumn": "document_id"}, "configurable": false, "unstable_virtual": true}, "tracklist_items": {"type": "relation", "target": "api::tracklist-item.tracklist-item", "mappedBy": "track_id", "relation": "oneToMany"}, "tracklist_items_import": {"type": "media", "multiple": false, "allowedTypes": ["files"]}}	2026-03-06 23:50:11.024	2
93	api::tracklist-item.tracklist-item	skht77nf0coo7tcmdokkmcog	\N	draft	{"id": 45, "Album": "Wavefile_Dayjob", "Order": 2, "Title": "Wavefile_Dayjob", "Artist": "Client_03", "Player": 1, "Source": "Player 1 USB", "locale": null, "Started": "2026-02-12T16:53:32.000Z", "Stopped": "2026-02-12T16:53:44.000Z", "PlayTime": 11, "track_id": {"locale": null, "documentId": "ybsrc00mi764i6gr8rcqxlz0", "publishedAt": "2026-03-06T22:50:56.144Z"}, "documentId": "skht77nf0coo7tcmdokkmcog"}	{"Album": {"type": "string", "required": true}, "Order": {"type": "integer", "required": true}, "Title": {"type": "string", "required": true}, "Artist": {"type": "string", "required": true}, "Player": {"type": "integer", "required": true}, "Source": {"type": "string", "required": true}, "locale": {"type": "string", "private": true, "visible": false, "writable": true, "configurable": false}, "Started": {"type": "datetime", "required": true}, "Stopped": {"type": "datetime", "required": true}, "PlayTime": {"type": "integer", "required": true}, "track_id": {"type": "relation", "target": "api::track.track", "relation": "manyToOne", "inversedBy": "tracklist_items"}, "localizations": {"type": "relation", "target": "api::tracklist-item.tracklist-item", "private": true, "visible": false, "relation": "oneToMany", "writable": false, "joinColumn": {"name": "document_id", "referencedTable": "tracklist_items", "referencedColumn": "document_id"}, "configurable": false, "unstable_virtual": true}}	2026-03-06 23:50:58.882	2
94	api::tracklist-item.tracklist-item	gqu2iwzaqswl3ucb1krtke2k	\N	draft	{"id": 46, "Album": "Wavefile_Dayjob", "Order": 3, "Title": "Wavefile_Dayjob", "Artist": "Client_03", "Player": 2, "Source": "Player 1 USB", "locale": null, "Started": "2026-02-12T16:53:23.000Z", "Stopped": "2026-02-12T16:53:44.000Z", "PlayTime": 21, "track_id": {"locale": null, "documentId": "ybsrc00mi764i6gr8rcqxlz0", "publishedAt": "2026-03-06T22:50:56.144Z"}, "documentId": "gqu2iwzaqswl3ucb1krtke2k"}	{"Album": {"type": "string", "required": true}, "Order": {"type": "integer", "required": true}, "Title": {"type": "string", "required": true}, "Artist": {"type": "string", "required": true}, "Player": {"type": "integer", "required": true}, "Source": {"type": "string", "required": true}, "locale": {"type": "string", "private": true, "visible": false, "writable": true, "configurable": false}, "Started": {"type": "datetime", "required": true}, "Stopped": {"type": "datetime", "required": true}, "PlayTime": {"type": "integer", "required": true}, "track_id": {"type": "relation", "target": "api::track.track", "relation": "manyToOne", "inversedBy": "tracklist_items"}, "localizations": {"type": "relation", "target": "api::tracklist-item.tracklist-item", "private": true, "visible": false, "relation": "oneToMany", "writable": false, "joinColumn": {"name": "document_id", "referencedTable": "tracklist_items", "referencedColumn": "document_id"}, "configurable": false, "unstable_virtual": true}}	2026-03-06 23:50:58.922	2
95	api::track.track	ybsrc00mi764i6gr8rcqxlz0	\N	published	{"id": 23, "Title": "001 episdoe - traclist", "locale": null, "documentId": "ybsrc00mi764i6gr8rcqxlz0", "episode_id": {"locale": null, "documentId": "ajsow3iunezzyccqss6r711j", "publishedAt": null}, "tracklist_items": [{"locale": null, "documentId": "ppvxrchbr0b9roq12rxsgag1", "publishedAt": null}, {"locale": null, "documentId": "oiwhz5srttbiamriw3gshrxn", "publishedAt": null}], "tracklist_items_import": {"id": 5}}	{"Title": {"type": "string", "required": true}, "locale": {"type": "string", "private": true, "visible": false, "writable": true, "configurable": false}, "episode_id": {"type": "relation", "target": "api::episode.episode", "relation": "oneToOne", "inversedBy": "track_id"}, "localizations": {"type": "relation", "target": "api::track.track", "private": true, "visible": false, "relation": "oneToMany", "writable": false, "joinColumn": {"name": "document_id", "referencedTable": "tracks", "referencedColumn": "document_id"}, "configurable": false, "unstable_virtual": true}, "tracklist_items": {"type": "relation", "target": "api::tracklist-item.tracklist-item", "mappedBy": "track_id", "relation": "oneToMany"}, "tracklist_items_import": {"type": "media", "multiple": false, "allowedTypes": ["files"]}}	2026-03-06 23:50:59.205	2
96	api::track.track	ybsrc00mi764i6gr8rcqxlz0	\N	published	{"id": 23, "Title": "001 episdoe - traclist", "locale": null, "documentId": "ybsrc00mi764i6gr8rcqxlz0", "episode_id": {"locale": null, "documentId": "ajsow3iunezzyccqss6r711j", "publishedAt": null}, "tracklist_items": [{"locale": null, "documentId": "ppvxrchbr0b9roq12rxsgag1", "publishedAt": null}, {"locale": null, "documentId": "oiwhz5srttbiamriw3gshrxn", "publishedAt": null}], "tracklist_items_import": {"id": 5}}	{"Title": {"type": "string", "required": true}, "locale": {"type": "string", "private": true, "visible": false, "writable": true, "configurable": false}, "episode_id": {"type": "relation", "target": "api::episode.episode", "relation": "oneToOne", "inversedBy": "track_id"}, "localizations": {"type": "relation", "target": "api::track.track", "private": true, "visible": false, "relation": "oneToMany", "writable": false, "joinColumn": {"name": "document_id", "referencedTable": "tracks", "referencedColumn": "document_id"}, "configurable": false, "unstable_virtual": true}, "tracklist_items": {"type": "relation", "target": "api::tracklist-item.tracklist-item", "mappedBy": "track_id", "relation": "oneToMany"}, "tracklist_items_import": {"type": "media", "multiple": false, "allowedTypes": ["files"]}}	2026-03-06 23:50:59.346	2
97	api::episode.episode	ajsow3iunezzyccqss6r711j	\N	draft	{"id": 5, "Title": "001 episode ", "locale": null, "showId": {"locale": null, "documentId": "vrumqvrc64fn3xkvoyn0c32w", "publishedAt": null}, "track_id": null, "documentId": "ajsow3iunezzyccqss6r711j"}	{"Title": {"type": "string"}, "locale": {"type": "string", "private": true, "visible": false, "writable": true, "configurable": false}, "showId": {"type": "relation", "target": "api::show.show", "relation": "manyToOne", "inversedBy": "episodes"}, "track_id": {"type": "relation", "target": "api::track.track", "mappedBy": "episode_id", "relation": "oneToOne"}, "localizations": {"type": "relation", "target": "api::episode.episode", "private": true, "visible": false, "relation": "oneToMany", "writable": false, "joinColumn": {"name": "document_id", "referencedTable": "episodes", "referencedColumn": "document_id"}, "configurable": false, "unstable_virtual": true}}	2026-03-07 00:26:05.729	2
98	api::tracklist-item.tracklist-item	uh7l0htre7ji2f5wyor540wu	\N	published	{"id": 47, "Album": "Wavefile_Dayjob", "Order": 2, "Title": "Wavefile_Dayjob", "Artist": "Client_03", "Player": 1, "Source": "Player 1 USB", "locale": null, "Started": "2026-02-12T16:53:32.000Z", "Stopped": "2026-02-12T16:53:44.000Z", "PlayTime": 11, "track_id": {"locale": null, "documentId": "w44m7hujn1oyoulhzn5clt88", "publishedAt": "2026-03-06T23:31:11.798Z"}, "documentId": "uh7l0htre7ji2f5wyor540wu"}	{"Album": {"type": "string", "required": true}, "Order": {"type": "integer", "required": true}, "Title": {"type": "string", "required": true}, "Artist": {"type": "string", "required": true}, "Player": {"type": "integer", "required": true}, "Source": {"type": "string", "required": true}, "locale": {"type": "string", "private": true, "visible": false, "writable": true, "configurable": false}, "Started": {"type": "datetime", "required": true}, "Stopped": {"type": "datetime", "required": true}, "PlayTime": {"type": "integer", "required": true}, "track_id": {"type": "relation", "target": "api::track.track", "relation": "manyToOne", "inversedBy": "tracklist_items"}, "localizations": {"type": "relation", "target": "api::tracklist-item.tracklist-item", "private": true, "visible": false, "relation": "oneToMany", "writable": false, "joinColumn": {"name": "document_id", "referencedTable": "tracklist_items", "referencedColumn": "document_id"}, "configurable": false, "unstable_virtual": true}}	2026-03-07 00:31:14.078	2
99	api::tracklist-item.tracklist-item	r6m3iwvd9pw912ynjxr8mi86	\N	published	{"id": 48, "Album": "Wavefile_Dayjob", "Order": 3, "Title": "Wavefile_Dayjob", "Artist": "Client_03", "Player": 2, "Source": "Player 1 USB", "locale": null, "Started": "2026-02-12T16:53:23.000Z", "Stopped": "2026-02-12T16:53:44.000Z", "PlayTime": 21, "track_id": {"locale": null, "documentId": "w44m7hujn1oyoulhzn5clt88", "publishedAt": "2026-03-06T23:31:11.798Z"}, "documentId": "r6m3iwvd9pw912ynjxr8mi86"}	{"Album": {"type": "string", "required": true}, "Order": {"type": "integer", "required": true}, "Title": {"type": "string", "required": true}, "Artist": {"type": "string", "required": true}, "Player": {"type": "integer", "required": true}, "Source": {"type": "string", "required": true}, "locale": {"type": "string", "private": true, "visible": false, "writable": true, "configurable": false}, "Started": {"type": "datetime", "required": true}, "Stopped": {"type": "datetime", "required": true}, "PlayTime": {"type": "integer", "required": true}, "track_id": {"type": "relation", "target": "api::track.track", "relation": "manyToOne", "inversedBy": "tracklist_items"}, "localizations": {"type": "relation", "target": "api::tracklist-item.tracklist-item", "private": true, "visible": false, "relation": "oneToMany", "writable": false, "joinColumn": {"name": "document_id", "referencedTable": "tracklist_items", "referencedColumn": "document_id"}, "configurable": false, "unstable_virtual": true}}	2026-03-07 00:31:14.117	2
100	api::track.track	w44m7hujn1oyoulhzn5clt88	\N	published	{"id": 25, "Title": "001 episode - tracklist", "locale": null, "documentId": "w44m7hujn1oyoulhzn5clt88", "episode_id": {"locale": null, "documentId": "ajsow3iunezzyccqss6r711j", "publishedAt": null}, "tracklist_items": [{"locale": null, "documentId": "uh7l0htre7ji2f5wyor540wu", "publishedAt": "2026-03-06T23:31:12.755Z"}, {"locale": null, "documentId": "r6m3iwvd9pw912ynjxr8mi86", "publishedAt": "2026-03-06T23:31:13.237Z"}], "tracklist_items_import": {"id": 5}}	{"Title": {"type": "string", "required": true}, "locale": {"type": "string", "private": true, "visible": false, "writable": true, "configurable": false}, "episode_id": {"type": "relation", "target": "api::episode.episode", "relation": "oneToOne", "inversedBy": "track_id"}, "localizations": {"type": "relation", "target": "api::track.track", "private": true, "visible": false, "relation": "oneToMany", "writable": false, "joinColumn": {"name": "document_id", "referencedTable": "tracks", "referencedColumn": "document_id"}, "configurable": false, "unstable_virtual": true}, "tracklist_items": {"type": "relation", "target": "api::tracklist-item.tracklist-item", "mappedBy": "track_id", "relation": "oneToMany"}, "tracklist_items_import": {"type": "media", "multiple": false, "allowedTypes": ["files"]}}	2026-03-07 00:31:14.769	2
101	api::track.track	w44m7hujn1oyoulhzn5clt88	\N	published	{"id": 25, "Title": "001 episode - tracklist", "locale": null, "documentId": "w44m7hujn1oyoulhzn5clt88", "episode_id": {"locale": null, "documentId": "ajsow3iunezzyccqss6r711j", "publishedAt": null}, "tracklist_items": [{"locale": null, "documentId": "uh7l0htre7ji2f5wyor540wu", "publishedAt": "2026-03-06T23:31:12.755Z"}, {"locale": null, "documentId": "r6m3iwvd9pw912ynjxr8mi86", "publishedAt": "2026-03-06T23:31:13.237Z"}], "tracklist_items_import": null}	{"Title": {"type": "string", "required": true}, "locale": {"type": "string", "private": true, "visible": false, "writable": true, "configurable": false}, "episode_id": {"type": "relation", "target": "api::episode.episode", "relation": "oneToOne", "inversedBy": "track_id"}, "localizations": {"type": "relation", "target": "api::track.track", "private": true, "visible": false, "relation": "oneToMany", "writable": false, "joinColumn": {"name": "document_id", "referencedTable": "tracks", "referencedColumn": "document_id"}, "configurable": false, "unstable_virtual": true}, "tracklist_items": {"type": "relation", "target": "api::tracklist-item.tracklist-item", "mappedBy": "track_id", "relation": "oneToMany"}, "tracklist_items_import": {"type": "media", "multiple": false, "allowedTypes": ["files"]}}	2026-03-07 00:32:11.147	2
102	api::track.track	w44m7hujn1oyoulhzn5clt88	\N	published	{"id": 25, "Title": "001 episode - tracklist", "locale": null, "documentId": "w44m7hujn1oyoulhzn5clt88", "episode_id": {"locale": null, "documentId": "ajsow3iunezzyccqss6r711j", "publishedAt": null}, "tracklist_items": [{"locale": null, "documentId": "uh7l0htre7ji2f5wyor540wu", "publishedAt": "2026-03-06T23:31:12.755Z"}, {"locale": null, "documentId": "r6m3iwvd9pw912ynjxr8mi86", "publishedAt": "2026-03-06T23:31:13.237Z"}], "tracklist_items_import": {"id": 5}}	{"Title": {"type": "string", "required": true}, "locale": {"type": "string", "private": true, "visible": false, "writable": true, "configurable": false}, "episode_id": {"type": "relation", "target": "api::episode.episode", "relation": "oneToOne", "inversedBy": "track_id"}, "localizations": {"type": "relation", "target": "api::track.track", "private": true, "visible": false, "relation": "oneToMany", "writable": false, "joinColumn": {"name": "document_id", "referencedTable": "tracks", "referencedColumn": "document_id"}, "configurable": false, "unstable_virtual": true}, "tracklist_items": {"type": "relation", "target": "api::tracklist-item.tracklist-item", "mappedBy": "track_id", "relation": "oneToMany"}, "tracklist_items_import": {"type": "media", "multiple": false, "allowedTypes": ["files"]}}	2026-03-07 00:32:23.671	2
103	api::tracklist-item.tracklist-item	or8s1d9gdogl9zj8wl9o8k4k	\N	published	{"id": 53, "Album": "Wavefile_Dayjob", "Order": 2, "Title": "Wavefile_Dayjob", "Artist": "Client_03", "Player": 1, "Source": "Player 1 USB", "locale": null, "Started": "2026-02-12T16:53:32.000Z", "Stopped": "2026-02-12T16:53:44.000Z", "PlayTime": 11, "track_id": {"locale": null, "documentId": "qm4i791pgxza6l7n0y6yfwy0", "publishedAt": "2026-03-07T15:41:46.767Z"}, "documentId": "or8s1d9gdogl9zj8wl9o8k4k"}	{"Album": {"type": "string", "required": true}, "Order": {"type": "integer", "required": true}, "Title": {"type": "string", "required": true}, "Artist": {"type": "string", "required": true}, "Player": {"type": "integer", "required": true}, "Source": {"type": "string", "required": true}, "locale": {"type": "string", "private": true, "visible": false, "writable": true, "configurable": false}, "Started": {"type": "datetime", "required": true}, "Stopped": {"type": "datetime", "required": true}, "PlayTime": {"type": "integer", "required": true}, "track_id": {"type": "relation", "target": "api::track.track", "relation": "manyToOne", "inversedBy": "tracklist_items"}, "localizations": {"type": "relation", "target": "api::tracklist-item.tracklist-item", "private": true, "visible": false, "relation": "oneToMany", "writable": false, "joinColumn": {"name": "document_id", "referencedTable": "tracklist_items", "referencedColumn": "document_id"}, "configurable": false, "unstable_virtual": true}}	2026-03-07 16:41:49.181	2
104	api::tracklist-item.tracklist-item	m7j2pcgqy3t6axm121klg17o	\N	published	{"id": 54, "Album": "Wavefile_Dayjob", "Order": 3, "Title": "Wavefile_Dayjob", "Artist": "Client_03", "Player": 2, "Source": "Player 1 USB", "locale": null, "Started": "2026-02-12T16:53:23.000Z", "Stopped": "2026-02-12T16:53:44.000Z", "PlayTime": 21, "track_id": {"locale": null, "documentId": "qm4i791pgxza6l7n0y6yfwy0", "publishedAt": "2026-03-07T15:41:46.767Z"}, "documentId": "m7j2pcgqy3t6axm121klg17o"}	{"Album": {"type": "string", "required": true}, "Order": {"type": "integer", "required": true}, "Title": {"type": "string", "required": true}, "Artist": {"type": "string", "required": true}, "Player": {"type": "integer", "required": true}, "Source": {"type": "string", "required": true}, "locale": {"type": "string", "private": true, "visible": false, "writable": true, "configurable": false}, "Started": {"type": "datetime", "required": true}, "Stopped": {"type": "datetime", "required": true}, "PlayTime": {"type": "integer", "required": true}, "track_id": {"type": "relation", "target": "api::track.track", "relation": "manyToOne", "inversedBy": "tracklist_items"}, "localizations": {"type": "relation", "target": "api::tracklist-item.tracklist-item", "private": true, "visible": false, "relation": "oneToMany", "writable": false, "joinColumn": {"name": "document_id", "referencedTable": "tracklist_items", "referencedColumn": "document_id"}, "configurable": false, "unstable_virtual": true}}	2026-03-07 16:41:49.215	2
105	api::track.track	qm4i791pgxza6l7n0y6yfwy0	\N	published	{"id": 32, "Title": "track 1", "locale": null, "documentId": "qm4i791pgxza6l7n0y6yfwy0", "episode_id": {"locale": null, "documentId": "ajsow3iunezzyccqss6r711j", "publishedAt": null}, "tracklist_items": [{"locale": null, "documentId": "or8s1d9gdogl9zj8wl9o8k4k", "publishedAt": "2026-03-07T15:41:47.933Z"}, {"locale": null, "documentId": "m7j2pcgqy3t6axm121klg17o", "publishedAt": "2026-03-07T15:41:48.400Z"}], "tracklist_items_import": {"id": 5}}	{"Title": {"type": "string", "required": true}, "locale": {"type": "string", "private": true, "visible": false, "writable": true, "configurable": false}, "episode_id": {"type": "relation", "target": "api::episode.episode", "relation": "oneToOne", "inversedBy": "track_id"}, "localizations": {"type": "relation", "target": "api::track.track", "private": true, "visible": false, "relation": "oneToMany", "writable": false, "joinColumn": {"name": "document_id", "referencedTable": "tracks", "referencedColumn": "document_id"}, "configurable": false, "unstable_virtual": true}, "tracklist_items": {"type": "relation", "target": "api::tracklist-item.tracklist-item", "mappedBy": "track_id", "relation": "oneToMany"}, "tracklist_items_import": {"type": "media", "multiple": false, "allowedTypes": ["files"]}}	2026-03-07 16:41:49.84	2
106	api::track.track	qm4i791pgxza6l7n0y6yfwy0	\N	published	{"id": 32, "Title": "track 1", "locale": null, "documentId": "qm4i791pgxza6l7n0y6yfwy0", "episode_id": {"locale": null, "documentId": "ajsow3iunezzyccqss6r711j", "publishedAt": null}, "tracklist_items": [{"locale": null, "documentId": "or8s1d9gdogl9zj8wl9o8k4k", "publishedAt": "2026-03-07T15:41:47.933Z"}, {"locale": null, "documentId": "m7j2pcgqy3t6axm121klg17o", "publishedAt": "2026-03-07T15:41:48.400Z"}], "tracklist_items_import": {"id": 5}}	{"Title": {"type": "string", "required": true}, "locale": {"type": "string", "private": true, "visible": false, "writable": true, "configurable": false}, "episode_id": {"type": "relation", "target": "api::episode.episode", "relation": "oneToOne", "inversedBy": "track_id"}, "localizations": {"type": "relation", "target": "api::track.track", "private": true, "visible": false, "relation": "oneToMany", "writable": false, "joinColumn": {"name": "document_id", "referencedTable": "tracks", "referencedColumn": "document_id"}, "configurable": false, "unstable_virtual": true}, "tracklist_items": {"type": "relation", "target": "api::tracklist-item.tracklist-item", "mappedBy": "track_id", "relation": "oneToMany"}, "tracklist_items_import": {"type": "media", "multiple": false, "allowedTypes": ["files"]}}	2026-03-07 16:48:19.735	2
107	api::track.track	qm4i791pgxza6l7n0y6yfwy0	\N	published	{"id": 32, "Title": "track 1", "locale": null, "documentId": "qm4i791pgxza6l7n0y6yfwy0", "episode_id": {"locale": null, "documentId": "ajsow3iunezzyccqss6r711j", "publishedAt": null}, "tracklist_items": [{"locale": null, "documentId": "or8s1d9gdogl9zj8wl9o8k4k", "publishedAt": "2026-03-07T15:41:47.933Z"}, {"locale": null, "documentId": "m7j2pcgqy3t6axm121klg17o", "publishedAt": "2026-03-07T15:41:48.400Z"}], "tracklist_items_import": {"id": 6}}	{"Title": {"type": "string", "required": true}, "locale": {"type": "string", "private": true, "visible": false, "writable": true, "configurable": false}, "episode_id": {"type": "relation", "target": "api::episode.episode", "relation": "oneToOne", "inversedBy": "track_id"}, "localizations": {"type": "relation", "target": "api::track.track", "private": true, "visible": false, "relation": "oneToMany", "writable": false, "joinColumn": {"name": "document_id", "referencedTable": "tracks", "referencedColumn": "document_id"}, "configurable": false, "unstable_virtual": true}, "tracklist_items": {"type": "relation", "target": "api::tracklist-item.tracklist-item", "mappedBy": "track_id", "relation": "oneToMany"}, "tracklist_items_import": {"type": "media", "multiple": false, "allowedTypes": ["files"]}}	2026-03-07 16:53:57.189	2
108	api::track.track	qm4i791pgxza6l7n0y6yfwy0	\N	published	{"id": 32, "Title": "track 1", "locale": null, "documentId": "qm4i791pgxza6l7n0y6yfwy0", "episode_id": {"locale": null, "documentId": "ajsow3iunezzyccqss6r711j", "publishedAt": null}, "tracklist_items": [{"locale": null, "documentId": "or8s1d9gdogl9zj8wl9o8k4k", "publishedAt": "2026-03-07T15:41:47.933Z"}, {"locale": null, "documentId": "m7j2pcgqy3t6axm121klg17o", "publishedAt": "2026-03-07T15:41:48.400Z"}], "tracklist_items_import": {"id": 8}}	{"Title": {"type": "string", "required": true}, "locale": {"type": "string", "private": true, "visible": false, "writable": true, "configurable": false}, "episode_id": {"type": "relation", "target": "api::episode.episode", "relation": "oneToOne", "inversedBy": "track_id"}, "localizations": {"type": "relation", "target": "api::track.track", "private": true, "visible": false, "relation": "oneToMany", "writable": false, "joinColumn": {"name": "document_id", "referencedTable": "tracks", "referencedColumn": "document_id"}, "configurable": false, "unstable_virtual": true}, "tracklist_items": {"type": "relation", "target": "api::tracklist-item.tracklist-item", "mappedBy": "track_id", "relation": "oneToMany"}, "tracklist_items_import": {"type": "media", "multiple": false, "allowedTypes": ["files"]}}	2026-03-07 16:55:58.027	2
109	api::tracklist-item.tracklist-item	eoaxnu6u6peph8xchejkavft	\N	published	{"id": 55, "Album": "Night Drive Sessions", "Order": 1, "Title": "Neon Skyline (Extended Mix)", "Artist": "Arden Flux", "Player": 1, "Source": "Player 1 USB", "locale": null, "Started": "2026-02-12T16:48:10.000Z", "Stopped": "2026-02-12T16:49:02.000Z", "PlayTime": 52, "track_id": {"locale": null, "documentId": "x88bs8o5can08v573kfs78kg", "publishedAt": "2026-03-07T15:56:48.800Z"}, "documentId": "eoaxnu6u6peph8xchejkavft"}	{"Album": {"type": "string", "required": true}, "Order": {"type": "integer", "required": true}, "Title": {"type": "string", "required": true}, "Artist": {"type": "string", "required": true}, "Player": {"type": "integer", "required": true}, "Source": {"type": "string", "required": true}, "locale": {"type": "string", "private": true, "visible": false, "writable": true, "configurable": false}, "Started": {"type": "datetime", "required": true}, "Stopped": {"type": "datetime", "required": true}, "PlayTime": {"type": "integer", "required": true}, "track_id": {"type": "relation", "target": "api::track.track", "relation": "manyToOne", "inversedBy": "tracklist_items"}, "localizations": {"type": "relation", "target": "api::tracklist-item.tracklist-item", "private": true, "visible": false, "relation": "oneToMany", "writable": false, "joinColumn": {"name": "document_id", "referencedTable": "tracklist_items", "referencedColumn": "document_id"}, "configurable": false, "unstable_virtual": true}}	2026-03-07 16:56:53.945	2
110	api::tracklist-item.tracklist-item	z1h1wqsg8ups9pop5wo29yw8	\N	published	{"id": 56, "Album": "City Lights", "Order": 2, "Title": "Echoes of Berlin", "Artist": "Luma Phase", "Player": 2, "Source": "Player 1 USB", "locale": null, "Started": "2026-02-12T16:49:00.000Z", "Stopped": "2026-02-12T16:49:47.000Z", "PlayTime": 46, "track_id": {"locale": null, "documentId": "x88bs8o5can08v573kfs78kg", "publishedAt": "2026-03-07T15:56:48.800Z"}, "documentId": "z1h1wqsg8ups9pop5wo29yw8"}	{"Album": {"type": "string", "required": true}, "Order": {"type": "integer", "required": true}, "Title": {"type": "string", "required": true}, "Artist": {"type": "string", "required": true}, "Player": {"type": "integer", "required": true}, "Source": {"type": "string", "required": true}, "locale": {"type": "string", "private": true, "visible": false, "writable": true, "configurable": false}, "Started": {"type": "datetime", "required": true}, "Stopped": {"type": "datetime", "required": true}, "PlayTime": {"type": "integer", "required": true}, "track_id": {"type": "relation", "target": "api::track.track", "relation": "manyToOne", "inversedBy": "tracklist_items"}, "localizations": {"type": "relation", "target": "api::tracklist-item.tracklist-item", "private": true, "visible": false, "relation": "oneToMany", "writable": false, "joinColumn": {"name": "document_id", "referencedTable": "tracklist_items", "referencedColumn": "document_id"}, "configurable": false, "unstable_virtual": true}}	2026-03-07 16:56:53.984	2
111	api::tracklist-item.tracklist-item	rdrn9d7r5jp99x5doyhekaiu	\N	published	{"id": 57, "Album": "Subway Frequencies", "Order": 3, "Title": "Midnight Transit", "Artist": "Kairo Beats", "Player": 1, "Source": "Player 1 USB", "locale": null, "Started": "2026-02-12T16:49:47.000Z", "Stopped": "2026-02-12T16:50:36.000Z", "PlayTime": 48, "track_id": {"locale": null, "documentId": "x88bs8o5can08v573kfs78kg", "publishedAt": "2026-03-07T15:56:48.800Z"}, "documentId": "rdrn9d7r5jp99x5doyhekaiu"}	{"Album": {"type": "string", "required": true}, "Order": {"type": "integer", "required": true}, "Title": {"type": "string", "required": true}, "Artist": {"type": "string", "required": true}, "Player": {"type": "integer", "required": true}, "Source": {"type": "string", "required": true}, "locale": {"type": "string", "private": true, "visible": false, "writable": true, "configurable": false}, "Started": {"type": "datetime", "required": true}, "Stopped": {"type": "datetime", "required": true}, "PlayTime": {"type": "integer", "required": true}, "track_id": {"type": "relation", "target": "api::track.track", "relation": "manyToOne", "inversedBy": "tracklist_items"}, "localizations": {"type": "relation", "target": "api::tracklist-item.tracklist-item", "private": true, "visible": false, "relation": "oneToMany", "writable": false, "joinColumn": {"name": "document_id", "referencedTable": "tracklist_items", "referencedColumn": "document_id"}, "configurable": false, "unstable_virtual": true}}	2026-03-07 16:56:54.021	2
112	api::tracklist-item.tracklist-item	sb04tl2fobkdjy0121zcg66w	\N	published	{"id": 58, "Album": "Electric Motion", "Order": 4, "Title": "Pulse Runner (Club Edit)", "Artist": "Nova Drift", "Player": 2, "Source": "Player 1 USB", "locale": null, "Started": "2026-02-12T16:50:20.000Z", "Stopped": "2026-02-12T16:51:05.000Z", "PlayTime": 44, "track_id": {"locale": null, "documentId": "x88bs8o5can08v573kfs78kg", "publishedAt": "2026-03-07T15:56:48.800Z"}, "documentId": "sb04tl2fobkdjy0121zcg66w"}	{"Album": {"type": "string", "required": true}, "Order": {"type": "integer", "required": true}, "Title": {"type": "string", "required": true}, "Artist": {"type": "string", "required": true}, "Player": {"type": "integer", "required": true}, "Source": {"type": "string", "required": true}, "locale": {"type": "string", "private": true, "visible": false, "writable": true, "configurable": false}, "Started": {"type": "datetime", "required": true}, "Stopped": {"type": "datetime", "required": true}, "PlayTime": {"type": "integer", "required": true}, "track_id": {"type": "relation", "target": "api::track.track", "relation": "manyToOne", "inversedBy": "tracklist_items"}, "localizations": {"type": "relation", "target": "api::tracklist-item.tracklist-item", "private": true, "visible": false, "relation": "oneToMany", "writable": false, "joinColumn": {"name": "document_id", "referencedTable": "tracklist_items", "referencedColumn": "document_id"}, "configurable": false, "unstable_virtual": true}}	2026-03-07 16:56:54.057	2
151	api::episode.episode	rmcw3topbs76yo6d2er5zhhi	\N	published	{"id": 8, "Title": "sadas", "locale": null, "showId": {"locale": null, "documentId": "vrumqvrc64fn3xkvoyn0c32w", "publishedAt": null}, "track_id": null, "documentId": "rmcw3topbs76yo6d2er5zhhi", "media_links": [{"locale": null, "documentId": "wfwr011g6kue07zrqh5xtf7a", "publishedAt": "2026-03-11T14:27:58.730Z"}]}	{"Title": {"type": "string"}, "locale": {"type": "string", "private": true, "visible": false, "writable": true, "configurable": false}, "showId": {"type": "relation", "target": "api::show.show", "relation": "manyToOne", "inversedBy": "episodes"}, "track_id": {"type": "relation", "target": "api::track.track", "mappedBy": "episode_id", "relation": "oneToOne"}, "media_links": {"type": "relation", "target": "api::media-link.media-link", "relation": "oneToMany"}, "localizations": {"type": "relation", "target": "api::episode.episode", "private": true, "visible": false, "relation": "oneToMany", "writable": false, "joinColumn": {"name": "document_id", "referencedTable": "episodes", "referencedColumn": "document_id"}, "configurable": false, "unstable_virtual": true}}	2026-03-11 15:29:14.253	1
113	api::tracklist-item.tracklist-item	q8otd3rclq964scbrn5diotd	\N	published	{"id": 59, "Album": "Afterhours Vol.1", "Order": 5, "Title": "Strobe Avenue (Original Mix)", "Artist": "Helios Drive", "Player": 1, "Source": "Player 1 USB", "locale": null, "Started": "2026-02-12T16:51:05.000Z", "Stopped": "2026-02-12T16:51:58.000Z", "PlayTime": 52, "track_id": {"locale": null, "documentId": "x88bs8o5can08v573kfs78kg", "publishedAt": "2026-03-07T15:56:48.800Z"}, "documentId": "q8otd3rclq964scbrn5diotd"}	{"Album": {"type": "string", "required": true}, "Order": {"type": "integer", "required": true}, "Title": {"type": "string", "required": true}, "Artist": {"type": "string", "required": true}, "Player": {"type": "integer", "required": true}, "Source": {"type": "string", "required": true}, "locale": {"type": "string", "private": true, "visible": false, "writable": true, "configurable": false}, "Started": {"type": "datetime", "required": true}, "Stopped": {"type": "datetime", "required": true}, "PlayTime": {"type": "integer", "required": true}, "track_id": {"type": "relation", "target": "api::track.track", "relation": "manyToOne", "inversedBy": "tracklist_items"}, "localizations": {"type": "relation", "target": "api::tracklist-item.tracklist-item", "private": true, "visible": false, "relation": "oneToMany", "writable": false, "joinColumn": {"name": "document_id", "referencedTable": "tracklist_items", "referencedColumn": "document_id"}, "configurable": false, "unstable_virtual": true}}	2026-03-07 16:56:54.096	2
114	api::tracklist-item.tracklist-item	lyf4secbne2td8cabczz96op	\N	published	{"id": 60, "Album": "Wavefile_Dayjob", "Order": 7, "Title": "Wavefile_Dayjob", "Artist": "Client_03", "Player": 1, "Source": "Player 1 USB", "locale": null, "Started": "2026-02-12T16:53:32.000Z", "Stopped": "2026-02-12T16:53:44.000Z", "PlayTime": 11, "track_id": {"locale": null, "documentId": "x88bs8o5can08v573kfs78kg", "publishedAt": "2026-03-07T15:56:48.800Z"}, "documentId": "lyf4secbne2td8cabczz96op"}	{"Album": {"type": "string", "required": true}, "Order": {"type": "integer", "required": true}, "Title": {"type": "string", "required": true}, "Artist": {"type": "string", "required": true}, "Player": {"type": "integer", "required": true}, "Source": {"type": "string", "required": true}, "locale": {"type": "string", "private": true, "visible": false, "writable": true, "configurable": false}, "Started": {"type": "datetime", "required": true}, "Stopped": {"type": "datetime", "required": true}, "PlayTime": {"type": "integer", "required": true}, "track_id": {"type": "relation", "target": "api::track.track", "relation": "manyToOne", "inversedBy": "tracklist_items"}, "localizations": {"type": "relation", "target": "api::tracklist-item.tracklist-item", "private": true, "visible": false, "relation": "oneToMany", "writable": false, "joinColumn": {"name": "document_id", "referencedTable": "tracklist_items", "referencedColumn": "document_id"}, "configurable": false, "unstable_virtual": true}}	2026-03-07 16:56:54.131	2
115	api::tracklist-item.tracklist-item	kj2q1h92xo18qbecgaeq35yc	\N	published	{"id": 61, "Album": "Wavefile_Dayjob", "Order": 8, "Title": "Wavefile_Dayjob", "Artist": "Client_03", "Player": 2, "Source": "Player 1 USB", "locale": null, "Started": "2026-02-12T16:53:23.000Z", "Stopped": "2026-02-12T16:53:44.000Z", "PlayTime": 21, "track_id": {"locale": null, "documentId": "x88bs8o5can08v573kfs78kg", "publishedAt": "2026-03-07T15:56:48.800Z"}, "documentId": "kj2q1h92xo18qbecgaeq35yc"}	{"Album": {"type": "string", "required": true}, "Order": {"type": "integer", "required": true}, "Title": {"type": "string", "required": true}, "Artist": {"type": "string", "required": true}, "Player": {"type": "integer", "required": true}, "Source": {"type": "string", "required": true}, "locale": {"type": "string", "private": true, "visible": false, "writable": true, "configurable": false}, "Started": {"type": "datetime", "required": true}, "Stopped": {"type": "datetime", "required": true}, "PlayTime": {"type": "integer", "required": true}, "track_id": {"type": "relation", "target": "api::track.track", "relation": "manyToOne", "inversedBy": "tracklist_items"}, "localizations": {"type": "relation", "target": "api::tracklist-item.tracklist-item", "private": true, "visible": false, "relation": "oneToMany", "writable": false, "joinColumn": {"name": "document_id", "referencedTable": "tracklist_items", "referencedColumn": "document_id"}, "configurable": false, "unstable_virtual": true}}	2026-03-07 16:56:54.169	2
116	api::track.track	x88bs8o5can08v573kfs78kg	\N	published	{"id": 33, "Title": "track 1 test", "locale": null, "documentId": "x88bs8o5can08v573kfs78kg", "episode_id": {"locale": null, "documentId": "ajsow3iunezzyccqss6r711j", "publishedAt": null}, "tracklist_items": [{"locale": null, "documentId": "eoaxnu6u6peph8xchejkavft", "publishedAt": "2026-03-07T15:56:49.803Z"}, {"locale": null, "documentId": "z1h1wqsg8ups9pop5wo29yw8", "publishedAt": "2026-03-07T15:56:50.325Z"}, {"locale": null, "documentId": "rdrn9d7r5jp99x5doyhekaiu", "publishedAt": "2026-03-07T15:56:50.870Z"}, {"locale": null, "documentId": "sb04tl2fobkdjy0121zcg66w", "publishedAt": "2026-03-07T15:56:51.353Z"}, {"locale": null, "documentId": "q8otd3rclq964scbrn5diotd", "publishedAt": "2026-03-07T15:56:51.817Z"}, {"locale": null, "documentId": "lyf4secbne2td8cabczz96op", "publishedAt": "2026-03-07T15:56:52.273Z"}, {"locale": null, "documentId": "kj2q1h92xo18qbecgaeq35yc", "publishedAt": "2026-03-07T15:56:52.728Z"}], "tracklist_items_import": {"id": 8}}	{"Title": {"type": "string", "required": true}, "locale": {"type": "string", "private": true, "visible": false, "writable": true, "configurable": false}, "episode_id": {"type": "relation", "target": "api::episode.episode", "relation": "oneToOne", "inversedBy": "track_id"}, "localizations": {"type": "relation", "target": "api::track.track", "private": true, "visible": false, "relation": "oneToMany", "writable": false, "joinColumn": {"name": "document_id", "referencedTable": "tracks", "referencedColumn": "document_id"}, "configurable": false, "unstable_virtual": true}, "tracklist_items": {"type": "relation", "target": "api::tracklist-item.tracklist-item", "mappedBy": "track_id", "relation": "oneToMany"}, "tracklist_items_import": {"type": "media", "multiple": false, "allowedTypes": ["files"]}}	2026-03-07 16:56:55.315	2
117	api::track.track	x88bs8o5can08v573kfs78kg	\N	published	{"id": 33, "Title": "track 1 test", "locale": null, "documentId": "x88bs8o5can08v573kfs78kg", "episode_id": {"locale": null, "documentId": "ajsow3iunezzyccqss6r711j", "publishedAt": null}, "tracklist_items": [{"locale": null, "documentId": "eoaxnu6u6peph8xchejkavft", "publishedAt": "2026-03-07T15:56:49.803Z"}, {"locale": null, "documentId": "z1h1wqsg8ups9pop5wo29yw8", "publishedAt": "2026-03-07T15:56:50.325Z"}, {"locale": null, "documentId": "rdrn9d7r5jp99x5doyhekaiu", "publishedAt": "2026-03-07T15:56:50.870Z"}, {"locale": null, "documentId": "sb04tl2fobkdjy0121zcg66w", "publishedAt": "2026-03-07T15:56:51.353Z"}, {"locale": null, "documentId": "q8otd3rclq964scbrn5diotd", "publishedAt": "2026-03-07T15:56:51.817Z"}, {"locale": null, "documentId": "lyf4secbne2td8cabczz96op", "publishedAt": "2026-03-07T15:56:52.273Z"}, {"locale": null, "documentId": "kj2q1h92xo18qbecgaeq35yc", "publishedAt": "2026-03-07T15:56:52.728Z"}], "tracklist_items_import": null}	{"Title": {"type": "string", "required": true}, "locale": {"type": "string", "private": true, "visible": false, "writable": true, "configurable": false}, "episode_id": {"type": "relation", "target": "api::episode.episode", "relation": "oneToOne", "inversedBy": "track_id"}, "localizations": {"type": "relation", "target": "api::track.track", "private": true, "visible": false, "relation": "oneToMany", "writable": false, "joinColumn": {"name": "document_id", "referencedTable": "tracks", "referencedColumn": "document_id"}, "configurable": false, "unstable_virtual": true}, "tracklist_items": {"type": "relation", "target": "api::tracklist-item.tracklist-item", "mappedBy": "track_id", "relation": "oneToMany"}, "tracklist_items_import": {"type": "media", "multiple": false, "allowedTypes": ["files"]}}	2026-03-07 16:59:09.942	2
118	api::track.track	x88bs8o5can08v573kfs78kg	\N	published	{"id": 33, "Title": "track 1 test", "locale": null, "documentId": "x88bs8o5can08v573kfs78kg", "episode_id": {"locale": null, "documentId": "ajsow3iunezzyccqss6r711j", "publishedAt": null}, "tracklist_items": [{"locale": null, "documentId": "eoaxnu6u6peph8xchejkavft", "publishedAt": "2026-03-07T15:56:49.803Z"}, {"locale": null, "documentId": "z1h1wqsg8ups9pop5wo29yw8", "publishedAt": "2026-03-07T15:56:50.325Z"}, {"locale": null, "documentId": "rdrn9d7r5jp99x5doyhekaiu", "publishedAt": "2026-03-07T15:56:50.870Z"}, {"locale": null, "documentId": "sb04tl2fobkdjy0121zcg66w", "publishedAt": "2026-03-07T15:56:51.353Z"}, {"locale": null, "documentId": "q8otd3rclq964scbrn5diotd", "publishedAt": "2026-03-07T15:56:51.817Z"}, {"locale": null, "documentId": "lyf4secbne2td8cabczz96op", "publishedAt": "2026-03-07T15:56:52.273Z"}, {"locale": null, "documentId": "kj2q1h92xo18qbecgaeq35yc", "publishedAt": "2026-03-07T15:56:52.728Z"}], "tracklist_items_import": {"id": 7}}	{"Title": {"type": "string", "required": true}, "locale": {"type": "string", "private": true, "visible": false, "writable": true, "configurable": false}, "episode_id": {"type": "relation", "target": "api::episode.episode", "relation": "oneToOne", "inversedBy": "track_id"}, "localizations": {"type": "relation", "target": "api::track.track", "private": true, "visible": false, "relation": "oneToMany", "writable": false, "joinColumn": {"name": "document_id", "referencedTable": "tracks", "referencedColumn": "document_id"}, "configurable": false, "unstable_virtual": true}, "tracklist_items": {"type": "relation", "target": "api::tracklist-item.tracklist-item", "mappedBy": "track_id", "relation": "oneToMany"}, "tracklist_items_import": {"type": "media", "multiple": false, "allowedTypes": ["files"]}}	2026-03-07 16:59:19.934	2
119	api::track.track	x88bs8o5can08v573kfs78kg	\N	published	{"id": 33, "Title": "track 1 test", "locale": null, "documentId": "x88bs8o5can08v573kfs78kg", "episode_id": {"locale": null, "documentId": "ajsow3iunezzyccqss6r711j", "publishedAt": null}, "tracklist_items": [{"locale": null, "documentId": "eoaxnu6u6peph8xchejkavft", "publishedAt": "2026-03-07T15:56:49.803Z"}, {"locale": null, "documentId": "z1h1wqsg8ups9pop5wo29yw8", "publishedAt": "2026-03-07T15:56:50.325Z"}, {"locale": null, "documentId": "rdrn9d7r5jp99x5doyhekaiu", "publishedAt": "2026-03-07T15:56:50.870Z"}, {"locale": null, "documentId": "sb04tl2fobkdjy0121zcg66w", "publishedAt": "2026-03-07T15:56:51.353Z"}, {"locale": null, "documentId": "q8otd3rclq964scbrn5diotd", "publishedAt": "2026-03-07T15:56:51.817Z"}, {"locale": null, "documentId": "lyf4secbne2td8cabczz96op", "publishedAt": "2026-03-07T15:56:52.273Z"}, {"locale": null, "documentId": "kj2q1h92xo18qbecgaeq35yc", "publishedAt": "2026-03-07T15:56:52.728Z"}], "tracklist_items_import": {"id": 9}}	{"Title": {"type": "string", "required": true}, "locale": {"type": "string", "private": true, "visible": false, "writable": true, "configurable": false}, "episode_id": {"type": "relation", "target": "api::episode.episode", "relation": "oneToOne", "inversedBy": "track_id"}, "localizations": {"type": "relation", "target": "api::track.track", "private": true, "visible": false, "relation": "oneToMany", "writable": false, "joinColumn": {"name": "document_id", "referencedTable": "tracks", "referencedColumn": "document_id"}, "configurable": false, "unstable_virtual": true}, "tracklist_items": {"type": "relation", "target": "api::tracklist-item.tracklist-item", "mappedBy": "track_id", "relation": "oneToMany"}, "tracklist_items_import": {"type": "media", "multiple": false, "allowedTypes": ["files"]}}	2026-03-07 17:00:35.253	2
120	api::tracklist-item.tracklist-item	jomlafccdi5k97k2ubbxsy8g	\N	published	{"id": 62, "Album": "Night Drive Sessions", "Order": 1, "Title": "Neon Skyline (Extended Mix)", "Artist": "Arden Flux", "Player": 1, "Source": "Player 1 USB", "locale": null, "Started": "2026-02-12T16:48:10.000Z", "Stopped": "2026-02-12T16:49:02.000Z", "PlayTime": 52, "track_id": {"locale": null, "documentId": "lznc8w8qjot0fc971nzr1g76", "publishedAt": "2026-03-07T16:22:18.820Z"}, "documentId": "jomlafccdi5k97k2ubbxsy8g"}	{"Album": {"type": "string", "required": true}, "Order": {"type": "integer", "required": true}, "Title": {"type": "string", "required": true}, "Artist": {"type": "string", "required": true}, "Player": {"type": "integer", "required": true}, "Source": {"type": "string", "required": true}, "locale": {"type": "string", "private": true, "visible": false, "writable": true, "configurable": false}, "Started": {"type": "datetime", "required": true}, "Stopped": {"type": "datetime", "required": true}, "PlayTime": {"type": "integer", "required": true}, "track_id": {"type": "relation", "target": "api::track.track", "relation": "manyToOne", "inversedBy": "tracklist_items"}, "localizations": {"type": "relation", "target": "api::tracklist-item.tracklist-item", "private": true, "visible": false, "relation": "oneToMany", "writable": false, "joinColumn": {"name": "document_id", "referencedTable": "tracklist_items", "referencedColumn": "document_id"}, "configurable": false, "unstable_virtual": true}}	2026-03-07 17:22:25.506	2
121	api::tracklist-item.tracklist-item	qkhv3inaf5e9cq57k1ytccvx	\N	published	{"id": 63, "Album": "City Lights", "Order": 2, "Title": "Echoes of Berlin", "Artist": "Luma Phase", "Player": 2, "Source": "Player 1 USB", "locale": null, "Started": "2026-02-12T16:49:00.000Z", "Stopped": "2026-02-12T16:49:47.000Z", "PlayTime": 46, "track_id": {"locale": null, "documentId": "lznc8w8qjot0fc971nzr1g76", "publishedAt": "2026-03-07T16:22:18.820Z"}, "documentId": "qkhv3inaf5e9cq57k1ytccvx"}	{"Album": {"type": "string", "required": true}, "Order": {"type": "integer", "required": true}, "Title": {"type": "string", "required": true}, "Artist": {"type": "string", "required": true}, "Player": {"type": "integer", "required": true}, "Source": {"type": "string", "required": true}, "locale": {"type": "string", "private": true, "visible": false, "writable": true, "configurable": false}, "Started": {"type": "datetime", "required": true}, "Stopped": {"type": "datetime", "required": true}, "PlayTime": {"type": "integer", "required": true}, "track_id": {"type": "relation", "target": "api::track.track", "relation": "manyToOne", "inversedBy": "tracklist_items"}, "localizations": {"type": "relation", "target": "api::tracklist-item.tracklist-item", "private": true, "visible": false, "relation": "oneToMany", "writable": false, "joinColumn": {"name": "document_id", "referencedTable": "tracklist_items", "referencedColumn": "document_id"}, "configurable": false, "unstable_virtual": true}}	2026-03-07 17:22:25.55	2
122	api::tracklist-item.tracklist-item	ch2m1mv8d1qr822o5lzuvrlr	\N	published	{"id": 64, "Album": "Subway Frequencies", "Order": 3, "Title": "Midnight Transit", "Artist": "Kairo Beats", "Player": 1, "Source": "Player 1 USB", "locale": null, "Started": "2026-02-12T16:49:47.000Z", "Stopped": "2026-02-12T16:50:36.000Z", "PlayTime": 48, "track_id": {"locale": null, "documentId": "lznc8w8qjot0fc971nzr1g76", "publishedAt": "2026-03-07T16:22:18.820Z"}, "documentId": "ch2m1mv8d1qr822o5lzuvrlr"}	{"Album": {"type": "string", "required": true}, "Order": {"type": "integer", "required": true}, "Title": {"type": "string", "required": true}, "Artist": {"type": "string", "required": true}, "Player": {"type": "integer", "required": true}, "Source": {"type": "string", "required": true}, "locale": {"type": "string", "private": true, "visible": false, "writable": true, "configurable": false}, "Started": {"type": "datetime", "required": true}, "Stopped": {"type": "datetime", "required": true}, "PlayTime": {"type": "integer", "required": true}, "track_id": {"type": "relation", "target": "api::track.track", "relation": "manyToOne", "inversedBy": "tracklist_items"}, "localizations": {"type": "relation", "target": "api::tracklist-item.tracklist-item", "private": true, "visible": false, "relation": "oneToMany", "writable": false, "joinColumn": {"name": "document_id", "referencedTable": "tracklist_items", "referencedColumn": "document_id"}, "configurable": false, "unstable_virtual": true}}	2026-03-07 17:22:25.618	2
123	api::tracklist-item.tracklist-item	wghtc622ukd9vhrjlo33a2ai	\N	published	{"id": 65, "Album": "Electric Motion", "Order": 4, "Title": "Pulse Runner (Club Edit)", "Artist": "Nova Drift", "Player": 2, "Source": "Player 1 USB", "locale": null, "Started": "2026-02-12T16:50:20.000Z", "Stopped": "2026-02-12T16:51:05.000Z", "PlayTime": 44, "track_id": {"locale": null, "documentId": "lznc8w8qjot0fc971nzr1g76", "publishedAt": "2026-03-07T16:22:18.820Z"}, "documentId": "wghtc622ukd9vhrjlo33a2ai"}	{"Album": {"type": "string", "required": true}, "Order": {"type": "integer", "required": true}, "Title": {"type": "string", "required": true}, "Artist": {"type": "string", "required": true}, "Player": {"type": "integer", "required": true}, "Source": {"type": "string", "required": true}, "locale": {"type": "string", "private": true, "visible": false, "writable": true, "configurable": false}, "Started": {"type": "datetime", "required": true}, "Stopped": {"type": "datetime", "required": true}, "PlayTime": {"type": "integer", "required": true}, "track_id": {"type": "relation", "target": "api::track.track", "relation": "manyToOne", "inversedBy": "tracklist_items"}, "localizations": {"type": "relation", "target": "api::tracklist-item.tracklist-item", "private": true, "visible": false, "relation": "oneToMany", "writable": false, "joinColumn": {"name": "document_id", "referencedTable": "tracklist_items", "referencedColumn": "document_id"}, "configurable": false, "unstable_virtual": true}}	2026-03-07 17:22:25.662	2
124	api::tracklist-item.tracklist-item	t74fwy4cz1wy9nzk02s8tcre	\N	published	{"id": 66, "Album": "Afterhours Vol.1", "Order": 5, "Title": "Strobe Avenue (Original Mix)", "Artist": "Helios Drive", "Player": 1, "Source": "Player 1 USB", "locale": null, "Started": "2026-02-12T16:51:05.000Z", "Stopped": "2026-02-12T16:51:58.000Z", "PlayTime": 52, "track_id": {"locale": null, "documentId": "lznc8w8qjot0fc971nzr1g76", "publishedAt": "2026-03-07T16:22:18.820Z"}, "documentId": "t74fwy4cz1wy9nzk02s8tcre"}	{"Album": {"type": "string", "required": true}, "Order": {"type": "integer", "required": true}, "Title": {"type": "string", "required": true}, "Artist": {"type": "string", "required": true}, "Player": {"type": "integer", "required": true}, "Source": {"type": "string", "required": true}, "locale": {"type": "string", "private": true, "visible": false, "writable": true, "configurable": false}, "Started": {"type": "datetime", "required": true}, "Stopped": {"type": "datetime", "required": true}, "PlayTime": {"type": "integer", "required": true}, "track_id": {"type": "relation", "target": "api::track.track", "relation": "manyToOne", "inversedBy": "tracklist_items"}, "localizations": {"type": "relation", "target": "api::tracklist-item.tracklist-item", "private": true, "visible": false, "relation": "oneToMany", "writable": false, "joinColumn": {"name": "document_id", "referencedTable": "tracklist_items", "referencedColumn": "document_id"}, "configurable": false, "unstable_virtual": true}}	2026-03-07 17:22:25.707	2
152	api::episode.episode	opkuiwplcpf5x9rhe0cybgc4	\N	published	{"id": 13, "Image": null, "Title": "002 episode", "locale": null, "showId": {"locale": null, "documentId": "vrumqvrc64fn3xkvoyn0c32w", "publishedAt": null}, "EndTime": "2026-03-13T17:00:00.000Z", "track_id": null, "StartTime": "2026-03-12T23:30:00.000Z", "documentId": "opkuiwplcpf5x9rhe0cybgc4", "Description": "sdfsdf", "media_links": []}	{"Image": {"type": "media", "multiple": false, "allowedTypes": ["images", "files", "videos", "audios"]}, "Title": {"type": "string"}, "locale": {"type": "string", "private": true, "visible": false, "writable": true, "configurable": false}, "showId": {"type": "relation", "target": "api::show.show", "relation": "manyToOne", "inversedBy": "episodes"}, "EndTime": {"type": "datetime"}, "track_id": {"type": "relation", "target": "api::track.track", "mappedBy": "episode_id", "relation": "oneToOne"}, "StartTime": {"type": "datetime", "required": true}, "Description": {"type": "text"}, "media_links": {"type": "relation", "target": "api::media-link.media-link", "relation": "oneToMany"}, "localizations": {"type": "relation", "target": "api::episode.episode", "private": true, "visible": false, "relation": "oneToMany", "writable": false, "joinColumn": {"name": "document_id", "referencedTable": "episodes", "referencedColumn": "document_id"}, "configurable": false, "unstable_virtual": true}}	2026-03-13 12:42:09.94	2
125	api::tracklist-item.tracklist-item	ddmawb1826on56916q0o3enn	\N	published	{"id": 67, "Album": "No Album", "Order": 6, "Title": "Melbourne to Dublin (Original Mix)", "Artist": "Sixten", "Player": 1, "Source": "Player 1 USB", "locale": null, "Started": "2026-02-12T16:52:56.000Z", "Stopped": "2026-02-12T16:53:32.000Z", "PlayTime": 35, "track_id": {"locale": null, "documentId": "lznc8w8qjot0fc971nzr1g76", "publishedAt": "2026-03-07T16:22:18.820Z"}, "documentId": "ddmawb1826on56916q0o3enn"}	{"Album": {"type": "string", "required": true}, "Order": {"type": "integer", "required": true}, "Title": {"type": "string", "required": true}, "Artist": {"type": "string", "required": true}, "Player": {"type": "integer", "required": true}, "Source": {"type": "string", "required": true}, "locale": {"type": "string", "private": true, "visible": false, "writable": true, "configurable": false}, "Started": {"type": "datetime", "required": true}, "Stopped": {"type": "datetime", "required": true}, "PlayTime": {"type": "integer", "required": true}, "track_id": {"type": "relation", "target": "api::track.track", "relation": "manyToOne", "inversedBy": "tracklist_items"}, "localizations": {"type": "relation", "target": "api::tracklist-item.tracklist-item", "private": true, "visible": false, "relation": "oneToMany", "writable": false, "joinColumn": {"name": "document_id", "referencedTable": "tracklist_items", "referencedColumn": "document_id"}, "configurable": false, "unstable_virtual": true}}	2026-03-07 17:22:25.753	2
126	api::tracklist-item.tracklist-item	hkptukpaqukknljflhnmsgqd	\N	published	{"id": 68, "Album": "Wavefile_Dayjob", "Order": 7, "Title": "Wavefile_Dayjob", "Artist": "Client_03", "Player": 1, "Source": "Player 1 USB", "locale": null, "Started": "2026-02-12T16:53:32.000Z", "Stopped": "2026-02-12T16:53:44.000Z", "PlayTime": 11, "track_id": {"locale": null, "documentId": "lznc8w8qjot0fc971nzr1g76", "publishedAt": "2026-03-07T16:22:18.820Z"}, "documentId": "hkptukpaqukknljflhnmsgqd"}	{"Album": {"type": "string", "required": true}, "Order": {"type": "integer", "required": true}, "Title": {"type": "string", "required": true}, "Artist": {"type": "string", "required": true}, "Player": {"type": "integer", "required": true}, "Source": {"type": "string", "required": true}, "locale": {"type": "string", "private": true, "visible": false, "writable": true, "configurable": false}, "Started": {"type": "datetime", "required": true}, "Stopped": {"type": "datetime", "required": true}, "PlayTime": {"type": "integer", "required": true}, "track_id": {"type": "relation", "target": "api::track.track", "relation": "manyToOne", "inversedBy": "tracklist_items"}, "localizations": {"type": "relation", "target": "api::tracklist-item.tracklist-item", "private": true, "visible": false, "relation": "oneToMany", "writable": false, "joinColumn": {"name": "document_id", "referencedTable": "tracklist_items", "referencedColumn": "document_id"}, "configurable": false, "unstable_virtual": true}}	2026-03-07 17:22:25.796	2
127	api::tracklist-item.tracklist-item	qkurw4y3hxopumggous3md77	\N	published	{"id": 69, "Album": "Wavefile_Dayjob", "Order": 8, "Title": "Wavefile_Dayjob", "Artist": "Client_03", "Player": 2, "Source": "Player 1 USB", "locale": null, "Started": "2026-02-12T16:53:23.000Z", "Stopped": "2026-02-12T16:53:44.000Z", "PlayTime": 21, "track_id": {"locale": null, "documentId": "lznc8w8qjot0fc971nzr1g76", "publishedAt": "2026-03-07T16:22:18.820Z"}, "documentId": "qkurw4y3hxopumggous3md77"}	{"Album": {"type": "string", "required": true}, "Order": {"type": "integer", "required": true}, "Title": {"type": "string", "required": true}, "Artist": {"type": "string", "required": true}, "Player": {"type": "integer", "required": true}, "Source": {"type": "string", "required": true}, "locale": {"type": "string", "private": true, "visible": false, "writable": true, "configurable": false}, "Started": {"type": "datetime", "required": true}, "Stopped": {"type": "datetime", "required": true}, "PlayTime": {"type": "integer", "required": true}, "track_id": {"type": "relation", "target": "api::track.track", "relation": "manyToOne", "inversedBy": "tracklist_items"}, "localizations": {"type": "relation", "target": "api::tracklist-item.tracklist-item", "private": true, "visible": false, "relation": "oneToMany", "writable": false, "joinColumn": {"name": "document_id", "referencedTable": "tracklist_items", "referencedColumn": "document_id"}, "configurable": false, "unstable_virtual": true}}	2026-03-07 17:22:25.848	2
128	api::track.track	lznc8w8qjot0fc971nzr1g76	\N	published	{"id": 34, "Title": "track 1 test", "locale": null, "documentId": "lznc8w8qjot0fc971nzr1g76", "episode_id": {"locale": null, "documentId": "ajsow3iunezzyccqss6r711j", "publishedAt": null}, "tracklist_items": [{"locale": null, "documentId": "jomlafccdi5k97k2ubbxsy8g", "publishedAt": "2026-03-07T16:22:19.844Z"}, {"locale": null, "documentId": "qkhv3inaf5e9cq57k1ytccvx", "publishedAt": "2026-03-07T16:22:20.433Z"}, {"locale": null, "documentId": "ch2m1mv8d1qr822o5lzuvrlr", "publishedAt": "2026-03-07T16:22:21.008Z"}, {"locale": null, "documentId": "wghtc622ukd9vhrjlo33a2ai", "publishedAt": "2026-03-07T16:22:21.607Z"}, {"locale": null, "documentId": "t74fwy4cz1wy9nzk02s8tcre", "publishedAt": "2026-03-07T16:22:22.217Z"}, {"locale": null, "documentId": "ddmawb1826on56916q0o3enn", "publishedAt": "2026-03-07T16:22:22.852Z"}, {"locale": null, "documentId": "hkptukpaqukknljflhnmsgqd", "publishedAt": "2026-03-07T16:22:23.429Z"}, {"locale": null, "documentId": "qkurw4y3hxopumggous3md77", "publishedAt": "2026-03-07T16:22:24.006Z"}], "tracklist_items_import": {"id": 8}}	{"Title": {"type": "string", "required": true}, "locale": {"type": "string", "private": true, "visible": false, "writable": true, "configurable": false}, "episode_id": {"type": "relation", "target": "api::episode.episode", "relation": "oneToOne", "inversedBy": "track_id"}, "localizations": {"type": "relation", "target": "api::track.track", "private": true, "visible": false, "relation": "oneToMany", "writable": false, "joinColumn": {"name": "document_id", "referencedTable": "tracks", "referencedColumn": "document_id"}, "configurable": false, "unstable_virtual": true}, "tracklist_items": {"type": "relation", "target": "api::tracklist-item.tracklist-item", "mappedBy": "track_id", "relation": "oneToMany"}, "tracklist_items_import": {"type": "media", "multiple": false, "allowedTypes": ["files"]}}	2026-03-07 17:22:27.339	2
129	api::tracklist-item.tracklist-item	zy4y2li1rntm91q7nqxdtwa2	\N	published	{"id": 70, "Album": "Orbit Sessions", "Order": 1, "Title": "Solar Drift (Original Mix)", "Artist": "Lumen Tide", "Player": 1, "Source": "Player 1 USB", "locale": null, "Started": "2026-02-12T17:01:05.000Z", "Stopped": "2026-02-12T17:01:42.000Z", "PlayTime": 37, "track_id": {"locale": null, "documentId": "lznc8w8qjot0fc971nzr1g76", "publishedAt": "2026-03-07T16:23:40.202Z"}, "documentId": "zy4y2li1rntm91q7nqxdtwa2"}	{"Album": {"type": "string", "required": true}, "Order": {"type": "integer", "required": true}, "Title": {"type": "string", "required": true}, "Artist": {"type": "string", "required": true}, "Player": {"type": "integer", "required": true}, "Source": {"type": "string", "required": true}, "locale": {"type": "string", "private": true, "visible": false, "writable": true, "configurable": false}, "Started": {"type": "datetime", "required": true}, "Stopped": {"type": "datetime", "required": true}, "PlayTime": {"type": "integer", "required": true}, "track_id": {"type": "relation", "target": "api::track.track", "relation": "manyToOne", "inversedBy": "tracklist_items"}, "localizations": {"type": "relation", "target": "api::tracklist-item.tracklist-item", "private": true, "visible": false, "relation": "oneToMany", "writable": false, "joinColumn": {"name": "document_id", "referencedTable": "tracklist_items", "referencedColumn": "document_id"}, "configurable": false, "unstable_virtual": true}}	2026-03-07 17:23:44.017	2
130	api::tracklist-item.tracklist-item	c6j3op1k5ehl1k7vq3ih08ob	\N	published	{"id": 71, "Album": "Subway Frequencies", "Order": 2, "Title": "Night Circuit", "Artist": "Kairo Beats", "Player": 2, "Source": "Player 1 USB", "locale": null, "Started": "2026-02-12T17:01:30.000Z", "Stopped": "2026-02-12T17:02:12.000Z", "PlayTime": 42, "track_id": {"locale": null, "documentId": "lznc8w8qjot0fc971nzr1g76", "publishedAt": "2026-03-07T16:23:40.202Z"}, "documentId": "c6j3op1k5ehl1k7vq3ih08ob"}	{"Album": {"type": "string", "required": true}, "Order": {"type": "integer", "required": true}, "Title": {"type": "string", "required": true}, "Artist": {"type": "string", "required": true}, "Player": {"type": "integer", "required": true}, "Source": {"type": "string", "required": true}, "locale": {"type": "string", "private": true, "visible": false, "writable": true, "configurable": false}, "Started": {"type": "datetime", "required": true}, "Stopped": {"type": "datetime", "required": true}, "PlayTime": {"type": "integer", "required": true}, "track_id": {"type": "relation", "target": "api::track.track", "relation": "manyToOne", "inversedBy": "tracklist_items"}, "localizations": {"type": "relation", "target": "api::tracklist-item.tracklist-item", "private": true, "visible": false, "relation": "oneToMany", "writable": false, "joinColumn": {"name": "document_id", "referencedTable": "tracklist_items", "referencedColumn": "document_id"}, "configurable": false, "unstable_virtual": true}}	2026-03-07 17:23:44.067	2
131	api::tracklist-item.tracklist-item	qt1d1vp20rs43hlue54nmihi	\N	published	{"id": 72, "Album": "City Pulse", "Order": 3, "Title": "Echo Terminal (Club Mix)", "Artist": "Arden Flux", "Player": 1, "Source": "Player 1 USB", "locale": null, "Started": "2026-02-12T17:02:12.000Z", "Stopped": "2026-02-12T17:02:58.000Z", "PlayTime": 46, "track_id": {"locale": null, "documentId": "lznc8w8qjot0fc971nzr1g76", "publishedAt": "2026-03-07T16:23:40.202Z"}, "documentId": "qt1d1vp20rs43hlue54nmihi"}	{"Album": {"type": "string", "required": true}, "Order": {"type": "integer", "required": true}, "Title": {"type": "string", "required": true}, "Artist": {"type": "string", "required": true}, "Player": {"type": "integer", "required": true}, "Source": {"type": "string", "required": true}, "locale": {"type": "string", "private": true, "visible": false, "writable": true, "configurable": false}, "Started": {"type": "datetime", "required": true}, "Stopped": {"type": "datetime", "required": true}, "PlayTime": {"type": "integer", "required": true}, "track_id": {"type": "relation", "target": "api::track.track", "relation": "manyToOne", "inversedBy": "tracklist_items"}, "localizations": {"type": "relation", "target": "api::tracklist-item.tracklist-item", "private": true, "visible": false, "relation": "oneToMany", "writable": false, "joinColumn": {"name": "document_id", "referencedTable": "tracklist_items", "referencedColumn": "document_id"}, "configurable": false, "unstable_virtual": true}}	2026-03-07 17:23:44.112	2
132	api::track.track	lznc8w8qjot0fc971nzr1g76	\N	published	{"id": 34, "Title": "track 1 test", "locale": null, "documentId": "lznc8w8qjot0fc971nzr1g76", "episode_id": {"locale": null, "documentId": "ajsow3iunezzyccqss6r711j", "publishedAt": null}, "tracklist_items": [{"locale": null, "documentId": "jomlafccdi5k97k2ubbxsy8g", "publishedAt": "2026-03-07T16:22:19.844Z"}, {"locale": null, "documentId": "qkhv3inaf5e9cq57k1ytccvx", "publishedAt": "2026-03-07T16:22:20.433Z"}, {"locale": null, "documentId": "ch2m1mv8d1qr822o5lzuvrlr", "publishedAt": "2026-03-07T16:22:21.008Z"}, {"locale": null, "documentId": "wghtc622ukd9vhrjlo33a2ai", "publishedAt": "2026-03-07T16:22:21.607Z"}, {"locale": null, "documentId": "t74fwy4cz1wy9nzk02s8tcre", "publishedAt": "2026-03-07T16:22:22.217Z"}, {"locale": null, "documentId": "ddmawb1826on56916q0o3enn", "publishedAt": "2026-03-07T16:22:22.852Z"}, {"locale": null, "documentId": "hkptukpaqukknljflhnmsgqd", "publishedAt": "2026-03-07T16:22:23.429Z"}, {"locale": null, "documentId": "qkurw4y3hxopumggous3md77", "publishedAt": "2026-03-07T16:22:24.006Z"}, {"locale": null, "documentId": "zy4y2li1rntm91q7nqxdtwa2", "publishedAt": "2026-03-07T16:23:41.715Z"}, {"locale": null, "documentId": "c6j3op1k5ehl1k7vq3ih08ob", "publishedAt": "2026-03-07T16:23:42.343Z"}, {"locale": null, "documentId": "qt1d1vp20rs43hlue54nmihi", "publishedAt": "2026-03-07T16:23:42.938Z"}], "tracklist_items_import": {"id": 9}}	{"Title": {"type": "string", "required": true}, "locale": {"type": "string", "private": true, "visible": false, "writable": true, "configurable": false}, "episode_id": {"type": "relation", "target": "api::episode.episode", "relation": "oneToOne", "inversedBy": "track_id"}, "localizations": {"type": "relation", "target": "api::track.track", "private": true, "visible": false, "relation": "oneToMany", "writable": false, "joinColumn": {"name": "document_id", "referencedTable": "tracks", "referencedColumn": "document_id"}, "configurable": false, "unstable_virtual": true}, "tracklist_items": {"type": "relation", "target": "api::tracklist-item.tracklist-item", "mappedBy": "track_id", "relation": "oneToMany"}, "tracklist_items_import": {"type": "media", "multiple": false, "allowedTypes": ["files"]}}	2026-03-07 17:23:44.985	2
133	api::tracklist-item.tracklist-item	mbflypdf9h3ae1zgb2roriom	\N	published	{"id": 73, "Album": "Orbit Sessions", "Order": 1, "Title": "Solar Drift (Original Mix)", "Artist": "Lumen Tide", "Player": 1, "Source": "Player 1 USB", "locale": null, "Started": "2026-02-12T17:01:05.000Z", "Stopped": "2026-02-12T17:01:42.000Z", "PlayTime": 37, "track_id": {"locale": null, "documentId": "maypgveb5b1ydsszno7fv8lp", "publishedAt": "2026-03-07T16:28:20.079Z"}, "documentId": "mbflypdf9h3ae1zgb2roriom"}	{"Album": {"type": "string", "required": true}, "Order": {"type": "integer", "required": true}, "Title": {"type": "string", "required": true}, "Artist": {"type": "string", "required": true}, "Player": {"type": "integer", "required": true}, "Source": {"type": "string", "required": true}, "locale": {"type": "string", "private": true, "visible": false, "writable": true, "configurable": false}, "Started": {"type": "datetime", "required": true}, "Stopped": {"type": "datetime", "required": true}, "PlayTime": {"type": "integer", "required": true}, "track_id": {"type": "relation", "target": "api::track.track", "relation": "manyToOne", "inversedBy": "tracklist_items"}, "localizations": {"type": "relation", "target": "api::tracklist-item.tracklist-item", "private": true, "visible": false, "relation": "oneToMany", "writable": false, "joinColumn": {"name": "document_id", "referencedTable": "tracklist_items", "referencedColumn": "document_id"}, "configurable": false, "unstable_virtual": true}}	2026-03-07 17:28:23.611	2
134	api::tracklist-item.tracklist-item	a11i64wi6m9rw2ewwsa4sg59	\N	published	{"id": 74, "Album": "Subway Frequencies", "Order": 2, "Title": "Night Circuit", "Artist": "Kairo Beats", "Player": 2, "Source": "Player 1 USB", "locale": null, "Started": "2026-02-12T17:01:30.000Z", "Stopped": "2026-02-12T17:02:12.000Z", "PlayTime": 42, "track_id": {"locale": null, "documentId": "maypgveb5b1ydsszno7fv8lp", "publishedAt": "2026-03-07T16:28:20.079Z"}, "documentId": "a11i64wi6m9rw2ewwsa4sg59"}	{"Album": {"type": "string", "required": true}, "Order": {"type": "integer", "required": true}, "Title": {"type": "string", "required": true}, "Artist": {"type": "string", "required": true}, "Player": {"type": "integer", "required": true}, "Source": {"type": "string", "required": true}, "locale": {"type": "string", "private": true, "visible": false, "writable": true, "configurable": false}, "Started": {"type": "datetime", "required": true}, "Stopped": {"type": "datetime", "required": true}, "PlayTime": {"type": "integer", "required": true}, "track_id": {"type": "relation", "target": "api::track.track", "relation": "manyToOne", "inversedBy": "tracklist_items"}, "localizations": {"type": "relation", "target": "api::tracklist-item.tracklist-item", "private": true, "visible": false, "relation": "oneToMany", "writable": false, "joinColumn": {"name": "document_id", "referencedTable": "tracklist_items", "referencedColumn": "document_id"}, "configurable": false, "unstable_virtual": true}}	2026-03-07 17:28:23.659	2
135	api::tracklist-item.tracklist-item	i7az0uppt4wxdt427hwsy1mo	\N	published	{"id": 75, "Album": "City Pulse", "Order": 3, "Title": "Echo Terminal (Club Mix)", "Artist": "Arden Flux", "Player": 1, "Source": "Player 1 USB", "locale": null, "Started": "2026-02-12T17:02:12.000Z", "Stopped": "2026-02-12T17:02:58.000Z", "PlayTime": 46, "track_id": {"locale": null, "documentId": "maypgveb5b1ydsszno7fv8lp", "publishedAt": "2026-03-07T16:28:20.079Z"}, "documentId": "i7az0uppt4wxdt427hwsy1mo"}	{"Album": {"type": "string", "required": true}, "Order": {"type": "integer", "required": true}, "Title": {"type": "string", "required": true}, "Artist": {"type": "string", "required": true}, "Player": {"type": "integer", "required": true}, "Source": {"type": "string", "required": true}, "locale": {"type": "string", "private": true, "visible": false, "writable": true, "configurable": false}, "Started": {"type": "datetime", "required": true}, "Stopped": {"type": "datetime", "required": true}, "PlayTime": {"type": "integer", "required": true}, "track_id": {"type": "relation", "target": "api::track.track", "relation": "manyToOne", "inversedBy": "tracklist_items"}, "localizations": {"type": "relation", "target": "api::tracklist-item.tracklist-item", "private": true, "visible": false, "relation": "oneToMany", "writable": false, "joinColumn": {"name": "document_id", "referencedTable": "tracklist_items", "referencedColumn": "document_id"}, "configurable": false, "unstable_virtual": true}}	2026-03-07 17:28:23.708	2
153	api::episode.episode	opkuiwplcpf5x9rhe0cybgc4	\N	published	{"id": 13, "Image": null, "Title": "002 episode", "locale": null, "showId": {"locale": null, "documentId": "vrumqvrc64fn3xkvoyn0c32w", "publishedAt": null}, "EndTime": "2026-03-13T17:00:00.000Z", "track_id": null, "StartTime": "2026-03-12T23:30:00.000Z", "documentId": "opkuiwplcpf5x9rhe0cybgc4", "Description": "sdfsdf", "media_links": []}	{"Image": {"type": "media", "multiple": false, "allowedTypes": ["images", "files", "videos", "audios"]}, "Title": {"type": "string"}, "locale": {"type": "string", "private": true, "visible": false, "writable": true, "configurable": false}, "showId": {"type": "relation", "target": "api::show.show", "relation": "manyToOne", "inversedBy": "episodes"}, "EndTime": {"type": "datetime"}, "track_id": {"type": "relation", "target": "api::track.track", "mappedBy": "episode_id", "relation": "oneToOne"}, "StartTime": {"type": "datetime", "required": true}, "Description": {"type": "text"}, "media_links": {"type": "relation", "target": "api::media-link.media-link", "relation": "oneToMany"}, "localizations": {"type": "relation", "target": "api::episode.episode", "private": true, "visible": false, "relation": "oneToMany", "writable": false, "joinColumn": {"name": "document_id", "referencedTable": "episodes", "referencedColumn": "document_id"}, "configurable": false, "unstable_virtual": true}}	2026-03-13 12:42:10.088	2
136	api::track.track	maypgveb5b1ydsszno7fv8lp	\N	published	{"id": 35, "Title": "001 episode - tracklist", "locale": null, "documentId": "maypgveb5b1ydsszno7fv8lp", "episode_id": {"locale": null, "documentId": "ajsow3iunezzyccqss6r711j", "publishedAt": null}, "tracklist_items": [{"locale": null, "documentId": "mbflypdf9h3ae1zgb2roriom", "publishedAt": "2026-03-07T16:28:21.188Z"}, {"locale": null, "documentId": "a11i64wi6m9rw2ewwsa4sg59", "publishedAt": "2026-03-07T16:28:21.756Z"}, {"locale": null, "documentId": "i7az0uppt4wxdt427hwsy1mo", "publishedAt": "2026-03-07T16:28:22.406Z"}], "tracklist_items_import": {"id": 9}}	{"Title": {"type": "string", "required": true}, "locale": {"type": "string", "private": true, "visible": false, "writable": true, "configurable": false}, "episode_id": {"type": "relation", "target": "api::episode.episode", "relation": "oneToOne", "inversedBy": "track_id"}, "localizations": {"type": "relation", "target": "api::track.track", "private": true, "visible": false, "relation": "oneToMany", "writable": false, "joinColumn": {"name": "document_id", "referencedTable": "tracks", "referencedColumn": "document_id"}, "configurable": false, "unstable_virtual": true}, "tracklist_items": {"type": "relation", "target": "api::tracklist-item.tracklist-item", "mappedBy": "track_id", "relation": "oneToMany"}, "tracklist_items_import": {"type": "media", "multiple": false, "allowedTypes": ["files"]}}	2026-03-07 17:28:24.585	2
137	api::track.track	maypgveb5b1ydsszno7fv8lp	\N	published	{"id": 35, "Title": "001 episode - tracklist", "locale": null, "documentId": "maypgveb5b1ydsszno7fv8lp", "episode_id": {"locale": null, "documentId": "ajsow3iunezzyccqss6r711j", "publishedAt": null}, "tracklist_items": [{"locale": null, "documentId": "mbflypdf9h3ae1zgb2roriom", "publishedAt": "2026-03-07T16:28:21.188Z"}, {"locale": null, "documentId": "a11i64wi6m9rw2ewwsa4sg59", "publishedAt": "2026-03-07T16:28:21.756Z"}, {"locale": null, "documentId": "i7az0uppt4wxdt427hwsy1mo", "publishedAt": "2026-03-07T16:28:22.406Z"}], "tracklist_items_import": {"id": 9}}	{"Title": {"type": "string", "required": true}, "locale": {"type": "string", "private": true, "visible": false, "writable": true, "configurable": false}, "episode_id": {"type": "relation", "target": "api::episode.episode", "relation": "oneToOne", "inversedBy": "track_id"}, "localizations": {"type": "relation", "target": "api::track.track", "private": true, "visible": false, "relation": "oneToMany", "writable": false, "joinColumn": {"name": "document_id", "referencedTable": "tracks", "referencedColumn": "document_id"}, "configurable": false, "unstable_virtual": true}, "tracklist_items": {"type": "relation", "target": "api::tracklist-item.tracklist-item", "mappedBy": "track_id", "relation": "oneToMany"}, "tracklist_items_import": {"type": "media", "multiple": false, "allowedTypes": ["files"]}}	2026-03-07 17:28:55.717	2
138	api::tracklist-item.tracklist-item	vmes4ui0pkxnvad5js2lqbc2	\N	published	{"id": 76, "Album": "Night Drive Sessions", "Order": 1, "Title": "Neon Skyline (Extended Mix)", "Artist": "Arden Flux", "Player": 1, "Source": "Player 1 USB", "locale": null, "Started": "2026-02-12T16:48:10.000Z", "Stopped": "2026-02-12T16:49:02.000Z", "PlayTime": 52, "track_id": {"locale": null, "documentId": "maypgveb5b1ydsszno7fv8lp", "publishedAt": "2026-03-07T16:29:14.892Z"}, "documentId": "vmes4ui0pkxnvad5js2lqbc2"}	{"Album": {"type": "string", "required": true}, "Order": {"type": "integer", "required": true}, "Title": {"type": "string", "required": true}, "Artist": {"type": "string", "required": true}, "Player": {"type": "integer", "required": true}, "Source": {"type": "string", "required": true}, "locale": {"type": "string", "private": true, "visible": false, "writable": true, "configurable": false}, "Started": {"type": "datetime", "required": true}, "Stopped": {"type": "datetime", "required": true}, "PlayTime": {"type": "integer", "required": true}, "track_id": {"type": "relation", "target": "api::track.track", "relation": "manyToOne", "inversedBy": "tracklist_items"}, "localizations": {"type": "relation", "target": "api::tracklist-item.tracklist-item", "private": true, "visible": false, "relation": "oneToMany", "writable": false, "joinColumn": {"name": "document_id", "referencedTable": "tracklist_items", "referencedColumn": "document_id"}, "configurable": false, "unstable_virtual": true}}	2026-03-07 17:29:22.13	2
139	api::tracklist-item.tracklist-item	tpb0znd5ze0ognq1dttjgaqi	\N	published	{"id": 77, "Album": "City Lights", "Order": 2, "Title": "Echoes of Berlin", "Artist": "Luma Phase", "Player": 2, "Source": "Player 1 USB", "locale": null, "Started": "2026-02-12T16:49:00.000Z", "Stopped": "2026-02-12T16:49:47.000Z", "PlayTime": 46, "track_id": {"locale": null, "documentId": "maypgveb5b1ydsszno7fv8lp", "publishedAt": "2026-03-07T16:29:14.892Z"}, "documentId": "tpb0znd5ze0ognq1dttjgaqi"}	{"Album": {"type": "string", "required": true}, "Order": {"type": "integer", "required": true}, "Title": {"type": "string", "required": true}, "Artist": {"type": "string", "required": true}, "Player": {"type": "integer", "required": true}, "Source": {"type": "string", "required": true}, "locale": {"type": "string", "private": true, "visible": false, "writable": true, "configurable": false}, "Started": {"type": "datetime", "required": true}, "Stopped": {"type": "datetime", "required": true}, "PlayTime": {"type": "integer", "required": true}, "track_id": {"type": "relation", "target": "api::track.track", "relation": "manyToOne", "inversedBy": "tracklist_items"}, "localizations": {"type": "relation", "target": "api::tracklist-item.tracklist-item", "private": true, "visible": false, "relation": "oneToMany", "writable": false, "joinColumn": {"name": "document_id", "referencedTable": "tracklist_items", "referencedColumn": "document_id"}, "configurable": false, "unstable_virtual": true}}	2026-03-07 17:29:22.179	2
140	api::tracklist-item.tracklist-item	xqst6a8e773d0ejz7nqahw8c	\N	published	{"id": 78, "Album": "Subway Frequencies", "Order": 3, "Title": "Midnight Transit", "Artist": "Kairo Beats", "Player": 1, "Source": "Player 1 USB", "locale": null, "Started": "2026-02-12T16:49:47.000Z", "Stopped": "2026-02-12T16:50:36.000Z", "PlayTime": 48, "track_id": {"locale": null, "documentId": "maypgveb5b1ydsszno7fv8lp", "publishedAt": "2026-03-07T16:29:14.892Z"}, "documentId": "xqst6a8e773d0ejz7nqahw8c"}	{"Album": {"type": "string", "required": true}, "Order": {"type": "integer", "required": true}, "Title": {"type": "string", "required": true}, "Artist": {"type": "string", "required": true}, "Player": {"type": "integer", "required": true}, "Source": {"type": "string", "required": true}, "locale": {"type": "string", "private": true, "visible": false, "writable": true, "configurable": false}, "Started": {"type": "datetime", "required": true}, "Stopped": {"type": "datetime", "required": true}, "PlayTime": {"type": "integer", "required": true}, "track_id": {"type": "relation", "target": "api::track.track", "relation": "manyToOne", "inversedBy": "tracklist_items"}, "localizations": {"type": "relation", "target": "api::tracklist-item.tracklist-item", "private": true, "visible": false, "relation": "oneToMany", "writable": false, "joinColumn": {"name": "document_id", "referencedTable": "tracklist_items", "referencedColumn": "document_id"}, "configurable": false, "unstable_virtual": true}}	2026-03-07 17:29:22.232	2
154	api::track.track	nlg6hva2m5cvj4s2p07wauo0	\N	published	{"id": 40, "Title": "002 episode - tracklist", "locale": null, "documentId": "nlg6hva2m5cvj4s2p07wauo0", "episode_id": {"locale": null, "documentId": "opkuiwplcpf5x9rhe0cybgc4", "publishedAt": "2026-03-13T11:42:07.097Z"}, "tracklist_items": [], "tracklist_items_import": null}	{"Title": {"type": "string", "required": true}, "locale": {"type": "string", "private": true, "visible": false, "writable": true, "configurable": false}, "episode_id": {"type": "relation", "target": "api::episode.episode", "relation": "oneToOne", "inversedBy": "track_id"}, "localizations": {"type": "relation", "target": "api::track.track", "private": true, "visible": false, "relation": "oneToMany", "writable": false, "joinColumn": {"name": "document_id", "referencedTable": "tracks", "referencedColumn": "document_id"}, "configurable": false, "unstable_virtual": true}, "tracklist_items": {"type": "relation", "target": "api::tracklist-item.tracklist-item", "mappedBy": "track_id", "relation": "oneToMany"}, "tracklist_items_import": {"type": "media", "multiple": false, "allowedTypes": ["files"]}}	2026-03-13 12:42:25.888	2
141	api::tracklist-item.tracklist-item	u63nhul735ukevguokdeiiy2	\N	published	{"id": 79, "Album": "Electric Motion", "Order": 4, "Title": "Pulse Runner (Club Edit)", "Artist": "Nova Drift", "Player": 2, "Source": "Player 1 USB", "locale": null, "Started": "2026-02-12T16:50:20.000Z", "Stopped": "2026-02-12T16:51:05.000Z", "PlayTime": 44, "track_id": {"locale": null, "documentId": "maypgveb5b1ydsszno7fv8lp", "publishedAt": "2026-03-07T16:29:14.892Z"}, "documentId": "u63nhul735ukevguokdeiiy2"}	{"Album": {"type": "string", "required": true}, "Order": {"type": "integer", "required": true}, "Title": {"type": "string", "required": true}, "Artist": {"type": "string", "required": true}, "Player": {"type": "integer", "required": true}, "Source": {"type": "string", "required": true}, "locale": {"type": "string", "private": true, "visible": false, "writable": true, "configurable": false}, "Started": {"type": "datetime", "required": true}, "Stopped": {"type": "datetime", "required": true}, "PlayTime": {"type": "integer", "required": true}, "track_id": {"type": "relation", "target": "api::track.track", "relation": "manyToOne", "inversedBy": "tracklist_items"}, "localizations": {"type": "relation", "target": "api::tracklist-item.tracklist-item", "private": true, "visible": false, "relation": "oneToMany", "writable": false, "joinColumn": {"name": "document_id", "referencedTable": "tracklist_items", "referencedColumn": "document_id"}, "configurable": false, "unstable_virtual": true}}	2026-03-07 17:29:22.28	2
142	api::tracklist-item.tracklist-item	kexk0hfeu3tv5z3cmnddf6vg	\N	published	{"id": 80, "Album": "Afterhours Vol.1", "Order": 5, "Title": "Strobe Avenue (Original Mix)", "Artist": "Helios Drive", "Player": 1, "Source": "Player 1 USB", "locale": null, "Started": "2026-02-12T16:51:05.000Z", "Stopped": "2026-02-12T16:51:58.000Z", "PlayTime": 52, "track_id": {"locale": null, "documentId": "maypgveb5b1ydsszno7fv8lp", "publishedAt": "2026-03-07T16:29:14.892Z"}, "documentId": "kexk0hfeu3tv5z3cmnddf6vg"}	{"Album": {"type": "string", "required": true}, "Order": {"type": "integer", "required": true}, "Title": {"type": "string", "required": true}, "Artist": {"type": "string", "required": true}, "Player": {"type": "integer", "required": true}, "Source": {"type": "string", "required": true}, "locale": {"type": "string", "private": true, "visible": false, "writable": true, "configurable": false}, "Started": {"type": "datetime", "required": true}, "Stopped": {"type": "datetime", "required": true}, "PlayTime": {"type": "integer", "required": true}, "track_id": {"type": "relation", "target": "api::track.track", "relation": "manyToOne", "inversedBy": "tracklist_items"}, "localizations": {"type": "relation", "target": "api::tracklist-item.tracklist-item", "private": true, "visible": false, "relation": "oneToMany", "writable": false, "joinColumn": {"name": "document_id", "referencedTable": "tracklist_items", "referencedColumn": "document_id"}, "configurable": false, "unstable_virtual": true}}	2026-03-07 17:29:22.325	2
143	api::tracklist-item.tracklist-item	cayoojxs5qu6vuirnd1o8dws	\N	published	{"id": 81, "Album": "No Album", "Order": 6, "Title": "Melbourne to Dublin (Original Mix)", "Artist": "Sixten", "Player": 1, "Source": "Player 1 USB", "locale": null, "Started": "2026-02-12T16:52:56.000Z", "Stopped": "2026-02-12T16:53:32.000Z", "PlayTime": 35, "track_id": {"locale": null, "documentId": "maypgveb5b1ydsszno7fv8lp", "publishedAt": "2026-03-07T16:29:14.892Z"}, "documentId": "cayoojxs5qu6vuirnd1o8dws"}	{"Album": {"type": "string", "required": true}, "Order": {"type": "integer", "required": true}, "Title": {"type": "string", "required": true}, "Artist": {"type": "string", "required": true}, "Player": {"type": "integer", "required": true}, "Source": {"type": "string", "required": true}, "locale": {"type": "string", "private": true, "visible": false, "writable": true, "configurable": false}, "Started": {"type": "datetime", "required": true}, "Stopped": {"type": "datetime", "required": true}, "PlayTime": {"type": "integer", "required": true}, "track_id": {"type": "relation", "target": "api::track.track", "relation": "manyToOne", "inversedBy": "tracklist_items"}, "localizations": {"type": "relation", "target": "api::tracklist-item.tracklist-item", "private": true, "visible": false, "relation": "oneToMany", "writable": false, "joinColumn": {"name": "document_id", "referencedTable": "tracklist_items", "referencedColumn": "document_id"}, "configurable": false, "unstable_virtual": true}}	2026-03-07 17:29:22.373	2
144	api::tracklist-item.tracklist-item	b12j07wmvrw3nmgbip95izm4	\N	published	{"id": 82, "Album": "Wavefile_Dayjob", "Order": 7, "Title": "Wavefile_Dayjob", "Artist": "Client_03", "Player": 1, "Source": "Player 1 USB", "locale": null, "Started": "2026-02-12T16:53:32.000Z", "Stopped": "2026-02-12T16:53:44.000Z", "PlayTime": 11, "track_id": {"locale": null, "documentId": "maypgveb5b1ydsszno7fv8lp", "publishedAt": "2026-03-07T16:29:14.892Z"}, "documentId": "b12j07wmvrw3nmgbip95izm4"}	{"Album": {"type": "string", "required": true}, "Order": {"type": "integer", "required": true}, "Title": {"type": "string", "required": true}, "Artist": {"type": "string", "required": true}, "Player": {"type": "integer", "required": true}, "Source": {"type": "string", "required": true}, "locale": {"type": "string", "private": true, "visible": false, "writable": true, "configurable": false}, "Started": {"type": "datetime", "required": true}, "Stopped": {"type": "datetime", "required": true}, "PlayTime": {"type": "integer", "required": true}, "track_id": {"type": "relation", "target": "api::track.track", "relation": "manyToOne", "inversedBy": "tracklist_items"}, "localizations": {"type": "relation", "target": "api::tracklist-item.tracklist-item", "private": true, "visible": false, "relation": "oneToMany", "writable": false, "joinColumn": {"name": "document_id", "referencedTable": "tracklist_items", "referencedColumn": "document_id"}, "configurable": false, "unstable_virtual": true}}	2026-03-07 17:29:22.419	2
145	api::tracklist-item.tracklist-item	q4o1cluzdqf0o1j36g097o9j	\N	published	{"id": 83, "Album": "Wavefile_Dayjob", "Order": 8, "Title": "Wavefile_Dayjob", "Artist": "Client_03", "Player": 2, "Source": "Player 1 USB", "locale": null, "Started": "2026-02-12T16:53:23.000Z", "Stopped": "2026-02-12T16:53:44.000Z", "PlayTime": 21, "track_id": {"locale": null, "documentId": "maypgveb5b1ydsszno7fv8lp", "publishedAt": "2026-03-07T16:29:14.892Z"}, "documentId": "q4o1cluzdqf0o1j36g097o9j"}	{"Album": {"type": "string", "required": true}, "Order": {"type": "integer", "required": true}, "Title": {"type": "string", "required": true}, "Artist": {"type": "string", "required": true}, "Player": {"type": "integer", "required": true}, "Source": {"type": "string", "required": true}, "locale": {"type": "string", "private": true, "visible": false, "writable": true, "configurable": false}, "Started": {"type": "datetime", "required": true}, "Stopped": {"type": "datetime", "required": true}, "PlayTime": {"type": "integer", "required": true}, "track_id": {"type": "relation", "target": "api::track.track", "relation": "manyToOne", "inversedBy": "tracklist_items"}, "localizations": {"type": "relation", "target": "api::tracklist-item.tracklist-item", "private": true, "visible": false, "relation": "oneToMany", "writable": false, "joinColumn": {"name": "document_id", "referencedTable": "tracklist_items", "referencedColumn": "document_id"}, "configurable": false, "unstable_virtual": true}}	2026-03-07 17:29:22.465	2
146	api::track.track	maypgveb5b1ydsszno7fv8lp	\N	published	{"id": 35, "Title": "001 episode - tracklist", "locale": null, "documentId": "maypgveb5b1ydsszno7fv8lp", "episode_id": {"locale": null, "documentId": "ajsow3iunezzyccqss6r711j", "publishedAt": null}, "tracklist_items": [{"locale": null, "documentId": "mbflypdf9h3ae1zgb2roriom", "publishedAt": "2026-03-07T16:28:21.188Z"}, {"locale": null, "documentId": "a11i64wi6m9rw2ewwsa4sg59", "publishedAt": "2026-03-07T16:28:21.756Z"}, {"locale": null, "documentId": "i7az0uppt4wxdt427hwsy1mo", "publishedAt": "2026-03-07T16:28:22.406Z"}, {"locale": null, "documentId": "vmes4ui0pkxnvad5js2lqbc2", "publishedAt": "2026-03-07T16:29:16.325Z"}, {"locale": null, "documentId": "tpb0znd5ze0ognq1dttjgaqi", "publishedAt": "2026-03-07T16:29:16.900Z"}, {"locale": null, "documentId": "xqst6a8e773d0ejz7nqahw8c", "publishedAt": "2026-03-07T16:29:17.541Z"}, {"locale": null, "documentId": "u63nhul735ukevguokdeiiy2", "publishedAt": "2026-03-07T16:29:18.167Z"}, {"locale": null, "documentId": "kexk0hfeu3tv5z3cmnddf6vg", "publishedAt": "2026-03-07T16:29:18.801Z"}, {"locale": null, "documentId": "cayoojxs5qu6vuirnd1o8dws", "publishedAt": "2026-03-07T16:29:19.424Z"}, {"locale": null, "documentId": "b12j07wmvrw3nmgbip95izm4", "publishedAt": "2026-03-07T16:29:20.011Z"}, {"locale": null, "documentId": "q4o1cluzdqf0o1j36g097o9j", "publishedAt": "2026-03-07T16:29:20.584Z"}], "tracklist_items_import": {"id": 8}}	{"Title": {"type": "string", "required": true}, "locale": {"type": "string", "private": true, "visible": false, "writable": true, "configurable": false}, "episode_id": {"type": "relation", "target": "api::episode.episode", "relation": "oneToOne", "inversedBy": "track_id"}, "localizations": {"type": "relation", "target": "api::track.track", "private": true, "visible": false, "relation": "oneToMany", "writable": false, "joinColumn": {"name": "document_id", "referencedTable": "tracks", "referencedColumn": "document_id"}, "configurable": false, "unstable_virtual": true}, "tracklist_items": {"type": "relation", "target": "api::tracklist-item.tracklist-item", "mappedBy": "track_id", "relation": "oneToMany"}, "tracklist_items_import": {"type": "media", "multiple": false, "allowedTypes": ["files"]}}	2026-03-07 17:29:23.997	2
147	api::media-link.media-link	wfwr011g6kue07zrqh5xtf7a	\N	published	{"id": 1, "url": {"url": "https://www.youtube.com/watch?v=1adO4IBkHuA&embeds_referring_euri=https%3A%2F%2Fcoming-soon.space%2F", "oembed": {"html": "<iframe width=\\"200\\" height=\\"113\\" src=\\"https://www.youtube.com/embed/1adO4IBkHuA?feature=oembed\\" frameborder=\\"0\\" allow=\\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture; web-share\\" referrerpolicy=\\"strict-origin-when-cross-origin\\" allowfullscreen title=\\"Commuter | Radio Kerosine @ coming soon 05.06.2025\\"></iframe>", "type": "video", "title": "Commuter | Radio Kerosine @ coming soon 05.06.2025", "width": 200, "height": 113, "method": "provider-api", "version": "1.0", "author_url": "https://www.youtube.com/@coming-soon_space", "author_name": "COMING SOON", "provider_url": "https://www.youtube.com/", "provider_name": "YouTube", "thumbnail_url": "https://i.ytimg.com/vi/1adO4IBkHuA/maxresdefault.jpg", "thumbnail_width": 480, "thumbnail_height": 360}, "thumbnail": "data:image/jpeg;base64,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"}, "Type": "youtube", "Title": "Commuter", "locale": null, "documentId": "wfwr011g6kue07zrqh5xtf7a"}	{"url": {"type": "json", "customField": "plugin::oembed.oembed"}, "Type": {"enum": ["youtube", "mixcloud", "soundcloud", "vimeo", "spotify"], "type": "enumeration", "required": true}, "Title": {"type": "string"}, "locale": {"type": "string", "private": true, "visible": false, "writable": true, "configurable": false}, "localizations": {"type": "relation", "target": "api::media-link.media-link", "private": true, "visible": false, "relation": "oneToMany", "writable": false, "joinColumn": {"name": "document_id", "referencedTable": "media_links", "referencedColumn": "document_id"}, "configurable": false, "unstable_virtual": true}}	2026-03-11 15:27:59.55	1
148	api::episode.episode	rmcw3topbs76yo6d2er5zhhi	\N	draft	{"id": 8, "Title": "sadas", "locale": null, "showId": {"locale": null, "documentId": "vrumqvrc64fn3xkvoyn0c32w", "publishedAt": null}, "track_id": null, "documentId": "rmcw3topbs76yo6d2er5zhhi", "media_links": []}	{"Title": {"type": "string"}, "locale": {"type": "string", "private": true, "visible": false, "writable": true, "configurable": false}, "showId": {"type": "relation", "target": "api::show.show", "relation": "manyToOne", "inversedBy": "episodes"}, "track_id": {"type": "relation", "target": "api::track.track", "mappedBy": "episode_id", "relation": "oneToOne"}, "media_links": {"type": "relation", "target": "api::media-link.media-link", "relation": "oneToMany"}, "localizations": {"type": "relation", "target": "api::episode.episode", "private": true, "visible": false, "relation": "oneToMany", "writable": false, "joinColumn": {"name": "document_id", "referencedTable": "episodes", "referencedColumn": "document_id"}, "configurable": false, "unstable_virtual": true}}	2026-03-11 15:28:14.981	1
149	api::episode.episode	rmcw3topbs76yo6d2er5zhhi	\N	draft	{"id": 8, "Title": "sadas", "locale": null, "showId": {"locale": null, "documentId": "vrumqvrc64fn3xkvoyn0c32w", "publishedAt": null}, "track_id": null, "documentId": "rmcw3topbs76yo6d2er5zhhi", "media_links": [{"locale": null, "documentId": "wfwr011g6kue07zrqh5xtf7a", "publishedAt": "2026-03-11T14:27:58.730Z"}]}	{"Title": {"type": "string"}, "locale": {"type": "string", "private": true, "visible": false, "writable": true, "configurable": false}, "showId": {"type": "relation", "target": "api::show.show", "relation": "manyToOne", "inversedBy": "episodes"}, "track_id": {"type": "relation", "target": "api::track.track", "mappedBy": "episode_id", "relation": "oneToOne"}, "media_links": {"type": "relation", "target": "api::media-link.media-link", "relation": "oneToMany"}, "localizations": {"type": "relation", "target": "api::episode.episode", "private": true, "visible": false, "relation": "oneToMany", "writable": false, "joinColumn": {"name": "document_id", "referencedTable": "episodes", "referencedColumn": "document_id"}, "configurable": false, "unstable_virtual": true}}	2026-03-11 15:28:47.07	1
150	api::episode.episode	rmcw3topbs76yo6d2er5zhhi	\N	published	{"id": 8, "Title": "sadas", "locale": null, "showId": {"locale": null, "documentId": "vrumqvrc64fn3xkvoyn0c32w", "publishedAt": null}, "track_id": null, "documentId": "rmcw3topbs76yo6d2er5zhhi", "media_links": [{"locale": null, "documentId": "wfwr011g6kue07zrqh5xtf7a", "publishedAt": "2026-03-11T14:27:58.730Z"}]}	{"Title": {"type": "string"}, "locale": {"type": "string", "private": true, "visible": false, "writable": true, "configurable": false}, "showId": {"type": "relation", "target": "api::show.show", "relation": "manyToOne", "inversedBy": "episodes"}, "track_id": {"type": "relation", "target": "api::track.track", "mappedBy": "episode_id", "relation": "oneToOne"}, "media_links": {"type": "relation", "target": "api::media-link.media-link", "relation": "oneToMany"}, "localizations": {"type": "relation", "target": "api::episode.episode", "private": true, "visible": false, "relation": "oneToMany", "writable": false, "joinColumn": {"name": "document_id", "referencedTable": "episodes", "referencedColumn": "document_id"}, "configurable": false, "unstable_virtual": true}}	2026-03-11 15:29:14.219	1
\.


--
-- Data for Name: strapi_migrations; Type: TABLE DATA; Schema: strapi; Owner: strapi_user
--

COPY strapi.strapi_migrations (id, name, "time") FROM stdin;
1	create-supporter-role.js	2026-02-26 22:22:14.909
\.


--
-- Data for Name: strapi_migrations_internal; Type: TABLE DATA; Schema: strapi; Owner: strapi_user
--

COPY strapi.strapi_migrations_internal (id, name, "time") FROM stdin;
1	5.0.0-rename-identifiers-longer-than-max-length	2026-02-25 01:26:13.209
2	5.0.0-02-created-document-id	2026-02-25 01:26:15.417
3	5.0.0-03-created-locale	2026-02-25 01:26:17.594
4	5.0.0-04-created-published-at	2026-02-25 01:26:19.768
5	5.0.0-05-drop-slug-fields-index	2026-02-25 01:26:21.991
6	5.0.0-06-add-document-id-indexes	2026-02-25 01:26:24.132
7	core::5.0.0-discard-drafts	2026-02-25 01:26:26.309
8	content-releases::5.0.0-add-entry-document-id-to-release-actions	2026-02-25 17:00:00.054
\.


--
-- Data for Name: strapi_release_actions; Type: TABLE DATA; Schema: strapi; Owner: strapi_user
--

COPY strapi.strapi_release_actions (id, document_id, type, content_type, entry_document_id, locale, is_entry_valid, created_at, updated_at, published_at, created_by_id, updated_by_id) FROM stdin;
\.


--
-- Data for Name: strapi_release_actions_release_lnk; Type: TABLE DATA; Schema: strapi; Owner: strapi_user
--

COPY strapi.strapi_release_actions_release_lnk (id, release_action_id, release_id, release_action_ord) FROM stdin;
\.


--
-- Data for Name: strapi_releases; Type: TABLE DATA; Schema: strapi; Owner: strapi_user
--

COPY strapi.strapi_releases (id, document_id, name, released_at, scheduled_at, timezone, status, created_at, updated_at, published_at, created_by_id, updated_by_id, locale) FROM stdin;
\.


--
-- Data for Name: strapi_sessions; Type: TABLE DATA; Schema: strapi; Owner: strapi_user
--

COPY strapi.strapi_sessions (id, document_id, user_id, session_id, child_id, device_id, origin, expires_at, absolute_expires_at, status, type, created_at, updated_at, published_at, created_by_id, updated_by_id, locale) FROM stdin;
4	im50941hvyw8wm1g6phuc5vq	1	7ced7e3bb0ea694520a160335d0bd321	\N	971342fc-33ba-4c8a-bd95-95fddddf1ef3	admin	2026-02-25 19:20:28.385	2026-03-27 17:20:28.385	active	session	2026-02-25 17:20:28.385	2026-02-25 17:20:28.385	2026-02-25 17:20:28.387	\N	\N	\N
97	budcaharugqrywpuyks9rucx	1	eadc39a261abfad254bef1ee278ffd9a	cb5ebc2cd4a2fa78f6e9b3b0f1422285	af860ae7-33ef-4248-9425-62582390e19f	admin	2026-03-06 17:16:33.741	2026-04-05 16:16:33.741	rotated	session	2026-03-06 15:16:33.741	2026-03-06 15:46:48.613	2026-03-06 15:16:33.741	\N	\N	\N
80	v53tg2yr5u7bxa0r26vsqtmh	2	8e06dadd1588a6a50412149ae7a12efe	\N	e44c1814-9e44-4f33-bb74-a291ee69815a	admin	2026-03-05 00:03:07.604	2026-04-03 22:26:35.893	active	session	2026-03-04 22:03:07.605	2026-03-04 22:03:07.605	2026-03-04 22:03:07.606	\N	\N	\N
7	gs3udc5p6hhjdjnluym77bgm	1	8a492bed6784079c00c899a1862837ac	\N	971342fc-33ba-4c8a-bd95-95fddddf1ef3	admin	2026-02-26 16:52:14.411	2026-03-28 14:52:14.411	active	session	2026-02-26 14:52:14.412	2026-02-26 14:52:14.412	2026-02-26 14:52:14.415	\N	\N	\N
76	r7xwft7q4j0xx7cgykfdp8w4	2	28a5d59fead3929f2dcfdbc79c4c473a	8e06dadd1588a6a50412149ae7a12efe	e44c1814-9e44-4f33-bb74-a291ee69815a	admin	2026-03-04 23:26:35.893	2026-04-03 22:26:35.893	rotated	session	2026-03-04 21:26:35.893	2026-03-04 22:03:07.783	2026-03-04 21:26:35.894	\N	\N	\N
28	lyeperih25ptaljuxytpe58u	1	e9d652e01876d791c6eed08f3821f90c	c4b46ac7cb37a10ecea10b4ef703aada	971342fc-33ba-4c8a-bd95-95fddddf1ef3	admin	2026-03-01 01:49:26.142	2026-03-31 00:49:26.142	rotated	session	2026-02-28 23:49:26.143	2026-03-01 00:24:52.772	2026-02-28 23:49:26.145	\N	\N	\N
191	xcfdxlhlu1xz0ym7airrpk2e	1	49cd6ed141df6ec3861b177250aa2f12	\N	1dca8280-6426-497e-a660-e98a23a5d605	admin	2026-03-16 04:39:57.347	2026-04-15 03:39:57.347	active	session	2026-03-16 02:39:57.347	2026-03-16 02:39:57.347	2026-03-16 02:39:57.347	\N	\N	\N
32	fltu42k4gp3b8j4ju6xjb50b	1	311637ec97e5f4c4e7532b3574b32115	\N	971342fc-33ba-4c8a-bd95-95fddddf1ef3	admin	2026-03-01 02:55:04.875	2026-03-31 00:49:26.142	active	session	2026-03-01 00:55:04.876	2026-03-01 00:55:04.876	2026-03-01 00:55:04.882	\N	\N	\N
31	bs1yfrf5ldnz5rt5ea3k60om	1	c4b46ac7cb37a10ecea10b4ef703aada	311637ec97e5f4c4e7532b3574b32115	971342fc-33ba-4c8a-bd95-95fddddf1ef3	admin	2026-03-01 02:24:52.58	2026-03-31 00:49:26.142	rotated	session	2026-03-01 00:24:52.58	2026-03-01 00:55:05.073	2026-03-01 00:24:52.585	\N	\N	\N
12	qoys4d9wa04wgm0ap3uv7xkv	1	571a28151bef930fe599866bd1ed462b	\N	971342fc-33ba-4c8a-bd95-95fddddf1ef3	admin	2026-02-26 19:30:44.99	2026-03-28 17:30:44.99	active	session	2026-02-26 17:30:44.99	2026-02-26 17:30:44.99	2026-02-26 17:30:44.991	\N	\N	\N
187	k7l59aj50kd34h1ve42yiejf	1	ed7fa106db0988dffb685c1b3f9a22f3	9fc96ca7819a0c04cb5bee83d1fc2580	e5b4fa53-46d5-4b78-880d-a8fc81122dd4	admin	2026-03-16 02:37:00.871	2026-04-15 01:37:00.871	rotated	session	2026-03-16 00:37:00.871	2026-03-16 01:23:09.719	2026-03-16 00:37:00.877	\N	\N	\N
194	x656izwskvl1cjh04mwvvs6r	1	9d42dd3f89e362bc86def186c053eaec	\N	1dca8280-6426-497e-a660-e98a23a5d605	admin	2026-03-16 05:14:53.996	2026-04-15 04:14:53.996	active	session	2026-03-16 03:14:53.996	2026-03-16 03:14:53.996	2026-03-16 03:14:53.996	\N	\N	\N
14	nqss199ljmuen5zxku6d4ln8	1	4a5de4460b1d7921df500d26ad8794cc	bbf6ae208c65f797a8bec3d348ac2df6	971342fc-33ba-4c8a-bd95-95fddddf1ef3	admin	2026-02-26 23:23:40.416	2026-03-28 21:23:40.416	rotated	session	2026-02-26 21:23:40.416	2026-02-26 22:23:07.29	2026-02-26 21:23:40.418	\N	\N	\N
17	gwvcp151pc7lxuwsrj9vpz8t	1	bbf6ae208c65f797a8bec3d348ac2df6	d00ccae14f8a722cd8bdce43f858b40e	971342fc-33ba-4c8a-bd95-95fddddf1ef3	admin	2026-02-27 00:23:06.733	2026-03-28 21:23:40.416	rotated	session	2026-02-26 22:23:06.734	2026-02-26 23:10:39.741	2026-02-26 22:23:06.743	\N	\N	\N
35	hul0pcq4wavn65zm1jn5ljlo	1	4b0ee8782a3834d4dde56ca184498067	\N	971342fc-33ba-4c8a-bd95-95fddddf1ef3	admin	2026-03-01 22:15:54.119	2026-03-31 21:15:54.119	active	session	2026-03-01 20:15:54.119	2026-03-01 20:15:54.119	2026-03-01 20:15:54.121	\N	\N	\N
22	v08x90jctax8chlbmhrejg5d	1	3411ca827a3fd2a77bea7fe3d034c355	\N	971342fc-33ba-4c8a-bd95-95fddddf1ef3	admin	2026-02-27 01:49:59.693	2026-03-28 21:23:40.416	active	session	2026-02-26 23:49:59.694	2026-02-26 23:49:59.694	2026-02-26 23:49:59.698	\N	\N	\N
20	gepobuy2yr3vbhsl0memckeh	1	d00ccae14f8a722cd8bdce43f858b40e	3411ca827a3fd2a77bea7fe3d034c355	971342fc-33ba-4c8a-bd95-95fddddf1ef3	admin	2026-02-27 01:10:39.562	2026-03-28 21:23:40.416	rotated	session	2026-02-26 23:10:39.565	2026-02-26 23:49:59.875	2026-02-26 23:10:39.567	\N	\N	\N
103	a5kdf0y1n547vib018oq65s2	1	4b3e6e0daa30e5b64ac145c9663b6e76	\N	af860ae7-33ef-4248-9425-62582390e19f	admin	2026-03-06 18:59:07.769	2026-04-05 16:16:33.741	active	session	2026-03-06 16:59:07.769	2026-03-06 16:59:07.769	2026-03-06 16:59:07.77	\N	\N	\N
101	fy5judsjp27gwb060sev9rj6	1	c8493600d9042281f3a745d5722c1de3	4b3e6e0daa30e5b64ac145c9663b6e76	af860ae7-33ef-4248-9425-62582390e19f	admin	2026-03-06 18:22:52.165	2026-04-05 16:16:33.741	rotated	session	2026-03-06 16:22:52.165	2026-03-06 16:59:07.97	2026-03-06 16:22:52.166	\N	\N	\N
111	ivjlqor90d5loelsr31durt6	1	8100af2eb7db4329fe28276e69906a7c	fd8240c6656c4ed5dd94eb6c67e76262	5979ce67-80a6-4ac2-9d3b-d4dec013f632	admin	2026-03-07 00:14:03.065	2026-04-05 22:39:35.13	rotated	session	2026-03-06 22:14:03.065	2026-03-06 22:59:21.443	2026-03-06 22:14:03.068	\N	\N	\N
114	klqq7va3kwqs87ymwuqeisqc	1	fd8240c6656c4ed5dd94eb6c67e76262	c58a5ba69c7538f2ad75bdd1244be641	5979ce67-80a6-4ac2-9d3b-d4dec013f632	admin	2026-03-07 00:59:21.241	2026-04-05 22:39:35.13	rotated	session	2026-03-06 22:59:21.244	2026-03-06 23:38:44.937	2026-03-06 22:59:21.253	\N	\N	\N
120	csa6vjwm85iicenx7q5n4rrt	1	b2160a20fe2014207fb15d1c800d35d1	\N	5979ce67-80a6-4ac2-9d3b-d4dec013f632	admin	2026-03-07 02:53:14.414	2026-04-05 22:39:35.13	active	session	2026-03-07 00:53:14.415	2026-03-07 00:53:14.415	2026-03-07 00:53:14.418	\N	\N	\N
118	e4q0osdyxzd70uo8uiplpf30	1	4e45296832771272e3cecc3a10ab69c2	b2160a20fe2014207fb15d1c800d35d1	5979ce67-80a6-4ac2-9d3b-d4dec013f632	admin	2026-03-07 02:22:34.948	2026-04-05 22:39:35.13	rotated	session	2026-03-07 00:22:34.948	2026-03-07 00:53:14.615	2026-03-07 00:22:34.951	\N	\N	\N
124	gxwx04mckgimlrxwk0lr3jba	2	4c94bed20333ce72b02196bbd2999c22	\N	324f69ec-fa0a-4be9-b947-827eb2dde4c8	admin	2026-03-07 18:32:55.989	2026-04-06 17:32:55.989	active	session	2026-03-07 16:32:55.989	2026-03-07 16:32:55.989	2026-03-07 16:32:55.99	\N	\N	\N
138	h1qzxl7jdzyvvl5hkipxhw1i	1	18c4713689be3e161d3fec684b77812a	\N	971342fc-33ba-4c8a-bd95-95fddddf1ef3	admin	2026-03-10 12:46:36.468	2026-04-09 11:46:36.468	active	session	2026-03-10 10:46:36.47	2026-03-10 10:46:36.47	2026-03-10 10:46:36.483	\N	\N	\N
43	ge9u5526l382vfy1pqbl9eeu	1	13fa3e948decda92822cf5756aa36040	\N	971342fc-33ba-4c8a-bd95-95fddddf1ef3	admin	2026-03-02 23:59:46.234	2026-04-01 22:59:46.234	active	session	2026-03-02 21:59:46.234	2026-03-02 21:59:46.234	2026-03-02 21:59:46.238	\N	\N	\N
143	kee8acgglqejmo797pypkfec	1	b07352bd5298d9d92e7a2e2953adef42	\N	971342fc-33ba-4c8a-bd95-95fddddf1ef3	admin	2026-03-10 19:05:30.534	2026-04-09 17:34:00.59	active	session	2026-03-10 17:05:30.535	2026-03-10 17:05:30.535	2026-03-10 17:05:30.582	\N	\N	\N
141	lktszxmqdvkkl9mml5yokcqv	1	cab65af43fc096146407c7327c179841	b07352bd5298d9d92e7a2e2953adef42	971342fc-33ba-4c8a-bd95-95fddddf1ef3	admin	2026-03-10 18:34:00.59	2026-04-09 17:34:00.59	rotated	session	2026-03-10 16:34:00.592	2026-03-10 17:05:30.796	2026-03-10 16:34:00.619	\N	\N	\N
145	gzkfg77iidwef7kazdw8qg8p	1	47155cd262124322123532a3b437d355	\N	971342fc-33ba-4c8a-bd95-95fddddf1ef3	admin	2026-03-10 23:57:27.86	2026-04-09 22:57:27.86	active	session	2026-03-10 21:57:27.864	2026-03-10 21:57:27.864	2026-03-10 21:57:27.875	\N	\N	\N
47	yvtprjgqhbyholkkhd010we5	1	2388008efb540b61b6d014e2270dc2ba	\N	971342fc-33ba-4c8a-bd95-95fddddf1ef3	admin	2026-03-03 12:15:24.603	2026-04-02 11:15:24.603	active	session	2026-03-03 10:15:24.605	2026-03-03 10:15:24.605	2026-03-03 10:15:24.613	\N	\N	\N
48	v0lwaeo8xzxvcmwk1rpd1cdh	1	620e8af6d9decb81826862197be45713	\N	971342fc-33ba-4c8a-bd95-95fddddf1ef3	admin	2026-03-03 12:15:24.699	2026-04-02 11:15:24.699	active	session	2026-03-03 10:15:24.699	2026-03-03 10:15:24.699	2026-03-03 10:15:24.699	\N	\N	\N
152	wg1hsdku242fmptdvgx55o1c	1	9bc4ca300606e5a84f59f1ab927fc6fc	\N	e5b4fa53-46d5-4b78-880d-a8fc81122dd4	admin	2026-03-11 03:04:29.224	2026-04-10 01:31:34.514	active	session	2026-03-11 01:04:29.225	2026-03-11 01:04:29.225	2026-03-11 01:04:29.237	\N	\N	\N
154	i8zu9vgav65gmpfuvlmnf657	1	35eeee006663843a3923cb7aa657e7f1	7b05f397e02317e42e8efdaf734fe48b	e5b4fa53-46d5-4b78-880d-a8fc81122dd4	admin	2026-03-11 17:15:53.773	2026-04-10 16:15:53.773	rotated	session	2026-03-11 15:15:53.775	2026-03-11 15:49:02.82	2026-03-11 15:15:53.784	\N	\N	\N
156	snk0fxhaui7jmfjpri2yqrde	1	7730453575e34f541278a60bb878b1af	\N	971342fc-33ba-4c8a-bd95-95fddddf1ef3	admin	2026-03-11 18:10:04.428	2026-04-10 17:10:04.428	active	session	2026-03-11 16:10:04.429	2026-03-11 16:10:04.429	2026-03-11 16:10:04.435	\N	\N	\N
157	ynwg63aryggoyh33pgcs27ux	1	1b3b4749481056e1cab008ca7ef49e36	1ebe3389300be74dcb35d761b75af32e	971342fc-33ba-4c8a-bd95-95fddddf1ef3	admin	2026-03-11 18:10:04.439	2026-04-10 17:10:04.439	rotated	session	2026-03-11 16:10:04.439	2026-03-11 16:42:44.13	2026-03-11 16:10:04.44	\N	\N	\N
161	g297yd3a8474vfj6ne5599v4	1	624b382c540fb1ac84be2bd9963080cb	d5c39ee231952ba5d6339fe28c948b96	e5b4fa53-46d5-4b78-880d-a8fc81122dd4	admin	2026-03-11 19:02:18.105	2026-04-10 16:15:53.773	rotated	session	2026-03-11 17:02:18.105	2026-03-11 17:51:54.862	2026-03-11 17:02:18.108	\N	\N	\N
53	mzus8sc5lhgnpmyq6gxz48ir	2	5778e2a68bd79fdb2a44a42bd4e98062	\N	26d6a517-28b8-4ed3-a68a-547e917fc894	admin	2026-03-03 13:28:25.757	2026-04-02 11:55:56.75	active	session	2026-03-03 11:28:25.758	2026-03-03 11:28:25.758	2026-03-03 11:28:25.76	\N	\N	\N
50	ifo458ua8yiczb7xqd3tnq77	2	115c4fd7b9ba9ac95f4e2ade7205e402	5778e2a68bd79fdb2a44a42bd4e98062	26d6a517-28b8-4ed3-a68a-547e917fc894	admin	2026-03-03 12:55:56.75	2026-04-02 11:55:56.75	rotated	session	2026-03-03 10:55:56.75	2026-03-03 11:28:25.96	2026-03-03 10:55:56.751	\N	\N	\N
188	prjtc0dxuik7t9p8zv5z0vyw	1	9fc96ca7819a0c04cb5bee83d1fc2580	de5c6806375430733e3b3be4b08332f3	e5b4fa53-46d5-4b78-880d-a8fc81122dd4	admin	2026-03-16 03:23:09.502	2026-04-15 01:37:00.871	rotated	session	2026-03-16 01:23:09.503	2026-03-16 01:56:04.4	2026-03-16 01:23:09.509	\N	\N	\N
83	itdawlj5x6oyp2inrkmdamiv	2	a5d79875a7ef033bc1bc1db563c9bded	\N	e44c1814-9e44-4f33-bb74-a291ee69815a	admin	2026-03-05 16:38:58.435	2026-04-04 15:38:58.435	active	session	2026-03-05 14:38:58.435	2026-03-05 14:38:58.435	2026-03-05 14:38:58.435	\N	\N	\N
192	sany83g2drbvy7ow25diu3m7	1	3a2231f98464e0d850e0e205a071396c	\N	e5b4fa53-46d5-4b78-880d-a8fc81122dd4	admin	2026-03-16 04:50:13.409	2026-04-15 01:37:00.871	active	session	2026-03-16 02:50:13.41	2026-03-16 02:50:13.41	2026-03-16 02:50:13.419	\N	\N	\N
86	i4n7pnh8g1g34w1k1lck1n2j	1	67f15ec15f5a58948285f817a6f66b8c	9d56f52db2905eb6142f0de8df86cd49	1a3056ac-19b3-40a7-b73d-65c9ae2fe27c	admin	2026-03-05 17:29:48.09	2026-04-04 16:29:48.09	rotated	session	2026-03-05 15:29:48.09	2026-03-05 16:46:11.456	2026-03-05 15:29:48.091	\N	\N	\N
197	nxh3uaf1eqosez4bsi6ee8km	1	c8362577854bbb3b71194271f636ec62	\N	8a458593-6710-4d8f-9b6c-f0e37f1f51f9	admin	2026-03-16 06:24:48.955	2026-04-15 04:21:28.452	active	session	2026-03-16 04:24:48.956	2026-03-16 04:24:48.956	2026-03-16 04:24:48.961	\N	\N	\N
62	bfgim376s422x3dxxqzmgjly	2	36442ab76e238dd5af86d4df1671b2c5	\N	e5b4fa53-46d5-4b78-880d-a8fc81122dd4	admin	2026-03-04 02:45:19.892	2026-04-03 01:45:19.892	active	session	2026-03-04 00:45:19.892	2026-03-04 00:45:19.892	2026-03-04 00:45:19.893	\N	\N	\N
92	zltwwwjseyd9ggya9mv26c8t	1	46838bd4bb085ce34f53a27e8a0da26d	\N	1a3056ac-19b3-40a7-b73d-65c9ae2fe27c	admin	2026-03-05 19:42:54.841	2026-04-04 16:29:48.09	active	session	2026-03-05 17:42:54.842	2026-03-05 17:42:54.842	2026-03-05 17:42:54.845	\N	\N	\N
88	z3hmwkf1ekjw4t49act3gvio	1	9d56f52db2905eb6142f0de8df86cd49	46838bd4bb085ce34f53a27e8a0da26d	1a3056ac-19b3-40a7-b73d-65c9ae2fe27c	admin	2026-03-05 18:46:11.301	2026-04-04 16:29:48.09	rotated	session	2026-03-05 16:46:11.302	2026-03-05 17:42:54.983	2026-03-05 16:46:11.309	\N	\N	\N
195	r41ildjdeu0boc7a9kc1yeox	1	bfe755e71af70e96308168ce95cce6e8	c8362577854bbb3b71194271f636ec62	8a458593-6710-4d8f-9b6c-f0e37f1f51f9	admin	2026-03-16 05:21:28.452	2026-04-15 04:21:28.452	rotated	session	2026-03-16 03:21:28.452	2026-03-16 04:24:49.159	2026-03-16 03:21:28.454	\N	\N	\N
65	fyhhrae6er7rocerrormrwwi	2	9033c3a9928d13d5e7ac87f59453d02f	\N	4a6394cd-51d3-420c-8acb-32ecc465b773	admin	2026-03-04 22:25:38.281	2026-04-03 21:25:38.281	active	session	2026-03-04 20:25:38.281	2026-03-04 20:25:38.281	2026-03-04 20:25:38.282	\N	\N	\N
199	yphcguuyrql53ztmfll8t6pi	1	57a5146c9f018e9dc7b05ddd1dbd6920	\N	1dca8280-6426-497e-a660-e98a23a5d605	admin	2026-03-16 06:34:18.64	2026-04-15 05:34:18.64	active	session	2026-03-16 04:34:18.64	2026-03-16 04:34:18.64	2026-03-16 04:34:18.64	\N	\N	\N
100	fdrwhey2t6mmyhq0t0mvlre4	1	cb5ebc2cd4a2fa78f6e9b3b0f1422285	c8493600d9042281f3a745d5722c1de3	af860ae7-33ef-4248-9425-62582390e19f	admin	2026-03-06 17:46:48.436	2026-04-05 16:16:33.741	rotated	session	2026-03-06 15:46:48.436	2026-03-06 16:22:52.371	2026-03-06 15:46:48.438	\N	\N	\N
115	iq1p23m1lghvtyb3kzqb2ja5	1	c58a5ba69c7538f2ad75bdd1244be641	4e45296832771272e3cecc3a10ab69c2	5979ce67-80a6-4ac2-9d3b-d4dec013f632	admin	2026-03-07 01:38:44.746	2026-04-05 22:39:35.13	rotated	session	2026-03-06 23:38:44.747	2026-03-07 00:22:35.132	2026-03-06 23:38:44.748	\N	\N	\N
106	ww6x4wfk6bdll91nss372s1y	1	29c05578f486d866d071d4bc75312313	\N	5eb55481-b55c-45b1-b8c8-240cfc7b623c	admin	2026-03-06 19:41:34.659	2026-04-05 18:41:34.659	active	session	2026-03-06 17:41:34.659	2026-03-06 17:41:34.659	2026-03-06 17:41:34.66	\N	\N	\N
108	e4goxqns7c946s2o643o717s	1	f7a806f757f509258109e102f61433d8	8100af2eb7db4329fe28276e69906a7c	5979ce67-80a6-4ac2-9d3b-d4dec013f632	admin	2026-03-06 23:39:35.13	2026-04-05 22:39:35.13	rotated	session	2026-03-06 21:39:35.13	2026-03-06 22:14:03.26	2026-03-06 21:39:35.13	\N	\N	\N
151	bo9iu7t4atekshqftyo12pq3	1	93e646f5b60be2e71f4728eb6b1339a2	9bc4ca300606e5a84f59f1ab927fc6fc	e5b4fa53-46d5-4b78-880d-a8fc81122dd4	admin	2026-03-11 02:31:34.514	2026-04-10 01:31:34.514	rotated	session	2026-03-11 00:31:34.515	2026-03-11 01:04:29.461	2026-03-11 00:31:34.516	\N	\N	\N
125	w0g0n9dgqg8vdfqbg8npofjw	1	8c449698b8004d67b9fbb90eb908e74a	\N	1fe0a885-c127-402a-8a72-8ef32cf1adbe	admin	2026-03-07 18:39:30.635	2026-04-06 17:39:30.635	active	session	2026-03-07 16:39:30.636	2026-03-07 16:39:30.636	2026-03-07 16:39:30.638	\N	\N	\N
137	njdaxxh6nug24qa8ob43kyge	1	5548ce343f9d6b4b44998de774eecd34	\N	e5b4fa53-46d5-4b78-880d-a8fc81122dd4	admin	2026-03-10 02:45:05.732	2026-04-09 01:45:05.732	active	session	2026-03-10 00:45:05.732	2026-03-10 00:45:05.732	2026-03-10 00:45:05.735	\N	\N	\N
139	l21fhq7dpijxdrg3v94kgc7w	1	91d8c3ab310d9b91f15c0097df17e22e	\N	971342fc-33ba-4c8a-bd95-95fddddf1ef3	admin	2026-03-10 12:46:36.633	2026-04-09 11:46:36.633	active	session	2026-03-10 10:46:36.633	2026-03-10 10:46:36.633	2026-03-10 10:46:36.642	\N	\N	\N
140	eepwvpwmm4kqbscz5h4r9riz	1	a8d35cd2f74472bec482b0bcaafa9b4d	\N	971342fc-33ba-4c8a-bd95-95fddddf1ef3	admin	2026-03-10 12:46:36.651	2026-04-09 11:46:36.651	active	session	2026-03-10 10:46:36.651	2026-03-10 10:46:36.651	2026-03-10 10:46:36.655	\N	\N	\N
144	w3ar0fnydq0uq8eys2picyn4	1	5c6269ed2c93888167681bfdd7b0327a	\N	e5b4fa53-46d5-4b78-880d-a8fc81122dd4	admin	2026-03-10 19:41:33.227	2026-04-09 18:41:33.227	active	session	2026-03-10 17:41:33.228	2026-03-10 17:41:33.228	2026-03-10 17:41:33.264	\N	\N	\N
155	wdzpr62eq4p058in3swgpt8u	1	7b05f397e02317e42e8efdaf734fe48b	0faba6f14fde62f38cb3724c66c474df	e5b4fa53-46d5-4b78-880d-a8fc81122dd4	admin	2026-03-11 17:49:02.623	2026-04-10 16:15:53.773	rotated	session	2026-03-11 15:49:02.625	2026-03-11 16:30:55.463	2026-03-11 15:49:02.635	\N	\N	\N
159	z5v2oc2vivo7hkvvh7o76gty	1	0faba6f14fde62f38cb3724c66c474df	624b382c540fb1ac84be2bd9963080cb	e5b4fa53-46d5-4b78-880d-a8fc81122dd4	admin	2026-03-11 18:30:55.306	2026-04-10 16:15:53.773	rotated	session	2026-03-11 16:30:55.307	2026-03-11 17:02:18.264	2026-03-11 16:30:55.31	\N	\N	\N
162	zadxbx6yt2djerxa55csnhmp	1	0aba6909b4983a2a0627a0324f69a80e	\N	971342fc-33ba-4c8a-bd95-95fddddf1ef3	admin	2026-03-11 19:19:13.447	2026-04-10 17:10:04.439	active	session	2026-03-11 17:19:13.451	2026-03-11 17:19:13.451	2026-03-11 17:19:13.453	\N	\N	\N
160	tk9swj6aex8maqueupzhoj4w	1	1ebe3389300be74dcb35d761b75af32e	0aba6909b4983a2a0627a0324f69a80e	971342fc-33ba-4c8a-bd95-95fddddf1ef3	admin	2026-03-11 18:42:43.976	2026-04-10 17:10:04.439	rotated	session	2026-03-11 16:42:43.977	2026-03-11 17:19:13.606	2026-03-11 16:42:43.977	\N	\N	\N
163	kbpq8v7b8m28yv9tmrhysfn2	1	d5c39ee231952ba5d6339fe28c948b96	\N	e5b4fa53-46d5-4b78-880d-a8fc81122dd4	admin	2026-03-11 19:51:54.461	2026-04-10 16:15:53.773	active	session	2026-03-11 17:51:54.465	2026-03-11 17:51:54.465	2026-03-11 17:51:54.483	\N	\N	\N
166	a6caphwhtpyqddkxyzmotjjo	1	c590e2d4b9dfabc3507e00cf52a40054	942dd2138d8f13ddb44c3dc36b08869f	e5b4fa53-46d5-4b78-880d-a8fc81122dd4	admin	2026-03-12 16:59:31.2	2026-04-11 15:59:31.2	rotated	session	2026-03-12 14:59:31.201	2026-03-12 15:49:36.773	2026-03-12 14:59:31.208	\N	\N	\N
167	asc999xbnst7i4esje58rg76	1	942dd2138d8f13ddb44c3dc36b08869f	f515b90a0791f5f5c6717aef32942aea	e5b4fa53-46d5-4b78-880d-a8fc81122dd4	admin	2026-03-12 17:49:36.571	2026-04-11 15:59:31.2	rotated	session	2026-03-12 15:49:36.571	2026-03-12 16:20:21.163	2026-03-12 15:49:36.579	\N	\N	\N
169	wg2b86022r0xe4wisxt57128	1	f515b90a0791f5f5c6717aef32942aea	aa8ed1971b71a80f16abcfe9d052905b	e5b4fa53-46d5-4b78-880d-a8fc81122dd4	admin	2026-03-12 18:20:20.977	2026-04-11 15:59:31.2	rotated	session	2026-03-12 16:20:20.979	2026-03-12 17:03:35.222	2026-03-12 16:20:20.985	\N	\N	\N
172	ptsvmzkf3nzvry21crogyusg	1	208d660edc3bb2a3ffa8ebd8d3d27d88	\N	e5b4fa53-46d5-4b78-880d-a8fc81122dd4	admin	2026-03-12 19:38:11.16	2026-04-11 15:59:31.2	active	session	2026-03-12 17:38:11.162	2026-03-12 17:38:11.162	2026-03-12 17:38:11.168	\N	\N	\N
171	kiayib6ht55my7fqmoml66v7	1	aa8ed1971b71a80f16abcfe9d052905b	208d660edc3bb2a3ffa8ebd8d3d27d88	e5b4fa53-46d5-4b78-880d-a8fc81122dd4	admin	2026-03-12 19:03:35.009	2026-04-11 15:59:31.2	rotated	session	2026-03-12 17:03:35.009	2026-03-12 17:38:11.381	2026-03-12 17:03:35.011	\N	\N	\N
189	cephj07i51zhxm34q56u0r7f	1	de5c6806375430733e3b3be4b08332f3	3a2231f98464e0d850e0e205a071396c	e5b4fa53-46d5-4b78-880d-a8fc81122dd4	admin	2026-03-16 03:56:04.202	2026-04-15 01:37:00.871	rotated	session	2026-03-16 01:56:04.203	2026-03-16 02:50:13.629	2026-03-16 01:56:04.204	\N	\N	\N
193	ideb87iz0bkpnw9727l5ztpf	1	95a259b830fe7a527ffa57156d27d1a8	\N	1dca8280-6426-497e-a660-e98a23a5d605	admin	2026-03-16 05:01:02.101	2026-04-15 04:01:02.101	active	session	2026-03-16 03:01:02.101	2026-03-16 03:01:02.101	2026-03-16 03:01:02.101	\N	\N	\N
198	n8gj9h56f2mknb2wzr5jti9k	1	f0d5bee7ef211b619675a65e2b04c5e6	\N	1dca8280-6426-497e-a660-e98a23a5d605	admin	2026-03-16 06:30:22.694	2026-04-15 05:12:04.23	active	session	2026-03-16 04:30:22.695	2026-03-16 04:30:22.695	2026-03-16 04:30:22.695	\N	\N	\N
196	l04lfk84ocg8v7eqlkjr0flh	1	6e618b997fe06da1364d2cb8c712e605	f0d5bee7ef211b619675a65e2b04c5e6	1dca8280-6426-497e-a660-e98a23a5d605	admin	2026-03-16 06:12:04.23	2026-04-15 05:12:04.23	rotated	session	2026-03-16 04:12:04.23	2026-03-16 04:30:22.85	2026-03-16 04:12:04.231	\N	\N	\N
\.


--
-- Data for Name: strapi_transfer_token_permissions; Type: TABLE DATA; Schema: strapi; Owner: strapi_user
--

COPY strapi.strapi_transfer_token_permissions (id, document_id, action, created_at, updated_at, published_at, created_by_id, updated_by_id, locale) FROM stdin;
\.


--
-- Data for Name: strapi_transfer_token_permissions_token_lnk; Type: TABLE DATA; Schema: strapi; Owner: strapi_user
--

COPY strapi.strapi_transfer_token_permissions_token_lnk (id, transfer_token_permission_id, transfer_token_id, transfer_token_permission_ord) FROM stdin;
\.


--
-- Data for Name: strapi_transfer_tokens; Type: TABLE DATA; Schema: strapi; Owner: strapi_user
--

COPY strapi.strapi_transfer_tokens (id, document_id, name, description, access_key, last_used_at, expires_at, lifespan, created_at, updated_at, published_at, created_by_id, updated_by_id, locale) FROM stdin;
\.


--
-- Data for Name: strapi_webhooks; Type: TABLE DATA; Schema: strapi; Owner: strapi_user
--

COPY strapi.strapi_webhooks (id, name, url, headers, events, enabled) FROM stdin;
\.


--
-- Data for Name: strapi_workflows; Type: TABLE DATA; Schema: strapi; Owner: strapi_user
--

COPY strapi.strapi_workflows (id, document_id, name, content_types, created_at, updated_at, published_at, created_by_id, updated_by_id, locale) FROM stdin;
\.


--
-- Data for Name: strapi_workflows_stage_required_to_publish_lnk; Type: TABLE DATA; Schema: strapi; Owner: strapi_user
--

COPY strapi.strapi_workflows_stage_required_to_publish_lnk (id, workflow_id, workflow_stage_id) FROM stdin;
\.


--
-- Data for Name: strapi_workflows_stages; Type: TABLE DATA; Schema: strapi; Owner: strapi_user
--

COPY strapi.strapi_workflows_stages (id, document_id, name, color, created_at, updated_at, published_at, created_by_id, updated_by_id, locale) FROM stdin;
\.


--
-- Data for Name: strapi_workflows_stages_permissions_lnk; Type: TABLE DATA; Schema: strapi; Owner: strapi_user
--

COPY strapi.strapi_workflows_stages_permissions_lnk (id, workflow_stage_id, permission_id, permission_ord) FROM stdin;
\.


--
-- Data for Name: strapi_workflows_stages_workflow_lnk; Type: TABLE DATA; Schema: strapi; Owner: strapi_user
--

COPY strapi.strapi_workflows_stages_workflow_lnk (id, workflow_stage_id, workflow_id, workflow_stage_ord) FROM stdin;
\.


--
-- Data for Name: subscriptions; Type: TABLE DATA; Schema: strapi; Owner: strapi_user
--

COPY strapi.subscriptions (id, document_id, supporter_status, price, period_start, period_end, stripe_subscription_id, stripe_customer_id, cancel_at_period_end, created_at, updated_at, published_at, created_by_id, updated_by_id, locale) FROM stdin;
29	u67on7ah13dmbgqu2t9ruw2g	ACTIVE	10	2026-03-12 16:26:25	2026-04-12 17:26:25	sub_1TAB83E4nyeJkaR14H2SOu68	cus_U8S1uXiPOdTEw6	f	2026-03-12 16:26:30.124	2026-03-12 16:26:30.124	2026-03-12 16:26:29.954	\N	\N	\N
28	iy80q137ekczid8exh8uwu9z	ACTIVE	10	2026-03-10 23:45:15	2026-04-11 00:45:15	sub_1T9Z1dE4nyeJkaR1jedHQpHM	cus_U7oehTbLSXnRnO	f	2026-03-10 23:45:20.283	2026-03-10 23:49:00.029	2026-03-10 23:48:59.853	\N	\N	\N
24	t1sjeqbtbrhplbrxurpvosxl	ACTIVE	10	2026-03-02 22:42:19	2026-04-02 23:42:19	sub_1T6eELE4nyeJkaR1zs5Tv4WZ	cus_U4npYJDz7kqbKp	t	2026-03-02 22:42:24.201	2026-03-11 15:08:26.215	2026-03-11 15:08:26.026	\N	\N	\N
\.


--
-- Data for Name: subscriptions_user_id_lnk; Type: TABLE DATA; Schema: strapi; Owner: strapi_user
--

COPY strapi.subscriptions_user_id_lnk (id, subscription_id, user_id) FROM stdin;
26	24	29
39	28	36
43	29	39
\.


--
-- Data for Name: tags; Type: TABLE DATA; Schema: strapi; Owner: strapi_user
--

COPY strapi.tags (id, document_id, name, created_at, updated_at, published_at, created_by_id, updated_by_id, locale) FROM stdin;
2	jhc1w6tw09wz2u8ue2gupc50	Deep House	2026-03-02 22:30:04.478	2026-03-02 22:30:04.478	2026-03-02 22:30:05.281	1	1	\N
4	l2qzcpdymf06unkjg56fnjlp	Rock	2026-03-02 22:51:12.761	2026-03-02 22:51:12.761	2026-03-02 22:51:13.383	1	1	\N
6	vc3efigz7wwfbd4ttfhf0wmu	News	2026-03-06 15:50:05.42	2026-03-06 15:50:05.42	2026-03-06 15:50:05.968	2	2	\N
\.


--
-- Data for Name: tracklist_items; Type: TABLE DATA; Schema: strapi; Owner: strapi_user
--

COPY strapi.tracklist_items (id, document_id, "order", title, artist, album, player, source, started, stopped, play_time, created_at, updated_at, published_at, created_by_id, updated_by_id, locale) FROM stdin;
89	ha9qqi17gcer6goeewgnl4we	9	Test Song	Test Artist	Unknown Album	1	Player 1 USB	2026-03-12 21:00:00	2026-03-12 21:01:05	65	2026-03-13 14:55:25.271	2026-03-13 14:55:25.271	2026-03-13 14:55:25.186	2	\N	\N
90	lqvjpko8gm08aca5yr1g4lmg	10	Test Song	Test Artist	Unknown Album	1	Player 1 USB	2026-03-12 21:00:00	2026-03-12 21:01:05	65	2026-03-13 14:56:55.95	2026-03-13 14:56:55.95	2026-03-13 14:56:55.873	2	\N	\N
80	kexk0hfeu3tv5z3cmnddf6vg	5	Strobe Avenue (Original Mix)	Helios Drive	Afterhours Vol.1	1	Player 1 USB	2026-02-12 17:51:05	2026-02-12 17:51:58	52	2026-03-07 17:29:18.85	2026-03-07 17:29:19.287	2026-03-07 17:29:18.801	2	2	\N
83	q4o1cluzdqf0o1j36g097o9j	8	Wavefile_Dayjob	Client_03	Wavefile_Dayjob	2	Player 1 USB	2026-02-12 17:53:23	2026-02-12 17:53:44	21	2026-03-07 17:29:20.631	2026-03-07 17:29:21.006	2026-03-07 17:29:20.584	2	2	\N
\.


--
-- Data for Name: tracklist_items_track_id_lnk; Type: TABLE DATA; Schema: strapi; Owner: strapi_user
--

COPY strapi.tracklist_items_track_id_lnk (id, tracklist_item_id, track_id, tracklist_item_ord) FROM stdin;
77	80	35	8
80	83	35	11
\.


--
-- Data for Name: tracks; Type: TABLE DATA; Schema: strapi; Owner: strapi_user
--

COPY strapi.tracks (id, document_id, title, created_at, updated_at, published_at, created_by_id, updated_by_id, locale) FROM stdin;
35	maypgveb5b1ydsszno7fv8lp	001 episode - tracklist	2026-03-07 17:28:20.391	2026-03-07 17:29:15.456	2026-03-07 17:29:14.892	2	2	\N
40	nlg6hva2m5cvj4s2p07wauo0	002 episode - tracklist	2026-03-13 12:42:24.325	2026-03-13 12:42:24.325	2026-03-13 12:42:23.993	2	2	\N
\.


--
-- Data for Name: tracks_episode_id_lnk; Type: TABLE DATA; Schema: strapi; Owner: strapi_user
--

COPY strapi.tracks_episode_id_lnk (id, track_id, episode_id) FROM stdin;
34	35	5
42	40	13
50	35	21
51	40	22
\.


--
-- Data for Name: up_permissions; Type: TABLE DATA; Schema: strapi; Owner: strapi_user
--

COPY strapi.up_permissions (id, document_id, action, created_at, updated_at, published_at, created_by_id, updated_by_id, locale) FROM stdin;
1	fjryv8lw091plab0rqackafy	plugin::users-permissions.auth.logout	2026-02-25 01:26:46.177	2026-02-25 01:26:46.177	2026-02-25 01:26:46.178	\N	\N	\N
2	yi3670l2ch2n5f7vsnvd5ewn	plugin::users-permissions.auth.changePassword	2026-02-25 01:26:46.177	2026-02-25 01:26:46.177	2026-02-25 01:26:46.18	\N	\N	\N
3	ggmsf9cw66v22uuncjwo1g8q	plugin::users-permissions.user.me	2026-02-25 01:26:46.177	2026-02-25 01:26:46.177	2026-02-25 01:26:46.179	\N	\N	\N
4	tv458h7gyfjgwqqo16dj4jyr	plugin::users-permissions.auth.callback	2026-02-25 01:26:46.457	2026-02-25 01:26:46.457	2026-02-25 01:26:46.457	\N	\N	\N
5	c09hh14dtqty0em0i8p5pzoi	plugin::users-permissions.auth.forgotPassword	2026-02-25 01:26:46.457	2026-02-25 01:26:46.457	2026-02-25 01:26:46.458	\N	\N	\N
6	gcp9ovp63cqdsev72mbc1una	plugin::users-permissions.auth.connect	2026-02-25 01:26:46.457	2026-02-25 01:26:46.457	2026-02-25 01:26:46.457	\N	\N	\N
7	f9dbswsp4e0nihho1wc4omb4	plugin::users-permissions.auth.emailConfirmation	2026-02-25 01:26:46.457	2026-02-25 01:26:46.457	2026-02-25 01:26:46.458	\N	\N	\N
8	je06zggqei7t7hpufmv9aj4n	plugin::users-permissions.auth.register	2026-02-25 01:26:46.457	2026-02-25 01:26:46.457	2026-02-25 01:26:46.458	\N	\N	\N
9	e0cwhe6n5en0feiz700wbbxa	plugin::users-permissions.auth.sendEmailConfirmation	2026-02-25 01:26:46.457	2026-02-25 01:26:46.457	2026-02-25 01:26:46.458	\N	\N	\N
10	aj0me6ndv35xp91piqeeb0i2	plugin::users-permissions.auth.resetPassword	2026-02-25 01:26:46.457	2026-02-25 01:26:46.457	2026-02-25 01:26:46.458	\N	\N	\N
11	zkqqh7fgllawzizxtu5tp1vy	plugin::users-permissions.auth.refresh	2026-02-25 01:26:46.457	2026-02-25 01:26:46.457	2026-02-25 01:26:46.459	\N	\N	\N
34	i5min91s2mamfjpdojz1s1sg	api::billing.stripe-webhook.handle	2026-02-27 00:10:14.205	2026-02-27 00:10:14.205	2026-02-27 00:10:14.205	\N	\N	\N
36	dye5hqei00dgpay9ua6ez0se	api::donation.donation.findOne	2026-02-28 23:02:40.849	2026-02-28 23:02:40.849	2026-02-28 23:02:40.851	\N	\N	\N
42	wxijl72o01t41w2i1lmhveh4	api::donation.donation.findOne	2026-02-28 23:07:01.288	2026-02-28 23:07:01.288	2026-02-28 23:07:01.288	\N	\N	\N
43	vq2a1xxeoajror71uozb6ift	api::billing.billing.createDonationCheckoutSession	2026-02-28 23:47:48.797	2026-02-28 23:47:48.797	2026-02-28 23:47:48.799	\N	\N	\N
44	krzkkl35qmz9g7mjz0a6qj4b	api::donation.donation.find	2026-02-28 23:47:48.797	2026-02-28 23:47:48.797	2026-02-28 23:47:48.8	\N	\N	\N
45	tkw36od5tzol06jqcju6haol	api::billing.billing.createSubscriptionCheckoutSession	2026-02-28 23:48:31.742	2026-02-28 23:48:31.742	2026-02-28 23:48:31.743	\N	\N	\N
46	a2iyg8fr4mpg4uvvpgowuylr	api::billing.billing.createDonationCheckoutSession	2026-02-28 23:48:31.742	2026-02-28 23:48:31.742	2026-02-28 23:48:31.743	\N	\N	\N
53	xfgp85buolzx7nhwrlvatvpv	api::subscription.subscription.find	2026-02-28 23:51:20.978	2026-02-28 23:51:20.978	2026-02-28 23:51:20.983	\N	\N	\N
60	ov53mwla81opay7l0by99da7	plugin::users-permissions.auth.changePassword	2026-02-28 23:51:20.978	2026-02-28 23:51:20.978	2026-02-28 23:51:20.988	\N	\N	\N
61	o02ic98oetcs1b1x9xiyuhg8	plugin::users-permissions.auth.logout	2026-02-28 23:51:20.978	2026-02-28 23:51:20.978	2026-02-28 23:51:20.988	\N	\N	\N
62	ektnrjf9roz0dqriggjkgjli	plugin::users-permissions.role.find	2026-02-28 23:51:20.978	2026-02-28 23:51:20.978	2026-02-28 23:51:20.988	\N	\N	\N
63	soizn7tfnc68y6irm66jgv0a	plugin::users-permissions.user.me	2026-02-28 23:51:38.385	2026-02-28 23:51:38.385	2026-02-28 23:51:38.385	\N	\N	\N
64	h6cnvwayr26x8rt61jilg0xv	api::donation.donation.find	2026-03-10 22:06:42.042	2026-03-10 22:06:42.042	2026-03-10 22:06:42.043	\N	\N	\N
81	kbvmuaw3avrjz6x2rryu2md0	api::tracklist-item.tracklist-item.find	2026-03-16 01:43:47.531	2026-03-16 04:33:47.557	2026-03-16 01:43:47.532	\N	\N	\N
54	mju4s1r5ftbzsl8lnjti98u7	api::tag.tag.find	2026-02-28 23:51:20.978	2026-03-16 04:33:48.858	2026-02-28 23:51:20.984	\N	\N	\N
49	z4cdk2049y8f0um3w4uu0em9	api::show.show.find	2026-02-28 23:51:20.978	2026-03-16 04:33:47.992	2026-02-28 23:51:20.98	\N	\N	\N
59	lsc20hw39alvak80fehv3kgh	api::tracklist-item.tracklist-item.findOne	2026-02-28 23:51:20.978	2026-03-16 04:33:50.399	2026-02-28 23:51:20.988	\N	\N	\N
47	ik9rel6gb3j3weovk6aebxxx	api::episode.episode.find	2026-02-28 23:51:20.978	2026-03-16 04:33:48.428	2026-02-28 23:51:20.979	\N	\N	\N
38	s0wyxllykl21fqy7hyhzph45	api::show.show.find	2026-02-28 23:02:40.849	2026-03-16 04:33:45.354	2026-02-28 23:02:40.853	\N	\N	\N
69	sjrcftx5cbcpalp3r9saskxg	api::episode.episode.find	2026-03-12 16:31:11.665	2026-03-12 16:31:11.665	2026-03-12 16:31:11.666	\N	\N	\N
70	fkb6aer94w3y15jbg2erxlsi	api::episode.episode.findOne	2026-03-12 16:31:11.665	2026-03-12 16:31:11.665	2026-03-12 16:31:11.666	\N	\N	\N
71	l7vi72ctquvbfmsdaui49gxq	api::media-link.media-link.find	2026-03-12 16:31:11.665	2026-03-12 16:31:11.665	2026-03-12 16:31:11.667	\N	\N	\N
72	jzj04vh70gxubd6wwhc9m2s7	api::media-link.media-link.findOne	2026-03-12 16:31:11.665	2026-03-12 16:31:11.665	2026-03-12 16:31:11.667	\N	\N	\N
73	x7tl9220xcumk8z77imnz3oz	api::show.show.find	2026-03-12 16:31:11.665	2026-03-12 16:31:11.665	2026-03-12 16:31:11.667	\N	\N	\N
74	kotkjyor08tzetbyahmqedpb	api::show.show.findOne	2026-03-12 16:31:11.665	2026-03-12 16:31:11.665	2026-03-12 16:31:11.668	\N	\N	\N
75	x2f2pciqky62khxirhvh2s0a	api::tag.tag.find	2026-03-12 16:31:11.665	2026-03-12 16:31:11.665	2026-03-12 16:31:11.668	\N	\N	\N
76	l6mw21cud1gu13lht73pu43t	api::tag.tag.findOne	2026-03-12 16:31:11.665	2026-03-12 16:31:11.665	2026-03-12 16:31:11.668	\N	\N	\N
65	n1nhz6ulbhcgs0vbycuthfxp	api::show.show.findOne	2026-03-12 16:23:03.783	2026-03-16 04:33:45.57	2026-03-12 16:23:03.859	\N	\N	\N
66	xgaac6x9thhfrdgu1fxwu1s9	api::episode.episode.findOne	2026-03-12 16:23:04.871	2026-03-16 04:33:46.008	2026-03-12 16:23:04.872	\N	\N	\N
67	ofzg4n1zq0bhuqfyrts46wwz	api::tag.tag.find	2026-03-12 16:23:05.133	2026-03-16 04:33:46.231	2026-03-12 16:23:05.134	\N	\N	\N
68	mtjei32978jzg0crfzz041ai	api::tag.tag.findOne	2026-03-12 16:23:05.371	2026-03-16 04:33:46.458	2026-03-12 16:23:05.372	\N	\N	\N
48	lur6fvm95ofavd5hc31syt43	api::episode.episode.findOne	2026-02-28 23:51:20.978	2026-03-16 04:33:48.642	2026-02-28 23:51:20.98	\N	\N	\N
55	dye7v7wuez6gwk7gt3tux1m5	api::tag.tag.findOne	2026-02-28 23:51:20.978	2026-03-16 04:33:49.072	2026-02-28 23:51:20.984	\N	\N	\N
83	rautqmr58u6mb6egrl446qez	api::media-link.media-link.find	2026-03-16 01:43:49.7	2026-03-16 04:33:49.297	2026-03-16 01:43:49.7	\N	\N	\N
84	qx8lk76cr149r26s2znzpdob	api::media-link.media-link.findOne	2026-03-16 01:43:50	2026-03-16 04:33:49.515	2026-03-16 01:43:50	\N	\N	\N
56	q0myhelaks605977b2icoo6a	api::track.track.find	2026-02-28 23:51:20.978	2026-03-16 04:33:49.744	2026-02-28 23:51:20.987	\N	\N	\N
57	h0ogvovfn1ztwgemcbii9y2h	api::track.track.findOne	2026-02-28 23:51:20.978	2026-03-16 04:33:49.964	2026-02-28 23:51:20.987	\N	\N	\N
58	pe5v5suj149opv1vjs73ip2i	api::tracklist-item.tracklist-item.find	2026-02-28 23:51:20.978	2026-03-16 04:33:50.182	2026-02-28 23:51:20.987	\N	\N	\N
77	bgk0vja5ywxhxqde09i22tfx	api::media-link.media-link.find	2026-03-12 16:39:13.619	2026-03-16 04:33:46.677	2026-03-12 16:39:13.62	\N	\N	\N
78	ey0e751trrvwfna4rkauxizz	api::media-link.media-link.findOne	2026-03-12 16:39:13.886	2026-03-16 04:33:46.903	2026-03-12 16:39:13.887	\N	\N	\N
79	trfwl75yg22iczohfbze26hn	api::track.track.find	2026-03-16 01:43:46.883	2026-03-16 04:33:47.122	2026-03-16 01:43:46.884	\N	\N	\N
80	ejpscu4qetq00edtcayx2dv1	api::track.track.findOne	2026-03-16 01:43:47.216	2026-03-16 04:33:47.338	2026-03-16 01:43:47.216	\N	\N	\N
37	jztiqbn2sk9dhxcr7pyti0nr	api::episode.episode.find	2026-02-28 23:02:40.849	2026-03-16 04:33:45.792	2026-02-28 23:02:40.852	\N	\N	\N
82	zw0lnsi2i566kqywlq4qhy4h	api::tracklist-item.tracklist-item.findOne	2026-03-16 01:43:47.836	2026-03-16 04:33:47.775	2026-03-16 01:43:47.837	\N	\N	\N
50	s5r9czm6nzhwqzzqv41fvk0t	api::show.show.findOne	2026-02-28 23:51:20.978	2026-03-16 04:33:48.208	2026-02-28 23:51:20.98	\N	\N	\N
\.


--
-- Data for Name: up_permissions_role_lnk; Type: TABLE DATA; Schema: strapi; Owner: strapi_user
--

COPY strapi.up_permissions_role_lnk (id, permission_id, role_id, permission_ord) FROM stdin;
1	1	1	1
3	3	1	1
4	4	2	1
6	6	2	1
2	2	1	1
5	5	2	1
7	10	2	1
8	8	2	1
9	11	2	1
10	7	2	1
11	9	2	1
36	36	1	2
37	37	1	3
38	38	1	3
42	42	2	2
43	44	5	1
44	43	5	1
45	45	1	5
46	46	1	6
47	47	5	2
48	48	5	2
49	49	5	3
50	50	5	3
53	53	5	5
54	54	5	5
55	55	5	6
56	56	5	6
57	57	5	7
58	58	5	7
59	59	5	8
60	60	5	8
61	61	5	9
62	62	5	9
63	63	5	10
64	64	1	7
65	65	1	8
66	66	1	9
67	67	1	10
68	68	1	11
69	69	2	3
70	70	2	3
71	71	2	4
72	72	2	4
73	73	2	5
74	74	2	5
75	75	2	6
76	76	2	6
77	77	1	12
78	78	1	13
79	79	1	14
80	80	1	15
81	81	1	16
82	82	1	17
83	83	5	11
84	84	5	12
\.


--
-- Data for Name: up_roles; Type: TABLE DATA; Schema: strapi; Owner: strapi_user
--

COPY strapi.up_roles (id, document_id, name, description, type, created_at, updated_at, published_at, created_by_id, updated_by_id, locale) FROM stdin;
5	wijlx5bn7nyenoaoa7quqp3u	Supporter	Supporter role assigned for auth users made subscriptions to give them access to tracklist perks.	supporter	2026-02-27 00:12:07.244	2026-02-28 23:51:38.184	2026-02-27 00:12:07.245	\N	\N	\N
1	usj6gmqwvftq9la78y053q74	Authenticated	Default role given to authenticated user.	authenticated	2026-02-25 01:26:45.731	2026-03-10 22:06:41.843	2026-02-25 01:26:45.732	\N	\N	\N
2	li1ijv0yc6oufd9dggf0b33j	Public	Default role given to unauthenticated user.	public	2026-02-25 01:26:45.916	2026-03-12 16:31:11.497	2026-02-25 01:26:45.917	\N	\N	\N
\.


--
-- Data for Name: up_users; Type: TABLE DATA; Schema: strapi; Owner: strapi_user
--

COPY strapi.up_users (id, document_id, username, email, provider, password, reset_password_token, confirmation_token, confirmed, blocked, created_at, updated_at, published_at, created_by_id, updated_by_id, locale, first_name, last_name, phone_number, user_status) FROM stdin;
33	gnke4x6p7knk24azgg6cgjt2	Said.khalaf	said.khalaf@example.com	local	$2a$10$g3X6brlV2gYTSHvC7noFL.UatJ9qZ974I5qF2xXwCCFR.2Khdjjfy	\N	\N	t	f	2026-03-10 17:23:13.334	2026-03-10 17:23:13.334	2026-03-10 17:23:13.358	\N	\N	\N	Said	Khalaf	+32465695753	inactive
35	cxuo2i8llv1u03ocv4l06xn4	said.khalaf	said.khalaf1998@student.kdg.be	local	$2a$10$6CQUDCu3G9lYqjInfxcMcO.fSa/dKqQp8E0LE79eL5gRwJUy1DeAi	\N	\N	t	f	2026-03-10 17:43:50.235	2026-03-10 17:43:50.235	2026-03-10 17:43:50.238	\N	\N	\N	Said	Khalaf	+32465695753	inactive
36	qpiou0b57ixge38l62qpjcuo	saif002	saif@example.com	local	$2a$10$YuC6Djm1c4/ELYdYDhzAc.WSVavZze5oSMGWYBDerJYAUIWQpJOt.	\N	\N	t	f	2026-03-10 22:38:06.912	2026-03-10 23:49:00.613	2026-03-10 23:49:00.515	\N	1	\N	Saif	Qudaih	+32465358794	inactive
37	wzs4n6pejbuid44sajo5770h	omarhammad97	omarhammad767@gmail.com	local	$2a$10$MdWBwRvC4mrr91ujGvGQQenM9NLokifgX8PaaAjK9Eok17YgjuLW6	\N	\N	t	f	2026-03-11 17:40:07.196	2026-03-11 17:40:07.196	2026-03-11 17:40:07.197	\N	\N	\N	Omar	Hammad	+32465358794	inactive
38	ggnz87q79pqj1alg7pped3mt	saifomar	saifomar@example.com	local	$2a$10$wDkYE5CkBUXZ5sy5EhQmUeN0yH9BqJwCEfG6aA7tUybLxWCJ6qITq	\N	\N	t	f	2026-03-11 17:42:47.606	2026-03-11 17:42:47.606	2026-03-11 17:42:47.606	\N	\N	\N	Omar 	Saif	+32465358794	inactive
39	daqrvtbue41o94bqylkz8qa2	saifQudaih	saif2002@example.com	local	$2a$10$LUwZBhhEJaHZ19rmSojBCOQkVgHqDsisICo7WhgAcamRQVYYsYuNy	\N	\N	t	f	2026-03-12 16:08:54.563	2026-03-12 16:26:30.604	2026-03-12 16:26:30.53	\N	\N	\N	Saif	Qudaih	+32465695753	inactive
40	ul10385v0ajhfb3o38zg95hu	Hashem	hashem@gmail.com	local	$2a$10$//Ub0D3BNNwtOn4s3ZD2.es55OMw2arel5bwAlpgNZSgm5R5fFBFK	\N	\N	t	f	2026-03-16 02:03:14.205	2026-03-16 02:03:14.205	2026-03-16 02:03:14.206	\N	\N	\N	Hashem	Khalaf	+32465695753	inactive
29	inae0djnkesna7go3dyv4xg2	omarhammad	omar@example.com	local	$2a$10$jFKj7WktdG432z6gm3v0/.shvX9M83H9Idj0EYKcmNpE22XJ74W7W	\N	\N	t	f	2026-03-02 22:41:25.581	2026-03-16 03:15:40.387	2026-03-16 03:15:40.125	\N	1	\N	Omarrr	Hammaddd	+32465358794	\N
\.


--
-- Data for Name: up_users_role_lnk; Type: TABLE DATA; Schema: strapi; Owner: strapi_user
--

COPY strapi.up_users_role_lnk (id, user_id, role_id, user_ord) FROM stdin;
64	29	5	1
87	36	5	2
73	33	1	1
75	35	1	2
91	37	1	3
92	38	1	4
94	39	5	3
95	40	1	5
\.


--
-- Data for Name: upload_folders; Type: TABLE DATA; Schema: strapi; Owner: strapi_user
--

COPY strapi.upload_folders (id, document_id, name, path_id, path, created_at, updated_at, published_at, created_by_id, updated_by_id, locale) FROM stdin;
\.


--
-- Data for Name: upload_folders_parent_lnk; Type: TABLE DATA; Schema: strapi; Owner: strapi_user
--

COPY strapi.upload_folders_parent_lnk (id, folder_id, inv_folder_id, folder_ord) FROM stdin;
\.


--
-- Name: admin_permissions_id_seq; Type: SEQUENCE SET; Schema: strapi; Owner: strapi_user
--

SELECT pg_catalog.setval('strapi.admin_permissions_id_seq', 1256, true);


--
-- Name: admin_permissions_role_lnk_id_seq; Type: SEQUENCE SET; Schema: strapi; Owner: strapi_user
--

SELECT pg_catalog.setval('strapi.admin_permissions_role_lnk_id_seq', 1256, true);


--
-- Name: admin_roles_id_seq; Type: SEQUENCE SET; Schema: strapi; Owner: strapi_user
--

SELECT pg_catalog.setval('strapi.admin_roles_id_seq', 4, true);


--
-- Name: admin_users_id_seq; Type: SEQUENCE SET; Schema: strapi; Owner: strapi_user
--

SELECT pg_catalog.setval('strapi.admin_users_id_seq', 3, true);


--
-- Name: admin_users_roles_lnk_id_seq; Type: SEQUENCE SET; Schema: strapi; Owner: strapi_user
--

SELECT pg_catalog.setval('strapi.admin_users_roles_lnk_id_seq', 10, true);


--
-- Name: donations_id_seq; Type: SEQUENCE SET; Schema: strapi; Owner: strapi_user
--

SELECT pg_catalog.setval('strapi.donations_id_seq', 22, true);


--
-- Name: donations_user_id_lnk_id_seq; Type: SEQUENCE SET; Schema: strapi; Owner: strapi_user
--

SELECT pg_catalog.setval('strapi.donations_user_id_lnk_id_seq', 22, true);


--
-- Name: episodes_id_seq; Type: SEQUENCE SET; Schema: strapi; Owner: strapi_user
--

SELECT pg_catalog.setval('strapi.episodes_id_seq', 22, true);


--
-- Name: episodes_show_id_lnk_id_seq; Type: SEQUENCE SET; Schema: strapi; Owner: strapi_user
--

SELECT pg_catalog.setval('strapi.episodes_show_id_lnk_id_seq', 29, true);


--
-- Name: files_folder_lnk_id_seq; Type: SEQUENCE SET; Schema: strapi; Owner: strapi_user
--

SELECT pg_catalog.setval('strapi.files_folder_lnk_id_seq', 1, false);


--
-- Name: files_id_seq; Type: SEQUENCE SET; Schema: strapi; Owner: strapi_user
--

SELECT pg_catalog.setval('strapi.files_id_seq', 13, true);


--
-- Name: files_related_mph_id_seq; Type: SEQUENCE SET; Schema: strapi; Owner: strapi_user
--

SELECT pg_catalog.setval('strapi.files_related_mph_id_seq', 97, true);


--
-- Name: i18n_locale_id_seq; Type: SEQUENCE SET; Schema: strapi; Owner: strapi_user
--

SELECT pg_catalog.setval('strapi.i18n_locale_id_seq', 1, true);


--
-- Name: media_links_episode_lnk_id_seq; Type: SEQUENCE SET; Schema: strapi; Owner: strapi_user
--

SELECT pg_catalog.setval('strapi.media_links_episode_lnk_id_seq', 6, true);


--
-- Name: media_links_id_seq; Type: SEQUENCE SET; Schema: strapi; Owner: strapi_user
--

SELECT pg_catalog.setval('strapi.media_links_id_seq', 3, true);


--
-- Name: shows_id_seq; Type: SEQUENCE SET; Schema: strapi; Owner: strapi_user
--

SELECT pg_catalog.setval('strapi.shows_id_seq', 12, true);


--
-- Name: shows_tags_lnk_id_seq; Type: SEQUENCE SET; Schema: strapi; Owner: strapi_user
--

SELECT pg_catalog.setval('strapi.shows_tags_lnk_id_seq', 11, true);


--
-- Name: strapi_ai_localization_jobs_id_seq; Type: SEQUENCE SET; Schema: strapi; Owner: strapi_user
--

SELECT pg_catalog.setval('strapi.strapi_ai_localization_jobs_id_seq', 1, false);


--
-- Name: strapi_ai_metadata_jobs_id_seq; Type: SEQUENCE SET; Schema: strapi; Owner: strapi_user
--

SELECT pg_catalog.setval('strapi.strapi_ai_metadata_jobs_id_seq', 1, false);


--
-- Name: strapi_api_token_permissions_id_seq; Type: SEQUENCE SET; Schema: strapi; Owner: strapi_user
--

SELECT pg_catalog.setval('strapi.strapi_api_token_permissions_id_seq', 12, true);


--
-- Name: strapi_api_token_permissions_token_lnk_id_seq; Type: SEQUENCE SET; Schema: strapi; Owner: strapi_user
--

SELECT pg_catalog.setval('strapi.strapi_api_token_permissions_token_lnk_id_seq', 12, true);


--
-- Name: strapi_api_tokens_id_seq; Type: SEQUENCE SET; Schema: strapi; Owner: strapi_user
--

SELECT pg_catalog.setval('strapi.strapi_api_tokens_id_seq', 3, true);


--
-- Name: strapi_audit_logs_id_seq; Type: SEQUENCE SET; Schema: strapi; Owner: strapi_user
--

SELECT pg_catalog.setval('strapi.strapi_audit_logs_id_seq', 1, false);


--
-- Name: strapi_audit_logs_user_lnk_id_seq; Type: SEQUENCE SET; Schema: strapi; Owner: strapi_user
--

SELECT pg_catalog.setval('strapi.strapi_audit_logs_user_lnk_id_seq', 1, false);


--
-- Name: strapi_core_store_settings_id_seq; Type: SEQUENCE SET; Schema: strapi; Owner: strapi_user
--

SELECT pg_catalog.setval('strapi.strapi_core_store_settings_id_seq', 118, true);


--
-- Name: strapi_database_schema_id_seq; Type: SEQUENCE SET; Schema: strapi; Owner: strapi_user
--

SELECT pg_catalog.setval('strapi.strapi_database_schema_id_seq', 157, true);


--
-- Name: strapi_history_versions_id_seq; Type: SEQUENCE SET; Schema: strapi; Owner: strapi_user
--

SELECT pg_catalog.setval('strapi.strapi_history_versions_id_seq', 154, true);


--
-- Name: strapi_migrations_id_seq; Type: SEQUENCE SET; Schema: strapi; Owner: strapi_user
--

SELECT pg_catalog.setval('strapi.strapi_migrations_id_seq', 1, true);


--
-- Name: strapi_migrations_internal_id_seq; Type: SEQUENCE SET; Schema: strapi; Owner: strapi_user
--

SELECT pg_catalog.setval('strapi.strapi_migrations_internal_id_seq', 8, true);


--
-- Name: strapi_release_actions_id_seq; Type: SEQUENCE SET; Schema: strapi; Owner: strapi_user
--

SELECT pg_catalog.setval('strapi.strapi_release_actions_id_seq', 1, false);


--
-- Name: strapi_release_actions_release_lnk_id_seq; Type: SEQUENCE SET; Schema: strapi; Owner: strapi_user
--

SELECT pg_catalog.setval('strapi.strapi_release_actions_release_lnk_id_seq', 1, false);


--
-- Name: strapi_releases_id_seq; Type: SEQUENCE SET; Schema: strapi; Owner: strapi_user
--

SELECT pg_catalog.setval('strapi.strapi_releases_id_seq', 1, false);


--
-- Name: strapi_sessions_id_seq; Type: SEQUENCE SET; Schema: strapi; Owner: strapi_user
--

SELECT pg_catalog.setval('strapi.strapi_sessions_id_seq', 199, true);


--
-- Name: strapi_transfer_token_permissions_id_seq; Type: SEQUENCE SET; Schema: strapi; Owner: strapi_user
--

SELECT pg_catalog.setval('strapi.strapi_transfer_token_permissions_id_seq', 1, false);


--
-- Name: strapi_transfer_token_permissions_token_lnk_id_seq; Type: SEQUENCE SET; Schema: strapi; Owner: strapi_user
--

SELECT pg_catalog.setval('strapi.strapi_transfer_token_permissions_token_lnk_id_seq', 1, false);


--
-- Name: strapi_transfer_tokens_id_seq; Type: SEQUENCE SET; Schema: strapi; Owner: strapi_user
--

SELECT pg_catalog.setval('strapi.strapi_transfer_tokens_id_seq', 1, false);


--
-- Name: strapi_webhooks_id_seq; Type: SEQUENCE SET; Schema: strapi; Owner: strapi_user
--

SELECT pg_catalog.setval('strapi.strapi_webhooks_id_seq', 1, false);


--
-- Name: strapi_workflows_id_seq; Type: SEQUENCE SET; Schema: strapi; Owner: strapi_user
--

SELECT pg_catalog.setval('strapi.strapi_workflows_id_seq', 1, false);


--
-- Name: strapi_workflows_stage_required_to_publish_lnk_id_seq; Type: SEQUENCE SET; Schema: strapi; Owner: strapi_user
--

SELECT pg_catalog.setval('strapi.strapi_workflows_stage_required_to_publish_lnk_id_seq', 1, false);


--
-- Name: strapi_workflows_stages_id_seq; Type: SEQUENCE SET; Schema: strapi; Owner: strapi_user
--

SELECT pg_catalog.setval('strapi.strapi_workflows_stages_id_seq', 1, false);


--
-- Name: strapi_workflows_stages_permissions_lnk_id_seq; Type: SEQUENCE SET; Schema: strapi; Owner: strapi_user
--

SELECT pg_catalog.setval('strapi.strapi_workflows_stages_permissions_lnk_id_seq', 1, false);


--
-- Name: strapi_workflows_stages_workflow_lnk_id_seq; Type: SEQUENCE SET; Schema: strapi; Owner: strapi_user
--

SELECT pg_catalog.setval('strapi.strapi_workflows_stages_workflow_lnk_id_seq', 1, false);


--
-- Name: subscriptions_id_seq; Type: SEQUENCE SET; Schema: strapi; Owner: strapi_user
--

SELECT pg_catalog.setval('strapi.subscriptions_id_seq', 29, true);


--
-- Name: subscriptions_user_id_lnk_id_seq; Type: SEQUENCE SET; Schema: strapi; Owner: strapi_user
--

SELECT pg_catalog.setval('strapi.subscriptions_user_id_lnk_id_seq', 43, true);


--
-- Name: tags_id_seq; Type: SEQUENCE SET; Schema: strapi; Owner: strapi_user
--

SELECT pg_catalog.setval('strapi.tags_id_seq', 12, true);


--
-- Name: tracklist_items_id_seq; Type: SEQUENCE SET; Schema: strapi; Owner: strapi_user
--

SELECT pg_catalog.setval('strapi.tracklist_items_id_seq', 90, true);


--
-- Name: tracklist_items_track_id_lnk_id_seq; Type: SEQUENCE SET; Schema: strapi; Owner: strapi_user
--

SELECT pg_catalog.setval('strapi.tracklist_items_track_id_lnk_id_seq', 85, true);


--
-- Name: tracks_episode_id_lnk_id_seq; Type: SEQUENCE SET; Schema: strapi; Owner: strapi_user
--

SELECT pg_catalog.setval('strapi.tracks_episode_id_lnk_id_seq', 51, true);


--
-- Name: tracks_id_seq; Type: SEQUENCE SET; Schema: strapi; Owner: strapi_user
--

SELECT pg_catalog.setval('strapi.tracks_id_seq', 40, true);


--
-- Name: up_permissions_id_seq; Type: SEQUENCE SET; Schema: strapi; Owner: strapi_user
--

SELECT pg_catalog.setval('strapi.up_permissions_id_seq', 87, true);


--
-- Name: up_permissions_role_lnk_id_seq; Type: SEQUENCE SET; Schema: strapi; Owner: strapi_user
--

SELECT pg_catalog.setval('strapi.up_permissions_role_lnk_id_seq', 87, true);


--
-- Name: up_roles_id_seq; Type: SEQUENCE SET; Schema: strapi; Owner: strapi_user
--

SELECT pg_catalog.setval('strapi.up_roles_id_seq', 5, true);


--
-- Name: up_users_id_seq; Type: SEQUENCE SET; Schema: strapi; Owner: strapi_user
--

SELECT pg_catalog.setval('strapi.up_users_id_seq', 40, true);


--
-- Name: up_users_role_lnk_id_seq; Type: SEQUENCE SET; Schema: strapi; Owner: strapi_user
--

SELECT pg_catalog.setval('strapi.up_users_role_lnk_id_seq', 95, true);


--
-- Name: upload_folders_id_seq; Type: SEQUENCE SET; Schema: strapi; Owner: strapi_user
--

SELECT pg_catalog.setval('strapi.upload_folders_id_seq', 1, false);


--
-- Name: upload_folders_parent_lnk_id_seq; Type: SEQUENCE SET; Schema: strapi; Owner: strapi_user
--

SELECT pg_catalog.setval('strapi.upload_folders_parent_lnk_id_seq', 1, false);


--
-- Name: admin_permissions admin_permissions_pkey; Type: CONSTRAINT; Schema: strapi; Owner: strapi_user
--

ALTER TABLE ONLY strapi.admin_permissions
    ADD CONSTRAINT admin_permissions_pkey PRIMARY KEY (id);


--
-- Name: admin_permissions_role_lnk admin_permissions_role_lnk_pkey; Type: CONSTRAINT; Schema: strapi; Owner: strapi_user
--

ALTER TABLE ONLY strapi.admin_permissions_role_lnk
    ADD CONSTRAINT admin_permissions_role_lnk_pkey PRIMARY KEY (id);


--
-- Name: admin_permissions_role_lnk admin_permissions_role_lnk_uq; Type: CONSTRAINT; Schema: strapi; Owner: strapi_user
--

ALTER TABLE ONLY strapi.admin_permissions_role_lnk
    ADD CONSTRAINT admin_permissions_role_lnk_uq UNIQUE (permission_id, role_id);


--
-- Name: admin_roles admin_roles_pkey; Type: CONSTRAINT; Schema: strapi; Owner: strapi_user
--

ALTER TABLE ONLY strapi.admin_roles
    ADD CONSTRAINT admin_roles_pkey PRIMARY KEY (id);


--
-- Name: admin_users admin_users_pkey; Type: CONSTRAINT; Schema: strapi; Owner: strapi_user
--

ALTER TABLE ONLY strapi.admin_users
    ADD CONSTRAINT admin_users_pkey PRIMARY KEY (id);


--
-- Name: admin_users_roles_lnk admin_users_roles_lnk_pkey; Type: CONSTRAINT; Schema: strapi; Owner: strapi_user
--

ALTER TABLE ONLY strapi.admin_users_roles_lnk
    ADD CONSTRAINT admin_users_roles_lnk_pkey PRIMARY KEY (id);


--
-- Name: admin_users_roles_lnk admin_users_roles_lnk_uq; Type: CONSTRAINT; Schema: strapi; Owner: strapi_user
--

ALTER TABLE ONLY strapi.admin_users_roles_lnk
    ADD CONSTRAINT admin_users_roles_lnk_uq UNIQUE (user_id, role_id);


--
-- Name: donations donations_pkey; Type: CONSTRAINT; Schema: strapi; Owner: strapi_user
--

ALTER TABLE ONLY strapi.donations
    ADD CONSTRAINT donations_pkey PRIMARY KEY (id);


--
-- Name: donations_user_id_lnk donations_user_id_lnk_pkey; Type: CONSTRAINT; Schema: strapi; Owner: strapi_user
--

ALTER TABLE ONLY strapi.donations_user_id_lnk
    ADD CONSTRAINT donations_user_id_lnk_pkey PRIMARY KEY (id);


--
-- Name: donations_user_id_lnk donations_user_id_lnk_uq; Type: CONSTRAINT; Schema: strapi; Owner: strapi_user
--

ALTER TABLE ONLY strapi.donations_user_id_lnk
    ADD CONSTRAINT donations_user_id_lnk_uq UNIQUE (donation_id, user_id);


--
-- Name: episodes episodes_pkey; Type: CONSTRAINT; Schema: strapi; Owner: strapi_user
--

ALTER TABLE ONLY strapi.episodes
    ADD CONSTRAINT episodes_pkey PRIMARY KEY (id);


--
-- Name: episodes_show_id_lnk episodes_show_id_lnk_pkey; Type: CONSTRAINT; Schema: strapi; Owner: strapi_user
--

ALTER TABLE ONLY strapi.episodes_show_id_lnk
    ADD CONSTRAINT episodes_show_id_lnk_pkey PRIMARY KEY (id);


--
-- Name: episodes_show_id_lnk episodes_show_id_lnk_uq; Type: CONSTRAINT; Schema: strapi; Owner: strapi_user
--

ALTER TABLE ONLY strapi.episodes_show_id_lnk
    ADD CONSTRAINT episodes_show_id_lnk_uq UNIQUE (episode_id, show_id);


--
-- Name: files_folder_lnk files_folder_lnk_pkey; Type: CONSTRAINT; Schema: strapi; Owner: strapi_user
--

ALTER TABLE ONLY strapi.files_folder_lnk
    ADD CONSTRAINT files_folder_lnk_pkey PRIMARY KEY (id);


--
-- Name: files_folder_lnk files_folder_lnk_uq; Type: CONSTRAINT; Schema: strapi; Owner: strapi_user
--

ALTER TABLE ONLY strapi.files_folder_lnk
    ADD CONSTRAINT files_folder_lnk_uq UNIQUE (file_id, folder_id);


--
-- Name: files files_pkey; Type: CONSTRAINT; Schema: strapi; Owner: strapi_user
--

ALTER TABLE ONLY strapi.files
    ADD CONSTRAINT files_pkey PRIMARY KEY (id);


--
-- Name: files_related_mph files_related_mph_pkey; Type: CONSTRAINT; Schema: strapi; Owner: strapi_user
--

ALTER TABLE ONLY strapi.files_related_mph
    ADD CONSTRAINT files_related_mph_pkey PRIMARY KEY (id);


--
-- Name: i18n_locale i18n_locale_pkey; Type: CONSTRAINT; Schema: strapi; Owner: strapi_user
--

ALTER TABLE ONLY strapi.i18n_locale
    ADD CONSTRAINT i18n_locale_pkey PRIMARY KEY (id);


--
-- Name: media_links_episode_lnk media_links_episode_lnk_pkey; Type: CONSTRAINT; Schema: strapi; Owner: strapi_user
--

ALTER TABLE ONLY strapi.media_links_episode_lnk
    ADD CONSTRAINT media_links_episode_lnk_pkey PRIMARY KEY (id);


--
-- Name: media_links_episode_lnk media_links_episode_lnk_uq; Type: CONSTRAINT; Schema: strapi; Owner: strapi_user
--

ALTER TABLE ONLY strapi.media_links_episode_lnk
    ADD CONSTRAINT media_links_episode_lnk_uq UNIQUE (media_link_id, episode_id);


--
-- Name: media_links media_links_pkey; Type: CONSTRAINT; Schema: strapi; Owner: strapi_user
--

ALTER TABLE ONLY strapi.media_links
    ADD CONSTRAINT media_links_pkey PRIMARY KEY (id);


--
-- Name: shows shows_pkey; Type: CONSTRAINT; Schema: strapi; Owner: strapi_user
--

ALTER TABLE ONLY strapi.shows
    ADD CONSTRAINT shows_pkey PRIMARY KEY (id);


--
-- Name: shows_tags_lnk shows_tags_lnk_pkey; Type: CONSTRAINT; Schema: strapi; Owner: strapi_user
--

ALTER TABLE ONLY strapi.shows_tags_lnk
    ADD CONSTRAINT shows_tags_lnk_pkey PRIMARY KEY (id);


--
-- Name: shows_tags_lnk shows_tags_lnk_uq; Type: CONSTRAINT; Schema: strapi; Owner: strapi_user
--

ALTER TABLE ONLY strapi.shows_tags_lnk
    ADD CONSTRAINT shows_tags_lnk_uq UNIQUE (show_id, tag_id);


--
-- Name: strapi_ai_localization_jobs strapi_ai_localization_jobs_pkey; Type: CONSTRAINT; Schema: strapi; Owner: strapi_user
--

ALTER TABLE ONLY strapi.strapi_ai_localization_jobs
    ADD CONSTRAINT strapi_ai_localization_jobs_pkey PRIMARY KEY (id);


--
-- Name: strapi_ai_metadata_jobs strapi_ai_metadata_jobs_pkey; Type: CONSTRAINT; Schema: strapi; Owner: strapi_user
--

ALTER TABLE ONLY strapi.strapi_ai_metadata_jobs
    ADD CONSTRAINT strapi_ai_metadata_jobs_pkey PRIMARY KEY (id);


--
-- Name: strapi_api_token_permissions strapi_api_token_permissions_pkey; Type: CONSTRAINT; Schema: strapi; Owner: strapi_user
--

ALTER TABLE ONLY strapi.strapi_api_token_permissions
    ADD CONSTRAINT strapi_api_token_permissions_pkey PRIMARY KEY (id);


--
-- Name: strapi_api_token_permissions_token_lnk strapi_api_token_permissions_token_lnk_pkey; Type: CONSTRAINT; Schema: strapi; Owner: strapi_user
--

ALTER TABLE ONLY strapi.strapi_api_token_permissions_token_lnk
    ADD CONSTRAINT strapi_api_token_permissions_token_lnk_pkey PRIMARY KEY (id);


--
-- Name: strapi_api_token_permissions_token_lnk strapi_api_token_permissions_token_lnk_uq; Type: CONSTRAINT; Schema: strapi; Owner: strapi_user
--

ALTER TABLE ONLY strapi.strapi_api_token_permissions_token_lnk
    ADD CONSTRAINT strapi_api_token_permissions_token_lnk_uq UNIQUE (api_token_permission_id, api_token_id);


--
-- Name: strapi_api_tokens strapi_api_tokens_pkey; Type: CONSTRAINT; Schema: strapi; Owner: strapi_user
--

ALTER TABLE ONLY strapi.strapi_api_tokens
    ADD CONSTRAINT strapi_api_tokens_pkey PRIMARY KEY (id);


--
-- Name: strapi_audit_logs strapi_audit_logs_pkey; Type: CONSTRAINT; Schema: strapi; Owner: strapi_user
--

ALTER TABLE ONLY strapi.strapi_audit_logs
    ADD CONSTRAINT strapi_audit_logs_pkey PRIMARY KEY (id);


--
-- Name: strapi_audit_logs_user_lnk strapi_audit_logs_user_lnk_pkey; Type: CONSTRAINT; Schema: strapi; Owner: strapi_user
--

ALTER TABLE ONLY strapi.strapi_audit_logs_user_lnk
    ADD CONSTRAINT strapi_audit_logs_user_lnk_pkey PRIMARY KEY (id);


--
-- Name: strapi_audit_logs_user_lnk strapi_audit_logs_user_lnk_uq; Type: CONSTRAINT; Schema: strapi; Owner: strapi_user
--

ALTER TABLE ONLY strapi.strapi_audit_logs_user_lnk
    ADD CONSTRAINT strapi_audit_logs_user_lnk_uq UNIQUE (audit_log_id, user_id);


--
-- Name: strapi_core_store_settings strapi_core_store_settings_pkey; Type: CONSTRAINT; Schema: strapi; Owner: strapi_user
--

ALTER TABLE ONLY strapi.strapi_core_store_settings
    ADD CONSTRAINT strapi_core_store_settings_pkey PRIMARY KEY (id);


--
-- Name: strapi_database_schema strapi_database_schema_pkey; Type: CONSTRAINT; Schema: strapi; Owner: strapi_user
--

ALTER TABLE ONLY strapi.strapi_database_schema
    ADD CONSTRAINT strapi_database_schema_pkey PRIMARY KEY (id);


--
-- Name: strapi_history_versions strapi_history_versions_pkey; Type: CONSTRAINT; Schema: strapi; Owner: strapi_user
--

ALTER TABLE ONLY strapi.strapi_history_versions
    ADD CONSTRAINT strapi_history_versions_pkey PRIMARY KEY (id);


--
-- Name: strapi_migrations_internal strapi_migrations_internal_pkey; Type: CONSTRAINT; Schema: strapi; Owner: strapi_user
--

ALTER TABLE ONLY strapi.strapi_migrations_internal
    ADD CONSTRAINT strapi_migrations_internal_pkey PRIMARY KEY (id);


--
-- Name: strapi_migrations strapi_migrations_pkey; Type: CONSTRAINT; Schema: strapi; Owner: strapi_user
--

ALTER TABLE ONLY strapi.strapi_migrations
    ADD CONSTRAINT strapi_migrations_pkey PRIMARY KEY (id);


--
-- Name: strapi_release_actions strapi_release_actions_pkey; Type: CONSTRAINT; Schema: strapi; Owner: strapi_user
--

ALTER TABLE ONLY strapi.strapi_release_actions
    ADD CONSTRAINT strapi_release_actions_pkey PRIMARY KEY (id);


--
-- Name: strapi_release_actions_release_lnk strapi_release_actions_release_lnk_pkey; Type: CONSTRAINT; Schema: strapi; Owner: strapi_user
--

ALTER TABLE ONLY strapi.strapi_release_actions_release_lnk
    ADD CONSTRAINT strapi_release_actions_release_lnk_pkey PRIMARY KEY (id);


--
-- Name: strapi_release_actions_release_lnk strapi_release_actions_release_lnk_uq; Type: CONSTRAINT; Schema: strapi; Owner: strapi_user
--

ALTER TABLE ONLY strapi.strapi_release_actions_release_lnk
    ADD CONSTRAINT strapi_release_actions_release_lnk_uq UNIQUE (release_action_id, release_id);


--
-- Name: strapi_releases strapi_releases_pkey; Type: CONSTRAINT; Schema: strapi; Owner: strapi_user
--

ALTER TABLE ONLY strapi.strapi_releases
    ADD CONSTRAINT strapi_releases_pkey PRIMARY KEY (id);


--
-- Name: strapi_sessions strapi_sessions_pkey; Type: CONSTRAINT; Schema: strapi; Owner: strapi_user
--

ALTER TABLE ONLY strapi.strapi_sessions
    ADD CONSTRAINT strapi_sessions_pkey PRIMARY KEY (id);


--
-- Name: strapi_transfer_token_permissions strapi_transfer_token_permissions_pkey; Type: CONSTRAINT; Schema: strapi; Owner: strapi_user
--

ALTER TABLE ONLY strapi.strapi_transfer_token_permissions
    ADD CONSTRAINT strapi_transfer_token_permissions_pkey PRIMARY KEY (id);


--
-- Name: strapi_transfer_token_permissions_token_lnk strapi_transfer_token_permissions_token_lnk_pkey; Type: CONSTRAINT; Schema: strapi; Owner: strapi_user
--

ALTER TABLE ONLY strapi.strapi_transfer_token_permissions_token_lnk
    ADD CONSTRAINT strapi_transfer_token_permissions_token_lnk_pkey PRIMARY KEY (id);


--
-- Name: strapi_transfer_token_permissions_token_lnk strapi_transfer_token_permissions_token_lnk_uq; Type: CONSTRAINT; Schema: strapi; Owner: strapi_user
--

ALTER TABLE ONLY strapi.strapi_transfer_token_permissions_token_lnk
    ADD CONSTRAINT strapi_transfer_token_permissions_token_lnk_uq UNIQUE (transfer_token_permission_id, transfer_token_id);


--
-- Name: strapi_transfer_tokens strapi_transfer_tokens_pkey; Type: CONSTRAINT; Schema: strapi; Owner: strapi_user
--

ALTER TABLE ONLY strapi.strapi_transfer_tokens
    ADD CONSTRAINT strapi_transfer_tokens_pkey PRIMARY KEY (id);


--
-- Name: strapi_webhooks strapi_webhooks_pkey; Type: CONSTRAINT; Schema: strapi; Owner: strapi_user
--

ALTER TABLE ONLY strapi.strapi_webhooks
    ADD CONSTRAINT strapi_webhooks_pkey PRIMARY KEY (id);


--
-- Name: strapi_workflows strapi_workflows_pkey; Type: CONSTRAINT; Schema: strapi; Owner: strapi_user
--

ALTER TABLE ONLY strapi.strapi_workflows
    ADD CONSTRAINT strapi_workflows_pkey PRIMARY KEY (id);


--
-- Name: strapi_workflows_stage_required_to_publish_lnk strapi_workflows_stage_required_to_publish_lnk_pkey; Type: CONSTRAINT; Schema: strapi; Owner: strapi_user
--

ALTER TABLE ONLY strapi.strapi_workflows_stage_required_to_publish_lnk
    ADD CONSTRAINT strapi_workflows_stage_required_to_publish_lnk_pkey PRIMARY KEY (id);


--
-- Name: strapi_workflows_stage_required_to_publish_lnk strapi_workflows_stage_required_to_publish_lnk_uq; Type: CONSTRAINT; Schema: strapi; Owner: strapi_user
--

ALTER TABLE ONLY strapi.strapi_workflows_stage_required_to_publish_lnk
    ADD CONSTRAINT strapi_workflows_stage_required_to_publish_lnk_uq UNIQUE (workflow_id, workflow_stage_id);


--
-- Name: strapi_workflows_stages_permissions_lnk strapi_workflows_stages_permissions_lnk_pkey; Type: CONSTRAINT; Schema: strapi; Owner: strapi_user
--

ALTER TABLE ONLY strapi.strapi_workflows_stages_permissions_lnk
    ADD CONSTRAINT strapi_workflows_stages_permissions_lnk_pkey PRIMARY KEY (id);


--
-- Name: strapi_workflows_stages_permissions_lnk strapi_workflows_stages_permissions_lnk_uq; Type: CONSTRAINT; Schema: strapi; Owner: strapi_user
--

ALTER TABLE ONLY strapi.strapi_workflows_stages_permissions_lnk
    ADD CONSTRAINT strapi_workflows_stages_permissions_lnk_uq UNIQUE (workflow_stage_id, permission_id);


--
-- Name: strapi_workflows_stages strapi_workflows_stages_pkey; Type: CONSTRAINT; Schema: strapi; Owner: strapi_user
--

ALTER TABLE ONLY strapi.strapi_workflows_stages
    ADD CONSTRAINT strapi_workflows_stages_pkey PRIMARY KEY (id);


--
-- Name: strapi_workflows_stages_workflow_lnk strapi_workflows_stages_workflow_lnk_pkey; Type: CONSTRAINT; Schema: strapi; Owner: strapi_user
--

ALTER TABLE ONLY strapi.strapi_workflows_stages_workflow_lnk
    ADD CONSTRAINT strapi_workflows_stages_workflow_lnk_pkey PRIMARY KEY (id);


--
-- Name: strapi_workflows_stages_workflow_lnk strapi_workflows_stages_workflow_lnk_uq; Type: CONSTRAINT; Schema: strapi; Owner: strapi_user
--

ALTER TABLE ONLY strapi.strapi_workflows_stages_workflow_lnk
    ADD CONSTRAINT strapi_workflows_stages_workflow_lnk_uq UNIQUE (workflow_stage_id, workflow_id);


--
-- Name: subscriptions subscriptions_pkey; Type: CONSTRAINT; Schema: strapi; Owner: strapi_user
--

ALTER TABLE ONLY strapi.subscriptions
    ADD CONSTRAINT subscriptions_pkey PRIMARY KEY (id);


--
-- Name: subscriptions_user_id_lnk subscriptions_user_id_lnk_pkey; Type: CONSTRAINT; Schema: strapi; Owner: strapi_user
--

ALTER TABLE ONLY strapi.subscriptions_user_id_lnk
    ADD CONSTRAINT subscriptions_user_id_lnk_pkey PRIMARY KEY (id);


--
-- Name: subscriptions_user_id_lnk subscriptions_user_id_lnk_uq; Type: CONSTRAINT; Schema: strapi; Owner: strapi_user
--

ALTER TABLE ONLY strapi.subscriptions_user_id_lnk
    ADD CONSTRAINT subscriptions_user_id_lnk_uq UNIQUE (subscription_id, user_id);


--
-- Name: tags tags_pkey; Type: CONSTRAINT; Schema: strapi; Owner: strapi_user
--

ALTER TABLE ONLY strapi.tags
    ADD CONSTRAINT tags_pkey PRIMARY KEY (id);


--
-- Name: tracklist_items tracklist_items_pkey; Type: CONSTRAINT; Schema: strapi; Owner: strapi_user
--

ALTER TABLE ONLY strapi.tracklist_items
    ADD CONSTRAINT tracklist_items_pkey PRIMARY KEY (id);


--
-- Name: tracklist_items_track_id_lnk tracklist_items_track_id_lnk_pkey; Type: CONSTRAINT; Schema: strapi; Owner: strapi_user
--

ALTER TABLE ONLY strapi.tracklist_items_track_id_lnk
    ADD CONSTRAINT tracklist_items_track_id_lnk_pkey PRIMARY KEY (id);


--
-- Name: tracklist_items_track_id_lnk tracklist_items_track_id_lnk_uq; Type: CONSTRAINT; Schema: strapi; Owner: strapi_user
--

ALTER TABLE ONLY strapi.tracklist_items_track_id_lnk
    ADD CONSTRAINT tracklist_items_track_id_lnk_uq UNIQUE (tracklist_item_id, track_id);


--
-- Name: tracks_episode_id_lnk tracks_episode_id_lnk_pkey; Type: CONSTRAINT; Schema: strapi; Owner: strapi_user
--

ALTER TABLE ONLY strapi.tracks_episode_id_lnk
    ADD CONSTRAINT tracks_episode_id_lnk_pkey PRIMARY KEY (id);


--
-- Name: tracks_episode_id_lnk tracks_episode_id_lnk_uq; Type: CONSTRAINT; Schema: strapi; Owner: strapi_user
--

ALTER TABLE ONLY strapi.tracks_episode_id_lnk
    ADD CONSTRAINT tracks_episode_id_lnk_uq UNIQUE (track_id, episode_id);


--
-- Name: tracks tracks_pkey; Type: CONSTRAINT; Schema: strapi; Owner: strapi_user
--

ALTER TABLE ONLY strapi.tracks
    ADD CONSTRAINT tracks_pkey PRIMARY KEY (id);


--
-- Name: up_permissions up_permissions_pkey; Type: CONSTRAINT; Schema: strapi; Owner: strapi_user
--

ALTER TABLE ONLY strapi.up_permissions
    ADD CONSTRAINT up_permissions_pkey PRIMARY KEY (id);


--
-- Name: up_permissions_role_lnk up_permissions_role_lnk_pkey; Type: CONSTRAINT; Schema: strapi; Owner: strapi_user
--

ALTER TABLE ONLY strapi.up_permissions_role_lnk
    ADD CONSTRAINT up_permissions_role_lnk_pkey PRIMARY KEY (id);


--
-- Name: up_permissions_role_lnk up_permissions_role_lnk_uq; Type: CONSTRAINT; Schema: strapi; Owner: strapi_user
--

ALTER TABLE ONLY strapi.up_permissions_role_lnk
    ADD CONSTRAINT up_permissions_role_lnk_uq UNIQUE (permission_id, role_id);


--
-- Name: up_roles up_roles_pkey; Type: CONSTRAINT; Schema: strapi; Owner: strapi_user
--

ALTER TABLE ONLY strapi.up_roles
    ADD CONSTRAINT up_roles_pkey PRIMARY KEY (id);


--
-- Name: up_users up_users_pkey; Type: CONSTRAINT; Schema: strapi; Owner: strapi_user
--

ALTER TABLE ONLY strapi.up_users
    ADD CONSTRAINT up_users_pkey PRIMARY KEY (id);


--
-- Name: up_users_role_lnk up_users_role_lnk_pkey; Type: CONSTRAINT; Schema: strapi; Owner: strapi_user
--

ALTER TABLE ONLY strapi.up_users_role_lnk
    ADD CONSTRAINT up_users_role_lnk_pkey PRIMARY KEY (id);


--
-- Name: up_users_role_lnk up_users_role_lnk_uq; Type: CONSTRAINT; Schema: strapi; Owner: strapi_user
--

ALTER TABLE ONLY strapi.up_users_role_lnk
    ADD CONSTRAINT up_users_role_lnk_uq UNIQUE (user_id, role_id);


--
-- Name: upload_folders_parent_lnk upload_folders_parent_lnk_pkey; Type: CONSTRAINT; Schema: strapi; Owner: strapi_user
--

ALTER TABLE ONLY strapi.upload_folders_parent_lnk
    ADD CONSTRAINT upload_folders_parent_lnk_pkey PRIMARY KEY (id);


--
-- Name: upload_folders_parent_lnk upload_folders_parent_lnk_uq; Type: CONSTRAINT; Schema: strapi; Owner: strapi_user
--

ALTER TABLE ONLY strapi.upload_folders_parent_lnk
    ADD CONSTRAINT upload_folders_parent_lnk_uq UNIQUE (folder_id, inv_folder_id);


--
-- Name: upload_folders upload_folders_path_id_index; Type: CONSTRAINT; Schema: strapi; Owner: strapi_user
--

ALTER TABLE ONLY strapi.upload_folders
    ADD CONSTRAINT upload_folders_path_id_index UNIQUE (path_id);


--
-- Name: upload_folders upload_folders_path_index; Type: CONSTRAINT; Schema: strapi; Owner: strapi_user
--

ALTER TABLE ONLY strapi.upload_folders
    ADD CONSTRAINT upload_folders_path_index UNIQUE (path);


--
-- Name: upload_folders upload_folders_pkey; Type: CONSTRAINT; Schema: strapi; Owner: strapi_user
--

ALTER TABLE ONLY strapi.upload_folders
    ADD CONSTRAINT upload_folders_pkey PRIMARY KEY (id);


--
-- Name: admin_permissions_created_by_id_fk; Type: INDEX; Schema: strapi; Owner: strapi_user
--

CREATE INDEX admin_permissions_created_by_id_fk ON strapi.admin_permissions USING btree (created_by_id);


--
-- Name: admin_permissions_documents_idx; Type: INDEX; Schema: strapi; Owner: strapi_user
--

CREATE INDEX admin_permissions_documents_idx ON strapi.admin_permissions USING btree (document_id, locale, published_at);


--
-- Name: admin_permissions_role_lnk_fk; Type: INDEX; Schema: strapi; Owner: strapi_user
--

CREATE INDEX admin_permissions_role_lnk_fk ON strapi.admin_permissions_role_lnk USING btree (permission_id);


--
-- Name: admin_permissions_role_lnk_ifk; Type: INDEX; Schema: strapi; Owner: strapi_user
--

CREATE INDEX admin_permissions_role_lnk_ifk ON strapi.admin_permissions_role_lnk USING btree (role_id);


--
-- Name: admin_permissions_role_lnk_oifk; Type: INDEX; Schema: strapi; Owner: strapi_user
--

CREATE INDEX admin_permissions_role_lnk_oifk ON strapi.admin_permissions_role_lnk USING btree (permission_ord);


--
-- Name: admin_permissions_updated_by_id_fk; Type: INDEX; Schema: strapi; Owner: strapi_user
--

CREATE INDEX admin_permissions_updated_by_id_fk ON strapi.admin_permissions USING btree (updated_by_id);


--
-- Name: admin_roles_created_by_id_fk; Type: INDEX; Schema: strapi; Owner: strapi_user
--

CREATE INDEX admin_roles_created_by_id_fk ON strapi.admin_roles USING btree (created_by_id);


--
-- Name: admin_roles_documents_idx; Type: INDEX; Schema: strapi; Owner: strapi_user
--

CREATE INDEX admin_roles_documents_idx ON strapi.admin_roles USING btree (document_id, locale, published_at);


--
-- Name: admin_roles_updated_by_id_fk; Type: INDEX; Schema: strapi; Owner: strapi_user
--

CREATE INDEX admin_roles_updated_by_id_fk ON strapi.admin_roles USING btree (updated_by_id);


--
-- Name: admin_users_created_by_id_fk; Type: INDEX; Schema: strapi; Owner: strapi_user
--

CREATE INDEX admin_users_created_by_id_fk ON strapi.admin_users USING btree (created_by_id);


--
-- Name: admin_users_documents_idx; Type: INDEX; Schema: strapi; Owner: strapi_user
--

CREATE INDEX admin_users_documents_idx ON strapi.admin_users USING btree (document_id, locale, published_at);


--
-- Name: admin_users_roles_lnk_fk; Type: INDEX; Schema: strapi; Owner: strapi_user
--

CREATE INDEX admin_users_roles_lnk_fk ON strapi.admin_users_roles_lnk USING btree (user_id);


--
-- Name: admin_users_roles_lnk_ifk; Type: INDEX; Schema: strapi; Owner: strapi_user
--

CREATE INDEX admin_users_roles_lnk_ifk ON strapi.admin_users_roles_lnk USING btree (role_id);


--
-- Name: admin_users_roles_lnk_ofk; Type: INDEX; Schema: strapi; Owner: strapi_user
--

CREATE INDEX admin_users_roles_lnk_ofk ON strapi.admin_users_roles_lnk USING btree (role_ord);


--
-- Name: admin_users_roles_lnk_oifk; Type: INDEX; Schema: strapi; Owner: strapi_user
--

CREATE INDEX admin_users_roles_lnk_oifk ON strapi.admin_users_roles_lnk USING btree (user_ord);


--
-- Name: admin_users_updated_by_id_fk; Type: INDEX; Schema: strapi; Owner: strapi_user
--

CREATE INDEX admin_users_updated_by_id_fk ON strapi.admin_users USING btree (updated_by_id);


--
-- Name: donations_created_by_id_fk; Type: INDEX; Schema: strapi; Owner: strapi_user
--

CREATE INDEX donations_created_by_id_fk ON strapi.donations USING btree (created_by_id);


--
-- Name: donations_documents_idx; Type: INDEX; Schema: strapi; Owner: strapi_user
--

CREATE INDEX donations_documents_idx ON strapi.donations USING btree (document_id, locale, published_at);


--
-- Name: donations_updated_by_id_fk; Type: INDEX; Schema: strapi; Owner: strapi_user
--

CREATE INDEX donations_updated_by_id_fk ON strapi.donations USING btree (updated_by_id);


--
-- Name: donations_user_id_lnk_fk; Type: INDEX; Schema: strapi; Owner: strapi_user
--

CREATE INDEX donations_user_id_lnk_fk ON strapi.donations_user_id_lnk USING btree (donation_id);


--
-- Name: donations_user_id_lnk_ifk; Type: INDEX; Schema: strapi; Owner: strapi_user
--

CREATE INDEX donations_user_id_lnk_ifk ON strapi.donations_user_id_lnk USING btree (user_id);


--
-- Name: episodes_created_by_id_fk; Type: INDEX; Schema: strapi; Owner: strapi_user
--

CREATE INDEX episodes_created_by_id_fk ON strapi.episodes USING btree (created_by_id);


--
-- Name: episodes_documents_idx; Type: INDEX; Schema: strapi; Owner: strapi_user
--

CREATE INDEX episodes_documents_idx ON strapi.episodes USING btree (document_id, locale, published_at);


--
-- Name: episodes_show_id_lnk_fk; Type: INDEX; Schema: strapi; Owner: strapi_user
--

CREATE INDEX episodes_show_id_lnk_fk ON strapi.episodes_show_id_lnk USING btree (episode_id);


--
-- Name: episodes_show_id_lnk_ifk; Type: INDEX; Schema: strapi; Owner: strapi_user
--

CREATE INDEX episodes_show_id_lnk_ifk ON strapi.episodes_show_id_lnk USING btree (show_id);


--
-- Name: episodes_show_id_lnk_oifk; Type: INDEX; Schema: strapi; Owner: strapi_user
--

CREATE INDEX episodes_show_id_lnk_oifk ON strapi.episodes_show_id_lnk USING btree (episode_ord);


--
-- Name: episodes_updated_by_id_fk; Type: INDEX; Schema: strapi; Owner: strapi_user
--

CREATE INDEX episodes_updated_by_id_fk ON strapi.episodes USING btree (updated_by_id);


--
-- Name: files_created_by_id_fk; Type: INDEX; Schema: strapi; Owner: strapi_user
--

CREATE INDEX files_created_by_id_fk ON strapi.files USING btree (created_by_id);


--
-- Name: files_documents_idx; Type: INDEX; Schema: strapi; Owner: strapi_user
--

CREATE INDEX files_documents_idx ON strapi.files USING btree (document_id, locale, published_at);


--
-- Name: files_folder_lnk_fk; Type: INDEX; Schema: strapi; Owner: strapi_user
--

CREATE INDEX files_folder_lnk_fk ON strapi.files_folder_lnk USING btree (file_id);


--
-- Name: files_folder_lnk_ifk; Type: INDEX; Schema: strapi; Owner: strapi_user
--

CREATE INDEX files_folder_lnk_ifk ON strapi.files_folder_lnk USING btree (folder_id);


--
-- Name: files_folder_lnk_oifk; Type: INDEX; Schema: strapi; Owner: strapi_user
--

CREATE INDEX files_folder_lnk_oifk ON strapi.files_folder_lnk USING btree (file_ord);


--
-- Name: files_related_mph_fk; Type: INDEX; Schema: strapi; Owner: strapi_user
--

CREATE INDEX files_related_mph_fk ON strapi.files_related_mph USING btree (file_id);


--
-- Name: files_related_mph_idix; Type: INDEX; Schema: strapi; Owner: strapi_user
--

CREATE INDEX files_related_mph_idix ON strapi.files_related_mph USING btree (related_id);


--
-- Name: files_related_mph_oidx; Type: INDEX; Schema: strapi; Owner: strapi_user
--

CREATE INDEX files_related_mph_oidx ON strapi.files_related_mph USING btree ("order");


--
-- Name: files_updated_by_id_fk; Type: INDEX; Schema: strapi; Owner: strapi_user
--

CREATE INDEX files_updated_by_id_fk ON strapi.files USING btree (updated_by_id);


--
-- Name: i18n_locale_created_by_id_fk; Type: INDEX; Schema: strapi; Owner: strapi_user
--

CREATE INDEX i18n_locale_created_by_id_fk ON strapi.i18n_locale USING btree (created_by_id);


--
-- Name: i18n_locale_documents_idx; Type: INDEX; Schema: strapi; Owner: strapi_user
--

CREATE INDEX i18n_locale_documents_idx ON strapi.i18n_locale USING btree (document_id, locale, published_at);


--
-- Name: i18n_locale_updated_by_id_fk; Type: INDEX; Schema: strapi; Owner: strapi_user
--

CREATE INDEX i18n_locale_updated_by_id_fk ON strapi.i18n_locale USING btree (updated_by_id);


--
-- Name: media_links_created_by_id_fk; Type: INDEX; Schema: strapi; Owner: strapi_user
--

CREATE INDEX media_links_created_by_id_fk ON strapi.media_links USING btree (created_by_id);


--
-- Name: media_links_documents_idx; Type: INDEX; Schema: strapi; Owner: strapi_user
--

CREATE INDEX media_links_documents_idx ON strapi.media_links USING btree (document_id, locale, published_at);


--
-- Name: media_links_episode_lnk_fk; Type: INDEX; Schema: strapi; Owner: strapi_user
--

CREATE INDEX media_links_episode_lnk_fk ON strapi.media_links_episode_lnk USING btree (media_link_id);


--
-- Name: media_links_episode_lnk_ifk; Type: INDEX; Schema: strapi; Owner: strapi_user
--

CREATE INDEX media_links_episode_lnk_ifk ON strapi.media_links_episode_lnk USING btree (episode_id);


--
-- Name: media_links_episode_lnk_oifk; Type: INDEX; Schema: strapi; Owner: strapi_user
--

CREATE INDEX media_links_episode_lnk_oifk ON strapi.media_links_episode_lnk USING btree (media_link_ord);


--
-- Name: media_links_updated_by_id_fk; Type: INDEX; Schema: strapi; Owner: strapi_user
--

CREATE INDEX media_links_updated_by_id_fk ON strapi.media_links USING btree (updated_by_id);


--
-- Name: shows_created_by_id_fk; Type: INDEX; Schema: strapi; Owner: strapi_user
--

CREATE INDEX shows_created_by_id_fk ON strapi.shows USING btree (created_by_id);


--
-- Name: shows_documents_idx; Type: INDEX; Schema: strapi; Owner: strapi_user
--

CREATE INDEX shows_documents_idx ON strapi.shows USING btree (document_id, locale, published_at);


--
-- Name: shows_tags_lnk_fk; Type: INDEX; Schema: strapi; Owner: strapi_user
--

CREATE INDEX shows_tags_lnk_fk ON strapi.shows_tags_lnk USING btree (show_id);


--
-- Name: shows_tags_lnk_ifk; Type: INDEX; Schema: strapi; Owner: strapi_user
--

CREATE INDEX shows_tags_lnk_ifk ON strapi.shows_tags_lnk USING btree (tag_id);


--
-- Name: shows_tags_lnk_ofk; Type: INDEX; Schema: strapi; Owner: strapi_user
--

CREATE INDEX shows_tags_lnk_ofk ON strapi.shows_tags_lnk USING btree (tag_ord);


--
-- Name: shows_updated_by_id_fk; Type: INDEX; Schema: strapi; Owner: strapi_user
--

CREATE INDEX shows_updated_by_id_fk ON strapi.shows USING btree (updated_by_id);


--
-- Name: strapi_api_token_permissions_created_by_id_fk; Type: INDEX; Schema: strapi; Owner: strapi_user
--

CREATE INDEX strapi_api_token_permissions_created_by_id_fk ON strapi.strapi_api_token_permissions USING btree (created_by_id);


--
-- Name: strapi_api_token_permissions_documents_idx; Type: INDEX; Schema: strapi; Owner: strapi_user
--

CREATE INDEX strapi_api_token_permissions_documents_idx ON strapi.strapi_api_token_permissions USING btree (document_id, locale, published_at);


--
-- Name: strapi_api_token_permissions_token_lnk_fk; Type: INDEX; Schema: strapi; Owner: strapi_user
--

CREATE INDEX strapi_api_token_permissions_token_lnk_fk ON strapi.strapi_api_token_permissions_token_lnk USING btree (api_token_permission_id);


--
-- Name: strapi_api_token_permissions_token_lnk_ifk; Type: INDEX; Schema: strapi; Owner: strapi_user
--

CREATE INDEX strapi_api_token_permissions_token_lnk_ifk ON strapi.strapi_api_token_permissions_token_lnk USING btree (api_token_id);


--
-- Name: strapi_api_token_permissions_token_lnk_oifk; Type: INDEX; Schema: strapi; Owner: strapi_user
--

CREATE INDEX strapi_api_token_permissions_token_lnk_oifk ON strapi.strapi_api_token_permissions_token_lnk USING btree (api_token_permission_ord);


--
-- Name: strapi_api_token_permissions_updated_by_id_fk; Type: INDEX; Schema: strapi; Owner: strapi_user
--

CREATE INDEX strapi_api_token_permissions_updated_by_id_fk ON strapi.strapi_api_token_permissions USING btree (updated_by_id);


--
-- Name: strapi_api_tokens_created_by_id_fk; Type: INDEX; Schema: strapi; Owner: strapi_user
--

CREATE INDEX strapi_api_tokens_created_by_id_fk ON strapi.strapi_api_tokens USING btree (created_by_id);


--
-- Name: strapi_api_tokens_documents_idx; Type: INDEX; Schema: strapi; Owner: strapi_user
--

CREATE INDEX strapi_api_tokens_documents_idx ON strapi.strapi_api_tokens USING btree (document_id, locale, published_at);


--
-- Name: strapi_api_tokens_updated_by_id_fk; Type: INDEX; Schema: strapi; Owner: strapi_user
--

CREATE INDEX strapi_api_tokens_updated_by_id_fk ON strapi.strapi_api_tokens USING btree (updated_by_id);


--
-- Name: strapi_audit_logs_created_by_id_fk; Type: INDEX; Schema: strapi; Owner: strapi_user
--

CREATE INDEX strapi_audit_logs_created_by_id_fk ON strapi.strapi_audit_logs USING btree (created_by_id);


--
-- Name: strapi_audit_logs_documents_idx; Type: INDEX; Schema: strapi; Owner: strapi_user
--

CREATE INDEX strapi_audit_logs_documents_idx ON strapi.strapi_audit_logs USING btree (document_id, locale, published_at);


--
-- Name: strapi_audit_logs_updated_by_id_fk; Type: INDEX; Schema: strapi; Owner: strapi_user
--

CREATE INDEX strapi_audit_logs_updated_by_id_fk ON strapi.strapi_audit_logs USING btree (updated_by_id);


--
-- Name: strapi_audit_logs_user_lnk_fk; Type: INDEX; Schema: strapi; Owner: strapi_user
--

CREATE INDEX strapi_audit_logs_user_lnk_fk ON strapi.strapi_audit_logs_user_lnk USING btree (audit_log_id);


--
-- Name: strapi_audit_logs_user_lnk_ifk; Type: INDEX; Schema: strapi; Owner: strapi_user
--

CREATE INDEX strapi_audit_logs_user_lnk_ifk ON strapi.strapi_audit_logs_user_lnk USING btree (user_id);


--
-- Name: strapi_history_versions_created_by_id_fk; Type: INDEX; Schema: strapi; Owner: strapi_user
--

CREATE INDEX strapi_history_versions_created_by_id_fk ON strapi.strapi_history_versions USING btree (created_by_id);


--
-- Name: strapi_release_actions_created_by_id_fk; Type: INDEX; Schema: strapi; Owner: strapi_user
--

CREATE INDEX strapi_release_actions_created_by_id_fk ON strapi.strapi_release_actions USING btree (created_by_id);


--
-- Name: strapi_release_actions_documents_idx; Type: INDEX; Schema: strapi; Owner: strapi_user
--

CREATE INDEX strapi_release_actions_documents_idx ON strapi.strapi_release_actions USING btree (document_id, locale, published_at);


--
-- Name: strapi_release_actions_release_lnk_fk; Type: INDEX; Schema: strapi; Owner: strapi_user
--

CREATE INDEX strapi_release_actions_release_lnk_fk ON strapi.strapi_release_actions_release_lnk USING btree (release_action_id);


--
-- Name: strapi_release_actions_release_lnk_ifk; Type: INDEX; Schema: strapi; Owner: strapi_user
--

CREATE INDEX strapi_release_actions_release_lnk_ifk ON strapi.strapi_release_actions_release_lnk USING btree (release_id);


--
-- Name: strapi_release_actions_release_lnk_oifk; Type: INDEX; Schema: strapi; Owner: strapi_user
--

CREATE INDEX strapi_release_actions_release_lnk_oifk ON strapi.strapi_release_actions_release_lnk USING btree (release_action_ord);


--
-- Name: strapi_release_actions_updated_by_id_fk; Type: INDEX; Schema: strapi; Owner: strapi_user
--

CREATE INDEX strapi_release_actions_updated_by_id_fk ON strapi.strapi_release_actions USING btree (updated_by_id);


--
-- Name: strapi_releases_created_by_id_fk; Type: INDEX; Schema: strapi; Owner: strapi_user
--

CREATE INDEX strapi_releases_created_by_id_fk ON strapi.strapi_releases USING btree (created_by_id);


--
-- Name: strapi_releases_documents_idx; Type: INDEX; Schema: strapi; Owner: strapi_user
--

CREATE INDEX strapi_releases_documents_idx ON strapi.strapi_releases USING btree (document_id, locale, published_at);


--
-- Name: strapi_releases_updated_by_id_fk; Type: INDEX; Schema: strapi; Owner: strapi_user
--

CREATE INDEX strapi_releases_updated_by_id_fk ON strapi.strapi_releases USING btree (updated_by_id);


--
-- Name: strapi_sessions_created_by_id_fk; Type: INDEX; Schema: strapi; Owner: strapi_user
--

CREATE INDEX strapi_sessions_created_by_id_fk ON strapi.strapi_sessions USING btree (created_by_id);


--
-- Name: strapi_sessions_documents_idx; Type: INDEX; Schema: strapi; Owner: strapi_user
--

CREATE INDEX strapi_sessions_documents_idx ON strapi.strapi_sessions USING btree (document_id, locale, published_at);


--
-- Name: strapi_sessions_updated_by_id_fk; Type: INDEX; Schema: strapi; Owner: strapi_user
--

CREATE INDEX strapi_sessions_updated_by_id_fk ON strapi.strapi_sessions USING btree (updated_by_id);


--
-- Name: strapi_transfer_token_permissions_created_by_id_fk; Type: INDEX; Schema: strapi; Owner: strapi_user
--

CREATE INDEX strapi_transfer_token_permissions_created_by_id_fk ON strapi.strapi_transfer_token_permissions USING btree (created_by_id);


--
-- Name: strapi_transfer_token_permissions_documents_idx; Type: INDEX; Schema: strapi; Owner: strapi_user
--

CREATE INDEX strapi_transfer_token_permissions_documents_idx ON strapi.strapi_transfer_token_permissions USING btree (document_id, locale, published_at);


--
-- Name: strapi_transfer_token_permissions_token_lnk_fk; Type: INDEX; Schema: strapi; Owner: strapi_user
--

CREATE INDEX strapi_transfer_token_permissions_token_lnk_fk ON strapi.strapi_transfer_token_permissions_token_lnk USING btree (transfer_token_permission_id);


--
-- Name: strapi_transfer_token_permissions_token_lnk_ifk; Type: INDEX; Schema: strapi; Owner: strapi_user
--

CREATE INDEX strapi_transfer_token_permissions_token_lnk_ifk ON strapi.strapi_transfer_token_permissions_token_lnk USING btree (transfer_token_id);


--
-- Name: strapi_transfer_token_permissions_token_lnk_oifk; Type: INDEX; Schema: strapi; Owner: strapi_user
--

CREATE INDEX strapi_transfer_token_permissions_token_lnk_oifk ON strapi.strapi_transfer_token_permissions_token_lnk USING btree (transfer_token_permission_ord);


--
-- Name: strapi_transfer_token_permissions_updated_by_id_fk; Type: INDEX; Schema: strapi; Owner: strapi_user
--

CREATE INDEX strapi_transfer_token_permissions_updated_by_id_fk ON strapi.strapi_transfer_token_permissions USING btree (updated_by_id);


--
-- Name: strapi_transfer_tokens_created_by_id_fk; Type: INDEX; Schema: strapi; Owner: strapi_user
--

CREATE INDEX strapi_transfer_tokens_created_by_id_fk ON strapi.strapi_transfer_tokens USING btree (created_by_id);


--
-- Name: strapi_transfer_tokens_documents_idx; Type: INDEX; Schema: strapi; Owner: strapi_user
--

CREATE INDEX strapi_transfer_tokens_documents_idx ON strapi.strapi_transfer_tokens USING btree (document_id, locale, published_at);


--
-- Name: strapi_transfer_tokens_updated_by_id_fk; Type: INDEX; Schema: strapi; Owner: strapi_user
--

CREATE INDEX strapi_transfer_tokens_updated_by_id_fk ON strapi.strapi_transfer_tokens USING btree (updated_by_id);


--
-- Name: strapi_workflows_created_by_id_fk; Type: INDEX; Schema: strapi; Owner: strapi_user
--

CREATE INDEX strapi_workflows_created_by_id_fk ON strapi.strapi_workflows USING btree (created_by_id);


--
-- Name: strapi_workflows_documents_idx; Type: INDEX; Schema: strapi; Owner: strapi_user
--

CREATE INDEX strapi_workflows_documents_idx ON strapi.strapi_workflows USING btree (document_id, locale, published_at);


--
-- Name: strapi_workflows_stage_required_to_publish_lnk_fk; Type: INDEX; Schema: strapi; Owner: strapi_user
--

CREATE INDEX strapi_workflows_stage_required_to_publish_lnk_fk ON strapi.strapi_workflows_stage_required_to_publish_lnk USING btree (workflow_id);


--
-- Name: strapi_workflows_stage_required_to_publish_lnk_ifk; Type: INDEX; Schema: strapi; Owner: strapi_user
--

CREATE INDEX strapi_workflows_stage_required_to_publish_lnk_ifk ON strapi.strapi_workflows_stage_required_to_publish_lnk USING btree (workflow_stage_id);


--
-- Name: strapi_workflows_stages_created_by_id_fk; Type: INDEX; Schema: strapi; Owner: strapi_user
--

CREATE INDEX strapi_workflows_stages_created_by_id_fk ON strapi.strapi_workflows_stages USING btree (created_by_id);


--
-- Name: strapi_workflows_stages_documents_idx; Type: INDEX; Schema: strapi; Owner: strapi_user
--

CREATE INDEX strapi_workflows_stages_documents_idx ON strapi.strapi_workflows_stages USING btree (document_id, locale, published_at);


--
-- Name: strapi_workflows_stages_permissions_lnk_fk; Type: INDEX; Schema: strapi; Owner: strapi_user
--

CREATE INDEX strapi_workflows_stages_permissions_lnk_fk ON strapi.strapi_workflows_stages_permissions_lnk USING btree (workflow_stage_id);


--
-- Name: strapi_workflows_stages_permissions_lnk_ifk; Type: INDEX; Schema: strapi; Owner: strapi_user
--

CREATE INDEX strapi_workflows_stages_permissions_lnk_ifk ON strapi.strapi_workflows_stages_permissions_lnk USING btree (permission_id);


--
-- Name: strapi_workflows_stages_permissions_lnk_ofk; Type: INDEX; Schema: strapi; Owner: strapi_user
--

CREATE INDEX strapi_workflows_stages_permissions_lnk_ofk ON strapi.strapi_workflows_stages_permissions_lnk USING btree (permission_ord);


--
-- Name: strapi_workflows_stages_updated_by_id_fk; Type: INDEX; Schema: strapi; Owner: strapi_user
--

CREATE INDEX strapi_workflows_stages_updated_by_id_fk ON strapi.strapi_workflows_stages USING btree (updated_by_id);


--
-- Name: strapi_workflows_stages_workflow_lnk_fk; Type: INDEX; Schema: strapi; Owner: strapi_user
--

CREATE INDEX strapi_workflows_stages_workflow_lnk_fk ON strapi.strapi_workflows_stages_workflow_lnk USING btree (workflow_stage_id);


--
-- Name: strapi_workflows_stages_workflow_lnk_ifk; Type: INDEX; Schema: strapi; Owner: strapi_user
--

CREATE INDEX strapi_workflows_stages_workflow_lnk_ifk ON strapi.strapi_workflows_stages_workflow_lnk USING btree (workflow_id);


--
-- Name: strapi_workflows_stages_workflow_lnk_oifk; Type: INDEX; Schema: strapi; Owner: strapi_user
--

CREATE INDEX strapi_workflows_stages_workflow_lnk_oifk ON strapi.strapi_workflows_stages_workflow_lnk USING btree (workflow_stage_ord);


--
-- Name: strapi_workflows_updated_by_id_fk; Type: INDEX; Schema: strapi; Owner: strapi_user
--

CREATE INDEX strapi_workflows_updated_by_id_fk ON strapi.strapi_workflows USING btree (updated_by_id);


--
-- Name: subscriptions_created_by_id_fk; Type: INDEX; Schema: strapi; Owner: strapi_user
--

CREATE INDEX subscriptions_created_by_id_fk ON strapi.subscriptions USING btree (created_by_id);


--
-- Name: subscriptions_documents_idx; Type: INDEX; Schema: strapi; Owner: strapi_user
--

CREATE INDEX subscriptions_documents_idx ON strapi.subscriptions USING btree (document_id, locale, published_at);


--
-- Name: subscriptions_updated_by_id_fk; Type: INDEX; Schema: strapi; Owner: strapi_user
--

CREATE INDEX subscriptions_updated_by_id_fk ON strapi.subscriptions USING btree (updated_by_id);


--
-- Name: subscriptions_user_id_lnk_fk; Type: INDEX; Schema: strapi; Owner: strapi_user
--

CREATE INDEX subscriptions_user_id_lnk_fk ON strapi.subscriptions_user_id_lnk USING btree (subscription_id);


--
-- Name: subscriptions_user_id_lnk_ifk; Type: INDEX; Schema: strapi; Owner: strapi_user
--

CREATE INDEX subscriptions_user_id_lnk_ifk ON strapi.subscriptions_user_id_lnk USING btree (user_id);


--
-- Name: tags_created_by_id_fk; Type: INDEX; Schema: strapi; Owner: strapi_user
--

CREATE INDEX tags_created_by_id_fk ON strapi.tags USING btree (created_by_id);


--
-- Name: tags_documents_idx; Type: INDEX; Schema: strapi; Owner: strapi_user
--

CREATE INDEX tags_documents_idx ON strapi.tags USING btree (document_id, locale, published_at);


--
-- Name: tags_updated_by_id_fk; Type: INDEX; Schema: strapi; Owner: strapi_user
--

CREATE INDEX tags_updated_by_id_fk ON strapi.tags USING btree (updated_by_id);


--
-- Name: tracklist_items_created_by_id_fk; Type: INDEX; Schema: strapi; Owner: strapi_user
--

CREATE INDEX tracklist_items_created_by_id_fk ON strapi.tracklist_items USING btree (created_by_id);


--
-- Name: tracklist_items_documents_idx; Type: INDEX; Schema: strapi; Owner: strapi_user
--

CREATE INDEX tracklist_items_documents_idx ON strapi.tracklist_items USING btree (document_id, locale, published_at);


--
-- Name: tracklist_items_track_id_lnk_fk; Type: INDEX; Schema: strapi; Owner: strapi_user
--

CREATE INDEX tracklist_items_track_id_lnk_fk ON strapi.tracklist_items_track_id_lnk USING btree (tracklist_item_id);


--
-- Name: tracklist_items_track_id_lnk_ifk; Type: INDEX; Schema: strapi; Owner: strapi_user
--

CREATE INDEX tracklist_items_track_id_lnk_ifk ON strapi.tracklist_items_track_id_lnk USING btree (track_id);


--
-- Name: tracklist_items_track_id_lnk_oifk; Type: INDEX; Schema: strapi; Owner: strapi_user
--

CREATE INDEX tracklist_items_track_id_lnk_oifk ON strapi.tracklist_items_track_id_lnk USING btree (tracklist_item_ord);


--
-- Name: tracklist_items_updated_by_id_fk; Type: INDEX; Schema: strapi; Owner: strapi_user
--

CREATE INDEX tracklist_items_updated_by_id_fk ON strapi.tracklist_items USING btree (updated_by_id);


--
-- Name: tracks_created_by_id_fk; Type: INDEX; Schema: strapi; Owner: strapi_user
--

CREATE INDEX tracks_created_by_id_fk ON strapi.tracks USING btree (created_by_id);


--
-- Name: tracks_documents_idx; Type: INDEX; Schema: strapi; Owner: strapi_user
--

CREATE INDEX tracks_documents_idx ON strapi.tracks USING btree (document_id, locale, published_at);


--
-- Name: tracks_episode_id_lnk_fk; Type: INDEX; Schema: strapi; Owner: strapi_user
--

CREATE INDEX tracks_episode_id_lnk_fk ON strapi.tracks_episode_id_lnk USING btree (track_id);


--
-- Name: tracks_episode_id_lnk_ifk; Type: INDEX; Schema: strapi; Owner: strapi_user
--

CREATE INDEX tracks_episode_id_lnk_ifk ON strapi.tracks_episode_id_lnk USING btree (episode_id);


--
-- Name: tracks_updated_by_id_fk; Type: INDEX; Schema: strapi; Owner: strapi_user
--

CREATE INDEX tracks_updated_by_id_fk ON strapi.tracks USING btree (updated_by_id);


--
-- Name: up_permissions_created_by_id_fk; Type: INDEX; Schema: strapi; Owner: strapi_user
--

CREATE INDEX up_permissions_created_by_id_fk ON strapi.up_permissions USING btree (created_by_id);


--
-- Name: up_permissions_documents_idx; Type: INDEX; Schema: strapi; Owner: strapi_user
--

CREATE INDEX up_permissions_documents_idx ON strapi.up_permissions USING btree (document_id, locale, published_at);


--
-- Name: up_permissions_role_lnk_fk; Type: INDEX; Schema: strapi; Owner: strapi_user
--

CREATE INDEX up_permissions_role_lnk_fk ON strapi.up_permissions_role_lnk USING btree (permission_id);


--
-- Name: up_permissions_role_lnk_ifk; Type: INDEX; Schema: strapi; Owner: strapi_user
--

CREATE INDEX up_permissions_role_lnk_ifk ON strapi.up_permissions_role_lnk USING btree (role_id);


--
-- Name: up_permissions_role_lnk_oifk; Type: INDEX; Schema: strapi; Owner: strapi_user
--

CREATE INDEX up_permissions_role_lnk_oifk ON strapi.up_permissions_role_lnk USING btree (permission_ord);


--
-- Name: up_permissions_updated_by_id_fk; Type: INDEX; Schema: strapi; Owner: strapi_user
--

CREATE INDEX up_permissions_updated_by_id_fk ON strapi.up_permissions USING btree (updated_by_id);


--
-- Name: up_roles_created_by_id_fk; Type: INDEX; Schema: strapi; Owner: strapi_user
--

CREATE INDEX up_roles_created_by_id_fk ON strapi.up_roles USING btree (created_by_id);


--
-- Name: up_roles_documents_idx; Type: INDEX; Schema: strapi; Owner: strapi_user
--

CREATE INDEX up_roles_documents_idx ON strapi.up_roles USING btree (document_id, locale, published_at);


--
-- Name: up_roles_updated_by_id_fk; Type: INDEX; Schema: strapi; Owner: strapi_user
--

CREATE INDEX up_roles_updated_by_id_fk ON strapi.up_roles USING btree (updated_by_id);


--
-- Name: up_users_created_by_id_fk; Type: INDEX; Schema: strapi; Owner: strapi_user
--

CREATE INDEX up_users_created_by_id_fk ON strapi.up_users USING btree (created_by_id);


--
-- Name: up_users_documents_idx; Type: INDEX; Schema: strapi; Owner: strapi_user
--

CREATE INDEX up_users_documents_idx ON strapi.up_users USING btree (document_id, locale, published_at);


--
-- Name: up_users_role_lnk_fk; Type: INDEX; Schema: strapi; Owner: strapi_user
--

CREATE INDEX up_users_role_lnk_fk ON strapi.up_users_role_lnk USING btree (user_id);


--
-- Name: up_users_role_lnk_ifk; Type: INDEX; Schema: strapi; Owner: strapi_user
--

CREATE INDEX up_users_role_lnk_ifk ON strapi.up_users_role_lnk USING btree (role_id);


--
-- Name: up_users_role_lnk_oifk; Type: INDEX; Schema: strapi; Owner: strapi_user
--

CREATE INDEX up_users_role_lnk_oifk ON strapi.up_users_role_lnk USING btree (user_ord);


--
-- Name: up_users_updated_by_id_fk; Type: INDEX; Schema: strapi; Owner: strapi_user
--

CREATE INDEX up_users_updated_by_id_fk ON strapi.up_users USING btree (updated_by_id);


--
-- Name: upload_files_created_at_index; Type: INDEX; Schema: strapi; Owner: strapi_user
--

CREATE INDEX upload_files_created_at_index ON strapi.files USING btree (created_at);


--
-- Name: upload_files_ext_index; Type: INDEX; Schema: strapi; Owner: strapi_user
--

CREATE INDEX upload_files_ext_index ON strapi.files USING btree (ext);


--
-- Name: upload_files_folder_path_index; Type: INDEX; Schema: strapi; Owner: strapi_user
--

CREATE INDEX upload_files_folder_path_index ON strapi.files USING btree (folder_path);


--
-- Name: upload_files_name_index; Type: INDEX; Schema: strapi; Owner: strapi_user
--

CREATE INDEX upload_files_name_index ON strapi.files USING btree (name);


--
-- Name: upload_files_size_index; Type: INDEX; Schema: strapi; Owner: strapi_user
--

CREATE INDEX upload_files_size_index ON strapi.files USING btree (size);


--
-- Name: upload_files_updated_at_index; Type: INDEX; Schema: strapi; Owner: strapi_user
--

CREATE INDEX upload_files_updated_at_index ON strapi.files USING btree (updated_at);


--
-- Name: upload_folders_created_by_id_fk; Type: INDEX; Schema: strapi; Owner: strapi_user
--

CREATE INDEX upload_folders_created_by_id_fk ON strapi.upload_folders USING btree (created_by_id);


--
-- Name: upload_folders_documents_idx; Type: INDEX; Schema: strapi; Owner: strapi_user
--

CREATE INDEX upload_folders_documents_idx ON strapi.upload_folders USING btree (document_id, locale, published_at);


--
-- Name: upload_folders_parent_lnk_fk; Type: INDEX; Schema: strapi; Owner: strapi_user
--

CREATE INDEX upload_folders_parent_lnk_fk ON strapi.upload_folders_parent_lnk USING btree (folder_id);


--
-- Name: upload_folders_parent_lnk_ifk; Type: INDEX; Schema: strapi; Owner: strapi_user
--

CREATE INDEX upload_folders_parent_lnk_ifk ON strapi.upload_folders_parent_lnk USING btree (inv_folder_id);


--
-- Name: upload_folders_parent_lnk_oifk; Type: INDEX; Schema: strapi; Owner: strapi_user
--

CREATE INDEX upload_folders_parent_lnk_oifk ON strapi.upload_folders_parent_lnk USING btree (folder_ord);


--
-- Name: upload_folders_updated_by_id_fk; Type: INDEX; Schema: strapi; Owner: strapi_user
--

CREATE INDEX upload_folders_updated_by_id_fk ON strapi.upload_folders USING btree (updated_by_id);


--
-- Name: admin_permissions admin_permissions_created_by_id_fk; Type: FK CONSTRAINT; Schema: strapi; Owner: strapi_user
--

ALTER TABLE ONLY strapi.admin_permissions
    ADD CONSTRAINT admin_permissions_created_by_id_fk FOREIGN KEY (created_by_id) REFERENCES strapi.admin_users(id) ON DELETE SET NULL;


--
-- Name: admin_permissions_role_lnk admin_permissions_role_lnk_fk; Type: FK CONSTRAINT; Schema: strapi; Owner: strapi_user
--

ALTER TABLE ONLY strapi.admin_permissions_role_lnk
    ADD CONSTRAINT admin_permissions_role_lnk_fk FOREIGN KEY (permission_id) REFERENCES strapi.admin_permissions(id) ON DELETE CASCADE;


--
-- Name: admin_permissions_role_lnk admin_permissions_role_lnk_ifk; Type: FK CONSTRAINT; Schema: strapi; Owner: strapi_user
--

ALTER TABLE ONLY strapi.admin_permissions_role_lnk
    ADD CONSTRAINT admin_permissions_role_lnk_ifk FOREIGN KEY (role_id) REFERENCES strapi.admin_roles(id) ON DELETE CASCADE;


--
-- Name: admin_permissions admin_permissions_updated_by_id_fk; Type: FK CONSTRAINT; Schema: strapi; Owner: strapi_user
--

ALTER TABLE ONLY strapi.admin_permissions
    ADD CONSTRAINT admin_permissions_updated_by_id_fk FOREIGN KEY (updated_by_id) REFERENCES strapi.admin_users(id) ON DELETE SET NULL;


--
-- Name: admin_roles admin_roles_created_by_id_fk; Type: FK CONSTRAINT; Schema: strapi; Owner: strapi_user
--

ALTER TABLE ONLY strapi.admin_roles
    ADD CONSTRAINT admin_roles_created_by_id_fk FOREIGN KEY (created_by_id) REFERENCES strapi.admin_users(id) ON DELETE SET NULL;


--
-- Name: admin_roles admin_roles_updated_by_id_fk; Type: FK CONSTRAINT; Schema: strapi; Owner: strapi_user
--

ALTER TABLE ONLY strapi.admin_roles
    ADD CONSTRAINT admin_roles_updated_by_id_fk FOREIGN KEY (updated_by_id) REFERENCES strapi.admin_users(id) ON DELETE SET NULL;


--
-- Name: admin_users admin_users_created_by_id_fk; Type: FK CONSTRAINT; Schema: strapi; Owner: strapi_user
--

ALTER TABLE ONLY strapi.admin_users
    ADD CONSTRAINT admin_users_created_by_id_fk FOREIGN KEY (created_by_id) REFERENCES strapi.admin_users(id) ON DELETE SET NULL;


--
-- Name: admin_users_roles_lnk admin_users_roles_lnk_fk; Type: FK CONSTRAINT; Schema: strapi; Owner: strapi_user
--

ALTER TABLE ONLY strapi.admin_users_roles_lnk
    ADD CONSTRAINT admin_users_roles_lnk_fk FOREIGN KEY (user_id) REFERENCES strapi.admin_users(id) ON DELETE CASCADE;


--
-- Name: admin_users_roles_lnk admin_users_roles_lnk_ifk; Type: FK CONSTRAINT; Schema: strapi; Owner: strapi_user
--

ALTER TABLE ONLY strapi.admin_users_roles_lnk
    ADD CONSTRAINT admin_users_roles_lnk_ifk FOREIGN KEY (role_id) REFERENCES strapi.admin_roles(id) ON DELETE CASCADE;


--
-- Name: admin_users admin_users_updated_by_id_fk; Type: FK CONSTRAINT; Schema: strapi; Owner: strapi_user
--

ALTER TABLE ONLY strapi.admin_users
    ADD CONSTRAINT admin_users_updated_by_id_fk FOREIGN KEY (updated_by_id) REFERENCES strapi.admin_users(id) ON DELETE SET NULL;


--
-- Name: donations donations_created_by_id_fk; Type: FK CONSTRAINT; Schema: strapi; Owner: strapi_user
--

ALTER TABLE ONLY strapi.donations
    ADD CONSTRAINT donations_created_by_id_fk FOREIGN KEY (created_by_id) REFERENCES strapi.admin_users(id) ON DELETE SET NULL;


--
-- Name: donations donations_updated_by_id_fk; Type: FK CONSTRAINT; Schema: strapi; Owner: strapi_user
--

ALTER TABLE ONLY strapi.donations
    ADD CONSTRAINT donations_updated_by_id_fk FOREIGN KEY (updated_by_id) REFERENCES strapi.admin_users(id) ON DELETE SET NULL;


--
-- Name: donations_user_id_lnk donations_user_id_lnk_fk; Type: FK CONSTRAINT; Schema: strapi; Owner: strapi_user
--

ALTER TABLE ONLY strapi.donations_user_id_lnk
    ADD CONSTRAINT donations_user_id_lnk_fk FOREIGN KEY (donation_id) REFERENCES strapi.donations(id) ON DELETE CASCADE;


--
-- Name: donations_user_id_lnk donations_user_id_lnk_ifk; Type: FK CONSTRAINT; Schema: strapi; Owner: strapi_user
--

ALTER TABLE ONLY strapi.donations_user_id_lnk
    ADD CONSTRAINT donations_user_id_lnk_ifk FOREIGN KEY (user_id) REFERENCES strapi.up_users(id) ON DELETE CASCADE;


--
-- Name: episodes episodes_created_by_id_fk; Type: FK CONSTRAINT; Schema: strapi; Owner: strapi_user
--

ALTER TABLE ONLY strapi.episodes
    ADD CONSTRAINT episodes_created_by_id_fk FOREIGN KEY (created_by_id) REFERENCES strapi.admin_users(id) ON DELETE SET NULL;


--
-- Name: episodes_show_id_lnk episodes_show_id_lnk_fk; Type: FK CONSTRAINT; Schema: strapi; Owner: strapi_user
--

ALTER TABLE ONLY strapi.episodes_show_id_lnk
    ADD CONSTRAINT episodes_show_id_lnk_fk FOREIGN KEY (episode_id) REFERENCES strapi.episodes(id) ON DELETE CASCADE;


--
-- Name: episodes_show_id_lnk episodes_show_id_lnk_ifk; Type: FK CONSTRAINT; Schema: strapi; Owner: strapi_user
--

ALTER TABLE ONLY strapi.episodes_show_id_lnk
    ADD CONSTRAINT episodes_show_id_lnk_ifk FOREIGN KEY (show_id) REFERENCES strapi.shows(id) ON DELETE CASCADE;


--
-- Name: episodes episodes_updated_by_id_fk; Type: FK CONSTRAINT; Schema: strapi; Owner: strapi_user
--

ALTER TABLE ONLY strapi.episodes
    ADD CONSTRAINT episodes_updated_by_id_fk FOREIGN KEY (updated_by_id) REFERENCES strapi.admin_users(id) ON DELETE SET NULL;


--
-- Name: files files_created_by_id_fk; Type: FK CONSTRAINT; Schema: strapi; Owner: strapi_user
--

ALTER TABLE ONLY strapi.files
    ADD CONSTRAINT files_created_by_id_fk FOREIGN KEY (created_by_id) REFERENCES strapi.admin_users(id) ON DELETE SET NULL;


--
-- Name: files_folder_lnk files_folder_lnk_fk; Type: FK CONSTRAINT; Schema: strapi; Owner: strapi_user
--

ALTER TABLE ONLY strapi.files_folder_lnk
    ADD CONSTRAINT files_folder_lnk_fk FOREIGN KEY (file_id) REFERENCES strapi.files(id) ON DELETE CASCADE;


--
-- Name: files_folder_lnk files_folder_lnk_ifk; Type: FK CONSTRAINT; Schema: strapi; Owner: strapi_user
--

ALTER TABLE ONLY strapi.files_folder_lnk
    ADD CONSTRAINT files_folder_lnk_ifk FOREIGN KEY (folder_id) REFERENCES strapi.upload_folders(id) ON DELETE CASCADE;


--
-- Name: files_related_mph files_related_mph_fk; Type: FK CONSTRAINT; Schema: strapi; Owner: strapi_user
--

ALTER TABLE ONLY strapi.files_related_mph
    ADD CONSTRAINT files_related_mph_fk FOREIGN KEY (file_id) REFERENCES strapi.files(id) ON DELETE CASCADE;


--
-- Name: files files_updated_by_id_fk; Type: FK CONSTRAINT; Schema: strapi; Owner: strapi_user
--

ALTER TABLE ONLY strapi.files
    ADD CONSTRAINT files_updated_by_id_fk FOREIGN KEY (updated_by_id) REFERENCES strapi.admin_users(id) ON DELETE SET NULL;


--
-- Name: i18n_locale i18n_locale_created_by_id_fk; Type: FK CONSTRAINT; Schema: strapi; Owner: strapi_user
--

ALTER TABLE ONLY strapi.i18n_locale
    ADD CONSTRAINT i18n_locale_created_by_id_fk FOREIGN KEY (created_by_id) REFERENCES strapi.admin_users(id) ON DELETE SET NULL;


--
-- Name: i18n_locale i18n_locale_updated_by_id_fk; Type: FK CONSTRAINT; Schema: strapi; Owner: strapi_user
--

ALTER TABLE ONLY strapi.i18n_locale
    ADD CONSTRAINT i18n_locale_updated_by_id_fk FOREIGN KEY (updated_by_id) REFERENCES strapi.admin_users(id) ON DELETE SET NULL;


--
-- Name: media_links media_links_created_by_id_fk; Type: FK CONSTRAINT; Schema: strapi; Owner: strapi_user
--

ALTER TABLE ONLY strapi.media_links
    ADD CONSTRAINT media_links_created_by_id_fk FOREIGN KEY (created_by_id) REFERENCES strapi.admin_users(id) ON DELETE SET NULL;


--
-- Name: media_links_episode_lnk media_links_episode_lnk_fk; Type: FK CONSTRAINT; Schema: strapi; Owner: strapi_user
--

ALTER TABLE ONLY strapi.media_links_episode_lnk
    ADD CONSTRAINT media_links_episode_lnk_fk FOREIGN KEY (media_link_id) REFERENCES strapi.media_links(id) ON DELETE CASCADE;


--
-- Name: media_links_episode_lnk media_links_episode_lnk_ifk; Type: FK CONSTRAINT; Schema: strapi; Owner: strapi_user
--

ALTER TABLE ONLY strapi.media_links_episode_lnk
    ADD CONSTRAINT media_links_episode_lnk_ifk FOREIGN KEY (episode_id) REFERENCES strapi.episodes(id) ON DELETE CASCADE;


--
-- Name: media_links media_links_updated_by_id_fk; Type: FK CONSTRAINT; Schema: strapi; Owner: strapi_user
--

ALTER TABLE ONLY strapi.media_links
    ADD CONSTRAINT media_links_updated_by_id_fk FOREIGN KEY (updated_by_id) REFERENCES strapi.admin_users(id) ON DELETE SET NULL;


--
-- Name: shows shows_created_by_id_fk; Type: FK CONSTRAINT; Schema: strapi; Owner: strapi_user
--

ALTER TABLE ONLY strapi.shows
    ADD CONSTRAINT shows_created_by_id_fk FOREIGN KEY (created_by_id) REFERENCES strapi.admin_users(id) ON DELETE SET NULL;


--
-- Name: shows_tags_lnk shows_tags_lnk_fk; Type: FK CONSTRAINT; Schema: strapi; Owner: strapi_user
--

ALTER TABLE ONLY strapi.shows_tags_lnk
    ADD CONSTRAINT shows_tags_lnk_fk FOREIGN KEY (show_id) REFERENCES strapi.shows(id) ON DELETE CASCADE;


--
-- Name: shows_tags_lnk shows_tags_lnk_ifk; Type: FK CONSTRAINT; Schema: strapi; Owner: strapi_user
--

ALTER TABLE ONLY strapi.shows_tags_lnk
    ADD CONSTRAINT shows_tags_lnk_ifk FOREIGN KEY (tag_id) REFERENCES strapi.tags(id) ON DELETE CASCADE;


--
-- Name: shows shows_updated_by_id_fk; Type: FK CONSTRAINT; Schema: strapi; Owner: strapi_user
--

ALTER TABLE ONLY strapi.shows
    ADD CONSTRAINT shows_updated_by_id_fk FOREIGN KEY (updated_by_id) REFERENCES strapi.admin_users(id) ON DELETE SET NULL;


--
-- Name: strapi_api_token_permissions strapi_api_token_permissions_created_by_id_fk; Type: FK CONSTRAINT; Schema: strapi; Owner: strapi_user
--

ALTER TABLE ONLY strapi.strapi_api_token_permissions
    ADD CONSTRAINT strapi_api_token_permissions_created_by_id_fk FOREIGN KEY (created_by_id) REFERENCES strapi.admin_users(id) ON DELETE SET NULL;


--
-- Name: strapi_api_token_permissions_token_lnk strapi_api_token_permissions_token_lnk_fk; Type: FK CONSTRAINT; Schema: strapi; Owner: strapi_user
--

ALTER TABLE ONLY strapi.strapi_api_token_permissions_token_lnk
    ADD CONSTRAINT strapi_api_token_permissions_token_lnk_fk FOREIGN KEY (api_token_permission_id) REFERENCES strapi.strapi_api_token_permissions(id) ON DELETE CASCADE;


--
-- Name: strapi_api_token_permissions_token_lnk strapi_api_token_permissions_token_lnk_ifk; Type: FK CONSTRAINT; Schema: strapi; Owner: strapi_user
--

ALTER TABLE ONLY strapi.strapi_api_token_permissions_token_lnk
    ADD CONSTRAINT strapi_api_token_permissions_token_lnk_ifk FOREIGN KEY (api_token_id) REFERENCES strapi.strapi_api_tokens(id) ON DELETE CASCADE;


--
-- Name: strapi_api_token_permissions strapi_api_token_permissions_updated_by_id_fk; Type: FK CONSTRAINT; Schema: strapi; Owner: strapi_user
--

ALTER TABLE ONLY strapi.strapi_api_token_permissions
    ADD CONSTRAINT strapi_api_token_permissions_updated_by_id_fk FOREIGN KEY (updated_by_id) REFERENCES strapi.admin_users(id) ON DELETE SET NULL;


--
-- Name: strapi_api_tokens strapi_api_tokens_created_by_id_fk; Type: FK CONSTRAINT; Schema: strapi; Owner: strapi_user
--

ALTER TABLE ONLY strapi.strapi_api_tokens
    ADD CONSTRAINT strapi_api_tokens_created_by_id_fk FOREIGN KEY (created_by_id) REFERENCES strapi.admin_users(id) ON DELETE SET NULL;


--
-- Name: strapi_api_tokens strapi_api_tokens_updated_by_id_fk; Type: FK CONSTRAINT; Schema: strapi; Owner: strapi_user
--

ALTER TABLE ONLY strapi.strapi_api_tokens
    ADD CONSTRAINT strapi_api_tokens_updated_by_id_fk FOREIGN KEY (updated_by_id) REFERENCES strapi.admin_users(id) ON DELETE SET NULL;


--
-- Name: strapi_audit_logs strapi_audit_logs_created_by_id_fk; Type: FK CONSTRAINT; Schema: strapi; Owner: strapi_user
--

ALTER TABLE ONLY strapi.strapi_audit_logs
    ADD CONSTRAINT strapi_audit_logs_created_by_id_fk FOREIGN KEY (created_by_id) REFERENCES strapi.admin_users(id) ON DELETE SET NULL;


--
-- Name: strapi_audit_logs strapi_audit_logs_updated_by_id_fk; Type: FK CONSTRAINT; Schema: strapi; Owner: strapi_user
--

ALTER TABLE ONLY strapi.strapi_audit_logs
    ADD CONSTRAINT strapi_audit_logs_updated_by_id_fk FOREIGN KEY (updated_by_id) REFERENCES strapi.admin_users(id) ON DELETE SET NULL;


--
-- Name: strapi_audit_logs_user_lnk strapi_audit_logs_user_lnk_fk; Type: FK CONSTRAINT; Schema: strapi; Owner: strapi_user
--

ALTER TABLE ONLY strapi.strapi_audit_logs_user_lnk
    ADD CONSTRAINT strapi_audit_logs_user_lnk_fk FOREIGN KEY (audit_log_id) REFERENCES strapi.strapi_audit_logs(id) ON DELETE CASCADE;


--
-- Name: strapi_audit_logs_user_lnk strapi_audit_logs_user_lnk_ifk; Type: FK CONSTRAINT; Schema: strapi; Owner: strapi_user
--

ALTER TABLE ONLY strapi.strapi_audit_logs_user_lnk
    ADD CONSTRAINT strapi_audit_logs_user_lnk_ifk FOREIGN KEY (user_id) REFERENCES strapi.admin_users(id) ON DELETE CASCADE;


--
-- Name: strapi_history_versions strapi_history_versions_created_by_id_fk; Type: FK CONSTRAINT; Schema: strapi; Owner: strapi_user
--

ALTER TABLE ONLY strapi.strapi_history_versions
    ADD CONSTRAINT strapi_history_versions_created_by_id_fk FOREIGN KEY (created_by_id) REFERENCES strapi.admin_users(id) ON DELETE SET NULL;


--
-- Name: strapi_release_actions strapi_release_actions_created_by_id_fk; Type: FK CONSTRAINT; Schema: strapi; Owner: strapi_user
--

ALTER TABLE ONLY strapi.strapi_release_actions
    ADD CONSTRAINT strapi_release_actions_created_by_id_fk FOREIGN KEY (created_by_id) REFERENCES strapi.admin_users(id) ON DELETE SET NULL;


--
-- Name: strapi_release_actions_release_lnk strapi_release_actions_release_lnk_fk; Type: FK CONSTRAINT; Schema: strapi; Owner: strapi_user
--

ALTER TABLE ONLY strapi.strapi_release_actions_release_lnk
    ADD CONSTRAINT strapi_release_actions_release_lnk_fk FOREIGN KEY (release_action_id) REFERENCES strapi.strapi_release_actions(id) ON DELETE CASCADE;


--
-- Name: strapi_release_actions_release_lnk strapi_release_actions_release_lnk_ifk; Type: FK CONSTRAINT; Schema: strapi; Owner: strapi_user
--

ALTER TABLE ONLY strapi.strapi_release_actions_release_lnk
    ADD CONSTRAINT strapi_release_actions_release_lnk_ifk FOREIGN KEY (release_id) REFERENCES strapi.strapi_releases(id) ON DELETE CASCADE;


--
-- Name: strapi_release_actions strapi_release_actions_updated_by_id_fk; Type: FK CONSTRAINT; Schema: strapi; Owner: strapi_user
--

ALTER TABLE ONLY strapi.strapi_release_actions
    ADD CONSTRAINT strapi_release_actions_updated_by_id_fk FOREIGN KEY (updated_by_id) REFERENCES strapi.admin_users(id) ON DELETE SET NULL;


--
-- Name: strapi_releases strapi_releases_created_by_id_fk; Type: FK CONSTRAINT; Schema: strapi; Owner: strapi_user
--

ALTER TABLE ONLY strapi.strapi_releases
    ADD CONSTRAINT strapi_releases_created_by_id_fk FOREIGN KEY (created_by_id) REFERENCES strapi.admin_users(id) ON DELETE SET NULL;


--
-- Name: strapi_releases strapi_releases_updated_by_id_fk; Type: FK CONSTRAINT; Schema: strapi; Owner: strapi_user
--

ALTER TABLE ONLY strapi.strapi_releases
    ADD CONSTRAINT strapi_releases_updated_by_id_fk FOREIGN KEY (updated_by_id) REFERENCES strapi.admin_users(id) ON DELETE SET NULL;


--
-- Name: strapi_sessions strapi_sessions_created_by_id_fk; Type: FK CONSTRAINT; Schema: strapi; Owner: strapi_user
--

ALTER TABLE ONLY strapi.strapi_sessions
    ADD CONSTRAINT strapi_sessions_created_by_id_fk FOREIGN KEY (created_by_id) REFERENCES strapi.admin_users(id) ON DELETE SET NULL;


--
-- Name: strapi_sessions strapi_sessions_updated_by_id_fk; Type: FK CONSTRAINT; Schema: strapi; Owner: strapi_user
--

ALTER TABLE ONLY strapi.strapi_sessions
    ADD CONSTRAINT strapi_sessions_updated_by_id_fk FOREIGN KEY (updated_by_id) REFERENCES strapi.admin_users(id) ON DELETE SET NULL;


--
-- Name: strapi_transfer_token_permissions strapi_transfer_token_permissions_created_by_id_fk; Type: FK CONSTRAINT; Schema: strapi; Owner: strapi_user
--

ALTER TABLE ONLY strapi.strapi_transfer_token_permissions
    ADD CONSTRAINT strapi_transfer_token_permissions_created_by_id_fk FOREIGN KEY (created_by_id) REFERENCES strapi.admin_users(id) ON DELETE SET NULL;


--
-- Name: strapi_transfer_token_permissions_token_lnk strapi_transfer_token_permissions_token_lnk_fk; Type: FK CONSTRAINT; Schema: strapi; Owner: strapi_user
--

ALTER TABLE ONLY strapi.strapi_transfer_token_permissions_token_lnk
    ADD CONSTRAINT strapi_transfer_token_permissions_token_lnk_fk FOREIGN KEY (transfer_token_permission_id) REFERENCES strapi.strapi_transfer_token_permissions(id) ON DELETE CASCADE;


--
-- Name: strapi_transfer_token_permissions_token_lnk strapi_transfer_token_permissions_token_lnk_ifk; Type: FK CONSTRAINT; Schema: strapi; Owner: strapi_user
--

ALTER TABLE ONLY strapi.strapi_transfer_token_permissions_token_lnk
    ADD CONSTRAINT strapi_transfer_token_permissions_token_lnk_ifk FOREIGN KEY (transfer_token_id) REFERENCES strapi.strapi_transfer_tokens(id) ON DELETE CASCADE;


--
-- Name: strapi_transfer_token_permissions strapi_transfer_token_permissions_updated_by_id_fk; Type: FK CONSTRAINT; Schema: strapi; Owner: strapi_user
--

ALTER TABLE ONLY strapi.strapi_transfer_token_permissions
    ADD CONSTRAINT strapi_transfer_token_permissions_updated_by_id_fk FOREIGN KEY (updated_by_id) REFERENCES strapi.admin_users(id) ON DELETE SET NULL;


--
-- Name: strapi_transfer_tokens strapi_transfer_tokens_created_by_id_fk; Type: FK CONSTRAINT; Schema: strapi; Owner: strapi_user
--

ALTER TABLE ONLY strapi.strapi_transfer_tokens
    ADD CONSTRAINT strapi_transfer_tokens_created_by_id_fk FOREIGN KEY (created_by_id) REFERENCES strapi.admin_users(id) ON DELETE SET NULL;


--
-- Name: strapi_transfer_tokens strapi_transfer_tokens_updated_by_id_fk; Type: FK CONSTRAINT; Schema: strapi; Owner: strapi_user
--

ALTER TABLE ONLY strapi.strapi_transfer_tokens
    ADD CONSTRAINT strapi_transfer_tokens_updated_by_id_fk FOREIGN KEY (updated_by_id) REFERENCES strapi.admin_users(id) ON DELETE SET NULL;


--
-- Name: strapi_workflows strapi_workflows_created_by_id_fk; Type: FK CONSTRAINT; Schema: strapi; Owner: strapi_user
--

ALTER TABLE ONLY strapi.strapi_workflows
    ADD CONSTRAINT strapi_workflows_created_by_id_fk FOREIGN KEY (created_by_id) REFERENCES strapi.admin_users(id) ON DELETE SET NULL;


--
-- Name: strapi_workflows_stage_required_to_publish_lnk strapi_workflows_stage_required_to_publish_lnk_fk; Type: FK CONSTRAINT; Schema: strapi; Owner: strapi_user
--

ALTER TABLE ONLY strapi.strapi_workflows_stage_required_to_publish_lnk
    ADD CONSTRAINT strapi_workflows_stage_required_to_publish_lnk_fk FOREIGN KEY (workflow_id) REFERENCES strapi.strapi_workflows(id) ON DELETE CASCADE;


--
-- Name: strapi_workflows_stage_required_to_publish_lnk strapi_workflows_stage_required_to_publish_lnk_ifk; Type: FK CONSTRAINT; Schema: strapi; Owner: strapi_user
--

ALTER TABLE ONLY strapi.strapi_workflows_stage_required_to_publish_lnk
    ADD CONSTRAINT strapi_workflows_stage_required_to_publish_lnk_ifk FOREIGN KEY (workflow_stage_id) REFERENCES strapi.strapi_workflows_stages(id) ON DELETE CASCADE;


--
-- Name: strapi_workflows_stages strapi_workflows_stages_created_by_id_fk; Type: FK CONSTRAINT; Schema: strapi; Owner: strapi_user
--

ALTER TABLE ONLY strapi.strapi_workflows_stages
    ADD CONSTRAINT strapi_workflows_stages_created_by_id_fk FOREIGN KEY (created_by_id) REFERENCES strapi.admin_users(id) ON DELETE SET NULL;


--
-- Name: strapi_workflows_stages_permissions_lnk strapi_workflows_stages_permissions_lnk_fk; Type: FK CONSTRAINT; Schema: strapi; Owner: strapi_user
--

ALTER TABLE ONLY strapi.strapi_workflows_stages_permissions_lnk
    ADD CONSTRAINT strapi_workflows_stages_permissions_lnk_fk FOREIGN KEY (workflow_stage_id) REFERENCES strapi.strapi_workflows_stages(id) ON DELETE CASCADE;


--
-- Name: strapi_workflows_stages_permissions_lnk strapi_workflows_stages_permissions_lnk_ifk; Type: FK CONSTRAINT; Schema: strapi; Owner: strapi_user
--

ALTER TABLE ONLY strapi.strapi_workflows_stages_permissions_lnk
    ADD CONSTRAINT strapi_workflows_stages_permissions_lnk_ifk FOREIGN KEY (permission_id) REFERENCES strapi.admin_permissions(id) ON DELETE CASCADE;


--
-- Name: strapi_workflows_stages strapi_workflows_stages_updated_by_id_fk; Type: FK CONSTRAINT; Schema: strapi; Owner: strapi_user
--

ALTER TABLE ONLY strapi.strapi_workflows_stages
    ADD CONSTRAINT strapi_workflows_stages_updated_by_id_fk FOREIGN KEY (updated_by_id) REFERENCES strapi.admin_users(id) ON DELETE SET NULL;


--
-- Name: strapi_workflows_stages_workflow_lnk strapi_workflows_stages_workflow_lnk_fk; Type: FK CONSTRAINT; Schema: strapi; Owner: strapi_user
--

ALTER TABLE ONLY strapi.strapi_workflows_stages_workflow_lnk
    ADD CONSTRAINT strapi_workflows_stages_workflow_lnk_fk FOREIGN KEY (workflow_stage_id) REFERENCES strapi.strapi_workflows_stages(id) ON DELETE CASCADE;


--
-- Name: strapi_workflows_stages_workflow_lnk strapi_workflows_stages_workflow_lnk_ifk; Type: FK CONSTRAINT; Schema: strapi; Owner: strapi_user
--

ALTER TABLE ONLY strapi.strapi_workflows_stages_workflow_lnk
    ADD CONSTRAINT strapi_workflows_stages_workflow_lnk_ifk FOREIGN KEY (workflow_id) REFERENCES strapi.strapi_workflows(id) ON DELETE CASCADE;


--
-- Name: strapi_workflows strapi_workflows_updated_by_id_fk; Type: FK CONSTRAINT; Schema: strapi; Owner: strapi_user
--

ALTER TABLE ONLY strapi.strapi_workflows
    ADD CONSTRAINT strapi_workflows_updated_by_id_fk FOREIGN KEY (updated_by_id) REFERENCES strapi.admin_users(id) ON DELETE SET NULL;


--
-- Name: subscriptions subscriptions_created_by_id_fk; Type: FK CONSTRAINT; Schema: strapi; Owner: strapi_user
--

ALTER TABLE ONLY strapi.subscriptions
    ADD CONSTRAINT subscriptions_created_by_id_fk FOREIGN KEY (created_by_id) REFERENCES strapi.admin_users(id) ON DELETE SET NULL;


--
-- Name: subscriptions subscriptions_updated_by_id_fk; Type: FK CONSTRAINT; Schema: strapi; Owner: strapi_user
--

ALTER TABLE ONLY strapi.subscriptions
    ADD CONSTRAINT subscriptions_updated_by_id_fk FOREIGN KEY (updated_by_id) REFERENCES strapi.admin_users(id) ON DELETE SET NULL;


--
-- Name: subscriptions_user_id_lnk subscriptions_user_id_lnk_fk; Type: FK CONSTRAINT; Schema: strapi; Owner: strapi_user
--

ALTER TABLE ONLY strapi.subscriptions_user_id_lnk
    ADD CONSTRAINT subscriptions_user_id_lnk_fk FOREIGN KEY (subscription_id) REFERENCES strapi.subscriptions(id) ON DELETE CASCADE;


--
-- Name: subscriptions_user_id_lnk subscriptions_user_id_lnk_ifk; Type: FK CONSTRAINT; Schema: strapi; Owner: strapi_user
--

ALTER TABLE ONLY strapi.subscriptions_user_id_lnk
    ADD CONSTRAINT subscriptions_user_id_lnk_ifk FOREIGN KEY (user_id) REFERENCES strapi.up_users(id) ON DELETE CASCADE;


--
-- Name: tags tags_created_by_id_fk; Type: FK CONSTRAINT; Schema: strapi; Owner: strapi_user
--

ALTER TABLE ONLY strapi.tags
    ADD CONSTRAINT tags_created_by_id_fk FOREIGN KEY (created_by_id) REFERENCES strapi.admin_users(id) ON DELETE SET NULL;


--
-- Name: tags tags_updated_by_id_fk; Type: FK CONSTRAINT; Schema: strapi; Owner: strapi_user
--

ALTER TABLE ONLY strapi.tags
    ADD CONSTRAINT tags_updated_by_id_fk FOREIGN KEY (updated_by_id) REFERENCES strapi.admin_users(id) ON DELETE SET NULL;


--
-- Name: tracklist_items tracklist_items_created_by_id_fk; Type: FK CONSTRAINT; Schema: strapi; Owner: strapi_user
--

ALTER TABLE ONLY strapi.tracklist_items
    ADD CONSTRAINT tracklist_items_created_by_id_fk FOREIGN KEY (created_by_id) REFERENCES strapi.admin_users(id) ON DELETE SET NULL;


--
-- Name: tracklist_items_track_id_lnk tracklist_items_track_id_lnk_fk; Type: FK CONSTRAINT; Schema: strapi; Owner: strapi_user
--

ALTER TABLE ONLY strapi.tracklist_items_track_id_lnk
    ADD CONSTRAINT tracklist_items_track_id_lnk_fk FOREIGN KEY (tracklist_item_id) REFERENCES strapi.tracklist_items(id) ON DELETE CASCADE;


--
-- Name: tracklist_items_track_id_lnk tracklist_items_track_id_lnk_ifk; Type: FK CONSTRAINT; Schema: strapi; Owner: strapi_user
--

ALTER TABLE ONLY strapi.tracklist_items_track_id_lnk
    ADD CONSTRAINT tracklist_items_track_id_lnk_ifk FOREIGN KEY (track_id) REFERENCES strapi.tracks(id) ON DELETE CASCADE;


--
-- Name: tracklist_items tracklist_items_updated_by_id_fk; Type: FK CONSTRAINT; Schema: strapi; Owner: strapi_user
--

ALTER TABLE ONLY strapi.tracklist_items
    ADD CONSTRAINT tracklist_items_updated_by_id_fk FOREIGN KEY (updated_by_id) REFERENCES strapi.admin_users(id) ON DELETE SET NULL;


--
-- Name: tracks tracks_created_by_id_fk; Type: FK CONSTRAINT; Schema: strapi; Owner: strapi_user
--

ALTER TABLE ONLY strapi.tracks
    ADD CONSTRAINT tracks_created_by_id_fk FOREIGN KEY (created_by_id) REFERENCES strapi.admin_users(id) ON DELETE SET NULL;


--
-- Name: tracks_episode_id_lnk tracks_episode_id_lnk_fk; Type: FK CONSTRAINT; Schema: strapi; Owner: strapi_user
--

ALTER TABLE ONLY strapi.tracks_episode_id_lnk
    ADD CONSTRAINT tracks_episode_id_lnk_fk FOREIGN KEY (track_id) REFERENCES strapi.tracks(id) ON DELETE CASCADE;


--
-- Name: tracks_episode_id_lnk tracks_episode_id_lnk_ifk; Type: FK CONSTRAINT; Schema: strapi; Owner: strapi_user
--

ALTER TABLE ONLY strapi.tracks_episode_id_lnk
    ADD CONSTRAINT tracks_episode_id_lnk_ifk FOREIGN KEY (episode_id) REFERENCES strapi.episodes(id) ON DELETE CASCADE;


--
-- Name: tracks tracks_updated_by_id_fk; Type: FK CONSTRAINT; Schema: strapi; Owner: strapi_user
--

ALTER TABLE ONLY strapi.tracks
    ADD CONSTRAINT tracks_updated_by_id_fk FOREIGN KEY (updated_by_id) REFERENCES strapi.admin_users(id) ON DELETE SET NULL;


--
-- Name: up_permissions up_permissions_created_by_id_fk; Type: FK CONSTRAINT; Schema: strapi; Owner: strapi_user
--

ALTER TABLE ONLY strapi.up_permissions
    ADD CONSTRAINT up_permissions_created_by_id_fk FOREIGN KEY (created_by_id) REFERENCES strapi.admin_users(id) ON DELETE SET NULL;


--
-- Name: up_permissions_role_lnk up_permissions_role_lnk_fk; Type: FK CONSTRAINT; Schema: strapi; Owner: strapi_user
--

ALTER TABLE ONLY strapi.up_permissions_role_lnk
    ADD CONSTRAINT up_permissions_role_lnk_fk FOREIGN KEY (permission_id) REFERENCES strapi.up_permissions(id) ON DELETE CASCADE;


--
-- Name: up_permissions_role_lnk up_permissions_role_lnk_ifk; Type: FK CONSTRAINT; Schema: strapi; Owner: strapi_user
--

ALTER TABLE ONLY strapi.up_permissions_role_lnk
    ADD CONSTRAINT up_permissions_role_lnk_ifk FOREIGN KEY (role_id) REFERENCES strapi.up_roles(id) ON DELETE CASCADE;


--
-- Name: up_permissions up_permissions_updated_by_id_fk; Type: FK CONSTRAINT; Schema: strapi; Owner: strapi_user
--

ALTER TABLE ONLY strapi.up_permissions
    ADD CONSTRAINT up_permissions_updated_by_id_fk FOREIGN KEY (updated_by_id) REFERENCES strapi.admin_users(id) ON DELETE SET NULL;


--
-- Name: up_roles up_roles_created_by_id_fk; Type: FK CONSTRAINT; Schema: strapi; Owner: strapi_user
--

ALTER TABLE ONLY strapi.up_roles
    ADD CONSTRAINT up_roles_created_by_id_fk FOREIGN KEY (created_by_id) REFERENCES strapi.admin_users(id) ON DELETE SET NULL;


--
-- Name: up_roles up_roles_updated_by_id_fk; Type: FK CONSTRAINT; Schema: strapi; Owner: strapi_user
--

ALTER TABLE ONLY strapi.up_roles
    ADD CONSTRAINT up_roles_updated_by_id_fk FOREIGN KEY (updated_by_id) REFERENCES strapi.admin_users(id) ON DELETE SET NULL;


--
-- Name: up_users up_users_created_by_id_fk; Type: FK CONSTRAINT; Schema: strapi; Owner: strapi_user
--

ALTER TABLE ONLY strapi.up_users
    ADD CONSTRAINT up_users_created_by_id_fk FOREIGN KEY (created_by_id) REFERENCES strapi.admin_users(id) ON DELETE SET NULL;


--
-- Name: up_users_role_lnk up_users_role_lnk_fk; Type: FK CONSTRAINT; Schema: strapi; Owner: strapi_user
--

ALTER TABLE ONLY strapi.up_users_role_lnk
    ADD CONSTRAINT up_users_role_lnk_fk FOREIGN KEY (user_id) REFERENCES strapi.up_users(id) ON DELETE CASCADE;


--
-- Name: up_users_role_lnk up_users_role_lnk_ifk; Type: FK CONSTRAINT; Schema: strapi; Owner: strapi_user
--

ALTER TABLE ONLY strapi.up_users_role_lnk
    ADD CONSTRAINT up_users_role_lnk_ifk FOREIGN KEY (role_id) REFERENCES strapi.up_roles(id) ON DELETE CASCADE;


--
-- Name: up_users up_users_updated_by_id_fk; Type: FK CONSTRAINT; Schema: strapi; Owner: strapi_user
--

ALTER TABLE ONLY strapi.up_users
    ADD CONSTRAINT up_users_updated_by_id_fk FOREIGN KEY (updated_by_id) REFERENCES strapi.admin_users(id) ON DELETE SET NULL;


--
-- Name: upload_folders upload_folders_created_by_id_fk; Type: FK CONSTRAINT; Schema: strapi; Owner: strapi_user
--

ALTER TABLE ONLY strapi.upload_folders
    ADD CONSTRAINT upload_folders_created_by_id_fk FOREIGN KEY (created_by_id) REFERENCES strapi.admin_users(id) ON DELETE SET NULL;


--
-- Name: upload_folders_parent_lnk upload_folders_parent_lnk_fk; Type: FK CONSTRAINT; Schema: strapi; Owner: strapi_user
--

ALTER TABLE ONLY strapi.upload_folders_parent_lnk
    ADD CONSTRAINT upload_folders_parent_lnk_fk FOREIGN KEY (folder_id) REFERENCES strapi.upload_folders(id) ON DELETE CASCADE;


--
-- Name: upload_folders_parent_lnk upload_folders_parent_lnk_ifk; Type: FK CONSTRAINT; Schema: strapi; Owner: strapi_user
--

ALTER TABLE ONLY strapi.upload_folders_parent_lnk
    ADD CONSTRAINT upload_folders_parent_lnk_ifk FOREIGN KEY (inv_folder_id) REFERENCES strapi.upload_folders(id) ON DELETE CASCADE;


--
-- Name: upload_folders upload_folders_updated_by_id_fk; Type: FK CONSTRAINT; Schema: strapi; Owner: strapi_user
--

ALTER TABLE ONLY strapi.upload_folders
    ADD CONSTRAINT upload_folders_updated_by_id_fk FOREIGN KEY (updated_by_id) REFERENCES strapi.admin_users(id) ON DELETE SET NULL;


--
-- Name: SCHEMA strapi; Type: ACL; Schema: -; Owner: postgres
--

GRANT ALL ON SCHEMA strapi TO strapi_user;


--
-- Name: DEFAULT PRIVILEGES FOR SEQUENCES; Type: DEFAULT ACL; Schema: strapi; Owner: postgres
--

ALTER DEFAULT PRIVILEGES FOR ROLE postgres IN SCHEMA strapi GRANT ALL ON SEQUENCES TO strapi_user;


--
-- Name: DEFAULT PRIVILEGES FOR TABLES; Type: DEFAULT ACL; Schema: strapi; Owner: postgres
--

ALTER DEFAULT PRIVILEGES FOR ROLE postgres IN SCHEMA strapi GRANT SELECT,INSERT,DELETE,UPDATE ON TABLES TO strapi_user;


--
-- PostgreSQL database dump complete
--

\unrestrict hLzJ9kkj3SRK2JquFmQbjKQYyde4do4rB5INSFE3e4pM1Qc1mkbtJ6x7ExwZ3y4

