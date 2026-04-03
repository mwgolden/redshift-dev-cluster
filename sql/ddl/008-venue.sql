CREATE TABLE IF NOT EXISTS tickit.venue (
    venueid smallint NOT NULL ENCODE raw
    distkey,
    venuename character varying(100) ENCODE lzo COLLATE case_sensitive,
    venuecity character varying(30) ENCODE lzo COLLATE case_sensitive,
    venuestate character(2) ENCODE lzo COLLATE case_sensitive,
    venueseats integer ENCODE az64
) DISTSTYLE KEY
SORTKEY
    (venueid);