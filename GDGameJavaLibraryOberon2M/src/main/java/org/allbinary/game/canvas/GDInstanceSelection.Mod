(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.canvas*)

(*jclass GDInstanceSelection extends Object*)
TYPE
  GDInstanceSelection* = POINTER TO GDInstanceSelectionDesc;
  GDInstanceSelectionDesc* = RECORD (ObjectDesc)
    f90members*: Object;
  END;
VAR
  GDInstanceSelection9090sinit: BOOLEAN;
PROCEDURE GDInstanceSelection9090clinit*();
BEGIN
    IF GDInstanceSelection9090sinit THEN RETURN END;
    GDInstanceSelection9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GDInstanceSelection9090clinit;
PROCEDURE GDInstanceSelection9090initFields*(this: GDInstanceSelection);
BEGIN
    this.f90members := IdentityHashMap9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
END GDInstanceSelection9090initFields;
PROCEDURE GDInstanceSelection9090init9009090p*(this: GDInstanceSelection);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDInstanceSelection9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
END GDInstanceSelection9090init9009090p;
PROCEDURE GDInstanceSelection9090new9009090p*(): Object;
  VAR this: GDInstanceSelection;
BEGIN
    GDInstanceSelection9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDInstanceSelection9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDInstanceSelection9090new9009090p;
PROCEDURE (VAR this: GDInstanceSelectionDesc) m90reset9009090p90rV*();
BEGIN
        jm90clear9009090h9090cIdentityHashMap(this.f90members);
        IF jr90exc # NIL THEN RETURN END;
END m90reset9009090p90rV;
(*jparams GDInstanceSelection__m_include_1__pO_rV GDGameLayer*)
PROCEDURE (VAR this: GDInstanceSelectionDesc) m90include9019090pO90rV*(l90layer: Object);
BEGIN
        jm90put9029090hOU9090cIdentityHashMap(this.f90members, l90layer, Boolean9090s90valueOf9019090hZ(TRUE));
        IF jr90exc # NIL THEN RETURN END;
END m90include9019090pO90rV;
(*jparams GDInstanceSelection__m_includes_1__pO_rZ GDGameLayer*)
PROCEDURE (VAR this: GDInstanceSelectionDesc) m90includes9019090pO90rZ*(l90layer: Object): BOOLEAN;
BEGIN
        RETURN jm90equals9019090hU(TRUE, jm90get9019090hO9090cIdentityHashMap(this.f90members, l90layer));
    RETURN FALSE;
END m90includes9019090pO90rZ;
(*jparams GDInstanceSelection__m_consider_1__pO_rV GDGameLayer*)
PROCEDURE (VAR this: GDInstanceSelectionDesc) m90consider9019090pO90rV*(l90layer: Object);
BEGIN
        IF (~jm90containsKey9019090hO9090cIdentityHashMap(this.f90members, l90layer)) THEN
            jm90put9029090hOU9090cIdentityHashMap(this.f90members, l90layer, Boolean9090s90valueOf9019090hZ(FALSE));
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90consider9019090pO90rV;
(*jparams GDInstanceSelection__m_restrict_1__pO_rV ArrayList*)
PROCEDURE (VAR this: GDInstanceSelectionDesc) m90restrict9019090pO90rV*(l90layers: Object);
  VAR
    l90layer: Object;
    l90i: INTEGER;
BEGIN
        l90i := (jm90size9009090h9090cArrayList(l90layers) - 1);
        IF jr90exc # NIL THEN RETURN END;
        WHILE (l90i >= 0) DO
            IF jr90exc # NIL THEN RETURN END;
            l90layer := jm90get9019090hI9090cArrayList(l90layers, l90i);
            IF jr90exc # NIL THEN RETURN END;
            IF jm90equals9019090hU(FALSE, jm90get9019090hO9090cIdentityHashMap(this.f90members, l90layer)) THEN
                jm90remove9019090hI9090cArrayList(l90layers, l90i);
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            l90i := l90i - 1;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90restrict9019090pO90rV;
(*jparams GDInstanceSelection__m_choose_2__pOO_rZ ArrayList,Random*)
PROCEDURE (VAR this: GDInstanceSelectionDesc) m90choose9029090pOO90rZ*(l90layers: Object; l90random: Object): BOOLEAN;
  VAR
    l90live: INTEGER;
    l90layer: Object;
    l90index: INTEGER;
    jfi90N85344: INTEGER;
    jfit90N85344: Object;
    jfi90N85554: INTEGER;
    jfit90N85554: Object;
BEGIN
        l90live := 0;
        jfit90N85344 := jm90iterator9009090h(l90layers);
        IF jr90exc # NIL THEN RETURN FALSE END;
        jfi90N85344 := 0;
        LOOP
            IF ~jm90hasNext9009090h9090cIterator(jfit90N85344) THEN EXIT END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            l90layer := jm90next9009090h9090cIterator(jfit90N85344);
            IF jr90exc # NIL THEN RETURN FALSE END;
            GDInstanceSelection9090u90consider9019090hO(this.jself, l90layer);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF (~jm90isDestroyed9009090h9090cGDGameLayer(l90layer)) THEN
                l90live := l90live + 1;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
        END;
        IF (l90live = 0) THEN
            RETURN FALSE;
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90index := jm90nextInt9019090hI9090cRandom(l90random, l90live);
        IF jr90exc # NIL THEN RETURN FALSE END;
        jfit90N85554 := jm90iterator9009090h(l90layers);
        IF jr90exc # NIL THEN RETURN FALSE END;
        jfi90N85554 := 0;
        LOOP
            IF ~jm90hasNext9009090h9090cIterator(jfit90N85554) THEN EXIT END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            l90layer := jm90next9009090h9090cIterator(jfit90N85554);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF ((~jm90isDestroyed9009090h9090cGDGameLayer(l90layer)) & (jr90postdecI(l90index) = 0)) THEN
                GDInstanceSelection9090u90include9019090hO(this.jself, l90layer);
                IF jr90exc # NIL THEN RETURN FALSE END;
                RETURN TRUE;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
        END;
        RETURN FALSE;
    RETURN FALSE;
END m90choose9029090pOO90rZ;
(*jparams GDInstanceSelection__m_facing_4__pOODZ_rZ ArrayList,ArrayList,_,_*)
PROCEDURE (VAR this: GDInstanceSelectionDesc) m90facing9049090pOODZ90rZ*(l90subjects: Object; l90targets: Object; l90tolerance: LONGREAL; l90inverted: BOOLEAN): BOOLEAN;
  VAR
    l90matched: BOOLEAN;
    l90layer: Object;
    l90subject: Object;
    l90x: LONGREAL;
    l90y: LONGREAL;
    l90any: BOOLEAN;
    l90target: Object;
    l90dx: LONGREAL;
    l90dy: LONGREAL;
    l90angle: LONGREAL;
    l90delta: LONGREAL;
    l90second: Object;
    l90first: Object;
    jfi90N85844: INTEGER;
    jfit90N85844: Object;
    jfi90N859922: INTEGER;
    jfit90N859922: Object;
    jfi90N86215: INTEGER;
    jfit90N86215: Object;
BEGIN
        l90matched := FALSE;
        IF (~l90inverted) THEN
            jfit90N85844 := jm90iterator9009090h(l90targets);
            IF jr90exc # NIL THEN RETURN FALSE END;
            jfi90N85844 := 0;
            LOOP
                IF ~jm90hasNext9009090h9090cIterator(jfit90N85844) THEN EXIT END;
                IF jr90exc # NIL THEN RETURN FALSE END;
                l90layer := jm90next9009090h9090cIterator(jfit90N85844);
                IF jr90exc # NIL THEN RETURN FALSE END;
                GDInstanceSelection9090u90consider9019090hO(this.jself, l90layer);
                IF jr90exc # NIL THEN RETURN FALSE END;
            END;
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        jfit90N859922 := jm90iterator9009090h(l90subjects);
        IF jr90exc # NIL THEN RETURN FALSE END;
        jfi90N859922 := 0;
        LOOP
            IF ~jm90hasNext9009090h9090cIterator(jfit90N859922) THEN EXIT END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            LOOP
                l90first := jm90next9009090h9090cIterator(jfit90N859922);
                IF jr90exc # NIL THEN RETURN FALSE END;
            GDInstanceSelection9090u90consider9019090hO(this.jself, l90first);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF jm90isDestroyed9009090h9090cGDGameLayer(l90first) THEN
                EXIT;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            l90subject := jgetf90gdObject9090cGDGameLayer(l90first);
            IF jr90exc # NIL THEN RETURN FALSE END;
            l90x := (jr90d(jr90d(jm90X9009090h9090cGDObject(l90subject))) + (jr90d(jr90d(jgetf90width9090cGDObject(l90subject))) * 0.5D0));
            IF jr90exc # NIL THEN RETURN FALSE END;
            l90y := (jr90d(jr90d(jm90Y9009090h9090cGDObject(l90subject))) + (jr90d(jr90d(jgetf90height9090cGDObject(l90subject))) * 0.5D0));
            IF jr90exc # NIL THEN RETURN FALSE END;
            l90any := FALSE;
            jfit90N86215 := jm90iterator9009090h(l90targets);
            IF jr90exc # NIL THEN RETURN FALSE END;
            jfi90N86215 := 0;
            LOOP
                IF ~jm90hasNext9009090h9090cIterator(jfit90N86215) THEN EXIT END;
                IF jr90exc # NIL THEN RETURN FALSE END;
                LOOP
                    l90second := jm90next9009090h9090cIterator(jfit90N86215);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                IF ((l90first = l90second) OR jm90isDestroyed9009090h9090cGDGameLayer(l90second)) THEN
                    EXIT;
                END;
                IF jr90exc # NIL THEN RETURN FALSE END;
                l90target := jgetf90gdObject9090cGDGameLayer(l90second);
                IF jr90exc # NIL THEN RETURN FALSE END;
                l90dx := ((jr90d(jr90d(jm90X9009090h9090cGDObject(l90target))) + (jr90d(jr90d(jgetf90width9090cGDObject(l90target))) * 0.5D0)) - l90x);
                IF jr90exc # NIL THEN RETURN FALSE END;
                l90dy := ((jr90d(jr90d(jm90Y9009090h9090cGDObject(l90target))) + (jr90d(jr90d(jgetf90height9090cGDObject(l90target))) * 0.5D0)) - l90y);
                IF jr90exc # NIL THEN RETURN FALSE END;
                l90angle := Math9090s90toDegrees9019090hD(Math9090s90atan29029090hDD(l90dy, l90dx));
                IF jr90exc # NIL THEN RETURN FALSE END;
                l90delta := Math9090s90IEEEremainder9029090hDD((jr90d(jr90d(jm90Angle9009090h9090cGDObject(l90subject))) - l90angle), 360.0D0);
                IF jr90exc # NIL THEN RETURN FALSE END;
                IF (Math9090s90abs9019090hD(l90delta) <= (l90tolerance * 0.5D0)) THEN
                    l90any := TRUE;
                    IF (~l90inverted) THEN
                        GDInstanceSelection9090u90include9019090hO(this.jself, l90second);
                        IF jr90exc # NIL THEN RETURN FALSE END;
                    END;
                    IF jr90exc # NIL THEN RETURN FALSE END;
                END;
                IF jr90exc # NIL THEN RETURN FALSE END;
                    EXIT;
                END;
            END;
            IF (l90any # l90inverted) THEN
                GDInstanceSelection9090u90include9019090hO(this.jself, l90first);
                IF jr90exc # NIL THEN RETURN FALSE END;
                l90matched := TRUE;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
                EXIT;
            END;
        END;
        RETURN l90matched;
    RETURN FALSE;
END m90facing9049090pOODZ90rZ;

