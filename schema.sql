-- ============================================================================
-- 1. REFERENCE TABLES
-- ============================================================================

DROP TABLE IF EXISTS public.genericreference CASCADE;
DROP TABLE IF EXISTS public.app_modules CASCADE;
DROP TABLE IF EXISTS public.role_access CASCADE;
DROP TABLE IF EXISTS public.nationality CASCADE;

CREATE TABLE public.genericreference (
    seqnum BIGSERIAL NOT NULL,
    parent_id INT8 NULL,
    details VARCHAR(255) NOT NULL,
    added_by VARCHAR(100) DEFAULT 'SYSTEM' NULL,
    created_at TIMESTAMPTZ DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT genericreference_pkey PRIMARY KEY (seqnum)
);

CREATE TABLE public.app_modules (
    seqnum BIGSERIAL NOT NULL,
    parent_id INT8 DEFAULT 0 NULL,
    "access" VARCHAR(255) NOT NULL,
    accesstype VARCHAR(50) NOT NULL,
    routepath VARCHAR(255) NOT NULL,
    added_by VARCHAR(100) DEFAULT 'SYSTEM' NULL,
    created_at TIMESTAMPTZ DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT app_modules_pkey PRIMARY KEY (seqnum)
);

CREATE TABLE public.role_access (
    seqnum BIGSERIAL NOT NULL,
    roleid INT8 NOT NULL,
    module_ids TEXT NOT NULL,
    added_by VARCHAR(100) DEFAULT 'SYSTEM' NULL,
    created_at TIMESTAMPTZ DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT role_access_pkey PRIMARY KEY (seqnum),
    CONSTRAINT role_access_roleid_key UNIQUE (roleid)
);

CREATE TABLE public.nationality (
    id BIGSERIAL NOT NULL,
    nationality VARCHAR(100) NOT NULL,
    shortname VARCHAR(20) NULL,
    dateadded TIMESTAMPTZ DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT nationality_pkey PRIMARY KEY (id)
);

-- ============================================================================
-- 2. USER TABLES
-- ============================================================================

DROP TABLE IF EXISTS public.login CASCADE;
DROP TABLE IF EXISTS public.userdetails CASCADE;
DROP TABLE IF EXISTS public.useraddress CASCADE;
DROP TABLE IF EXISTS public.uservalidid CASCADE;

CREATE TABLE public.login (
    id BIGSERIAL NOT NULL,
    userid INT8 NOT NULL,
    email VARCHAR(255) NOT NULL,
    "password" VARCHAR(255) NOT NULL,
    roletypeid INT8 NOT NULL,
    createdat TIMESTAMPTZ DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updatedat TIMESTAMPTZ DEFAULT CURRENT_TIMESTAMP NULL,
    CONSTRAINT login_pkey PRIMARY KEY (id),
    CONSTRAINT login_email_key UNIQUE (email)
);

CREATE TABLE public.userdetails (
    id BIGSERIAL NOT NULL,
    fullname VARCHAR(150) NOT NULL,
    middlename VARCHAR(100) NULL,
    lastname VARCHAR(100) NOT NULL,
    suffix VARCHAR(20) NULL,
    genderid INT8 NULL,
    religionid INT8 NULL,
    nationalityid INT8 NULL,
    createdat TIMESTAMPTZ DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updatedat TIMESTAMPTZ DEFAULT CURRENT_TIMESTAMP NULL,
    CONSTRAINT userdetails_pkey PRIMARY KEY (id)
);

CREATE TABLE public.useraddress (
    id BIGSERIAL NOT NULL,
    userid INT8 NOT NULL,
    housenumber VARCHAR(50) NULL,
    purok VARCHAR(100) NULL,
    barangay VARCHAR(100) NOT NULL,
    municipality VARCHAR(100) NOT NULL,
    province VARCHAR(100) NOT NULL,
    zipcode VARCHAR(20) NULL,
    createdat TIMESTAMPTZ DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updatedat TIMESTAMPTZ DEFAULT CURRENT_TIMESTAMP NULL,
    CONSTRAINT useraddress_pkey PRIMARY KEY (id)
);

CREATE TABLE public.uservalidid (
    id BIGSERIAL NOT NULL,
    userid INT8 NOT NULL,
    valididtypeid INT8 NOT NULL,
    validnumber VARCHAR(100) NOT NULL,
    createdat TIMESTAMPTZ DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updatedat TIMESTAMPTZ DEFAULT CURRENT_TIMESTAMP NULL,
    CONSTRAINT uservalidid_pkey PRIMARY KEY (id)
);

-- ============================================================================
-- 3. ADMIN TABLES
-- ============================================================================

DROP TABLE IF EXISTS public.superadmindetails CASCADE;
DROP TABLE IF EXISTS public.admindetails CASCADE;

CREATE TABLE public.superadmindetails (
    id BIGSERIAL NOT NULL,
    fullname VARCHAR(150) NOT NULL,
    middlename VARCHAR(100) NULL,
    lastname VARCHAR(100) NOT NULL,
    suffix VARCHAR(20) NULL,
    genderid INT8 NULL,
    religionid INT8 NULL,
    nationalityid INT8 NULL,
    createdat TIMESTAMPTZ DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updatedat TIMESTAMPTZ DEFAULT CURRENT_TIMESTAMP NULL,
    CONSTRAINT superadmindetails_pkey PRIMARY KEY (id)
);

CREATE TABLE public.admindetails (
    id BIGSERIAL NOT NULL,
    fullname VARCHAR(150) NOT NULL,
    middlename VARCHAR(100) NULL,
    lastname VARCHAR(100) NOT NULL,
    suffix VARCHAR(20) NULL,
    genderid INT8 NULL,
    religionid INT8 NULL,
    nationalityid INT8 NULL,
    createdat TIMESTAMPTZ DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updatedat TIMESTAMPTZ DEFAULT CURRENT_TIMESTAMP NULL,
    CONSTRAINT admindetails_pkey PRIMARY KEY (id)
);