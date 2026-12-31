<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:param name="GD_CURRENT_INDEX" select="0"/>
<xsl:param name="GD_NODE_IDS" select="''"/>
<xsl:variable name="index" select="number($GD_CURRENT_INDEX)"/>
<xsl:variable name="scene" select="/game/layouts[position() = $index + 1]"/>
<xsl:variable name="roots" select="$scene | /game/externalLayouts[associatedLayout = $scene/name] | /game/externalEvents[associatedLayout = $scene/name]"/>
<xsl:variable name="events" select="$roots//events"/>
<xsl:variable name="actions" select="$events/actions"/>
<xsl:variable name="conditions" select="$events/conditions | $events/whileConditions | $events/conditions//subInstructions"/>
<xsl:variable name="partition" select="floor((number(substring-before(substring-after($GD_NODE_IDS,','),',')) mod 10) div 5)"/>
<xsl:param name="GD_CREATE_INSTANCE_INDEX" select="0"/>
<xsl:param name="GD_EXTERNAL_LAYOUT_INDEX" select="0"/>
<xsl:param name="GDNAME"/>
<xsl:param name="GD_DURATION"/>
<xsl:param name="GD_FILE_NAME"/>
<xsl:template match="/"><xsl:choose>
<xsl:when test="true()"><xsl:call-template name="fragment0"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDGlobalsGDObjectsFactory</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.canvas*)

(*jclass GDGlobalsGDObjectsFactory extends Object*)
TYPE
  GDGlobalsGDObjectsFactory* = POINTER TO RECORD (Object)
    f_logUtil*: Object
    f_stringUtil*: Object
    f_gdBehaviorUtil*: Object
    f_gdUtil*: Object
    f_gameGlobals*: Object
    f_gdExtensionGDNodes*: Object
  END
VAR
  GDGlobalsGDObjectsFactory__sinit: BOOLEAN
  GDGlobalsGDObjectsFactory__sv_instance*: Object
PROCEDURE GDGlobalsGDObjectsFactory__sget_instance*(): Object; BEGIN GDGlobalsGDObjectsFactory__clinit(); RETURN GDGlobalsGDObjectsFactory__sv_instance END GDGlobalsGDObjectsFactory__sget_instance;
PROCEDURE GDGlobalsGDObjectsFactory__sset_instance*(v: Object): Object; BEGIN GDGlobalsGDObjectsFactory__clinit(); GDGlobalsGDObjectsFactory__sv_instance := v; RETURN v END GDGlobalsGDObjectsFactory__sset_instance;
PROCEDURE GDGlobalsGDObjectsFactory__clinit*();
BEGIN
    IF GDGlobalsGDObjectsFactory__sinit THEN RETURN END
    GDGlobalsGDObjectsFactory__sinit := TRUE
    Object__clinit()
    GDGlobalsGDObjectsFactory__sv_instance := GDGlobalsGDObjectsFactory__new_0__h()
END GDGlobalsGDObjectsFactory__clinit;
PROCEDURE GDGlobalsGDObjectsFactory__initFields*(this: GDGlobalsGDObjectsFactory);
BEGIN
    this.f_logUtil := LogUtil__s_getInstance_0__h()
    this.f_stringUtil := StringUtil__s_getInstance_0__h()
    this.f_gdBehaviorUtil := GDBehaviorUtil__s_getInstance_0__h()
    this.f_gdUtil := GDUtil__s_getInstance_0__h()
    this.f_gameGlobals := GDGameGlobals__s_getInstance_0__h()
    this.f_gdExtensionGDNodes := GDExtensionGDNodes__s_getInstance_0__h()
END GDGlobalsGDObjectsFactory__initFields;
PROCEDURE GDGlobalsGDObjectsFactory__s_getInstanceOrCreate_0__p*(): Object;
BEGIN
    GDGlobalsGDObjectsFactory__clinit()
        RETURN GDGlobalsGDObjectsFactory__sget_instance()
    RETURN NIL
END GDGlobalsGDObjectsFactory__s_getInstanceOrCreate_0__p;
PROCEDURE GDGlobalsGDObjectsFactory__s_getInstance_0__p*(): Object;
BEGIN
    GDGlobalsGDObjectsFactory__clinit()
        RETURN GDGlobalsGDObjectsFactory__sget_instance()
    RETURN NIL
END GDGlobalsGDObjectsFactory__s_getInstance_0__p;
PROCEDURE GDGlobalsGDObjectsFactory__init_0__p*(this: GDGlobalsGDObjectsFactory);
BEGIN
    Object__init_0__h(this)
    GDGlobalsGDObjectsFactory__initFields(this)
END GDGlobalsGDObjectsFactory__init_0__p;
PROCEDURE GDGlobalsGDObjectsFactory__new_0__p*(): Object;
  VAR this: GDGlobalsGDObjectsFactory
BEGIN
    GDGlobalsGDObjectsFactory__clinit()
    NEW(this)
    GDGlobalsGDObjectsFactory__init_0__p(this)
    RETURN this
END GDGlobalsGDObjectsFactory__new_0__p;

(*jclass GDGlobalsGDObjectsFactory_Enemy extends GDObject*)
(*jouter GDGlobalsGDObjectsFactory_Enemy GDGlobalsGDObjectsFactory inner*)
TYPE
  GDGlobalsGDObjectsFactory_Enemy* = POINTER TO RECORD (GDObject)
    f_jouter_GDGlobalsGDObjectsFactory_Enemy*: Object
    f_stringUtil*: Object
    f_tsUtil*: Object
  END
VAR
  GDGlobalsGDObjectsFactory_Enemy__sinit: BOOLEAN
PROCEDURE GDGlobalsGDObjectsFactory_Enemy__clinit*();
BEGIN
    IF GDGlobalsGDObjectsFactory_Enemy__sinit THEN RETURN END
    GDGlobalsGDObjectsFactory_Enemy__sinit := TRUE
    GDObject__clinit()
END GDGlobalsGDObjectsFactory_Enemy__clinit;
PROCEDURE GDGlobalsGDObjectsFactory_Enemy__initFields*(this: GDGlobalsGDObjectsFactory_Enemy);
BEGIN
    this.f_stringUtil := StringUtil__s_getInstance_0__h()
    this.f_tsUtil := TsUtil__s_getInstance_0__h()
END GDGlobalsGDObjectsFactory_Enemy__initFields;
PROCEDURE GDGlobalsGDObjectsFactory_Enemy__init_5__pOIITT*(this: GDGlobalsGDObjectsFactory_Enemy; l_jouter: Object; l_width: INT32; l_height: INT32; l_name: Object; l_type: Object);
BEGIN
    this.f_jouter_GDGlobalsGDObjectsFactory_Enemy := l_jouter
            GDObject__init_4__hIITT(this, l_width, l_height, l_name, l_type)
            GDGlobalsGDObjectsFactory_Enemy__initFields(this)
END GDGlobalsGDObjectsFactory_Enemy__init_5__pOIITT;
PROCEDURE GDGlobalsGDObjectsFactory_Enemy__new_5__pOIITT*(l_jouter: Object; l_width: INT32; l_height: INT32; l_name: Object; l_type: Object): Object;
  VAR this: GDGlobalsGDObjectsFactory_Enemy
BEGIN
    GDGlobalsGDObjectsFactory_Enemy__clinit()
    NEW(this)
    GDGlobalsGDObjectsFactory_Enemy__init_5__pOIITT(this, l_jouter, l_width, l_height, l_name, l_type)
    RETURN this
END GDGlobalsGDObjectsFactory_Enemy__new_5__pOIITT;
PROCEDURE (this: GDGlobalsGDObjectsFactory_Enemy) m_reset_0__p_rV*();
BEGIN
            jm_reset_0__h__cGDInitialVariables(this.f_initialVariables)
END m_reset_0__p_rV;

</xsl:text>
</xsl:template>
</xsl:stylesheet>
