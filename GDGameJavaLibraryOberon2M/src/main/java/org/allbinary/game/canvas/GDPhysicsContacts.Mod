(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.canvas*)

(*jclass GDPhysicsContacts extends Object*)
TYPE
  GDPhysicsContacts* = POINTER TO GDPhysicsContactsDesc;
  GDPhysicsContactsDesc* = RECORD (ObjectDesc)
    f90previous*: Object;
    f90current*: Object;
  END;
VAR
  GDPhysicsContacts9090sinit: BOOLEAN;
PROCEDURE GDPhysicsContacts9090clinit*();
BEGIN
    IF GDPhysicsContacts9090sinit THEN RETURN END;
    GDPhysicsContacts9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GDPhysicsContacts9090clinit;
PROCEDURE GDPhysicsContacts9090initFields*(this: GDPhysicsContacts);
BEGIN
    this.f90previous := IdentityHashMap9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90current := IdentityHashMap9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
END GDPhysicsContacts9090initFields;
PROCEDURE GDPhysicsContacts9090init9009090p*(this: GDPhysicsContacts);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDPhysicsContacts9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
END GDPhysicsContacts9090init9009090p;
PROCEDURE GDPhysicsContacts9090new9009090p*(): Object;
  VAR this: GDPhysicsContacts;
BEGIN
    GDPhysicsContacts9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDPhysicsContacts9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDPhysicsContacts9090new9009090p;
(*jparams GDPhysicsContacts__m_begin_1__pO_rV Body*)
PROCEDURE (VAR this: GDPhysicsContactsDesc) m90begin9019090pO90rV*(l90body: Object);
  VAR
    l90edge: Object;
BEGIN
        jm90clear9009090h9090cIdentityHashMap(this.f90previous);
        IF jr90exc # NIL THEN RETURN END;
        l90edge := jm90getContactList9009090h9090cBody(l90body);
        IF jr90exc # NIL THEN RETURN END;
        WHILE (l90edge # NIL) DO
            IF jr90exc # NIL THEN RETURN END;
            IF jm90isTouching9009090h9090cContact(jgetf90contact9090cContactEdge(l90edge)) THEN
                jm90put9029090hOU9090cIdentityHashMap(this.f90previous, jgetf90other9090cContactEdge(l90edge), Boolean9090s90valueOf9019090hZ(TRUE));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            l90edge := jgetf90next9090cContactEdge(l90edge);
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        jm90clear9009090h9090cIdentityHashMap(this.f90current);
        IF jr90exc # NIL THEN RETURN END;
END m90begin9019090pO90rV;
(*jparams GDPhysicsContacts__m_sample_1__pO_rV Body*)
PROCEDURE (VAR this: GDPhysicsContactsDesc) m90sample9019090pO90rV*(l90body: Object);
  VAR
    l90edge: Object;
BEGIN
        l90edge := jm90getContactList9009090h9090cBody(l90body);
        IF jr90exc # NIL THEN RETURN END;
        WHILE (l90edge # NIL) DO
            IF jr90exc # NIL THEN RETURN END;
            IF jm90isTouching9009090h9090cContact(jgetf90contact9090cContactEdge(l90edge)) THEN
                jm90put9029090hOU9090cIdentityHashMap(this.f90current, jgetf90other9090cContactEdge(l90edge), Boolean9090s90valueOf9019090hZ(TRUE));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            l90edge := jgetf90next9090cContactEdge(l90edge);
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90sample9019090pO90rV;
(*jparams GDPhysicsContacts__m_touching_2__pOZ_rZ Body,_*)
PROCEDURE (VAR this: GDPhysicsContactsDesc) m90touching9029090pOZ90rZ*(l90other: Object; l90started: BOOLEAN): BOOLEAN;
BEGIN
        RETURN (jm90containsKey9019090hO9090cIdentityHashMap(this.f90current, l90other) & (((~l90started) OR (~jm90containsKey9019090hO9090cIdentityHashMap(this.f90previous, l90other)))));
    RETURN FALSE;
END m90touching9029090pOZ90rZ;

