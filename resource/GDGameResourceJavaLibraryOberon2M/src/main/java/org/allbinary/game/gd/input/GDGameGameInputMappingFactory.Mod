(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.gd.input*)

(*jclass GDGameGameInputMappingFactory extends Object*)
TYPE
  GDGameGameInputMappingFactory* = POINTER TO GDGameGameInputMappingFactoryDesc;
  GDGameGameInputMappingFactoryDesc* = RECORD (ObjectDesc)
    f90gameInputMappingArray*: JObjArray;
  END;
VAR
  GDGameGameInputMappingFactory9090sinit: BOOLEAN;
  GDGameGameInputMappingFactory9090sv90SINGLETON*: Object;
PROCEDURE GDGameGameInputMappingFactory9090sget90SINGLETON*(): Object; BEGIN GDGameGameInputMappingFactory9090clinit(); RETURN GDGameGameInputMappingFactory9090sv90SINGLETON END GDGameGameInputMappingFactory9090sget90SINGLETON;
PROCEDURE GDGameGameInputMappingFactory9090sset90SINGLETON*(v: Object): Object; BEGIN GDGameGameInputMappingFactory9090clinit(); GDGameGameInputMappingFactory9090sv90SINGLETON := v; RETURN v END GDGameGameInputMappingFactory9090sset90SINGLETON;
PROCEDURE GDGameGameInputMappingFactory9090clinit*();
BEGIN
    IF GDGameGameInputMappingFactory9090sinit THEN RETURN END;
    GDGameGameInputMappingFactory9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
    GDGameGameInputMappingFactory9090sv90SINGLETON := GDGameGameInputMappingFactory9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
END GDGameGameInputMappingFactory9090clinit;
PROCEDURE GDGameGameInputMappingFactory9090initFields*(this: GDGameGameInputMappingFactory);
BEGIN
    this.f90gameInputMappingArray := jr90newObjArray(7);
    IF jr90exc # NIL THEN RETURN END;
END GDGameGameInputMappingFactory9090initFields;
PROCEDURE GDGameGameInputMappingFactory9090s90getInstance9009090p*(): Object;
BEGIN
    GDGameGameInputMappingFactory9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
        RETURN GDGameGameInputMappingFactory9090sget90SINGLETON();
    RETURN NIL;
END GDGameGameInputMappingFactory9090s90getInstance9009090p;
PROCEDURE GDGameGameInputMappingFactory9090init9009090p*(this: GDGameGameInputMappingFactory);
  VAR
    l90gameKeyFactory: Object;
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDGameGameInputMappingFactory9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
        l90gameKeyFactory := GameKeyFactory9090s90getInstance9009090h();
        IF jr90exc # NIL THEN RETURN END;
        this.f90gameInputMappingArray.a[0] := GameInputMapping9090new9029090hTO(jr90str("Fire"), jgetf90KEY90NUM19090cGameKeyFactory(l90gameKeyFactory));
        IF jr90exc # NIL THEN RETURN END;
        this.f90gameInputMappingArray.a[1] := GameInputMapping9090new9029090hTO(jr90str("Up"), jgetf90UP9090cGameKeyFactory(l90gameKeyFactory));
        IF jr90exc # NIL THEN RETURN END;
        this.f90gameInputMappingArray.a[2] := GameInputMapping9090new9029090hTO(jr90str("Left"), jgetf90LEFT9090cGameKeyFactory(l90gameKeyFactory));
        IF jr90exc # NIL THEN RETURN END;
        this.f90gameInputMappingArray.a[3] := GameInputMapping9090new9029090hTO(jr90str("Right"), jgetf90RIGHT9090cGameKeyFactory(l90gameKeyFactory));
        IF jr90exc # NIL THEN RETURN END;
        this.f90gameInputMappingArray.a[4] := GameInputMapping9090new9029090hTO(jr90str("Down"), jgetf90DOWN9090cGameKeyFactory(l90gameKeyFactory));
        IF jr90exc # NIL THEN RETURN END;
        this.f90gameInputMappingArray.a[5] := GameInputMapping9090new9029090hTO(jr90str("Zoom Out"), jgetf90KEY90NUM39090cGameKeyFactory(l90gameKeyFactory));
        IF jr90exc # NIL THEN RETURN END;
        this.f90gameInputMappingArray.a[6] := GameInputMapping9090new9029090hTO(jr90str("Zoom In"), jgetf90KEY90NUM09090cGameKeyFactory(l90gameKeyFactory));
        IF jr90exc # NIL THEN RETURN END;
END GDGameGameInputMappingFactory9090init9009090p;
PROCEDURE GDGameGameInputMappingFactory9090new9009090p*(): Object;
  VAR this: GDGameGameInputMappingFactory;
BEGIN
    GDGameGameInputMappingFactory9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDGameGameInputMappingFactory9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDGameGameInputMappingFactory9090new9009090p;
PROCEDURE (VAR this: GDGameGameInputMappingFactoryDesc) m90get9009090p90rAO*(): JObjArray;
BEGIN
        RETURN this.f90gameInputMappingArray;
    RETURN NIL;
END m90get9009090p90rAO;

