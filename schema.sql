--
-- PostgreSQL database dump
--

\restrict 43hL1wC9xvJSXTMS06UO07UzU1QufLHOLdhE9BwZPZxe0JhPA8rTS96D00c9E8Z

-- Dumped from database version 18.3
-- Dumped by pg_dump version 18.3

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
-- Name: ulk; Type: SCHEMA; Schema: -; Owner: postgres
--

CREATE SCHEMA ulk;


ALTER SCHEMA ulk OWNER TO postgres;

--
-- Name: address_type; Type: TYPE; Schema: ulk; Owner: postgres
--

CREATE TYPE ulk.address_type AS (
	street character varying(150),
	district character varying(100),
	province character varying(100),
	country character varying(80)
);


ALTER TYPE ulk.address_type OWNER TO postgres;

--
-- Name: contact_info; Type: TYPE; Schema: ulk; Owner: postgres
--

CREATE TYPE ulk.contact_info AS (
	email character varying(150),
	phone character varying(20),
	alt_phone character varying(20)
);


ALTER TYPE ulk.contact_info OWNER TO postgres;

--
-- Name: enrollment_status_enum; Type: TYPE; Schema: ulk; Owner: postgres
--

CREATE TYPE ulk.enrollment_status_enum AS ENUM (
    'Enrolled',
    'Completed',
    'Failed',
    'Withdrawn',
    'Incomplete'
);


ALTER TYPE ulk.enrollment_status_enum OWNER TO postgres;

--
-- Name: event_type_enum; Type: TYPE; Schema: ulk; Owner: postgres
--

CREATE TYPE ulk.event_type_enum AS ENUM (
    'Conference',
    'Workshop',
    'Seminar',
    'Sports',
    'Cultural',
    'Graduation',
    'Symposium',
    'Guest Lecture'
);


ALTER TYPE ulk.event_type_enum OWNER TO postgres;

--
-- Name: gender_enum; Type: TYPE; Schema: ulk; Owner: postgres
--

CREATE TYPE ulk.gender_enum AS ENUM (
    'Male',
    'Female',
    'Other'
);


ALTER TYPE ulk.gender_enum OWNER TO postgres;

--
-- Name: participation_role_enum; Type: TYPE; Schema: ulk; Owner: postgres
--

CREATE TYPE ulk.participation_role_enum AS ENUM (
    'Attendee',
    'Presenter',
    'Organizer',
    'Panelist',
    'Volunteer'
);


ALTER TYPE ulk.participation_role_enum OWNER TO postgres;

--
-- Name: research_status_enum; Type: TYPE; Schema: ulk; Owner: postgres
--

CREATE TYPE ulk.research_status_enum AS ENUM (
    'Proposed',
    'Active',
    'On Hold',
    'Completed',
    'Cancelled'
);


ALTER TYPE ulk.research_status_enum OWNER TO postgres;

--
-- Name: room_type_enum; Type: TYPE; Schema: ulk; Owner: postgres
--

CREATE TYPE ulk.room_type_enum AS ENUM (
    'Lecture Hall',
    'Seminar Room',
    'Computer Lab',
    'Science Lab',
    'Language Lab',
    'Studio'
);


ALTER TYPE ulk.room_type_enum OWNER TO postgres;

--
-- Name: student_status_enum; Type: TYPE; Schema: ulk; Owner: postgres
--

CREATE TYPE ulk.student_status_enum AS ENUM (
    'Active',
    'Suspended',
    'Graduated',
    'Withdrawn',
    'Deferred'
);


ALTER TYPE ulk.student_status_enum OWNER TO postgres;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: academicevent; Type: TABLE; Schema: ulk; Owner: postgres
--

CREATE TABLE ulk.academicevent (
    event_id integer NOT NULL,
    event_name character varying(200) NOT NULL,
    event_type ulk.event_type_enum NOT NULL,
    dept_id integer,
    space_id integer,
    organizer_id integer,
    event_date date NOT NULL,
    start_time time without time zone,
    end_time time without time zone,
    description text,
    max_participants integer,
    metadata jsonb,
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE ulk.academicevent OWNER TO postgres;

--
-- Name: academicevent_event_id_seq; Type: SEQUENCE; Schema: ulk; Owner: postgres
--

CREATE SEQUENCE ulk.academicevent_event_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE ulk.academicevent_event_id_seq OWNER TO postgres;

--
-- Name: academicevent_event_id_seq; Type: SEQUENCE OWNED BY; Schema: ulk; Owner: postgres
--

ALTER SEQUENCE ulk.academicevent_event_id_seq OWNED BY ulk.academicevent.event_id;


--
-- Name: academicspace; Type: TABLE; Schema: ulk; Owner: postgres
--

CREATE TABLE ulk.academicspace (
    space_id integer NOT NULL,
    space_code character varying(30) NOT NULL,
    space_name character varying(120),
    room_type ulk.room_type_enum NOT NULL,
    building character varying(80),
    floor_number smallint,
    capacity integer NOT NULL,
    has_projector boolean DEFAULT false,
    has_ac boolean DEFAULT false,
    is_available boolean DEFAULT true,
    dept_id integer,
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT academicspace_capacity_check CHECK ((capacity > 0))
);


ALTER TABLE ulk.academicspace OWNER TO postgres;

--
-- Name: academicspace_space_id_seq; Type: SEQUENCE; Schema: ulk; Owner: postgres
--

CREATE SEQUENCE ulk.academicspace_space_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE ulk.academicspace_space_id_seq OWNER TO postgres;

--
-- Name: academicspace_space_id_seq; Type: SEQUENCE OWNED BY; Schema: ulk; Owner: postgres
--

ALTER SEQUENCE ulk.academicspace_space_id_seq OWNED BY ulk.academicspace.space_id;


--
-- Name: attendance; Type: TABLE; Schema: ulk; Owner: postgres
--

CREATE TABLE ulk.attendance (
    attendance_id integer NOT NULL,
    schedule_id integer NOT NULL,
    student_id integer NOT NULL,
    session_date date NOT NULL,
    present boolean DEFAULT false NOT NULL,
    remarks text
);


ALTER TABLE ulk.attendance OWNER TO postgres;

--
-- Name: attendance_attendance_id_seq; Type: SEQUENCE; Schema: ulk; Owner: postgres
--

CREATE SEQUENCE ulk.attendance_attendance_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE ulk.attendance_attendance_id_seq OWNER TO postgres;

--
-- Name: attendance_attendance_id_seq; Type: SEQUENCE OWNED BY; Schema: ulk; Owner: postgres
--

ALTER SEQUENCE ulk.attendance_attendance_id_seq OWNED BY ulk.attendance.attendance_id;


--
-- Name: classroom; Type: TABLE; Schema: ulk; Owner: postgres
--

CREATE TABLE ulk.classroom (
    classroom_id integer NOT NULL,
    space_id integer NOT NULL,
    seating_type character varying(60),
    whiteboard_count smallint DEFAULT 1
);


ALTER TABLE ulk.classroom OWNER TO postgres;

--
-- Name: classroom_classroom_id_seq; Type: SEQUENCE; Schema: ulk; Owner: postgres
--

CREATE SEQUENCE ulk.classroom_classroom_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE ulk.classroom_classroom_id_seq OWNER TO postgres;

--
-- Name: classroom_classroom_id_seq; Type: SEQUENCE OWNED BY; Schema: ulk; Owner: postgres
--

ALTER SEQUENCE ulk.classroom_classroom_id_seq OWNED BY ulk.classroom.classroom_id;


--
-- Name: course; Type: TABLE; Schema: ulk; Owner: postgres
--

CREATE TABLE ulk.course (
    course_id integer NOT NULL,
    course_code character varying(20) NOT NULL,
    course_name character varying(200) NOT NULL,
    dept_id integer NOT NULL,
    credits smallint NOT NULL,
    level smallint,
    semester smallint,
    is_elective boolean DEFAULT false,
    description text,
    prerequisites integer[],
    max_enrollment integer DEFAULT 60,
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT course_credits_check CHECK ((credits > 0)),
    CONSTRAINT course_level_check CHECK (((level >= 1) AND (level <= 5))),
    CONSTRAINT course_semester_check CHECK ((semester = ANY (ARRAY[1, 2])))
);


ALTER TABLE ulk.course OWNER TO postgres;

--
-- Name: course_course_id_seq; Type: SEQUENCE; Schema: ulk; Owner: postgres
--

CREATE SEQUENCE ulk.course_course_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE ulk.course_course_id_seq OWNER TO postgres;

--
-- Name: course_course_id_seq; Type: SEQUENCE OWNED BY; Schema: ulk; Owner: postgres
--

ALTER SEQUENCE ulk.course_course_id_seq OWNED BY ulk.course.course_id;


--
-- Name: courseassignment; Type: TABLE; Schema: ulk; Owner: postgres
--

CREATE TABLE ulk.courseassignment (
    assignment_id integer NOT NULL,
    lecturer_id integer NOT NULL,
    course_id integer NOT NULL,
    academic_year character varying(10) NOT NULL,
    semester smallint NOT NULL,
    is_lead boolean DEFAULT true,
    assigned_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT courseassignment_semester_check CHECK ((semester = ANY (ARRAY[1, 2])))
);


ALTER TABLE ulk.courseassignment OWNER TO postgres;

--
-- Name: courseassignment_assignment_id_seq; Type: SEQUENCE; Schema: ulk; Owner: postgres
--

CREATE SEQUENCE ulk.courseassignment_assignment_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE ulk.courseassignment_assignment_id_seq OWNER TO postgres;

--
-- Name: courseassignment_assignment_id_seq; Type: SEQUENCE OWNED BY; Schema: ulk; Owner: postgres
--

ALTER SEQUENCE ulk.courseassignment_assignment_id_seq OWNED BY ulk.courseassignment.assignment_id;


--
-- Name: department; Type: TABLE; Schema: ulk; Owner: postgres
--

CREATE TABLE ulk.department (
    dept_id integer NOT NULL,
    dept_name character varying(150) NOT NULL,
    dept_code character varying(20) NOT NULL,
    faculty_id integer NOT NULL,
    hod_name character varying(120),
    contact ulk.contact_info,
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE ulk.department OWNER TO postgres;

--
-- Name: department_dept_id_seq; Type: SEQUENCE; Schema: ulk; Owner: postgres
--

CREATE SEQUENCE ulk.department_dept_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE ulk.department_dept_id_seq OWNER TO postgres;

--
-- Name: department_dept_id_seq; Type: SEQUENCE OWNED BY; Schema: ulk; Owner: postgres
--

ALTER SEQUENCE ulk.department_dept_id_seq OWNED BY ulk.department.dept_id;


--
-- Name: enrollment; Type: TABLE; Schema: ulk; Owner: postgres
--

CREATE TABLE ulk.enrollment (
    enrollment_id integer NOT NULL,
    student_id integer NOT NULL,
    course_id integer NOT NULL,
    academic_year character varying(10) NOT NULL,
    semester smallint NOT NULL,
    enrolled_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    status ulk.enrollment_status_enum DEFAULT 'Enrolled'::ulk.enrollment_status_enum,
    mid_term_score numeric(5,2),
    final_score numeric(5,2),
    grade character varying(5),
    CONSTRAINT enrollment_final_score_check CHECK (((final_score >= (0)::numeric) AND (final_score <= (100)::numeric))),
    CONSTRAINT enrollment_mid_term_score_check CHECK (((mid_term_score >= (0)::numeric) AND (mid_term_score <= (100)::numeric))),
    CONSTRAINT enrollment_semester_check CHECK ((semester = ANY (ARRAY[1, 2])))
);


ALTER TABLE ulk.enrollment OWNER TO postgres;

--
-- Name: enrollment_enrollment_id_seq; Type: SEQUENCE; Schema: ulk; Owner: postgres
--

CREATE SEQUENCE ulk.enrollment_enrollment_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE ulk.enrollment_enrollment_id_seq OWNER TO postgres;

--
-- Name: enrollment_enrollment_id_seq; Type: SEQUENCE OWNED BY; Schema: ulk; Owner: postgres
--

ALTER SEQUENCE ulk.enrollment_enrollment_id_seq OWNED BY ulk.enrollment.enrollment_id;


--
-- Name: eventparticipant; Type: TABLE; Schema: ulk; Owner: postgres
--

CREATE TABLE ulk.eventparticipant (
    participant_id integer NOT NULL,
    event_id integer NOT NULL,
    participant_type character varying(10) NOT NULL,
    student_id integer,
    lecturer_id integer,
    role ulk.participation_role_enum DEFAULT 'Attendee'::ulk.participation_role_enum,
    registered_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    attended boolean DEFAULT false,
    CONSTRAINT chk_participant_xor CHECK (((((participant_type)::text = 'Student'::text) AND (student_id IS NOT NULL) AND (lecturer_id IS NULL)) OR (((participant_type)::text = 'Lecturer'::text) AND (lecturer_id IS NOT NULL) AND (student_id IS NULL)))),
    CONSTRAINT eventparticipant_participant_type_check CHECK (((participant_type)::text = ANY ((ARRAY['Student'::character varying, 'Lecturer'::character varying])::text[])))
);


ALTER TABLE ulk.eventparticipant OWNER TO postgres;

--
-- Name: eventparticipant_participant_id_seq; Type: SEQUENCE; Schema: ulk; Owner: postgres
--

CREATE SEQUENCE ulk.eventparticipant_participant_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE ulk.eventparticipant_participant_id_seq OWNER TO postgres;

--
-- Name: eventparticipant_participant_id_seq; Type: SEQUENCE OWNED BY; Schema: ulk; Owner: postgres
--

ALTER SEQUENCE ulk.eventparticipant_participant_id_seq OWNED BY ulk.eventparticipant.participant_id;


--
-- Name: faculty; Type: TABLE; Schema: ulk; Owner: postgres
--

CREATE TABLE ulk.faculty (
    faculty_id integer NOT NULL,
    faculty_name character varying(150) NOT NULL,
    faculty_code character varying(20) NOT NULL,
    established_year integer,
    dean_name character varying(120),
    address ulk.address_type,
    contact ulk.contact_info,
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE ulk.faculty OWNER TO postgres;

--
-- Name: faculty_faculty_id_seq; Type: SEQUENCE; Schema: ulk; Owner: postgres
--

CREATE SEQUENCE ulk.faculty_faculty_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE ulk.faculty_faculty_id_seq OWNER TO postgres;

--
-- Name: faculty_faculty_id_seq; Type: SEQUENCE OWNED BY; Schema: ulk; Owner: postgres
--

ALTER SEQUENCE ulk.faculty_faculty_id_seq OWNED BY ulk.faculty.faculty_id;


--
-- Name: laboratory; Type: TABLE; Schema: ulk; Owner: postgres
--

CREATE TABLE ulk.laboratory (
    lab_id integer NOT NULL,
    space_id integer NOT NULL,
    lab_type character varying(80),
    equipment_list jsonb,
    safety_officer character varying(120),
    requires_booking boolean DEFAULT true
);


ALTER TABLE ulk.laboratory OWNER TO postgres;

--
-- Name: laboratory_lab_id_seq; Type: SEQUENCE; Schema: ulk; Owner: postgres
--

CREATE SEQUENCE ulk.laboratory_lab_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE ulk.laboratory_lab_id_seq OWNER TO postgres;

--
-- Name: laboratory_lab_id_seq; Type: SEQUENCE OWNED BY; Schema: ulk; Owner: postgres
--

ALTER SEQUENCE ulk.laboratory_lab_id_seq OWNED BY ulk.laboratory.lab_id;


--
-- Name: person; Type: TABLE; Schema: ulk; Owner: postgres
--

CREATE TABLE ulk.person (
    person_id integer NOT NULL,
    national_id character varying(30),
    first_name character varying(80) NOT NULL,
    last_name character varying(80) NOT NULL,
    gender ulk.gender_enum,
    date_of_birth date,
    address ulk.address_type,
    contact ulk.contact_info,
    phone_numbers text[],
    profile_photo text,
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE ulk.person OWNER TO postgres;

--
-- Name: lecturer; Type: TABLE; Schema: ulk; Owner: postgres
--

CREATE TABLE ulk.lecturer (
    lecturer_id integer NOT NULL,
    staff_number character varying(30) NOT NULL,
    dept_id integer NOT NULL,
    rank character varying(80),
    specialization character varying(200),
    hire_date date,
    contract_type character varying(50),
    office_location character varying(100),
    publications_meta jsonb,
    is_active boolean DEFAULT true
)
INHERITS (ulk.person);


ALTER TABLE ulk.lecturer OWNER TO postgres;

--
-- Name: lecturer_lecturer_id_seq; Type: SEQUENCE; Schema: ulk; Owner: postgres
--

CREATE SEQUENCE ulk.lecturer_lecturer_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE ulk.lecturer_lecturer_id_seq OWNER TO postgres;

--
-- Name: lecturer_lecturer_id_seq; Type: SEQUENCE OWNED BY; Schema: ulk; Owner: postgres
--

ALTER SEQUENCE ulk.lecturer_lecturer_id_seq OWNED BY ulk.lecturer.lecturer_id;


--
-- Name: person_person_id_seq; Type: SEQUENCE; Schema: ulk; Owner: postgres
--

CREATE SEQUENCE ulk.person_person_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE ulk.person_person_id_seq OWNER TO postgres;

--
-- Name: person_person_id_seq; Type: SEQUENCE OWNED BY; Schema: ulk; Owner: postgres
--

ALTER SEQUENCE ulk.person_person_id_seq OWNED BY ulk.person.person_id;


--
-- Name: researchproject; Type: TABLE; Schema: ulk; Owner: postgres
--

CREATE TABLE ulk.researchproject (
    project_id integer NOT NULL,
    title character varying(300) NOT NULL,
    dept_id integer,
    start_date date,
    end_date date,
    status ulk.research_status_enum DEFAULT 'Proposed'::ulk.research_status_enum,
    budget numeric(14,2),
    funding_source character varying(200),
    abstract text,
    metadata jsonb,
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE ulk.researchproject OWNER TO postgres;

--
-- Name: researchproject_project_id_seq; Type: SEQUENCE; Schema: ulk; Owner: postgres
--

CREATE SEQUENCE ulk.researchproject_project_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE ulk.researchproject_project_id_seq OWNER TO postgres;

--
-- Name: researchproject_project_id_seq; Type: SEQUENCE OWNED BY; Schema: ulk; Owner: postgres
--

ALTER SEQUENCE ulk.researchproject_project_id_seq OWNED BY ulk.researchproject.project_id;


--
-- Name: resource; Type: TABLE; Schema: ulk; Owner: postgres
--

CREATE TABLE ulk.resource (
    resource_id integer NOT NULL,
    resource_name character varying(150) NOT NULL,
    resource_type character varying(80) NOT NULL,
    serial_number character varying(80),
    dept_id integer,
    space_id integer,
    quantity integer DEFAULT 1,
    condition character varying(50) DEFAULT 'Good'::character varying,
    purchase_date date,
    metadata jsonb,
    is_available boolean DEFAULT true,
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT resource_condition_check CHECK (((condition)::text = ANY ((ARRAY['Excellent'::character varying, 'Good'::character varying, 'Fair'::character varying, 'Poor'::character varying, 'Out of Service'::character varying])::text[]))),
    CONSTRAINT resource_quantity_check CHECK ((quantity >= 0))
);


ALTER TABLE ulk.resource OWNER TO postgres;

--
-- Name: resource_resource_id_seq; Type: SEQUENCE; Schema: ulk; Owner: postgres
--

CREATE SEQUENCE ulk.resource_resource_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE ulk.resource_resource_id_seq OWNER TO postgres;

--
-- Name: resource_resource_id_seq; Type: SEQUENCE OWNED BY; Schema: ulk; Owner: postgres
--

ALTER SEQUENCE ulk.resource_resource_id_seq OWNED BY ulk.resource.resource_id;


--
-- Name: schedule; Type: TABLE; Schema: ulk; Owner: postgres
--

CREATE TABLE ulk.schedule (
    schedule_id integer NOT NULL,
    course_id integer NOT NULL,
    space_id integer NOT NULL,
    lecturer_id integer NOT NULL,
    academic_year character varying(10) NOT NULL,
    semester smallint NOT NULL,
    day_of_week character varying(10) NOT NULL,
    start_time time without time zone NOT NULL,
    end_time time without time zone NOT NULL,
    session_type character varying(30) DEFAULT 'Lecture'::character varying,
    CONSTRAINT schedule_check CHECK ((end_time > start_time)),
    CONSTRAINT schedule_day_of_week_check CHECK (((day_of_week)::text = ANY ((ARRAY['Monday'::character varying, 'Tuesday'::character varying, 'Wednesday'::character varying, 'Thursday'::character varying, 'Friday'::character varying, 'Saturday'::character varying])::text[]))),
    CONSTRAINT schedule_semester_check CHECK ((semester = ANY (ARRAY[1, 2]))),
    CONSTRAINT schedule_session_type_check CHECK (((session_type)::text = ANY ((ARRAY['Lecture'::character varying, 'Practical'::character varying, 'Tutorial'::character varying, 'Exam'::character varying])::text[])))
);


ALTER TABLE ulk.schedule OWNER TO postgres;

--
-- Name: schedule_schedule_id_seq; Type: SEQUENCE; Schema: ulk; Owner: postgres
--

CREATE SEQUENCE ulk.schedule_schedule_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE ulk.schedule_schedule_id_seq OWNER TO postgres;

--
-- Name: schedule_schedule_id_seq; Type: SEQUENCE OWNED BY; Schema: ulk; Owner: postgres
--

ALTER SEQUENCE ulk.schedule_schedule_id_seq OWNED BY ulk.schedule.schedule_id;


--
-- Name: student; Type: TABLE; Schema: ulk; Owner: postgres
--

CREATE TABLE ulk.student (
    student_id integer NOT NULL,
    registration_number character varying(30) NOT NULL,
    dept_id integer NOT NULL,
    enrollment_year integer NOT NULL,
    current_year smallint,
    status ulk.student_status_enum DEFAULT 'Active'::ulk.student_status_enum,
    academic_advisor_id integer,
    gpa numeric(4,2),
    scholarship boolean DEFAULT false,
    CONSTRAINT student_current_year_check CHECK (((current_year >= 1) AND (current_year <= 5))),
    CONSTRAINT student_gpa_check CHECK (((gpa >= (0)::numeric) AND (gpa <= (4)::numeric)))
)
INHERITS (ulk.person);


ALTER TABLE ulk.student OWNER TO postgres;

--
-- Name: student_student_id_seq; Type: SEQUENCE; Schema: ulk; Owner: postgres
--

CREATE SEQUENCE ulk.student_student_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE ulk.student_student_id_seq OWNER TO postgres;

--
-- Name: student_student_id_seq; Type: SEQUENCE OWNED BY; Schema: ulk; Owner: postgres
--

ALTER SEQUENCE ulk.student_student_id_seq OWNED BY ulk.student.student_id;


--
-- Name: supervision; Type: TABLE; Schema: ulk; Owner: postgres
--

CREATE TABLE ulk.supervision (
    supervision_id integer NOT NULL,
    project_id integer NOT NULL,
    lecturer_id integer NOT NULL,
    student_id integer NOT NULL,
    role character varying(60) DEFAULT 'Supervisee'::character varying,
    start_date date,
    end_date date,
    notes text
);


ALTER TABLE ulk.supervision OWNER TO postgres;

--
-- Name: supervision_supervision_id_seq; Type: SEQUENCE; Schema: ulk; Owner: postgres
--

CREATE SEQUENCE ulk.supervision_supervision_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE ulk.supervision_supervision_id_seq OWNER TO postgres;

--
-- Name: supervision_supervision_id_seq; Type: SEQUENCE OWNED BY; Schema: ulk; Owner: postgres
--

ALTER SEQUENCE ulk.supervision_supervision_id_seq OWNED BY ulk.supervision.supervision_id;


--
-- Name: academicevent event_id; Type: DEFAULT; Schema: ulk; Owner: postgres
--

ALTER TABLE ONLY ulk.academicevent ALTER COLUMN event_id SET DEFAULT nextval('ulk.academicevent_event_id_seq'::regclass);


--
-- Name: academicspace space_id; Type: DEFAULT; Schema: ulk; Owner: postgres
--

ALTER TABLE ONLY ulk.academicspace ALTER COLUMN space_id SET DEFAULT nextval('ulk.academicspace_space_id_seq'::regclass);


--
-- Name: attendance attendance_id; Type: DEFAULT; Schema: ulk; Owner: postgres
--

ALTER TABLE ONLY ulk.attendance ALTER COLUMN attendance_id SET DEFAULT nextval('ulk.attendance_attendance_id_seq'::regclass);


--
-- Name: classroom classroom_id; Type: DEFAULT; Schema: ulk; Owner: postgres
--

ALTER TABLE ONLY ulk.classroom ALTER COLUMN classroom_id SET DEFAULT nextval('ulk.classroom_classroom_id_seq'::regclass);


--
-- Name: course course_id; Type: DEFAULT; Schema: ulk; Owner: postgres
--

ALTER TABLE ONLY ulk.course ALTER COLUMN course_id SET DEFAULT nextval('ulk.course_course_id_seq'::regclass);


--
-- Name: courseassignment assignment_id; Type: DEFAULT; Schema: ulk; Owner: postgres
--

ALTER TABLE ONLY ulk.courseassignment ALTER COLUMN assignment_id SET DEFAULT nextval('ulk.courseassignment_assignment_id_seq'::regclass);


--
-- Name: department dept_id; Type: DEFAULT; Schema: ulk; Owner: postgres
--

ALTER TABLE ONLY ulk.department ALTER COLUMN dept_id SET DEFAULT nextval('ulk.department_dept_id_seq'::regclass);


--
-- Name: enrollment enrollment_id; Type: DEFAULT; Schema: ulk; Owner: postgres
--

ALTER TABLE ONLY ulk.enrollment ALTER COLUMN enrollment_id SET DEFAULT nextval('ulk.enrollment_enrollment_id_seq'::regclass);


--
-- Name: eventparticipant participant_id; Type: DEFAULT; Schema: ulk; Owner: postgres
--

ALTER TABLE ONLY ulk.eventparticipant ALTER COLUMN participant_id SET DEFAULT nextval('ulk.eventparticipant_participant_id_seq'::regclass);


--
-- Name: faculty faculty_id; Type: DEFAULT; Schema: ulk; Owner: postgres
--

ALTER TABLE ONLY ulk.faculty ALTER COLUMN faculty_id SET DEFAULT nextval('ulk.faculty_faculty_id_seq'::regclass);


--
-- Name: laboratory lab_id; Type: DEFAULT; Schema: ulk; Owner: postgres
--

ALTER TABLE ONLY ulk.laboratory ALTER COLUMN lab_id SET DEFAULT nextval('ulk.laboratory_lab_id_seq'::regclass);


--
-- Name: lecturer person_id; Type: DEFAULT; Schema: ulk; Owner: postgres
--

ALTER TABLE ONLY ulk.lecturer ALTER COLUMN person_id SET DEFAULT nextval('ulk.person_person_id_seq'::regclass);


--
-- Name: lecturer created_at; Type: DEFAULT; Schema: ulk; Owner: postgres
--

ALTER TABLE ONLY ulk.lecturer ALTER COLUMN created_at SET DEFAULT CURRENT_TIMESTAMP;


--
-- Name: lecturer lecturer_id; Type: DEFAULT; Schema: ulk; Owner: postgres
--

ALTER TABLE ONLY ulk.lecturer ALTER COLUMN lecturer_id SET DEFAULT nextval('ulk.lecturer_lecturer_id_seq'::regclass);


--
-- Name: person person_id; Type: DEFAULT; Schema: ulk; Owner: postgres
--

ALTER TABLE ONLY ulk.person ALTER COLUMN person_id SET DEFAULT nextval('ulk.person_person_id_seq'::regclass);


--
-- Name: researchproject project_id; Type: DEFAULT; Schema: ulk; Owner: postgres
--

ALTER TABLE ONLY ulk.researchproject ALTER COLUMN project_id SET DEFAULT nextval('ulk.researchproject_project_id_seq'::regclass);


--
-- Name: resource resource_id; Type: DEFAULT; Schema: ulk; Owner: postgres
--

ALTER TABLE ONLY ulk.resource ALTER COLUMN resource_id SET DEFAULT nextval('ulk.resource_resource_id_seq'::regclass);


--
-- Name: schedule schedule_id; Type: DEFAULT; Schema: ulk; Owner: postgres
--

ALTER TABLE ONLY ulk.schedule ALTER COLUMN schedule_id SET DEFAULT nextval('ulk.schedule_schedule_id_seq'::regclass);


--
-- Name: student person_id; Type: DEFAULT; Schema: ulk; Owner: postgres
--

ALTER TABLE ONLY ulk.student ALTER COLUMN person_id SET DEFAULT nextval('ulk.person_person_id_seq'::regclass);


--
-- Name: student created_at; Type: DEFAULT; Schema: ulk; Owner: postgres
--

ALTER TABLE ONLY ulk.student ALTER COLUMN created_at SET DEFAULT CURRENT_TIMESTAMP;


--
-- Name: student student_id; Type: DEFAULT; Schema: ulk; Owner: postgres
--

ALTER TABLE ONLY ulk.student ALTER COLUMN student_id SET DEFAULT nextval('ulk.student_student_id_seq'::regclass);


--
-- Name: supervision supervision_id; Type: DEFAULT; Schema: ulk; Owner: postgres
--

ALTER TABLE ONLY ulk.supervision ALTER COLUMN supervision_id SET DEFAULT nextval('ulk.supervision_supervision_id_seq'::regclass);


--
-- Data for Name: academicevent; Type: TABLE DATA; Schema: ulk; Owner: postgres
--

COPY ulk.academicevent (event_id, event_name, event_type, dept_id, space_id, organizer_id, event_date, start_time, end_time, description, max_participants, metadata, created_at) FROM stdin;
1	Annual Tech Innovation Conference 2024	Conference	1	1	1	2024-11-15	08:00:00	17:00:00	Showcase of student and faculty tech projects.	300	{"speakers": ["Dr. P. Habimana", "Prof. C. Mukamana"], "sponsors": ["MTN", "RDB"]}	2026-06-16 10:07:44.657743
2	Database Systems Workshop	Workshop	1	5	1	2024-09-20	09:00:00	13:00:00	Hands-on PostgreSQL advanced features.	50	{"tools": ["PostgreSQL", "pgAdmin"]}	2026-06-16 10:07:44.657743
3	Cybersecurity Awareness Seminar	Seminar	2	4	11	2024-10-05	10:00:00	12:00:00	Threats, prevention, and ethical hacking basics.	60	{"level": "beginner", "target": "students"}	2026-06-16 10:07:44.657743
4	Business Plan Competition 2024	Conference	4	7	4	2024-10-25	08:00:00	18:00:00	Students pitch business ideas to investors.	120	{"currency": "RWF", "prize_pool": 5000000}	2026-06-16 10:07:44.657743
5	Legal Aid Clinic	Workshop	6	11	6	2024-11-08	09:00:00	12:00:00	Students provide supervised legal advice to community.	30	{"community_focus": true}	2026-06-16 10:07:44.657743
6	Psychology Research Symposium	Symposium	9	15	9	2024-11-22	09:00:00	15:00:00	Student research presentations in psychology.	80	{"poster_sessions": true}	2026-06-16 10:07:44.657743
7	Public Health Forum 2024	Conference	10	1	10	2024-12-06	08:00:00	17:00:00	Health policy, disease prevention, and community health.	200	{"ministry_guests": true}	2026-06-16 10:07:44.657743
8	Mathematics Olympiad	Workshop	3	19	3	2024-09-14	08:00:00	14:00:00	Inter-university mathematics competition.	100	{"categories": ["calculus", "algebra", "statistics"]}	2026-06-16 10:07:44.657743
9	Guest Lecture: AI in Healthcare	Guest Lecture	1	2	2	2024-10-18	14:00:00	16:00:00	Expert talk on machine learning applications in medicine.	80	{"speaker": "Dr. Amina K.", "affiliation": "Carnegie Mellon Africa"}	2026-06-16 10:07:44.657743
10	ULK Cultural Festival	Cultural	\N	1	4	2024-12-14	10:00:00	20:00:00	Annual celebration of cultural diversity at ULK.	500	{"performances": ["dance", "music", "art"]}	2026-06-16 10:07:44.657743
11	Research Writing Workshop	Workshop	1	3	13	2024-08-30	09:00:00	13:00:00	Academic writing and research methodology skills.	30	{"materials": ["handout", "template"]}	2026-06-16 10:07:44.657743
12	Entrepreneurship Bootcamp	Workshop	4	7	4	2024-08-10	08:00:00	17:00:00	3-day startup development program.	60	{"mentors": ["BDF", "RDB reps"], "duration_days": 3}	2026-06-16 10:07:44.657743
13	Sociology Field Study Debrief	Seminar	8	14	8	2024-11-30	10:00:00	12:00:00	Students present findings from field studies.	40	{"field_sites": ["Nyamirambo", "Kimironko"]}	2026-06-16 10:07:44.657743
14	Accounting Standards Update Seminar	Seminar	5	9	5	2024-10-12	10:00:00	12:00:00	IFRS updates relevant to Rwandan accountants.	55	{"ICPAR_CPD_points": 2}	2026-06-16 10:07:44.657743
15	ULK Sports Day	Sports	\N	1	8	2024-12-20	07:00:00	18:00:00	Annual inter-faculty sports competition.	600	{"sports": ["football", "basketball", "volleyball", "athletics"]}	2026-06-16 10:07:44.657743
\.


--
-- Data for Name: academicspace; Type: TABLE DATA; Schema: ulk; Owner: postgres
--

COPY ulk.academicspace (space_id, space_code, space_name, room_type, building, floor_number, capacity, has_projector, has_ac, is_available, dept_id, created_at) FROM stdin;
1	LH-A01	Main Lecture Hall A	Lecture Hall	Block A	0	200	t	t	t	\N	2026-06-16 10:07:44.657743
2	LH-A02	Lecture Hall A2	Lecture Hall	Block A	1	80	t	t	t	\N	2026-06-16 10:07:44.657743
3	SR-A01	Seminar Room A1	Seminar Room	Block A	1	30	t	f	t	1	2026-06-16 10:07:44.657743
4	SR-A02	Seminar Room A2	Seminar Room	Block A	2	30	t	f	t	2	2026-06-16 10:07:44.657743
5	CL-B01	Computer Lab B1	Computer Lab	Block B	0	50	t	t	t	1	2026-06-16 10:07:44.657743
6	CL-B02	Computer Lab B2	Computer Lab	Block B	0	50	t	t	t	2	2026-06-16 10:07:44.657743
7	LH-C01	Business Hall C1	Lecture Hall	Block C	0	120	t	t	t	\N	2026-06-16 10:07:44.657743
8	SR-C01	Seminar Room C1	Seminar Room	Block C	1	40	f	f	t	4	2026-06-16 10:07:44.657743
9	SR-C02	Seminar Room C2	Seminar Room	Block C	1	40	t	f	t	5	2026-06-16 10:07:44.657743
10	SL-D01	Science Lab D1	Science Lab	Block D	0	35	f	f	t	10	2026-06-16 10:07:44.657743
11	LH-D01	Law Hall D1	Lecture Hall	Block D	1	100	t	t	t	\N	2026-06-16 10:07:44.657743
12	SR-D01	Law Seminar D1	Seminar Room	Block D	2	25	t	f	t	6	2026-06-16 10:07:44.657743
13	SR-D02	Law Seminar D2	Seminar Room	Block D	2	25	f	f	t	7	2026-06-16 10:07:44.657743
14	LH-E01	Social Sciences Hall	Lecture Hall	Block E	0	100	t	f	t	\N	2026-06-16 10:07:44.657743
15	SR-E01	Sociology Room	Seminar Room	Block E	1	35	t	f	t	8	2026-06-16 10:07:44.657743
16	SR-E02	Psychology Room	Seminar Room	Block E	1	35	t	f	t	9	2026-06-16 10:07:44.657743
17	LL-A01	Language Lab A1	Language Lab	Block A	2	30	f	f	t	\N	2026-06-16 10:07:44.657743
18	CL-E01	Health Sciences Lab	Computer Lab	Block F	0	40	t	t	t	10	2026-06-16 10:07:44.657743
19	SR-B01	Math Seminar B1	Seminar Room	Block B	1	30	t	f	t	3	2026-06-16 10:07:44.657743
20	SL-F01	Health Science Lab	Science Lab	Block F	1	30	f	f	t	10	2026-06-16 10:07:44.657743
\.


--
-- Data for Name: attendance; Type: TABLE DATA; Schema: ulk; Owner: postgres
--

COPY ulk.attendance (attendance_id, schedule_id, student_id, session_date, present, remarks) FROM stdin;
1	2	1	2024-09-09	t	\N
2	1	1	2024-09-09	t	\N
3	3	2	2024-09-16	t	\N
4	4	3	2024-09-23	t	\N
5	5	4	2024-09-30	t	\N
6	10	5	2024-10-07	f	\N
7	4	11	2024-11-18	t	\N
8	5	12	2024-09-02	t	\N
9	6	13	2024-09-09	t	\N
10	7	14	2024-09-16	t	\N
11	3	5	2024-10-07	f	\N
12	2	6	2024-10-14	t	\N
13	1	6	2024-10-14	t	\N
14	3	15	2024-09-23	f	\N
15	2	16	2024-09-30	t	\N
16	1	16	2024-09-30	t	\N
\.


--
-- Data for Name: classroom; Type: TABLE DATA; Schema: ulk; Owner: postgres
--

COPY ulk.classroom (classroom_id, space_id, seating_type, whiteboard_count) FROM stdin;
1	1	Theater	3
2	2	Theater	2
3	3	U-shape	1
4	4	U-shape	1
5	7	Theater	2
6	8	Flat	2
7	9	Flat	2
8	11	Theater	2
9	12	U-shape	1
10	14	Theater	2
\.


--
-- Data for Name: course; Type: TABLE DATA; Schema: ulk; Owner: postgres
--

COPY ulk.course (course_id, course_code, course_name, dept_id, credits, level, semester, is_elective, description, prerequisites, max_enrollment, created_at) FROM stdin;
1	CS101	Introduction to Programming	1	3	1	1	f	Fundamentals of programming using Python.	\N	60	2026-06-16 10:07:44.657743
2	CS102	Data Structures and Algorithms	1	3	1	2	f	Core data structures: arrays, stacks, trees, graphs.	\N	60	2026-06-16 10:07:44.657743
3	CS201	Database Systems	1	3	2	1	f	Relational database design and SQL.	\N	55	2026-06-16 10:07:44.657743
4	CS202	Operating Systems	1	3	2	2	f	OS concepts: processes, memory, file systems.	\N	55	2026-06-16 10:07:44.657743
5	CS301	Software Engineering	1	3	3	1	f	SDLC methodologies and project management.	\N	50	2026-06-16 10:07:44.657743
6	CS302	Computer Networks	1	3	3	2	f	Network architecture, protocols, TCP/IP.	\N	50	2026-06-16 10:07:44.657743
7	CS401	Artificial Intelligence	1	3	4	1	f	AI algorithms, search, machine learning basics.	\N	45	2026-06-16 10:07:44.657743
8	CS402	Advanced Database Management	1	4	4	2	f	Advanced PostgreSQL, indexing, optimization.	\N	45	2026-06-16 10:07:44.657743
9	IT101	IT Fundamentals	2	3	1	1	f	Hardware, software, and IT infrastructure.	\N	60	2026-06-16 10:07:44.657743
10	IT201	Network Administration	2	3	2	1	f	Network setup, monitoring, and administration.	\N	55	2026-06-16 10:07:44.657743
11	IT301	Cybersecurity Basics	2	3	3	1	f	Security principles, threats, and countermeasures.	\N	50	2026-06-16 10:07:44.657743
12	IT302	Cloud Computing	2	3	3	2	t	Cloud services, AWS, Azure fundamentals.	\N	50	2026-06-16 10:07:44.657743
13	MATH101	Calculus I	3	4	1	1	f	Limits, derivatives, and integrals.	\N	60	2026-06-16 10:07:44.657743
14	MATH102	Linear Algebra	3	3	1	2	f	Vectors, matrices, and linear transformations.	\N	60	2026-06-16 10:07:44.657743
15	MATH201	Probability and Statistics	3	3	2	1	f	Probability theory and statistical inference.	\N	55	2026-06-16 10:07:44.657743
16	MATH301	Numerical Methods	3	3	3	1	t	Numerical solutions to mathematical problems.	\N	45	2026-06-16 10:07:44.657743
17	BA101	Principles of Management	4	3	1	1	f	Management theories and organizational behavior.	\N	60	2026-06-16 10:07:44.657743
18	BA201	Marketing Management	4	3	2	1	f	Marketing mix, consumer behavior, strategy.	\N	55	2026-06-16 10:07:44.657743
19	BA301	Business Strategy	4	3	3	2	f	Competitive strategy and corporate planning.	\N	50	2026-06-16 10:07:44.657743
20	BA401	Entrepreneurship	4	3	4	1	t	Business creation, innovation, and startup.	\N	45	2026-06-16 10:07:44.657743
21	AF101	Financial Accounting I	5	3	1	1	f	Accounting cycle, financial statements.	\N	60	2026-06-16 10:07:44.657743
22	AF201	Management Accounting	5	3	2	2	f	Costing, budgeting, variance analysis.	\N	55	2026-06-16 10:07:44.657743
23	AF301	Auditing	5	3	3	1	f	Audit standards, procedures, reporting.	\N	50	2026-06-16 10:07:44.657743
24	CL101	Introduction to Law	6	3	1	1	f	Legal systems, sources of law in Rwanda.	\N	60	2026-06-16 10:07:44.657743
25	CL201	Law of Contracts	6	3	2	1	f	Formation, performance, breach of contracts.	\N	55	2026-06-16 10:07:44.657743
26	PL101	Constitutional Law	7	3	1	1	f	Constitutional principles and governance.	\N	60	2026-06-16 10:07:44.657743
27	PL301	Administrative Law	7	3	3	1	f	Government powers and administrative justice.	\N	50	2026-06-16 10:07:44.657743
28	SOC101	Introduction to Sociology	8	3	1	1	f	Social structures, institutions, culture.	\N	60	2026-06-16 10:07:44.657743
29	PSY101	Introduction to Psychology	9	3	1	1	f	Biological bases of behavior, cognition.	\N	60	2026-06-16 10:07:44.657743
30	PH101	Public Health Fundamentals	10	3	1	1	f	Health determinants, prevention, policy.	\N	60	2026-06-16 10:07:44.657743
\.


--
-- Data for Name: courseassignment; Type: TABLE DATA; Schema: ulk; Owner: postgres
--

COPY ulk.courseassignment (assignment_id, lecturer_id, course_id, academic_year, semester, is_lead, assigned_at) FROM stdin;
1	1	1	2024/2025	1	t	2026-06-16 10:07:44.657743
2	1	2	2024/2025	2	t	2026-06-16 10:07:44.657743
3	1	3	2024/2025	1	t	2026-06-16 10:07:44.657743
4	1	8	2024/2025	2	t	2026-06-16 10:07:44.657743
5	2	7	2024/2025	1	t	2026-06-16 10:07:44.657743
6	2	4	2024/2025	2	t	2026-06-16 10:07:44.657743
7	13	5	2024/2025	1	t	2026-06-16 10:07:44.657743
8	13	6	2024/2025	2	t	2026-06-16 10:07:44.657743
9	11	9	2024/2025	1	t	2026-06-16 10:07:44.657743
10	11	10	2024/2025	1	t	2026-06-16 10:07:44.657743
11	11	11	2024/2025	1	t	2026-06-16 10:07:44.657743
12	12	12	2024/2025	2	t	2026-06-16 10:07:44.657743
13	3	13	2024/2025	1	t	2026-06-16 10:07:44.657743
14	3	14	2024/2025	2	t	2026-06-16 10:07:44.657743
15	20	15	2024/2025	1	t	2026-06-16 10:07:44.657743
16	3	16	2024/2025	1	t	2026-06-16 10:07:44.657743
17	4	17	2024/2025	1	t	2026-06-16 10:07:44.657743
18	14	18	2024/2025	1	t	2026-06-16 10:07:44.657743
19	4	19	2024/2025	2	t	2026-06-16 10:07:44.657743
20	4	20	2024/2025	1	t	2026-06-16 10:07:44.657743
21	5	21	2024/2025	1	t	2026-06-16 10:07:44.657743
22	15	22	2024/2025	2	t	2026-06-16 10:07:44.657743
23	5	23	2024/2025	1	t	2026-06-16 10:07:44.657743
24	6	24	2024/2025	1	t	2026-06-16 10:07:44.657743
25	16	25	2024/2025	1	t	2026-06-16 10:07:44.657743
26	7	26	2024/2025	1	t	2026-06-16 10:07:44.657743
27	7	27	2024/2025	1	t	2026-06-16 10:07:44.657743
28	8	28	2024/2025	1	t	2026-06-16 10:07:44.657743
29	9	29	2024/2025	1	t	2026-06-16 10:07:44.657743
30	10	30	2024/2025	1	t	2026-06-16 10:07:44.657743
\.


--
-- Data for Name: department; Type: TABLE DATA; Schema: ulk; Owner: postgres
--

COPY ulk.department (dept_id, dept_name, dept_code, faculty_id, hod_name, contact, created_at) FROM stdin;
1	Computer Science	CS	1	Dr. Patrick Nzabahimana	(cs@ulk.ac.rw,+250788200001,)	2026-06-16 10:07:44.657743
2	Information Technology	IT	1	Dr. Claudine Mukamana	(it@ulk.ac.rw,+250788200002,)	2026-06-16 10:07:44.657743
3	Mathematics	MATH	1	Dr. Joseph Habimana	(math@ulk.ac.rw,+250788200003,)	2026-06-16 10:07:44.657743
4	Business Administration	BA	2	Dr. Grace Uwera	(ba@ulk.ac.rw,+250788200004,)	2026-06-16 10:07:44.657743
5	Accounting and Finance	AF	2	Dr. Celestin Ndayishimiye	(af@ulk.ac.rw,+250788200005,)	2026-06-16 10:07:44.657743
6	Commercial Law	CL	3	Dr. Annette Mukabagwiza	(cl@ulk.ac.rw,+250788200006,)	2026-06-16 10:07:44.657743
7	Public Law	PL	3	Dr. Theogene Rudasingwa	(pl@ulk.ac.rw,+250788200007,)	2026-06-16 10:07:44.657743
8	Sociology	SOC	4	Dr. Vestine Nyiranteziryayo	(soc@ulk.ac.rw,+250788200008,)	2026-06-16 10:07:44.657743
9	Psychology	PSY	4	Dr. Ines Mukamurenzi	(psy@ulk.ac.rw,+250788200009,)	2026-06-16 10:07:44.657743
10	Public Health	PH	5	Dr. Fidele Nzeyimana	(ph@ulk.ac.rw,+250788200010,)	2026-06-16 10:07:44.657743
\.


--
-- Data for Name: enrollment; Type: TABLE DATA; Schema: ulk; Owner: postgres
--

COPY ulk.enrollment (enrollment_id, student_id, course_id, academic_year, semester, enrolled_at, status, mid_term_score, final_score, grade) FROM stdin;
1	1	1	2024/2025	1	2026-06-16 10:07:44.657743	Enrolled	46.00	51.00	D
2	2	2	2024/2025	1	2026-06-16 10:07:44.657743	Enrolled	47.00	52.00	D
3	3	3	2024/2025	1	2026-06-16 10:07:44.657743	Enrolled	48.00	53.00	D
4	4	4	2024/2025	1	2026-06-16 10:07:44.657743	Enrolled	49.00	54.00	D
5	5	9	2024/2025	1	2026-06-16 10:07:44.657743	Enrolled	50.00	55.00	D
6	6	10	2024/2025	1	2026-06-16 10:07:44.657743	Enrolled	51.00	56.00	D
7	7	15	2024/2025	1	2026-06-16 10:07:44.657743	Enrolled	52.00	57.00	D
8	8	20	2024/2025	1	2026-06-16 10:07:44.657743	Enrolled	53.00	58.00	D
9	9	17	2024/2025	1	2026-06-16 10:07:44.657743	Enrolled	54.00	59.00	D
10	10	21	2024/2025	1	2026-06-16 10:07:44.657743	Enrolled	55.00	60.00	C
11	11	3	2024/2025	1	2026-06-16 10:07:44.657743	Enrolled	56.00	61.00	C
12	12	4	2024/2025	1	2026-06-16 10:07:44.657743	Enrolled	57.00	62.00	C
13	13	5	2024/2025	1	2026-06-16 10:07:44.657743	Enrolled	58.00	63.00	C
14	14	6	2024/2025	1	2026-06-16 10:07:44.657743	Enrolled	59.00	64.00	C
15	15	11	2024/2025	1	2026-06-16 10:07:44.657743	Failed	60.00	65.00	C
16	16	12	2024/2025	1	2026-06-16 10:07:44.657743	Enrolled	61.00	66.00	C
17	17	13	2024/2025	1	2026-06-16 10:07:44.657743	Enrolled	62.00	67.00	C
18	18	18	2024/2025	1	2026-06-16 10:07:44.657743	Enrolled	63.00	68.00	C
19	19	19	2024/2025	1	2026-06-16 10:07:44.657743	Enrolled	64.00	69.00	C
20	20	22	2024/2025	1	2026-06-16 10:07:44.657743	Withdrawn	65.00	70.00	B
21	21	5	2024/2025	1	2026-06-16 10:07:44.657743	Enrolled	66.00	71.00	B
22	22	6	2024/2025	1	2026-06-16 10:07:44.657743	Enrolled	67.00	72.00	B
23	23	7	2024/2025	1	2026-06-16 10:07:44.657743	Enrolled	68.00	73.00	B
24	24	8	2024/2025	1	2026-06-16 10:07:44.657743	Enrolled	69.00	74.00	B
25	25	9	2024/2025	1	2026-06-16 10:07:44.657743	Enrolled	70.00	75.00	B
26	26	10	2024/2025	1	2026-06-16 10:07:44.657743	Enrolled	71.00	76.00	B
27	27	15	2024/2025	1	2026-06-16 10:07:44.657743	Enrolled	72.00	77.00	B
28	28	20	2024/2025	1	2026-06-16 10:07:44.657743	Enrolled	73.00	78.00	B
29	29	17	2024/2025	1	2026-06-16 10:07:44.657743	Enrolled	74.00	79.00	B
30	30	23	2024/2025	1	2026-06-16 10:07:44.657743	Failed	75.00	80.00	A
31	31	7	2024/2025	1	2026-06-16 10:07:44.657743	Enrolled	76.00	81.00	A
32	32	8	2024/2025	1	2026-06-16 10:07:44.657743	Enrolled	77.00	82.00	A
33	33	1	2024/2025	1	2026-06-16 10:07:44.657743	Enrolled	78.00	83.00	A
34	34	2	2024/2025	1	2026-06-16 10:07:44.657743	Enrolled	79.00	84.00	A
35	35	11	2024/2025	1	2026-06-16 10:07:44.657743	Enrolled	80.00	85.00	A
36	36	12	2024/2025	1	2026-06-16 10:07:44.657743	Enrolled	81.00	86.00	A
37	37	13	2024/2025	1	2026-06-16 10:07:44.657743	Enrolled	82.00	87.00	A
38	38	18	2024/2025	1	2026-06-16 10:07:44.657743	Enrolled	83.00	88.00	A
39	39	19	2024/2025	1	2026-06-16 10:07:44.657743	Enrolled	84.00	89.00	A
40	40	21	2024/2025	1	2026-06-16 10:07:44.657743	Withdrawn	85.00	90.00	A
41	41	1	2024/2025	1	2026-06-16 10:07:44.657743	Enrolled	86.00	91.00	A
42	42	2	2024/2025	1	2026-06-16 10:07:44.657743	Enrolled	87.00	92.00	A
43	43	3	2024/2025	1	2026-06-16 10:07:44.657743	Enrolled	88.00	93.00	A
44	44	4	2024/2025	1	2026-06-16 10:07:44.657743	Enrolled	89.00	94.00	A
45	45	9	2024/2025	1	2026-06-16 10:07:44.657743	Failed	90.00	50.00	D
46	46	10	2024/2025	1	2026-06-16 10:07:44.657743	Enrolled	91.00	51.00	D
47	47	15	2024/2025	1	2026-06-16 10:07:44.657743	Enrolled	92.00	52.00	D
48	48	20	2024/2025	1	2026-06-16 10:07:44.657743	Enrolled	93.00	53.00	D
49	49	17	2024/2025	1	2026-06-16 10:07:44.657743	Enrolled	94.00	54.00	D
50	50	22	2024/2025	1	2026-06-16 10:07:44.657743	Enrolled	45.00	55.00	D
51	51	3	2024/2025	1	2026-06-16 10:07:44.657743	Enrolled	46.00	56.00	D
52	52	4	2024/2025	1	2026-06-16 10:07:44.657743	Enrolled	47.00	57.00	D
53	53	5	2024/2025	1	2026-06-16 10:07:44.657743	Enrolled	48.00	58.00	D
54	54	6	2024/2025	1	2026-06-16 10:07:44.657743	Enrolled	49.00	59.00	D
55	55	11	2024/2025	1	2026-06-16 10:07:44.657743	Enrolled	50.00	60.00	C
56	56	12	2024/2025	1	2026-06-16 10:07:44.657743	Enrolled	51.00	61.00	C
57	57	13	2024/2025	1	2026-06-16 10:07:44.657743	Enrolled	52.00	62.00	C
58	58	18	2024/2025	1	2026-06-16 10:07:44.657743	Enrolled	53.00	63.00	C
59	59	19	2024/2025	1	2026-06-16 10:07:44.657743	Enrolled	54.00	64.00	C
60	60	23	2024/2025	1	2026-06-16 10:07:44.657743	Failed	55.00	65.00	C
61	61	5	2024/2025	1	2026-06-16 10:07:44.657743	Enrolled	56.00	66.00	C
62	62	6	2024/2025	1	2026-06-16 10:07:44.657743	Enrolled	57.00	67.00	C
63	63	7	2024/2025	1	2026-06-16 10:07:44.657743	Enrolled	58.00	68.00	C
64	64	8	2024/2025	1	2026-06-16 10:07:44.657743	Enrolled	59.00	69.00	C
65	65	9	2024/2025	1	2026-06-16 10:07:44.657743	Enrolled	60.00	70.00	B
66	66	10	2024/2025	1	2026-06-16 10:07:44.657743	Enrolled	61.00	71.00	B
67	67	15	2024/2025	1	2026-06-16 10:07:44.657743	Enrolled	62.00	72.00	B
68	68	20	2024/2025	1	2026-06-16 10:07:44.657743	Enrolled	63.00	73.00	B
69	69	17	2024/2025	1	2026-06-16 10:07:44.657743	Enrolled	64.00	74.00	B
70	70	21	2024/2025	1	2026-06-16 10:07:44.657743	Enrolled	65.00	75.00	B
71	71	7	2024/2025	1	2026-06-16 10:07:44.657743	Enrolled	66.00	76.00	B
72	72	8	2024/2025	1	2026-06-16 10:07:44.657743	Enrolled	67.00	77.00	B
73	73	1	2024/2025	1	2026-06-16 10:07:44.657743	Enrolled	68.00	78.00	B
74	74	2	2024/2025	1	2026-06-16 10:07:44.657743	Enrolled	69.00	79.00	B
75	75	11	2024/2025	1	2026-06-16 10:07:44.657743	Failed	70.00	80.00	A
76	76	12	2024/2025	1	2026-06-16 10:07:44.657743	Enrolled	71.00	81.00	A
77	77	13	2024/2025	1	2026-06-16 10:07:44.657743	Enrolled	72.00	82.00	A
78	78	18	2024/2025	1	2026-06-16 10:07:44.657743	Enrolled	73.00	83.00	A
79	79	19	2024/2025	1	2026-06-16 10:07:44.657743	Enrolled	74.00	84.00	A
80	80	22	2024/2025	1	2026-06-16 10:07:44.657743	Withdrawn	75.00	85.00	A
81	81	1	2024/2025	1	2026-06-16 10:07:44.657743	Enrolled	76.00	86.00	A
82	82	2	2024/2025	1	2026-06-16 10:07:44.657743	Enrolled	77.00	87.00	A
83	83	3	2024/2025	1	2026-06-16 10:07:44.657743	Enrolled	78.00	88.00	A
84	84	4	2024/2025	1	2026-06-16 10:07:44.657743	Enrolled	79.00	89.00	A
85	85	9	2024/2025	1	2026-06-16 10:07:44.657743	Enrolled	80.00	90.00	A
86	86	10	2024/2025	1	2026-06-16 10:07:44.657743	Enrolled	81.00	91.00	A
87	87	15	2024/2025	1	2026-06-16 10:07:44.657743	Enrolled	82.00	92.00	A
88	88	20	2024/2025	1	2026-06-16 10:07:44.657743	Enrolled	83.00	93.00	A
89	89	17	2024/2025	1	2026-06-16 10:07:44.657743	Enrolled	84.00	94.00	A
90	90	23	2024/2025	1	2026-06-16 10:07:44.657743	Failed	85.00	50.00	D
91	91	3	2024/2025	1	2026-06-16 10:07:44.657743	Enrolled	86.00	51.00	D
92	92	4	2024/2025	1	2026-06-16 10:07:44.657743	Enrolled	87.00	52.00	D
93	93	5	2024/2025	1	2026-06-16 10:07:44.657743	Enrolled	88.00	53.00	D
94	94	6	2024/2025	1	2026-06-16 10:07:44.657743	Enrolled	89.00	54.00	D
95	95	11	2024/2025	1	2026-06-16 10:07:44.657743	Enrolled	90.00	55.00	D
96	96	12	2024/2025	1	2026-06-16 10:07:44.657743	Enrolled	91.00	56.00	D
97	97	13	2024/2025	1	2026-06-16 10:07:44.657743	Enrolled	92.00	57.00	D
98	98	18	2024/2025	1	2026-06-16 10:07:44.657743	Enrolled	93.00	58.00	D
99	99	19	2024/2025	1	2026-06-16 10:07:44.657743	Enrolled	94.00	59.00	D
100	100	21	2024/2025	1	2026-06-16 10:07:44.657743	Withdrawn	45.00	60.00	C
101	1	14	2024/2025	2	2026-06-16 10:07:44.657743	Enrolled	51.00	56.00	D
102	2	15	2024/2025	2	2026-06-16 10:07:44.657743	Enrolled	52.00	57.00	D
103	3	13	2024/2025	2	2026-06-16 10:07:44.657743	Enrolled	53.00	58.00	D
104	4	14	2024/2025	2	2026-06-16 10:07:44.657743	Enrolled	54.00	59.00	D
105	5	2	2024/2025	2	2026-06-16 10:07:44.657743	Enrolled	55.00	60.00	C
106	6	1	2024/2025	2	2026-06-16 10:07:44.657743	Enrolled	56.00	61.00	C
107	7	13	2024/2025	2	2026-06-16 10:07:44.657743	Enrolled	57.00	62.00	C
108	8	13	2024/2025	2	2026-06-16 10:07:44.657743	Enrolled	58.00	63.00	C
109	9	15	2024/2025	2	2026-06-16 10:07:44.657743	Enrolled	59.00	64.00	C
110	10	17	2024/2025	2	2026-06-16 10:07:44.657743	Enrolled	60.00	65.00	C
111	11	15	2024/2025	2	2026-06-16 10:07:44.657743	Enrolled	61.00	66.00	C
112	12	13	2024/2025	2	2026-06-16 10:07:44.657743	Enrolled	62.00	67.00	C
113	13	14	2024/2025	2	2026-06-16 10:07:44.657743	Enrolled	63.00	68.00	C
114	14	15	2024/2025	2	2026-06-16 10:07:44.657743	Enrolled	64.00	69.00	C
115	15	2	2024/2025	2	2026-06-16 10:07:44.657743	Enrolled	65.00	70.00	B
116	16	1	2024/2025	2	2026-06-16 10:07:44.657743	Enrolled	66.00	71.00	B
117	17	13	2024/2025	2	2026-06-16 10:07:44.657743	Enrolled	67.00	72.00	B
118	18	13	2024/2025	2	2026-06-16 10:07:44.657743	Enrolled	68.00	73.00	B
119	19	15	2024/2025	2	2026-06-16 10:07:44.657743	Enrolled	69.00	74.00	B
120	20	17	2024/2025	2	2026-06-16 10:07:44.657743	Enrolled	70.00	75.00	B
121	21	13	2024/2025	2	2026-06-16 10:07:44.657743	Enrolled	71.00	76.00	B
122	22	14	2024/2025	2	2026-06-16 10:07:44.657743	Enrolled	72.00	77.00	B
123	23	15	2024/2025	2	2026-06-16 10:07:44.657743	Enrolled	73.00	78.00	B
124	24	13	2024/2025	2	2026-06-16 10:07:44.657743	Enrolled	74.00	79.00	B
125	25	2	2024/2025	2	2026-06-16 10:07:44.657743	Enrolled	75.00	80.00	A
126	26	1	2024/2025	2	2026-06-16 10:07:44.657743	Enrolled	76.00	81.00	A
127	27	13	2024/2025	2	2026-06-16 10:07:44.657743	Enrolled	77.00	82.00	A
128	28	13	2024/2025	2	2026-06-16 10:07:44.657743	Enrolled	78.00	83.00	A
129	29	15	2024/2025	2	2026-06-16 10:07:44.657743	Enrolled	79.00	84.00	A
130	30	17	2024/2025	2	2026-06-16 10:07:44.657743	Enrolled	80.00	85.00	A
131	31	14	2024/2025	2	2026-06-16 10:07:44.657743	Enrolled	81.00	86.00	A
132	32	15	2024/2025	2	2026-06-16 10:07:44.657743	Enrolled	82.00	87.00	A
133	33	13	2024/2025	2	2026-06-16 10:07:44.657743	Enrolled	83.00	88.00	A
134	34	14	2024/2025	2	2026-06-16 10:07:44.657743	Enrolled	84.00	89.00	A
135	35	2	2024/2025	2	2026-06-16 10:07:44.657743	Enrolled	85.00	90.00	A
136	36	1	2024/2025	2	2026-06-16 10:07:44.657743	Enrolled	86.00	91.00	A
137	37	13	2024/2025	2	2026-06-16 10:07:44.657743	Enrolled	87.00	92.00	A
138	38	13	2024/2025	2	2026-06-16 10:07:44.657743	Enrolled	88.00	93.00	A
139	39	15	2024/2025	2	2026-06-16 10:07:44.657743	Enrolled	89.00	94.00	A
140	40	17	2024/2025	2	2026-06-16 10:07:44.657743	Enrolled	90.00	55.00	D
141	41	15	2024/2025	2	2026-06-16 10:07:44.657743	Enrolled	91.00	56.00	D
142	42	13	2024/2025	2	2026-06-16 10:07:44.657743	Enrolled	92.00	57.00	D
143	43	14	2024/2025	2	2026-06-16 10:07:44.657743	Enrolled	93.00	58.00	D
144	44	15	2024/2025	2	2026-06-16 10:07:44.657743	Enrolled	94.00	59.00	D
145	45	2	2024/2025	2	2026-06-16 10:07:44.657743	Enrolled	50.00	60.00	C
146	46	1	2024/2025	2	2026-06-16 10:07:44.657743	Enrolled	51.00	61.00	C
147	47	13	2024/2025	2	2026-06-16 10:07:44.657743	Enrolled	52.00	62.00	C
148	48	13	2024/2025	2	2026-06-16 10:07:44.657743	Enrolled	53.00	63.00	C
149	49	15	2024/2025	2	2026-06-16 10:07:44.657743	Enrolled	54.00	64.00	C
150	50	17	2024/2025	2	2026-06-16 10:07:44.657743	Enrolled	55.00	65.00	C
151	51	13	2024/2025	2	2026-06-16 10:07:44.657743	Enrolled	56.00	66.00	C
152	52	14	2024/2025	2	2026-06-16 10:07:44.657743	Enrolled	57.00	67.00	C
153	53	15	2024/2025	2	2026-06-16 10:07:44.657743	Enrolled	58.00	68.00	C
154	54	13	2024/2025	2	2026-06-16 10:07:44.657743	Enrolled	59.00	69.00	C
155	55	2	2024/2025	2	2026-06-16 10:07:44.657743	Enrolled	60.00	70.00	B
156	56	1	2024/2025	2	2026-06-16 10:07:44.657743	Enrolled	61.00	71.00	B
157	57	13	2024/2025	2	2026-06-16 10:07:44.657743	Enrolled	62.00	72.00	B
158	58	13	2024/2025	2	2026-06-16 10:07:44.657743	Enrolled	63.00	73.00	B
159	59	15	2024/2025	2	2026-06-16 10:07:44.657743	Enrolled	64.00	74.00	B
160	60	17	2024/2025	2	2026-06-16 10:07:44.657743	Enrolled	65.00	75.00	B
161	61	14	2024/2025	2	2026-06-16 10:07:44.657743	Enrolled	66.00	76.00	B
162	62	15	2024/2025	2	2026-06-16 10:07:44.657743	Enrolled	67.00	77.00	B
163	63	13	2024/2025	2	2026-06-16 10:07:44.657743	Enrolled	68.00	78.00	B
164	64	14	2024/2025	2	2026-06-16 10:07:44.657743	Enrolled	69.00	79.00	B
165	65	2	2024/2025	2	2026-06-16 10:07:44.657743	Enrolled	70.00	80.00	A
166	66	1	2024/2025	2	2026-06-16 10:07:44.657743	Enrolled	71.00	81.00	A
167	67	13	2024/2025	2	2026-06-16 10:07:44.657743	Enrolled	72.00	82.00	A
168	68	13	2024/2025	2	2026-06-16 10:07:44.657743	Enrolled	73.00	83.00	A
169	69	15	2024/2025	2	2026-06-16 10:07:44.657743	Enrolled	74.00	84.00	A
170	70	17	2024/2025	2	2026-06-16 10:07:44.657743	Enrolled	75.00	85.00	A
171	71	15	2024/2025	2	2026-06-16 10:07:44.657743	Enrolled	76.00	86.00	A
172	72	13	2024/2025	2	2026-06-16 10:07:44.657743	Enrolled	77.00	87.00	A
173	73	14	2024/2025	2	2026-06-16 10:07:44.657743	Enrolled	78.00	88.00	A
174	74	15	2024/2025	2	2026-06-16 10:07:44.657743	Enrolled	79.00	89.00	A
175	75	2	2024/2025	2	2026-06-16 10:07:44.657743	Enrolled	80.00	90.00	A
176	76	1	2024/2025	2	2026-06-16 10:07:44.657743	Enrolled	81.00	91.00	A
177	77	13	2024/2025	2	2026-06-16 10:07:44.657743	Enrolled	82.00	92.00	A
178	78	13	2024/2025	2	2026-06-16 10:07:44.657743	Enrolled	83.00	93.00	A
179	79	15	2024/2025	2	2026-06-16 10:07:44.657743	Enrolled	84.00	94.00	A
180	80	17	2024/2025	2	2026-06-16 10:07:44.657743	Enrolled	85.00	55.00	D
181	81	13	2024/2025	2	2026-06-16 10:07:44.657743	Enrolled	86.00	56.00	D
182	82	14	2024/2025	2	2026-06-16 10:07:44.657743	Enrolled	87.00	57.00	D
183	83	15	2024/2025	2	2026-06-16 10:07:44.657743	Enrolled	88.00	58.00	D
184	84	13	2024/2025	2	2026-06-16 10:07:44.657743	Enrolled	89.00	59.00	D
185	85	2	2024/2025	2	2026-06-16 10:07:44.657743	Enrolled	90.00	60.00	C
186	86	1	2024/2025	2	2026-06-16 10:07:44.657743	Enrolled	91.00	61.00	C
187	87	13	2024/2025	2	2026-06-16 10:07:44.657743	Enrolled	92.00	62.00	C
188	88	13	2024/2025	2	2026-06-16 10:07:44.657743	Enrolled	93.00	63.00	C
189	89	15	2024/2025	2	2026-06-16 10:07:44.657743	Enrolled	94.00	64.00	C
190	90	17	2024/2025	2	2026-06-16 10:07:44.657743	Enrolled	50.00	65.00	C
191	91	14	2024/2025	2	2026-06-16 10:07:44.657743	Enrolled	51.00	66.00	C
192	92	15	2024/2025	2	2026-06-16 10:07:44.657743	Enrolled	52.00	67.00	C
193	93	13	2024/2025	2	2026-06-16 10:07:44.657743	Enrolled	53.00	68.00	C
194	94	14	2024/2025	2	2026-06-16 10:07:44.657743	Enrolled	54.00	69.00	C
195	95	2	2024/2025	2	2026-06-16 10:07:44.657743	Enrolled	55.00	70.00	B
196	96	1	2024/2025	2	2026-06-16 10:07:44.657743	Enrolled	56.00	71.00	B
197	97	13	2024/2025	2	2026-06-16 10:07:44.657743	Enrolled	57.00	72.00	B
198	98	13	2024/2025	2	2026-06-16 10:07:44.657743	Enrolled	58.00	73.00	B
199	99	15	2024/2025	2	2026-06-16 10:07:44.657743	Enrolled	59.00	74.00	B
200	100	17	2024/2025	2	2026-06-16 10:07:44.657743	Enrolled	60.00	75.00	B
\.


--
-- Data for Name: eventparticipant; Type: TABLE DATA; Schema: ulk; Owner: postgres
--

COPY ulk.eventparticipant (participant_id, event_id, participant_type, student_id, lecturer_id, role, registered_at, attended) FROM stdin;
1	1	Student	1	\N	Attendee	2026-06-16 10:07:44.657743	t
2	2	Student	2	\N	Attendee	2026-06-16 10:07:44.657743	t
3	3	Student	3	\N	Attendee	2026-06-16 10:07:44.657743	f
4	4	Student	4	\N	Attendee	2026-06-16 10:07:44.657743	t
5	5	Student	5	\N	Attendee	2026-06-16 10:07:44.657743	t
6	6	Student	6	\N	Attendee	2026-06-16 10:07:44.657743	f
7	7	Student	7	\N	Attendee	2026-06-16 10:07:44.657743	t
8	8	Student	8	\N	Presenter	2026-06-16 10:07:44.657743	t
9	9	Student	9	\N	Attendee	2026-06-16 10:07:44.657743	f
10	10	Student	10	\N	Attendee	2026-06-16 10:07:44.657743	t
11	1	Student	11	\N	Attendee	2026-06-16 10:07:44.657743	t
12	2	Student	12	\N	Attendee	2026-06-16 10:07:44.657743	f
13	3	Student	13	\N	Attendee	2026-06-16 10:07:44.657743	t
14	4	Student	14	\N	Attendee	2026-06-16 10:07:44.657743	t
15	5	Student	15	\N	Attendee	2026-06-16 10:07:44.657743	f
16	6	Student	16	\N	Presenter	2026-06-16 10:07:44.657743	t
17	7	Student	17	\N	Attendee	2026-06-16 10:07:44.657743	t
18	8	Student	18	\N	Attendee	2026-06-16 10:07:44.657743	f
19	9	Student	19	\N	Attendee	2026-06-16 10:07:44.657743	t
20	10	Student	20	\N	Attendee	2026-06-16 10:07:44.657743	t
21	1	Student	21	\N	Attendee	2026-06-16 10:07:44.657743	f
22	2	Student	22	\N	Attendee	2026-06-16 10:07:44.657743	t
23	3	Student	23	\N	Attendee	2026-06-16 10:07:44.657743	t
24	4	Student	24	\N	Presenter	2026-06-16 10:07:44.657743	f
25	5	Student	25	\N	Attendee	2026-06-16 10:07:44.657743	t
26	6	Student	26	\N	Attendee	2026-06-16 10:07:44.657743	t
27	7	Student	27	\N	Attendee	2026-06-16 10:07:44.657743	f
28	8	Student	28	\N	Attendee	2026-06-16 10:07:44.657743	t
29	9	Student	29	\N	Attendee	2026-06-16 10:07:44.657743	t
30	10	Student	30	\N	Attendee	2026-06-16 10:07:44.657743	f
31	1	Student	31	\N	Attendee	2026-06-16 10:07:44.657743	t
32	2	Student	32	\N	Presenter	2026-06-16 10:07:44.657743	t
33	3	Student	33	\N	Attendee	2026-06-16 10:07:44.657743	f
34	4	Student	34	\N	Attendee	2026-06-16 10:07:44.657743	t
35	5	Student	35	\N	Attendee	2026-06-16 10:07:44.657743	t
36	6	Student	36	\N	Attendee	2026-06-16 10:07:44.657743	f
37	7	Student	37	\N	Attendee	2026-06-16 10:07:44.657743	t
38	8	Student	38	\N	Attendee	2026-06-16 10:07:44.657743	t
39	9	Student	39	\N	Attendee	2026-06-16 10:07:44.657743	f
40	10	Student	40	\N	Presenter	2026-06-16 10:07:44.657743	t
41	1	Lecturer	\N	1	Organizer	2026-06-16 10:07:44.657743	t
42	1	Lecturer	\N	2	Panelist	2026-06-16 10:07:44.657743	t
43	1	Lecturer	\N	13	Attendee	2026-06-16 10:07:44.657743	t
44	2	Lecturer	\N	1	Organizer	2026-06-16 10:07:44.657743	t
45	3	Lecturer	\N	11	Organizer	2026-06-16 10:07:44.657743	t
46	3	Lecturer	\N	12	Presenter	2026-06-16 10:07:44.657743	t
47	4	Lecturer	\N	4	Organizer	2026-06-16 10:07:44.657743	t
48	4	Lecturer	\N	14	Panelist	2026-06-16 10:07:44.657743	t
49	5	Lecturer	\N	6	Organizer	2026-06-16 10:07:44.657743	t
50	6	Lecturer	\N	9	Organizer	2026-06-16 10:07:44.657743	t
51	7	Lecturer	\N	10	Organizer	2026-06-16 10:07:44.657743	t
52	7	Lecturer	\N	19	Presenter	2026-06-16 10:07:44.657743	t
53	8	Lecturer	\N	3	Organizer	2026-06-16 10:07:44.657743	t
54	8	Lecturer	\N	20	Panelist	2026-06-16 10:07:44.657743	t
55	9	Lecturer	\N	2	Presenter	2026-06-16 10:07:44.657743	t
56	10	Lecturer	\N	4	Organizer	2026-06-16 10:07:44.657743	t
57	11	Lecturer	\N	13	Organizer	2026-06-16 10:07:44.657743	t
58	12	Lecturer	\N	4	Organizer	2026-06-16 10:07:44.657743	t
59	13	Lecturer	\N	8	Organizer	2026-06-16 10:07:44.657743	t
60	14	Lecturer	\N	5	Organizer	2026-06-16 10:07:44.657743	t
\.


--
-- Data for Name: faculty; Type: TABLE DATA; Schema: ulk; Owner: postgres
--

COPY ulk.faculty (faculty_id, faculty_name, faculty_code, established_year, dean_name, address, contact, created_at) FROM stdin;
1	Faculty of Science and Technology	FST	2000	Prof. Jean-Pierre Habimana	("KG 7 Ave",Gasabo,Kigali,Rwanda)	(fst@ulk.ac.rw,+250788100001,)	2026-06-16 10:07:44.657743
2	Faculty of Business and Economics	FBE	2000	Prof. Alice Uwimana	("KG 7 Ave",Gasabo,Kigali,Rwanda)	(fbe@ulk.ac.rw,+250788100002,)	2026-06-16 10:07:44.657743
3	Faculty of Law	FL	2001	Dr. Emmanuel Nkusi	("KG 7 Ave",Gasabo,Kigali,Rwanda)	(fl@ulk.ac.rw,+250788100003,)	2026-06-16 10:07:44.657743
4	Faculty of Social Sciences	FSS	2002	Dr. Marie-Claire Ingabire	("KG 7 Ave",Gasabo,Kigali,Rwanda)	(fss@ulk.ac.rw,+250788100004,)	2026-06-16 10:07:44.657743
5	Faculty of Health Sciences	FHS	2005	Prof. Robert Mugisha	("KG 7 Ave",Gasabo,Kigali,Rwanda)	(fhs@ulk.ac.rw,+250788100005,)	2026-06-16 10:07:44.657743
\.


--
-- Data for Name: laboratory; Type: TABLE DATA; Schema: ulk; Owner: postgres
--

COPY ulk.laboratory (lab_id, space_id, lab_type, equipment_list, safety_officer, requires_booking) FROM stdin;
1	5	Computer	{"printers": 2, "computers": 50, "projector": 1}	Tech Dept Office	t
2	6	Computer	{"printers": 2, "computers": 50, "projector": 1}	Tech Dept Office	t
3	10	Science	{"autoclaves": 2, "centrifuges": 4, "microscopes": 10}	Dr. S. Kamana	t
4	18	Computer	{"computers": 40, "projector": 1}	IT Office	t
5	20	Science	{"models": 20, "specimens": 30, "microscopes": 8}	Lab Assistant	t
\.


--
-- Data for Name: lecturer; Type: TABLE DATA; Schema: ulk; Owner: postgres
--

COPY ulk.lecturer (person_id, national_id, first_name, last_name, gender, date_of_birth, address, contact, phone_numbers, profile_photo, created_at, lecturer_id, staff_number, dept_id, rank, specialization, hire_date, contract_type, office_location, publications_meta, is_active) FROM stdin;
1	1198070012345678	Patrick	Nzabahimana	Male	1978-03-15	("KG 11 Ave",Gasabo,Kigali,Rwanda)	(p.nzabahimana@ulk.ac.rw,+250783001001,)	{+250783001001,+250722001001}	\N	2026-06-16 10:07:44.657743	1	LEC001	1	Associate Professor	Databases & Data Engineering	2010-01-15	Full-time	Block A, Office 101	{"total": 12, "h_index": 8, "journals": ["VLDB 2020", "SIGMOD 2022"]}	t
2	1198070012345679	Claudine	Mukamana	Female	1982-07-22	("KG 15 Ave",Kicukiro,Kigali,Rwanda)	(c.mukamana@ulk.ac.rw,+250783001002,)	{+250783001002}	\N	2026-06-16 10:07:44.657743	2	LEC002	1	Senior Lecturer	Artificial Intelligence	2013-08-01	Full-time	Block A, Office 102	{"total": 8, "h_index": 5, "journals": ["IJAI 2019", "NeurIPS 2021"]}	t
3	1198070012345680	Joseph	Habimana	Male	1975-11-05	("KG 20 Ave",Nyarugenge,Kigali,Rwanda)	(j.habimana@ulk.ac.rw,+250783001003,)	{+250783001003,+250788001003}	\N	2026-06-16 10:07:44.657743	3	LEC003	3	Professor	Applied Mathematics	2005-09-01	Full-time	Block B, Office 201	{"total": 22, "h_index": 14, "journals": ["JMA 2018", "AMC 2023"]}	t
4	1198070012345681	Grace	Uwera	Female	1980-04-18	("KG 5 Ave",Gasabo,Kigali,Rwanda)	(g.uwera@ulk.ac.rw,+250783001004,)	{+250783001004}	\N	2026-06-16 10:07:44.657743	4	LEC004	4	Associate Professor	Strategic Management	2012-01-10	Full-time	Block C, Office 301	{"total": 9, "h_index": 6, "journals": ["SMJ 2020", "JBM 2022"]}	t
5	1198070012345682	Celestin	Ndayishimiye	Male	1979-09-30	("KN 3 Ave",Nyarugenge,Kigali,Rwanda)	(c.ndayishimiye@ulk.ac.rw,+250783001005,)	{+250783001005}	\N	2026-06-16 10:07:44.657743	5	LEC005	5	Senior Lecturer	Financial Accounting	2011-02-14	Full-time	Block C, Office 302	{"total": 6, "h_index": 4, "journals": ["JAR 2019", "IJAR 2021"]}	t
6	1198070012345683	Annette	Mukabagwiza	Female	1983-06-25	("KG 9 Ave",Kicukiro,Kigali,Rwanda)	(a.mukabagwiza@ulk.ac.rw,+250783001006,)	{+250783001006}	\N	2026-06-16 10:07:44.657743	6	LEC006	6	Lecturer	Commercial Law & Contracts	2015-09-01	Full-time	Block D, Office 401	{"total": 4, "h_index": 3, "journals": ["IJCL 2020"]}	t
7	1198070012345684	Theogene	Rudasingwa	Male	1977-02-12	("KG 17 Ave",Gasabo,Kigali,Rwanda)	(t.rudasingwa@ulk.ac.rw,+250783001007,)	{+250783001007,+250728001007}	\N	2026-06-16 10:07:44.657743	7	LEC007	7	Associate Professor	Constitutional Law	2009-08-20	Full-time	Block D, Office 402	{"total": 15, "h_index": 9, "journals": ["PLS 2017", "CLR 2022"]}	t
8	1198070012345685	Vestine	Nyiranteziryayo	Female	1985-08-03	("KN 7 Ave",Nyarugenge,Kigali,Rwanda)	(v.nyiranteziryayo@ulk.ac.rw,+250783001008,)	{+250783001008}	\N	2026-06-16 10:07:44.657743	8	LEC008	8	Lecturer	Sociology of Development	2016-01-15	Full-time	Block E, Office 501	{"total": 5, "h_index": 3, "journals": ["DS 2021", "RS 2023"]}	t
9	1198070012345686	Ines	Mukamurenzi	Female	1984-12-11	("KG 22 Ave",Kicukiro,Kigali,Rwanda)	(i.mukamurenzi@ulk.ac.rw,+250783001009,)	{+250783001009}	\N	2026-06-16 10:07:44.657743	9	LEC009	9	Lecturer	Cognitive Psychology	2017-09-01	Full-time	Block E, Office 502	{"total": 3, "h_index": 2, "journals": ["CPsych 2022"]}	t
10	1198070012345687	Fidele	Nzeyimana	Male	1973-05-19	("KG 3 Ave",Gasabo,Kigali,Rwanda)	(f.nzeyimana@ulk.ac.rw,+250783001010,)	{+250783001010,+250788001010}	\N	2026-06-16 10:07:44.657743	10	LEC010	10	Professor	Epidemiology & Public Health	2003-09-01	Full-time	Block F, Office 601	{"total": 30, "h_index": 18, "journals": ["Lancet 2015", "NEJM 2019", "PHR 2022"]}	t
11	1198070012345688	Eric	Niyonsaba	Male	1987-01-28	("KG 13 Ave",Gasabo,Kigali,Rwanda)	(e.niyonsaba@ulk.ac.rw,+250783001011,)	{+250783001011}	\N	2026-06-16 10:07:44.657743	11	LEC011	2	Lecturer	Network Security	2018-01-10	Full-time	Block A, Office 103	{"total": 4, "h_index": 2, "journals": ["IJNS 2021"]}	t
12	1198070012345689	Solange	Uwimpuhwe	Female	1990-03-07	("KN 11 Ave",Nyarugenge,Kigali,Rwanda)	(s.uwimpuhwe@ulk.ac.rw,+250783001012,)	{+250783001012}	\N	2026-06-16 10:07:44.657743	12	LEC012	2	Assistant Lecturer	Web Development	2020-09-01	Full-time	Block A, Office 104	{"total": 1, "h_index": 1, "journals": ["ICDM 2023"]}	t
13	1198070012345690	Pierre	Habimana	Male	1981-07-14	("KG 8 Ave",Kicukiro,Kigali,Rwanda)	(pi.habimana@ulk.ac.rw,+250783001013,)	{+250783001013}	\N	2026-06-16 10:07:44.657743	13	LEC013	1	Senior Lecturer	Software Engineering	2014-03-01	Full-time	Block A, Office 105	{"total": 10, "h_index": 7, "journals": ["TSE 2018", "ICSE 2021"]}	t
14	1198070012345691	Beatrice	Iradukunda	Female	1986-10-02	("KG 25 Ave",Gasabo,Kigali,Rwanda)	(b.iradukunda@ulk.ac.rw,+250783001014,)	{+250783001014}	\N	2026-06-16 10:07:44.657743	14	LEC014	4	Lecturer	Marketing & Consumer Behaviour	2016-09-01	Full-time	Block C, Office 303	{"total": 6, "h_index": 4, "journals": ["JM 2020", "MktSci 2022"]}	t
15	1198070012345692	Olivier	Murenzi	Male	1988-05-22	("KN 9 Ave",Nyarugenge,Kigali,Rwanda)	(o.murenzi@ulk.ac.rw,+250783001015,)	{+250783001015}	\N	2026-06-16 10:07:44.657743	15	LEC015	5	Assistant Lecturer	Auditing & Taxation	2019-01-07	Part-time	Block C, Office 304	{"total": 2, "h_index": 1, "journals": ["JAcc 2022"]}	t
16	1198070012345693	Therese	Mukagihana	Female	1979-11-17	("KG 18 Ave",Kicukiro,Kigali,Rwanda)	(th.mukagihana@ulk.ac.rw,+250783001016,)	{+250783001016}	\N	2026-06-16 10:07:44.657743	16	LEC016	6	Associate Professor	International Trade Law	2011-09-01	Full-time	Block D, Office 403	{"total": 11, "h_index": 7, "journals": ["WTL 2017", "IJTL 2021"]}	t
17	1198070012345694	Alain	Nshimiyimana	Male	1984-08-09	("KG 6 Ave",Gasabo,Kigali,Rwanda)	(a.nshimiyimana@ulk.ac.rw,+250783001017,)	{+250783001017}	\N	2026-06-16 10:07:44.657743	17	LEC017	8	Lecturer	Community Development	2017-01-10	Full-time	Block E, Office 503	{"total": 5, "h_index": 3, "journals": ["CD 2020", "IJCD 2023"]}	t
18	1198070012345695	Chantal	Uwamahoro	Female	1991-02-14	("KN 15 Ave",Nyarugenge,Kigali,Rwanda)	(ch.uwamahoro@ulk.ac.rw,+250783001018,)	{+250783001018}	\N	2026-06-16 10:07:44.657743	18	LEC018	9	Assistant Lecturer	Child Psychology	2021-09-01	Full-time	Block E, Office 504	{"total": 1, "h_index": 1, "journals": ["CP 2023"]}	t
19	1198070012345696	Samuel	Niyitegeka	Male	1983-04-30	("KG 14 Ave",Kicukiro,Kigali,Rwanda)	(sa.niyitegeka@ulk.ac.rw,+250783001019,)	{+250783001019}	\N	2026-06-16 10:07:44.657743	19	LEC019	10	Senior Lecturer	Health Policy	2013-09-01	Full-time	Block F, Office 602	{"total": 14, "h_index": 9, "journals": ["HP 2016", "HPA 2021"]}	t
20	1198070012345697	Diane	Nzamuye	Female	1989-06-20	("KG 21 Ave",Gasabo,Kigali,Rwanda)	(d.nzamuye@ulk.ac.rw,+250783001020,)	{+250783001020}	\N	2026-06-16 10:07:44.657743	20	LEC020	3	Lecturer	Statistics & Probability	2018-09-01	Full-time	Block B, Office 202	{"total": 4, "h_index": 3, "journals": ["Stat 2021", "JSPI 2023"]}	t
\.


--
-- Data for Name: person; Type: TABLE DATA; Schema: ulk; Owner: postgres
--

COPY ulk.person (person_id, national_id, first_name, last_name, gender, date_of_birth, address, contact, phone_numbers, profile_photo, created_at) FROM stdin;
\.


--
-- Data for Name: researchproject; Type: TABLE DATA; Schema: ulk; Owner: postgres
--

COPY ulk.researchproject (project_id, title, dept_id, start_date, end_date, status, budget, funding_source, abstract, metadata, created_at) FROM stdin;
1	AI-Powered Agricultural Yield Prediction in Rwanda	1	2023-01-01	2025-12-31	Active	15000000.00	Rwanda Agriculture Board	Using machine learning to predict crop yields based on climate and soil data.	{"domain": "Applied AI", "outputs": ["paper", "prototype"], "keywords": ["AI", "agriculture", "ML"]}	2026-06-16 10:07:44.657743
2	Blockchain for Land Registry Management	1	2023-06-01	2025-05-31	Active	12000000.00	MININFRA	A blockchain-based system to manage and verify land ownership records.	{"domain": "Distributed Systems", "keywords": ["blockchain", "land", "governance"]}	2026-06-16 10:07:44.657743
3	Network Security Threats in East African ISPs	2	2024-01-01	2025-12-31	Active	8000000.00	RISA	Analysis of cybersecurity threats targeting internet service providers.	{"domain": "Cybersecurity", "keywords": ["security", "network", "EAC"]}	2026-06-16 10:07:44.657743
4	Statistical Models for Rwanda Population Growth	3	2022-01-01	2024-12-31	Completed	5000000.00	NISR	Mathematical models predicting demographic trends in Rwanda.	{"domain": "Applied Mathematics", "keywords": ["statistics", "demography", "Rwanda"]}	2026-06-16 10:07:44.657743
5	Impact of Digital Marketing on SME Revenue	4	2023-03-01	2024-12-31	Completed	4500000.00	BDF	Study of digital marketing effectiveness for Rwandan small businesses.	{"domain": "Business", "keywords": ["marketing", "SME", "digital"]}	2026-06-16 10:07:44.657743
6	Forensic Accounting in Detecting Financial Fraud	5	2024-01-01	2025-06-30	Active	6000000.00	ICPAR	Using forensic methods to detect fraudulent financial activities.	{"domain": "Finance", "keywords": ["forensic", "fraud", "accounting"]}	2026-06-16 10:07:44.657743
7	Rwanda Land Law Reforms Post-2015	6	2022-09-01	2024-08-31	Completed	3000000.00	RLRC	Analysis of effectiveness of post-2015 land law reforms in Rwanda.	{"domain": "Commercial Law", "keywords": ["land", "law", "reform"]}	2026-06-16 10:07:44.657743
8	Constitutional Interpretation in Rwandan Courts	7	2023-01-01	2025-12-31	Active	4000000.00	RBA	Study of how courts interpret constitutional provisions.	{"domain": "Public Law", "keywords": ["constitution", "judiciary", "Rwanda"]}	2026-06-16 10:07:44.657743
9	Urbanization and Social Cohesion in Kigali	8	2023-06-01	2025-05-31	Active	7000000.00	VUP	Social dynamics as Kigali undergoes rapid urbanization.	{"domain": "Sociology", "keywords": ["urbanization", "Kigali", "sociology"]}	2026-06-16 10:07:44.657743
10	Mental Health Outcomes of University Students	9	2024-01-01	2025-12-31	Active	5500000.00	RMH	Assessing anxiety and depression among Rwandan university students.	{"domain": "Psychology", "keywords": ["mental health", "students", "wellbeing"]}	2026-06-16 10:07:44.657743
11	Community Health Worker Effectiveness in Rural Rwanda	10	2022-01-01	2024-06-30	Completed	9000000.00	MOH	Evaluating the impact of CHW programs on rural health outcomes.	{"domain": "Public Health", "keywords": ["CHW", "rural health", "Rwanda"]}	2026-06-16 10:07:44.657743
12	Deep Learning for Medical Image Analysis	1	2024-03-01	2026-02-28	Active	20000000.00	Wellcome Trust	Deep learning models for detecting diseases from radiology images.	{"domain": "Health AI", "keywords": ["deep learning", "medical imaging", "AI"]}	2026-06-16 10:07:44.657743
13	E-Government Adoption in Rwanda	2	2023-01-01	2024-12-31	Completed	5000000.00	RISA	Factors affecting citizen uptake of e-government platforms.	{"domain": "IT Policy", "keywords": ["e-government", "ICT4D", "Rwanda"]}	2026-06-16 10:07:44.657743
14	Green Finance Instruments for Rwandan Banks	5	2024-01-01	2025-12-31	Active	8000000.00	FONERWA	Exploring green bonds and climate finance for commercial banks.	{"domain": "Finance", "keywords": ["green finance", "banking", "sustainability"]}	2026-06-16 10:07:44.657743
15	Youth Unemployment and Policy Interventions	4	2023-06-01	2025-05-31	Active	6500000.00	MIFOTRA	Analysis of youth labor market challenges and policy solutions in Rwanda.	{"domain": "Economics", "keywords": ["unemployment", "youth", "policy"]}	2026-06-16 10:07:44.657743
\.


--
-- Data for Name: resource; Type: TABLE DATA; Schema: ulk; Owner: postgres
--

COPY ulk.resource (resource_id, resource_name, resource_type, serial_number, dept_id, space_id, quantity, condition, purchase_date, metadata, is_available, created_at) FROM stdin;
1	Dell Optiplex 7090	Computer	SN-DELL-0001	1	5	50	Good	2022-01-10	{"brand": "Dell", "supplier": "ICT Hub", "warranty_years": 3}	t	2026-06-16 10:07:44.657743
2	HP LaserJet Pro	Printer	SN-HP-0001	1	5	2	Good	2022-01-10	{"brand": "HP", "warranty_years": 2}	t	2026-06-16 10:07:44.657743
3	Epson EB-X41 Projector	Projector	SN-EPS-0001	1	2	3	Good	2021-06-15	{"lumens": 3600, "resolution": "XGA"}	t	2026-06-16 10:07:44.657743
4	Dell Optiplex 7080	Computer	SN-DELL-0002	2	6	50	Good	2022-03-01	{"brand": "Dell", "warranty_years": 3}	t	2026-06-16 10:07:44.657743
5	Cisco Switch 2960	Network	SN-CISCO-0001	2	6	5	Good	2020-09-01	{"ports": 24, "managed": true}	t	2026-06-16 10:07:44.657743
6	Scientific Calculator Casio FX-991	Calculator	SN-CAS-0001	3	19	30	Good	2023-01-05	{"model": "FX-991EX", "functions": "advanced"}	t	2026-06-16 10:07:44.657743
7	Whiteboard (Large)	Furniture	SN-WB-0001	3	19	2	Good	2021-01-01	{"size": "180x120cm"}	t	2026-06-16 10:07:44.657743
8	Conference Table	Furniture	SN-TBL-0001	4	8	2	Good	2019-05-20	{"seats": 12}	t	2026-06-16 10:07:44.657743
9	Flip Chart Stand	Teaching	SN-FC-0001	4	8	3	Good	2022-01-01	{}	t	2026-06-16 10:07:44.657743
10	HP EliteBook Laptop	Computer	SN-HP-LAP-001	5	9	10	Good	2023-02-01	{"brand": "HP", "ram_gb": 16}	t	2026-06-16 10:07:44.657743
11	Accounting Software License	Software	SN-ACC-0001	5	9	1	Good	2023-01-01	{"product": "Sage50", "licenses": 10}	t	2026-06-16 10:07:44.657743
12	Epson Projector EB-W52	Projector	SN-EPS-0002	6	11	2	Good	2022-08-01	{"lumens": 4000}	t	2026-06-16 10:07:44.657743
13	Law Books Collection Vol1	Books	SN-BK-0001	6	12	40	Good	2020-01-01	{"edition": "3rd", "publisher": "LexisNexis"}	t	2026-06-16 10:07:44.657743
14	Moot Court Bench Set	Furniture	SN-MC-0001	7	11	1	Good	2018-09-01	{"custom_made": true}	t	2026-06-16 10:07:44.657743
15	Sociology Journal Collection	Books	SN-BK-0002	8	14	25	Fair	2019-06-01	{"volumes": 25}	t	2026-06-16 10:07:44.657743
16	Psychology Test Kit	Lab Kit	SN-PSY-0001	9	15	5	Good	2023-03-01	{"includes": "MMPI,Raven,Wechsler"}	t	2026-06-16 10:07:44.657743
17	Microscope Olympus CX23	Lab Equip	SN-MIC-0001	10	10	10	Good	2021-09-01	{"magnification": "40x-400x"}	t	2026-06-16 10:07:44.657743
18	Blood Pressure Monitor	Medical	SN-MED-0001	10	20	5	Good	2023-01-10	{"brand": "Omron"}	t	2026-06-16 10:07:44.657743
19	Projector Screen 200cm	Teaching	SN-SCR-0001	1	1	5	Good	2022-01-01	{"size": "200x150cm"}	t	2026-06-16 10:07:44.657743
20	3D Printer Creality Ender	Lab Equip	SN-3DP-0001	1	5	2	Good	2023-06-01	{"build_volume": "220x220x250mm"}	t	2026-06-16 10:07:44.657743
21	Arduino Uno Starter Kit	Lab Kit	SN-ARD-0001	1	5	30	Good	2022-09-01	{"includes": "sensors,breadboard,wires"}	t	2026-06-16 10:07:44.657743
22	Raspberry Pi 4 Model B	Computer	SN-RPI-0001	2	6	15	Good	2023-01-15	{"ram_gb": 4}	t	2026-06-16 10:07:44.657743
23	Network Cabling Kit	Network	SN-NET-0001	2	6	3	Good	2021-01-01	{"cable_meters": 500}	t	2026-06-16 10:07:44.657743
24	Statistics Textbooks	Books	SN-BK-0003	3	19	50	Good	2022-01-01	{"title": "Wackerly Prob & Stats"}	t	2026-06-16 10:07:44.657743
25	Financial Calculator HP12C	Calculator	SN-HP-CAL	5	9	20	Good	2021-06-01	{"model": "HP12C Platinum"}	t	2026-06-16 10:07:44.657743
26	Document Camera HoverCam	Teaching	SN-DOC-0001	6	11	2	Good	2022-01-01	{"resolution": "4K"}	t	2026-06-16 10:07:44.657743
27	Air Quality Monitor	Lab Equip	SN-AQM-0001	10	20	2	Good	2023-09-01	{"measures": "PM2.5,CO2,temp"}	t	2026-06-16 10:07:44.657743
28	Video Conferencing System	AV System	SN-VC-0001	1	1	2	Good	2023-01-01	{"brand": "Logitech Rally"}	t	2026-06-16 10:07:44.657743
29	Server Dell PowerEdge R750	Server	SN-SRV-0001	1	5	2	Good	2022-06-01	{"ram_gb": 128, "cpu_cores": 32, "storage_tb": 10}	t	2026-06-16 10:07:44.657743
30	UPS APC Smart-UPS 3000	UPS	SN-UPS-0001	1	5	4	Good	2022-01-01	{"va": 3000, "runtime_min": 15}	t	2026-06-16 10:07:44.657743
\.


--
-- Data for Name: schedule; Type: TABLE DATA; Schema: ulk; Owner: postgres
--

COPY ulk.schedule (schedule_id, course_id, space_id, lecturer_id, academic_year, semester, day_of_week, start_time, end_time, session_type) FROM stdin;
1	1	2	1	2024/2025	1	Monday	08:00:00	10:00:00	Lecture
2	1	5	1	2024/2025	1	Wednesday	10:00:00	12:00:00	Practical
3	2	2	1	2024/2025	2	Tuesday	08:00:00	10:00:00	Lecture
4	3	3	1	2024/2025	1	Thursday	10:00:00	12:00:00	Lecture
5	4	2	2	2024/2025	2	Monday	10:00:00	12:00:00	Lecture
6	5	3	13	2024/2025	1	Friday	08:00:00	10:00:00	Lecture
7	6	2	13	2024/2025	2	Wednesday	08:00:00	10:00:00	Lecture
8	7	1	2	2024/2025	1	Tuesday	10:00:00	12:00:00	Lecture
9	8	5	1	2024/2025	2	Thursday	08:00:00	10:00:00	Practical
10	9	4	11	2024/2025	1	Monday	08:00:00	10:00:00	Lecture
11	10	6	11	2024/2025	1	Tuesday	08:00:00	10:00:00	Practical
12	11	4	11	2024/2025	1	Wednesday	10:00:00	12:00:00	Lecture
13	12	6	12	2024/2025	2	Friday	10:00:00	12:00:00	Practical
14	13	19	3	2024/2025	1	Monday	10:00:00	12:00:00	Lecture
15	14	19	3	2024/2025	2	Tuesday	10:00:00	12:00:00	Lecture
16	15	19	20	2024/2025	1	Thursday	08:00:00	10:00:00	Lecture
17	17	7	4	2024/2025	1	Monday	12:00:00	14:00:00	Lecture
18	18	8	14	2024/2025	1	Tuesday	12:00:00	14:00:00	Lecture
19	19	7	4	2024/2025	2	Wednesday	12:00:00	14:00:00	Lecture
20	21	9	5	2024/2025	1	Monday	14:00:00	16:00:00	Lecture
21	22	9	15	2024/2025	2	Tuesday	14:00:00	16:00:00	Lecture
22	23	8	5	2024/2025	1	Thursday	12:00:00	14:00:00	Lecture
23	24	11	6	2024/2025	1	Monday	08:00:00	10:00:00	Lecture
24	25	12	16	2024/2025	1	Tuesday	08:00:00	10:00:00	Lecture
25	26	11	7	2024/2025	1	Wednesday	08:00:00	10:00:00	Lecture
26	27	12	7	2024/2025	1	Thursday	08:00:00	10:00:00	Lecture
27	28	14	8	2024/2025	1	Monday	10:00:00	12:00:00	Lecture
28	29	15	9	2024/2025	1	Tuesday	10:00:00	12:00:00	Lecture
29	30	18	10	2024/2025	1	Wednesday	10:00:00	12:00:00	Lecture
30	16	19	3	2024/2025	1	Friday	10:00:00	12:00:00	Lecture
\.


--
-- Data for Name: student; Type: TABLE DATA; Schema: ulk; Owner: postgres
--

COPY ulk.student (person_id, national_id, first_name, last_name, gender, date_of_birth, address, contact, phone_numbers, profile_photo, created_at, student_id, registration_number, dept_id, enrollment_year, current_year, status, academic_advisor_id, gpa, scholarship) FROM stdin;
21	119807000000000001	Grace	Uwera	Female	2000-08-25	("KG 2 Ave",Kicukiro,Kigali,Rwanda)	(s0001@student.ulk.ac.rw,+250780000001,)	{+250780000001}	\N	2026-06-16 10:07:44.657743	1	ULK/2022/0001	1	2022	4	Active	1	2.10	f
22	119807000000000002	Claude	Habimana	Male	2000-10-01	("KG 3 Ave",Nyarugenge,Kigali,Rwanda)	(s0002@student.ulk.ac.rw,+250780000002,)	{+250780000002}	\N	2026-06-16 10:07:44.657743	2	ULK/2023/0002	1	2023	4	Active	2	2.20	f
23	119807000000000003	Claudine	Nkusi	Female	2000-11-07	("KG 4 Ave",Huye,Kigali,Rwanda)	(s0003@student.ulk.ac.rw,+250780000003,)	{+250780000003}	\N	2026-06-16 10:07:44.657743	3	ULK/2024/0003	1	2024	3	Active	13	2.30	f
24	119807000000000004	Patrick	Iradukunda	Male	2000-12-14	("KG 5 Ave",Musanze,Kigali,Rwanda)	(s0004@student.ulk.ac.rw,+250780000004,)	{+250780000004}	\N	2026-06-16 10:07:44.657743	4	ULK/2021/0004	1	2021	4	Active	1	2.40	f
25	119807000000000005	Eric	Mukamana	Male	2001-01-20	("KG 6 Ave",Gasabo,Kigali,Rwanda)	(s0005@student.ulk.ac.rw,+250780000005,)	{+250780000005}	\N	2026-06-16 10:07:44.657743	5	ULK/2022/0005	2	2022	4	Active	11	2.50	f
26	119807000000000006	Beatrice	Nzabahimana	Female	2001-02-26	("KG 7 Ave",Kicukiro,Kigali,Rwanda)	(s0006@student.ulk.ac.rw,+250780000006,)	{+250780000006}	\N	2026-06-16 10:07:44.657743	6	ULK/2023/0006	2	2023	4	Active	12	2.60	f
27	119807000000000007	Samuel	Ndayishimiye	Male	2001-04-04	("KG 8 Ave",Nyarugenge,Kigali,Rwanda)	(s0007@student.ulk.ac.rw,+250780000007,)	{+250780000007}	\N	2026-06-16 10:07:44.657743	7	ULK/2024/0007	3	2024	3	Active	3	2.70	f
28	119807000000000008	Diane	Rudasingwa	Female	2001-05-11	("KG 9 Ave",Huye,Kigali,Rwanda)	(s0008@student.ulk.ac.rw,+250780000008,)	{+250780000008}	\N	2026-06-16 10:07:44.657743	8	ULK/2021/0008	4	2021	4	Active	4	2.80	f
29	119807000000000009	Michael	Niyonsaba	Male	2001-06-17	("KG 10 Ave",Musanze,Kigali,Rwanda)	(s0009@student.ulk.ac.rw,+250780000009,)	{+250780000009}	\N	2026-06-16 10:07:44.657743	9	ULK/2022/0009	4	2022	4	Active	14	2.90	f
30	119807000000000010	Kevin	Uwimpuhwe	Male	2001-07-24	("KG 11 Ave",Gasabo,Kigali,Rwanda)	(s0010@student.ulk.ac.rw,+250780000010,)	{+250780000010}	\N	2026-06-16 10:07:44.657743	10	ULK/2023/0010	5	2023	4	Active	5	3.00	t
31	119807000000000011	Rose	Murenzi	Female	2001-08-30	("KG 12 Ave",Kicukiro,Kigali,Rwanda)	(s0011@student.ulk.ac.rw,+250780000011,)	{+250780000011}	\N	2026-06-16 10:07:44.657743	11	ULK/2024/0011	1	2024	3	Active	1	3.10	f
32	119807000000000012	Paul	Nzeyimana	Male	2001-10-06	("KG 13 Ave",Nyarugenge,Kigali,Rwanda)	(s0012@student.ulk.ac.rw,+250780000012,)	{+250780000012}	\N	2026-06-16 10:07:44.657743	12	ULK/2021/0012	1	2021	4	Active	2	3.20	f
33	119807000000000013	Josephine	Niyitegeka	Female	2001-11-12	("KG 14 Ave",Huye,Kigali,Rwanda)	(s0013@student.ulk.ac.rw,+250780000013,)	{+250780000013}	\N	2026-06-16 10:07:44.657743	13	ULK/2022/0013	1	2022	4	Active	13	3.30	f
34	119807000000000014	Robert	Nzamuye	Male	2001-12-19	("KG 15 Ave",Musanze,Kigali,Rwanda)	(s0014@student.ulk.ac.rw,+250780000014,)	{+250780000014}	\N	2026-06-16 10:07:44.657743	14	ULK/2023/0014	1	2023	4	Active	1	3.40	f
35	119807000000000015	Steve	Kagabo	Male	2002-01-25	("KG 16 Ave",Gasabo,Kigali,Rwanda)	(s0015@student.ulk.ac.rw,+250780000015,)	{+250780000015}	\N	2026-06-16 10:07:44.657743	15	ULK/2024/0015	2	2024	3	Active	11	3.50	f
36	119807000000000016	Christine	Bizimana	Female	2002-03-03	("KG 17 Ave",Kicukiro,Kigali,Rwanda)	(s0016@student.ulk.ac.rw,+250780000016,)	{+250780000016}	\N	2026-06-16 10:07:44.657743	16	ULK/2021/0016	2	2021	4	Active	12	3.60	f
37	119807000000000017	Brian	Uwimana	Male	2002-04-09	("KG 18 Ave",Nyarugenge,Kigali,Rwanda)	(s0017@student.ulk.ac.rw,+250780000017,)	{+250780000017}	\N	2026-06-16 10:07:44.657743	17	ULK/2022/0017	3	2022	4	Active	3	3.70	f
38	119807000000000018	Sylvie	Tuyishime	Female	2002-05-16	("KG 19 Ave",Huye,Kigali,Rwanda)	(s0018@student.ulk.ac.rw,+250780000018,)	{+250780000018}	\N	2026-06-16 10:07:44.657743	18	ULK/2023/0018	4	2023	4	Active	4	3.80	f
39	119807000000000019	Alex	Gahutu	Male	2002-06-22	("KG 20 Ave",Musanze,Kigali,Rwanda)	(s0019@student.ulk.ac.rw,+250780000019,)	{+250780000019}	\N	2026-06-16 10:07:44.657743	19	ULK/2024/0019	4	2024	3	Active	14	3.90	f
40	119807000000000020	Jean	Gatesi	Male	2002-07-29	("KG 21 Ave",Gasabo,Kigali,Rwanda)	(s0020@student.ulk.ac.rw,+250780000020,)	{+250780000020}	\N	2026-06-16 10:07:44.657743	20	ULK/2021/0020	5	2021	4	Graduated	5	2.00	t
41	119807000000000021	Grace	Ingabire	Female	2002-09-04	("KG 22 Ave",Kicukiro,Kigali,Rwanda)	(s0021@student.ulk.ac.rw,+250780000021,)	{+250780000021}	\N	2026-06-16 10:07:44.657743	21	ULK/2022/0021	1	2022	4	Active	1	2.10	f
42	119807000000000022	Claude	Nyiramana	Male	2002-10-11	("KG 23 Ave",Nyarugenge,Kigali,Rwanda)	(s0022@student.ulk.ac.rw,+250780000022,)	{+250780000022}	\N	2026-06-16 10:07:44.657743	22	ULK/2023/0022	1	2023	4	Active	2	2.20	f
43	119807000000000023	Claudine	Uwamariya	Female	2002-11-17	("KG 24 Ave",Huye,Kigali,Rwanda)	(s0023@student.ulk.ac.rw,+250780000023,)	{+250780000023}	\N	2026-06-16 10:07:44.657743	23	ULK/2024/0023	1	2024	3	Active	13	2.30	f
44	119807000000000024	Patrick	Kalisa	Male	2002-12-24	("KG 25 Ave",Musanze,Kigali,Rwanda)	(s0024@student.ulk.ac.rw,+250780000024,)	{+250780000024}	\N	2026-06-16 10:07:44.657743	24	ULK/2021/0024	1	2021	4	Active	1	2.40	f
45	119807000000000025	Eric	Nsengiyumva	Male	2003-01-30	("KG 26 Ave",Gasabo,Kigali,Rwanda)	(s0025@student.ulk.ac.rw,+250780000025,)	{+250780000025}	\N	2026-06-16 10:07:44.657743	25	ULK/2022/0025	2	2022	4	Suspended	11	2.50	f
46	119807000000000026	Beatrice	Byiringiro	Female	2003-03-08	("KG 27 Ave",Kicukiro,Kigali,Rwanda)	(s0026@student.ulk.ac.rw,+250780000026,)	{+250780000026}	\N	2026-06-16 10:07:44.657743	26	ULK/2023/0026	2	2023	4	Active	12	2.60	f
47	119807000000000027	Samuel	Ishimwe	Male	2003-04-14	("KG 28 Ave",Nyarugenge,Kigali,Rwanda)	(s0027@student.ulk.ac.rw,+250780000027,)	{+250780000027}	\N	2026-06-16 10:07:44.657743	27	ULK/2024/0027	3	2024	3	Active	3	2.70	f
48	119807000000000028	Diane	Ntawukuliryayo	Female	2003-05-21	("KG 29 Ave",Huye,Kigali,Rwanda)	(s0028@student.ulk.ac.rw,+250780000028,)	{+250780000028}	\N	2026-06-16 10:07:44.657743	28	ULK/2021/0028	4	2021	4	Active	4	2.80	f
49	119807000000000029	Michael	Rwigamba	Male	2003-06-27	("KG 30 Ave",Musanze,Kigali,Rwanda)	(s0029@student.ulk.ac.rw,+250780000029,)	{+250780000029}	\N	2026-06-16 10:07:44.657743	29	ULK/2022/0029	4	2022	4	Active	14	2.90	f
50	119807000000000030	Kevin	Mugisha	Male	2003-08-03	("KG 1 Ave",Gasabo,Kigali,Rwanda)	(s0030@student.ulk.ac.rw,+250780000030,)	{+250780000030}	\N	2026-06-16 10:07:44.657743	30	ULK/2023/0030	5	2023	4	Active	5	3.00	t
51	119807000000000031	Rose	Uwera	Female	2003-09-09	("KG 2 Ave",Kicukiro,Kigali,Rwanda)	(s0031@student.ulk.ac.rw,+250780000031,)	{+250780000031}	\N	2026-06-16 10:07:44.657743	31	ULK/2024/0031	1	2024	3	Active	1	3.10	f
52	119807000000000032	Paul	Habimana	Male	2003-10-16	("KG 3 Ave",Nyarugenge,Kigali,Rwanda)	(s0032@student.ulk.ac.rw,+250780000032,)	{+250780000032}	\N	2026-06-16 10:07:44.657743	32	ULK/2021/0032	1	2021	4	Active	2	3.20	f
53	119807000000000033	Josephine	Nkusi	Female	2003-11-22	("KG 4 Ave",Huye,Kigali,Rwanda)	(s0033@student.ulk.ac.rw,+250780000033,)	{+250780000033}	\N	2026-06-16 10:07:44.657743	33	ULK/2022/0033	1	2022	4	Active	13	3.30	f
54	119807000000000034	Robert	Iradukunda	Male	2003-12-29	("KG 5 Ave",Musanze,Kigali,Rwanda)	(s0034@student.ulk.ac.rw,+250780000034,)	{+250780000034}	\N	2026-06-16 10:07:44.657743	34	ULK/2023/0034	1	2023	4	Active	1	3.40	f
55	119807000000000035	Steve	Mukamana	Male	2004-02-04	("KG 6 Ave",Gasabo,Kigali,Rwanda)	(s0035@student.ulk.ac.rw,+250780000035,)	{+250780000035}	\N	2026-06-16 10:07:44.657743	35	ULK/2024/0035	2	2024	3	Active	11	3.50	f
56	119807000000000036	Christine	Nzabahimana	Female	2004-03-12	("KG 7 Ave",Kicukiro,Kigali,Rwanda)	(s0036@student.ulk.ac.rw,+250780000036,)	{+250780000036}	\N	2026-06-16 10:07:44.657743	36	ULK/2021/0036	2	2021	4	Active	12	3.60	f
57	119807000000000037	Brian	Ndayishimiye	Male	2004-04-18	("KG 8 Ave",Nyarugenge,Kigali,Rwanda)	(s0037@student.ulk.ac.rw,+250780000037,)	{+250780000037}	\N	2026-06-16 10:07:44.657743	37	ULK/2022/0037	3	2022	4	Active	3	3.70	f
58	119807000000000038	Sylvie	Rudasingwa	Female	2004-05-25	("KG 9 Ave",Huye,Kigali,Rwanda)	(s0038@student.ulk.ac.rw,+250780000038,)	{+250780000038}	\N	2026-06-16 10:07:44.657743	38	ULK/2023/0038	4	2023	4	Active	4	3.80	f
59	119807000000000039	Alex	Niyonsaba	Male	2004-07-01	("KG 10 Ave",Musanze,Kigali,Rwanda)	(s0039@student.ulk.ac.rw,+250780000039,)	{+250780000039}	\N	2026-06-16 10:07:44.657743	39	ULK/2024/0039	4	2024	3	Active	14	3.90	f
60	119807000000000040	Jean	Uwimpuhwe	Male	2004-08-07	("KG 11 Ave",Gasabo,Kigali,Rwanda)	(s0040@student.ulk.ac.rw,+250780000040,)	{+250780000040}	\N	2026-06-16 10:07:44.657743	40	ULK/2021/0040	5	2021	4	Graduated	5	2.00	t
61	119807000000000041	Grace	Murenzi	Female	2004-09-13	("KG 12 Ave",Kicukiro,Kigali,Rwanda)	(s0041@student.ulk.ac.rw,+250780000041,)	{+250780000041}	\N	2026-06-16 10:07:44.657743	41	ULK/2022/0041	1	2022	4	Active	1	2.10	f
62	119807000000000042	Claude	Nzeyimana	Male	2004-10-20	("KG 13 Ave",Nyarugenge,Kigali,Rwanda)	(s0042@student.ulk.ac.rw,+250780000042,)	{+250780000042}	\N	2026-06-16 10:07:44.657743	42	ULK/2023/0042	1	2023	4	Active	2	2.20	f
63	119807000000000043	Claudine	Niyitegeka	Female	2004-11-26	("KG 14 Ave",Huye,Kigali,Rwanda)	(s0043@student.ulk.ac.rw,+250780000043,)	{+250780000043}	\N	2026-06-16 10:07:44.657743	43	ULK/2024/0043	1	2024	3	Active	13	2.30	f
64	119807000000000044	Patrick	Nzamuye	Male	2005-01-02	("KG 15 Ave",Musanze,Kigali,Rwanda)	(s0044@student.ulk.ac.rw,+250780000044,)	{+250780000044}	\N	2026-06-16 10:07:44.657743	44	ULK/2021/0044	1	2021	4	Active	1	2.40	f
65	119807000000000045	Eric	Kagabo	Male	2005-02-08	("KG 16 Ave",Gasabo,Kigali,Rwanda)	(s0045@student.ulk.ac.rw,+250780000045,)	{+250780000045}	\N	2026-06-16 10:07:44.657743	45	ULK/2022/0045	2	2022	4	Active	11	2.50	f
66	119807000000000046	Beatrice	Bizimana	Female	2005-03-17	("KG 17 Ave",Kicukiro,Kigali,Rwanda)	(s0046@student.ulk.ac.rw,+250780000046,)	{+250780000046}	\N	2026-06-16 10:07:44.657743	46	ULK/2023/0046	2	2023	4	Active	12	2.60	f
67	119807000000000047	Samuel	Uwimana	Male	2005-04-23	("KG 18 Ave",Nyarugenge,Kigali,Rwanda)	(s0047@student.ulk.ac.rw,+250780000047,)	{+250780000047}	\N	2026-06-16 10:07:44.657743	47	ULK/2024/0047	3	2024	3	Active	3	2.70	f
68	119807000000000048	Diane	Tuyishime	Female	2005-05-30	("KG 19 Ave",Huye,Kigali,Rwanda)	(s0048@student.ulk.ac.rw,+250780000048,)	{+250780000048}	\N	2026-06-16 10:07:44.657743	48	ULK/2021/0048	4	2021	4	Active	4	2.80	f
69	119807000000000049	Michael	Gahutu	Male	2005-07-06	("KG 20 Ave",Musanze,Kigali,Rwanda)	(s0049@student.ulk.ac.rw,+250780000049,)	{+250780000049}	\N	2026-06-16 10:07:44.657743	49	ULK/2022/0049	4	2022	4	Active	14	2.90	f
70	119807000000000050	Kevin	Gatesi	Male	2005-08-12	("KG 21 Ave",Gasabo,Kigali,Rwanda)	(s0050@student.ulk.ac.rw,+250780000050,)	{+250780000050}	\N	2026-06-16 10:07:44.657743	50	ULK/2023/0050	5	2023	4	Suspended	5	3.00	t
71	119807000000000051	Rose	Ingabire	Female	2005-09-18	("KG 22 Ave",Kicukiro,Kigali,Rwanda)	(s0051@student.ulk.ac.rw,+250780000051,)	{+250780000051}	\N	2026-06-16 10:07:44.657743	51	ULK/2024/0051	1	2024	3	Active	1	3.10	f
72	119807000000000052	Paul	Nyiramana	Male	2005-10-25	("KG 23 Ave",Nyarugenge,Kigali,Rwanda)	(s0052@student.ulk.ac.rw,+250780000052,)	{+250780000052}	\N	2026-06-16 10:07:44.657743	52	ULK/2021/0052	1	2021	4	Active	2	3.20	f
73	119807000000000053	Josephine	Uwamariya	Female	2005-12-01	("KG 24 Ave",Huye,Kigali,Rwanda)	(s0053@student.ulk.ac.rw,+250780000053,)	{+250780000053}	\N	2026-06-16 10:07:44.657743	53	ULK/2022/0053	1	2022	4	Active	13	3.30	f
74	119807000000000054	Robert	Kalisa	Male	2006-01-07	("KG 25 Ave",Musanze,Kigali,Rwanda)	(s0054@student.ulk.ac.rw,+250780000054,)	{+250780000054}	\N	2026-06-16 10:07:44.657743	54	ULK/2023/0054	1	2023	4	Active	1	3.40	f
75	119807000000000055	Steve	Nsengiyumva	Male	2006-02-13	("KG 26 Ave",Gasabo,Kigali,Rwanda)	(s0055@student.ulk.ac.rw,+250780000055,)	{+250780000055}	\N	2026-06-16 10:07:44.657743	55	ULK/2024/0055	2	2024	3	Active	11	3.50	f
76	119807000000000056	Christine	Byiringiro	Female	2006-03-22	("KG 27 Ave",Kicukiro,Kigali,Rwanda)	(s0056@student.ulk.ac.rw,+250780000056,)	{+250780000056}	\N	2026-06-16 10:07:44.657743	56	ULK/2021/0056	2	2021	4	Active	12	3.60	f
77	119807000000000057	Brian	Ishimwe	Male	2006-04-28	("KG 28 Ave",Nyarugenge,Kigali,Rwanda)	(s0057@student.ulk.ac.rw,+250780000057,)	{+250780000057}	\N	2026-06-16 10:07:44.657743	57	ULK/2022/0057	3	2022	4	Active	3	3.70	f
78	119807000000000058	Sylvie	Ntawukuliryayo	Female	2006-06-04	("KG 29 Ave",Huye,Kigali,Rwanda)	(s0058@student.ulk.ac.rw,+250780000058,)	{+250780000058}	\N	2026-06-16 10:07:44.657743	58	ULK/2023/0058	4	2023	4	Active	4	3.80	f
79	119807000000000059	Alex	Rwigamba	Male	2006-07-11	("KG 30 Ave",Musanze,Kigali,Rwanda)	(s0059@student.ulk.ac.rw,+250780000059,)	{+250780000059}	\N	2026-06-16 10:07:44.657743	59	ULK/2024/0059	4	2024	3	Active	14	3.90	f
80	119807000000000060	Jean	Mugisha	Male	2006-08-17	("KG 1 Ave",Gasabo,Kigali,Rwanda)	(s0060@student.ulk.ac.rw,+250780000060,)	{+250780000060}	\N	2026-06-16 10:07:44.657743	60	ULK/2021/0060	5	2021	4	Graduated	5	2.00	t
81	119807000000000061	Grace	Uwera	Female	2006-09-23	("KG 2 Ave",Kicukiro,Kigali,Rwanda)	(s0061@student.ulk.ac.rw,+250780000061,)	{+250780000061}	\N	2026-06-16 10:07:44.657743	61	ULK/2022/0061	1	2022	4	Active	1	2.10	f
82	119807000000000062	Claude	Habimana	Male	2006-10-30	("KG 3 Ave",Nyarugenge,Kigali,Rwanda)	(s0062@student.ulk.ac.rw,+250780000062,)	{+250780000062}	\N	2026-06-16 10:07:44.657743	62	ULK/2023/0062	1	2023	4	Active	2	2.20	f
83	119807000000000063	Claudine	Nkusi	Female	2006-12-06	("KG 4 Ave",Huye,Kigali,Rwanda)	(s0063@student.ulk.ac.rw,+250780000063,)	{+250780000063}	\N	2026-06-16 10:07:44.657743	63	ULK/2024/0063	1	2024	3	Active	13	2.30	f
84	119807000000000064	Patrick	Iradukunda	Male	2007-01-12	("KG 5 Ave",Musanze,Kigali,Rwanda)	(s0064@student.ulk.ac.rw,+250780000064,)	{+250780000064}	\N	2026-06-16 10:07:44.657743	64	ULK/2021/0064	1	2021	4	Active	1	2.40	f
85	119807000000000065	Eric	Mukamana	Male	2007-02-18	("KG 6 Ave",Gasabo,Kigali,Rwanda)	(s0065@student.ulk.ac.rw,+250780000065,)	{+250780000065}	\N	2026-06-16 10:07:44.657743	65	ULK/2022/0065	2	2022	4	Active	11	2.50	f
86	119807000000000066	Beatrice	Nzabahimana	Female	2007-03-27	("KG 7 Ave",Kicukiro,Kigali,Rwanda)	(s0066@student.ulk.ac.rw,+250780000066,)	{+250780000066}	\N	2026-06-16 10:07:44.657743	66	ULK/2023/0066	2	2023	4	Active	12	2.60	f
87	119807000000000067	Samuel	Ndayishimiye	Male	2007-05-03	("KG 8 Ave",Nyarugenge,Kigali,Rwanda)	(s0067@student.ulk.ac.rw,+250780000067,)	{+250780000067}	\N	2026-06-16 10:07:44.657743	67	ULK/2024/0067	3	2024	3	Active	3	2.70	f
88	119807000000000068	Diane	Rudasingwa	Female	2007-06-09	("KG 9 Ave",Huye,Kigali,Rwanda)	(s0068@student.ulk.ac.rw,+250780000068,)	{+250780000068}	\N	2026-06-16 10:07:44.657743	68	ULK/2021/0068	4	2021	4	Active	4	2.80	f
89	119807000000000069	Michael	Niyonsaba	Male	2007-07-16	("KG 10 Ave",Musanze,Kigali,Rwanda)	(s0069@student.ulk.ac.rw,+250780000069,)	{+250780000069}	\N	2026-06-16 10:07:44.657743	69	ULK/2022/0069	4	2022	4	Active	14	2.90	f
90	119807000000000070	Kevin	Uwimpuhwe	Male	2007-08-22	("KG 11 Ave",Gasabo,Kigali,Rwanda)	(s0070@student.ulk.ac.rw,+250780000070,)	{+250780000070}	\N	2026-06-16 10:07:44.657743	70	ULK/2023/0070	5	2023	4	Active	5	3.00	t
91	119807000000000071	Rose	Murenzi	Female	2007-09-28	("KG 12 Ave",Kicukiro,Kigali,Rwanda)	(s0071@student.ulk.ac.rw,+250780000071,)	{+250780000071}	\N	2026-06-16 10:07:44.657743	71	ULK/2024/0071	1	2024	3	Active	1	3.10	f
92	119807000000000072	Paul	Nzeyimana	Male	2007-11-04	("KG 13 Ave",Nyarugenge,Kigali,Rwanda)	(s0072@student.ulk.ac.rw,+250780000072,)	{+250780000072}	\N	2026-06-16 10:07:44.657743	72	ULK/2021/0072	1	2021	4	Active	2	3.20	f
93	119807000000000073	Josephine	Niyitegeka	Female	2007-12-11	("KG 14 Ave",Huye,Kigali,Rwanda)	(s0073@student.ulk.ac.rw,+250780000073,)	{+250780000073}	\N	2026-06-16 10:07:44.657743	73	ULK/2022/0073	1	2022	4	Active	13	3.30	f
94	119807000000000074	Robert	Nzamuye	Male	2008-01-17	("KG 15 Ave",Musanze,Kigali,Rwanda)	(s0074@student.ulk.ac.rw,+250780000074,)	{+250780000074}	\N	2026-06-16 10:07:44.657743	74	ULK/2023/0074	1	2023	4	Active	1	3.40	f
95	119807000000000075	Steve	Kagabo	Male	2008-02-23	("KG 16 Ave",Gasabo,Kigali,Rwanda)	(s0075@student.ulk.ac.rw,+250780000075,)	{+250780000075}	\N	2026-06-16 10:07:44.657743	75	ULK/2024/0075	2	2024	3	Suspended	11	3.50	f
96	119807000000000076	Christine	Bizimana	Female	2008-03-31	("KG 17 Ave",Kicukiro,Kigali,Rwanda)	(s0076@student.ulk.ac.rw,+250780000076,)	{+250780000076}	\N	2026-06-16 10:07:44.657743	76	ULK/2021/0076	2	2021	4	Active	12	3.60	f
97	119807000000000077	Brian	Uwimana	Male	2008-05-07	("KG 18 Ave",Nyarugenge,Kigali,Rwanda)	(s0077@student.ulk.ac.rw,+250780000077,)	{+250780000077}	\N	2026-06-16 10:07:44.657743	77	ULK/2022/0077	3	2022	4	Active	3	3.70	f
98	119807000000000078	Sylvie	Tuyishime	Female	2008-06-13	("KG 19 Ave",Huye,Kigali,Rwanda)	(s0078@student.ulk.ac.rw,+250780000078,)	{+250780000078}	\N	2026-06-16 10:07:44.657743	78	ULK/2023/0078	4	2023	4	Active	4	3.80	f
99	119807000000000079	Alex	Gahutu	Male	2008-07-20	("KG 20 Ave",Musanze,Kigali,Rwanda)	(s0079@student.ulk.ac.rw,+250780000079,)	{+250780000079}	\N	2026-06-16 10:07:44.657743	79	ULK/2024/0079	4	2024	3	Active	14	3.90	f
100	119807000000000080	Jean	Gatesi	Male	2008-08-26	("KG 21 Ave",Gasabo,Kigali,Rwanda)	(s0080@student.ulk.ac.rw,+250780000080,)	{+250780000080}	\N	2026-06-16 10:07:44.657743	80	ULK/2021/0080	5	2021	4	Graduated	5	2.00	t
101	119807000000000081	Grace	Ingabire	Female	2008-10-02	("KG 22 Ave",Kicukiro,Kigali,Rwanda)	(s0081@student.ulk.ac.rw,+250780000081,)	{+250780000081}	\N	2026-06-16 10:07:44.657743	81	ULK/2022/0081	1	2022	4	Active	1	2.10	f
102	119807000000000082	Claude	Nyiramana	Male	2008-11-08	("KG 23 Ave",Nyarugenge,Kigali,Rwanda)	(s0082@student.ulk.ac.rw,+250780000082,)	{+250780000082}	\N	2026-06-16 10:07:44.657743	82	ULK/2023/0082	1	2023	4	Active	2	2.20	f
103	119807000000000083	Claudine	Uwamariya	Female	2008-12-15	("KG 24 Ave",Huye,Kigali,Rwanda)	(s0083@student.ulk.ac.rw,+250780000083,)	{+250780000083}	\N	2026-06-16 10:07:44.657743	83	ULK/2024/0083	1	2024	3	Active	13	2.30	f
104	119807000000000084	Patrick	Kalisa	Male	2009-01-21	("KG 25 Ave",Musanze,Kigali,Rwanda)	(s0084@student.ulk.ac.rw,+250780000084,)	{+250780000084}	\N	2026-06-16 10:07:44.657743	84	ULK/2021/0084	1	2021	4	Active	1	2.40	f
105	119807000000000085	Eric	Nsengiyumva	Male	2009-02-27	("KG 26 Ave",Gasabo,Kigali,Rwanda)	(s0085@student.ulk.ac.rw,+250780000085,)	{+250780000085}	\N	2026-06-16 10:07:44.657743	85	ULK/2022/0085	2	2022	4	Active	11	2.50	f
106	119807000000000086	Beatrice	Byiringiro	Female	2009-04-05	("KG 27 Ave",Kicukiro,Kigali,Rwanda)	(s0086@student.ulk.ac.rw,+250780000086,)	{+250780000086}	\N	2026-06-16 10:07:44.657743	86	ULK/2023/0086	2	2023	4	Active	12	2.60	f
107	119807000000000087	Samuel	Ishimwe	Male	2009-05-12	("KG 28 Ave",Nyarugenge,Kigali,Rwanda)	(s0087@student.ulk.ac.rw,+250780000087,)	{+250780000087}	\N	2026-06-16 10:07:44.657743	87	ULK/2024/0087	3	2024	3	Active	3	2.70	f
108	119807000000000088	Diane	Ntawukuliryayo	Female	2009-06-18	("KG 29 Ave",Huye,Kigali,Rwanda)	(s0088@student.ulk.ac.rw,+250780000088,)	{+250780000088}	\N	2026-06-16 10:07:44.657743	88	ULK/2021/0088	4	2021	4	Active	4	2.80	f
109	119807000000000089	Michael	Rwigamba	Male	2009-07-25	("KG 30 Ave",Musanze,Kigali,Rwanda)	(s0089@student.ulk.ac.rw,+250780000089,)	{+250780000089}	\N	2026-06-16 10:07:44.657743	89	ULK/2022/0089	4	2022	4	Active	14	2.90	f
110	119807000000000090	Kevin	Mugisha	Male	2009-08-31	("KG 1 Ave",Gasabo,Kigali,Rwanda)	(s0090@student.ulk.ac.rw,+250780000090,)	{+250780000090}	\N	2026-06-16 10:07:44.657743	90	ULK/2023/0090	5	2023	4	Active	5	3.00	t
111	119807000000000091	Rose	Uwera	Female	2009-10-07	("KG 2 Ave",Kicukiro,Kigali,Rwanda)	(s0091@student.ulk.ac.rw,+250780000091,)	{+250780000091}	\N	2026-06-16 10:07:44.657743	91	ULK/2024/0091	1	2024	3	Active	1	3.10	f
112	119807000000000092	Paul	Habimana	Male	2009-11-13	("KG 3 Ave",Nyarugenge,Kigali,Rwanda)	(s0092@student.ulk.ac.rw,+250780000092,)	{+250780000092}	\N	2026-06-16 10:07:44.657743	92	ULK/2021/0092	1	2021	4	Active	2	3.20	f
113	119807000000000093	Josephine	Nkusi	Female	2009-12-20	("KG 4 Ave",Huye,Kigali,Rwanda)	(s0093@student.ulk.ac.rw,+250780000093,)	{+250780000093}	\N	2026-06-16 10:07:44.657743	93	ULK/2022/0093	1	2022	4	Active	13	3.30	f
114	119807000000000094	Robert	Iradukunda	Male	2010-01-26	("KG 5 Ave",Musanze,Kigali,Rwanda)	(s0094@student.ulk.ac.rw,+250780000094,)	{+250780000094}	\N	2026-06-16 10:07:44.657743	94	ULK/2023/0094	1	2023	4	Active	1	3.40	f
115	119807000000000095	Steve	Mukamana	Male	2010-03-04	("KG 6 Ave",Gasabo,Kigali,Rwanda)	(s0095@student.ulk.ac.rw,+250780000095,)	{+250780000095}	\N	2026-06-16 10:07:44.657743	95	ULK/2024/0095	2	2024	3	Active	11	3.50	f
116	119807000000000096	Christine	Nzabahimana	Female	2010-04-10	("KG 7 Ave",Kicukiro,Kigali,Rwanda)	(s0096@student.ulk.ac.rw,+250780000096,)	{+250780000096}	\N	2026-06-16 10:07:44.657743	96	ULK/2021/0096	2	2021	4	Active	12	3.60	f
117	119807000000000097	Brian	Ndayishimiye	Male	2010-05-17	("KG 8 Ave",Nyarugenge,Kigali,Rwanda)	(s0097@student.ulk.ac.rw,+250780000097,)	{+250780000097}	\N	2026-06-16 10:07:44.657743	97	ULK/2022/0097	3	2022	4	Active	3	3.70	f
118	119807000000000098	Sylvie	Rudasingwa	Female	2010-06-23	("KG 9 Ave",Huye,Kigali,Rwanda)	(s0098@student.ulk.ac.rw,+250780000098,)	{+250780000098}	\N	2026-06-16 10:07:44.657743	98	ULK/2023/0098	4	2023	4	Active	4	3.80	f
119	119807000000000099	Alex	Niyonsaba	Male	2010-07-30	("KG 10 Ave",Musanze,Kigali,Rwanda)	(s0099@student.ulk.ac.rw,+250780000099,)	{+250780000099}	\N	2026-06-16 10:07:44.657743	99	ULK/2024/0099	4	2024	3	Active	14	3.90	f
120	119807000000000100	Jean	Uwimpuhwe	Male	2010-09-05	("KG 11 Ave",Gasabo,Kigali,Rwanda)	(s0100@student.ulk.ac.rw,+250780000100,)	{+250780000100}	\N	2026-06-16 10:07:44.657743	100	ULK/2021/0100	5	2021	4	Graduated	5	2.00	t
\.


--
-- Data for Name: supervision; Type: TABLE DATA; Schema: ulk; Owner: postgres
--

COPY ulk.supervision (supervision_id, project_id, lecturer_id, student_id, role, start_date, end_date, notes) FROM stdin;
1	1	1	1	Supervisee	2023-02-01	\N	\N
2	1	1	2	Supervisee	2023-02-01	\N	\N
3	1	2	3	Supervisee	2023-03-01	\N	\N
4	2	13	4	Supervisee	2023-07-01	\N	\N
5	2	13	5	Supervisee	2023-07-01	\N	\N
6	3	11	9	Supervisee	2024-02-01	\N	\N
7	3	11	10	Supervisee	2024-02-01	\N	\N
8	4	3	21	Supervisee	2022-03-01	\N	\N
9	4	20	22	Supervisee	2022-03-01	\N	\N
10	5	4	31	Supervisee	2023-04-01	\N	\N
11	5	14	32	Supervisee	2023-04-01	\N	\N
12	6	5	41	Supervisee	2024-02-01	\N	\N
13	7	6	51	Supervisee	2022-10-01	\N	\N
14	8	7	61	Supervisee	2023-02-01	\N	\N
15	9	8	71	Supervisee	2023-07-01	\N	\N
16	10	9	81	Supervisee	2024-02-01	\N	\N
17	11	10	91	Supervisee	2022-03-01	\N	\N
18	12	2	6	Supervisee	2024-04-01	\N	\N
19	13	12	11	Supervisee	2023-02-01	\N	\N
20	14	15	42	Supervisee	2024-02-01	\N	\N
21	15	4	33	Supervisee	2023-07-01	\N	\N
\.


--
-- Name: academicevent_event_id_seq; Type: SEQUENCE SET; Schema: ulk; Owner: postgres
--

SELECT pg_catalog.setval('ulk.academicevent_event_id_seq', 15, true);


--
-- Name: academicspace_space_id_seq; Type: SEQUENCE SET; Schema: ulk; Owner: postgres
--

SELECT pg_catalog.setval('ulk.academicspace_space_id_seq', 20, true);


--
-- Name: attendance_attendance_id_seq; Type: SEQUENCE SET; Schema: ulk; Owner: postgres
--

SELECT pg_catalog.setval('ulk.attendance_attendance_id_seq', 16, true);


--
-- Name: classroom_classroom_id_seq; Type: SEQUENCE SET; Schema: ulk; Owner: postgres
--

SELECT pg_catalog.setval('ulk.classroom_classroom_id_seq', 10, true);


--
-- Name: course_course_id_seq; Type: SEQUENCE SET; Schema: ulk; Owner: postgres
--

SELECT pg_catalog.setval('ulk.course_course_id_seq', 30, true);


--
-- Name: courseassignment_assignment_id_seq; Type: SEQUENCE SET; Schema: ulk; Owner: postgres
--

SELECT pg_catalog.setval('ulk.courseassignment_assignment_id_seq', 30, true);


--
-- Name: department_dept_id_seq; Type: SEQUENCE SET; Schema: ulk; Owner: postgres
--

SELECT pg_catalog.setval('ulk.department_dept_id_seq', 10, true);


--
-- Name: enrollment_enrollment_id_seq; Type: SEQUENCE SET; Schema: ulk; Owner: postgres
--

SELECT pg_catalog.setval('ulk.enrollment_enrollment_id_seq', 200, true);


--
-- Name: eventparticipant_participant_id_seq; Type: SEQUENCE SET; Schema: ulk; Owner: postgres
--

SELECT pg_catalog.setval('ulk.eventparticipant_participant_id_seq', 60, true);


--
-- Name: faculty_faculty_id_seq; Type: SEQUENCE SET; Schema: ulk; Owner: postgres
--

SELECT pg_catalog.setval('ulk.faculty_faculty_id_seq', 5, true);


--
-- Name: laboratory_lab_id_seq; Type: SEQUENCE SET; Schema: ulk; Owner: postgres
--

SELECT pg_catalog.setval('ulk.laboratory_lab_id_seq', 5, true);


--
-- Name: lecturer_lecturer_id_seq; Type: SEQUENCE SET; Schema: ulk; Owner: postgres
--

SELECT pg_catalog.setval('ulk.lecturer_lecturer_id_seq', 20, true);


--
-- Name: person_person_id_seq; Type: SEQUENCE SET; Schema: ulk; Owner: postgres
--

SELECT pg_catalog.setval('ulk.person_person_id_seq', 120, true);


--
-- Name: researchproject_project_id_seq; Type: SEQUENCE SET; Schema: ulk; Owner: postgres
--

SELECT pg_catalog.setval('ulk.researchproject_project_id_seq', 15, true);


--
-- Name: resource_resource_id_seq; Type: SEQUENCE SET; Schema: ulk; Owner: postgres
--

SELECT pg_catalog.setval('ulk.resource_resource_id_seq', 30, true);


--
-- Name: schedule_schedule_id_seq; Type: SEQUENCE SET; Schema: ulk; Owner: postgres
--

SELECT pg_catalog.setval('ulk.schedule_schedule_id_seq', 30, true);


--
-- Name: student_student_id_seq; Type: SEQUENCE SET; Schema: ulk; Owner: postgres
--

SELECT pg_catalog.setval('ulk.student_student_id_seq', 100, true);


--
-- Name: supervision_supervision_id_seq; Type: SEQUENCE SET; Schema: ulk; Owner: postgres
--

SELECT pg_catalog.setval('ulk.supervision_supervision_id_seq', 21, true);


--
-- Name: academicevent academicevent_pkey; Type: CONSTRAINT; Schema: ulk; Owner: postgres
--

ALTER TABLE ONLY ulk.academicevent
    ADD CONSTRAINT academicevent_pkey PRIMARY KEY (event_id);


--
-- Name: academicspace academicspace_pkey; Type: CONSTRAINT; Schema: ulk; Owner: postgres
--

ALTER TABLE ONLY ulk.academicspace
    ADD CONSTRAINT academicspace_pkey PRIMARY KEY (space_id);


--
-- Name: academicspace academicspace_space_code_key; Type: CONSTRAINT; Schema: ulk; Owner: postgres
--

ALTER TABLE ONLY ulk.academicspace
    ADD CONSTRAINT academicspace_space_code_key UNIQUE (space_code);


--
-- Name: attendance attendance_pkey; Type: CONSTRAINT; Schema: ulk; Owner: postgres
--

ALTER TABLE ONLY ulk.attendance
    ADD CONSTRAINT attendance_pkey PRIMARY KEY (attendance_id);


--
-- Name: attendance attendance_schedule_id_student_id_session_date_key; Type: CONSTRAINT; Schema: ulk; Owner: postgres
--

ALTER TABLE ONLY ulk.attendance
    ADD CONSTRAINT attendance_schedule_id_student_id_session_date_key UNIQUE (schedule_id, student_id, session_date);


--
-- Name: classroom classroom_pkey; Type: CONSTRAINT; Schema: ulk; Owner: postgres
--

ALTER TABLE ONLY ulk.classroom
    ADD CONSTRAINT classroom_pkey PRIMARY KEY (classroom_id);


--
-- Name: classroom classroom_space_id_key; Type: CONSTRAINT; Schema: ulk; Owner: postgres
--

ALTER TABLE ONLY ulk.classroom
    ADD CONSTRAINT classroom_space_id_key UNIQUE (space_id);


--
-- Name: course course_course_code_key; Type: CONSTRAINT; Schema: ulk; Owner: postgres
--

ALTER TABLE ONLY ulk.course
    ADD CONSTRAINT course_course_code_key UNIQUE (course_code);


--
-- Name: course course_pkey; Type: CONSTRAINT; Schema: ulk; Owner: postgres
--

ALTER TABLE ONLY ulk.course
    ADD CONSTRAINT course_pkey PRIMARY KEY (course_id);


--
-- Name: courseassignment courseassignment_lecturer_id_course_id_academic_year_semest_key; Type: CONSTRAINT; Schema: ulk; Owner: postgres
--

ALTER TABLE ONLY ulk.courseassignment
    ADD CONSTRAINT courseassignment_lecturer_id_course_id_academic_year_semest_key UNIQUE (lecturer_id, course_id, academic_year, semester);


--
-- Name: courseassignment courseassignment_pkey; Type: CONSTRAINT; Schema: ulk; Owner: postgres
--

ALTER TABLE ONLY ulk.courseassignment
    ADD CONSTRAINT courseassignment_pkey PRIMARY KEY (assignment_id);


--
-- Name: department department_dept_code_key; Type: CONSTRAINT; Schema: ulk; Owner: postgres
--

ALTER TABLE ONLY ulk.department
    ADD CONSTRAINT department_dept_code_key UNIQUE (dept_code);


--
-- Name: department department_dept_name_faculty_id_key; Type: CONSTRAINT; Schema: ulk; Owner: postgres
--

ALTER TABLE ONLY ulk.department
    ADD CONSTRAINT department_dept_name_faculty_id_key UNIQUE (dept_name, faculty_id);


--
-- Name: department department_pkey; Type: CONSTRAINT; Schema: ulk; Owner: postgres
--

ALTER TABLE ONLY ulk.department
    ADD CONSTRAINT department_pkey PRIMARY KEY (dept_id);


--
-- Name: enrollment enrollment_pkey; Type: CONSTRAINT; Schema: ulk; Owner: postgres
--

ALTER TABLE ONLY ulk.enrollment
    ADD CONSTRAINT enrollment_pkey PRIMARY KEY (enrollment_id);


--
-- Name: enrollment enrollment_student_id_course_id_academic_year_semester_key; Type: CONSTRAINT; Schema: ulk; Owner: postgres
--

ALTER TABLE ONLY ulk.enrollment
    ADD CONSTRAINT enrollment_student_id_course_id_academic_year_semester_key UNIQUE (student_id, course_id, academic_year, semester);


--
-- Name: eventparticipant eventparticipant_event_id_lecturer_id_key; Type: CONSTRAINT; Schema: ulk; Owner: postgres
--

ALTER TABLE ONLY ulk.eventparticipant
    ADD CONSTRAINT eventparticipant_event_id_lecturer_id_key UNIQUE (event_id, lecturer_id);


--
-- Name: eventparticipant eventparticipant_event_id_student_id_key; Type: CONSTRAINT; Schema: ulk; Owner: postgres
--

ALTER TABLE ONLY ulk.eventparticipant
    ADD CONSTRAINT eventparticipant_event_id_student_id_key UNIQUE (event_id, student_id);


--
-- Name: eventparticipant eventparticipant_pkey; Type: CONSTRAINT; Schema: ulk; Owner: postgres
--

ALTER TABLE ONLY ulk.eventparticipant
    ADD CONSTRAINT eventparticipant_pkey PRIMARY KEY (participant_id);


--
-- Name: faculty faculty_faculty_code_key; Type: CONSTRAINT; Schema: ulk; Owner: postgres
--

ALTER TABLE ONLY ulk.faculty
    ADD CONSTRAINT faculty_faculty_code_key UNIQUE (faculty_code);


--
-- Name: faculty faculty_faculty_name_key; Type: CONSTRAINT; Schema: ulk; Owner: postgres
--

ALTER TABLE ONLY ulk.faculty
    ADD CONSTRAINT faculty_faculty_name_key UNIQUE (faculty_name);


--
-- Name: faculty faculty_pkey; Type: CONSTRAINT; Schema: ulk; Owner: postgres
--

ALTER TABLE ONLY ulk.faculty
    ADD CONSTRAINT faculty_pkey PRIMARY KEY (faculty_id);


--
-- Name: laboratory laboratory_pkey; Type: CONSTRAINT; Schema: ulk; Owner: postgres
--

ALTER TABLE ONLY ulk.laboratory
    ADD CONSTRAINT laboratory_pkey PRIMARY KEY (lab_id);


--
-- Name: laboratory laboratory_space_id_key; Type: CONSTRAINT; Schema: ulk; Owner: postgres
--

ALTER TABLE ONLY ulk.laboratory
    ADD CONSTRAINT laboratory_space_id_key UNIQUE (space_id);


--
-- Name: lecturer lecturer_pkey; Type: CONSTRAINT; Schema: ulk; Owner: postgres
--

ALTER TABLE ONLY ulk.lecturer
    ADD CONSTRAINT lecturer_pkey PRIMARY KEY (lecturer_id);


--
-- Name: lecturer lecturer_staff_number_key; Type: CONSTRAINT; Schema: ulk; Owner: postgres
--

ALTER TABLE ONLY ulk.lecturer
    ADD CONSTRAINT lecturer_staff_number_key UNIQUE (staff_number);


--
-- Name: person person_national_id_key; Type: CONSTRAINT; Schema: ulk; Owner: postgres
--

ALTER TABLE ONLY ulk.person
    ADD CONSTRAINT person_national_id_key UNIQUE (national_id);


--
-- Name: person person_pkey; Type: CONSTRAINT; Schema: ulk; Owner: postgres
--

ALTER TABLE ONLY ulk.person
    ADD CONSTRAINT person_pkey PRIMARY KEY (person_id);


--
-- Name: researchproject researchproject_pkey; Type: CONSTRAINT; Schema: ulk; Owner: postgres
--

ALTER TABLE ONLY ulk.researchproject
    ADD CONSTRAINT researchproject_pkey PRIMARY KEY (project_id);


--
-- Name: resource resource_pkey; Type: CONSTRAINT; Schema: ulk; Owner: postgres
--

ALTER TABLE ONLY ulk.resource
    ADD CONSTRAINT resource_pkey PRIMARY KEY (resource_id);


--
-- Name: resource resource_serial_number_key; Type: CONSTRAINT; Schema: ulk; Owner: postgres
--

ALTER TABLE ONLY ulk.resource
    ADD CONSTRAINT resource_serial_number_key UNIQUE (serial_number);


--
-- Name: schedule schedule_pkey; Type: CONSTRAINT; Schema: ulk; Owner: postgres
--

ALTER TABLE ONLY ulk.schedule
    ADD CONSTRAINT schedule_pkey PRIMARY KEY (schedule_id);


--
-- Name: schedule schedule_space_id_day_of_week_start_time_academic_year_seme_key; Type: CONSTRAINT; Schema: ulk; Owner: postgres
--

ALTER TABLE ONLY ulk.schedule
    ADD CONSTRAINT schedule_space_id_day_of_week_start_time_academic_year_seme_key UNIQUE (space_id, day_of_week, start_time, academic_year, semester);


--
-- Name: student student_pkey; Type: CONSTRAINT; Schema: ulk; Owner: postgres
--

ALTER TABLE ONLY ulk.student
    ADD CONSTRAINT student_pkey PRIMARY KEY (student_id);


--
-- Name: student student_registration_number_key; Type: CONSTRAINT; Schema: ulk; Owner: postgres
--

ALTER TABLE ONLY ulk.student
    ADD CONSTRAINT student_registration_number_key UNIQUE (registration_number);


--
-- Name: supervision supervision_pkey; Type: CONSTRAINT; Schema: ulk; Owner: postgres
--

ALTER TABLE ONLY ulk.supervision
    ADD CONSTRAINT supervision_pkey PRIMARY KEY (supervision_id);


--
-- Name: supervision supervision_project_id_student_id_key; Type: CONSTRAINT; Schema: ulk; Owner: postgres
--

ALTER TABLE ONLY ulk.supervision
    ADD CONSTRAINT supervision_project_id_student_id_key UNIQUE (project_id, student_id);


--
-- Name: idx_attendance_date; Type: INDEX; Schema: ulk; Owner: postgres
--

CREATE INDEX idx_attendance_date ON ulk.attendance USING btree (session_date);


--
-- Name: idx_attendance_student; Type: INDEX; Schema: ulk; Owner: postgres
--

CREATE INDEX idx_attendance_student ON ulk.attendance USING btree (student_id);


--
-- Name: idx_course_dept; Type: INDEX; Schema: ulk; Owner: postgres
--

CREATE INDEX idx_course_dept ON ulk.course USING btree (dept_id);


--
-- Name: idx_enrollment_course; Type: INDEX; Schema: ulk; Owner: postgres
--

CREATE INDEX idx_enrollment_course ON ulk.enrollment USING btree (course_id);


--
-- Name: idx_enrollment_student; Type: INDEX; Schema: ulk; Owner: postgres
--

CREATE INDEX idx_enrollment_student ON ulk.enrollment USING btree (student_id);


--
-- Name: idx_enrollment_year; Type: INDEX; Schema: ulk; Owner: postgres
--

CREATE INDEX idx_enrollment_year ON ulk.enrollment USING btree (academic_year);


--
-- Name: idx_event_date; Type: INDEX; Schema: ulk; Owner: postgres
--

CREATE INDEX idx_event_date ON ulk.academicevent USING btree (event_date);


--
-- Name: idx_event_type; Type: INDEX; Schema: ulk; Owner: postgres
--

CREATE INDEX idx_event_type ON ulk.academicevent USING btree (event_type);


--
-- Name: idx_lecturer_dept; Type: INDEX; Schema: ulk; Owner: postgres
--

CREATE INDEX idx_lecturer_dept ON ulk.lecturer USING btree (dept_id);


--
-- Name: idx_lecturer_pub_gin; Type: INDEX; Schema: ulk; Owner: postgres
--

CREATE INDEX idx_lecturer_pub_gin ON ulk.lecturer USING gin (publications_meta);


--
-- Name: idx_project_meta_gin; Type: INDEX; Schema: ulk; Owner: postgres
--

CREATE INDEX idx_project_meta_gin ON ulk.researchproject USING gin (metadata);


--
-- Name: idx_resource_dept; Type: INDEX; Schema: ulk; Owner: postgres
--

CREATE INDEX idx_resource_dept ON ulk.resource USING btree (dept_id);


--
-- Name: idx_resource_meta_gin; Type: INDEX; Schema: ulk; Owner: postgres
--

CREATE INDEX idx_resource_meta_gin ON ulk.resource USING gin (metadata);


--
-- Name: idx_schedule_course; Type: INDEX; Schema: ulk; Owner: postgres
--

CREATE INDEX idx_schedule_course ON ulk.schedule USING btree (course_id);


--
-- Name: idx_student_dept; Type: INDEX; Schema: ulk; Owner: postgres
--

CREATE INDEX idx_student_dept ON ulk.student USING btree (dept_id);


--
-- Name: idx_student_status; Type: INDEX; Schema: ulk; Owner: postgres
--

CREATE INDEX idx_student_status ON ulk.student USING btree (status);


--
-- Name: idx_supervision_proj; Type: INDEX; Schema: ulk; Owner: postgres
--

CREATE INDEX idx_supervision_proj ON ulk.supervision USING btree (project_id);


--
-- Name: academicevent academicevent_dept_id_fkey; Type: FK CONSTRAINT; Schema: ulk; Owner: postgres
--

ALTER TABLE ONLY ulk.academicevent
    ADD CONSTRAINT academicevent_dept_id_fkey FOREIGN KEY (dept_id) REFERENCES ulk.department(dept_id);


--
-- Name: academicevent academicevent_organizer_id_fkey; Type: FK CONSTRAINT; Schema: ulk; Owner: postgres
--

ALTER TABLE ONLY ulk.academicevent
    ADD CONSTRAINT academicevent_organizer_id_fkey FOREIGN KEY (organizer_id) REFERENCES ulk.lecturer(lecturer_id);


--
-- Name: academicevent academicevent_space_id_fkey; Type: FK CONSTRAINT; Schema: ulk; Owner: postgres
--

ALTER TABLE ONLY ulk.academicevent
    ADD CONSTRAINT academicevent_space_id_fkey FOREIGN KEY (space_id) REFERENCES ulk.academicspace(space_id);


--
-- Name: academicspace academicspace_dept_id_fkey; Type: FK CONSTRAINT; Schema: ulk; Owner: postgres
--

ALTER TABLE ONLY ulk.academicspace
    ADD CONSTRAINT academicspace_dept_id_fkey FOREIGN KEY (dept_id) REFERENCES ulk.department(dept_id);


--
-- Name: attendance attendance_schedule_id_fkey; Type: FK CONSTRAINT; Schema: ulk; Owner: postgres
--

ALTER TABLE ONLY ulk.attendance
    ADD CONSTRAINT attendance_schedule_id_fkey FOREIGN KEY (schedule_id) REFERENCES ulk.schedule(schedule_id);


--
-- Name: attendance attendance_student_id_fkey; Type: FK CONSTRAINT; Schema: ulk; Owner: postgres
--

ALTER TABLE ONLY ulk.attendance
    ADD CONSTRAINT attendance_student_id_fkey FOREIGN KEY (student_id) REFERENCES ulk.student(student_id);


--
-- Name: classroom classroom_space_id_fkey; Type: FK CONSTRAINT; Schema: ulk; Owner: postgres
--

ALTER TABLE ONLY ulk.classroom
    ADD CONSTRAINT classroom_space_id_fkey FOREIGN KEY (space_id) REFERENCES ulk.academicspace(space_id);


--
-- Name: course course_dept_id_fkey; Type: FK CONSTRAINT; Schema: ulk; Owner: postgres
--

ALTER TABLE ONLY ulk.course
    ADD CONSTRAINT course_dept_id_fkey FOREIGN KEY (dept_id) REFERENCES ulk.department(dept_id);


--
-- Name: courseassignment courseassignment_course_id_fkey; Type: FK CONSTRAINT; Schema: ulk; Owner: postgres
--

ALTER TABLE ONLY ulk.courseassignment
    ADD CONSTRAINT courseassignment_course_id_fkey FOREIGN KEY (course_id) REFERENCES ulk.course(course_id);


--
-- Name: courseassignment courseassignment_lecturer_id_fkey; Type: FK CONSTRAINT; Schema: ulk; Owner: postgres
--

ALTER TABLE ONLY ulk.courseassignment
    ADD CONSTRAINT courseassignment_lecturer_id_fkey FOREIGN KEY (lecturer_id) REFERENCES ulk.lecturer(lecturer_id);


--
-- Name: department department_faculty_id_fkey; Type: FK CONSTRAINT; Schema: ulk; Owner: postgres
--

ALTER TABLE ONLY ulk.department
    ADD CONSTRAINT department_faculty_id_fkey FOREIGN KEY (faculty_id) REFERENCES ulk.faculty(faculty_id);


--
-- Name: enrollment enrollment_course_id_fkey; Type: FK CONSTRAINT; Schema: ulk; Owner: postgres
--

ALTER TABLE ONLY ulk.enrollment
    ADD CONSTRAINT enrollment_course_id_fkey FOREIGN KEY (course_id) REFERENCES ulk.course(course_id);


--
-- Name: enrollment enrollment_student_id_fkey; Type: FK CONSTRAINT; Schema: ulk; Owner: postgres
--

ALTER TABLE ONLY ulk.enrollment
    ADD CONSTRAINT enrollment_student_id_fkey FOREIGN KEY (student_id) REFERENCES ulk.student(student_id);


--
-- Name: eventparticipant eventparticipant_event_id_fkey; Type: FK CONSTRAINT; Schema: ulk; Owner: postgres
--

ALTER TABLE ONLY ulk.eventparticipant
    ADD CONSTRAINT eventparticipant_event_id_fkey FOREIGN KEY (event_id) REFERENCES ulk.academicevent(event_id);


--
-- Name: eventparticipant eventparticipant_lecturer_id_fkey; Type: FK CONSTRAINT; Schema: ulk; Owner: postgres
--

ALTER TABLE ONLY ulk.eventparticipant
    ADD CONSTRAINT eventparticipant_lecturer_id_fkey FOREIGN KEY (lecturer_id) REFERENCES ulk.lecturer(lecturer_id);


--
-- Name: eventparticipant eventparticipant_student_id_fkey; Type: FK CONSTRAINT; Schema: ulk; Owner: postgres
--

ALTER TABLE ONLY ulk.eventparticipant
    ADD CONSTRAINT eventparticipant_student_id_fkey FOREIGN KEY (student_id) REFERENCES ulk.student(student_id);


--
-- Name: student fk_student_advisor; Type: FK CONSTRAINT; Schema: ulk; Owner: postgres
--

ALTER TABLE ONLY ulk.student
    ADD CONSTRAINT fk_student_advisor FOREIGN KEY (academic_advisor_id) REFERENCES ulk.lecturer(lecturer_id) ON DELETE SET NULL;


--
-- Name: laboratory laboratory_space_id_fkey; Type: FK CONSTRAINT; Schema: ulk; Owner: postgres
--

ALTER TABLE ONLY ulk.laboratory
    ADD CONSTRAINT laboratory_space_id_fkey FOREIGN KEY (space_id) REFERENCES ulk.academicspace(space_id);


--
-- Name: lecturer lecturer_dept_id_fkey; Type: FK CONSTRAINT; Schema: ulk; Owner: postgres
--

ALTER TABLE ONLY ulk.lecturer
    ADD CONSTRAINT lecturer_dept_id_fkey FOREIGN KEY (dept_id) REFERENCES ulk.department(dept_id);


--
-- Name: researchproject researchproject_dept_id_fkey; Type: FK CONSTRAINT; Schema: ulk; Owner: postgres
--

ALTER TABLE ONLY ulk.researchproject
    ADD CONSTRAINT researchproject_dept_id_fkey FOREIGN KEY (dept_id) REFERENCES ulk.department(dept_id);


--
-- Name: resource resource_dept_id_fkey; Type: FK CONSTRAINT; Schema: ulk; Owner: postgres
--

ALTER TABLE ONLY ulk.resource
    ADD CONSTRAINT resource_dept_id_fkey FOREIGN KEY (dept_id) REFERENCES ulk.department(dept_id);


--
-- Name: resource resource_space_id_fkey; Type: FK CONSTRAINT; Schema: ulk; Owner: postgres
--

ALTER TABLE ONLY ulk.resource
    ADD CONSTRAINT resource_space_id_fkey FOREIGN KEY (space_id) REFERENCES ulk.academicspace(space_id);


--
-- Name: schedule schedule_course_id_fkey; Type: FK CONSTRAINT; Schema: ulk; Owner: postgres
--

ALTER TABLE ONLY ulk.schedule
    ADD CONSTRAINT schedule_course_id_fkey FOREIGN KEY (course_id) REFERENCES ulk.course(course_id);


--
-- Name: schedule schedule_lecturer_id_fkey; Type: FK CONSTRAINT; Schema: ulk; Owner: postgres
--

ALTER TABLE ONLY ulk.schedule
    ADD CONSTRAINT schedule_lecturer_id_fkey FOREIGN KEY (lecturer_id) REFERENCES ulk.lecturer(lecturer_id);


--
-- Name: schedule schedule_space_id_fkey; Type: FK CONSTRAINT; Schema: ulk; Owner: postgres
--

ALTER TABLE ONLY ulk.schedule
    ADD CONSTRAINT schedule_space_id_fkey FOREIGN KEY (space_id) REFERENCES ulk.academicspace(space_id);


--
-- Name: student student_dept_id_fkey; Type: FK CONSTRAINT; Schema: ulk; Owner: postgres
--

ALTER TABLE ONLY ulk.student
    ADD CONSTRAINT student_dept_id_fkey FOREIGN KEY (dept_id) REFERENCES ulk.department(dept_id);


--
-- Name: supervision supervision_lecturer_id_fkey; Type: FK CONSTRAINT; Schema: ulk; Owner: postgres
--

ALTER TABLE ONLY ulk.supervision
    ADD CONSTRAINT supervision_lecturer_id_fkey FOREIGN KEY (lecturer_id) REFERENCES ulk.lecturer(lecturer_id);


--
-- Name: supervision supervision_project_id_fkey; Type: FK CONSTRAINT; Schema: ulk; Owner: postgres
--

ALTER TABLE ONLY ulk.supervision
    ADD CONSTRAINT supervision_project_id_fkey FOREIGN KEY (project_id) REFERENCES ulk.researchproject(project_id);


--
-- Name: supervision supervision_student_id_fkey; Type: FK CONSTRAINT; Schema: ulk; Owner: postgres
--

ALTER TABLE ONLY ulk.supervision
    ADD CONSTRAINT supervision_student_id_fkey FOREIGN KEY (student_id) REFERENCES ulk.student(student_id);


--
-- PostgreSQL database dump complete
--

\unrestrict 43hL1wC9xvJSXTMS06UO07UzU1QufLHOLdhE9BwZPZxe0JhPA8rTS96D00c9E8Z

