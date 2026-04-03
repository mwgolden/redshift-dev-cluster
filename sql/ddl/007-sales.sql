CREATE TABLE IF NOT EXISTS tickit.sales (
    salesid integer NOT NULL ENCODE az64,
    listid integer NOT NULL ENCODE az64
    distkey,
    sellerid integer NOT NULL ENCODE az64,
    buyerid integer NOT NULL ENCODE az64,
    eventid integer NOT NULL ENCODE az64,
    dateid smallint NOT NULL ENCODE raw,
    qtysold smallint NOT NULL ENCODE az64,
    pricepaid numeric(8, 2) ENCODE az64,
    commission numeric(8, 2) ENCODE az64,
    saletime timestamp without time zone ENCODE az64
) DISTSTYLE KEY
SORTKEY
    (dateid);