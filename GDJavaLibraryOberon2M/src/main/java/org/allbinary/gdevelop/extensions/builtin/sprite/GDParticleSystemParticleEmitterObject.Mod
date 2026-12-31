(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.gdevelop.extensions.builtin.sprite*)

(*jclass GDParticleSystemParticleEmitterObject extends GDObject*)
TYPE
  GDParticleSystemParticleEmitterObject* = POINTER TO GDParticleSystemParticleEmitterObjectDesc;
  GDParticleSystemParticleEmitterObjectDesc* = RECORD (GDObjectDesc)
  END;
VAR
  GDParticleSystemParticleEmitterObject9090sinit: BOOLEAN;
PROCEDURE GDParticleSystemParticleEmitterObject9090clinit*();
BEGIN
    IF GDParticleSystemParticleEmitterObject9090sinit THEN RETURN END;
    GDParticleSystemParticleEmitterObject9090sinit := TRUE;
    GDObject9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GDParticleSystemParticleEmitterObject9090clinit;
PROCEDURE GDParticleSystemParticleEmitterObject9090initFields*(this: GDParticleSystemParticleEmitterObject);
BEGIN
END GDParticleSystemParticleEmitterObject9090initFields;
PROCEDURE GDParticleSystemParticleEmitterObject9090init9029090pTO*(this: GDParticleSystemParticleEmitterObject; l90type: Object; l90jsonObject: Object);
  VAR
    l90projectStrings: Object;
BEGIN
        GDObject9090init9029090hTO(this, l90type, l90jsonObject);
        IF jr90exc # NIL THEN RETURN END;
        GDParticleSystemParticleEmitterObject9090initFields(this);
        IF jr90exc # NIL THEN RETURN END;
        l90projectStrings := GDProjectStrings9090s90getInstance9009090h();
        IF jr90exc # NIL THEN RETURN END;
END GDParticleSystemParticleEmitterObject9090init9029090pTO;
PROCEDURE GDParticleSystemParticleEmitterObject9090new9029090pTO*(l90type: Object; l90jsonObject: Object): Object;
  VAR this: GDParticleSystemParticleEmitterObject;
BEGIN
    GDParticleSystemParticleEmitterObject9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDParticleSystemParticleEmitterObject9090init9029090pTO(this, l90type, l90jsonObject);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDParticleSystemParticleEmitterObject9090new9029090pTO;

