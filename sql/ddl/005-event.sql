CREATE TABLE IF NOT EXISTS tickit.event (
    eventid integer NOT NULL ENCODE az64
    distkey,
    venueid smallint NOT NULL ENCODE az64,
    catid smallint NOT NULL ENCODE az64,
    dateid smallint NOT NULL ENCODE raw,
    eventname character varying(200) ENCODE lzo COLLATE case_sensitive,
    starttime timestamp without time zone ENCODE az64
) DISTSTYLE KEY
SORTKEY
    (dateid);