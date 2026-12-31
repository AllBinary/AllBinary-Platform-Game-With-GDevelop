(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.canvas*)

(*jclass GDDeviceVibration extends Object*)
TYPE
  GDDeviceVibration* = POINTER TO GDDeviceVibrationDesc;
  GDDeviceVibrationDesc* = RECORD (ObjectDesc)
    f90pattern*: JIntArray;
    f90index*: INTEGER;
    f90remaining*: INTEGER;
    f90pulseCount*: INTEGER;
    f90lastPulse*: INTEGER;
  END;
VAR
  GDDeviceVibration9090sinit: BOOLEAN;
  GDDeviceVibration9090sv90output*: Object;
  GDDeviceVibration9090sv90platformInstalled*: BOOLEAN;
  GDDeviceVibration9090sv90EMPTY*: JIntArray;
PROCEDURE GDDeviceVibration9090sget90output*(): Object; BEGIN GDDeviceVibration9090clinit(); RETURN GDDeviceVibration9090sv90output END GDDeviceVibration9090sget90output;
PROCEDURE GDDeviceVibration9090sset90output*(v: Object): Object; BEGIN GDDeviceVibration9090clinit(); GDDeviceVibration9090sv90output := v; RETURN v END GDDeviceVibration9090sset90output;
PROCEDURE GDDeviceVibration9090sget90platformInstalled*(): BOOLEAN; BEGIN GDDeviceVibration9090clinit(); RETURN GDDeviceVibration9090sv90platformInstalled END GDDeviceVibration9090sget90platformInstalled;
PROCEDURE GDDeviceVibration9090sset90platformInstalled*(v: BOOLEAN): BOOLEAN; BEGIN GDDeviceVibration9090clinit(); GDDeviceVibration9090sv90platformInstalled := v; RETURN v END GDDeviceVibration9090sset90platformInstalled;
PROCEDURE GDDeviceVibration9090sget90EMPTY*(): JIntArray; BEGIN GDDeviceVibration9090clinit(); RETURN GDDeviceVibration9090sv90EMPTY END GDDeviceVibration9090sget90EMPTY;
PROCEDURE GDDeviceVibration9090sset90EMPTY*(v: JIntArray): JIntArray; BEGIN GDDeviceVibration9090clinit(); GDDeviceVibration9090sv90EMPTY := v; RETURN v END GDDeviceVibration9090sset90EMPTY;
PROCEDURE GDDeviceVibration9090clinit*();
BEGIN
    IF GDDeviceVibration9090sinit THEN RETURN END;
    GDDeviceVibration9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
    GDDeviceVibration9090sv90output := Output9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    GDDeviceVibration9090sv90EMPTY := jr90newIntArray(0);
    IF jr90exc # NIL THEN RETURN END;
END GDDeviceVibration9090clinit;
PROCEDURE GDDeviceVibration9090initFields*(this: GDDeviceVibration);
BEGIN
    this.f90pattern := GDDeviceVibration9090sget90EMPTY();
    IF jr90exc # NIL THEN RETURN END;
END GDDeviceVibration9090initFields;
PROCEDURE GDDeviceVibration9090init9009090p*(this: GDDeviceVibration);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDDeviceVibration9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
END GDDeviceVibration9090init9009090p;
PROCEDURE GDDeviceVibration9090new9009090p*(): Object;
  VAR this: GDDeviceVibration;
BEGIN
    GDDeviceVibration9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDDeviceVibration9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDDeviceVibration9090new9009090p;
(*jparams GDDeviceVibration__s_installPlatform_1__pO Output*)
PROCEDURE GDDeviceVibration9090s90installPlatform9019090pO*(l90output: Object);
BEGIN
    GDDeviceVibration9090clinit();
    IF jr90exc # NIL THEN RETURN END;
        jr90setget(GDDeviceVibration9090sget90output(), l90output);
        IF jr90exc # NIL THEN RETURN END;
        jr90setget(GDDeviceVibration9090sget90platformInstalled(), TRUE);
        IF jr90exc # NIL THEN RETURN END;
END GDDeviceVibration9090s90installPlatform9019090pO;
(*jparams GDDeviceVibration__s_installDisplay_1__pO Output*)
PROCEDURE GDDeviceVibration9090s90installDisplay9019090pO*(l90output: Object);
BEGIN
    GDDeviceVibration9090clinit();
    IF jr90exc # NIL THEN RETURN END;
        IF (~GDDeviceVibration9090sget90platformInstalled()) THEN
            jr90setget(GDDeviceVibration9090sget90output(), l90output);
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
END GDDeviceVibration9090s90installDisplay9019090pO;
PROCEDURE (VAR this: GDDeviceVibrationDesc) m90pulseCount9009090p90rI*(): INTEGER;
BEGIN
        RETURN this.f90pulseCount;
    RETURN 0;
END m90pulseCount9009090p90rI;
PROCEDURE (VAR this: GDDeviceVibrationDesc) m90lastPulse9009090p90rI*(): INTEGER;
BEGIN
        RETURN this.f90lastPulse;
    RETURN 0;
END m90lastPulse9009090p90rI;
PROCEDURE (VAR this: GDDeviceVibrationDesc) m90active9009090p90rZ*(): BOOLEAN;
BEGIN
        RETURN (this.f90index < jr90alen(this.f90pattern));
    RETURN FALSE;
END m90active9009090p90rZ;
PROCEDURE (VAR this: GDDeviceVibrationDesc) m90stop9009090p90rV*();
BEGIN
        IF GDDeviceVibration9090u90active9009090h(this.jself) THEN
            jm90vibrate9019090hI9090cOutput(GDDeviceVibration9090sget90output(), 0);
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        this.f90pattern := GDDeviceVibration9090sget90EMPTY();
        IF jr90exc # NIL THEN RETURN END;
        this.f90index := 0;
        this.f90remaining := 0;
END m90stop9009090p90rV;
PROCEDURE (VAR this: GDDeviceVibrationDesc) m90start9019090pI90rV*(l90duration: INTEGER);
BEGIN
        GDDeviceVibration9090u90stop9009090h(this.jself);
        IF jr90exc # NIL THEN RETURN END;
        IF (l90duration > 0) THEN
            GDDeviceVibration9090u90play9019090hAI(this.jself, jr90putInt(jr90newIntArray(1), 0, l90duration));
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90start9019090pI90rV;
(*jparams GDDeviceVibration__m_startPattern_1__pT_rV String*)
PROCEDURE (VAR this: GDDeviceVibrationDesc) m90startPattern9019090pT90rV*(l90text: Object);
  VAR
    l90parts: JObjArray;
    l90values: JIntArray;
    l90invalid: Object;
    l90i: INTEGER;
    jres90N67878: Object;
    jexc90N67878: Object;
    jtbrk90N67878: BOOLEAN;
    jtcont90N67878: BOOLEAN;
  PROCEDURE jtry90N67878();
  BEGIN
                l90values.a[l90i] := Math9090s90max9029090hII(0, Integer9090s90parseInt9019090hT(jm90trim9009090h9090cString(l90parts.a[l90i])));
                IF jr90exc # NIL THEN RETURN END;
  END jtry90N67878;
BEGIN
        l90parts := jr90toObjArray(DesktopStringSupport9090s90split9039090hTTI(l90text, jr90str(","), (-1)));
        IF jr90exc # NIL THEN RETURN END;
        l90values := jr90newIntArray(jr90alen(l90parts));
        IF jr90exc # NIL THEN RETURN END;
        l90i := 0;
        WHILE (l90i < jr90alen(l90parts)) DO
            IF jr90exc # NIL THEN RETURN END;
            jtbrk90N67878 := FALSE; jtcont90N67878 := FALSE; jres90N67878 := NIL;
            jtry90N67878(); jres90N67878 := jr90takeExc();
            IF jres90N67878 # NIL THEN
                jexc90N67878 := jr90excObj(jres90N67878);
                IF jr90exc # NIL THEN RETURN END;
                IF jisa90NumberFormatException(jexc90N67878) THEN
                    l90invalid := jexc90N67878;
                RETURN;
                ELSE
                    jr90throw(jres90N67878);
                    IF jr90exc # NIL THEN RETURN END;
                END;
                IF jr90exc # NIL THEN RETURN END;
            END;
            l90i := l90i + 1;
        END;
        IF jr90exc # NIL THEN RETURN END;
        GDDeviceVibration9090u90stop9009090h(this.jself);
        IF jr90exc # NIL THEN RETURN END;
        GDDeviceVibration9090u90play9019090hAI(this.jself, l90values);
        IF jr90exc # NIL THEN RETURN END;
END m90startPattern9019090pT90rV;
PROCEDURE (VAR this: GDDeviceVibrationDesc) m90play9019090pAI90rV*(l90values: JIntArray);
BEGIN
        this.f90pattern := l90values;
        this.f90remaining := l90values.a[0];
        GDDeviceVibration9090u90advance9029090hIZ(this.jself, 0, TRUE);
        IF jr90exc # NIL THEN RETURN END;
END m90play9019090pAI90rV;
PROCEDURE (VAR this: GDDeviceVibrationDesc) m90advance9019090pJ90rV*(l90elapsed: LONGINT);
BEGIN
        IF (l90elapsed > 0) THEN
            GDDeviceVibration9090u90advance9029090hJZ(this.jself, l90elapsed, FALSE);
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90advance9019090pJ90rV;
PROCEDURE (VAR this: GDDeviceVibrationDesc) m90advance9029090pJZ90rV*(l90elapsed: LONGINT; l90starting: BOOLEAN);
  VAR
    l90previous: INTEGER;
    l90delta: LONGINT;
BEGIN
        IF (~GDDeviceVibration9090u90active9009090h(this.jself)) THEN
            RETURN;
        END;
        IF jr90exc # NIL THEN RETURN END;
        l90previous := this.f90index;
        l90delta := Math9090s90max9029090hJJ(jr90long(0), l90elapsed);
        IF jr90exc # NIL THEN RETURN END;
        WHILE (GDDeviceVibration9090u90active9009090h(this.jself) & (l90delta >= this.f90remaining)) DO
            IF jr90exc # NIL THEN RETURN END;
            l90delta := (l90delta - this.f90remaining);
            IF jr90exc # NIL THEN RETURN END;
            this.f90index := this.f90index + 1;
            IF GDDeviceVibration9090u90active9009090h(this.jself) THEN
                this.f90remaining := this.f90pattern.a[this.f90index];
            END;
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        IF (~GDDeviceVibration9090u90active9009090h(this.jself)) THEN
            RETURN;
        END;
        IF jr90exc # NIL THEN RETURN END;
        this.f90remaining := (this.f90remaining - jr90l2i(l90delta));
        IF jr90exc # NIL THEN RETURN END;
        IF (((jr90bandI(this.f90index, 1)) = 0) & (((l90previous # this.f90index) OR l90starting))) THEN
            this.f90pulseCount := this.f90pulseCount + 1;
            this.f90lastPulse := this.f90pattern.a[this.f90index];
            jm90vibrate9019090hI9090cOutput(GDDeviceVibration9090sget90output(), this.f90remaining);
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90advance9029090pJZ90rV;

(*jclass Output extends Object*)
(*jouter Output GDDeviceVibration static*)
TYPE
  Output* = POINTER TO OutputDesc;
  OutputDesc* = RECORD (ObjectDesc)
  END;
VAR
  Output9090sinit: BOOLEAN;
PROCEDURE Output9090clinit*();
BEGIN
    IF Output9090sinit THEN RETURN END;
    Output9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END Output9090clinit;
PROCEDURE Output9090initFields*(this: Output);
BEGIN
END Output9090initFields;
PROCEDURE Output9090init9009090p*(this: Output);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    Output9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
END Output9090init9009090p;
PROCEDURE Output9090new9009090p*(): Object;
  VAR this: Output;
BEGIN
    Output9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    Output9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END Output9090new9009090p;
PROCEDURE (VAR this: OutputDesc) m90vibrate9019090pI90rV*(l90milliseconds: INTEGER);
BEGIN
END m90vibrate9019090pI90rV;

