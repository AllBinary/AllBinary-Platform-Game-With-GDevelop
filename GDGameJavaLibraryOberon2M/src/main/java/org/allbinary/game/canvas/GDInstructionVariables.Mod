(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.canvas*)

(*jclass GDInstructionVariables extends Object*)
TYPE
  GDInstructionVariables* = POINTER TO GDInstructionVariablesDesc;
  GDInstructionVariablesDesc* = RECORD (ObjectDesc)
    f90dynamic*: Object;
    f90fields*: Object;
    f90removed*: Object;
  END;
VAR
  GDInstructionVariables9090sinit: BOOLEAN;
PROCEDURE GDInstructionVariables9090clinit*();
BEGIN
    IF GDInstructionVariables9090sinit THEN RETURN END;
    GDInstructionVariables9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GDInstructionVariables9090clinit;
PROCEDURE GDInstructionVariables9090initFields*(this: GDInstructionVariables);
BEGIN
    this.f90dynamic := WeakHashMap9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90fields := HashMap9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90removed := Object9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
END GDInstructionVariables9090initFields;
PROCEDURE GDInstructionVariables9090init9009090p*(this: GDInstructionVariables);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDInstructionVariables9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
END GDInstructionVariables9090init9009090p;
PROCEDURE GDInstructionVariables9090new9009090p*(): Object;
  VAR this: GDInstructionVariables;
BEGIN
    GDInstructionVariables9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDInstructionVariables9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDInstructionVariables9090new9009090p;
PROCEDURE (VAR this: GDInstructionVariablesDesc) m90reset9009090p90rV*();
BEGIN
        jm90clear9009090h9090cWeakHashMap(this.f90dynamic);
        IF jr90exc # NIL THEN RETURN END;
END m90reset9009090p90rV;
(*jparams GDInstructionVariables__m_field_2__pOT_rO Object,String*)
PROCEDURE (VAR this: GDInstructionVariablesDesc) m90field9029090pOT90rO*(l90owner: Object; l90key: Object): Object;
  VAR
    l90type: Object;
    l90names: Object;
    l90previous: Object;
    l90field: Object;
    jfi90N992737: INTEGER;
    jfit90N992737: Object;
BEGIN
        l90type := jr90classOf(l90owner);
        IF jr90exc # NIL THEN RETURN NIL END;
        IF (~jm90containsKey9019090hO9090cHashMap(this.f90fields, l90type)) THEN
            l90names := HashMap9090new9009090h();
            IF jr90exc # NIL THEN RETURN NIL END;
            jfit90N992737 := jm90iterator9009090h(jm90getFields9009090h9090cClass(l90type));
            IF jr90exc # NIL THEN RETURN NIL END;
            jfi90N992737 := 0;
            LOOP
                IF ~jm90hasNext9009090h9090cIterator(jfit90N992737) THEN EXIT END;
                IF jr90exc # NIL THEN RETURN NIL END;
                l90field := jm90next9009090h9090cIterator(jfit90N992737);
                IF jr90exc # NIL THEN RETURN NIL END;
                IF (~Modifier9090s90isStatic9019090hU(jm90getModifiers9009090h9090cField(l90field))) THEN
                    l90previous := jm90get9019090hT9090cHashMap(l90names, jm90getName9009090h9090cField(l90field));
                    IF jr90exc # NIL THEN RETURN NIL END;
                    IF ((l90previous = NIL) OR jm90isAssignableFrom9019090hU(jm90getDeclaringClass9009090h9090cField(l90previous), jm90getDeclaringClass9009090h9090cField(l90field))) THEN
                        jm90put9029090hTO9090cHashMap(l90names, jm90getName9009090h9090cField(l90field), l90field);
                        IF jr90exc # NIL THEN RETURN NIL END;
                    END;
                    IF jr90exc # NIL THEN RETURN NIL END;
                END;
                IF jr90exc # NIL THEN RETURN NIL END;
            END;
            jm90put9029090hOO9090cHashMap(this.f90fields, l90type, l90names);
            IF jr90exc # NIL THEN RETURN NIL END;
        END;
        IF jr90exc # NIL THEN RETURN NIL END;
        IF ((~jm90isEmpty9009090h9090cString(l90key)) & Character9090s90isDigit9019090hU(jm90charAt9019090hI9090cString(l90key, 0))) THEN
            RETURN jm90get9019090hT9090cHashMap(jm90get9019090hO9090cHashMap(this.f90fields, l90type), jr90concat(jr90str("_"), l90key));
        END;
        IF jr90exc # NIL THEN RETURN NIL END;
        RETURN jm90get9019090hT9090cHashMap(jm90get9019090hO9090cHashMap(this.f90fields, l90type), l90key);
    RETURN NIL;
END m90field9029090pOT90rO;
(*jparams GDInstructionVariables__m_get_2__pOT_rO Object,String*)
PROCEDURE (VAR this: GDInstructionVariablesDesc) m90get9029090pOT90rO*(l90owner: Object; l90path: Object): Object;
  VAR
    l90dot: INTEGER;
    l90index: INTEGER;
    l90list90j1: Object;
    l90list: Object;
    l90field: Object;
    l90value: Object;
  PROCEDURE ^ jif90N994184(): Object;
  PROCEDURE ^ jif90N994316(): Object;
  PROCEDURE jif90N994184(): Object;
  BEGIN
    IF (l90index < jm90size9009090h9090cArrayList(l90list90j1)) THEN RETURN jm90get9019090hI9090cArrayList(l90list90j1, l90index) ELSE RETURN this.f90removed END;
  END jif90N994184;
  PROCEDURE jif90N994316(): Object;
  BEGIN
    IF (l90index < jm90size9009090h9090cBasicArrayList(l90list)) THEN RETURN jm90get9019090hI9090cBasicArrayList(l90list, l90index) ELSE RETURN this.f90removed END;
  END jif90N994316;
BEGIN
        IF ((l90owner = NIL) OR (l90owner = this.f90removed)) THEN
            RETURN this.f90removed;
        END;
        IF jr90exc # NIL THEN RETURN NIL END;
        l90dot := jm90indexOf9019090hC9090cString(l90path, 46);
        IF jr90exc # NIL THEN RETURN NIL END;
        IF (l90dot > 0) THEN
            RETURN GDInstructionVariables9090u90get9029090hOT(this.jself, GDInstructionVariables9090u90get9029090hOT(this.jself, l90owner, jm90substring9029090hII9090cString(l90path, 0, l90dot)), jm90substring9019090hI9090cString(l90path, (l90dot + 1)));
        END;
        IF jr90exc # NIL THEN RETURN NIL END;
        IF ((jm90isArray9009090h(jr90classOf(l90owner)) & (~jm90isEmpty9009090h9090cString(l90path))) & Character9090s90isDigit9019090hU(jm90charAt9019090hI9090cString(l90path, 0))) THEN
            l90index := Integer9090s90parseInt9019090hT(l90path);
            IF jr90exc # NIL THEN RETURN NIL END;
            IF ((l90index >= 0) & (l90index < Array9090s90getLength9019090hO(l90owner))) THEN
                RETURN Array9090s90get9029090hOI(l90owner, l90index);
            END;
            IF jr90exc # NIL THEN RETURN NIL END;
        END;
        IF jr90exc # NIL THEN RETURN NIL END;
        IF ((((jisa90ArrayList(l90owner) OR jisa90BasicArrayList(l90owner))) & (~jm90isEmpty9009090h9090cString(l90path))) & Character9090s90isDigit9019090hU(jm90charAt9019090hI9090cString(l90path, 0))) THEN
            l90index := Integer9090s90parseInt9019090hT(l90path);
            IF jr90exc # NIL THEN RETURN NIL END;
            IF jisa90ArrayList(l90owner) THEN
                l90list90j1 := jcast90ArrayList(l90owner);
                IF jr90exc # NIL THEN RETURN NIL END;
                RETURN jif90N994184();
            END;
            IF jr90exc # NIL THEN RETURN NIL END;
            l90list := jcast90BasicArrayList(l90owner);
            IF jr90exc # NIL THEN RETURN NIL END;
            RETURN jif90N994316();
        END;
        IF jr90exc # NIL THEN RETURN NIL END;
        IF jisa90Map(l90owner) THEN
            RETURN jm90get9019090hT9090cMap((jcast90Map(l90owner)), l90path);
        END;
        IF jr90exc # NIL THEN RETURN NIL END;
        IF (jm90containsKey9019090hO9090cWeakHashMap(this.f90dynamic, l90owner) & jm90containsKey9019090hT9090cHashMap(jm90get9019090hO9090cWeakHashMap(this.f90dynamic, l90owner), l90path)) THEN
            RETURN jm90get9019090hT9090cHashMap(jm90get9019090hO9090cWeakHashMap(this.f90dynamic, l90owner), l90path);
        END;
        IF jr90exc # NIL THEN RETURN NIL END;
        l90field := GDInstructionVariables9090u90field9029090hOT(this.jself, l90owner, l90path);
        IF jr90exc # NIL THEN RETURN NIL END;
        IF (l90field = NIL) THEN
            IF jisa90GDVariableNames(l90owner) THEN
                l90value := jm90getVariableByName9019090hT9090cGDVariableNames((jcast90GDVariableNames(l90owner)), l90path);
                IF jr90exc # NIL THEN RETURN NIL END;
                IF (l90value # jgetf90NOT90FOUND9090cGDVariableNameUtil(GDVariableNameUtil9090s90getInstance9009090h())) THEN
                    RETURN l90value;
                END;
                IF jr90exc # NIL THEN RETURN NIL END;
            END;
            IF jr90exc # NIL THEN RETURN NIL END;
            RETURN this.f90removed;
        END;
        IF jr90exc # NIL THEN RETURN NIL END;
        RETURN jm90get9019090hO9090cField(l90field, l90owner);
    RETURN NIL;
END m90get9029090pOT90rO;
(*jparams GDInstructionVariables__m_has_2__pOT_rZ Object,String*)
PROCEDURE (VAR this: GDInstructionVariablesDesc) m90has9029090pOT90rZ*(l90owner: Object; l90path: Object): BOOLEAN;
  VAR
    l90dot: INTEGER;
    l90value: Object;
BEGIN
        IF (jm90indexOf9019090hC9090cString(l90path, 46) > 0) THEN
            l90dot := jm90indexOf9019090hC9090cString(l90path, 46);
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN (GDInstructionVariables9090u90has9029090hOT(this.jself, l90owner, jm90substring9029090hII9090cString(l90path, 0, l90dot)) & GDInstructionVariables9090u90has9029090hOT(this.jself, GDInstructionVariables9090u90get9029090hOT(this.jself, l90owner, jm90substring9029090hII9090cString(l90path, 0, l90dot)), jm90substring9019090hI9090cString(l90path, (l90dot + 1))));
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90value := GDInstructionVariables9090u90get9029090hOT(this.jself, l90owner, l90path);
        IF jr90exc # NIL THEN RETURN FALSE END;
        RETURN ((l90value # this.f90removed) & (l90value # NIL));
    RETURN FALSE;
END m90has9029090pOT90rZ;
(*jparams GDInstructionVariables__s_convert_2__pOO Class,Object*)
PROCEDURE GDInstructionVariables9090s90convert9029090pOO*(l90type: Object; l90value: Object): Object;
  VAR
    l90number: Object;
BEGIN
    GDInstructionVariables9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
        IF (l90type = jr90classNamed(jr90str("String"))) THEN
            RETURN jm90toString9009090h9090cObject(l90value);
        END;
        IF jr90exc # NIL THEN RETURN NIL END;
        IF jisa90Number(l90value) THEN
            l90number := jcast90Number(l90value);
            IF jr90exc # NIL THEN RETURN NIL END;
            IF (l90type = Integer9090sget90TYPE()) THEN
                RETURN Integer9090s90valueOf9019090hI(jm90intValue9009090h9090cNumber(l90number));
            END;
            IF jr90exc # NIL THEN RETURN NIL END;
            IF (l90type = Long9090sget90TYPE()) THEN
                RETURN Long9090s90valueOf9019090hJ(jm90longValue9009090h9090cNumber(l90number));
            END;
            IF jr90exc # NIL THEN RETURN NIL END;
            IF (l90type = Float9090sget90TYPE()) THEN
                RETURN Float9090s90valueOf9019090hF(jm90floatValue9009090h9090cNumber(l90number));
            END;
            IF jr90exc # NIL THEN RETURN NIL END;
            IF (l90type = Double9090sget90TYPE()) THEN
                RETURN Double9090s90valueOf9019090hD(jm90doubleValue9009090h9090cNumber(l90number));
            END;
            IF jr90exc # NIL THEN RETURN NIL END;
            IF (l90type = Short9090sget90TYPE()) THEN
                RETURN Integer9090s90valueOf9019090hI(jm90shortValue9009090h9090cNumber(l90number));
            END;
            IF jr90exc # NIL THEN RETURN NIL END;
        END;
        IF jr90exc # NIL THEN RETURN NIL END;
        RETURN l90value;
    RETURN NIL;
END GDInstructionVariables9090s90convert9029090pOO;
(*jparams GDInstructionVariables__m_set_3__pOTO_rV Object,String,Object*)
PROCEDURE (VAR this: GDInstructionVariablesDesc) m90set9039090pOTO90rV*(l90owner: Object; l90path: Object; l90value: Object);
  VAR
    l90dot: INTEGER;
    l90name: Object;
    l90index: INTEGER;
    l90values: Object;
    l90field: Object;
BEGIN
        IF jm90isEmpty9009090h9090cString(l90path) THEN
            RETURN;
        END;
        IF jr90exc # NIL THEN RETURN END;
        l90dot := jm90indexOf9019090hC9090cString(l90path, 46);
        IF jr90exc # NIL THEN RETURN END;
        IF (l90dot > 0) THEN
            l90name := jm90substring9029090hII9090cString(l90path, 0, l90dot);
            IF jr90exc # NIL THEN RETURN END;
            IF (~GDInstructionVariables9090u90has9029090hOT(this.jself, l90owner, l90name)) THEN
                GDInstructionVariables9090u90set9039090hOTO(this.jself, l90owner, l90name, HashMap9090new9009090h());
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            GDInstructionVariables9090u90set9039090hOTO(this.jself, GDInstructionVariables9090u90get9029090hOT(this.jself, l90owner, l90name), jm90substring9019090hI9090cString(l90path, (l90dot + 1)), l90value);
            IF jr90exc # NIL THEN RETURN END;
            RETURN;
        END;
        IF jr90exc # NIL THEN RETURN END;
        IF ((jm90isArray9009090h(jr90classOf(l90owner)) & Character9090s90isDigit9019090hU(jm90charAt9019090hI9090cString(l90path, 0))) & (l90value # this.f90removed)) THEN
            l90index := Integer9090s90parseInt9019090hT(l90path);
            IF jr90exc # NIL THEN RETURN END;
            IF ((l90index >= 0) & (l90index < Array9090s90getLength9019090hO(l90owner))) THEN
                Array9090s90set9039090hOIO(l90owner, l90index, GDInstructionVariables9090s90convert9029090hUO(jm90getComponentType9009090h(jr90classOf(l90owner)), l90value));
                IF jr90exc # NIL THEN RETURN END;
                RETURN;
            END;
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        IF jisa90Map(l90owner) THEN
            l90values := jcast90Map(l90owner);
            IF jr90exc # NIL THEN RETURN END;
            IF (l90value = this.f90removed) THEN
                jm90remove9019090hT9090cMap(l90values, l90path);
                IF jr90exc # NIL THEN RETURN END;
            ELSE
                jm90put9029090hTO9090cMap(l90values, l90path, l90value);
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            RETURN;
        END;
        IF jr90exc # NIL THEN RETURN END;
        l90field := GDInstructionVariables9090u90field9029090hOT(this.jself, l90owner, l90path);
        IF jr90exc # NIL THEN RETURN END;
        IF ((((l90field = NIL) & (l90value # this.f90removed)) & jisa90GDVariableNames(l90owner)) & jm90setVariableByName9029090hTO9090cGDVariableNames((jcast90GDVariableNames(l90owner)), l90path, l90value)) THEN
            RETURN;
        END;
        IF jr90exc # NIL THEN RETURN END;
        IF (((((l90field # NIL) & (l90value # this.f90removed)) & (~Modifier9090s90isFinal9019090hU(jm90getModifiers9009090h9090cField(l90field)))) & (((~jm90isPrimitive9009090h9090cClass(jm90getType9009090h9090cField(l90field))) OR (~(jisa90String(l90value)))))) & (((~jm90isArray9009090h(jr90classOf(l90value))) OR jm90isAssignableFrom9019090hU9090cClass(jm90getType9009090h9090cField(l90field), jr90classOf(l90value))))) THEN
            jm90set9029090hOO9090cField(l90field, l90owner, GDInstructionVariables9090s90convert9029090hOO(jm90getType9009090h9090cField(l90field), l90value));
            IF jr90exc # NIL THEN RETURN END;
            IF jm90containsKey9019090hO9090cWeakHashMap(this.f90dynamic, l90owner) THEN
                jm90remove9019090hT9090cHashMap(jm90get9019090hO9090cWeakHashMap(this.f90dynamic, l90owner), l90path);
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
        ELSE
            GDInstructionVariables9090u90putDynamic9039090hOTO(this.jself, l90owner, l90path, l90value);
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90set9039090pOTO90rV;
(*jparams GDInstructionVariables__m_putDynamic_3__pOTO_rV Object,String,Object*)
PROCEDURE (VAR this: GDInstructionVariablesDesc) m90putDynamic9039090pOTO90rV*(l90owner: Object; l90path: Object; l90value: Object);
BEGIN
        IF (~jm90containsKey9019090hO9090cWeakHashMap(this.f90dynamic, l90owner)) THEN
            jm90put9029090hOO9090cWeakHashMap(this.f90dynamic, l90owner, HashMap9090new9009090h());
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        jm90put9029090hTO9090cHashMap(jm90get9019090hO9090cWeakHashMap(this.f90dynamic, l90owner), l90path, l90value);
        IF jr90exc # NIL THEN RETURN END;
END m90putDynamic9039090pOTO90rV;
(*jparams GDInstructionVariables__m_appendAll_3__pOTT_rV Object,String,String*)
PROCEDURE (VAR this: GDInstructionVariablesDesc) m90appendAll9039090pOTT90rV*(l90owner: Object; l90source: Object; l90name: Object);
  VAR
    l90array: Object;
    l90target: Object;
    l90rows: JObjArray;
    l90previous90j1: JObjArray;
    l90joined: JObjArray;
    l90index: INTEGER;
    l90start: INTEGER;
    l90size: INTEGER;
    l90result: Object;
    l90value: Object;
    l90i: INTEGER;
BEGIN
        l90array := GDInstructionVariables9090u90get9029090hOT(this.jself, l90owner, l90source);
        IF jr90exc # NIL THEN RETURN END;
        l90target := GDInstructionVariables9090u90get9029090hOT(this.jself, l90owner, l90name);
        IF jr90exc # NIL THEN RETURN END;
        IF (jr90isArray(l90array) & jr90isArray(l90target)) THEN
            l90rows := jr90toObjArray(l90array);
            IF jr90exc # NIL THEN RETURN END;
            l90previous90j1 := jr90toObjArray(l90target);
            IF jr90exc # NIL THEN RETURN END;
            l90joined := jr90newObjArray((jr90alen(l90previous90j1) + jr90alen(l90rows)));
            IF jr90exc # NIL THEN RETURN END;
            System9090s90arraycopy9059090hAT2IAT2II(l90previous90j1, 0, l90joined, 0, jr90alen(l90previous90j1));
            IF jr90exc # NIL THEN RETURN END;
            l90index := 0;
            WHILE (l90index < jr90alen(l90rows)) DO
                IF jr90exc # NIL THEN RETURN END;
                l90joined.a[(jr90alen(l90previous90j1) + l90index)] := jr90toObjArray(Arrays9090s90copyOf9029090hATI(jr90toObjArray(l90rows.a[l90index]), jr90alen(jr90toObjArray(l90rows.a[l90index]))));
                IF jr90exc # NIL THEN RETURN END;
                l90index := l90index + 1;
            END;
            IF jr90exc # NIL THEN RETURN END;
            GDInstructionVariables9090u90set9039090hOTAT2(this.jself, l90owner, l90name, l90joined);
            IF jr90exc # NIL THEN RETURN END;
            RETURN;
        END;
        IF jr90exc # NIL THEN RETURN END;
        l90start := Array9090s90getLength9019090hO(l90target);
        IF jr90exc # NIL THEN RETURN END;
        l90size := Array9090s90getLength9019090hO(l90array);
        IF jr90exc # NIL THEN RETURN END;
        l90result := Array9090s90newInstance9029090hUI(jm90getComponentType9009090h(jr90classOf(l90target)), (l90start + l90size));
        IF jr90exc # NIL THEN RETURN END;
        System9090s90arraycopy9059090hOIOII(l90target, 0, l90result, 0, l90start);
        IF jr90exc # NIL THEN RETURN END;
        l90i := 0;
        WHILE (l90i < l90size) DO
            IF jr90exc # NIL THEN RETURN END;
            l90value := Array9090s90get9029090hOI(l90array, l90i);
            IF jr90exc # NIL THEN RETURN END;
            IF jr90isArray(l90value) THEN
                Array9090s90set9039090hOIU(l90result, (l90start + l90i), Arrays9090s90copyOf9029090hATI(jr90toObjArray(l90value), jr90alen((jr90toObjArray(l90value)))));
                IF jr90exc # NIL THEN RETURN END;
            ELSE
                Array9090s90set9039090hOIO(l90result, (l90start + l90i), l90value);
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            l90i := l90i + 1;
        END;
        IF jr90exc # NIL THEN RETURN END;
        GDInstructionVariables9090u90set9039090hOTO(this.jself, l90owner, l90name, l90result);
        IF jr90exc # NIL THEN RETURN END;
END m90appendAll9039090pOTT90rV;
(*jparams GDInstructionVariables__m_reorder_3__pOTZ_rV Object,String,_*)
PROCEDURE (VAR this: GDInstructionVariablesDesc) m90reorder9039090pOTZ90rV*(l90owner: Object; l90name: Object; l90shuffle: BOOLEAN);
  VAR
    l90array: Object;
    l90minimum: INTEGER;
    l90j: INTEGER;
    l90value: Object;
    l90pick: INTEGER;
    l90i: INTEGER;
BEGIN
        l90array := GDInstructionVariables9090u90get9029090hOT(this.jself, l90owner, l90name);
        IF jr90exc # NIL THEN RETURN END;
        l90i := (Array9090s90getLength9019090hO(l90array) - 1);
        IF jr90exc # NIL THEN RETURN END;
        WHILE (l90i > 0) DO
            IF jr90exc # NIL THEN RETURN END;
            IF l90shuffle THEN
                l90pick := jr90d2i(((Math9090s90random9009090h() * jr90d(jr90d(((l90i + 1)))))));
                IF jr90exc # NIL THEN RETURN END;
                l90value := Array9090s90get9029090hOI(l90array, l90i);
                IF jr90exc # NIL THEN RETURN END;
                Array9090s90set9039090hOIU(l90array, l90i, Array9090s90get9029090hOI(l90array, l90pick));
                IF jr90exc # NIL THEN RETURN END;
                Array9090s90set9039090hOIO(l90array, l90pick, l90value);
                IF jr90exc # NIL THEN RETURN END;
            ELSE
                l90minimum := l90i;
                l90j := 0;
        WHILE (l90j < l90i) DO
            IF jr90exc # NIL THEN RETURN END;
                    IF (Double9090s90parseDouble9019090hT(jm90toString9009090h(Array9090s90get9029090hOI(l90array, l90j))) < Double9090s90parseDouble9019090hT(jm90toString9009090h(Array9090s90get9029090hOI(l90array, l90minimum)))) THEN
                        l90minimum := l90j;
                    END;
                    IF jr90exc # NIL THEN RETURN END;
            l90j := l90j + 1;
                END;
                IF jr90exc # NIL THEN RETURN END;
                l90value := Array9090s90get9029090hOI(l90array, l90i);
                IF jr90exc # NIL THEN RETURN END;
                Array9090s90set9039090hOIU(l90array, l90i, Array9090s90get9029090hOI(l90array, l90minimum));
                IF jr90exc # NIL THEN RETURN END;
                Array9090s90set9039090hOIO(l90array, l90minimum, l90value);
                IF jr90exc # NIL THEN RETURN END;
            END;
            l90i := l90i - 1;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90reorder9039090pOTZ90rV;
(*jparams GDInstructionVariables__m_pushString_3__pOTT_rV Object,String,String*)
PROCEDURE (VAR this: GDInstructionVariablesDesc) m90pushString9039090pOTT90rV*(l90owner: Object; l90path: Object; l90value90j1: Object);
  VAR
    l90current: Object;
    l90size: INTEGER;
    l90result90j1: JObjArray;
    l90index: INTEGER;
  PROCEDURE jif90N1006995(): INTEGER;
  BEGIN
    IF ((l90current # NIL) & jm90isArray9009090h(jr90classOf(l90current))) THEN RETURN Array9090s90getLength9019090hO(l90current) ELSE RETURN 0 END;
  END jif90N1006995;
BEGIN
        l90current := GDInstructionVariables9090u90get9029090hOT(this.jself, l90owner, l90path);
        IF jr90exc # NIL THEN RETURN END;
        l90size := jif90N1006995();
        IF jr90exc # NIL THEN RETURN END;
        l90result90j1 := jr90newObjArray((l90size + 1));
        IF jr90exc # NIL THEN RETURN END;
        l90index := 0;
        WHILE (l90index < l90size) DO
            IF jr90exc # NIL THEN RETURN END;
            l90result90j1.a[l90index] := String9090s90valueOf9019090hU(Array9090s90get9029090hOI(l90current, l90index));
            IF jr90exc # NIL THEN RETURN END;
            l90index := l90index + 1;
        END;
        IF jr90exc # NIL THEN RETURN END;
        l90result90j1.a[l90size] := l90value90j1;
        GDInstructionVariables9090u90set9039090hOTAT(this.jself, l90owner, l90path, l90result90j1);
        IF jr90exc # NIL THEN RETURN END;
END m90pushString9039090pOTT90rV;
(*jparams GDInstructionVariables__m_removeChild_3__pOTT_rV Object,String,String*)
PROCEDURE (VAR this: GDInstructionVariablesDesc) m90removeChild9039090pOTT90rV*(l90owner: Object; l90path: Object; l90child: Object);
BEGIN
        IF GDInstructionVariables9090u90has9029090hOT(this.jself, l90owner, l90path) THEN
            GDInstructionVariables9090u90set9039090hOTO(this.jself, GDInstructionVariables9090u90get9029090hOT(this.jself, l90owner, l90path), l90child, this.f90removed);
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90removeChild9039090pOTT90rV;
(*jparams GDInstructionVariables__m_childKeys_2__pOT_rAT Object,String*)
PROCEDURE (VAR this: GDInstructionVariablesDesc) m90childKeys9029090pOT90rAT*(l90owner: Object; l90path: Object): JObjArray;
  VAR
    l90value: Object;
    l90names90j1: Object;
    l90key90j1: Object;
    l90indices: JObjArray;
    l90index: INTEGER;
    l90field: Object;
    jfi90N101638: INTEGER;
    jfit90N101638: Object;
    jfi90N1023099: INTEGER;
    jfit90N1023099: Object;
BEGIN
        IF (~GDInstructionVariables9090u90has9029090hOT(this.jself, l90owner, l90path)) THEN
            RETURN jr90newObjArray(0);
        END;
        IF jr90exc # NIL THEN RETURN NIL END;
        l90value := GDInstructionVariables9090u90get9029090hOT(this.jself, l90owner, l90path);
        IF jr90exc # NIL THEN RETURN NIL END;
        IF jisa90Map(l90value) THEN
            l90names90j1 := ArrayList9090new9009090h();
            IF jr90exc # NIL THEN RETURN NIL END;
            jfit90N101638 := jm90iterator9009090h(jm90keySet9009090h9090cMap((jcast90Map(l90value))));
            IF jr90exc # NIL THEN RETURN NIL END;
            jfi90N101638 := 0;
            LOOP
                IF ~jm90hasNext9009090h9090cIterator(jfit90N101638) THEN EXIT END;
                IF jr90exc # NIL THEN RETURN NIL END;
                l90key90j1 := jm90next9009090h9090cIterator(jfit90N101638);
                IF jr90exc # NIL THEN RETURN NIL END;
                jm90add9019090hT9090cArrayList(l90names90j1, String9090s90valueOf9019090hO(l90key90j1));
                IF jr90exc # NIL THEN RETURN NIL END;
            END;
            RETURN jm90toArray9019090hAT9090cArrayList(l90names90j1, jr90newObjArray(0));
        END;
        IF jr90exc # NIL THEN RETURN NIL END;
        IF ((jm90isArray9009090h(jr90classOf(l90value)) OR jisa90ArrayList(l90value)) OR jisa90BasicArrayList(l90value)) THEN
            l90indices := jr90newObjArray(GDInstructionVariables9090u90count9029090hOT(this.jself, l90owner, l90path));
            IF jr90exc # NIL THEN RETURN NIL END;
            l90index := 0;
            WHILE (l90index < jr90alen(l90indices)) DO
                IF jr90exc # NIL THEN RETURN NIL END;
                l90indices.a[l90index] := Integer9090s90toString9019090hI(l90index);
                IF jr90exc # NIL THEN RETURN NIL END;
                l90index := l90index + 1;
            END;
            IF jr90exc # NIL THEN RETURN NIL END;
            RETURN l90indices;
        END;
        IF jr90exc # NIL THEN RETURN NIL END;
        IF ((jisa90String(l90value) OR jisa90Boolean(l90value)) OR jisa90Number(l90value)) THEN
            RETURN jr90newObjArray(0);
        END;
        IF jr90exc # NIL THEN RETURN NIL END;
        l90names90j1 := ArrayList9090new9009090h();
        IF jr90exc # NIL THEN RETURN NIL END;
        jfit90N1023099 := jm90iterator9009090h(jm90getFields9009090h(jr90classOf(l90value)));
        IF jr90exc # NIL THEN RETURN NIL END;
        jfi90N1023099 := 0;
        LOOP
            IF ~jm90hasNext9009090h9090cIterator(jfit90N1023099) THEN EXIT END;
            IF jr90exc # NIL THEN RETURN NIL END;
            l90field := jm90next9009090h9090cIterator(jfit90N1023099);
            IF jr90exc # NIL THEN RETURN NIL END;
            IF (~Modifier9090s90isStatic9019090hU(jm90getModifiers9009090h9090cField(l90field))) THEN
                jm90add9019090hT9090cArrayList(l90names90j1, jm90getName9009090h9090cField(l90field));
                IF jr90exc # NIL THEN RETURN NIL END;
            END;
            IF jr90exc # NIL THEN RETURN NIL END;
        END;
        RETURN GDInstructionVariables9090u90structureKeys9029090hOAO(this.jself, l90value, jm90toArray9019090hAT9090cArrayList(l90names90j1, jr90newObjArray(0)));
    RETURN NIL;
END m90childKeys9029090pOT90rAT;
(*jparams GDInstructionVariables__m_structureKeys_2__pOAT_rAT Object,_*)
PROCEDURE (VAR this: GDInstructionVariablesDesc) m90structureKeys9029090pOAT90rAT*(l90structure: Object; l90declared: JObjArray): JObjArray;
  VAR
    l90names90j1: Object;
    l90name: Object;
    jfi90N102681: INTEGER;
    jfit90N102681: JObjArray;
    jfi90N102840: INTEGER;
    jfit90N102840: Object;
BEGIN
        l90names90j1 := ArrayList9090new9009090h();
        IF jr90exc # NIL THEN RETURN NIL END;
        jfit90N102681 := l90declared;
        jfi90N102681 := 0;
        LOOP
            IF jfi90N102681 >= jfit90N102681.jlen THEN EXIT END;
            l90name := jfit90N102681.a[jfi90N102681]; jfi90N102681 := jfi90N102681 + 1;
            IF GDInstructionVariables9090u90has9029090hOT(this.jself, l90structure, l90name) THEN
                jm90add9019090hT9090cArrayList(l90names90j1, l90name);
                IF jr90exc # NIL THEN RETURN NIL END;
            END;
            IF jr90exc # NIL THEN RETURN NIL END;
        END;
        IF jm90containsKey9019090hO9090cWeakHashMap(this.f90dynamic, l90structure) THEN
            jfit90N102840 := jm90iterator9009090h(jm90keySet9009090h9090cHashMap(jm90get9019090hO9090cWeakHashMap(this.f90dynamic, l90structure)));
            IF jr90exc # NIL THEN RETURN NIL END;
            jfi90N102840 := 0;
            LOOP
                IF ~jm90hasNext9009090h9090cIterator(jfit90N102840) THEN EXIT END;
                IF jr90exc # NIL THEN RETURN NIL END;
                l90name := jm90next9009090h9090cIterator(jfit90N102840);
                IF jr90exc # NIL THEN RETURN NIL END;
                IF ((~jm90contains9019090hT9090cArrayList(l90names90j1, l90name)) & GDInstructionVariables9090u90has9029090hOT(this.jself, l90structure, l90name)) THEN
                    jm90add9019090hT9090cArrayList(l90names90j1, l90name);
                    IF jr90exc # NIL THEN RETURN NIL END;
                END;
                IF jr90exc # NIL THEN RETURN NIL END;
            END;
        END;
        IF jr90exc # NIL THEN RETURN NIL END;
        RETURN jm90toArray9019090hAT9090cArrayList(l90names90j1, jr90newObjArray(0));
    RETURN NIL;
END m90structureKeys9029090pOAT90rAT;
(*jparams GDInstructionVariables__m_count_2__pOT_rI Object,String*)
PROCEDURE (VAR this: GDInstructionVariablesDesc) m90count9029090pOT90rI*(l90owner: Object; l90name: Object): INTEGER;
  VAR
    l90value: Object;
    l90count: INTEGER;
    l90field: Object;
    jfi90N103688: INTEGER;
    jfit90N103688: Object;
BEGIN
        IF (~GDInstructionVariables9090u90has9029090hOT(this.jself, l90owner, l90name)) THEN
            RETURN 0;
        END;
        IF jr90exc # NIL THEN RETURN 0 END;
        l90value := GDInstructionVariables9090u90get9029090hOT(this.jself, l90owner, l90name);
        IF jr90exc # NIL THEN RETURN 0 END;
        IF jm90isArray9009090h(jr90classOf(l90value)) THEN
            RETURN Array9090s90getLength9019090hO(l90value);
        END;
        IF jr90exc # NIL THEN RETURN 0 END;
        IF jisa90Map(l90value) THEN
            RETURN jm90size9009090h9090cMap((jcast90Map(l90value)));
        END;
        IF jr90exc # NIL THEN RETURN 0 END;
        IF jisa90ArrayList(l90value) THEN
            RETURN jm90size9009090h9090cArrayList((jcast90ArrayList(l90value)));
        END;
        IF jr90exc # NIL THEN RETURN 0 END;
        IF jisa90BasicArrayList(l90value) THEN
            RETURN jm90size9009090h9090cBasicArrayList((jcast90BasicArrayList(l90value)));
        END;
        IF jr90exc # NIL THEN RETURN 0 END;
        IF ((jisa90Number(l90value) OR jisa90String(l90value)) OR jisa90Boolean(l90value)) THEN
            RETURN 0;
        END;
        IF jr90exc # NIL THEN RETURN 0 END;
        l90count := 0;
        jfit90N103688 := jm90iterator9009090h(jm90getDeclaredFields9009090h(jr90classOf(l90value)));
        IF jr90exc # NIL THEN RETURN 0 END;
        jfi90N103688 := 0;
        LOOP
            IF ~jm90hasNext9009090h9090cIterator(jfit90N103688) THEN EXIT END;
            IF jr90exc # NIL THEN RETURN 0 END;
            l90field := jm90next9009090h9090cIterator(jfit90N103688);
            IF jr90exc # NIL THEN RETURN 0 END;
            IF ((Modifier9090s90isPublic9019090hU(jm90getModifiers9009090h9090cField(l90field)) & (~Modifier9090s90isStatic9019090hU(jm90getModifiers9009090h9090cField(l90field)))) & GDInstructionVariables9090u90has9029090hOT(this.jself, l90value, jm90getName9009090h9090cField(l90field))) THEN
                l90count := l90count + 1;
            END;
            IF jr90exc # NIL THEN RETURN 0 END;
        END;
        RETURN l90count;
    RETURN 0;
END m90count9029090pOT90rI;
(*jparams GDInstructionVariables__m_removeAt_3__pOTI_rV Object,String,_*)
PROCEDURE (VAR this: GDInstructionVariablesDesc) m90removeAt9039090pOTI90rV*(l90owner: Object; l90path: Object; l90index: INTEGER);
  VAR
    l90current: Object;
    l90size: INTEGER;
    l90position: INTEGER;
  PROCEDURE jif90N10429999(): INTEGER;
  BEGIN
    IF (l90index < 0) THEN RETURN Math9090s90max9029090hII(0, (l90size + l90index)) ELSE RETURN l90index END;
  END jif90N10429999;
BEGIN
        IF (~GDInstructionVariables9090u90has9029090hOT(this.jself, l90owner, l90path)) THEN
            RETURN;
        END;
        IF jr90exc # NIL THEN RETURN END;
        l90current := GDInstructionVariables9090u90get9029090hOT(this.jself, l90owner, l90path);
        IF jr90exc # NIL THEN RETURN END;
        IF (((~jm90isArray9009090h(jr90classOf(l90current))) & (~(jisa90BasicArrayList(l90current)))) & (~(jisa90ArrayList(l90current)))) THEN
            RETURN;
        END;
        IF jr90exc # NIL THEN RETURN END;
        l90size := GDInstructionVariables9090u90count9029090hOT(this.jself, l90owner, l90path);
        IF jr90exc # NIL THEN RETURN END;
        l90position := jif90N10429999();
        IF jr90exc # NIL THEN RETURN END;
        IF (l90position >= l90size) THEN
            RETURN;
        END;
        IF jr90exc # NIL THEN RETURN END;
        IF jisa90ArrayList(l90current) THEN
            jm90remove9019090hI9090cArrayList((jcast90ArrayList(l90current)), l90position);
            IF jr90exc # NIL THEN RETURN END;
            RETURN;
        END;
        IF jr90exc # NIL THEN RETURN END;
        GDInstructionVariables9090u90resize9059090hOTIIZ(this.jself, l90owner, l90path, l90position, 0, FALSE);
        IF jr90exc # NIL THEN RETURN END;
END m90removeAt9039090pOTI90rV;
(*jparams GDInstructionVariables__m_resize_5__pOTIDZ_rV Object,String,_,_,_*)
PROCEDURE (VAR this: GDInstructionVariablesDesc) m90resize9059090pOTIDZ90rV*(l90owner: Object; l90name: Object; l90index: INTEGER; l90number90j1: LONGREAL; l90push: BOOLEAN);
  VAR
    l90array: Object;
    l90size: INTEGER;
    l90list: Object;
    l90type: Object;
    l90result: Object;
  PROCEDURE jif90N105355(): INTEGER;
  BEGIN
    IF l90push THEN RETURN (l90size + 1) ELSE RETURN (l90size - 1) END;
  END jif90N105355;
BEGIN
        IF (~GDInstructionVariables9090u90has9029090hOT(this.jself, l90owner, l90name)) THEN
            IF l90push THEN
                GDInstructionVariables9090u90set9039090hOTAD(this.jself, l90owner, l90name, jr90putDouble(jr90newDoubleArray(1), 0, l90number90j1));
                IF jr90exc # NIL THEN RETURN END;
            END;
            RETURN;
        END;
        IF jr90exc # NIL THEN RETURN END;
        l90array := GDInstructionVariables9090u90get9029090hOT(this.jself, l90owner, l90name);
        IF jr90exc # NIL THEN RETURN END;
        l90size := GDInstructionVariables9090u90count9029090hOT(this.jself, l90owner, l90name);
        IF jr90exc # NIL THEN RETURN END;
        IF ((~l90push) & (((l90index < 0) OR (l90index >= l90size)))) THEN
            RETURN;
        END;
        IF jr90exc # NIL THEN RETURN END;
        IF jisa90BasicArrayList(l90array) THEN
            l90list := jcast90BasicArrayList(l90array);
            IF jr90exc # NIL THEN RETURN END;
            IF l90push THEN
                jm90add9019090hO9090cBasicArrayList(l90list, Double9090s90valueOf9019090hD(l90number90j1));
                IF jr90exc # NIL THEN RETURN END;
            ELSE
                jm90remove9019090hI9090cBasicArrayList(l90list, l90index);
                IF jr90exc # NIL THEN RETURN END;
            END;
            RETURN;
        END;
        IF jr90exc # NIL THEN RETURN END;
        l90type := jm90getComponentType9009090h(jr90classOf(l90array));
        IF jr90exc # NIL THEN RETURN END;
        IF (l90type = NIL) THEN
            jr90throw(IllegalArgumentException9090new9019090hT(jr90concat(jr90str("Expected array "), l90name)));
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        l90result := Array9090s90newInstance9029090hOI(l90type, jif90N105355());
        IF jr90exc # NIL THEN RETURN END;
        IF l90push THEN
            System9090s90arraycopy9059090hOIOII(l90array, 0, l90result, 0, l90size);
            IF jr90exc # NIL THEN RETURN END;
            Array9090s90set9039090hOIO(l90result, l90size, GDInstructionVariables9090s90convert9029090hOO(l90type, Double9090s90valueOf9019090hD(l90number90j1)));
            IF jr90exc # NIL THEN RETURN END;
        ELSE
            System9090s90arraycopy9059090hOIOII(l90array, 0, l90result, 0, l90index);
            IF jr90exc # NIL THEN RETURN END;
            System9090s90arraycopy9059090hOIOII(l90array, (l90index + 1), l90result, l90index, ((l90size - l90index) - 1));
            IF jr90exc # NIL THEN RETURN END;
        END;
        GDInstructionVariables9090u90set9039090hOTO(this.jself, l90owner, l90name, l90result);
        IF jr90exc # NIL THEN RETURN END;
END m90resize9059090pOTIDZ90rV;
(*jparams GDInstructionVariables__m_collect_3__pOTO_rV Object,String,ArrayList*)
PROCEDURE (VAR this: GDInstructionVariablesDesc) m90collect9039090pOTO90rV*(l90owner: Object; l90anyType: Object; l90layers: Object);
  VAR
    l90list90j2: Object;
    l90state: Object;
BEGIN
        l90list90j2 := jr90concat(l90anyType, jr90str("GDGameLayerList"));
        IF jr90exc # NIL THEN RETURN END;
        IF GDInstructionVariables9090u90has9029090hOT(this.jself, l90owner, l90list90j2) THEN
            GDInstructionVariables9090u90collectList9029090hOO(this.jself, jcast90BasicArrayList(GDInstructionVariables9090u90get9029090hOT(this.jself, l90owner, l90list90j2)), l90layers);
            IF jr90exc # NIL THEN RETURN END;
        ELSIF GDInstructionVariables9090u90has9029090hOT(this.jself, l90owner, jr90concat(l90list90j2, jr90str("OfList"))) THEN
            GDInstructionVariables9090u90collectList9029090hOO(this.jself, jcast90BasicArrayList(GDInstructionVariables9090u90get9029090hOT(this.jself, l90owner, jr90concat(l90list90j2, jr90str("OfList")))), l90layers);
            IF jr90exc # NIL THEN RETURN END;
        ELSIF jisa90GDSceneGlobals(l90owner) THEN
            l90state := jgetf90instructions9090cGDSceneGlobals((jcast90GDSceneGlobals(l90owner)));
            IF jr90exc # NIL THEN RETURN END;
            IF jm90containsKey9019090hT9090cHashMap(jgetf90layerListMap9090cGDInstructionState(l90state), l90anyType) THEN
                GDInstructionVariables9090u90collectList9029090hOO(this.jself, jm90get9019090hT9090cHashMap(jgetf90layerListMap9090cGDInstructionState(l90state), l90anyType), l90layers);
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90collect9039090pOTO90rV;
(*jparams GDInstructionVariables__m_collectList_2__pOO_rV BasicArrayList,ArrayList*)
PROCEDURE (VAR this: GDInstructionVariablesDesc) m90collectList9029090pOO90rV*(l90list: Object; l90layers: Object);
  VAR
    l90element: Object;
    l90index: INTEGER;
BEGIN
        l90index := 0;
        WHILE (l90index < jm90size9009090h9090cBasicArrayList(l90list)) DO
            IF jr90exc # NIL THEN RETURN END;
            l90element := jm90get9019090hI9090cBasicArrayList(l90list, l90index);
            IF jr90exc # NIL THEN RETURN END;
            IF jisa90GDGameLayer(l90element) THEN
                jm90add9019090hO9090cArrayList(l90layers, jcast90GDGameLayer(l90element));
                IF jr90exc # NIL THEN RETURN END;
            ELSIF jisa90BasicArrayList(l90element) THEN
                GDInstructionVariables9090u90collectList9029090hOO(this.jself, jcast90BasicArrayList(l90element), l90layers);
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            l90index := l90index + 1;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90collectList9029090pOO90rV;

