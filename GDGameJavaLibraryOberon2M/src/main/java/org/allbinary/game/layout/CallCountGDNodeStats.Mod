(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.layout*)

(*jclass CallCountGDNodeStats extends Object*)
TYPE
  CallCountGDNodeStats* = POINTER TO CallCountGDNodeStatsDesc;
  CallCountGDNodeStatsDesc* = RECORD (ObjectDesc)
    f90logUtil*: Object;
    f90TOTAL90CALLS*: Object;
    f90SIZE*: INTEGER;
    f90totalCalls*: JObjArray;
  END;
VAR
  CallCountGDNodeStats9090sinit: BOOLEAN;
PROCEDURE CallCountGDNodeStats9090clinit*();
BEGIN
    IF CallCountGDNodeStats9090sinit THEN RETURN END;
    CallCountGDNodeStats9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END CallCountGDNodeStats9090clinit;
PROCEDURE CallCountGDNodeStats9090initFields*(this: CallCountGDNodeStats);
BEGIN
    this.f90logUtil := LogUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90TOTAL90CALLS := jr90str("total calls: ");
    IF jr90exc # NIL THEN RETURN END;
    this.f90SIZE := 16;
    this.f90totalCalls := jr90newLongArray2(this.f90SIZE, 15000);
    IF jr90exc # NIL THEN RETURN END;
END CallCountGDNodeStats9090initFields;
PROCEDURE CallCountGDNodeStats9090init9009090p*(this: CallCountGDNodeStats);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    CallCountGDNodeStats9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
END CallCountGDNodeStats9090init9009090p;
PROCEDURE CallCountGDNodeStats9090new9009090p*(): Object;
  VAR this: CallCountGDNodeStats;
BEGIN
    CallCountGDNodeStats9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    CallCountGDNodeStats9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END CallCountGDNodeStats9090new9009090p;
PROCEDURE (VAR this: CallCountGDNodeStatsDesc) m90reset9009090p90rV*();
  VAR
    l90index: INTEGER;
    l90index2: INTEGER;
BEGIN
        l90index2 := 0;
        WHILE (l90index2 < this.f90SIZE) DO
            IF jr90exc # NIL THEN RETURN END;
            l90index := 0;
        WHILE (l90index < 15000) DO
            IF jr90exc # NIL THEN RETURN END;
                this.f90totalCalls.a[l90index2](JLongArray).a[l90index] := 0;
                IF jr90exc # NIL THEN RETURN END;
            l90index := l90index + 1;
            END;
            IF jr90exc # NIL THEN RETURN END;
            l90index2 := l90index2 + 1;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90reset9009090p90rV;
PROCEDURE (VAR this: CallCountGDNodeStatsDesc) m90push9029090pII90rV*(l90index: INTEGER; l90name: INTEGER);
BEGIN
        this.f90totalCalls.a[l90index](JLongArray).a[l90name] := this.f90totalCalls.a[l90index](JLongArray).a[l90name] + 1;
        IF jr90exc # NIL THEN RETURN END;
END m90push9029090pII90rV;
(*jparams CallCountGDNodeStats__m_log_1__pO_rV StringMaker*)
PROCEDURE (VAR this: CallCountGDNodeStatsDesc) m90log9019090pO90rV*(l90stringBuilder: Object);
  VAR
    l90commonStrings: Object;
    l90commonSeps: Object;
    l90index2: INTEGER;
    l90index: INTEGER;
BEGIN
        l90commonStrings := CommonStrings9090s90getInstance9009090h();
        IF jr90exc # NIL THEN RETURN END;
        l90commonSeps := CommonSeps9090s90getInstance9009090h();
        IF jr90exc # NIL THEN RETURN END;
        jm90delete9029090hII9090cStringMaker(l90stringBuilder, 0, jm90length9009090h9090cStringMaker(l90stringBuilder));
        IF jr90exc # NIL THEN RETURN END;
        jm90append9019090hT9090cStringMaker(l90stringBuilder, this.f90TOTAL90CALLS);
        IF jr90exc # NIL THEN RETURN END;
        l90index := 0;
        WHILE (l90index < this.f90SIZE) DO
            IF jr90exc # NIL THEN RETURN END;
            l90index2 := 0;
        WHILE (l90index2 < 15000) DO
            IF jr90exc # NIL THEN RETURN END;
                IF (this.f90totalCalls.a[l90index](JLongArray).a[l90index2] > 20) THEN
                    jm90appendint9019090hI9090cStringMaker(l90stringBuilder, l90index);
                    IF jr90exc # NIL THEN RETURN END;
                    jm90append9019090hT9090cStringMaker(l90stringBuilder, jgetf90COLON9090cCommonSeps(l90commonSeps));
                    IF jr90exc # NIL THEN RETURN END;
                    jm90appendint9019090hI9090cStringMaker(l90stringBuilder, l90index2);
                    IF jr90exc # NIL THEN RETURN END;
                    jm90append9019090hT9090cStringMaker(l90stringBuilder, jgetf90COLON9090cCommonSeps(l90commonSeps));
                    IF jr90exc # NIL THEN RETURN END;
                    jm90appendlong9019090hJ9090cStringMaker(l90stringBuilder, this.f90totalCalls.a[l90index](JLongArray).a[l90index2]);
                    IF jr90exc # NIL THEN RETURN END;
                END;
                IF jr90exc # NIL THEN RETURN END;
            l90index2 := l90index2 + 1;
            END;
            IF jr90exc # NIL THEN RETURN END;
            l90index := l90index + 1;
        END;
        IF jr90exc # NIL THEN RETURN END;
        jm90append9019090hT9090cStringMaker(l90stringBuilder, jgetf90NEW90LINE9090cCommonSeps(l90commonSeps));
        IF jr90exc # NIL THEN RETURN END;
        IF (jm90length9009090h9090cStringMaker(l90stringBuilder) > (jm90length9009090h9090cString(this.f90TOTAL90CALLS) + 1)) THEN
            jm90putF9039090hTOT9090cLogUtil(this.f90logUtil, jm90toString9009090h9090cStringMaker(l90stringBuilder), this.jself, jgetf90PROCESS9090cCommonStrings(l90commonStrings));
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90log9019090pO90rV;

