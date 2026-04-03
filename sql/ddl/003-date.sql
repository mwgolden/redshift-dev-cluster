CREATE TABLE IF NOT EXISTS tickit.date (
    dateid smallint NOT NULL ENCODE raw
    distkey,
    caldate date NOT NULL ENCODE az64,
    day character(3) NOT NULL ENCODE lzo COLLATE case_sensitive,
    week smallint NOT NULL ENCODE az64,
    month character(5) NOT NULL ENCODE lzo COLLATE case_sensitive,
    qtr character(5) NOT NULL ENCODE lzo COLLATE case_sensitive,
    year smallint NOT NULL ENCODE az64,
    holiday boolean DEFAULT false ENCODE raw
) DISTSTYLE KEY
SORTKEY
    (dateid);