(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.canvas*)

(*jclass GDRecolorizer extends Object*)
TYPE
  GDRecolorizer* = POINTER TO GDRecolorizerDesc;
  GDRecolorizerDesc* = RECORD (ObjectDesc)
    f90rules*: JObjArray;
    f90sources*: JObjArray;
    f90rendered*: Object;
  END;
VAR
  GDRecolorizer9090sinit: BOOLEAN;
  GDRecolorizer9090sv90EMPTY*: Object;
PROCEDURE GDRecolorizer9090sget90EMPTY*(): Object; BEGIN GDRecolorizer9090clinit(); RETURN GDRecolorizer9090sv90EMPTY END GDRecolorizer9090sget90EMPTY;
PROCEDURE GDRecolorizer9090sset90EMPTY*(v: Object): Object; BEGIN GDRecolorizer9090clinit(); GDRecolorizer9090sv90EMPTY := v; RETURN v END GDRecolorizer9090sset90EMPTY;
PROCEDURE GDRecolorizer9090clinit*();
BEGIN
    IF GDRecolorizer9090sinit THEN RETURN END;
    GDRecolorizer9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
    GDRecolorizer9090sv90EMPTY := GDRecolorizer9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
END GDRecolorizer9090clinit;
PROCEDURE GDRecolorizer9090initFields*(this: GDRecolorizer);
BEGIN
    this.f90rendered := HashMap9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
END GDRecolorizer9090initFields;
PROCEDURE GDRecolorizer9090init9009090p*(this: GDRecolorizer);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDRecolorizer9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
        this.f90rules := jr90newObjArray(0);
        IF jr90exc # NIL THEN RETURN END;
        this.f90sources := jr90newObjArray2(0, 0);
        IF jr90exc # NIL THEN RETURN END;
END GDRecolorizer9090init9009090p;
PROCEDURE GDRecolorizer9090new9009090p*(): Object;
  VAR this: GDRecolorizer;
BEGIN
    GDRecolorizer9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDRecolorizer9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDRecolorizer9090new9009090p;
PROCEDURE GDRecolorizer9090init9039090pOAO2O*(this: GDRecolorizer; l90previous: Object; l90sources: JObjArray; l90rule: Object);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDRecolorizer9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
        this.f90sources := l90sources;
        this.f90rules := jr90newObjArray((jr90alen(jgetf90rules9090cGDRecolorizer(l90previous)) + 1));
        IF jr90exc # NIL THEN RETURN END;
        System9090s90arraycopy9059090hAOIAOII(jgetf90rules9090cGDRecolorizer(l90previous), 0, this.f90rules, 0, jr90alen(jgetf90rules9090cGDRecolorizer(l90previous)));
        IF jr90exc # NIL THEN RETURN END;
        this.f90rules.a[jr90alen(jgetf90rules9090cGDRecolorizer(l90previous))] := l90rule;
        IF jr90exc # NIL THEN RETURN END;
END GDRecolorizer9090init9039090pOAO2O;
PROCEDURE GDRecolorizer9090new9039090pOAO2O*(l90previous: Object; l90sources: JObjArray; l90rule: Object): Object;
  VAR this: GDRecolorizer;
BEGIN
    GDRecolorizer9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDRecolorizer9090init9039090pOAO2O(this, l90previous, l90sources, l90rule);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDRecolorizer9090new9039090pOAO2O;
PROCEDURE GDRecolorizer9090s90apply9029090pAIAO*(l90pixels: JIntArray; l90rules: JObjArray);
  VAR
    l90pixel: Object;
    l90color: INTEGER;
    l90j: INTEGER;
    l90i: INTEGER;
BEGIN
    GDRecolorizer9090clinit();
    IF jr90exc # NIL THEN RETURN END;
        l90pixel := Hsl9090new9019090hI(0);
        IF jr90exc # NIL THEN RETURN END;
        l90i := 0;
        LOOP
            IF ~((l90i < jr90alen(l90pixels))) THEN EXIT END;
            IF jr90exc # NIL THEN RETURN END;
            LOOP
            l90color := l90pixels.a[l90i];
            IF ((jr90iushr(l90color, 24)) = 0) THEN
                EXIT;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jm90set9019090hI9090cHsl(l90pixel, l90color);
            IF jr90exc # NIL THEN RETURN END;
            l90j := (jr90alen(l90rules) - 1);
            IF jr90exc # NIL THEN RETURN END;
        LOOP
                IF ~((l90j >= 0)) THEN EXIT END;
                IF jr90exc # NIL THEN RETURN END;
                IF jm90matches9019090hO9090cRule(l90rules.a[l90j], l90pixel) THEN
                    l90pixels.a[l90i] := jr90borI((jr90bandI(l90color, (-16777216))), jm90rgb9019090hO9090cRule(l90rules.a[l90j], l90pixel));
                    IF jr90exc # NIL THEN RETURN END;
                    EXIT;
                END;
                IF jr90exc # NIL THEN RETURN END;
            l90j := l90j - 1;
            END;
                EXIT;
            END;
            l90i := l90i + 1;
        END;
END GDRecolorizer9090s90apply9029090pAIAO;
PROCEDURE (VAR this: GDRecolorizerDesc) m90frame9029090pII90rO*(l90animation: INTEGER; l90frame: INTEGER): Object;
  VAR
    l90frames: JObjArray;
    l90source: Object;
    l90image: Object;
    l90width: INTEGER;
    l90height: INTEGER;
    l90pixels: JIntArray;
    l90mapped: Object;
BEGIN
        l90frames := jr90toObjArray(this.f90sources.a[Math9090s90max9029090hII(0, Math9090s90min9029090hII(l90animation, (jr90alen(this.f90sources) - 1)))]);
        IF jr90exc # NIL THEN RETURN NIL END;
        l90source := l90frames.a[Math9090s90floorMod9029090hII(l90frame, jr90alen(l90frames))];
        IF jr90exc # NIL THEN RETURN NIL END;
        IF (~jm90containsKey9019090hO9090cHashMap(this.f90rendered, l90source)) THEN
            l90image := jm90getSource9009090h9090cGDWorldImage(l90source);
            IF jr90exc # NIL THEN RETURN NIL END;
            l90width := jm90getWidth9009090h9090cImage(l90image);
            IF jr90exc # NIL THEN RETURN NIL END;
            l90height := jm90getHeight9009090h9090cImage(l90image);
            IF jr90exc # NIL THEN RETURN NIL END;
            l90pixels := jr90newIntArray((l90width * l90height));
            IF jr90exc # NIL THEN RETURN NIL END;
            jm90getRGB9079090hAIIIIIII9090cImage(l90image, l90pixels, 0, l90width, 0, 0, l90width, l90height);
            IF jr90exc # NIL THEN RETURN NIL END;
            GDRecolorizer9090s90apply9029090hAIAO(l90pixels, this.f90rules);
            IF jr90exc # NIL THEN RETURN NIL END;
            l90mapped := GDWorldImage9090new9019090hO(l90image);
            IF jr90exc # NIL THEN RETURN NIL END;
            jm90setFrame9019090hAI9090cGDWorldImage(l90mapped, l90pixels);
            IF jr90exc # NIL THEN RETURN NIL END;
            jm90put9029090hOO9090cHashMap(this.f90rendered, l90source, l90mapped);
            IF jr90exc # NIL THEN RETURN NIL END;
        END;
        IF jr90exc # NIL THEN RETURN NIL END;
        RETURN jm90get9019090hO9090cHashMap(this.f90rendered, l90source);
    RETURN NIL;
END m90frame9029090pII90rO;

(*jclass Hsl extends Object*)
(*jouter Hsl GDRecolorizer static*)
TYPE
  Hsl* = POINTER TO HslDesc;
  HslDesc* = RECORD (ObjectDesc)
    f90hue*: LONGREAL;
    f90saturation*: LONGREAL;
    f90lightness*: LONGREAL;
  END;
VAR
  Hsl9090sinit: BOOLEAN;
PROCEDURE Hsl9090clinit*();
BEGIN
    IF Hsl9090sinit THEN RETURN END;
    Hsl9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END Hsl9090clinit;
PROCEDURE Hsl9090initFields*(this: Hsl);
BEGIN
END Hsl9090initFields;
PROCEDURE Hsl9090init9019090pI*(this: Hsl; l90color: INTEGER);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    Hsl9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
            Hsl9090u90set9019090hI(this, l90color);
            IF jr90exc # NIL THEN RETURN END;
END Hsl9090init9019090pI;
PROCEDURE Hsl9090new9019090pI*(l90color: INTEGER): Object;
  VAR this: Hsl;
BEGIN
    Hsl9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    Hsl9090init9019090pI(this, l90color);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END Hsl9090new9019090pI;
PROCEDURE (VAR this: HslDesc) m90set9019090pI90rV*(l90color: INTEGER);
  VAR
    l90r: LONGREAL;
    l90g: LONGREAL;
    l90b: LONGREAL;
    l90high: LONGREAL;
    l90low: LONGREAL;
    l90range: LONGREAL;
  PROCEDURE ^ jif90N7994997(): LONGREAL;
  PROCEDURE ^ jif90N799841(): INTEGER;
  PROCEDURE jif90N7994997(): LONGREAL;
  BEGIN
    IF (this.f90lightness > 0.5D0) THEN RETURN ((jr90d(2.0D0) - l90high) - l90low) ELSE RETURN (l90high + l90low) END;
  END jif90N7994997;
  PROCEDURE jif90N799841(): INTEGER;
  BEGIN
    IF (l90g < l90b) THEN RETURN 6 ELSE RETURN 0 END;
  END jif90N799841;
BEGIN
            l90r := (jr90d(jr90d((jr90bandI(jr90ishr(l90color, 16), 255)))) / 255.0D0);
            IF jr90exc # NIL THEN RETURN END;
            l90g := (jr90d(jr90d((jr90bandI(jr90ishr(l90color, 8), 255)))) / 255.0D0);
            IF jr90exc # NIL THEN RETURN END;
            l90b := (jr90d(jr90d((jr90bandI(l90color, 255)))) / 255.0D0);
            IF jr90exc # NIL THEN RETURN END;
            l90high := Math9090s90max9029090hDD(l90r, Math9090s90max9029090hDD(l90g, l90b));
            IF jr90exc # NIL THEN RETURN END;
            l90low := Math9090s90min9029090hDD(l90r, Math9090s90min9029090hDD(l90g, l90b));
            IF jr90exc # NIL THEN RETURN END;
            l90range := (l90high - l90low);
            IF jr90exc # NIL THEN RETURN END;
            this.f90lightness := (((l90high + l90low)) / jr90d(2.0D0));
            IF jr90exc # NIL THEN RETURN END;
            IF (l90range = jr90d(0.0D0)) THEN
                this.f90hue := 0.0D0;
                this.f90saturation := 0.0D0;
            ELSE
                this.f90saturation := (l90range / (jif90N7994997()));
                IF jr90exc # NIL THEN RETURN END;
                IF (l90high = l90r) THEN
                    this.f90hue := ((((l90g - l90b)) / l90range) + jr90d(jr90d((jif90N799841()))));
                    IF jr90exc # NIL THEN RETURN END;
                ELSIF (l90high = l90g) THEN
                    this.f90hue := ((((l90b - l90r)) / l90range) + jr90d(2.0D0));
                    IF jr90exc # NIL THEN RETURN END;
                ELSE
                    this.f90hue := ((((l90r - l90g)) / l90range) + jr90d(4.0D0));
                    IF jr90exc # NIL THEN RETURN END;
                END;
                IF jr90exc # NIL THEN RETURN END;
                this.f90hue := (this.f90hue / jr90d(6.0D0));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
END m90set9019090pI90rV;

(*jclass Rule extends Object*)
(*jouter Rule GDRecolorizer static*)
TYPE
  Rule* = POINTER TO RuleDesc;
  RuleDesc* = RECORD (ObjectDesc)
    f90from*: Object;
    f90to*: Object;
    f90hueScope*: LONGREAL;
    f90saturationScope*: LONGREAL;
    f90lightnessScope*: LONGREAL;
  END;
VAR
  Rule9090sinit: BOOLEAN;
PROCEDURE Rule9090clinit*();
BEGIN
    IF Rule9090sinit THEN RETURN END;
    Rule9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END Rule9090clinit;
PROCEDURE Rule9090initFields*(this: Rule);
BEGIN
END Rule9090initFields;
PROCEDURE Rule9090init9059090pIIDDD*(this: Rule; l90from90j1: INTEGER; l90to90j1: INTEGER; l90hue: LONGREAL; l90saturation: LONGREAL; l90lightness: LONGREAL);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    Rule9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
            this.f90from := Hsl9090new9019090hI(l90from90j1);
            IF jr90exc # NIL THEN RETURN END;
            this.f90to := Hsl9090new9019090hI(l90to90j1);
            IF jr90exc # NIL THEN RETURN END;
            this.f90hueScope := Math9090s90max9029090hID(0, (l90hue / jr90d(360.0D0)));
            IF jr90exc # NIL THEN RETURN END;
            this.f90saturationScope := Math9090s90max9029090hID(0, (l90saturation / jr90d(100.0D0)));
            IF jr90exc # NIL THEN RETURN END;
            this.f90lightnessScope := Math9090s90max9029090hID(0, (l90lightness / jr90d(100.0D0)));
            IF jr90exc # NIL THEN RETURN END;
END Rule9090init9059090pIIDDD;
PROCEDURE Rule9090new9059090pIIDDD*(l90from90j1: INTEGER; l90to90j1: INTEGER; l90hue: LONGREAL; l90saturation: LONGREAL; l90lightness: LONGREAL): Object;
  VAR this: Rule;
BEGIN
    Rule9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    Rule9090init9059090pIIDDD(this, l90from90j1, l90to90j1, l90hue, l90saturation, l90lightness);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END Rule9090new9059090pIIDDD;
PROCEDURE Rule9090s90clamp9019090pD*(l90value: LONGREAL): LONGREAL;
BEGIN
    Rule9090clinit();
    IF jr90exc # NIL THEN RETURN 0.0 END;
            RETURN Math9090s90max9029090hID(0, Math9090s90min9029090hID(1, l90value));
    RETURN 0.0D0;
END Rule9090s90clamp9019090pD;
PROCEDURE Rule9090s90wrap9019090pD*(l90value: LONGREAL): LONGREAL;
BEGIN
    Rule9090clinit();
    IF jr90exc # NIL THEN RETURN 0.0 END;
            RETURN (l90value - Math9090s90floor9019090hD(l90value));
    RETURN 0.0D0;
END Rule9090s90wrap9019090pD;
(*jparams Rule__m_matches_1__pO_rZ Hsl*)
PROCEDURE (VAR this: RuleDesc) m90matches9019090pO90rZ*(l90pixel: Object): BOOLEAN;
  VAR
    l90difference: LONGREAL;
BEGIN
            l90difference := (Rule9090s90wrap9019090hD(((jgetf90hue9090cHsl(l90pixel) - jgetf90hue9090cHsl(this.f90from)) + 0.5D0)) - 0.5D0);
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN (((((this.f90hueScope >= 0.5D0) OR (Math9090s90abs9019090hD(l90difference) <= this.f90hueScope))) & (Math9090s90abs9019090hD((jgetf90saturation9090cHsl(l90pixel) - jgetf90saturation9090cHsl(this.f90from))) <= this.f90saturationScope)) & (Math9090s90abs9019090hD((jgetf90lightness9090cHsl(l90pixel) - jgetf90lightness9090cHsl(this.f90from))) <= this.f90lightnessScope));
    RETURN FALSE;
END m90matches9019090pO90rZ;
(*jparams Rule__m_rgb_1__pO_rI Hsl*)
PROCEDURE (VAR this: RuleDesc) m90rgb9019090pO90rI*(l90pixel: Object): INTEGER;
  VAR
    l90hue: LONGREAL;
    l90saturation: LONGREAL;
    l90lightness: LONGREAL;
  PROCEDURE ^ jif90N811995(): LONGREAL;
  PROCEDURE ^ jif90N81358(): LONGREAL;
  PROCEDURE jif90N811995(): LONGREAL;
  BEGIN
    IF (jgetf90saturation9090cHsl(l90pixel) = jr90d(0)) THEN RETURN jgetf90hue9090cHsl(this.f90to) ELSE RETURN Rule9090s90wrap9019090hD(((jgetf90hue9090cHsl(l90pixel) - jgetf90hue9090cHsl(this.f90from)) + jgetf90hue9090cHsl(this.f90to))) END;
  END jif90N811995;
  PROCEDURE jif90N81358(): LONGREAL;
  BEGIN
    IF (jgetf90lightness9090cHsl(l90pixel) > 0.999D0) THEN RETURN jgetf90saturation9090cHsl(this.f90to) ELSE RETURN Rule9090s90clamp9019090hD(((jgetf90saturation9090cHsl(l90pixel) + jgetf90saturation9090cHsl(this.f90to)) - jgetf90saturation9090cHsl(this.f90from))) END;
  END jif90N81358;
BEGIN
            l90hue := (jr90d(360) * (jif90N811995()));
            IF jr90exc # NIL THEN RETURN 0 END;
            l90saturation := jif90N81358();
            IF jr90exc # NIL THEN RETURN 0 END;
            l90lightness := Rule9090s90clamp9019090hD(((jgetf90lightness9090cHsl(l90pixel) + jgetf90lightness9090cHsl(this.f90to)) - jgetf90lightness9090cHsl(this.f90from)));
            IF jr90exc # NIL THEN RETURN 0 END;
            RETURN jr90borI(jr90borI(jr90ishl(GDInstructionOperands9090s90channel9049090hDDDI(l90hue, l90saturation, l90lightness, 0), 16), jr90ishl(GDInstructionOperands9090s90channel9049090hDDDI(l90hue, l90saturation, l90lightness, 8), 8)), GDInstructionOperands9090s90channel9049090hDDDI(l90hue, l90saturation, l90lightness, 4));
    RETURN 0;
END m90rgb9019090pO90rI;

