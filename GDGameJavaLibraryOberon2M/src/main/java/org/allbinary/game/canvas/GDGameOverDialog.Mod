(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.canvas*)

(*jclass GDGameOverDialog extends Object*)
TYPE
  GDGameOverDialog* = POINTER TO GDGameOverDialogDesc;
  GDGameOverDialogDesc* = RECORD (ObjectDesc)
    f90header*: Object;
    f90highScore*: Object;
    f90retry*: Object;
    f90maximum*: INTEGER;
    f90bounds*: JIntArray;
    f90ready*: BOOLEAN;
    f90scoreLabel*: Object;
    f90challenge*: Object;
  END;
VAR
  GDGameOverDialog9090sinit: BOOLEAN;
  GDGameOverDialog9090sv90EMPTY*: Object;
PROCEDURE GDGameOverDialog9090sget90EMPTY*(): Object; BEGIN GDGameOverDialog9090clinit(); RETURN GDGameOverDialog9090sv90EMPTY END GDGameOverDialog9090sget90EMPTY;
PROCEDURE GDGameOverDialog9090sset90EMPTY*(v: Object): Object; BEGIN GDGameOverDialog9090clinit(); GDGameOverDialog9090sv90EMPTY := v; RETURN v END GDGameOverDialog9090sset90EMPTY;
PROCEDURE GDGameOverDialog9090clinit*();
BEGIN
    IF GDGameOverDialog9090sinit THEN RETURN END;
    GDGameOverDialog9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
    GDGameOverDialog9090sv90EMPTY := GDGameOverDialog9090new9059090hTTTIAI(jr90str(""), jr90str(""), jr90str(""), 0, jr90newIntArray(0));
    IF jr90exc # NIL THEN RETURN END;
END GDGameOverDialog9090clinit;
PROCEDURE GDGameOverDialog9090initFields*(this: GDGameOverDialog);
BEGIN
    this.f90scoreLabel := jr90str("");
    IF jr90exc # NIL THEN RETURN END;
    this.f90challenge := jr90str("");
    IF jr90exc # NIL THEN RETURN END;
END GDGameOverDialog9090initFields;
PROCEDURE GDGameOverDialog9090init9059090pTTTIAI*(this: GDGameOverDialog; l90header: Object; l90highScore: Object; l90retry: Object; l90maximum: INTEGER; l90bounds: JIntArray);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDGameOverDialog9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
        this.f90header := l90header;
        this.f90highScore := l90highScore;
        this.f90retry := l90retry;
        this.f90maximum := l90maximum;
        this.f90bounds := l90bounds;
END GDGameOverDialog9090init9059090pTTTIAI;
PROCEDURE GDGameOverDialog9090new9059090pTTTIAI*(l90header: Object; l90highScore: Object; l90retry: Object; l90maximum: INTEGER; l90bounds: JIntArray): Object;
  VAR this: GDGameOverDialog;
BEGIN
    GDGameOverDialog9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDGameOverDialog9090init9059090pTTTIAI(this, l90header, l90highScore, l90retry, l90maximum, l90bounds);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDGameOverDialog9090new9059090pTTTIAI;
PROCEDURE (VAR this: GDGameOverDialogDesc) m90reset9009090p90rV*();
BEGIN
        this.f90ready := FALSE;
END m90reset9009090p90rV;
PROCEDURE (VAR this: GDGameOverDialogDesc) m90setScore9019090pI90rV*(l90score: INTEGER);
  PROCEDURE jif90N87620(): Object;
  BEGIN
    IF (l90score < this.f90maximum) THEN RETURN jr90concat(jr90concat(jr90str("Can you get "), jr90strI(this.f90maximum)), jr90str(" points?")) ELSE RETURN this.f90highScore END;
  END jif90N87620;
BEGIN
        this.f90scoreLabel := jr90concat(jr90concat(jr90str("You got "), jr90strI(l90score)), jr90str(" points!"));
        IF jr90exc # NIL THEN RETURN END;
        this.f90challenge := jif90N87620();
        IF jr90exc # NIL THEN RETURN END;
        this.f90ready := TRUE;
END m90setScore9019090pI90rV;
(*jparams GDGameOverDialog__m_retryClicked_2__pOO_rZ GDInstructionState,GDGameLayer*)
PROCEDURE (VAR this: GDGameOverDialogDesc) m90retryClicked9029090pOO90rZ*(l90state: Object; l90layer: Object): BOOLEAN;
BEGIN
        RETURN ((this.f90ready & jm90isVisible9009090h9090cGDGameLayer(l90layer)) & (jm90titleHit9029090hOAI9090cGDInstructionState(l90state, l90layer, this.f90bounds) = 0));
    RETURN FALSE;
END m90retryClicked9029090pOO90rZ;
(*jparams GDGameOverDialog__m_paint_5__pOIIII_rV Graphics,_,_,_,_*)
PROCEDURE (VAR this: GDGameOverDialogDesc) m90paint9059090pOIIII90rV*(l90graphics: Object; l90x: INTEGER; l90y: INTEGER; l90width: INTEGER; l90height: INTEGER);
  VAR
    l90font: Object;
    l90color: INTEGER;
    l90center: INTEGER;
    l90left: INTEGER;
    l90top: INTEGER;
    l90w: INTEGER;
    l90h: INTEGER;
    jres90N881499: Object;
    jexc90N881499: Object;
    jtbrk90N881499: BOOLEAN;
    jtcont90N881499: BOOLEAN;
  PROCEDURE jtry90N881499();
  BEGIN
            l90center := (l90x + jr90idiv(l90width, 2));
            IF jr90exc # NIL THEN RETURN END;
            GDSettingsDialog9090s90box9069090hOIIIII(l90graphics, l90x, l90y, l90width, l90height, 2105659);
            IF jr90exc # NIL THEN RETURN END;
            jm90setFont9019090hO9090cGraphics(l90graphics, Font9090s90getFont9039090hIII(Font9090sget90FACE90SYSTEM(), Font9090sget90STYLE90BOLD(), Math9090s90max9029090hII(12, jr90idiv(l90height, 11))));
            IF jr90exc # NIL THEN RETURN END;
            GDSettingsDialog9090s90center9049090hOTII(l90graphics, this.f90header, l90center, (l90y + jr90idiv(l90height, 4)));
            IF jr90exc # NIL THEN RETURN END;
            jm90setFont9019090hO9090cGraphics(l90graphics, Font9090s90getFont9039090hIII(Font9090sget90FACE90SYSTEM(), Font9090sget90STYLE90PLAIN(), Math9090s90max9029090hII(10, jr90idiv(l90height, 16))));
            IF jr90exc # NIL THEN RETURN END;
            GDSettingsDialog9090s90center9049090hOTII(l90graphics, this.f90scoreLabel, l90center, (l90y + jr90idiv((l90height * 2), 5)));
            IF jr90exc # NIL THEN RETURN END;
            GDSettingsDialog9090s90center9049090hOTII(l90graphics, this.f90challenge, l90center, (l90y + jr90idiv((l90height * 3), 5)));
            IF jr90exc # NIL THEN RETURN END;
            l90left := (l90x + jr90idiv((this.f90bounds.a[2] * l90width), this.f90bounds.a[0]));
            IF jr90exc # NIL THEN RETURN END;
            l90top := (l90y + jr90idiv((this.f90bounds.a[3] * l90height), this.f90bounds.a[1]));
            IF jr90exc # NIL THEN RETURN END;
            l90w := jr90idiv((this.f90bounds.a[4] * l90width), this.f90bounds.a[0]);
            IF jr90exc # NIL THEN RETURN END;
            l90h := jr90idiv((this.f90bounds.a[5] * l90height), this.f90bounds.a[1]);
            IF jr90exc # NIL THEN RETURN END;
            GDSettingsDialog9090s90box9069090hOIIIII(l90graphics, l90left, l90top, l90w, l90h, 7879362);
            IF jr90exc # NIL THEN RETURN END;
            GDSettingsDialog9090s90center9049090hOTII(l90graphics, this.f90retry, (l90left + jr90idiv(l90w, 2)), (l90top + jr90idiv(l90h, 2)));
            IF jr90exc # NIL THEN RETURN END;
  END jtry90N881499;
BEGIN
        IF (((((~this.f90ready) OR (l90width <= 0)) OR (l90height <= 0)) OR (this.f90bounds.a[0] <= 0)) OR (this.f90bounds.a[1] <= 0)) THEN
            RETURN;
        END;
        IF jr90exc # NIL THEN RETURN END;
        l90font := jm90getFont9009090h9090cGraphics(l90graphics);
        IF jr90exc # NIL THEN RETURN END;
        l90color := jm90getColor9009090h9090cGraphics(l90graphics);
        IF jr90exc # NIL THEN RETURN END;
        jtbrk90N881499 := FALSE; jtcont90N881499 := FALSE; jres90N881499 := NIL;
        jtry90N881499(); jres90N881499 := jr90takeExc();
        IF jres90N881499 # NIL THEN
            jexc90N881499 := jr90excObj(jres90N881499);
            IF jr90exc # NIL THEN RETURN END;
            IF TRUE THEN
            jm90setFont9019090hO9090cGraphics(l90graphics, l90font);
            IF jr90exc # NIL THEN RETURN END;
            jm90setColor9019090hI9090cGraphics(l90graphics, l90color);
            IF jr90exc # NIL THEN RETURN END;
                jr90throw(jres90N881499);
                IF jr90exc # NIL THEN RETURN END;
            END;
        END;
            jm90setFont9019090hO9090cGraphics(l90graphics, l90font);
            IF jr90exc # NIL THEN RETURN END;
            jm90setColor9019090hI9090cGraphics(l90graphics, l90color);
            IF jr90exc # NIL THEN RETURN END;
END m90paint9059090pOIIII90rV;

