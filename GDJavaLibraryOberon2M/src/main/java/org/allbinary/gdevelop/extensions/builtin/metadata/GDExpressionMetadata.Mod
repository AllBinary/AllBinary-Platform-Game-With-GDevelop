(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.gdevelop.extensions.builtin.metadata*)

(*jclass GDExpressionMetadata extends Object*)
TYPE
  GDExpressionMetadata* = POINTER TO GDExpressionMetadataDesc;
  GDExpressionMetadataDesc* = RECORD (ObjectDesc)
    f90stringUtil*: Object;
    f90parameterFactory*: Object;
    f90returnType*: Object;
    f90fullname*: Object;
    f90description*: Object;
    f90group*: Object;
    f90smallIconFilename*: Object;
    f90extensionNamespace*: Object;
    f90isPrivate*: BOOLEAN;
    f90parameterMetadataList*: Object;
    f90shown*: BOOLEAN;
    f90helpPath*: Object;
  END;
VAR
  GDExpressionMetadata9090sinit: BOOLEAN;
PROCEDURE GDExpressionMetadata9090clinit*();
BEGIN
    IF GDExpressionMetadata9090sinit THEN RETURN END;
    GDExpressionMetadata9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GDExpressionMetadata9090clinit;
PROCEDURE GDExpressionMetadata9090initFields*(this: GDExpressionMetadata);
BEGIN
    this.f90stringUtil := StringUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90parameterFactory := GDParameterFactory9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90parameterMetadataList := BasicArrayListD9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90helpPath := jgetf90EMPTY90STRING9090cStringUtil(StringUtil9090s90getInstance9009090h());
    IF jr90exc # NIL THEN RETURN END;
END GDExpressionMetadata9090initFields;
PROCEDURE GDExpressionMetadata9090init9079090pTTTTTTT*(this: GDExpressionMetadata; l90returnType: Object; l90extensionNamespace: Object; l90name: Object; l90fullname: Object; l90description: Object; l90group: Object; l90smallicon: Object);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDExpressionMetadata9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
        this.f90returnType := l90returnType;
        this.f90extensionNamespace := l90extensionNamespace;
        this.f90fullname := l90fullname;
        this.f90description := l90description;
        this.f90group := l90group;
        this.f90shown := TRUE;
        this.f90smallIconFilename := l90smallicon;
        this.f90isPrivate := FALSE;
END GDExpressionMetadata9090init9079090pTTTTTTT;
PROCEDURE GDExpressionMetadata9090new9079090pTTTTTTT*(l90returnType: Object; l90extensionNamespace: Object; l90name: Object; l90fullname: Object; l90description: Object; l90group: Object; l90smallicon: Object): Object;
  VAR this: GDExpressionMetadata;
BEGIN
    GDExpressionMetadata9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDExpressionMetadata9090init9079090pTTTTTTT(this, l90returnType, l90extensionNamespace, l90name, l90fullname, l90description, l90group, l90smallicon);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDExpressionMetadata9090new9079090pTTTTTTT;
(*jparams GDExpressionMetadata__m_addParameter_4__pTTTZ_rO String,String,String,_*)
PROCEDURE (VAR this: GDExpressionMetadataDesc) m90addParameter9049090pTTTZ90rO*(l90type: Object; l90description: Object; l90optionalObjectType: Object; l90parameterIsOptional: BOOLEAN): Object;
  VAR
    l90supplementaryInformation: Object;
    l90parameterMetadata: Object;
  PROCEDURE ^ jif90N67315(): Object;
  PROCEDURE ^ jif90N673998(): Object;
  PROCEDURE jif90N67315(): Object;
  BEGIN
    IF ((jm90isObject9019090hT9090cGDParameterFactory(this.f90parameterFactory, l90type) OR jm90isBehavior9019090hT9090cGDParameterFactory(this.f90parameterFactory, l90type))) THEN RETURN (jif90N673998()) ELSE RETURN l90optionalObjectType END;
  END jif90N67315;
  PROCEDURE jif90N673998(): Object;
  BEGIN
    IF jm90isEmpty9009090h9090cString(l90optionalObjectType) THEN RETURN jgetf90EMPTY90STRING9090cStringUtil(this.f90stringUtil) ELSE RETURN jr90concat(this.f90extensionNamespace, l90optionalObjectType) END;
  END jif90N673998;
BEGIN
        l90supplementaryInformation := jif90N67315();
        IF jr90exc # NIL THEN RETURN NIL END;
        l90parameterMetadata := GDParameterMetadata9090new9059090hTTZTZ(l90type, l90supplementaryInformation, l90parameterIsOptional, l90description, FALSE);
        IF jr90exc # NIL THEN RETURN NIL END;
        jm90add9019090hO9090cBasicArrayList(this.f90parameterMetadataList, l90parameterMetadata);
        IF jr90exc # NIL THEN RETURN NIL END;
        RETURN this.jself;
    RETURN NIL;
END m90addParameter9049090pTTTZ90rO;
(*jparams GDExpressionMetadata__m_addCodeOnlyParameter_2__pTT_rO String,String*)
PROCEDURE (VAR this: GDExpressionMetadataDesc) m90addCodeOnlyParameter9029090pTT90rO*(l90type: Object; l90supplementaryInformation: Object): Object;
  VAR
    l90parameterMetadata: Object;
BEGIN
        l90parameterMetadata := GDParameterMetadata9090new9059090hTTZTZ(l90type, l90supplementaryInformation, FALSE, jgetf90EMPTY90STRING9090cStringUtil(this.f90stringUtil), TRUE);
        IF jr90exc # NIL THEN RETURN NIL END;
        jm90add9019090hO9090cBasicArrayList(this.f90parameterMetadataList, l90parameterMetadata);
        IF jr90exc # NIL THEN RETURN NIL END;
        RETURN this.jself;
    RETURN NIL;
END m90addCodeOnlyParameter9029090pTT90rO;
PROCEDURE (VAR this: GDExpressionMetadataDesc) m90setHidden9009090p90rO*(): Object;
BEGIN
        this.f90shown := FALSE;
        RETURN this.jself;
    RETURN NIL;
END m90setHidden9009090p90rO;

