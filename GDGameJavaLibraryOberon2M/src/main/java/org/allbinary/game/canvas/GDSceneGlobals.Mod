(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.canvas*)

(*jclass GDSceneGlobals extends Object*)
TYPE
  GDSceneGlobals* = POINTER TO GDSceneGlobalsDesc;
  GDSceneGlobalsDesc* = RECORD (ObjectDesc)
    f90instructions*: Object;
    f90anyKeyProcessorArray*: JObjArray;
    f90inputProcessorArray*: JObjArray;
    f90unmappedInputProcessorArray*: JObjArray;
  END;
VAR
  GDSceneGlobals9090sinit: BOOLEAN;
  GDSceneGlobals9090sv90ACTIVE*: Object;
PROCEDURE GDSceneGlobals9090sget90ACTIVE*(): Object; BEGIN GDSceneGlobals9090clinit(); RETURN GDSceneGlobals9090sv90ACTIVE END GDSceneGlobals9090sget90ACTIVE;
PROCEDURE GDSceneGlobals9090sset90ACTIVE*(v: Object): Object; BEGIN GDSceneGlobals9090clinit(); GDSceneGlobals9090sv90ACTIVE := v; RETURN v END GDSceneGlobals9090sset90ACTIVE;
PROCEDURE GDSceneGlobals9090clinit*();
BEGIN
    IF GDSceneGlobals9090sinit THEN RETURN END;
    GDSceneGlobals9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
    GDSceneGlobals9090sv90ACTIVE := ThreadLocal9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
END GDSceneGlobals9090clinit;
PROCEDURE GDSceneGlobals9090initFields*(this: GDSceneGlobals);
BEGIN
    this.f90instructions := GDInstructionState9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90anyKeyProcessorArray := jr90newObjArray(1);
    IF jr90exc # NIL THEN RETURN END;
    this.f90inputProcessorArray := jr90newObjArray(jgetf90MAX9090cInputFactory(InputFactory9090s90getInstance9009090h()));
    IF jr90exc # NIL THEN RETURN END;
    this.f90unmappedInputProcessorArray := jr90newObjArray(jgetf90MAX9090cInputFactory(InputFactory9090s90getInstance9009090h()));
    IF jr90exc # NIL THEN RETURN END;
END GDSceneGlobals9090initFields;
PROCEDURE GDSceneGlobals9090init9009090p*(this: GDSceneGlobals);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDSceneGlobals9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
END GDSceneGlobals9090init9009090p;
PROCEDURE GDSceneGlobals9090new9009090p*(): Object;
  VAR this: GDSceneGlobals;
BEGIN
    GDSceneGlobals9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDSceneGlobals9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDSceneGlobals9090new9009090p;
PROCEDURE GDSceneGlobals9090s90hasCurrent9009090p*(): BOOLEAN;
BEGIN
    GDSceneGlobals9090clinit();
    IF jr90exc # NIL THEN RETURN FALSE END;
        RETURN (jm90get9009090h9090cThreadLocal(GDSceneGlobals9090sget90ACTIVE()) # NIL);
    RETURN FALSE;
END GDSceneGlobals9090s90hasCurrent9009090p;
PROCEDURE (VAR this: GDSceneGlobalsDesc) m90deactivate9009090p90rV*();
BEGIN
        IF (jm90get9009090h9090cThreadLocal(GDSceneGlobals9090sget90ACTIVE()) = this.jself) THEN
            jm90remove9009090h9090cThreadLocal(GDSceneGlobals9090sget90ACTIVE());
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90deactivate9009090p90rV;
PROCEDURE GDSceneGlobals9090s90current9009090p*(): Object;
  VAR
    l90globals: Object;
BEGIN
    GDSceneGlobals9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
        l90globals := jm90get9009090h9090cThreadLocal(GDSceneGlobals9090sget90ACTIVE());
        IF jr90exc # NIL THEN RETURN NIL END;
        IF (l90globals = NIL) THEN
            jr90throw(IllegalStateException9090new9019090hT(jr90str("No active GDevelop scene")));
            IF jr90exc # NIL THEN RETURN NIL END;
        END;
        IF jr90exc # NIL THEN RETURN NIL END;
        RETURN l90globals;
    RETURN NIL;
END GDSceneGlobals9090s90current9009090p;
PROCEDURE (VAR this: GDSceneGlobalsDesc) m90activate9009090p90rV*();
BEGIN
        jm90set9019090hO9090cThreadLocal(GDSceneGlobals9090sget90ACTIVE(), this.jself);
        IF jr90exc # NIL THEN RETURN END;
END m90activate9009090p90rV;

(*jclass VariablePoint extends Object*)
(*jouter VariablePoint GDSceneGlobals static*)
TYPE
  VariablePoint* = POINTER TO VariablePointDesc;
  VariablePointDesc* = RECORD (ObjectDesc)
    f90X*: LONGREAL;
    f90Y*: LONGREAL;
  END;
VAR
  VariablePoint9090sinit: BOOLEAN;
PROCEDURE VariablePoint9090clinit*();
BEGIN
    IF VariablePoint9090sinit THEN RETURN END;
    VariablePoint9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END VariablePoint9090clinit;
PROCEDURE VariablePoint9090initFields*(this: VariablePoint);
BEGIN
END VariablePoint9090initFields;
PROCEDURE VariablePoint9090init9029090pDD*(this: VariablePoint; l90x: LONGREAL; l90y: LONGREAL);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    VariablePoint9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
            this.f90X := l90x;
            this.f90Y := l90y;
END VariablePoint9090init9029090pDD;
PROCEDURE VariablePoint9090new9029090pDD*(l90x: LONGREAL; l90y: LONGREAL): Object;
  VAR this: VariablePoint;
BEGIN
    VariablePoint9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    VariablePoint9090init9029090pDD(this, l90x, l90y);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END VariablePoint9090new9029090pDD;

