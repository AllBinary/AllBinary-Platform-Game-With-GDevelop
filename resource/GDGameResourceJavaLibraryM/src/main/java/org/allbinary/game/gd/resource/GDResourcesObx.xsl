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
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDResources</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.gd.resource*)

(*jclass GDResources extends Object*)
TYPE
  GDResources* = POINTER TO RECORD (Object)
    f_currentLayoutRequiredTotal*: INT32
    f_BLANK*: Object
    f_BASE*: Object
    f_LEFT*: Object
    f_RIGHT*: Object
    f_FIRE*: Object
    f_BG_2*: Object
    f_SPACESTATION_002*: Object
    f_BALACTIC_BACKGROUND_H_01_VH*: Object
    f_PLAYER_18_25_SPACE_SHIPS_46*: Object
    f_LASER*: Object
    f_BOMB*: Object
    f_A18_25_SPACE_SHIPS_05*: Object
    f_A18_25_SPACE_SHIPS_29*: Object
    f_A18_25_SPACE_SHIPS_44*: Object
    f_resourceStringArray*: JObjArray
  END
VAR
  GDResources__sinit: BOOLEAN
  GDResources__sv_instance*: Object
PROCEDURE GDResources__sget_instance*(): Object; BEGIN GDResources__clinit(); RETURN GDResources__sv_instance END GDResources__sget_instance;
PROCEDURE GDResources__sset_instance*(v: Object): Object; BEGIN GDResources__clinit(); GDResources__sv_instance := v; RETURN v END GDResources__sset_instance;
PROCEDURE GDResources__clinit*();
BEGIN
    IF GDResources__sinit THEN RETURN END
    GDResources__sinit := TRUE
    Object__clinit()
    GDResources__sv_instance := GDResources__new_0__h()
END GDResources__clinit;
PROCEDURE GDResources__initFields*(this: GDResources);
BEGIN
    this.f_BLANK := jr_str("blank.png")
    this.f_BASE := jr_str("base.png")
    this.f_LEFT := jr_str("left.png")
    this.f_RIGHT := jr_str("right.png")
    this.f_FIRE := jr_str("fire.png")
    this.f_BG_2 := jr_str("bg_2.png")
    this.f_SPACESTATION_002 := jr_str("spacestation_002.png")
    this.f_BALACTIC_BACKGROUND_H_01_VH := jr_str("balactic_background_h_01_vh.png")
    this.f_PLAYER_18_25_SPACE_SHIPS_46 := jr_str("player_18_25_space_ships_46.png")
    this.f_LASER := jr_str("laser.png")
    this.f_BOMB := jr_str("bomb.png")
    this.f_A18_25_SPACE_SHIPS_05 := jr_str("a18_25_space_ships_05.png")
    this.f_A18_25_SPACE_SHIPS_29 := jr_str("a18_25_space_ships_29.png")
    this.f_A18_25_SPACE_SHIPS_44 := jr_str("a18_25_space_ships_44.png")
    this.f_resourceStringArray := jr_putObj(jr_putObj(jr_putObj(jr_putObj(jr_putObj(jr_putObj(jr_putObj(jr_putObj(jr_putObj(jr_putObj(jr_putObj(jr_putObj(jr_putObj(jr_putObj(jr_newObjArray(14), 0, this.f_BLANK), 1, this.f_BASE), 2, this.f_LEFT), 3, this.f_RIGHT), 4, this.f_FIRE), 5, this.f_BG_2), 6, this.f_SPACESTATION_002), 7, this.f_BALACTIC_BACKGROUND_H_01_VH), 8, this.f_PLAYER_18_25_SPACE_SHIPS_46), 9, this.f_LASER), 10, this.f_BOMB), 11, this.f_A18_25_SPACE_SHIPS_05), 12, this.f_A18_25_SPACE_SHIPS_29), 13, this.f_A18_25_SPACE_SHIPS_44)
END GDResources__initFields;
PROCEDURE GDResources__init_0__p*(this: GDResources);
BEGIN
    Object__init_0__h(this)
    GDResources__initFields(this)
END GDResources__init_0__p;
PROCEDURE GDResources__new_0__p*(): Object;
  VAR this: GDResources
BEGIN
    GDResources__clinit()
    NEW(this)
    GDResources__init_0__p(this)
    RETURN this
END GDResources__new_0__p;
PROCEDURE GDResources__s_getInstance_0__p*(): Object;
BEGIN
    GDResources__clinit()
        RETURN GDResources__sget_instance()
    RETURN NIL
END GDResources__s_getInstance_0__p;

</xsl:text>
</xsl:template>
</xsl:stylesheet>
