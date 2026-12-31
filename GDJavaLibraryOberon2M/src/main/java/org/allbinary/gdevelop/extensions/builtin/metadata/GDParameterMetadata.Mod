(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.gdevelop.extensions.builtin.metadata*)

(*jclass GDParameterMetadata extends Object*)
TYPE
  GDParameterMetadata* = POINTER TO GDParameterMetadataDesc;
  GDParameterMetadataDesc* = RECORD (ObjectDesc)
    f90type*: Object;
    f90supplementaryInformation*: Object;
    f90optional*: BOOLEAN;
    f90description*: Object;
    f90codeOnly*: BOOLEAN;
    f90longDescription*: Object;
    f90defaultValue*: Object;
    f90name*: Object;
  END;
VAR
  GDParameterMetadata9090sinit: BOOLEAN;
PROCEDURE GDParameterMetadata9090clinit*();
BEGIN
    IF GDParameterMetadata9090sinit THEN RETURN END;
    GDParameterMetadata9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GDParameterMetadata9090clinit;
PROCEDURE GDParameterMetadata9090initFields*(this: GDParameterMetadata);
BEGIN
    this.f90longDescription := jgetf90EMPTY90STRING9090cStringUtil(StringUtil9090s90getInstance9009090h());
    IF jr90exc # NIL THEN RETURN END;
    this.f90defaultValue := jgetf90EMPTY90STRING9090cStringUtil(StringUtil9090s90getInstance9009090h());
    IF jr90exc # NIL THEN RETURN END;
    this.f90name := jgetf90EMPTY90STRING9090cStringUtil(StringUtil9090s90getInstance9009090h());
    IF jr90exc # NIL THEN RETURN END;
END GDParameterMetadata9090initFields;
PROCEDURE GDParameterMetadata9090init9059090pTTZTZ*(this: GDParameterMetadata; l90type: Object; l90supplementaryInformation: Object; l90optional: BOOLEAN; l90description: Object; l90codeOnly: BOOLEAN);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDParameterMetadata9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
        this.f90type := l90type;
        this.f90supplementaryInformation := l90supplementaryInformation;
        this.f90optional := l90optional;
        this.f90description := l90description;
        this.f90codeOnly := l90codeOnly;
END GDParameterMetadata9090init9059090pTTZTZ;
PROCEDURE GDParameterMetadata9090new9059090pTTZTZ*(l90type: Object; l90supplementaryInformation: Object; l90optional: BOOLEAN; l90description: Object; l90codeOnly: BOOLEAN): Object;
  VAR this: GDParameterMetadata;
BEGIN
    GDParameterMetadata9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDParameterMetadata9090init9059090pTTZTZ(this, l90type, l90supplementaryInformation, l90optional, l90description, l90codeOnly);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDParameterMetadata9090new9059090pTTZTZ;
(*jparams GDParameterMetadata__m_setLongDescription_1__pT_rO String*)
PROCEDURE (VAR this: GDParameterMetadataDesc) m90setLongDescription9019090pT90rO*(l90longDescription: Object): Object;
BEGIN
        this.f90longDescription := l90longDescription;
        RETURN this.jself;
    RETURN NIL;
END m90setLongDescription9019090pT90rO;
(*jparams GDParameterMetadata__m_setDefaultValue_1__pT_rO String*)
PROCEDURE (VAR this: GDParameterMetadataDesc) m90setDefaultValue9019090pT90rO*(l90defaultValue: Object): Object;
BEGIN
        this.f90defaultValue := l90defaultValue;
        RETURN this.jself;
    RETURN NIL;
END m90setDefaultValue9019090pT90rO;

