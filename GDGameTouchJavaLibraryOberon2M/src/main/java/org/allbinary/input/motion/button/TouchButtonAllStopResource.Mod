(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.input.motion.button*)

(*jclass TouchButtonAllStopResource extends Object*)
TYPE
  TouchButtonAllStopResource* = POINTER TO TouchButtonAllStopResourceDesc;
  TouchButtonAllStopResourceDesc* = RECORD (ObjectDesc)
  END;
VAR
  TouchButtonAllStopResource9090sinit: BOOLEAN;
  TouchButtonAllStopResource9090sv90RESOURCE*: Object;
PROCEDURE TouchButtonAllStopResource9090sget90RESOURCE*(): Object; BEGIN TouchButtonAllStopResource9090clinit(); RETURN TouchButtonAllStopResource9090sv90RESOURCE END TouchButtonAllStopResource9090sget90RESOURCE;
PROCEDURE TouchButtonAllStopResource9090sset90RESOURCE*(v: Object): Object; BEGIN TouchButtonAllStopResource9090clinit(); TouchButtonAllStopResource9090sv90RESOURCE := v; RETURN v END TouchButtonAllStopResource9090sset90RESOURCE;
PROCEDURE TouchButtonAllStopResource9090clinit*();
BEGIN
    IF TouchButtonAllStopResource9090sinit THEN RETURN END;
    TouchButtonAllStopResource9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
    TouchButtonAllStopResource9090sv90RESOURCE := jr90str("/touch_button_all_stop_64_by_64.png");
    IF jr90exc # NIL THEN RETURN END;
END TouchButtonAllStopResource9090clinit;
PROCEDURE TouchButtonAllStopResource9090initFields*(this: TouchButtonAllStopResource);
BEGIN
END TouchButtonAllStopResource9090initFields;
PROCEDURE TouchButtonAllStopResource9090init9009090p*(this: TouchButtonAllStopResource);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    TouchButtonAllStopResource9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
END TouchButtonAllStopResource9090init9009090p;
PROCEDURE TouchButtonAllStopResource9090new9009090p*(): Object;
  VAR this: TouchButtonAllStopResource;
BEGIN
    TouchButtonAllStopResource9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    TouchButtonAllStopResource9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END TouchButtonAllStopResource9090new9009090p;

