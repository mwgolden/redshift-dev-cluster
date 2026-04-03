CREATE TABLE IF NOT EXISTS tickit.category (
    catid smallint NOT NULL ENCODE raw
    distkey,
    catgroup character varying(10) ENCODE lzo COLLATE case_sensitive,
    catname character varying(10) ENCODE lzo COLLATE case_sensitive,
    catdesc character varying(50) ENCODE lzo COLLATE case_sensitive
) DISTSTYLE KEY
SORTKEY
    (catid);