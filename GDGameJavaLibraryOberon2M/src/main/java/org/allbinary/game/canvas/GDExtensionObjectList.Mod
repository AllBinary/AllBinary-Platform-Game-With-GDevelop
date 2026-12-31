(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.canvas*)

(*jclass GDExtensionObjectList extends Object*)
TYPE
  GDExtensionObjectList* = POINTER TO GDExtensionObjectListDesc;
  GDExtensionObjectListDesc* = RECORD (ObjectDesc)
    f90layout*: INTEGER;
    f90name*: Object;
    f90objects*: Object;
    f90layers*: Object;
    f90width*: INTEGER;
    f90height*: INTEGER;
    f90scale*: REAL;
    f90instances*: Object;
    f90sequence*: INTEGER;
  END;
VAR
  GDExtensionObjectList9090sinit: BOOLEAN;
PROCEDURE GDExtensionObjectList9090clinit*();
BEGIN
    IF GDExtensionObjectList9090sinit THEN RETURN END;
    GDExtensionObjectList9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GDExtensionObjectList9090clinit;
PROCEDURE GDExtensionObjectList9090initFields*(this: GDExtensionObjectList);
BEGIN
END GDExtensionObjectList9090initFields;
PROCEDURE GDExtensionObjectList9090init9089090pITOOOIIF*(this: GDExtensionObjectList; l90layout: INTEGER; l90name: Object; l90objects: Object; l90layers: Object; l90instances: Object; l90width: INTEGER; l90height: INTEGER; l90scale: REAL);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDExtensionObjectList9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
        this.f90layout := l90layout;
        this.f90name := l90name;
        this.f90objects := l90objects;
        this.f90layers := l90layers;
        this.f90instances := l90instances;
        this.f90width := l90width;
        this.f90height := l90height;
        this.f90scale := l90scale;
        this.f90sequence := jm90size9009090h9090cBasicArrayList(l90instances);
        IF jr90exc # NIL THEN RETURN END;
END GDExtensionObjectList9090init9089090pITOOOIIF;
PROCEDURE GDExtensionObjectList9090new9089090pITOOOIIF*(l90layout: INTEGER; l90name: Object; l90objects: Object; l90layers: Object; l90instances: Object; l90width: INTEGER; l90height: INTEGER; l90scale: REAL): Object;
  VAR this: GDExtensionObjectList;
BEGIN
    GDExtensionObjectList9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDExtensionObjectList9090init9089090pITOOOIIF(this, l90layout, l90name, l90objects, l90layers, l90instances, l90width, l90height, l90scale);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDExtensionObjectList9090new9089090pITOOOIIF;
(*jparams GDExtensionObjectList__m_createGrid_10__pOIIDDDDTTI_rV GDInstructionState,_,_,_,_,_,_,String,String,_*)
PROCEDURE (VAR this: GDExtensionObjectListDesc) m90createGrid90109090pOIIDDDDTTI90rV*(l90state: Object; l90rows: INTEGER; l90columns: INTEGER; l90x: LONGREAL; l90y: LONGREAL; l90rowSpacing: LONGREAL; l90columnSpacing: LONGREAL; l90batch: Object; l90layer: Object; l90depth: INTEGER);
  VAR
    l90stepX: LONGREAL;
    l90stepY: LONGREAL;
    l90creation: INTEGER;
    l90item: Object;
    l90column: INTEGER;
    l90row: INTEGER;
BEGIN
        l90stepX := (jr90d(jr90d(this.f90width)) + l90columnSpacing);
        IF jr90exc # NIL THEN RETURN END;
        l90stepY := (jr90d(jr90d(this.f90height)) + l90rowSpacing);
        IF jr90exc # NIL THEN RETURN END;
        l90creation := 0;
        l90row := 0;
        WHILE (l90row < l90rows) DO
            IF jr90exc # NIL THEN RETURN END;
            l90column := 0;
        WHILE (l90column < l90columns) DO
            IF jr90exc # NIL THEN RETURN END;
                l90item := GDExtensionObjectList9090u90create9049090hOIIT(this.jself, l90state, jr90d2i(((l90x + (jr90d(jr90d(l90column)) * l90stepX)))), jr90d2i(((l90y + (jr90d(jr90d(l90row)) * l90stepY)))), l90layer);
                IF jr90exc # NIL THEN RETURN END;
                jm90set9039090hOTI9090cGDInstructionVariables(jgetf90variables9090cGDInstructionState(l90state), jgetf90gdObject9090cGDGameLayer(l90item), jr90str("RowID"), (l90row + 1));
                IF jr90exc # NIL THEN RETURN END;
                jm90set9039090hOTI9090cGDInstructionVariables(jgetf90variables9090cGDInstructionState(l90state), jgetf90gdObject9090cGDGameLayer(l90item), jr90str("ColumnID"), (l90column + 1));
                IF jr90exc # NIL THEN RETURN END;
                jm90set9039090hOTI9090cGDInstructionVariables(jgetf90variables9090cGDInstructionState(l90state), jgetf90gdObject9090cGDGameLayer(l90item), jr90str("CreationID"), jr90preincI(l90creation));
                IF jr90exc # NIL THEN RETURN END;
                jm90set9039090hOTT9090cGDInstructionVariables(jgetf90variables9090cGDInstructionState(l90state), jgetf90gdObject9090cGDGameLayer(l90item), jr90str("BatchID"), l90batch);
                IF jr90exc # NIL THEN RETURN END;
                IF (l90depth # 0) THEN
                    jr90setget(jgetf90zOrder9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90item)), (jgetf90placementDepthBase9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90item)) + l90depth));
                    IF jr90exc # NIL THEN RETURN END;
                    jm90moveDXYZ9039090hIII9090cGDGameLayer(l90item, 0, 0, (jgetf90zOrder9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90item)) - jm90getZP9009090h9090cGDGameLayer(l90item)));
                    IF jr90exc # NIL THEN RETURN END;
                    jm90updateDepth9019090hO9090cGDInstructionState(l90state, l90item);
                    IF jr90exc # NIL THEN RETURN END;
                END;
                IF jr90exc # NIL THEN RETURN END;
            l90column := l90column + 1;
            END;
            IF jr90exc # NIL THEN RETURN END;
            l90row := l90row + 1;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90createGrid90109090pOIIDDDDTTI90rV;
(*jparams GDExtensionObjectList__m_fill_6__pOODDTI_rV GDInstructionState,GDObject,_,_,String,_*)
PROCEDURE (VAR this: GDExtensionObjectListDesc) m90fill9069090pOODDTI90rV*(l90state: Object; l90target: Object; l90rowSpacing: LONGREAL; l90columnSpacing: LONGREAL; l90layer: Object; l90depth: INTEGER);
  VAR
    l90stepX: LONGREAL;
    l90stepY: LONGREAL;
    l90columns: INTEGER;
    l90rows: INTEGER;
    l90item: Object;
    l90column: INTEGER;
    l90row: INTEGER;
BEGIN
        l90stepX := (jr90d(jr90d(this.f90width)) + l90columnSpacing);
        IF jr90exc # NIL THEN RETURN END;
        l90stepY := (jr90d(jr90d(this.f90height)) + l90rowSpacing);
        IF jr90exc # NIL THEN RETURN END;
        IF ((l90stepX <= jr90d(0.0D0)) OR (l90stepY <= jr90d(0.0D0))) THEN
            RETURN;
        END;
        IF jr90exc # NIL THEN RETURN END;
        l90columns := jr90d2i(Math9090s90floor9019090hD((jr90d(jr90d(jgetf90width9090cGDObject(l90target))) / l90stepX)));
        IF jr90exc # NIL THEN RETURN END;
        l90rows := jr90d2i(Math9090s90floor9019090hD((jr90d(jr90d(jgetf90height9090cGDObject(l90target))) / l90stepY)));
        IF jr90exc # NIL THEN RETURN END;
        l90row := 0;
        WHILE (l90row < l90rows) DO
            IF jr90exc # NIL THEN RETURN END;
            l90column := 0;
        WHILE (l90column < l90columns) DO
            IF jr90exc # NIL THEN RETURN END;
                l90item := GDExtensionObjectList9090u90create9049090hOIIT(this.jself, l90state, (jm90X9009090h9090cGDObject(l90target) + jr90d2i(((jr90d(jr90d(l90column)) * l90stepX)))), (jm90Y9009090h9090cGDObject(l90target) + jr90d2i(((jr90d(jr90d(l90row)) * l90stepY)))), l90layer);
                IF jr90exc # NIL THEN RETURN END;
                jr90setget(jgetf90zOrder9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90item)), (jgetf90placementDepthBase9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90item)) + l90depth));
                IF jr90exc # NIL THEN RETURN END;
                jm90moveDXYZ9039090hIII9090cGDGameLayer(l90item, 0, 0, (jgetf90zOrder9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90item)) - jm90getZP9009090h9090cGDGameLayer(l90item)));
                IF jr90exc # NIL THEN RETURN END;
                jm90updateDepth9019090hO9090cGDInstructionState(l90state, l90item);
                IF jr90exc # NIL THEN RETURN END;
            l90column := l90column + 1;
            END;
            IF jr90exc # NIL THEN RETURN END;
            l90row := l90row + 1;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90fill9069090pOODDTI90rV;
(*jparams GDExtensionObjectList__m_create_4__pOIIT_rO GDInstructionState,_,_,String*)
PROCEDURE (VAR this: GDExtensionObjectListDesc) m90create9049090pOIIT90rO*(l90state: Object; l90x90j1: INTEGER; l90y90j1: INTEGER; l90layer: Object): Object;
BEGIN
        RETURN GDExtensionObjectList9090u90createSized9079090hOIITIIAO(this.jself, l90state, l90x90j1, l90y90j1, l90layer, this.f90width, this.f90height, GDObject9090sget90NO90SHARED90FRAME());
    RETURN NIL;
END m90create9049090pOIIT90rO;
(*jparams GDExtensionObjectList__m_createSized_7__pOIITIIAO_rO GDInstructionState,_,_,String,_,_,_*)
PROCEDURE (VAR this: GDExtensionObjectListDesc) m90createSized9079090pOIITIIAO90rO*(l90state: Object; l90x90j1: INTEGER; l90y90j1: INTEGER; l90layer: Object; l90width: INTEGER; l90height: INTEGER; l90frame: JObjArray): Object;
  VAR
    l90anyType: Object;
    l90instance: Object;
BEGIN
        l90anyType := jm90get9039090hIIT9090cGDObjectFactory(this.f90objects, l90width, l90height, this.f90name);
        IF jr90exc # NIL THEN RETURN NIL END;
        jr90setget(jgetf90sharedFrame9090cGDObject(l90anyType), l90frame);
        IF jr90exc # NIL THEN RETURN NIL END;
        jm90set9049090hTIII9090cGDObject(l90anyType, jr90str(""), l90x90j1, l90y90j1, jm90creationDepth9019090hT9090cGDInstructionState(l90state, l90layer));
        IF jr90exc # NIL THEN RETURN NIL END;
        jr90setget(jgetf90gdLayerName9090cGDObject(l90anyType), l90layer);
        IF jr90exc # NIL THEN RETURN NIL END;
        jr90setget(jgetf90placementDepthBase9090cGDObject(l90anyType), jm90layerDepthOffset9019090hT9090cGDInstructionState(l90state, l90layer));
        IF jr90exc # NIL THEN RETURN NIL END;
        l90instance := jm90create9069090hITOFFO9090cGDGameLayerFactory(this.f90layers, this.f90layout, jr90concat(jr90concat(this.f90name, jr90str("_extension_")), jr90strI(jr90postincI(this.f90sequence))), l90anyType, this.f90scale, this.f90scale, GDConditionWithGroupActions9090sget90NULL90GD90CONDITION90WITH90GROUP90ACTIONS());
        IF jr90exc # NIL THEN RETURN NIL END;
        jm90setAllBinaryGameLayerManager9019090hO9090cGDGameLayer(l90instance, jgetf90layerManager9090cGDInstructionState(l90state));
        IF jr90exc # NIL THEN RETURN NIL END;
        jm90updateGDObject9019090hI9090cGDGameLayer(l90instance, 0);
        IF jr90exc # NIL THEN RETURN NIL END;
        jm90add9019090hO9090cBasicArrayList(this.f90instances, l90instance);
        IF jr90exc # NIL THEN RETURN NIL END;
        jm90insert9019090hO9090cAllBinaryGameLayerManager(jgetf90layerManager9090cGDInstructionState(l90state), l90instance);
        IF jr90exc # NIL THEN RETURN NIL END;
        RETURN l90instance;
    RETURN NIL;
END m90createSized9079090pOIITIIAO90rO;

