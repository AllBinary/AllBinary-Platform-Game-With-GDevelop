(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.input.motion.button*)

(*jclass GDGameTouchButtonsBuilder extends BaseTouchInput*)
TYPE
  GDGameTouchButtonsBuilder* = POINTER TO GDGameTouchButtonsBuilderDesc;
  GDGameTouchButtonsBuilderDesc* = RECORD (BaseTouchInputDesc)
    f90logUtil*: Object;
  END;
VAR
  GDGameTouchButtonsBuilder9090sinit: BOOLEAN;
  GDGameTouchButtonsBuilder9090sv90instance*: Object;
PROCEDURE GDGameTouchButtonsBuilder9090sget90instance*(): Object; BEGIN GDGameTouchButtonsBuilder9090clinit(); RETURN GDGameTouchButtonsBuilder9090sv90instance END GDGameTouchButtonsBuilder9090sget90instance;
PROCEDURE GDGameTouchButtonsBuilder9090sset90instance*(v: Object): Object; BEGIN GDGameTouchButtonsBuilder9090clinit(); GDGameTouchButtonsBuilder9090sv90instance := v; RETURN v END GDGameTouchButtonsBuilder9090sset90instance;
PROCEDURE GDGameTouchButtonsBuilder9090clinit*();
BEGIN
    IF GDGameTouchButtonsBuilder9090sinit THEN RETURN END;
    GDGameTouchButtonsBuilder9090sinit := TRUE;
    BaseTouchInput9090clinit();
    IF jr90exc # NIL THEN RETURN END;
    GDGameTouchButtonsBuilder9090sv90instance := GDGameTouchButtonsBuilder9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
END GDGameTouchButtonsBuilder9090clinit;
PROCEDURE GDGameTouchButtonsBuilder9090initFields*(this: GDGameTouchButtonsBuilder);
BEGIN
    this.f90logUtil := LogUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
END GDGameTouchButtonsBuilder9090initFields;
PROCEDURE GDGameTouchButtonsBuilder9090init9009090p*(this: GDGameTouchButtonsBuilder);
BEGIN
    BaseTouchInput9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDGameTouchButtonsBuilder9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
END GDGameTouchButtonsBuilder9090init9009090p;
PROCEDURE GDGameTouchButtonsBuilder9090new9009090p*(): Object;
  VAR this: GDGameTouchButtonsBuilder;
BEGIN
    GDGameTouchButtonsBuilder9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDGameTouchButtonsBuilder9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDGameTouchButtonsBuilder9090new9009090p;
(*jparams GDGameTouchButtonsBuilder__s_getInstance_1__pO SensorGameUpdateProcessor*)
PROCEDURE GDGameTouchButtonsBuilder9090s90getInstance9019090pO*(l90sensorGameUpdateProcessor: Object): Object;
BEGIN
    GDGameTouchButtonsBuilder9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
        RETURN GDGameTouchButtonsBuilder9090sget90instance();
    RETURN NIL;
END GDGameTouchButtonsBuilder9090s90getInstance9019090pO;
PROCEDURE (VAR this: GDGameTouchButtonsBuilderDesc) m90build9009090p90rV*();
BEGIN
        jm90putF9039090hTOT9090cLogUtil(this.f90logUtil, jgetf90START9090cCommonStrings(this.f90commonStrings), this.jself, jr90str("build"));
        IF jr90exc # NIL THEN RETURN END;
END m90build9009090p90rV;

