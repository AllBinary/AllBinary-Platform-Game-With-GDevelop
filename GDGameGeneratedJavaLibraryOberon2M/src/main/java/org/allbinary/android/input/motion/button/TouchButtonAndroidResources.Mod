(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.android.input.motion.button*)

(*jclass TouchButtonAndroidResources extends Init*)
TYPE
  TouchButtonAndroidResources* = POINTER TO TouchButtonAndroidResourcesDesc;
  TouchButtonAndroidResourcesDesc* = RECORD (InitDesc)
  END;
VAR
  TouchButtonAndroidResources9090sinit: BOOLEAN;
PROCEDURE TouchButtonAndroidResources9090clinit*();
BEGIN
    IF TouchButtonAndroidResources9090sinit THEN RETURN END;
    TouchButtonAndroidResources9090sinit := TRUE;
    Init9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END TouchButtonAndroidResources9090clinit;
PROCEDURE TouchButtonAndroidResources9090initFields*(this: TouchButtonAndroidResources);
BEGIN
END TouchButtonAndroidResources9090initFields;
PROCEDURE TouchButtonAndroidResources9090init9009090p*(this: TouchButtonAndroidResources);
BEGIN
    Init9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    TouchButtonAndroidResources9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
END TouchButtonAndroidResources9090init9009090p;
PROCEDURE TouchButtonAndroidResources9090new9009090p*(): Object;
  VAR this: TouchButtonAndroidResources;
BEGIN
    TouchButtonAndroidResources9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    TouchButtonAndroidResources9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END TouchButtonAndroidResources9090new9009090p;
PROCEDURE (VAR this: TouchButtonAndroidResourcesDesc) m90init9009090p90rV*();
BEGIN
END m90init9009090p90rV;

