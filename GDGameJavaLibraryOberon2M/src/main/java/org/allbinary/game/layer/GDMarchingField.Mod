(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.layer*)

(*jclass GDMarchingField extends Object*)
TYPE
  GDMarchingField* = POINTER TO GDMarchingFieldDesc;
  GDMarchingFieldDesc* = RECORD (ObjectDesc)
    f90cellWidth*: LONGREAL;
    f90cellHeight*: LONGREAL;
    f90threshold*: LONGREAL;
    f90outside*: BOOLEAN;
    f90interpolated*: BOOLEAN;
    f90territoryBorder*: LONGREAL;
    f90values*: JObjArray;
    f90width*: INTEGER;
    f90height*: INTEGER;
    f90runs*: JIntArray;
    f90bounds*: JIntArray;
    f90dirty*: BOOLEAN;
    f90hitboxesDirty*: BOOLEAN;
    f90pixels*: JIntArray;
    f90fill*: INTEGER;
    f90firstRow*: INTEGER;
    f90lastRow*: INTEGER;
    f90floodQueue*: JIntArray;
  END;
VAR
  GDMarchingField9090sinit: BOOLEAN;
  GDMarchingField9090sv90EMPTY*: Object;
PROCEDURE GDMarchingField9090sget90EMPTY*(): Object; BEGIN GDMarchingField9090clinit(); RETURN GDMarchingField9090sv90EMPTY END GDMarchingField9090sget90EMPTY;
PROCEDURE GDMarchingField9090sset90EMPTY*(v: Object): Object; BEGIN GDMarchingField9090clinit(); GDMarchingField9090sv90EMPTY := v; RETURN v END GDMarchingField9090sset90EMPTY;
PROCEDURE GDMarchingField9090clinit*();
BEGIN
    IF GDMarchingField9090sinit THEN RETURN END;
    GDMarchingField9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
    GDMarchingField9090sv90EMPTY := GDMarchingField9090new9049090hIIII(0, 0, 1, 1);
    IF jr90exc # NIL THEN RETURN END;
END GDMarchingField9090clinit;
PROCEDURE GDMarchingField9090initFields*(this: GDMarchingField);
BEGIN
    this.f90threshold := 1.0D0;
    this.f90territoryBorder := 19.0D0;
    this.f90runs := jr90newIntArray(0);
    IF jr90exc # NIL THEN RETURN END;
    this.f90bounds := jr90newIntArray(0);
    IF jr90exc # NIL THEN RETURN END;
    this.f90pixels := jr90newIntArray(0);
    IF jr90exc # NIL THEN RETURN END;
    this.f90floodQueue := jr90newIntArray(0);
    IF jr90exc # NIL THEN RETURN END;
END GDMarchingField9090initFields;
PROCEDURE (VAR this: GDMarchingFieldDesc) m90setFill9049090pIIII90rV*(l90red: INTEGER; l90green: INTEGER; l90blue: INTEGER; l90alpha: INTEGER);
BEGIN
        this.f90fill := jr90borI(jr90borI(jr90borI((jr90ishl(l90alpha, 24)), (jr90ishl(l90red, 16))), (jr90ishl(l90green, 8))), l90blue);
        IF jr90exc # NIL THEN RETURN END;
        this.f90pixels := jr90newIntArray((this.f90width * this.f90height));
        IF jr90exc # NIL THEN RETURN END;
        this.f90dirty := TRUE;
END m90setFill9049090pIIII90rV;
PROCEDURE (VAR this: GDMarchingFieldDesc) m90fillOpacity9009090p90rI*(): INTEGER;
BEGIN
        RETURN jr90iushr(this.f90fill, 24);
    RETURN 0;
END m90fillOpacity9009090p90rI;
PROCEDURE (VAR this: GDMarchingFieldDesc) m90setFillColor9019090pI90rV*(l90color: INTEGER);
  VAR
    l90next: INTEGER;
BEGIN
        l90next := jr90borI((jr90bandI(this.f90fill, (-16777216))), (jr90bandI(l90color, 16777215)));
        IF jr90exc # NIL THEN RETURN END;
        IF ((this.f90fill # l90next) & (this.jself # GDMarchingField9090sget90EMPTY())) THEN
            this.f90fill := l90next;
            this.f90dirty := TRUE;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90setFillColor9019090pI90rV;
PROCEDURE (VAR this: GDMarchingFieldDesc) m90setFillOpacity9019090pI90rV*(l90opacity: INTEGER);
  VAR
    l90next: INTEGER;
BEGIN
        l90next := jr90borI((jr90bandI(this.f90fill, 16777215)), (jr90ishl(Math9090s90max9029090hII(0, Math9090s90min9029090hII(255, l90opacity)), 24)));
        IF jr90exc # NIL THEN RETURN END;
        IF ((this.f90fill # l90next) & (this.jself # GDMarchingField9090sget90EMPTY())) THEN
            this.f90fill := l90next;
            this.f90dirty := TRUE;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90setFillOpacity9019090pI90rV;
PROCEDURE (VAR this: GDMarchingFieldDesc) m90threshold9009090p90rD*(): LONGREAL;
BEGIN
        RETURN this.f90threshold;
    RETURN 0.0D0;
END m90threshold9009090p90rD;
PROCEDURE (VAR this: GDMarchingFieldDesc) m90cellWidth9009090p90rD*(): LONGREAL;
BEGIN
        RETURN this.f90cellWidth;
    RETURN 0.0D0;
END m90cellWidth9009090p90rD;
PROCEDURE (VAR this: GDMarchingFieldDesc) m90cellHeight9009090p90rD*(): LONGREAL;
BEGIN
        RETURN this.f90cellHeight;
    RETURN 0.0D0;
END m90cellHeight9009090p90rD;
PROCEDURE (VAR this: GDMarchingFieldDesc) m90fillOutside9009090p90rZ*(): BOOLEAN;
BEGIN
        RETURN this.f90outside;
    RETURN FALSE;
END m90fillOutside9009090p90rZ;
PROCEDURE (VAR this: GDMarchingFieldDesc) m90setInterpolated9019090pZ90rV*(l90value: BOOLEAN);
BEGIN
        this.f90interpolated := l90value;
END m90setInterpolated9019090pZ90rV;
PROCEDURE (VAR this: GDMarchingFieldDesc) m90setThreshold9019090pD90rV*(l90threshold: LONGREAL);
BEGIN
        IF ((this.jself # GDMarchingField9090sget90EMPTY()) & (this.f90threshold # l90threshold)) THEN
            this.f90threshold := l90threshold;
            this.f90dirty := TRUE;
            this.f90hitboxesDirty := TRUE;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90setThreshold9019090pD90rV;
PROCEDURE (VAR this: GDMarchingFieldDesc) m90setFillOutside9019090pZ90rV*(l90value: BOOLEAN);
BEGIN
        IF ((this.jself # GDMarchingField9090sget90EMPTY()) & (this.f90outside # l90value)) THEN
            this.f90outside := l90value;
            this.f90dirty := TRUE;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90setFillOutside9019090pZ90rV;
PROCEDURE (VAR this: GDMarchingFieldDesc) m90setCellSize9029090pDD90rV*(l90width90j1: LONGREAL; l90height90j1: LONGREAL);
BEGIN
        IF (((((this.jself = GDMarchingField9090sget90EMPTY()) OR (l90width90j1 < jr90d(1.0D0))) OR (l90height90j1 < jr90d(1.0D0))) OR Double9090s90isNaN9019090hD(l90width90j1)) OR Double9090s90isNaN9019090hD(l90height90j1)) THEN
            RETURN;
        END;
        IF jr90exc # NIL THEN RETURN END;
        IF ((l90width90j1 # this.f90cellWidth) OR (l90height90j1 # this.f90cellHeight)) THEN
            this.f90cellWidth := l90width90j1;
            this.f90cellHeight := l90height90j1;
            IF this.f90interpolated THEN
                GDMarchingField9090u90clear9009090h(this.jself);
                IF jr90exc # NIL THEN RETURN END;
            END;
            this.f90dirty := TRUE;
            this.f90hitboxesDirty := TRUE;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90setCellSize9029090pDD90rV;
PROCEDURE (VAR this: GDMarchingFieldDesc) m90valueAt9029090pDD90rD*(l90x: LONGREAL; l90y: LONGREAL): LONGREAL;
  VAR
    l90column: INTEGER;
    l90row: INTEGER;
    l90gridX: LONGREAL;
    l90gridY: LONGREAL;
    l90weighted: LONGREAL;
    l90total: LONGREAL;
    l90distance: LONGREAL;
    l90u: INTEGER;
    l90v: INTEGER;
BEGIN
        l90column := jr90d2i(Math9090s90floor9019090hD((l90x / this.f90cellWidth)));
        IF jr90exc # NIL THEN RETURN 0.0 END;
        l90row := jr90d2i(Math9090s90floor9019090hD((l90y / this.f90cellHeight)));
        IF jr90exc # NIL THEN RETURN 0.0 END;
        IF ((((l90row < 0) OR (l90column < 0)) OR (l90row >= jr90alen(this.f90values))) OR (l90column >= jr90alen(jr90toDoubleArray(this.f90values.a[0])))) THEN
            RETURN 0.0D0;
        END;
        IF jr90exc # NIL THEN RETURN 0.0 END;
        IF (~this.f90interpolated) THEN
            RETURN this.f90values.a[l90row](JDoubleArray).a[l90column];
        END;
        IF jr90exc # NIL THEN RETURN 0.0 END;
        IF (((l90row + 1) >= GDMarchingField9090u90rows9009090h(this.jself)) OR ((l90column + 1) >= GDMarchingField9090u90columns9009090h(this.jself))) THEN
            RETURN 0.0D0;
        END;
        IF jr90exc # NIL THEN RETURN 0.0 END;
        l90gridX := (l90x / this.f90cellWidth);
        IF jr90exc # NIL THEN RETURN 0.0 END;
        l90gridY := (l90y / this.f90cellHeight);
        IF jr90exc # NIL THEN RETURN 0.0 END;
        l90weighted := 0.0D0;
        l90total := 0.0D0;
        l90v := l90row;
        WHILE (l90v <= (l90row + 1)) DO
            IF jr90exc # NIL THEN RETURN 0.0 END;
            l90u := l90column;
        WHILE (l90u <= (l90column + 1)) DO
            IF jr90exc # NIL THEN RETURN 0.0 END;
                l90distance := Math9090s90hypot9029090hDD((jr90d(jr90d(l90u)) - l90gridX), (jr90d(jr90d(l90v)) - l90gridY));
                IF jr90exc # NIL THEN RETURN 0.0 END;
                IF (l90distance = jr90d(0.0D0)) THEN
                    RETURN this.f90values.a[l90v](JDoubleArray).a[l90u];
                END;
                IF jr90exc # NIL THEN RETURN 0.0 END;
                l90weighted := (l90weighted + (this.f90values.a[l90v](JDoubleArray).a[l90u] / l90distance));
                IF jr90exc # NIL THEN RETURN 0.0 END;
                l90total := (l90total + (jr90d(1.0D0) / l90distance));
                IF jr90exc # NIL THEN RETURN 0.0 END;
            l90u := l90u + 1;
            END;
            IF jr90exc # NIL THEN RETURN 0.0 END;
            l90v := l90v + 1;
        END;
        IF jr90exc # NIL THEN RETURN 0.0 END;
        RETURN (l90weighted / l90total);
    RETURN 0.0D0;
END m90valueAt9029090pDD90rD;
PROCEDURE (VAR this: GDMarchingFieldDesc) m90contains9029090pDD90rZ*(l90x: LONGREAL; l90y: LONGREAL): BOOLEAN;
BEGIN
        IF (this.f90interpolated & this.f90outside) THEN
            RETURN (GDMarchingField9090u90valueAt9029090hDD(this.jself, l90x, l90y) < this.f90threshold);
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        RETURN (GDMarchingField9090u90valueAt9029090hDD(this.jself, l90x, l90y) > this.f90threshold);
    RETURN FALSE;
END m90contains9029090pDD90rZ;
PROCEDURE (VAR this: GDMarchingFieldDesc) m90initializeTerritory9019090pD90rV*(l90border: LONGREAL);
BEGIN
        IF (this.jself = GDMarchingField9090sget90EMPTY()) THEN
            RETURN;
        END;
        IF jr90exc # NIL THEN RETURN END;
        this.f90territoryBorder := l90border;
        GDMarchingField9090u90clear9009090h(this.jself);
        IF jr90exc # NIL THEN RETURN END;
        GDMarchingField9090u90stroke9079090hIIIIDDZ(this.jself, 0, 0, this.f90width, 0, l90border, 1.5D0, FALSE);
        IF jr90exc # NIL THEN RETURN END;
        GDMarchingField9090u90stroke9079090hIIIIDDZ(this.jself, this.f90width, 0, this.f90width, this.f90height, l90border, 1.5D0, FALSE);
        IF jr90exc # NIL THEN RETURN END;
        GDMarchingField9090u90stroke9079090hIIIIDDZ(this.jself, this.f90width, this.f90height, 0, this.f90height, l90border, 1.5D0, FALSE);
        IF jr90exc # NIL THEN RETURN END;
        GDMarchingField9090u90stroke9079090hIIIIDDZ(this.jself, 0, this.f90height, 0, 0, l90border, 1.5D0, FALSE);
        IF jr90exc # NIL THEN RETURN END;
        GDMarchingField9090u90draw9009090h(this.jself);
        IF jr90exc # NIL THEN RETURN END;
        GDMarchingField9090u90updateHitboxes9009090h(this.jself);
        IF jr90exc # NIL THEN RETURN END;
END m90initializeTerritory9019090pD90rV;
PROCEDURE (VAR this: GDMarchingFieldDesc) m90completion9009090p90rI*(): INTEGER;
  VAR
    l90start: LONGREAL;
    l90strideX: LONGREAL;
    l90strideY: LONGREAL;
    l90count: INTEGER;
    l90x90j1: INTEGER;
    l90y90j1: INTEGER;
BEGIN
        l90start := (this.f90territoryBorder * 1.5D0);
        IF jr90exc # NIL THEN RETURN 0 END;
        l90strideX := (((jr90d(jr90d(this.f90width)) - (jr90d(2.0D0) * l90start))) / jr90d(9.0D0));
        IF jr90exc # NIL THEN RETURN 0 END;
        l90strideY := (((jr90d(jr90d(this.f90height)) - (jr90d(2.0D0) * l90start))) / jr90d(9.0D0));
        IF jr90exc # NIL THEN RETURN 0 END;
        l90count := 0;
        l90y90j1 := 0;
        WHILE (l90y90j1 < 10) DO
            IF jr90exc # NIL THEN RETURN 0 END;
            l90x90j1 := 0;
        WHILE (l90x90j1 < 10) DO
            IF jr90exc # NIL THEN RETURN 0 END;
                IF (GDMarchingField9090u90valueAt9029090hDD(this.jself, (l90start + (jr90d(jr90d(l90x90j1)) * l90strideX)), (l90start + (jr90d(jr90d(l90y90j1)) * l90strideY))) > jr90d(1.0D0)) THEN
                    l90count := l90count + 1;
                END;
                IF jr90exc # NIL THEN RETURN 0 END;
            l90x90j1 := l90x90j1 + 1;
            END;
            IF jr90exc # NIL THEN RETURN 0 END;
            l90y90j1 := l90y90j1 + 1;
        END;
        IF jr90exc # NIL THEN RETURN 0 END;
        RETURN l90count;
    RETURN 0;
END m90completion9009090p90rI;
PROCEDURE (VAR this: GDMarchingFieldDesc) m90visit9069090pIIDDZI90rI*(l90x90j1: INTEGER; l90y90j1: INTEGER; l90threshold: LONGREAL; l90fillValue: LONGREAL; l90erase: BOOLEAN; l90count: INTEGER): INTEGER;
  VAR
    l90old: LONGREAL;
  PROCEDURE jif90N74305(): BOOLEAN;
  BEGIN
    IF l90erase THEN RETURN (l90old <= l90threshold) ELSE RETURN (l90old >= l90threshold) END;
  END jif90N74305;
BEGIN
        IF ((((l90x90j1 < 0) OR (l90x90j1 >= GDMarchingField9090u90columns9009090h(this.jself))) OR (l90y90j1 < 0)) OR (l90y90j1 >= GDMarchingField9090u90rows9009090h(this.jself))) THEN
            RETURN l90count;
        END;
        IF jr90exc # NIL THEN RETURN 0 END;
        l90old := this.f90values.a[l90y90j1](JDoubleArray).a[l90x90j1];
        IF jr90exc # NIL THEN RETURN 0 END;
        IF ((l90old = l90fillValue) OR (jif90N74305())) THEN
            RETURN l90count;
        END;
        IF jr90exc # NIL THEN RETURN 0 END;
        this.f90values.a[l90y90j1](JDoubleArray).a[l90x90j1] := l90fillValue;
        IF jr90exc # NIL THEN RETURN 0 END;
        this.f90floodQueue.a[l90count] := ((l90y90j1 * GDMarchingField9090u90columns9009090h(this.jself)) + l90x90j1);
        IF jr90exc # NIL THEN RETURN 0 END;
        RETURN (l90count + 1);
    RETURN 0;
END m90visit9069090pIIDDZI90rI;
PROCEDURE (VAR this: GDMarchingFieldDesc) m90flood9069090pDDDDDZ90rV*(l90originX: LONGREAL; l90originY: LONGREAL; l90limit: LONGREAL; l90thickness: LONGREAL; l90cappingRatio: LONGREAL; l90erase: BOOLEAN);
  VAR
    l90columns: INTEGER;
    l90rows: INTEGER;
    l90radius: LONGREAL;
    l90fillValue: LONGREAL;
    l90count: INTEGER;
    l90x90j1: INTEGER;
    l90y90j1: INTEGER;
    l90i: INTEGER;
  PROCEDURE jif90N749976(): LONGREAL;
  BEGIN
    IF l90erase THEN RETURN 0 ELSE RETURN Math9090s90max9029090hDD(l90limit, (((l90radius * l90radius) * jr90d(1024.0D0)) * jr90d(1024.0D0))) END;
  END jif90N749976;
BEGIN
        IF (this.jself = GDMarchingField9090sget90EMPTY()) THEN
            RETURN;
        END;
        IF jr90exc # NIL THEN RETURN END;
        l90columns := GDMarchingField9090u90columns9009090h(this.jself);
        IF jr90exc # NIL THEN RETURN END;
        l90rows := GDMarchingField9090u90rows9009090h(this.jself);
        IF jr90exc # NIL THEN RETURN END;
        IF (jr90alen(this.f90floodQueue) < (l90rows * l90columns)) THEN
            this.f90floodQueue := jr90newIntArray((l90rows * l90columns));
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        l90radius := (l90thickness / this.f90cellWidth);
        IF jr90exc # NIL THEN RETURN END;
        l90fillValue := jif90N749976();
        IF jr90exc # NIL THEN RETURN END;
        l90count := GDMarchingField9090u90visit9069090hIIDDZI(this.jself, jr90l2i(Math9090s90round9019090hD((l90originX / this.f90cellWidth))), jr90l2i(Math9090s90round9019090hD((l90originY / this.f90cellHeight))), l90limit, l90fillValue, l90erase, 0);
        IF jr90exc # NIL THEN RETURN END;
        IF (l90count = 0) THEN
            RETURN;
        END;
        IF jr90exc # NIL THEN RETURN END;
        l90i := 0;
        WHILE (l90i < l90count) DO
            IF jr90exc # NIL THEN RETURN END;
            l90x90j1 := jr90irem(this.f90floodQueue.a[l90i], l90columns);
            IF jr90exc # NIL THEN RETURN END;
            l90y90j1 := jr90idiv(this.f90floodQueue.a[l90i], l90columns);
            IF jr90exc # NIL THEN RETURN END;
            l90count := GDMarchingField9090u90visit9069090hIIDDZI(this.jself, (l90x90j1 - 1), l90y90j1, l90limit, l90fillValue, l90erase, l90count);
            IF jr90exc # NIL THEN RETURN END;
            l90count := GDMarchingField9090u90visit9069090hIIDDZI(this.jself, (l90x90j1 + 1), l90y90j1, l90limit, l90fillValue, l90erase, l90count);
            IF jr90exc # NIL THEN RETURN END;
            l90count := GDMarchingField9090u90visit9069090hIIDDZI(this.jself, l90x90j1, (l90y90j1 - 1), l90limit, l90fillValue, l90erase, l90count);
            IF jr90exc # NIL THEN RETURN END;
            l90count := GDMarchingField9090u90visit9069090hIIDDZI(this.jself, l90x90j1, (l90y90j1 + 1), l90limit, l90fillValue, l90erase, l90count);
            IF jr90exc # NIL THEN RETURN END;
            l90i := l90i + 1;
        END;
        IF jr90exc # NIL THEN RETURN END;
        IF ((l90cappingRatio > jr90d(0.0D0)) & (l90thickness > jr90d(0.0D0))) THEN
            l90i := 0;
            WHILE (l90i < l90count) DO
                IF jr90exc # NIL THEN RETURN END;
                l90x90j1 := jr90irem(this.f90floodQueue.a[l90i], l90columns);
                IF jr90exc # NIL THEN RETURN END;
                l90y90j1 := jr90idiv(this.f90floodQueue.a[l90i], l90columns);
                IF jr90exc # NIL THEN RETURN END;
                IF ((((((l90x90j1 > 0) & (this.f90values.a[l90y90j1](JDoubleArray).a[(l90x90j1 - 1)] # l90fillValue))) OR ((((l90x90j1 + 1) < l90columns) & (this.f90values.a[l90y90j1](JDoubleArray).a[(l90x90j1 + 1)] # l90fillValue)))) OR (((l90y90j1 > 0) & (this.f90values.a[(l90y90j1 - 1)](JDoubleArray).a[l90x90j1] # l90fillValue)))) OR ((((l90y90j1 + 1) < l90rows) & (this.f90values.a[(l90y90j1 + 1)](JDoubleArray).a[l90x90j1] # l90fillValue)))) THEN
                    GDMarchingField9090u90stroke9079090hDDDDDDZ(this.jself, (jr90d(jr90d(l90x90j1)) * this.f90cellWidth), (jr90d(jr90d(l90y90j1)) * this.f90cellHeight), (jr90d(jr90d(l90x90j1)) * this.f90cellWidth), (jr90d(jr90d(l90y90j1)) * this.f90cellHeight), l90thickness, l90cappingRatio, l90erase);
                    IF jr90exc # NIL THEN RETURN END;
                    this.f90values.a[l90y90j1](JDoubleArray).a[l90x90j1] := l90fillValue;
                    IF jr90exc # NIL THEN RETURN END;
                END;
                IF jr90exc # NIL THEN RETURN END;
                l90i := l90i + 1;
            END;
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        this.f90dirty := TRUE;
        this.f90hitboxesDirty := TRUE;
END m90flood9069090pDDDDDZ90rV;
PROCEDURE (VAR this: GDMarchingFieldDesc) m90width9009090p90rI*(): INTEGER;
BEGIN
        RETURN this.f90width;
    RETURN 0;
END m90width9009090p90rI;
PROCEDURE (VAR this: GDMarchingFieldDesc) m90height9009090p90rI*(): INTEGER;
BEGIN
        RETURN this.f90height;
    RETURN 0;
END m90height9009090p90rI;
PROCEDURE (VAR this: GDMarchingFieldDesc) m90columns9009090p90rI*(): INTEGER;
BEGIN
        RETURN jr90alen(jr90toDoubleArray(this.f90values.a[0]));
    RETURN 0;
END m90columns9009090p90rI;
PROCEDURE (VAR this: GDMarchingFieldDesc) m90rows9009090p90rI*(): INTEGER;
BEGIN
        RETURN jr90alen(this.f90values);
    RETURN 0;
END m90rows9009090p90rI;
PROCEDURE (VAR this: GDMarchingFieldDesc) m90setGridValue9039090pIID90rV*(l90column: INTEGER; l90row: INTEGER; l90value90j1: LONGREAL);
BEGIN
        IF (((((this.jself = GDMarchingField9090sget90EMPTY()) OR (l90column < 0)) OR (l90row < 0)) OR (l90column >= GDMarchingField9090u90columns9009090h(this.jself))) OR (l90row >= GDMarchingField9090u90rows9009090h(this.jself))) THEN
            RETURN;
        END;
        IF jr90exc # NIL THEN RETURN END;
        IF (this.f90values.a[l90row](JDoubleArray).a[l90column] # l90value90j1) THEN
            this.f90values.a[l90row](JDoubleArray).a[l90column] := l90value90j1;
            IF jr90exc # NIL THEN RETURN END;
            this.f90dirty := TRUE;
            this.f90hitboxesDirty := TRUE;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90setGridValue9039090pIID90rV;
PROCEDURE (VAR this: GDMarchingFieldDesc) m90transform9029090pDD90rV*(l90coefficient: LONGREAL; l90offset: LONGREAL);
  VAR
    l90x90j1: INTEGER;
    l90row90j1: JDoubleArray;
    jfi90N774699: INTEGER;
    jfit90N774699: JObjArray;
  PROCEDURE jif90N77512(): LONGREAL;
  BEGIN
    IF (l90coefficient = jr90d(0.0D0)) THEN RETURN l90offset ELSE RETURN ((l90coefficient * l90row90j1.a[l90x90j1]) + l90offset) END;
  END jif90N77512;
BEGIN
        IF (this.jself = GDMarchingField9090sget90EMPTY()) THEN
            RETURN;
        END;
        IF jr90exc # NIL THEN RETURN END;
        jfit90N774699 := this.f90values;
        jfi90N774699 := 0;
        LOOP
            IF jfi90N774699 >= jfit90N774699.jlen THEN EXIT END;
            l90row90j1 := jr90toDoubleArray(jfit90N774699.a[jfi90N774699]); jfi90N774699 := jfi90N774699 + 1;
            IF jr90exc # NIL THEN RETURN END;
            l90x90j1 := 0;
            WHILE (l90x90j1 < jr90alen(l90row90j1)) DO
                IF jr90exc # NIL THEN RETURN END;
                l90row90j1.a[l90x90j1] := jif90N77512();
                IF jr90exc # NIL THEN RETURN END;
                l90x90j1 := l90x90j1 + 1;
            END;
            IF jr90exc # NIL THEN RETURN END;
        END;
        this.f90dirty := TRUE;
        this.f90hitboxesDirty := TRUE;
END m90transform9029090pDD90rV;
PROCEDURE (VAR this: GDMarchingFieldDesc) m90clamp9029090pDD90rV*(l90minimum: LONGREAL; l90maximum: LONGREAL);
  VAR
    l90x90j1: INTEGER;
    l90row90j1: JDoubleArray;
    jfi90N77862: INTEGER;
    jfit90N77862: JObjArray;
BEGIN
        IF (this.jself = GDMarchingField9090sget90EMPTY()) THEN
            RETURN;
        END;
        IF jr90exc # NIL THEN RETURN END;
        jfit90N77862 := this.f90values;
        jfi90N77862 := 0;
        LOOP
            IF jfi90N77862 >= jfit90N77862.jlen THEN EXIT END;
            l90row90j1 := jr90toDoubleArray(jfit90N77862.a[jfi90N77862]); jfi90N77862 := jfi90N77862 + 1;
            IF jr90exc # NIL THEN RETURN END;
            l90x90j1 := 0;
            WHILE (l90x90j1 < jr90alen(l90row90j1)) DO
                IF jr90exc # NIL THEN RETURN END;
                l90row90j1.a[l90x90j1] := Math9090s90max9029090hDD(l90minimum, Math9090s90min9029090hDD(l90maximum, l90row90j1.a[l90x90j1]));
                IF jr90exc # NIL THEN RETURN END;
                l90x90j1 := l90x90j1 + 1;
            END;
            IF jr90exc # NIL THEN RETURN END;
        END;
        this.f90dirty := TRUE;
        this.f90hitboxesDirty := TRUE;
END m90clamp9029090pDD90rV;
(*jparams GDMarchingField__s_combine_3__pDDT _,_,String*)
PROCEDURE GDMarchingField9090s90combine9039090pDDT*(l90old: LONGREAL; l90value90j1: LONGREAL; l90operation: Object): LONGREAL;
  VAR
    jsw90N78216: Object;
    jswcont90N78216: BOOLEAN;
BEGIN
    GDMarchingField9090clinit();
    IF jr90exc # NIL THEN RETURN 0.0 END;
        jswcont90N78216 := FALSE;
        jsw90N78216 := l90operation;
        LOOP
            IF FALSE THEN
            ELSIF (jsw90N78216 = jr90str("Addition")) THEN
                RETURN (l90old + l90value90j1);
            ELSIF (jsw90N78216 = jr90str("Subtraction")) THEN
                RETURN (l90old - l90value90j1);
            ELSIF (jsw90N78216 = jr90str("Multiplication")) THEN
                RETURN (l90old * l90value90j1);
            ELSIF (jsw90N78216 = jr90str("Minimum")) THEN
                RETURN Math9090s90min9029090hDD(l90old, l90value90j1);
            ELSE
                RETURN Math9090s90max9029090hDD(l90old, l90value90j1);
            END;
            IF jr90exc # NIL THEN RETURN 0.0 END;
            EXIT;
        END;
    RETURN 0.0D0;
END GDMarchingField9090s90combine9039090pDDT;
(*jparams GDMarchingField__m_hill_7__pDDDDDDT_rV _,_,_,_,_,_,String*)
PROCEDURE (VAR this: GDMarchingFieldDesc) m90hill9079090pDDDDDDT90rV*(l90centerX: LONGREAL; l90centerY: LONGREAL; l90height90j1: LONGREAL; l90radius: LONGREAL; l90opacity90j1: LONGREAL; l90cappingRatio: LONGREAL; l90operation: Object);
  VAR
    l90peak: LONGREAL;
    l90scale: LONGREAL;
    l90reach: LONGREAL;
    l90firstX: INTEGER;
    l90lastX: INTEGER;
    l90firstY: INTEGER;
    l90lastY: INTEGER;
    l90dy: LONGREAL;
    l90dx: LONGREAL;
    l90distanceSquared: LONGREAL;
    l90strength: LONGREAL;
    l90x90j1: INTEGER;
    l90y90j1: INTEGER;
BEGIN
        IF ((this.jself = GDMarchingField9090sget90EMPTY()) OR (l90radius <= jr90d(0.0D0))) THEN
            RETURN;
        END;
        IF jr90exc # NIL THEN RETURN END;
        l90peak := Math9090s90max9029090hID(1, l90height90j1);
        IF jr90exc # NIL THEN RETURN END;
        l90scale := (((Math9090s90log9019090hD(l90peak) * this.f90cellWidth) * this.f90cellWidth) / ((l90radius * l90radius)));
        IF jr90exc # NIL THEN RETURN END;
        l90reach := (l90radius * l90cappingRatio);
        IF jr90exc # NIL THEN RETURN END;
        l90firstX := Math9090s90max9029090hII(0, jr90d2i(Math9090s90floor9019090hD((((l90centerX - l90reach)) / this.f90cellWidth))));
        IF jr90exc # NIL THEN RETURN END;
        l90lastX := Math9090s90min9029090hII((GDMarchingField9090u90columns9009090h(this.jself) - 1), jr90d2i(Math9090s90ceil9019090hD((((l90centerX + l90reach)) / this.f90cellWidth))));
        IF jr90exc # NIL THEN RETURN END;
        l90firstY := Math9090s90max9029090hII(0, jr90d2i(Math9090s90floor9019090hD((((l90centerY - l90reach)) / this.f90cellHeight))));
        IF jr90exc # NIL THEN RETURN END;
        l90lastY := Math9090s90min9029090hII((GDMarchingField9090u90rows9009090h(this.jself) - 1), jr90d2i(Math9090s90ceil9019090hD((((l90centerY + l90reach)) / this.f90cellHeight))));
        IF jr90exc # NIL THEN RETURN END;
        l90y90j1 := l90firstY;
        WHILE (l90y90j1 <= l90lastY) DO
            IF jr90exc # NIL THEN RETURN END;
            l90dy := (jr90d(jr90d(l90y90j1)) - (l90centerY / this.f90cellHeight));
            IF jr90exc # NIL THEN RETURN END;
            l90x90j1 := l90firstX;
        WHILE (l90x90j1 <= l90lastX) DO
            IF jr90exc # NIL THEN RETURN END;
                l90dx := (jr90d(jr90d(l90x90j1)) - (l90centerX / this.f90cellWidth));
                IF jr90exc # NIL THEN RETURN END;
                l90distanceSquared := Math9090s90max9029090hDD((1.0D0 / jr90d(jr90d(((1024 * 1024))))), ((l90dx * l90dx) + (l90dy * l90dy)));
                IF jr90exc # NIL THEN RETURN END;
                l90strength := ((l90opacity90j1 * l90peak) * Math9090s90exp9019090hD(((-l90distanceSquared) * l90scale)));
                IF jr90exc # NIL THEN RETURN END;
                GDMarchingField9090u90setGridValue9039090hIID(this.jself, l90x90j1, l90y90j1, GDMarchingField9090s90combine9039090hDDT(this.f90values.a[l90y90j1](JDoubleArray).a[l90x90j1], l90strength, l90operation));
                IF jr90exc # NIL THEN RETURN END;
            l90x90j1 := l90x90j1 + 1;
            END;
            IF jr90exc # NIL THEN RETURN END;
            l90y90j1 := l90y90j1 + 1;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90hill9079090pDDDDDDT90rV;
PROCEDURE (VAR this: GDMarchingFieldDesc) m90normal9039090pDDI90rD*(l90pointX: LONGREAL; l90pointY: LONGREAL; l90component: INTEGER): LONGREAL;
  VAR
    l90gridX: LONGREAL;
    l90gridY: LONGREAL;
    l90column: INTEGER;
    l90row: INTEGER;
    l90nx: LONGREAL;
    l90ny: LONGREAL;
    l90nz: LONGREAL;
    l90z: LONGREAL;
    l90left: LONGREAL;
    l90right: LONGREAL;
    l90top: LONGREAL;
    l90bottom: LONGREAL;
    l90l: LONGREAL;
    l90r: LONGREAL;
    l90t: LONGREAL;
    l90b: LONGREAL;
    l90distance: LONGREAL;
    l90weight: LONGREAL;
    l90x90j1: INTEGER;
    l90y90j1: INTEGER;
    l90length: LONGREAL;
  PROCEDURE ^ jif90N80326(): LONGREAL;
  PROCEDURE ^ jif90N81582(): LONGREAL;
  PROCEDURE ^ jif90N82271(): LONGREAL;
  PROCEDURE ^ jif90N82314(): LONGREAL;
  PROCEDURE ^ jif90N82334(): LONGREAL;
  PROCEDURE jif90N80326(): LONGREAL;
  BEGIN
    IF (l90component = 2) THEN RETURN 1 ELSE RETURN 0 END;
  END jif90N80326;
  PROCEDURE jif90N81582(): LONGREAL;
  BEGIN
    IF (l90distance = jr90d(0.0D0)) THEN RETURN 1 ELSE RETURN (jr90d(1.0D0) / l90distance) END;
  END jif90N81582;
  PROCEDURE jif90N82271(): LONGREAL;
  BEGIN
    IF (l90component = 2) THEN RETURN 1 ELSE RETURN 0 END;
  END jif90N82271;
  PROCEDURE jif90N82314(): LONGREAL;
  BEGIN
    IF (l90component = 0) THEN RETURN l90nx ELSE RETURN jif90N82334() END;
  END jif90N82314;
  PROCEDURE jif90N82334(): LONGREAL;
  BEGIN
    IF (l90component = 1) THEN RETURN l90ny ELSE RETURN l90nz END;
  END jif90N82334;
BEGIN
        IF ((((l90pointX < jr90d(0.0D0)) OR (l90pointY < jr90d(0.0D0))) OR (l90pointX > jr90d(jr90d(this.f90width)))) OR (l90pointY > jr90d(jr90d(this.f90height)))) THEN
            RETURN 0.0D0;
        END;
        IF jr90exc # NIL THEN RETURN 0.0 END;
        IF ((GDMarchingField9090u90rows9009090h(this.jself) < 3) OR (GDMarchingField9090u90columns9009090h(this.jself) < 3)) THEN
            RETURN jr90d(jif90N80326());
        END;
        IF jr90exc # NIL THEN RETURN 0.0 END;
        l90gridX := Math9090s90max9029090hID(1, Math9090s90min9029090hID((GDMarchingField9090u90columns9009090h(this.jself) - 2), (l90pointX / this.f90cellWidth)));
        IF jr90exc # NIL THEN RETURN 0.0 END;
        l90gridY := Math9090s90max9029090hID(1, Math9090s90min9029090hID((GDMarchingField9090u90rows9009090h(this.jself) - 2), (l90pointY / this.f90cellHeight)));
        IF jr90exc # NIL THEN RETURN 0.0 END;
        l90column := jr90d2i(l90gridX);
        IF jr90exc # NIL THEN RETURN 0.0 END;
        l90row := jr90d2i(l90gridY);
        IF jr90exc # NIL THEN RETURN 0.0 END;
        l90nx := 0.0D0;
        l90ny := 0.0D0;
        l90nz := 0.0D0;
        l90y90j1 := l90row;
        WHILE (jr90d(jr90d(l90y90j1)) <= Math9090s90ceil9019090hD(l90gridY)) DO
            IF jr90exc # NIL THEN RETURN 0.0 END;
            l90x90j1 := l90column;
        WHILE (jr90d(jr90d(l90x90j1)) <= Math9090s90ceil9019090hD(l90gridX)) DO
            IF jr90exc # NIL THEN RETURN 0.0 END;
                l90z := this.f90values.a[l90y90j1](JDoubleArray).a[l90x90j1];
                IF jr90exc # NIL THEN RETURN 0.0 END;
                l90left := (this.f90values.a[l90y90j1](JDoubleArray).a[(l90x90j1 - 1)] - l90z);
                IF jr90exc # NIL THEN RETURN 0.0 END;
                l90right := (this.f90values.a[l90y90j1](JDoubleArray).a[(l90x90j1 + 1)] - l90z);
                IF jr90exc # NIL THEN RETURN 0.0 END;
                l90top := (this.f90values.a[(l90y90j1 - 1)](JDoubleArray).a[l90x90j1] - l90z);
                IF jr90exc # NIL THEN RETURN 0.0 END;
                l90bottom := (this.f90values.a[(l90y90j1 + 1)](JDoubleArray).a[l90x90j1] - l90z);
                IF jr90exc # NIL THEN RETURN 0.0 END;
                l90l := (jr90d(1.0D0) / Math9090s90hypot9029090hID(1, l90left));
                IF jr90exc # NIL THEN RETURN 0.0 END;
                l90r := (jr90d(1.0D0) / Math9090s90hypot9029090hID(1, l90right));
                IF jr90exc # NIL THEN RETURN 0.0 END;
                l90t := (jr90d(1.0D0) / Math9090s90hypot9029090hID(1, l90top));
                IF jr90exc # NIL THEN RETURN 0.0 END;
                l90b := (jr90d(1.0D0) / Math9090s90hypot9029090hID(1, l90bottom));
                IF jr90exc # NIL THEN RETURN 0.0 END;
                l90distance := Math9090s90hypot9029090hDD((l90gridX - jr90d(jr90d(l90x90j1))), (l90gridY - jr90d(jr90d(l90y90j1))));
                IF jr90exc # NIL THEN RETURN 0.0 END;
                l90weight := jif90N81582();
                IF jr90exc # NIL THEN RETURN 0.0 END;
                l90nx := (l90nx + (((((l90left * l90l) - (l90right * l90r))) * ((l90t + l90b))) * l90weight));
                IF jr90exc # NIL THEN RETURN 0.0 END;
                l90ny := (l90ny + (((((l90top * l90t) - (l90bottom * l90b))) * ((l90l + l90r))) * l90weight));
                IF jr90exc # NIL THEN RETURN 0.0 END;
                l90nz := (l90nz + ((((l90l + l90r)) * ((l90t + l90b))) * l90weight));
                IF jr90exc # NIL THEN RETURN 0.0 END;
            l90x90j1 := l90x90j1 + 1;
            END;
            IF jr90exc # NIL THEN RETURN 0.0 END;
            l90y90j1 := l90y90j1 + 1;
        END;
        IF jr90exc # NIL THEN RETURN 0.0 END;
        l90length := Math9090s90sqrt9019090hD((((l90nx * l90nx) + (l90ny * l90ny)) + (l90nz * l90nz)));
        IF jr90exc # NIL THEN RETURN 0.0 END;
        IF (l90length = jr90d(0.0D0)) THEN
            RETURN jr90d(jif90N82271());
        END;
        IF jr90exc # NIL THEN RETURN 0.0 END;
        RETURN ((jif90N82314()) / l90length);
    RETURN 0.0D0;
END m90normal9039090pDDI90rD;
(*jparams GDMarchingField__m_merge_2__pOT_rV GDMarchingField,String*)
PROCEDURE (VAR this: GDMarchingFieldDesc) m90merge9029090pOT90rV*(l90source: Object; l90operation: Object);
  VAR
    l90rows: INTEGER;
    l90columns: INTEGER;
    l90output: JDoubleArray;
    l90input: JDoubleArray;
    l90old: LONGREAL;
    l90value90j1: LONGREAL;
    l90column: INTEGER;
    l90row: INTEGER;
BEGIN
        IF ((this.jself = GDMarchingField9090sget90EMPTY()) OR (l90source = GDMarchingField9090sget90EMPTY())) THEN
            RETURN;
        END;
        IF jr90exc # NIL THEN RETURN END;
        l90rows := Math9090s90min9029090hII(jr90alen(this.f90values), jr90alen(jgetf90values9090cGDMarchingField(l90source)));
        IF jr90exc # NIL THEN RETURN END;
        l90columns := Math9090s90min9029090hII(jr90alen(jr90toDoubleArray(this.f90values.a[0])), jr90alen(jr90toDoubleArray(jr90elemObjArray(jgetf90values9090cGDMarchingField(l90source), 0))));
        IF jr90exc # NIL THEN RETURN END;
        l90row := 0;
        WHILE (l90row < l90rows) DO
            IF jr90exc # NIL THEN RETURN END;
            l90output := jr90toDoubleArray(this.f90values.a[l90row]);
            IF jr90exc # NIL THEN RETURN END;
            l90input := jr90toDoubleArray(jr90elemObjArray(jgetf90values9090cGDMarchingField(l90source), l90row));
            IF jr90exc # NIL THEN RETURN END;
            l90column := 0;
        WHILE (l90column < l90columns) DO
            IF jr90exc # NIL THEN RETURN END;
                l90old := l90output.a[l90column];
                l90value90j1 := l90input.a[l90column];
                l90output.a[l90column] := GDMarchingField9090s90combine9039090hDDT(l90old, l90value90j1, l90operation);
                IF jr90exc # NIL THEN RETURN END;
                IF (l90output.a[l90column] # l90old) THEN
                    this.f90dirty := TRUE;
                    this.f90hitboxesDirty := TRUE;
                END;
                IF jr90exc # NIL THEN RETURN END;
            l90column := l90column + 1;
            END;
            IF jr90exc # NIL THEN RETURN END;
            l90row := l90row + 1;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90merge9029090pOT90rV;
PROCEDURE (VAR this: GDMarchingFieldDesc) m90clear9009090p90rV*();
  VAR
    l90columns: INTEGER;
    l90rows: INTEGER;
    l90row90j1: JDoubleArray;
    jfi90N83636: INTEGER;
    jfit90N83636: JObjArray;
BEGIN
        l90columns := (1 + jr90d2i(Math9090s90ceil9019090hD((jr90d(jr90d(this.f90width)) / this.f90cellWidth))));
        IF jr90exc # NIL THEN RETURN END;
        l90rows := (1 + jr90d2i(Math9090s90ceil9019090hD((jr90d(jr90d(this.f90height)) / this.f90cellHeight))));
        IF jr90exc # NIL THEN RETURN END;
        IF ((jr90alen(this.f90values) # l90rows) OR (jr90alen(jr90toDoubleArray(this.f90values.a[0])) # l90columns)) THEN
            this.f90values := jr90newDoubleArray2(l90rows, l90columns);
            IF jr90exc # NIL THEN RETURN END;
        ELSE
            jfit90N83636 := this.f90values;
            jfi90N83636 := 0;
            LOOP
                IF jfi90N83636 >= jfit90N83636.jlen THEN EXIT END;
                l90row90j1 := jr90toDoubleArray(jfit90N83636.a[jfi90N83636]); jfi90N83636 := jfi90N83636 + 1;
                IF jr90exc # NIL THEN RETURN END;
                Arrays9090s90fill9029090hADD(l90row90j1, 0.0D0);
                IF jr90exc # NIL THEN RETURN END;
            END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        this.f90dirty := TRUE;
        this.f90hitboxesDirty := TRUE;
END m90clear9009090p90rV;
PROCEDURE GDMarchingField9090init9049090pIIII*(this: GDMarchingField; l90width: INTEGER; l90height: INTEGER; l90cellWidth90j1: INTEGER; l90cellHeight90j1: INTEGER);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDMarchingField9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
        this.f90width := l90width;
        this.f90height := l90height;
        this.f90cellWidth := Math9090s90max9029090hII(1, l90cellWidth90j1);
        IF jr90exc # NIL THEN RETURN END;
        this.f90cellHeight := Math9090s90max9029090hII(1, l90cellHeight90j1);
        IF jr90exc # NIL THEN RETURN END;
        this.f90values := jr90newDoubleArray2((1 + jr90d2i(Math9090s90ceil9019090hD((jr90d(jr90d(l90height)) / this.f90cellHeight)))), (1 + jr90d2i(Math9090s90ceil9019090hD((jr90d(jr90d(l90width)) / this.f90cellWidth)))));
        IF jr90exc # NIL THEN RETURN END;
END GDMarchingField9090init9049090pIIII;
PROCEDURE GDMarchingField9090new9049090pIIII*(l90width: INTEGER; l90height: INTEGER; l90cellWidth90j1: INTEGER; l90cellHeight90j1: INTEGER): Object;
  VAR this: GDMarchingField;
BEGIN
    GDMarchingField9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDMarchingField9090init9049090pIIII(this, l90width, l90height, l90cellWidth90j1, l90cellHeight90j1);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDMarchingField9090new9049090pIIII;
PROCEDURE (VAR this: GDMarchingFieldDesc) m90stroke9079090pDDDDDDZ90rV*(l90startX: LONGREAL; l90startY: LONGREAL; l90endX: LONGREAL; l90endY: LONGREAL; l90radius: LONGREAL; l90cap: LONGREAL; l90erase: BOOLEAN);
BEGIN
        GDMarchingField9090u90stroke9089090hDDDDDDZZ(this.jself, l90startX, l90startY, l90endX, l90endY, l90radius, l90cap, l90erase, FALSE);
        IF jr90exc # NIL THEN RETURN END;
END m90stroke9079090pDDDDDDZ90rV;
PROCEDURE (VAR this: GDMarchingFieldDesc) m90stroke9089090pDDDDDDZZ90rV*(l90startX: LONGREAL; l90startY: LONGREAL; l90endX: LONGREAL; l90endY: LONGREAL; l90radius: LONGREAL; l90cap: LONGREAL; l90erase: BOOLEAN; l90additive: BOOLEAN);
  VAR
    l90dx: LONGREAL;
    l90dy: LONGREAL;
    l90length2: LONGREAL;
    l90r2: LONGREAL;
    l90reach: LONGREAL;
    l90firstX: INTEGER;
    l90lastX: INTEGER;
    l90firstY: INTEGER;
    l90lastY: INTEGER;
    l90y: LONGREAL;
    l90x: LONGREAL;
    l90t: LONGREAL;
    l90a: LONGREAL;
    l90b: LONGREAL;
    l90d2: LONGREAL;
    l90old: LONGREAL;
    l90strength: LONGREAL;
    l90value90j1: LONGREAL;
    l90col: INTEGER;
    l90row: INTEGER;
  PROCEDURE ^ jif90N84838(): LONGREAL;
  PROCEDURE ^ jif90N85724(): LONGREAL;
  PROCEDURE ^ jif90N86316(): LONGREAL;
  PROCEDURE ^ jif90N86327(): LONGREAL;
  PROCEDURE jif90N84838(): LONGREAL;
  BEGIN
    IF (l90cap <= jr90d(0.0D0)) THEN RETURN Double9090sget90POSITIVE90INFINITY() ELSE RETURN (l90cap * l90radius) END;
  END jif90N84838;
  PROCEDURE jif90N85724(): LONGREAL;
  BEGIN
    IF (l90length2 = jr90d(0.0D0)) THEN RETURN 0 ELSE RETURN Math9090s90max9029090hID(0, Math9090s90min9029090hID(1, ((((l90x * l90dx) + (l90y * l90dy))) / l90length2))) END;
  END jif90N85724;
  PROCEDURE jif90N86316(): LONGREAL;
  BEGIN
    IF l90erase THEN RETURN Math9090s90min9029090hDD(l90old, (l90d2 / l90r2)) ELSE RETURN jif90N86327() END;
  END jif90N86316;
  PROCEDURE jif90N86327(): LONGREAL;
  BEGIN
    IF l90additive THEN RETURN (l90old + l90strength) ELSE RETURN Math9090s90max9029090hDD(l90old, l90strength) END;
  END jif90N86327;
BEGIN
        IF ((l90radius <= jr90d(0.0D0)) OR (this.jself = GDMarchingField9090sget90EMPTY())) THEN
            RETURN;
        END;
        IF jr90exc # NIL THEN RETURN END;
        l90dx := (l90endX - l90startX);
        IF jr90exc # NIL THEN RETURN END;
        l90dy := (l90endY - l90startY);
        IF jr90exc # NIL THEN RETURN END;
        l90length2 := ((l90dx * l90dx) + (l90dy * l90dy));
        IF jr90exc # NIL THEN RETURN END;
        l90r2 := (l90radius * l90radius);
        IF jr90exc # NIL THEN RETURN END;
        l90reach := jif90N84838();
        IF jr90exc # NIL THEN RETURN END;
        l90firstX := Math9090s90max9029090hII(0, jr90d2i(Math9090s90ceil9019090hD((((Math9090s90min9029090hDD(l90startX, l90endX) - l90reach)) / this.f90cellWidth))));
        IF jr90exc # NIL THEN RETURN END;
        l90lastX := Math9090s90min9029090hII((jr90alen(jr90toDoubleArray(this.f90values.a[0])) - 1), jr90d2i(Math9090s90floor9019090hD((((Math9090s90max9029090hDD(l90startX, l90endX) + l90reach)) / this.f90cellWidth))));
        IF jr90exc # NIL THEN RETURN END;
        l90firstY := Math9090s90max9029090hII(0, jr90d2i(Math9090s90ceil9019090hD((((Math9090s90min9029090hDD(l90startY, l90endY) - l90reach)) / this.f90cellHeight))));
        IF jr90exc # NIL THEN RETURN END;
        l90lastY := Math9090s90min9029090hII((jr90alen(this.f90values) - 1), jr90d2i(Math9090s90floor9019090hD((((Math9090s90max9029090hDD(l90startY, l90endY) + l90reach)) / this.f90cellHeight))));
        IF jr90exc # NIL THEN RETURN END;
        l90row := l90firstY;
        WHILE (l90row <= l90lastY) DO
            IF jr90exc # NIL THEN RETURN END;
            l90y := ((jr90d(jr90d(l90row)) * this.f90cellHeight) - l90startY);
            IF jr90exc # NIL THEN RETURN END;
            l90col := l90firstX;
        LOOP
                IF ~((l90col <= l90lastX)) THEN EXIT END;
                IF jr90exc # NIL THEN RETURN END;
                LOOP
                l90x := ((jr90d(jr90d(l90col)) * this.f90cellWidth) - l90startX);
                IF jr90exc # NIL THEN RETURN END;
                l90t := jif90N85724();
                IF jr90exc # NIL THEN RETURN END;
                l90a := (l90x - (l90t * l90dx));
                IF jr90exc # NIL THEN RETURN END;
                l90b := (l90y - (l90t * l90dy));
                IF jr90exc # NIL THEN RETURN END;
                l90d2 := ((l90a * l90a) + (l90b * l90b));
                IF jr90exc # NIL THEN RETURN END;
                IF ((l90cap > jr90d(0.0D0)) & (l90d2 > ((l90cap * l90cap) * l90r2))) THEN
                    EXIT;
                END;
                IF jr90exc # NIL THEN RETURN END;
                l90old := this.f90values.a[l90row](JDoubleArray).a[l90col];
                IF jr90exc # NIL THEN RETURN END;
                l90strength := (l90r2 / Math9090s90max9029090hDD(l90d2, 0.000001D0));
                IF jr90exc # NIL THEN RETURN END;
                l90value90j1 := jif90N86316();
                IF jr90exc # NIL THEN RETURN END;
                IF (l90old # l90value90j1) THEN
                    this.f90values.a[l90row](JDoubleArray).a[l90col] := l90value90j1;
                    IF jr90exc # NIL THEN RETURN END;
                    this.f90dirty := TRUE;
                    this.f90hitboxesDirty := TRUE;
                END;
                IF jr90exc # NIL THEN RETURN END;
                    EXIT;
                END;
            l90col := l90col + 1;
            END;
            l90row := l90row + 1;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90stroke9089090pDDDDDDZZ90rV;
PROCEDURE (VAR this: GDMarchingFieldDesc) m90spans9019090pZ90rAI*(l90vertical: BOOLEAN): JIntArray;
  VAR
    l90across: INTEGER;
    l90along: INTEGER;
    l90step: LONGREAL;
    l90stride: LONGREAL;
    l90axis: INTEGER;
    l90cells: INTEGER;
    l90strips: INTEGER;
    l90inverse: BOOLEAN;
    l90result: JIntArray;
    l90size: INTEGER;
    l90index: INTEGER;
    l90fraction: LONGREAL;
    l90start90j1: INTEGER;
    l90previous: LONGREAL;
    l90wasInside: BOOLEAN;
    l90lo: LONGREAL;
    l90hi: LONGREAL;
    l90value90j1: LONGREAL;
    l90inside: BOOLEAN;
    l90edge: INTEGER;
    l90end: INTEGER;
    l90thickness90j1: INTEGER;
    l90i: INTEGER;
    l90offset90j1: INTEGER;
  PROCEDURE ^ jif90N869934(): INTEGER;
  PROCEDURE ^ jif90N8699998(): INTEGER;
  PROCEDURE ^ jif90N87062(): LONGREAL;
  PROCEDURE ^ jif90N87126(): LONGREAL;
  PROCEDURE ^ jif90N871990(): INTEGER;
  PROCEDURE ^ jif90N87247(): INTEGER;
  PROCEDURE ^ jif90N87348(): INTEGER;
  PROCEDURE ^ jif90N87875(): LONGREAL;
  PROCEDURE ^ jif90N879987(): LONGREAL;
  PROCEDURE ^ jif90N889904(): INTEGER;
  PROCEDURE ^ jif90N8994699(): INTEGER;
  PROCEDURE ^ jif90N899531(): INTEGER;
  PROCEDURE ^ jif90N8995993(): INTEGER;
  PROCEDURE ^ jif90N899668(): INTEGER;
  PROCEDURE jif90N869934(): INTEGER;
  BEGIN
    IF l90vertical THEN RETURN this.f90height ELSE RETURN this.f90width END;
  END jif90N869934;
  PROCEDURE jif90N8699998(): INTEGER;
  BEGIN
    IF l90vertical THEN RETURN this.f90width ELSE RETURN this.f90height END;
  END jif90N8699998;
  PROCEDURE jif90N87062(): LONGREAL;
  BEGIN
    IF l90vertical THEN RETURN this.f90cellHeight ELSE RETURN this.f90cellWidth END;
  END jif90N87062;
  PROCEDURE jif90N87126(): LONGREAL;
  BEGIN
    IF l90vertical THEN RETURN this.f90cellWidth ELSE RETURN this.f90cellHeight END;
  END jif90N87126;
  PROCEDURE jif90N871990(): INTEGER;
  BEGIN
    IF l90vertical THEN RETURN 1 ELSE RETURN 0 END;
  END jif90N871990;
  PROCEDURE jif90N87247(): INTEGER;
  BEGIN
    IF l90vertical THEN RETURN jr90alen(this.f90values) ELSE RETURN jr90alen(jr90toDoubleArray(this.f90values.a[0])) END;
  END jif90N87247;
  PROCEDURE jif90N87348(): INTEGER;
  BEGIN
    IF l90vertical THEN RETURN jr90alen(jr90toDoubleArray(this.f90values.a[0])) ELSE RETURN jr90alen(this.f90values) END;
  END jif90N87348;
  PROCEDURE jif90N87875(): LONGREAL;
  BEGIN
    IF l90vertical THEN RETURN this.f90values.a[l90i](JDoubleArray).a[l90index] ELSE RETURN this.f90values.a[l90index](JDoubleArray).a[l90i] END;
  END jif90N87875;
  PROCEDURE jif90N879987(): LONGREAL;
  BEGIN
    IF l90vertical THEN RETURN this.f90values.a[l90i](JDoubleArray).a[(l90index + 1)] ELSE RETURN this.f90values.a[(l90index + 1)](JDoubleArray).a[l90i] END;
  END jif90N879987;
  PROCEDURE jif90N889904(): INTEGER;
  BEGIN
    IF l90inside THEN RETURN l90across ELSE RETURN l90edge END;
  END jif90N889904;
  PROCEDURE jif90N8994699(): INTEGER;
  BEGIN
    IF l90vertical THEN RETURN l90offset90j1 ELSE RETURN l90start90j1 END;
  END jif90N8994699;
  PROCEDURE jif90N899531(): INTEGER;
  BEGIN
    IF l90vertical THEN RETURN l90start90j1 ELSE RETURN l90offset90j1 END;
  END jif90N899531;
  PROCEDURE jif90N8995993(): INTEGER;
  BEGIN
    IF l90vertical THEN RETURN l90thickness90j1 ELSE RETURN (l90end - l90start90j1) END;
  END jif90N8995993;
  PROCEDURE jif90N899668(): INTEGER;
  BEGIN
    IF l90vertical THEN RETURN (l90end - l90start90j1) ELSE RETURN l90thickness90j1 END;
  END jif90N899668;
BEGIN
        l90across := jif90N869934();
        IF jr90exc # NIL THEN RETURN NIL END;
        l90along := jif90N8699998();
        IF jr90exc # NIL THEN RETURN NIL END;
        l90step := jif90N87062();
        IF jr90exc # NIL THEN RETURN NIL END;
        l90stride := jif90N87126();
        IF jr90exc # NIL THEN RETURN NIL END;
        l90axis := jif90N871990();
        IF jr90exc # NIL THEN RETURN NIL END;
        l90cells := ((jif90N87247()) - 1);
        IF jr90exc # NIL THEN RETURN NIL END;
        l90strips := ((jif90N87348()) - 1);
        IF jr90exc # NIL THEN RETURN NIL END;
        l90inverse := ((~l90vertical) & this.f90outside);
        IF jr90exc # NIL THEN RETURN NIL END;
        l90result := jr90newIntArray(128);
        IF jr90exc # NIL THEN RETURN NIL END;
        l90size := 0;
        l90offset90j1 := 0;
        LOOP
            IF ~((l90offset90j1 < l90along)) THEN EXIT END;
            IF jr90exc # NIL THEN RETURN NIL END;
            l90index := jr90d2i(((jr90d(jr90d(l90offset90j1)) / l90stride)));
            IF jr90exc # NIL THEN RETURN NIL END;
            IF (l90index >= l90strips) THEN
                EXIT;
            END;
            IF jr90exc # NIL THEN RETURN NIL END;
            l90fraction := Math9090s90min9029090hID(1, (((jr90drem(jr90d(l90offset90j1), l90stride) + 0.5D0)) / l90stride));
            IF jr90exc # NIL THEN RETURN NIL END;
            l90start90j1 := (-1);
            IF jr90exc # NIL THEN RETURN NIL END;
            l90previous := 0.0D0;
            l90wasInside := FALSE;
            l90i := 0;
        LOOP
                IF ~((l90i <= l90cells)) THEN EXIT END;
                IF jr90exc # NIL THEN RETURN NIL END;
                LOOP
                l90lo := jif90N87875();
                IF jr90exc # NIL THEN RETURN NIL END;
                l90hi := jif90N879987();
                IF jr90exc # NIL THEN RETURN NIL END;
                l90value90j1 := (l90lo + (((l90hi - l90lo)) * l90fraction));
                IF jr90exc # NIL THEN RETURN NIL END;
                l90inside := (l90inverse # ((l90value90j1 >= this.f90threshold)));
                IF jr90exc # NIL THEN RETURN NIL END;
                IF ((l90inside # l90wasInside) OR ((l90inside & (l90i = l90cells)))) THEN
                    
                    IF (l90inside & l90wasInside) THEN
                        l90edge := l90across;
                    ELSIF (l90i = 0) THEN
                        l90edge := 0;
                    ELSE
                        l90edge := Math9090s90min9029090hII(l90across, jr90l2i(Math9090s90round9019090hD((((jr90d(jr90d((l90i - 1))) + (((this.f90threshold - l90previous)) / ((l90value90j1 - l90previous))))) * l90step))));
                        IF jr90exc # NIL THEN RETURN NIL END;
                    END;
                    IF jr90exc # NIL THEN RETURN NIL END;
                    IF (l90inside & (~l90wasInside)) THEN
                        l90start90j1 := l90edge;
                    END;
                    IF jr90exc # NIL THEN RETURN NIL END;
                    l90wasInside := l90inside;
                    IF ((~l90inside) OR (l90i = l90cells)) THEN
                        IF ((l90size + 4) > jr90alen(l90result)) THEN
                            l90result := jr90toIntArray(Arrays9090s90copyOf9029090hAII(l90result, (jr90alen(l90result) * 2)));
                            IF jr90exc # NIL THEN RETURN NIL END;
                        END;
                        IF jr90exc # NIL THEN RETURN NIL END;
                        l90end := jif90N889904();
                        IF jr90exc # NIL THEN RETURN NIL END;
                        l90thickness90j1 := Math9090s90min9029090hII(2, (l90along - l90offset90j1));
                        IF jr90exc # NIL THEN RETURN NIL END;
                        IF (l90end = l90start90j1) THEN
                            l90previous := l90value90j1;
                            EXIT;
                        END;
                        IF jr90exc # NIL THEN RETURN NIL END;
                        IF ((((l90size >= 4) & (l90result.a[((l90size - 4) + l90axis)] = l90start90j1)) & (l90result.a[((l90size - 2) + l90axis)] = (l90end - l90start90j1))) & ((l90result.a[((l90size - 3) - l90axis)] + l90result.a[((l90size - 1) - l90axis)]) = l90offset90j1)) THEN
                            l90result.a[((l90size - 1) - l90axis)] := (l90result.a[((l90size - 1) - l90axis)] + l90thickness90j1);
                            IF jr90exc # NIL THEN RETURN NIL END;
                            l90previous := l90value90j1;
                            EXIT;
                        END;
                        IF jr90exc # NIL THEN RETURN NIL END;
                        l90result.a[jr90postincI(l90size)] := jif90N8994699();
                        IF jr90exc # NIL THEN RETURN NIL END;
                        l90result.a[jr90postincI(l90size)] := jif90N899531();
                        IF jr90exc # NIL THEN RETURN NIL END;
                        l90result.a[jr90postincI(l90size)] := jif90N8995993();
                        IF jr90exc # NIL THEN RETURN NIL END;
                        l90result.a[jr90postincI(l90size)] := jif90N899668();
                        IF jr90exc # NIL THEN RETURN NIL END;
                    END;
                    IF jr90exc # NIL THEN RETURN NIL END;
                END;
                IF jr90exc # NIL THEN RETURN NIL END;
                l90previous := l90value90j1;
                    EXIT;
                END;
            l90i := l90i + 1;
            END;
            l90offset90j1 := (l90offset90j1 + 2);
            IF jr90exc # NIL THEN RETURN NIL END;
        END;
        RETURN jr90toIntArray(Arrays9090s90copyOf9029090hAII(l90result, l90size));
    RETURN NIL;
END m90spans9019090pZ90rAI;
PROCEDURE (VAR this: GDMarchingFieldDesc) m90draw9009090p90rV*();
  VAR
    l90top90j1: INTEGER;
    l90bottom90j1: INTEGER;
    l90start90j1: INTEGER;
    l90y90j1: INTEGER;
    l90i: INTEGER;
BEGIN
        IF this.f90dirty THEN
            this.f90runs := GDMarchingField9090u90spans9019090hZ(this.jself, FALSE);
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90alen(this.f90pixels) > 0) THEN
                Arrays9090s90fill9029090hAII(this.f90pixels, 0);
                IF jr90exc # NIL THEN RETURN END;
                this.f90firstRow := this.f90height;
                this.f90lastRow := 0;
                l90i := 0;
                WHILE (l90i < jr90alen(this.f90runs)) DO
                    IF jr90exc # NIL THEN RETURN END;
                    l90top90j1 := this.f90runs.a[(l90i + 1)];
                    IF jr90exc # NIL THEN RETURN END;
                    l90bottom90j1 := (l90top90j1 + this.f90runs.a[(l90i + 3)]);
                    IF jr90exc # NIL THEN RETURN END;
                    this.f90firstRow := Math9090s90min9029090hII(this.f90firstRow, l90top90j1);
                    IF jr90exc # NIL THEN RETURN END;
                    this.f90lastRow := Math9090s90max9029090hII(this.f90lastRow, l90bottom90j1);
                    IF jr90exc # NIL THEN RETURN END;
                    l90y90j1 := l90top90j1;
                WHILE (l90y90j1 < l90bottom90j1) DO
                    IF jr90exc # NIL THEN RETURN END;
                        l90start90j1 := ((this.f90width * l90y90j1) + this.f90runs.a[l90i]);
                        IF jr90exc # NIL THEN RETURN END;
                        Arrays9090s90fill9049090hAIIII(this.f90pixels, l90start90j1, (l90start90j1 + this.f90runs.a[(l90i + 2)]), this.f90fill);
                        IF jr90exc # NIL THEN RETURN END;
                    l90y90j1 := l90y90j1 + 1;
                    END;
                    IF jr90exc # NIL THEN RETURN END;
                    l90i := (l90i + 4);
                    IF jr90exc # NIL THEN RETURN END;
                END;
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            this.f90dirty := FALSE;
        END;
END m90draw9009090p90rV;
PROCEDURE (VAR this: GDMarchingFieldDesc) m90updateHitboxes9009090p90rV*();
BEGIN
        IF this.f90hitboxesDirty THEN
            this.f90bounds := GDMarchingField9090u90spans9019090hZ(this.jself, TRUE);
            IF jr90exc # NIL THEN RETURN END;
            this.f90hitboxesDirty := FALSE;
        END;
END m90updateHitboxes9009090p90rV;
PROCEDURE (VAR this: GDMarchingFieldDesc) m90hitboxes9009090p90rAI*(): JIntArray;
BEGIN
        RETURN this.f90bounds;
    RETURN NIL;
END m90hitboxes9009090p90rAI;
(*jparams GDMarchingField__m_paintFill_1__pO_rV Graphics*)
PROCEDURE (VAR this: GDMarchingFieldDesc) m90paintFill9019090pO90rV*(l90graphics: Object);
BEGIN
        IF (this.f90lastRow > this.f90firstRow) THEN
            jm90drawRGB9089090hAIIIIIIIZ9090cGraphics(l90graphics, this.f90pixels, (this.f90firstRow * this.f90width), this.f90width, 0, this.f90firstRow, this.f90width, (this.f90lastRow - this.f90firstRow), TRUE);
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90paintFill9019090pO90rV;
(*jparams GDMarchingField__m_paint_4__pOOII_rV Graphics,GDWorldImage,_,_*)
PROCEDURE (VAR this: GDMarchingFieldDesc) m90paint9049090pOOII90rV*(l90graphics: Object; l90image: Object; l90x90j1: INTEGER; l90y90j1: INTEGER);
  VAR
    l90spans: JIntArray;
    l90i: INTEGER;
BEGIN
        l90spans := this.f90runs;
        l90i := 0;
        WHILE (l90i < jr90alen(l90spans)) DO
            IF jr90exc # NIL THEN RETURN END;
            jm90region9079090hOIIIIII9090cGDWorldImage(l90image, l90graphics, l90x90j1, l90y90j1, l90spans.a[l90i], l90spans.a[(l90i + 1)], l90spans.a[(l90i + 2)], l90spans.a[(l90i + 3)]);
            IF jr90exc # NIL THEN RETURN END;
            l90i := (l90i + 4);
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90paint9049090pOOII90rV;

