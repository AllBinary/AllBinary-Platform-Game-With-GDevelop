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
<xsl:when test="$GDNAME='BombLaserretro003'"><xsl:call-template name="fragment0"/></xsl:when>
<xsl:when test="$GDNAME='Laserretro004'"><xsl:call-template name="fragment1"/></xsl:when>
<xsl:when test="$GDNAME='Lowrandom'"><xsl:call-template name="fragment2"/></xsl:when>
<xsl:when test="$GDNAME='RetroExplosionShort07'"><xsl:call-template name="fragment3"/></xsl:when>
<xsl:when test="$GDNAME='RetroExplosionShort08'"><xsl:call-template name="fragment4"/></xsl:when>
<xsl:when test="$GDNAME='RetroExplosionShort10'"><xsl:call-template name="fragment5"/></xsl:when>
<xsl:when test="$GDNAME='Twotone2'"><xsl:call-template name="fragment6"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDSound</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.gd.resource*)

(*jclass GDBombLaserretro003Sound extends CompositeSound*)
TYPE
  GDBombLaserretro003Sound* = POINTER TO RECORD (CompositeSound)
  END
VAR
  GDBombLaserretro003Sound__sinit: BOOLEAN
  GDBombLaserretro003Sound__sv_soundInterface*: Object
PROCEDURE GDBombLaserretro003Sound__sget_soundInterface*(): Object; BEGIN GDBombLaserretro003Sound__clinit(); RETURN GDBombLaserretro003Sound__sv_soundInterface END GDBombLaserretro003Sound__sget_soundInterface;
PROCEDURE GDBombLaserretro003Sound__sset_soundInterface*(v: Object): Object; BEGIN GDBombLaserretro003Sound__clinit(); GDBombLaserretro003Sound__sv_soundInterface := v; RETURN v END GDBombLaserretro003Sound__sset_soundInterface;
PROCEDURE GDBombLaserretro003Sound__clinit*();
BEGIN
    IF GDBombLaserretro003Sound__sinit THEN RETURN END
    GDBombLaserretro003Sound__sinit := TRUE
    CompositeSound__clinit()
    GDBombLaserretro003Sound__sv_soundInterface := GDBombLaserretro003Sound__new_0__h()
END GDBombLaserretro003Sound__clinit;
PROCEDURE GDBombLaserretro003Sound__initFields*(this: GDBombLaserretro003Sound);
BEGIN
END GDBombLaserretro003Sound__initFields;
PROCEDURE GDBombLaserretro003Sound__init_0__p*(this: GDBombLaserretro003Sound);
BEGIN
        CompositeSound__init_1__hT(this, jr_str("resource:/wav/</xsl:text><xsl:value-of select="$GD_FILE_NAME"/><xsl:text>.wav"))
        GDBombLaserretro003Sound__initFields(this)
END GDBombLaserretro003Sound__init_0__p;
PROCEDURE GDBombLaserretro003Sound__new_0__p*(): Object;
  VAR this: GDBombLaserretro003Sound
BEGIN
    GDBombLaserretro003Sound__clinit()
    NEW(this)
    GDBombLaserretro003Sound__init_0__p(this)
    RETURN this
END GDBombLaserretro003Sound__new_0__p;
PROCEDURE GDBombLaserretro003Sound__s_getInstance_0__p*(): Object;
BEGIN
    GDBombLaserretro003Sound__clinit()
        RETURN GDBombLaserretro003Sound__sget_soundInterface()
    RETURN NIL
END GDBombLaserretro003Sound__s_getInstance_0__p;
PROCEDURE (this: GDBombLaserretro003Sound) m_getDuration_0__p_rI*(): INT32;
BEGIN
        RETURN 0
    RETURN 0
END m_getDuration_0__p_rI;

</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.gd.resource*)

(*jclass GDLaserretro004Sound extends CompositeSound*)
TYPE
  GDLaserretro004Sound* = POINTER TO RECORD (CompositeSound)
  END
VAR
  GDLaserretro004Sound__sinit: BOOLEAN
  GDLaserretro004Sound__sv_soundInterface*: Object
PROCEDURE GDLaserretro004Sound__sget_soundInterface*(): Object; BEGIN GDLaserretro004Sound__clinit(); RETURN GDLaserretro004Sound__sv_soundInterface END GDLaserretro004Sound__sget_soundInterface;
PROCEDURE GDLaserretro004Sound__sset_soundInterface*(v: Object): Object; BEGIN GDLaserretro004Sound__clinit(); GDLaserretro004Sound__sv_soundInterface := v; RETURN v END GDLaserretro004Sound__sset_soundInterface;
PROCEDURE GDLaserretro004Sound__clinit*();
BEGIN
    IF GDLaserretro004Sound__sinit THEN RETURN END
    GDLaserretro004Sound__sinit := TRUE
    CompositeSound__clinit()
    GDLaserretro004Sound__sv_soundInterface := GDLaserretro004Sound__new_0__h()
END GDLaserretro004Sound__clinit;
PROCEDURE GDLaserretro004Sound__initFields*(this: GDLaserretro004Sound);
BEGIN
END GDLaserretro004Sound__initFields;
PROCEDURE GDLaserretro004Sound__init_0__p*(this: GDLaserretro004Sound);
BEGIN
        CompositeSound__init_1__hT(this, jr_str("resource:/wav/</xsl:text><xsl:value-of select="$GD_FILE_NAME"/><xsl:text>.wav"))
        GDLaserretro004Sound__initFields(this)
END GDLaserretro004Sound__init_0__p;
PROCEDURE GDLaserretro004Sound__new_0__p*(): Object;
  VAR this: GDLaserretro004Sound
BEGIN
    GDLaserretro004Sound__clinit()
    NEW(this)
    GDLaserretro004Sound__init_0__p(this)
    RETURN this
END GDLaserretro004Sound__new_0__p;
PROCEDURE GDLaserretro004Sound__s_getInstance_0__p*(): Object;
BEGIN
    GDLaserretro004Sound__clinit()
        RETURN GDLaserretro004Sound__sget_soundInterface()
    RETURN NIL
END GDLaserretro004Sound__s_getInstance_0__p;
PROCEDURE (this: GDLaserretro004Sound) m_getDuration_0__p_rI*(): INT32;
BEGIN
        RETURN 0
    RETURN 0
END m_getDuration_0__p_rI;

</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.gd.resource*)

(*jclass GDLowrandomSound extends CompositeSound*)
TYPE
  GDLowrandomSound* = POINTER TO RECORD (CompositeSound)
  END
VAR
  GDLowrandomSound__sinit: BOOLEAN
  GDLowrandomSound__sv_soundInterface*: Object
PROCEDURE GDLowrandomSound__sget_soundInterface*(): Object; BEGIN GDLowrandomSound__clinit(); RETURN GDLowrandomSound__sv_soundInterface END GDLowrandomSound__sget_soundInterface;
PROCEDURE GDLowrandomSound__sset_soundInterface*(v: Object): Object; BEGIN GDLowrandomSound__clinit(); GDLowrandomSound__sv_soundInterface := v; RETURN v END GDLowrandomSound__sset_soundInterface;
PROCEDURE GDLowrandomSound__clinit*();
BEGIN
    IF GDLowrandomSound__sinit THEN RETURN END
    GDLowrandomSound__sinit := TRUE
    CompositeSound__clinit()
    GDLowrandomSound__sv_soundInterface := GDLowrandomSound__new_0__h()
END GDLowrandomSound__clinit;
PROCEDURE GDLowrandomSound__initFields*(this: GDLowrandomSound);
BEGIN
END GDLowrandomSound__initFields;
PROCEDURE GDLowrandomSound__init_0__p*(this: GDLowrandomSound);
BEGIN
        CompositeSound__init_1__hT(this, jr_str("resource:/wav/</xsl:text><xsl:value-of select="$GD_FILE_NAME"/><xsl:text>.wav"))
        GDLowrandomSound__initFields(this)
END GDLowrandomSound__init_0__p;
PROCEDURE GDLowrandomSound__new_0__p*(): Object;
  VAR this: GDLowrandomSound
BEGIN
    GDLowrandomSound__clinit()
    NEW(this)
    GDLowrandomSound__init_0__p(this)
    RETURN this
END GDLowrandomSound__new_0__p;
PROCEDURE GDLowrandomSound__s_getInstance_0__p*(): Object;
BEGIN
    GDLowrandomSound__clinit()
        RETURN GDLowrandomSound__sget_soundInterface()
    RETURN NIL
END GDLowrandomSound__s_getInstance_0__p;
PROCEDURE (this: GDLowrandomSound) m_getDuration_0__p_rI*(): INT32;
BEGIN
        RETURN 0
    RETURN 0
END m_getDuration_0__p_rI;

</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.gd.resource*)

(*jclass GDRetroExplosionShort07Sound extends CompositeSound*)
TYPE
  GDRetroExplosionShort07Sound* = POINTER TO RECORD (CompositeSound)
  END
VAR
  GDRetroExplosionShort07Sound__sinit: BOOLEAN
  GDRetroExplosionShort07Sound__sv_soundInterface*: Object
PROCEDURE GDRetroExplosionShort07Sound__sget_soundInterface*(): Object; BEGIN GDRetroExplosionShort07Sound__clinit(); RETURN GDRetroExplosionShort07Sound__sv_soundInterface END GDRetroExplosionShort07Sound__sget_soundInterface;
PROCEDURE GDRetroExplosionShort07Sound__sset_soundInterface*(v: Object): Object; BEGIN GDRetroExplosionShort07Sound__clinit(); GDRetroExplosionShort07Sound__sv_soundInterface := v; RETURN v END GDRetroExplosionShort07Sound__sset_soundInterface;
PROCEDURE GDRetroExplosionShort07Sound__clinit*();
BEGIN
    IF GDRetroExplosionShort07Sound__sinit THEN RETURN END
    GDRetroExplosionShort07Sound__sinit := TRUE
    CompositeSound__clinit()
    GDRetroExplosionShort07Sound__sv_soundInterface := GDRetroExplosionShort07Sound__new_0__h()
END GDRetroExplosionShort07Sound__clinit;
PROCEDURE GDRetroExplosionShort07Sound__initFields*(this: GDRetroExplosionShort07Sound);
BEGIN
END GDRetroExplosionShort07Sound__initFields;
PROCEDURE GDRetroExplosionShort07Sound__init_0__p*(this: GDRetroExplosionShort07Sound);
BEGIN
        CompositeSound__init_1__hT(this, jr_str("resource:/wav/</xsl:text><xsl:value-of select="$GD_FILE_NAME"/><xsl:text>.wav"))
        GDRetroExplosionShort07Sound__initFields(this)
END GDRetroExplosionShort07Sound__init_0__p;
PROCEDURE GDRetroExplosionShort07Sound__new_0__p*(): Object;
  VAR this: GDRetroExplosionShort07Sound
BEGIN
    GDRetroExplosionShort07Sound__clinit()
    NEW(this)
    GDRetroExplosionShort07Sound__init_0__p(this)
    RETURN this
END GDRetroExplosionShort07Sound__new_0__p;
PROCEDURE GDRetroExplosionShort07Sound__s_getInstance_0__p*(): Object;
BEGIN
    GDRetroExplosionShort07Sound__clinit()
        RETURN GDRetroExplosionShort07Sound__sget_soundInterface()
    RETURN NIL
END GDRetroExplosionShort07Sound__s_getInstance_0__p;
PROCEDURE (this: GDRetroExplosionShort07Sound) m_getDuration_0__p_rI*(): INT32;
BEGIN
        RETURN 0
    RETURN 0
END m_getDuration_0__p_rI;

</xsl:text>
</xsl:template>

<xsl:template name="fragment4">
<xsl:text>(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.gd.resource*)

(*jclass GDRetroExplosionShort08Sound extends CompositeSound*)
TYPE
  GDRetroExplosionShort08Sound* = POINTER TO RECORD (CompositeSound)
  END
VAR
  GDRetroExplosionShort08Sound__sinit: BOOLEAN
  GDRetroExplosionShort08Sound__sv_soundInterface*: Object
PROCEDURE GDRetroExplosionShort08Sound__sget_soundInterface*(): Object; BEGIN GDRetroExplosionShort08Sound__clinit(); RETURN GDRetroExplosionShort08Sound__sv_soundInterface END GDRetroExplosionShort08Sound__sget_soundInterface;
PROCEDURE GDRetroExplosionShort08Sound__sset_soundInterface*(v: Object): Object; BEGIN GDRetroExplosionShort08Sound__clinit(); GDRetroExplosionShort08Sound__sv_soundInterface := v; RETURN v END GDRetroExplosionShort08Sound__sset_soundInterface;
PROCEDURE GDRetroExplosionShort08Sound__clinit*();
BEGIN
    IF GDRetroExplosionShort08Sound__sinit THEN RETURN END
    GDRetroExplosionShort08Sound__sinit := TRUE
    CompositeSound__clinit()
    GDRetroExplosionShort08Sound__sv_soundInterface := GDRetroExplosionShort08Sound__new_0__h()
END GDRetroExplosionShort08Sound__clinit;
PROCEDURE GDRetroExplosionShort08Sound__initFields*(this: GDRetroExplosionShort08Sound);
BEGIN
END GDRetroExplosionShort08Sound__initFields;
PROCEDURE GDRetroExplosionShort08Sound__init_0__p*(this: GDRetroExplosionShort08Sound);
BEGIN
        CompositeSound__init_1__hT(this, jr_str("resource:/wav/</xsl:text><xsl:value-of select="$GD_FILE_NAME"/><xsl:text>.wav"))
        GDRetroExplosionShort08Sound__initFields(this)
END GDRetroExplosionShort08Sound__init_0__p;
PROCEDURE GDRetroExplosionShort08Sound__new_0__p*(): Object;
  VAR this: GDRetroExplosionShort08Sound
BEGIN
    GDRetroExplosionShort08Sound__clinit()
    NEW(this)
    GDRetroExplosionShort08Sound__init_0__p(this)
    RETURN this
END GDRetroExplosionShort08Sound__new_0__p;
PROCEDURE GDRetroExplosionShort08Sound__s_getInstance_0__p*(): Object;
BEGIN
    GDRetroExplosionShort08Sound__clinit()
        RETURN GDRetroExplosionShort08Sound__sget_soundInterface()
    RETURN NIL
END GDRetroExplosionShort08Sound__s_getInstance_0__p;
PROCEDURE (this: GDRetroExplosionShort08Sound) m_getDuration_0__p_rI*(): INT32;
BEGIN
        RETURN 0
    RETURN 0
END m_getDuration_0__p_rI;

</xsl:text>
</xsl:template>

<xsl:template name="fragment5">
<xsl:text>(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.gd.resource*)

(*jclass GDRetroExplosionShort10Sound extends CompositeSound*)
TYPE
  GDRetroExplosionShort10Sound* = POINTER TO RECORD (CompositeSound)
  END
VAR
  GDRetroExplosionShort10Sound__sinit: BOOLEAN
  GDRetroExplosionShort10Sound__sv_soundInterface*: Object
PROCEDURE GDRetroExplosionShort10Sound__sget_soundInterface*(): Object; BEGIN GDRetroExplosionShort10Sound__clinit(); RETURN GDRetroExplosionShort10Sound__sv_soundInterface END GDRetroExplosionShort10Sound__sget_soundInterface;
PROCEDURE GDRetroExplosionShort10Sound__sset_soundInterface*(v: Object): Object; BEGIN GDRetroExplosionShort10Sound__clinit(); GDRetroExplosionShort10Sound__sv_soundInterface := v; RETURN v END GDRetroExplosionShort10Sound__sset_soundInterface;
PROCEDURE GDRetroExplosionShort10Sound__clinit*();
BEGIN
    IF GDRetroExplosionShort10Sound__sinit THEN RETURN END
    GDRetroExplosionShort10Sound__sinit := TRUE
    CompositeSound__clinit()
    GDRetroExplosionShort10Sound__sv_soundInterface := GDRetroExplosionShort10Sound__new_0__h()
END GDRetroExplosionShort10Sound__clinit;
PROCEDURE GDRetroExplosionShort10Sound__initFields*(this: GDRetroExplosionShort10Sound);
BEGIN
END GDRetroExplosionShort10Sound__initFields;
PROCEDURE GDRetroExplosionShort10Sound__init_0__p*(this: GDRetroExplosionShort10Sound);
BEGIN
        CompositeSound__init_1__hT(this, jr_str("resource:/wav/</xsl:text><xsl:value-of select="$GD_FILE_NAME"/><xsl:text>.wav"))
        GDRetroExplosionShort10Sound__initFields(this)
END GDRetroExplosionShort10Sound__init_0__p;
PROCEDURE GDRetroExplosionShort10Sound__new_0__p*(): Object;
  VAR this: GDRetroExplosionShort10Sound
BEGIN
    GDRetroExplosionShort10Sound__clinit()
    NEW(this)
    GDRetroExplosionShort10Sound__init_0__p(this)
    RETURN this
END GDRetroExplosionShort10Sound__new_0__p;
PROCEDURE GDRetroExplosionShort10Sound__s_getInstance_0__p*(): Object;
BEGIN
    GDRetroExplosionShort10Sound__clinit()
        RETURN GDRetroExplosionShort10Sound__sget_soundInterface()
    RETURN NIL
END GDRetroExplosionShort10Sound__s_getInstance_0__p;
PROCEDURE (this: GDRetroExplosionShort10Sound) m_getDuration_0__p_rI*(): INT32;
BEGIN
        RETURN 0
    RETURN 0
END m_getDuration_0__p_rI;

</xsl:text>
</xsl:template>

<xsl:template name="fragment6">
<xsl:text>(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.gd.resource*)

(*jclass GDTwotone2Sound extends CompositeSound*)
TYPE
  GDTwotone2Sound* = POINTER TO RECORD (CompositeSound)
  END
VAR
  GDTwotone2Sound__sinit: BOOLEAN
  GDTwotone2Sound__sv_soundInterface*: Object
PROCEDURE GDTwotone2Sound__sget_soundInterface*(): Object; BEGIN GDTwotone2Sound__clinit(); RETURN GDTwotone2Sound__sv_soundInterface END GDTwotone2Sound__sget_soundInterface;
PROCEDURE GDTwotone2Sound__sset_soundInterface*(v: Object): Object; BEGIN GDTwotone2Sound__clinit(); GDTwotone2Sound__sv_soundInterface := v; RETURN v END GDTwotone2Sound__sset_soundInterface;
PROCEDURE GDTwotone2Sound__clinit*();
BEGIN
    IF GDTwotone2Sound__sinit THEN RETURN END
    GDTwotone2Sound__sinit := TRUE
    CompositeSound__clinit()
    GDTwotone2Sound__sv_soundInterface := GDTwotone2Sound__new_0__h()
END GDTwotone2Sound__clinit;
PROCEDURE GDTwotone2Sound__initFields*(this: GDTwotone2Sound);
BEGIN
END GDTwotone2Sound__initFields;
PROCEDURE GDTwotone2Sound__init_0__p*(this: GDTwotone2Sound);
BEGIN
        CompositeSound__init_1__hT(this, jr_str("resource:/wav/</xsl:text><xsl:value-of select="$GD_FILE_NAME"/><xsl:text>.wav"))
        GDTwotone2Sound__initFields(this)
END GDTwotone2Sound__init_0__p;
PROCEDURE GDTwotone2Sound__new_0__p*(): Object;
  VAR this: GDTwotone2Sound
BEGIN
    GDTwotone2Sound__clinit()
    NEW(this)
    GDTwotone2Sound__init_0__p(this)
    RETURN this
END GDTwotone2Sound__new_0__p;
PROCEDURE GDTwotone2Sound__s_getInstance_0__p*(): Object;
BEGIN
    GDTwotone2Sound__clinit()
        RETURN GDTwotone2Sound__sget_soundInterface()
    RETURN NIL
END GDTwotone2Sound__s_getInstance_0__p;
PROCEDURE (this: GDTwotone2Sound) m_getDuration_0__p_rI*(): INT32;
BEGIN
        RETURN 0
    RETURN 0
END m_getDuration_0__p_rI;

</xsl:text>
</xsl:template>
</xsl:stylesheet>
