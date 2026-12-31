(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.canvas*)

(*jclass GDWeaponHud extends Object*)
TYPE
  GDWeaponHud* = POINTER TO GDWeaponHudDesc;
  GDWeaponHudDesc* = RECORD (ObjectDesc)
    f90slots*: Object;
    f90hotkeys*: BOOLEAN;
    f90width*: INTEGER;
    f90height*: INTEGER;
    f90bounds*: JIntArray;
    f90selected*: INTEGER;
    f90changedFrame*: LONGINT;
    f90lastInput*: LONGINT;
    f90flashUntil*: LONGINT;
    f90flashColor*: INTEGER;
    f90remaining*: LONGREAL;
    f90duration*: LONGREAL;
  END;
VAR
  GDWeaponHud9090sinit: BOOLEAN;
  GDWeaponHud9090sv90EMPTY*: Object;
  GDWeaponHud9090sv90PANEL*: INTEGER;
  GDWeaponHud9090sv90TEXT*: INTEGER;
  GDWeaponHud9090sv90ACTIVE*: INTEGER;
  GDWeaponHud9090sv90LOW*: INTEGER;
  GDWeaponHud9090sv90DISABLED*: INTEGER;
  GDWeaponHud9090sv90FLASH90MILLIS*: INTEGER;
PROCEDURE GDWeaponHud9090sget90EMPTY*(): Object; BEGIN GDWeaponHud9090clinit(); RETURN GDWeaponHud9090sv90EMPTY END GDWeaponHud9090sget90EMPTY;
PROCEDURE GDWeaponHud9090sset90EMPTY*(v: Object): Object; BEGIN GDWeaponHud9090clinit(); GDWeaponHud9090sv90EMPTY := v; RETURN v END GDWeaponHud9090sset90EMPTY;
PROCEDURE GDWeaponHud9090sget90PANEL*(): INTEGER; BEGIN GDWeaponHud9090clinit(); RETURN GDWeaponHud9090sv90PANEL END GDWeaponHud9090sget90PANEL;
PROCEDURE GDWeaponHud9090sset90PANEL*(v: INTEGER): INTEGER; BEGIN GDWeaponHud9090clinit(); GDWeaponHud9090sv90PANEL := v; RETURN v END GDWeaponHud9090sset90PANEL;
PROCEDURE GDWeaponHud9090sget90TEXT*(): INTEGER; BEGIN GDWeaponHud9090clinit(); RETURN GDWeaponHud9090sv90TEXT END GDWeaponHud9090sget90TEXT;
PROCEDURE GDWeaponHud9090sset90TEXT*(v: INTEGER): INTEGER; BEGIN GDWeaponHud9090clinit(); GDWeaponHud9090sv90TEXT := v; RETURN v END GDWeaponHud9090sset90TEXT;
PROCEDURE GDWeaponHud9090sget90ACTIVE*(): INTEGER; BEGIN GDWeaponHud9090clinit(); RETURN GDWeaponHud9090sv90ACTIVE END GDWeaponHud9090sget90ACTIVE;
PROCEDURE GDWeaponHud9090sset90ACTIVE*(v: INTEGER): INTEGER; BEGIN GDWeaponHud9090clinit(); GDWeaponHud9090sv90ACTIVE := v; RETURN v END GDWeaponHud9090sset90ACTIVE;
PROCEDURE GDWeaponHud9090sget90LOW*(): INTEGER; BEGIN GDWeaponHud9090clinit(); RETURN GDWeaponHud9090sv90LOW END GDWeaponHud9090sget90LOW;
PROCEDURE GDWeaponHud9090sset90LOW*(v: INTEGER): INTEGER; BEGIN GDWeaponHud9090clinit(); GDWeaponHud9090sv90LOW := v; RETURN v END GDWeaponHud9090sset90LOW;
PROCEDURE GDWeaponHud9090sget90DISABLED*(): INTEGER; BEGIN GDWeaponHud9090clinit(); RETURN GDWeaponHud9090sv90DISABLED END GDWeaponHud9090sget90DISABLED;
PROCEDURE GDWeaponHud9090sset90DISABLED*(v: INTEGER): INTEGER; BEGIN GDWeaponHud9090clinit(); GDWeaponHud9090sv90DISABLED := v; RETURN v END GDWeaponHud9090sset90DISABLED;
PROCEDURE GDWeaponHud9090sget90FLASH90MILLIS*(): INTEGER; BEGIN GDWeaponHud9090clinit(); RETURN GDWeaponHud9090sv90FLASH90MILLIS END GDWeaponHud9090sget90FLASH90MILLIS;
PROCEDURE GDWeaponHud9090sset90FLASH90MILLIS*(v: INTEGER): INTEGER; BEGIN GDWeaponHud9090clinit(); GDWeaponHud9090sv90FLASH90MILLIS := v; RETURN v END GDWeaponHud9090sset90FLASH90MILLIS;
PROCEDURE GDWeaponHud9090clinit*();
BEGIN
    IF GDWeaponHud9090sinit THEN RETURN END;
    GDWeaponHud9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
    GDWeaponHud9090sv90EMPTY := GDWeaponHud9090new9039090hIIZ(0, 0, FALSE);
    IF jr90exc # NIL THEN RETURN END;
    GDWeaponHud9090sv90PANEL := 1319473;
    GDWeaponHud9090sv90TEXT := 15988479;
    GDWeaponHud9090sv90ACTIVE := 5430527;
    GDWeaponHud9090sv90LOW := 16749653;
    GDWeaponHud9090sv90DISABLED := 4214883;
    GDWeaponHud9090sv90FLASH90MILLIS := 120;
END GDWeaponHud9090clinit;
PROCEDURE GDWeaponHud9090initFields*(this: GDWeaponHud);
BEGIN
    this.f90slots := ArrayList9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90bounds := jr90newIntArray(2);
    IF jr90exc # NIL THEN RETURN END;
    this.f90changedFrame := (-1);
    IF jr90exc # NIL THEN RETURN END;
    this.f90lastInput := (-1);
    IF jr90exc # NIL THEN RETURN END;
END GDWeaponHud9090initFields;
PROCEDURE GDWeaponHud9090init9039090pIIZ*(this: GDWeaponHud; l90width: INTEGER; l90height: INTEGER; l90hotkeys: BOOLEAN);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDWeaponHud9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
        this.f90width := l90width;
        this.f90height := l90height;
        this.f90hotkeys := l90hotkeys;
END GDWeaponHud9090init9039090pIIZ;
PROCEDURE GDWeaponHud9090new9039090pIIZ*(l90width: INTEGER; l90height: INTEGER; l90hotkeys: BOOLEAN): Object;
  VAR this: GDWeaponHud;
BEGIN
    GDWeaponHud9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDWeaponHud9090init9039090pIIZ(this, l90width, l90height, l90hotkeys);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDWeaponHud9090new9039090pIIZ;
(*jparams GDWeaponHud__m_setSlot_6__pITIIIZ_rV _,String,_,_,_,_*)
PROCEDURE (VAR this: GDWeaponHudDesc) m90setSlot9069090pITIIIZ90rV*(l90index: INTEGER; l90name: Object; l90magazine: INTEGER; l90capacity: INTEGER; l90reserve: INTEGER; l90locked: BOOLEAN);
  VAR
    l90slot: Object;
    l90step: INTEGER;
    l90at: INTEGER;
    l90i: INTEGER;
BEGIN
        IF ((l90index < 1) OR (l90index > 64)) THEN
            RETURN;
        END;
        IF jr90exc # NIL THEN RETURN END;
        WHILE (jm90size9009090h9090cArrayList(this.f90slots) < l90index) DO
            IF jr90exc # NIL THEN RETURN END;
            jm90add9019090hO9090cArrayList(this.f90slots, GDWeaponHud90Slot9090new9009090h());
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        l90slot := jm90get9019090hI9090cArrayList(this.f90slots, (l90index - 1));
        IF jr90exc # NIL THEN RETURN END;
        jr90setget(jgetf90name9090cGDWeaponHud90Slot(l90slot), l90name);
        IF jr90exc # NIL THEN RETURN END;
        jr90setget(jgetf90locked9090cGDWeaponHud90Slot(l90slot), l90locked);
        IF jr90exc # NIL THEN RETURN END;
        GDWeaponHud9090s90ammo9049090hOIII(l90slot, l90magazine, l90capacity, l90reserve);
        IF jr90exc # NIL THEN RETURN END;
        IF ((this.f90selected = 0) & (~l90locked)) THEN
            this.f90selected := l90index;
        END;
        IF jr90exc # NIL THEN RETURN END;
        this.f90bounds := jr90newIntArray((2 + (jm90size9009090h9090cArrayList(this.f90slots) * 4)));
        IF jr90exc # NIL THEN RETURN END;
        l90step := jr90idiv(this.f90width, jm90size9009090h9090cArrayList(this.f90slots));
        IF jr90exc # NIL THEN RETURN END;
        l90i := 0;
        WHILE (l90i < jm90size9009090h9090cArrayList(this.f90slots)) DO
            IF jr90exc # NIL THEN RETURN END;
            l90at := (2 + (4 * l90i));
            IF jr90exc # NIL THEN RETURN END;
            this.f90bounds.a[l90at] := (l90step * l90i);
            IF jr90exc # NIL THEN RETURN END;
            this.f90bounds.a[(l90at + 1)] := jr90idiv((this.f90height * 2), 3);
            IF jr90exc # NIL THEN RETURN END;
            this.f90bounds.a[(l90at + 2)] := (l90step - 2);
            IF jr90exc # NIL THEN RETURN END;
            this.f90bounds.a[(l90at + 3)] := jr90idiv(this.f90height, 3);
            IF jr90exc # NIL THEN RETURN END;
            l90i := l90i + 1;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90setSlot9069090pITIIIZ90rV;
(*jparams GDWeaponHud__s_ammo_4__pOIII GDWeaponHud_Slot,_,_,_*)
PROCEDURE GDWeaponHud9090s90ammo9049090pOIII*(l90slot: Object; l90magazine: INTEGER; l90capacity: INTEGER; l90reserve: INTEGER);
BEGIN
    GDWeaponHud9090clinit();
    IF jr90exc # NIL THEN RETURN END;
        jr90setget(jgetf90capacity9090cGDWeaponHud90Slot(l90slot), Math9090s90max9029090hII(1, l90capacity));
        IF jr90exc # NIL THEN RETURN END;
        jr90setget(jgetf90magazine9090cGDWeaponHud90Slot(l90slot), Math9090s90min9029090hII(jgetf90capacity9090cGDWeaponHud90Slot(l90slot), l90magazine));
        IF jr90exc # NIL THEN RETURN END;
        jr90setget(jgetf90reserve9090cGDWeaponHud90Slot(l90slot), l90reserve);
        IF jr90exc # NIL THEN RETURN END;
END GDWeaponHud9090s90ammo9049090pOIII;
PROCEDURE (VAR this: GDWeaponHudDesc) m90select9029090pIJ90rV*(l90index: INTEGER; l90frame: LONGINT);
BEGIN
        IF ((((l90index < 1) OR (l90index > jm90size9009090h9090cArrayList(this.f90slots))) OR (this.f90selected = l90index)) OR jgetf90locked9090cGDWeaponHud90Slot(jm90get9019090hI9090cArrayList(this.f90slots, (l90index - 1)))) THEN
            RETURN;
        END;
        IF jr90exc # NIL THEN RETURN END;
        this.f90selected := l90index;
        this.f90changedFrame := l90frame;
END m90select9029090pIJ90rV;
PROCEDURE (VAR this: GDWeaponHudDesc) m90selected9009090p90rI*(): INTEGER;
BEGIN
        RETURN this.f90selected;
    RETURN 0;
END m90selected9009090p90rI;
(*jparams GDWeaponHud__m_changed_2__pOO_rZ GDInstructionState,GDGameLayer*)
PROCEDURE (VAR this: GDWeaponHudDesc) m90changed9029090pOO90rZ*(l90state: Object; l90layer: Object): BOOLEAN;
  VAR
    l90frame: LONGINT;
    l90hit: INTEGER;
    l90i: INTEGER;
BEGIN
        l90frame := jm90frameIndex9009090h9090cGDInstructionState(l90state);
        IF jr90exc # NIL THEN RETURN FALSE END;
        IF ((this.f90lastInput # l90frame) & jm90layerVisible9019090hT9090cGDInstructionState(l90state, jgetf90gdLayerName9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer)))) THEN
            this.f90lastInput := l90frame;
            l90hit := jm90titleHit9029090hOAI9090cGDInstructionState(l90state, l90layer, this.f90bounds);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF (l90hit >= 0) THEN
                GDWeaponHud9090u90select9029090hIJ(this.jself, (l90hit + 1), l90frame);
                IF jr90exc # NIL THEN RETURN FALSE END;
            ELSIF this.f90hotkeys THEN
                IF (jm90justPressed9019090hT9090cGDInstructionState(l90state, jr90str("q")) & (~jm90isEmpty9009090h9090cArrayList(this.f90slots))) THEN
                    GDWeaponHud9090u90select9029090hIJ(this.jself, (jr90irem(this.f90selected, jm90size9009090h9090cArrayList(this.f90slots)) + 1), l90frame);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                END;
                IF jr90exc # NIL THEN RETURN FALSE END;
                l90i := 1;
                WHILE (l90i <= jm90size9009090h9090cArrayList(this.f90slots)) DO
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    IF jm90justPressed9019090hT9090cGDInstructionState(l90state, jr90concat(jr90str("Num"), jr90strI(l90i))) THEN
                        GDWeaponHud9090u90select9029090hIJ(this.jself, l90i, l90frame);
                        IF jr90exc # NIL THEN RETURN FALSE END;
                    END;
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    l90i := l90i + 1;
                END;
                IF jr90exc # NIL THEN RETURN FALSE END;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        RETURN (this.f90changedFrame = l90frame);
    RETURN FALSE;
END m90changed9029090pOO90rZ;
PROCEDURE (VAR this: GDWeaponHudDesc) m90ammo9039090pIII90rV*(l90magazine: INTEGER; l90capacity: INTEGER; l90reserve: INTEGER);
BEGIN
        IF (this.f90selected > 0) THEN
            GDWeaponHud9090s90ammo9049090hOIII(jm90get9019090hI9090cArrayList(this.f90slots, (this.f90selected - 1)), l90magazine, l90capacity, l90reserve);
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90ammo9039090pIII90rV;
PROCEDURE (VAR this: GDWeaponHudDesc) m90reload9029090pDD90rV*(l90remaining: LONGREAL; l90duration: LONGREAL);
BEGIN
        this.f90remaining := Math9090s90max9029090hID(0, l90remaining);
        IF jr90exc # NIL THEN RETURN END;
        this.f90duration := Math9090s90max9029090hID(0, l90duration);
        IF jr90exc # NIL THEN RETURN END;
END m90reload9029090pDD90rV;
PROCEDURE (VAR this: GDWeaponHudDesc) m90flash9029090pJZ90rV*(l90now: LONGINT; l90empty: BOOLEAN);
  PROCEDURE jif90N993320(): INTEGER;
  BEGIN
    IF l90empty THEN RETURN GDWeaponHud9090sget90LOW() ELSE RETURN GDWeaponHud9090sget90TEXT() END;
  END jif90N993320;
BEGIN
        this.f90flashUntil := (l90now + GDWeaponHud9090sget90FLASH90MILLIS());
        IF jr90exc # NIL THEN RETURN END;
        this.f90flashColor := jif90N993320();
        IF jr90exc # NIL THEN RETURN END;
END m90flash9029090pJZ90rV;
(*jparams GDWeaponHud__m_paint_4__pOIIJ_rV Graphics,_,_,_*)
PROCEDURE (VAR this: GDWeaponHudDesc) m90paint9049090pOIIJ90rV*(l90graphics: Object; l90x: INTEGER; l90y: INTEGER; l90now: LONGINT);
  VAR
    l90slot: Object;
    l90color: INTEGER;
    l90accent: INTEGER;
    l90label: Object;
    l90fill: LONGREAL;
    l90at: INTEGER;
    l90left: INTEGER;
    l90top: INTEGER;
    l90w: INTEGER;
    l90h: INTEGER;
    l90i: INTEGER;
  PROCEDURE ^ jif90N993601(): INTEGER;
  PROCEDURE ^ jif90N993628(): INTEGER;
  PROCEDURE ^ jif90N993867(): Object;
  PROCEDURE ^ jif90N9939927(): Object;
  PROCEDURE ^ jif90N994236(): LONGREAL;
  PROCEDURE ^ jif90N994284(): LONGREAL;
  PROCEDURE ^ jif90N99499998(): INTEGER;
  PROCEDURE ^ jif90N9950990(): Object;
  PROCEDURE ^ jif90N995241(): INTEGER;
  PROCEDURE jif90N993601(): INTEGER;
  BEGIN
    IF (l90now < this.f90flashUntil) THEN RETURN this.f90flashColor ELSE RETURN jif90N993628() END;
  END jif90N993601;
  PROCEDURE jif90N993628(): INTEGER;
  BEGIN
    IF ((jgetf90magazine9090cGDWeaponHud90Slot(l90slot) >= 0) & ((jgetf90magazine9090cGDWeaponHud90Slot(l90slot) * 4) <= jgetf90capacity9090cGDWeaponHud90Slot(l90slot))) THEN RETURN GDWeaponHud9090sget90LOW() ELSE RETURN GDWeaponHud9090sget90ACTIVE() END;
  END jif90N993628;
  PROCEDURE jif90N993867(): Object;
  BEGIN
    IF (jgetf90magazine9090cGDWeaponHud90Slot(l90slot) < 0) THEN RETURN jr90str("Unlimited") ELSE RETURN jr90concat(jr90concat(jr90strI(jgetf90magazine9090cGDWeaponHud90Slot(l90slot)), jr90str(" / ")), (jif90N9939927())) END;
  END jif90N993867;
  PROCEDURE jif90N9939927(): Object;
  BEGIN
    IF (jgetf90reserve9090cGDWeaponHud90Slot(l90slot) < 0) THEN RETURN jr90str("Unlimited") ELSE RETURN Integer9090s90valueOf9019090hI(jgetf90reserve9090cGDWeaponHud90Slot(l90slot)) END;
  END jif90N9939927;
  PROCEDURE jif90N994236(): LONGREAL;
  BEGIN
    IF ((this.f90remaining > jr90d(0.0D0)) & (this.f90duration > jr90d(0.0D0))) THEN RETURN Math9090s90max9029090hID(0, (jr90d(1.0D0) - (this.f90remaining / this.f90duration))) ELSE RETURN jif90N994284() END;
  END jif90N994236;
  PROCEDURE jif90N994284(): LONGREAL;
  BEGIN
    IF (jgetf90magazine9090cGDWeaponHud90Slot(l90slot) < 0) THEN RETURN 1 ELSE RETURN (jr90d(jgetf90magazine9090cGDWeaponHud90Slot(l90slot)) / jr90d(jgetf90capacity9090cGDWeaponHud90Slot(l90slot))) END;
  END jif90N994284;
  PROCEDURE jif90N99499998(): INTEGER;
  BEGIN
    IF (this.f90selected = (l90i + 1)) THEN RETURN l90accent ELSE RETURN GDWeaponHud9090sget90DISABLED() END;
  END jif90N99499998;
  PROCEDURE jif90N9950990(): Object;
  BEGIN
    IF jgetf90locked9090cGDWeaponHud90Slot(jm90get9019090hI9090cArrayList(this.f90slots, l90i)) THEN RETURN jr90str("-") ELSE RETURN Integer9090s90toString9019090hI((l90i + 1)) END;
  END jif90N9950990;
  PROCEDURE jif90N995241(): INTEGER;
  BEGIN
    IF (this.f90selected = (l90i + 1)) THEN RETURN GDWeaponHud9090sget90PANEL() ELSE RETURN GDWeaponHud9090sget90TEXT() END;
  END jif90N995241;
BEGIN
        IF (this.f90selected = 0) THEN
            RETURN;
        END;
        IF jr90exc # NIL THEN RETURN END;
        l90slot := jm90get9019090hI9090cArrayList(this.f90slots, (this.f90selected - 1));
        IF jr90exc # NIL THEN RETURN END;
        l90color := jm90getColor9009090h9090cGraphics(l90graphics);
        IF jr90exc # NIL THEN RETURN END;
        l90accent := jif90N993601();
        IF jr90exc # NIL THEN RETURN END;
        GDSettingsDialog9090s90box9069090hOIIIII(l90graphics, l90x, l90y, this.f90width, this.f90height, GDWeaponHud9090sget90PANEL());
        IF jr90exc # NIL THEN RETURN END;
        l90label := jif90N993867();
        IF jr90exc # NIL THEN RETURN END;
        GDSettingsDialog9090s90text9059090hOTIII(l90graphics, jgetf90name9090cGDWeaponHud90Slot(l90slot), (l90x + 8), (l90y + jr90idiv(this.f90height, 6)), GDWeaponHud9090sget90TEXT());
        IF jr90exc # NIL THEN RETURN END;
        GDSettingsDialog9090s90text9059090hOTIII(l90graphics, l90label, (l90x + 8), (l90y + jr90idiv((this.f90height * 2), 5)), l90accent);
        IF jr90exc # NIL THEN RETURN END;
        l90fill := jif90N994236();
        IF jr90exc # NIL THEN RETURN END;
        jm90setColor9019090hI9090cGraphics(l90graphics, jr90borI((-16777216), l90accent));
        IF jr90exc # NIL THEN RETURN END;
        jm90fillRect9049090hIIII9090cGraphics(l90graphics, (l90x + 8), (l90y + jr90idiv((this.f90height * 11), 20)), jr90d2i(((jr90d(jr90d(((this.f90width - 16)))) * l90fill))), 4);
        IF jr90exc # NIL THEN RETURN END;
        l90i := 0;
        WHILE (l90i < jm90size9009090h9090cArrayList(this.f90slots)) DO
            IF jr90exc # NIL THEN RETURN END;
            l90at := (2 + (4 * l90i));
            IF jr90exc # NIL THEN RETURN END;
            l90left := (l90x + this.f90bounds.a[l90at]);
            IF jr90exc # NIL THEN RETURN END;
            l90top := (l90y + this.f90bounds.a[(l90at + 1)]);
            IF jr90exc # NIL THEN RETURN END;
            l90w := this.f90bounds.a[(l90at + 2)];
            IF jr90exc # NIL THEN RETURN END;
            l90h := this.f90bounds.a[(l90at + 3)];
            IF jr90exc # NIL THEN RETURN END;
            GDSettingsDialog9090s90box9069090hOIIIII(l90graphics, l90left, l90top, l90w, l90h, jif90N99499998());
            IF jr90exc # NIL THEN RETURN END;
            GDSettingsDialog9090s90text9059090hOTIII(l90graphics, jif90N9950990(), ((l90left + jr90idiv(l90w, 2)) - 4), (l90top + jr90idiv(l90h, 2)), jif90N995241());
            IF jr90exc # NIL THEN RETURN END;
            l90i := l90i + 1;
        END;
        IF jr90exc # NIL THEN RETURN END;
        jm90setColor9019090hI9090cGraphics(l90graphics, l90color);
        IF jr90exc # NIL THEN RETURN END;
END m90paint9049090pOIIJ90rV;

(*jclass GDWeaponHud_Slot extends Object*)
(*jouter GDWeaponHud_Slot GDWeaponHud static*)
TYPE
  GDWeaponHud90Slot* = POINTER TO GDWeaponHud90SlotDesc;
  GDWeaponHud90SlotDesc* = RECORD (ObjectDesc)
    f90name*: Object;
    f90magazine*: INTEGER;
    f90capacity*: INTEGER;
    f90reserve*: INTEGER;
    f90locked*: BOOLEAN;
  END;
VAR
  GDWeaponHud90Slot9090sinit: BOOLEAN;
PROCEDURE GDWeaponHud90Slot9090clinit*();
BEGIN
    IF GDWeaponHud90Slot9090sinit THEN RETURN END;
    GDWeaponHud90Slot9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GDWeaponHud90Slot9090clinit;
PROCEDURE GDWeaponHud90Slot9090initFields*(this: GDWeaponHud90Slot);
BEGIN
    this.f90name := jr90str("");
    IF jr90exc # NIL THEN RETURN END;
END GDWeaponHud90Slot9090initFields;
PROCEDURE GDWeaponHud90Slot9090init9009090p*(this: GDWeaponHud90Slot);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDWeaponHud90Slot9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
END GDWeaponHud90Slot9090init9009090p;
PROCEDURE GDWeaponHud90Slot9090new9009090p*(): Object;
  VAR this: GDWeaponHud90Slot;
BEGIN
    GDWeaponHud90Slot9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDWeaponHud90Slot9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDWeaponHud90Slot9090new9009090p;

