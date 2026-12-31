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
  GDGameSounds* = POINTER TO GDGameSoundsDesc;
  GDGameSoundsDesc* = RECORD (BaseSoundsFactoryDesc)
    f90soundInterfaceArray*: JObjArray;
  END;
VAR
  GDGameSounds9090sinit: BOOLEAN;
PROCEDURE GDGameSounds9090clinit*();
BEGIN
    IF GDGameSounds9090sinit THEN RETURN END;
    GDGameSounds9090sinit := TRUE;
    BaseSoundsFactory9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GDGameSounds9090clinit;
PROCEDURE GDGameSounds9090initFields*(this: GDGameSounds);
BEGIN
    this.f90soundInterfaceArray := jr90newObjArray(0);
    IF jr90exc # NIL THEN RETURN END;
END GDGameSounds9090initFields;
PROCEDURE GDGameSounds9090init9009090p*(this: GDGameSounds);
BEGIN
    BaseSoundsFactory9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDGameSounds9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
END GDGameSounds9090init9009090p;
PROCEDURE GDGameSounds9090new9009090p*(): Object;
  VAR this: GDGameSounds;
BEGIN
    GDGameSounds9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDGameSounds9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDGameSounds9090new9009090p;
PROCEDURE (VAR this: GDGameSoundsDesc) m90init9009090p90rV*();
  VAR
    l90index: INTEGER;
    l90list: Object;
    l90gd0GameMusicFactory: Object;
    l90gd0GameSoundsFactory: Object;
    l90gd1GameMusicFactory: Object;
    l90gd1GameSoundsFactory: Object;
    l90size: INTEGER;
    l90index2: INTEGER;
BEGIN
        l90index := 0;
        l90list := BasicArrayListD9090new9009090h();
        IF jr90exc # NIL THEN RETURN END;
        jm90add9019090hO9090cBasicArrayList(l90list, SelectSound9090s90getInstance9009090h());
        IF jr90exc # NIL THEN RETURN END;
        jm90add9019090hO9090cBasicArrayList(l90list, ErrorSound9090s90getInstance9009090h());
        IF jr90exc # NIL THEN RETURN END;
        l90gd0GameMusicFactory := GD0GameMusicFactory9090s90getInstance9009090h();
        IF jr90exc # NIL THEN RETURN END;
        jm90addAllList9019090hO9090cBasicArrayList(l90list, jgetf90soundList9090cGD0GameMusicFactory(l90gd0GameMusicFactory));
        IF jr90exc # NIL THEN RETURN END;
        l90gd0GameSoundsFactory := GD0GameSoundsFactory9090s90getInstance9009090h();
        IF jr90exc # NIL THEN RETURN END;
        jm90addAllList9019090hO9090cBasicArrayList(l90list, jgetf90soundList9090cGD0GameSoundsFactory(l90gd0GameSoundsFactory));
        IF jr90exc # NIL THEN RETURN END;
        l90gd1GameMusicFactory := GD1GameMusicFactory9090s90getInstance9009090h();
        IF jr90exc # NIL THEN RETURN END;
        jm90addAllList9019090hO9090cBasicArrayList(l90list, jgetf90soundList9090cGD1GameMusicFactory(l90gd1GameMusicFactory));
        IF jr90exc # NIL THEN RETURN END;
        l90gd1GameSoundsFactory := GD1GameSoundsFactory9090s90getInstance9009090h();
        IF jr90exc # NIL THEN RETURN END;
        jm90addAllList9019090hO9090cBasicArrayList(l90list, jgetf90soundList9090cGD1GameSoundsFactory(l90gd1GameSoundsFactory));
        IF jr90exc # NIL THEN RETURN END;
        l90size := jm90size9009090h9090cBasicArrayList(l90list);
        IF jr90exc # NIL THEN RETURN END;
        this.f90soundInterfaceArray := jr90newObjArray(l90size);
        IF jr90exc # NIL THEN RETURN END;
        l90index2 := 0;
        WHILE (l90index2 &lt; l90size) DO
            IF jr90exc # NIL THEN RETURN END;
            this.f90soundInterfaceArray.a[l90index2] := jcast90Sound(jm90get9019090hI9090cBasicArrayList(l90list, l90index2));
            IF jr90exc # NIL THEN RETURN END;
            l90index2 := l90index2 + 1;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90init9009090p90rV;
PROCEDURE (VAR this: GDGameSoundsDesc) m90getSoundInterfaceArray9009090p90rAO*(): JObjArray;
BEGIN
        RETURN this.f90soundInterfaceArray;
    RETURN NIL;
END m90getSoundInterfaceArray9009090p90rAO;

</xsl:text>
</xsl:template>
</xsl:stylesheet>
