(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.gdevelop.extensions.builtin.metadata*)

(*jclass GDBehaviorMetadata extends Object*)
TYPE
  GDBehaviorMetadata* = POINTER TO GDBehaviorMetadataDesc;
  GDBehaviorMetadataDesc* = RECORD (ObjectDesc)
    f90commonSeps*: Object;
    f90parameterFactory*: Object;
    f90extensionNamespace*: Object;
    f90aname*: Object;
    f90fullname*: Object;
    f90defaultName*: Object;
    f90description*: Object;
    f90group*: Object;
    f90icon24x24*: Object;
    f90className*: Object;
    f90behavior*: Object;
    f90behaviorsSharedData*: Object;
    f90conditionInstructionMetadataList*: Object;
    f90actionInstructionMetadataList*: Object;
    f90nameToConditionInstructionMetadataMap*: Object;
    f90nameToActionInstructionMetadataMap*: Object;
    f90nameToExpressionMetadataMap*: Object;
    f90nameToStrExpressionMetadataMap*: Object;
  END;
VAR
  GDBehaviorMetadata9090sinit: BOOLEAN;
  GDBehaviorMetadata9090sv90RETURN90*: Object;
  GDBehaviorMetadata9090sv90COMPARE90*: Object;
PROCEDURE GDBehaviorMetadata9090sget90RETURN90*(): Object; BEGIN GDBehaviorMetadata9090clinit(); RETURN GDBehaviorMetadata9090sv90RETURN90 END GDBehaviorMetadata9090sget90RETURN90;
PROCEDURE GDBehaviorMetadata9090sset90RETURN90*(v: Object): Object; BEGIN GDBehaviorMetadata9090clinit(); GDBehaviorMetadata9090sv90RETURN90 := v; RETURN v END GDBehaviorMetadata9090sset90RETURN90;
PROCEDURE GDBehaviorMetadata9090sget90COMPARE90*(): Object; BEGIN GDBehaviorMetadata9090clinit(); RETURN GDBehaviorMetadata9090sv90COMPARE90 END GDBehaviorMetadata9090sget90COMPARE90;
PROCEDURE GDBehaviorMetadata9090sset90COMPARE90*(v: Object): Object; BEGIN GDBehaviorMetadata9090clinit(); GDBehaviorMetadata9090sv90COMPARE90 := v; RETURN v END GDBehaviorMetadata9090sset90COMPARE90;
PROCEDURE GDBehaviorMetadata9090clinit*();
BEGIN
    IF GDBehaviorMetadata9090sinit THEN RETURN END;
    GDBehaviorMetadata9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
    GDBehaviorMetadata9090sv90RETURN90 := jr90str("Return ");
    IF jr90exc # NIL THEN RETURN END;
    GDBehaviorMetadata9090sv90COMPARE90 := jr90str("Compare ");
    IF jr90exc # NIL THEN RETURN END;
END GDBehaviorMetadata9090clinit;
PROCEDURE GDBehaviorMetadata9090initFields*(this: GDBehaviorMetadata);
BEGIN
    this.f90commonSeps := CommonSeps9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90parameterFactory := GDParameterFactory9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90conditionInstructionMetadataList := BasicArrayListD9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90actionInstructionMetadataList := BasicArrayListD9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90nameToConditionInstructionMetadataMap := ABHashMap9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90nameToActionInstructionMetadataMap := ABHashMap9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90nameToExpressionMetadataMap := ABHashMap9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90nameToStrExpressionMetadataMap := ABHashMap9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
END GDBehaviorMetadata9090initFields;
PROCEDURE GDBehaviorMetadata9090init90109090pTTTTTTTTOO*(this: GDBehaviorMetadata; l90extensionNamespace: Object; l90name: Object; l90fullname: Object; l90defaultName: Object; l90description: Object; l90group: Object; l90icon24x24: Object; l90className: Object; l90behavior: Object; l90behaviorsSharedData: Object);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDBehaviorMetadata9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
        this.f90extensionNamespace := l90extensionNamespace;
        this.f90aname := l90name;
        this.f90fullname := l90fullname;
        this.f90defaultName := l90defaultName;
        this.f90description := l90description;
        this.f90group := l90group;
        this.f90icon24x24 := l90icon24x24;
        this.f90className := l90className;
        this.f90behavior := l90behavior;
        this.f90behaviorsSharedData := l90behaviorsSharedData;
END GDBehaviorMetadata9090init90109090pTTTTTTTTOO;
PROCEDURE GDBehaviorMetadata9090new90109090pTTTTTTTTOO*(l90extensionNamespace: Object; l90name: Object; l90fullname: Object; l90defaultName: Object; l90description: Object; l90group: Object; l90icon24x24: Object; l90className: Object; l90behavior: Object; l90behaviorsSharedData: Object): Object;
  VAR this: GDBehaviorMetadata;
BEGIN
    GDBehaviorMetadata9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDBehaviorMetadata9090init90109090pTTTTTTTTOO(this, l90extensionNamespace, l90name, l90fullname, l90defaultName, l90description, l90group, l90icon24x24, l90className, l90behavior, l90behaviorsSharedData);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDBehaviorMetadata9090new90109090pTTTTTTTTOO;
(*jparams GDBehaviorMetadata__m_addCondition_7__pTTTTTTT_rO String,String,String,String,String,String,String*)
PROCEDURE (VAR this: GDBehaviorMetadataDesc) m90addCondition9079090pTTTTTTT90rO*(l90name: Object; l90fullname: Object; l90description: Object; l90sentence: Object; l90group: Object; l90icon: Object; l90smallicon: Object): Object;
  VAR
    l90nameWithNamespace: Object;
    l90instructionMetadata: Object;
  PROCEDURE jif90N699177(): Object;
  BEGIN
    IF jm90isEmpty9009090h9090cString(this.f90extensionNamespace) THEN RETURN l90name ELSE RETURN jr90concat(this.f90extensionNamespace, l90name) END;
  END jif90N699177;
BEGIN
        l90nameWithNamespace := jif90N699177();
        IF jr90exc # NIL THEN RETURN NIL END;
        l90instructionMetadata := GDInstructionMetadata9090new9089090hTTTTTTTT(this.f90extensionNamespace, l90nameWithNamespace, l90fullname, l90description, l90sentence, l90group, l90icon, l90smallicon);
        IF jr90exc # NIL THEN RETURN NIL END;
        jm90add9019090hO9090cBasicArrayList(this.f90conditionInstructionMetadataList, l90instructionMetadata);
        IF jr90exc # NIL THEN RETURN NIL END;
        RETURN l90instructionMetadata;
    RETURN NIL;
END m90addCondition9079090pTTTTTTT90rO;
(*jparams GDBehaviorMetadata__m_addAction_7__pTTTTTTT_rO String,String,String,String,String,String,String*)
PROCEDURE (VAR this: GDBehaviorMetadataDesc) m90addAction9079090pTTTTTTT90rO*(l90name: Object; l90fullname: Object; l90description: Object; l90sentence: Object; l90group: Object; l90icon: Object; l90smallicon: Object): Object;
  VAR
    l90nameWithNamespace: Object;
    l90instructionMetadata: Object;
  PROCEDURE jif90N699633(): Object;
  BEGIN
    IF jm90isEmpty9009090h9090cString(this.f90extensionNamespace) THEN RETURN l90name ELSE RETURN jr90concat(this.f90extensionNamespace, l90name) END;
  END jif90N699633;
BEGIN
        l90nameWithNamespace := jif90N699633();
        IF jr90exc # NIL THEN RETURN NIL END;
        l90instructionMetadata := GDInstructionMetadata9090new9089090hTTTTTTTT(this.f90extensionNamespace, l90nameWithNamespace, l90fullname, l90description, l90sentence, l90group, l90icon, l90smallicon);
        IF jr90exc # NIL THEN RETURN NIL END;
        jm90add9019090hO9090cBasicArrayList(this.f90actionInstructionMetadataList, l90instructionMetadata);
        IF jr90exc # NIL THEN RETURN NIL END;
        RETURN l90instructionMetadata;
    RETURN NIL;
END m90addAction9079090pTTTTTTT90rO;
(*jparams GDBehaviorMetadata__m_addScopedCondition_7__pTTTTTTT_rO String,String,String,String,String,String,String*)
PROCEDURE (VAR this: GDBehaviorMetadataDesc) m90addScopedCondition9079090pTTTTTTT90rO*(l90name: Object; l90fullname: Object; l90description: Object; l90sentence: Object; l90group: Object; l90icon: Object; l90smallicon: Object): Object;
  VAR
    l90nameWithNamespace: Object;
    l90instructionMetadata: Object;
BEGIN
        l90nameWithNamespace := jm90toString9009090h9090cStringBuilder(jm90append9019090hT9090cStringBuilder(jm90append9019090hT9090cStringBuilder(jm90append9019090hT9090cStringBuilder(StringBuilder9090new9009090h(), GDBehaviorMetadata9090u90getName9009090h(this.jself)), jgetf90NAMESPACE90SEP9090cGDPlatformExtension(GDPlatformExtension9090s90getInstance9009090h())), l90name));
        IF jr90exc # NIL THEN RETURN NIL END;
        l90instructionMetadata := GDInstructionMetadata9090new9089090hTTTTTTTT(this.f90extensionNamespace, l90nameWithNamespace, l90fullname, l90description, l90sentence, l90group, l90icon, l90smallicon);
        IF jr90exc # NIL THEN RETURN NIL END;
        jm90put9029090hTO9090cABHashMap(this.f90nameToConditionInstructionMetadataMap, l90nameWithNamespace, l90instructionMetadata);
        IF jr90exc # NIL THEN RETURN NIL END;
        RETURN l90instructionMetadata;
    RETURN NIL;
END m90addScopedCondition9079090pTTTTTTT90rO;
(*jparams GDBehaviorMetadata__m_addScopedAction_7__pTTTTTTT_rO String,String,String,String,String,String,String*)
PROCEDURE (VAR this: GDBehaviorMetadataDesc) m90addScopedAction9079090pTTTTTTT90rO*(l90name: Object; l90fullname: Object; l90description: Object; l90sentence: Object; l90group: Object; l90icon: Object; l90smallicon: Object): Object;
  VAR
    l90nameWithNamespace: Object;
    l90instructionMetadata: Object;
BEGIN
        l90nameWithNamespace := jm90toString9009090h9090cStringBuilder(jm90append9019090hT9090cStringBuilder(jm90append9019090hT9090cStringBuilder(jm90append9019090hT9090cStringBuilder(StringBuilder9090new9009090h(), GDBehaviorMetadata9090u90getName9009090h(this.jself)), jgetf90NAMESPACE90SEP9090cGDPlatformExtension(GDPlatformExtension9090s90getInstance9009090h())), l90name));
        IF jr90exc # NIL THEN RETURN NIL END;
        l90instructionMetadata := GDInstructionMetadata9090new9089090hTTTTTTTT(this.f90extensionNamespace, l90nameWithNamespace, l90fullname, l90description, l90sentence, l90group, l90icon, l90smallicon);
        IF jr90exc # NIL THEN RETURN NIL END;
        jm90put9029090hTO9090cABHashMap(this.f90nameToActionInstructionMetadataMap, l90nameWithNamespace, l90instructionMetadata);
        IF jr90exc # NIL THEN RETURN NIL END;
        RETURN l90instructionMetadata;
    RETURN NIL;
END m90addScopedAction9079090pTTTTTTT90rO;
(*jparams GDBehaviorMetadata__m_addExpression_5__pTTTTT_rO String,String,String,String,String*)
PROCEDURE (VAR this: GDBehaviorMetadataDesc) m90addExpression9059090pTTTTT90rO*(l90name: Object; l90fullname: Object; l90description: Object; l90group: Object; l90smallicon: Object): Object;
  VAR
    l90expressionMetadata: Object;
BEGIN
        l90expressionMetadata := GDExpressionMetadata9090new9079090hTTTTTTT(jgetf90NUMBER9090cGDParameterFactory(this.f90parameterFactory), this.f90extensionNamespace, l90name, l90fullname, l90description, l90group, l90smallicon);
        IF jr90exc # NIL THEN RETURN NIL END;
        jm90put9029090hTO9090cABHashMap(this.f90nameToExpressionMetadataMap, l90name, l90expressionMetadata);
        IF jr90exc # NIL THEN RETURN NIL END;
        RETURN l90expressionMetadata;
    RETURN NIL;
END m90addExpression9059090pTTTTT90rO;
(*jparams GDBehaviorMetadata__m_addStrExpression_5__pTTTTT_rO String,String,String,String,String*)
PROCEDURE (VAR this: GDBehaviorMetadataDesc) m90addStrExpression9059090pTTTTT90rO*(l90name: Object; l90fullname: Object; l90description: Object; l90group: Object; l90smallicon: Object): Object;
  VAR
    l90expressionMetadata: Object;
BEGIN
        l90expressionMetadata := GDExpressionMetadata9090new9079090hTTTTTTT(jgetf90STRING9090cGDParameterFactory(this.f90parameterFactory), this.f90extensionNamespace, l90name, l90fullname, l90description, l90group, l90smallicon);
        IF jr90exc # NIL THEN RETURN NIL END;
        jm90put9029090hTO9090cABHashMap(this.f90nameToStrExpressionMetadataMap, l90name, l90expressionMetadata);
        IF jr90exc # NIL THEN RETURN NIL END;
        RETURN l90expressionMetadata;
    RETURN NIL;
END m90addStrExpression9059090pTTTTT90rO;
(*jparams GDBehaviorMetadata__m_addExpressionAndConditionAndAction_7__pTTTTTTT_rO String,String,String,String,String,String,String*)
PROCEDURE (VAR this: GDBehaviorMetadataDesc) m90addExpressionAndConditionAndAction9079090pTTTTTTT90rO*(l90type: Object; l90name: Object; l90fullname: Object; l90descriptionSubject: Object; l90sentenceName: Object; l90group: Object; l90icon: Object): Object;
  VAR
    l90expression: Object;
    l90conditionInstructionMetadata: Object;
    l90actionInstructionMetadata: Object;
  PROCEDURE jif90N717599(): Object;
  BEGIN
    IF ((l90type = jgetf90NUMBER9090cGDParameterFactory(this.f90parameterFactory))) THEN RETURN GDBehaviorMetadata9090u90addExpression9059090hTTTTT(this.jself, l90name, l90fullname, jm90toString9009090h9090cStringBuilder(jm90append9019090hT9090cStringBuilder(jm90append9019090hT9090cStringBuilder(jm90append9019090hT9090cStringBuilder(StringBuilder9090new9009090h(), GDBehaviorMetadata9090sget90RETURN90()), l90descriptionSubject), jgetf90PERIOD9090cCommonSeps(this.f90commonSeps))), l90group, l90icon) ELSE RETURN GDBehaviorMetadata9090u90addStrExpression9059090hTTTTT(this.jself, l90name, l90fullname, jm90toString9009090h9090cStringBuilder(jm90append9019090hT9090cStringBuilder(jm90append9019090hT9090cStringBuilder(jm90append9019090hT9090cStringBuilder(StringBuilder9090new9009090h(), GDBehaviorMetadata9090sget90RETURN90()), l90descriptionSubject), jgetf90PERIOD9090cCommonSeps(this.f90commonSeps))), l90group, l90icon) END;
  END jif90N717599;
BEGIN
        l90expression := jif90N717599();
        IF jr90exc # NIL THEN RETURN NIL END;
        l90conditionInstructionMetadata := GDBehaviorMetadata9090u90addScopedCondition9079090hTTTTTTT(this.jself, l90name, l90fullname, jm90toString9009090h9090cStringBuilder(jm90append9019090hT9090cStringBuilder(jm90append9019090hT9090cStringBuilder(jm90append9019090hT9090cStringBuilder(StringBuilder9090new9009090h(), GDBehaviorMetadata9090sget90COMPARE90()), l90descriptionSubject), jgetf90PERIOD9090cCommonSeps(this.f90commonSeps))), l90sentenceName, l90group, l90icon, l90icon);
        IF jr90exc # NIL THEN RETURN NIL END;
        l90actionInstructionMetadata := GDBehaviorMetadata9090u90addScopedAction9079090hTTTTTTT(this.jself, jr90concat(jr90str("Set"), l90name), l90fullname, jm90toString9009090h9090cStringBuilder(jm90append9019090hT9090cStringBuilder(jm90append9019090hT9090cStringBuilder(jm90append9019090hT9090cStringBuilder(StringBuilder9090new9009090h(), GDBehaviorMetadata9090sget90COMPARE90()), l90descriptionSubject), jgetf90PERIOD9090cCommonSeps(this.f90commonSeps))), l90sentenceName, l90group, l90icon, l90icon);
        IF jr90exc # NIL THEN RETURN NIL END;
        RETURN GDMultipleInstructionMetadata9090new9039090hOOO(l90expression, l90conditionInstructionMetadata, l90actionInstructionMetadata);
    RETURN NIL;
END m90addExpressionAndConditionAndAction9079090pTTTTTTT90rO;
PROCEDURE (VAR this: GDBehaviorMetadataDesc) m90getName9009090p90rT*(): Object;
BEGIN
        RETURN jgetf90type9090cGDProjectBehavior(this.f90behavior);
    RETURN NIL;
END m90getName9009090p90rT;

