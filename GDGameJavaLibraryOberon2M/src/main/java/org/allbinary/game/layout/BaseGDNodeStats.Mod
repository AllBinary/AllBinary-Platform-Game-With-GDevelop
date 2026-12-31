(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.layout*)

(*jclass BaseGDNodeStats extends Object*)
TYPE
  BaseGDNodeStats* = POINTER TO BaseGDNodeStatsDesc;
  BaseGDNodeStatsDesc* = RECORD (ObjectDesc)
  END;
VAR
  BaseGDNodeStats9090sinit: BOOLEAN;
PROCEDURE BaseGDNodeStats9090clinit*();
BEGIN
    IF BaseGDNodeStats9090sinit THEN RETURN END;
    BaseGDNodeStats9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END BaseGDNodeStats9090clinit;
PROCEDURE BaseGDNodeStats9090initFields*(this: BaseGDNodeStats);
BEGIN
END BaseGDNodeStats9090initFields;
PROCEDURE BaseGDNodeStats9090init9009090p*(this: BaseGDNodeStats);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    BaseGDNodeStats9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
END BaseGDNodeStats9090init9009090p;
PROCEDURE BaseGDNodeStats9090new9009090p*(): Object;
  VAR this: BaseGDNodeStats;
BEGIN
    BaseGDNodeStats9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    BaseGDNodeStats9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END BaseGDNodeStats9090new9009090p;
PROCEDURE (VAR this: BaseGDNodeStatsDesc) m90reset9009090p90rV*();
BEGIN
END m90reset9009090p90rV;
PROCEDURE (VAR this: BaseGDNodeStatsDesc) m90push9029090pII90rV*(l90index: INTEGER; l90name: INTEGER);
BEGIN
END m90push9029090pII90rV;
(*jparams BaseGDNodeStats__m_log_2__pOO_rV StringMaker,Object*)
PROCEDURE (VAR this: BaseGDNodeStatsDesc) m90log9029090pOO90rV*(l90stringBuilder: Object; l90anyType: Object);
BEGIN
END m90log9029090pOO90rV;

