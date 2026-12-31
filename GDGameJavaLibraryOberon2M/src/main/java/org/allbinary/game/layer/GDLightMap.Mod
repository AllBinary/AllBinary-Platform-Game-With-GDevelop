(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.layer*)

(*jclass GDLightMap extends Object*)
TYPE
  GDLightMap* = POINTER TO GDLightMapDesc;
  GDLightMapDesc* = RECORD (ObjectDesc)
    f90lights*: Object;
    f90obstacles*: Object;
    f90pixels*: JIntArray;
    f90colors*: JIntArray;
    f90width*: INTEGER;
    f90height*: INTEGER;
    f90ambient*: INTEGER;
    f90ready*: BOOLEAN;
  END;
VAR
  GDLightMap9090sinit: BOOLEAN;
  GDLightMap9090sv90NONE*: Object;
  GDLightMap9090sv90RAYS*: INTEGER;
  GDLightMap9090sv90ANGLE*: LONGREAL;
PROCEDURE GDLightMap9090sget90NONE*(): Object; BEGIN GDLightMap9090clinit(); RETURN GDLightMap9090sv90NONE END GDLightMap9090sget90NONE;
PROCEDURE GDLightMap9090sset90NONE*(v: Object): Object; BEGIN GDLightMap9090clinit(); GDLightMap9090sv90NONE := v; RETURN v END GDLightMap9090sset90NONE;
PROCEDURE GDLightMap9090sget90RAYS*(): INTEGER; BEGIN GDLightMap9090clinit(); RETURN GDLightMap9090sv90RAYS END GDLightMap9090sget90RAYS;
PROCEDURE GDLightMap9090sset90RAYS*(v: INTEGER): INTEGER; BEGIN GDLightMap9090clinit(); GDLightMap9090sv90RAYS := v; RETURN v END GDLightMap9090sset90RAYS;
PROCEDURE GDLightMap9090sget90ANGLE*(): LONGREAL; BEGIN GDLightMap9090clinit(); RETURN GDLightMap9090sv90ANGLE END GDLightMap9090sget90ANGLE;
PROCEDURE GDLightMap9090sset90ANGLE*(v: LONGREAL): LONGREAL; BEGIN GDLightMap9090clinit(); GDLightMap9090sv90ANGLE := v; RETURN v END GDLightMap9090sset90ANGLE;
PROCEDURE GDLightMap9090clinit*();
BEGIN
    IF GDLightMap9090sinit THEN RETURN END;
    GDLightMap9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
    GDLightMap9090sv90NONE := GDLightMap9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    GDLightMap9090sv90RAYS := 1024;
    GDLightMap9090sv90ANGLE := ((jr90d(2.0D0) * Math9090sget90PI()) / jr90d(jr90d(GDLightMap9090sget90RAYS())));
    IF jr90exc # NIL THEN RETURN END;
END GDLightMap9090clinit;
PROCEDURE GDLightMap9090initFields*(this: GDLightMap);
BEGIN
    this.f90lights := ArrayList9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90obstacles := ArrayList9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90pixels := jr90newIntArray(0);
    IF jr90exc # NIL THEN RETURN END;
    this.f90colors := jr90newIntArray(0);
    IF jr90exc # NIL THEN RETURN END;
END GDLightMap9090initFields;
PROCEDURE GDLightMap9090init9009090p*(this: GDLightMap);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDLightMap9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
END GDLightMap9090init9009090p;
PROCEDURE GDLightMap9090new9009090p*(): Object;
  VAR this: GDLightMap;
BEGIN
    GDLightMap9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDLightMap9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDLightMap9090new9009090p;
PROCEDURE (VAR this: GDLightMapDesc) m90reset9009090p90rV*();
BEGIN
        this.f90ready := FALSE;
        jm90clear9009090h9090cArrayList(this.f90lights);
        IF jr90exc # NIL THEN RETURN END;
        jm90clear9009090h9090cArrayList(this.f90obstacles);
        IF jr90exc # NIL THEN RETURN END;
        this.f90width := 0;
END m90reset9009090p90rV;
PROCEDURE (VAR this: GDLightMapDesc) m90initialized9009090p90rZ*(): BOOLEAN;
BEGIN
        RETURN (this.f90width > 0);
    RETURN FALSE;
END m90initialized9009090p90rZ;
PROCEDURE (VAR this: GDLightMapDesc) m90begin9059090pIIIII90rV*(l90width90j1: INTEGER; l90height90j1: INTEGER; l90red: INTEGER; l90green: INTEGER; l90blue: INTEGER);
BEGIN
        this.f90width := l90width90j1;
        this.f90height := l90height90j1;
        this.f90ambient := jr90borI(jr90borI((jr90ishl(l90red, 16)), (jr90ishl(l90green, 8))), l90blue);
        IF jr90exc # NIL THEN RETURN END;
        this.f90pixels := jr90newIntArray((l90width90j1 * l90height90j1));
        IF jr90exc # NIL THEN RETURN END;
        this.f90colors := jr90newIntArray((l90width90j1 * l90height90j1));
        IF jr90exc # NIL THEN RETURN END;
END m90begin9059090pIIIII90rV;
(*jparams GDLightMap__m_addLight_6__pOIIIIT_rV BasicArrayList,_,_,_,_,String*)
PROCEDURE (VAR this: GDLightMapDesc) m90addLight9069090pOIIIIT90rV*(l90layers: Object; l90radius: INTEGER; l90red: INTEGER; l90green: INTEGER; l90blue: INTEGER; l90texture: Object);
  VAR
    l90layer: Object;
    l90i: INTEGER;
BEGIN
        l90i := 0;
        WHILE (l90i < jm90size9009090h9090cBasicArrayList(l90layers)) DO
            IF jr90exc # NIL THEN RETURN END;
            l90layer := jcast90GDGameLayer(jm90get9019090hI9090cBasicArrayList(l90layers, l90i));
            IF jr90exc # NIL THEN RETURN END;
            IF jm90isEmpty9009090h9090cArrayList(this.f90lights) THEN
                jr90setget(jgetf90lightMap9090cGDGameLayer(l90layer), this.jself);
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jm90add9019090hO9090cArrayList(this.f90lights, Light9090new9069090hOIIIIT(l90layer, l90radius, l90red, l90green, l90blue, l90texture));
            IF jr90exc # NIL THEN RETURN END;
            l90i := l90i + 1;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90addLight9069090pOIIIIT90rV;
(*jparams GDLightMap__m_addObstacle_4__pODDAD_rV BasicArrayList,_,_,_*)
PROCEDURE (VAR this: GDLightMapDesc) m90addObstacle9049090pODDAD90rV*(l90layers: Object; l90width90j2: LONGREAL; l90height90j2: LONGREAL; l90points: JDoubleArray);
  VAR
    l90i: INTEGER;
BEGIN
        l90i := 0;
        WHILE (l90i < jm90size9009090h9090cBasicArrayList(l90layers)) DO
            IF jr90exc # NIL THEN RETURN END;
            jm90add9019090hO9090cArrayList(this.f90obstacles, GDLightMap90Obstacle9090new9049090hODDAD(jcast90GDGameLayer(jm90get9019090hI9090cBasicArrayList(l90layers, l90i)), l90width90j2, l90height90j2, l90points));
            IF jr90exc # NIL THEN RETURN END;
            l90i := l90i + 1;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90addObstacle9049090pODDAD90rV;
PROCEDURE (VAR this: GDLightMapDesc) m90finish9009090p90rV*();
BEGIN
        this.f90ready := TRUE;
END m90finish9009090p90rV;
(*jparams GDLightMap__m_paint_1__pO_rV Graphics*)
PROCEDURE (VAR this: GDLightMapDesc) m90paint9019090pO90rV*(l90graphics: Object);
  VAR
    l90obstacle: Object;
    l90radius: INTEGER;
    l90cx: INTEGER;
    l90cy: INTEGER;
    l90angle: INTEGER;
    l90cos: LONGREAL;
    l90sin: LONGREAL;
    l90right: INTEGER;
    l90bottom: INTEGER;
    l90left: INTEGER;
    l90dy90j1: INTEGER;
    l90index: INTEGER;
    l90sample: INTEGER;
    l90dx90j1: INTEGER;
    l90rgb: INTEGER;
    l90u: INTEGER;
    l90v: INTEGER;
    l90old: INTEGER;
    l90x: INTEGER;
    l90y: INTEGER;
    l90light: Object;
    l90pixel: INTEGER;
    l90color: INTEGER;
    jfi90N88131: INTEGER;
    jfit90N88131: Object;
    jfi90N88203: INTEGER;
    jfit90N88203: Object;
    jfi90N883994: INTEGER;
    jfit90N883994: Object;
  PROCEDURE jif90N88675(): INTEGER;
  BEGIN
    IF jgetf90textured9090cLight(l90light) THEN RETURN jm90Angle9009090h9090cGDObject(jgetf90gdObject9090cGDGameLayer(jgetf90layer9090cLight(l90light))) ELSE RETURN 0 END;
  END jif90N88675;
BEGIN
        IF (((~this.f90ready) OR (this.f90width = 0)) OR (~jm90readFrame9049090hOAIII9090cGDCameraProjection(GDCameraProjection9090s90getInstance9009090h(), l90graphics, this.f90pixels, this.f90width, this.f90height))) THEN
            RETURN;
        END;
        IF jr90exc # NIL THEN RETURN END;
        Arrays9090s90fill9029090hAII(this.f90colors, this.f90ambient);
        IF jr90exc # NIL THEN RETURN END;
        jfit90N88131 := jm90iterator9009090h(this.f90obstacles);
        IF jr90exc # NIL THEN RETURN END;
        jfi90N88131 := 0;
        LOOP
            IF ~jm90hasNext9009090h9090cIterator(jfit90N88131) THEN EXIT END;
            IF jr90exc # NIL THEN RETURN END;
            l90obstacle := jm90next9009090h9090cIterator(jfit90N88131);
            IF jr90exc # NIL THEN RETURN END;
            jm90update9009090h9090cGDLightMap90Obstacle(l90obstacle);
            IF jr90exc # NIL THEN RETURN END;
        END;
        jfit90N88203 := jm90iterator9009090h(this.f90lights);
        IF jr90exc # NIL THEN RETURN END;
        jfi90N88203 := 0;
        LOOP
            IF ~jm90hasNext9009090h9090cIterator(jfit90N88203) THEN EXIT END;
            IF jr90exc # NIL THEN RETURN END;
            LOOP
                l90light := jm90next9009090h9090cIterator(jfit90N88203);
                IF jr90exc # NIL THEN RETURN END;
            IF ((~jm90isVisible9009090h9090cGDGameLayer(jgetf90layer9090cLight(l90light))) OR (~jgetf90sceneLayerVisible9090cGDGameLayer(jgetf90layer9090cLight(l90light)))) THEN
                EXIT;
            END;
            IF jr90exc # NIL THEN RETURN END;
            l90radius := jgetf90radius9090cLight(l90light);
            IF jr90exc # NIL THEN RETURN END;
            Arrays9090s90fill9029090hADI(jgetf90reach9090cLight(l90light), (l90radius * l90radius));
            IF jr90exc # NIL THEN RETURN END;
            jfit90N883994 := jm90iterator9009090h(this.f90obstacles);
            IF jr90exc # NIL THEN RETURN END;
            jfi90N883994 := 0;
            LOOP
                IF ~jm90hasNext9009090h9090cIterator(jfit90N883994) THEN EXIT END;
                IF jr90exc # NIL THEN RETURN END;
                l90obstacle := jm90next9009090h9090cIterator(jfit90N883994);
                IF jr90exc # NIL THEN RETURN END;
                IF (jm90isVisible9009090h9090cGDGameLayer(jgetf90layer9090cGDLightMap90Obstacle(l90obstacle)) & jgetf90sceneLayerVisible9090cGDGameLayer(jgetf90layer9090cGDLightMap90Obstacle(l90obstacle))) THEN
                    jm90shadow9019090hAD9090cLight(l90light, jgetf90world9090cGDLightMap90Obstacle(l90obstacle));
                    IF jr90exc # NIL THEN RETURN END;
                END;
                IF jr90exc # NIL THEN RETURN END;
            END;
            l90cx := jm90getXP9009090h9090cGDGameLayer(jgetf90layer9090cLight(l90light));
            IF jr90exc # NIL THEN RETURN END;
            l90cy := jm90getYP9009090h9090cGDGameLayer(jgetf90layer9090cLight(l90light));
            IF jr90exc # NIL THEN RETURN END;
            l90angle := jif90N88675();
            IF jr90exc # NIL THEN RETURN END;
            l90cos := Math9090s90cos9019090hD(Math9090s90toRadians9019090hI(l90angle));
            IF jr90exc # NIL THEN RETURN END;
            l90sin := Math9090s90sin9019090hD(Math9090s90toRadians9019090hI(l90angle));
            IF jr90exc # NIL THEN RETURN END;
            l90right := Math9090s90min9029090hII((l90cx + l90radius), this.f90width);
            IF jr90exc # NIL THEN RETURN END;
            l90bottom := Math9090s90min9029090hII((l90cy + l90radius), this.f90height);
            IF jr90exc # NIL THEN RETURN END;
            l90left := Math9090s90max9029090hII(0, (l90cx - l90radius));
            IF jr90exc # NIL THEN RETURN END;
            l90y := Math9090s90max9029090hII(0, (l90cy - l90radius));
            IF jr90exc # NIL THEN RETURN END;
            WHILE (l90y < l90bottom) DO
                IF jr90exc # NIL THEN RETURN END;
                l90dy90j1 := (l90y - l90cy);
                IF jr90exc # NIL THEN RETURN END;
                l90index := ((l90y * this.f90width) + l90left);
                IF jr90exc # NIL THEN RETURN END;
                l90sample := (((((((l90dy90j1 + l90radius)) * l90radius) * 2) + l90left) - l90cx) + l90radius);
                IF jr90exc # NIL THEN RETURN END;
                l90x := l90left;
            LOOP
                    IF ~((l90x < l90right)) THEN EXIT END;
                    IF jr90exc # NIL THEN RETURN END;
                    LOOP
                    l90dx90j1 := (l90x - l90cx);
                    IF jr90exc # NIL THEN RETURN END;
                    
                    IF (l90angle = 0) THEN
                        l90rgb := jr90elemIntArray(jgetf90tint9090cLight(l90light), l90sample);
                        IF jr90exc # NIL THEN RETURN END;
                    ELSE
                        l90u := (l90radius + jr90l2i(Math9090s90round9019090hD(((jr90d(jr90d(l90dx90j1)) * l90cos) + (jr90d(jr90d(l90dy90j1)) * l90sin)))));
                        IF jr90exc # NIL THEN RETURN END;
                        l90v := (l90radius + jr90l2i(Math9090s90round9019090hD(((jr90d(jr90d(l90dy90j1)) * l90cos) - (jr90d(jr90d(l90dx90j1)) * l90sin)))));
                        IF jr90exc # NIL THEN RETURN END;
                        IF ((((l90u < 0) OR (l90v < 0)) OR (l90u >= (l90radius * 2))) OR (l90v >= (l90radius * 2))) THEN
                            EXIT;
                        END;
                        IF jr90exc # NIL THEN RETURN END;
                        l90rgb := jr90elemIntArray(jgetf90tint9090cLight(l90light), (((l90v * l90radius) * 2) + l90u));
                        IF jr90exc # NIL THEN RETURN END;
                    END;
                    IF jr90exc # NIL THEN RETURN END;
                    IF ((l90rgb = 0) OR (jr90d(((l90dx90j1 * l90dx90j1) + (l90dy90j1 * l90dy90j1))) > jr90elemDoubleArray(jgetf90reach9090cLight(l90light), jr90elemIntArray(jgetf90ray9090cLight(l90light), l90sample)))) THEN
                        EXIT;
                    END;
                    IF jr90exc # NIL THEN RETURN END;
                    l90old := this.f90colors.a[l90index];
                    this.f90colors.a[l90index] := jr90borI(jr90borI((jr90ishl(Math9090s90min9029090hII(255, ((jr90ishr(l90old, 16)) + (jr90ishr(l90rgb, 16)))), 16)), (jr90ishl(Math9090s90min9029090hII(255, ((jr90bandI((jr90ishr(l90old, 8)), 255)) + (jr90bandI((jr90ishr(l90rgb, 8)), 255)))), 8))), Math9090s90min9029090hII(255, ((jr90bandI(l90old, 255)) + (jr90bandI(l90rgb, 255)))));
                    IF jr90exc # NIL THEN RETURN END;
                        EXIT;
                    END;
                l90x := l90x + 1;
                l90index := l90index + 1;
                l90sample := l90sample + 1;
                END;
                l90y := l90y + 1;
            END;
            IF jr90exc # NIL THEN RETURN END;
                EXIT;
            END;
        END;
        l90index := 0;
        WHILE (l90index < jr90alen(this.f90pixels)) DO
            IF jr90exc # NIL THEN RETURN END;
            l90pixel := this.f90pixels.a[l90index];
            l90color := this.f90colors.a[l90index];
            this.f90pixels.a[l90index] := jr90borI(jr90borI(jr90borI((-16777216), (jr90ishl((jr90idiv(((jr90bandI(jr90ishr(l90pixel, 16), 255)) * (jr90ishr(l90color, 16))), 255)), 16))), (jr90ishl((jr90idiv(((jr90bandI(jr90ishr(l90pixel, 8), 255)) * (jr90bandI(jr90ishr(l90color, 8), 255))), 255)), 8))), jr90idiv(((jr90bandI(l90pixel, 255)) * (jr90bandI(l90color, 255))), 255));
            IF jr90exc # NIL THEN RETURN END;
            l90index := l90index + 1;
        END;
        IF jr90exc # NIL THEN RETURN END;
        jm90drawRGB9089090hAIIIIIIIZ9090cGraphics(l90graphics, this.f90pixels, 0, this.f90width, 0, 0, this.f90width, this.f90height, FALSE);
        IF jr90exc # NIL THEN RETURN END;
END m90paint9019090pO90rV;

(*jclass Light extends Object*)
(*jouter Light GDLightMap static*)
TYPE
  Light* = POINTER TO LightDesc;
  LightDesc* = RECORD (ObjectDesc)
    f90layer*: Object;
    f90textured*: BOOLEAN;
    f90radius*: INTEGER;
    f90tint*: JIntArray;
    f90ray*: JIntArray;
    f90reach*: JDoubleArray;
    f90dx*: JDoubleArray;
    f90dy*: JDoubleArray;
  END;
VAR
  Light9090sinit: BOOLEAN;
PROCEDURE Light9090clinit*();
BEGIN
    IF Light9090sinit THEN RETURN END;
    Light9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END Light9090clinit;
PROCEDURE Light9090initFields*(this: Light);
BEGIN
    this.f90reach := jr90newDoubleArray(GDLightMap9090sget90RAYS());
    IF jr90exc # NIL THEN RETURN END;
    this.f90dx := jr90newDoubleArray(GDLightMap9090sget90RAYS());
    IF jr90exc # NIL THEN RETURN END;
    this.f90dy := jr90newDoubleArray(GDLightMap9090sget90RAYS());
    IF jr90exc # NIL THEN RETURN END;
END Light9090initFields;
PROCEDURE Light9090init9069090pOIIIIT*(this: Light; l90layer: Object; l90radius: INTEGER; l90red: INTEGER; l90green: INTEGER; l90blue: INTEGER; l90texture: Object);
  VAR
    l90side: INTEGER;
    l90width90j1: INTEGER;
    l90height90j1: INTEGER;
    l90source: JIntArray;
    l90image: Object;
    l90i: INTEGER;
    l90index: INTEGER;
    l90distance: LONGREAL;
    l90angle90j1: LONGREAL;
    l90pixel: INTEGER;
    l90strength: LONGREAL;
    l90x: INTEGER;
    l90y: INTEGER;
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    Light9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
            this.f90layer := l90layer;
            this.f90textured := (~jm90isEmpty9009090h9090cString(l90texture));
            IF jr90exc # NIL THEN RETURN END;
            this.f90radius := l90radius;
            l90side := (l90radius * 2);
            IF jr90exc # NIL THEN RETURN END;
            this.f90tint := jr90newIntArray((l90side * l90side));
            IF jr90exc # NIL THEN RETURN END;
            this.f90ray := jr90newIntArray((l90side * l90side));
            IF jr90exc # NIL THEN RETURN END;
            l90width90j1 := 1;
            l90height90j1 := 1;
            l90source := jr90putInt(jr90newIntArray(1), 0, (-1));
            IF jr90exc # NIL THEN RETURN END;
            IF (~jm90isEmpty9009090h9090cString(l90texture)) THEN
                l90image := GDWorldImage9090s90load9019090hT(l90texture);
                IF jr90exc # NIL THEN RETURN END;
                l90width90j1 := jm90getWidth9009090h9090cImage(l90image);
                IF jr90exc # NIL THEN RETURN END;
                l90height90j1 := jm90getHeight9009090h9090cImage(l90image);
                IF jr90exc # NIL THEN RETURN END;
                l90source := jr90newIntArray((l90width90j1 * l90height90j1));
                IF jr90exc # NIL THEN RETURN END;
                jm90getRGB9079090hAIIIIIII9090cImage(l90image, l90source, 0, l90width90j1, 0, 0, l90width90j1, l90height90j1);
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            l90i := 0;
            WHILE (l90i < GDLightMap9090sget90RAYS()) DO
                IF jr90exc # NIL THEN RETURN END;
                this.f90dx.a[l90i] := Math9090s90cos9019090hD((jr90d(jr90d(l90i)) * GDLightMap9090sget90ANGLE()));
                IF jr90exc # NIL THEN RETURN END;
                this.f90dy.a[l90i] := Math9090s90sin9019090hD((jr90d(jr90d(l90i)) * GDLightMap9090sget90ANGLE()));
                IF jr90exc # NIL THEN RETURN END;
                l90i := l90i + 1;
            END;
            IF jr90exc # NIL THEN RETURN END;
            l90y := 0;
            WHILE (l90y < l90side) DO
                IF jr90exc # NIL THEN RETURN END;
                l90x := 0;
            LOOP
                    IF ~((l90x < l90side)) THEN EXIT END;
                    IF jr90exc # NIL THEN RETURN END;
                    LOOP
                    l90index := ((l90y * l90side) + l90x);
                    IF jr90exc # NIL THEN RETURN END;
                    l90distance := Math9090s90hypot9029090hII((l90x - l90radius), (l90y - l90radius));
                    IF jr90exc # NIL THEN RETURN END;
                    IF (l90distance >= jr90d(jr90d(l90radius))) THEN
                        EXIT;
                    END;
                    IF jr90exc # NIL THEN RETURN END;
                    l90angle90j1 := Math9090s90atan29029090hII((l90y - l90radius), (l90x - l90radius));
                    IF jr90exc # NIL THEN RETURN END;
                    this.f90ray.a[l90index] := jr90i16((jr90bandI(jr90l2i(Math9090s90round9019090hD((l90angle90j1 / GDLightMap9090sget90ANGLE()))), ((GDLightMap9090sget90RAYS() - 1)))));
                    IF jr90exc # NIL THEN RETURN END;
                    l90pixel := l90source.a[(((jr90idiv((l90y * l90height90j1), l90side)) * l90width90j1) + jr90idiv((l90x * l90width90j1), l90side))];
                    IF jr90exc # NIL THEN RETURN END;
                    l90strength := (((((jr90d(1.0D0) - (l90distance / jr90d(jr90d(l90radius))))) * jr90d(jr90d((jr90iushr(l90pixel, 24))))) * jr90d(jr90d((jr90bandI(l90pixel, 255))))) / 65025.0D0);
                    IF jr90exc # NIL THEN RETURN END;
                    this.f90tint.a[l90index] := jr90borI(jr90borI((jr90ishl(jr90d2i(((jr90d(jr90d(l90red)) * l90strength))), 16)), (jr90ishl(jr90d2i(((jr90d(jr90d(l90green)) * l90strength))), 8))), jr90d2i(((jr90d(jr90d(l90blue)) * l90strength))));
                    IF jr90exc # NIL THEN RETURN END;
                        EXIT;
                    END;
                l90x := l90x + 1;
                END;
                l90y := l90y + 1;
            END;
            IF jr90exc # NIL THEN RETURN END;
END Light9090init9069090pOIIIIT;
PROCEDURE Light9090new9069090pOIIIIT*(l90layer: Object; l90radius: INTEGER; l90red: INTEGER; l90green: INTEGER; l90blue: INTEGER; l90texture: Object): Object;
  VAR this: Light;
BEGIN
    Light9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    Light9090init9069090pOIIIIT(this, l90layer, l90radius, l90red, l90green, l90blue, l90texture);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END Light9090new9069090pOIIIIT;
PROCEDURE (VAR this: LightDesc) m90shadow9019090pAD90rV*(l90points: JDoubleArray);
  VAR
    l90x: INTEGER;
    l90y: INTEGER;
    l90j: INTEGER;
    l90ax: LONGREAL;
    l90ay: LONGREAL;
    l90ex: LONGREAL;
    l90ey: LONGREAL;
    l90cross: LONGREAL;
    l90determinant: LONGREAL;
    l90distance: LONGREAL;
    l90position: LONGREAL;
    l90rayIndex: INTEGER;
    l90i: INTEGER;
BEGIN
            l90x := jm90getXP9009090h9090cGDGameLayer(this.f90layer);
            IF jr90exc # NIL THEN RETURN END;
            l90y := jm90getYP9009090h9090cGDGameLayer(this.f90layer);
            IF jr90exc # NIL THEN RETURN END;
            l90i := 0;
            WHILE (l90i < jr90alen(l90points)) DO
                IF jr90exc # NIL THEN RETURN END;
                l90j := jr90irem(((l90i + 2)), jr90alen(l90points));
                IF jr90exc # NIL THEN RETURN END;
                l90ax := (l90points.a[l90i] - jr90d(jr90d(l90x)));
                IF jr90exc # NIL THEN RETURN END;
                l90ay := (l90points.a[(l90i + 1)] - jr90d(jr90d(l90y)));
                IF jr90exc # NIL THEN RETURN END;
                l90ex := (l90points.a[l90j] - l90points.a[l90i]);
                IF jr90exc # NIL THEN RETURN END;
                l90ey := (l90points.a[(l90j + 1)] - l90points.a[(l90i + 1)]);
                IF jr90exc # NIL THEN RETURN END;
                l90cross := ((l90ax * l90ey) - (l90ay * l90ex));
                IF jr90exc # NIL THEN RETURN END;
                l90rayIndex := 0;
            LOOP
                    IF ~((l90rayIndex < GDLightMap9090sget90RAYS())) THEN EXIT END;
                    IF jr90exc # NIL THEN RETURN END;
                    LOOP
                    l90determinant := ((this.f90dx.a[l90rayIndex] * l90ey) - (this.f90dy.a[l90rayIndex] * l90ex));
                    IF jr90exc # NIL THEN RETURN END;
                    IF (Math9090s90abs9019090hD(l90determinant) < 0.000001D0) THEN
                        EXIT;
                    END;
                    IF jr90exc # NIL THEN RETURN END;
                    l90distance := (l90cross / l90determinant);
                    IF jr90exc # NIL THEN RETURN END;
                    IF ((l90distance < jr90d(0.0D0)) OR ((l90distance * l90distance) >= this.f90reach.a[l90rayIndex])) THEN
                        EXIT;
                    END;
                    IF jr90exc # NIL THEN RETURN END;
                    l90position := ((((l90ax * this.f90dy.a[l90rayIndex]) - (l90ay * this.f90dx.a[l90rayIndex]))) / l90determinant);
                    IF jr90exc # NIL THEN RETURN END;
                    IF ((l90position >= jr90d(0.0D0)) & (l90position <= jr90d(1.0D0))) THEN
                        this.f90reach.a[l90rayIndex] := (l90distance * l90distance);
                        IF jr90exc # NIL THEN RETURN END;
                    END;
                    IF jr90exc # NIL THEN RETURN END;
                        EXIT;
                    END;
                l90rayIndex := l90rayIndex + 1;
                END;
                l90i := (l90i + 2);
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
END m90shadow9019090pAD90rV;

(*jclass GDLightMap_Obstacle extends Object*)
(*jouter GDLightMap_Obstacle GDLightMap static*)
TYPE
  GDLightMap90Obstacle* = POINTER TO GDLightMap90ObstacleDesc;
  GDLightMap90ObstacleDesc* = RECORD (ObjectDesc)
    f90layer*: Object;
    f90vertices*: JDoubleArray;
    f90world*: JDoubleArray;
    f90width*: LONGREAL;
    f90height*: LONGREAL;
  END;
VAR
  GDLightMap90Obstacle9090sinit: BOOLEAN;
PROCEDURE GDLightMap90Obstacle9090clinit*();
BEGIN
    IF GDLightMap90Obstacle9090sinit THEN RETURN END;
    GDLightMap90Obstacle9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GDLightMap90Obstacle9090clinit;
PROCEDURE GDLightMap90Obstacle9090initFields*(this: GDLightMap90Obstacle);
BEGIN
END GDLightMap90Obstacle9090initFields;
PROCEDURE GDLightMap90Obstacle9090init9049090pODDAD*(this: GDLightMap90Obstacle; l90layer: Object; l90width90j2: LONGREAL; l90height90j2: LONGREAL; l90vertices: JDoubleArray);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDLightMap90Obstacle9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
            this.f90layer := l90layer;
            this.f90width := l90width90j2;
            this.f90height := l90height90j2;
            this.f90vertices := l90vertices;
            this.f90world := jr90newDoubleArray(jr90alen(l90vertices));
            IF jr90exc # NIL THEN RETURN END;
END GDLightMap90Obstacle9090init9049090pODDAD;
PROCEDURE GDLightMap90Obstacle9090new9049090pODDAD*(l90layer: Object; l90width90j2: LONGREAL; l90height90j2: LONGREAL; l90vertices: JDoubleArray): Object;
  VAR this: GDLightMap90Obstacle;
BEGIN
    GDLightMap90Obstacle9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDLightMap90Obstacle9090init9049090pODDAD(this, l90layer, l90width90j2, l90height90j2, l90vertices);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDLightMap90Obstacle9090new9049090pODDAD;
PROCEDURE (VAR this: GDLightMap90ObstacleDesc) m90update9009090p90rV*();
  VAR
    l90angle90j1: LONGREAL;
    l90cos: LONGREAL;
    l90sin: LONGREAL;
    l90w: INTEGER;
    l90h: INTEGER;
    l90x90j1: LONGREAL;
    l90y90j1: LONGREAL;
    l90i: INTEGER;
BEGIN
            l90angle90j1 := Math9090s90toRadians9019090hI(jm90Angle9009090h9090cGDObject(jgetf90gdObject9090cGDGameLayer(this.f90layer)));
            IF jr90exc # NIL THEN RETURN END;
            l90cos := Math9090s90cos9019090hD(l90angle90j1);
            IF jr90exc # NIL THEN RETURN END;
            l90sin := Math9090s90sin9019090hD(l90angle90j1);
            IF jr90exc # NIL THEN RETURN END;
            l90w := jgetf90width9090cGDObject(jgetf90gdObject9090cGDGameLayer(this.f90layer));
            IF jr90exc # NIL THEN RETURN END;
            l90h := jgetf90height9090cGDObject(jgetf90gdObject9090cGDGameLayer(this.f90layer));
            IF jr90exc # NIL THEN RETURN END;
            l90i := 0;
            WHILE (l90i < jr90alen(this.f90vertices)) DO
                IF jr90exc # NIL THEN RETURN END;
                l90x90j1 := ((((this.f90vertices.a[l90i] / this.f90width) - 0.5D0)) * jr90d(l90w));
                IF jr90exc # NIL THEN RETURN END;
                l90y90j1 := ((((this.f90vertices.a[(l90i + 1)] / this.f90height) - 0.5D0)) * jr90d(l90h));
                IF jr90exc # NIL THEN RETURN END;
                this.f90world.a[l90i] := (((jr90d(jr90d(jm90getXP9009090h9090cGDGameLayer(this.f90layer))) + (jr90d(jr90d(l90w)) * 0.5D0)) + (l90cos * l90x90j1)) - (l90sin * l90y90j1));
                IF jr90exc # NIL THEN RETURN END;
                this.f90world.a[(l90i + 1)] := (((jr90d(jr90d(jm90getYP9009090h9090cGDGameLayer(this.f90layer))) + (jr90d(jr90d(l90h)) * 0.5D0)) + (l90sin * l90x90j1)) + (l90cos * l90y90j1));
                IF jr90exc # NIL THEN RETURN END;
                l90i := (l90i + 2);
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
END m90update9009090p90rV;

