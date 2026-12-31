(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.canvas*)

(*jclass GDShopDialog extends Object*)
TYPE
  GDShopDialog* = POINTER TO GDShopDialogDesc;
  GDShopDialogDesc* = RECORD (ObjectDesc)
    f90items*: Object;
    f90groups*: Object;
    f90byId*: Object;
    f90equipped*: Object;
    f90balances*: Object;
    f90icons*: Object;
    f90bounds*: JIntArray;
    f90title*: Object;
    f90counter*: BOOLEAN;
    f90autoEquip*: BOOLEAN;
    f90page*: INTEGER;
    f90offset*: INTEGER;
    f90amount*: INTEGER;
    f90last*: LONGINT;
    f90closed*: LONGINT;
    f90bought*: Object;
    f90failure*: Object;
  END;
VAR
  GDShopDialog9090sinit: BOOLEAN;
  GDShopDialog9090sv90EMPTY*: Object;
PROCEDURE GDShopDialog9090sget90EMPTY*(): Object; BEGIN GDShopDialog9090clinit(); RETURN GDShopDialog9090sv90EMPTY END GDShopDialog9090sget90EMPTY;
PROCEDURE GDShopDialog9090sset90EMPTY*(v: Object): Object; BEGIN GDShopDialog9090clinit(); GDShopDialog9090sv90EMPTY := v; RETURN v END GDShopDialog9090sset90EMPTY;
PROCEDURE GDShopDialog9090clinit*();
BEGIN
    IF GDShopDialog9090sinit THEN RETURN END;
    GDShopDialog9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
    GDShopDialog9090sv90EMPTY := GDShopDialog9090new9049090hTZZAI(jr90str(""), FALSE, FALSE, jr90newIntArray(0));
    IF jr90exc # NIL THEN RETURN END;
END GDShopDialog9090clinit;
PROCEDURE GDShopDialog9090initFields*(this: GDShopDialog);
BEGIN
    this.f90items := ArrayList9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90groups := ArrayList9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90byId := HashMap9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90equipped := HashMap9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90balances := HashMap9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90icons := HashMap9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90last := (-1);
    IF jr90exc # NIL THEN RETURN END;
    this.f90closed := (-1);
    IF jr90exc # NIL THEN RETURN END;
    this.f90bought := jr90str("");
    IF jr90exc # NIL THEN RETURN END;
    this.f90failure := jr90str("");
    IF jr90exc # NIL THEN RETURN END;
END GDShopDialog9090initFields;
PROCEDURE GDShopDialog9090init9049090pTZZAI*(this: GDShopDialog; l90title: Object; l90counter: BOOLEAN; l90autoEquip: BOOLEAN; l90bounds: JIntArray);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDShopDialog9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
        this.f90title := l90title;
        this.f90counter := l90counter;
        this.f90autoEquip := l90autoEquip;
        this.f90bounds := l90bounds;
END GDShopDialog9090init9049090pTZZAI;
PROCEDURE GDShopDialog9090new9049090pTZZAI*(l90title: Object; l90counter: BOOLEAN; l90autoEquip: BOOLEAN; l90bounds: JIntArray): Object;
  VAR this: GDShopDialog;
BEGIN
    GDShopDialog9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDShopDialog9090init9049090pTZZAI(this, l90title, l90counter, l90autoEquip, l90bounds);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDShopDialog9090new9049090pTZZAI;
(*jparams GDShopDialog__m_icon_2__pTAO_rV String,_*)
PROCEDURE (VAR this: GDShopDialogDesc) m90icon9029090pTAO90rV*(l90key: Object; l90texture: JObjArray);
BEGIN
        jm90put9029090hTAO9090cHashMap(this.f90icons, l90key, l90texture);
        IF jr90exc # NIL THEN RETURN END;
END m90icon9029090pTAO90rV;
(*jparams GDShopDialog__m_money_1__pT_rI String*)
PROCEDURE (VAR this: GDShopDialogDesc) m90money9019090pT90rI*(l90currency: Object): INTEGER;
BEGIN
        RETURN jm90intValue9009090h9090cNumber(jm90getOrDefault9029090hTI9090cHashMap(this.f90balances, l90currency, 0));
    RETURN 0;
END m90money9019090pT90rI;
PROCEDURE (VAR this: GDShopDialogDesc) m90amount9009090p90rI*(): INTEGER;
BEGIN
        RETURN this.f90amount;
    RETURN 0;
END m90amount9009090p90rI;
PROCEDURE (VAR this: GDShopDialogDesc) m90count9009090p90rI*(): INTEGER;
BEGIN
        RETURN jm90size9009090h9090cArrayList(this.f90items);
    RETURN 0;
END m90count9009090p90rI;
(*jparams GDShopDialog__m_level_1__pT_rI String*)
PROCEDURE (VAR this: GDShopDialogDesc) m90level9019090pT90rI*(l90id: Object): INTEGER;
  PROCEDURE jif90N996687(): INTEGER;
  BEGIN
    IF jm90containsKey9019090hT9090cHashMap(this.f90byId, l90id) THEN RETURN jgetf90level9090cGDShopDialog90Item(jm90get9019090hT9090cHashMap(this.f90byId, l90id)) ELSE RETURN 0 END;
  END jif90N996687;
BEGIN
        RETURN jif90N996687();
    RETURN 0;
END m90level9019090pT90rI;
(*jparams GDShopDialog__m_image_1__pT_rT String*)
PROCEDURE (VAR this: GDShopDialogDesc) m90image9019090pT90rT*(l90id: Object): Object;
  PROCEDURE jif90N996820(): Object;
  BEGIN
    IF jm90containsKey9019090hT9090cHashMap(this.f90byId, l90id) THEN RETURN jgetf90icon9090cGDShopDialog90Item(jm90get9019090hT9090cHashMap(this.f90byId, l90id)) ELSE RETURN jr90str("") END;
  END jif90N996820;
BEGIN
        RETURN jif90N996820();
    RETURN NIL;
END m90image9019090pT90rT;
(*jparams GDShopDialog__m_equipped_1__pT_rT String*)
PROCEDURE (VAR this: GDShopDialogDesc) m90equipped9019090pT90rT*(l90group: Object): Object;
BEGIN
        RETURN jm90getOrDefault9029090hTT9090cHashMap(this.f90equipped, l90group, jr90str(""));
    RETURN NIL;
END m90equipped9019090pT90rT;
PROCEDURE (VAR this: GDShopDialogDesc) m90failure9009090p90rT*(): Object;
BEGIN
        RETURN this.f90failure;
    RETURN NIL;
END m90failure9009090p90rT;
PROCEDURE (VAR this: GDShopDialogDesc) m90bought9009090p90rT*(): Object;
BEGIN
        RETURN this.f90bought;
    RETURN NIL;
END m90bought9009090p90rT;
PROCEDURE (VAR this: GDShopDialogDesc) m90closed9019090pJ90rZ*(l90frame: LONGINT): BOOLEAN;
BEGIN
        RETURN (this.f90closed = l90frame);
    RETURN FALSE;
END m90closed9019090pJ90rZ;
(*jparams GDShopDialog__m_known_1__pT_rZ String*)
PROCEDURE (VAR this: GDShopDialogDesc) m90known9019090pT90rZ*(l90id: Object): BOOLEAN;
BEGIN
        RETURN jm90containsKey9019090hT9090cHashMap(this.f90byId, l90id);
    RETURN FALSE;
END m90known9019090pT90rZ;
(*jparams GDShopDialog__m_item_1__pT_rO String*)
PROCEDURE (VAR this: GDShopDialogDesc) m90item9019090pT90rO*(l90id: Object): Object;
BEGIN
        RETURN jm90get9019090hT9090cHashMap(this.f90byId, l90id);
    RETURN NIL;
END m90item9019090pT90rO;
(*jparams GDShopDialog__m_money_2__pTI_rV String,_*)
PROCEDURE (VAR this: GDShopDialogDesc) m90money9029090pTI90rV*(l90currency: Object; l90total: INTEGER);
BEGIN
        jm90put9029090hTI9090cHashMap(this.f90balances, l90currency, Math9090s90max9029090hII(0, l90total));
        IF jr90exc # NIL THEN RETURN END;
END m90money9029090pTI90rV;
PROCEDURE (VAR this: GDShopDialogDesc) m90amount9019090pI90rV*(l90total: INTEGER);
BEGIN
        this.f90amount := Math9090s90max9029090hII(0, l90total);
        IF jr90exc # NIL THEN RETURN END;
END m90amount9019090pI90rV;
(*jparams GDShopDialog__m_reset_1__pO_rV GDGameLayer*)
PROCEDURE (VAR this: GDShopDialogDesc) m90reset9019090pO90rV*(l90layer: Object);
BEGIN
        jm90clear9009090h9090cArrayList(this.f90items);
        IF jr90exc # NIL THEN RETURN END;
        jm90clear9009090h9090cArrayList(this.f90groups);
        IF jr90exc # NIL THEN RETURN END;
        jm90clear9009090h9090cHashMap(this.f90byId);
        IF jr90exc # NIL THEN RETURN END;
        jm90clear9009090h9090cHashMap(this.f90equipped);
        IF jr90exc # NIL THEN RETURN END;
        jm90clear9009090h9090cHashMap(this.f90balances);
        IF jr90exc # NIL THEN RETURN END;
        this.f90amount := 0;
        this.f90closed := (-1);
        IF jr90exc # NIL THEN RETURN END;
        this.f90last := (-1);
        IF jr90exc # NIL THEN RETURN END;
        this.f90bought := jr90str("");
        IF jr90exc # NIL THEN RETURN END;
        this.f90failure := jr90str("");
        IF jr90exc # NIL THEN RETURN END;
        jm90setVisible9019090hZ9090cGDGameLayer(l90layer, this.f90counter);
        IF jr90exc # NIL THEN RETURN END;
END m90reset9019090pO90rV;
(*jparams GDShopDialog__m_add_6__pTTTITT_rV String,String,String,_,String,String*)
PROCEDURE (VAR this: GDShopDialogDesc) m90add9069090pTTTITT90rV*(l90id: Object; l90title: Object; l90description: Object; l90price: INTEGER; l90icon: Object; l90category: Object);
  VAR
    l90item: Object;
BEGIN
        IF (jm90isEmpty9009090h9090cString(l90id) OR jm90containsKey9019090hT9090cHashMap(this.f90byId, l90id)) THEN
            RETURN;
        END;
        IF jr90exc # NIL THEN RETURN END;
        l90item := GDShopDialog90Item9090new9069090hTTTITT(l90id, l90title, l90description, l90price, l90icon, l90category);
        IF jr90exc # NIL THEN RETURN END;
        jm90add9019090hO9090cArrayList(this.f90items, l90item);
        IF jr90exc # NIL THEN RETURN END;
        jm90put9029090hTO9090cHashMap(this.f90byId, l90id, l90item);
        IF jr90exc # NIL THEN RETURN END;
        IF (~jm90contains9019090hT9090cArrayList(this.f90groups, l90category)) THEN
            jm90add9019090hT9090cArrayList(this.f90groups, l90category);
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90add9069090pTTTITT90rV;
(*jparams GDShopDialog__m_equip_1__pO_rV GDShopDialog_Item*)
PROCEDURE (VAR this: GDShopDialogDesc) m90equip9019090pO90rV*(l90item: Object);
BEGIN
        IF (jgetf90equip9090cGDShopDialog90Item(l90item) & (jgetf90level9090cGDShopDialog90Item(l90item) > 0)) THEN
            jm90put9029090hTT9090cHashMap(this.f90equipped, jgetf90category9090cGDShopDialog90Item(l90item), jgetf90id9090cGDShopDialog90Item(l90item));
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90equip9019090pO90rV;
PROCEDURE (VAR this: GDShopDialogDesc) m90save9009090p90rT*(): Object;
  VAR
    l90data: Object;
    l90state: Object;
    l90item: Object;
    jfi90N998604: INTEGER;
    jfit90N998604: Object;
BEGIN
        l90data := JSONObject9090new9009090h();
        IF jr90exc # NIL THEN RETURN NIL END;
        jfit90N998604 := jm90iterator9009090h(this.f90items);
        IF jr90exc # NIL THEN RETURN NIL END;
        jfi90N998604 := 0;
        LOOP
            IF ~jm90hasNext9009090h9090cIterator(jfit90N998604) THEN EXIT END;
            IF jr90exc # NIL THEN RETURN NIL END;
            LOOP
                l90item := jm90next9009090h9090cIterator(jfit90N998604);
                IF jr90exc # NIL THEN RETURN NIL END;
            IF (jgetf90level9090cGDShopDialog90Item(l90item) <= 0) THEN
                EXIT;
            END;
            IF jr90exc # NIL THEN RETURN NIL END;
            l90state := JSONObject9090new9009090h();
            IF jr90exc # NIL THEN RETURN NIL END;
            jm90put9029090hTI9090cJSONObject(l90state, jr90str("level"), jgetf90level9090cGDShopDialog90Item(l90item));
            IF jr90exc # NIL THEN RETURN NIL END;
            jm90put9029090hTZ9090cJSONObject(l90state, jr90str("equipped"), jm90equals9019090hO9090cString(jgetf90id9090cGDShopDialog90Item(l90item), GDShopDialog9090u90equipped9019090hT(this.jself, jgetf90category9090cGDShopDialog90Item(l90item))));
            IF jr90exc # NIL THEN RETURN NIL END;
            jm90put9029090hTO9090cJSONObject(l90data, jgetf90id9090cGDShopDialog90Item(l90item), l90state);
            IF jr90exc # NIL THEN RETURN NIL END;
                EXIT;
            END;
        END;
        RETURN jm90toString9009090h9090cJSONObject(l90data);
    RETURN NIL;
END m90save9009090p90rT;
(*jparams GDShopDialog__m_load_1__pT_rV String*)
PROCEDURE (VAR this: GDShopDialogDesc) m90load9019090pT90rV*(l90saved: Object);
  VAR
    l90data: Object;
    l90fields: Object;
    l90item: Object;
    jfi90N9999056: INTEGER;
    jfit90N9999056: Object;
BEGIN
        IF jm90isEmpty9009090h9090cString(l90saved) THEN
            RETURN;
        END;
        IF jr90exc # NIL THEN RETURN END;
        l90data := JSONObject9090new9019090hT(l90saved);
        IF jr90exc # NIL THEN RETURN END;
        jfit90N9999056 := jm90iterator9009090h(this.f90items);
        IF jr90exc # NIL THEN RETURN END;
        jfi90N9999056 := 0;
        LOOP
            IF ~jm90hasNext9009090h9090cIterator(jfit90N9999056) THEN EXIT END;
            IF jr90exc # NIL THEN RETURN END;
            LOOP
                l90item := jm90next9009090h9090cIterator(jfit90N9999056);
                IF jr90exc # NIL THEN RETURN END;
            IF (~jm90has9019090hT9090cJSONObject(l90data, jgetf90id9090cGDShopDialog90Item(l90item))) THEN
                EXIT;
            END;
            IF jr90exc # NIL THEN RETURN END;
            l90fields := jm90getJSONObject9019090hT9090cJSONObject(l90data, jgetf90id9090cGDShopDialog90Item(l90item));
            IF jr90exc # NIL THEN RETURN END;
            jr90setget(jgetf90level9090cGDShopDialog90Item(l90item), Math9090s90max9029090hII(0, jm90getInt9019090hT9090cJSONObject(l90fields, jr90str("level"))));
            IF jr90exc # NIL THEN RETURN END;
            IF jm90getBoolean9019090hT9090cJSONObject(l90fields, jr90str("equipped")) THEN
                GDShopDialog9090u90equip9019090hO(this.jself, l90item);
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
                EXIT;
            END;
        END;
END m90load9019090pT90rV;
(*jparams GDShopDialog__m_open_2__pOJ_rV GDGameLayer,_*)
PROCEDURE (VAR this: GDShopDialogDesc) m90open9029090pOJ90rV*(l90layer: Object; l90frame: LONGINT);
BEGIN
        this.f90page := 0;
        this.f90offset := 0;
        this.f90bought := jr90str("");
        IF jr90exc # NIL THEN RETURN END;
        this.f90failure := jr90str("");
        IF jr90exc # NIL THEN RETURN END;
        this.f90last := l90frame;
        this.f90closed := (-1);
        IF jr90exc # NIL THEN RETURN END;
        jm90setVisible9019090hZ9090cGDGameLayer(l90layer, TRUE);
        IF jr90exc # NIL THEN RETURN END;
END m90open9029090pOJ90rV;
(*jparams GDShopDialog__m_spendTokens_1__pO_rV GDShopDialog_Item*)
PROCEDURE (VAR this: GDShopDialogDesc) m90spendTokens9019090pO90rV*(l90item: Object);
  VAR
    l90funds: INTEGER;
    l90price: INTEGER;
BEGIN
        IF jgetf90locked9090cGDShopDialog90Item(l90item) THEN
            this.f90failure := jr90str("Locked");
            IF jr90exc # NIL THEN RETURN END;
            RETURN;
        END;
        IF jr90exc # NIL THEN RETURN END;
        IF jm90maxed9009090h9090cGDShopDialog90Item(l90item) THEN
            IF jgetf90equip9090cGDShopDialog90Item(l90item) THEN
                GDShopDialog9090u90equip9019090hO(this.jself, l90item);
                IF jr90exc # NIL THEN RETURN END;
            ELSE
                this.f90failure := jr90str("MaxLevel");
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            RETURN;
        END;
        IF jr90exc # NIL THEN RETURN END;
        l90funds := GDShopDialog9090u90money9019090hT(this.jself, jgetf90currency9090cGDShopDialog90Item(l90item));
        IF jr90exc # NIL THEN RETURN END;
        l90price := jm90price9009090h9090cGDShopDialog90Item(l90item);
        IF jr90exc # NIL THEN RETURN END;
        IF (l90funds < l90price) THEN
            this.f90failure := jr90str("NotEnoughMoney");
            IF jr90exc # NIL THEN RETURN END;
            RETURN;
        END;
        IF jr90exc # NIL THEN RETURN END;
        GDShopDialog9090u90money9029090hTI(this.jself, jgetf90currency9090cGDShopDialog90Item(l90item), (l90funds - l90price));
        IF jr90exc # NIL THEN RETURN END;
        jr90setget(jgetf90level9090cGDShopDialog90Item(l90item), jgetf90level9090cGDShopDialog90Item(l90item) + 1);
        IF jr90exc # NIL THEN RETURN END;
        IF this.f90autoEquip THEN
            GDShopDialog9090u90equip9019090hO(this.jself, l90item);
            IF jr90exc # NIL THEN RETURN END;
        END;
        this.f90bought := jgetf90id9090cGDShopDialog90Item(l90item);
        IF jr90exc # NIL THEN RETURN END;
END m90spendTokens9019090pO90rV;
(*jparams GDShopDialog__m_current_1__pO_rZ GDShopDialog_Item*)
PROCEDURE (VAR this: GDShopDialogDesc) m90current9019090pO90rZ*(l90item: Object): BOOLEAN;
BEGIN
        RETURN (jm90isEmpty9009090h9090cArrayList(this.f90groups) OR jm90equals9019090hT9090cString(jm90get9019090hI9090cArrayList(this.f90groups, this.f90page), jgetf90category9090cGDShopDialog90Item(l90item)));
    RETURN FALSE;
END m90current9019090pO90rZ;
PROCEDURE (VAR this: GDShopDialogDesc) m90columns9009090p90rI*(): INTEGER;
BEGIN
        RETURN Math9090s90max9029090hII(1, this.f90bounds.a[2]);
    RETURN 0;
END m90columns9009090p90rI;
PROCEDURE (VAR this: GDShopDialogDesc) m90rowHeight9009090p90rI*(): INTEGER;
  PROCEDURE jif90N100428(): INTEGER;
  BEGIN
    IF (GDShopDialog9090u90columns9009090h(this.jself) > 1) THEN RETURN Math9090s90min9029090hII(this.f90bounds.a[8], jr90idiv(((this.f90bounds.a[20] - this.f90bounds.a[3])), 2)) ELSE RETURN this.f90bounds.a[8] END;
  END jif90N100428;
BEGIN
        RETURN jif90N100428();
    RETURN 0;
END m90rowHeight9009090p90rI;
PROCEDURE (VAR this: GDShopDialogDesc) m90capacity9009090p90rI*(): INTEGER;
BEGIN
        RETURN (GDShopDialog9090u90columns9009090h(this.jself) * Math9090s90max9029090hII(1, jr90idiv(((this.f90bounds.a[20] + this.f90bounds.a[3])), ((GDShopDialog9090u90rowHeight9009090h(this.jself) + this.f90bounds.a[3])))));
    RETURN 0;
END m90capacity9009090p90rI;
PROCEDURE (VAR this: GDShopDialogDesc) m90left9019090pI90rI*(l90index: INTEGER): INTEGER;
BEGIN
        RETURN (this.f90bounds.a[5] + (jr90irem(l90index, GDShopDialog9090u90columns9009090h(this.jself)) * ((this.f90bounds.a[7] + this.f90bounds.a[4]))));
    RETURN 0;
END m90left9019090pI90rI;
PROCEDURE (VAR this: GDShopDialogDesc) m90top9019090pI90rI*(l90index: INTEGER): INTEGER;
BEGIN
        RETURN (this.f90bounds.a[6] + (jr90idiv(l90index, GDShopDialog9090u90columns9009090h(this.jself)) * ((GDShopDialog9090u90rowHeight9009090h(this.jself) + this.f90bounds.a[3]))));
    RETURN 0;
END m90top9019090pI90rI;
PROCEDURE (VAR this: GDShopDialogDesc) m90visibleCount9009090p90rI*(): INTEGER;
  VAR
    l90size: INTEGER;
    l90item: Object;
    jfi90N101077: INTEGER;
    jfit90N101077: Object;
BEGIN
        l90size := 0;
        jfit90N101077 := jm90iterator9009090h(this.f90items);
        IF jr90exc # NIL THEN RETURN 0 END;
        jfi90N101077 := 0;
        LOOP
            IF ~jm90hasNext9009090h9090cIterator(jfit90N101077) THEN EXIT END;
            IF jr90exc # NIL THEN RETURN 0 END;
            l90item := jm90next9009090h9090cIterator(jfit90N101077);
            IF jr90exc # NIL THEN RETURN 0 END;
            IF GDShopDialog9090u90current9019090hO(this.jself, l90item) THEN
                l90size := l90size + 1;
            END;
            IF jr90exc # NIL THEN RETURN 0 END;
        END;
        RETURN l90size;
    RETURN 0;
END m90visibleCount9009090p90rI;
(*jparams GDShopDialog__m_input_2__pOO_rV GDInstructionState,GDGameLayer*)
PROCEDURE (VAR this: GDShopDialogDesc) m90input9029090pOO90rV*(l90state90j1: Object; l90layer: Object);
  VAR
    l90x: INTEGER;
    l90y: INTEGER;
    l90tab: INTEGER;
    l90size: INTEGER;
    l90edge: BOOLEAN;
    l90available: INTEGER;
    l90index: INTEGER;
    l90left: INTEGER;
    l90top: INTEGER;
    l90item: Object;
    jbrk90N102808: BOOLEAN;
    jfi90N102808: INTEGER;
    jfit90N102808: Object;
BEGIN
        IF (this.f90counter OR (this.f90last = jm90frameIndex9009090h9090cGDInstructionState(l90state90j1))) THEN
            RETURN;
        END;
        IF jr90exc # NIL THEN RETURN END;
        this.f90last := jm90frameIndex9009090h9090cGDInstructionState(l90state90j1);
        IF jr90exc # NIL THEN RETURN END;
        this.f90bought := jr90str("");
        IF jr90exc # NIL THEN RETURN END;
        this.f90failure := jr90str("");
        IF jr90exc # NIL THEN RETURN END;
        IF (~jm90isVisible9009090h9090cGDGameLayer(l90layer)) THEN
            RETURN;
        END;
        IF jr90exc # NIL THEN RETURN END;
        l90x := jm90dialogCoordinate9029090hOZ9090cGDInstructionState(l90state90j1, l90layer, TRUE);
        IF jr90exc # NIL THEN RETURN END;
        l90y := jm90dialogCoordinate9029090hOZ9090cGDInstructionState(l90state90j1, l90layer, FALSE);
        IF jr90exc # NIL THEN RETURN END;
        IF (jm90justPressed9019090hT9090cGDInstructionState(l90state90j1, jr90str("Escape")) OR (((((l90x >= this.f90bounds.a[13]) & (l90x < (this.f90bounds.a[13] + this.f90bounds.a[15]))) & (l90y >= this.f90bounds.a[14])) & (l90y < (this.f90bounds.a[14] + this.f90bounds.a[16]))))) THEN
            this.f90closed := this.f90last;
            jm90setVisible9019090hZ9090cGDGameLayer(l90layer, FALSE);
            IF jr90exc # NIL THEN RETURN END;
            RETURN;
        END;
        IF jr90exc # NIL THEN RETURN END;
        IF ((((jm90size9009090h9090cArrayList(this.f90groups) > 1) & (l90x >= this.f90bounds.a[9])) & (l90y >= this.f90bounds.a[10])) & (l90y < (this.f90bounds.a[10] + this.f90bounds.a[12]))) THEN
            l90tab := jr90idiv(((l90x - this.f90bounds.a[9])), ((this.f90bounds.a[11] + this.f90bounds.a[4])));
            IF jr90exc # NIL THEN RETURN END;
            IF (l90tab < jm90size9009090h9090cArrayList(this.f90groups)) THEN
                this.f90page := l90tab;
                this.f90offset := 0;
            END;
            IF jr90exc # NIL THEN RETURN END;
            RETURN;
        END;
        IF jr90exc # NIL THEN RETURN END;
        l90size := GDShopDialog9090u90visibleCount9009090h(this.jself);
        IF jr90exc # NIL THEN RETURN END;
        IF (l90size > GDShopDialog9090u90capacity9009090h(this.jself)) THEN
            l90edge := (((l90x >= (this.f90bounds.a[0] - 66)) & (l90x < this.f90bounds.a[0])) & (l90y >= this.f90bounds.a[6]));
            IF jr90exc # NIL THEN RETURN END;
            IF (jm90justPressed9019090hT9090cGDInstructionState(l90state90j1, jr90str("Up")) OR ((l90edge & (l90y < jr90idiv(this.f90bounds.a[1], 2))))) THEN
                this.f90offset := Math9090s90max9029090hII(0, (this.f90offset - GDShopDialog9090u90columns9009090h(this.jself)));
                IF jr90exc # NIL THEN RETURN END;
                RETURN;
            END;
            IF jr90exc # NIL THEN RETURN END;
            IF (jm90justPressed9019090hT9090cGDInstructionState(l90state90j1, jr90str("Down")) OR l90edge) THEN
                IF ((this.f90offset + GDShopDialog9090u90capacity9009090h(this.jself)) < l90size) THEN
                    this.f90offset := (this.f90offset + GDShopDialog9090u90columns9009090h(this.jself));
                    IF jr90exc # NIL THEN RETURN END;
                END;
                IF jr90exc # NIL THEN RETURN END;
                RETURN;
            END;
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        IF ((l90x < 0) OR (l90y < 0)) THEN
            RETURN;
        END;
        IF jr90exc # NIL THEN RETURN END;
        l90available := 0;
        jfit90N102808 := jm90iterator9009090h(this.f90items);
        IF jr90exc # NIL THEN RETURN END;
        jfi90N102808 := 0;
        jbrk90N102808 := FALSE;
        LOOP
            IF ~jm90hasNext9009090h9090cIterator(jfit90N102808) THEN EXIT END;
            IF jr90exc # NIL THEN RETURN END;
            LOOP
                l90item := jm90next9009090h9090cIterator(jfit90N102808);
                IF jr90exc # NIL THEN RETURN END;
            IF (~GDShopDialog9090u90current9019090hO(this.jself, l90item)) THEN
                EXIT;
            END;
            IF jr90exc # NIL THEN RETURN END;
            l90index := (jr90postincI(l90available) - this.f90offset);
            IF jr90exc # NIL THEN RETURN END;
            IF (l90index < 0) THEN
                EXIT;
            END;
            IF jr90exc # NIL THEN RETURN END;
            IF (l90index >= GDShopDialog9090u90capacity9009090h(this.jself)) THEN
                jbrk90N102808 := TRUE; EXIT;
            END;
            IF jr90exc # NIL THEN RETURN END;
            l90left := GDShopDialog9090u90left9019090hI(this.jself, l90index);
            IF jr90exc # NIL THEN RETURN END;
            l90top := GDShopDialog9090u90top9019090hI(this.jself, l90index);
            IF jr90exc # NIL THEN RETURN END;
            IF ((((l90x >= l90left) & (l90x < (l90left + this.f90bounds.a[7]))) & (l90y >= l90top)) & (l90y < (l90top + GDShopDialog9090u90rowHeight9009090h(this.jself)))) THEN
                GDShopDialog9090u90spendTokens9019090hO(this.jself, l90item);
                IF jr90exc # NIL THEN RETURN END;
                RETURN;
            END;
            IF jr90exc # NIL THEN RETURN END;
                EXIT;
            END;
            IF jbrk90N102808 THEN EXIT END;
        END;
END m90input9029090pOO90rV;
(*jparams GDShopDialog__m_glyph_5__pOTIII_rV Graphics,String,_,_,_*)
PROCEDURE (VAR this: GDShopDialogDesc) m90glyph9059090pOTIII90rV*(l90g: Object; l90key: Object; l90x: INTEGER; l90y: INTEGER; l90size: INTEGER);
BEGIN
        IF jm90containsKey9019090hT9090cHashMap(this.f90icons, l90key) THEN
            jm90draw9069090hOIIIII(jr90elemObjArray(jr90toObjArray(jm90get9019090hT9090cHashMap(this.f90icons, l90key)), 0), l90g, l90x, l90y, 0, l90size, l90size);
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90glyph9059090pOTIII90rV;
(*jparams GDShopDialog__m_paintRow_4__pOOII_rV Graphics,GDShopDialog_Item,_,_*)
PROCEDURE (VAR this: GDShopDialogDesc) m90paintRow9049090pOOII90rV*(l90g: Object; l90item: Object; l90left: INTEGER; l90top: INTEGER);
  VAR
    l90w: INTEGER;
    l90h: INTEGER;
    l90state90j2: Object;
    l90center: INTEGER;
  PROCEDURE ^ jif90N103805(): INTEGER;
  PROCEDURE ^ jif90N103854(): Object;
  PROCEDURE ^ jif90N103873(): Object;
  PROCEDURE ^ jif90N1039941(): Object;
  PROCEDURE ^ jif90N104001(): Object;
  PROCEDURE ^ jif90N104653(): Object;
  PROCEDURE ^ jif90N105000(): INTEGER;
  PROCEDURE jif90N103805(): INTEGER;
  BEGIN
    IF jgetf90locked9090cGDShopDialog90Item(l90item) THEN RETURN 5258068 ELSE RETURN 2637662 END;
  END jif90N103805;
  PROCEDURE jif90N103854(): Object;
  BEGIN
    IF jgetf90locked9090cGDShopDialog90Item(l90item) THEN RETURN jgetf90lockReason9090cGDShopDialog90Item(l90item) ELSE RETURN jif90N103873() END;
  END jif90N103854;
  PROCEDURE jif90N103873(): Object;
  BEGIN
    IF jm90maxed9009090h9090cGDShopDialog90Item(l90item) THEN RETURN (jif90N1039941()) ELSE RETURN jr90concat(jr90concat(jr90strI(jm90price9009090h9090cGDShopDialog90Item(l90item)), jr90str(" ")), jgetf90currency9090cGDShopDialog90Item(l90item)) END;
  END jif90N103873;
  PROCEDURE jif90N1039941(): Object;
  BEGIN
    IF jm90equals9019090hO9090cString(jgetf90id9090cGDShopDialog90Item(l90item), GDShopDialog9090u90equipped9019090hT(this.jself, jgetf90category9090cGDShopDialog90Item(l90item))) THEN RETURN jr90str("Equipped") ELSE RETURN jif90N104001() END;
  END jif90N1039941;
  PROCEDURE jif90N104001(): Object;
  BEGIN
    IF jgetf90equip9090cGDShopDialog90Item(l90item) THEN RETURN jr90str("Equip") ELSE RETURN jr90str("Owned") END;
  END jif90N104001;
  PROCEDURE jif90N104653(): Object;
  BEGIN
    IF (jgetf90max9090cGDShopDialog90Item(l90item) > 1) THEN RETURN jr90concat(jr90concat(jr90concat(jr90str("   "), jr90strI(jgetf90level9090cGDShopDialog90Item(l90item))), jr90str("/")), jr90strI(jgetf90max9090cGDShopDialog90Item(l90item))) ELSE RETURN jr90str("") END;
  END jif90N104653;
  PROCEDURE jif90N105000(): INTEGER;
  BEGIN
    IF jgetf90locked9090cGDShopDialog90Item(l90item) THEN RETURN 8276067 ELSE RETURN 1798752 END;
  END jif90N105000;
BEGIN
        l90w := this.f90bounds.a[7];
        l90h := GDShopDialog9090u90rowHeight9009090h(this.jself);
        IF jr90exc # NIL THEN RETURN END;
        GDSettingsDialog9090s90box9069090hOIIIII(l90g, l90left, l90top, l90w, l90h, jif90N103805());
        IF jr90exc # NIL THEN RETURN END;
        l90state90j2 := jif90N103854();
        IF jr90exc # NIL THEN RETURN END;
        IF (GDShopDialog9090u90columns9009090h(this.jself) = 1) THEN
            GDShopDialog9090u90glyph9059090hOTIII(this.jself, l90g, jgetf90icon9090cGDShopDialog90Item(l90item), (l90left + 14), (l90top + jr90idiv(((l90h - 54)), 2)), 54);
            IF jr90exc # NIL THEN RETURN END;
            GDSettingsDialog9090s90text9059090hOTIII(l90g, jr90concat(jgetf90title9090cGDShopDialog90Item(l90item), (jif90N104653())), (l90left + 86), (l90top + jr90idiv(l90h, 3)), 16777215);
            IF jr90exc # NIL THEN RETURN END;
            GDSettingsDialog9090s90text9059090hOTIII(l90g, jgetf90description9090cGDShopDialog90Item(l90item), (l90left + 86), (l90top + jr90idiv((2 * l90h), 3)), 10077423);
            IF jr90exc # NIL THEN RETURN END;
            GDSettingsDialog9090s90box9069090hOIIIII(l90g, ((l90left + l90w) - 177), (l90top + 16), 158, (l90h - 32), jif90N105000());
            IF jr90exc # NIL THEN RETURN END;
            GDSettingsDialog9090s90center9049090hOTII(l90g, l90state90j2, ((l90left + l90w) - 98), (l90top + jr90idiv(l90h, 2)));
            IF jr90exc # NIL THEN RETURN END;
        ELSE
            l90center := (l90left + jr90idiv(l90w, 2));
            IF jr90exc # NIL THEN RETURN END;
            GDShopDialog9090u90glyph9059090hOTIII(this.jself, l90g, jgetf90icon9090cGDShopDialog90Item(l90item), (l90center - 40), (l90top + 22), 80);
            IF jr90exc # NIL THEN RETURN END;
            GDSettingsDialog9090s90center9049090hOTII(l90g, jgetf90title9090cGDShopDialog90Item(l90item), l90center, (l90top + 122));
            IF jr90exc # NIL THEN RETURN END;
            GDSettingsDialog9090s90box9069090hOIIIII(l90g, (l90left + 8), ((l90top + l90h) - 63), (l90w - 16), 50, 1798752);
            IF jr90exc # NIL THEN RETURN END;
            GDSettingsDialog9090s90center9049090hOTII(l90g, l90state90j2, l90center, ((l90top + l90h) - 38));
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90paintRow9049090pOOII90rV;
(*jparams GDShopDialog__s_paintNotice_4__pOIIT Graphics,_,_,String*)
PROCEDURE GDShopDialog9090s90paintNotice9049090pOIIT*(l90g: Object; l90x: INTEGER; l90y: INTEGER; l90message: Object);
  VAR
    l90font: Object;
    l90color: INTEGER;
    l90w: INTEGER;
    jres90N105345: Object;
    jexc90N105345: Object;
    jtbrk90N105345: BOOLEAN;
    jtcont90N105345: BOOLEAN;
  PROCEDURE jtry90N105345();
  BEGIN
            jm90setFont9019090hO9090cGraphics(l90g, Font9090s90getFont9039090hIII(Font9090sget90FACE90SYSTEM(), Font9090sget90STYLE90BOLD(), 26));
            IF jr90exc # NIL THEN RETURN END;
            l90w := (jm90stringWidth9019090hT9090cFont(jm90getFont9009090h9090cGraphics(l90g), l90message) + 22);
            IF jr90exc # NIL THEN RETURN END;
            GDSettingsDialog9090s90box9069090hOIIIII(l90g, (l90x - jr90idiv(l90w, 2)), (l90y - 20), l90w, 40, 1586510);
            IF jr90exc # NIL THEN RETURN END;
            GDSettingsDialog9090s90center9049090hOTII(l90g, l90message, l90x, l90y);
            IF jr90exc # NIL THEN RETURN END;
  END jtry90N105345;
BEGIN
    GDShopDialog9090clinit();
    IF jr90exc # NIL THEN RETURN END;
        l90font := jm90getFont9009090h9090cGraphics(l90g);
        IF jr90exc # NIL THEN RETURN END;
        l90color := jm90getColor9009090h9090cGraphics(l90g);
        IF jr90exc # NIL THEN RETURN END;
        jtbrk90N105345 := FALSE; jtcont90N105345 := FALSE; jres90N105345 := NIL;
        jtry90N105345(); jres90N105345 := jr90takeExc();
        IF jres90N105345 # NIL THEN
            jexc90N105345 := jr90excObj(jres90N105345);
            IF jr90exc # NIL THEN RETURN END;
            IF TRUE THEN
            jm90setFont9019090hO9090cGraphics(l90g, l90font);
            IF jr90exc # NIL THEN RETURN END;
            jm90setColor9019090hI9090cGraphics(l90g, l90color);
            IF jr90exc # NIL THEN RETURN END;
                jr90throw(jres90N105345);
                IF jr90exc # NIL THEN RETURN END;
            END;
        END;
            jm90setFont9019090hO9090cGraphics(l90g, l90font);
            IF jr90exc # NIL THEN RETURN END;
            jm90setColor9019090hI9090cGraphics(l90g, l90color);
            IF jr90exc # NIL THEN RETURN END;
END GDShopDialog9090s90paintNotice9049090pOIIT;
(*jparams GDShopDialog__m_paint_3__pOII_rV Graphics,_,_*)
PROCEDURE (VAR this: GDShopDialogDesc) m90paint9039090pOII90rV*(l90g: Object; l90x: INTEGER; l90y: INTEGER);
  VAR
    l90original: Object;
    l90color: INTEGER;
    l90width: INTEGER;
    l90height: INTEGER;
    l90tab: INTEGER;
    l90i: INTEGER;
    l90available: INTEGER;
    l90index: INTEGER;
    l90item: Object;
    l90count: INTEGER;
    l90edge90j1: INTEGER;
    jbrk90N1078997: BOOLEAN;
    jfi90N1078997: INTEGER;
    jfit90N1078997: Object;
    jres90N106040: Object;
    jexc90N106040: Object;
    jtbrk90N106040: BOOLEAN;
    jtcont90N106040: BOOLEAN;
    jret: BOOLEAN;
  PROCEDURE ^ jif90N107584(): INTEGER;
  PROCEDURE ^ jtry90N106040();
  PROCEDURE jif90N107584(): INTEGER;
  BEGIN
    IF (this.f90page = l90i) THEN RETURN 3503274 ELSE RETURN 3295075 END;
  END jif90N107584;
  PROCEDURE jtry90N106040();
  BEGIN
            jm90setFont9019090hO9090cGraphics(l90g, Font9090s90getFont9039090hIII(Font9090sget90FACE90SYSTEM(), Font9090sget90STYLE90BOLD(), 22));
            IF jr90exc # NIL THEN RETURN END;
            IF this.f90counter THEN
                GDSettingsDialog9090s90box9069090hOIIIII(l90g, (l90x + 5), (l90y + 5), (l90width - 10), (l90height - 10), 1452356);
                IF jr90exc # NIL THEN RETURN END;
                GDShopDialog9090u90glyph9059090hOTIII(this.jself, l90g, this.f90title, (l90x + 13), (l90y + 7), 32);
                IF jr90exc # NIL THEN RETURN END;
                GDSettingsDialog9090s90text9059090hOTIII(l90g, Integer9090s90toString9019090hI(this.f90amount), (l90x + 51), (l90y + jr90idiv(l90height, 2)), 16777215);
                IF jr90exc # NIL THEN RETURN END;
                jret := TRUE; RETURN;
            END;
            GDSettingsDialog9090s90box9069090hOIIIII(l90g, (l90x + 15), (l90y + 15), (l90width - 30), (l90height - 30), 1582650);
            IF jr90exc # NIL THEN RETURN END;
            jm90setFont9019090hO9090cGraphics(l90g, Font9090s90getFont9039090hIII(Font9090sget90FACE90SYSTEM(), Font9090sget90STYLE90BOLD(), 30));
            IF jr90exc # NIL THEN RETURN END;
            GDSettingsDialog9090s90text9059090hOTIII(l90g, this.f90title, (l90x + this.f90bounds.a[5]), (l90y + 64), 16777215);
            IF jr90exc # NIL THEN RETURN END;
            jm90setFont9019090hO9090cGraphics(l90g, Font9090s90getFont9039090hIII(Font9090sget90FACE90SYSTEM(), Font9090sget90STYLE90BOLD(), 22));
            IF jr90exc # NIL THEN RETURN END;
            GDSettingsDialog9090s90text9059090hOTIII(l90g, jr90concat(jr90concat(jr90concat(jr90str("Coins "), jr90strI(GDShopDialog9090u90money9019090hT(this.jself, jr90str("Coins")))), jr90str("     Gems ")), jr90strI(GDShopDialog9090u90money9019090hT(this.jself, jr90str("Gems")))), (l90x + jr90idiv(l90width, 2)), (l90y + 64), 16440183);
            IF jr90exc # NIL THEN RETURN END;
            GDSettingsDialog9090s90box9069090hOIIIII(l90g, (l90x + this.f90bounds.a[13]), (l90y + this.f90bounds.a[14]), this.f90bounds.a[15], this.f90bounds.a[16], 10175844);
            IF jr90exc # NIL THEN RETURN END;
            GDSettingsDialog9090s90center9049090hOTII(l90g, jr90str("X"), ((l90x + this.f90bounds.a[13]) + jr90idiv(this.f90bounds.a[15], 2)), ((l90y + this.f90bounds.a[14]) + jr90idiv(this.f90bounds.a[16], 2)));
            IF jr90exc # NIL THEN RETURN END;
            IF (jm90size9009090h9090cArrayList(this.f90groups) > 1) THEN
                l90i := 0;
                WHILE (l90i < jm90size9009090h9090cArrayList(this.f90groups)) DO
                    IF jr90exc # NIL THEN RETURN END;
                    l90tab := ((l90x + this.f90bounds.a[9]) + (l90i * ((this.f90bounds.a[11] + this.f90bounds.a[4]))));
                    IF jr90exc # NIL THEN RETURN END;
                    GDSettingsDialog9090s90box9069090hOIIIII(l90g, l90tab, (l90y + this.f90bounds.a[10]), this.f90bounds.a[11], this.f90bounds.a[12], jif90N107584());
                    IF jr90exc # NIL THEN RETURN END;
                    GDSettingsDialog9090s90center9049090hOOII(l90g, jm90get9019090hI9090cArrayList(this.f90groups, l90i), (l90tab + jr90idiv(this.f90bounds.a[11], 2)), ((l90y + this.f90bounds.a[10]) + jr90idiv(this.f90bounds.a[12], 2)));
                    IF jr90exc # NIL THEN RETURN END;
                    l90i := l90i + 1;
                END;
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            l90available := 0;
            jfit90N1078997 := jm90iterator9009090h(this.f90items);
            IF jr90exc # NIL THEN RETURN END;
            jfi90N1078997 := 0;
            jbrk90N1078997 := FALSE;
            LOOP
                IF ~jm90hasNext9009090h9090cIterator(jfit90N1078997) THEN EXIT END;
                IF jr90exc # NIL THEN RETURN END;
                LOOP
                    l90item := jm90next9009090h9090cIterator(jfit90N1078997);
                    IF jr90exc # NIL THEN RETURN END;
                IF (~GDShopDialog9090u90current9019090hO(this.jself, l90item)) THEN
                    EXIT;
                END;
                IF jr90exc # NIL THEN RETURN END;
                l90index := (jr90postincI(l90available) - this.f90offset);
                IF jr90exc # NIL THEN RETURN END;
                IF (l90index < 0) THEN
                    EXIT;
                END;
                IF jr90exc # NIL THEN RETURN END;
                IF (l90index >= GDShopDialog9090u90capacity9009090h(this.jself)) THEN
                    jbrk90N1078997 := TRUE; EXIT;
                END;
                IF jr90exc # NIL THEN RETURN END;
                GDShopDialog9090u90paintRow9049090hOOII(this.jself, l90g, l90item, (l90x + GDShopDialog9090u90left9019090hI(this.jself, l90index)), (l90y + GDShopDialog9090u90top9019090hI(this.jself, l90index)));
                IF jr90exc # NIL THEN RETURN END;
                    EXIT;
                END;
                IF jbrk90N1078997 THEN EXIT END;
            END;
            l90count := GDShopDialog9090u90visibleCount9009090h(this.jself);
            IF jr90exc # NIL THEN RETURN END;
            IF (l90count > GDShopDialog9090u90capacity9009090h(this.jself)) THEN
                l90edge90j1 := ((l90x + l90width) - 61);
                IF jr90exc # NIL THEN RETURN END;
                GDSettingsDialog9090s90box9069090hOIIIII(l90g, l90edge90j1, (l90y + this.f90bounds.a[6]), 39, 50, 3239599);
                IF jr90exc # NIL THEN RETURN END;
                GDSettingsDialog9090s90center9049090hOTII(l90g, jr90str("^"), (l90edge90j1 + 20), ((l90y + this.f90bounds.a[6]) + 25));
                IF jr90exc # NIL THEN RETURN END;
                GDSettingsDialog9090s90box9069090hOIIIII(l90g, l90edge90j1, ((l90y + l90height) - 89), 39, 50, 3239599);
                IF jr90exc # NIL THEN RETURN END;
                GDSettingsDialog9090s90center9049090hOTII(l90g, jr90str("v"), (l90edge90j1 + 20), ((l90y + l90height) - 64));
                IF jr90exc # NIL THEN RETURN END;
                GDSettingsDialog9090s90text9059090hOTIII(l90g, jr90concat(jr90concat(jr90concat(jr90concat(jr90strI(((this.f90offset + 1))), jr90str(" - ")), jr90strI(Math9090s90min9029090hII(l90count, (this.f90offset + GDShopDialog9090u90capacity9009090h(this.jself))))), jr90str(" / ")), jr90strI(l90count)), (l90x + this.f90bounds.a[5]), (l90y + 139), 11919103);
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
  END jtry90N106040;
BEGIN
        l90original := jm90getFont9009090h9090cGraphics(l90g);
        IF jr90exc # NIL THEN RETURN END;
        l90color := jm90getColor9009090h9090cGraphics(l90g);
        IF jr90exc # NIL THEN RETURN END;
        l90width := this.f90bounds.a[0];
        l90height := this.f90bounds.a[1];
        jtbrk90N106040 := FALSE; jtcont90N106040 := FALSE; jres90N106040 := NIL;
        jtry90N106040(); jres90N106040 := jr90takeExc();
        IF jres90N106040 # NIL THEN
            jexc90N106040 := jr90excObj(jres90N106040);
            IF jr90exc # NIL THEN RETURN END;
            IF TRUE THEN
            jm90setFont9019090hO9090cGraphics(l90g, l90original);
            IF jr90exc # NIL THEN RETURN END;
            jm90setColor9019090hI9090cGraphics(l90g, l90color);
            IF jr90exc # NIL THEN RETURN END;
                jr90throw(jres90N106040);
                IF jr90exc # NIL THEN RETURN END;
            END;
        END;
            jm90setFont9019090hO9090cGraphics(l90g, l90original);
            IF jr90exc # NIL THEN RETURN END;
            jm90setColor9019090hI9090cGraphics(l90g, l90color);
            IF jr90exc # NIL THEN RETURN END;
        IF jret THEN RETURN END;
END m90paint9039090pOII90rV;

(*jclass GDShopDialog_Item extends Object*)
(*jouter GDShopDialog_Item GDShopDialog static*)
TYPE
  GDShopDialog90Item* = POINTER TO GDShopDialog90ItemDesc;
  GDShopDialog90ItemDesc* = RECORD (ObjectDesc)
    f90id*: Object;
    f90title*: Object;
    f90description*: Object;
    f90icon*: Object;
    f90category*: Object;
    f90base*: INTEGER;
    f90currency*: Object;
    f90lockReason*: Object;
    f90multiplier*: LONGREAL;
    f90level*: INTEGER;
    f90max*: INTEGER;
    f90equip*: BOOLEAN;
    f90locked*: BOOLEAN;
  END;
VAR
  GDShopDialog90Item9090sinit: BOOLEAN;
PROCEDURE GDShopDialog90Item9090clinit*();
BEGIN
    IF GDShopDialog90Item9090sinit THEN RETURN END;
    GDShopDialog90Item9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GDShopDialog90Item9090clinit;
PROCEDURE GDShopDialog90Item9090initFields*(this: GDShopDialog90Item);
BEGIN
    this.f90currency := jr90str("Coins");
    IF jr90exc # NIL THEN RETURN END;
    this.f90lockReason := jr90str("");
    IF jr90exc # NIL THEN RETURN END;
    this.f90multiplier := 1.0D0;
    this.f90max := 1;
END GDShopDialog90Item9090initFields;
PROCEDURE GDShopDialog90Item9090init9069090pTTTITT*(this: GDShopDialog90Item; l90id: Object; l90title: Object; l90description: Object; l90price: INTEGER; l90icon: Object; l90category: Object);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDShopDialog90Item9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
            this.f90id := l90id;
            this.f90title := l90title;
            this.f90description := l90description;
            this.f90base := Math9090s90max9029090hII(0, l90price);
            IF jr90exc # NIL THEN RETURN END;
            this.f90icon := l90icon;
            this.f90category := l90category;
END GDShopDialog90Item9090init9069090pTTTITT;
PROCEDURE GDShopDialog90Item9090new9069090pTTTITT*(l90id: Object; l90title: Object; l90description: Object; l90price: INTEGER; l90icon: Object; l90category: Object): Object;
  VAR this: GDShopDialog90Item;
BEGIN
    GDShopDialog90Item9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDShopDialog90Item9090init9069090pTTTITT(this, l90id, l90title, l90description, l90price, l90icon, l90category);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDShopDialog90Item9090new9069090pTTTITT;
PROCEDURE (VAR this: GDShopDialog90ItemDesc) m90price9009090p90rI*(): INTEGER;
BEGIN
            RETURN jr90l2i(Math9090s90min9029090hIU(Integer9090sget90MAX90VALUE(), Math9090s90round9019090hD((jr90d(jr90d(this.f90base)) * Math9090s90pow9029090hDI(this.f90multiplier, this.f90level)))));
    RETURN 0;
END m90price9009090p90rI;
PROCEDURE (VAR this: GDShopDialog90ItemDesc) m90maxed9009090p90rZ*(): BOOLEAN;
BEGIN
            RETURN ((this.f90max > 0) & (this.f90level >= this.f90max));
    RETURN FALSE;
END m90maxed9009090p90rZ;

