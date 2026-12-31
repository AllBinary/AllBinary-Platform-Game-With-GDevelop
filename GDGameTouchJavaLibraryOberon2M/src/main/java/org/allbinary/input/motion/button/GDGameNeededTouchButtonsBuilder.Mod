(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.input.motion.button*)

(*jclass GDGameNeededTouchButtonsBuilder extends Object*)
TYPE
  GDGameNeededTouchButtonsBuilder* = POINTER TO GDGameNeededTouchButtonsBuilderDesc;
  GDGameNeededTouchButtonsBuilderDesc* = RECORD (ObjectDesc)
  END;
VAR
  GDGameNeededTouchButtonsBuilder9090sinit: BOOLEAN;
PROCEDURE GDGameNeededTouchButtonsBuilder9090clinit*();
BEGIN
    IF GDGameNeededTouchButtonsBuilder9090sinit THEN RETURN END;
    GDGameNeededTouchButtonsBuilder9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GDGameNeededTouchButtonsBuilder9090clinit;
PROCEDURE GDGameNeededTouchButtonsBuilder9090initFields*(this: GDGameNeededTouchButtonsBuilder);
BEGIN
END GDGameNeededTouchButtonsBuilder9090initFields;
PROCEDURE GDGameNeededTouchButtonsBuilder9090init9009090p*(this: GDGameNeededTouchButtonsBuilder);
BEGIN
    Object9090init9009090h(this);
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
        IF jm90isAnySensor9009090h9090cSensorGameUpdateProcessor(l90sensorGameUpdateProcessor) THEN
            RETURN GDGameNeededWithSensorTouchButtonsBuilder9090new9009090h();
        ELSIF jm90isMultiTouch9009090h9090cTouchScreenFactory(TouchScreenFactory9090s90getInstance9009090h()) THEN
            RETURN GDGameNeededMultiTouchButtonsBuilder9090new9009090h();
        ELSE
            RETURN GDGameNeededMultiTouchButtonsBuilder9090new9009090h();
        END;
        IF jr90exc # NIL THEN RETURN NIL END;
    RETURN NIL;
END GDGameNeededTouchButtonsBuilder9090s90getInstance9019090pO;

