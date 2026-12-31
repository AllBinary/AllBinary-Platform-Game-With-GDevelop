(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.input.motion.button*)

(*jclass GDGameTouchButtonsBuilder extends Object*)
TYPE
  GDGameTouchButtonsBuilder* = POINTER TO GDGameTouchButtonsBuilderDesc;
  GDGameTouchButtonsBuilderDesc* = RECORD (ObjectDesc)
  END;
VAR
  GDGameTouchButtonsBuilder9090sinit: BOOLEAN;
PROCEDURE GDGameTouchButtonsBuilder9090clinit*();
BEGIN
    IF GDGameTouchButtonsBuilder9090sinit THEN RETURN END;
    GDGameTouchButtonsBuilder9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GDGameTouchButtonsBuilder9090clinit;
PROCEDURE GDGameTouchButtonsBuilder9090initFields*(this: GDGameTouchButtonsBuilder);
BEGIN
END GDGameTouchButtonsBuilder9090initFields;
PROCEDURE GDGameTouchButtonsBuilder9090init9009090p*(this: GDGameTouchButtonsBuilder);
BEGIN
    Object9090init9009090h(this);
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
        IF jm90isAnySensor9009090h9090cSensorGameUpdateProcessor(l90sensorGameUpdateProcessor) THEN
            RETURN GDGameWithSensorTouchButtonsBuilder9090new9009090h();
        ELSIF jm90isMultiTouch9009090h9090cTouchScreenFactory(TouchScreenFactory9090s90getInstance9009090h()) THEN
            RETURN GDGameMultiTouchButtonsBuilder9090new9009090h();
        ELSE
            RETURN GDGameMultiTouchButtonsBuilder9090new9009090h();
        END;
        IF jr90exc # NIL THEN RETURN NIL END;
    RETURN NIL;
END GDGameTouchButtonsBuilder9090s90getInstance9019090pO;

