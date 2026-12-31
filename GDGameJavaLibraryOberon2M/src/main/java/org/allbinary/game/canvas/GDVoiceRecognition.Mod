(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.canvas*)

(*jclass GDVoiceRecognition extends Object*)
TYPE
  GDVoiceRecognition* = POINTER TO GDVoiceRecognitionDesc;
  GDVoiceRecognitionDesc* = RECORD (ObjectDesc)
    f90status*: Object;
    f90error*: Object;
    f90result*: Object;
    f90success*: BOOLEAN;
    f90failed*: BOOLEAN;
  END;
VAR
  GDVoiceRecognition9090sinit: BOOLEAN;
PROCEDURE GDVoiceRecognition9090clinit*();
BEGIN
    IF GDVoiceRecognition9090sinit THEN RETURN END;
    GDVoiceRecognition9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GDVoiceRecognition9090clinit;
PROCEDURE GDVoiceRecognition9090initFields*(this: GDVoiceRecognition);
BEGIN
    this.f90status := jr90str("");
    IF jr90exc # NIL THEN RETURN END;
    this.f90error := jr90str("");
    IF jr90exc # NIL THEN RETURN END;
    this.f90result := jr90str("");
    IF jr90exc # NIL THEN RETURN END;
END GDVoiceRecognition9090initFields;
PROCEDURE GDVoiceRecognition9090init9009090p*(this: GDVoiceRecognition);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDVoiceRecognition9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
END GDVoiceRecognition9090init9009090p;
PROCEDURE GDVoiceRecognition9090new9009090p*(): Object;
  VAR this: GDVoiceRecognition;
BEGIN
    GDVoiceRecognition9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDVoiceRecognition9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDVoiceRecognition9090new9009090p;
(*jparams GDVoiceRecognition__m_listen_1__pT_rV String*)
PROCEDURE (VAR this: GDVoiceRecognitionDesc) m90listen9019090pT90rV*(l90language: Object);
BEGIN
        GDVoiceRecognition9090u90reject9019090hT(this.jself, jr90str("Speech recognition unavailable"));
        IF jr90exc # NIL THEN RETURN END;
END m90listen9019090pT90rV;
(*jparams GDVoiceRecognition__m_begin_1__pT_rV String*)
PROCEDURE (VAR this: GDVoiceRecognitionDesc) m90begin9019090pT90rV*(l90message: Object);
BEGIN
        this.f90success := FALSE;
        this.f90failed := FALSE;
        this.f90error := jr90str("");
        IF jr90exc # NIL THEN RETURN END;
        this.f90result := jr90str("");
        IF jr90exc # NIL THEN RETURN END;
        this.f90status := l90message;
END m90begin9019090pT90rV;
(*jparams GDVoiceRecognition__m_reject_1__pT_rV String*)
PROCEDURE (VAR this: GDVoiceRecognitionDesc) m90reject9019090pT90rV*(l90message: Object);
BEGIN
        GDVoiceRecognition9090u90begin9019090hT(this.jself, l90message);
        IF jr90exc # NIL THEN RETURN END;
        this.f90error := l90message;
        this.f90failed := TRUE;
END m90reject9019090pT90rV;
(*jparams GDVoiceRecognition__m_recognized_1__pT_rV String*)
PROCEDURE (VAR this: GDVoiceRecognitionDesc) m90recognized9019090pT90rV*(l90text: Object);
BEGIN
        GDVoiceRecognition9090u90begin9019090hT(this.jself, jr90str("Recognized"));
        IF jr90exc # NIL THEN RETURN END;
        this.f90result := l90text;
        this.f90success := TRUE;
END m90recognized9019090pT90rV;
PROCEDURE (VAR this: GDVoiceRecognitionDesc) m90success9009090p90rZ*(): BOOLEAN;
BEGIN
        RETURN this.f90success;
    RETURN FALSE;
END m90success9009090p90rZ;
PROCEDURE (VAR this: GDVoiceRecognitionDesc) m90failed9009090p90rZ*(): BOOLEAN;
BEGIN
        RETURN this.f90failed;
    RETURN FALSE;
END m90failed9009090p90rZ;
PROCEDURE (VAR this: GDVoiceRecognitionDesc) m90status9009090p90rT*(): Object;
BEGIN
        RETURN this.f90status;
    RETURN NIL;
END m90status9009090p90rT;
PROCEDURE (VAR this: GDVoiceRecognitionDesc) m90error9009090p90rT*(): Object;
BEGIN
        RETURN this.f90error;
    RETURN NIL;
END m90error9009090p90rT;
PROCEDURE (VAR this: GDVoiceRecognitionDesc) m90result9009090p90rT*(): Object;
BEGIN
        RETURN this.f90result;
    RETURN NIL;
END m90result9009090p90rT;

