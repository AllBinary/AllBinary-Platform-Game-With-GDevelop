(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.canvas*)

(*jclass GDCurvePath extends Object*)
TYPE
  GDCurvePath* = POINTER TO GDCurvePathDesc;
  GDCurvePathDesc* = RECORD (ObjectDesc)
    f90paths*: Object;
    f90motions*: Object;
  END;
VAR
  GDCurvePath9090sinit: BOOLEAN;
PROCEDURE GDCurvePath9090clinit*();
BEGIN
    IF GDCurvePath9090sinit THEN RETURN END;
    GDCurvePath9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GDCurvePath9090clinit;
PROCEDURE GDCurvePath9090initFields*(this: GDCurvePath);
BEGIN
    this.f90paths := HashMap9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90motions := WeakHashMap9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
END GDCurvePath9090initFields;
PROCEDURE GDCurvePath9090init9009090p*(this: GDCurvePath);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDCurvePath9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
END GDCurvePath9090init9009090p;
PROCEDURE GDCurvePath9090new9009090p*(): Object;
  VAR this: GDCurvePath;
BEGIN
    GDCurvePath9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDCurvePath9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDCurvePath9090new9009090p;
(*jparams GDCurvePath__m_create_2__pTT_rV String,String*)
PROCEDURE (VAR this: GDCurvePathDesc) m90create9029090pTT90rV*(l90name: Object; l90svg: Object);
  VAR
    l90track: Object;
BEGIN
        l90track := Track9090new9009090h();
        IF jr90exc # NIL THEN RETURN END;
        jm90parse9019090hT9090cTrack(l90track, l90svg);
        IF jr90exc # NIL THEN RETURN END;
        jm90put9029090hTO9090cHashMap(this.f90paths, l90name, l90track);
        IF jr90exc # NIL THEN RETURN END;
END m90create9029090pTT90rV;
(*jparams GDCurvePath__m_endpoint_2__pTZ_rD String,_*)
PROCEDURE (VAR this: GDCurvePathDesc) m90endpoint9029090pTZ90rD*(l90name: Object; l90horizontal: BOOLEAN): LONGREAL;
  VAR
    l90track: Object;
  PROCEDURE jif90N887991(): LONGREAL;
  BEGIN
    IF l90horizontal THEN RETURN jgetf90x9090cTrack(l90track) ELSE RETURN jgetf90y9090cTrack(l90track) END;
  END jif90N887991;
BEGIN
        IF (~jm90containsKey9019090hT9090cHashMap(this.f90paths, l90name)) THEN
            RETURN 0.0D0;
        END;
        IF jr90exc # NIL THEN RETURN 0.0 END;
        l90track := jm90get9019090hT9090cHashMap(this.f90paths, l90name);
        IF jr90exc # NIL THEN RETURN 0.0 END;
        RETURN jif90N887991();
    RETURN 0.0D0;
END m90endpoint9029090pTZ90rD;
(*jparams GDCurvePath__m_scale_3__pTDD_rV String,_,_*)
PROCEDURE (VAR this: GDCurvePathDesc) m90scale9039090pTDD90rV*(l90name: Object; l90x: LONGREAL; l90y: LONGREAL);
  VAR
    l90result: Object;
    l90point: JDoubleArray;
    jfi90N889948: INTEGER;
    jfit90N889948: Object;
BEGIN
        l90result := Track9090new9009090h();
        IF jr90exc # NIL THEN RETURN END;
        jfit90N889948 := jm90iterator9009090h(jgetf90points9090cTrack(jm90get9019090hT9090cHashMap(this.f90paths, l90name)));
        IF jr90exc # NIL THEN RETURN END;
        jfi90N889948 := 0;
        LOOP
            IF ~jm90hasNext9009090h9090cIterator(jfit90N889948) THEN EXIT END;
            IF jr90exc # NIL THEN RETURN END;
            l90point := jr90toDoubleArray(jm90next9009090h9090cIterator(jfit90N889948));
            IF jr90exc # NIL THEN RETURN END;
            jm90add9029090hDD9090cTrack(l90result, (l90x * l90point.a[0]), (l90y * l90point.a[1]));
            IF jr90exc # NIL THEN RETURN END;
        END;
        jm90put9029090hTO9090cHashMap(this.f90paths, l90name, l90result);
        IF jr90exc # NIL THEN RETURN END;
END m90scale9039090pTDD90rV;
(*jparams GDCurvePath__m_assign_3__pOTZ_rV GDGameLayer,String,_*)
PROCEDURE (VAR this: GDCurvePathDesc) m90assign9039090pOTZ90rV*(l90owner: Object; l90name: Object; l90repeat: BOOLEAN);
BEGIN
        jm90put9029090hOO9090cWeakHashMap(this.f90motions, l90owner, GDCurvePath90Motion9090new9039090hOOZ(jm90get9019090hT9090cHashMap(this.f90paths, l90name), l90owner, l90repeat));
        IF jr90exc # NIL THEN RETURN END;
END m90assign9039090pOTZ90rV;
(*jparams GDCurvePath__m_position_2__pOD_rV GDGameLayer,_*)
PROCEDURE (VAR this: GDCurvePathDesc) m90position9029090pOD90rV*(l90owner: Object; l90offset: LONGREAL);
BEGIN
        IF jm90containsKey9019090hO9090cWeakHashMap(this.f90motions, l90owner) THEN
            jr90setget(jgetf90offset9090cGDCurvePath90Motion(jm90get9019090hO9090cWeakHashMap(this.f90motions, l90owner)), l90offset);
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90position9029090pOD90rV;
(*jparams GDCurvePath__m_accelerate_3__pODD_rV GDGameLayer,_,_*)
PROCEDURE (VAR this: GDCurvePathDesc) m90accelerate9039090pODD90rV*(l90owner: Object; l90target: LONGREAL; l90amount: LONGREAL);
  VAR
    l90motion: Object;
BEGIN
        IF (~jm90containsKey9019090hO9090cWeakHashMap(this.f90motions, l90owner)) THEN
            RETURN;
        END;
        IF jr90exc # NIL THEN RETURN END;
        l90motion := jm90get9019090hO9090cWeakHashMap(this.f90motions, l90owner);
        IF jr90exc # NIL THEN RETURN END;
        jr90setget(jgetf90target9090cGDCurvePath90Motion(l90motion), l90target);
        IF jr90exc # NIL THEN RETURN END;
        jr90setget(jgetf90acceleration9090cGDCurvePath90Motion(l90motion), Math9090s90abs9019090hD(l90amount));
        IF jr90exc # NIL THEN RETURN END;
END m90accelerate9039090pODD90rV;
(*jparams GDCurvePath__m_speed_1__pO_rD GDGameLayer*)
PROCEDURE (VAR this: GDCurvePathDesc) m90speed9019090pO90rD*(l90owner: Object): LONGREAL;
  PROCEDURE jif90N899867(): LONGREAL;
  BEGIN
    IF jm90containsKey9019090hO9090cWeakHashMap(this.f90motions, l90owner) THEN RETURN jgetf90speed9090cGDCurvePath90Motion(jm90get9019090hO9090cWeakHashMap(this.f90motions, l90owner)) ELSE RETURN 0 END;
  END jif90N899867;
BEGIN
        RETURN jif90N899867();
    RETURN 0.0D0;
END m90speed9019090pO90rD;
(*jparams GDCurvePath__m_angle_1__pO_rD GDGameLayer*)
PROCEDURE (VAR this: GDCurvePathDesc) m90angle9019090pO90rD*(l90owner: Object): LONGREAL;
  PROCEDURE jif90N990000(): LONGREAL;
  BEGIN
    IF jm90containsKey9019090hO9090cWeakHashMap(this.f90motions, l90owner) THEN RETURN jgetf90angle9090cGDCurvePath90Motion(jm90get9019090hO9090cWeakHashMap(this.f90motions, l90owner)) ELSE RETURN 0 END;
  END jif90N990000;
BEGIN
        RETURN jif90N990000();
    RETURN 0.0D0;
END m90angle9019090pO90rD;
(*jparams GDCurvePath__m_step_2__pOJ_rV GDGameLayer,_*)
PROCEDURE (VAR this: GDCurvePathDesc) m90step9029090pOJ90rV*(l90layer: Object; l90delta: LONGINT);
  VAR
    l90motion: Object;
    l90change: LONGREAL;
    l90track: Object;
    l90high: INTEGER;
    l90low: INTEGER;
    l90middle: INTEGER;
    l90a90j1: JDoubleArray;
    l90b90j1: JDoubleArray;
    l90t: LONGREAL;
  PROCEDURE jif90N991511(): INTEGER;
  BEGIN
    IF (jgetf90speed9090cGDCurvePath90Motion(l90motion) < jr90d(0)) THEN RETURN 180 ELSE RETURN 0 END;
  END jif90N991511;
BEGIN
        IF (~jm90containsKey9019090hO9090cWeakHashMap(this.f90motions, l90layer)) THEN
            RETURN;
        END;
        IF jr90exc # NIL THEN RETURN END;
        l90motion := jm90get9019090hO9090cWeakHashMap(this.f90motions, l90layer);
        IF jr90exc # NIL THEN RETURN END;
        l90change := ((jgetf90acceleration9090cGDCurvePath90Motion(l90motion) * jr90d(l90delta)) / 1000.0D0);
        IF jr90exc # NIL THEN RETURN END;
        jr90setget(jgetf90speed9090cGDCurvePath90Motion(l90motion), (jgetf90speed9090cGDCurvePath90Motion(l90motion) + Math9090s90max9029090hDD((-l90change), Math9090s90min9029090hDD(l90change, (jgetf90target9090cGDCurvePath90Motion(l90motion) - jgetf90speed9090cGDCurvePath90Motion(l90motion))))));
        IF jr90exc # NIL THEN RETURN END;
        l90track := jgetf90track9090cGDCurvePath90Motion(l90motion);
        IF jr90exc # NIL THEN RETURN END;
        jr90setget(jgetf90offset9090cGDCurvePath90Motion(l90motion), (jgetf90offset9090cGDCurvePath90Motion(l90motion) + ((jgetf90speed9090cGDCurvePath90Motion(l90motion) * jr90d(l90delta)) / 1000.0D0)));
        IF jr90exc # NIL THEN RETURN END;
        IF jgetf90repeat9090cGDCurvePath90Motion(l90motion) THEN
            jr90setget(jgetf90offset9090cGDCurvePath90Motion(l90motion), (jgetf90offset9090cGDCurvePath90Motion(l90motion) - (Math9090s90floor9019090hD((jgetf90offset9090cGDCurvePath90Motion(l90motion) / jr90d(jgetf90length9090cTrack(l90track)))) * jr90d(jr90d(jgetf90length9090cTrack(l90track))))));
            IF jr90exc # NIL THEN RETURN END;
        ELSE
            jr90setget(jgetf90offset9090cGDCurvePath90Motion(l90motion), Math9090s90max9029090hID(0, Math9090s90min9029090hID(jgetf90length9090cTrack(l90track), jgetf90offset9090cGDCurvePath90Motion(l90motion))));
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        l90high := (jm90size9009090h9090cArrayList(jgetf90points9090cTrack(l90track)) - 1);
        IF jr90exc # NIL THEN RETURN END;
        l90low := 0;
        WHILE ((l90high - l90low) > 1) DO
            IF jr90exc # NIL THEN RETURN END;
            l90middle := jr90idiv(((l90high + l90low)), 2);
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemDoubleArray(jr90toDoubleArray(jm90get9019090hI9090cArrayList(jgetf90points9090cTrack(l90track), l90middle)), 2) < jgetf90offset9090cGDCurvePath90Motion(l90motion)) THEN
                l90low := l90middle;
            ELSE
                l90high := l90middle;
            END;
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        l90a90j1 := jr90toDoubleArray(jm90get9019090hI9090cArrayList(jgetf90points9090cTrack(l90track), l90low));
        IF jr90exc # NIL THEN RETURN END;
        l90b90j1 := jr90toDoubleArray(jm90get9019090hI9090cArrayList(jgetf90points9090cTrack(l90track), l90high));
        IF jr90exc # NIL THEN RETURN END;
        l90t := (((jgetf90offset9090cGDCurvePath90Motion(l90motion) - l90a90j1.a[2])) / Math9090s90max9029090hDD(0.000001D0, (l90b90j1.a[2] - l90a90j1.a[2])));
        IF jr90exc # NIL THEN RETURN END;
        jr90setget(jgetf90angle9090cGDCurvePath90Motion(l90motion), (Math9090s90toDegrees9019090hD(Math9090s90atan29029090hDD((l90b90j1.a[1] - l90a90j1.a[1]), (l90b90j1.a[0] - l90a90j1.a[0]))) + jr90d(jr90d((jif90N991511())))));
        IF jr90exc # NIL THEN RETURN END;
        IF (jgetf90angle9090cGDCurvePath90Motion(l90motion) < jr90d(0)) THEN
            jr90setget(jgetf90angle9090cGDCurvePath90Motion(l90motion), (jgetf90angle9090cGDCurvePath90Motion(l90motion) + 360));
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        jm90setX9019090hI9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer), jr90l2i(Math9090s90round9019090hD(((jgetf90x9090cGDCurvePath90Motion(l90motion) + l90a90j1.a[0]) + (((l90b90j1.a[0] - l90a90j1.a[0])) * l90t)))));
        IF jr90exc # NIL THEN RETURN END;
        jm90setY9019090hI9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer), jr90l2i(Math9090s90round9019090hD(((jgetf90y9090cGDCurvePath90Motion(l90motion) + l90a90j1.a[1]) + (((l90b90j1.a[1] - l90a90j1.a[1])) * l90t)))));
        IF jr90exc # NIL THEN RETURN END;
        jm90updatePosition9009090h9090cGDGameLayer(l90layer);
        IF jr90exc # NIL THEN RETURN END;
END m90step9029090pOJ90rV;

(*jclass Track extends Object*)
(*jouter Track GDCurvePath static*)
TYPE
  Track* = POINTER TO TrackDesc;
  TrackDesc* = RECORD (ObjectDesc)
    f90points*: Object;
    f90length*: LONGREAL;
    f90x*: LONGREAL;
    f90y*: LONGREAL;
    f90cx*: LONGREAL;
    f90cy*: LONGREAL;
  END;
VAR
  Track9090sinit: BOOLEAN;
PROCEDURE Track9090clinit*();
BEGIN
    IF Track9090sinit THEN RETURN END;
    Track9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END Track9090clinit;
PROCEDURE Track9090initFields*(this: Track);
BEGIN
    this.f90points := ArrayList9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
END Track9090initFields;
PROCEDURE Track9090init9009090p*(this: Track);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    Track9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
END Track9090init9009090p;
PROCEDURE Track9090new9009090p*(): Object;
  VAR this: Track;
BEGIN
    Track9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    Track9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END Track9090new9009090p;
PROCEDURE (VAR this: TrackDesc) m90add9029090pDD90rV*(l90x: LONGREAL; l90y: LONGREAL);
BEGIN
            IF (~jm90isEmpty9009090h9090cArrayList(this.f90points)) THEN
                this.f90length := jr90d2i((jr90d(this.f90length) + Math9090s90hypot9029090hDD((l90x - this.f90x), (l90y - this.f90y))));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            this.f90x := l90x;
            this.f90y := l90y;
            jm90add9019090hAD9090cArrayList(this.f90points, jr90putDouble(jr90putDouble(jr90putDouble(jr90newDoubleArray(3), 0, l90x), 1, l90y), 2, jr90d(this.f90length)));
            IF jr90exc # NIL THEN RETURN END;
END m90add9029090pDD90rV;
PROCEDURE (VAR this: TrackDesc) m90cubic9069090pDDDDDD90rV*(l90a: LONGREAL; l90b: LONGREAL; l90c: LONGREAL; l90d: LONGREAL; l90e: LONGREAL; l90f: LONGREAL);
  VAR
    l90startX: LONGREAL;
    l90startY: LONGREAL;
    l90t: LONGREAL;
    l90u: LONGREAL;
    l90i: INTEGER;
BEGIN
            l90startX := this.f90x;
            l90startY := this.f90y;
            l90i := 1;
            WHILE (l90i <= 48) DO
                IF jr90exc # NIL THEN RETURN END;
                l90t := (jr90d(jr90d(l90i)) / 48.0D0);
                IF jr90exc # NIL THEN RETURN END;
                l90u := (jr90d(1.0D0) - l90t);
                IF jr90exc # NIL THEN RETURN END;
                Track9090u90add9029090hDD(this.jself, ((((((l90u * l90u) * l90u) * l90startX) + ((((jr90d(3.0D0) * l90u) * l90u) * l90t) * l90a)) + ((((jr90d(3.0D0) * l90u) * l90t) * l90t) * l90c)) + (((l90t * l90t) * l90t) * l90e)), ((((((l90u * l90u) * l90u) * l90startY) + ((((jr90d(3.0D0) * l90u) * l90u) * l90t) * l90b)) + ((((jr90d(3.0D0) * l90u) * l90t) * l90t) * l90d)) + (((l90t * l90t) * l90t) * l90f)));
                IF jr90exc # NIL THEN RETURN END;
                l90i := l90i + 1;
            END;
            IF jr90exc # NIL THEN RETURN END;
            this.f90cx := l90c;
            this.f90cy := l90d;
END m90cubic9069090pDDDDDD90rV;
(*jparams Track__m_parse_1__pT_rV String*)
PROCEDURE (VAR this: TrackDesc) m90parse9019090pT90rV*(l90svg: Object);
  VAR
    l90index: INTEGER;
    l90mode: INTEGER;
    l90values: JDoubleArray;
    l90count: INTEGER;
    l90first: INTEGER;
    l90start: INTEGER;
    l90base: LONGREAL;
    jsw90N87032: INTEGER;
    jswcont90N87032: BOOLEAN;
  PROCEDURE ^ jif90N86828(): LONGREAL;
  PROCEDURE ^ jif90N86865(): LONGREAL;
  PROCEDURE jif90N86828(): LONGREAL;
  BEGIN
    IF Character9090s90isLowerCase9019090hC(l90mode) THEN RETURN (jif90N86865()) ELSE RETURN 0 END;
  END jif90N86828;
  PROCEDURE jif90N86865(): LONGREAL;
  BEGIN
    IF (jr90irem(l90count, 2) = 0) THEN RETURN this.f90x ELSE RETURN this.f90y END;
  END jif90N86865;
BEGIN
            l90index := 0;
            l90mode := 77;
            l90values := jr90newDoubleArray(6);
            IF jr90exc # NIL THEN RETURN END;
            l90count := 0;
            LOOP
                IF ~((l90index < jm90length9009090h9090cString(l90svg))) THEN EXIT END;
                IF jr90exc # NIL THEN RETURN END;
                LOOP
                l90first := jm90charAt9019090hI9090cString(l90svg, l90index);
                IF jr90exc # NIL THEN RETURN END;
                IF (Character9090s90isWhitespace9019090hC(l90first) OR (l90first = 44)) THEN
                    l90index := l90index + 1;
                    EXIT;
                END;
                IF jr90exc # NIL THEN RETURN END;
                IF Character9090s90isLetter9019090hC(l90first) THEN
                    l90mode := l90first;
                    l90index := l90index + 1;
                    IF ((l90mode = 122) OR (l90mode = 90)) THEN
                        Track9090u90add9029090hUU(this.jself, jr90elemDoubleArray(jr90toDoubleArray(jm90get9019090hI9090cArrayList(this.f90points, 0)), 0), jr90elemDoubleArray(jr90toDoubleArray(jm90get9019090hI9090cArrayList(this.f90points, 0)), 1));
                        IF jr90exc # NIL THEN RETURN END;
                    END;
                    IF jr90exc # NIL THEN RETURN END;
                    EXIT;
                END;
                IF jr90exc # NIL THEN RETURN END;
                l90start := l90index;
                IF ((l90first = 45) OR (l90first = 43)) THEN
                    l90index := l90index + 1;
                END;
                IF jr90exc # NIL THEN RETURN END;
                WHILE ((l90index < jm90length9009090h9090cString(l90svg)) & Character9090s90isDigit9019090hU(jm90charAt9019090hI9090cString(l90svg, l90index))) DO
                    IF jr90exc # NIL THEN RETURN END;
                    l90index := l90index + 1;
                END;
                IF jr90exc # NIL THEN RETURN END;
                IF ((l90index < jm90length9009090h9090cString(l90svg)) & (jm90charAt9019090hI9090cString(l90svg, l90index) = 46)) THEN
                    l90index := l90index + 1;
                    WHILE ((l90index < jm90length9009090h9090cString(l90svg)) & Character9090s90isDigit9019090hU(jm90charAt9019090hI9090cString(l90svg, l90index))) DO
                        IF jr90exc # NIL THEN RETURN END;
                        l90index := l90index + 1;
                    END;
                    IF jr90exc # NIL THEN RETURN END;
                END;
                IF jr90exc # NIL THEN RETURN END;
                l90base := jif90N86828();
                IF jr90exc # NIL THEN RETURN END;
                l90values.a[jr90postincI(l90count)] := (l90base + Double9090s90parseDouble9019090hT(jm90substring9029090hII9090cString(l90svg, l90start, l90index)));
                IF jr90exc # NIL THEN RETURN END;
                jswcont90N87032 := FALSE;
                jsw90N87032 := Character9090s90toUpperCase9019090hC(l90mode);
                IF jr90exc # NIL THEN RETURN END;
                LOOP
                    IF FALSE THEN
                    ELSIF (jsw90N87032 = 77) OR (jsw90N87032 = 76) THEN
                        IF (l90count = 2) THEN
                            Track9090u90add9029090hDD(this.jself, l90values.a[0], l90values.a[1]);
                            IF jr90exc # NIL THEN RETURN END;
                            l90count := 0;
                        END;
                        IF jr90exc # NIL THEN RETURN END;
                        EXIT;
                    ELSIF (jsw90N87032 = 67) THEN
                        IF (l90count = 6) THEN
                            Track9090u90cubic9069090hDDDDDD(this.jself, l90values.a[0], l90values.a[1], l90values.a[2], l90values.a[3], l90values.a[4], l90values.a[5]);
                            IF jr90exc # NIL THEN RETURN END;
                            l90count := 0;
                        END;
                        IF jr90exc # NIL THEN RETURN END;
                        EXIT;
                    ELSIF (jsw90N87032 = 83) THEN
                        IF (l90count = 4) THEN
                            Track9090u90cubic9069090hDDDDDD(this.jself, ((jr90d(2.0D0) * this.f90x) - this.f90cx), ((jr90d(2.0D0) * this.f90y) - this.f90cy), l90values.a[0], l90values.a[1], l90values.a[2], l90values.a[3]);
                            IF jr90exc # NIL THEN RETURN END;
                            l90count := 0;
                        END;
                        IF jr90exc # NIL THEN RETURN END;
                        EXIT;
                    ELSE
                        jr90throw(IllegalArgumentException9090new9019090hT(jr90concat(jr90str("Unsupported SVG command "), jr90strC(l90mode))));
                        IF jr90exc # NIL THEN RETURN END;
                    END;
                    IF jr90exc # NIL THEN RETURN END;
                    EXIT;
                END;
                    EXIT;
                END;
            END;
            IF ((l90count # 0) OR (this.f90length = 0)) THEN
                jr90throw(IllegalArgumentException9090new9019090hT(jr90str("Incomplete SVG path")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
END m90parse9019090pT90rV;

(*jclass GDCurvePath_Motion extends Object*)
(*jouter GDCurvePath_Motion GDCurvePath static*)
TYPE
  GDCurvePath90Motion* = POINTER TO GDCurvePath90MotionDesc;
  GDCurvePath90MotionDesc* = RECORD (ObjectDesc)
    f90track*: Object;
    f90x*: LONGREAL;
    f90y*: LONGREAL;
    f90repeat*: BOOLEAN;
    f90speed*: LONGREAL;
    f90target*: LONGREAL;
    f90acceleration*: LONGREAL;
    f90offset*: LONGREAL;
    f90angle*: LONGREAL;
  END;
VAR
  GDCurvePath90Motion9090sinit: BOOLEAN;
PROCEDURE GDCurvePath90Motion9090clinit*();
BEGIN
    IF GDCurvePath90Motion9090sinit THEN RETURN END;
    GDCurvePath90Motion9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GDCurvePath90Motion9090clinit;
PROCEDURE GDCurvePath90Motion9090initFields*(this: GDCurvePath90Motion);
BEGIN
END GDCurvePath90Motion9090initFields;
PROCEDURE GDCurvePath90Motion9090init9039090pOOZ*(this: GDCurvePath90Motion; l90track: Object; l90layer: Object; l90repeat: BOOLEAN);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDCurvePath90Motion9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
            this.f90track := l90track;
            this.f90x := (jm90getXP9009090h9090cGDGameLayer(l90layer) - jr90elemDoubleArray(jr90toDoubleArray(jm90get9019090hI9090cArrayList(jgetf90points9090cTrack(l90track), 0)), 0));
            IF jr90exc # NIL THEN RETURN END;
            this.f90y := (jm90getYP9009090h9090cGDGameLayer(l90layer) - jr90elemDoubleArray(jr90toDoubleArray(jm90get9019090hI9090cArrayList(jgetf90points9090cTrack(l90track), 0)), 1));
            IF jr90exc # NIL THEN RETURN END;
            this.f90repeat := l90repeat;
END GDCurvePath90Motion9090init9039090pOOZ;
PROCEDURE GDCurvePath90Motion9090new9039090pOOZ*(l90track: Object; l90layer: Object; l90repeat: BOOLEAN): Object;
  VAR this: GDCurvePath90Motion;
BEGIN
    GDCurvePath90Motion9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDCurvePath90Motion9090init9039090pOOZ(this, l90track, l90layer, l90repeat);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDCurvePath90Motion9090new9039090pOOZ;

