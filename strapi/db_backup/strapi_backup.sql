--
-- PostgreSQL database dump
--

\restrict Fssl4580rtJR7IrOzMMTeUZxDXaGrpYZrl8xodQerYdO35NBpFZcnu9M6C2dhLh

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
    locale character varying(255)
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
-- Name: shows; Type: TABLE; Schema: strapi; Owner: strapi_user
--

CREATE TABLE strapi.shows (
    id integer NOT NULL,
    document_id character varying(255),
    title character varying(255),
    description text,
    start timestamp(6) without time zone,
    ends timestamp(6) without time zone,
    created_at timestamp(6) without time zone,
    updated_at timestamp(6) without time zone,
    published_at timestamp(6) without time zone,
    created_by_id integer,
    updated_by_id integer,
    locale character varying(255)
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
843	ggpeukr3r67prk445effxdfh	plugin::content-releases.read	{}	\N	{}	[]	2026-03-06 15:42:12.368	2026-03-06 15:42:12.368	2026-03-06 15:42:12.368	\N	\N	\N
844	kcuwhc09kk859pkd6r44u226	plugin::content-releases.create	{}	\N	{}	[]	2026-03-06 15:42:12.61	2026-03-06 15:42:12.61	2026-03-06 15:42:12.61	\N	\N	\N
845	prjqsi6u0m23joyqvsub7hhj	plugin::content-releases.update	{}	\N	{}	[]	2026-03-06 15:42:12.83	2026-03-06 15:42:12.83	2026-03-06 15:42:12.831	\N	\N	\N
846	lpjd7ez2oztl8h4cz7mcpb3f	plugin::content-releases.delete	{}	\N	{}	[]	2026-03-06 15:42:13.052	2026-03-06 15:42:13.052	2026-03-06 15:42:13.052	\N	\N	\N
861	yx3mbz97yklhj54cbdcnit86	plugin::content-manager.explorer.create	{}	api::track.track	{"fields": ["Title", "episode_id", "tracklist_items", "tracklist_items_import"]}	[]	2026-03-06 16:44:06.454	2026-03-06 16:44:06.454	2026-03-06 16:44:06.454	\N	\N	\N
862	ifko9pvk0asmnp7cj6filrey	plugin::content-manager.explorer.read	{}	api::track.track	{"fields": ["Title", "episode_id", "tracklist_items", "tracklist_items_import"]}	[]	2026-03-06 16:44:06.713	2026-03-06 16:44:06.713	2026-03-06 16:44:06.713	\N	\N	\N
863	h2gy336s6czchvt238e98kuj	plugin::content-manager.explorer.update	{}	api::track.track	{"fields": ["Title", "episode_id", "tracklist_items", "tracklist_items_import"]}	[]	2026-03-06 16:44:06.97	2026-03-06 16:44:06.97	2026-03-06 16:44:06.97	\N	\N	\N
869	j3p8ynlh59n4x8q66q9ad94v	plugin::content-manager.explorer.create	{}	plugin::users-permissions.user	{"fields": ["username", "email", "provider", "password", "resetPasswordToken", "confirmationToken", "confirmed", "blocked", "role", "first_name", "last_name", "phone_number", "userStatus"]}	[]	2026-03-07 00:36:11.192	2026-03-07 00:36:11.192	2026-03-07 00:36:11.195	\N	\N	\N
870	s5wthy9bo489jrt728j0ynef	plugin::content-manager.explorer.read	{}	plugin::users-permissions.user	{"fields": ["username", "email", "provider", "password", "resetPasswordToken", "confirmationToken", "confirmed", "blocked", "role", "first_name", "last_name", "phone_number", "userStatus"]}	[]	2026-03-07 00:36:11.469	2026-03-07 00:36:11.469	2026-03-07 00:36:11.469	\N	\N	\N
871	jfogrg1anspaojij8ju1hdyn	plugin::content-manager.explorer.update	{}	plugin::users-permissions.user	{"fields": ["username", "email", "provider", "password", "resetPasswordToken", "confirmationToken", "confirmed", "blocked", "role", "first_name", "last_name", "phone_number", "userStatus"]}	[]	2026-03-07 00:36:11.731	2026-03-07 00:36:11.731	2026-03-07 00:36:11.732	\N	\N	\N
818	dg2vrhmpwqyjy2gdcmjxg3rt	plugin::upload.settings.read	{}	\N	{}	["admin::is-creator"]	2026-03-05 15:30:30.042	2026-03-05 15:30:30.042	2026-03-05 15:30:30.042	\N	\N	\N
394	oiqvlal9sdzzill72areqslu	plugin::content-manager.explorer.update	{}	api::episode.episode	{"fields": ["Title", "showId", "track_id"]}	["admin::is-creator"]	2026-02-26 16:13:00.522	2026-02-26 16:13:00.522	2026-02-26 16:13:00.522	\N	\N	\N
395	ad5yxzk90ds9fsf2dj136an4	plugin::content-manager.explorer.delete	{}	api::episode.episode	{}	["admin::is-creator"]	2026-02-26 16:13:00.757	2026-02-26 16:13:00.757	2026-02-26 16:13:00.757	\N	\N	\N
396	qylesbz71ly08kh0xd2nsgx8	plugin::content-manager.explorer.publish	{}	api::episode.episode	{}	["admin::is-creator"]	2026-02-26 16:13:00.992	2026-02-26 16:13:00.992	2026-02-26 16:13:00.992	\N	\N	\N
399	y9mlgddx6t9vp4tlry31vjey	plugin::content-manager.explorer.delete	{}	api::show.show	{}	["admin::is-creator"]	2026-02-26 16:13:01.717	2026-02-26 16:13:01.717	2026-02-26 16:13:01.718	\N	\N	\N
400	leb8owvnmj5lxtuohkr53u4s	plugin::content-manager.explorer.publish	{}	api::show.show	{}	["admin::is-creator"]	2026-02-26 16:13:01.974	2026-02-26 16:13:01.974	2026-02-26 16:13:01.975	\N	\N	\N
850	qnxibsvkfe8rxokmxz0rwu7p	plugin::content-releases.publish	{}	\N	{}	[]	2026-03-06 15:43:24.939	2026-03-06 15:43:24.939	2026-03-06 15:43:24.94	\N	\N	\N
406	zbkwjldvu5szf9tqg6eqprrj	plugin::content-manager.explorer.delete	{}	api::tag.tag	{}	["admin::is-creator"]	2026-02-26 16:13:03.525	2026-02-26 16:13:03.525	2026-02-26 16:13:03.525	\N	\N	\N
407	zd97nyg4g6p6c4992j7hga7t	plugin::content-manager.explorer.publish	{}	api::tag.tag	{}	["admin::is-creator"]	2026-02-26 16:13:03.757	2026-02-26 16:13:03.757	2026-02-26 16:13:03.757	\N	\N	\N
864	o3qd70kfb2fympm2te5mkkkt	plugin::content-manager.explorer.create	{}	api::track.track	{"fields": ["Title", "episode_id", "tracklist_items", "tracklist_items_import"]}	["admin::is-creator", "admin::has-same-role-as-creator"]	2026-03-06 16:45:11.084	2026-03-06 16:45:11.084	2026-03-06 16:45:11.084	\N	\N	\N
865	r9olwxdg1zfbowxmeviv04ga	plugin::content-manager.explorer.read	{}	api::track.track	{"fields": ["Title", "episode_id", "tracklist_items", "tracklist_items_import"]}	["admin::is-creator"]	2026-03-06 16:45:11.32	2026-03-06 16:45:11.32	2026-03-06 16:45:11.32	\N	\N	\N
866	l955je9gxpw7b5qxdfn9ufke	plugin::content-manager.explorer.update	{}	api::track.track	{"fields": ["Title", "episode_id", "tracklist_items", "tracklist_items_import"]}	["admin::is-creator"]	2026-03-06 16:45:11.573	2026-03-06 16:45:11.573	2026-03-06 16:45:11.573	\N	\N	\N
411	poryx3nktvstockzsp6jij8w	plugin::content-manager.explorer.delete	{}	api::track.track	{}	["admin::is-creator"]	2026-02-26 16:13:04.712	2026-02-26 16:13:04.712	2026-02-26 16:13:04.713	\N	\N	\N
412	g0qqq62jnjhxe4bynysxfe4o	plugin::content-manager.explorer.publish	{}	api::track.track	{}	["admin::is-creator"]	2026-02-26 16:13:04.947	2026-02-26 16:13:04.947	2026-02-26 16:13:04.947	\N	\N	\N
753	xg8vu04kqvbzklnye6j0okpu	plugin::content-manager.explorer.read	{}	api::tag.tag	{"fields": ["name"]}	["admin::is-creator", "admin::has-same-role-as-creator"]	2026-03-04 00:17:24.225	2026-03-04 00:17:24.225	2026-03-04 00:17:24.226	\N	\N	\N
68	ntbnpkrf1s9wt71uxtimg2t4	plugin::content-manager.explorer.create	{}	api::episode.episode	{"fields": ["Title", "showId", "track_id"]}	[]	2026-02-25 01:27:05.992	2026-02-25 01:27:05.992	2026-02-25 01:27:05.992	\N	\N	\N
73	uwpk2ia9243j5lrd59vzf7nb	plugin::content-manager.explorer.create	{}	api::tracklist-item.tracklist-item	{"fields": ["Order", "Title", "Artist", "Album", "Player", "Source", "Started", "Stopped", "PlayTime", "track_id"]}	[]	2026-02-25 01:27:07.238	2026-02-25 01:27:07.238	2026-02-25 01:27:07.238	\N	\N	\N
75	cjky5zx0bp3hi6d6c6iwk0vg	plugin::content-manager.explorer.read	{}	api::episode.episode	{"fields": ["Title", "showId", "track_id"]}	[]	2026-02-25 01:27:07.75	2026-02-25 01:27:07.75	2026-02-25 01:27:07.75	\N	\N	\N
397	e43mly2eqahoy665kicz1fwp	plugin::content-manager.explorer.read	{}	api::show.show	{"fields": ["Title", "Description", "episodes", "ImageUrl", "Start", "Ends", "tags"]}	["admin::is-creator"]	2026-02-26 16:13:01.229	2026-03-02 22:44:30.862	2026-02-26 16:13:01.229	\N	\N	\N
398	pjhca5akhq2se0yvgnvyayvl	plugin::content-manager.explorer.update	{}	api::show.show	{"fields": ["Title", "Description", "episodes", "ImageUrl", "Start", "Ends", "tags"]}	["admin::is-creator"]	2026-02-26 16:13:01.467	2026-03-02 22:44:30.862	2026-02-26 16:13:01.468	\N	\N	\N
405	oyv3x1qgnloyyxsm1znzkhsd	plugin::content-manager.explorer.update	{}	api::tag.tag	{"fields": ["name"]}	["admin::is-creator"]	2026-02-26 16:13:03.266	2026-03-02 22:48:09.887	2026-02-26 16:13:03.267	\N	\N	\N
80	ggvchp1anq1g2izn3aavum2k	plugin::content-manager.explorer.read	{}	api::tracklist-item.tracklist-item	{"fields": ["Order", "Title", "Artist", "Album", "Player", "Source", "Started", "Stopped", "PlayTime", "track_id"]}	[]	2026-02-25 01:27:09.055	2026-02-25 01:27:09.055	2026-02-25 01:27:09.056	\N	\N	\N
852	pc5h4c5pzjg5gy5ejeh5vdop	plugin::content-releases.delete-action	{}	\N	{}	[]	2026-03-06 15:46:50.767	2026-03-06 15:46:50.767	2026-03-06 15:46:50.767	\N	\N	\N
82	g9wkt46xjg2s1mtmvttxf85g	plugin::content-manager.explorer.update	{}	api::episode.episode	{"fields": ["Title", "showId", "track_id"]}	[]	2026-02-25 01:27:09.572	2026-02-25 01:27:09.572	2026-02-25 01:27:09.572	\N	\N	\N
853	clt48e90oiud938xyodpshz7	plugin::content-releases.create-action	{}	\N	{}	[]	2026-03-06 15:46:50.996	2026-03-06 15:46:50.996	2026-03-06 15:46:50.996	\N	\N	\N
854	nhnzfdfy8uusqm9n4ei0to43	plugin::upload.assets.create	{}	\N	{}	["admin::is-creator", "admin::has-same-role-as-creator"]	2026-03-06 15:46:51.222	2026-03-06 15:46:51.222	2026-03-06 15:46:51.222	\N	\N	\N
855	n13ww163yd92u42klh5bv67a	plugin::content-manager.explorer.create	{}	api::episode.episode	{"fields": ["Title", "showId", "track_id"]}	["admin::is-creator", "admin::has-same-role-as-creator"]	2026-03-06 15:46:51.446	2026-03-06 15:46:51.446	2026-03-06 15:46:51.447	\N	\N	\N
856	ihxvdenfdg4n5k723iybvs8q	plugin::content-manager.explorer.create	{}	api::show.show	{"fields": ["Title", "Description", "episodes", "ImageUrl", "Start", "Ends", "tags"]}	["admin::is-creator", "admin::has-same-role-as-creator"]	2026-03-06 15:46:51.681	2026-03-06 15:46:51.681	2026-03-06 15:46:51.681	\N	\N	\N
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
758	bxkepjnkdj5ytygyloskp0s3	plugin::content-manager.explorer.read	{}	plugin::users-permissions.user	{"fields": ["username", "email", "provider", "password", "resetPasswordToken", "confirmationToken", "confirmed", "blocked", "role", "first_name", "last_name", "phone_number"]}	[]	2026-03-04 00:45:06.457	2026-03-04 20:22:58.976	2026-03-04 00:45:06.457	\N	\N	\N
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
822	ij5qgck22sztm2qyl006ezi1	plugin::content-releases.read	{}	\N	{}	[]	2026-03-05 16:45:49.56	2026-03-05 16:45:49.56	2026-03-05 16:45:49.561	\N	\N	\N
823	fpnkmzrgpr31x0eevn48bc10	plugin::content-releases.create	{}	\N	{}	[]	2026-03-05 16:45:49.793	2026-03-05 16:45:49.793	2026-03-05 16:45:49.793	\N	\N	\N
824	onya1wnxlq2vdtyciy950ub0	plugin::content-releases.update	{}	\N	{}	[]	2026-03-05 16:45:50.009	2026-03-05 16:45:50.009	2026-03-05 16:45:50.01	\N	\N	\N
825	rw44owgesu0qkspow6rpxaxa	plugin::content-releases.delete	{}	\N	{}	[]	2026-03-05 16:45:50.229	2026-03-05 16:45:50.229	2026-03-05 16:45:50.23	\N	\N	\N
826	fikjgcg59wlqoj9b7i7vwpev	plugin::content-releases.publish	{}	\N	{}	[]	2026-03-05 16:45:50.447	2026-03-05 16:45:50.447	2026-03-05 16:45:50.447	\N	\N	\N
827	hyuf7azgx2ath5wlw4oj2615	plugin::content-releases.delete-action	{}	\N	{}	[]	2026-03-05 16:45:50.657	2026-03-05 16:45:50.657	2026-03-05 16:45:50.658	\N	\N	\N
828	bxszlvwtouqkgtzafzhp6r1b	plugin::content-releases.create-action	{}	\N	{}	[]	2026-03-05 16:45:50.872	2026-03-05 16:45:50.872	2026-03-05 16:45:50.872	\N	\N	\N
829	xkocardk4n7ks1u7zg5fcqjr	plugin::content-releases.settings.read	{}	\N	{}	[]	2026-03-05 16:45:51.086	2026-03-05 16:45:51.086	2026-03-05 16:45:51.087	\N	\N	\N
830	y6f50g8qct1st692hufe6agc	plugin::content-releases.settings.update	{}	\N	{}	[]	2026-03-05 16:45:51.312	2026-03-05 16:45:51.312	2026-03-05 16:45:51.313	\N	\N	\N
831	cmp6mls1xjvck4x9c4oyg0g6	admin::provider-login.read	{}	\N	{}	[]	2026-03-05 16:45:51.524	2026-03-05 16:45:51.524	2026-03-05 16:45:51.524	\N	\N	\N
832	vk7jgmk3nknleeqhjvc4ut34	admin::provider-login.update	{}	\N	{}	[]	2026-03-05 16:45:51.738	2026-03-05 16:45:51.738	2026-03-05 16:45:51.738	\N	\N	\N
859	lzg71ncv9ib7kj5982v0gyfn	plugin::content-manager.explorer.create	{}	api::tracklist-item.tracklist-item	{"fields": ["Order", "Title", "Artist", "Album", "Player", "Source", "Started", "Stopped", "PlayTime", "track_id"]}	["admin::is-creator", "admin::has-same-role-as-creator"]	2026-03-06 15:46:52.409	2026-03-06 15:46:52.409	2026-03-06 15:46:52.409	\N	\N	\N
745	rx4i11ftmcqxyw3wowrtiqj4	plugin::content-manager.explorer.create	{}	api::show.show	{"fields": ["Title", "Description", "episodes", "ImageUrl", "Start", "Ends", "tags"]}	[]	2026-03-03 11:54:45.123	2026-03-03 11:54:45.123	2026-03-03 11:54:45.125	\N	\N	\N
746	qp37nnywl051a4gidphv4iwo	plugin::content-manager.explorer.create	{}	api::tag.tag	{"fields": ["name"]}	[]	2026-03-03 11:54:45.357	2026-03-03 11:54:45.357	2026-03-03 11:54:45.357	\N	\N	\N
747	qvsr5a82a65bpdi3s0fgzwls	plugin::content-manager.explorer.read	{}	api::show.show	{"fields": ["Title", "Description", "episodes", "ImageUrl", "Start", "Ends", "tags"]}	[]	2026-03-03 11:54:45.589	2026-03-03 11:54:45.589	2026-03-03 11:54:45.59	\N	\N	\N
748	y5cwnp8033lh6vnesx88007q	plugin::content-manager.explorer.read	{}	api::tag.tag	{"fields": ["name"]}	[]	2026-03-03 11:54:45.821	2026-03-03 11:54:45.821	2026-03-03 11:54:45.821	\N	\N	\N
749	opbm14a9mwe5b4a25idv9oby	plugin::content-manager.explorer.update	{}	api::show.show	{"fields": ["Title", "Description", "episodes", "ImageUrl", "Start", "Ends", "tags"]}	[]	2026-03-03 11:54:46.051	2026-03-03 11:54:46.051	2026-03-03 11:54:46.052	\N	\N	\N
750	r3w40mcq9v5fcy549a584y2x	plugin::content-manager.explorer.update	{}	api::tag.tag	{"fields": ["name"]}	[]	2026-03-03 11:54:46.285	2026-03-03 11:54:46.285	2026-03-03 11:54:46.285	\N	\N	\N
773	pj15k1pkwr0y9n6ojppn2par	admin::api-tokens.access	{}	\N	{}	[]	2026-03-04 21:20:41.983	2026-03-04 21:20:41.983	2026-03-04 21:20:41.983	\N	\N	\N
774	k6wpzg3xpcwecvfks4u02tmh	admin::api-tokens.create	{}	\N	{}	[]	2026-03-04 21:20:42.257	2026-03-04 21:20:42.257	2026-03-04 21:20:42.257	\N	\N	\N
775	ek9tjsmabwcgrg088u6y8l83	admin::api-tokens.read	{}	\N	{}	[]	2026-03-04 21:20:42.511	2026-03-04 21:20:42.511	2026-03-04 21:20:42.512	\N	\N	\N
834	mcem46vqrkl55mi5mtcp3or5	plugin::content-manager.explorer.read	{}	api::episode.episode	{"fields": ["Title", "showId", "track_id"]}	["admin::is-creator"]	2026-03-06 15:38:34.66	2026-03-06 15:38:34.66	2026-03-06 15:38:34.66	\N	\N	\N
790	dioxrmha138srccfj3vc2ooh	plugin::upload.read	{}	\N	{}	["admin::is-creator"]	2026-03-04 22:09:32.941	2026-03-04 22:09:32.941	2026-03-04 22:09:32.942	\N	\N	\N
792	p575axj5cc4thmocpk1z2aci	plugin::upload.assets.update	{}	\N	{}	["admin::is-creator"]	2026-03-04 22:09:33.466	2026-03-04 22:09:33.466	2026-03-04 22:09:33.466	\N	\N	\N
793	nxf9kz6zqsg8chwj05k5omus	plugin::upload.assets.download	{}	\N	{}	["admin::is-creator"]	2026-03-04 22:09:33.727	2026-03-04 22:09:33.727	2026-03-04 22:09:33.727	\N	\N	\N
794	q9jflv907ljhlx0xs1d0e1fm	plugin::upload.assets.copy-link	{}	\N	{}	["admin::is-creator"]	2026-03-04 22:09:33.988	2026-03-04 22:09:33.988	2026-03-04 22:09:33.989	\N	\N	\N
840	mg4p1w56ql2hjytb3w78bqt8	plugin::content-manager.explorer.update	{}	api::tracklist-item.tracklist-item	{"fields": ["Order", "Title", "Artist", "Album", "Player", "Source", "Started", "Stopped", "PlayTime", "track_id"]}	["admin::is-creator"]	2026-03-06 15:38:36.104	2026-03-06 15:38:36.104	2026-03-06 15:38:36.105	\N	\N	\N
841	svjecmd2vu8laq2z57bbfjzl	plugin::content-manager.explorer.delete	{}	api::tracklist-item.tracklist-item	{}	["admin::is-creator"]	2026-03-06 15:38:36.342	2026-03-06 15:38:36.342	2026-03-06 15:38:36.342	\N	\N	\N
842	pbaknyijb8dgubylva8s4u92	plugin::content-manager.explorer.publish	{}	api::tracklist-item.tracklist-item	{}	["admin::is-creator"]	2026-03-06 15:38:36.58	2026-03-06 15:38:36.58	2026-03-06 15:38:36.58	\N	\N	\N
860	kk8nhw2s10k9e7b2ruc8f49j	plugin::i18n.locale.read	{}	\N	{}	[]	2026-03-06 16:22:53.733	2026-03-06 16:22:53.733	2026-03-06 16:22:53.733	\N	\N	\N
868	l4p8j9sjgyujpxknhol6lnca	plugin::content-manager.explorer.read	{}	api::tracklist-item.tracklist-item	{"fields": ["Order", "Title", "Artist", "Album", "Player", "Source", "Started", "Stopped", "PlayTime", "track_id"]}	["admin::is-creator"]	2026-03-06 21:53:34.125	2026-03-06 21:53:34.125	2026-03-06 21:53:34.125	\N	\N	\N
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
745	745	1	121
746	746	1	122
747	747	1	123
748	748	1	124
749	749	1	125
750	750	1	126
834	834	4	74
758	758	4	53
773	773	4	54
774	774	4	55
775	775	4	56
840	840	4	80
841	841	4	81
842	842	4	82
850	850	4	87
860	860	4	96
864	864	4	97
865	865	4	98
866	866	4	99
868	868	4	100
68	68	1	2
73	73	1	7
75	75	1	9
80	80	1	14
82	82	1	16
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
818	818	4	69
822	822	1	133
823	823	1	134
824	824	1	135
825	825	1	136
826	826	1	137
827	827	1	138
828	828	1	139
394	394	4	29
395	395	4	30
396	396	4	31
397	397	4	32
398	398	4	33
399	399	4	34
400	400	4	35
829	829	1	140
830	830	1	141
831	831	1	142
832	832	1	143
843	843	4	83
844	844	4	84
845	845	4	85
846	846	4	86
753	753	4	51
852	852	4	88
405	405	4	40
406	406	4	41
407	407	4	42
853	853	4	89
854	854	4	90
855	855	4	91
411	411	4	46
412	412	4	47
856	856	4	92
857	857	4	93
859	859	4	95
861	861	1	144
862	862	1	145
863	863	1	146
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
4	mw9asnwg3uqnhuzj3sesugzz	Moderator	moderator-mm3lnoeh	Created February 26th, 2026	2026-02-26 16:09:56.681	2026-03-06 21:53:33.254	2026-02-26 16:09:56.681	\N	\N	\N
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
8	or5hdh6yt453hnt6nw8abbn3	10.00	2026-03-02 21:59:10	omar@example.com	omarhammad	pi_3T6dYUE4nyeJkaR109pU66ke	2026-03-02 21:59:10.327	2026-03-02 21:59:10.327	2026-03-02 21:59:10.134	\N	\N	\N
9	gwuxwr740yhwua2pecgbms3l	20.00	2026-03-03 10:30:43.525	saif@example.com	saif002	pi_3T6pHpE4nyeJkaR10vwxSxbE	2026-03-03 10:30:43.664	2026-03-03 10:30:43.664	2026-03-03 10:30:43.567	\N	\N	\N
\.


--
-- Data for Name: donations_user_id_lnk; Type: TABLE DATA; Schema: strapi; Owner: strapi_user
--

COPY strapi.donations_user_id_lnk (id, donation_id, user_id) FROM stdin;
9	9	30
\.


--
-- Data for Name: episodes; Type: TABLE DATA; Schema: strapi; Owner: strapi_user
--

COPY strapi.episodes (id, document_id, title, created_at, updated_at, published_at, created_by_id, updated_by_id, locale) FROM stdin;
1	fms71ltbvopzguz8qt8hltgt	Episode 001 Tracklist	2026-03-02 22:35:01.71	2026-03-02 22:35:01.71	\N	1	1	\N
2	fms71ltbvopzguz8qt8hltgt	Episode 001 Tracklist	2026-03-02 22:35:01.71	2026-03-02 22:35:01.71	2026-03-02 22:35:02.849	1	1	\N
5	ajsow3iunezzyccqss6r711j	001 episode 	2026-03-06 15:50:53.618	2026-03-06 16:24:18.083	\N	2	2	\N
\.


--
-- Data for Name: episodes_show_id_lnk; Type: TABLE DATA; Schema: strapi; Owner: strapi_user
--

COPY strapi.episodes_show_id_lnk (id, episode_id, show_id, episode_ord) FROM stdin;
1	1	2	1
4	2	5	1
5	5	6	1
\.


--
-- Data for Name: files; Type: TABLE DATA; Schema: strapi; Owner: strapi_user
--

COPY strapi.files (id, document_id, name, alternative_text, caption, focal_point, width, height, formats, hash, ext, mime, size, url, preview_url, provider, provider_metadata, folder_path, created_at, updated_at, published_at, created_by_id, updated_by_id, locale) FROM stdin;
1	n2zgw0f250pedv6r4f5fkstg	WhatsApp Image 2026-01-07 at 4.07.27 PM.jpeg	\N	\N	\N	1080	1273	{"large": {"ext": ".jpeg", "url": "/uploads/large_Whats_App_Image_2026_01_07_at_4_07_27_PM_d1bc0b4b11.jpeg", "hash": "large_Whats_App_Image_2026_01_07_at_4_07_27_PM_d1bc0b4b11", "mime": "image/jpeg", "name": "large_WhatsApp Image 2026-01-07 at 4.07.27 PM.jpeg", "path": null, "size": 81.19, "width": 848, "height": 1000, "sizeInBytes": 81192}, "small": {"ext": ".jpeg", "url": "/uploads/small_Whats_App_Image_2026_01_07_at_4_07_27_PM_d1bc0b4b11.jpeg", "hash": "small_Whats_App_Image_2026_01_07_at_4_07_27_PM_d1bc0b4b11", "mime": "image/jpeg", "name": "small_WhatsApp Image 2026-01-07 at 4.07.27 PM.jpeg", "path": null, "size": 30.41, "width": 424, "height": 500, "sizeInBytes": 30413}, "medium": {"ext": ".jpeg", "url": "/uploads/medium_Whats_App_Image_2026_01_07_at_4_07_27_PM_d1bc0b4b11.jpeg", "hash": "medium_Whats_App_Image_2026_01_07_at_4_07_27_PM_d1bc0b4b11", "mime": "image/jpeg", "name": "medium_WhatsApp Image 2026-01-07 at 4.07.27 PM.jpeg", "path": null, "size": 54.63, "width": 636, "height": 750, "sizeInBytes": 54626}, "thumbnail": {"ext": ".jpeg", "url": "/uploads/thumbnail_Whats_App_Image_2026_01_07_at_4_07_27_PM_d1bc0b4b11.jpeg", "hash": "thumbnail_Whats_App_Image_2026_01_07_at_4_07_27_PM_d1bc0b4b11", "mime": "image/jpeg", "name": "thumbnail_WhatsApp Image 2026-01-07 at 4.07.27 PM.jpeg", "path": null, "size": 4.86, "width": 132, "height": 156, "sizeInBytes": 4861}}	Whats_App_Image_2026_01_07_at_4_07_27_PM_d1bc0b4b11	.jpeg	image/jpeg	97.58	/uploads/Whats_App_Image_2026_01_07_at_4_07_27_PM_d1bc0b4b11.jpeg	\N	local	\N	/	2026-03-02 13:03:29.81	2026-03-02 13:03:29.81	2026-03-02 13:03:29.811	1	1	\N
4	i3vcyfj07yj7mm63sxra64s8	The-Morning-Show.avif	Reese Witherspoon, Jennifer Aniston, and two men smile on "The Morning Show" set.	Jennifer Aniston and Reese Witherspoon, alongside two co-stars, pose on the vibrant set of "The Morning Show."	\N	\N	\N	\N	The_Morning_Show_d4ed4b6902	.avif	image/avif	58.15	/uploads/The_Morning_Show_d4ed4b6902.avif	\N	local	\N	/	2026-03-06 15:49:14.527	2026-03-06 15:49:21.669	2026-03-06 15:49:14.528	2	2	\N
5	xvxs1wrge0l6pmjot67wzmbm	djtest2.csv	\N	\N	\N	\N	\N	\N	djtest2_c06405b53c	.csv	text/csv	0.42	/uploads/djtest2_c06405b53c.csv	\N	local	\N	/	2026-03-06 22:31:27.727	2026-03-06 22:31:27.727	2026-03-06 22:31:27.727	2	2	\N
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
14	4	6	api::show.show	ImageUrl	1
35	5	21	api::track.track	tracklist_items_import	1
37	5	22	api::track.track	tracklist_items_import	1
38	5	20	api::track.track	tracklist_items_import	1
41	5	23	api::track.track	tracklist_items_import	1
42	5	24	api::track.track	tracklist_items_import	1
44	5	25	api::track.track	tracklist_items_import	1
\.


--
-- Data for Name: i18n_locale; Type: TABLE DATA; Schema: strapi; Owner: strapi_user
--

COPY strapi.i18n_locale (id, document_id, name, code, created_at, updated_at, published_at, created_by_id, updated_by_id, locale) FROM stdin;
1	aswmwdenwwutovxcnfse5642	English (en)	en	2026-02-25 01:26:44.401	2026-02-25 01:26:44.401	2026-02-25 01:26:44.402	\N	\N	\N
\.


--
-- Data for Name: shows; Type: TABLE DATA; Schema: strapi; Owner: strapi_user
--

COPY strapi.shows (id, document_id, title, description, start, ends, created_at, updated_at, published_at, created_by_id, updated_by_id, locale) FROM stdin;
2	ui1bqwqnh2u6eax13zbuogpf	Midnight Frequency	A late-night electronic radio show featuring deep house, melodic techno, and atmospheric soundscapes curated for night drives and coding sessions.	2026-03-06 16:00:00	\N	2026-03-02 22:33:08.118	2026-03-02 22:51:24.615	\N	1	1	\N
5	ui1bqwqnh2u6eax13zbuogpf	Midnight Frequency	A late-night electronic radio show featuring deep house, melodic techno, and atmospheric soundscapes curated for night drives and coding sessions.	2026-03-06 16:00:00	\N	2026-03-02 22:33:08.118	2026-03-02 22:51:24.615	2026-03-02 22:51:26.452	1	1	\N
6	vrumqvrc64fn3xkvoyn0c32w	The Morning Show	News from all over the world 	2026-03-06 00:00:00	\N	2026-03-06 15:50:15.083	2026-03-06 15:50:15.083	\N	2	2	\N
\.


--
-- Data for Name: shows_tags_lnk; Type: TABLE DATA; Schema: strapi; Owner: strapi_user
--

COPY strapi.shows_tags_lnk (id, show_id, tag_id, tag_ord) FROM stdin;
5	5	2	1
6	5	4	2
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
1	imz80wnealotcg3mladd9o5h	api::tracklist-item.tracklist-item.find	2026-03-04 21:23:36.464	2026-03-04 21:23:36.464	2026-03-04 21:23:36.465	\N	\N	\N
2	c8egn09bsy1f78lz1swogdzl	api::tracklist-item.tracklist-item.findOne	2026-03-04 21:23:36.464	2026-03-04 21:23:36.464	2026-03-04 21:23:36.465	\N	\N	\N
3	nqjhshinmdixgeeu7k989fig	api::tracklist-item.tracklist-item.create	2026-03-04 21:23:36.464	2026-03-04 21:23:36.464	2026-03-04 21:23:36.465	\N	\N	\N
4	khweoux427na24sk9qu5l290	api::tracklist-item.tracklist-item.update	2026-03-04 21:23:36.464	2026-03-04 21:23:36.464	2026-03-04 21:23:36.465	\N	\N	\N
5	v091hf5ugts2e8z398qyu7zj	api::tracklist-item.tracklist-item.delete	2026-03-04 21:23:36.464	2026-03-04 21:23:36.464	2026-03-04 21:23:36.466	\N	\N	\N
6	lqfnhnsr0hnuobge7n5w9btl	api::track.track.find	2026-03-04 21:23:36.464	2026-03-04 21:23:36.464	2026-03-04 21:23:36.466	\N	\N	\N
7	q2ol9o5usi6uf0l6so5mbdq4	api::track.track.findOne	2026-03-04 21:23:36.464	2026-03-04 21:23:36.464	2026-03-04 21:23:36.466	\N	\N	\N
8	jdwz592vrow3dqgqhx9iwgxc	api::track.track.update	2026-03-04 21:23:36.464	2026-03-04 21:23:36.464	2026-03-04 21:23:36.466	\N	\N	\N
9	n0m95mz07rvhbww6iy97nt5t	api::track.track.delete	2026-03-04 21:23:36.464	2026-03-04 21:23:36.464	2026-03-04 21:23:36.466	\N	\N	\N
10	gh9obzz8q4imzzpiwu44tw2h	api::track.track.create	2026-03-04 21:23:36.464	2026-03-04 21:23:36.464	2026-03-04 21:23:36.466	\N	\N	\N
\.


--
-- Data for Name: strapi_api_token_permissions_token_lnk; Type: TABLE DATA; Schema: strapi; Owner: strapi_user
--

COPY strapi.strapi_api_token_permissions_token_lnk (id, api_token_permission_id, api_token_id, api_token_permission_ord) FROM stdin;
1	1	3	1
2	2	3	1
3	3	3	2
4	4	3	2
5	5	3	3
6	6	3	3
7	7	3	4
8	8	3	4
9	9	3	5
10	10	3	5
\.


--
-- Data for Name: strapi_api_tokens; Type: TABLE DATA; Schema: strapi; Owner: strapi_user
--

COPY strapi.strapi_api_tokens (id, document_id, name, description, type, access_key, encrypted_key, last_used_at, expires_at, lifespan, created_at, updated_at, published_at, created_by_id, updated_by_id, locale) FROM stdin;
1	hqi33m2bs7r4gjw6rqjq19ai	Read Only	A default API token with read-only permissions, only used for accessing resources	read-only	aea3e84a937c7794eabf38dbcca56b22230aec31874f41ac4648a04c5da87812931b8a5b168673a38b8f21d8e9cec51bcdbf842bd19e3e5ecec59b9f1a74d7eb	v1:ab13145554ce068e12ff93e8ee863e9c:d7fd9a7f9507383de91a3d89c8caf83f7cc46d6d859cdba93e76d50572e003b4ddc570cecf0d6948e235f9bd5fc9c7170f9bf0358e9894496053f26f5dd99ad631c94a218c8365af7a45b2fb4aa90ef502e49ef71b9ec1e52af8491a41994a79d5f444cf05e426211b2b1fa5bd7c4b1f6e67818e1aab9102ac1929ba6edc96517cd2d26568feca4bab5b33ad3a2f149e389d50b59060a04732e358813c1f97799e7471bde64869de90125b09b96557ea15bd80b0a899374b1eb7ce8ecaad78cc9332f4669d09f8288a77fc74e50492c9158cbb9fb51b3c0d9a3bf104b7c8e1c605b364cc3eb551cc1f5833060e4754956c7f863dfa02af58e7c88c4fafa647d2:0ea21e9f828f3a4d632302f9fa7d432b	\N	\N	\N	2026-02-25 01:27:29.65	2026-02-25 01:27:29.65	2026-02-25 01:27:29.651	\N	\N	\N
2	hkawytzludgtppmy4l33i86t	Full Access	A default API token with full access permissions, used for accessing or modifying resources	full-access	845f1c815cd30654c862014c9a125d72d4820b8ba28ca6b7bf28b067b098d8bdfd422a309cc058ec48b57424ad06f012cf4ae6bea68e89da540df5b1bf789b95	v1:cd2f05d029cf6ad68ac8cd844f10aa2a:d12603f0b23f94907d257a0456d6317ff889de8e7ea7bc2a1fc521ed560a7e64301f0ab706b42e74d91b38892a15ed88ed5f995f9c47d82f293615375ad17e2373578ccf5c55957c0d32ae625969e12437e9777196b1bcee2324115d4917dc2fb90a46742aba21d7118b9a1a5796ea227c1342fc4046bd4837943d39c5af38894c9222e5e653b80ade1d29902a605126c57ec6dcdc7a2ca9820ecdc7d1e72868f33888b9254c5a1e15f550c73196187fdc6301980f67b5acf127fe2b30a030005ae47bf37658f2905f944f21b7656287a6bce96002ccd9178bff944310c603ae3540ccfeb1ee6074d882afbcf06f9372c2c3942842f2ccb58865db295ab31df8:272881a131fb13884107a3629241b051	\N	\N	\N	2026-02-25 01:27:29.907	2026-03-04 21:27:38.414	2026-02-25 01:27:29.908	\N	\N	\N
3	aubf0a7cmn0rxwaadpnw8dbt	tracklist_items_token	This token is mainly used by Moderators to request to add new tracklists and tracklist items, so they have full control on thoses content types	custom	27ecfd041616672355a3358b0a9e388a8faafafbd6ac8bdef17b07ea5cb74c5616c4de3d25303b4fcbd91ae13c23ecb1ab1d930b2e88bacdf3494a65334982d3	v1:bdd893e1025211bf27fb9755ca85a105:ac8e8861bc26e9d82fa08c846d8c3eae8eda6e7683b2cd1c692ac1972694cef7f43a6039f832fe49bda7eae1783c1c06733024aec779fa7bd2c5c8c38ec68e070688a0282a297eb4c9ae10a4ddc4b424f610b324fa3b1ac5a212efe3a598eadbcbd808e5d9628561a98e5ec790d2b3d81ca82a7463faa773a34123aef117e8646d961739a73d05a6e1313c6c81b39006bff5f342225af4791ac086fc5811670713a676a8c82ca55b4b768843ee456b9a4b19bef1804e560ec9be1694e7dfb2789bfd606208b78aa653f9809b4e2ed1021255b68fc00bbfeabecde48d1420568aa2828229ddb1a0c29973b5492ecedf3f67b5ac5cac207bf984e527dc57383d20:15dd2a39441689216dd1bee5c34c5e3f	\N	\N	\N	2026-03-04 21:23:36.243	2026-03-05 14:39:39.138	2026-03-04 21:23:36.244	\N	\N	\N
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
2	strapi_content_types_schema	{"plugin::upload.file":{"collectionName":"files","info":{"singularName":"file","pluralName":"files","displayName":"File","description":""},"options":{"draftAndPublish":false},"pluginOptions":{"content-manager":{"visible":false},"content-type-builder":{"visible":false}},"attributes":{"name":{"type":"string","configurable":false,"required":true},"alternativeText":{"type":"text","configurable":false},"caption":{"type":"text","configurable":false},"focalPoint":{"type":"json","configurable":false},"width":{"type":"integer","configurable":false},"height":{"type":"integer","configurable":false},"formats":{"type":"json","configurable":false},"hash":{"type":"string","configurable":false,"required":true},"ext":{"type":"string","configurable":false},"mime":{"type":"string","configurable":false,"required":true},"size":{"type":"decimal","configurable":false,"required":true},"url":{"type":"text","configurable":false,"required":true},"previewUrl":{"type":"text","configurable":false},"provider":{"type":"string","configurable":false,"required":true},"provider_metadata":{"type":"json","configurable":false},"related":{"type":"relation","relation":"morphToMany","configurable":false},"folder":{"type":"relation","relation":"manyToOne","target":"plugin::upload.folder","inversedBy":"files","private":true},"folderPath":{"type":"string","minLength":1,"required":true,"private":true,"searchable":false},"createdAt":{"type":"datetime"},"updatedAt":{"type":"datetime"},"publishedAt":{"type":"datetime","configurable":false,"writable":true,"visible":true},"createdBy":{"type":"relation","relation":"oneToOne","target":"admin::user","configurable":false,"writable":false,"visible":false,"useJoinTable":false,"private":true},"updatedBy":{"type":"relation","relation":"oneToOne","target":"admin::user","configurable":false,"writable":false,"visible":false,"useJoinTable":false,"private":true},"locale":{"writable":true,"private":true,"configurable":false,"visible":false,"type":"string"},"localizations":{"type":"relation","relation":"oneToMany","target":"plugin::upload.file","writable":false,"private":true,"configurable":false,"visible":false,"unstable_virtual":true,"joinColumn":{"name":"document_id","referencedColumn":"document_id","referencedTable":"files"}}},"indexes":[{"name":"upload_files_folder_path_index","columns":["folder_path"],"type":null},{"name":"upload_files_created_at_index","columns":["created_at"],"type":null},{"name":"upload_files_updated_at_index","columns":["updated_at"],"type":null},{"name":"upload_files_name_index","columns":["name"],"type":null},{"name":"upload_files_size_index","columns":["size"],"type":null},{"name":"upload_files_ext_index","columns":["ext"],"type":null}],"plugin":"upload","globalId":"UploadFile","uid":"plugin::upload.file","modelType":"contentType","kind":"collectionType","__schema__":{"collectionName":"files","info":{"singularName":"file","pluralName":"files","displayName":"File","description":""},"options":{},"pluginOptions":{"content-manager":{"visible":false},"content-type-builder":{"visible":false}},"attributes":{"name":{"type":"string","configurable":false,"required":true},"alternativeText":{"type":"text","configurable":false},"caption":{"type":"text","configurable":false},"focalPoint":{"type":"json","configurable":false},"width":{"type":"integer","configurable":false},"height":{"type":"integer","configurable":false},"formats":{"type":"json","configurable":false},"hash":{"type":"string","configurable":false,"required":true},"ext":{"type":"string","configurable":false},"mime":{"type":"string","configurable":false,"required":true},"size":{"type":"decimal","configurable":false,"required":true},"url":{"type":"text","configurable":false,"required":true},"previewUrl":{"type":"text","configurable":false},"provider":{"type":"string","configurable":false,"required":true},"provider_metadata":{"type":"json","configurable":false},"related":{"type":"relation","relation":"morphToMany","configurable":false},"folder":{"type":"relation","relation":"manyToOne","target":"plugin::upload.folder","inversedBy":"files","private":true},"folderPath":{"type":"string","minLength":1,"required":true,"private":true,"searchable":false}},"kind":"collectionType"},"modelName":"file"},"plugin::upload.folder":{"collectionName":"upload_folders","info":{"singularName":"folder","pluralName":"folders","displayName":"Folder"},"options":{"draftAndPublish":false},"pluginOptions":{"content-manager":{"visible":false},"content-type-builder":{"visible":false}},"attributes":{"name":{"type":"string","minLength":1,"required":true},"pathId":{"type":"integer","unique":true,"required":true},"parent":{"type":"relation","relation":"manyToOne","target":"plugin::upload.folder","inversedBy":"children"},"children":{"type":"relation","relation":"oneToMany","target":"plugin::upload.folder","mappedBy":"parent"},"files":{"type":"relation","relation":"oneToMany","target":"plugin::upload.file","mappedBy":"folder"},"path":{"type":"string","minLength":1,"required":true},"createdAt":{"type":"datetime"},"updatedAt":{"type":"datetime"},"publishedAt":{"type":"datetime","configurable":false,"writable":true,"visible":true},"createdBy":{"type":"relation","relation":"oneToOne","target":"admin::user","configurable":false,"writable":false,"visible":false,"useJoinTable":false,"private":true},"updatedBy":{"type":"relation","relation":"oneToOne","target":"admin::user","configurable":false,"writable":false,"visible":false,"useJoinTable":false,"private":true},"locale":{"writable":true,"private":true,"configurable":false,"visible":false,"type":"string"},"localizations":{"type":"relation","relation":"oneToMany","target":"plugin::upload.folder","writable":false,"private":true,"configurable":false,"visible":false,"unstable_virtual":true,"joinColumn":{"name":"document_id","referencedColumn":"document_id","referencedTable":"upload_folders"}}},"indexes":[{"name":"upload_folders_path_id_index","columns":["path_id"],"type":"unique"},{"name":"upload_folders_path_index","columns":["path"],"type":"unique"}],"plugin":"upload","globalId":"UploadFolder","uid":"plugin::upload.folder","modelType":"contentType","kind":"collectionType","__schema__":{"collectionName":"upload_folders","info":{"singularName":"folder","pluralName":"folders","displayName":"Folder"},"options":{},"pluginOptions":{"content-manager":{"visible":false},"content-type-builder":{"visible":false}},"attributes":{"name":{"type":"string","minLength":1,"required":true},"pathId":{"type":"integer","unique":true,"required":true},"parent":{"type":"relation","relation":"manyToOne","target":"plugin::upload.folder","inversedBy":"children"},"children":{"type":"relation","relation":"oneToMany","target":"plugin::upload.folder","mappedBy":"parent"},"files":{"type":"relation","relation":"oneToMany","target":"plugin::upload.file","mappedBy":"folder"},"path":{"type":"string","minLength":1,"required":true}},"kind":"collectionType"},"modelName":"folder"},"plugin::i18n.locale":{"info":{"singularName":"locale","pluralName":"locales","collectionName":"locales","displayName":"Locale","description":""},"options":{"draftAndPublish":false},"pluginOptions":{"content-manager":{"visible":false},"content-type-builder":{"visible":false}},"attributes":{"name":{"type":"string","min":1,"max":50,"configurable":false},"code":{"type":"string","unique":true,"configurable":false},"createdAt":{"type":"datetime"},"updatedAt":{"type":"datetime"},"publishedAt":{"type":"datetime","configurable":false,"writable":true,"visible":true},"createdBy":{"type":"relation","relation":"oneToOne","target":"admin::user","configurable":false,"writable":false,"visible":false,"useJoinTable":false,"private":true},"updatedBy":{"type":"relation","relation":"oneToOne","target":"admin::user","configurable":false,"writable":false,"visible":false,"useJoinTable":false,"private":true},"locale":{"writable":true,"private":true,"configurable":false,"visible":false,"type":"string"},"localizations":{"type":"relation","relation":"oneToMany","target":"plugin::i18n.locale","writable":false,"private":true,"configurable":false,"visible":false,"unstable_virtual":true,"joinColumn":{"name":"document_id","referencedColumn":"document_id","referencedTable":"i18n_locale"}}},"plugin":"i18n","collectionName":"i18n_locale","globalId":"I18NLocale","uid":"plugin::i18n.locale","modelType":"contentType","kind":"collectionType","__schema__":{"collectionName":"i18n_locale","info":{"singularName":"locale","pluralName":"locales","collectionName":"locales","displayName":"Locale","description":""},"options":{},"pluginOptions":{"content-manager":{"visible":false},"content-type-builder":{"visible":false}},"attributes":{"name":{"type":"string","min":1,"max":50,"configurable":false},"code":{"type":"string","unique":true,"configurable":false}},"kind":"collectionType"},"modelName":"locale"},"plugin::content-releases.release":{"collectionName":"strapi_releases","info":{"singularName":"release","pluralName":"releases","displayName":"Release"},"options":{"draftAndPublish":false},"pluginOptions":{"content-manager":{"visible":false},"content-type-builder":{"visible":false}},"attributes":{"name":{"type":"string","required":true},"releasedAt":{"type":"datetime"},"scheduledAt":{"type":"datetime"},"timezone":{"type":"string"},"status":{"type":"enumeration","enum":["ready","blocked","failed","done","empty"],"required":true},"actions":{"type":"relation","relation":"oneToMany","target":"plugin::content-releases.release-action","mappedBy":"release"},"createdAt":{"type":"datetime"},"updatedAt":{"type":"datetime"},"publishedAt":{"type":"datetime","configurable":false,"writable":true,"visible":true},"createdBy":{"type":"relation","relation":"oneToOne","target":"admin::user","configurable":false,"writable":false,"visible":false,"useJoinTable":false,"private":true},"updatedBy":{"type":"relation","relation":"oneToOne","target":"admin::user","configurable":false,"writable":false,"visible":false,"useJoinTable":false,"private":true},"locale":{"writable":true,"private":true,"configurable":false,"visible":false,"type":"string"},"localizations":{"type":"relation","relation":"oneToMany","target":"plugin::content-releases.release","writable":false,"private":true,"configurable":false,"visible":false,"unstable_virtual":true,"joinColumn":{"name":"document_id","referencedColumn":"document_id","referencedTable":"strapi_releases"}}},"plugin":"content-releases","globalId":"ContentReleasesRelease","uid":"plugin::content-releases.release","modelType":"contentType","kind":"collectionType","__schema__":{"collectionName":"strapi_releases","info":{"singularName":"release","pluralName":"releases","displayName":"Release"},"options":{"draftAndPublish":false},"pluginOptions":{"content-manager":{"visible":false},"content-type-builder":{"visible":false}},"attributes":{"name":{"type":"string","required":true},"releasedAt":{"type":"datetime"},"scheduledAt":{"type":"datetime"},"timezone":{"type":"string"},"status":{"type":"enumeration","enum":["ready","blocked","failed","done","empty"],"required":true},"actions":{"type":"relation","relation":"oneToMany","target":"plugin::content-releases.release-action","mappedBy":"release"}},"kind":"collectionType"},"modelName":"release"},"plugin::content-releases.release-action":{"collectionName":"strapi_release_actions","info":{"singularName":"release-action","pluralName":"release-actions","displayName":"Release Action"},"options":{"draftAndPublish":false},"pluginOptions":{"content-manager":{"visible":false},"content-type-builder":{"visible":false}},"attributes":{"type":{"type":"enumeration","enum":["publish","unpublish"],"required":true},"contentType":{"type":"string","required":true},"entryDocumentId":{"type":"string"},"locale":{"writable":true,"private":true,"configurable":false,"visible":false,"type":"string"},"release":{"type":"relation","relation":"manyToOne","target":"plugin::content-releases.release","inversedBy":"actions"},"isEntryValid":{"type":"boolean"},"createdAt":{"type":"datetime"},"updatedAt":{"type":"datetime"},"publishedAt":{"type":"datetime","configurable":false,"writable":true,"visible":true},"createdBy":{"type":"relation","relation":"oneToOne","target":"admin::user","configurable":false,"writable":false,"visible":false,"useJoinTable":false,"private":true},"updatedBy":{"type":"relation","relation":"oneToOne","target":"admin::user","configurable":false,"writable":false,"visible":false,"useJoinTable":false,"private":true},"localizations":{"type":"relation","relation":"oneToMany","target":"plugin::content-releases.release-action","writable":false,"private":true,"configurable":false,"visible":false,"unstable_virtual":true,"joinColumn":{"name":"document_id","referencedColumn":"document_id","referencedTable":"strapi_release_actions"}}},"plugin":"content-releases","globalId":"ContentReleasesReleaseAction","uid":"plugin::content-releases.release-action","modelType":"contentType","kind":"collectionType","__schema__":{"collectionName":"strapi_release_actions","info":{"singularName":"release-action","pluralName":"release-actions","displayName":"Release Action"},"options":{"draftAndPublish":false},"pluginOptions":{"content-manager":{"visible":false},"content-type-builder":{"visible":false}},"attributes":{"type":{"type":"enumeration","enum":["publish","unpublish"],"required":true},"contentType":{"type":"string","required":true},"entryDocumentId":{"type":"string"},"locale":{"type":"string"},"release":{"type":"relation","relation":"manyToOne","target":"plugin::content-releases.release","inversedBy":"actions"},"isEntryValid":{"type":"boolean"}},"kind":"collectionType"},"modelName":"release-action"},"plugin::review-workflows.workflow":{"collectionName":"strapi_workflows","info":{"name":"Workflow","description":"","singularName":"workflow","pluralName":"workflows","displayName":"Workflow"},"options":{"draftAndPublish":false},"pluginOptions":{"content-manager":{"visible":false},"content-type-builder":{"visible":false}},"attributes":{"name":{"type":"string","required":true,"unique":true},"stages":{"type":"relation","target":"plugin::review-workflows.workflow-stage","relation":"oneToMany","mappedBy":"workflow"},"stageRequiredToPublish":{"type":"relation","target":"plugin::review-workflows.workflow-stage","relation":"oneToOne","required":false},"contentTypes":{"type":"json","required":true,"default":"[]"},"createdAt":{"type":"datetime"},"updatedAt":{"type":"datetime"},"publishedAt":{"type":"datetime","configurable":false,"writable":true,"visible":true},"createdBy":{"type":"relation","relation":"oneToOne","target":"admin::user","configurable":false,"writable":false,"visible":false,"useJoinTable":false,"private":true},"updatedBy":{"type":"relation","relation":"oneToOne","target":"admin::user","configurable":false,"writable":false,"visible":false,"useJoinTable":false,"private":true},"locale":{"writable":true,"private":true,"configurable":false,"visible":false,"type":"string"},"localizations":{"type":"relation","relation":"oneToMany","target":"plugin::review-workflows.workflow","writable":false,"private":true,"configurable":false,"visible":false,"unstable_virtual":true,"joinColumn":{"name":"document_id","referencedColumn":"document_id","referencedTable":"strapi_workflows"}}},"plugin":"review-workflows","globalId":"ReviewWorkflowsWorkflow","uid":"plugin::review-workflows.workflow","modelType":"contentType","kind":"collectionType","__schema__":{"collectionName":"strapi_workflows","info":{"name":"Workflow","description":"","singularName":"workflow","pluralName":"workflows","displayName":"Workflow"},"options":{},"pluginOptions":{"content-manager":{"visible":false},"content-type-builder":{"visible":false}},"attributes":{"name":{"type":"string","required":true,"unique":true},"stages":{"type":"relation","target":"plugin::review-workflows.workflow-stage","relation":"oneToMany","mappedBy":"workflow"},"stageRequiredToPublish":{"type":"relation","target":"plugin::review-workflows.workflow-stage","relation":"oneToOne","required":false},"contentTypes":{"type":"json","required":true,"default":"[]"}},"kind":"collectionType"},"modelName":"workflow"},"plugin::review-workflows.workflow-stage":{"collectionName":"strapi_workflows_stages","info":{"name":"Workflow Stage","description":"","singularName":"workflow-stage","pluralName":"workflow-stages","displayName":"Stages"},"options":{"version":"1.1.0","draftAndPublish":false},"pluginOptions":{"content-manager":{"visible":false},"content-type-builder":{"visible":false}},"attributes":{"name":{"type":"string","configurable":false},"color":{"type":"string","configurable":false,"default":"#4945FF"},"workflow":{"type":"relation","target":"plugin::review-workflows.workflow","relation":"manyToOne","inversedBy":"stages","configurable":false},"permissions":{"type":"relation","target":"admin::permission","relation":"manyToMany","configurable":false},"createdAt":{"type":"datetime"},"updatedAt":{"type":"datetime"},"publishedAt":{"type":"datetime","configurable":false,"writable":true,"visible":true},"createdBy":{"type":"relation","relation":"oneToOne","target":"admin::user","configurable":false,"writable":false,"visible":false,"useJoinTable":false,"private":true},"updatedBy":{"type":"relation","relation":"oneToOne","target":"admin::user","configurable":false,"writable":false,"visible":false,"useJoinTable":false,"private":true},"locale":{"writable":true,"private":true,"configurable":false,"visible":false,"type":"string"},"localizations":{"type":"relation","relation":"oneToMany","target":"plugin::review-workflows.workflow-stage","writable":false,"private":true,"configurable":false,"visible":false,"unstable_virtual":true,"joinColumn":{"name":"document_id","referencedColumn":"document_id","referencedTable":"strapi_workflows_stages"}}},"plugin":"review-workflows","globalId":"ReviewWorkflowsWorkflowStage","uid":"plugin::review-workflows.workflow-stage","modelType":"contentType","kind":"collectionType","__schema__":{"collectionName":"strapi_workflows_stages","info":{"name":"Workflow Stage","description":"","singularName":"workflow-stage","pluralName":"workflow-stages","displayName":"Stages"},"options":{"version":"1.1.0"},"pluginOptions":{"content-manager":{"visible":false},"content-type-builder":{"visible":false}},"attributes":{"name":{"type":"string","configurable":false},"color":{"type":"string","configurable":false,"default":"#4945FF"},"workflow":{"type":"relation","target":"plugin::review-workflows.workflow","relation":"manyToOne","inversedBy":"stages","configurable":false},"permissions":{"type":"relation","target":"admin::permission","relation":"manyToMany","configurable":false}},"kind":"collectionType"},"modelName":"workflow-stage"},"plugin::users-permissions.permission":{"collectionName":"up_permissions","info":{"name":"permission","description":"","singularName":"permission","pluralName":"permissions","displayName":"Permission"},"pluginOptions":{"content-manager":{"visible":false},"content-type-builder":{"visible":false}},"attributes":{"action":{"type":"string","required":true,"configurable":false},"role":{"type":"relation","relation":"manyToOne","target":"plugin::users-permissions.role","inversedBy":"permissions","configurable":false},"createdAt":{"type":"datetime"},"updatedAt":{"type":"datetime"},"publishedAt":{"type":"datetime","configurable":false,"writable":true,"visible":true},"createdBy":{"type":"relation","relation":"oneToOne","target":"admin::user","configurable":false,"writable":false,"visible":false,"useJoinTable":false,"private":true},"updatedBy":{"type":"relation","relation":"oneToOne","target":"admin::user","configurable":false,"writable":false,"visible":false,"useJoinTable":false,"private":true},"locale":{"writable":true,"private":true,"configurable":false,"visible":false,"type":"string"},"localizations":{"type":"relation","relation":"oneToMany","target":"plugin::users-permissions.permission","writable":false,"private":true,"configurable":false,"visible":false,"unstable_virtual":true,"joinColumn":{"name":"document_id","referencedColumn":"document_id","referencedTable":"up_permissions"}}},"plugin":"users-permissions","globalId":"UsersPermissionsPermission","uid":"plugin::users-permissions.permission","modelType":"contentType","kind":"collectionType","__schema__":{"collectionName":"up_permissions","info":{"name":"permission","description":"","singularName":"permission","pluralName":"permissions","displayName":"Permission"},"pluginOptions":{"content-manager":{"visible":false},"content-type-builder":{"visible":false}},"attributes":{"action":{"type":"string","required":true,"configurable":false},"role":{"type":"relation","relation":"manyToOne","target":"plugin::users-permissions.role","inversedBy":"permissions","configurable":false}},"kind":"collectionType"},"modelName":"permission","options":{"draftAndPublish":false}},"plugin::users-permissions.role":{"collectionName":"up_roles","info":{"name":"role","description":"","singularName":"role","pluralName":"roles","displayName":"Role"},"pluginOptions":{"content-manager":{"visible":false},"content-type-builder":{"visible":false}},"attributes":{"name":{"type":"string","minLength":3,"required":true,"configurable":false},"description":{"type":"string","configurable":false},"type":{"type":"string","unique":true,"configurable":false},"permissions":{"type":"relation","relation":"oneToMany","target":"plugin::users-permissions.permission","mappedBy":"role","configurable":false},"users":{"type":"relation","relation":"oneToMany","target":"plugin::users-permissions.user","mappedBy":"role","configurable":false},"createdAt":{"type":"datetime"},"updatedAt":{"type":"datetime"},"publishedAt":{"type":"datetime","configurable":false,"writable":true,"visible":true},"createdBy":{"type":"relation","relation":"oneToOne","target":"admin::user","configurable":false,"writable":false,"visible":false,"useJoinTable":false,"private":true},"updatedBy":{"type":"relation","relation":"oneToOne","target":"admin::user","configurable":false,"writable":false,"visible":false,"useJoinTable":false,"private":true},"locale":{"writable":true,"private":true,"configurable":false,"visible":false,"type":"string"},"localizations":{"type":"relation","relation":"oneToMany","target":"plugin::users-permissions.role","writable":false,"private":true,"configurable":false,"visible":false,"unstable_virtual":true,"joinColumn":{"name":"document_id","referencedColumn":"document_id","referencedTable":"up_roles"}}},"plugin":"users-permissions","globalId":"UsersPermissionsRole","uid":"plugin::users-permissions.role","modelType":"contentType","kind":"collectionType","__schema__":{"collectionName":"up_roles","info":{"name":"role","description":"","singularName":"role","pluralName":"roles","displayName":"Role"},"pluginOptions":{"content-manager":{"visible":false},"content-type-builder":{"visible":false}},"attributes":{"name":{"type":"string","minLength":3,"required":true,"configurable":false},"description":{"type":"string","configurable":false},"type":{"type":"string","unique":true,"configurable":false},"permissions":{"type":"relation","relation":"oneToMany","target":"plugin::users-permissions.permission","mappedBy":"role","configurable":false},"users":{"type":"relation","relation":"oneToMany","target":"plugin::users-permissions.user","mappedBy":"role","configurable":false}},"kind":"collectionType"},"modelName":"role","options":{"draftAndPublish":false}},"plugin::users-permissions.user":{"collectionName":"up_users","info":{"name":"user","description":"","singularName":"user","pluralName":"users","displayName":"User"},"options":{"draftAndPublish":false},"attributes":{"username":{"type":"string","minLength":3,"unique":true,"configurable":false,"required":true},"email":{"type":"email","minLength":6,"configurable":false,"required":true},"provider":{"type":"string","configurable":false},"password":{"type":"password","minLength":6,"configurable":false,"private":true,"searchable":false},"resetPasswordToken":{"type":"string","configurable":false,"private":true,"searchable":false},"confirmationToken":{"type":"string","configurable":false,"private":true,"searchable":false},"confirmed":{"type":"boolean","default":false,"configurable":false},"blocked":{"type":"boolean","default":false,"configurable":false},"role":{"type":"relation","relation":"manyToOne","target":"plugin::users-permissions.role","inversedBy":"users","configurable":false},"first_name":{"type":"string","required":true},"last_name":{"type":"string","required":true},"phone_number":{"type":"string","required":true},"userStatus":{"type":"enumeration","default":"inactive","enum":["inactive","active","past_due","canceled"]},"createdAt":{"type":"datetime"},"updatedAt":{"type":"datetime"},"publishedAt":{"type":"datetime","configurable":false,"writable":true,"visible":true},"createdBy":{"type":"relation","relation":"oneToOne","target":"admin::user","configurable":false,"writable":false,"visible":false,"useJoinTable":false,"private":true},"updatedBy":{"type":"relation","relation":"oneToOne","target":"admin::user","configurable":false,"writable":false,"visible":false,"useJoinTable":false,"private":true},"locale":{"writable":true,"private":true,"configurable":false,"visible":false,"type":"string"},"localizations":{"type":"relation","relation":"oneToMany","target":"plugin::users-permissions.user","writable":false,"private":true,"configurable":false,"visible":false,"unstable_virtual":true,"joinColumn":{"name":"document_id","referencedColumn":"document_id","referencedTable":"up_users"}}},"config":{"attributes":{"resetPasswordToken":{"hidden":true},"confirmationToken":{"hidden":true},"provider":{"hidden":true}}},"plugin":"users-permissions","globalId":"UsersPermissionsUser","kind":"collectionType","pluginOptions":{},"__filename__":"schema.json","uid":"plugin::users-permissions.user","modelType":"contentType","__schema__":{"collectionName":"up_users","info":{"name":"user","description":"","singularName":"user","pluralName":"users","displayName":"User"},"options":{"draftAndPublish":false},"pluginOptions":{},"attributes":{"username":{"type":"string","minLength":3,"unique":true,"configurable":false,"required":true},"email":{"type":"email","minLength":6,"configurable":false,"required":true},"provider":{"type":"string","configurable":false},"password":{"type":"password","minLength":6,"configurable":false,"private":true,"searchable":false},"resetPasswordToken":{"type":"string","configurable":false,"private":true,"searchable":false},"confirmationToken":{"type":"string","configurable":false,"private":true,"searchable":false},"confirmed":{"type":"boolean","default":false,"configurable":false},"blocked":{"type":"boolean","default":false,"configurable":false},"role":{"type":"relation","relation":"manyToOne","target":"plugin::users-permissions.role","inversedBy":"users","configurable":false},"first_name":{"type":"string","required":true},"last_name":{"type":"string","required":true},"phone_number":{"type":"string","required":true},"userStatus":{"type":"enumeration","default":"inactive","enum":["inactive","active","past_due","canceled"]}},"kind":"collectionType"},"modelName":"user"},"api::donation.donation":{"kind":"collectionType","collectionName":"donations","info":{"singularName":"donation","pluralName":"donations","displayName":"Donation"},"options":{"draftAndPublish":false},"pluginOptions":{},"attributes":{"userId":{"type":"relation","relation":"oneToOne","target":"plugin::users-permissions.user"},"amount":{"type":"decimal","required":true},"processed_at":{"type":"datetime","required":true},"donor_email":{"type":"email","required":true},"donor_name":{"type":"string","required":true},"stripe_payment_intent_id":{"type":"uid","required":true},"createdAt":{"type":"datetime"},"updatedAt":{"type":"datetime"},"publishedAt":{"type":"datetime","configurable":false,"writable":true,"visible":true},"createdBy":{"type":"relation","relation":"oneToOne","target":"admin::user","configurable":false,"writable":false,"visible":false,"useJoinTable":false,"private":true},"updatedBy":{"type":"relation","relation":"oneToOne","target":"admin::user","configurable":false,"writable":false,"visible":false,"useJoinTable":false,"private":true},"locale":{"writable":true,"private":true,"configurable":false,"visible":false,"type":"string"},"localizations":{"type":"relation","relation":"oneToMany","target":"api::donation.donation","writable":false,"private":true,"configurable":false,"visible":false,"unstable_virtual":true,"joinColumn":{"name":"document_id","referencedColumn":"document_id","referencedTable":"donations"}}},"apiName":"donation","globalId":"Donation","uid":"api::donation.donation","modelType":"contentType","__schema__":{"collectionName":"donations","info":{"singularName":"donation","pluralName":"donations","displayName":"Donation"},"options":{"draftAndPublish":false},"pluginOptions":{},"attributes":{"userId":{"type":"relation","relation":"oneToOne","target":"plugin::users-permissions.user"},"amount":{"type":"decimal","required":true},"processed_at":{"type":"datetime","required":true},"donor_email":{"type":"email","required":true},"donor_name":{"type":"string","required":true},"stripe_payment_intent_id":{"type":"uid","required":true}},"kind":"collectionType"},"modelName":"donation","actions":{},"lifecycles":{}},"api::episode.episode":{"kind":"collectionType","collectionName":"episodes","info":{"singularName":"episode","pluralName":"episodes","displayName":"Episode"},"options":{"draftAndPublish":true},"pluginOptions":{},"attributes":{"Title":{"type":"string"},"showId":{"type":"relation","relation":"manyToOne","target":"api::show.show","inversedBy":"episodes"},"track_id":{"type":"relation","relation":"oneToOne","target":"api::track.track","mappedBy":"episode_id"},"createdAt":{"type":"datetime"},"updatedAt":{"type":"datetime"},"publishedAt":{"type":"datetime","configurable":false,"writable":true,"visible":true},"createdBy":{"type":"relation","relation":"oneToOne","target":"admin::user","configurable":false,"writable":false,"visible":false,"useJoinTable":false,"private":true},"updatedBy":{"type":"relation","relation":"oneToOne","target":"admin::user","configurable":false,"writable":false,"visible":false,"useJoinTable":false,"private":true},"locale":{"writable":true,"private":true,"configurable":false,"visible":false,"type":"string"},"localizations":{"type":"relation","relation":"oneToMany","target":"api::episode.episode","writable":false,"private":true,"configurable":false,"visible":false,"unstable_virtual":true,"joinColumn":{"name":"document_id","referencedColumn":"document_id","referencedTable":"episodes"}}},"apiName":"episode","globalId":"Episode","uid":"api::episode.episode","modelType":"contentType","__schema__":{"collectionName":"episodes","info":{"singularName":"episode","pluralName":"episodes","displayName":"Episode"},"options":{"draftAndPublish":true},"pluginOptions":{},"attributes":{"Title":{"type":"string"},"showId":{"type":"relation","relation":"manyToOne","target":"api::show.show","inversedBy":"episodes"},"track_id":{"type":"relation","relation":"oneToOne","target":"api::track.track","mappedBy":"episode_id"}},"kind":"collectionType"},"modelName":"episode","actions":{},"lifecycles":{}},"api::show.show":{"kind":"collectionType","collectionName":"shows","info":{"singularName":"show","pluralName":"shows","displayName":"Show"},"options":{"draftAndPublish":true},"pluginOptions":{},"attributes":{"Title":{"type":"string","required":true},"Description":{"type":"text","required":true},"episodes":{"type":"relation","relation":"oneToMany","target":"api::episode.episode","mappedBy":"showId"},"ImageUrl":{"type":"media","multiple":false,"allowedTypes":["images","files","videos","audios"]},"Start":{"type":"datetime"},"Ends":{"type":"datetime"},"tags":{"type":"relation","relation":"oneToMany","target":"api::tag.tag"},"createdAt":{"type":"datetime"},"updatedAt":{"type":"datetime"},"publishedAt":{"type":"datetime","configurable":false,"writable":true,"visible":true},"createdBy":{"type":"relation","relation":"oneToOne","target":"admin::user","configurable":false,"writable":false,"visible":false,"useJoinTable":false,"private":true},"updatedBy":{"type":"relation","relation":"oneToOne","target":"admin::user","configurable":false,"writable":false,"visible":false,"useJoinTable":false,"private":true},"locale":{"writable":true,"private":true,"configurable":false,"visible":false,"type":"string"},"localizations":{"type":"relation","relation":"oneToMany","target":"api::show.show","writable":false,"private":true,"configurable":false,"visible":false,"unstable_virtual":true,"joinColumn":{"name":"document_id","referencedColumn":"document_id","referencedTable":"shows"}}},"apiName":"show","globalId":"Show","uid":"api::show.show","modelType":"contentType","__schema__":{"collectionName":"shows","info":{"singularName":"show","pluralName":"shows","displayName":"Show"},"options":{"draftAndPublish":true},"pluginOptions":{},"attributes":{"Title":{"type":"string","required":true},"Description":{"type":"text","required":true},"episodes":{"type":"relation","relation":"oneToMany","target":"api::episode.episode","mappedBy":"showId"},"ImageUrl":{"type":"media","multiple":false,"allowedTypes":["images","files","videos","audios"]},"Start":{"type":"datetime"},"Ends":{"type":"datetime"},"tags":{"type":"relation","relation":"oneToMany","target":"api::tag.tag"}},"kind":"collectionType"},"modelName":"show","actions":{},"lifecycles":{}},"api::subscription.subscription":{"kind":"collectionType","collectionName":"subscriptions","info":{"singularName":"subscription","pluralName":"subscriptions","displayName":"Subscription"},"options":{"draftAndPublish":false},"pluginOptions":{},"attributes":{"user_id":{"type":"relation","relation":"oneToOne","target":"plugin::users-permissions.user"},"supporter_status":{"type":"enumeration","required":true,"enum":["ACTIVE","PAST_DUE","CANCELED"]},"price":{"type":"integer","required":true},"period_start":{"type":"datetime","required":true},"period_end":{"type":"datetime","required":true},"stripe_subscription_id":{"type":"uid","required":true},"stripe_customer_id":{"type":"uid","required":true},"cancel_at_period_end":{"type":"boolean","required":true,"default":false},"createdAt":{"type":"datetime"},"updatedAt":{"type":"datetime"},"publishedAt":{"type":"datetime","configurable":false,"writable":true,"visible":true},"createdBy":{"type":"relation","relation":"oneToOne","target":"admin::user","configurable":false,"writable":false,"visible":false,"useJoinTable":false,"private":true},"updatedBy":{"type":"relation","relation":"oneToOne","target":"admin::user","configurable":false,"writable":false,"visible":false,"useJoinTable":false,"private":true},"locale":{"writable":true,"private":true,"configurable":false,"visible":false,"type":"string"},"localizations":{"type":"relation","relation":"oneToMany","target":"api::subscription.subscription","writable":false,"private":true,"configurable":false,"visible":false,"unstable_virtual":true,"joinColumn":{"name":"document_id","referencedColumn":"document_id","referencedTable":"subscriptions"}}},"apiName":"subscription","globalId":"Subscription","uid":"api::subscription.subscription","modelType":"contentType","__schema__":{"collectionName":"subscriptions","info":{"singularName":"subscription","pluralName":"subscriptions","displayName":"Subscription"},"options":{"draftAndPublish":false},"pluginOptions":{},"attributes":{"user_id":{"type":"relation","relation":"oneToOne","target":"plugin::users-permissions.user"},"supporter_status":{"type":"enumeration","required":true,"enum":["ACTIVE","PAST_DUE","CANCELED"]},"price":{"type":"integer","required":true},"period_start":{"type":"datetime","required":true},"period_end":{"type":"datetime","required":true},"stripe_subscription_id":{"type":"uid","required":true},"stripe_customer_id":{"type":"uid","required":true},"cancel_at_period_end":{"type":"boolean","required":true,"default":false}},"kind":"collectionType"},"modelName":"subscription","actions":{},"lifecycles":{}},"api::tag.tag":{"kind":"collectionType","collectionName":"tags","info":{"singularName":"tag","pluralName":"tags","displayName":"Tag"},"options":{"draftAndPublish":false},"pluginOptions":{},"attributes":{"name":{"type":"string"},"createdAt":{"type":"datetime"},"updatedAt":{"type":"datetime"},"publishedAt":{"type":"datetime","configurable":false,"writable":true,"visible":true},"createdBy":{"type":"relation","relation":"oneToOne","target":"admin::user","configurable":false,"writable":false,"visible":false,"useJoinTable":false,"private":true},"updatedBy":{"type":"relation","relation":"oneToOne","target":"admin::user","configurable":false,"writable":false,"visible":false,"useJoinTable":false,"private":true},"locale":{"writable":true,"private":true,"configurable":false,"visible":false,"type":"string"},"localizations":{"type":"relation","relation":"oneToMany","target":"api::tag.tag","writable":false,"private":true,"configurable":false,"visible":false,"unstable_virtual":true,"joinColumn":{"name":"document_id","referencedColumn":"document_id","referencedTable":"tags"}}},"apiName":"tag","globalId":"Tag","uid":"api::tag.tag","modelType":"contentType","__schema__":{"collectionName":"tags","info":{"singularName":"tag","pluralName":"tags","displayName":"Tag"},"options":{"draftAndPublish":false},"pluginOptions":{},"attributes":{"name":{"type":"string"}},"kind":"collectionType"},"modelName":"tag","actions":{},"lifecycles":{}},"api::track.track":{"kind":"collectionType","collectionName":"tracks","info":{"singularName":"track","pluralName":"tracks","displayName":"Track"},"options":{"draftAndPublish":false},"pluginOptions":{},"attributes":{"Title":{"type":"string","required":true},"episode_id":{"type":"relation","relation":"oneToOne","target":"api::episode.episode","inversedBy":"track_id"},"tracklist_items":{"type":"relation","relation":"oneToMany","target":"api::tracklist-item.tracklist-item","mappedBy":"track_id"},"tracklist_items_import":{"type":"media","multiple":false,"allowedTypes":["files"]},"createdAt":{"type":"datetime"},"updatedAt":{"type":"datetime"},"publishedAt":{"type":"datetime","configurable":false,"writable":true,"visible":true},"createdBy":{"type":"relation","relation":"oneToOne","target":"admin::user","configurable":false,"writable":false,"visible":false,"useJoinTable":false,"private":true},"updatedBy":{"type":"relation","relation":"oneToOne","target":"admin::user","configurable":false,"writable":false,"visible":false,"useJoinTable":false,"private":true},"locale":{"writable":true,"private":true,"configurable":false,"visible":false,"type":"string"},"localizations":{"type":"relation","relation":"oneToMany","target":"api::track.track","writable":false,"private":true,"configurable":false,"visible":false,"unstable_virtual":true,"joinColumn":{"name":"document_id","referencedColumn":"document_id","referencedTable":"tracks"}}},"apiName":"track","globalId":"Track","uid":"api::track.track","modelType":"contentType","__schema__":{"collectionName":"tracks","info":{"singularName":"track","pluralName":"tracks","displayName":"Track"},"options":{"draftAndPublish":false},"pluginOptions":{},"attributes":{"Title":{"type":"string","required":true},"episode_id":{"type":"relation","relation":"oneToOne","target":"api::episode.episode","inversedBy":"track_id"},"tracklist_items":{"type":"relation","relation":"oneToMany","target":"api::tracklist-item.tracklist-item","mappedBy":"track_id"},"tracklist_items_import":{"type":"media","multiple":false,"allowedTypes":["files"]}},"kind":"collectionType"},"modelName":"track","actions":{},"lifecycles":{}},"api::tracklist-item.tracklist-item":{"kind":"collectionType","collectionName":"tracklist_items","info":{"singularName":"tracklist-item","pluralName":"tracklist-items","displayName":"TracklistItem"},"options":{"draftAndPublish":false},"pluginOptions":{},"attributes":{"Order":{"type":"integer","required":true},"Title":{"type":"string","required":true},"Artist":{"type":"string","required":true},"Album":{"type":"string","required":true},"Player":{"type":"integer","required":true},"Source":{"type":"string","required":true},"Started":{"type":"datetime","required":true},"Stopped":{"type":"datetime","required":true},"PlayTime":{"type":"integer","required":true},"track_id":{"type":"relation","relation":"manyToOne","target":"api::track.track","inversedBy":"tracklist_items"},"createdAt":{"type":"datetime"},"updatedAt":{"type":"datetime"},"publishedAt":{"type":"datetime","configurable":false,"writable":true,"visible":true},"createdBy":{"type":"relation","relation":"oneToOne","target":"admin::user","configurable":false,"writable":false,"visible":false,"useJoinTable":false,"private":true},"updatedBy":{"type":"relation","relation":"oneToOne","target":"admin::user","configurable":false,"writable":false,"visible":false,"useJoinTable":false,"private":true},"locale":{"writable":true,"private":true,"configurable":false,"visible":false,"type":"string"},"localizations":{"type":"relation","relation":"oneToMany","target":"api::tracklist-item.tracklist-item","writable":false,"private":true,"configurable":false,"visible":false,"unstable_virtual":true,"joinColumn":{"name":"document_id","referencedColumn":"document_id","referencedTable":"tracklist_items"}}},"apiName":"tracklist-item","globalId":"TracklistItem","uid":"api::tracklist-item.tracklist-item","modelType":"contentType","__schema__":{"collectionName":"tracklist_items","info":{"singularName":"tracklist-item","pluralName":"tracklist-items","displayName":"TracklistItem"},"options":{"draftAndPublish":false},"pluginOptions":{},"attributes":{"Order":{"type":"integer","required":true},"Title":{"type":"string","required":true},"Artist":{"type":"string","required":true},"Album":{"type":"string","required":true},"Player":{"type":"integer","required":true},"Source":{"type":"string","required":true},"Started":{"type":"datetime","required":true},"Stopped":{"type":"datetime","required":true},"PlayTime":{"type":"integer","required":true},"track_id":{"type":"relation","relation":"manyToOne","target":"api::track.track","inversedBy":"tracklist_items"}},"kind":"collectionType"},"modelName":"tracklist-item","actions":{},"lifecycles":{}},"admin::permission":{"collectionName":"admin_permissions","info":{"name":"Permission","description":"","singularName":"permission","pluralName":"permissions","displayName":"Permission"},"options":{"draftAndPublish":false},"pluginOptions":{"content-manager":{"visible":false},"content-type-builder":{"visible":false}},"attributes":{"action":{"type":"string","minLength":1,"configurable":false,"required":true},"actionParameters":{"type":"json","configurable":false,"required":false,"default":{}},"subject":{"type":"string","minLength":1,"configurable":false,"required":false},"properties":{"type":"json","configurable":false,"required":false,"default":{}},"conditions":{"type":"json","configurable":false,"required":false,"default":[]},"role":{"configurable":false,"type":"relation","relation":"manyToOne","inversedBy":"permissions","target":"admin::role"},"createdAt":{"type":"datetime"},"updatedAt":{"type":"datetime"},"publishedAt":{"type":"datetime","configurable":false,"writable":true,"visible":true},"createdBy":{"type":"relation","relation":"oneToOne","target":"admin::user","configurable":false,"writable":false,"visible":false,"useJoinTable":false,"private":true},"updatedBy":{"type":"relation","relation":"oneToOne","target":"admin::user","configurable":false,"writable":false,"visible":false,"useJoinTable":false,"private":true},"locale":{"writable":true,"private":true,"configurable":false,"visible":false,"type":"string"},"localizations":{"type":"relation","relation":"oneToMany","target":"admin::permission","writable":false,"private":true,"configurable":false,"visible":false,"unstable_virtual":true,"joinColumn":{"name":"document_id","referencedColumn":"document_id","referencedTable":"admin_permissions"}}},"plugin":"admin","globalId":"AdminPermission","uid":"admin::permission","modelType":"contentType","kind":"collectionType","__schema__":{"collectionName":"admin_permissions","info":{"name":"Permission","description":"","singularName":"permission","pluralName":"permissions","displayName":"Permission"},"options":{},"pluginOptions":{"content-manager":{"visible":false},"content-type-builder":{"visible":false}},"attributes":{"action":{"type":"string","minLength":1,"configurable":false,"required":true},"actionParameters":{"type":"json","configurable":false,"required":false,"default":{}},"subject":{"type":"string","minLength":1,"configurable":false,"required":false},"properties":{"type":"json","configurable":false,"required":false,"default":{}},"conditions":{"type":"json","configurable":false,"required":false,"default":[]},"role":{"configurable":false,"type":"relation","relation":"manyToOne","inversedBy":"permissions","target":"admin::role"}},"kind":"collectionType"},"modelName":"permission"},"admin::user":{"collectionName":"admin_users","info":{"name":"User","description":"","singularName":"user","pluralName":"users","displayName":"User"},"pluginOptions":{"content-manager":{"visible":false},"content-type-builder":{"visible":false}},"attributes":{"firstname":{"type":"string","unique":false,"minLength":1,"configurable":false,"required":false},"lastname":{"type":"string","unique":false,"minLength":1,"configurable":false,"required":false},"username":{"type":"string","unique":false,"configurable":false,"required":false},"email":{"type":"email","minLength":6,"configurable":false,"required":true,"unique":true,"private":true},"password":{"type":"password","minLength":6,"configurable":false,"required":false,"private":true,"searchable":false},"resetPasswordToken":{"type":"string","configurable":false,"private":true,"searchable":false},"registrationToken":{"type":"string","configurable":false,"private":true,"searchable":false},"isActive":{"type":"boolean","default":false,"configurable":false,"private":true},"roles":{"configurable":false,"private":true,"type":"relation","relation":"manyToMany","inversedBy":"users","target":"admin::role","collectionName":"strapi_users_roles"},"blocked":{"type":"boolean","default":false,"configurable":false,"private":true},"preferedLanguage":{"type":"string","configurable":false,"required":false,"searchable":false},"createdAt":{"type":"datetime"},"updatedAt":{"type":"datetime"},"publishedAt":{"type":"datetime","configurable":false,"writable":true,"visible":true},"createdBy":{"type":"relation","relation":"oneToOne","target":"admin::user","configurable":false,"writable":false,"visible":false,"useJoinTable":false,"private":true},"updatedBy":{"type":"relation","relation":"oneToOne","target":"admin::user","configurable":false,"writable":false,"visible":false,"useJoinTable":false,"private":true},"locale":{"writable":true,"private":true,"configurable":false,"visible":false,"type":"string"},"localizations":{"type":"relation","relation":"oneToMany","target":"admin::user","writable":false,"private":true,"configurable":false,"visible":false,"unstable_virtual":true,"joinColumn":{"name":"document_id","referencedColumn":"document_id","referencedTable":"admin_users"}}},"config":{"attributes":{"resetPasswordToken":{"hidden":true},"registrationToken":{"hidden":true}}},"plugin":"admin","globalId":"AdminUser","uid":"admin::user","modelType":"contentType","kind":"collectionType","__schema__":{"collectionName":"admin_users","info":{"name":"User","description":"","singularName":"user","pluralName":"users","displayName":"User"},"pluginOptions":{"content-manager":{"visible":false},"content-type-builder":{"visible":false}},"attributes":{"firstname":{"type":"string","unique":false,"minLength":1,"configurable":false,"required":false},"lastname":{"type":"string","unique":false,"minLength":1,"configurable":false,"required":false},"username":{"type":"string","unique":false,"configurable":false,"required":false},"email":{"type":"email","minLength":6,"configurable":false,"required":true,"unique":true,"private":true},"password":{"type":"password","minLength":6,"configurable":false,"required":false,"private":true,"searchable":false},"resetPasswordToken":{"type":"string","configurable":false,"private":true,"searchable":false},"registrationToken":{"type":"string","configurable":false,"private":true,"searchable":false},"isActive":{"type":"boolean","default":false,"configurable":false,"private":true},"roles":{"configurable":false,"private":true,"type":"relation","relation":"manyToMany","inversedBy":"users","target":"admin::role","collectionName":"strapi_users_roles"},"blocked":{"type":"boolean","default":false,"configurable":false,"private":true},"preferedLanguage":{"type":"string","configurable":false,"required":false,"searchable":false}},"kind":"collectionType"},"modelName":"user","options":{"draftAndPublish":false}},"admin::role":{"collectionName":"admin_roles","info":{"name":"Role","description":"","singularName":"role","pluralName":"roles","displayName":"Role"},"options":{"draftAndPublish":false},"pluginOptions":{"content-manager":{"visible":false},"content-type-builder":{"visible":false}},"attributes":{"name":{"type":"string","minLength":1,"unique":true,"configurable":false,"required":true},"code":{"type":"string","minLength":1,"unique":true,"configurable":false,"required":true},"description":{"type":"string","configurable":false},"users":{"configurable":false,"type":"relation","relation":"manyToMany","mappedBy":"roles","target":"admin::user"},"permissions":{"configurable":false,"type":"relation","relation":"oneToMany","mappedBy":"role","target":"admin::permission"},"createdAt":{"type":"datetime"},"updatedAt":{"type":"datetime"},"publishedAt":{"type":"datetime","configurable":false,"writable":true,"visible":true},"createdBy":{"type":"relation","relation":"oneToOne","target":"admin::user","configurable":false,"writable":false,"visible":false,"useJoinTable":false,"private":true},"updatedBy":{"type":"relation","relation":"oneToOne","target":"admin::user","configurable":false,"writable":false,"visible":false,"useJoinTable":false,"private":true},"locale":{"writable":true,"private":true,"configurable":false,"visible":false,"type":"string"},"localizations":{"type":"relation","relation":"oneToMany","target":"admin::role","writable":false,"private":true,"configurable":false,"visible":false,"unstable_virtual":true,"joinColumn":{"name":"document_id","referencedColumn":"document_id","referencedTable":"admin_roles"}}},"plugin":"admin","globalId":"AdminRole","uid":"admin::role","modelType":"contentType","kind":"collectionType","__schema__":{"collectionName":"admin_roles","info":{"name":"Role","description":"","singularName":"role","pluralName":"roles","displayName":"Role"},"options":{},"pluginOptions":{"content-manager":{"visible":false},"content-type-builder":{"visible":false}},"attributes":{"name":{"type":"string","minLength":1,"unique":true,"configurable":false,"required":true},"code":{"type":"string","minLength":1,"unique":true,"configurable":false,"required":true},"description":{"type":"string","configurable":false},"users":{"configurable":false,"type":"relation","relation":"manyToMany","mappedBy":"roles","target":"admin::user"},"permissions":{"configurable":false,"type":"relation","relation":"oneToMany","mappedBy":"role","target":"admin::permission"}},"kind":"collectionType"},"modelName":"role"},"admin::api-token":{"collectionName":"strapi_api_tokens","info":{"name":"Api Token","singularName":"api-token","pluralName":"api-tokens","displayName":"Api Token","description":""},"options":{"draftAndPublish":false},"pluginOptions":{"content-manager":{"visible":false},"content-type-builder":{"visible":false}},"attributes":{"name":{"type":"string","minLength":1,"configurable":false,"required":true,"unique":true},"description":{"type":"string","minLength":1,"configurable":false,"required":false,"default":""},"type":{"type":"enumeration","enum":["read-only","full-access","custom"],"configurable":false,"required":true,"default":"read-only"},"accessKey":{"type":"string","minLength":1,"configurable":false,"required":true,"searchable":false},"encryptedKey":{"type":"text","minLength":1,"configurable":false,"required":false,"searchable":false},"lastUsedAt":{"type":"datetime","configurable":false,"required":false},"permissions":{"type":"relation","target":"admin::api-token-permission","relation":"oneToMany","mappedBy":"token","configurable":false,"required":false},"expiresAt":{"type":"datetime","configurable":false,"required":false},"lifespan":{"type":"biginteger","configurable":false,"required":false},"createdAt":{"type":"datetime"},"updatedAt":{"type":"datetime"},"publishedAt":{"type":"datetime","configurable":false,"writable":true,"visible":true},"createdBy":{"type":"relation","relation":"oneToOne","target":"admin::user","configurable":false,"writable":false,"visible":false,"useJoinTable":false,"private":true},"updatedBy":{"type":"relation","relation":"oneToOne","target":"admin::user","configurable":false,"writable":false,"visible":false,"useJoinTable":false,"private":true},"locale":{"writable":true,"private":true,"configurable":false,"visible":false,"type":"string"},"localizations":{"type":"relation","relation":"oneToMany","target":"admin::api-token","writable":false,"private":true,"configurable":false,"visible":false,"unstable_virtual":true,"joinColumn":{"name":"document_id","referencedColumn":"document_id","referencedTable":"strapi_api_tokens"}}},"plugin":"admin","globalId":"AdminApiToken","uid":"admin::api-token","modelType":"contentType","kind":"collectionType","__schema__":{"collectionName":"strapi_api_tokens","info":{"name":"Api Token","singularName":"api-token","pluralName":"api-tokens","displayName":"Api Token","description":""},"options":{},"pluginOptions":{"content-manager":{"visible":false},"content-type-builder":{"visible":false}},"attributes":{"name":{"type":"string","minLength":1,"configurable":false,"required":true,"unique":true},"description":{"type":"string","minLength":1,"configurable":false,"required":false,"default":""},"type":{"type":"enumeration","enum":["read-only","full-access","custom"],"configurable":false,"required":true,"default":"read-only"},"accessKey":{"type":"string","minLength":1,"configurable":false,"required":true,"searchable":false},"encryptedKey":{"type":"text","minLength":1,"configurable":false,"required":false,"searchable":false},"lastUsedAt":{"type":"datetime","configurable":false,"required":false},"permissions":{"type":"relation","target":"admin::api-token-permission","relation":"oneToMany","mappedBy":"token","configurable":false,"required":false},"expiresAt":{"type":"datetime","configurable":false,"required":false},"lifespan":{"type":"biginteger","configurable":false,"required":false}},"kind":"collectionType"},"modelName":"api-token"},"admin::api-token-permission":{"collectionName":"strapi_api_token_permissions","info":{"name":"API Token Permission","description":"","singularName":"api-token-permission","pluralName":"api-token-permissions","displayName":"API Token Permission"},"options":{"draftAndPublish":false},"pluginOptions":{"content-manager":{"visible":false},"content-type-builder":{"visible":false}},"attributes":{"action":{"type":"string","minLength":1,"configurable":false,"required":true},"token":{"configurable":false,"type":"relation","relation":"manyToOne","inversedBy":"permissions","target":"admin::api-token"},"createdAt":{"type":"datetime"},"updatedAt":{"type":"datetime"},"publishedAt":{"type":"datetime","configurable":false,"writable":true,"visible":true},"createdBy":{"type":"relation","relation":"oneToOne","target":"admin::user","configurable":false,"writable":false,"visible":false,"useJoinTable":false,"private":true},"updatedBy":{"type":"relation","relation":"oneToOne","target":"admin::user","configurable":false,"writable":false,"visible":false,"useJoinTable":false,"private":true},"locale":{"writable":true,"private":true,"configurable":false,"visible":false,"type":"string"},"localizations":{"type":"relation","relation":"oneToMany","target":"admin::api-token-permission","writable":false,"private":true,"configurable":false,"visible":false,"unstable_virtual":true,"joinColumn":{"name":"document_id","referencedColumn":"document_id","referencedTable":"strapi_api_token_permissions"}}},"plugin":"admin","globalId":"AdminApiTokenPermission","uid":"admin::api-token-permission","modelType":"contentType","kind":"collectionType","__schema__":{"collectionName":"strapi_api_token_permissions","info":{"name":"API Token Permission","description":"","singularName":"api-token-permission","pluralName":"api-token-permissions","displayName":"API Token Permission"},"options":{},"pluginOptions":{"content-manager":{"visible":false},"content-type-builder":{"visible":false}},"attributes":{"action":{"type":"string","minLength":1,"configurable":false,"required":true},"token":{"configurable":false,"type":"relation","relation":"manyToOne","inversedBy":"permissions","target":"admin::api-token"}},"kind":"collectionType"},"modelName":"api-token-permission"},"admin::transfer-token":{"collectionName":"strapi_transfer_tokens","info":{"name":"Transfer Token","singularName":"transfer-token","pluralName":"transfer-tokens","displayName":"Transfer Token","description":""},"options":{"draftAndPublish":false},"pluginOptions":{"content-manager":{"visible":false},"content-type-builder":{"visible":false}},"attributes":{"name":{"type":"string","minLength":1,"configurable":false,"required":true,"unique":true},"description":{"type":"string","minLength":1,"configurable":false,"required":false,"default":""},"accessKey":{"type":"string","minLength":1,"configurable":false,"required":true},"lastUsedAt":{"type":"datetime","configurable":false,"required":false},"permissions":{"type":"relation","target":"admin::transfer-token-permission","relation":"oneToMany","mappedBy":"token","configurable":false,"required":false},"expiresAt":{"type":"datetime","configurable":false,"required":false},"lifespan":{"type":"biginteger","configurable":false,"required":false},"createdAt":{"type":"datetime"},"updatedAt":{"type":"datetime"},"publishedAt":{"type":"datetime","configurable":false,"writable":true,"visible":true},"createdBy":{"type":"relation","relation":"oneToOne","target":"admin::user","configurable":false,"writable":false,"visible":false,"useJoinTable":false,"private":true},"updatedBy":{"type":"relation","relation":"oneToOne","target":"admin::user","configurable":false,"writable":false,"visible":false,"useJoinTable":false,"private":true},"locale":{"writable":true,"private":true,"configurable":false,"visible":false,"type":"string"},"localizations":{"type":"relation","relation":"oneToMany","target":"admin::transfer-token","writable":false,"private":true,"configurable":false,"visible":false,"unstable_virtual":true,"joinColumn":{"name":"document_id","referencedColumn":"document_id","referencedTable":"strapi_transfer_tokens"}}},"plugin":"admin","globalId":"AdminTransferToken","uid":"admin::transfer-token","modelType":"contentType","kind":"collectionType","__schema__":{"collectionName":"strapi_transfer_tokens","info":{"name":"Transfer Token","singularName":"transfer-token","pluralName":"transfer-tokens","displayName":"Transfer Token","description":""},"options":{},"pluginOptions":{"content-manager":{"visible":false},"content-type-builder":{"visible":false}},"attributes":{"name":{"type":"string","minLength":1,"configurable":false,"required":true,"unique":true},"description":{"type":"string","minLength":1,"configurable":false,"required":false,"default":""},"accessKey":{"type":"string","minLength":1,"configurable":false,"required":true},"lastUsedAt":{"type":"datetime","configurable":false,"required":false},"permissions":{"type":"relation","target":"admin::transfer-token-permission","relation":"oneToMany","mappedBy":"token","configurable":false,"required":false},"expiresAt":{"type":"datetime","configurable":false,"required":false},"lifespan":{"type":"biginteger","configurable":false,"required":false}},"kind":"collectionType"},"modelName":"transfer-token"},"admin::transfer-token-permission":{"collectionName":"strapi_transfer_token_permissions","info":{"name":"Transfer Token Permission","description":"","singularName":"transfer-token-permission","pluralName":"transfer-token-permissions","displayName":"Transfer Token Permission"},"options":{"draftAndPublish":false},"pluginOptions":{"content-manager":{"visible":false},"content-type-builder":{"visible":false}},"attributes":{"action":{"type":"string","minLength":1,"configurable":false,"required":true},"token":{"configurable":false,"type":"relation","relation":"manyToOne","inversedBy":"permissions","target":"admin::transfer-token"},"createdAt":{"type":"datetime"},"updatedAt":{"type":"datetime"},"publishedAt":{"type":"datetime","configurable":false,"writable":true,"visible":true},"createdBy":{"type":"relation","relation":"oneToOne","target":"admin::user","configurable":false,"writable":false,"visible":false,"useJoinTable":false,"private":true},"updatedBy":{"type":"relation","relation":"oneToOne","target":"admin::user","configurable":false,"writable":false,"visible":false,"useJoinTable":false,"private":true},"locale":{"writable":true,"private":true,"configurable":false,"visible":false,"type":"string"},"localizations":{"type":"relation","relation":"oneToMany","target":"admin::transfer-token-permission","writable":false,"private":true,"configurable":false,"visible":false,"unstable_virtual":true,"joinColumn":{"name":"document_id","referencedColumn":"document_id","referencedTable":"strapi_transfer_token_permissions"}}},"plugin":"admin","globalId":"AdminTransferTokenPermission","uid":"admin::transfer-token-permission","modelType":"contentType","kind":"collectionType","__schema__":{"collectionName":"strapi_transfer_token_permissions","info":{"name":"Transfer Token Permission","description":"","singularName":"transfer-token-permission","pluralName":"transfer-token-permissions","displayName":"Transfer Token Permission"},"options":{},"pluginOptions":{"content-manager":{"visible":false},"content-type-builder":{"visible":false}},"attributes":{"action":{"type":"string","minLength":1,"configurable":false,"required":true},"token":{"configurable":false,"type":"relation","relation":"manyToOne","inversedBy":"permissions","target":"admin::transfer-token"}},"kind":"collectionType"},"modelName":"transfer-token-permission"},"admin::session":{"collectionName":"strapi_sessions","info":{"name":"Session","description":"Session Manager storage","singularName":"session","pluralName":"sessions","displayName":"Session"},"options":{"draftAndPublish":false},"pluginOptions":{"content-manager":{"visible":false},"content-type-builder":{"visible":false},"i18n":{"localized":false}},"attributes":{"userId":{"type":"string","required":true,"configurable":false,"private":true,"searchable":false},"sessionId":{"type":"string","unique":true,"required":true,"configurable":false,"private":true,"searchable":false},"childId":{"type":"string","configurable":false,"private":true,"searchable":false},"deviceId":{"type":"string","required":true,"configurable":false,"private":true,"searchable":false},"origin":{"type":"string","required":true,"configurable":false,"private":true,"searchable":false},"expiresAt":{"type":"datetime","required":true,"configurable":false,"private":true,"searchable":false},"absoluteExpiresAt":{"type":"datetime","configurable":false,"private":true,"searchable":false},"status":{"type":"string","configurable":false,"private":true,"searchable":false},"type":{"type":"string","configurable":false,"private":true,"searchable":false},"createdAt":{"type":"datetime"},"updatedAt":{"type":"datetime"},"publishedAt":{"type":"datetime","configurable":false,"writable":true,"visible":true},"createdBy":{"type":"relation","relation":"oneToOne","target":"admin::user","configurable":false,"writable":false,"visible":false,"useJoinTable":false,"private":true},"updatedBy":{"type":"relation","relation":"oneToOne","target":"admin::user","configurable":false,"writable":false,"visible":false,"useJoinTable":false,"private":true},"locale":{"writable":true,"private":true,"configurable":false,"visible":false,"type":"string"},"localizations":{"type":"relation","relation":"oneToMany","target":"admin::session","writable":false,"private":true,"configurable":false,"visible":false,"unstable_virtual":true,"joinColumn":{"name":"document_id","referencedColumn":"document_id","referencedTable":"strapi_sessions"}}},"plugin":"admin","globalId":"AdminSession","uid":"admin::session","modelType":"contentType","kind":"collectionType","__schema__":{"collectionName":"strapi_sessions","info":{"name":"Session","description":"Session Manager storage","singularName":"session","pluralName":"sessions","displayName":"Session"},"options":{"draftAndPublish":false},"pluginOptions":{"content-manager":{"visible":false},"content-type-builder":{"visible":false},"i18n":{"localized":false}},"attributes":{"userId":{"type":"string","required":true,"configurable":false,"private":true,"searchable":false},"sessionId":{"type":"string","unique":true,"required":true,"configurable":false,"private":true,"searchable":false},"childId":{"type":"string","configurable":false,"private":true,"searchable":false},"deviceId":{"type":"string","required":true,"configurable":false,"private":true,"searchable":false},"origin":{"type":"string","required":true,"configurable":false,"private":true,"searchable":false},"expiresAt":{"type":"datetime","required":true,"configurable":false,"private":true,"searchable":false},"absoluteExpiresAt":{"type":"datetime","configurable":false,"private":true,"searchable":false},"status":{"type":"string","configurable":false,"private":true,"searchable":false},"type":{"type":"string","configurable":false,"private":true,"searchable":false}},"kind":"collectionType"},"modelName":"session"},"admin::audit-log":{"kind":"collectionType","collectionName":"strapi_audit_logs","info":{"singularName":"audit-log","pluralName":"audit-logs","displayName":"Audit Log"},"options":{"timestamps":false,"draftAndPublish":false},"pluginOptions":{"content-manager":{"visible":false},"content-type-builder":{"visible":false}},"attributes":{"action":{"type":"string","required":true},"date":{"type":"datetime","required":true},"user":{"type":"relation","relation":"oneToOne","target":"admin::user"},"payload":{"type":"json"},"createdAt":{"type":"datetime"},"updatedAt":{"type":"datetime"},"publishedAt":{"type":"datetime","configurable":false,"writable":true,"visible":true},"createdBy":{"type":"relation","relation":"oneToOne","target":"admin::user","configurable":false,"writable":false,"visible":false,"useJoinTable":false,"private":true},"updatedBy":{"type":"relation","relation":"oneToOne","target":"admin::user","configurable":false,"writable":false,"visible":false,"useJoinTable":false,"private":true},"locale":{"writable":true,"private":true,"configurable":false,"visible":false,"type":"string"},"localizations":{"type":"relation","relation":"oneToMany","target":"admin::audit-log","writable":false,"private":true,"configurable":false,"visible":false,"unstable_virtual":true,"joinColumn":{"name":"document_id","referencedColumn":"document_id","referencedTable":"strapi_audit_logs"}}},"plugin":"admin","globalId":"AdminAuditLog","uid":"admin::audit-log","modelType":"contentType","__schema__":{"collectionName":"strapi_audit_logs","info":{"singularName":"audit-log","pluralName":"audit-logs","displayName":"Audit Log"},"options":{"timestamps":false},"pluginOptions":{"content-manager":{"visible":false},"content-type-builder":{"visible":false}},"attributes":{"action":{"type":"string","required":true},"date":{"type":"datetime","required":true},"user":{"type":"relation","relation":"oneToOne","target":"admin::user"},"payload":{"type":"json"}},"kind":"collectionType"},"modelName":"audit-log"}}	object	\N	\N
11	plugin_content_manager_configuration_content_types::plugin::users-permissions.role	{"settings":{"bulkable":true,"filterable":true,"searchable":true,"pageSize":10,"mainField":"name","defaultSortBy":"name","defaultSortOrder":"ASC"},"metadatas":{"id":{"edit":{},"list":{"label":"id","searchable":true,"sortable":true}},"name":{"edit":{"label":"name","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"name","searchable":true,"sortable":true}},"description":{"edit":{"label":"description","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"description","searchable":true,"sortable":true}},"type":{"edit":{"label":"type","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"type","searchable":true,"sortable":true}},"permissions":{"edit":{"label":"permissions","description":"","placeholder":"","visible":true,"editable":true,"mainField":"action"},"list":{"label":"permissions","searchable":false,"sortable":false}},"users":{"edit":{"label":"users","description":"","placeholder":"","visible":true,"editable":true,"mainField":"username"},"list":{"label":"users","searchable":false,"sortable":false}},"createdAt":{"edit":{"label":"createdAt","description":"","placeholder":"","visible":false,"editable":true},"list":{"label":"createdAt","searchable":true,"sortable":true}},"updatedAt":{"edit":{"label":"updatedAt","description":"","placeholder":"","visible":false,"editable":true},"list":{"label":"updatedAt","searchable":true,"sortable":true}},"createdBy":{"edit":{"label":"createdBy","description":"","placeholder":"","visible":false,"editable":true,"mainField":"firstname"},"list":{"label":"createdBy","searchable":true,"sortable":true}},"updatedBy":{"edit":{"label":"updatedBy","description":"","placeholder":"","visible":false,"editable":true,"mainField":"firstname"},"list":{"label":"updatedBy","searchable":true,"sortable":true}},"documentId":{"edit":{},"list":{"label":"documentId","searchable":true,"sortable":true}}},"layouts":{"list":["id","name","description","type"],"edit":[[{"name":"name","size":6},{"name":"description","size":6}],[{"name":"type","size":6},{"name":"permissions","size":6}],[{"name":"users","size":6}]]},"uid":"plugin::users-permissions.role"}	object	\N	\N
21	plugin_content_manager_configuration_content_types::admin::transfer-token	{"settings":{"bulkable":true,"filterable":true,"searchable":true,"pageSize":10,"mainField":"name","defaultSortBy":"name","defaultSortOrder":"ASC"},"metadatas":{"id":{"edit":{},"list":{"label":"id","searchable":true,"sortable":true}},"name":{"edit":{"label":"name","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"name","searchable":true,"sortable":true}},"description":{"edit":{"label":"description","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"description","searchable":true,"sortable":true}},"accessKey":{"edit":{"label":"accessKey","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"accessKey","searchable":true,"sortable":true}},"lastUsedAt":{"edit":{"label":"lastUsedAt","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"lastUsedAt","searchable":true,"sortable":true}},"permissions":{"edit":{"label":"permissions","description":"","placeholder":"","visible":true,"editable":true,"mainField":"action"},"list":{"label":"permissions","searchable":false,"sortable":false}},"expiresAt":{"edit":{"label":"expiresAt","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"expiresAt","searchable":true,"sortable":true}},"lifespan":{"edit":{"label":"lifespan","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"lifespan","searchable":true,"sortable":true}},"createdAt":{"edit":{"label":"createdAt","description":"","placeholder":"","visible":false,"editable":true},"list":{"label":"createdAt","searchable":true,"sortable":true}},"updatedAt":{"edit":{"label":"updatedAt","description":"","placeholder":"","visible":false,"editable":true},"list":{"label":"updatedAt","searchable":true,"sortable":true}},"createdBy":{"edit":{"label":"createdBy","description":"","placeholder":"","visible":false,"editable":true,"mainField":"firstname"},"list":{"label":"createdBy","searchable":true,"sortable":true}},"updatedBy":{"edit":{"label":"updatedBy","description":"","placeholder":"","visible":false,"editable":true,"mainField":"firstname"},"list":{"label":"updatedBy","searchable":true,"sortable":true}},"documentId":{"edit":{},"list":{"label":"documentId","searchable":true,"sortable":true}}},"layouts":{"list":["id","name","description","accessKey"],"edit":[[{"name":"name","size":6},{"name":"description","size":6}],[{"name":"accessKey","size":6},{"name":"lastUsedAt","size":6}],[{"name":"permissions","size":6},{"name":"expiresAt","size":6}],[{"name":"lifespan","size":4}]]},"uid":"admin::transfer-token"}	object	\N	\N
22	plugin_content_manager_configuration_content_types::admin::api-token-permission	{"settings":{"bulkable":true,"filterable":true,"searchable":true,"pageSize":10,"mainField":"action","defaultSortBy":"action","defaultSortOrder":"ASC"},"metadatas":{"id":{"edit":{},"list":{"label":"id","searchable":true,"sortable":true}},"action":{"edit":{"label":"action","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"action","searchable":true,"sortable":true}},"token":{"edit":{"label":"token","description":"","placeholder":"","visible":true,"editable":true,"mainField":"name"},"list":{"label":"token","searchable":true,"sortable":true}},"createdAt":{"edit":{"label":"createdAt","description":"","placeholder":"","visible":false,"editable":true},"list":{"label":"createdAt","searchable":true,"sortable":true}},"updatedAt":{"edit":{"label":"updatedAt","description":"","placeholder":"","visible":false,"editable":true},"list":{"label":"updatedAt","searchable":true,"sortable":true}},"createdBy":{"edit":{"label":"createdBy","description":"","placeholder":"","visible":false,"editable":true,"mainField":"firstname"},"list":{"label":"createdBy","searchable":true,"sortable":true}},"updatedBy":{"edit":{"label":"updatedBy","description":"","placeholder":"","visible":false,"editable":true,"mainField":"firstname"},"list":{"label":"updatedBy","searchable":true,"sortable":true}},"documentId":{"edit":{},"list":{"label":"documentId","searchable":true,"sortable":true}}},"layouts":{"list":["id","action","token","createdAt"],"edit":[[{"name":"action","size":6},{"name":"token","size":6}]]},"uid":"admin::api-token-permission"}	object	\N	\N
23	plugin_content_manager_configuration_content_types::admin::transfer-token-permission	{"settings":{"bulkable":true,"filterable":true,"searchable":true,"pageSize":10,"mainField":"action","defaultSortBy":"action","defaultSortOrder":"ASC"},"metadatas":{"id":{"edit":{},"list":{"label":"id","searchable":true,"sortable":true}},"action":{"edit":{"label":"action","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"action","searchable":true,"sortable":true}},"token":{"edit":{"label":"token","description":"","placeholder":"","visible":true,"editable":true,"mainField":"name"},"list":{"label":"token","searchable":true,"sortable":true}},"createdAt":{"edit":{"label":"createdAt","description":"","placeholder":"","visible":false,"editable":true},"list":{"label":"createdAt","searchable":true,"sortable":true}},"updatedAt":{"edit":{"label":"updatedAt","description":"","placeholder":"","visible":false,"editable":true},"list":{"label":"updatedAt","searchable":true,"sortable":true}},"createdBy":{"edit":{"label":"createdBy","description":"","placeholder":"","visible":false,"editable":true,"mainField":"firstname"},"list":{"label":"createdBy","searchable":true,"sortable":true}},"updatedBy":{"edit":{"label":"updatedBy","description":"","placeholder":"","visible":false,"editable":true,"mainField":"firstname"},"list":{"label":"updatedBy","searchable":true,"sortable":true}},"documentId":{"edit":{},"list":{"label":"documentId","searchable":true,"sortable":true}}},"layouts":{"list":["id","action","token","createdAt"],"edit":[[{"name":"action","size":6},{"name":"token","size":6}]]},"uid":"admin::transfer-token-permission"}	object	\N	\N
34	core_admin_auth	{"providers":{"autoRegister":false,"defaultRole":null,"ssoLockedRoles":null}}	object	\N	\N
13	plugin_content_manager_configuration_content_types::api::show.show	{"settings":{"bulkable":true,"filterable":true,"searchable":true,"pageSize":10,"mainField":"Title","defaultSortBy":"Title","defaultSortOrder":"ASC"},"metadatas":{"id":{"edit":{},"list":{"label":"id","searchable":true,"sortable":true}},"Title":{"edit":{"label":"Title","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"Title","searchable":true,"sortable":true}},"Description":{"edit":{"label":"Description","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"Description","searchable":true,"sortable":true}},"episodes":{"edit":{"label":"episodes","description":"","placeholder":"","visible":true,"editable":true,"mainField":"Title"},"list":{"label":"episodes","searchable":false,"sortable":false}},"ImageUrl":{"edit":{"label":"ImageUrl","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"ImageUrl","searchable":false,"sortable":false}},"Start":{"edit":{"label":"Start","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"Start","searchable":true,"sortable":true}},"Ends":{"edit":{"label":"Ends","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"Ends","searchable":true,"sortable":true}},"tags":{"edit":{"label":"tags","description":"","placeholder":"","visible":true,"editable":true,"mainField":"name"},"list":{"label":"tags","searchable":false,"sortable":false}},"createdAt":{"edit":{"label":"createdAt","description":"","placeholder":"","visible":false,"editable":true},"list":{"label":"createdAt","searchable":true,"sortable":true}},"updatedAt":{"edit":{"label":"updatedAt","description":"","placeholder":"","visible":false,"editable":true},"list":{"label":"updatedAt","searchable":true,"sortable":true}},"createdBy":{"edit":{"label":"createdBy","description":"","placeholder":"","visible":false,"editable":true,"mainField":"firstname"},"list":{"label":"createdBy","searchable":true,"sortable":true}},"updatedBy":{"edit":{"label":"updatedBy","description":"","placeholder":"","visible":false,"editable":true,"mainField":"firstname"},"list":{"label":"updatedBy","searchable":true,"sortable":true}},"documentId":{"edit":{},"list":{"label":"documentId","searchable":true,"sortable":true}}},"layouts":{"list":["id","Title","Description","episodes"],"edit":[[{"name":"Title","size":6},{"name":"Description","size":6}],[{"name":"episodes","size":6},{"name":"ImageUrl","size":6}],[{"name":"Start","size":6},{"name":"Ends","size":6}],[{"name":"tags","size":6}]]},"uid":"api::show.show"}	object	\N	\N
24	plugin_content_manager_configuration_content_types::admin::role	{"settings":{"bulkable":true,"filterable":true,"searchable":true,"pageSize":10,"mainField":"name","defaultSortBy":"name","defaultSortOrder":"ASC"},"metadatas":{"id":{"edit":{},"list":{"label":"id","searchable":true,"sortable":true}},"name":{"edit":{"label":"name","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"name","searchable":true,"sortable":true}},"code":{"edit":{"label":"code","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"code","searchable":true,"sortable":true}},"description":{"edit":{"label":"description","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"description","searchable":true,"sortable":true}},"users":{"edit":{"label":"users","description":"","placeholder":"","visible":true,"editable":true,"mainField":"firstname"},"list":{"label":"users","searchable":false,"sortable":false}},"permissions":{"edit":{"label":"permissions","description":"","placeholder":"","visible":true,"editable":true,"mainField":"action"},"list":{"label":"permissions","searchable":false,"sortable":false}},"createdAt":{"edit":{"label":"createdAt","description":"","placeholder":"","visible":false,"editable":true},"list":{"label":"createdAt","searchable":true,"sortable":true}},"updatedAt":{"edit":{"label":"updatedAt","description":"","placeholder":"","visible":false,"editable":true},"list":{"label":"updatedAt","searchable":true,"sortable":true}},"createdBy":{"edit":{"label":"createdBy","description":"","placeholder":"","visible":false,"editable":true,"mainField":"firstname"},"list":{"label":"createdBy","searchable":true,"sortable":true}},"updatedBy":{"edit":{"label":"updatedBy","description":"","placeholder":"","visible":false,"editable":true,"mainField":"firstname"},"list":{"label":"updatedBy","searchable":true,"sortable":true}},"documentId":{"edit":{},"list":{"label":"documentId","searchable":true,"sortable":true}}},"layouts":{"list":["id","name","code","description"],"edit":[[{"name":"name","size":6},{"name":"code","size":6}],[{"name":"description","size":6},{"name":"users","size":6}],[{"name":"permissions","size":6}]]},"uid":"admin::role"}	object	\N	\N
14	plugin_content_manager_configuration_content_types::api::tag.tag	{"settings":{"bulkable":true,"filterable":true,"searchable":true,"pageSize":10,"mainField":"name","defaultSortBy":"name","defaultSortOrder":"ASC"},"metadatas":{"id":{"edit":{},"list":{"label":"id","searchable":true,"sortable":true}},"name":{"edit":{"label":"name","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"name","searchable":true,"sortable":true}},"createdAt":{"edit":{"label":"createdAt","description":"","placeholder":"","visible":false,"editable":true},"list":{"label":"createdAt","searchable":true,"sortable":true}},"updatedAt":{"edit":{"label":"updatedAt","description":"","placeholder":"","visible":false,"editable":true},"list":{"label":"updatedAt","searchable":true,"sortable":true}},"createdBy":{"edit":{"label":"createdBy","description":"","placeholder":"","visible":false,"editable":true,"mainField":"firstname"},"list":{"label":"createdBy","searchable":true,"sortable":true}},"updatedBy":{"edit":{"label":"updatedBy","description":"","placeholder":"","visible":false,"editable":true,"mainField":"firstname"},"list":{"label":"updatedBy","searchable":true,"sortable":true}},"documentId":{"edit":{},"list":{"label":"documentId","searchable":true,"sortable":true}}},"layouts":{"list":["id","name","createdAt"],"edit":[[{"name":"name","size":6}]]},"uid":"api::tag.tag"}	object	\N	\N
35	ee_information	{"lastCheckAt":1772840331507,"license":"REZVMnJzeWplOHpPZkRuMFBraW9lTmpGdVBVeE9hdVZWelNsWW1ISFZrN3VUN2xLWE93eHRkdHBYbWdVU0NNblU1UWQxM2Zhejg2VGFJeGRydllZeldvb0dvSU1PVWcrUW00OW0xZEVxUkNLaGdRQkFidDBJOUZvVXoyc0ZmMzRCYkFaZTljTVh4VnVHUmxNa08zSTBCNnBhY2huOVB0ZnVzMlgxdXB1WWV1bU9wMmxNaUQxWmd3Z2xOMUZBVlU3cW13aWUySFRDanVkNEswTE5BRjNYeVN5a2dPSnlwTG4vOWRBVjNtaVpFcXdkeHlZWkNUQ2pRaC9IRC9yOVlqVG5OV3IzNWRJL2lzS2xEV0NoQUFyT1E4YUNzekVyaWtzeEhBcVR2Z1ZmL3NtaFVYanROellRb2ZSQmtEZ0cra3NESGFrVUhUTGQ5dmNzODY3YzNvNkJBPT0KZXlKc2FXTmxibk5sUzJWNUlqb2laV0UyTjJZNU1EUXRaV1E1TnkwME5qTTNMV0ZqWWpndE5HSXdaR1V5Tm1WaE4yRm1JaXdpZEhsd1pTSTZJbk5wYkhabGNpSXNJbWx6VkhKcFlXd2lPblJ5ZFdVc0ltVjRjR2x5WlVGMElqb3hOemN6TURFek1UTXlNVGsxTENKelpXRjBjeUk2TVRBd01Dd2labVZoZEhWeVpYTWlPbHQ3SW01aGJXVWlPaUp6YzI4aWZTeDdJbTVoYldVaU9pSmpiWE10WVdraUxDSnZjSFJwYjI1eklqcDdJbU55WldScGRITkNZWE5sSWpveE1Dd2lZM0psWkdsMGMwMWhlRlZ6WVdkbElqb3hNSDE5TEhzaWJtRnRaU0k2SW1OdGN5MWpiMjUwWlc1MExXaHBjM1J2Y25raUxDSnZjSFJwYjI1eklqcDdJbkpsZEdWdWRHbHZia1JoZVhNaU9qTXdmWDBzZXlKdVlXMWxJam9pWTIxekxXRmtkbUZ1WTJWa0xYQnlaWFpwWlhjaWZTeDdJbTVoYldVaU9pSmpiWE10WTI5dWRHVnVkQzF5Wld4bFlYTmxjeUlzSW05d2RHbHZibk1pT25zaWJXRjRhVzExYlZKbGJHVmhjMlZ6SWpvNU9UazVPVGw5ZlYwc0ltTjFjM1J2YldWeVNXUWlPaUpCZWxwM2JWWldRa1ZRY25ReU5rSnZkaUlzSW5OMVluTmpjbWx3ZEdsdmJrbGtJam9pTVRaQ1YxSkVWa0pGWW1ZeVREWnZVVTBpTENKd2JHRnVVSEpwWTJWSlpDSTZJbWR5YjNkMGFDMXpjMjh0WTJ4cExYWXlMVlZUUkMxTmIyNTBhR3g1SW4wPQ=="}	\N	\N	\N
15	plugin_content_manager_configuration_content_types::api::episode.episode	{"settings":{"bulkable":true,"filterable":true,"searchable":true,"pageSize":10,"mainField":"Title","defaultSortBy":"Title","defaultSortOrder":"ASC"},"metadatas":{"id":{"edit":{},"list":{"label":"id","searchable":true,"sortable":true}},"Title":{"edit":{"label":"Title","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"Title","searchable":true,"sortable":true}},"showId":{"edit":{"label":"showId","description":"","placeholder":"","visible":true,"editable":true,"mainField":"Title"},"list":{"label":"showId","searchable":true,"sortable":true}},"track_id":{"edit":{"label":"track_id","description":"","placeholder":"","visible":true,"editable":true,"mainField":"Title"},"list":{"label":"track_id","searchable":true,"sortable":true}},"createdAt":{"edit":{"label":"createdAt","description":"","placeholder":"","visible":false,"editable":true},"list":{"label":"createdAt","searchable":true,"sortable":true}},"updatedAt":{"edit":{"label":"updatedAt","description":"","placeholder":"","visible":false,"editable":true},"list":{"label":"updatedAt","searchable":true,"sortable":true}},"createdBy":{"edit":{"label":"createdBy","description":"","placeholder":"","visible":false,"editable":true,"mainField":"firstname"},"list":{"label":"createdBy","searchable":true,"sortable":true}},"updatedBy":{"edit":{"label":"updatedBy","description":"","placeholder":"","visible":false,"editable":true,"mainField":"firstname"},"list":{"label":"updatedBy","searchable":true,"sortable":true}},"documentId":{"edit":{},"list":{"label":"documentId","searchable":true,"sortable":true}}},"layouts":{"list":["id","Title","showId","track_id"],"edit":[[{"name":"Title","size":6},{"name":"showId","size":6}],[{"name":"track_id","size":6}]]},"uid":"api::episode.episode"}	object	\N	\N
25	plugin_content_manager_configuration_content_types::admin::api-token	{"settings":{"bulkable":true,"filterable":true,"searchable":true,"pageSize":10,"mainField":"name","defaultSortBy":"name","defaultSortOrder":"ASC"},"metadatas":{"id":{"edit":{},"list":{"label":"id","searchable":true,"sortable":true}},"name":{"edit":{"label":"name","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"name","searchable":true,"sortable":true}},"description":{"edit":{"label":"description","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"description","searchable":true,"sortable":true}},"type":{"edit":{"label":"type","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"type","searchable":true,"sortable":true}},"accessKey":{"edit":{"label":"accessKey","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"accessKey","searchable":true,"sortable":true}},"encryptedKey":{"edit":{"label":"encryptedKey","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"encryptedKey","searchable":true,"sortable":true}},"lastUsedAt":{"edit":{"label":"lastUsedAt","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"lastUsedAt","searchable":true,"sortable":true}},"permissions":{"edit":{"label":"permissions","description":"","placeholder":"","visible":true,"editable":true,"mainField":"action"},"list":{"label":"permissions","searchable":false,"sortable":false}},"expiresAt":{"edit":{"label":"expiresAt","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"expiresAt","searchable":true,"sortable":true}},"lifespan":{"edit":{"label":"lifespan","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"lifespan","searchable":true,"sortable":true}},"createdAt":{"edit":{"label":"createdAt","description":"","placeholder":"","visible":false,"editable":true},"list":{"label":"createdAt","searchable":true,"sortable":true}},"updatedAt":{"edit":{"label":"updatedAt","description":"","placeholder":"","visible":false,"editable":true},"list":{"label":"updatedAt","searchable":true,"sortable":true}},"createdBy":{"edit":{"label":"createdBy","description":"","placeholder":"","visible":false,"editable":true,"mainField":"firstname"},"list":{"label":"createdBy","searchable":true,"sortable":true}},"updatedBy":{"edit":{"label":"updatedBy","description":"","placeholder":"","visible":false,"editable":true,"mainField":"firstname"},"list":{"label":"updatedBy","searchable":true,"sortable":true}},"documentId":{"edit":{},"list":{"label":"documentId","searchable":true,"sortable":true}}},"layouts":{"list":["id","name","description","type"],"edit":[[{"name":"name","size":6},{"name":"description","size":6}],[{"name":"type","size":6},{"name":"accessKey","size":6}],[{"name":"encryptedKey","size":6},{"name":"lastUsedAt","size":6}],[{"name":"permissions","size":6},{"name":"expiresAt","size":6}],[{"name":"lifespan","size":4}]]},"uid":"admin::api-token"}	object	\N	\N
16	plugin_content_manager_configuration_content_types::api::tracklist-item.tracklist-item	{"settings":{"bulkable":true,"filterable":true,"searchable":true,"pageSize":10,"mainField":"Title","defaultSortBy":"Title","defaultSortOrder":"ASC"},"metadatas":{"id":{"edit":{},"list":{"label":"id","searchable":true,"sortable":true}},"Order":{"edit":{"label":"Order","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"Order","searchable":true,"sortable":true}},"Title":{"edit":{"label":"Title","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"Title","searchable":true,"sortable":true}},"Artist":{"edit":{"label":"Artist","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"Artist","searchable":true,"sortable":true}},"Album":{"edit":{"label":"Album","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"Album","searchable":true,"sortable":true}},"Player":{"edit":{"label":"Player","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"Player","searchable":true,"sortable":true}},"Source":{"edit":{"label":"Source","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"Source","searchable":true,"sortable":true}},"Started":{"edit":{"label":"Started","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"Started","searchable":true,"sortable":true}},"Stopped":{"edit":{"label":"Stopped","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"Stopped","searchable":true,"sortable":true}},"PlayTime":{"edit":{"label":"PlayTime","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"PlayTime","searchable":true,"sortable":true}},"track_id":{"edit":{"label":"track_id","description":"","placeholder":"","visible":true,"editable":true,"mainField":"Title"},"list":{"label":"track_id","searchable":true,"sortable":true}},"createdAt":{"edit":{"label":"createdAt","description":"","placeholder":"","visible":false,"editable":true},"list":{"label":"createdAt","searchable":true,"sortable":true}},"updatedAt":{"edit":{"label":"updatedAt","description":"","placeholder":"","visible":false,"editable":true},"list":{"label":"updatedAt","searchable":true,"sortable":true}},"createdBy":{"edit":{"label":"createdBy","description":"","placeholder":"","visible":false,"editable":true,"mainField":"firstname"},"list":{"label":"createdBy","searchable":true,"sortable":true}},"updatedBy":{"edit":{"label":"updatedBy","description":"","placeholder":"","visible":false,"editable":true,"mainField":"firstname"},"list":{"label":"updatedBy","searchable":true,"sortable":true}},"documentId":{"edit":{},"list":{"label":"documentId","searchable":true,"sortable":true}}},"layouts":{"list":["id","Order","Title","Artist"],"edit":[[{"name":"Order","size":4},{"name":"Title","size":6}],[{"name":"Artist","size":6},{"name":"Album","size":6}],[{"name":"Player","size":4},{"name":"Source","size":6}],[{"name":"Started","size":6},{"name":"Stopped","size":6}],[{"name":"PlayTime","size":4},{"name":"track_id","size":6}]]},"uid":"api::tracklist-item.tracklist-item"}	object	\N	\N
83	core_admin_homepage-layout:1	{"version":1,"widgets":[{"uid":"plugin::content-manager.last-edited-entries","width":6},{"uid":"plugin::content-manager.last-published-entries","width":6},{"uid":"plugin::admin.profile-info","width":6},{"uid":"plugin::content-manager.chart-entries","width":6},{"uid":"plugin::admin.key-statistics","width":12}],"updatedAt":"2026-03-05T14:30:58.494Z"}	object	\N	\N
91	plugin_content_manager_configuration_content_types::admin::audit-log	{"settings":{"bulkable":true,"filterable":true,"searchable":true,"pageSize":10,"mainField":"action","defaultSortBy":"action","defaultSortOrder":"ASC"},"metadatas":{"id":{"edit":{},"list":{"label":"id","searchable":true,"sortable":true}},"action":{"edit":{"label":"action","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"action","searchable":true,"sortable":true}},"date":{"edit":{"label":"date","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"date","searchable":true,"sortable":true}},"user":{"edit":{"label":"user","description":"","placeholder":"","visible":true,"editable":true,"mainField":"firstname"},"list":{"label":"user","searchable":true,"sortable":true}},"payload":{"edit":{"label":"payload","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"payload","searchable":false,"sortable":false}},"createdAt":{"edit":{"label":"createdAt","description":"","placeholder":"","visible":false,"editable":true},"list":{"label":"createdAt","searchable":true,"sortable":true}},"updatedAt":{"edit":{"label":"updatedAt","description":"","placeholder":"","visible":false,"editable":true},"list":{"label":"updatedAt","searchable":true,"sortable":true}},"createdBy":{"edit":{"label":"createdBy","description":"","placeholder":"","visible":false,"editable":true,"mainField":"firstname"},"list":{"label":"createdBy","searchable":true,"sortable":true}},"updatedBy":{"edit":{"label":"updatedBy","description":"","placeholder":"","visible":false,"editable":true,"mainField":"firstname"},"list":{"label":"updatedBy","searchable":true,"sortable":true}},"documentId":{"edit":{},"list":{"label":"documentId","searchable":true,"sortable":true}}},"layouts":{"list":["id","action","date","user"],"edit":[[{"name":"action","size":6},{"name":"date","size":6}],[{"name":"user","size":6}],[{"name":"payload","size":12}]]},"uid":"admin::audit-log"}	object	\N	\N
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
29	plugin_upload_metrics	{"weeklySchedule":"57 9 2 * * 3","lastWeeklyUpdate":1772586597820}	object	\N	\N
20	plugin_content_manager_configuration_content_types::admin::user	{"settings":{"bulkable":true,"filterable":true,"searchable":true,"pageSize":10,"mainField":"firstname","defaultSortBy":"firstname","defaultSortOrder":"ASC"},"metadatas":{"id":{"edit":{},"list":{"label":"id","searchable":true,"sortable":true}},"firstname":{"edit":{"label":"firstname","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"firstname","searchable":true,"sortable":true}},"lastname":{"edit":{"label":"lastname","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"lastname","searchable":true,"sortable":true}},"username":{"edit":{"label":"username","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"username","searchable":true,"sortable":true}},"email":{"edit":{"label":"email","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"email","searchable":true,"sortable":true}},"password":{"edit":{"label":"password","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"password","searchable":true,"sortable":true}},"resetPasswordToken":{"edit":{"label":"resetPasswordToken","description":"","placeholder":"","visible":false,"editable":true},"list":{"label":"resetPasswordToken","searchable":true,"sortable":true}},"registrationToken":{"edit":{"label":"registrationToken","description":"","placeholder":"","visible":false,"editable":true},"list":{"label":"registrationToken","searchable":true,"sortable":true}},"isActive":{"edit":{"label":"isActive","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"isActive","searchable":true,"sortable":true}},"roles":{"edit":{"label":"roles","description":"","placeholder":"","visible":true,"editable":true,"mainField":"name"},"list":{"label":"roles","searchable":false,"sortable":false}},"blocked":{"edit":{"label":"blocked","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"blocked","searchable":true,"sortable":true}},"preferedLanguage":{"edit":{"label":"preferedLanguage","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"preferedLanguage","searchable":true,"sortable":true}},"createdAt":{"edit":{"label":"createdAt","description":"","placeholder":"","visible":false,"editable":true},"list":{"label":"createdAt","searchable":true,"sortable":true}},"updatedAt":{"edit":{"label":"updatedAt","description":"","placeholder":"","visible":false,"editable":true},"list":{"label":"updatedAt","searchable":true,"sortable":true}},"createdBy":{"edit":{"label":"createdBy","description":"","placeholder":"","visible":false,"editable":true,"mainField":"firstname"},"list":{"label":"createdBy","searchable":true,"sortable":true}},"updatedBy":{"edit":{"label":"updatedBy","description":"","placeholder":"","visible":false,"editable":true,"mainField":"firstname"},"list":{"label":"updatedBy","searchable":true,"sortable":true}},"documentId":{"edit":{},"list":{"label":"documentId","searchable":true,"sortable":true}}},"layouts":{"list":["id","firstname","lastname","username"],"edit":[[{"name":"firstname","size":6},{"name":"lastname","size":6}],[{"name":"username","size":6},{"name":"email","size":6}],[{"name":"password","size":6},{"name":"isActive","size":4}],[{"name":"roles","size":6},{"name":"blocked","size":4}],[{"name":"preferedLanguage","size":6}]]},"uid":"admin::user"}	object	\N	\N
39	core_persisted_tables	[{"name":"strapi_history_versions"}]	object	\N	\N
64	plugin_content_manager_configuration_content_types::api::subscription.subscription	{"settings":{"bulkable":true,"filterable":true,"searchable":true,"pageSize":10,"mainField":"documentId","defaultSortBy":"documentId","defaultSortOrder":"ASC"},"metadatas":{"id":{"edit":{},"list":{"label":"id","searchable":true,"sortable":true}},"user_id":{"edit":{"label":"user_id","description":"","placeholder":"","visible":true,"editable":true,"mainField":"username"},"list":{"label":"user_id","searchable":true,"sortable":true}},"supporter_status":{"edit":{"label":"supporter_status","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"supporter_status","searchable":true,"sortable":true}},"price":{"edit":{"label":"price","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"price","searchable":true,"sortable":true}},"period_start":{"edit":{"label":"period_start","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"period_start","searchable":true,"sortable":true}},"period_end":{"edit":{"label":"period_end","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"period_end","searchable":true,"sortable":true}},"stripe_subscription_id":{"edit":{"label":"stripe_subscription_id","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"stripe_subscription_id","searchable":true,"sortable":true}},"stripe_customer_id":{"edit":{"label":"stripe_customer_id","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"stripe_customer_id","searchable":true,"sortable":true}},"cancel_at_period_end":{"edit":{"label":"cancel_at_period_end","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"cancel_at_period_end","searchable":true,"sortable":true}},"createdAt":{"edit":{"label":"createdAt","description":"","placeholder":"","visible":false,"editable":true},"list":{"label":"createdAt","searchable":true,"sortable":true}},"updatedAt":{"edit":{"label":"updatedAt","description":"","placeholder":"","visible":false,"editable":true},"list":{"label":"updatedAt","searchable":true,"sortable":true}},"createdBy":{"edit":{"label":"createdBy","description":"","placeholder":"","visible":false,"editable":true,"mainField":"firstname"},"list":{"label":"createdBy","searchable":true,"sortable":true}},"updatedBy":{"edit":{"label":"updatedBy","description":"","placeholder":"","visible":false,"editable":true,"mainField":"firstname"},"list":{"label":"updatedBy","searchable":true,"sortable":true}},"documentId":{"edit":{},"list":{"label":"documentId","searchable":true,"sortable":true}}},"layouts":{"list":["id","user_id","supporter_status","price"],"edit":[[{"name":"user_id","size":6},{"name":"supporter_status","size":6}],[{"name":"price","size":4},{"name":"period_start","size":6}],[{"name":"period_end","size":6},{"name":"stripe_subscription_id","size":6}],[{"name":"stripe_customer_id","size":6},{"name":"cancel_at_period_end","size":4}]]},"uid":"api::subscription.subscription"}	object	\N	\N
40	ee_disabled_users	[]	object	\N	\N
52	plugin_documentation_config	{"restrictedAccess":false}	object	\N	\N
\.


--
-- Data for Name: strapi_database_schema; Type: TABLE DATA; Schema: strapi; Owner: strapi_user
--

COPY strapi.strapi_database_schema (id, schema, "time", hash) FROM stdin;
99	{"tables":[{"name":"files","indexes":[{"name":"upload_files_folder_path_index","columns":["folder_path"],"type":null},{"name":"upload_files_created_at_index","columns":["created_at"],"type":null},{"name":"upload_files_updated_at_index","columns":["updated_at"],"type":null},{"name":"upload_files_name_index","columns":["name"],"type":null},{"name":"upload_files_size_index","columns":["size"],"type":null},{"name":"upload_files_ext_index","columns":["ext"],"type":null},{"name":"files_documents_idx","columns":["document_id","locale","published_at"]},{"name":"files_created_by_id_fk","columns":["created_by_id"]},{"name":"files_updated_by_id_fk","columns":["updated_by_id"]}],"foreignKeys":[{"name":"files_created_by_id_fk","columns":["created_by_id"],"referencedTable":"admin_users","referencedColumns":["id"],"onDelete":"SET NULL"},{"name":"files_updated_by_id_fk","columns":["updated_by_id"],"referencedTable":"admin_users","referencedColumns":["id"],"onDelete":"SET NULL"}],"columns":[{"name":"id","type":"increments","args":[{"primary":true,"primaryKey":true}],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"document_id","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"name","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"alternative_text","type":"text","args":["longtext"],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"caption","type":"text","args":["longtext"],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"focal_point","type":"jsonb","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"width","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"height","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"formats","type":"jsonb","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"hash","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"ext","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"mime","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"size","type":"decimal","args":[10,2],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"url","type":"text","args":["longtext"],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"preview_url","type":"text","args":["longtext"],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"provider","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"provider_metadata","type":"jsonb","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"folder_path","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"created_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"updated_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"published_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"created_by_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"updated_by_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"locale","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false}]},{"name":"upload_folders","indexes":[{"name":"upload_folders_path_id_index","columns":["path_id"],"type":"unique"},{"name":"upload_folders_path_index","columns":["path"],"type":"unique"},{"name":"upload_folders_documents_idx","columns":["document_id","locale","published_at"]},{"name":"upload_folders_created_by_id_fk","columns":["created_by_id"]},{"name":"upload_folders_updated_by_id_fk","columns":["updated_by_id"]}],"foreignKeys":[{"name":"upload_folders_created_by_id_fk","columns":["created_by_id"],"referencedTable":"admin_users","referencedColumns":["id"],"onDelete":"SET NULL"},{"name":"upload_folders_updated_by_id_fk","columns":["updated_by_id"],"referencedTable":"admin_users","referencedColumns":["id"],"onDelete":"SET NULL"}],"columns":[{"name":"id","type":"increments","args":[{"primary":true,"primaryKey":true}],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"document_id","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"name","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"path_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"path","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"created_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"updated_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"published_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"created_by_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"updated_by_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"locale","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false}]},{"name":"i18n_locale","indexes":[{"name":"i18n_locale_documents_idx","columns":["document_id","locale","published_at"]},{"name":"i18n_locale_created_by_id_fk","columns":["created_by_id"]},{"name":"i18n_locale_updated_by_id_fk","columns":["updated_by_id"]}],"foreignKeys":[{"name":"i18n_locale_created_by_id_fk","columns":["created_by_id"],"referencedTable":"admin_users","referencedColumns":["id"],"onDelete":"SET NULL"},{"name":"i18n_locale_updated_by_id_fk","columns":["updated_by_id"],"referencedTable":"admin_users","referencedColumns":["id"],"onDelete":"SET NULL"}],"columns":[{"name":"id","type":"increments","args":[{"primary":true,"primaryKey":true}],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"document_id","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"name","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"code","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"created_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"updated_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"published_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"created_by_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"updated_by_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"locale","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false}]},{"name":"strapi_releases","indexes":[{"name":"strapi_releases_documents_idx","columns":["document_id","locale","published_at"]},{"name":"strapi_releases_created_by_id_fk","columns":["created_by_id"]},{"name":"strapi_releases_updated_by_id_fk","columns":["updated_by_id"]}],"foreignKeys":[{"name":"strapi_releases_created_by_id_fk","columns":["created_by_id"],"referencedTable":"admin_users","referencedColumns":["id"],"onDelete":"SET NULL"},{"name":"strapi_releases_updated_by_id_fk","columns":["updated_by_id"],"referencedTable":"admin_users","referencedColumns":["id"],"onDelete":"SET NULL"}],"columns":[{"name":"id","type":"increments","args":[{"primary":true,"primaryKey":true}],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"document_id","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"name","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"released_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"scheduled_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"timezone","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"status","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"created_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"updated_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"published_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"created_by_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"updated_by_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"locale","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false}]},{"name":"strapi_release_actions","indexes":[{"name":"strapi_release_actions_documents_idx","columns":["document_id","locale","published_at"]},{"name":"strapi_release_actions_created_by_id_fk","columns":["created_by_id"]},{"name":"strapi_release_actions_updated_by_id_fk","columns":["updated_by_id"]}],"foreignKeys":[{"name":"strapi_release_actions_created_by_id_fk","columns":["created_by_id"],"referencedTable":"admin_users","referencedColumns":["id"],"onDelete":"SET NULL"},{"name":"strapi_release_actions_updated_by_id_fk","columns":["updated_by_id"],"referencedTable":"admin_users","referencedColumns":["id"],"onDelete":"SET NULL"}],"columns":[{"name":"id","type":"increments","args":[{"primary":true,"primaryKey":true}],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"document_id","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"type","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"content_type","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"entry_document_id","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"locale","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"is_entry_valid","type":"boolean","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"created_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"updated_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"published_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"created_by_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"updated_by_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true}]},{"name":"strapi_workflows","indexes":[{"name":"strapi_workflows_documents_idx","columns":["document_id","locale","published_at"]},{"name":"strapi_workflows_created_by_id_fk","columns":["created_by_id"]},{"name":"strapi_workflows_updated_by_id_fk","columns":["updated_by_id"]}],"foreignKeys":[{"name":"strapi_workflows_created_by_id_fk","columns":["created_by_id"],"referencedTable":"admin_users","referencedColumns":["id"],"onDelete":"SET NULL"},{"name":"strapi_workflows_updated_by_id_fk","columns":["updated_by_id"],"referencedTable":"admin_users","referencedColumns":["id"],"onDelete":"SET NULL"}],"columns":[{"name":"id","type":"increments","args":[{"primary":true,"primaryKey":true}],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"document_id","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"name","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"content_types","type":"jsonb","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"created_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"updated_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"published_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"created_by_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"updated_by_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"locale","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false}]},{"name":"strapi_workflows_stages","indexes":[{"name":"strapi_workflows_stages_documents_idx","columns":["document_id","locale","published_at"]},{"name":"strapi_workflows_stages_created_by_id_fk","columns":["created_by_id"]},{"name":"strapi_workflows_stages_updated_by_id_fk","columns":["updated_by_id"]}],"foreignKeys":[{"name":"strapi_workflows_stages_created_by_id_fk","columns":["created_by_id"],"referencedTable":"admin_users","referencedColumns":["id"],"onDelete":"SET NULL"},{"name":"strapi_workflows_stages_updated_by_id_fk","columns":["updated_by_id"],"referencedTable":"admin_users","referencedColumns":["id"],"onDelete":"SET NULL"}],"columns":[{"name":"id","type":"increments","args":[{"primary":true,"primaryKey":true}],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"document_id","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"name","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"color","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"created_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"updated_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"published_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"created_by_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"updated_by_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"locale","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false}]},{"name":"up_permissions","indexes":[{"name":"up_permissions_documents_idx","columns":["document_id","locale","published_at"]},{"name":"up_permissions_created_by_id_fk","columns":["created_by_id"]},{"name":"up_permissions_updated_by_id_fk","columns":["updated_by_id"]}],"foreignKeys":[{"name":"up_permissions_created_by_id_fk","columns":["created_by_id"],"referencedTable":"admin_users","referencedColumns":["id"],"onDelete":"SET NULL"},{"name":"up_permissions_updated_by_id_fk","columns":["updated_by_id"],"referencedTable":"admin_users","referencedColumns":["id"],"onDelete":"SET NULL"}],"columns":[{"name":"id","type":"increments","args":[{"primary":true,"primaryKey":true}],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"document_id","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"action","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"created_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"updated_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"published_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"created_by_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"updated_by_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"locale","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false}]},{"name":"up_roles","indexes":[{"name":"up_roles_documents_idx","columns":["document_id","locale","published_at"]},{"name":"up_roles_created_by_id_fk","columns":["created_by_id"]},{"name":"up_roles_updated_by_id_fk","columns":["updated_by_id"]}],"foreignKeys":[{"name":"up_roles_created_by_id_fk","columns":["created_by_id"],"referencedTable":"admin_users","referencedColumns":["id"],"onDelete":"SET NULL"},{"name":"up_roles_updated_by_id_fk","columns":["updated_by_id"],"referencedTable":"admin_users","referencedColumns":["id"],"onDelete":"SET NULL"}],"columns":[{"name":"id","type":"increments","args":[{"primary":true,"primaryKey":true}],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"document_id","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"name","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"description","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"type","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"created_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"updated_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"published_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"created_by_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"updated_by_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"locale","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false}]},{"name":"up_users","indexes":[{"name":"up_users_documents_idx","columns":["document_id","locale","published_at"]},{"name":"up_users_created_by_id_fk","columns":["created_by_id"]},{"name":"up_users_updated_by_id_fk","columns":["updated_by_id"]}],"foreignKeys":[{"name":"up_users_created_by_id_fk","columns":["created_by_id"],"referencedTable":"admin_users","referencedColumns":["id"],"onDelete":"SET NULL"},{"name":"up_users_updated_by_id_fk","columns":["updated_by_id"],"referencedTable":"admin_users","referencedColumns":["id"],"onDelete":"SET NULL"}],"columns":[{"name":"id","type":"increments","args":[{"primary":true,"primaryKey":true}],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"document_id","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"username","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"email","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"provider","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"password","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"reset_password_token","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"confirmation_token","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"confirmed","type":"boolean","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"blocked","type":"boolean","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"first_name","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"last_name","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"phone_number","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"user_status","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"created_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"updated_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"published_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"created_by_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"updated_by_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"locale","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false}]},{"name":"donations","indexes":[{"name":"donations_documents_idx","columns":["document_id","locale","published_at"]},{"name":"donations_created_by_id_fk","columns":["created_by_id"]},{"name":"donations_updated_by_id_fk","columns":["updated_by_id"]}],"foreignKeys":[{"name":"donations_created_by_id_fk","columns":["created_by_id"],"referencedTable":"admin_users","referencedColumns":["id"],"onDelete":"SET NULL"},{"name":"donations_updated_by_id_fk","columns":["updated_by_id"],"referencedTable":"admin_users","referencedColumns":["id"],"onDelete":"SET NULL"}],"columns":[{"name":"id","type":"increments","args":[{"primary":true,"primaryKey":true}],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"document_id","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"amount","type":"decimal","args":[10,2],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"processed_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"donor_email","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"donor_name","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"stripe_payment_intent_id","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"created_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"updated_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"published_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"created_by_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"updated_by_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"locale","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false}]},{"name":"episodes","indexes":[{"name":"episodes_documents_idx","columns":["document_id","locale","published_at"]},{"name":"episodes_created_by_id_fk","columns":["created_by_id"]},{"name":"episodes_updated_by_id_fk","columns":["updated_by_id"]}],"foreignKeys":[{"name":"episodes_created_by_id_fk","columns":["created_by_id"],"referencedTable":"admin_users","referencedColumns":["id"],"onDelete":"SET NULL"},{"name":"episodes_updated_by_id_fk","columns":["updated_by_id"],"referencedTable":"admin_users","referencedColumns":["id"],"onDelete":"SET NULL"}],"columns":[{"name":"id","type":"increments","args":[{"primary":true,"primaryKey":true}],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"document_id","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"title","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"created_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"updated_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"published_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"created_by_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"updated_by_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"locale","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false}]},{"name":"shows","indexes":[{"name":"shows_documents_idx","columns":["document_id","locale","published_at"]},{"name":"shows_created_by_id_fk","columns":["created_by_id"]},{"name":"shows_updated_by_id_fk","columns":["updated_by_id"]}],"foreignKeys":[{"name":"shows_created_by_id_fk","columns":["created_by_id"],"referencedTable":"admin_users","referencedColumns":["id"],"onDelete":"SET NULL"},{"name":"shows_updated_by_id_fk","columns":["updated_by_id"],"referencedTable":"admin_users","referencedColumns":["id"],"onDelete":"SET NULL"}],"columns":[{"name":"id","type":"increments","args":[{"primary":true,"primaryKey":true}],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"document_id","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"title","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"description","type":"text","args":["longtext"],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"start","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"ends","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"created_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"updated_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"published_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"created_by_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"updated_by_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"locale","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false}]},{"name":"subscriptions","indexes":[{"name":"subscriptions_documents_idx","columns":["document_id","locale","published_at"]},{"name":"subscriptions_created_by_id_fk","columns":["created_by_id"]},{"name":"subscriptions_updated_by_id_fk","columns":["updated_by_id"]}],"foreignKeys":[{"name":"subscriptions_created_by_id_fk","columns":["created_by_id"],"referencedTable":"admin_users","referencedColumns":["id"],"onDelete":"SET NULL"},{"name":"subscriptions_updated_by_id_fk","columns":["updated_by_id"],"referencedTable":"admin_users","referencedColumns":["id"],"onDelete":"SET NULL"}],"columns":[{"name":"id","type":"increments","args":[{"primary":true,"primaryKey":true}],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"document_id","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"supporter_status","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"price","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"period_start","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"period_end","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"stripe_subscription_id","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"stripe_customer_id","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"cancel_at_period_end","type":"boolean","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"created_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"updated_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"published_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"created_by_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"updated_by_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"locale","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false}]},{"name":"tags","indexes":[{"name":"tags_documents_idx","columns":["document_id","locale","published_at"]},{"name":"tags_created_by_id_fk","columns":["created_by_id"]},{"name":"tags_updated_by_id_fk","columns":["updated_by_id"]}],"foreignKeys":[{"name":"tags_created_by_id_fk","columns":["created_by_id"],"referencedTable":"admin_users","referencedColumns":["id"],"onDelete":"SET NULL"},{"name":"tags_updated_by_id_fk","columns":["updated_by_id"],"referencedTable":"admin_users","referencedColumns":["id"],"onDelete":"SET NULL"}],"columns":[{"name":"id","type":"increments","args":[{"primary":true,"primaryKey":true}],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"document_id","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"name","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"created_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"updated_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"published_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"created_by_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"updated_by_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"locale","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false}]},{"name":"tracks","indexes":[{"name":"tracks_documents_idx","columns":["document_id","locale","published_at"]},{"name":"tracks_created_by_id_fk","columns":["created_by_id"]},{"name":"tracks_updated_by_id_fk","columns":["updated_by_id"]}],"foreignKeys":[{"name":"tracks_created_by_id_fk","columns":["created_by_id"],"referencedTable":"admin_users","referencedColumns":["id"],"onDelete":"SET NULL"},{"name":"tracks_updated_by_id_fk","columns":["updated_by_id"],"referencedTable":"admin_users","referencedColumns":["id"],"onDelete":"SET NULL"}],"columns":[{"name":"id","type":"increments","args":[{"primary":true,"primaryKey":true}],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"document_id","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"title","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"created_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"updated_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"published_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"created_by_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"updated_by_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"locale","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false}]},{"name":"tracklist_items","indexes":[{"name":"tracklist_items_documents_idx","columns":["document_id","locale","published_at"]},{"name":"tracklist_items_created_by_id_fk","columns":["created_by_id"]},{"name":"tracklist_items_updated_by_id_fk","columns":["updated_by_id"]}],"foreignKeys":[{"name":"tracklist_items_created_by_id_fk","columns":["created_by_id"],"referencedTable":"admin_users","referencedColumns":["id"],"onDelete":"SET NULL"},{"name":"tracklist_items_updated_by_id_fk","columns":["updated_by_id"],"referencedTable":"admin_users","referencedColumns":["id"],"onDelete":"SET NULL"}],"columns":[{"name":"id","type":"increments","args":[{"primary":true,"primaryKey":true}],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"document_id","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"order","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"title","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"artist","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"album","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"player","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"source","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"started","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"stopped","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"play_time","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"created_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"updated_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"published_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"created_by_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"updated_by_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"locale","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false}]},{"name":"admin_permissions","indexes":[{"name":"admin_permissions_documents_idx","columns":["document_id","locale","published_at"]},{"name":"admin_permissions_created_by_id_fk","columns":["created_by_id"]},{"name":"admin_permissions_updated_by_id_fk","columns":["updated_by_id"]}],"foreignKeys":[{"name":"admin_permissions_created_by_id_fk","columns":["created_by_id"],"referencedTable":"admin_users","referencedColumns":["id"],"onDelete":"SET NULL"},{"name":"admin_permissions_updated_by_id_fk","columns":["updated_by_id"],"referencedTable":"admin_users","referencedColumns":["id"],"onDelete":"SET NULL"}],"columns":[{"name":"id","type":"increments","args":[{"primary":true,"primaryKey":true}],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"document_id","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"action","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"action_parameters","type":"jsonb","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"subject","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"properties","type":"jsonb","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"conditions","type":"jsonb","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"created_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"updated_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"published_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"created_by_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"updated_by_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"locale","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false}]},{"name":"admin_users","indexes":[{"name":"admin_users_documents_idx","columns":["document_id","locale","published_at"]},{"name":"admin_users_created_by_id_fk","columns":["created_by_id"]},{"name":"admin_users_updated_by_id_fk","columns":["updated_by_id"]}],"foreignKeys":[{"name":"admin_users_created_by_id_fk","columns":["created_by_id"],"referencedTable":"admin_users","referencedColumns":["id"],"onDelete":"SET NULL"},{"name":"admin_users_updated_by_id_fk","columns":["updated_by_id"],"referencedTable":"admin_users","referencedColumns":["id"],"onDelete":"SET NULL"}],"columns":[{"name":"id","type":"increments","args":[{"primary":true,"primaryKey":true}],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"document_id","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"firstname","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"lastname","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"username","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"email","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"password","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"reset_password_token","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"registration_token","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"is_active","type":"boolean","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"blocked","type":"boolean","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"prefered_language","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"created_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"updated_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"published_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"created_by_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"updated_by_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"locale","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false}]},{"name":"admin_roles","indexes":[{"name":"admin_roles_documents_idx","columns":["document_id","locale","published_at"]},{"name":"admin_roles_created_by_id_fk","columns":["created_by_id"]},{"name":"admin_roles_updated_by_id_fk","columns":["updated_by_id"]}],"foreignKeys":[{"name":"admin_roles_created_by_id_fk","columns":["created_by_id"],"referencedTable":"admin_users","referencedColumns":["id"],"onDelete":"SET NULL"},{"name":"admin_roles_updated_by_id_fk","columns":["updated_by_id"],"referencedTable":"admin_users","referencedColumns":["id"],"onDelete":"SET NULL"}],"columns":[{"name":"id","type":"increments","args":[{"primary":true,"primaryKey":true}],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"document_id","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"name","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"code","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"description","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"created_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"updated_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"published_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"created_by_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"updated_by_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"locale","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false}]},{"name":"strapi_api_tokens","indexes":[{"name":"strapi_api_tokens_documents_idx","columns":["document_id","locale","published_at"]},{"name":"strapi_api_tokens_created_by_id_fk","columns":["created_by_id"]},{"name":"strapi_api_tokens_updated_by_id_fk","columns":["updated_by_id"]}],"foreignKeys":[{"name":"strapi_api_tokens_created_by_id_fk","columns":["created_by_id"],"referencedTable":"admin_users","referencedColumns":["id"],"onDelete":"SET NULL"},{"name":"strapi_api_tokens_updated_by_id_fk","columns":["updated_by_id"],"referencedTable":"admin_users","referencedColumns":["id"],"onDelete":"SET NULL"}],"columns":[{"name":"id","type":"increments","args":[{"primary":true,"primaryKey":true}],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"document_id","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"name","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"description","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"type","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"access_key","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"encrypted_key","type":"text","args":["longtext"],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"last_used_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"expires_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"lifespan","type":"bigInteger","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"created_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"updated_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"published_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"created_by_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"updated_by_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"locale","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false}]},{"name":"strapi_api_token_permissions","indexes":[{"name":"strapi_api_token_permissions_documents_idx","columns":["document_id","locale","published_at"]},{"name":"strapi_api_token_permissions_created_by_id_fk","columns":["created_by_id"]},{"name":"strapi_api_token_permissions_updated_by_id_fk","columns":["updated_by_id"]}],"foreignKeys":[{"name":"strapi_api_token_permissions_created_by_id_fk","columns":["created_by_id"],"referencedTable":"admin_users","referencedColumns":["id"],"onDelete":"SET NULL"},{"name":"strapi_api_token_permissions_updated_by_id_fk","columns":["updated_by_id"],"referencedTable":"admin_users","referencedColumns":["id"],"onDelete":"SET NULL"}],"columns":[{"name":"id","type":"increments","args":[{"primary":true,"primaryKey":true}],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"document_id","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"action","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"created_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"updated_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"published_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"created_by_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"updated_by_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"locale","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false}]},{"name":"strapi_transfer_tokens","indexes":[{"name":"strapi_transfer_tokens_documents_idx","columns":["document_id","locale","published_at"]},{"name":"strapi_transfer_tokens_created_by_id_fk","columns":["created_by_id"]},{"name":"strapi_transfer_tokens_updated_by_id_fk","columns":["updated_by_id"]}],"foreignKeys":[{"name":"strapi_transfer_tokens_created_by_id_fk","columns":["created_by_id"],"referencedTable":"admin_users","referencedColumns":["id"],"onDelete":"SET NULL"},{"name":"strapi_transfer_tokens_updated_by_id_fk","columns":["updated_by_id"],"referencedTable":"admin_users","referencedColumns":["id"],"onDelete":"SET NULL"}],"columns":[{"name":"id","type":"increments","args":[{"primary":true,"primaryKey":true}],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"document_id","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"name","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"description","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"access_key","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"last_used_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"expires_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"lifespan","type":"bigInteger","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"created_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"updated_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"published_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"created_by_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"updated_by_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"locale","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false}]},{"name":"strapi_transfer_token_permissions","indexes":[{"name":"strapi_transfer_token_permissions_documents_idx","columns":["document_id","locale","published_at"]},{"name":"strapi_transfer_token_permissions_created_by_id_fk","columns":["created_by_id"]},{"name":"strapi_transfer_token_permissions_updated_by_id_fk","columns":["updated_by_id"]}],"foreignKeys":[{"name":"strapi_transfer_token_permissions_created_by_id_fk","columns":["created_by_id"],"referencedTable":"admin_users","referencedColumns":["id"],"onDelete":"SET NULL"},{"name":"strapi_transfer_token_permissions_updated_by_id_fk","columns":["updated_by_id"],"referencedTable":"admin_users","referencedColumns":["id"],"onDelete":"SET NULL"}],"columns":[{"name":"id","type":"increments","args":[{"primary":true,"primaryKey":true}],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"document_id","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"action","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"created_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"updated_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"published_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"created_by_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"updated_by_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"locale","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false}]},{"name":"strapi_sessions","indexes":[{"name":"strapi_sessions_documents_idx","columns":["document_id","locale","published_at"]},{"name":"strapi_sessions_created_by_id_fk","columns":["created_by_id"]},{"name":"strapi_sessions_updated_by_id_fk","columns":["updated_by_id"]}],"foreignKeys":[{"name":"strapi_sessions_created_by_id_fk","columns":["created_by_id"],"referencedTable":"admin_users","referencedColumns":["id"],"onDelete":"SET NULL"},{"name":"strapi_sessions_updated_by_id_fk","columns":["updated_by_id"],"referencedTable":"admin_users","referencedColumns":["id"],"onDelete":"SET NULL"}],"columns":[{"name":"id","type":"increments","args":[{"primary":true,"primaryKey":true}],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"document_id","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"user_id","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"session_id","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"child_id","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"device_id","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"origin","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"expires_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"absolute_expires_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"status","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"type","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"created_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"updated_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"published_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"created_by_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"updated_by_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"locale","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false}]},{"name":"strapi_audit_logs","indexes":[{"name":"strapi_audit_logs_documents_idx","columns":["document_id","locale","published_at"]},{"name":"strapi_audit_logs_created_by_id_fk","columns":["created_by_id"]},{"name":"strapi_audit_logs_updated_by_id_fk","columns":["updated_by_id"]}],"foreignKeys":[{"name":"strapi_audit_logs_created_by_id_fk","columns":["created_by_id"],"referencedTable":"admin_users","referencedColumns":["id"],"onDelete":"SET NULL"},{"name":"strapi_audit_logs_updated_by_id_fk","columns":["updated_by_id"],"referencedTable":"admin_users","referencedColumns":["id"],"onDelete":"SET NULL"}],"columns":[{"name":"id","type":"increments","args":[{"primary":true,"primaryKey":true}],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"document_id","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"action","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"date","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"payload","type":"jsonb","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"created_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"updated_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"published_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"created_by_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"updated_by_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"locale","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false}]},{"name":"strapi_core_store_settings","indexes":[],"foreignKeys":[],"columns":[{"name":"id","type":"increments","args":[{"primary":true,"primaryKey":true}],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"key","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"value","type":"text","args":["longtext"],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"type","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"environment","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"tag","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false}]},{"name":"strapi_webhooks","indexes":[],"foreignKeys":[],"columns":[{"name":"id","type":"increments","args":[{"primary":true,"primaryKey":true}],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"name","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"url","type":"text","args":["longtext"],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"headers","type":"jsonb","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"events","type":"jsonb","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"enabled","type":"boolean","args":[],"defaultTo":null,"notNullable":false,"unsigned":false}]},{"name":"strapi_history_versions","indexes":[{"name":"strapi_history_versions_created_by_id_fk","columns":["created_by_id"]}],"foreignKeys":[{"name":"strapi_history_versions_created_by_id_fk","columns":["created_by_id"],"referencedTable":"admin_users","referencedColumns":["id"],"onDelete":"SET NULL"}],"columns":[{"name":"id","type":"increments","args":[{"primary":true,"primaryKey":true}],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"content_type","type":"string","args":[],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"related_document_id","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"locale","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"status","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"data","type":"jsonb","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"schema","type":"jsonb","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"created_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"created_by_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true}]},{"name":"strapi_ai_metadata_jobs","indexes":[],"foreignKeys":[],"columns":[{"name":"id","type":"increments","args":[{"primary":true,"primaryKey":true}],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"status","type":"string","args":[],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"created_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"completed_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false}]},{"name":"strapi_ai_localization_jobs","indexes":[],"foreignKeys":[],"columns":[{"name":"id","type":"increments","args":[{"primary":true,"primaryKey":true}],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"content_type","type":"string","args":[],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"related_document_id","type":"string","args":[],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"source_locale","type":"string","args":[],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"target_locales","type":"jsonb","args":[],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"status","type":"string","args":[],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"created_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"updated_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false}]},{"name":"files_related_mph","indexes":[{"name":"files_related_mph_fk","columns":["file_id"]},{"name":"files_related_mph_oidx","columns":["order"]},{"name":"files_related_mph_idix","columns":["related_id"]}],"foreignKeys":[{"name":"files_related_mph_fk","columns":["file_id"],"referencedColumns":["id"],"referencedTable":"files","onDelete":"CASCADE"}],"columns":[{"name":"id","type":"increments","args":[{"primary":true,"primaryKey":true}],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"file_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"related_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"related_type","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"field","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"order","type":"double","args":[],"defaultTo":null,"notNullable":false,"unsigned":true}]},{"name":"files_folder_lnk","indexes":[{"name":"files_folder_lnk_fk","columns":["file_id"]},{"name":"files_folder_lnk_ifk","columns":["folder_id"]},{"name":"files_folder_lnk_uq","columns":["file_id","folder_id"],"type":"unique"},{"name":"files_folder_lnk_oifk","columns":["file_ord"]}],"foreignKeys":[{"name":"files_folder_lnk_fk","columns":["file_id"],"referencedColumns":["id"],"referencedTable":"files","onDelete":"CASCADE"},{"name":"files_folder_lnk_ifk","columns":["folder_id"],"referencedColumns":["id"],"referencedTable":"upload_folders","onDelete":"CASCADE"}],"columns":[{"name":"id","type":"increments","args":[{"primary":true,"primaryKey":true}],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"file_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"folder_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"file_ord","type":"double","args":[],"defaultTo":null,"notNullable":false,"unsigned":true}]},{"name":"upload_folders_parent_lnk","indexes":[{"name":"upload_folders_parent_lnk_fk","columns":["folder_id"]},{"name":"upload_folders_parent_lnk_ifk","columns":["inv_folder_id"]},{"name":"upload_folders_parent_lnk_uq","columns":["folder_id","inv_folder_id"],"type":"unique"},{"name":"upload_folders_parent_lnk_oifk","columns":["folder_ord"]}],"foreignKeys":[{"name":"upload_folders_parent_lnk_fk","columns":["folder_id"],"referencedColumns":["id"],"referencedTable":"upload_folders","onDelete":"CASCADE"},{"name":"upload_folders_parent_lnk_ifk","columns":["inv_folder_id"],"referencedColumns":["id"],"referencedTable":"upload_folders","onDelete":"CASCADE"}],"columns":[{"name":"id","type":"increments","args":[{"primary":true,"primaryKey":true}],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"folder_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"inv_folder_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"folder_ord","type":"double","args":[],"defaultTo":null,"notNullable":false,"unsigned":true}]},{"name":"strapi_release_actions_release_lnk","indexes":[{"name":"strapi_release_actions_release_lnk_fk","columns":["release_action_id"]},{"name":"strapi_release_actions_release_lnk_ifk","columns":["release_id"]},{"name":"strapi_release_actions_release_lnk_uq","columns":["release_action_id","release_id"],"type":"unique"},{"name":"strapi_release_actions_release_lnk_oifk","columns":["release_action_ord"]}],"foreignKeys":[{"name":"strapi_release_actions_release_lnk_fk","columns":["release_action_id"],"referencedColumns":["id"],"referencedTable":"strapi_release_actions","onDelete":"CASCADE"},{"name":"strapi_release_actions_release_lnk_ifk","columns":["release_id"],"referencedColumns":["id"],"referencedTable":"strapi_releases","onDelete":"CASCADE"}],"columns":[{"name":"id","type":"increments","args":[{"primary":true,"primaryKey":true}],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"release_action_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"release_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"release_action_ord","type":"double","args":[],"defaultTo":null,"notNullable":false,"unsigned":true}]},{"name":"strapi_workflows_stage_required_to_publish_lnk","indexes":[{"name":"strapi_workflows_stage_required_to_publish_lnk_fk","columns":["workflow_id"]},{"name":"strapi_workflows_stage_required_to_publish_lnk_ifk","columns":["workflow_stage_id"]},{"name":"strapi_workflows_stage_required_to_publish_lnk_uq","columns":["workflow_id","workflow_stage_id"],"type":"unique"}],"foreignKeys":[{"name":"strapi_workflows_stage_required_to_publish_lnk_fk","columns":["workflow_id"],"referencedColumns":["id"],"referencedTable":"strapi_workflows","onDelete":"CASCADE"},{"name":"strapi_workflows_stage_required_to_publish_lnk_ifk","columns":["workflow_stage_id"],"referencedColumns":["id"],"referencedTable":"strapi_workflows_stages","onDelete":"CASCADE"}],"columns":[{"name":"id","type":"increments","args":[{"primary":true,"primaryKey":true}],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"workflow_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"workflow_stage_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true}]},{"name":"strapi_workflows_stages_workflow_lnk","indexes":[{"name":"strapi_workflows_stages_workflow_lnk_fk","columns":["workflow_stage_id"]},{"name":"strapi_workflows_stages_workflow_lnk_ifk","columns":["workflow_id"]},{"name":"strapi_workflows_stages_workflow_lnk_uq","columns":["workflow_stage_id","workflow_id"],"type":"unique"},{"name":"strapi_workflows_stages_workflow_lnk_oifk","columns":["workflow_stage_ord"]}],"foreignKeys":[{"name":"strapi_workflows_stages_workflow_lnk_fk","columns":["workflow_stage_id"],"referencedColumns":["id"],"referencedTable":"strapi_workflows_stages","onDelete":"CASCADE"},{"name":"strapi_workflows_stages_workflow_lnk_ifk","columns":["workflow_id"],"referencedColumns":["id"],"referencedTable":"strapi_workflows","onDelete":"CASCADE"}],"columns":[{"name":"id","type":"increments","args":[{"primary":true,"primaryKey":true}],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"workflow_stage_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"workflow_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"workflow_stage_ord","type":"double","args":[],"defaultTo":null,"notNullable":false,"unsigned":true}]},{"name":"strapi_workflows_stages_permissions_lnk","indexes":[{"name":"strapi_workflows_stages_permissions_lnk_fk","columns":["workflow_stage_id"]},{"name":"strapi_workflows_stages_permissions_lnk_ifk","columns":["permission_id"]},{"name":"strapi_workflows_stages_permissions_lnk_uq","columns":["workflow_stage_id","permission_id"],"type":"unique"},{"name":"strapi_workflows_stages_permissions_lnk_ofk","columns":["permission_ord"]}],"foreignKeys":[{"name":"strapi_workflows_stages_permissions_lnk_fk","columns":["workflow_stage_id"],"referencedColumns":["id"],"referencedTable":"strapi_workflows_stages","onDelete":"CASCADE"},{"name":"strapi_workflows_stages_permissions_lnk_ifk","columns":["permission_id"],"referencedColumns":["id"],"referencedTable":"admin_permissions","onDelete":"CASCADE"}],"columns":[{"name":"id","type":"increments","args":[{"primary":true,"primaryKey":true}],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"workflow_stage_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"permission_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"permission_ord","type":"double","args":[],"defaultTo":null,"notNullable":false,"unsigned":true}]},{"name":"up_permissions_role_lnk","indexes":[{"name":"up_permissions_role_lnk_fk","columns":["permission_id"]},{"name":"up_permissions_role_lnk_ifk","columns":["role_id"]},{"name":"up_permissions_role_lnk_uq","columns":["permission_id","role_id"],"type":"unique"},{"name":"up_permissions_role_lnk_oifk","columns":["permission_ord"]}],"foreignKeys":[{"name":"up_permissions_role_lnk_fk","columns":["permission_id"],"referencedColumns":["id"],"referencedTable":"up_permissions","onDelete":"CASCADE"},{"name":"up_permissions_role_lnk_ifk","columns":["role_id"],"referencedColumns":["id"],"referencedTable":"up_roles","onDelete":"CASCADE"}],"columns":[{"name":"id","type":"increments","args":[{"primary":true,"primaryKey":true}],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"permission_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"role_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"permission_ord","type":"double","args":[],"defaultTo":null,"notNullable":false,"unsigned":true}]},{"name":"up_users_role_lnk","indexes":[{"name":"up_users_role_lnk_fk","columns":["user_id"]},{"name":"up_users_role_lnk_ifk","columns":["role_id"]},{"name":"up_users_role_lnk_uq","columns":["user_id","role_id"],"type":"unique"},{"name":"up_users_role_lnk_oifk","columns":["user_ord"]}],"foreignKeys":[{"name":"up_users_role_lnk_fk","columns":["user_id"],"referencedColumns":["id"],"referencedTable":"up_users","onDelete":"CASCADE"},{"name":"up_users_role_lnk_ifk","columns":["role_id"],"referencedColumns":["id"],"referencedTable":"up_roles","onDelete":"CASCADE"}],"columns":[{"name":"id","type":"increments","args":[{"primary":true,"primaryKey":true}],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"user_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"role_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"user_ord","type":"double","args":[],"defaultTo":null,"notNullable":false,"unsigned":true}]},{"name":"donations_user_id_lnk","indexes":[{"name":"donations_user_id_lnk_fk","columns":["donation_id"]},{"name":"donations_user_id_lnk_ifk","columns":["user_id"]},{"name":"donations_user_id_lnk_uq","columns":["donation_id","user_id"],"type":"unique"}],"foreignKeys":[{"name":"donations_user_id_lnk_fk","columns":["donation_id"],"referencedColumns":["id"],"referencedTable":"donations","onDelete":"CASCADE"},{"name":"donations_user_id_lnk_ifk","columns":["user_id"],"referencedColumns":["id"],"referencedTable":"up_users","onDelete":"CASCADE"}],"columns":[{"name":"id","type":"increments","args":[{"primary":true,"primaryKey":true}],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"donation_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"user_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true}]},{"name":"episodes_show_id_lnk","indexes":[{"name":"episodes_show_id_lnk_fk","columns":["episode_id"]},{"name":"episodes_show_id_lnk_ifk","columns":["show_id"]},{"name":"episodes_show_id_lnk_uq","columns":["episode_id","show_id"],"type":"unique"},{"name":"episodes_show_id_lnk_oifk","columns":["episode_ord"]}],"foreignKeys":[{"name":"episodes_show_id_lnk_fk","columns":["episode_id"],"referencedColumns":["id"],"referencedTable":"episodes","onDelete":"CASCADE"},{"name":"episodes_show_id_lnk_ifk","columns":["show_id"],"referencedColumns":["id"],"referencedTable":"shows","onDelete":"CASCADE"}],"columns":[{"name":"id","type":"increments","args":[{"primary":true,"primaryKey":true}],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"episode_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"show_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"episode_ord","type":"double","args":[],"defaultTo":null,"notNullable":false,"unsigned":true}]},{"name":"shows_tags_lnk","indexes":[{"name":"shows_tags_lnk_fk","columns":["show_id"]},{"name":"shows_tags_lnk_ifk","columns":["tag_id"]},{"name":"shows_tags_lnk_uq","columns":["show_id","tag_id"],"type":"unique"},{"name":"shows_tags_lnk_ofk","columns":["tag_ord"]}],"foreignKeys":[{"name":"shows_tags_lnk_fk","columns":["show_id"],"referencedColumns":["id"],"referencedTable":"shows","onDelete":"CASCADE"},{"name":"shows_tags_lnk_ifk","columns":["tag_id"],"referencedColumns":["id"],"referencedTable":"tags","onDelete":"CASCADE"}],"columns":[{"name":"id","type":"increments","args":[{"primary":true,"primaryKey":true}],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"show_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"tag_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"tag_ord","type":"double","args":[],"defaultTo":null,"notNullable":false,"unsigned":true}]},{"name":"subscriptions_user_id_lnk","indexes":[{"name":"subscriptions_user_id_lnk_fk","columns":["subscription_id"]},{"name":"subscriptions_user_id_lnk_ifk","columns":["user_id"]},{"name":"subscriptions_user_id_lnk_uq","columns":["subscription_id","user_id"],"type":"unique"}],"foreignKeys":[{"name":"subscriptions_user_id_lnk_fk","columns":["subscription_id"],"referencedColumns":["id"],"referencedTable":"subscriptions","onDelete":"CASCADE"},{"name":"subscriptions_user_id_lnk_ifk","columns":["user_id"],"referencedColumns":["id"],"referencedTable":"up_users","onDelete":"CASCADE"}],"columns":[{"name":"id","type":"increments","args":[{"primary":true,"primaryKey":true}],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"subscription_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"user_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true}]},{"name":"tracks_episode_id_lnk","indexes":[{"name":"tracks_episode_id_lnk_fk","columns":["track_id"]},{"name":"tracks_episode_id_lnk_ifk","columns":["episode_id"]},{"name":"tracks_episode_id_lnk_uq","columns":["track_id","episode_id"],"type":"unique"}],"foreignKeys":[{"name":"tracks_episode_id_lnk_fk","columns":["track_id"],"referencedColumns":["id"],"referencedTable":"tracks","onDelete":"CASCADE"},{"name":"tracks_episode_id_lnk_ifk","columns":["episode_id"],"referencedColumns":["id"],"referencedTable":"episodes","onDelete":"CASCADE"}],"columns":[{"name":"id","type":"increments","args":[{"primary":true,"primaryKey":true}],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"track_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"episode_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true}]},{"name":"tracklist_items_track_id_lnk","indexes":[{"name":"tracklist_items_track_id_lnk_fk","columns":["tracklist_item_id"]},{"name":"tracklist_items_track_id_lnk_ifk","columns":["track_id"]},{"name":"tracklist_items_track_id_lnk_uq","columns":["tracklist_item_id","track_id"],"type":"unique"},{"name":"tracklist_items_track_id_lnk_oifk","columns":["tracklist_item_ord"]}],"foreignKeys":[{"name":"tracklist_items_track_id_lnk_fk","columns":["tracklist_item_id"],"referencedColumns":["id"],"referencedTable":"tracklist_items","onDelete":"CASCADE"},{"name":"tracklist_items_track_id_lnk_ifk","columns":["track_id"],"referencedColumns":["id"],"referencedTable":"tracks","onDelete":"CASCADE"}],"columns":[{"name":"id","type":"increments","args":[{"primary":true,"primaryKey":true}],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"tracklist_item_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"track_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"tracklist_item_ord","type":"double","args":[],"defaultTo":null,"notNullable":false,"unsigned":true}]},{"name":"admin_permissions_role_lnk","indexes":[{"name":"admin_permissions_role_lnk_fk","columns":["permission_id"]},{"name":"admin_permissions_role_lnk_ifk","columns":["role_id"]},{"name":"admin_permissions_role_lnk_uq","columns":["permission_id","role_id"],"type":"unique"},{"name":"admin_permissions_role_lnk_oifk","columns":["permission_ord"]}],"foreignKeys":[{"name":"admin_permissions_role_lnk_fk","columns":["permission_id"],"referencedColumns":["id"],"referencedTable":"admin_permissions","onDelete":"CASCADE"},{"name":"admin_permissions_role_lnk_ifk","columns":["role_id"],"referencedColumns":["id"],"referencedTable":"admin_roles","onDelete":"CASCADE"}],"columns":[{"name":"id","type":"increments","args":[{"primary":true,"primaryKey":true}],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"permission_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"role_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"permission_ord","type":"double","args":[],"defaultTo":null,"notNullable":false,"unsigned":true}]},{"name":"admin_users_roles_lnk","indexes":[{"name":"admin_users_roles_lnk_fk","columns":["user_id"]},{"name":"admin_users_roles_lnk_ifk","columns":["role_id"]},{"name":"admin_users_roles_lnk_uq","columns":["user_id","role_id"],"type":"unique"},{"name":"admin_users_roles_lnk_ofk","columns":["role_ord"]},{"name":"admin_users_roles_lnk_oifk","columns":["user_ord"]}],"foreignKeys":[{"name":"admin_users_roles_lnk_fk","columns":["user_id"],"referencedColumns":["id"],"referencedTable":"admin_users","onDelete":"CASCADE"},{"name":"admin_users_roles_lnk_ifk","columns":["role_id"],"referencedColumns":["id"],"referencedTable":"admin_roles","onDelete":"CASCADE"}],"columns":[{"name":"id","type":"increments","args":[{"primary":true,"primaryKey":true}],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"user_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"role_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"role_ord","type":"double","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"user_ord","type":"double","args":[],"defaultTo":null,"notNullable":false,"unsigned":true}]},{"name":"strapi_api_token_permissions_token_lnk","indexes":[{"name":"strapi_api_token_permissions_token_lnk_fk","columns":["api_token_permission_id"]},{"name":"strapi_api_token_permissions_token_lnk_ifk","columns":["api_token_id"]},{"name":"strapi_api_token_permissions_token_lnk_uq","columns":["api_token_permission_id","api_token_id"],"type":"unique"},{"name":"strapi_api_token_permissions_token_lnk_oifk","columns":["api_token_permission_ord"]}],"foreignKeys":[{"name":"strapi_api_token_permissions_token_lnk_fk","columns":["api_token_permission_id"],"referencedColumns":["id"],"referencedTable":"strapi_api_token_permissions","onDelete":"CASCADE"},{"name":"strapi_api_token_permissions_token_lnk_ifk","columns":["api_token_id"],"referencedColumns":["id"],"referencedTable":"strapi_api_tokens","onDelete":"CASCADE"}],"columns":[{"name":"id","type":"increments","args":[{"primary":true,"primaryKey":true}],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"api_token_permission_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"api_token_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"api_token_permission_ord","type":"double","args":[],"defaultTo":null,"notNullable":false,"unsigned":true}]},{"name":"strapi_transfer_token_permissions_token_lnk","indexes":[{"name":"strapi_transfer_token_permissions_token_lnk_fk","columns":["transfer_token_permission_id"]},{"name":"strapi_transfer_token_permissions_token_lnk_ifk","columns":["transfer_token_id"]},{"name":"strapi_transfer_token_permissions_token_lnk_uq","columns":["transfer_token_permission_id","transfer_token_id"],"type":"unique"},{"name":"strapi_transfer_token_permissions_token_lnk_oifk","columns":["transfer_token_permission_ord"]}],"foreignKeys":[{"name":"strapi_transfer_token_permissions_token_lnk_fk","columns":["transfer_token_permission_id"],"referencedColumns":["id"],"referencedTable":"strapi_transfer_token_permissions","onDelete":"CASCADE"},{"name":"strapi_transfer_token_permissions_token_lnk_ifk","columns":["transfer_token_id"],"referencedColumns":["id"],"referencedTable":"strapi_transfer_tokens","onDelete":"CASCADE"}],"columns":[{"name":"id","type":"increments","args":[{"primary":true,"primaryKey":true}],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"transfer_token_permission_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"transfer_token_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"transfer_token_permission_ord","type":"double","args":[],"defaultTo":null,"notNullable":false,"unsigned":true}]},{"name":"strapi_audit_logs_user_lnk","indexes":[{"name":"strapi_audit_logs_user_lnk_fk","columns":["audit_log_id"]},{"name":"strapi_audit_logs_user_lnk_ifk","columns":["user_id"]},{"name":"strapi_audit_logs_user_lnk_uq","columns":["audit_log_id","user_id"],"type":"unique"}],"foreignKeys":[{"name":"strapi_audit_logs_user_lnk_fk","columns":["audit_log_id"],"referencedColumns":["id"],"referencedTable":"strapi_audit_logs","onDelete":"CASCADE"},{"name":"strapi_audit_logs_user_lnk_ifk","columns":["user_id"],"referencedColumns":["id"],"referencedTable":"admin_users","onDelete":"CASCADE"}],"columns":[{"name":"id","type":"increments","args":[{"primary":true,"primaryKey":true}],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"audit_log_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"user_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true}]}]}	2026-03-07 00:36:06.491	7dfd5d321ca43be759ccf803f0b82563681692d0e03986a7e2a8c337f4acbac9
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
32	fltu42k4gp3b8j4ju6xjb50b	1	311637ec97e5f4c4e7532b3574b32115	\N	971342fc-33ba-4c8a-bd95-95fddddf1ef3	admin	2026-03-01 02:55:04.875	2026-03-31 00:49:26.142	active	session	2026-03-01 00:55:04.876	2026-03-01 00:55:04.876	2026-03-01 00:55:04.882	\N	\N	\N
31	bs1yfrf5ldnz5rt5ea3k60om	1	c4b46ac7cb37a10ecea10b4ef703aada	311637ec97e5f4c4e7532b3574b32115	971342fc-33ba-4c8a-bd95-95fddddf1ef3	admin	2026-03-01 02:24:52.58	2026-03-31 00:49:26.142	rotated	session	2026-03-01 00:24:52.58	2026-03-01 00:55:05.073	2026-03-01 00:24:52.585	\N	\N	\N
12	qoys4d9wa04wgm0ap3uv7xkv	1	571a28151bef930fe599866bd1ed462b	\N	971342fc-33ba-4c8a-bd95-95fddddf1ef3	admin	2026-02-26 19:30:44.99	2026-03-28 17:30:44.99	active	session	2026-02-26 17:30:44.99	2026-02-26 17:30:44.99	2026-02-26 17:30:44.991	\N	\N	\N
87	mmg8fwsyafld1d6jw1kox3kp	1	02b0455b5a0ba56e104bebc350f860ca	3c5d8fd6bac5867b20afa172fbe8c80d	e5b4fa53-46d5-4b78-880d-a8fc81122dd4	admin	2026-03-05 17:29:50.59	2026-04-04 16:29:50.59	rotated	session	2026-03-05 15:29:50.591	2026-03-05 16:57:18.238	2026-03-05 15:29:50.612	\N	\N	\N
91	gj47q5f6z7ac550s6zzjcjeo	1	6731b3b2b94949c30030edff106eb57e	\N	e5b4fa53-46d5-4b78-880d-a8fc81122dd4	admin	2026-03-05 19:32:49.907	2026-04-04 16:29:50.59	active	session	2026-03-05 17:32:49.907	2026-03-05 17:32:49.907	2026-03-05 17:32:49.91	\N	\N	\N
14	nqss199ljmuen5zxku6d4ln8	1	4a5de4460b1d7921df500d26ad8794cc	bbf6ae208c65f797a8bec3d348ac2df6	971342fc-33ba-4c8a-bd95-95fddddf1ef3	admin	2026-02-26 23:23:40.416	2026-03-28 21:23:40.416	rotated	session	2026-02-26 21:23:40.416	2026-02-26 22:23:07.29	2026-02-26 21:23:40.418	\N	\N	\N
17	gwvcp151pc7lxuwsrj9vpz8t	1	bbf6ae208c65f797a8bec3d348ac2df6	d00ccae14f8a722cd8bdce43f858b40e	971342fc-33ba-4c8a-bd95-95fddddf1ef3	admin	2026-02-27 00:23:06.733	2026-03-28 21:23:40.416	rotated	session	2026-02-26 22:23:06.734	2026-02-26 23:10:39.741	2026-02-26 22:23:06.743	\N	\N	\N
35	hul0pcq4wavn65zm1jn5ljlo	1	4b0ee8782a3834d4dde56ca184498067	\N	971342fc-33ba-4c8a-bd95-95fddddf1ef3	admin	2026-03-01 22:15:54.119	2026-03-31 21:15:54.119	active	session	2026-03-01 20:15:54.119	2026-03-01 20:15:54.119	2026-03-01 20:15:54.121	\N	\N	\N
22	v08x90jctax8chlbmhrejg5d	1	3411ca827a3fd2a77bea7fe3d034c355	\N	971342fc-33ba-4c8a-bd95-95fddddf1ef3	admin	2026-02-27 01:49:59.693	2026-03-28 21:23:40.416	active	session	2026-02-26 23:49:59.694	2026-02-26 23:49:59.694	2026-02-26 23:49:59.698	\N	\N	\N
20	gepobuy2yr3vbhsl0memckeh	1	d00ccae14f8a722cd8bdce43f858b40e	3411ca827a3fd2a77bea7fe3d034c355	971342fc-33ba-4c8a-bd95-95fddddf1ef3	admin	2026-02-27 01:10:39.562	2026-03-28 21:23:40.416	rotated	session	2026-02-26 23:10:39.565	2026-02-26 23:49:59.875	2026-02-26 23:10:39.567	\N	\N	\N
103	a5kdf0y1n547vib018oq65s2	1	4b3e6e0daa30e5b64ac145c9663b6e76	\N	af860ae7-33ef-4248-9425-62582390e19f	admin	2026-03-06 18:59:07.769	2026-04-05 16:16:33.741	active	session	2026-03-06 16:59:07.769	2026-03-06 16:59:07.769	2026-03-06 16:59:07.77	\N	\N	\N
101	fy5judsjp27gwb060sev9rj6	1	c8493600d9042281f3a745d5722c1de3	4b3e6e0daa30e5b64ac145c9663b6e76	af860ae7-33ef-4248-9425-62582390e19f	admin	2026-03-06 18:22:52.165	2026-04-05 16:16:33.741	rotated	session	2026-03-06 16:22:52.165	2026-03-06 16:59:07.97	2026-03-06 16:22:52.166	\N	\N	\N
111	ivjlqor90d5loelsr31durt6	1	8100af2eb7db4329fe28276e69906a7c	fd8240c6656c4ed5dd94eb6c67e76262	5979ce67-80a6-4ac2-9d3b-d4dec013f632	admin	2026-03-07 00:14:03.065	2026-04-05 22:39:35.13	rotated	session	2026-03-06 22:14:03.065	2026-03-06 22:59:21.443	2026-03-06 22:14:03.068	\N	\N	\N
114	klqq7va3kwqs87ymwuqeisqc	1	fd8240c6656c4ed5dd94eb6c67e76262	c58a5ba69c7538f2ad75bdd1244be641	5979ce67-80a6-4ac2-9d3b-d4dec013f632	admin	2026-03-07 00:59:21.241	2026-04-05 22:39:35.13	rotated	session	2026-03-06 22:59:21.244	2026-03-06 23:38:44.937	2026-03-06 22:59:21.253	\N	\N	\N
118	e4q0osdyxzd70uo8uiplpf30	1	4e45296832771272e3cecc3a10ab69c2	\N	5979ce67-80a6-4ac2-9d3b-d4dec013f632	admin	2026-03-07 02:22:34.948	2026-04-05 22:39:35.13	active	session	2026-03-07 00:22:34.948	2026-03-07 00:22:34.948	2026-03-07 00:22:34.951	\N	\N	\N
43	ge9u5526l382vfy1pqbl9eeu	1	13fa3e948decda92822cf5756aa36040	\N	971342fc-33ba-4c8a-bd95-95fddddf1ef3	admin	2026-03-02 23:59:46.234	2026-04-01 22:59:46.234	active	session	2026-03-02 21:59:46.234	2026-03-02 21:59:46.234	2026-03-02 21:59:46.238	\N	\N	\N
47	yvtprjgqhbyholkkhd010we5	1	2388008efb540b61b6d014e2270dc2ba	\N	971342fc-33ba-4c8a-bd95-95fddddf1ef3	admin	2026-03-03 12:15:24.603	2026-04-02 11:15:24.603	active	session	2026-03-03 10:15:24.605	2026-03-03 10:15:24.605	2026-03-03 10:15:24.613	\N	\N	\N
48	v0lwaeo8xzxvcmwk1rpd1cdh	1	620e8af6d9decb81826862197be45713	\N	971342fc-33ba-4c8a-bd95-95fddddf1ef3	admin	2026-03-03 12:15:24.699	2026-04-02 11:15:24.699	active	session	2026-03-03 10:15:24.699	2026-03-03 10:15:24.699	2026-03-03 10:15:24.699	\N	\N	\N
53	mzus8sc5lhgnpmyq6gxz48ir	2	5778e2a68bd79fdb2a44a42bd4e98062	\N	26d6a517-28b8-4ed3-a68a-547e917fc894	admin	2026-03-03 13:28:25.757	2026-04-02 11:55:56.75	active	session	2026-03-03 11:28:25.758	2026-03-03 11:28:25.758	2026-03-03 11:28:25.76	\N	\N	\N
50	ifo458ua8yiczb7xqd3tnq77	2	115c4fd7b9ba9ac95f4e2ade7205e402	5778e2a68bd79fdb2a44a42bd4e98062	26d6a517-28b8-4ed3-a68a-547e917fc894	admin	2026-03-03 12:55:56.75	2026-04-02 11:55:56.75	rotated	session	2026-03-03 10:55:56.75	2026-03-03 11:28:25.96	2026-03-03 10:55:56.751	\N	\N	\N
83	itdawlj5x6oyp2inrkmdamiv	2	a5d79875a7ef033bc1bc1db563c9bded	\N	e44c1814-9e44-4f33-bb74-a291ee69815a	admin	2026-03-05 16:38:58.435	2026-04-04 15:38:58.435	active	session	2026-03-05 14:38:58.435	2026-03-05 14:38:58.435	2026-03-05 14:38:58.435	\N	\N	\N
86	i4n7pnh8g1g34w1k1lck1n2j	1	67f15ec15f5a58948285f817a6f66b8c	9d56f52db2905eb6142f0de8df86cd49	1a3056ac-19b3-40a7-b73d-65c9ae2fe27c	admin	2026-03-05 17:29:48.09	2026-04-04 16:29:48.09	rotated	session	2026-03-05 15:29:48.09	2026-03-05 16:46:11.456	2026-03-05 15:29:48.091	\N	\N	\N
90	qam1sq70lvfaeatwlsyi7b7a	1	3c5d8fd6bac5867b20afa172fbe8c80d	6731b3b2b94949c30030edff106eb57e	e5b4fa53-46d5-4b78-880d-a8fc81122dd4	admin	2026-03-05 18:57:18.06	2026-04-04 16:29:50.59	rotated	session	2026-03-05 16:57:18.061	2026-03-05 17:32:50.075	2026-03-05 16:57:18.069	\N	\N	\N
62	bfgim376s422x3dxxqzmgjly	2	36442ab76e238dd5af86d4df1671b2c5	\N	e5b4fa53-46d5-4b78-880d-a8fc81122dd4	admin	2026-03-04 02:45:19.892	2026-04-03 01:45:19.892	active	session	2026-03-04 00:45:19.892	2026-03-04 00:45:19.892	2026-03-04 00:45:19.893	\N	\N	\N
92	zltwwwjseyd9ggya9mv26c8t	1	46838bd4bb085ce34f53a27e8a0da26d	\N	1a3056ac-19b3-40a7-b73d-65c9ae2fe27c	admin	2026-03-05 19:42:54.841	2026-04-04 16:29:48.09	active	session	2026-03-05 17:42:54.842	2026-03-05 17:42:54.842	2026-03-05 17:42:54.845	\N	\N	\N
88	z3hmwkf1ekjw4t49act3gvio	1	9d56f52db2905eb6142f0de8df86cd49	46838bd4bb085ce34f53a27e8a0da26d	1a3056ac-19b3-40a7-b73d-65c9ae2fe27c	admin	2026-03-05 18:46:11.301	2026-04-04 16:29:48.09	rotated	session	2026-03-05 16:46:11.302	2026-03-05 17:42:54.983	2026-03-05 16:46:11.309	\N	\N	\N
65	fyhhrae6er7rocerrormrwwi	2	9033c3a9928d13d5e7ac87f59453d02f	\N	4a6394cd-51d3-420c-8acb-32ecc465b773	admin	2026-03-04 22:25:38.281	2026-04-03 21:25:38.281	active	session	2026-03-04 20:25:38.281	2026-03-04 20:25:38.281	2026-03-04 20:25:38.282	\N	\N	\N
100	fdrwhey2t6mmyhq0t0mvlre4	1	cb5ebc2cd4a2fa78f6e9b3b0f1422285	c8493600d9042281f3a745d5722c1de3	af860ae7-33ef-4248-9425-62582390e19f	admin	2026-03-06 17:46:48.436	2026-04-05 16:16:33.741	rotated	session	2026-03-06 15:46:48.436	2026-03-06 16:22:52.371	2026-03-06 15:46:48.438	\N	\N	\N
115	iq1p23m1lghvtyb3kzqb2ja5	1	c58a5ba69c7538f2ad75bdd1244be641	4e45296832771272e3cecc3a10ab69c2	5979ce67-80a6-4ac2-9d3b-d4dec013f632	admin	2026-03-07 01:38:44.746	2026-04-05 22:39:35.13	rotated	session	2026-03-06 23:38:44.747	2026-03-07 00:22:35.132	2026-03-06 23:38:44.748	\N	\N	\N
106	ww6x4wfk6bdll91nss372s1y	1	29c05578f486d866d071d4bc75312313	\N	5eb55481-b55c-45b1-b8c8-240cfc7b623c	admin	2026-03-06 19:41:34.659	2026-04-05 18:41:34.659	active	session	2026-03-06 17:41:34.659	2026-03-06 17:41:34.659	2026-03-06 17:41:34.66	\N	\N	\N
108	e4goxqns7c946s2o643o717s	1	f7a806f757f509258109e102f61433d8	8100af2eb7db4329fe28276e69906a7c	5979ce67-80a6-4ac2-9d3b-d4dec013f632	admin	2026-03-06 23:39:35.13	2026-04-05 22:39:35.13	rotated	session	2026-03-06 21:39:35.13	2026-03-06 22:14:03.26	2026-03-06 21:39:35.13	\N	\N	\N
119	ssmdc2us7pg19jcfx03gbnes	2	1337b038df5eba66852d69f1bf67d0bb	\N	324f69ec-fa0a-4be9-b947-827eb2dde4c8	admin	2026-03-07 02:25:30.142	2026-04-06 01:25:30.142	active	session	2026-03-07 00:25:30.142	2026-03-07 00:25:30.142	2026-03-07 00:25:30.143	\N	\N	\N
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
24	t1sjeqbtbrhplbrxurpvosxl	ACTIVE	10	2026-03-02 22:42:19	2026-04-02 23:42:19	sub_1T6eELE4nyeJkaR1zs5Tv4WZ	cus_U4npYJDz7kqbKp	t	2026-03-02 22:42:24.201	2026-03-03 09:55:38.272	2026-03-03 09:55:38.068	\N	\N	\N
25	dvoj5k8kp5abyzzubca9gs2e	ACTIVE	10	2026-03-03 10:32:00	2026-04-03 11:32:00	sub_1T6pJ8E4nyeJkaR12wApphOq	cus_U4zHetA2TIjtUu	t	2026-03-03 10:32:05.371	2026-03-03 10:32:48.772	2026-03-03 10:32:48.587	\N	\N	\N
\.


--
-- Data for Name: subscriptions_user_id_lnk; Type: TABLE DATA; Schema: strapi; Owner: strapi_user
--

COPY strapi.subscriptions_user_id_lnk (id, subscription_id, user_id) FROM stdin;
26	24	29
28	25	30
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
47	uh7l0htre7ji2f5wyor540wu	2	Wavefile_Dayjob	Client_03	Wavefile_Dayjob	1	Player 1 USB	2026-02-12 17:53:32	2026-02-12 17:53:44	11	2026-03-07 00:31:12.797	2026-03-07 00:31:13.118	2026-03-07 00:31:12.755	2	2	\N
48	r6m3iwvd9pw912ynjxr8mi86	3	Wavefile_Dayjob	Client_03	Wavefile_Dayjob	2	Player 1 USB	2026-02-12 17:53:23	2026-02-12 17:53:44	21	2026-03-07 00:31:13.28	2026-03-07 00:31:13.598	2026-03-07 00:31:13.237	2	2	\N
\.


--
-- Data for Name: tracklist_items_track_id_lnk; Type: TABLE DATA; Schema: strapi; Owner: strapi_user
--

COPY strapi.tracklist_items_track_id_lnk (id, tracklist_item_id, track_id, tracklist_item_ord) FROM stdin;
44	47	25	1
45	48	25	2
\.


--
-- Data for Name: tracks; Type: TABLE DATA; Schema: strapi; Owner: strapi_user
--

COPY strapi.tracks (id, document_id, title, created_at, updated_at, published_at, created_by_id, updated_by_id, locale) FROM stdin;
2	t4au1sxh3opa2lqgb71l6q79	Episode 001 Tracklist	2026-03-02 22:38:58.993	2026-03-02 22:38:58.993	2026-03-02 22:39:00.236	1	1	\N
25	w44m7hujn1oyoulhzn5clt88	001 episode - tracklist	2026-03-07 00:31:12.04	2026-03-07 00:32:22.562	2026-03-07 00:32:22.122	2	2	\N
\.


--
-- Data for Name: tracks_episode_id_lnk; Type: TABLE DATA; Schema: strapi; Owner: strapi_user
--

COPY strapi.tracks_episode_id_lnk (id, track_id, episode_id) FROM stdin;
2	2	2
24	25	5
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
37	jztiqbn2sk9dhxcr7pyti0nr	api::episode.episode.find	2026-02-28 23:02:40.849	2026-02-28 23:02:40.849	2026-02-28 23:02:40.852	\N	\N	\N
38	s0wyxllykl21fqy7hyhzph45	api::show.show.find	2026-02-28 23:02:40.849	2026-02-28 23:02:40.849	2026-02-28 23:02:40.853	\N	\N	\N
42	wxijl72o01t41w2i1lmhveh4	api::donation.donation.findOne	2026-02-28 23:07:01.288	2026-02-28 23:07:01.288	2026-02-28 23:07:01.288	\N	\N	\N
43	vq2a1xxeoajror71uozb6ift	api::billing.billing.createDonationCheckoutSession	2026-02-28 23:47:48.797	2026-02-28 23:47:48.797	2026-02-28 23:47:48.799	\N	\N	\N
44	krzkkl35qmz9g7mjz0a6qj4b	api::donation.donation.find	2026-02-28 23:47:48.797	2026-02-28 23:47:48.797	2026-02-28 23:47:48.8	\N	\N	\N
45	tkw36od5tzol06jqcju6haol	api::billing.billing.createSubscriptionCheckoutSession	2026-02-28 23:48:31.742	2026-02-28 23:48:31.742	2026-02-28 23:48:31.743	\N	\N	\N
46	a2iyg8fr4mpg4uvvpgowuylr	api::billing.billing.createDonationCheckoutSession	2026-02-28 23:48:31.742	2026-02-28 23:48:31.742	2026-02-28 23:48:31.743	\N	\N	\N
47	ik9rel6gb3j3weovk6aebxxx	api::episode.episode.find	2026-02-28 23:51:20.978	2026-02-28 23:51:20.978	2026-02-28 23:51:20.979	\N	\N	\N
48	lur6fvm95ofavd5hc31syt43	api::episode.episode.findOne	2026-02-28 23:51:20.978	2026-02-28 23:51:20.978	2026-02-28 23:51:20.98	\N	\N	\N
49	z4cdk2049y8f0um3w4uu0em9	api::show.show.find	2026-02-28 23:51:20.978	2026-02-28 23:51:20.978	2026-02-28 23:51:20.98	\N	\N	\N
50	s5r9czm6nzhwqzzqv41fvk0t	api::show.show.findOne	2026-02-28 23:51:20.978	2026-02-28 23:51:20.978	2026-02-28 23:51:20.98	\N	\N	\N
53	xfgp85buolzx7nhwrlvatvpv	api::subscription.subscription.find	2026-02-28 23:51:20.978	2026-02-28 23:51:20.978	2026-02-28 23:51:20.983	\N	\N	\N
54	mju4s1r5ftbzsl8lnjti98u7	api::tag.tag.find	2026-02-28 23:51:20.978	2026-02-28 23:51:20.978	2026-02-28 23:51:20.984	\N	\N	\N
55	dye7v7wuez6gwk7gt3tux1m5	api::tag.tag.findOne	2026-02-28 23:51:20.978	2026-02-28 23:51:20.978	2026-02-28 23:51:20.984	\N	\N	\N
56	q0myhelaks605977b2icoo6a	api::track.track.find	2026-02-28 23:51:20.978	2026-02-28 23:51:20.978	2026-02-28 23:51:20.987	\N	\N	\N
57	h0ogvovfn1ztwgemcbii9y2h	api::track.track.findOne	2026-02-28 23:51:20.978	2026-02-28 23:51:20.978	2026-02-28 23:51:20.987	\N	\N	\N
58	pe5v5suj149opv1vjs73ip2i	api::tracklist-item.tracklist-item.find	2026-02-28 23:51:20.978	2026-02-28 23:51:20.978	2026-02-28 23:51:20.987	\N	\N	\N
59	lsc20hw39alvak80fehv3kgh	api::tracklist-item.tracklist-item.findOne	2026-02-28 23:51:20.978	2026-02-28 23:51:20.978	2026-02-28 23:51:20.988	\N	\N	\N
60	ov53mwla81opay7l0by99da7	plugin::users-permissions.auth.changePassword	2026-02-28 23:51:20.978	2026-02-28 23:51:20.978	2026-02-28 23:51:20.988	\N	\N	\N
61	o02ic98oetcs1b1x9xiyuhg8	plugin::users-permissions.auth.logout	2026-02-28 23:51:20.978	2026-02-28 23:51:20.978	2026-02-28 23:51:20.988	\N	\N	\N
62	ektnrjf9roz0dqriggjkgjli	plugin::users-permissions.role.find	2026-02-28 23:51:20.978	2026-02-28 23:51:20.978	2026-02-28 23:51:20.988	\N	\N	\N
63	soizn7tfnc68y6irm66jgv0a	plugin::users-permissions.user.me	2026-02-28 23:51:38.385	2026-02-28 23:51:38.385	2026-02-28 23:51:38.385	\N	\N	\N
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
\.


--
-- Data for Name: up_roles; Type: TABLE DATA; Schema: strapi; Owner: strapi_user
--

COPY strapi.up_roles (id, document_id, name, description, type, created_at, updated_at, published_at, created_by_id, updated_by_id, locale) FROM stdin;
2	li1ijv0yc6oufd9dggf0b33j	Public	Default role given to unauthenticated user.	public	2026-02-25 01:26:45.916	2026-02-28 23:09:39.017	2026-02-25 01:26:45.917	\N	\N	\N
1	usj6gmqwvftq9la78y053q74	Authenticated	Default role given to authenticated user.	authenticated	2026-02-25 01:26:45.731	2026-02-28 23:48:31.537	2026-02-25 01:26:45.732	\N	\N	\N
5	wijlx5bn7nyenoaoa7quqp3u	Supporter	Supporter role assigned for auth users made subscriptions to give them access to tracklist perks.	supporter	2026-02-27 00:12:07.244	2026-02-28 23:51:38.184	2026-02-27 00:12:07.245	\N	\N	\N
\.


--
-- Data for Name: up_users; Type: TABLE DATA; Schema: strapi; Owner: strapi_user
--

COPY strapi.up_users (id, document_id, username, email, provider, password, reset_password_token, confirmation_token, confirmed, blocked, created_at, updated_at, published_at, created_by_id, updated_by_id, locale, first_name, last_name, phone_number, user_status) FROM stdin;
29	inae0djnkesna7go3dyv4xg2	omarhammad	omar@example.com	local	$2a$10$eTJqvyAwo0veKzmc5x6oVewXzEhphNHX.3/.2dnfV/F0yZKeq09Fm	\N	\N	t	f	2026-03-02 22:41:25.581	2026-03-04 00:39:34.978	2026-03-04 00:39:34.696	\N	1	\N	Omar	Hammad	+32465358794	\N
30	u0skd9xbulz15ckk9r0pw46r	saif002	saif@example.com	local	$2a$10$.7ybQuTs3eftii7kfOOMAuKoBYuk8R7r2arOxOCzQu1.U5pqqonD.	\N	\N	t	f	2026-03-03 10:29:01.932	2026-03-04 00:40:23.589	2026-03-04 00:40:23.241	\N	1	\N	Saif	SAIF	+32465358794	\N
31	gs2f23a0qopok19ce8xcnm2a	Said	said@example.com	local	$2a$10$6YncNOpXNkfh2hny03Z6TuH7hfZaO.4wAh4PnyPQsOxmipsj/ci5S	\N	\N	f	f	2026-03-04 00:43:22.261	2026-03-04 00:43:22.261	2026-03-04 00:43:21.85	1	1	\N	Said	Khalaf	0465695753	\N
\.


--
-- Data for Name: up_users_role_lnk; Type: TABLE DATA; Schema: strapi; Owner: strapi_user
--

COPY strapi.up_users_role_lnk (id, user_id, role_id, user_ord) FROM stdin;
64	29	5	1
70	30	1	1
71	31	5	2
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

SELECT pg_catalog.setval('strapi.admin_permissions_id_seq', 871, true);


--
-- Name: admin_permissions_role_lnk_id_seq; Type: SEQUENCE SET; Schema: strapi; Owner: strapi_user
--

SELECT pg_catalog.setval('strapi.admin_permissions_role_lnk_id_seq', 871, true);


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

SELECT pg_catalog.setval('strapi.donations_id_seq', 9, true);


--
-- Name: donations_user_id_lnk_id_seq; Type: SEQUENCE SET; Schema: strapi; Owner: strapi_user
--

SELECT pg_catalog.setval('strapi.donations_user_id_lnk_id_seq', 9, true);


--
-- Name: episodes_id_seq; Type: SEQUENCE SET; Schema: strapi; Owner: strapi_user
--

SELECT pg_catalog.setval('strapi.episodes_id_seq', 6, true);


--
-- Name: episodes_show_id_lnk_id_seq; Type: SEQUENCE SET; Schema: strapi; Owner: strapi_user
--

SELECT pg_catalog.setval('strapi.episodes_show_id_lnk_id_seq', 5, true);


--
-- Name: files_folder_lnk_id_seq; Type: SEQUENCE SET; Schema: strapi; Owner: strapi_user
--

SELECT pg_catalog.setval('strapi.files_folder_lnk_id_seq', 1, false);


--
-- Name: files_id_seq; Type: SEQUENCE SET; Schema: strapi; Owner: strapi_user
--

SELECT pg_catalog.setval('strapi.files_id_seq', 5, true);


--
-- Name: files_related_mph_id_seq; Type: SEQUENCE SET; Schema: strapi; Owner: strapi_user
--

SELECT pg_catalog.setval('strapi.files_related_mph_id_seq', 44, true);


--
-- Name: i18n_locale_id_seq; Type: SEQUENCE SET; Schema: strapi; Owner: strapi_user
--

SELECT pg_catalog.setval('strapi.i18n_locale_id_seq', 1, true);


--
-- Name: shows_id_seq; Type: SEQUENCE SET; Schema: strapi; Owner: strapi_user
--

SELECT pg_catalog.setval('strapi.shows_id_seq', 6, true);


--
-- Name: shows_tags_lnk_id_seq; Type: SEQUENCE SET; Schema: strapi; Owner: strapi_user
--

SELECT pg_catalog.setval('strapi.shows_tags_lnk_id_seq', 7, true);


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

SELECT pg_catalog.setval('strapi.strapi_api_token_permissions_id_seq', 10, true);


--
-- Name: strapi_api_token_permissions_token_lnk_id_seq; Type: SEQUENCE SET; Schema: strapi; Owner: strapi_user
--

SELECT pg_catalog.setval('strapi.strapi_api_token_permissions_token_lnk_id_seq', 10, true);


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

SELECT pg_catalog.setval('strapi.strapi_core_store_settings_id_seq', 91, true);


--
-- Name: strapi_database_schema_id_seq; Type: SEQUENCE SET; Schema: strapi; Owner: strapi_user
--

SELECT pg_catalog.setval('strapi.strapi_database_schema_id_seq', 99, true);


--
-- Name: strapi_history_versions_id_seq; Type: SEQUENCE SET; Schema: strapi; Owner: strapi_user
--

SELECT pg_catalog.setval('strapi.strapi_history_versions_id_seq', 102, true);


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

SELECT pg_catalog.setval('strapi.strapi_sessions_id_seq', 119, true);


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

SELECT pg_catalog.setval('strapi.subscriptions_id_seq', 25, true);


--
-- Name: subscriptions_user_id_lnk_id_seq; Type: SEQUENCE SET; Schema: strapi; Owner: strapi_user
--

SELECT pg_catalog.setval('strapi.subscriptions_user_id_lnk_id_seq', 29, true);


--
-- Name: tags_id_seq; Type: SEQUENCE SET; Schema: strapi; Owner: strapi_user
--

SELECT pg_catalog.setval('strapi.tags_id_seq', 6, true);


--
-- Name: tracklist_items_id_seq; Type: SEQUENCE SET; Schema: strapi; Owner: strapi_user
--

SELECT pg_catalog.setval('strapi.tracklist_items_id_seq', 48, true);


--
-- Name: tracklist_items_track_id_lnk_id_seq; Type: SEQUENCE SET; Schema: strapi; Owner: strapi_user
--

SELECT pg_catalog.setval('strapi.tracklist_items_track_id_lnk_id_seq', 45, true);


--
-- Name: tracks_episode_id_lnk_id_seq; Type: SEQUENCE SET; Schema: strapi; Owner: strapi_user
--

SELECT pg_catalog.setval('strapi.tracks_episode_id_lnk_id_seq', 24, true);


--
-- Name: tracks_id_seq; Type: SEQUENCE SET; Schema: strapi; Owner: strapi_user
--

SELECT pg_catalog.setval('strapi.tracks_id_seq', 25, true);


--
-- Name: up_permissions_id_seq; Type: SEQUENCE SET; Schema: strapi; Owner: strapi_user
--

SELECT pg_catalog.setval('strapi.up_permissions_id_seq', 63, true);


--
-- Name: up_permissions_role_lnk_id_seq; Type: SEQUENCE SET; Schema: strapi; Owner: strapi_user
--

SELECT pg_catalog.setval('strapi.up_permissions_role_lnk_id_seq', 63, true);


--
-- Name: up_roles_id_seq; Type: SEQUENCE SET; Schema: strapi; Owner: strapi_user
--

SELECT pg_catalog.setval('strapi.up_roles_id_seq', 5, true);


--
-- Name: up_users_id_seq; Type: SEQUENCE SET; Schema: strapi; Owner: strapi_user
--

SELECT pg_catalog.setval('strapi.up_users_id_seq', 31, true);


--
-- Name: up_users_role_lnk_id_seq; Type: SEQUENCE SET; Schema: strapi; Owner: strapi_user
--

SELECT pg_catalog.setval('strapi.up_users_role_lnk_id_seq', 71, true);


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

\unrestrict Fssl4580rtJR7IrOzMMTeUZxDXaGrpYZrl8xodQerYdO35NBpFZcnu9M6C2dhLh

