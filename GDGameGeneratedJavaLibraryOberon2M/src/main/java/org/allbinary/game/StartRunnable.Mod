(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game*)

(*jclass StartRunnable extends Object implements Runnable*)
TYPE
  StartRunnable* = POINTER TO StartRunnableDesc;
  StartRunnableDesc* = RECORD (ObjectDesc)
    f90logUtil*: Object;
    f90commonStrings*: Object;
    f90demoGameMidlet*: Object;
    f90startDemoGameMidletEvent*: Object;
  END;
VAR
  StartRunnable9090sinit: BOOLEAN;
PROCEDURE StartRunnable9090clinit*();
BEGIN
    IF StartRunnable9090sinit THEN RETURN END;
    StartRunnable9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END StartRunnable9090clinit;
PROCEDURE StartRunnable9090initFields*(this: StartRunnable);
BEGIN
    this.f90logUtil := LogUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90commonStrings := CommonStrings9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
END StartRunnable9090initFields;
PROCEDURE StartRunnable9090init9019090pO*(this: StartRunnable; l90demoGameMidlet: Object);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    StartRunnable9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
        this.f90demoGameMidlet := l90demoGameMidlet;
        this.f90startDemoGameMidletEvent := DemoGameMidletEvent9090new9029090hOO(this.f90demoGameMidlet, jgetf90START90DEMO9090cDemoGameMidletStateFactory(DemoGameMidletStateFactory9090s90getInstance9009090h()));
        IF jr90exc # NIL THEN RETURN END;
END StartRunnable9090init9019090pO;
PROCEDURE StartRunnable9090new9019090pO*(l90demoGameMidlet: Object): Object;
  VAR this: StartRunnable;
BEGIN
    StartRunnable9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    StartRunnable9090init9019090pO(this, l90demoGameMidlet);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END StartRunnable9090new9019090pO;
PROCEDURE (VAR this: StartRunnableDesc) m90run9009090p90rV*();
  VAR
    l90e: Object;
    jres90N75341: Object;
    jexc90N75341: Object;
    jtbrk90N75341: BOOLEAN;
    jtcont90N75341: BOOLEAN;
  PROCEDURE jtry90N75341();
  BEGIN
            jm90putF9039090hTOT9090cLogUtil(this.f90logUtil, jr90concat(jgetf90START90LABEL9090cCommonLabels(CommonLabels9090s90getInstance9009090h()), jr90str("GameCanvasRunnableInterface")), this.jself, jgetf90RUN9090cCommonStrings(this.f90commonStrings));
            IF jr90exc # NIL THEN RETURN END;
            jm90commandAction9029090hOO9090cDemoGameMidlet(this.f90demoGameMidlet, jgetf90SET90DISPLAYABLE9090cMyCommandsFactory(MyCommandsFactory9090s90getInstance9009090h()), ProgressCanvasFactory9090s90getInstance9009090h());
            IF jr90exc # NIL THEN RETURN END;
            jm90setGameCanvasRunnableInterface9019090hO9090cDemoGameMidlet(this.f90demoGameMidlet, jm90createDemoGameCanvasRunnableInterface9009090h9090cDemoGameMidlet(this.f90demoGameMidlet));
            IF jr90exc # NIL THEN RETURN END;
            jm90demoSetup9009090h9090cDemoGameMidlet(this.f90demoGameMidlet);
            IF jr90exc # NIL THEN RETURN END;
            jm90fireEvent9019090hO9090cDemoGameMidletEventHandler(DemoGameMidletEventHandler9090s90getInstance9009090h(), this.f90startDemoGameMidletEvent);
            IF jr90exc # NIL THEN RETURN END;
            jm90startGameCanvasRunnableInterface9009090h9090cDemoGameMidlet(this.f90demoGameMidlet);
            IF jr90exc # NIL THEN RETURN END;
            jm90postDemoSetup9009090h9090cDemoGameMidlet(this.f90demoGameMidlet);
            IF jr90exc # NIL THEN RETURN END;
            jm90putF9039090hTOT9090cLogUtil(this.f90logUtil, jgetf90END90RUNNABLE9090cCommonStrings(this.f90commonStrings), this.jself, jgetf90RUN9090cCommonStrings(this.f90commonStrings));
            IF jr90exc # NIL THEN RETURN END;
  END jtry90N75341;
BEGIN
        jtbrk90N75341 := FALSE; jtcont90N75341 := FALSE; jres90N75341 := NIL;
        jtry90N75341(); jres90N75341 := jr90takeExc();
        IF jres90N75341 # NIL THEN
            jexc90N75341 := jr90excObj(jres90N75341);
            IF jr90exc # NIL THEN RETURN END;
            IF jisa90Exception(jexc90N75341) THEN
                l90e := jexc90N75341;
            jm90put9049090hTOTU9090cLogUtil(this.f90logUtil, jgetf90EXCEPTION9090cCommonStrings(this.f90commonStrings), this.jself, jgetf90RUN9090cCommonStrings(this.f90commonStrings), l90e);
            IF jr90exc # NIL THEN RETURN END;
            ELSE
                jr90throw(jres90N75341);
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
        END;
END m90run9009090p90rV;

