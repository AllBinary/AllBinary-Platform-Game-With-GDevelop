(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.layer*)

(*jclass GDMinimap extends Object*)
TYPE
  GDMinimap* = POINTER TO GDMinimapDesc;
  GDMinimapDesc* = RECORD (ObjectDesc)
    f90dots*: Object;
    f90pixels*: JIntArray;
    f90used*: INTEGER;
    f90count*: INTEGER;
    f90width*: INTEGER;
    f90height*: INTEGER;
    f90shiftX*: INTEGER;
    f90shiftY*: INTEGER;
    f90follow*: BOOLEAN;
    f90round*: BOOLEAN;
    f90rotate*: BOOLEAN;
    f90sweep*: LONGREAL;
    f90speed*: LONGREAL;
    f90focusX*: LONGREAL;
    f90focusY*: LONGREAL;
    f90angle*: LONGREAL;
    f90radiusX*: LONGREAL;
    f90radiusY*: LONGREAL;
    f90scaleX*: LONGREAL;
    f90scaleY*: LONGREAL;
  END;
VAR
  GDMinimap9090sinit: BOOLEAN;
  GDMinimap9090sv90NONE*: Object;
PROCEDURE GDMinimap9090sget90NONE*(): Object; BEGIN GDMinimap9090clinit(); RETURN GDMinimap9090sv90NONE END GDMinimap9090sget90NONE;
PROCEDURE GDMinimap9090sset90NONE*(v: Object): Object; BEGIN GDMinimap9090clinit(); GDMinimap9090sv90NONE := v; RETURN v END GDMinimap9090sset90NONE;
PROCEDURE GDMinimap9090clinit*();
BEGIN
    IF GDMinimap9090sinit THEN RETURN END;
    GDMinimap9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
    GDMinimap9090sv90NONE := GDMinimap9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
END GDMinimap9090clinit;
PROCEDURE GDMinimap9090initFields*(this: GDMinimap);
BEGIN
    this.f90dots := ArrayList9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90pixels := jr90newIntArray(0);
    IF jr90exc # NIL THEN RETURN END;
END GDMinimap9090initFields;
PROCEDURE GDMinimap9090init9009090p*(this: GDMinimap);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDMinimap9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
END GDMinimap9090init9009090p;
PROCEDURE GDMinimap9090new9009090p*(): Object;
  VAR this: GDMinimap;
BEGIN
    GDMinimap9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDMinimap9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDMinimap9090new9009090p;
(*jparams GDMinimap__m_begin_14__pOZZZDDDDDDDIIJ_rV GDGameLayer,_,_,_,_,_,_,_,_,_,_,_,_,_*)
PROCEDURE (VAR this: GDMinimapDesc) m90begin90149090pOZZZDDDDDDDIIJ90rV*(l90map: Object; l90follow: BOOLEAN; l90round: BOOLEAN; l90rotate: BOOLEAN; l90padding: LONGREAL; l90range: LONGREAL; l90speed: LONGREAL; l90left: LONGREAL; l90top: LONGREAL; l90areaWidth: LONGREAL; l90areaHeight: LONGREAL; l90shiftX: INTEGER; l90shiftY: INTEGER; l90elapsed: LONGINT);
  PROCEDURE ^ jif90N85681(): LONGREAL;
  PROCEDURE ^ jif90N85777(): LONGREAL;
  PROCEDURE jif90N85681(): LONGREAL;
  BEGIN
    IF l90follow THEN RETURN l90range ELSE RETURN (l90areaWidth / jr90d(2.0D0)) END;
  END jif90N85681;
  PROCEDURE jif90N85777(): LONGREAL;
  BEGIN
    IF l90follow THEN RETURN l90range ELSE RETURN (l90areaHeight / jr90d(2.0D0)) END;
  END jif90N85777;
BEGIN
        this.f90used := 0;
        this.f90width := jgetf90width9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90map));
        IF jr90exc # NIL THEN RETURN END;
        this.f90height := jgetf90height9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90map));
        IF jr90exc # NIL THEN RETURN END;
        this.f90shiftX := l90shiftX;
        this.f90shiftY := l90shiftY;
        this.f90follow := l90follow;
        this.f90round := l90round;
        this.f90rotate := l90rotate;
        this.f90speed := l90speed;
        this.f90sweep := jr90drem(((this.f90sweep + ((jr90d(jr90d(l90elapsed)) * l90speed) * 0.001D0))), 360.0D0);
        IF jr90exc # NIL THEN RETURN END;
        this.f90focusX := (l90left + (l90areaWidth / jr90d(2.0D0)));
        IF jr90exc # NIL THEN RETURN END;
        this.f90focusY := (l90top + (l90areaHeight / jr90d(2.0D0)));
        IF jr90exc # NIL THEN RETURN END;
        this.f90angle := 0.0D0;
        this.f90radiusX := Math9090s90max9029090hID(1, ((jr90d(jr90d(this.f90width)) / 2.0D0) - l90padding));
        IF jr90exc # NIL THEN RETURN END;
        this.f90radiusY := Math9090s90max9029090hID(1, ((jr90d(jr90d(this.f90height)) / 2.0D0) - l90padding));
        IF jr90exc # NIL THEN RETURN END;
        this.f90scaleX := (this.f90radiusX / Math9090s90max9029090hID(1, jif90N85681()));
        IF jr90exc # NIL THEN RETURN END;
        this.f90scaleY := (this.f90radiusY / Math9090s90max9029090hID(1, jif90N85777()));
        IF jr90exc # NIL THEN RETURN END;
END m90begin90149090pOZZZDDDDDDDIIJ90rV;
(*jparams GDMinimap__m_focus_1__pO_rV BasicArrayList*)
PROCEDURE (VAR this: GDMinimapDesc) m90focus9019090pO90rV*(l90candidates: Object);
  VAR
    l90target: Object;
BEGIN
        IF ((~this.f90follow) OR (jm90size9009090h9090cBasicArrayList(l90candidates) = 0)) THEN
            RETURN;
        END;
        IF jr90exc # NIL THEN RETURN END;
        l90target := jcast90GDGameLayer(jm90get9019090hI9090cBasicArrayList(l90candidates, 0));
        IF jr90exc # NIL THEN RETURN END;
        this.f90focusX := jr90d(((jm90CenterX9009090h9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90target)) + this.f90shiftX) - jgetf90viewOriginX9090cGDGameLayer(l90target)));
        IF jr90exc # NIL THEN RETURN END;
        this.f90focusY := jr90d(((jm90CenterY9009090h9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90target)) + this.f90shiftY) - jgetf90viewOriginY9090cGDGameLayer(l90target)));
        IF jr90exc # NIL THEN RETURN END;
        IF this.f90rotate THEN
            this.f90angle := jr90d((-jm90Angle9009090h9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90target))));
            IF jr90exc # NIL THEN RETURN END;
        END;
END m90focus9019090pO90rV;
(*jparams GDMinimap__m_mark_6__pOTTDZZ_rV BasicArrayList,String,String,_,_,_*)
PROCEDURE (VAR this: GDMinimapDesc) m90mark9069090pOTTDZZ90rV*(l90layers: Object; l90color: Object; l90shape: Object; l90size: LONGREAL; l90edge: BOOLEAN; l90rotateMarker: BOOLEAN);
  VAR
    l90rgb: INTEGER;
    l90cos: LONGREAL;
    l90sin: LONGREAL;
    l90layer: Object;
    l90dx: LONGREAL;
    l90dy: LONGREAL;
    l90x: LONGREAL;
    l90y: LONGREAL;
    l90distance: LONGREAL;
    l90dot: JIntArray;
    l90i: INTEGER;
  PROCEDURE ^ jif90N87276(): LONGREAL;
  PROCEDURE ^ jif90N88012(): INTEGER;
  PROCEDURE ^ jif90N88038(): INTEGER;
  PROCEDURE ^ jif90N88064(): INTEGER;
  PROCEDURE ^ jif90N880990(): INTEGER;
  PROCEDURE ^ jif90N881991(): INTEGER;
  PROCEDURE jif90N87276(): LONGREAL;
  BEGIN
    IF this.f90round THEN RETURN Math9090s90hypot9029090hDD((l90x / this.f90radiusX), (l90y / this.f90radiusY)) ELSE RETURN Math9090s90max9029090hDD(Math9090s90abs9019090hD((l90x / this.f90radiusX)), Math9090s90abs9019090hD((l90y / this.f90radiusY))) END;
  END jif90N87276;
  PROCEDURE jif90N88012(): INTEGER;
  BEGIN
    IF jm90equals9019090hT9090cString(jr90str("Square"), l90shape) THEN RETURN 4 ELSE RETURN jif90N88038() END;
  END jif90N88012;
  PROCEDURE jif90N88038(): INTEGER;
  BEGIN
    IF jm90equals9019090hT9090cString(jr90str("Triangle"), l90shape) THEN RETURN 3 ELSE RETURN jif90N88064() END;
  END jif90N88038;
  PROCEDURE jif90N88064(): INTEGER;
  BEGIN
    IF jm90equals9019090hT9090cString(jr90str("Star"), l90shape) THEN RETURN 10 ELSE RETURN jif90N880990() END;
  END jif90N88064;
  PROCEDURE jif90N880990(): INTEGER;
  BEGIN
    IF jm90equals9019090hT9090cString(jr90str("Diamond"), l90shape) THEN RETURN 8 ELSE RETURN 0 END;
  END jif90N880990;
  PROCEDURE jif90N881991(): INTEGER;
  BEGIN
    IF l90rotateMarker THEN RETURN jm90Angle9009090h9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer)) ELSE RETURN 0 END;
  END jif90N881991;
BEGIN
        l90rgb := GDRichText9090s90rgb9019090hT(l90color);
        IF jr90exc # NIL THEN RETURN END;
        l90cos := Math9090s90cos9019090hD(Math9090s90toRadians9019090hD(this.f90angle));
        IF jr90exc # NIL THEN RETURN END;
        l90sin := Math9090s90sin9019090hD(Math9090s90toRadians9019090hD(this.f90angle));
        IF jr90exc # NIL THEN RETURN END;
        l90i := 0;
        LOOP
            IF ~((l90i < jm90size9009090h9090cBasicArrayList(l90layers))) THEN EXIT END;
            IF jr90exc # NIL THEN RETURN END;
            LOOP
            l90layer := jcast90GDGameLayer(jm90get9019090hI9090cBasicArrayList(l90layers, l90i));
            IF jr90exc # NIL THEN RETURN END;
            IF jm90isDestroyed9009090h9090cGDGameLayer(l90layer) THEN
                EXIT;
            END;
            IF jr90exc # NIL THEN RETURN END;
            l90dx := (jr90d(jr90d(((jm90CenterX9009090h9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer)) + this.f90shiftX) - jgetf90viewOriginX9090cGDGameLayer(l90layer)))) - this.f90focusX);
            IF jr90exc # NIL THEN RETURN END;
            l90dy := (jr90d(jr90d(((jm90CenterY9009090h9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer)) + this.f90shiftY) - jgetf90viewOriginY9090cGDGameLayer(l90layer)))) - this.f90focusY);
            IF jr90exc # NIL THEN RETURN END;
            l90x := ((((l90dx * l90cos) - (l90dy * l90sin))) * this.f90scaleX);
            IF jr90exc # NIL THEN RETURN END;
            l90y := ((((l90dy * l90cos) + (l90dx * l90sin))) * this.f90scaleY);
            IF jr90exc # NIL THEN RETURN END;
            l90distance := jif90N87276();
            IF jr90exc # NIL THEN RETURN END;
            IF (l90distance > jr90d(1.0D0)) THEN
                IF (~l90edge) THEN
                    EXIT;
                END;
                IF jr90exc # NIL THEN RETURN END;
                l90x := (l90x / l90distance);
                IF jr90exc # NIL THEN RETURN END;
                l90y := (l90y / l90distance);
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            IF (this.f90used = jm90size9009090h9090cArrayList(this.f90dots)) THEN
                jm90add9019090hAI9090cArrayList(this.f90dots, jr90newIntArray(6));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            l90dot := jr90toIntArray(jm90get9019090hI9090cArrayList(this.f90dots, jr90postincI(this.f90used)));
            IF jr90exc # NIL THEN RETURN END;
            l90dot.a[0] := jr90l2i(Math9090s90round9019090hD(l90x));
            IF jr90exc # NIL THEN RETURN END;
            l90dot.a[1] := jr90l2i(Math9090s90round9019090hD(l90y));
            IF jr90exc # NIL THEN RETURN END;
            l90dot.a[2] := l90rgb;
            l90dot.a[3] := Math9090s90max9029090hII(1, jr90l2i(Math9090s90round9019090hD((l90size / jr90d(2.0D0)))));
            IF jr90exc # NIL THEN RETURN END;
            l90dot.a[4] := jif90N88012();
            IF jr90exc # NIL THEN RETURN END;
            l90dot.a[5] := (jr90d2i(this.f90angle) + (jif90N881991()));
            IF jr90exc # NIL THEN RETURN END;
                EXIT;
            END;
            l90i := l90i + 1;
        END;
END m90mark9069090pOTTDZZ90rV;
PROCEDURE (VAR this: GDMinimapDesc) m90finish9009090p90rV*();
BEGIN
        this.f90count := this.f90used;
END m90finish9009090p90rV;
PROCEDURE (VAR this: GDMinimapDesc) m90line9059090pIIIII90rV*(l90x1: INTEGER; l90y1: INTEGER; l90x2: INTEGER; l90y2: INTEGER; l90rgb: INTEGER);
  VAR
    l90length: INTEGER;
    l90x90j1: INTEGER;
    l90y90j1: INTEGER;
    l90i: INTEGER;
BEGIN
        l90length := Math9090s90max9029090hII(1, Math9090s90max9029090hII(Math9090s90abs9019090hI((l90x2 - l90x1)), Math9090s90abs9019090hI((l90y2 - l90y1))));
        IF jr90exc # NIL THEN RETURN END;
        l90i := 0;
        WHILE (l90i <= l90length) DO
            IF jr90exc # NIL THEN RETURN END;
            l90x90j1 := (l90x1 + Math9090s90round9019090hF(((jr90d2f(jr90d(jr90d2f(((l90x2 - l90x1))))) * jr90d2f(l90i)) / jr90d2f(jr90d(jr90d2f(l90length))))));
            IF jr90exc # NIL THEN RETURN END;
            l90y90j1 := (l90y1 + Math9090s90round9019090hF(((jr90d2f(jr90d(jr90d2f(((l90y2 - l90y1))))) * jr90d2f(l90i)) / jr90d2f(jr90d(jr90d2f(l90length))))));
            IF jr90exc # NIL THEN RETURN END;
            IF ((((l90x90j1 >= 0) & (l90x90j1 < this.f90width)) & (l90y90j1 >= 0)) & (l90y90j1 < this.f90height)) THEN
                this.f90pixels.a[((l90y90j1 * this.f90width) + l90x90j1)] := jr90borI((-16777216), l90rgb);
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            l90i := l90i + 1;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90line9059090pIIIII90rV;
(*jparams GDMinimap__m_paint_3__pOII_rV Graphics,_,_*)
PROCEDURE (VAR this: GDMinimapDesc) m90paint9039090pOII90rV*(l90graphics: Object; l90left90j1: INTEGER; l90top90j1: INTEGER);
  VAR
    l90cx: INTEGER;
    l90cy: INTEGER;
    l90dot: JIntArray;
    l90x90j1: INTEGER;
    l90y90j1: INTEGER;
    l90r: INTEGER;
    l90sides: INTEGER;
    l90previousX: INTEGER;
    l90previousY: INTEGER;
    l90angle: LONGREAL;
    l90radius: INTEGER;
    l90nextX: INTEGER;
    l90nextY: INTEGER;
    l90point: INTEGER;
    l90extent: INTEGER;
    l90row: INTEGER;
    l90i: INTEGER;
  PROCEDURE ^ jif90N990213(): INTEGER;
  PROCEDURE ^ jif90N990462(): INTEGER;
  PROCEDURE ^ jif90N991014(): INTEGER;
  PROCEDURE jif90N990213(): INTEGER;
  BEGIN
    IF (l90dot.a[4] = 8) THEN RETURN 4 ELSE RETURN l90dot.a[4] END;
  END jif90N990213;
  PROCEDURE jif90N990462(): INTEGER;
  BEGIN
    IF ((l90sides = 10) & (jr90irem(l90point, 2) = 1)) THEN RETURN jr90idiv(l90r, 2) ELSE RETURN l90r END;
  END jif90N990462;
  PROCEDURE jif90N991014(): INTEGER;
  BEGIN
    IF (l90dot.a[4] = 4) THEN RETURN l90r ELSE RETURN jr90d2i(Math9090s90sqrt9019090hI(((l90r * l90r) - (l90row * l90row)))) END;
  END jif90N991014;
BEGIN
        IF ((this.f90width <= 0) OR (this.f90height <= 0)) THEN
            RETURN;
        END;
        IF jr90exc # NIL THEN RETURN END;
        IF (jr90alen(this.f90pixels) # (this.f90width * this.f90height)) THEN
            this.f90pixels := jr90newIntArray((this.f90width * this.f90height));
            IF jr90exc # NIL THEN RETURN END;
        ELSE
            Arrays9090s90fill9029090hAII(this.f90pixels, 0);
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        l90cx := jr90idiv(this.f90width, 2);
        IF jr90exc # NIL THEN RETURN END;
        l90cy := jr90idiv(this.f90height, 2);
        IF jr90exc # NIL THEN RETURN END;
        IF (this.f90speed # jr90d(0.0D0)) THEN
            GDMinimap9090u90line9059090hIIIII(this.jself, l90cx, l90cy, (l90cx + jr90d2i(((this.f90radiusX * Math9090s90cos9019090hD(Math9090s90toRadians9019090hD(this.f90sweep)))))), (l90cy + jr90d2i(((this.f90radiusY * Math9090s90sin9019090hD(Math9090s90toRadians9019090hD(this.f90sweep)))))), 5618585);
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        l90i := 0;
        WHILE (l90i < this.f90count) DO
            IF jr90exc # NIL THEN RETURN END;
            l90dot := jr90toIntArray(jm90get9019090hI9090cArrayList(this.f90dots, l90i));
            IF jr90exc # NIL THEN RETURN END;
            l90x90j1 := (l90cx + l90dot.a[0]);
            IF jr90exc # NIL THEN RETURN END;
            l90y90j1 := (l90cy + l90dot.a[1]);
            IF jr90exc # NIL THEN RETURN END;
            l90r := l90dot.a[3];
            IF ((l90dot.a[4] = 0) OR (l90dot.a[4] = 4)) THEN
                l90row := (-l90r);
                IF jr90exc # NIL THEN RETURN END;
        WHILE (l90row <= l90r) DO
            IF jr90exc # NIL THEN RETURN END;
                    l90extent := jif90N991014();
                    IF jr90exc # NIL THEN RETURN END;
                    GDMinimap9090u90line9059090hIIIII(this.jself, (l90x90j1 - l90extent), (l90y90j1 + l90row), (l90x90j1 + l90extent), (l90y90j1 + l90row), l90dot.a[2]);
                    IF jr90exc # NIL THEN RETURN END;
            l90row := l90row + 1;
                END;
                IF jr90exc # NIL THEN RETURN END;
            ELSE
                l90sides := jif90N990213();
                IF jr90exc # NIL THEN RETURN END;
                l90previousX := l90x90j1;
                l90previousY := l90y90j1;
                l90point := 0;
        WHILE (l90point <= l90sides) DO
            IF jr90exc # NIL THEN RETURN END;
                    l90angle := Math9090s90toRadians9019090hD((jr90d(jr90d(l90dot.a[5])) + ((jr90d(jr90d(l90point)) * 360.0D0) / jr90d(jr90d(l90sides)))));
                    IF jr90exc # NIL THEN RETURN END;
                    l90radius := jif90N990462();
                    IF jr90exc # NIL THEN RETURN END;
                    l90nextX := (l90x90j1 + jr90l2i(Math9090s90round9019090hD((jr90d(jr90d(l90radius)) * Math9090s90cos9019090hD(l90angle)))));
                    IF jr90exc # NIL THEN RETURN END;
                    l90nextY := (l90y90j1 + jr90l2i(Math9090s90round9019090hD((jr90d(jr90d(l90radius)) * Math9090s90sin9019090hD(l90angle)))));
                    IF jr90exc # NIL THEN RETURN END;
                    IF (l90point > 0) THEN
                        GDMinimap9090u90line9059090hIIIII(this.jself, l90previousX, l90previousY, l90nextX, l90nextY, l90dot.a[2]);
                        IF jr90exc # NIL THEN RETURN END;
                    END;
                    IF jr90exc # NIL THEN RETURN END;
                    l90previousX := l90nextX;
                    l90previousY := l90nextY;
            l90point := l90point + 1;
                END;
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            l90i := l90i + 1;
        END;
        IF jr90exc # NIL THEN RETURN END;
        jm90drawRGB9089090hAIIIIIIIZ9090cGraphics(l90graphics, this.f90pixels, 0, this.f90width, l90left90j1, l90top90j1, this.f90width, this.f90height, TRUE);
        IF jr90exc # NIL THEN RETURN END;
END m90paint9039090pOII90rV;

