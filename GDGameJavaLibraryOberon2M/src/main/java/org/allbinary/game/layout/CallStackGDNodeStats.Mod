(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.layout*)

(*jclass CallStackGDNodeStats extends Object*)
TYPE
  CallStackGDNodeStats* = POINTER TO CallStackGDNodeStatsDesc;
  CallStackGDNodeStatsDesc* = RECORD (ObjectDesc)
    f90logUtil*: Object;
    f90SIZE*: INTEGER;
    f90callStack*: JObjArray;
    f90total*: INTEGER;
  END;
VAR
  CallStackGDNodeStats9090sinit: BOOLEAN;
PROCEDURE CallStackGDNodeStats9090clinit*();
BEGIN
    IF CallStackGDNodeStats9090sinit THEN RETURN END;
    CallStackGDNodeStats9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END CallStackGDNodeStats9090clinit;
PROCEDURE CallStackGDNodeStats9090initFields*(this: CallStackGDNodeStats);
BEGIN
    this.f90logUtil := LogUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90SIZE := 16;
    this.f90callStack := jr90newIntArray2(this.f90SIZE, 6000);
    IF jr90exc # NIL THEN RETURN END;
    this.f90total := 0;
END CallStackGDNodeStats9090initFields;
PROCEDURE CallStackGDNodeStats9090init9009090p*(this: CallStackGDNodeStats);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    CallStackGDNodeStats9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
END CallStackGDNodeStats9090init9009090p;
PROCEDURE CallStackGDNodeStats9090new9009090p*(): Object;
  VAR this: CallStackGDNodeStats;
BEGIN
    CallStackGDNodeStats9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    CallStackGDNodeStats9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END CallStackGDNodeStats9090new9009090p;
PROCEDURE (VAR this: CallStackGDNodeStatsDesc) m90reset9009090p90rV*();
  VAR
    l90index: INTEGER;
    l90index2: INTEGER;
BEGIN
        l90index2 := 0;
        WHILE (l90index2 < this.f90SIZE) DO
            IF jr90exc # NIL THEN RETURN END;
            l90index := 0;
        WHILE (l90index < this.f90total) DO
            IF jr90exc # NIL THEN RETURN END;
                this.f90callStack.a[l90index2](JIntArray).a[l90index] := 0;
                IF jr90exc # NIL THEN RETURN END;
            l90index := l90index + 1;
            END;
            IF jr90exc # NIL THEN RETURN END;
            l90index2 := l90index2 + 1;
        END;
        IF jr90exc # NIL THEN RETURN END;
        this.f90total := 0;
END m90reset9009090p90rV;
PROCEDURE (VAR this: CallStackGDNodeStatsDesc) m90push9029090pII90rV*(l90index: INTEGER; l90name: INTEGER);
BEGIN
        this.f90callStack.a[l90index](JIntArray).a[jr90postincI(this.f90total)] := l90name;
        IF jr90exc # NIL THEN RETURN END;
END m90push9029090pII90rV;
(*jparams CallStackGDNodeStats__m_log_2__pOO_rV StringMaker,Object*)
PROCEDURE (VAR this: CallStackGDNodeStatsDesc) m90log9029090pOO90rV*(l90stringBuilder: Object; l90anyType: Object);
  VAR
    l90commonStrings: Object;
    l90commonSeps: Object;
    l90index: INTEGER;
    l90index2: INTEGER;
BEGIN
        l90commonStrings := CommonStrings9090s90getInstance9009090h();
        IF jr90exc # NIL THEN RETURN END;
        l90commonSeps := CommonSeps9090s90getInstance9009090h();
        IF jr90exc # NIL THEN RETURN END;
        jm90delete9029090hII9090cStringMaker(l90stringBuilder, 0, jm90length9009090h9090cStringMaker(l90stringBuilder));
        IF jr90exc # NIL THEN RETURN END;
        l90index2 := 0;
        WHILE (l90index2 < this.f90total) DO
            IF jr90exc # NIL THEN RETURN END;
            l90index := 0;
        WHILE (l90index < this.f90SIZE) DO
            IF jr90exc # NIL THEN RETURN END;
                IF (this.f90callStack.a[l90index](JIntArray).a[l90index2] # 0) THEN
                    jm90appendint9019090hI9090cStringMaker(l90stringBuilder, l90index2);
                    IF jr90exc # NIL THEN RETURN END;
                    jm90append9019090hT9090cStringMaker(l90stringBuilder, jgetf90COLON9090cCommonSeps(l90commonSeps));
                    IF jr90exc # NIL THEN RETURN END;
                    jm90appendint9019090hI9090cStringMaker(l90stringBuilder, l90index);
                    IF jr90exc # NIL THEN RETURN END;
                    jm90append9019090hT9090cStringMaker(l90stringBuilder, jgetf90COLON9090cCommonSeps(l90commonSeps));
                    IF jr90exc # NIL THEN RETURN END;
                    jm90appendint9019090hI9090cStringMaker(l90stringBuilder, this.f90callStack.a[l90index](JIntArray).a[l90index2]);
                    IF jr90exc # NIL THEN RETURN END;
                    jm90append9019090hT9090cStringMaker(l90stringBuilder, jgetf90SEMICOLON9090cCommonSeps(l90commonSeps));
                    IF jr90exc # NIL THEN RETURN END;
                    IF (jm90length9009090h9090cStringMaker(l90stringBuilder) > 256) THEN
                        jm90putF9039090hTOT9090cLogUtil(this.f90logUtil, jm90toString9009090h9090cStringMaker(l90stringBuilder), l90anyType, jgetf90PROCESS9090cCommonStrings(l90commonStrings));
                        IF jr90exc # NIL THEN RETURN END;
                        jm90delete9029090hII9090cStringMaker(l90stringBuilder, 0, jm90length9009090h9090cStringMaker(l90stringBuilder));
                        IF jr90exc # NIL THEN RETURN END;
                    END;
                    IF jr90exc # NIL THEN RETURN END;
                END;
                IF jr90exc # NIL THEN RETURN END;
            l90index := l90index + 1;
            END;
            IF jr90exc # NIL THEN RETURN END;
            l90index2 := l90index2 + 1;
        END;
        IF jr90exc # NIL THEN RETURN END;
        IF (jm90length9009090h9090cStringMaker(l90stringBuilder) > 0) THEN
            jm90putF9039090hTOT9090cLogUtil(this.f90logUtil, jm90toString9009090h9090cStringMaker(l90stringBuilder), l90anyType, jgetf90PROCESS9090cCommonStrings(l90commonStrings));
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90log9029090pOO90rV;

