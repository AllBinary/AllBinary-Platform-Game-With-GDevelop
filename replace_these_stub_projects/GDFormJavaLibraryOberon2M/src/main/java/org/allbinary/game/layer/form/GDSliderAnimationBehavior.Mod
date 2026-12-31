(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.layer.form*)

(*jclass GDSliderAnimationBehavior extends GDItemAnimationBehavior implements GDGameLayerItemStateListener*)
TYPE
  GDSliderAnimationBehavior* = POINTER TO GDSliderAnimationBehaviorDesc;
  GDSliderAnimationBehaviorDesc* = RECORD (GDItemAnimationBehaviorDesc)
  END;
VAR
  GDSliderAnimationBehavior9090sinit: BOOLEAN;
PROCEDURE GDSliderAnimationBehavior9090clinit*();
BEGIN
    IF GDSliderAnimationBehavior9090sinit THEN RETURN END;
    GDSliderAnimationBehavior9090sinit := TRUE;
    GDItemAnimationBehavior9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GDSliderAnimationBehavior9090clinit;
PROCEDURE GDSliderAnimationBehavior9090initFields*(this: GDSliderAnimationBehavior);
BEGIN
END GDSliderAnimationBehavior9090initFields;
PROCEDURE GDSliderAnimationBehavior9090init9009090p*(this: GDSliderAnimationBehavior);
BEGIN
    GDItemAnimationBehavior9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDSliderAnimationBehavior9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
END GDSliderAnimationBehavior9090init9009090p;
PROCEDURE GDSliderAnimationBehavior9090new9009090p*(): Object;
  VAR this: GDSliderAnimationBehavior;
BEGIN
    GDSliderAnimationBehavior9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDSliderAnimationBehavior9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDSliderAnimationBehavior9090new9009090p;
(*jparams GDSliderAnimationBehavior__m_init_2__pOAO_rAO GDObject,_*)
PROCEDURE (VAR this: GDSliderAnimationBehaviorDesc) m90init9029090pOAO90rAO*(l90gdObject: Object; l90animationInterfaceFactoryInterfaceArray: JObjArray): JObjArray;
BEGIN
        jr90throw(RuntimeException9090new9009090h());
        IF jr90exc # NIL THEN RETURN NIL END;
    RETURN NIL;
END m90init9029090pOAO90rAO;
PROCEDURE (VAR this: GDSliderAnimationBehaviorDesc) m90setAnimationArray9019090pAO90rV*(l90animationArray: JObjArray);
BEGIN
END m90setAnimationArray9019090pAO90rV;
PROCEDURE (VAR this: GDSliderAnimationBehaviorDesc) m90setValue9019090pI90rV*(l90value: INTEGER);
BEGIN
END m90setValue9019090pI90rV;
(*jparams GDSliderAnimationBehavior__m_add_1__pO_rV GDGameLayer*)
PROCEDURE (VAR this: GDSliderAnimationBehaviorDesc) m90add9019090pO90rV*(l90gameLayer: Object);
BEGIN
END m90add9019090pO90rV;
(*jparams GDSliderAnimationBehavior__m_itemStateChanged_1__pO_rV GDGameLayer*)
PROCEDURE (VAR this: GDSliderAnimationBehaviorDesc) m90itemStateChanged9019090pO90rV*(l90gameLayerAsItem: Object);
BEGIN
END m90itemStateChanged9019090pO90rV;
PROCEDURE (VAR this: GDSliderAnimationBehaviorDesc) m90Value9009090p90rI*(): INTEGER;
BEGIN
        jr90throw(RuntimeException9090new9009090h());
        IF jr90exc # NIL THEN RETURN 0 END;
    RETURN 0;
END m90Value9009090p90rI;

