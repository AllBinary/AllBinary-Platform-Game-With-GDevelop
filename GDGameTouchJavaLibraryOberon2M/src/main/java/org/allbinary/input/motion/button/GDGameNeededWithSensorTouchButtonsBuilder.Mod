(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.input.motion.button*)

(*jclass GDGameNeededWithSensorTouchButtonsBuilder extends BaseTouchInput*)
TYPE
  GDGameNeededWithSensorTouchButtonsBuilder* = POINTER TO GDGameNeededWithSensorTouchButtonsBuilderDesc;
  GDGameNeededWithSensorTouchButtonsBuilderDesc* = RECORD (BaseTouchInputDesc)
    f90logUtil*: Object;
  END;
VAR
  GDGameNeededWithSensorTouchButtonsBuilder9090sinit: BOOLEAN;
PROCEDURE GDGameNeededWithSensorTouchButtonsBuilder9090clinit*();
BEGIN
    IF GDGameNeededWithSensorTouchButtonsBuilder9090sinit THEN RETURN END;
    GDGameNeededWithSensorTouchButtonsBuilder9090sinit := TRUE;
    BaseTouchInput9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GDGameNeededWithSensorTouchButtonsBuilder9090clinit;
PROCEDURE GDGameNeededWithSensorTouchButtonsBuilder9090initFields*(this: GDGameNeededWithSensorTouchButtonsBuilder);
BEGIN
    this.f90logUtil := LogUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
END GDGameNeededWithSensorTouchButtonsBuilder9090initFields;
PROCEDURE GDGameNeededWithSensorTouchButtonsBuilder9090init9009090p*(this: GDGameNeededWithSensorTouchButtonsBuilder);
BEGIN
    BaseTouchInput9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDGameNeededWithSensorTouchButtonsBuilder9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
END GDGameNeededWithSensorTouchButtonsBuilder9090init9009090p;
PROCEDURE GDGameNeededWithSensorTouchButtonsBuilder9090new9009090p*(): Object;
  VAR this: GDGameNeededWithSensorTouchButtonsBuilder;
BEGIN
    GDGameNeededWithSensorTouchButtonsBuilder9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDGameNeededWithSensorTouchButtonsBuilder9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDGameNeededWithSensorTouchButtonsBuilder9090new9009090p;
PROCEDURE (VAR this: GDGameNeededWithSensorTouchButtonsBuilderDesc) m90getList9009090p90rO*(): Object;
  VAR
    l90list: Object;
    l90touchButtonLocationHelper: Object;
    l90basicTouchButtonCellPositionFactory: Object;
    l90commonButtons: Object;
    l90animationInterface: Object;
    l90hintAnimationInterface: Object;
    l90basicTouchInputFactory: Object;
    l90LEFT: Object;
    l90LEFT2: Object;
    l90LEFT3: Object;
    l90LEFT4: Object;
    l90RIGHT: Object;
    l90RIGHT2: Object;
    l90RIGHT3: Object;
    l90RIGHT4: Object;
    l90WEAPON: Object;
    l90SPECIAL3: Object;
    l90SPECIAL4: Object;
    l90e: Object;
    jres90N68654: Object;
    jexc90N68654: Object;
    jtbrk90N68654: BOOLEAN;
    jtcont90N68654: BOOLEAN;
    jret: BOOLEAN;
    jretv: Object;
  PROCEDURE jtry90N68654();
  BEGIN
            jm90putF9039090hTOT9090cLogUtil(this.f90logUtil, jgetf90START9090cCommonStrings(this.f90commonStrings), this.jself, jgetf90CONSTRUCTOR9090cCommonStrings(this.f90commonStrings));
            IF jr90exc # NIL THEN RETURN END;
            l90list := BasicArrayListD9090new9009090h();
            IF jr90exc # NIL THEN RETURN END;
            l90touchButtonLocationHelper := TouchButtonLocationHelper9090new9009090h();
            IF jr90exc # NIL THEN RETURN END;
            l90basicTouchButtonCellPositionFactory := BasicTouchButtonCellPositionFactory9090new9009090h();
            IF jr90exc # NIL THEN RETURN END;
            l90commonButtons := CommonButtons9090s90getInstance9009090h();
            IF jr90exc # NIL THEN RETURN END;
            l90animationInterface := jm90getInstance9019090hI9090cNullAnimationFactory(NullAnimationFactory9090s90getFactoryInstance9009090h(), 0);
            IF jr90exc # NIL THEN RETURN END;
            l90hintAnimationInterface := l90animationInterface;
            l90basicTouchInputFactory := BasicTouchInputFactory9090s90getInstance9009090h();
            IF jr90exc # NIL THEN RETURN END;
            l90LEFT := FullTouchButton9090new9079090hOOOOOII(jgetf90LEFT9090cBasicTouchInputFactory(l90basicTouchInputFactory), l90animationInterface, l90hintAnimationInterface, jgetf90NORMAL90BUTTON9090cCommonButtons(l90commonButtons), jgetf90BOTTOM90LEFT9090cBasicTouchButtonCellPositionFactory(l90basicTouchButtonCellPositionFactory), jm90getColumnsRemainderHalf9009090h9090cTouchButtonLocationHelper(l90touchButtonLocationHelper), jm90getRowsRemainderHalf9009090h9090cTouchButtonLocationHelper(l90touchButtonLocationHelper));
            IF jr90exc # NIL THEN RETURN END;
            l90LEFT2 := FullTouchButton9090new9079090hOOOOOII(jgetf90LEFT9090cBasicTouchInputFactory(l90basicTouchInputFactory), l90animationInterface, l90hintAnimationInterface, jgetf90NORMAL90BUTTON9090cCommonButtons(l90commonButtons), jgetf90BOTTOM90SECOND90FROM90LEFT9090cBasicTouchButtonCellPositionFactory(l90basicTouchButtonCellPositionFactory), jm90getColumnsRemainderHalf9009090h9090cTouchButtonLocationHelper(l90touchButtonLocationHelper), jm90getRowsRemainderHalf9009090h9090cTouchButtonLocationHelper(l90touchButtonLocationHelper));
            IF jr90exc # NIL THEN RETURN END;
            l90LEFT3 := FullTouchButton9090new9079090hOOOOOII(jgetf90LEFT9090cBasicTouchInputFactory(l90basicTouchInputFactory), l90animationInterface, l90hintAnimationInterface, jgetf90NORMAL90BUTTON9090cCommonButtons(l90commonButtons), jgetf90SECOND90FROM90BOTTOM90LEFT9090cBasicTouchButtonCellPositionFactory(l90basicTouchButtonCellPositionFactory), jm90getColumnsRemainderHalf9009090h9090cTouchButtonLocationHelper(l90touchButtonLocationHelper), jm90getRowsRemainderHalf9009090h9090cTouchButtonLocationHelper(l90touchButtonLocationHelper));
            IF jr90exc # NIL THEN RETURN END;
            l90LEFT4 := FullTouchButton9090new9079090hOOOOOII(jgetf90LEFT9090cBasicTouchInputFactory(l90basicTouchInputFactory), l90animationInterface, l90hintAnimationInterface, jgetf90NORMAL90BUTTON9090cCommonButtons(l90commonButtons), jgetf90SECOND90FROM90BOTTOM90SECOND90FROM90LEFT9090cBasicTouchButtonCellPositionFactory(l90basicTouchButtonCellPositionFactory), jm90getColumnsRemainderHalf9009090h9090cTouchButtonLocationHelper(l90touchButtonLocationHelper), jm90getRowsRemainderHalf9009090h9090cTouchButtonLocationHelper(l90touchButtonLocationHelper));
            IF jr90exc # NIL THEN RETURN END;
            l90RIGHT := FullTouchButton9090new9079090hOOOOOII(jgetf90RIGHT9090cBasicTouchInputFactory(l90basicTouchInputFactory), l90animationInterface, l90hintAnimationInterface, jgetf90NORMAL90BUTTON9090cCommonButtons(l90commonButtons), jgetf90BOTTOM90RIGHT9090cBasicTouchButtonCellPositionFactory(l90basicTouchButtonCellPositionFactory), jm90getColumnsRemainderHalf9009090h9090cTouchButtonLocationHelper(l90touchButtonLocationHelper), jm90getRowsRemainderHalf9009090h9090cTouchButtonLocationHelper(l90touchButtonLocationHelper));
            IF jr90exc # NIL THEN RETURN END;
            l90RIGHT2 := FullTouchButton9090new9079090hOOOOOII(jgetf90RIGHT9090cBasicTouchInputFactory(l90basicTouchInputFactory), l90animationInterface, l90hintAnimationInterface, jgetf90NORMAL90BUTTON9090cCommonButtons(l90commonButtons), jgetf90BOTTOM90SECOND90FROM90RIGHT9090cBasicTouchButtonCellPositionFactory(l90basicTouchButtonCellPositionFactory), jm90getColumnsRemainderHalf9009090h9090cTouchButtonLocationHelper(l90touchButtonLocationHelper), jm90getRowsRemainderHalf9009090h9090cTouchButtonLocationHelper(l90touchButtonLocationHelper));
            IF jr90exc # NIL THEN RETURN END;
            l90RIGHT3 := FullTouchButton9090new9079090hOOOOOII(jgetf90RIGHT9090cBasicTouchInputFactory(l90basicTouchInputFactory), l90animationInterface, l90hintAnimationInterface, jgetf90NORMAL90BUTTON9090cCommonButtons(l90commonButtons), jgetf90SECOND90FROM90BOTTOM90RIGHT9090cBasicTouchButtonCellPositionFactory(l90basicTouchButtonCellPositionFactory), jm90getColumnsRemainderHalf9009090h9090cTouchButtonLocationHelper(l90touchButtonLocationHelper), jm90getRowsRemainderHalf9009090h9090cTouchButtonLocationHelper(l90touchButtonLocationHelper));
            IF jr90exc # NIL THEN RETURN END;
            l90RIGHT4 := FullTouchButton9090new9079090hOOOOOII(jgetf90RIGHT9090cBasicTouchInputFactory(l90basicTouchInputFactory), l90animationInterface, l90hintAnimationInterface, jgetf90NORMAL90BUTTON9090cCommonButtons(l90commonButtons), jgetf90SECOND90FROM90BOTTOM90SECOND90FROM90RIGHT9090cBasicTouchButtonCellPositionFactory(l90basicTouchButtonCellPositionFactory), jm90getColumnsRemainderHalf9009090h9090cTouchButtonLocationHelper(l90touchButtonLocationHelper), jm90getRowsRemainderHalf9009090h9090cTouchButtonLocationHelper(l90touchButtonLocationHelper));
            IF jr90exc # NIL THEN RETURN END;
            jm90add9019090hO9090cBasicArrayList(l90list, l90LEFT);
            IF jr90exc # NIL THEN RETURN END;
            jm90add9019090hO9090cBasicArrayList(l90list, l90LEFT2);
            IF jr90exc # NIL THEN RETURN END;
            jm90add9019090hO9090cBasicArrayList(l90list, l90LEFT3);
            IF jr90exc # NIL THEN RETURN END;
            jm90add9019090hO9090cBasicArrayList(l90list, l90LEFT4);
            IF jr90exc # NIL THEN RETURN END;
            jm90add9019090hO9090cBasicArrayList(l90list, l90RIGHT);
            IF jr90exc # NIL THEN RETURN END;
            jm90add9019090hO9090cBasicArrayList(l90list, l90RIGHT2);
            IF jr90exc # NIL THEN RETURN END;
            jm90add9019090hO9090cBasicArrayList(l90list, l90RIGHT3);
            IF jr90exc # NIL THEN RETURN END;
            jm90add9019090hO9090cBasicArrayList(l90list, l90RIGHT4);
            IF jr90exc # NIL THEN RETURN END;
            IF (jgetf90THIRD90FROM90BOTTOM90RIGHT9090cBasicTouchButtonCellPositionFactory(l90basicTouchButtonCellPositionFactory) # jgetf90NONE9090cCellPositionFactory(CellPositionFactory9090s90getInstance9009090h())) THEN
                l90WEAPON := TouchButton9090s90createButton9069090hOOOOII(jgetf90SPECIAL90BUTTON90FIVE9090cBasicTouchInputFactory(l90basicTouchInputFactory), TouchButtonGenericActionResource9090s90getInstance9009090h(), jgetf90NORMAL90BUTTON9090cCommonButtons(l90commonButtons), jgetf90THIRD90FROM90BOTTOM90RIGHT9090cBasicTouchButtonCellPositionFactory(l90basicTouchButtonCellPositionFactory), jm90getColumnsRemainderHalf9009090h9090cTouchButtonLocationHelper(l90touchButtonLocationHelper), jm90getRowsRemainderHalf9009090h9090cTouchButtonLocationHelper(l90touchButtonLocationHelper));
                IF jr90exc # NIL THEN RETURN END;
                jm90add9019090hO9090cBasicArrayList(l90list, l90WEAPON);
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            l90SPECIAL3 := TouchButton9090s90createButton9069090hOOOOII(jgetf90SPECIAL90BUTTON90SIX9090cBasicTouchInputFactory(l90basicTouchInputFactory), TouchButtonGenericActionResource9090s90getInstance9009090h(), jgetf90NORMAL90BUTTON9090cCommonButtons(l90commonButtons), jgetf90TOP90LEFT9090cBasicTouchButtonCellPositionFactory(l90basicTouchButtonCellPositionFactory), jm90getColumnsRemainderHalf9009090h9090cTouchButtonLocationHelper(l90touchButtonLocationHelper), jm90getRowsRemainderHalf9009090h9090cTouchButtonLocationHelper(l90touchButtonLocationHelper));
            IF jr90exc # NIL THEN RETURN END;
            l90SPECIAL4 := TouchButton9090s90createButton9069090hOOOOII(jgetf90SPECIAL90BUTTON90SEVEN90TESTING90ONLY9090cBasicTouchInputFactory(l90basicTouchInputFactory), TouchButtonGenericActionResource9090s90getInstance9009090h(), jgetf90NORMAL90BUTTON9090cCommonButtons(l90commonButtons), jgetf90TOP90SECOND90FROM90LEFT9090cBasicTouchButtonCellPositionFactory(l90basicTouchButtonCellPositionFactory), jm90getColumnsRemainderHalf9009090h9090cTouchButtonLocationHelper(l90touchButtonLocationHelper), jm90getRowsRemainderHalf9009090h9090cTouchButtonLocationHelper(l90touchButtonLocationHelper));
            IF jr90exc # NIL THEN RETURN END;
            jm90add9019090hO9090cBasicArrayList(l90list, l90SPECIAL3);
            IF jr90exc # NIL THEN RETURN END;
            jm90add9019090hO9090cBasicArrayList(l90list, l90SPECIAL4);
            IF jr90exc # NIL THEN RETURN END;
            jretv := l90list; jret := TRUE; RETURN;
  END jtry90N68654;
BEGIN
        jtbrk90N68654 := FALSE; jtcont90N68654 := FALSE; jres90N68654 := NIL;
        jtry90N68654(); jres90N68654 := jr90takeExc();
        IF jres90N68654 # NIL THEN
            jexc90N68654 := jr90excObj(jres90N68654);
            IF jr90exc # NIL THEN RETURN NIL END;
            IF jisa90Exception(jexc90N68654) THEN
                l90e := jexc90N68654;
            jm90put9049090hTOTU9090cLogUtil(this.f90logUtil, jgetf90EXCEPTION9090cCommonStrings(this.f90commonStrings), this.jself, jgetf90GET90LIST9090cCommonStrings(this.f90commonStrings), l90e);
            IF jr90exc # NIL THEN RETURN NIL END;
            RETURN jm90getImmutableInstance9009090h9090cBasicArrayListUtil(BasicArrayListUtil9090s90getInstance9009090h());
            ELSE
                jr90throw(jres90N68654);
                IF jr90exc # NIL THEN RETURN NIL END;
            END;
            IF jr90exc # NIL THEN RETURN NIL END;
        END;
        IF jret THEN RETURN jretv END;
    RETURN NIL;
END m90getList9009090p90rO;

