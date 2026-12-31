(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.layer.behavior*)

(*jclass GDBehavior extends Object*)
TYPE
  GDBehavior* = POINTER TO GDBehaviorDesc;
  GDBehaviorDesc* = RECORD (ObjectDesc)
  END;
VAR
  GDBehavior9090sinit: BOOLEAN;
PROCEDURE GDBehavior9090clinit*();
BEGIN
    IF GDBehavior9090sinit THEN RETURN END;
    GDBehavior9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GDBehavior9090clinit;
PROCEDURE GDBehavior9090initFields*(this: GDBehavior);
BEGIN
END GDBehavior9090initFields;
PROCEDURE GDBehavior9090init9009090p*(this: GDBehavior);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDBehavior9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
END GDBehavior9090init9009090p;
PROCEDURE GDBehavior9090new9009090p*(): Object;
  VAR this: GDBehavior;
BEGIN
    GDBehavior9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDBehavior9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDBehavior9090new9009090p;
(*jparams GDBehavior__m_process_3__pOIO_rZ BasicArrayList,_,Graphics*)
PROCEDURE (VAR this: GDBehaviorDesc) m90process9039090pOIO90rZ*(l90gameLayerList: Object; l90index: INTEGER; l90graphics: Object): BOOLEAN;
BEGIN
        RETURN FALSE;
    RETURN FALSE;
END m90process9039090pOIO90rZ;

