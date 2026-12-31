(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.canvas*)

(*jclass GDPanelControls extends Object*)
TYPE
  GDPanelControls* = POINTER TO GDPanelControlsDesc;
  GDPanelControlsDesc* = RECORD (ObjectDesc)
    f90values*: Object;
    f90pending*: Object;
  END;
VAR
  GDPanelControls9090sinit: BOOLEAN;
PROCEDURE GDPanelControls9090clinit*();
BEGIN
    IF GDPanelControls9090sinit THEN RETURN END;
    GDPanelControls9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GDPanelControls9090clinit;
PROCEDURE GDPanelControls9090initFields*(this: GDPanelControls);
BEGIN
    this.f90values := WeakHashMap9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90pending := WeakHashMap9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
END GDPanelControls9090initFields;
PROCEDURE GDPanelControls9090init9009090p*(this: GDPanelControls);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDPanelControls9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
END GDPanelControls9090init9009090p;
PROCEDURE GDPanelControls9090new9009090p*(): Object;
  VAR this: GDPanelControls;
BEGIN
    GDPanelControls9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDPanelControls9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDPanelControls9090new9009090p;
(*jparams GDPanelControls__m_update_6__pOODDDD_rV GDInstructionState,BasicArrayList,_,_,_,_*)
PROCEDURE (VAR this: GDPanelControlsDesc) m90update9069090pOODDDD90rV*(l90state: Object; l90sliders: Object; l90min: LONGREAL; l90max: LONGREAL; l90step: LONGREAL; l90initial: LONGREAL);
  VAR
    l90slider: Object;
    l90range: Object;
    l90x: INTEGER;
    l90width: INTEGER;
    l90i: INTEGER;
  PROCEDURE jif90N87061(): Object;
  BEGIN
    IF jm90containsKey9019090hO9090cWeakHashMap(this.f90pending, l90slider) THEN RETURN jm90remove9019090hO9090cWeakHashMap(this.f90pending, l90slider) ELSE RETURN Double9090s90valueOf9019090hD(l90initial) END;
  END jif90N87061;
BEGIN
        l90i := 0;
        LOOP
            IF ~((l90i < jm90size9009090h9090cBasicArrayList(l90sliders))) THEN EXIT END;
            IF jr90exc # NIL THEN RETURN END;
            LOOP
            l90slider := jcast90GDGameLayer(jm90get9019090hI9090cBasicArrayList(l90sliders, l90i));
            IF jr90exc # NIL THEN RETURN END;
            IF (~jm90containsKey9019090hO9090cWeakHashMap(this.f90values, l90slider)) THEN
                l90range := Range9090new9039090hDDD(l90min, l90max, l90step);
                IF jr90exc # NIL THEN RETURN END;
                jm90put9029090hOO9090cWeakHashMap(this.f90values, l90slider, l90range);
                IF jr90exc # NIL THEN RETURN END;
                jm90assign9029090hOD9090cRange(l90range, l90slider, jm90doubleValue9009090h9090cNumber(jif90N87061()));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            l90range := jm90get9019090hO9090cWeakHashMap(this.f90values, l90slider);
            IF jr90exc # NIL THEN RETURN END;
            IF (~jm90enabled9029090hOT9090cGDInstructionState(l90state, l90slider, jr90str("PanelSpriteSlider"))) THEN
                IF (jm90Value9009090h9090cGDGameLayer(l90slider) # jgetf90percent9090cRange(l90range)) THEN
                    jm90setValue9019090hI9090cGDGameLayer(l90slider, jgetf90percent9090cRange(l90range));
                    IF jr90exc # NIL THEN RETURN END;
                END;
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            END;
            IF jr90exc # NIL THEN RETURN END;
            IF jm90pressing9019090hO9090cGDInstructionState(l90state, l90slider) THEN
                l90x := jm90pressingX9019090hO9090cGDInstructionState(l90state, l90slider);
                IF jr90exc # NIL THEN RETURN END;
                l90width := Math9090s90max9029090hII(1, (jm90getX29009090h9090cGDGameLayer(l90slider) - jm90getXP9009090h9090cGDGameLayer(l90slider)));
                IF jr90exc # NIL THEN RETURN END;
                jm90assign9029090hOD9090cRange(l90range, l90slider, (l90min + ((((l90max - l90min)) * jr90d(jr90d(((l90x - jm90getXP9009090h9090cGDGameLayer(l90slider)))))) / jr90d(jr90d(l90width)))));
                IF jr90exc # NIL THEN RETURN END;
            ELSIF (jm90Value9009090h9090cGDGameLayer(l90slider) # jgetf90percent9090cRange(l90range)) THEN
                jm90assign9029090hOD9090cRange(l90range, l90slider, (l90min + ((((l90max - l90min)) * jr90d(jr90d(jm90Value9009090h9090cGDGameLayer(l90slider)))) / 100.0D0)));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
                EXIT;
            END;
            l90i := l90i + 1;
        END;
END m90update9069090pOODDDD90rV;
(*jparams GDPanelControls__m_set_2__pOD_rV GDGameLayer,_*)
PROCEDURE (VAR this: GDPanelControlsDesc) m90set9029090pOD90rV*(l90layer: Object; l90value: LONGREAL);
BEGIN
        IF jm90containsKey9019090hO9090cWeakHashMap(this.f90values, l90layer) THEN
            jm90assign9029090hOD9090cRange(jm90get9019090hO9090cWeakHashMap(this.f90values, l90layer), l90layer, l90value);
            IF jr90exc # NIL THEN RETURN END;
        ELSE
            jm90put9029090hOD9090cWeakHashMap(this.f90pending, l90layer, l90value);
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90set9029090pOD90rV;
(*jparams GDPanelControls__m_get_1__pO_rD GDGameLayer*)
PROCEDURE (VAR this: GDPanelControlsDesc) m90get9019090pO90rD*(l90layer: Object): LONGREAL;
  PROCEDURE jif90N88241(): LONGREAL;
  BEGIN
    IF jm90containsKey9019090hO9090cWeakHashMap(this.f90values, l90layer) THEN RETURN jgetf90value9090cRange(jm90get9019090hO9090cWeakHashMap(this.f90values, l90layer)) ELSE RETURN jm90Value9009090h9090cGDGameLayer(l90layer) END;
  END jif90N88241;
BEGIN
        RETURN jif90N88241();
    RETURN 0.0D0;
END m90get9019090pO90rD;
PROCEDURE (VAR this: GDPanelControlsDesc) m90reset9009090p90rV*();
BEGIN
        jm90clear9009090h9090cWeakHashMap(this.f90values);
        IF jr90exc # NIL THEN RETURN END;
        jm90clear9009090h9090cWeakHashMap(this.f90pending);
        IF jr90exc # NIL THEN RETURN END;
END m90reset9009090p90rV;

(*jclass Range extends Object*)
(*jouter Range GDPanelControls static*)
TYPE
  Range* = POINTER TO RangeDesc;
  RangeDesc* = RECORD (ObjectDesc)
    f90min*: LONGREAL;
    f90max*: LONGREAL;
    f90step*: LONGREAL;
    f90value*: LONGREAL;
    f90percent*: INTEGER;
  END;
VAR
  Range9090sinit: BOOLEAN;
PROCEDURE Range9090clinit*();
BEGIN
    IF Range9090sinit THEN RETURN END;
    Range9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END Range9090clinit;
PROCEDURE Range9090initFields*(this: Range);
BEGIN
END Range9090initFields;
PROCEDURE Range9090init9039090pDDD*(this: Range; l90min: LONGREAL; l90max: LONGREAL; l90step: LONGREAL);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    Range9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
            this.f90min := l90min;
            this.f90max := l90max;
            this.f90step := l90step;
END Range9090init9039090pDDD;
PROCEDURE Range9090new9039090pDDD*(l90min: LONGREAL; l90max: LONGREAL; l90step: LONGREAL): Object;
  VAR this: Range;
BEGIN
    Range9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    Range9090init9039090pDDD(this, l90min, l90max, l90step);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END Range9090new9039090pDDD;
(*jparams Range__m_assign_2__pOD_rV GDGameLayer,_*)
PROCEDURE (VAR this: RangeDesc) m90assign9029090pOD90rV*(l90layer: Object; l90input: LONGREAL);
  VAR
    l90normalized: LONGREAL;
  PROCEDURE ^ jif90N862993(): LONGREAL;
  PROCEDURE ^ jif90N86538(): INTEGER;
  PROCEDURE jif90N862993(): LONGREAL;
  BEGIN
    IF (this.f90step > jr90d(0.0D0)) THEN RETURN (this.f90min + (Math9090s90round9019090hD((((l90input - this.f90min)) / this.f90step)) * this.f90step)) ELSE RETURN l90input END;
  END jif90N862993;
  PROCEDURE jif90N86538(): INTEGER;
  BEGIN
    IF (this.f90max > this.f90min) THEN RETURN jr90l2i(Math9090s90round9019090hD(((((this.f90value - this.f90min)) * jr90d(100.0D0)) / ((this.f90max - this.f90min))))) ELSE RETURN 0 END;
  END jif90N86538;
BEGIN
            l90normalized := jif90N862993();
            IF jr90exc # NIL THEN RETURN END;
            this.f90value := Math9090s90max9029090hDD(this.f90min, Math9090s90min9029090hDD(this.f90max, l90normalized));
            IF jr90exc # NIL THEN RETURN END;
            this.f90percent := jif90N86538();
            IF jr90exc # NIL THEN RETURN END;
            jm90setValue9019090hI9090cGDGameLayer(l90layer, this.f90percent);
            IF jr90exc # NIL THEN RETURN END;
END m90assign9029090pOD90rV;

