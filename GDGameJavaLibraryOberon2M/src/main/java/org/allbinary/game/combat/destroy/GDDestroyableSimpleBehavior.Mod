(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.combat.destroy*)

(*jclass GDDestroyableSimpleBehavior extends DestroyableSimpleBehavior*)
TYPE
  GDDestroyableSimpleBehavior* = POINTER TO GDDestroyableSimpleBehaviorDesc;
  GDDestroyableSimpleBehaviorDesc* = RECORD (DestroyableSimpleBehaviorDesc)
    f90logUtil*: Object;
  END;
VAR
  GDDestroyableSimpleBehavior9090sinit: BOOLEAN;
PROCEDURE GDDestroyableSimpleBehavior9090clinit*();
BEGIN
    IF GDDestroyableSimpleBehavior9090sinit THEN RETURN END;
    GDDestroyableSimpleBehavior9090sinit := TRUE;
    DestroyableSimpleBehavior9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GDDestroyableSimpleBehavior9090clinit;
PROCEDURE GDDestroyableSimpleBehavior9090initFields*(this: GDDestroyableSimpleBehavior);
BEGIN
    this.f90logUtil := LogUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
END GDDestroyableSimpleBehavior9090initFields;
PROCEDURE GDDestroyableSimpleBehavior9090init9019090pO*(this: GDDestroyableSimpleBehavior; l90ownerLayer: Object);
BEGIN
        DestroyableSimpleBehavior9090init9019090hO(this, l90ownerLayer);
        IF jr90exc # NIL THEN RETURN END;
        GDDestroyableSimpleBehavior9090initFields(this);
        IF jr90exc # NIL THEN RETURN END;
END GDDestroyableSimpleBehavior9090init9019090pO;
PROCEDURE GDDestroyableSimpleBehavior9090new9019090pO*(l90ownerLayer: Object): Object;
  VAR this: GDDestroyableSimpleBehavior;
BEGIN
    GDDestroyableSimpleBehavior9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDDestroyableSimpleBehavior9090init9019090pO(this, l90ownerLayer);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDDestroyableSimpleBehavior9090new9019090pO;
PROCEDURE (VAR this: GDDestroyableSimpleBehaviorDesc) m90setDestroyed9019090pZ90rV*(l90destroyed: BOOLEAN);
BEGIN
        GDDestroyableSimpleBehavior9090super90setDestroyed9019090hZ(this.jself, l90destroyed);
        IF jr90exc # NIL THEN RETURN END;
END m90setDestroyed9019090pZ90rV;

