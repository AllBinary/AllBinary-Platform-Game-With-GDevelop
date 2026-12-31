(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.canvas*)

(*jclass GDQuestUI extends Object*)
TYPE
  GDQuestUI* = POINTER TO GDQuestUIDesc;
  GDQuestUIDesc* = RECORD (ObjectDesc)
    f90items*: Object;
    f90enabled*: BOOLEAN;
  END;
VAR
  GDQuestUI9090sinit: BOOLEAN;
PROCEDURE GDQuestUI9090clinit*();
BEGIN
    IF GDQuestUI9090sinit THEN RETURN END;
    GDQuestUI9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GDQuestUI9090clinit;
PROCEDURE GDQuestUI9090initFields*(this: GDQuestUI);
BEGIN
    this.f90items := LinkedHashMap9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
END GDQuestUI9090initFields;
PROCEDURE GDQuestUI9090init9009090p*(this: GDQuestUI);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDQuestUI9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
END GDQuestUI9090init9009090p;
PROCEDURE GDQuestUI9090new9009090p*(): Object;
  VAR this: GDQuestUI;
BEGIN
    GDQuestUI9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDQuestUI9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDQuestUI9090new9009090p;
(*jparams GDQuestUI__m_panel_5__pTTTII_rO String,String,String,_,_*)
PROCEDURE (VAR this: GDQuestUIDesc) m90panel9059090pTTTII90rO*(l90type: Object; l90title: Object; l90inventory: Object; l90w: INTEGER; l90h: INTEGER): Object;
BEGIN
        this.f90enabled := TRUE;
        RETURN Panel9090new9069090hOTTTII(this.jself, l90type, l90title, l90inventory, l90w, l90h);
    RETURN NIL;
END m90panel9059090pTTTII90rO;
PROCEDURE (VAR this: GDQuestUIDesc) m90reset9009090p90rV*();
BEGIN
        jm90clear9009090h9090cLinkedHashMap(this.f90items);
        IF jr90exc # NIL THEN RETURN END;
        this.f90enabled := FALSE;
END m90reset9009090p90rV;
(*jparams GDQuestUI__m_quantity_4__pOTTI_rV GDInstruction,String,String,_*)
PROCEDURE (VAR this: GDQuestUIDesc) m90quantity9049090pOTTI90rV*(l90data: Object; l90inventory: Object; l90id: Object; l90count: INTEGER);
  VAR
    l90total: INTEGER;
BEGIN
        IF (~jm90containsKey9019090hT9090cLinkedHashMap(this.f90items, l90id)) THEN
            jm90put9029090hTO9090cLinkedHashMap(this.f90items, l90id, GDQuestUI90Item9090new9029090hTZ(l90id, FALSE));
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        l90total := Math9090s90max9029090hII(0, l90count);
        IF jr90exc # NIL THEN RETURN END;
        jr90setget(jgetf90count(jm90get9019090hT9090cLinkedHashMap(this.f90items, l90id)), l90total);
        IF jr90exc # NIL THEN RETURN END;
        jm90set9039090hOTI9090cGDInstructionVariables(jgetf90variables9090cGDInstruction(l90data), jgetf90scene9090cGDInstruction(l90data), jr90concat(jr90concat(jr90concat(jr90concat(jr90str("Inventories."), l90inventory), jr90str(".")), l90id), jr90str(".Count")), l90total);
        IF jr90exc # NIL THEN RETURN END;
END m90quantity9049090pOTTI90rV;
(*jparams GDQuestUI__m_process_2__pOT_rZ GDInstruction,String*)
PROCEDURE (VAR this: GDQuestUIDesc) m90process9029090pOT90rZ*(l90data: Object; l90instruction: Object): BOOLEAN;
  VAR
    l90id: Object;
    l90current: INTEGER;
    l90item: Object;
    l90accepted: BOOLEAN;
    l90operation: Object;
    l90layer: Object;
    jfi90N1079932: INTEGER;
    jfit90N1079932: Object;
  PROCEDURE ^ jif90N107261(): INTEGER;
  PROCEDURE ^ jif90N107437(): INTEGER;
  PROCEDURE jif90N107261(): INTEGER;
  BEGIN
    IF jm90containsKey9019090hT9090cLinkedHashMap(this.f90items, l90id) THEN RETURN jgetf90count(jm90get9019090hT9090cLinkedHashMap(this.f90items, l90id)) ELSE RETURN 0 END;
  END jif90N107261;
  PROCEDURE jif90N107437(): INTEGER;
  BEGIN
    IF jm90endsWith9019090hT9090cString(l90instruction, jr90str("RemoveItem")) THEN RETURN (-1) ELSE RETURN jr90d2i(jm90n9019090hI9090cGDInstruction(l90data, 3)) END;
  END jif90N107437;
BEGIN
        IF jm90equals9019090hT9090cString(jr90str("InventoryUI::DefineItem"), l90instruction) THEN
            jm90put9029090hTO9090cLinkedHashMap(this.f90items, jm90text9019090hT9090cGDInstruction(l90data, jm90p9019090hI9090cGDInstruction(l90data, 1)), GDQuestUI90Item9090new9029090hTZ(jm90text9019090hT9090cGDInstruction(l90data, jm90p9019090hI9090cGDInstruction(l90data, 2)), jm90equals9019090hT9090cString(jr90str("Consumable"), jm90text9019090hT9090cGDInstruction(l90data, jm90p9019090hI9090cGDInstruction(l90data, 5)))));
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        IF jm90equals9019090hT9090cString(jr90str("Inventories::SetItemCount"), l90instruction) THEN
            GDQuestUI9090u90quantity9049090hOTTI(this.jself, l90data, jm90text9019090hT9090cGDInstruction(l90data, jm90p9019090hI9090cGDInstruction(l90data, 3)), jm90text9019090hT9090cGDInstruction(l90data, jm90p9019090hI9090cGDInstruction(l90data, 4)), jr90d2i(jm90n9019090hI9090cGDInstruction(l90data, 2)));
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        IF (jm90equals9019090hT9090cString(jr90str("InventoryUI::AddItems"), l90instruction) OR jm90equals9019090hT9090cString(jr90str("Inventories::RemoveItem"), l90instruction)) THEN
            l90id := jm90text9019090hT9090cGDInstruction(l90data, jm90p9019090hI9090cGDInstruction(l90data, 2));
            IF jr90exc # NIL THEN RETURN FALSE END;
            l90current := jif90N107261();
            IF jr90exc # NIL THEN RETURN FALSE END;
            GDQuestUI9090u90quantity9049090hOTTI(this.jself, l90data, jm90text9019090hT9090cGDInstruction(l90data, jm90p9019090hI9090cGDInstruction(l90data, 1)), l90id, (l90current + (jif90N107437())));
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        IF jm90equals9019090hT9090cString(jr90str("Inventories::SetIsItemEquipped"), l90instruction) THEN
            l90item := jm90get9019090hT9090cLinkedHashMap(this.f90items, jm90text9019090hT9090cGDInstruction(l90data, jm90p9019090hI9090cGDInstruction(l90data, 2)));
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF (l90item = NIL) THEN
                RETURN FALSE;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            jr90setget(jgetf90equipped9090cGDQuestUI90Item(l90item), jm90equalsIgnoreCase9019090hT9090cString(jr90str("yes"), jm90p9019090hI9090cGDInstruction(l90data, 3)));
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        jm90collect9029090hTO9090cGDInstruction(l90data, jm90p9019090hI9090cGDInstruction(l90data, 0), jgetf90selection9090cGDInstruction(l90data));
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90accepted := FALSE;
        l90operation := jm90substring9019090hI9090cString(l90instruction, (jm90lastIndexOf9019090hT9090cString(l90instruction, jr90str("::")) + 2));
        IF jr90exc # NIL THEN RETURN FALSE END;
        jfit90N1079932 := jm90iterator9009090h(jgetf90selection9090cGDInstruction(l90data));
        IF jr90exc # NIL THEN RETURN FALSE END;
        jfi90N1079932 := 0;
        LOOP
            IF ~jm90hasNext9009090h9090cIterator(jfit90N1079932) THEN EXIT END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            l90layer := jm90next9009090h9090cIterator(jfit90N1079932);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF (jgetf90questPanel9090cGDGameLayer(l90layer) # Panel9090sget90EMPTY()) THEN
                l90accepted := (l90accepted OR jm90process9039090hOOT9090cPanel(jgetf90questPanel9090cGDGameLayer(l90layer), l90data, l90layer, l90operation));
                IF jr90exc # NIL THEN RETURN FALSE END;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
        END;
        RETURN l90accepted;
    RETURN FALSE;
END m90process9029090pOT90rZ;

(*jclass Task extends Object*)
(*jouter Task GDQuestUI static*)
TYPE
  Task* = POINTER TO TaskDesc;
  TaskDesc* = RECORD (ObjectDesc)
    f90title*: Object;
    f90target*: INTEGER;
    f90reward*: INTEGER;
    f90progress*: INTEGER;
    f90claimed*: BOOLEAN;
  END;
VAR
  Task9090sinit: BOOLEAN;
PROCEDURE Task9090clinit*();
BEGIN
    IF Task9090sinit THEN RETURN END;
    Task9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END Task9090clinit;
PROCEDURE Task9090initFields*(this: Task);
BEGIN
END Task9090initFields;
PROCEDURE Task9090init9039090pTII*(this: Task; l90title: Object; l90target: INTEGER; l90reward: INTEGER);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    Task9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
            this.f90title := l90title;
            this.f90target := Math9090s90max9029090hII(1, l90target);
            IF jr90exc # NIL THEN RETURN END;
            this.f90reward := l90reward;
END Task9090init9039090pTII;
PROCEDURE Task9090new9039090pTII*(l90title: Object; l90target: INTEGER; l90reward: INTEGER): Object;
  VAR this: Task;
BEGIN
    Task9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    Task9090init9039090pTII(this, l90title, l90target, l90reward);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END Task9090new9039090pTII;

(*jclass GDQuestUI_Item extends Object*)
(*jouter GDQuestUI_Item GDQuestUI static*)
TYPE
  GDQuestUI90Item* = POINTER TO GDQuestUI90ItemDesc;
  GDQuestUI90ItemDesc* = RECORD (ObjectDesc)
    f90name*: Object;
    f90consumable*: BOOLEAN;
    f90count*: INTEGER;
    f90equipped*: BOOLEAN;
  END;
VAR
  GDQuestUI90Item9090sinit: BOOLEAN;
PROCEDURE GDQuestUI90Item9090clinit*();
BEGIN
    IF GDQuestUI90Item9090sinit THEN RETURN END;
    GDQuestUI90Item9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GDQuestUI90Item9090clinit;
PROCEDURE GDQuestUI90Item9090initFields*(this: GDQuestUI90Item);
BEGIN
END GDQuestUI90Item9090initFields;
PROCEDURE GDQuestUI90Item9090init9029090pTZ*(this: GDQuestUI90Item; l90name: Object; l90consumable: BOOLEAN);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDQuestUI90Item9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
            this.f90name := l90name;
            this.f90consumable := l90consumable;
END GDQuestUI90Item9090init9029090pTZ;
PROCEDURE GDQuestUI90Item9090new9029090pTZ*(l90name: Object; l90consumable: BOOLEAN): Object;
  VAR this: GDQuestUI90Item;
BEGIN
    GDQuestUI90Item9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDQuestUI90Item9090init9029090pTZ(this, l90name, l90consumable);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDQuestUI90Item9090new9029090pTZ;

(*jclass Panel extends Object*)
(*jouter Panel GDQuestUI static*)
TYPE
  Panel* = POINTER TO PanelDesc;
  PanelDesc* = RECORD (ObjectDesc)
    f90ui*: Object;
    f90type*: Object;
    f90title*: Object;
    f90inventory*: Object;
    f90width*: INTEGER;
    f90height*: INTEGER;
    f90tasks*: Object;
    f90opened*: BOOLEAN;
    f90interactive*: BOOLEAN;
    f90closed*: LONGINT;
    f90used*: LONGINT;
    f90claimed*: LONGINT;
    f90sampled*: LONGINT;
    f90banner*: Object;
    f90until*: LONGINT;
    f90previousScale*: LONGREAL;
    f90markerX*: INTEGER;
    f90markerY*: INTEGER;
    f90pointing*: BOOLEAN;
  END;
VAR
  Panel9090sinit: BOOLEAN;
  Panel9090sv90EMPTY*: Object;
PROCEDURE Panel9090sget90EMPTY*(): Object; BEGIN Panel9090clinit(); RETURN Panel9090sv90EMPTY END Panel9090sget90EMPTY;
PROCEDURE Panel9090sset90EMPTY*(v: Object): Object; BEGIN Panel9090clinit(); Panel9090sv90EMPTY := v; RETURN v END Panel9090sset90EMPTY;
PROCEDURE Panel9090clinit*();
BEGIN
    IF Panel9090sinit THEN RETURN END;
    Panel9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
    Panel9090sv90EMPTY := Panel9090new9069090hOTTTII(GDQuestUI9090new9009090h(), jr90str(""), jr90str(""), jr90str(""), 0, 0);
    IF jr90exc # NIL THEN RETURN END;
END Panel9090clinit;
PROCEDURE Panel9090initFields*(this: Panel);
BEGIN
    this.f90tasks := LinkedHashMap9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90interactive := TRUE;
    this.f90closed := (-1);
    IF jr90exc # NIL THEN RETURN END;
    this.f90used := (-1);
    IF jr90exc # NIL THEN RETURN END;
    this.f90claimed := (-1);
    IF jr90exc # NIL THEN RETURN END;
    this.f90sampled := (-1);
    IF jr90exc # NIL THEN RETURN END;
    this.f90banner := jr90str("");
    IF jr90exc # NIL THEN RETURN END;
    this.f90previousScale := 1.0D0;
END Panel9090initFields;
PROCEDURE Panel9090init9069090pOTTTII*(this: Panel; l90ui: Object; l90type: Object; l90title: Object; l90inventory: Object; l90width: INTEGER; l90height: INTEGER);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    Panel9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
            this.f90ui := l90ui;
            this.f90type := l90type;
            this.f90title := l90title;
            this.f90inventory := l90inventory;
            this.f90width := l90width;
            this.f90height := l90height;
END Panel9090init9069090pOTTTII;
PROCEDURE Panel9090new9069090pOTTTII*(l90ui: Object; l90type: Object; l90title: Object; l90inventory: Object; l90width: INTEGER; l90height: INTEGER): Object;
  VAR this: Panel;
BEGIN
    Panel9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    Panel9090init9069090pOTTTII(this, l90ui, l90type, l90title, l90inventory, l90width, l90height);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END Panel9090new9069090pOTTTII;
(*jparams Panel__m_show_2__pOZ_rV GDInstructionState,_*)
PROCEDURE (VAR this: PanelDesc) m90show9029090pOZ90rV*(l90state: Object; l90open: BOOLEAN);
  PROCEDURE jif90N9999175(): LONGREAL;
  BEGIN
    IF l90open THEN RETURN 0 ELSE RETURN this.f90previousScale END;
  END jif90N9999175;
BEGIN
            IF (this.f90opened = l90open) THEN
                RETURN;
            END;
            IF jr90exc # NIL THEN RETURN END;
            IF jm90equals9019090hT9090cString(jr90str("PauseDialog"), this.f90type) THEN
                IF l90open THEN
                    this.f90previousScale := jgetf90timeScale9090cGDInstructionState(l90state);
                    IF jr90exc # NIL THEN RETURN END;
                END;
                jr90setget(jgetf90timeScale9090cGDInstructionState(l90state), jif90N9999175());
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            this.f90opened := l90open;
            IF (~l90open) THEN
                this.f90closed := jm90frameIndex9009090h9090cGDInstructionState(l90state);
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
END m90show9029090pOZ90rV;
(*jparams Panel__m_input_2__pOO_rV GDInstruction,GDGameLayer*)
PROCEDURE (VAR this: PanelDesc) m90input9029090pOO90rV*(l90data: Object; l90layer: Object);
  VAR
    l90state: Object;
    l90frame: LONGINT;
    l90slot: INTEGER;
    l90item: Object;
    l90bar: BOOLEAN;
    l90x: INTEGER;
    l90y: INTEGER;
    l90w: INTEGER;
    l90key: Object;
    l90row: INTEGER;
    l90task: Object;
    jbrk90N9999815: BOOLEAN;
    jfi90N9999815: INTEGER;
    jfit90N9999815: Object;
    jfi90N1007992: INTEGER;
    jfit90N1007992: Object;
  PROCEDURE ^ jif90N100008(): INTEGER;
  PROCEDURE ^ jif90N100071(): INTEGER;
  PROCEDURE ^ jif90N100143(): INTEGER;
  PROCEDURE ^ jif90N100357(): INTEGER;
  PROCEDURE jif90N100008(): INTEGER;
  BEGIN
    IF l90bar THEN RETURN (l90slot * 84) ELSE RETURN 12 END;
  END jif90N100008;
  PROCEDURE jif90N100071(): INTEGER;
  BEGIN
    IF l90bar THEN RETURN 8 ELSE RETURN (54 + (l90slot * 44)) END;
  END jif90N100071;
  PROCEDURE jif90N100143(): INTEGER;
  BEGIN
    IF l90bar THEN RETURN 80 ELSE RETURN (this.f90width - 24) END;
  END jif90N100143;
  PROCEDURE jif90N100357(): INTEGER;
  BEGIN
    IF l90bar THEN RETURN 88 ELSE RETURN 40 END;
  END jif90N100357;
BEGIN
            l90state := jgetf90state9090cGDInstruction(l90data);
            IF jr90exc # NIL THEN RETURN END;
            l90frame := jm90frameIndex9009090h9090cGDInstructionState(l90state);
            IF jr90exc # NIL THEN RETURN END;
            IF (l90frame = this.f90sampled) THEN
                RETURN;
            END;
            IF jr90exc # NIL THEN RETURN END;
            this.f90sampled := l90frame;
            IF ((this.f90opened & jm90justPressed9019090hT9090cGDInstructionState(l90state, jr90str("Escape"))) & (~jm90equals9019090hT9090cString(jr90str("PauseDialog"), this.f90type))) THEN
                Panel9090u90show9029090hOZ(this.jself, l90state, FALSE);
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            IF ((~this.f90opened) & (~jm90equals9019090hT9090cString(jr90str("InventoryBar"), this.f90type))) THEN
                RETURN;
            END;
            IF jr90exc # NIL THEN RETURN END;
            IF jm90equals9019090hT9090cString(jr90str("MissionsDialog"), this.f90type) THEN
                l90row := 0;
                jfit90N1007992 := jm90iterator9009090h(jm90values9009090h9090cLinkedHashMap(this.f90tasks));
                IF jr90exc # NIL THEN RETURN END;
                jfi90N1007992 := 0;
                LOOP
                    IF ~jm90hasNext9009090h9090cIterator(jfit90N1007992) THEN EXIT END;
                    IF jr90exc # NIL THEN RETURN END;
                    l90task := jm90next9009090h9090cIterator(jfit90N1007992);
                    IF jr90exc # NIL THEN RETURN END;
                    IF (((~jgetf90claimed9090cTask(l90task)) & (jgetf90progress9090cTask(l90task) >= jgetf90target9090cTask(l90task))) & (jm90titleHit9029090hOAI9090cGDInstructionState(l90state, l90layer, jr90putInt(jr90putInt(jr90putInt(jr90putInt(jr90putInt(jr90putInt(jr90newIntArray(6), 0, this.f90width), 1, this.f90height), 2, 12), 3, (54 + (l90row * 44))), 4, (this.f90width - 24)), 5, 40)) = 0)) THEN
                        this.f90claimed := l90frame;
                        jr90setget(jgetf90claimed9090cTask(l90task), TRUE);
                        IF jr90exc # NIL THEN RETURN END;
                        jm90set9039090hOTI9090cGDInstructionVariables(jgetf90variables9090cGDInstruction(l90data), jgetf90gdObject9090cGDGameLayer(l90layer), jr90str("ClaimedAmount"), jgetf90reward9090cTask(l90task));
                        IF jr90exc # NIL THEN RETURN END;
                    END;
                    IF jr90exc # NIL THEN RETURN END;
                    l90row := l90row + 1;
                END;
            ELSIF jm90equals9019090hT9090cString(jr90str("PauseDialog"), this.f90type) THEN
                IF (jm90titleHit9029090hOAI9090cGDInstructionState(l90state, l90layer, jr90putInt(jr90putInt(jr90putInt(jr90putInt(jr90putInt(jr90putInt(jr90newIntArray(6), 0, this.f90width), 1, this.f90height), 2, 0), 3, 50), 4, this.f90width), 5, (this.f90height - 50))) = 0) THEN
                    Panel9090u90show9029090hOZ(this.jself, l90state, FALSE);
                    IF jr90exc # NIL THEN RETURN END;
                END;
                IF jr90exc # NIL THEN RETURN END;
            ELSIF this.f90interactive THEN
                l90slot := 0;
                jfit90N9999815 := jm90iterator9009090h(jm90keySet9009090h9090cLinkedHashMap(jgetf90items9090cGDQuestUI(this.f90ui)));
                IF jr90exc # NIL THEN RETURN END;
                jfi90N9999815 := 0;
                jbrk90N9999815 := FALSE;
                LOOP
                    IF ~jm90hasNext9009090h9090cIterator(jfit90N9999815) THEN EXIT END;
                    IF jr90exc # NIL THEN RETURN END;
                    LOOP
                        l90key := jm90next9009090h9090cIterator(jfit90N9999815);
                        IF jr90exc # NIL THEN RETURN END;
                    l90item := jm90get9019090hT9090cLinkedHashMap(jgetf90items9090cGDQuestUI(this.f90ui), l90key);
                    IF jr90exc # NIL THEN RETURN END;
                    IF (jgetf90count9090cGDQuestUI90Item(l90item) < 1) THEN
                        EXIT;
                    END;
                    IF jr90exc # NIL THEN RETURN END;
                    l90bar := jm90equals9019090hT9090cString(jr90str("InventoryBar"), this.f90type);
                    IF jr90exc # NIL THEN RETURN END;
                    l90x := jif90N100008();
                    IF jr90exc # NIL THEN RETURN END;
                    l90y := jif90N100071();
                    IF jr90exc # NIL THEN RETURN END;
                    l90w := jif90N100143();
                    IF jr90exc # NIL THEN RETURN END;
                    IF (jgetf90consumable9090cGDQuestUI90Item(l90item) & ((jm90justPressed9019090hT9090cGDInstructionState(l90state, jr90concat(jr90str("Num"), jr90strI(((l90slot + 1))))) OR (jm90titleHit9029090hOAI9090cGDInstructionState(l90state, l90layer, jr90putInt(jr90putInt(jr90putInt(jr90putInt(jr90putInt(jr90putInt(jr90newIntArray(6), 0, this.f90width), 1, this.f90height), 2, l90x), 3, l90y), 4, l90w), 5, jif90N100357())) = 0)))) THEN
                        jm90quantity9049090hOTTI9090cGDQuestUI(this.f90ui, l90data, this.f90inventory, l90key, (jgetf90count9090cGDQuestUI90Item(l90item) - 1));
                        IF jr90exc # NIL THEN RETURN END;
                        this.f90used := l90frame;
                        jbrk90N9999815 := TRUE; EXIT;
                    END;
                    IF jr90exc # NIL THEN RETURN END;
                    l90slot := l90slot + 1;
                        EXIT;
                    END;
                    IF jbrk90N9999815 THEN EXIT END;
                END;
            END;
            IF jr90exc # NIL THEN RETURN END;
END m90input9029090pOO90rV;
(*jparams Panel__m_process_3__pOOT_rZ GDInstruction,GDGameLayer,String*)
PROCEDURE (VAR this: PanelDesc) m90process9039090pOOT90rZ*(l90data: Object; l90layer: Object; l90op: Object): BOOLEAN;
  VAR
    l90state: Object;
    l90mission: BOOLEAN;
    l90task: Object;
    l90targets: Object;
    jsw90N1013799: Object;
    jswcont90N1013799: BOOLEAN;
  PROCEDURE ^ jif90N102305(): INTEGER;
  PROCEDURE ^ jif90N102332(): INTEGER;
  PROCEDURE jif90N102305(): INTEGER;
  BEGIN
    IF l90mission THEN RETURN 4 ELSE RETURN 3 END;
  END jif90N102305;
  PROCEDURE jif90N102332(): INTEGER;
  BEGIN
    IF l90mission THEN RETURN jr90d2i(jm90n9019090hI9090cGDInstruction(l90data, 5)) ELSE RETURN 0 END;
  END jif90N102332;
BEGIN
            l90state := jgetf90state9090cGDInstruction(l90data);
            IF jr90exc # NIL THEN RETURN FALSE END;
            Panel9090u90input9029090hOO(this.jself, l90data, l90layer);
            IF jr90exc # NIL THEN RETURN FALSE END;
            jswcont90N1013799 := FALSE;
            jsw90N1013799 := l90op;
            LOOP
                IF FALSE THEN
                ELSIF (jsw90N1013799 = jr90str("IsOpen")) THEN
                    RETURN this.f90opened;
                ELSIF (jsw90N1013799 = jr90str("WasClosed")) THEN
                    RETURN (this.f90closed = jm90frameIndex9009090h9090cGDInstructionState(l90state));
                ELSIF (jsw90N1013799 = jr90str("WasItemUsed")) THEN
                    RETURN (this.f90used = jm90frameIndex9009090h9090cGDInstructionState(l90state));
                ELSIF (jsw90N1013799 = jr90str("WasRewardClaimed")) THEN
                    RETURN (this.f90claimed = jm90frameIndex9009090h9090cGDInstructionState(l90state));
                ELSIF (jsw90N1013799 = jr90str("Toggle")) THEN
                    Panel9090u90show9029090hOZ(this.jself, l90state, (~this.f90opened));
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    EXIT;
                ELSIF (jsw90N1013799 = jr90str("Open")) THEN
                    Panel9090u90show9029090hOZ(this.jself, l90state, TRUE);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    EXIT;
                ELSIF (jsw90N1013799 = jr90str("Close")) THEN
                    Panel9090u90show9029090hOZ(this.jself, l90state, FALSE);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    EXIT;
                ELSIF (jsw90N1013799 = jr90str("SetInteractive")) THEN
                    this.f90interactive := jm90equalsIgnoreCase9019090hT9090cString(jr90str("yes"), jm90p9019090hI9090cGDInstruction(l90data, 1));
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    EXIT;
                ELSIF (jsw90N1013799 = jr90str("StartMission")) THEN
                    this.f90banner := jr90concat(jr90concat(jm90text9019090hT9090cGDInstruction(l90data, jm90p9019090hI9090cGDInstruction(l90data, 1)), jr90str("  -  ")), jm90text9019090hT9090cGDInstruction(l90data, jm90p9019090hI9090cGDInstruction(l90data, 2)));
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    this.f90until := (System9090s90currentTimeMillis9009090h() + 4000);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    EXIT;
                ELSIF (jsw90N1013799 = jr90str("CompleteMission")) THEN
                    this.f90banner := jr90str("Mission complete!");
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    this.f90until := (System9090s90currentTimeMillis9009090h() + 4000);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    EXIT;
                ELSIF (jsw90N1013799 = jr90str("AddMission")) OR (jsw90N1013799 = jr90str("AddObjective")) THEN
                    l90mission := jm90equals9019090hT9090cString(l90op, jr90str("AddMission"));
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90put9029090hTO9090cLinkedHashMap(this.f90tasks, jm90text9019090hT9090cGDInstruction(l90data, jm90p9019090hI9090cGDInstruction(l90data, 1)), Task9090new9039090hTII(jm90text9019090hT9090cGDInstruction(l90data, jm90p9019090hI9090cGDInstruction(l90data, 2)), jr90d2i(jm90n9019090hI9090cGDInstruction(l90data, jif90N102305())), jif90N102332()));
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    EXIT;
                ELSIF (jsw90N1013799 = jr90str("AddObjectiveProgress")) OR (jsw90N1013799 = jr90str("CompleteObjective")) OR (jsw90N1013799 = jr90str("SetMissionProgress")) OR (jsw90N1013799 = jr90str("AddMissionProgress")) THEN
                    l90task := jm90get9019090hT9090cLinkedHashMap(this.f90tasks, jm90text9019090hT9090cGDInstruction(l90data, jm90p9019090hI9090cGDInstruction(l90data, 1)));
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    IF (l90task = NIL) THEN
                        RETURN FALSE;
                    END;
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    IF jm90equals9019090hT9090cString(l90op, jr90str("CompleteObjective")) THEN
                        jr90setget(jgetf90progress9090cTask(l90task), jgetf90target9090cTask(l90task));
                        IF jr90exc # NIL THEN RETURN FALSE END;
                    ELSIF jm90equals9019090hT9090cString(l90op, jr90str("SetMissionProgress")) THEN
                        jr90setget(jgetf90progress9090cTask(l90task), jr90d2i(jm90n9019090hI9090cGDInstruction(l90data, 2)));
                        IF jr90exc # NIL THEN RETURN FALSE END;
                    ELSE
                        jr90setget(jgetf90progress9090cTask(l90task), (jgetf90progress9090cTask(l90task) + jr90d2i(jm90n9019090hI9090cGDInstruction(l90data, 2))));
                        IF jr90exc # NIL THEN RETURN FALSE END;
                    END;
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    EXIT;
                ELSIF (jsw90N1013799 = jr90str("PointToObject")) THEN
                    l90targets := ArrayList9090new9009090h();
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90collect9029090hTO9090cGDInstruction(l90data, jm90p9019090hI9090cGDInstruction(l90data, 2), l90targets);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    this.f90pointing := (~jm90isEmpty9009090h9090cArrayList(l90targets));
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    IF this.f90pointing THEN
                        this.f90markerX := jm90CenterX9009090h(jgetf90gdObject9090cGDGameLayer(jm90get9019090hI9090cArrayList(l90targets, 0)));
                        IF jr90exc # NIL THEN RETURN FALSE END;
                        this.f90markerY := (jm90Y9009090h(jgetf90gdObject9090cGDGameLayer(jm90get9019090hI9090cArrayList(l90targets, 0))) - 16);
                        IF jr90exc # NIL THEN RETURN FALSE END;
                    END;
                    EXIT;
                ELSIF (jsw90N1013799 = jr90str("ClearTarget")) THEN
                    this.f90pointing := FALSE;
                    EXIT;
                ELSE
                    RETURN FALSE;
                END;
                IF jr90exc # NIL THEN RETURN FALSE END;
                EXIT;
            END;
            RETURN TRUE;
    RETURN FALSE;
END m90process9039090pOOT90rZ;
(*jparams Panel__m_paint_3__pOII_rV Graphics,_,_*)
PROCEDURE (VAR this: PanelDesc) m90paint9039090pOII90rV*(l90graphics: Object; l90x: INTEGER; l90y: INTEGER);
  VAR
    l90oldFont: Object;
    l90oldColor: INTEGER;
    l90row: INTEGER;
    l90progress90j1: Object;
    l90done: BOOLEAN;
    l90claim: BOOLEAN;
    l90task: Object;
    l90slot: INTEGER;
    l90bar: BOOLEAN;
    l90left: INTEGER;
    l90top: INTEGER;
    l90w: INTEGER;
    l90item: Object;
    jfi90N1042399: INTEGER;
    jfit90N1042399: Object;
    jfi90N104857: INTEGER;
    jfit90N104857: Object;
    jres90N1034699: Object;
    jexc90N1034699: Object;
    jtbrk90N1034699: BOOLEAN;
    jtcont90N1034699: BOOLEAN;
    jret: BOOLEAN;
  PROCEDURE ^ jif90N104583(): Object;
  PROCEDURE ^ jif90N104662(): INTEGER;
  PROCEDURE ^ jif90N104731(): INTEGER;
  PROCEDURE ^ jif90N1049978(): INTEGER;
  PROCEDURE ^ jif90N105076(): INTEGER;
  PROCEDURE ^ jif90N105174(): INTEGER;
  PROCEDURE ^ jif90N105274(): INTEGER;
  PROCEDURE ^ jif90N1052994(): INTEGER;
  PROCEDURE ^ jif90N105414(): INTEGER;
  PROCEDURE ^ jtry90N1034699();
  PROCEDURE jif90N104583(): Object;
  BEGIN
    IF l90claim THEN RETURN jr90concat(jr90str("Claim "), jr90strI(jgetf90reward9090cTask(l90task))) ELSE RETURN l90progress90j1 END;
  END jif90N104583;
  PROCEDURE jif90N104662(): INTEGER;
  BEGIN
    IF this.f90opened THEN RETURN (74 + (44 * l90row)) ELSE RETURN (45 + (25 * l90row)) END;
  END jif90N104662;
  PROCEDURE jif90N104731(): INTEGER;
  BEGIN
    IF l90done THEN RETURN 9234090 ELSE RETURN 15003124 END;
  END jif90N104731;
  PROCEDURE jif90N1049978(): INTEGER;
  BEGIN
    IF l90bar THEN RETURN ((l90x + (l90slot * 84)) + 2) ELSE RETURN (l90x + 12) END;
  END jif90N1049978;
  PROCEDURE jif90N105076(): INTEGER;
  BEGIN
    IF l90bar THEN RETURN (l90y + 10) ELSE RETURN ((l90y + 54) + (l90slot * 44)) END;
  END jif90N105076;
  PROCEDURE jif90N105174(): INTEGER;
  BEGIN
    IF l90bar THEN RETURN 80 ELSE RETURN (this.f90width - 24) END;
  END jif90N105174;
  PROCEDURE jif90N105274(): INTEGER;
  BEGIN
    IF l90bar THEN RETURN 86 ELSE RETURN 40 END;
  END jif90N105274;
  PROCEDURE jif90N1052994(): INTEGER;
  BEGIN
    IF jgetf90equipped9090cGDQuestUI90Item(l90item) THEN RETURN 2322034 ELSE RETURN 3428716 END;
  END jif90N1052994;
  PROCEDURE jif90N105414(): INTEGER;
  BEGIN
    IF l90bar THEN RETURN 26 ELSE RETURN 20 END;
  END jif90N105414;
  PROCEDURE jtry90N1034699();
  BEGIN
                jm90setFont9019090hO9090cGraphics(l90graphics, Font9090s90getFont9039090hIII(Font9090sget90FACE90SYSTEM(), Font9090sget90STYLE90BOLD(), 16));
                IF jr90exc # NIL THEN RETURN END;
                IF jm90equals9019090hT9090cString(this.f90type, jr90str("ObjectiveMarker")) THEN
                    IF this.f90pointing THEN
                        GDSettingsDialog9090s90center9049090hOTII(l90graphics, jr90str("V"), this.f90markerX, this.f90markerY);
                        IF jr90exc # NIL THEN RETURN END;
                    END;
                    jret := TRUE; RETURN;
                END;
                IF jr90exc # NIL THEN RETURN END;
                IF jm90equals9019090hT9090cString(this.f90type, jr90str("MissionBanner")) THEN
                    IF (System9090s90currentTimeMillis9009090h() < this.f90until) THEN
                        GDSettingsDialog9090s90box9069090hOIIIII(l90graphics, l90x, l90y, this.f90width, 46, 2506331);
                        IF jr90exc # NIL THEN RETURN END;
                        GDSettingsDialog9090s90center9049090hOTII(l90graphics, this.f90banner, (l90x + jr90idiv(this.f90width, 2)), (l90y + 23));
                        IF jr90exc # NIL THEN RETURN END;
                    END;
                    IF jr90exc # NIL THEN RETURN END;
                    jret := TRUE; RETURN;
                END;
                IF jr90exc # NIL THEN RETURN END;
                GDSettingsDialog9090s90box9069090hOIIIII(l90graphics, l90x, l90y, this.f90width, this.f90height, 1452096);
                IF jr90exc # NIL THEN RETURN END;
                GDSettingsDialog9090s90center9049090hOTII(l90graphics, this.f90title, (l90x + jr90idiv(this.f90width, 2)), (l90y + 18));
                IF jr90exc # NIL THEN RETURN END;
                IF jm90equals9019090hT9090cString(this.f90type, jr90str("PauseDialog")) THEN
                    GDSettingsDialog9090s90center9049090hOTII(l90graphics, jr90str("Resume"), (l90x + jr90idiv(this.f90width, 2)), (l90y + jr90idiv(this.f90height, 2)));
                    IF jr90exc # NIL THEN RETURN END;
                ELSIF jm90startsWith9019090hT9090cString(this.f90type, jr90str("Inventory")) THEN
                    l90slot := 0;
                    jfit90N104857 := jm90iterator9009090h(jm90values9009090h9090cLinkedHashMap(jgetf90items9090cGDQuestUI(this.f90ui)));
                    IF jr90exc # NIL THEN RETURN END;
                    jfi90N104857 := 0;
                    LOOP
                        IF ~jm90hasNext9009090h9090cIterator(jfit90N104857) THEN EXIT END;
                        IF jr90exc # NIL THEN RETURN END;
                        LOOP
                            l90item := jm90next9009090h9090cIterator(jfit90N104857);
                            IF jr90exc # NIL THEN RETURN END;
                        IF (jgetf90count9090cGDQuestUI90Item(l90item) < 1) THEN
                            EXIT;
                        END;
                        IF jr90exc # NIL THEN RETURN END;
                        l90bar := jm90equals9019090hT9090cString(this.f90type, jr90str("InventoryBar"));
                        IF jr90exc # NIL THEN RETURN END;
                        l90left := jif90N1049978();
                        IF jr90exc # NIL THEN RETURN END;
                        l90top := jif90N105076();
                        IF jr90exc # NIL THEN RETURN END;
                        l90w := jif90N105174();
                        IF jr90exc # NIL THEN RETURN END;
                        GDSettingsDialog9090s90box9069090hOIIIII(l90graphics, l90left, l90top, l90w, jif90N105274(), jif90N1052994());
                        IF jr90exc # NIL THEN RETURN END;
                        GDSettingsDialog9090s90center9049090hOTII(l90graphics, jgetf90name9090cGDQuestUI90Item(l90item), (l90left + jr90idiv(l90w, 2)), (l90top + (jif90N105414())));
                        IF jr90exc # NIL THEN RETURN END;
                        IF l90bar THEN
                            GDSettingsDialog9090s90center9049090hOTII(l90graphics, jr90concat(jr90str("x"), jr90strI(jgetf90count9090cGDQuestUI90Item(l90item))), (l90left + jr90idiv(l90w, 2)), (l90top + 60));
                            IF jr90exc # NIL THEN RETURN END;
                        END;
                        l90slot := l90slot + 1;
                            EXIT;
                        END;
                    END;
                ELSE
                    l90row := 0;
                    jfit90N1042399 := jm90iterator9009090h(jm90values9009090h9090cLinkedHashMap(this.f90tasks));
                    IF jr90exc # NIL THEN RETURN END;
                    jfi90N1042399 := 0;
                    LOOP
                        IF ~jm90hasNext9009090h9090cIterator(jfit90N1042399) THEN EXIT END;
                        IF jr90exc # NIL THEN RETURN END;
                        l90task := jm90next9009090h9090cIterator(jfit90N1042399);
                        IF jr90exc # NIL THEN RETURN END;
                        l90progress90j1 := jr90concat(jr90concat(jr90strI(Math9090s90min9029090hII(jgetf90progress9090cTask(l90task), jgetf90target9090cTask(l90task))), jr90str(" / ")), jr90strI(jgetf90target9090cTask(l90task)));
                        IF jr90exc # NIL THEN RETURN END;
                        l90done := (jgetf90progress9090cTask(l90task) >= jgetf90target9090cTask(l90task));
                        IF jr90exc # NIL THEN RETURN END;
                        l90claim := (((~jgetf90claimed9090cTask(l90task)) & l90done) & (jgetf90reward9090cTask(l90task) > 0));
                        IF jr90exc # NIL THEN RETURN END;
                        GDSettingsDialog9090s90text9059090hOTIII(l90graphics, jr90concat(jr90concat(jgetf90title9090cTask(l90task), jr90str("   ")), (jif90N104583())), (l90x + 15), (l90y + (jif90N104662())), jif90N104731());
                        IF jr90exc # NIL THEN RETURN END;
                        l90row := l90row + 1;
                    END;
                END;
                IF jr90exc # NIL THEN RETURN END;
  END jtry90N1034699;
BEGIN
            IF (jm90endsWith9019090hT9090cString(this.f90type, jr90str("Dialog")) & (~this.f90opened)) THEN
                RETURN;
            END;
            IF jr90exc # NIL THEN RETURN END;
            l90oldFont := jm90getFont9009090h9090cGraphics(l90graphics);
            IF jr90exc # NIL THEN RETURN END;
            l90oldColor := jm90getColor9009090h9090cGraphics(l90graphics);
            IF jr90exc # NIL THEN RETURN END;
            jtbrk90N1034699 := FALSE; jtcont90N1034699 := FALSE; jres90N1034699 := NIL;
            jtry90N1034699(); jres90N1034699 := jr90takeExc();
            IF jres90N1034699 # NIL THEN
                jexc90N1034699 := jr90excObj(jres90N1034699);
                IF jr90exc # NIL THEN RETURN END;
                IF TRUE THEN
                jm90setFont9019090hO9090cGraphics(l90graphics, l90oldFont);
                IF jr90exc # NIL THEN RETURN END;
                jm90setColor9019090hI9090cGraphics(l90graphics, l90oldColor);
                IF jr90exc # NIL THEN RETURN END;
                    jr90throw(jres90N1034699);
                    IF jr90exc # NIL THEN RETURN END;
                END;
            END;
                jm90setFont9019090hO9090cGraphics(l90graphics, l90oldFont);
                IF jr90exc # NIL THEN RETURN END;
                jm90setColor9019090hI9090cGraphics(l90graphics, l90oldColor);
                IF jr90exc # NIL THEN RETURN END;
            IF jret THEN RETURN END;
END m90paint9039090pOII90rV;

