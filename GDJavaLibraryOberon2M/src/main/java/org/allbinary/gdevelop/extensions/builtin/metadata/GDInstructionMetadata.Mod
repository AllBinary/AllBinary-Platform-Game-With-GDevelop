(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.gdevelop.extensions.builtin.metadata*)

(*jclass GDInstructionMetadata extends Object*)
TYPE
  GDInstructionMetadata* = POINTER TO GDInstructionMetadataDesc;
  GDInstructionMetadataDesc* = RECORD (ObjectDesc)
    f90parameterFactory*: Object;
    f90commonSeps*: Object;
    f90stringUtil*: Object;
    f90name*: Object;
    f90fullname*: Object;
    f90description*: Object;
    f90sentence*: Object;
    f90group*: Object;
    f90icon*: Object;
    f90smallIcon*: Object;
    f90extensionNamespace*: Object;
    f90helpPath*: Object;
    f90canHaveSubInstructions*: BOOLEAN;
    f90isPrivate*: BOOLEAN;
    f90objectInstruction*: BOOLEAN;
    f90behaviorInstruction*: BOOLEAN;
    f90codeExtraInformation*: Object;
    f90parameterList*: Object;
    f90hidden*: BOOLEAN;
    f90usageComplexity*: INTEGER;
  END;
VAR
  GDInstructionMetadata9090sinit: BOOLEAN;
  GDInstructionMetadata9090sv9090PARAM*: Object;
  GDInstructionMetadata9090sv9090OF90PARAM090*: Object;
PROCEDURE GDInstructionMetadata9090sget9090PARAM*(): Object; BEGIN GDInstructionMetadata9090clinit(); RETURN GDInstructionMetadata9090sv9090PARAM END GDInstructionMetadata9090sget9090PARAM;
PROCEDURE GDInstructionMetadata9090sset9090PARAM*(v: Object): Object; BEGIN GDInstructionMetadata9090clinit(); GDInstructionMetadata9090sv9090PARAM := v; RETURN v END GDInstructionMetadata9090sset9090PARAM;
PROCEDURE GDInstructionMetadata9090sget9090OF90PARAM090*(): Object; BEGIN GDInstructionMetadata9090clinit(); RETURN GDInstructionMetadata9090sv9090OF90PARAM090 END GDInstructionMetadata9090sget9090OF90PARAM090;
PROCEDURE GDInstructionMetadata9090sset9090OF90PARAM090*(v: Object): Object; BEGIN GDInstructionMetadata9090clinit(); GDInstructionMetadata9090sv9090OF90PARAM090 := v; RETURN v END GDInstructionMetadata9090sset9090OF90PARAM090;
PROCEDURE GDInstructionMetadata9090clinit*();
BEGIN
    IF GDInstructionMetadata9090sinit THEN RETURN END;
    GDInstructionMetadata9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
    GDInstructionMetadata9090sv9090PARAM := jr90str("_PARAM");
    IF jr90exc # NIL THEN RETURN END;
    GDInstructionMetadata9090sv9090OF90PARAM090 := jr90str(" of _PARAM0_ ");
    IF jr90exc # NIL THEN RETURN END;
END GDInstructionMetadata9090clinit;
PROCEDURE GDInstructionMetadata9090initFields*(this: GDInstructionMetadata);
BEGIN
    this.f90parameterFactory := GDParameterFactory9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90commonSeps := CommonSeps9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90stringUtil := StringUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90codeExtraInformation := GDExtraInformation9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90parameterList := BasicArrayListD9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90usageComplexity := 5;
END GDInstructionMetadata9090initFields;
PROCEDURE GDInstructionMetadata9090init9089090pTTTTTTTT*(this: GDInstructionMetadata; l90extensionNamespace: Object; l90name: Object; l90fullname: Object; l90description: Object; l90sentence: Object; l90group: Object; l90icon: Object; l90smallIcon: Object);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDInstructionMetadata9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
        this.f90extensionNamespace := l90extensionNamespace;
        this.f90name := l90name;
        this.f90fullname := l90fullname;
        this.f90description := l90description;
        this.f90sentence := l90sentence;
        this.f90group := l90group;
        this.f90icon := l90icon;
        this.f90smallIcon := l90smallIcon;
        this.f90helpPath := jgetf90EMPTY90STRING9090cStringUtil(this.f90stringUtil);
        IF jr90exc # NIL THEN RETURN END;
        this.f90canHaveSubInstructions := FALSE;
        this.f90hidden := FALSE;
        this.f90isPrivate := FALSE;
        this.f90objectInstruction := FALSE;
        this.f90behaviorInstruction := FALSE;
END GDInstructionMetadata9090init9089090pTTTTTTTT;
PROCEDURE GDInstructionMetadata9090new9089090pTTTTTTTT*(l90extensionNamespace: Object; l90name: Object; l90fullname: Object; l90description: Object; l90sentence: Object; l90group: Object; l90icon: Object; l90smallIcon: Object): Object;
  VAR this: GDInstructionMetadata;
BEGIN
    GDInstructionMetadata9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDInstructionMetadata9090init9089090pTTTTTTTT(this, l90extensionNamespace, l90name, l90fullname, l90description, l90sentence, l90group, l90icon, l90smallIcon);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDInstructionMetadata9090new9089090pTTTTTTTT;
(*jparams GDInstructionMetadata__m_addParameter_4__pTTTZ_rO String,String,String,_*)
PROCEDURE (VAR this: GDInstructionMetadataDesc) m90addParameter9049090pTTTZ90rO*(l90type: Object; l90description: Object; l90optionalObjectType: Object; l90parameterIsOptional: BOOLEAN): Object;
  VAR
    l90supplementaryInformation: Object;
    l90parameterMetadata: Object;
  PROCEDURE ^ jif90N68406(): Object;
  PROCEDURE ^ jif90N684899(): Object;
  PROCEDURE jif90N68406(): Object;
  BEGIN
    IF ((jm90isObject9019090hT9090cGDParameterFactory(this.f90parameterFactory, l90type) OR jm90isBehavior9019090hT9090cGDParameterFactory(this.f90parameterFactory, l90type))) THEN RETURN (jif90N684899()) ELSE RETURN l90optionalObjectType END;
  END jif90N68406;
  PROCEDURE jif90N684899(): Object;
  BEGIN
    IF jm90isEmpty9009090h9090cString(l90optionalObjectType) THEN RETURN jgetf90EMPTY90STRING9090cStringUtil(this.f90stringUtil) ELSE RETURN jr90concat(this.f90extensionNamespace, l90optionalObjectType) END;
  END jif90N684899;
BEGIN
        l90supplementaryInformation := jif90N68406();
        IF jr90exc # NIL THEN RETURN NIL END;
        l90parameterMetadata := GDParameterMetadata9090new9059090hTTZTZ(l90type, l90supplementaryInformation, l90parameterIsOptional, l90description, FALSE);
        IF jr90exc # NIL THEN RETURN NIL END;
        jm90add9019090hO9090cBasicArrayList(this.f90parameterList, l90parameterMetadata);
        IF jr90exc # NIL THEN RETURN NIL END;
        RETURN this.jself;
    RETURN NIL;
END m90addParameter9049090pTTTZ90rO;
(*jparams GDInstructionMetadata__m_addCodeOnlyParameter_2__pTT_rO String,String*)
PROCEDURE (VAR this: GDInstructionMetadataDesc) m90addCodeOnlyParameter9029090pTT90rO*(l90type: Object; l90supplementaryInformation: Object): Object;
  VAR
    l90parameterMetadata: Object;
BEGIN
        l90parameterMetadata := GDParameterMetadata9090new9059090hTTZTZ(l90type, l90supplementaryInformation, FALSE, jgetf90EMPTY90STRING9090cStringUtil(this.f90stringUtil), FALSE);
        IF jr90exc # NIL THEN RETURN NIL END;
        jm90add9019090hO9090cBasicArrayList(this.f90parameterList, l90parameterMetadata);
        IF jr90exc # NIL THEN RETURN NIL END;
        RETURN this.jself;
    RETURN NIL;
END m90addCodeOnlyParameter9029090pTT90rO;
(*jparams GDInstructionMetadata__m_useStandardRelationalOperatorParameters_1__pT_rO String*)
PROCEDURE (VAR this: GDInstructionMetadataDesc) m90useStandardRelationalOperatorParameters9019090pT90rO*(l90type: Object): Object;
  VAR
    l90operatorParamIndex: INTEGER;
    l90valueParamIndex: INTEGER;
    l90stringBuilder: Object;
  PROCEDURE jif90N699153(): Object;
  BEGIN
    IF (l90type = jgetf90NUMBER9090cGDParameterFactory(this.f90parameterFactory)) THEN RETURN jgetf90EXPRESSION9090cGDParameterFactory(this.f90parameterFactory) ELSE RETURN l90type END;
  END jif90N699153;
BEGIN
        jm90setManipulatedType9019090hT9090cGDExtraInformation(this.f90codeExtraInformation, l90type);
        IF jr90exc # NIL THEN RETURN NIL END;
        GDInstructionMetadata9090u90addParameter9049090hTTTZ(this.jself, jgetf90RELATIONAL90OPERATOR9090cGDParameterFactory(this.f90parameterFactory), jr90str("Sign of the test"), jgetf90NULL90STRING9090cStringUtil(StringUtil9090s90getInstance9009090h()), FALSE);
        IF jr90exc # NIL THEN RETURN NIL END;
        GDInstructionMetadata9090u90addParameter9049090hTTTZ(this.jself, jif90N699153(), jr90str("Value to compare"), jgetf90NULL90STRING9090cStringUtil(StringUtil9090s90getInstance9009090h()), FALSE);
        IF jr90exc # NIL THEN RETURN NIL END;
        l90operatorParamIndex := (jm90size9009090h9090cBasicArrayList(this.f90parameterList) - 2);
        IF jr90exc # NIL THEN RETURN NIL END;
        l90valueParamIndex := (jm90size9009090h9090cBasicArrayList(this.f90parameterList) - 1);
        IF jr90exc # NIL THEN RETURN NIL END;
        IF (this.f90objectInstruction OR this.f90behaviorInstruction) THEN
            l90stringBuilder := StringBuilder9090new9009090h();
            IF jr90exc # NIL THEN RETURN NIL END;
            jm90append9019090hT9090cStringBuilder(l90stringBuilder, this.f90sentence);
            IF jr90exc # NIL THEN RETURN NIL END;
            jm90append9019090hT9090cStringBuilder(l90stringBuilder, GDInstructionMetadata9090sget9090OF90PARAM090());
            IF jr90exc # NIL THEN RETURN NIL END;
            jm90append9019090hT9090cStringBuilder(l90stringBuilder, GDInstructionMetadata9090sget9090PARAM());
            IF jr90exc # NIL THEN RETURN NIL END;
            jm90append9019090hI9090cStringBuilder(l90stringBuilder, l90operatorParamIndex);
            IF jr90exc # NIL THEN RETURN NIL END;
            jm90append9019090hT9090cStringBuilder(l90stringBuilder, jgetf90UNDERSCORE9090cCommonSeps(this.f90commonSeps));
            IF jr90exc # NIL THEN RETURN NIL END;
            jm90append9019090hT9090cStringBuilder(l90stringBuilder, jgetf90SPACE9090cCommonSeps(this.f90commonSeps));
            IF jr90exc # NIL THEN RETURN NIL END;
            jm90append9019090hT9090cStringBuilder(l90stringBuilder, GDInstructionMetadata9090sget9090PARAM());
            IF jr90exc # NIL THEN RETURN NIL END;
            jm90append9019090hI9090cStringBuilder(l90stringBuilder, l90valueParamIndex);
            IF jr90exc # NIL THEN RETURN NIL END;
            jm90append9019090hT9090cStringBuilder(l90stringBuilder, jgetf90UNDERSCORE9090cCommonSeps(this.f90commonSeps));
            IF jr90exc # NIL THEN RETURN NIL END;
            this.f90sentence := jm90toString9009090h9090cStringBuilder(l90stringBuilder);
            IF jr90exc # NIL THEN RETURN NIL END;
        ELSE
            l90stringBuilder := StringBuilder9090new9009090h();
            IF jr90exc # NIL THEN RETURN NIL END;
            jm90append9019090hT9090cStringBuilder(l90stringBuilder, this.f90sentence);
            IF jr90exc # NIL THEN RETURN NIL END;
            jm90append9019090hT9090cStringBuilder(l90stringBuilder, jgetf90SPACE9090cCommonSeps(this.f90commonSeps));
            IF jr90exc # NIL THEN RETURN NIL END;
            jm90append9019090hT9090cStringBuilder(l90stringBuilder, GDInstructionMetadata9090sget9090PARAM());
            IF jr90exc # NIL THEN RETURN NIL END;
            jm90append9019090hI9090cStringBuilder(l90stringBuilder, l90operatorParamIndex);
            IF jr90exc # NIL THEN RETURN NIL END;
            jm90append9019090hT9090cStringBuilder(l90stringBuilder, jgetf90UNDERSCORE9090cCommonSeps(this.f90commonSeps));
            IF jr90exc # NIL THEN RETURN NIL END;
            jm90append9019090hT9090cStringBuilder(l90stringBuilder, jgetf90SPACE9090cCommonSeps(this.f90commonSeps));
            IF jr90exc # NIL THEN RETURN NIL END;
            jm90append9019090hT9090cStringBuilder(l90stringBuilder, GDInstructionMetadata9090sget9090PARAM());
            IF jr90exc # NIL THEN RETURN NIL END;
            jm90append9019090hI9090cStringBuilder(l90stringBuilder, l90valueParamIndex);
            IF jr90exc # NIL THEN RETURN NIL END;
            jm90append9019090hT9090cStringBuilder(l90stringBuilder, jgetf90UNDERSCORE9090cCommonSeps(this.f90commonSeps));
            IF jr90exc # NIL THEN RETURN NIL END;
            this.f90sentence := jm90toString9009090h9090cStringBuilder(l90stringBuilder);
            IF jr90exc # NIL THEN RETURN NIL END;
        END;
        IF jr90exc # NIL THEN RETURN NIL END;
        RETURN this.jself;
    RETURN NIL;
END m90useStandardRelationalOperatorParameters9019090pT90rO;
(*jparams GDInstructionMetadata__m_setParameterLongDescription_1__pT_rO String*)
PROCEDURE (VAR this: GDInstructionMetadataDesc) m90setParameterLongDescription9019090pT90rO*(l90longDescription: Object): Object;
  VAR
    l90gdParameterMetadata: Object;
BEGIN
        IF (jm90size9009090h9090cBasicArrayList(this.f90parameterList) > 0) THEN
            l90gdParameterMetadata := jcast90GDParameterMetadata(jm90get9019090hI9090cBasicArrayList(this.f90parameterList, (jm90size9009090h9090cBasicArrayList(this.f90parameterList) - 1)));
            IF jr90exc # NIL THEN RETURN NIL END;
            jm90setLongDescription9019090hT9090cGDParameterMetadata(l90gdParameterMetadata, l90longDescription);
            IF jr90exc # NIL THEN RETURN NIL END;
        END;
        IF jr90exc # NIL THEN RETURN NIL END;
        RETURN this.jself;
    RETURN NIL;
END m90setParameterLongDescription9019090pT90rO;
(*jparams GDInstructionMetadata__m_setDefaultValue_1__pT_rO String*)
PROCEDURE (VAR this: GDInstructionMetadataDesc) m90setDefaultValue9019090pT90rO*(l90defaultValue: Object): Object;
  VAR
    l90gdParameterMetadata: Object;
BEGIN
        IF (jm90size9009090h9090cBasicArrayList(this.f90parameterList) > 0) THEN
            l90gdParameterMetadata := jcast90GDParameterMetadata(jm90get9019090hI9090cBasicArrayList(this.f90parameterList, (jm90size9009090h9090cBasicArrayList(this.f90parameterList) - 1)));
            IF jr90exc # NIL THEN RETURN NIL END;
            jm90setDefaultValue9019090hT9090cGDParameterMetadata(l90gdParameterMetadata, l90defaultValue);
            IF jr90exc # NIL THEN RETURN NIL END;
        END;
        IF jr90exc # NIL THEN RETURN NIL END;
        RETURN this.jself;
    RETURN NIL;
END m90setDefaultValue9019090pT90rO;
PROCEDURE (VAR this: GDInstructionMetadataDesc) m90setHidden9009090p90rO*(): Object;
BEGIN
        this.f90hidden := TRUE;
        RETURN this.jself;
    RETURN NIL;
END m90setHidden9009090p90rO;
(*jparams GDInstructionMetadata__m_useStandardOperatorParameters_1__pT_rO String*)
PROCEDURE (VAR this: GDInstructionMetadataDesc) m90useStandardOperatorParameters9019090pT90rO*(l90type: Object): Object;
  VAR
    l90operatorParamIndex: INTEGER;
    l90valueParamIndex: INTEGER;
    l90stringBuilder: Object;
  PROCEDURE jif90N709960(): Object;
  BEGIN
    IF (l90type = jgetf90NUMBER9090cGDParameterFactory(this.f90parameterFactory)) THEN RETURN jgetf90EXPRESSION9090cGDParameterFactory(this.f90parameterFactory) ELSE RETURN l90type END;
  END jif90N709960;
BEGIN
        jm90setManipulatedType9019090hT9090cGDExtraInformation(this.f90codeExtraInformation, l90type);
        IF jr90exc # NIL THEN RETURN NIL END;
        GDInstructionMetadata9090u90addParameter9049090hTTTZ(this.jself, jgetf90OPERATOR9090cGDParameterFactory(this.f90parameterFactory), jr90str("Modification's sign"), jgetf90NULL90STRING9090cStringUtil(StringUtil9090s90getInstance9009090h()), FALSE);
        IF jr90exc # NIL THEN RETURN NIL END;
        GDInstructionMetadata9090u90addParameter9049090hTTTZ(this.jself, jif90N709960(), jr90str("Value"), jgetf90NULL90STRING9090cStringUtil(StringUtil9090s90getInstance9009090h()), FALSE);
        IF jr90exc # NIL THEN RETURN NIL END;
        l90operatorParamIndex := (jm90size9009090h9090cBasicArrayList(this.f90parameterList) - 2);
        IF jr90exc # NIL THEN RETURN NIL END;
        l90valueParamIndex := (jm90size9009090h9090cBasicArrayList(this.f90parameterList) - 1);
        IF jr90exc # NIL THEN RETURN NIL END;
        IF (this.f90objectInstruction OR this.f90behaviorInstruction) THEN
            l90stringBuilder := StringBuilder9090new9009090h();
            IF jr90exc # NIL THEN RETURN NIL END;
            jm90append9019090hT9090cStringBuilder(l90stringBuilder, jr90str("Change "));
            IF jr90exc # NIL THEN RETURN NIL END;
            jm90append9019090hT9090cStringBuilder(l90stringBuilder, this.f90sentence);
            IF jr90exc # NIL THEN RETURN NIL END;
            jm90append9019090hT9090cStringBuilder(l90stringBuilder, jr90str(" of _PARAM0_: "));
            IF jr90exc # NIL THEN RETURN NIL END;
            jm90append9019090hT9090cStringBuilder(l90stringBuilder, GDInstructionMetadata9090sget9090PARAM());
            IF jr90exc # NIL THEN RETURN NIL END;
            jm90append9019090hI9090cStringBuilder(l90stringBuilder, l90operatorParamIndex);
            IF jr90exc # NIL THEN RETURN NIL END;
            jm90append9019090hT9090cStringBuilder(l90stringBuilder, jgetf90UNDERSCORE9090cCommonSeps(this.f90commonSeps));
            IF jr90exc # NIL THEN RETURN NIL END;
            jm90append9019090hT9090cStringBuilder(l90stringBuilder, jgetf90SPACE9090cCommonSeps(this.f90commonSeps));
            IF jr90exc # NIL THEN RETURN NIL END;
            jm90append9019090hT9090cStringBuilder(l90stringBuilder, GDInstructionMetadata9090sget9090PARAM());
            IF jr90exc # NIL THEN RETURN NIL END;
            jm90append9019090hI9090cStringBuilder(l90stringBuilder, l90valueParamIndex);
            IF jr90exc # NIL THEN RETURN NIL END;
            jm90append9019090hT9090cStringBuilder(l90stringBuilder, jgetf90UNDERSCORE9090cCommonSeps(this.f90commonSeps));
            IF jr90exc # NIL THEN RETURN NIL END;
            this.f90sentence := jm90toString9009090h9090cStringBuilder(l90stringBuilder);
            IF jr90exc # NIL THEN RETURN NIL END;
        ELSE
            l90stringBuilder := StringBuilder9090new9009090h();
            IF jr90exc # NIL THEN RETURN NIL END;
            jm90append9019090hT9090cStringBuilder(l90stringBuilder, jr90str("Change "));
            IF jr90exc # NIL THEN RETURN NIL END;
            jm90append9019090hT9090cStringBuilder(l90stringBuilder, this.f90sentence);
            IF jr90exc # NIL THEN RETURN NIL END;
            jm90append9019090hT9090cStringBuilder(l90stringBuilder, jr90str(": "));
            IF jr90exc # NIL THEN RETURN NIL END;
            jm90append9019090hT9090cStringBuilder(l90stringBuilder, GDInstructionMetadata9090sget9090PARAM());
            IF jr90exc # NIL THEN RETURN NIL END;
            jm90append9019090hI9090cStringBuilder(l90stringBuilder, l90operatorParamIndex);
            IF jr90exc # NIL THEN RETURN NIL END;
            jm90append9019090hT9090cStringBuilder(l90stringBuilder, jgetf90UNDERSCORE9090cCommonSeps(this.f90commonSeps));
            IF jr90exc # NIL THEN RETURN NIL END;
            jm90append9019090hT9090cStringBuilder(l90stringBuilder, jgetf90SPACE9090cCommonSeps(this.f90commonSeps));
            IF jr90exc # NIL THEN RETURN NIL END;
            jm90append9019090hT9090cStringBuilder(l90stringBuilder, GDInstructionMetadata9090sget9090PARAM());
            IF jr90exc # NIL THEN RETURN NIL END;
            jm90append9019090hI9090cStringBuilder(l90stringBuilder, l90valueParamIndex);
            IF jr90exc # NIL THEN RETURN NIL END;
            jm90append9019090hT9090cStringBuilder(l90stringBuilder, jgetf90UNDERSCORE9090cCommonSeps(this.f90commonSeps));
            IF jr90exc # NIL THEN RETURN NIL END;
            this.f90sentence := jm90toString9009090h9090cStringBuilder(l90stringBuilder);
            IF jr90exc # NIL THEN RETURN NIL END;
        END;
        IF jr90exc # NIL THEN RETURN NIL END;
        RETURN this.jself;
    RETURN NIL;
END m90useStandardOperatorParameters9019090pT90rO;
PROCEDURE (VAR this: GDInstructionMetadataDesc) m90markAsSimple9009090p90rO*(): Object;
BEGIN
        this.f90usageComplexity := 2;
        RETURN this.jself;
    RETURN NIL;
END m90markAsSimple9009090p90rO;
PROCEDURE (VAR this: GDInstructionMetadataDesc) m90markAsAdvanced9009090p90rO*(): Object;
BEGIN
        this.f90usageComplexity := 7;
        RETURN this.jself;
    RETURN NIL;
END m90markAsAdvanced9009090p90rO;
PROCEDURE (VAR this: GDInstructionMetadataDesc) m90markAsComplex9009090p90rO*(): Object;
BEGIN
        this.f90usageComplexity := 9;
        RETURN this.jself;
    RETURN NIL;
END m90markAsComplex9009090p90rO;

