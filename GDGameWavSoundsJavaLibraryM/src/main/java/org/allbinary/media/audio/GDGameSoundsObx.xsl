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
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDGameSounds</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.media.audio*)

(*jclass GDGameSounds extends BaseSoundsFactory*)
TYPE
  GDGameSounds* = POINTER TO RECORD (BaseSoundsFactory)
    f_soundInterfaceArray*: JObjArray
  END
VAR
  GDGameSounds__sinit: BOOLEAN
PROCEDURE GDGameSounds__clinit*();
BEGIN
    IF GDGameSounds__sinit THEN RETURN END
    GDGameSounds__sinit := TRUE
    BaseSoundsFactory__clinit()
END GDGameSounds__clinit;
PROCEDURE GDGameSounds__initFields*(this: GDGameSounds);
BEGIN
    this.f_soundInterfaceArray := jr_newObjArray(0)
END GDGameSounds__initFields;
PROCEDURE GDGameSounds__init_0__p*(this: GDGameSounds);
BEGIN
    BaseSoundsFactory__init_0__h(this)
    GDGameSounds__initFields(this)
END GDGameSounds__init_0__p;
PROCEDURE GDGameSounds__new_0__p*(): Object;
  VAR this: GDGameSounds
BEGIN
    GDGameSounds__clinit()
    NEW(this)
    GDGameSounds__init_0__p(this)
    RETURN this
END GDGameSounds__new_0__p;
PROCEDURE (this: GDGameSounds) m_init_0__p_rV*();
  VAR
    l_index: INT32
    l_list: Object
    l_gd0GameMusicFactory: Object
    l_gd0GameSoundsFactory: Object
    l_gd1GameMusicFactory: Object
    l_gd1GameSoundsFactory: Object
    l_size: INT32
    l_index2: INT32
BEGIN
        l_index := 0
        l_list := BasicArrayListD__new_0__h()
        jm_add_1__hO__cBasicArrayList(l_list, SelectSound__s_getInstance_0__h())
        jm_add_1__hO__cBasicArrayList(l_list, ErrorSound__s_getInstance_0__h())
        l_gd0GameMusicFactory := GD0GameMusicFactory__s_getInstance_0__h()
        jm_addAllList_1__hO__cBasicArrayList(l_list, jgetf_soundList__cGD0GameMusicFactory(l_gd0GameMusicFactory))
        l_gd0GameSoundsFactory := GD0GameSoundsFactory__s_getInstance_0__h()
        jm_addAllList_1__hO__cBasicArrayList(l_list, jgetf_soundList__cGD0GameSoundsFactory(l_gd0GameSoundsFactory))
        l_gd1GameMusicFactory := GD1GameMusicFactory__s_getInstance_0__h()
        jm_addAllList_1__hO__cBasicArrayList(l_list, jgetf_soundList__cGD1GameMusicFactory(l_gd1GameMusicFactory))
        l_gd1GameSoundsFactory := GD1GameSoundsFactory__s_getInstance_0__h()
        jm_addAllList_1__hO__cBasicArrayList(l_list, jgetf_soundList__cGD1GameSoundsFactory(l_gd1GameSoundsFactory))
        l_size := jm_size_0__h__cBasicArrayList(l_list)
        this.f_soundInterfaceArray := jr_newObjArray(l_size)
        l_index2 := 0
        WHILE (l_index2 &lt; l_size) DO
            this.f_soundInterfaceArray.a[l_index2] := jcast_Sound(jm_get_1__hI__cBasicArrayList(l_list, l_index2))
            l_index2 := l_index2 + 1
        END
END m_init_0__p_rV;
PROCEDURE (this: GDGameSounds) m_getSoundInterfaceArray_0__p_rAO*(): JObjArray;
BEGIN
        RETURN this.f_soundInterfaceArray
    RETURN NIL
END m_getSoundInterfaceArray_0__p_rAO;

</xsl:text>
</xsl:template>
</xsl:stylesheet>
