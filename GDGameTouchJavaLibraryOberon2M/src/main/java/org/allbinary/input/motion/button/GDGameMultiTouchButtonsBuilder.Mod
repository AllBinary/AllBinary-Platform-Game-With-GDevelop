(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.input.motion.button*)

(*jclass GDGameMultiTouchButtonsBuilder extends BaseTouchInput*)
TYPE
  GDGameMultiTouchButtonsBuilder* = POINTER TO GDGameMultiTouchButtonsBuilderDesc;
  GDGameMultiTouchButtonsBuilderDesc* = RECORD (BaseTouchInputDesc)
    f90logUtil*: Object;
  END;
VAR
  GDGameMultiTouchButtonsBuilder9090sinit: BOOLEAN;
PROCEDURE GDGameMultiTouchButtonsBuilder9090clinit*();
BEGIN
    IF GDGameMultiTouchButtonsBuilder9090sinit THEN RETURN END;
    GDGameMultiTouchButtonsBuilder9090sinit := TRUE;
    BaseTouchInput9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GDGameMultiTouchButtonsBuilder9090clinit;
PROCEDURE GDGameMultiTouchButtonsBuilder9090initFields*(this: GDGameMultiTouchButtonsBuilder);
BEGIN
    this.f90logUtil := LogUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
END GDGameMultiTouchButtonsBuilder9090initFields;
PROCEDURE GDGameMultiTouchButtonsBuilder9090init9009090p*(this: GDGameMultiTouchButtonsBuilder);
BEGIN
    BaseTouchInput9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDGameMultiTouchButtonsBuilder9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
END GDGameMultiTouchButtonsBuilder9090init9009090p;
PROCEDURE GDGameMultiTouchButtonsBuilder9090new9009090p*(): Object;
  VAR this: GDGameMultiTouchButtonsBuilder;
BEGIN
    GDGameMultiTouchButtonsBuilder9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDGameMultiTouchButtonsBuilder9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDGameMultiTouchButtonsBuilder9090new9009090p;
PROCEDURE (VAR this: GDGameMultiTouchButtonsBuilderDesc) m90getList9009090p90rO*(): Object;
  VAR
    l90list: Object;
    l90touchButtonLocationHelper: Object;
    l90basicTouchButtonCellPositionFactory: Object;
    l90featuredAnimationInterfaceFactoryInterfaceFactory: Object;
    l90commonButtons: Object;
    l90basicTouchInputFactory: Object;
    l90UP: Object;
    l90DOWN: Object;
    l90LEFT: Object;
    l90RIGHT: Object;
    l90LEFT90STRAFE: Object;
    l90RIGHT90STRAFE: Object;
    l90WEAPON: Object;
    l90ZOOM90IN: Object;
    l90ZOOM90OUT: Object;
    l90SPECIAL3: Object;
    l90SPECIAL4: Object;
    l90e: Object;
    jres90N68703: Object;
    jexc90N68703: Object;
    jtbrk90N68703: BOOLEAN;
    jtcont90N68703: BOOLEAN;
    jret: BOOLEAN;
    jretv: Object;
  PROCEDURE jtry90N68703();
  BEGIN
            jm90putF9039090hTOT9090cLogUtil(this.f90logUtil, jgetf90START9090cCommonStrings(this.f90commonStrings), this.jself, jgetf90CONSTRUCTOR9090cCommonStrings(this.f90commonStrings));
            IF jr90exc # NIL THEN RETURN END;
            l90list := BasicArrayListD9090new9009090h();
            IF jr90exc # NIL THEN RETURN END;
            l90touchButtonLocationHelper := TouchButtonLocationHelper9090new9009090h();
            IF jr90exc # NIL THEN RETURN END;
            l90basicTouchButtonCellPositionFactory := BasicTouchButtonCellPositionFactory9090new9009090h();
            IF jr90exc # NIL THEN RETURN END;
            l90featuredAnimationInterfaceFactoryInterfaceFactory := FeaturedAnimationInterfaceFactoryInterfaceFactory9090s90getInstance9009090h();
            IF jr90exc # NIL THEN RETURN END;
            l90commonButtons := CommonButtons9090s90getInstance9009090h();
            IF jr90exc # NIL THEN RETURN END;
            l90basicTouchInputFactory := BasicTouchInputFactory9090s90getInstance9009090h();
            IF jr90exc # NIL THEN RETURN END;
            l90UP := TouchButton9090s90createButton9069090hOOOOII(jgetf90UP9090cBasicTouchInputFactory(l90basicTouchInputFactory), TouchButtonUpResource9090s90getInstance9009090h(), jgetf90NORMAL90BUTTON9090cCommonButtons(l90commonButtons), jgetf90SECOND90FROM90BOTTOM90LEFT9090cBasicTouchButtonCellPositionFactory(l90basicTouchButtonCellPositionFactory), jm90getColumnsRemainderHalf9009090h9090cTouchButtonLocationHelper(l90touchButtonLocationHelper), jm90getRowsRemainderHalf9009090h9090cTouchButtonLocationHelper(l90touchButtonLocationHelper));
            IF jr90exc # NIL THEN RETURN END;
            l90DOWN := TouchButton9090s90createButton9069090hOOOOII(jgetf90DOWN9090cBasicTouchInputFactory(l90basicTouchInputFactory), TouchButtonDownResource9090s90getInstance9009090h(), jgetf90NORMAL90BUTTON9090cCommonButtons(l90commonButtons), jgetf90BOTTOM90LEFT9090cBasicTouchButtonCellPositionFactory(l90basicTouchButtonCellPositionFactory), jm90getColumnsRemainderHalf9009090h9090cTouchButtonLocationHelper(l90touchButtonLocationHelper), jm90getRowsRemainderHalf9009090h9090cTouchButtonLocationHelper(l90touchButtonLocationHelper));
            IF jr90exc # NIL THEN RETURN END;
            l90LEFT := TouchButton9090s90createButton9069090hOOOOII(jgetf90LEFT9090cBasicTouchInputFactory(l90basicTouchInputFactory), TouchButtonTurnLeftResource9090s90getInstance9009090h(), jgetf90NORMAL90BUTTON9090cCommonButtons(l90commonButtons), jgetf90BOTTOM90SECOND90FROM90RIGHT9090cBasicTouchButtonCellPositionFactory(l90basicTouchButtonCellPositionFactory), jm90getColumnsRemainderHalf9009090h9090cTouchButtonLocationHelper(l90touchButtonLocationHelper), jm90getRowsRemainderHalf9009090h9090cTouchButtonLocationHelper(l90touchButtonLocationHelper));
            IF jr90exc # NIL THEN RETURN END;
            l90RIGHT := TouchButton9090s90createButton9069090hOOOOII(jgetf90RIGHT9090cBasicTouchInputFactory(l90basicTouchInputFactory), TouchButtonTurnRightResource9090s90getInstance9009090h(), jgetf90NORMAL90BUTTON9090cCommonButtons(l90commonButtons), jgetf90BOTTOM90RIGHT9090cBasicTouchButtonCellPositionFactory(l90basicTouchButtonCellPositionFactory), jm90getColumnsRemainderHalf9009090h9090cTouchButtonLocationHelper(l90touchButtonLocationHelper), jm90getRowsRemainderHalf9009090h9090cTouchButtonLocationHelper(l90touchButtonLocationHelper));
            IF jr90exc # NIL THEN RETURN END;
            l90LEFT90STRAFE := TouchButton9090s90createButton9069090hOOOOII(jgetf90SPECIAL90BUTTON90FOUR9090cBasicTouchInputFactory(l90basicTouchInputFactory), TouchButtonStrafeLeftResource9090s90getInstance9009090h(), jgetf90NORMAL90BUTTON9090cCommonButtons(l90commonButtons), jgetf90SECOND90FROM90BOTTOM90SECOND90FROM90RIGHT9090cBasicTouchButtonCellPositionFactory(l90basicTouchButtonCellPositionFactory), jm90getColumnsRemainderHalf9009090h9090cTouchButtonLocationHelper(l90touchButtonLocationHelper), jm90getRowsRemainderHalf9009090h9090cTouchButtonLocationHelper(l90touchButtonLocationHelper));
            IF jr90exc # NIL THEN RETURN END;
            l90RIGHT90STRAFE := TouchButton9090s90createButton9069090hOOOOII(jgetf90SPECIAL90BUTTON90THREE9090cBasicTouchInputFactory(l90basicTouchInputFactory), TouchButtonStrafeRightResource9090s90getInstance9009090h(), jgetf90NORMAL90BUTTON9090cCommonButtons(l90commonButtons), jgetf90SECOND90FROM90BOTTOM90RIGHT9090cBasicTouchButtonCellPositionFactory(l90basicTouchButtonCellPositionFactory), jm90getColumnsRemainderHalf9009090h9090cTouchButtonLocationHelper(l90touchButtonLocationHelper), jm90getRowsRemainderHalf9009090h9090cTouchButtonLocationHelper(l90touchButtonLocationHelper));
            IF jr90exc # NIL THEN RETURN END;
            jm90add9019090hO9090cBasicArrayList(l90list, l90UP);
            IF jr90exc # NIL THEN RETURN END;
            jm90add9019090hO9090cBasicArrayList(l90list, l90DOWN);
            IF jr90exc # NIL THEN RETURN END;
            jm90add9019090hO9090cBasicArrayList(l90list, l90LEFT);
            IF jr90exc # NIL THEN RETURN END;
            jm90add9019090hO9090cBasicArrayList(l90list, l90RIGHT);
            IF jr90exc # NIL THEN RETURN END;
            jm90add9019090hO9090cBasicArrayList(l90list, l90LEFT90STRAFE);
            IF jr90exc # NIL THEN RETURN END;
            jm90add9019090hO9090cBasicArrayList(l90list, l90RIGHT90STRAFE);
            IF jr90exc # NIL THEN RETURN END;
            IF (jgetf90THIRD90FROM90BOTTOM90RIGHT9090cBasicTouchButtonCellPositionFactory(l90basicTouchButtonCellPositionFactory) # jgetf90NONE9090cCellPositionFactory(CellPositionFactory9090s90getInstance9009090h())) THEN
                l90WEAPON := TouchButton9090s90createButton9069090hOOOOII(jgetf90SPECIAL90BUTTON90TWO9090cBasicTouchInputFactory(l90basicTouchInputFactory), TouchButtonGenericActionResource9090s90getInstance9009090h(), jgetf90NORMAL90BUTTON9090cCommonButtons(l90commonButtons), jgetf90THIRD90FROM90BOTTOM90RIGHT9090cBasicTouchButtonCellPositionFactory(l90basicTouchButtonCellPositionFactory), jm90getColumnsRemainderHalf9009090h9090cTouchButtonLocationHelper(l90touchButtonLocationHelper), jm90getRowsRemainderHalf9009090h9090cTouchButtonLocationHelper(l90touchButtonLocationHelper));
                IF jr90exc # NIL THEN RETURN END;
                jm90add9019090hO9090cBasicArrayList(l90list, l90WEAPON);
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            l90ZOOM90IN := TouchButton9090s90createButton9069090hOOOOII(jgetf90SPECIAL90BUTTON90ONE9090cBasicTouchInputFactory(l90basicTouchInputFactory), TouchButtonGenericActionResource9090s90getInstance9009090h(), jgetf90NORMAL90BUTTON9090cCommonButtons(l90commonButtons), jgetf90TOP90RIGHT9090cBasicTouchButtonCellPositionFactory(l90basicTouchButtonCellPositionFactory), jm90getColumnsRemainderHalf9009090h9090cTouchButtonLocationHelper(l90touchButtonLocationHelper), jm90getRowsRemainderHalf9009090h9090cTouchButtonLocationHelper(l90touchButtonLocationHelper));
            IF jr90exc # NIL THEN RETURN END;
            l90ZOOM90OUT := TouchButton9090s90createButton9069090hOOOOII(jgetf90SPECIAL90BUTTON90FIVE9090cBasicTouchInputFactory(l90basicTouchInputFactory), TouchButtonGenericActionResource9090s90getInstance9009090h(), jgetf90NORMAL90BUTTON9090cCommonButtons(l90commonButtons), jgetf90TOP90LEFT9090cBasicTouchButtonCellPositionFactory(l90basicTouchButtonCellPositionFactory), jm90getColumnsRemainderHalf9009090h9090cTouchButtonLocationHelper(l90touchButtonLocationHelper), jm90getRowsRemainderHalf9009090h9090cTouchButtonLocationHelper(l90touchButtonLocationHelper));
            IF jr90exc # NIL THEN RETURN END;
            l90SPECIAL3 := TouchButton9090s90createButton9069090hOOOOII(jgetf90SPECIAL90BUTTON90SIX9090cBasicTouchInputFactory(l90basicTouchInputFactory), TouchButtonGenericActionResource9090s90getInstance9009090h(), jgetf90NORMAL90BUTTON9090cCommonButtons(l90commonButtons), jgetf90TOP90LEFT9090cBasicTouchButtonCellPositionFactory(l90basicTouchButtonCellPositionFactory), jm90getColumnsRemainderHalf9009090h9090cTouchButtonLocationHelper(l90touchButtonLocationHelper), jm90getRowsRemainderHalf9009090h9090cTouchButtonLocationHelper(l90touchButtonLocationHelper));
            IF jr90exc # NIL THEN RETURN END;
            l90SPECIAL4 := TouchButton9090s90createButton9069090hOOOOII(jgetf90SPECIAL90BUTTON90SEVEN90TESTING90ONLY9090cBasicTouchInputFactory(l90basicTouchInputFactory), TouchButtonGenericActionResource9090s90getInstance9009090h(), jgetf90NORMAL90BUTTON9090cCommonButtons(l90commonButtons), jgetf90TOP90SECOND90FROM90LEFT9090cBasicTouchButtonCellPositionFactory(l90basicTouchButtonCellPositionFactory), jm90getColumnsRemainderHalf9009090h9090cTouchButtonLocationHelper(l90touchButtonLocationHelper), jm90getRowsRemainderHalf9009090h9090cTouchButtonLocationHelper(l90touchButtonLocationHelper));
            IF jr90exc # NIL THEN RETURN END;
            jm90add9019090hO9090cBasicArrayList(l90list, l90ZOOM90IN);
            IF jr90exc # NIL THEN RETURN END;
            jm90add9019090hO9090cBasicArrayList(l90list, l90ZOOM90OUT);
            IF jr90exc # NIL THEN RETURN END;
            jm90add9019090hO9090cBasicArrayList(l90list, l90SPECIAL3);
            IF jr90exc # NIL THEN RETURN END;
            jm90add9019090hO9090cBasicArrayList(l90list, l90SPECIAL4);
            IF jr90exc # NIL THEN RETURN END;
            jretv := l90list; jret := TRUE; RETURN;
  END jtry90N68703;
BEGIN
        jtbrk90N68703 := FALSE; jtcont90N68703 := FALSE; jres90N68703 := NIL;
        jtry90N68703(); jres90N68703 := jr90takeExc();
        IF jres90N68703 # NIL THEN
            jexc90N68703 := jr90excObj(jres90N68703);
            IF jr90exc # NIL THEN RETURN NIL END;
            IF jisa90Exception(jexc90N68703) THEN
                l90e := jexc90N68703;
            jm90put9049090hTOTU9090cLogUtil(this.f90logUtil, jgetf90EXCEPTION9090cCommonStrings(this.f90commonStrings), this.jself, jgetf90GET90LIST9090cCommonStrings(this.f90commonStrings), l90e);
            IF jr90exc # NIL THEN RETURN NIL END;
            RETURN jm90getImmutableInstance9009090h9090cBasicArrayListUtil(BasicArrayListUtil9090s90getInstance9009090h());
            ELSE
                jr90throw(jres90N68703);
                IF jr90exc # NIL THEN RETURN NIL END;
            END;
            IF jr90exc # NIL THEN RETURN NIL END;
        END;
        IF jret THEN RETURN jretv END;
    RETURN NIL;
END m90getList9009090p90rO;

