(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.gd.layer.resources*)

(*jclass AppShaderResources extends Object*)
TYPE
  AppShaderResources* = POINTER TO AppShaderResourcesDesc;
  AppShaderResourcesDesc* = RECORD (ObjectDesc)
    f90LIKE290FIXED90PIPLINE90LIGHTING90VERTEX90SHADER*: Object;
    f90LIKE290FIXED90PIPLINE90LIGHTING90FRAGMENT90SHADER*: Object;
    f90VERTEX90ARRAY*: JObjArray;
    f90FRAGMENT90ARRAY*: JObjArray;
  END;
VAR
  AppShaderResources9090sinit: BOOLEAN;
  AppShaderResources9090sv90instance*: Object;
PROCEDURE AppShaderResources9090sget90instance*(): Object; BEGIN AppShaderResources9090clinit(); RETURN AppShaderResources9090sv90instance END AppShaderResources9090sget90instance;
PROCEDURE AppShaderResources9090sset90instance*(v: Object): Object; BEGIN AppShaderResources9090clinit(); AppShaderResources9090sv90instance := v; RETURN v END AppShaderResources9090sset90instance;
PROCEDURE AppShaderResources9090clinit*();
BEGIN
    IF AppShaderResources9090sinit THEN RETURN END;
    AppShaderResources9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
    AppShaderResources9090sv90instance := AppShaderResources9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
END AppShaderResources9090clinit;
PROCEDURE AppShaderResources9090initFields*(this: AppShaderResources);
BEGIN
    this.f90LIKE290FIXED90PIPLINE90LIGHTING90VERTEX90SHADER := jr90str("like2_fixed_pipeline_lighting_vertex_shader_glsl");
    IF jr90exc # NIL THEN RETURN END;
    this.f90LIKE290FIXED90PIPLINE90LIGHTING90FRAGMENT90SHADER := jr90str("like2_fixed_pipeline_lighting_fragment_shader_glsl");
    IF jr90exc # NIL THEN RETURN END;
    this.f90VERTEX90ARRAY := jr90putObj(jr90newObjArray(1), 0, this.f90LIKE290FIXED90PIPLINE90LIGHTING90VERTEX90SHADER);
    IF jr90exc # NIL THEN RETURN END;
    this.f90FRAGMENT90ARRAY := jr90putObj(jr90newObjArray(1), 0, this.f90LIKE290FIXED90PIPLINE90LIGHTING90FRAGMENT90SHADER);
    IF jr90exc # NIL THEN RETURN END;
END AppShaderResources9090initFields;
PROCEDURE AppShaderResources9090init9009090p*(this: AppShaderResources);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    AppShaderResources9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
END AppShaderResources9090init9009090p;
PROCEDURE AppShaderResources9090new9009090p*(): Object;
  VAR this: AppShaderResources;
BEGIN
    AppShaderResources9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    AppShaderResources9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END AppShaderResources9090new9009090p;
PROCEDURE AppShaderResources9090s90getInstance9009090p*(): Object;
BEGIN
    AppShaderResources9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
        RETURN AppShaderResources9090sget90instance();
    RETURN NIL;
END AppShaderResources9090s90getInstance9009090p;
PROCEDURE (VAR this: AppShaderResourcesDesc) m90getVertexShader9019090pI90rT*(l90shaderIndex: INTEGER): Object;
BEGIN
        RETURN this.f90VERTEX90ARRAY.a[l90shaderIndex];
    RETURN NIL;
END m90getVertexShader9019090pI90rT;
PROCEDURE (VAR this: AppShaderResourcesDesc) m90getFragmentShader9019090pI90rT*(l90shaderIndex: INTEGER): Object;
BEGIN
        RETURN this.f90FRAGMENT90ARRAY.a[l90shaderIndex];
    RETURN NIL;
END m90getFragmentShader9019090pI90rT;

