(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.canvas*)

(*jclass GDSettingsDialog extends Object*)
TYPE
  GDSettingsDialog* = POINTER TO GDSettingsDialogDesc;
  GDSettingsDialogDesc* = RECORD (ObjectDesc)
    f90pause*: BOOLEAN;
    f90freeze*: BOOLEAN;
    f90save*: BOOLEAN;
    f90closeOnEscape*: BOOLEAN;
    f90title*: Object;
    f90storage*: Object;
    f90resetLabel*: Object;
    f90bounds*: JIntArray;
    f90buttons*: JObjArray;
    f90rows*: Object;
    f90categories*: Object;
    f90page*: INTEGER;
    f90selection*: INTEGER;
    f90first*: INTEGER;
    f90previousScale*: LONGREAL;
    f90lastInput*: LONGINT;
    f90changed*: LONGINT;
    f90moved*: LONGINT;
    f90closed*: LONGINT;
    f90clicked*: Object;
  END;
VAR
  GDSettingsDialog9090sinit: BOOLEAN;
  GDSettingsDialog9090sv90EMPTY*: Object;
  GDSettingsDialog9090sv90SLIDER*: INTEGER;
  GDSettingsDialog9090sv90TOGGLE*: INTEGER;
  GDSettingsDialog9090sv90CHOICE*: INTEGER;
PROCEDURE GDSettingsDialog9090sget90EMPTY*(): Object; BEGIN GDSettingsDialog9090clinit(); RETURN GDSettingsDialog9090sv90EMPTY END GDSettingsDialog9090sget90EMPTY;
PROCEDURE GDSettingsDialog9090sset90EMPTY*(v: Object): Object; BEGIN GDSettingsDialog9090clinit(); GDSettingsDialog9090sv90EMPTY := v; RETURN v END GDSettingsDialog9090sset90EMPTY;
PROCEDURE GDSettingsDialog9090sget90SLIDER*(): INTEGER; BEGIN GDSettingsDialog9090clinit(); RETURN GDSettingsDialog9090sv90SLIDER END GDSettingsDialog9090sget90SLIDER;
PROCEDURE GDSettingsDialog9090sset90SLIDER*(v: INTEGER): INTEGER; BEGIN GDSettingsDialog9090clinit(); GDSettingsDialog9090sv90SLIDER := v; RETURN v END GDSettingsDialog9090sset90SLIDER;
PROCEDURE GDSettingsDialog9090sget90TOGGLE*(): INTEGER; BEGIN GDSettingsDialog9090clinit(); RETURN GDSettingsDialog9090sv90TOGGLE END GDSettingsDialog9090sget90TOGGLE;
PROCEDURE GDSettingsDialog9090sset90TOGGLE*(v: INTEGER): INTEGER; BEGIN GDSettingsDialog9090clinit(); GDSettingsDialog9090sv90TOGGLE := v; RETURN v END GDSettingsDialog9090sset90TOGGLE;
PROCEDURE GDSettingsDialog9090sget90CHOICE*(): INTEGER; BEGIN GDSettingsDialog9090clinit(); RETURN GDSettingsDialog9090sv90CHOICE END GDSettingsDialog9090sget90CHOICE;
PROCEDURE GDSettingsDialog9090sset90CHOICE*(v: INTEGER): INTEGER; BEGIN GDSettingsDialog9090clinit(); GDSettingsDialog9090sv90CHOICE := v; RETURN v END GDSettingsDialog9090sset90CHOICE;
PROCEDURE GDSettingsDialog9090clinit*();
BEGIN
    IF GDSettingsDialog9090sinit THEN RETURN END;
    GDSettingsDialog9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
    GDSettingsDialog9090sv90EMPTY := GDSettingsDialog9090new90999090hZZZZTTTAIAT(FALSE, FALSE, FALSE, FALSE, jr90str(""), jr90str(""), jr90str(""), jr90newIntArray(0), jr90newObjArray(0));
    IF jr90exc # NIL THEN RETURN END;
    GDSettingsDialog9090sv90SLIDER := 0;
    GDSettingsDialog9090sv90TOGGLE := 1;
    GDSettingsDialog9090sv90CHOICE := 2;
END GDSettingsDialog9090clinit;
PROCEDURE GDSettingsDialog9090initFields*(this: GDSettingsDialog);
BEGIN
    this.f90rows := ArrayList9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90categories := ArrayList9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90previousScale := 1.0D0;
    this.f90lastInput := (-1);
    IF jr90exc # NIL THEN RETURN END;
    this.f90changed := (-1);
    IF jr90exc # NIL THEN RETURN END;
    this.f90moved := (-1);
    IF jr90exc # NIL THEN RETURN END;
    this.f90closed := (-1);
    IF jr90exc # NIL THEN RETURN END;
    this.f90clicked := jr90str("");
    IF jr90exc # NIL THEN RETURN END;
END GDSettingsDialog9090initFields;
PROCEDURE GDSettingsDialog9090init90999090pZZZZTTTAIAT*(this: GDSettingsDialog; l90pause: BOOLEAN; l90freeze: BOOLEAN; l90save: BOOLEAN; l90closeOnEscape: BOOLEAN; l90title: Object; l90storage: Object; l90resetLabel: Object; l90bounds: JIntArray; l90buttons: JObjArray);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDSettingsDialog9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
        this.f90pause := l90pause;
        this.f90freeze := l90freeze;
        this.f90save := l90save;
        this.f90closeOnEscape := l90closeOnEscape;
        this.f90title := l90title;
        this.f90storage := l90storage;
        this.f90resetLabel := l90resetLabel;
        this.f90bounds := l90bounds;
        this.f90buttons := l90buttons;
END GDSettingsDialog9090init90999090pZZZZTTTAIAT;
PROCEDURE GDSettingsDialog9090new90999090pZZZZTTTAIAT*(l90pause: BOOLEAN; l90freeze: BOOLEAN; l90save: BOOLEAN; l90closeOnEscape: BOOLEAN; l90title: Object; l90storage: Object; l90resetLabel: Object; l90bounds: JIntArray; l90buttons: JObjArray): Object;
  VAR this: GDSettingsDialog;
BEGIN
    GDSettingsDialog9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDSettingsDialog9090init90999090pZZZZTTTAIAT(this, l90pause, l90freeze, l90save, l90closeOnEscape, l90title, l90storage, l90resetLabel, l90bounds, l90buttons);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDSettingsDialog9090new90999090pZZZZTTTAIAT;
(*jparams GDSettingsDialog__m_add_4__pOOTT_rV GDInstructionState,GDSettingsDialog_Item,String,String*)
PROCEDURE (VAR this: GDSettingsDialogDesc) m90add9049090pOOTT90rV*(l90state: Object; l90item: Object; l90caption: Object; l90category: Object);
  VAR
    l90row: Object;
    l90shared: Object;
    jfi90N99999952: INTEGER;
    jfit90N99999952: Object;
BEGIN
        jfit90N99999952 := jm90iterator9009090h(this.f90rows);
        IF jr90exc # NIL THEN RETURN END;
        jfi90N99999952 := 0;
        LOOP
            IF ~jm90hasNext9009090h9090cIterator(jfit90N99999952) THEN EXIT END;
            IF jr90exc # NIL THEN RETURN END;
            l90row := jm90next9009090h9090cIterator(jfit90N99999952);
            IF jr90exc # NIL THEN RETURN END;
            IF jm90equals9019090hT9090cString(jgetf90id9090cGDSettingsDialog90Item(jgetf90item9090cRow(l90row)), jgetf90id9090cGDSettingsDialog90Item(l90item)) THEN
                RETURN;
            END;
            IF jr90exc # NIL THEN RETURN END;
        END;
        l90shared := jm90register9039090hOOO9090cValues(jgetf90dialogs9090cGDInstructionState(l90state), l90state, this.jself, l90item);
        IF jr90exc # NIL THEN RETURN END;
        jm90add9019090hO9090cArrayList(this.f90rows, Row9090new9039090hOTT(l90shared, l90caption, l90category));
        IF jr90exc # NIL THEN RETURN END;
        IF (~jm90contains9019090hT9090cArrayList(this.f90categories, l90category)) THEN
            jm90add9019090hT9090cArrayList(this.f90categories, l90category);
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90add9049090pOOTT90rV;
(*jparams GDSettingsDialog__m_slider_9__pOTTDDDDTT_rV GDInstructionState,String,String,_,_,_,_,String,String*)
PROCEDURE (VAR this: GDSettingsDialogDesc) m90slider90999090pOTTDDDDTT90rV*(l90state: Object; l90id: Object; l90label: Object; l90low: LONGREAL; l90high: LONGREAL; l90initial: LONGREAL; l90step: LONGREAL; l90suffix: Object; l90group: Object);
BEGIN
        GDSettingsDialog9090u90add9049090hOOTT(this.jself, l90state, GDSettingsDialog90Item9090new9089090hITDDDDATT(GDSettingsDialog9090sget90SLIDER(), l90id, l90low, l90high, l90step, l90initial, jr90newObjArray(0), l90suffix), l90label, l90group);
        IF jr90exc # NIL THEN RETURN END;
END m90slider90999090pOTTDDDDTT90rV;
(*jparams GDSettingsDialog__m_toggle_5__pOTTZT_rV GDInstructionState,String,String,_,String*)
PROCEDURE (VAR this: GDSettingsDialogDesc) m90toggle9059090pOTTZT90rV*(l90state: Object; l90id: Object; l90label: Object; l90on: BOOLEAN; l90group: Object);
  PROCEDURE jif90N100877(): INTEGER;
  BEGIN
    IF l90on THEN RETURN 1 ELSE RETURN 0 END;
  END jif90N100877;
BEGIN
        GDSettingsDialog9090u90add9049090hOOTT(this.jself, l90state, GDSettingsDialog90Item9090new9089090hITIIIIATT(GDSettingsDialog9090sget90TOGGLE(), l90id, 0, 1, 1, jif90N100877(), jr90newObjArray(0), jr90str("")), l90label, l90group);
        IF jr90exc # NIL THEN RETURN END;
END m90toggle9059090pOTTZT90rV;
(*jparams GDSettingsDialog__m_choice_6__pOTTTIT_rV GDInstructionState,String,String,String,_,String*)
PROCEDURE (VAR this: GDSettingsDialogDesc) m90choice9069090pOTTTIT90rV*(l90state: Object; l90id: Object; l90label: Object; l90values: Object; l90initial90j1: INTEGER; l90group: Object);
  VAR
    l90options: JObjArray;
BEGIN
        l90options := jr90toObjArray(jm90split9019090hT9090cString(l90values, jr90str(",")));
        IF jr90exc # NIL THEN RETURN END;
        GDSettingsDialog9090u90add9049090hOOTT(this.jself, l90state, GDSettingsDialog90Item9090new9089090hITIIIIATT(GDSettingsDialog9090sget90CHOICE(), l90id, 0, (jr90alen(l90options) - 1), 1, l90initial90j1, l90options, jr90str("")), l90label, l90group);
        IF jr90exc # NIL THEN RETURN END;
END m90choice9069090pOTTTIT90rV;
(*jparams GDSettingsDialog__m_describe_2__pTT_rV String,String*)
PROCEDURE (VAR this: GDSettingsDialogDesc) m90describe9029090pTT90rV*(l90id: Object; l90text: Object);
  VAR
    l90row: Object;
    jfi90N101461: INTEGER;
    jfit90N101461: Object;
BEGIN
        jfit90N101461 := jm90iterator9009090h(this.f90rows);
        IF jr90exc # NIL THEN RETURN END;
        jfi90N101461 := 0;
        LOOP
            IF ~jm90hasNext9009090h9090cIterator(jfit90N101461) THEN EXIT END;
            IF jr90exc # NIL THEN RETURN END;
            l90row := jm90next9009090h9090cIterator(jfit90N101461);
            IF jr90exc # NIL THEN RETURN END;
            IF jm90equals9019090hT9090cString(jgetf90id9090cGDSettingsDialog90Item(jgetf90item9090cRow(l90row)), l90id) THEN
                jr90setget(jgetf90description9090cRow(l90row), l90text);
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
        END;
END m90describe9029090pTT90rV;
(*jparams GDSettingsDialog__m_reset_1__pO_rV GDGameLayer*)
PROCEDURE (VAR this: GDSettingsDialogDesc) m90reset9019090pO90rV*(l90layer: Object);
BEGIN
        jm90clear9009090h9090cArrayList(this.f90rows);
        IF jr90exc # NIL THEN RETURN END;
        jm90clear9009090h9090cArrayList(this.f90categories);
        IF jr90exc # NIL THEN RETURN END;
        this.f90lastInput := (-1);
        IF jr90exc # NIL THEN RETURN END;
        this.f90closed := (-1);
        IF jr90exc # NIL THEN RETURN END;
        this.f90moved := (-1);
        IF jr90exc # NIL THEN RETURN END;
        this.f90changed := (-1);
        IF jr90exc # NIL THEN RETURN END;
        this.f90clicked := jr90str("");
        IF jr90exc # NIL THEN RETURN END;
        jm90setVisible9019090hZ9090cGDGameLayer(l90layer, FALSE);
        IF jr90exc # NIL THEN RETURN END;
END m90reset9019090pO90rV;
(*jparams GDSettingsDialog__m_open_2__pOO_rV GDInstructionState,GDGameLayer*)
PROCEDURE (VAR this: GDSettingsDialogDesc) m90open9029090pOO90rV*(l90state: Object; l90layer: Object);
BEGIN
        IF ((~jm90isVisible9009090h9090cGDGameLayer(l90layer)) & this.f90freeze) THEN
            this.f90previousScale := jgetf90timeScale9090cGDInstructionState(l90state);
            IF jr90exc # NIL THEN RETURN END;
            jr90setget(jgetf90timeScale9090cGDInstructionState(l90state), 0.0D0);
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        IF (~this.f90pause) THEN
            jr90setget(jgetf90active9090cValues(jgetf90dialogs9090cGDInstructionState(l90state)), this.f90storage);
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        this.f90page := 0;
        this.f90selection := 0;
        this.f90first := 0;
        this.f90lastInput := jm90frameIndex9009090h9090cGDInstructionState(l90state);
        IF jr90exc # NIL THEN RETURN END;
        this.f90closed := (-1);
        IF jr90exc # NIL THEN RETURN END;
        this.f90clicked := jr90str("");
        IF jr90exc # NIL THEN RETURN END;
        jm90setVisible9019090hZ9090cGDGameLayer(l90layer, TRUE);
        IF jr90exc # NIL THEN RETURN END;
END m90open9029090pOO90rV;
(*jparams GDSettingsDialog__m_close_2__pOO_rV GDInstructionState,GDGameLayer*)
PROCEDURE (VAR this: GDSettingsDialogDesc) m90close9029090pOO90rV*(l90state: Object; l90layer: Object);
BEGIN
        IF this.f90freeze THEN
            jr90setget(jgetf90timeScale9090cGDInstructionState(l90state), this.f90previousScale);
            IF jr90exc # NIL THEN RETURN END;
        END;
        this.f90closed := jm90frameIndex9009090h9090cGDInstructionState(l90state);
        IF jr90exc # NIL THEN RETURN END;
        jm90setVisible9019090hZ9090cGDGameLayer(l90layer, FALSE);
        IF jr90exc # NIL THEN RETURN END;
END m90close9029090pOO90rV;
PROCEDURE (VAR this: GDSettingsDialogDesc) m90page9009090p90rI*(): INTEGER;
BEGIN
        RETURN this.f90page;
    RETURN 0;
END m90page9009090p90rI;
PROCEDURE (VAR this: GDSettingsDialogDesc) m90rowCount9009090p90rI*(): INTEGER;
BEGIN
        RETURN jm90size9009090h9090cArrayList(this.f90rows);
    RETURN 0;
END m90rowCount9009090p90rI;
PROCEDURE (VAR this: GDSettingsDialogDesc) m90wasClosed9019090pJ90rZ*(l90frame: LONGINT): BOOLEAN;
BEGIN
        RETURN (this.f90closed = l90frame);
    RETURN FALSE;
END m90wasClosed9019090pJ90rZ;
PROCEDURE (VAR this: GDSettingsDialogDesc) m90moved9019090pJ90rZ*(l90frame: LONGINT): BOOLEAN;
BEGIN
        RETURN (this.f90moved = l90frame);
    RETURN FALSE;
END m90moved9019090pJ90rZ;
PROCEDURE (VAR this: GDSettingsDialogDesc) m90changed9019090pJ90rZ*(l90frame: LONGINT): BOOLEAN;
BEGIN
        RETURN (this.f90changed = l90frame);
    RETURN FALSE;
END m90changed9019090pJ90rZ;
(*jparams GDSettingsDialog__m_clicked_1__pT_rZ String*)
PROCEDURE (VAR this: GDSettingsDialogDesc) m90clicked9019090pT90rZ*(l90name: Object): BOOLEAN;
BEGIN
        RETURN ((~jm90isEmpty9009090h9090cString(l90name)) & jm90equalsIgnoreCase9019090hT9090cString(this.f90clicked, l90name));
    RETURN FALSE;
END m90clicked9019090pT90rZ;
PROCEDURE (VAR this: GDSettingsDialogDesc) m90count9009090p90rI*(): INTEGER;
  VAR
    l90count: INTEGER;
    l90category: Object;
    l90row: Object;
    jfi90N103183: INTEGER;
    jfit90N103183: Object;
BEGIN
        IF this.f90pause THEN
            RETURN jr90alen(this.f90buttons);
        END;
        IF jm90isEmpty9009090h9090cArrayList(this.f90categories) THEN
            RETURN 0;
        END;
        IF jr90exc # NIL THEN RETURN 0 END;
        l90count := 0;
        l90category := jm90get9019090hI9090cArrayList(this.f90categories, this.f90page);
        IF jr90exc # NIL THEN RETURN 0 END;
        jfit90N103183 := jm90iterator9009090h(this.f90rows);
        IF jr90exc # NIL THEN RETURN 0 END;
        jfi90N103183 := 0;
        LOOP
            IF ~jm90hasNext9009090h9090cIterator(jfit90N103183) THEN EXIT END;
            IF jr90exc # NIL THEN RETURN 0 END;
            l90row := jm90next9009090h9090cIterator(jfit90N103183);
            IF jr90exc # NIL THEN RETURN 0 END;
            IF jm90equals9019090hT9090cString(jgetf90category9090cRow(l90row), l90category) THEN
                l90count := l90count + 1;
            END;
            IF jr90exc # NIL THEN RETURN 0 END;
        END;
        RETURN l90count;
    RETURN 0;
END m90count9009090p90rI;
PROCEDURE (VAR this: GDSettingsDialogDesc) m90row9019090pI90rO*(l90index: INTEGER): Object;
  VAR
    l90category: Object;
    l90current: INTEGER;
    l90row: Object;
    jfi90N103430: INTEGER;
    jfit90N103430: Object;
BEGIN
        l90category := jm90get9019090hI9090cArrayList(this.f90categories, this.f90page);
        IF jr90exc # NIL THEN RETURN NIL END;
        l90current := 0;
        jfit90N103430 := jm90iterator9009090h(this.f90rows);
        IF jr90exc # NIL THEN RETURN NIL END;
        jfi90N103430 := 0;
        LOOP
            IF ~jm90hasNext9009090h9090cIterator(jfit90N103430) THEN EXIT END;
            IF jr90exc # NIL THEN RETURN NIL END;
            l90row := jm90next9009090h9090cIterator(jfit90N103430);
            IF jr90exc # NIL THEN RETURN NIL END;
            IF (jm90equals9019090hT9090cString(jgetf90category9090cRow(l90row), l90category) & (jr90postincI(l90current) = l90index)) THEN
                RETURN l90row;
            END;
            IF jr90exc # NIL THEN RETURN NIL END;
        END;
        jr90throw(IndexOutOfBoundsException9090new9019090hT(jr90concat(jr90str("Settings row "), jr90strI(l90index))));
        IF jr90exc # NIL THEN RETURN NIL END;
    RETURN NIL;
END m90row9019090pI90rO;
PROCEDURE (VAR this: GDSettingsDialogDesc) m90capacity9009090p90rI*(): INTEGER;
BEGIN
        IF this.f90pause THEN
            RETURN jr90alen(this.f90buttons);
        END;
        RETURN Math9090s90max9029090hII(1, jr90idiv(((this.f90bounds.a[22] + this.f90bounds.a[2])), ((this.f90bounds.a[6] + this.f90bounds.a[2]))));
    RETURN 0;
END m90capacity9009090p90rI;
PROCEDURE (VAR this: GDSettingsDialogDesc) m90top9019090pI90rI*(l90index: INTEGER): INTEGER;
BEGIN
        RETURN (this.f90bounds.a[4] + (((l90index - this.f90first)) * ((this.f90bounds.a[6] + this.f90bounds.a[2]))));
    RETURN 0;
END m90top9019090pI90rI;
PROCEDURE GDSettingsDialog9090s90contains9049090pAIIII*(l90bounds: JIntArray; l90offset: INTEGER; l90x: INTEGER; l90y: INTEGER): BOOLEAN;
BEGIN
    GDSettingsDialog9090clinit();
    IF jr90exc # NIL THEN RETURN FALSE END;
        RETURN ((((l90x >= l90bounds.a[l90offset]) & (l90y >= l90bounds.a[(l90offset + 1)])) & (l90x < (l90bounds.a[l90offset] + l90bounds.a[(l90offset + 2)]))) & (l90y < (l90bounds.a[(l90offset + 1)] + l90bounds.a[(l90offset + 3)])));
    RETURN FALSE;
END GDSettingsDialog9090s90contains9049090pAIIII;
(*jparams GDSettingsDialog__m_adjust_3__pOOD_rV GDInstructionState,GDSettingsDialog_Item,_*)
PROCEDURE (VAR this: GDSettingsDialogDesc) m90adjust9039090pOOD90rV*(l90state: Object; l90item: Object; l90desired: LONGREAL);
  VAR
    l90previous: LONGREAL;
BEGIN
        l90previous := jgetf90value9090cGDSettingsDialog90Item(l90item);
        IF jr90exc # NIL THEN RETURN END;
        jm90assign9019090hD9090cGDSettingsDialog90Item(l90item, l90desired);
        IF jr90exc # NIL THEN RETURN END;
        IF (l90previous # jgetf90value9090cGDSettingsDialog90Item(l90item)) THEN
            this.f90changed := jm90frameIndex9009090h9090cGDInstructionState(l90state);
            IF jr90exc # NIL THEN RETURN END;
            jm90write9039090hOOO9090cValues(jgetf90dialogs9090cGDInstructionState(l90state), l90state, this.jself, l90item);
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90adjust9039090pOOD90rV;
(*jparams GDSettingsDialog__m_select_2__pOI_rV GDInstructionState,_*)
PROCEDURE (VAR this: GDSettingsDialogDesc) m90select9029090pOI90rV*(l90state: Object; l90index: INTEGER);
BEGIN
        IF (this.f90selection # l90index) THEN
            this.f90moved := jm90frameIndex9009090h9090cGDInstructionState(l90state);
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        this.f90selection := l90index;
        this.f90first := Math9090s90max9029090hII(0, Math9090s90min9029090hII(this.f90first, l90index));
        IF jr90exc # NIL THEN RETURN END;
        IF (l90index >= (this.f90first + GDSettingsDialog9090u90capacity9009090h(this.jself))) THEN
            this.f90first := ((l90index - GDSettingsDialog9090u90capacity9009090h(this.jself)) + 1);
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90select9029090pOI90rV;
(*jparams GDSettingsDialog__m_input_2__pOO_rV GDInstructionState,GDGameLayer*)
PROCEDURE (VAR this: GDSettingsDialogDesc) m90input9029090pOO90rV*(l90state: Object; l90layer: Object);
  VAR
    l90frame: LONGINT;
    l90px: INTEGER;
    l90py: INTEGER;
    l90row: Object;
    l90requested90j1: INTEGER;
    l90count: INTEGER;
    l90left: INTEGER;
    l90width: INTEGER;
    l90hit: BOOLEAN;
    l90i: INTEGER;
    l90confirm: BOOLEAN;
    l90previous90j1: BOOLEAN;
    l90next: BOOLEAN;
    l90item: Object;
    l90sliderLeft: INTEGER;
    l90fraction: LONGREAL;
    l90step90j1: INTEGER;
    l90size: INTEGER;
    jfi90N105581: INTEGER;
    jfit90N105581: Object;
  PROCEDURE ^ jif90N10769999(): LONGREAL;
  PROCEDURE ^ jif90N1081199(): INTEGER;
  PROCEDURE ^ jif90N108448(): INTEGER;
  PROCEDURE jif90N10769999(): LONGREAL;
  BEGIN
    IF l90previous90j1 THEN RETURN (-jgetf90step9090cGDSettingsDialog90Item(l90item)) ELSE RETURN jgetf90step9090cGDSettingsDialog90Item(l90item) END;
  END jif90N10769999;
  PROCEDURE jif90N1081199(): INTEGER;
  BEGIN
    IF (l90previous90j1 OR (l90hit & (l90px < (l90left + jr90idiv((l90width * 3), 5))))) THEN RETURN (-1) ELSE RETURN 1 END;
  END jif90N1081199;
  PROCEDURE jif90N108448(): INTEGER;
  BEGIN
    IF (jgetf90value9090cGDSettingsDialog90Item(l90item) >= 0.5D0) THEN RETURN 0 ELSE RETURN 1 END;
  END jif90N108448;
BEGIN
        l90frame := jm90frameIndex9009090h9090cGDInstructionState(l90state);
        IF jr90exc # NIL THEN RETURN END;
        IF (this.f90lastInput = l90frame) THEN
            RETURN;
        END;
        IF jr90exc # NIL THEN RETURN END;
        this.f90lastInput := l90frame;
        this.f90clicked := jr90str("");
        IF jr90exc # NIL THEN RETURN END;
        IF (~jm90isVisible9009090h9090cGDGameLayer(l90layer)) THEN
            RETURN;
        END;
        IF jr90exc # NIL THEN RETURN END;
        l90px := jm90dialogCoordinate9029090hOZ9090cGDInstructionState(l90state, l90layer, TRUE);
        IF jr90exc # NIL THEN RETURN END;
        l90py := jm90dialogCoordinate9029090hOZ9090cGDInstructionState(l90state, l90layer, FALSE);
        IF jr90exc # NIL THEN RETURN END;
        IF (((this.f90closeOnEscape & jm90justPressed9019090hT9090cGDInstructionState(l90state, jr90str("Escape")))) OR (((~this.f90pause) & GDSettingsDialog9090s90contains9049090hAIIII(this.f90bounds, 11, l90px, l90py)))) THEN
            GDSettingsDialog9090u90close9029090hOO(this.jself, l90state, l90layer);
            IF jr90exc # NIL THEN RETURN END;
            RETURN;
        END;
        IF jr90exc # NIL THEN RETURN END;
        IF (~this.f90pause) THEN
            IF GDSettingsDialog9090s90contains9049090hAIIII(this.f90bounds, 15, l90px, l90py) THEN
                jfit90N105581 := jm90iterator9009090h(this.f90rows);
                IF jr90exc # NIL THEN RETURN END;
                jfi90N105581 := 0;
                LOOP
                    IF ~jm90hasNext9009090h9090cIterator(jfit90N105581) THEN EXIT END;
                    IF jr90exc # NIL THEN RETURN END;
                    l90row := jm90next9009090h9090cIterator(jfit90N105581);
                    IF jr90exc # NIL THEN RETURN END;
                    GDSettingsDialog9090u90adjust9039090hOOD(this.jself, l90state, jgetf90item9090cRow(l90row), jgetf90initial9090cGDSettingsDialog90Item(jgetf90item9090cRow(l90row)));
                    IF jr90exc # NIL THEN RETURN END;
                END;
                RETURN;
            END;
            IF jr90exc # NIL THEN RETURN END;
            IF ((((jm90size9009090h9090cArrayList(this.f90categories) > 1) & (l90py >= this.f90bounds.a[8])) & (l90py < (this.f90bounds.a[8] + this.f90bounds.a[10]))) & (l90px >= this.f90bounds.a[7])) THEN
                l90requested90j1 := jr90idiv(((l90px - this.f90bounds.a[7])), ((this.f90bounds.a[9] + this.f90bounds.a[2])));
                IF jr90exc # NIL THEN RETURN END;
                IF ((l90requested90j1 < jm90size9009090h9090cArrayList(this.f90categories)) & (l90requested90j1 # this.f90page)) THEN
                    this.f90page := l90requested90j1;
                    this.f90first := 0;
                    this.f90selection := 0;
                    this.f90moved := l90frame;
                END;
                IF jr90exc # NIL THEN RETURN END;
                RETURN;
            END;
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        l90count := GDSettingsDialog9090u90count9009090h(this.jself);
        IF jr90exc # NIL THEN RETURN END;
        IF (l90count = 0) THEN
            RETURN;
        END;
        IF jr90exc # NIL THEN RETURN END;
        IF (jm90justPressed9019090hT9090cGDInstructionState(l90state, jr90str("Up")) OR jm90justPressed9019090hT9090cGDInstructionState(l90state, jr90str("w"))) THEN
            GDSettingsDialog9090u90select9029090hOI(this.jself, l90state, jr90irem((((this.f90selection + l90count) - 1)), l90count));
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        IF (jm90justPressed9019090hT9090cGDInstructionState(l90state, jr90str("Down")) OR jm90justPressed9019090hT9090cGDInstructionState(l90state, jr90str("s"))) THEN
            GDSettingsDialog9090u90select9029090hOI(this.jself, l90state, jr90irem(((this.f90selection + 1)), l90count));
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        l90left := this.f90bounds.a[3];
        l90width := this.f90bounds.a[5];
        l90hit := FALSE;
        IF ((l90px >= l90left) & (l90px < (l90left + l90width))) THEN
            l90i := this.f90first;
            LOOP
                IF ~((l90i < Math9090s90min9029090hII(l90count, (this.f90first + GDSettingsDialog9090u90capacity9009090h(this.jself))))) THEN EXIT END;
                IF jr90exc # NIL THEN RETURN END;
                IF ((l90py >= GDSettingsDialog9090u90top9019090hI(this.jself, l90i)) & (l90py < (GDSettingsDialog9090u90top9019090hI(this.jself, l90i) + this.f90bounds.a[6]))) THEN
                    GDSettingsDialog9090u90select9029090hOI(this.jself, l90state, l90i);
                    IF jr90exc # NIL THEN RETURN END;
                    l90hit := TRUE;
                    EXIT;
                END;
                IF jr90exc # NIL THEN RETURN END;
                l90i := l90i + 1;
            END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        l90confirm := (jm90justPressed9019090hT9090cGDInstructionState(l90state, jr90str("Return")) OR jm90justPressed9019090hT9090cGDInstructionState(l90state, jr90str("Space")));
        IF jr90exc # NIL THEN RETURN END;
        IF this.f90pause THEN
            IF (l90hit OR l90confirm) THEN
                this.f90clicked := this.f90buttons.a[this.f90selection];
                GDSettingsDialog9090u90close9029090hOO(this.jself, l90state, l90layer);
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            RETURN;
        END;
        l90previous90j1 := (jm90justPressed9019090hT9090cGDInstructionState(l90state, jr90str("Left")) OR jm90justPressed9019090hT9090cGDInstructionState(l90state, jr90str("a")));
        IF jr90exc # NIL THEN RETURN END;
        l90next := (jm90justPressed9019090hT9090cGDInstructionState(l90state, jr90str("Right")) OR jm90justPressed9019090hT9090cGDInstructionState(l90state, jr90str("d")));
        IF jr90exc # NIL THEN RETURN END;
        IF ((((~l90hit) & (~l90previous90j1)) & (~l90next)) & (~l90confirm)) THEN
            RETURN;
        END;
        IF jr90exc # NIL THEN RETURN END;
        l90item := jgetf90item9090cRow(GDSettingsDialog9090u90row9019090hI(this.jself, this.f90selection));
        IF jr90exc # NIL THEN RETURN END;
        IF (jgetf90kind9090cGDSettingsDialog90Item(l90item) = GDSettingsDialog9090sget90TOGGLE()) THEN
            GDSettingsDialog9090u90adjust9039090hOOI(this.jself, l90state, l90item, jif90N108448());
            IF jr90exc # NIL THEN RETURN END;
        ELSIF (jgetf90kind9090cGDSettingsDialog90Item(l90item) = GDSettingsDialog9090sget90CHOICE()) THEN
            l90step90j1 := jif90N1081199();
            IF jr90exc # NIL THEN RETURN END;
            l90size := jr90alen(jgetf90choices9090cGDSettingsDialog90Item(l90item));
            IF jr90exc # NIL THEN RETURN END;
            IF (l90size > 0) THEN
                GDSettingsDialog9090u90adjust9039090hOOI(this.jself, l90state, l90item, jr90irem((((jr90d2i(jgetf90value9090cGDSettingsDialog90Item(l90item)) + l90size) + l90step90j1)), l90size));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
        ELSIF l90hit THEN
            l90sliderLeft := (l90left + jr90idiv(l90width, 2));
            IF jr90exc # NIL THEN RETURN END;
            l90fraction := (jr90d(jr90d(((l90px - l90sliderLeft)))) / jr90d(Math9090s90max9029090hII(1, (jr90idiv(l90width, 2) - 100))));
            IF jr90exc # NIL THEN RETURN END;
            GDSettingsDialog9090u90adjust9039090hOOD(this.jself, l90state, l90item, (jgetf90low9090cGDSettingsDialog90Item(l90item) + (((jgetf90high9090cGDSettingsDialog90Item(l90item) - jgetf90low9090cGDSettingsDialog90Item(l90item))) * Math9090s90max9029090hID(0, Math9090s90min9029090hID(1, l90fraction)))));
            IF jr90exc # NIL THEN RETURN END;
        ELSIF (~l90confirm) THEN
            GDSettingsDialog9090u90adjust9039090hOOD(this.jself, l90state, l90item, (jgetf90value9090cGDSettingsDialog90Item(l90item) + (jif90N10769999())));
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90input9029090pOO90rV;
(*jparams GDSettingsDialog__s_box_6__pOIIIII Graphics,_,_,_,_,_*)
PROCEDURE GDSettingsDialog9090s90box9069090pOIIIII*(l90g: Object; l90left: INTEGER; l90top: INTEGER; l90w: INTEGER; l90h: INTEGER; l90color: INTEGER);
BEGIN
    GDSettingsDialog9090clinit();
    IF jr90exc # NIL THEN RETURN END;
        IF ((l90w <= 0) OR (l90h <= 0)) THEN
            RETURN;
        END;
        IF jr90exc # NIL THEN RETURN END;
        jm90setColor9019090hI9090cGraphics(l90g, jr90borI((-16777216), l90color));
        IF jr90exc # NIL THEN RETURN END;
        IF ((l90w < 12) OR (l90h < 12)) THEN
            jm90fillRect9049090hIIII9090cGraphics(l90g, l90left, l90top, l90w, l90h);
            IF jr90exc # NIL THEN RETURN END;
            RETURN;
        END;
        IF jr90exc # NIL THEN RETURN END;
        jm90fillRect9049090hIIII9090cGraphics(l90g, l90left, (l90top + 4), l90w, (l90h - 8));
        IF jr90exc # NIL THEN RETURN END;
        jm90fillRect9049090hIIII9090cGraphics(l90g, (l90left + 1), (l90top + 2), (l90w - 2), 2);
        IF jr90exc # NIL THEN RETURN END;
        jm90fillRect9049090hIIII9090cGraphics(l90g, (l90left + 1), ((l90top + l90h) - 4), (l90w - 2), 2);
        IF jr90exc # NIL THEN RETURN END;
        jm90fillRect9049090hIIII9090cGraphics(l90g, (l90left + 2), (l90top + 1), (l90w - 4), 1);
        IF jr90exc # NIL THEN RETURN END;
        jm90fillRect9049090hIIII9090cGraphics(l90g, (l90left + 2), ((l90top + l90h) - 2), (l90w - 4), 1);
        IF jr90exc # NIL THEN RETURN END;
        jm90fillRect9049090hIIII9090cGraphics(l90g, (l90left + 4), l90top, (l90w - 8), 1);
        IF jr90exc # NIL THEN RETURN END;
        jm90fillRect9049090hIIII9090cGraphics(l90g, (l90left + 4), ((l90top + l90h) - 1), (l90w - 8), 1);
        IF jr90exc # NIL THEN RETURN END;
END GDSettingsDialog9090s90box9069090pOIIIII;
(*jparams GDSettingsDialog__s_text_5__pOTIII Graphics,String,_,_,_*)
PROCEDURE GDSettingsDialog9090s90text9059090pOTIII*(l90g: Object; l90label: Object; l90left: INTEGER; l90middle: INTEGER; l90color: INTEGER);
BEGIN
    GDSettingsDialog9090clinit();
    IF jr90exc # NIL THEN RETURN END;
        jm90setColor9019090hI9090cGraphics(l90g, jr90borI((-16777216), l90color));
        IF jr90exc # NIL THEN RETURN END;
        jm90drawString9049090hTIII9090cGraphics(l90g, l90label, l90left, (l90middle - jr90idiv(jm90getHeight9009090h9090cFont(jm90getFont9009090h9090cGraphics(l90g)), 2)), jr90borI(Graphics9090sget90TOP(), Graphics9090sget90LEFT()));
        IF jr90exc # NIL THEN RETURN END;
END GDSettingsDialog9090s90text9059090pOTIII;
(*jparams GDSettingsDialog__s_center_4__pOTII Graphics,String,_,_*)
PROCEDURE GDSettingsDialog9090s90center9049090pOTII*(l90g: Object; l90label: Object; l90x: INTEGER; l90middle: INTEGER);
BEGIN
    GDSettingsDialog9090clinit();
    IF jr90exc # NIL THEN RETURN END;
        GDSettingsDialog9090s90text9059090hOTIII(l90g, l90label, (l90x - jr90idiv(jm90stringWidth9019090hT9090cFont(jm90getFont9009090h9090cGraphics(l90g), l90label), 2)), l90middle, 16777215);
        IF jr90exc # NIL THEN RETURN END;
END GDSettingsDialog9090s90center9049090pOTII;
(*jparams GDSettingsDialog__m_paint_3__pOII_rV Graphics,_,_*)
PROCEDURE (VAR this: GDSettingsDialogDesc) m90paint9039090pOII90rV*(l90graphics: Object; l90x: INTEGER; l90y: INTEGER);
  VAR
    l90original: Object;
    l90color: INTEGER;
    l90width: INTEGER;
    l90height: INTEGER;
    l90accent: INTEGER;
    l90left: INTEGER;
    l90i: INTEGER;
    l90w: INTEGER;
    l90h: INTEGER;
    l90top: INTEGER;
    l90middle: INTEGER;
    l90row: Object;
    l90item: Object;
    l90track: INTEGER;
    l90range: INTEGER;
    l90fill: INTEGER;
    jres90N110275: Object;
    jexc90N110275: Object;
    jtbrk90N110275: BOOLEAN;
    jtcont90N110275: BOOLEAN;
  PROCEDURE ^ jif90N110240(): INTEGER;
  PROCEDURE ^ jif90N111303(): INTEGER;
  PROCEDURE ^ jif90N112716(): INTEGER;
  PROCEDURE ^ jif90N113260(): INTEGER;
  PROCEDURE ^ jtry90N110275();
  PROCEDURE jif90N110240(): INTEGER;
  BEGIN
    IF this.f90pause THEN RETURN 10049978 ELSE RETURN 3239599 END;
  END jif90N110240;
  PROCEDURE jif90N111303(): INTEGER;
  BEGIN
    IF (l90i = this.f90page) THEN RETURN l90accent ELSE RETURN 3295075 END;
  END jif90N111303;
  PROCEDURE jif90N112716(): INTEGER;
  BEGIN
    IF (l90i = this.f90selection) THEN RETURN l90accent ELSE RETURN 2769246 END;
  END jif90N112716;
  PROCEDURE jif90N113260(): INTEGER;
  BEGIN
    IF (jgetf90value9090cGDSettingsDialog90Item(l90item) >= 0.5D0) THEN RETURN 2521432 ELSE RETURN 5464185 END;
  END jif90N113260;
  PROCEDURE jtry90N110275();
  BEGIN
            GDSettingsDialog9090s90box9069090hOIIIII(l90graphics, (l90x + 16), (l90y + 16), (l90width - 32), (l90height - 32), 1517120);
            IF jr90exc # NIL THEN RETURN END;
            jm90setFont9019090hO9090cGraphics(l90graphics, Font9090s90getFont9039090hIII(Font9090sget90FACE90SYSTEM(), Font9090sget90STYLE90BOLD(), 30));
            IF jr90exc # NIL THEN RETURN END;
            GDSettingsDialog9090s90center9049090hOTII(l90graphics, this.f90title, (l90x + jr90idiv(l90width, 2)), (l90y + 58));
            IF jr90exc # NIL THEN RETURN END;
            jm90setFont9019090hO9090cGraphics(l90graphics, Font9090s90getFont9039090hIII(Font9090sget90FACE90SYSTEM(), Font9090sget90STYLE90BOLD(), 22));
            IF jr90exc # NIL THEN RETURN END;
            IF (~this.f90pause) THEN
                GDSettingsDialog9090s90box9069090hOIIIII(l90graphics, (l90x + this.f90bounds.a[11]), (l90y + this.f90bounds.a[12]), this.f90bounds.a[13], this.f90bounds.a[14], 9779812);
                IF jr90exc # NIL THEN RETURN END;
                GDSettingsDialog9090s90center9049090hOTII(l90graphics, jr90str("X"), ((l90x + this.f90bounds.a[11]) + jr90idiv(this.f90bounds.a[13], 2)), ((l90y + this.f90bounds.a[12]) + jr90idiv(this.f90bounds.a[14], 2)));
                IF jr90exc # NIL THEN RETURN END;
                IF (jm90size9009090h9090cArrayList(this.f90categories) > 1) THEN
                    l90i := 0;
                    WHILE (l90i < jm90size9009090h9090cArrayList(this.f90categories)) DO
                        IF jr90exc # NIL THEN RETURN END;
                        l90left := ((l90x + this.f90bounds.a[7]) + (l90i * ((this.f90bounds.a[9] + this.f90bounds.a[2]))));
                        IF jr90exc # NIL THEN RETURN END;
                        GDSettingsDialog9090s90box9069090hOIIIII(l90graphics, l90left, (l90y + this.f90bounds.a[8]), this.f90bounds.a[9], this.f90bounds.a[10], jif90N111303());
                        IF jr90exc # NIL THEN RETURN END;
                        GDSettingsDialog9090s90center9049090hOOII(l90graphics, jm90get9019090hI9090cArrayList(this.f90categories, l90i), (l90left + jr90idiv(this.f90bounds.a[9], 2)), ((l90y + this.f90bounds.a[8]) + jr90idiv(this.f90bounds.a[10], 2)));
                        IF jr90exc # NIL THEN RETURN END;
                        l90i := l90i + 1;
                    END;
                    IF jr90exc # NIL THEN RETURN END;
                END;
                IF jr90exc # NIL THEN RETURN END;
                GDSettingsDialog9090s90box9069090hOIIIII(l90graphics, (l90x + this.f90bounds.a[15]), (l90y + this.f90bounds.a[16]), this.f90bounds.a[17], this.f90bounds.a[18], 8406630);
                IF jr90exc # NIL THEN RETURN END;
                GDSettingsDialog9090s90center9049090hOTII(l90graphics, this.f90resetLabel, ((l90x + this.f90bounds.a[15]) + jr90idiv(this.f90bounds.a[17], 2)), ((l90y + this.f90bounds.a[16]) + jr90idiv(this.f90bounds.a[18], 2)));
                IF jr90exc # NIL THEN RETURN END;
                IF (((GDSettingsDialog9090u90count9009090h(this.jself) > 0) & (~jm90isEmpty9009090h9090cString(jgetf90description9090cRow(GDSettingsDialog9090u90row9019090hI(this.jself, this.f90selection))))) & (l90width > 700)) THEN
                    jm90setFont9019090hO9090cGraphics(l90graphics, Font9090s90getFont9039090hIII(Font9090sget90FACE90SYSTEM(), Font9090sget90STYLE90PLAIN(), 18));
                    IF jr90exc # NIL THEN RETURN END;
                    GDSettingsDialog9090s90text9059090hOTIII(l90graphics, jgetf90description9090cRow(GDSettingsDialog9090u90row9019090hI(this.jself, this.f90selection)), (((l90x + this.f90bounds.a[15]) + this.f90bounds.a[17]) + 14), ((l90y + this.f90bounds.a[16]) + jr90idiv(this.f90bounds.a[18], 2)), 12307940);
                    IF jr90exc # NIL THEN RETURN END;
                    jm90setFont9019090hO9090cGraphics(l90graphics, Font9090s90getFont9039090hIII(Font9090sget90FACE90SYSTEM(), Font9090sget90STYLE90BOLD(), 22));
                    IF jr90exc # NIL THEN RETURN END;
                END;
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            l90left := (l90x + this.f90bounds.a[3]);
            IF jr90exc # NIL THEN RETURN END;
            l90w := this.f90bounds.a[5];
            l90h := this.f90bounds.a[6];
            l90i := this.f90first;
            WHILE (l90i < Math9090s90min9029090hII(GDSettingsDialog9090u90count9009090h(this.jself), (this.f90first + GDSettingsDialog9090u90capacity9009090h(this.jself)))) DO
                IF jr90exc # NIL THEN RETURN END;
                l90top := (l90y + GDSettingsDialog9090u90top9019090hI(this.jself, l90i));
                IF jr90exc # NIL THEN RETURN END;
                l90middle := (l90top + jr90idiv(l90h, 2));
                IF jr90exc # NIL THEN RETURN END;
                GDSettingsDialog9090s90box9069090hOIIIII(l90graphics, l90left, l90top, l90w, l90h, jif90N112716());
                IF jr90exc # NIL THEN RETURN END;
                IF this.f90pause THEN
                    GDSettingsDialog9090s90center9049090hOTII(l90graphics, this.f90buttons.a[l90i], (l90left + jr90idiv(l90w, 2)), l90middle);
                    IF jr90exc # NIL THEN RETURN END;
                ELSE
                    l90row := GDSettingsDialog9090u90row9019090hI(this.jself, l90i);
                    IF jr90exc # NIL THEN RETURN END;
                    l90item := jgetf90item9090cRow(l90row);
                    IF jr90exc # NIL THEN RETURN END;
                    GDSettingsDialog9090s90text9059090hOTIII(l90graphics, jgetf90caption9090cRow(l90row), (l90left + 16), l90middle, 16777215);
                    IF jr90exc # NIL THEN RETURN END;
                    IF (jgetf90kind9090cGDSettingsDialog90Item(l90item) = GDSettingsDialog9090sget90SLIDER()) THEN
                        l90track := (l90left + jr90idiv(l90w, 2));
                        IF jr90exc # NIL THEN RETURN END;
                        l90range := (jr90idiv(l90w, 2) - 100);
                        IF jr90exc # NIL THEN RETURN END;
                        l90fill := jr90l2i(Math9090s90round9019090hD(((jr90d(l90range) * ((jgetf90value9090cGDSettingsDialog90Item(l90item) - jgetf90low9090cGDSettingsDialog90Item(l90item)))) / Math9090s90max9029090hDD(0.000001D0, (jgetf90high9090cGDSettingsDialog90Item(l90item) - jgetf90low9090cGDSettingsDialog90Item(l90item))))));
                        IF jr90exc # NIL THEN RETURN END;
                        GDSettingsDialog9090s90box9069090hOIIIII(l90graphics, l90track, (l90middle - 4), l90range, 8, 1055787);
                        IF jr90exc # NIL THEN RETURN END;
                        IF (l90fill > 0) THEN
                            GDSettingsDialog9090s90box9069090hOIIIII(l90graphics, l90track, (l90middle - 4), l90fill, 8, 8968685);
                            IF jr90exc # NIL THEN RETURN END;
                        END;
                        IF jr90exc # NIL THEN RETURN END;
                        jm90setColor9019090hI9090cGraphics(l90graphics, (-1));
                        IF jr90exc # NIL THEN RETURN END;
                        jm90fillArc9069090hIIIIII9090cGraphics(l90graphics, ((l90track + l90fill) - 8), (l90middle - 8), 16, 16, 0, 360);
                        IF jr90exc # NIL THEN RETURN END;
                        GDSettingsDialog9090s90center9049090hOOII(l90graphics, jm90label9009090h9090cGDSettingsDialog90Item(l90item), ((l90left + l90w) - 51), l90middle);
                        IF jr90exc # NIL THEN RETURN END;
                    ELSIF (jgetf90kind9090cGDSettingsDialog90Item(l90item) = GDSettingsDialog9090sget90TOGGLE()) THEN
                        GDSettingsDialog9090s90box9069090hOIIIII(l90graphics, ((l90left + l90w) - 108), (l90top + 14), 90, (l90h - 28), jif90N113260());
                        IF jr90exc # NIL THEN RETURN END;
                        GDSettingsDialog9090s90center9049090hOOII(l90graphics, jm90label9009090h9090cGDSettingsDialog90Item(l90item), ((l90left + l90w) - 63), l90middle);
                        IF jr90exc # NIL THEN RETURN END;
                    ELSE
                        GDSettingsDialog9090s90center9049090hOTII(l90graphics, jr90concat(jr90concat(jr90str("<  "), jm90label9009090h9090cGDSettingsDialog90Item(l90item)), jr90str("  >")), (l90left + jr90idiv((3 * l90w), 4)), l90middle);
                        IF jr90exc # NIL THEN RETURN END;
                    END;
                    IF jr90exc # NIL THEN RETURN END;
                END;
                l90i := l90i + 1;
            END;
            IF jr90exc # NIL THEN RETURN END;
  END jtry90N110275;
BEGIN
        l90original := jm90getFont9009090h9090cGraphics(l90graphics);
        IF jr90exc # NIL THEN RETURN END;
        l90color := jm90getColor9009090h9090cGraphics(l90graphics);
        IF jr90exc # NIL THEN RETURN END;
        l90width := this.f90bounds.a[0];
        l90height := this.f90bounds.a[1];
        l90accent := jif90N110240();
        IF jr90exc # NIL THEN RETURN END;
        jtbrk90N110275 := FALSE; jtcont90N110275 := FALSE; jres90N110275 := NIL;
        jtry90N110275(); jres90N110275 := jr90takeExc();
        IF jres90N110275 # NIL THEN
            jexc90N110275 := jr90excObj(jres90N110275);
            IF jr90exc # NIL THEN RETURN END;
            IF TRUE THEN
            jm90setFont9019090hO9090cGraphics(l90graphics, l90original);
            IF jr90exc # NIL THEN RETURN END;
            jm90setColor9019090hI9090cGraphics(l90graphics, l90color);
            IF jr90exc # NIL THEN RETURN END;
                jr90throw(jres90N110275);
                IF jr90exc # NIL THEN RETURN END;
            END;
        END;
            jm90setFont9019090hO9090cGraphics(l90graphics, l90original);
            IF jr90exc # NIL THEN RETURN END;
            jm90setColor9019090hI9090cGraphics(l90graphics, l90color);
            IF jr90exc # NIL THEN RETURN END;
END m90paint9039090pOII90rV;

(*jclass Values extends Object*)
(*jouter Values GDSettingsDialog static*)
TYPE
  Values* = POINTER TO ValuesDesc;
  ValuesDesc* = RECORD (ObjectDesc)
    f90settings*: Object;
    f90active*: Object;
    f90client*: Object;
  END;
VAR
  Values9090sinit: BOOLEAN;
PROCEDURE Values9090clinit*();
BEGIN
    IF Values9090sinit THEN RETURN END;
    Values9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END Values9090clinit;
PROCEDURE Values9090initFields*(this: Values);
BEGIN
    this.f90settings := HashMap9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90active := jr90str("");
    IF jr90exc # NIL THEN RETURN END;
END Values9090initFields;
PROCEDURE Values9090init9009090p*(this: Values);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    Values9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
END Values9090init9009090p;
PROCEDURE Values9090new9009090p*(): Object;
  VAR this: Values;
BEGIN
    Values9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    Values9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END Values9090new9009090p;
(*jparams Values__m_bind_1__pO_rV AbeClientInformationInterface*)
PROCEDURE (VAR this: ValuesDesc) m90bind9019090pO90rV*(l90client: Object);
BEGIN
            this.f90client := l90client;
END m90bind9019090pO90rV;
PROCEDURE (VAR this: ValuesDesc) m90clear9009090p90rV*();
BEGIN
            jm90clear9009090h9090cHashMap(this.f90settings);
            IF jr90exc # NIL THEN RETURN END;
            this.f90active := jr90str("");
            IF jr90exc # NIL THEN RETURN END;
END m90clear9009090p90rV;
(*jparams Values__m_register_3__pOOO_rO GDInstructionState,GDSettingsDialog,GDSettingsDialog_Item*)
PROCEDURE (VAR this: ValuesDesc) m90register9039090pOOO90rO*(l90state: Object; l90dialog: Object; l90item: Object): Object;
  VAR
    l90key: Object;
    l90record: Object;
    l90entry: Object;
    l90number: Object;
  PROCEDURE jif90N9959974(): Object;
  BEGIN
    IF jisa90JSONObject(l90entry) THEN RETURN jm90get9019090hT9090cJSONObject((jcast90JSONObject(l90entry)), jr90str("value")) ELSE RETURN l90entry END;
  END jif90N9959974;
BEGIN
            this.f90active := jgetf90storage9090cGDSettingsDialog(l90dialog);
            IF jr90exc # NIL THEN RETURN NIL END;
            l90key := jr90concat(jr90concat(this.f90active, jr90str("/")), jgetf90id9090cGDSettingsDialog90Item(l90item));
            IF jr90exc # NIL THEN RETURN NIL END;
            IF jm90containsKey9019090hT9090cHashMap(this.f90settings, l90key) THEN
                RETURN jm90get9019090hT9090cHashMap(this.f90settings, l90key);
            END;
            IF jr90exc # NIL THEN RETURN NIL END;
            IF (jgetf90save9090cGDSettingsDialog(l90dialog) & (~jm90isEmpty9009090h9090cString(this.f90active))) THEN
                l90record := jm90load9039090hTOZ9090cGDInstructionState(l90state, this.f90active, this.f90client, TRUE);
                IF jr90exc # NIL THEN RETURN NIL END;
                IF jm90has9019090hT9090cJSONObject(l90record, jgetf90id9090cGDSettingsDialog90Item(l90item)) THEN
                    l90entry := jm90get9019090hT9090cJSONObject(l90record, jgetf90id9090cGDSettingsDialog90Item(l90item));
                    IF jr90exc # NIL THEN RETURN NIL END;
                    l90number := jif90N9959974();
                    IF jr90exc # NIL THEN RETURN NIL END;
                    jm90assign9019090hD9090cGDSettingsDialog90Item(l90item, Double9090s90parseDouble9019090hT(jm90toString9009090h9090cObject(l90number)));
                    IF jr90exc # NIL THEN RETURN NIL END;
                END;
                IF jr90exc # NIL THEN RETURN NIL END;
            END;
            IF jr90exc # NIL THEN RETURN NIL END;
            jm90put9029090hTO9090cHashMap(this.f90settings, l90key, l90item);
            IF jr90exc # NIL THEN RETURN NIL END;
            RETURN l90item;
    RETURN NIL;
END m90register9039090pOOO90rO;
(*jparams Values__m_write_3__pOOO_rV GDInstructionState,GDSettingsDialog,GDSettingsDialog_Item*)
PROCEDURE (VAR this: ValuesDesc) m90write9039090pOOO90rV*(l90state: Object; l90dialog: Object; l90item: Object);
BEGIN
            this.f90active := jgetf90storage9090cGDSettingsDialog(l90dialog);
            IF jr90exc # NIL THEN RETURN END;
            IF (jgetf90save9090cGDSettingsDialog(l90dialog) & (~jm90isEmpty9009090h9090cString(this.f90active))) THEN
                jm90storeValue9059090hTOTDO9090cGDInstructionState(l90state, this.f90active, jm90load9039090hTOZ9090cGDInstructionState(l90state, this.f90active, this.f90client, FALSE), jgetf90id9090cGDSettingsDialog90Item(l90item), jgetf90value9090cGDSettingsDialog90Item(l90item), this.f90client);
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
END m90write9039090pOOO90rV;
(*jparams Values__m_number_1__pT_rD String*)
PROCEDURE (VAR this: ValuesDesc) m90number9019090pT90rD*(l90id: Object): LONGREAL;
  VAR
    l90key: Object;
  PROCEDURE jif90N9966990(): LONGREAL;
  BEGIN
    IF jm90containsKey9019090hT9090cHashMap(this.f90settings, l90key) THEN RETURN jgetf90value9090cGDSettingsDialog90Item(jm90get9019090hT9090cHashMap(this.f90settings, l90key)) ELSE RETURN 0 END;
  END jif90N9966990;
BEGIN
            l90key := jr90concat(jr90concat(this.f90active, jr90str("/")), l90id);
            IF jr90exc # NIL THEN RETURN 0.0 END;
            RETURN jif90N9966990();
    RETURN 0.0D0;
END m90number9019090pT90rD;
(*jparams Values__m_label_1__pT_rT String*)
PROCEDURE (VAR this: ValuesDesc) m90label9019090pT90rT*(l90id: Object): Object;
  VAR
    l90key: Object;
  PROCEDURE jif90N9968990(): Object;
  BEGIN
    IF jm90containsKey9019090hT9090cHashMap(this.f90settings, l90key) THEN RETURN jm90label9009090h9090cGDSettingsDialog90Item(jm90get9019090hT9090cHashMap(this.f90settings, l90key)) ELSE RETURN jr90str("") END;
  END jif90N9968990;
BEGIN
            l90key := jr90concat(jr90concat(this.f90active, jr90str("/")), l90id);
            IF jr90exc # NIL THEN RETURN NIL END;
            RETURN jif90N9968990();
    RETURN NIL;
END m90label9019090pT90rT;

(*jclass GDSettingsDialog_Item extends Object*)
(*jouter GDSettingsDialog_Item GDSettingsDialog static*)
TYPE
  GDSettingsDialog90Item* = POINTER TO GDSettingsDialog90ItemDesc;
  GDSettingsDialog90ItemDesc* = RECORD (ObjectDesc)
    f90kind*: INTEGER;
    f90id*: Object;
    f90low*: LONGREAL;
    f90high*: LONGREAL;
    f90step*: LONGREAL;
    f90initial*: LONGREAL;
    f90choices*: JObjArray;
    f90suffix*: Object;
    f90value*: LONGREAL;
  END;
VAR
  GDSettingsDialog90Item9090sinit: BOOLEAN;
PROCEDURE GDSettingsDialog90Item9090clinit*();
BEGIN
    IF GDSettingsDialog90Item9090sinit THEN RETURN END;
    GDSettingsDialog90Item9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GDSettingsDialog90Item9090clinit;
PROCEDURE GDSettingsDialog90Item9090initFields*(this: GDSettingsDialog90Item);
BEGIN
END GDSettingsDialog90Item9090initFields;
PROCEDURE GDSettingsDialog90Item9090init9089090pITDDDDATT*(this: GDSettingsDialog90Item; l90kind: INTEGER; l90id: Object; l90low: LONGREAL; l90high: LONGREAL; l90step: LONGREAL; l90initial: LONGREAL; l90choices: JObjArray; l90suffix: Object);
  PROCEDURE jif90N997452(): LONGREAL;
  BEGIN
    IF (l90step > jr90d(0.0D0)) THEN RETURN l90step ELSE RETURN 1 END;
  END jif90N997452;
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDSettingsDialog90Item9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
            this.f90kind := l90kind;
            this.f90id := l90id;
            this.f90low := l90low;
            this.f90high := Math9090s90max9029090hDD(l90low, l90high);
            IF jr90exc # NIL THEN RETURN END;
            this.f90step := jif90N997452();
            IF jr90exc # NIL THEN RETURN END;
            this.f90initial := l90initial;
            this.f90choices := l90choices;
            this.f90suffix := l90suffix;
            GDSettingsDialog90Item9090u90assign9019090hD(this, l90initial);
            IF jr90exc # NIL THEN RETURN END;
END GDSettingsDialog90Item9090init9089090pITDDDDATT;
PROCEDURE GDSettingsDialog90Item9090new9089090pITDDDDATT*(l90kind: INTEGER; l90id: Object; l90low: LONGREAL; l90high: LONGREAL; l90step: LONGREAL; l90initial: LONGREAL; l90choices: JObjArray; l90suffix: Object): Object;
  VAR this: GDSettingsDialog90Item;
BEGIN
    GDSettingsDialog90Item9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDSettingsDialog90Item9090init9089090pITDDDDATT(this, l90kind, l90id, l90low, l90high, l90step, l90initial, l90choices, l90suffix);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDSettingsDialog90Item9090new9089090pITDDDDATT;
PROCEDURE (VAR this: GDSettingsDialog90ItemDesc) m90assign9019090pD90rV*(l90requested: LONGREAL);
  VAR
    l90snapped: LONGREAL;
BEGIN
            l90snapped := (this.f90low + (Math9090s90round9019090hD((((l90requested - this.f90low)) / this.f90step)) * this.f90step));
            IF jr90exc # NIL THEN RETURN END;
            this.f90value := Math9090s90max9029090hDU(this.f90low, Math9090s90min9029090hDU(this.f90high, (Math9090s90round9019090hD((l90snapped * 1000000.0D0)) / 1000000.0D0)));
            IF jr90exc # NIL THEN RETURN END;
END m90assign9019090pD90rV;
PROCEDURE (VAR this: GDSettingsDialog90ItemDesc) m90label9009090p90rT*(): Object;
  PROCEDURE ^ jif90N998126(): Object;
  PROCEDURE ^ jif90N9982994(): Object;
  PROCEDURE jif90N998126(): Object;
  BEGIN
    IF (this.f90value >= 0.5D0) THEN RETURN jr90str("On") ELSE RETURN jr90str("Off") END;
  END jif90N998126;
  PROCEDURE jif90N9982994(): Object;
  BEGIN
    IF (this.f90value = jr90d(jr90d(jr90d2l(this.f90value)))) THEN RETURN Long9090s90toString9019090hJ(jr90d2l(this.f90value)) ELSE RETURN Double9090s90toString9019090hD(this.f90value) END;
  END jif90N9982994;
BEGIN
            IF (this.f90kind = GDSettingsDialog9090sget90TOGGLE()) THEN
                RETURN jif90N998126();
            END;
            IF jr90exc # NIL THEN RETURN NIL END;
            IF ((this.f90kind = GDSettingsDialog9090sget90CHOICE()) & (jr90alen(this.f90choices) > 0)) THEN
                RETURN jm90trim9009090h9090cString(this.f90choices.a[jr90d2i(this.f90value)]);
            END;
            IF jr90exc # NIL THEN RETURN NIL END;
            RETURN jr90concat((jif90N9982994()), this.f90suffix);
    RETURN NIL;
END m90label9009090p90rT;

(*jclass Row extends Object*)
(*jouter Row GDSettingsDialog static*)
TYPE
  Row* = POINTER TO RowDesc;
  RowDesc* = RECORD (ObjectDesc)
    f90item*: Object;
    f90caption*: Object;
    f90category*: Object;
    f90description*: Object;
  END;
VAR
  Row9090sinit: BOOLEAN;
PROCEDURE Row9090clinit*();
BEGIN
    IF Row9090sinit THEN RETURN END;
    Row9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END Row9090clinit;
PROCEDURE Row9090initFields*(this: Row);
BEGIN
    this.f90description := jr90str("");
    IF jr90exc # NIL THEN RETURN END;
END Row9090initFields;
PROCEDURE Row9090init9039090pOTT*(this: Row; l90item: Object; l90caption: Object; l90category: Object);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    Row9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
            this.f90item := l90item;
            this.f90caption := l90caption;
            this.f90category := l90category;
END Row9090init9039090pOTT;
PROCEDURE Row9090new9039090pOTT*(l90item: Object; l90caption: Object; l90category: Object): Object;
  VAR this: Row;
BEGIN
    Row9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    Row9090init9039090pOTT(this, l90item, l90caption, l90category);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END Row9090new9039090pOTT;

