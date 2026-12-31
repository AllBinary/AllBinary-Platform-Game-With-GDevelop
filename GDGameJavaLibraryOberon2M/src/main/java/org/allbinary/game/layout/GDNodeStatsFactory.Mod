(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.layout*)

(*jclass GDNodeStatsFactory extends BaseGDNodeStats*)
TYPE
  GDNodeStatsFactory* = POINTER TO GDNodeStatsFactoryDesc;
  GDNodeStatsFactoryDesc* = RECORD (BaseGDNodeStatsDesc)
    f90callCountGDNodeStats*: Object;
    f90callStackGDNodeStats*: Object;
  END;
VAR
  GDNodeStatsFactory9090sinit: BOOLEAN;
  GDNodeStatsFactory9090sv90instance*: Object;
PROCEDURE GDNodeStatsFactory9090sget90instance*(): Object; BEGIN GDNodeStatsFactory9090clinit(); RETURN GDNodeStatsFactory9090sv90instance END GDNodeStatsFactory9090sget90instance;
PROCEDURE GDNodeStatsFactory9090sset90instance*(v: Object): Object; BEGIN GDNodeStatsFactory9090clinit(); GDNodeStatsFactory9090sv90instance := v; RETURN v END GDNodeStatsFactory9090sset90instance;
PROCEDURE GDNodeStatsFactory9090clinit*();
BEGIN
    IF GDNodeStatsFactory9090sinit THEN RETURN END;
    GDNodeStatsFactory9090sinit := TRUE;
    BaseGDNodeStats9090clinit();
    IF jr90exc # NIL THEN RETURN END;
    GDNodeStatsFactory9090sv90instance := BaseGDNodeStats9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
END GDNodeStatsFactory9090clinit;
PROCEDURE GDNodeStatsFactory9090initFields*(this: GDNodeStatsFactory);
BEGIN
    this.f90callCountGDNodeStats := CallCountGDNodeStats9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90callStackGDNodeStats := CallStackGDNodeStats9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
END GDNodeStatsFactory9090initFields;
PROCEDURE GDNodeStatsFactory9090init9009090p*(this: GDNodeStatsFactory);
BEGIN
    BaseGDNodeStats9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDNodeStatsFactory9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
END GDNodeStatsFactory9090init9009090p;
PROCEDURE GDNodeStatsFactory9090new9009090p*(): Object;
  VAR this: GDNodeStatsFactory;
BEGIN
    GDNodeStatsFactory9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDNodeStatsFactory9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDNodeStatsFactory9090new9009090p;
PROCEDURE GDNodeStatsFactory9090s90getInstance9009090p*(): Object;
BEGIN
    GDNodeStatsFactory9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
        RETURN GDNodeStatsFactory9090sget90instance();
    RETURN NIL;
END GDNodeStatsFactory9090s90getInstance9009090p;
PROCEDURE (VAR this: GDNodeStatsFactoryDesc) m90reset9009090p90rV*();
BEGIN
        jm90reset9009090h9090cCallCountGDNodeStats(this.f90callCountGDNodeStats);
        IF jr90exc # NIL THEN RETURN END;
        jm90reset9009090h9090cCallStackGDNodeStats(this.f90callStackGDNodeStats);
        IF jr90exc # NIL THEN RETURN END;
END m90reset9009090p90rV;
PROCEDURE (VAR this: GDNodeStatsFactoryDesc) m90push9029090pII90rV*(l90index: INTEGER; l90name: INTEGER);
BEGIN
        jm90push9029090hII9090cCallCountGDNodeStats(this.f90callCountGDNodeStats, l90index, l90name);
        IF jr90exc # NIL THEN RETURN END;
        jm90push9029090hII9090cCallStackGDNodeStats(this.f90callStackGDNodeStats, l90index, l90name);
        IF jr90exc # NIL THEN RETURN END;
END m90push9029090pII90rV;
(*jparams GDNodeStatsFactory__m_log_2__pOO_rV StringMaker,Object*)
PROCEDURE (VAR this: GDNodeStatsFactoryDesc) m90log9029090pOO90rV*(l90stringBuilder: Object; l90anyType: Object);
BEGIN
        jm90log9019090hO9090cCallCountGDNodeStats(this.f90callCountGDNodeStats, l90stringBuilder);
        IF jr90exc # NIL THEN RETURN END;
        jm90log9029090hOO9090cCallStackGDNodeStats(this.f90callStackGDNodeStats, l90stringBuilder, l90anyType);
        IF jr90exc # NIL THEN RETURN END;
END m90log9029090pOO90rV;

