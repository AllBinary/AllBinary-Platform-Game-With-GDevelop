(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.gdevelop.project*)

(*jclass GDProjectBehaviorsSharedData extends Object*)
TYPE
  GDProjectBehaviorsSharedData* = POINTER TO GDProjectBehaviorsSharedDataDesc;
  GDProjectBehaviorsSharedDataDesc* = RECORD (ObjectDesc)
    f90type*: Object;
  END;
VAR
  GDProjectBehaviorsSharedData9090sinit: BOOLEAN;
  GDProjectBehaviorsSharedData9090sv90NULL90GDBEHAVIORSHAREDDATA*: Object;
PROCEDURE GDProjectBehaviorsSharedData9090sget90NULL90GDBEHAVIORSHAREDDATA*(): Object; BEGIN GDProjectBehaviorsSharedData9090clinit(); RETURN GDProjectBehaviorsSharedData9090sv90NULL90GDBEHAVIORSHAREDDATA END GDProjectBehaviorsSharedData9090sget90NULL90GDBEHAVIORSHAREDDATA;
PROCEDURE GDProjectBehaviorsSharedData9090sset90NULL90GDBEHAVIORSHAREDDATA*(v: Object): Object; BEGIN GDProjectBehaviorsSharedData9090clinit(); GDProjectBehaviorsSharedData9090sv90NULL90GDBEHAVIORSHAREDDATA := v; RETURN v END GDProjectBehaviorsSharedData9090sset90NULL90GDBEHAVIORSHAREDDATA;
PROCEDURE GDProjectBehaviorsSharedData9090clinit*();
BEGIN
    IF GDProjectBehaviorsSharedData9090sinit THEN RETURN END;
    GDProjectBehaviorsSharedData9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
    GDProjectBehaviorsSharedData9090sv90NULL90GDBEHAVIORSHAREDDATA := GDProjectBehaviorsSharedData9090new9019090hT(jgetf90NULL90STRING9090cStringUtil(StringUtil9090s90getInstance9009090h()));
    IF jr90exc # NIL THEN RETURN END;
END GDProjectBehaviorsSharedData9090clinit;
PROCEDURE GDProjectBehaviorsSharedData9090initFields*(this: GDProjectBehaviorsSharedData);
BEGIN
END GDProjectBehaviorsSharedData9090initFields;
PROCEDURE GDProjectBehaviorsSharedData9090init9019090pT*(this: GDProjectBehaviorsSharedData; l90type: Object);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDProjectBehaviorsSharedData9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
        this.f90type := l90type;
END GDProjectBehaviorsSharedData9090init9019090pT;
PROCEDURE GDProjectBehaviorsSharedData9090new9019090pT*(l90type: Object): Object;
  VAR this: GDProjectBehaviorsSharedData;
BEGIN
    GDProjectBehaviorsSharedData9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDProjectBehaviorsSharedData9090init9019090pT(this, l90type);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDProjectBehaviorsSharedData9090new9019090pT;

