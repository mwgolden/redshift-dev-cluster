CREATE TABLE IF NOT EXISTS tickit.users (
    userid integer NOT NULL ENCODE raw
    distkey,
    username character(8) ENCODE lzo COLLATE case_sensitive,
    firstname character varying(30) ENCODE lzo COLLATE case_sensitive,
    lastname character varying(30) ENCODE lzo COLLATE case_sensitive,
    city character varying(30) ENCODE lzo COLLATE case_sensitive,
    state character(2) ENCODE lzo COLLATE case_sensitive,
    email character varying(100) ENCODE lzo COLLATE case_sensitive,
    phone character(14) ENCODE lzo COLLATE case_sensitive,
    likesports boolean ENCODE raw,
    liketheatre boolean ENCODE raw,
    likeconcerts boolean ENCODE raw,
    likejazz boolean ENCODE raw,
    likeclassical boolean ENCODE raw,
    likeopera boolean ENCODE raw,
    likerock boolean ENCODE raw,
    likevegas boolean ENCODE raw,
    likebroadway boolean ENCODE raw,
    likemusicals boolean ENCODE raw
) DISTSTYLE KEY
SORTKEY
    (userid);