(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.gdevelop.extensions.builtin.metadata*)

(*jclass GDMultipleInstructionMetadata extends Object*)
TYPE
  GDMultipleInstructionMetadata* = POINTER TO GDMultipleInstructionMetadataDesc;
  GDMultipleInstructionMetadataDesc* = RECORD (ObjectDesc)
    f90expression*: Object;
    f90conditionInstructionMetadata*: Object;
    f90actionInstructionMetadata*: Object;
  END;
VAR
  GDMultipleInstructionMetadata9090sinit: BOOLEAN;
PROCEDURE GDMultipleInstructionMetadata9090clinit*();
BEGIN
    IF GDMultipleInstructionMetadata9090sinit THEN RETURN END;
    GDMultipleInstructionMetadata9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GDMultipleInstructionMetadata9090clinit;
PROCEDURE GDMultipleInstructionMetadata9090initFields*(this: GDMultipleInstructionMetadata);
BEGIN
END GDMultipleInstructionMetadata9090initFields;
PROCEDURE GDMultipleInstructionMetadata9090init9039090pOOO*(this: GDMultipleInstructionMetadata; l90expression: Object; l90conditionInstructionMetadata: Object; l90actionInstructionMetadata: Object);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDMultipleInstructionMetadata9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
        this.f90expression := l90expression;
        this.f90conditionInstructionMetadata := l90conditionInstructionMetadata;
        this.f90actionInstructionMetadata := l90actionInstructionMetadata;
END GDMultipleInstructionMetadata9090init9039090pOOO;
PROCEDURE GDMultipleInstructionMetadata9090new9039090pOOO*(l90expression: Object; l90conditionInstructionMetadata: Object; l90actionInstructionMetadata: Object): Object;
  VAR this: GDMultipleInstructionMetadata;
BEGIN
    GDMultipleInstructionMetadata9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDMultipleInstructionMetadata9090init9039090pOOO(this, l90expression, l90conditionInstructionMetadata, l90actionInstructionMetadata);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDMultipleInstructionMetadata9090new9039090pOOO;
(*jparams GDMultipleInstructionMetadata__m_addParameter_4__pTTTZ_rO String,String,String,_*)
PROCEDURE (VAR this: GDMultipleInstructionMetadataDesc) m90addParameter9049090pTTTZ90rO*(l90type: Object; l90label: Object; l90optionalObjectType: Object; l90parameterIsOptional: BOOLEAN): Object;
BEGIN
        jm90addParameter9049090hTTTZ9090cGDExpressionMetadata(this.f90expression, l90type, l90label, l90optionalObjectType, l90parameterIsOptional);
        IF jr90exc # NIL THEN RETURN NIL END;
        jm90addParameter9049090hTTTZ9090cGDInstructionMetadata(this.f90conditionInstructionMetadata, l90type, l90label, l90optionalObjectType, l90parameterIsOptional);
        IF jr90exc # NIL THEN RETURN NIL END;
        jm90addParameter9049090hTTTZ9090cGDInstructionMetadata(this.f90actionInstructionMetadata, l90type, l90label, l90optionalObjectType, l90parameterIsOptional);
        IF jr90exc # NIL THEN RETURN NIL END;
        RETURN this.jself;
    RETURN NIL;
END m90addParameter9049090pTTTZ90rO;
(*jparams GDMultipleInstructionMetadata__m_useStandardParameters_1__pT_rO String*)
PROCEDURE (VAR this: GDMultipleInstructionMetadataDesc) m90useStandardParameters9019090pT90rO*(l90type: Object): Object;
BEGIN
        jm90useStandardRelationalOperatorParameters9019090hT9090cGDInstructionMetadata(this.f90conditionInstructionMetadata, l90type);
        IF jr90exc # NIL THEN RETURN NIL END;
        jm90useStandardOperatorParameters9019090hT9090cGDInstructionMetadata(this.f90actionInstructionMetadata, l90type);
        IF jr90exc # NIL THEN RETURN NIL END;
        RETURN this.jself;
    RETURN NIL;
END m90useStandardParameters9019090pT90rO;

