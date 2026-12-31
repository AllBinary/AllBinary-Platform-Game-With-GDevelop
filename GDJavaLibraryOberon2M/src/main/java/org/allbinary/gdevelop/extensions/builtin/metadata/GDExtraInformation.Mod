(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.gdevelop.extensions.builtin.metadata*)

(*jclass GDExtraInformation extends Object*)
TYPE
  GDExtraInformation* = POINTER TO GDExtraInformationDesc;
  GDExtraInformationDesc* = RECORD (ObjectDesc)
    f90type*: Object;
  END;
VAR
  GDExtraInformation9090sinit: BOOLEAN;
PROCEDURE GDExtraInformation9090clinit*();
BEGIN
    IF GDExtraInformation9090sinit THEN RETURN END;
    GDExtraInformation9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GDExtraInformation9090clinit;
PROCEDURE GDExtraInformation9090initFields*(this: GDExtraInformation);
BEGIN
    this.f90type := jgetf90NULL90STRING9090cStringUtil(StringUtil9090s90getInstance9009090h());
    IF jr90exc # NIL THEN RETURN END;
END GDExtraInformation9090initFields;
PROCEDURE GDExtraInformation9090init9009090p*(this: GDExtraInformation);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDExtraInformation9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
END GDExtraInformation9090init9009090p;
PROCEDURE GDExtraInformation9090new9009090p*(): Object;
  VAR this: GDExtraInformation;
BEGIN
    GDExtraInformation9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDExtraInformation9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDExtraInformation9090new9009090p;
(*jparams GDExtraInformation__m_setManipulatedType_1__pT_rV String*)
PROCEDURE (VAR this: GDExtraInformationDesc) m90setManipulatedType9019090pT90rV*(l90type: Object);
BEGIN
        this.f90type := l90type;
END m90setManipulatedType9019090pT90rV;

