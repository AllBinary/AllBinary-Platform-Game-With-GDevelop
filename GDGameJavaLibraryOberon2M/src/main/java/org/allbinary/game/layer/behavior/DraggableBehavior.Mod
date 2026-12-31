(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.layer.behavior*)

(*jclass DraggableBehavior extends GDBehavior*)
TYPE
  DraggableBehavior* = POINTER TO DraggableBehaviorDesc;
  DraggableBehaviorDesc* = RECORD (GDBehaviorDesc)
  END;
VAR
  DraggableBehavior9090sinit: BOOLEAN;
  DraggableBehavior9090sv90instance*: Object;
PROCEDURE DraggableBehavior9090sget90instance*(): Object; BEGIN DraggableBehavior9090clinit(); RETURN DraggableBehavior9090sv90instance END DraggableBehavior9090sget90instance;
PROCEDURE DraggableBehavior9090sset90instance*(v: Object): Object; BEGIN DraggableBehavior9090clinit(); DraggableBehavior9090sv90instance := v; RETURN v END DraggableBehavior9090sset90instance;
PROCEDURE DraggableBehavior9090clinit*();
BEGIN
    IF DraggableBehavior9090sinit THEN RETURN END;
    DraggableBehavior9090sinit := TRUE;
    GDBehavior9090clinit();
    IF jr90exc # NIL THEN RETURN END;
    DraggableBehavior9090sv90instance := DraggableBehavior9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
END DraggableBehavior9090clinit;
PROCEDURE DraggableBehavior9090initFields*(this: DraggableBehavior);
BEGIN
END DraggableBehavior9090initFields;
PROCEDURE DraggableBehavior9090s90getInstance9009090p*(): Object;
BEGIN
    DraggableBehavior9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
        RETURN DraggableBehavior9090sget90instance();
    RETURN NIL;
END DraggableBehavior9090s90getInstance9009090p;
PROCEDURE DraggableBehavior9090init9009090p*(this: DraggableBehavior);
BEGIN
    GDBehavior9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    DraggableBehavior9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
END DraggableBehavior9090init9009090p;
PROCEDURE DraggableBehavior9090new9009090p*(): Object;
  VAR this: DraggableBehavior;
BEGIN
    DraggableBehavior9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    DraggableBehavior9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END DraggableBehavior9090new9009090p;
(*jparams DraggableBehavior__m_process_3__pOIO_rZ BasicArrayList,_,Graphics*)
PROCEDURE (VAR this: DraggableBehaviorDesc) m90process9039090pOIO90rZ*(l90gameLayerList: Object; l90index: INTEGER; l90graphics: Object): BOOLEAN;
BEGIN
        RETURN FALSE;
    RETURN FALSE;
END m90process9039090pOIO90rZ;

