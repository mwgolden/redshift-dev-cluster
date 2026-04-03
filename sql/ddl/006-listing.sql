CREATE TABLE IF NOT EXISTS tickit.listing (
    listid integer NOT NULL ENCODE az64
    distkey,
    sellerid integer NOT NULL ENCODE az64,
    eventid integer NOT NULL ENCODE az64,
    dateid smallint NOT NULL ENCODE raw,
    numtickets smallint NOT NULL ENCODE az64,
    priceperticket numeric(8, 2) ENCODE az64,
    totalprice numeric(8, 2) ENCODE az64,
    listtime timestamp without time zone ENCODE az64
) DISTSTYLE KEY
SORTKEY
    (dateid);