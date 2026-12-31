(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.input.motion.button*)

(*jclass GDGameNeededTouchButtonsBuilder extends BaseTouchInput*)
TYPE
  GDGameNeededTouchButtonsBuilder* = POINTER TO GDGameNeededTouchButtonsBuilderDesc;
  GDGameNeededTouchButtonsBuilderDesc* = RECORD (BaseTouchInputDesc)
    f90logUtil*: Object;
  END;
VAR
  GDGameNeededTouchButtonsBuilder9090sinit: BOOLEAN;
  GDGameNeededTouchButtonsBuilder9090sv90instance*: Object;
PROCEDURE GDGameNeededTouchButtonsBuilder9090sget90instance*(): Object; BEGIN GDGameNeededTouchButtonsBuilder9090clinit(); RETURN GDGameNeededTouchButtonsBuilder9090sv90instance END GDGameNeededTouchButtonsBuilder9090sget90instance;
PROCEDURE GDGameNeededTouchButtonsBuilder9090sset90instance*(v: Object): Object; BEGIN GDGameNeededTouchButtonsBuilder9090clinit(); GDGameNeededTouchButtonsBuilder9090sv90instance := v; RETURN v END GDGameNeededTouchButtonsBuilder9090sset90instance;
PROCEDURE GDGameNeededTouchButtonsBuilder9090clinit*();
BEGIN
    IF GDGameNeededTouchButtonsBuilder9090sinit THEN RETURN END;
    GDGameNeededTouchButtonsBuilder9090sinit := TRUE;
    BaseTouchInput9090clinit();
    IF jr90exc # NIL THEN RETURN END;
    GDGameNeededTouchButtonsBuilder9090sv90instance := GDGameNeededTouchButtonsBuilder9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
END GDGameNeededTouchButtonsBuilder9090clinit;
PROCEDURE GDGameNeededTouchButtonsBuilder9090initFields*(this: GDGameNeededTouchButtonsBuilder);
BEGIN
    this.f90logUtil := LogUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
END GDGameNeededTouchButtonsBuilder9090initFields;
PROCEDURE GDGameNeededTouchButtonsBuilder9090init9009090p*(this: GDGameNeededTouchButtonsBuilder);
BEGIN
    BaseTouchInput9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDGameNeededTouchButtonsBuilder9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
END GDGameNeededTouchButtonsBuilder9090init9009090p;
PROCEDURE GDGameNeededTouchButtonsBuilder9090new9009090p*(): Object;
  VAR this: GDGameNeededTouchButtonsBuilder;
BEGIN
    GDGameNeededTouchButtonsBuilder9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDGameNeededTouchButtonsBuilder9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDGameNeededTouchButtonsBuilder9090new9009090p;
(*jparams GDGameNeededTouchButtonsBuilder__s_getInstance_1__pO SensorGameUpdateProcessor*)
PROCEDURE GDGameNeededTouchButtonsBuilder9090s90getInstance9019090pO*(l90sensorGameUpdateProcessor: Object): Object;
BEGIN
    GDGameNeededTouchButtonsBuilder9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
        RETURN GDGameNeededTouchButtonsBuilder9090sget90instance();
    RETURN NIL;
END GDGameNeededTouchButtonsBuilder9090s90getInstance9019090pO;
PROCEDURE (VAR this: GDGameNeededTouchButtonsBuilderDesc) m90build9009090p90rV*();
BEGIN
        jm90putF9039090hTOT9090cLogUtil(this.f90logUtil, jgetf90START9090cCommonStrings(this.f90commonStrings), this.jself, jr90str("build"));
        IF jr90exc # NIL THEN RETURN END;
END m90build9009090p90rV;

