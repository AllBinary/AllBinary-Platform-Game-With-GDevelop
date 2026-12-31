(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.canvas*)

(*jclass GDFlock extends Object*)
TYPE
  GDFlock* = POINTER TO GDFlockDesc;
  GDFlockDesc* = RECORD (ObjectDesc)
    f90flock*: Object;
    f90stepped*: Object;
    f90birds*: JObjArray;
  END;
VAR
  GDFlock9090sinit: BOOLEAN;
PROCEDURE GDFlock9090clinit*();
BEGIN
    IF GDFlock9090sinit THEN RETURN END;
    GDFlock9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GDFlock9090clinit;
PROCEDURE GDFlock9090initFields*(this: GDFlock);
BEGIN
    this.f90flock := WeakHashMap9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90stepped := IdentityHashMap9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90birds := jr90newObjArray(0);
    IF jr90exc # NIL THEN RETURN END;
END GDFlock9090initFields;
PROCEDURE GDFlock9090init9009090p*(this: GDFlock);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDFlock9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
END GDFlock9090init9009090p;
PROCEDURE GDFlock9090new9009090p*(): Object;
  VAR this: GDFlock;
BEGIN
    GDFlock9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDFlock9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDFlock9090new9009090p;
(*jparams GDFlock__m_bird_1__pO_rO GDGameLayer*)
PROCEDURE (VAR this: GDFlockDesc) m90bird9019090pO90rO*(l90layer: Object): Object;
  VAR
    l90bird: Object;
BEGIN
        IF (~jm90containsKey9019090hO9090cWeakHashMap(this.f90flock, l90layer)) THEN
            l90bird := Bird9090new9009090h();
            IF jr90exc # NIL THEN RETURN NIL END;
            jr90setget(jgetf90x9090cBird(l90bird), jm90getXP9009090h9090cGDGameLayer(l90layer));
            IF jr90exc # NIL THEN RETURN NIL END;
            jr90setget(jgetf90y9090cBird(l90bird), jm90getYP9009090h9090cGDGameLayer(l90layer));
            IF jr90exc # NIL THEN RETURN NIL END;
            jm90put9029090hOO9090cWeakHashMap(this.f90flock, l90layer, l90bird);
            IF jr90exc # NIL THEN RETURN NIL END;
        END;
        IF jr90exc # NIL THEN RETURN NIL END;
        RETURN jm90get9019090hO9090cWeakHashMap(this.f90flock, l90layer);
    RETURN NIL;
END m90bird9019090pO90rO;
(*jparams GDFlock__m_set_3__pOTD_rV GDGameLayer,String,_*)
PROCEDURE (VAR this: GDFlockDesc) m90set9039090pOTD90rV*(l90layer: Object; l90key: Object; l90value: LONGREAL);
  VAR
    l90bird: Object;
BEGIN
        l90bird := GDFlock9090u90bird9019090hO(this.jself, l90layer);
        IF jr90exc # NIL THEN RETURN END;
        jr90setget(jgetf90changed9090cBird(l90bird), jr90borI(jgetf90changed9090cBird(l90bird), GDFlock9090s90settingMask9019090hT(l90key)));
        IF jr90exc # NIL THEN RETURN END;
        GDFlock9090s90apply9039090hOTD(l90bird, l90key, l90value);
        IF jr90exc # NIL THEN RETURN END;
END m90set9039090pOTD90rV;
(*jparams GDFlock__s_settingMask_1__pT String*)
PROCEDURE GDFlock9090s90settingMask9019090pT*(l90key: Object): INTEGER;
  VAR
    jsw90N84460: Object;
    jswcont90N84460: BOOLEAN;
BEGIN
    GDFlock9090clinit();
    IF jr90exc # NIL THEN RETURN 0 END;
        jswcont90N84460 := FALSE;
        jsw90N84460 := l90key;
        LOOP
            IF FALSE THEN
            ELSIF (jsw90N84460 = jr90str("MaxSpeed")) THEN
                RETURN 1;
            ELSIF (jsw90N84460 = jr90str("MaxAcceleration")) THEN
                RETURN 2;
            ELSIF (jsw90N84460 = jr90str("AlignmentWeight")) THEN
                RETURN 4;
            ELSIF (jsw90N84460 = jr90str("SeparationWeight")) THEN
                RETURN 8;
            ELSIF (jsw90N84460 = jr90str("CohesionWeight")) THEN
                RETURN 16;
            ELSIF (jsw90N84460 = jr90str("AlignmentRadius")) THEN
                RETURN 32;
            ELSIF (jsw90N84460 = jr90str("SeparationRadius")) THEN
                RETURN 64;
            ELSIF (jsw90N84460 = jr90str("CohesionRadius")) THEN
                RETURN 128;
            ELSE
                RETURN 0;
            END;
            IF jr90exc # NIL THEN RETURN 0 END;
            EXIT;
        END;
    RETURN 0;
END GDFlock9090s90settingMask9019090pT;
(*jparams GDFlock__m_needsConfiguration_1__pO_rZ GDGameLayer*)
PROCEDURE (VAR this: GDFlockDesc) m90needsConfiguration9019090pO90rZ*(l90layer: Object): BOOLEAN;
BEGIN
        RETURN (~jgetf90configured9090cBird(GDFlock9090u90bird9019090hO(this.jself, l90layer)));
    RETURN FALSE;
END m90needsConfiguration9019090pO90rZ;
(*jparams GDFlock__m_initial_3__pOTD_rV GDGameLayer,String,_*)
PROCEDURE (VAR this: GDFlockDesc) m90initial9039090pOTD90rV*(l90layer: Object; l90key: Object; l90value: LONGREAL);
  VAR
    l90bird: Object;
BEGIN
        l90bird := GDFlock9090u90bird9019090hO(this.jself, l90layer);
        IF jr90exc # NIL THEN RETURN END;
        IF ((jr90bandI(jgetf90changed9090cBird(l90bird), GDFlock9090s90settingMask9019090hT(l90key))) = 0) THEN
            GDFlock9090s90apply9039090hOTD(l90bird, l90key, l90value);
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90initial9039090pOTD90rV;
(*jparams GDFlock__s_apply_3__pOTD Bird,String,_*)
PROCEDURE GDFlock9090s90apply9039090pOTD*(l90bird: Object; l90key: Object; l90value: LONGREAL);
  VAR
    jsw90N85104: Object;
    jswcont90N85104: BOOLEAN;
BEGIN
    GDFlock9090clinit();
    IF jr90exc # NIL THEN RETURN END;
        jswcont90N85104 := FALSE;
        jsw90N85104 := l90key;
        LOOP
            IF FALSE THEN
            ELSIF (jsw90N85104 = jr90str("MaxSpeed")) THEN
                jr90setget(jgetf90speed9090cBird(l90bird), Math9090s90max9029090hID(0, l90value));
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            ELSIF (jsw90N85104 = jr90str("MaxAcceleration")) THEN
                jr90setget(jgetf90acceleration9090cBird(l90bird), Math9090s90max9029090hID(0, l90value));
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            ELSIF (jsw90N85104 = jr90str("AlignmentWeight")) THEN
                jr90setget(jgetf90alignment9090cBird(l90bird), l90value);
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            ELSIF (jsw90N85104 = jr90str("SeparationWeight")) THEN
                jr90setget(jgetf90separation9090cBird(l90bird), l90value);
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            ELSIF (jsw90N85104 = jr90str("CohesionWeight")) THEN
                jr90setget(jgetf90cohesion9090cBird(l90bird), l90value);
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            ELSIF (jsw90N85104 = jr90str("AlignmentRadius")) THEN
                jr90setget(jgetf90alignmentRadius9090cBird(l90bird), Math9090s90max9029090hID(0, l90value));
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            ELSIF (jsw90N85104 = jr90str("SeparationRadius")) THEN
                jr90setget(jgetf90separationRadius9090cBird(l90bird), Math9090s90max9029090hID(0, l90value));
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            ELSIF (jsw90N85104 = jr90str("CohesionRadius")) THEN
                jr90setget(jgetf90cohesionRadius9090cBird(l90bird), Math9090s90max9029090hID(0, l90value));
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            END;
            IF jr90exc # NIL THEN RETURN END;
            EXIT;
        END;
END GDFlock9090s90apply9039090pOTD;
(*jparams GDFlock__m_seek_3__pOOD_rV GDGameLayer,GDGameLayer,_*)
PROCEDURE (VAR this: GDFlockDesc) m90seek9039090pOOD90rV*(l90layer: Object; l90target: Object; l90weight: LONGREAL);
BEGIN
        GDFlock9090u90seek9049090hOIID(this.jself, l90layer, jm90CenterX9009090h9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90target)), jm90CenterY9009090h9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90target)), l90weight);
        IF jr90exc # NIL THEN RETURN END;
END m90seek9039090pOOD90rV;
(*jparams GDFlock__m_seek_4__pODDD_rV GDGameLayer,_,_,_*)
PROCEDURE (VAR this: GDFlockDesc) m90seek9049090pODDD90rV*(l90layer: Object; l90x: LONGREAL; l90y: LONGREAL; l90weight: LONGREAL);
BEGIN
        jm90point9039090hDDD9090cBird(GDFlock9090u90bird9019090hO(this.jself, l90layer), (l90x - jr90d(jr90d(jm90CenterX9009090h9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer))))), (l90y - jr90d(jr90d(jm90CenterY9009090h9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer))))), l90weight);
        IF jr90exc # NIL THEN RETURN END;
END m90seek9049090pODDD90rV;
(*jparams GDFlock__m_avoid_5__pODDDD_rV GDGameLayer,_,_,_,_*)
PROCEDURE (VAR this: GDFlockDesc) m90avoid9059090pODDDD90rV*(l90layer: Object; l90x: LONGREAL; l90y: LONGREAL; l90radius: LONGREAL; l90weight: LONGREAL);
  VAR
    l90bird: Object;
    l90speed: LONGREAL;
    l90dx: LONGREAL;
    l90dy: LONGREAL;
    l90distance: LONGREAL;
BEGIN
        l90bird := GDFlock9090u90bird9019090hO(this.jself, l90layer);
        IF jr90exc # NIL THEN RETURN END;
        l90speed := Math9090s90hypot9029090hDD(jgetf90vx9090cBird(l90bird), jgetf90vy9090cBird(l90bird));
        IF jr90exc # NIL THEN RETURN END;
        IF ((l90speed = jr90d(0.0D0)) OR (l90radius <= jr90d(0.0D0))) THEN
            RETURN;
        END;
        IF jr90exc # NIL THEN RETURN END;
        l90dx := (l90x - jr90d(jr90d(jm90CenterX9009090h9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer)))));
        IF jr90exc # NIL THEN RETURN END;
        l90dy := (l90y - jr90d(jr90d(jm90CenterY9009090h9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer)))));
        IF jr90exc # NIL THEN RETURN END;
        l90distance := ((((jgetf90vy9090cBird(l90bird) * l90dx) - (jgetf90vx9090cBird(l90bird) * l90dy))) / l90speed);
        IF jr90exc # NIL THEN RETURN END;
        IF ((l90distance > jr90d(0.0D0)) & (l90distance < l90radius)) THEN
            jm90point9039090hDDD9090cBird(l90bird, (-l90dy), l90dx, l90weight);
            IF jr90exc # NIL THEN RETURN END;
        ELSIF ((l90distance < jr90d(0.0D0)) & (l90distance > (-l90radius))) THEN
            jm90point9039090hDDD9090cBird(l90bird, l90dy, (-l90dx), l90weight);
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90avoid9059090pODDDD90rV;
(*jparams GDFlock__m_step_4__pOJJZ_rV BasicArrayList,_,_,_*)
PROCEDURE (VAR this: GDFlockDesc) m90step9049090pOJJZ90rV*(l90layers: Object; l90frame: LONGINT; l90elapsed: LONGINT; l90rotate: BOOLEAN);
  VAR
    l90size: INTEGER;
    l90layer: Object;
    l90bird: Object;
    l90i: INTEGER;
    l90seconds: LONGREAL;
BEGIN
        IF (jm90containsKey9019090hO9090cIdentityHashMap(this.f90stepped, l90layers) & (jm90longValue9009090h9090cNumber(jm90get9019090hO9090cIdentityHashMap(this.f90stepped, l90layers)) = l90frame)) THEN
            RETURN;
        END;
        IF jr90exc # NIL THEN RETURN END;
        jm90put9029090hOJ9090cIdentityHashMap(this.f90stepped, l90layers, l90frame);
        IF jr90exc # NIL THEN RETURN END;
        l90size := jm90size9009090h9090cBasicArrayList(l90layers);
        IF jr90exc # NIL THEN RETURN END;
        IF (jr90alen(this.f90birds) < l90size) THEN
            this.f90birds := jr90newObjArray(l90size);
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        l90i := 0;
        WHILE (l90i < l90size) DO
            IF jr90exc # NIL THEN RETURN END;
            l90layer := jcast90GDGameLayer(jm90get9019090hI9090cBasicArrayList(l90layers, l90i));
            IF jr90exc # NIL THEN RETURN END;
            l90bird := GDFlock9090u90bird9019090hO(this.jself, l90layer);
            IF jr90exc # NIL THEN RETURN END;
            IF (jm90getXP9009090h9090cGDGameLayer(l90layer) # Math9090s90round9019090hD(jgetf90x9090cBird(l90bird))) THEN
                jr90setget(jgetf90x9090cBird(l90bird), jm90getXP9009090h9090cGDGameLayer(l90layer));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            IF (jm90getYP9009090h9090cGDGameLayer(l90layer) # Math9090s90round9019090hD(jgetf90y9090cBird(l90bird))) THEN
                jr90setget(jgetf90y9090cBird(l90bird), jm90getYP9009090h9090cGDGameLayer(l90layer));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90setget(jgetf90rotate9090cBird(l90bird), l90rotate);
            IF jr90exc # NIL THEN RETURN END;
            jr90setget(jgetf90configured9090cBird(l90bird), TRUE);
            IF jr90exc # NIL THEN RETURN END;
            this.f90birds.a[l90i] := l90bird;
            l90i := l90i + 1;
        END;
        IF jr90exc # NIL THEN RETURN END;
        l90i := 0;
        WHILE (l90i < l90size) DO
            IF jr90exc # NIL THEN RETURN END;
            jm90steer9029090hAOI9090cBird(this.f90birds.a[l90i], this.f90birds, l90size);
            IF jr90exc # NIL THEN RETURN END;
            l90i := l90i + 1;
        END;
        IF jr90exc # NIL THEN RETURN END;
        l90seconds := (jr90d(Math9090s90max9029090hIJ(0, l90elapsed)) * 0.001D0);
        IF jr90exc # NIL THEN RETURN END;
        l90i := 0;
        WHILE (l90i < l90size) DO
            IF jr90exc # NIL THEN RETURN END;
            jm90move9029090hOD9090cBird(this.f90birds.a[l90i], jcast90GDGameLayer(jm90get9019090hI9090cBasicArrayList(l90layers, l90i)), l90seconds);
            IF jr90exc # NIL THEN RETURN END;
            l90i := l90i + 1;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90step9049090pOJJZ90rV;
(*jparams GDFlock__m_remove_1__pO_rV GDGameLayer*)
PROCEDURE (VAR this: GDFlockDesc) m90remove9019090pO90rV*(l90layer: Object);
BEGIN
        jm90remove9019090hO9090cWeakHashMap(this.f90flock, l90layer);
        IF jr90exc # NIL THEN RETURN END;
END m90remove9019090pO90rV;
PROCEDURE (VAR this: GDFlockDesc) m90clear9009090p90rV*();
BEGIN
        jm90clear9009090h9090cWeakHashMap(this.f90flock);
        IF jr90exc # NIL THEN RETURN END;
        jm90clear9009090h9090cIdentityHashMap(this.f90stepped);
        IF jr90exc # NIL THEN RETURN END;
        this.f90birds := jr90newObjArray(0);
        IF jr90exc # NIL THEN RETURN END;
END m90clear9009090p90rV;

(*jclass Bird extends Object*)
(*jouter Bird GDFlock static*)
TYPE
  Bird* = POINTER TO BirdDesc;
  BirdDesc* = RECORD (ObjectDesc)
    f90x*: LONGREAL;
    f90y*: LONGREAL;
    f90vx*: LONGREAL;
    f90vy*: LONGREAL;
    f90ax*: LONGREAL;
    f90ay*: LONGREAL;
    f90requestX*: LONGREAL;
    f90requestY*: LONGREAL;
    f90speed*: LONGREAL;
    f90acceleration*: LONGREAL;
    f90cohesion*: LONGREAL;
    f90separation*: LONGREAL;
    f90alignment*: LONGREAL;
    f90cohesionRadius*: LONGREAL;
    f90separationRadius*: LONGREAL;
    f90alignmentRadius*: LONGREAL;
    f90rotate*: BOOLEAN;
    f90configured*: BOOLEAN;
    f90changed*: INTEGER;
  END;
VAR
  Bird9090sinit: BOOLEAN;
PROCEDURE Bird9090clinit*();
BEGIN
    IF Bird9090sinit THEN RETURN END;
    Bird9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END Bird9090clinit;
PROCEDURE Bird9090initFields*(this: Bird);
BEGIN
    this.f90speed := 360.0D0;
    this.f90acceleration := 360.0D0;
    this.f90cohesion := 1.0D0;
    this.f90separation := 10.0D0;
    this.f90alignment := 1.0D0;
    this.f90cohesionRadius := 64.0D0;
    this.f90separationRadius := 32.0D0;
    this.f90alignmentRadius := 48.0D0;
    this.f90rotate := TRUE;
END Bird9090initFields;
PROCEDURE Bird9090init9009090p*(this: Bird);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    Bird9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
END Bird9090init9009090p;
PROCEDURE Bird9090new9009090p*(): Object;
  VAR this: Bird;
BEGIN
    Bird9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    Bird9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END Bird9090new9009090p;
PROCEDURE (VAR this: BirdDesc) m90point9039090pDDD90rV*(l90dx: LONGREAL; l90dy: LONGREAL; l90weight: LONGREAL);
  VAR
    l90length: LONGREAL;
BEGIN
            l90length := Math9090s90hypot9029090hDD(l90dx, l90dy);
            IF jr90exc # NIL THEN RETURN END;
            IF (l90length > jr90d(0.0D0)) THEN
                this.f90requestX := (this.f90requestX + ((l90weight * l90dx) / l90length));
                IF jr90exc # NIL THEN RETURN END;
                this.f90requestY := (this.f90requestY + ((l90weight * l90dy) / l90length));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
END m90point9039090pDDD90rV;
PROCEDURE (VAR this: BirdDesc) m90steer9029090pAOI90rV*(l90neighbors: JObjArray; l90size: INTEGER);
  VAR
    l90separateX: LONGREAL;
    l90separateY: LONGREAL;
    l90alignX: LONGREAL;
    l90alignY: LONGREAL;
    l90gatherX: LONGREAL;
    l90gatherY: LONGREAL;
    l90close: LONGREAL;
    l90parallel: LONGREAL;
    l90gather: LONGREAL;
    l90other: Object;
    l90dx: LONGREAL;
    l90dy: LONGREAL;
    l90distance: LONGREAL;
    l90i: INTEGER;
    l90desired: LONGREAL;
    l90factor: LONGREAL;
    l90length: LONGREAL;
  PROCEDURE jif90N82310(): LONGREAL;
  BEGIN
    IF (l90desired > jr90d(0.0D0)) THEN RETURN (this.f90speed / l90desired) ELSE RETURN 0 END;
  END jif90N82310;
BEGIN
            l90separateX := 0.0D0;
            l90separateY := 0.0D0;
            l90alignX := 0.0D0;
            l90alignY := 0.0D0;
            l90gatherX := 0.0D0;
            l90gatherY := 0.0D0;
            l90close := (this.f90separationRadius * this.f90separationRadius);
            IF jr90exc # NIL THEN RETURN END;
            l90parallel := (this.f90alignmentRadius * this.f90alignmentRadius);
            IF jr90exc # NIL THEN RETURN END;
            l90gather := (this.f90cohesionRadius * this.f90cohesionRadius);
            IF jr90exc # NIL THEN RETURN END;
            l90i := 0;
            LOOP
                IF ~((l90i < l90size)) THEN EXIT END;
                IF jr90exc # NIL THEN RETURN END;
                LOOP
                l90other := l90neighbors.a[l90i];
                IF (l90other = this.jself) THEN
                    EXIT;
                END;
                IF jr90exc # NIL THEN RETURN END;
                l90dx := (jgetf90x9090cBird(l90other) - this.f90x);
                IF jr90exc # NIL THEN RETURN END;
                l90dy := (jgetf90y9090cBird(l90other) - this.f90y);
                IF jr90exc # NIL THEN RETURN END;
                l90distance := ((l90dx * l90dx) + (l90dy * l90dy));
                IF jr90exc # NIL THEN RETURN END;
                IF ((l90distance < l90close) & (l90distance > jr90d(0.0D0))) THEN
                    l90separateX := (l90separateX - (l90dx / l90distance));
                    IF jr90exc # NIL THEN RETURN END;
                    l90separateY := (l90separateY - (l90dy / l90distance));
                    IF jr90exc # NIL THEN RETURN END;
                END;
                IF jr90exc # NIL THEN RETURN END;
                IF (l90distance < l90parallel) THEN
                    l90alignX := (l90alignX + jgetf90vx9090cBird(l90other));
                    IF jr90exc # NIL THEN RETURN END;
                    l90alignY := (l90alignY + jgetf90vy9090cBird(l90other));
                    IF jr90exc # NIL THEN RETURN END;
                END;
                IF jr90exc # NIL THEN RETURN END;
                IF (l90distance < l90gather) THEN
                    l90gatherX := (l90gatherX + l90dx);
                    IF jr90exc # NIL THEN RETURN END;
                    l90gatherY := (l90gatherY + l90dy);
                    IF jr90exc # NIL THEN RETURN END;
                END;
                IF jr90exc # NIL THEN RETURN END;
                    EXIT;
                END;
                l90i := l90i + 1;
            END;
            Bird9090u90point9039090hDDD(this.jself, l90separateX, l90separateY, this.f90separation);
            IF jr90exc # NIL THEN RETURN END;
            Bird9090u90point9039090hDDD(this.jself, l90alignX, l90alignY, this.f90alignment);
            IF jr90exc # NIL THEN RETURN END;
            Bird9090u90point9039090hDDD(this.jself, l90gatherX, l90gatherY, this.f90cohesion);
            IF jr90exc # NIL THEN RETURN END;
            l90desired := Math9090s90hypot9029090hDD(this.f90requestX, this.f90requestY);
            IF jr90exc # NIL THEN RETURN END;
            l90factor := jif90N82310();
            IF jr90exc # NIL THEN RETURN END;
            this.f90ax := ((this.f90requestX * l90factor) - this.f90vx);
            IF jr90exc # NIL THEN RETURN END;
            this.f90ay := ((this.f90requestY * l90factor) - this.f90vy);
            IF jr90exc # NIL THEN RETURN END;
            l90length := Math9090s90hypot9029090hDD(this.f90ax, this.f90ay);
            IF jr90exc # NIL THEN RETURN END;
            IF (l90length > this.f90acceleration) THEN
                this.f90ax := (this.f90ax * (this.f90acceleration / l90length));
                IF jr90exc # NIL THEN RETURN END;
                this.f90ay := (this.f90ay * (this.f90acceleration / l90length));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            this.f90requestX := 0.0D0;
            this.f90requestY := 0.0D0;
END m90steer9029090pAOI90rV;
(*jparams Bird__m_move_2__pOD_rV GDGameLayer,_*)
PROCEDURE (VAR this: BirdDesc) m90move9029090pOD90rV*(l90layer: Object; l90seconds: LONGREAL);
  VAR
    l90oldX: LONGREAL;
    l90oldY: LONGREAL;
    l90length: LONGREAL;
    l90anyType: Object;
    l90heading: INTEGER;
BEGIN
            l90oldX := this.f90vx;
            l90oldY := this.f90vy;
            this.f90vx := (this.f90vx + (this.f90ax * l90seconds));
            IF jr90exc # NIL THEN RETURN END;
            this.f90vy := (this.f90vy + (this.f90ay * l90seconds));
            IF jr90exc # NIL THEN RETURN END;
            l90length := Math9090s90hypot9029090hDD(this.f90vx, this.f90vy);
            IF jr90exc # NIL THEN RETURN END;
            IF (l90length > this.f90speed) THEN
                this.f90vx := (this.f90vx * (this.f90speed / l90length));
                IF jr90exc # NIL THEN RETURN END;
                this.f90vy := (this.f90vy * (this.f90speed / l90length));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            this.f90x := (this.f90x + ((((l90oldX + this.f90vx)) * l90seconds) * 0.5D0));
            IF jr90exc # NIL THEN RETURN END;
            this.f90y := (this.f90y + ((((l90oldY + this.f90vy)) * l90seconds) * 0.5D0));
            IF jr90exc # NIL THEN RETURN END;
            l90anyType := jgetf90gdObject9090cGDGameLayer(l90layer);
            IF jr90exc # NIL THEN RETURN END;
            jm90setX9019090hI9090cGDObject(l90anyType, jr90l2i(Math9090s90round9019090hD(this.f90x)));
            IF jr90exc # NIL THEN RETURN END;
            jm90setY9019090hI9090cGDObject(l90anyType, jr90l2i(Math9090s90round9019090hD(this.f90y)));
            IF jr90exc # NIL THEN RETURN END;
            IF (this.f90rotate & (l90length > jr90d(0.0D0))) THEN
                l90heading := jr90i16(jr90l2i(Math9090s90floorMod9029090hII(jr90l2i(Math9090s90round9019090hD(Math9090s90toDegrees9019090hD(Math9090s90atan29029090hDD(this.f90vy, this.f90vx)))), 360)));
                IF jr90exc # NIL THEN RETURN END;
                IF (jr90alen(jgetf90worldImage9090cGDGameLayer(l90layer)) > 0) THEN
                    jm90setAngle9019090hI9090cGDObject(l90anyType, l90heading);
                    IF jr90exc # NIL THEN RETURN END;
                ELSE
                    jm90setAngle9029090hIO9090cGDObject(l90anyType, l90heading, l90layer);
                    IF jr90exc # NIL THEN RETURN END;
                END;
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jm90updatePosition9009090h9090cGDGameLayer(l90layer);
            IF jr90exc # NIL THEN RETURN END;
END m90move9029090pOD90rV;

