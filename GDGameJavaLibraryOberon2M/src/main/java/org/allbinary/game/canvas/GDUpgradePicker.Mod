(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.canvas*)

(*jclass GDUpgradePicker extends Object*)
TYPE
  GDUpgradePicker* = POINTER TO GDUpgradePickerDesc;
  GDUpgradePickerDesc* = RECORD (ObjectDesc)
    f90cards*: Object;
    f90originalTitle*: Object;
    f90originalSubtitle*: Object;
    f90originalRerollText*: Object;
    f90originalCount*: INTEGER;
    f90spacing*: INTEGER;
    f90pause*: BOOLEAN;
    f90darken*: BOOLEAN;
    f90escape*: BOOLEAN;
    f90lastFrame*: LONGINT;
    f90pickedFrame*: LONGINT;
    f90rerollFrame*: LONGINT;
    f90picked*: Object;
    f90focused*: INTEGER;
    f90bounds*: JIntArray;
    f90opened*: BOOLEAN;
    f90previousScale*: LONGREAL;
    f90title*: Object;
    f90subtitle*: Object;
    f90rerollText*: Object;
    f90rerolls*: INTEGER;
  END;
VAR
  GDUpgradePicker9090sinit: BOOLEAN;
  GDUpgradePicker9090sv90EMPTY*: Object;
PROCEDURE GDUpgradePicker9090sget90EMPTY*(): Object; BEGIN GDUpgradePicker9090clinit(); RETURN GDUpgradePicker9090sv90EMPTY END GDUpgradePicker9090sget90EMPTY;
PROCEDURE GDUpgradePicker9090sset90EMPTY*(v: Object): Object; BEGIN GDUpgradePicker9090clinit(); GDUpgradePicker9090sv90EMPTY := v; RETURN v END GDUpgradePicker9090sset90EMPTY;
PROCEDURE GDUpgradePicker9090clinit*();
BEGIN
    IF GDUpgradePicker9090sinit THEN RETURN END;
    GDUpgradePicker9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
    GDUpgradePicker9090sv90EMPTY := GDUpgradePicker9090new9089090hTTTIIZZZ(jr90str(""), jr90str(""), jr90str(""), 0, 0, FALSE, FALSE, FALSE);
    IF jr90exc # NIL THEN RETURN END;
END GDUpgradePicker9090clinit;
PROCEDURE GDUpgradePicker9090initFields*(this: GDUpgradePicker);
BEGIN
    this.f90cards := ArrayList9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90lastFrame := (-1);
    IF jr90exc # NIL THEN RETURN END;
    this.f90pickedFrame := (-1);
    IF jr90exc # NIL THEN RETURN END;
    this.f90rerollFrame := (-1);
    IF jr90exc # NIL THEN RETURN END;
    this.f90picked := jr90str("");
    IF jr90exc # NIL THEN RETURN END;
    this.f90bounds := jr90newIntArray(0);
    IF jr90exc # NIL THEN RETURN END;
    this.f90previousScale := 1.0D0;
END GDUpgradePicker9090initFields;
PROCEDURE GDUpgradePicker9090init9089090pTTTIIZZZ*(this: GDUpgradePicker; l90title: Object; l90subtitle: Object; l90rerollText: Object; l90rerolls: INTEGER; l90spacing: INTEGER; l90pause: BOOLEAN; l90darken: BOOLEAN; l90escape: BOOLEAN);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDUpgradePicker9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
        this.f90originalTitle := l90title;
        this.f90originalSubtitle := l90subtitle;
        this.f90originalRerollText := l90rerollText;
        this.f90originalCount := Math9090s90max9029090hII(0, l90rerolls);
        IF jr90exc # NIL THEN RETURN END;
        this.f90spacing := Math9090s90max9029090hII(0, l90spacing);
        IF jr90exc # NIL THEN RETURN END;
        this.f90pause := l90pause;
        this.f90darken := l90darken;
        this.f90escape := l90escape;
        GDUpgradePicker9090u90reset9009090h(this);
        IF jr90exc # NIL THEN RETURN END;
END GDUpgradePicker9090init9089090pTTTIIZZZ;
PROCEDURE GDUpgradePicker9090new9089090pTTTIIZZZ*(l90title: Object; l90subtitle: Object; l90rerollText: Object; l90rerolls: INTEGER; l90spacing: INTEGER; l90pause: BOOLEAN; l90darken: BOOLEAN; l90escape: BOOLEAN): Object;
  VAR this: GDUpgradePicker;
BEGIN
    GDUpgradePicker9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDUpgradePicker9090init9089090pTTTIIZZZ(this, l90title, l90subtitle, l90rerollText, l90rerolls, l90spacing, l90pause, l90darken, l90escape);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDUpgradePicker9090new9089090pTTTIIZZZ;
PROCEDURE (VAR this: GDUpgradePickerDesc) m90reset9009090p90rV*();
BEGIN
        GDUpgradePicker9090u90clear9009090h(this.jself);
        IF jr90exc # NIL THEN RETURN END;
        this.f90title := this.f90originalTitle;
        this.f90subtitle := this.f90originalSubtitle;
        this.f90rerollText := this.f90originalRerollText;
        this.f90rerolls := this.f90originalCount;
        this.f90opened := FALSE;
        this.f90lastFrame := (-1);
        IF jr90exc # NIL THEN RETURN END;
        this.f90pickedFrame := (-1);
        IF jr90exc # NIL THEN RETURN END;
        this.f90rerollFrame := (-1);
        IF jr90exc # NIL THEN RETURN END;
        this.f90picked := jr90str("");
        IF jr90exc # NIL THEN RETURN END;
END m90reset9009090p90rV;
PROCEDURE (VAR this: GDUpgradePickerDesc) m90clear9009090p90rV*();
BEGIN
        jm90clear9009090h9090cArrayList(this.f90cards);
        IF jr90exc # NIL THEN RETURN END;
        this.f90focused := 0;
        this.f90bounds := jr90newIntArray(0);
        IF jr90exc # NIL THEN RETURN END;
END m90clear9009090p90rV;
(*jparams GDUpgradePicker__m_add_7__pTTTTTTT_rV String,String,String,String,String,String,String*)
PROCEDURE (VAR this: GDUpgradePickerDesc) m90add9079090pTTTTTTT90rV*(l90id: Object; l90title: Object; l90description: Object; l90icon: Object; l90rarity: Object; l90badge: Object; l90stat: Object);
BEGIN
        jm90add9019090hO9090cArrayList(this.f90cards, GDUpgradePicker90Card9090new9079090hTTTTTTT(l90id, l90title, l90description, l90icon, l90rarity, l90badge, l90stat));
        IF jr90exc # NIL THEN RETURN END;
END m90add9079090pTTTTTTT90rV;
PROCEDURE (VAR this: GDUpgradePickerDesc) m90count9009090p90rI*(): INTEGER;
BEGIN
        RETURN jm90size9009090h9090cArrayList(this.f90cards);
    RETURN 0;
END m90count9009090p90rI;
PROCEDURE (VAR this: GDUpgradePickerDesc) m90isOpen9009090p90rZ*(): BOOLEAN;
BEGIN
        RETURN this.f90opened;
    RETURN FALSE;
END m90isOpen9009090p90rZ;
PROCEDURE (VAR this: GDUpgradePickerDesc) m90rerolled9019090pJ90rZ*(l90frame: LONGINT): BOOLEAN;
BEGIN
        RETURN (this.f90rerollFrame = l90frame);
    RETURN FALSE;
END m90rerolled9019090pJ90rZ;
PROCEDURE (VAR this: GDUpgradePickerDesc) m90wasPicked9019090pJ90rZ*(l90frame: LONGINT): BOOLEAN;
BEGIN
        RETURN (this.f90pickedFrame = l90frame);
    RETURN FALSE;
END m90wasPicked9019090pJ90rZ;
(*jparams GDUpgradePicker__m_picked_2__pJT_rZ _,String*)
PROCEDURE (VAR this: GDUpgradePickerDesc) m90picked9029090pJT90rZ*(l90frame: LONGINT; l90id: Object): BOOLEAN;
BEGIN
        RETURN (GDUpgradePicker9090u90wasPicked9019090hJ(this.jself, l90frame) & jm90equals9019090hT9090cString(this.f90picked, l90id));
    RETURN FALSE;
END m90picked9029090pJT90rZ;
(*jparams GDUpgradePicker__m_open_1__pO_rV GDInstructionState*)
PROCEDURE (VAR this: GDUpgradePickerDesc) m90open9019090pO90rV*(l90state: Object);
BEGIN
        IF ((~this.f90opened) & this.f90pause) THEN
            this.f90previousScale := jgetf90timeScale9090cGDInstructionState(l90state);
            IF jr90exc # NIL THEN RETURN END;
            jr90setget(jgetf90timeScale9090cGDInstructionState(l90state), 0.0D0);
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        this.f90opened := TRUE;
        this.f90lastFrame := jm90frameIndex9009090h9090cGDInstructionState(l90state);
        IF jr90exc # NIL THEN RETURN END;
        this.f90focused := 0;
END m90open9019090pO90rV;
(*jparams GDUpgradePicker__m_close_1__pO_rV GDInstructionState*)
PROCEDURE (VAR this: GDUpgradePickerDesc) m90close9019090pO90rV*(l90state: Object);
BEGIN
        IF (this.f90opened & this.f90pause) THEN
            jr90setget(jgetf90timeScale9090cGDInstructionState(l90state), this.f90previousScale);
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        this.f90opened := FALSE;
END m90close9019090pO90rV;
PROCEDURE (VAR this: GDUpgradePickerDesc) m90layout9029090pII90rV*(l90width: INTEGER; l90height: INTEGER);
  VAR
    l90count: INTEGER;
    l90length: INTEGER;
    l90gap: INTEGER;
    l90cardWidth: INTEGER;
    l90start: INTEGER;
    l90i: INTEGER;
BEGIN
        l90count := jm90size9009090h9090cArrayList(this.f90cards);
        IF jr90exc # NIL THEN RETURN END;
        l90length := (2 + (4 * ((l90count + 1))));
        IF jr90exc # NIL THEN RETURN END;
        IF (((jr90alen(this.f90bounds) = l90length) & (this.f90bounds.a[0] = l90width)) & (this.f90bounds.a[1] = l90height)) THEN
            RETURN;
        END;
        IF jr90exc # NIL THEN RETURN END;
        this.f90bounds := jr90newIntArray(l90length);
        IF jr90exc # NIL THEN RETURN END;
        this.f90bounds.a[0] := l90width;
        this.f90bounds.a[1] := l90height;
        l90gap := Math9090s90min9029090hII(this.f90spacing, jr90idiv(l90width, ((3 * ((l90count + 1))))));
        IF jr90exc # NIL THEN RETURN END;
        l90cardWidth := jr90idiv(((l90width - (((l90count + 1)) * l90gap))), Math9090s90max9029090hII(1, l90count));
        IF jr90exc # NIL THEN RETURN END;
        l90i := 0;
        WHILE (l90i < l90count) DO
            IF jr90exc # NIL THEN RETURN END;
            l90start := (2 + (4 * l90i));
            IF jr90exc # NIL THEN RETURN END;
            this.f90bounds.a[l90start] := (l90gap + (l90i * ((l90cardWidth + l90gap))));
            IF jr90exc # NIL THEN RETURN END;
            this.f90bounds.a[(l90start + 1)] := jr90idiv(l90height, 5);
            IF jr90exc # NIL THEN RETURN END;
            this.f90bounds.a[(l90start + 2)] := l90cardWidth;
            IF jr90exc # NIL THEN RETURN END;
            this.f90bounds.a[(l90start + 3)] := jr90idiv((l90height * 3), 5);
            IF jr90exc # NIL THEN RETURN END;
            l90i := l90i + 1;
        END;
        IF jr90exc # NIL THEN RETURN END;
        this.f90bounds.a[(l90length - 4)] := jr90idiv(l90width, 3);
        IF jr90exc # NIL THEN RETURN END;
        this.f90bounds.a[(l90length - 3)] := jr90idiv((l90height * 5), 6);
        IF jr90exc # NIL THEN RETURN END;
        this.f90bounds.a[(l90length - 2)] := jr90idiv(l90width, 3);
        IF jr90exc # NIL THEN RETURN END;
        this.f90bounds.a[(l90length - 1)] := jr90idiv(l90height, 8);
        IF jr90exc # NIL THEN RETURN END;
END m90layout9029090pII90rV;
(*jparams GDUpgradePicker__m_input_2__pOO_rV GDInstructionState,GDGameLayer*)
PROCEDURE (VAR this: GDUpgradePickerDesc) m90input9029090pOO90rV*(l90state: Object; l90layer: Object);
  VAR
    l90frame: LONGINT;
    l90hit: INTEGER;
    l90count: INTEGER;
    l90selection: INTEGER;
    l90i: INTEGER;
BEGIN
        l90frame := jm90frameIndex9009090h9090cGDInstructionState(l90state);
        IF jr90exc # NIL THEN RETURN END;
        IF ((((~this.f90opened) OR (this.f90lastFrame = l90frame)) OR jm90isEmpty9009090h9090cArrayList(this.f90cards)) OR (~jm90isVisible9009090h9090cGDGameLayer(l90layer))) THEN
            RETURN;
        END;
        IF jr90exc # NIL THEN RETURN END;
        this.f90lastFrame := l90frame;
        GDUpgradePicker9090u90layout9029090hII(this.jself, jgetf90width9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer)), jgetf90height9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer)));
        IF jr90exc # NIL THEN RETURN END;
        l90hit := jm90titleHit9029090hOAI9090cGDInstructionState(l90state, l90layer, this.f90bounds);
        IF jr90exc # NIL THEN RETURN END;
        l90count := jm90size9009090h9090cArrayList(this.f90cards);
        IF jr90exc # NIL THEN RETURN END;
        IF (this.f90escape & jm90justPressed9019090hT9090cGDInstructionState(l90state, jr90str("Escape"))) THEN
            GDUpgradePicker9090u90close9019090hO(this.jself, l90state);
            IF jr90exc # NIL THEN RETURN END;
            RETURN;
        END;
        IF jr90exc # NIL THEN RETURN END;
        l90selection := l90hit;
        IF (l90selection < 0) THEN
            l90i := 0;
            LOOP
                IF ~((l90i < Math9090s90min9029090hII(4, l90count))) THEN EXIT END;
                IF jr90exc # NIL THEN RETURN END;
                IF jm90justPressed9019090hT9090cGDInstructionState(l90state, jr90concat(jr90str("Num"), jr90strI(((l90i + 1))))) THEN
                    l90selection := l90i;
                    EXIT;
                END;
                IF jr90exc # NIL THEN RETURN END;
                l90i := l90i + 1;
            END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        IF ((this.f90rerolls > 0) & (((l90hit = l90count) OR (((l90selection < 0) & jm90justPressed9019090hT9090cGDInstructionState(l90state, jr90str("r"))))))) THEN
            this.f90rerolls := this.f90rerolls - 1;
            this.f90rerollFrame := l90frame;
            RETURN;
        END;
        IF jr90exc # NIL THEN RETURN END;
        IF (l90selection < 0) THEN
            IF (jm90justPressed9019090hT9090cGDInstructionState(l90state, jr90str("Right")) OR jm90justPressed9019090hT9090cGDInstructionState(l90state, jr90str("d"))) THEN
                this.f90focused := jr90irem(((this.f90focused + 1)), l90count);
                IF jr90exc # NIL THEN RETURN END;
            ELSIF (jm90justPressed9019090hT9090cGDInstructionState(l90state, jr90str("Left")) OR jm90justPressed9019090hT9090cGDInstructionState(l90state, jr90str("a"))) THEN
                this.f90focused := jr90irem((((this.f90focused + l90count) - 1)), l90count);
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            IF (jm90justPressed9019090hT9090cGDInstructionState(l90state, jr90str("Space")) OR jm90justPressed9019090hT9090cGDInstructionState(l90state, jr90str("Return"))) THEN
                l90selection := this.f90focused;
            END;
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        IF ((l90selection >= 0) & (l90selection < l90count)) THEN
            this.f90picked := jgetf90id9090cGDUpgradePicker90Card(jm90get9019090hI9090cArrayList(this.f90cards, l90selection));
            IF jr90exc # NIL THEN RETURN END;
            this.f90pickedFrame := l90frame;
            GDUpgradePicker9090u90close9019090hO(this.jself, l90state);
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90input9029090pOO90rV;
(*jparams GDUpgradePicker__s_description_5__pOTIII Graphics,String,_,_,_*)
PROCEDURE GDUpgradePicker9090s90description9059090pOTIII*(l90graphics: Object; l90text: Object; l90center: INTEGER; l90y: INTEGER; l90width: INTEGER);
  VAR
    l90font: Object;
    l90start: INTEGER;
    l90end: INTEGER;
    l90space: INTEGER;
    l90row: INTEGER;
BEGIN
    GDUpgradePicker9090clinit();
    IF jr90exc # NIL THEN RETURN END;
        l90font := jm90getFont9009090h9090cGraphics(l90graphics);
        IF jr90exc # NIL THEN RETURN END;
        l90start := 0;
        l90row := 0;
        WHILE ((l90row < 3) & (l90start < jm90length9009090h9090cString(l90text))) DO
            IF jr90exc # NIL THEN RETURN END;
            l90end := jm90length9009090h9090cString(l90text);
            IF jr90exc # NIL THEN RETURN END;
            WHILE ((l90end > (l90start + 1)) & (jm90stringWidth9019090hT9090cFont(l90font, jm90substring9029090hII9090cString(l90text, l90start, l90end)) > l90width)) DO
                IF jr90exc # NIL THEN RETURN END;
                l90end := l90end - 1;
            END;
            IF jr90exc # NIL THEN RETURN END;
            IF (l90end < jm90length9009090h9090cString(l90text)) THEN
                l90space := jm90lastIndexOf9029090hCI9090cString(l90text, 32, l90end);
                IF jr90exc # NIL THEN RETURN END;
                IF (l90space > l90start) THEN
                    l90end := l90space;
                END;
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            GDSettingsDialog9090s90center9049090hOTII(l90graphics, jm90substring9029090hII9090cString(l90text, l90start, l90end), l90center, (l90y + (l90row * jm90getHeight9009090h9090cFont(l90font))));
            IF jr90exc # NIL THEN RETURN END;
            l90start := l90end;
            WHILE ((l90start < jm90length9009090h9090cString(l90text)) & (jm90charAt9019090hI9090cString(l90text, l90start) = 32)) DO
                IF jr90exc # NIL THEN RETURN END;
                l90start := l90start + 1;
            END;
            IF jr90exc # NIL THEN RETURN END;
            l90row := l90row + 1;
        END;
        IF jr90exc # NIL THEN RETURN END;
END GDUpgradePicker9090s90description9059090pOTIII;
(*jparams GDUpgradePicker__m_paint_5__pOIIII_rV Graphics,_,_,_,_*)
PROCEDURE (VAR this: GDUpgradePickerDesc) m90paint9059090pOIIII90rV*(l90graphics: Object; l90x: INTEGER; l90y: INTEGER; l90width: INTEGER; l90height: INTEGER);
  VAR
    l90font: Object;
    l90color: INTEGER;
    l90regular: Object;
    l90card: Object;
    l90offset: INTEGER;
    l90left: INTEGER;
    l90top: INTEGER;
    l90w: INTEGER;
    l90h: INTEGER;
    l90center: INTEGER;
    l90i: INTEGER;
    l90button: INTEGER;
    jres90N9969945: Object;
    jexc90N9969945: Object;
    jtbrk90N9969945: BOOLEAN;
    jtcont90N9969945: BOOLEAN;
  PROCEDURE ^ jif90N9980998(): INTEGER;
  PROCEDURE ^ jif90N998245(): INTEGER;
  PROCEDURE ^ jif90N9999302(): INTEGER;
  PROCEDURE ^ jtry90N9969945();
  PROCEDURE jif90N9980998(): INTEGER;
  BEGIN
    IF (l90i = this.f90focused) THEN RETURN 16777215 ELSE RETURN jm90color9009090h9090cGDUpgradePicker90Card(l90card) END;
  END jif90N9980998;
  PROCEDURE jif90N998245(): INTEGER;
  BEGIN
    IF (l90i = this.f90focused) THEN RETURN 3753333 ELSE RETURN 2634323 END;
  END jif90N998245;
  PROCEDURE jif90N9999302(): INTEGER;
  BEGIN
    IF (this.f90rerolls > 0) THEN RETURN 3759504 ELSE RETURN 4080467 END;
  END jif90N9999302;
  PROCEDURE jtry90N9969945();
  BEGIN
            IF this.f90darken THEN
                GDSettingsDialog9090s90box9069090hOIIIII(l90graphics, l90x, l90y, l90width, l90height, 1317424);
                IF jr90exc # NIL THEN RETURN END;
            END;
            jm90setFont9019090hO9090cGraphics(l90graphics, Font9090s90getFont9039090hIII(Font9090sget90FACE90SYSTEM(), Font9090sget90STYLE90BOLD(), Math9090s90max9029090hII(12, jr90idiv(l90height, 16))));
            IF jr90exc # NIL THEN RETURN END;
            GDSettingsDialog9090s90center9049090hOTII(l90graphics, this.f90title, (l90x + jr90idiv(l90width, 2)), (l90y + jr90idiv(l90height, 15)));
            IF jr90exc # NIL THEN RETURN END;
            l90regular := Font9090s90getFont9039090hIII(Font9090sget90FACE90SYSTEM(), Font9090sget90STYLE90PLAIN(), Math9090s90max9029090hII(10, jr90idiv(l90height, 30)));
            IF jr90exc # NIL THEN RETURN END;
            jm90setFont9019090hO9090cGraphics(l90graphics, l90regular);
            IF jr90exc # NIL THEN RETURN END;
            GDSettingsDialog9090s90center9049090hOTII(l90graphics, this.f90subtitle, (l90x + jr90idiv(l90width, 2)), (l90y + jr90idiv(l90height, 7)));
            IF jr90exc # NIL THEN RETURN END;
            l90i := 0;
            WHILE (l90i < jm90size9009090h9090cArrayList(this.f90cards)) DO
                IF jr90exc # NIL THEN RETURN END;
                l90card := jm90get9019090hI9090cArrayList(this.f90cards, l90i);
                IF jr90exc # NIL THEN RETURN END;
                l90offset := (2 + (4 * l90i));
                IF jr90exc # NIL THEN RETURN END;
                l90left := (l90x + this.f90bounds.a[l90offset]);
                IF jr90exc # NIL THEN RETURN END;
                l90top := (l90y + this.f90bounds.a[(l90offset + 1)]);
                IF jr90exc # NIL THEN RETURN END;
                l90w := this.f90bounds.a[(l90offset + 2)];
                IF jr90exc # NIL THEN RETURN END;
                l90h := this.f90bounds.a[(l90offset + 3)];
                IF jr90exc # NIL THEN RETURN END;
                l90center := (l90left + jr90idiv(l90w, 2));
                IF jr90exc # NIL THEN RETURN END;
                GDSettingsDialog9090s90box9069090hOIIIII(l90graphics, l90left, l90top, l90w, l90h, jif90N9980998());
                IF jr90exc # NIL THEN RETURN END;
                GDSettingsDialog9090s90box9069090hOIIIII(l90graphics, (l90left + 4), (l90top + 4), (l90w - 8), (l90h - 8), jif90N998245());
                IF jr90exc # NIL THEN RETURN END;
                GDSettingsDialog9090s90text9059090hOTIII(l90graphics, jr90concat(jr90concat(jr90strI(((l90i + 1))), jr90str("  ")), jgetf90rarity9090cGDUpgradePicker90Card(l90card)), (l90left + 14), (l90top + jr90idiv(l90h, 10)), jm90color9009090h9090cGDUpgradePicker90Card(l90card));
                IF jr90exc # NIL THEN RETURN END;
                GDSettingsDialog9090s90center9049090hOTII(l90graphics, jgetf90badge9090cGDUpgradePicker90Card(l90card), l90center, (l90top + jr90idiv(l90h, 4)));
                IF jr90exc # NIL THEN RETURN END;
                jm90setFont9019090hO9090cGraphics(l90graphics, Font9090s90getFont9039090hIII(Font9090sget90FACE90SYSTEM(), Font9090sget90STYLE90BOLD(), Math9090s90max9029090hII(11, Math9090s90min9029090hII(jr90idiv(l90w, 10), jr90idiv(l90h, 13)))));
                IF jr90exc # NIL THEN RETURN END;
                GDSettingsDialog9090s90center9049090hOTII(l90graphics, jgetf90title9090cGDUpgradePicker90Card(l90card), l90center, (l90top + jr90idiv((l90h * 2), 5)));
                IF jr90exc # NIL THEN RETURN END;
                jm90setFont9019090hO9090cGraphics(l90graphics, l90regular);
                IF jr90exc # NIL THEN RETURN END;
                GDUpgradePicker9090s90description9059090hOTIII(l90graphics, jgetf90description9090cGDUpgradePicker90Card(l90card), l90center, (l90top + jr90idiv((l90h * 11), 20)), (l90w - 26));
                IF jr90exc # NIL THEN RETURN END;
                GDSettingsDialog9090s90center9049090hOTII(l90graphics, jgetf90stat9090cGDUpgradePicker90Card(l90card), l90center, (l90top + jr90idiv((l90h * 7), 8)));
                IF jr90exc # NIL THEN RETURN END;
                l90i := l90i + 1;
            END;
            IF jr90exc # NIL THEN RETURN END;
            l90button := (jr90alen(this.f90bounds) - 4);
            IF jr90exc # NIL THEN RETURN END;
            GDSettingsDialog9090s90box9069090hOIIIII(l90graphics, (l90x + this.f90bounds.a[l90button]), (l90y + this.f90bounds.a[(l90button + 1)]), this.f90bounds.a[(l90button + 2)], this.f90bounds.a[(l90button + 3)], jif90N9999302());
            IF jr90exc # NIL THEN RETURN END;
            GDSettingsDialog9090s90center9049090hOTII(l90graphics, jr90concat(jr90concat(jr90concat(this.f90rerollText, jr90str(" (")), jr90strI(this.f90rerolls)), jr90str(")")), (l90x + jr90idiv(l90width, 2)), ((l90y + this.f90bounds.a[(l90button + 1)]) + jr90idiv(this.f90bounds.a[(l90button + 3)], 2)));
            IF jr90exc # NIL THEN RETURN END;
  END jtry90N9969945;
BEGIN
        IF (((~this.f90opened) OR (l90width <= 0)) OR (l90height <= 0)) THEN
            RETURN;
        END;
        IF jr90exc # NIL THEN RETURN END;
        GDUpgradePicker9090u90layout9029090hII(this.jself, l90width, l90height);
        IF jr90exc # NIL THEN RETURN END;
        l90font := jm90getFont9009090h9090cGraphics(l90graphics);
        IF jr90exc # NIL THEN RETURN END;
        l90color := jm90getColor9009090h9090cGraphics(l90graphics);
        IF jr90exc # NIL THEN RETURN END;
        jtbrk90N9969945 := FALSE; jtcont90N9969945 := FALSE; jres90N9969945 := NIL;
        jtry90N9969945(); jres90N9969945 := jr90takeExc();
        IF jres90N9969945 # NIL THEN
            jexc90N9969945 := jr90excObj(jres90N9969945);
            IF jr90exc # NIL THEN RETURN END;
            IF TRUE THEN
            jm90setFont9019090hO9090cGraphics(l90graphics, l90font);
            IF jr90exc # NIL THEN RETURN END;
            jm90setColor9019090hI9090cGraphics(l90graphics, l90color);
            IF jr90exc # NIL THEN RETURN END;
                jr90throw(jres90N9969945);
                IF jr90exc # NIL THEN RETURN END;
            END;
        END;
            jm90setFont9019090hO9090cGraphics(l90graphics, l90font);
            IF jr90exc # NIL THEN RETURN END;
            jm90setColor9019090hI9090cGraphics(l90graphics, l90color);
            IF jr90exc # NIL THEN RETURN END;
END m90paint9059090pOIIII90rV;

(*jclass GDUpgradePicker_Card extends Object*)
(*jouter GDUpgradePicker_Card GDUpgradePicker static*)
TYPE
  GDUpgradePicker90Card* = POINTER TO GDUpgradePicker90CardDesc;
  GDUpgradePicker90CardDesc* = RECORD (ObjectDesc)
    f90id*: Object;
    f90title*: Object;
    f90description*: Object;
    f90icon*: Object;
    f90rarity*: Object;
    f90badge*: Object;
    f90stat*: Object;
  END;
VAR
  GDUpgradePicker90Card9090sinit: BOOLEAN;
PROCEDURE GDUpgradePicker90Card9090clinit*();
BEGIN
    IF GDUpgradePicker90Card9090sinit THEN RETURN END;
    GDUpgradePicker90Card9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GDUpgradePicker90Card9090clinit;
PROCEDURE GDUpgradePicker90Card9090initFields*(this: GDUpgradePicker90Card);
BEGIN
END GDUpgradePicker90Card9090initFields;
PROCEDURE GDUpgradePicker90Card9090init9079090pTTTTTTT*(this: GDUpgradePicker90Card; l90id: Object; l90title: Object; l90description: Object; l90icon: Object; l90rarity: Object; l90badge: Object; l90stat: Object);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDUpgradePicker90Card9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
            this.f90id := l90id;
            this.f90title := l90title;
            this.f90description := l90description;
            this.f90icon := l90icon;
            this.f90rarity := l90rarity;
            this.f90badge := l90badge;
            this.f90stat := l90stat;
END GDUpgradePicker90Card9090init9079090pTTTTTTT;
PROCEDURE GDUpgradePicker90Card9090new9079090pTTTTTTT*(l90id: Object; l90title: Object; l90description: Object; l90icon: Object; l90rarity: Object; l90badge: Object; l90stat: Object): Object;
  VAR this: GDUpgradePicker90Card;
BEGIN
    GDUpgradePicker90Card9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDUpgradePicker90Card9090init9079090pTTTTTTT(this, l90id, l90title, l90description, l90icon, l90rarity, l90badge, l90stat);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDUpgradePicker90Card9090new9079090pTTTTTTT;
PROCEDURE (VAR this: GDUpgradePicker90CardDesc) m90color9009090p90rI*(): INTEGER;
BEGIN
            IF jm90equalsIgnoreCase9019090hT9090cString(jr90str("Legendary"), this.f90rarity) THEN
                RETURN 16760130;
            END;
            IF jr90exc # NIL THEN RETURN 0 END;
            IF jm90equalsIgnoreCase9019090hT9090cString(jr90str("Epic"), this.f90rarity) THEN
                RETURN 12880639;
            END;
            IF jr90exc # NIL THEN RETURN 0 END;
            IF jm90equalsIgnoreCase9019090hT9090cString(jr90str("Rare"), this.f90rarity) THEN
                RETURN 6408703;
            END;
            IF jr90exc # NIL THEN RETURN 0 END;
            RETURN 8119218;
    RETURN 0;
END m90color9009090p90rI;

