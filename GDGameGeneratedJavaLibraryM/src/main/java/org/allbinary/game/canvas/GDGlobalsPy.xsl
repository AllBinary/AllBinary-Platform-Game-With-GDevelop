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
<xsl:variable name="node17091" select="number(substring(generate-id($events[1]),2)) - 65536"/>
<xsl:variable name="node17114" select="number(substring(generate-id($events[2]),2)) - 65536"/>
<xsl:variable name="node17119" select="number(substring(generate-id($conditions[1]),2)) - 65536"/>
<xsl:variable name="node17130" select="number(substring(generate-id($actions[1]),2)) - 65536"/>
<xsl:variable name="node17144" select="number(substring(generate-id($actions[2]),2)) - 65536"/>
<xsl:variable name="node17158" select="number(substring(generate-id($actions[3]),2)) - 65536"/>
<xsl:variable name="node17176" select="number(substring(generate-id($actions[4]),2)) - 65536"/>
<xsl:variable name="node17194" select="number(substring(generate-id($actions[5]),2)) - 65536"/>
<xsl:variable name="node17212" select="number(substring(generate-id($actions[6]),2)) - 65536"/>
<xsl:variable name="node17230" select="number(substring(generate-id($actions[7]),2)) - 65536"/>
<xsl:variable name="node17248" select="number(substring(generate-id($actions[8]),2)) - 65536"/>
<xsl:variable name="node17266" select="number(substring(generate-id($actions[9]),2)) - 65536"/>
<xsl:variable name="node17284" select="number(substring(generate-id($actions[10]),2)) - 65536"/>
<xsl:variable name="node17302" select="number(substring(generate-id($actions[11]),2)) - 65536"/>
<xsl:variable name="node17320" select="number(substring(generate-id($actions[12]),2)) - 65536"/>
<xsl:variable name="node17338" select="number(substring(generate-id($actions[13]),2)) - 65536"/>
<xsl:variable name="node17356" select="number(substring(generate-id($events[3]),2)) - 65536"/>
<xsl:variable name="node17386" select="number(substring(generate-id($events[4]),2)) - 65536"/>
<xsl:variable name="node17416" select="number(substring(generate-id($events[5]),2)) - 65536"/>
<xsl:variable name="node17421" select="number(substring(generate-id($actions[14]),2)) - 65536"/>
<xsl:variable name="node17439" select="number(substring(generate-id($actions[15]),2)) - 65536"/>
<xsl:variable name="node17461" select="number(substring(generate-id($events[6]),2)) - 65536"/>
<xsl:variable name="node17466" select="number(substring(generate-id($actions[16]),2)) - 65536"/>
<xsl:variable name="node17484" select="number(substring(generate-id($actions[17]),2)) - 65536"/>
<xsl:variable name="node17506" select="number(substring(generate-id($events[7]),2)) - 65536"/>
<xsl:variable name="node17511" select="number(substring(generate-id($actions[18]),2)) - 65536"/>
<xsl:variable name="node17529" select="number(substring(generate-id($actions[19]),2)) - 65536"/>
<xsl:variable name="node17551" select="number(substring(generate-id($events[8]),2)) - 65536"/>
<xsl:variable name="node17556" select="number(substring(generate-id($actions[20]),2)) - 65536"/>
<xsl:variable name="node17574" select="number(substring(generate-id($actions[21]),2)) - 65536"/>
<xsl:variable name="node17596" select="number(substring(generate-id($events[9]),2)) - 65536"/>
<xsl:variable name="node17626" select="number(substring(generate-id($events[10]),2)) - 65536"/>
<xsl:variable name="node17765" select="number(substring(generate-id($events[14]),2)) - 65536"/>
<xsl:variable name="node17836" select="number(substring(generate-id($conditions[3]),2)) - 65536"/>
<xsl:variable name="node18005" select="number(substring(generate-id($actions[34]),2)) - 65536"/>
<xsl:variable name="node18101" select="number(substring(generate-id($conditions[4]),2)) - 65536"/>
<xsl:variable name="node18161" select="number(substring(generate-id($conditions[5]),2)) - 65536"/>
<xsl:variable name="node18179" select="number(substring(generate-id($actions[38]),2)) - 65536"/>
<xsl:variable name="node18275" select="number(substring(generate-id($actions[43]),2)) - 65536"/>
<xsl:variable name="node18293" select="number(substring(generate-id($actions[44]),2)) - 65536"/>
<xsl:variable name="node18556" select="number(substring(generate-id($events[27]),2)) - 65536"/>
<xsl:variable name="node18745" select="number(substring(generate-id($events[30]),2)) - 65536"/>
<xsl:variable name="node18820" select="number(substring(generate-id($events[32]),2)) - 65536"/>
<xsl:variable name="node18830" select="number(substring(generate-id($conditions[16]),2)) - 65536"/>
<xsl:variable name="node19447" select="number(substring(generate-id($actions[77]),2)) - 65536"/>
<xsl:variable name="node19507" select="number(substring(generate-id($events[46]),2)) - 65536"/>
<xsl:variable name="node19531" select="number(substring(generate-id($events[47]),2)) - 65536"/>
<xsl:variable name="node19536" select="number(substring(generate-id($conditions[27]),2)) - 65536"/>
<xsl:variable name="node19603" select="number(substring(generate-id($conditions[29]),2)) - 65536"/>
<xsl:variable name="node19710" select="number(substring(generate-id($actions[84]),2)) - 65536"/>
<xsl:variable name="node19766" select="number(substring(generate-id($conditions[32]),2)) - 65536"/>
<xsl:variable name="node19780" select="number(substring(generate-id($events[54]),2)) - 65536"/>
<xsl:variable name="node19865" select="number(substring(generate-id($actions[86]),2)) - 65536"/>
<xsl:variable name="node20113" select="number(substring(generate-id($events[61]),2)) - 65536"/>
<xsl:variable name="node20214" select="number(substring(generate-id($conditions[40]),2)) - 65536"/>
<xsl:variable name="node20310" select="number(substring(generate-id($events[64]),2)) - 65536"/>
<xsl:variable name="node20403" select="number(substring(generate-id($conditions[42]),2)) - 65536"/>
<xsl:variable name="node20577" select="number(substring(generate-id($events[70]),2)) - 65536"/>
<xsl:variable name="node20683" select="number(substring(generate-id($events[73]),2)) - 65536"/>
<xsl:variable name="node20869" select="number(substring(generate-id($events[76]),2)) - 65536"/>
<xsl:variable name="node20955" select="number(substring(generate-id($actions[121]),2)) - 65536"/>
<xsl:variable name="node21053" select="number(substring(generate-id($conditions[51]),2)) - 65536"/>
<xsl:variable name="node21119" select="number(substring(generate-id($actions[124]),2)) - 65536"/>
<xsl:template match="/"><xsl:choose>
<xsl:when test="true()"><xsl:call-template name="fragment0"/><xsl:call-template name="fragment1"/><xsl:call-template name="fragment2"/><xsl:call-template name="fragment3"/><xsl:call-template name="fragment4"/><xsl:call-template name="fragment5"/><xsl:call-template name="fragment6"/><xsl:call-template name="fragment7"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDGlobals</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>#game
# Generated Code Do Not Modify
# package org.allbinary.game.canvas

from __future__ import annotations

from java.lang.JavaRuntimeStatic import java_new_inner
from java.lang.JavaRuntimeStatic import java_inherited_overloads
from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round
from java.lang.JavaRuntimeStatic import lazy_static
from org.allbinary.layer.event.LayerManagerEventListener import LayerManagerEventListener
from org.allbinary.game.canvas.GDGlobals import GDGlobals


#GameGlobals name=</xsl:text><xsl:value-of select="/game/properties/name"/><xsl:text>
@java_inherited_overloads
class GDGameGlobals(GDGlobals):
    instance: GDGameGlobals = None
    def _java_defaults(self):
        vars(self).setdefault("logUtil", None)
        vars(self).setdefault("stringUtil", None)
        vars(self).setdefault("basicColorUtil", None)
        vars(self).setdefault("smallBasicColorCacheFactory", None)
        vars(self).setdefault("gameLayerStrings", None)
        vars(self).setdefault("highScoresHelper", None)
        vars(self).setdefault("NODE_106", 0)
        vars(self).setdefault("NODE_7074", 0)
        vars(self).setdefault("NODE_</xsl:text><xsl:value-of select="$node17091"/><xsl:text>", 0)
        vars(self).setdefault("NODE_</xsl:text><xsl:value-of select="$node17114"/><xsl:text>", 0)
        vars(self).setdefault("NODE_</xsl:text><xsl:value-of select="$node17119"/><xsl:text>", 0)
        vars(self).setdefault("NODE_</xsl:text><xsl:value-of select="$node17130"/><xsl:text>", 0)
        vars(self).setdefault("PARAM_NODE_17138", 0)
        vars(self).setdefault("PARAM_NODE_17140", 0)
        vars(self).setdefault("NODE_</xsl:text><xsl:value-of select="$node17144"/><xsl:text>", 0)
        vars(self).setdefault("PARAM_NODE_17152", 0)
        vars(self).setdefault("PARAM_NODE_17154", 0)
        vars(self).setdefault("NODE_</xsl:text><xsl:value-of select="$node17158"/><xsl:text>", 0)
        vars(self).setdefault("PARAM_NODE_17166", 0)
        vars(self).setdefault("PARAM_NODE_17169", 0)
        vars(self).setdefault("PARAM_NODE_17172", 0)
        vars(self).setdefault("NODE_</xsl:text><xsl:value-of select="$node17176"/><xsl:text>", 0)
        vars(self).setdefault("PARAM_NODE_17184", 0)
        vars(self).setdefault("PARAM_NODE_17187", 0)
        vars(self).setdefault("PARAM_NODE_17190", 0)
        vars(self).setdefault("NODE_</xsl:text><xsl:value-of select="$node17194"/><xsl:text>", 0)
        vars(self).setdefault("PARAM_NODE_17202", 0)
        vars(self).setdefault("PARAM_NODE_17205", 0)
        vars(self).setdefault("PARAM_NODE_17208", 0)
        vars(self).setdefault("NODE_</xsl:text><xsl:value-of select="$node17212"/><xsl:text>", 0)
        vars(self).setdefault("PARAM_NODE_17220", 0)
        vars(self).setdefault("PARAM_NODE_17223", 0)
        vars(self).setdefault("PARAM_NODE_17226", 0)
        vars(self).setdefault("NODE_</xsl:text><xsl:value-of select="$node17230"/><xsl:text>", 0)
        vars(self).setdefault("PARAM_NODE_17238", 0)
        vars(self).setdefault("PARAM_NODE_17241", 0)
        vars(self).setdefault("PARAM_NODE_17244", 0)
        vars(self).setdefault("NODE_</xsl:text><xsl:value-of select="$node17248"/><xsl:text>", 0)
        vars(self).setdefault("PARAM_NODE_17256", 0)
        vars(self).setdefault("PARAM_NODE_17259", 0)
        vars(self).setdefault("PARAM_NODE_17262", 0)
        vars(self).setdefault("NODE_</xsl:text><xsl:value-of select="$node17266"/><xsl:text>", 0)
        vars(self).setdefault("PARAM_NODE_17274", 0)
        vars(self).setdefault("PARAM_NODE_17277", 0)
        vars(self).setdefault("PARAM_NODE_17280", 0)
        vars(self).setdefault("NODE_</xsl:text><xsl:value-of select="$node17284"/><xsl:text>", 0)
        vars(self).setdefault("PARAM_NODE_17292", 0)
        vars(self).setdefault("PARAM_NODE_17295", 0)
        vars(self).setdefault("PARAM_NODE_17298", 0)
        vars(self).setdefault("NODE_</xsl:text><xsl:value-of select="$node17302"/><xsl:text>", 0)
        vars(self).setdefault("PARAM_NODE_17310", 0)
        vars(self).setdefault("PARAM_NODE_17313", 0)
        vars(self).setdefault("PARAM_NODE_17316", 0)
        vars(self).setdefault("NODE_</xsl:text><xsl:value-of select="$node17320"/><xsl:text>", 0)
        vars(self).setdefault("PARAM_NODE_17328", 0)
        vars(self).setdefault("PARAM_NODE_17331", 0)
        vars(self).setdefault("PARAM_NODE_17334", 0)
        vars(self).setdefault("NODE_</xsl:text><xsl:value-of select="$node17338"/><xsl:text>", 0)
        vars(self).setdefault("PARAM_NODE_17346", 0)
        vars(self).setdefault("PARAM_NODE_17349", 0)
        vars(self).setdefault("PARAM_NODE_17352", 0)
        vars(self).setdefault("NODE_</xsl:text><xsl:value-of select="$node17356"/><xsl:text>", 0)
        vars(self).setdefault("NODE_</xsl:text><xsl:value-of select="$node17386"/><xsl:text>", 0)
        vars(self).setdefault("NODE_</xsl:text><xsl:value-of select="$node17416"/><xsl:text>", 0)
        vars(self).setdefault("NODE_</xsl:text><xsl:value-of select="$node17421"/><xsl:text>", 0)
        vars(self).setdefault("PARAM_NODE_17429", 0)
        vars(self).setdefault("PARAM_NODE_17432", 0)
        vars(self).setdefault("PARAM_NODE_17435", 0)
        vars(self).setdefault("NODE_</xsl:text><xsl:value-of select="$node17439"/><xsl:text>", 0)
        vars(self).setdefault("PARAM_NODE_17447", 0)
        vars(self).setdefault("PARAM_NODE_17450", 0)
        vars(self).setdefault("PARAM_NODE_17453", 0)
        vars(self).setdefault("NODE_</xsl:text><xsl:value-of select="$node17461"/><xsl:text>", 0)
        vars(self).setdefault("NODE_</xsl:text><xsl:value-of select="$node17466"/><xsl:text>", 0)
        vars(self).setdefault("PARAM_NODE_17474", 0)
        vars(self).setdefault("PARAM_NODE_17477", 0)
        vars(self).setdefault("PARAM_NODE_17480", 0)
        vars(self).setdefault("NODE_</xsl:text><xsl:value-of select="$node17484"/><xsl:text>", 0)
        vars(self).setdefault("PARAM_NODE_17492", 0)
        vars(self).setdefault("PARAM_NODE_17495", 0)
        vars(self).setdefault("PARAM_NODE_17498", 0)
        vars(self).setdefault("NODE_</xsl:text><xsl:value-of select="$node17506"/><xsl:text>", 0)
        vars(self).setdefault("NODE_</xsl:text><xsl:value-of select="$node17511"/><xsl:text>", 0)
        vars(self).setdefault("PARAM_NODE_17519", 0)
        vars(self).setdefault("PARAM_NODE_17522", 0)
        vars(self).setdefault("PARAM_NODE_17525", 0)
        vars(self).setdefault("NODE_</xsl:text><xsl:value-of select="$node17529"/><xsl:text>", 0)
        vars(self).setdefault("PARAM_NODE_17537", 0)
        vars(self).setdefault("PARAM_NODE_17540", 0)
        vars(self).setdefault("PARAM_NODE_17543", 0)
        vars(self).setdefault("NODE_</xsl:text><xsl:value-of select="$node17551"/><xsl:text>", 0)
        vars(self).setdefault("NODE_</xsl:text><xsl:value-of select="$node17556"/><xsl:text>", 0)
        vars(self).setdefault("PARAM_NODE_17564", 0)
        vars(self).setdefault("PARAM_NODE_17567", 0)
        vars(self).setdefault("PARAM_NODE_17570", 0)
        vars(self).setdefault("NODE_</xsl:text><xsl:value-of select="$node17574"/><xsl:text>", 0)
        vars(self).setdefault("PARAM_NODE_17582", 0)
        vars(self).setdefault("PARAM_NODE_17585", 0)
        vars(self).setdefault("PARAM_NODE_17588", 0)
        vars(self).setdefault("NODE_</xsl:text><xsl:value-of select="$node17596"/><xsl:text>", 0)
        vars(self).setdefault("NODE_</xsl:text><xsl:value-of select="$node17626"/><xsl:text>", 0)
        vars(self).setdefault("NODE_17634", 0)
        vars(self).setdefault("PARAM_NODE_17642", 0)
        vars(self).setdefault("PARAM_NODE_17644", 0)
        vars(self).setdefault("PARAM_NODE_17647", 0)
        vars(self).setdefault("PARAM_NODE_17650", 0)
        vars(self).setdefault("PARAM_NODE_17653", 0)
        vars(self).setdefault("NODE_17658", 0)
        vars(self).setdefault("NODE_17688", 0)
        vars(self).setdefault("NODE_17699", 0)
        vars(self).setdefault("PARAM_NODE_17707", 0)
        vars(self).setdefault("PARAM_NODE_17709", 0)
        vars(self).setdefault("PARAM_NODE_17712", 0)
        vars(self).setdefault("PARAM_NODE_17715", 0)
        vars(self).setdefault("PARAM_NODE_17718", 0)
        vars(self).setdefault("NODE_17722", 0)
        vars(self).setdefault("NODE_17727", 0)
        vars(self).setdefault("PARAM_NODE_17735", 0)
        vars(self).setdefault("PARAM_NODE_17738", 0)
        vars(self).setdefault("PARAM_NODE_17741", 0)
        vars(self).setdefault("PARAM_NODE_17744", 0)
        vars(self).setdefault("NODE_17748", 0)
        vars(self).setdefault("PARAM_NODE_17756", 0)
        vars(self).setdefault("PARAM_NODE_17759", 0)
        vars(self).setdefault("PARAM_NODE_17762", 0)
        vars(self).setdefault("PARAM_NODE_</xsl:text><xsl:value-of select="$node17765"/><xsl:text>", 0)
        vars(self).setdefault("NODE_17773", 0)
        vars(self).setdefault("NODE_17778", 0)
        vars(self).setdefault("PARAM_NODE_17786", 0)
        vars(self).setdefault("PARAM_NODE_17789", 0)
        vars(self).setdefault("PARAM_NODE_17792", 0)
        vars(self).setdefault("NODE_17801", 0)
        vars(self).setdefault("NODE_17831", 0)
        vars(self).setdefault("NODE_</xsl:text><xsl:value-of select="$node17836"/><xsl:text>", 0)
        vars(self).setdefault("PARAM_NODE_17844", 0)
        vars(self).setdefault("PARAM_NODE_17846", 0)
        vars(self).setdefault("PARAM_NODE_17849", 0)
        vars(self).setdefault("PARAM_NODE_17852", 0)
        vars(self).setdefault("PARAM_NODE_17855", 0)
        vars(self).setdefault("NODE_17859", 0)
        vars(self).setdefault("NODE_17864", 0)
        vars(self).setdefault("PARAM_NODE_17872", 0)
        vars(self).setdefault("PARAM_NODE_17875", 0)
        vars(self).setdefault("PARAM_NODE_17878", 0)
        vars(self).setdefault("PARAM_NODE_17881", 0)
        vars(self).setdefault("NODE_17885", 0)
        vars(self).setdefault("PARAM_NODE_17893", 0)
        vars(self).setdefault("PARAM_NODE_17896", 0)
        vars(self).setdefault("PARAM_NODE_17899", 0)
        vars(self).setdefault("PARAM_NODE_17902", 0)
        vars(self).setdefault("NODE_17910", 0)
        vars(self).setdefault("NODE_17915", 0)
        vars(self).setdefault("PARAM_NODE_17923", 0)
        vars(self).setdefault("PARAM_NODE_17926", 0)
        vars(self).setdefault("PARAM_NODE_17929", 0)
        vars(self).setdefault("NODE_17933", 0)
        vars(self).setdefault("PARAM_NODE_17941", 0)
        vars(self).setdefault("PARAM_NODE_17944", 0)
        vars(self).setdefault("PARAM_NODE_17947", 0)
        vars(self).setdefault("NODE_17956", 0)
        vars(self).setdefault("NODE_17961", 0)
        vars(self).setdefault("NODE_17979", 0)
        vars(self).setdefault("NODE_17981", 0)
        vars(self).setdefault("NODE_</xsl:text><xsl:value-of select="$node18005"/><xsl:text>", 0)
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>        vars(self).setdefault("PARAM_NODE_18013", 0)
        vars(self).setdefault("PARAM_NODE_18015", 0)
        vars(self).setdefault("PARAM_NODE_18018", 0)
        vars(self).setdefault("PARAM_NODE_18021", 0)
        vars(self).setdefault("PARAM_NODE_18024", 0)
        vars(self).setdefault("NODE_18027", 0)
        vars(self).setdefault("PARAM_NODE_18035", 0)
        vars(self).setdefault("PARAM_NODE_18038", 0)
        vars(self).setdefault("PARAM_NODE_18041", 0)
        vars(self).setdefault("NODE_18045", 0)
        vars(self).setdefault("PARAM_NODE_18053", 0)
        vars(self).setdefault("PARAM_NODE_18055", 0)
        vars(self).setdefault("PARAM_NODE_18058", 0)
        vars(self).setdefault("PARAM_NODE_18061", 0)
        vars(self).setdefault("PARAM_NODE_18064", 0)
        vars(self).setdefault("NODE_18067", 0)
        vars(self).setdefault("PARAM_NODE_18075", 0)
        vars(self).setdefault("PARAM_NODE_18078", 0)
        vars(self).setdefault("PARAM_NODE_18081", 0)
        vars(self).setdefault("NODE_18085", 0)
        vars(self).setdefault("PARAM_NODE_18093", 0)
        vars(self).setdefault("PARAM_NODE_18095", 0)
        vars(self).setdefault("PARAM_NODE_18098", 0)
        vars(self).setdefault("PARAM_NODE_</xsl:text><xsl:value-of select="$node18101"/><xsl:text>", 0)
        vars(self).setdefault("PARAM_NODE_18104", 0)
        vars(self).setdefault("NODE_18107", 0)
        vars(self).setdefault("PARAM_NODE_18115", 0)
        vars(self).setdefault("PARAM_NODE_18118", 0)
        vars(self).setdefault("PARAM_NODE_18121", 0)
        vars(self).setdefault("NODE_18127", 0)
        vars(self).setdefault("NODE_18132", 0)
        vars(self).setdefault("PARAM_NODE_18140", 0)
        vars(self).setdefault("PARAM_NODE_18143", 0)
        vars(self).setdefault("PARAM_NODE_18146", 0)
        vars(self).setdefault("NODE_18150", 0)
        vars(self).setdefault("PARAM_NODE_18158", 0)
        vars(self).setdefault("PARAM_NODE_</xsl:text><xsl:value-of select="$node18161"/><xsl:text>", 0)
        vars(self).setdefault("PARAM_NODE_18164", 0)
        vars(self).setdefault("NODE_18168", 0)
        vars(self).setdefault("PARAM_NODE_18176", 0)
        vars(self).setdefault("PARAM_NODE_</xsl:text><xsl:value-of select="$node18179"/><xsl:text>", 0)
        vars(self).setdefault("PARAM_NODE_18182", 0)
        vars(self).setdefault("NODE_18188", 0)
        vars(self).setdefault("NODE_18211", 0)
        vars(self).setdefault("NODE_18241", 0)
        vars(self).setdefault("NODE_18246", 0)
        vars(self).setdefault("NODE_18264", 0)
        vars(self).setdefault("PARAM_NODE_18272", 0)
        vars(self).setdefault("PARAM_NODE_</xsl:text><xsl:value-of select="$node18275"/><xsl:text>", 0)
        vars(self).setdefault("PARAM_NODE_18278", 0)
        vars(self).setdefault("NODE_18282", 0)
        vars(self).setdefault("PARAM_NODE_18290", 0)
        vars(self).setdefault("PARAM_NODE_</xsl:text><xsl:value-of select="$node18293"/><xsl:text>", 0)
        vars(self).setdefault("PARAM_NODE_18296", 0)
        vars(self).setdefault("NODE_18301", 0)
        vars(self).setdefault("NODE_18306", 0)
        vars(self).setdefault("NODE_18324", 0)
        vars(self).setdefault("PARAM_NODE_18332", 0)
        vars(self).setdefault("PARAM_NODE_18334", 0)
        vars(self).setdefault("NODE_18338", 0)
        vars(self).setdefault("PARAM_NODE_18346", 0)
        vars(self).setdefault("NODE_18350", 0)
        vars(self).setdefault("PARAM_NODE_18358", 0)
        vars(self).setdefault("NODE_18362", 0)
        vars(self).setdefault("PARAM_NODE_18370", 0)
        vars(self).setdefault("NODE_18375", 0)
        vars(self).setdefault("NODE_18380", 0)
        vars(self).setdefault("NODE_18397", 0)
        vars(self).setdefault("NODE_18402", 0)
        vars(self).setdefault("PARAM_NODE_18410", 0)
        vars(self).setdefault("PARAM_NODE_18413", 0)
        vars(self).setdefault("PARAM_NODE_18416", 0)
        vars(self).setdefault("NODE_18420", 0)
        vars(self).setdefault("PARAM_NODE_18428", 0)
        vars(self).setdefault("PARAM_NODE_18431", 0)
        vars(self).setdefault("PARAM_NODE_18434", 0)
        vars(self).setdefault("NODE_18438", 0)
        vars(self).setdefault("PARAM_NODE_18446", 0)
        vars(self).setdefault("PARAM_NODE_18449", 0)
        vars(self).setdefault("PARAM_NODE_18452", 0)
        vars(self).setdefault("NODE_18456", 0)
        vars(self).setdefault("NODE_18461", 0)
        vars(self).setdefault("NODE_18463", 0)
        vars(self).setdefault("NODE_18481", 0)
        vars(self).setdefault("NODE_18506", 0)
        vars(self).setdefault("PARAM_NODE_18514", 0)
        vars(self).setdefault("PARAM_NODE_18516", 0)
        vars(self).setdefault("PARAM_NODE_18519", 0)
        vars(self).setdefault("PARAM_NODE_18522", 0)
        vars(self).setdefault("PARAM_NODE_18525", 0)
        vars(self).setdefault("NODE_18528", 0)
        vars(self).setdefault("PARAM_NODE_18536", 0)
        vars(self).setdefault("PARAM_NODE_18539", 0)
        vars(self).setdefault("PARAM_NODE_18542", 0)
        vars(self).setdefault("NODE_18551", 0)
        vars(self).setdefault("NODE_</xsl:text><xsl:value-of select="$node18556"/><xsl:text>", 0)
        vars(self).setdefault("PARAM_NODE_18564", 0)
        vars(self).setdefault("PARAM_NODE_18567", 0)
        vars(self).setdefault("PARAM_NODE_18570", 0)
        vars(self).setdefault("NODE_18574", 0)
        vars(self).setdefault("PARAM_NODE_18582", 0)
        vars(self).setdefault("PARAM_NODE_18585", 0)
        vars(self).setdefault("PARAM_NODE_18588", 0)
        vars(self).setdefault("NODE_18592", 0)
        vars(self).setdefault("PARAM_NODE_18600", 0)
        vars(self).setdefault("PARAM_NODE_18603", 0)
        vars(self).setdefault("PARAM_NODE_18606", 0)
        vars(self).setdefault("NODE_18610", 0)
        vars(self).setdefault("NODE_18615", 0)
        vars(self).setdefault("NODE_18617", 0)
        vars(self).setdefault("NODE_18635", 0)
        vars(self).setdefault("NODE_18660", 0)
        vars(self).setdefault("PARAM_NODE_18668", 0)
        vars(self).setdefault("PARAM_NODE_18670", 0)
        vars(self).setdefault("PARAM_NODE_18673", 0)
        vars(self).setdefault("PARAM_NODE_18676", 0)
        vars(self).setdefault("PARAM_NODE_18679", 0)
        vars(self).setdefault("NODE_18682", 0)
        vars(self).setdefault("PARAM_NODE_18690", 0)
        vars(self).setdefault("PARAM_NODE_18693", 0)
        vars(self).setdefault("PARAM_NODE_18696", 0)
        vars(self).setdefault("NODE_18701", 0)
        vars(self).setdefault("NODE_18711", 0)
        vars(self).setdefault("NODE_18716", 0)
        vars(self).setdefault("PARAM_NODE_18724", 0)
        vars(self).setdefault("PARAM_NODE_18727", 0)
        vars(self).setdefault("PARAM_NODE_18730", 0)
        vars(self).setdefault("NODE_18734", 0)
        vars(self).setdefault("PARAM_NODE_18742", 0)
        vars(self).setdefault("PARAM_NODE_</xsl:text><xsl:value-of select="$node18745"/><xsl:text>", 0)
        vars(self).setdefault("PARAM_NODE_18748", 0)
        vars(self).setdefault("NODE_18752", 0)
        vars(self).setdefault("PARAM_NODE_18760", 0)
        vars(self).setdefault("PARAM_NODE_18763", 0)
        vars(self).setdefault("PARAM_NODE_18766", 0)
        vars(self).setdefault("NODE_18770", 0)
        vars(self).setdefault("NODE_18775", 0)
        vars(self).setdefault("NODE_18777", 0)
        vars(self).setdefault("NODE_18795", 0)
        vars(self).setdefault("NODE_</xsl:text><xsl:value-of select="$node18820"/><xsl:text>", 0)
        vars(self).setdefault("PARAM_NODE_18828", 0)
        vars(self).setdefault("PARAM_NODE_</xsl:text><xsl:value-of select="$node18830"/><xsl:text>", 0)
        vars(self).setdefault("PARAM_NODE_18833", 0)
        vars(self).setdefault("PARAM_NODE_18836", 0)
        vars(self).setdefault("PARAM_NODE_18839", 0)
        vars(self).setdefault("NODE_18842", 0)
        vars(self).setdefault("PARAM_NODE_18850", 0)
        vars(self).setdefault("PARAM_NODE_18853", 0)
        vars(self).setdefault("PARAM_NODE_18856", 0)
        vars(self).setdefault("NODE_18860", 0)
        vars(self).setdefault("PARAM_NODE_18868", 0)
        vars(self).setdefault("PARAM_NODE_18870", 0)
        vars(self).setdefault("PARAM_NODE_18873", 0)
        vars(self).setdefault("PARAM_NODE_18876", 0)
        vars(self).setdefault("PARAM_NODE_18879", 0)
        vars(self).setdefault("PARAM_NODE_18882", 0)
        vars(self).setdefault("NODE_18890", 0)
        vars(self).setdefault("NODE_18895", 0)
        vars(self).setdefault("PARAM_NODE_18903", 0)
        vars(self).setdefault("PARAM_NODE_18905", 0)
        vars(self).setdefault("NODE_18909", 0)
        vars(self).setdefault("PARAM_NODE_18917", 0)
        vars(self).setdefault("PARAM_NODE_18919", 0)
        vars(self).setdefault("PARAM_NODE_18922", 0)
        vars(self).setdefault("PARAM_NODE_18925", 0)
        vars(self).setdefault("PARAM_NODE_18928", 0)
        vars(self).setdefault("PARAM_NODE_18931", 0)
        vars(self).setdefault("NODE_18935", 0)
        vars(self).setdefault("NODE_18965", 0)
        vars(self).setdefault("NODE_18970", 0)
        vars(self).setdefault("NODE_18975", 0)
        vars(self).setdefault("NODE_18993", 0)
        vars(self).setdefault("PARAM_NODE_19001", 0)
        vars(self).setdefault("PARAM_NODE_19004", 0)
        vars(self).setdefault("PARAM_NODE_19007", 0)
        vars(self).setdefault("NODE_19011", 0)
        vars(self).setdefault("PARAM_NODE_19019", 0)
        vars(self).setdefault("PARAM_NODE_19022", 0)
        vars(self).setdefault("PARAM_NODE_19025", 0)
        vars(self).setdefault("NODE_19029", 0)
        vars(self).setdefault("NODE_19034", 0)
        vars(self).setdefault("NODE_19052", 0)
        vars(self).setdefault("PARAM_NODE_19060", 0)
        vars(self).setdefault("PARAM_NODE_19063", 0)
        vars(self).setdefault("PARAM_NODE_19066", 0)
        vars(self).setdefault("NODE_19072", 0)
        vars(self).setdefault("NODE_19077", 0)
        vars(self).setdefault("NODE_19095", 0)
        vars(self).setdefault("PARAM_NODE_19103", 0)
        vars(self).setdefault("PARAM_NODE_19106", 0)
        vars(self).setdefault("PARAM_NODE_19109", 0)
        vars(self).setdefault("NODE_19113", 0)
        vars(self).setdefault("PARAM_NODE_19121", 0)
        vars(self).setdefault("PARAM_NODE_19124", 0)
        vars(self).setdefault("PARAM_NODE_19127", 0)
        vars(self).setdefault("NODE_19136", 0)
        vars(self).setdefault("NODE_19166", 0)
        vars(self).setdefault("NODE_19171", 0)
        vars(self).setdefault("NODE_19190", 0)
        vars(self).setdefault("PARAM_NODE_19198", 0)
        vars(self).setdefault("PARAM_NODE_19201", 0)
        vars(self).setdefault("NODE_19206", 0)
        vars(self).setdefault("NODE_19236", 0)
        vars(self).setdefault("NODE_19241", 0)
        vars(self).setdefault("NODE_19259", 0)
        vars(self).setdefault("PARAM_NODE_19267", 0)
        vars(self).setdefault("PARAM_NODE_19270", 0)
        vars(self).setdefault("PARAM_NODE_19273", 0)
</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>        vars(self).setdefault("NODE_19277", 0)
        vars(self).setdefault("PARAM_NODE_19285", 0)
        vars(self).setdefault("PARAM_NODE_19288", 0)
        vars(self).setdefault("PARAM_NODE_19291", 0)
        vars(self).setdefault("NODE_19296", 0)
        vars(self).setdefault("NODE_19301", 0)
        vars(self).setdefault("NODE_19319", 0)
        vars(self).setdefault("PARAM_NODE_19327", 0)
        vars(self).setdefault("PARAM_NODE_19330", 0)
        vars(self).setdefault("PARAM_NODE_19333", 0)
        vars(self).setdefault("NODE_19337", 0)
        vars(self).setdefault("PARAM_NODE_19345", 0)
        vars(self).setdefault("PARAM_NODE_19348", 0)
        vars(self).setdefault("PARAM_NODE_19351", 0)
        vars(self).setdefault("NODE_19356", 0)
        vars(self).setdefault("NODE_19361", 0)
        vars(self).setdefault("NODE_19379", 0)
        vars(self).setdefault("PARAM_NODE_19387", 0)
        vars(self).setdefault("PARAM_NODE_19390", 0)
        vars(self).setdefault("PARAM_NODE_19393", 0)
        vars(self).setdefault("NODE_19397", 0)
        vars(self).setdefault("PARAM_NODE_19405", 0)
        vars(self).setdefault("PARAM_NODE_19408", 0)
        vars(self).setdefault("PARAM_NODE_19411", 0)
        vars(self).setdefault("NODE_19416", 0)
        vars(self).setdefault("NODE_19421", 0)
        vars(self).setdefault("NODE_19439", 0)
        vars(self).setdefault("PARAM_NODE_</xsl:text><xsl:value-of select="$node19447"/><xsl:text>", 0)
        vars(self).setdefault("PARAM_NODE_19450", 0)
        vars(self).setdefault("PARAM_NODE_19453", 0)
        vars(self).setdefault("NODE_19457", 0)
        vars(self).setdefault("PARAM_NODE_19465", 0)
        vars(self).setdefault("PARAM_NODE_19468", 0)
        vars(self).setdefault("PARAM_NODE_19471", 0)
        vars(self).setdefault("NODE_19476", 0)
        vars(self).setdefault("NODE_19481", 0)
        vars(self).setdefault("NODE_19499", 0)
        vars(self).setdefault("PARAM_NODE_</xsl:text><xsl:value-of select="$node19507"/><xsl:text>", 0)
        vars(self).setdefault("PARAM_NODE_19510", 0)
        vars(self).setdefault("PARAM_NODE_19513", 0)
        vars(self).setdefault("NODE_19517", 0)
        vars(self).setdefault("PARAM_NODE_19525", 0)
        vars(self).setdefault("PARAM_NODE_19528", 0)
        vars(self).setdefault("PARAM_NODE_</xsl:text><xsl:value-of select="$node19531"/><xsl:text>", 0)
        vars(self).setdefault("NODE_</xsl:text><xsl:value-of select="$node19536"/><xsl:text>", 0)
        vars(self).setdefault("NODE_19559", 0)
        vars(self).setdefault("NODE_19564", 0)
        vars(self).setdefault("NODE_19578", 0)
        vars(self).setdefault("PARAM_NODE_19586", 0)
        vars(self).setdefault("PARAM_NODE_19588", 0)
        vars(self).setdefault("NODE_19592", 0)
        vars(self).setdefault("PARAM_NODE_19600", 0)
        vars(self).setdefault("PARAM_NODE_</xsl:text><xsl:value-of select="$node19603"/><xsl:text>", 0)
        vars(self).setdefault("NODE_19606", 0)
        vars(self).setdefault("PARAM_NODE_19614", 0)
        vars(self).setdefault("PARAM_NODE_19617", 0)
        vars(self).setdefault("NODE_19620", 0)
        vars(self).setdefault("PARAM_NODE_19628", 0)
        vars(self).setdefault("PARAM_NODE_19631", 0)
        vars(self).setdefault("NODE_19634", 0)
        vars(self).setdefault("PARAM_NODE_19642", 0)
        vars(self).setdefault("PARAM_NODE_19645", 0)
        vars(self).setdefault("PARAM_NODE_19648", 0)
        vars(self).setdefault("NODE_19652", 0)
        vars(self).setdefault("NODE_19657", 0)
        vars(self).setdefault("NODE_19676", 0)
        vars(self).setdefault("NODE_19681", 0)
        vars(self).setdefault("NODE_19699", 0)
        vars(self).setdefault("PARAM_NODE_19707", 0)
        vars(self).setdefault("PARAM_NODE_</xsl:text><xsl:value-of select="$node19710"/><xsl:text>", 0)
        vars(self).setdefault("PARAM_NODE_19713", 0)
        vars(self).setdefault("NODE_19719", 0)
        vars(self).setdefault("NODE_19724", 0)
        vars(self).setdefault("NODE_19743", 0)
        vars(self).setdefault("NODE_19748", 0)
        vars(self).setdefault("NODE_</xsl:text><xsl:value-of select="$node19766"/><xsl:text>", 0)
        vars(self).setdefault("PARAM_NODE_19774", 0)
        vars(self).setdefault("PARAM_NODE_19777", 0)
        vars(self).setdefault("PARAM_NODE_</xsl:text><xsl:value-of select="$node19780"/><xsl:text>", 0)
        vars(self).setdefault("NODE_19786", 0)
        vars(self).setdefault("NODE_19791", 0)
        vars(self).setdefault("NODE_19810", 0)
        vars(self).setdefault("NODE_19815", 0)
        vars(self).setdefault("NODE_19833", 0)
        vars(self).setdefault("PARAM_NODE_19841", 0)
        vars(self).setdefault("PARAM_NODE_19843", 0)
        vars(self).setdefault("PARAM_NODE_19846", 0)
        vars(self).setdefault("PARAM_NODE_19849", 0)
        vars(self).setdefault("PARAM_NODE_19852", 0)
        vars(self).setdefault("NODE_19855", 0)
        vars(self).setdefault("PARAM_NODE_19863", 0)
        vars(self).setdefault("PARAM_NODE_</xsl:text><xsl:value-of select="$node19865"/><xsl:text>", 0)
        vars(self).setdefault("PARAM_NODE_19868", 0)
        vars(self).setdefault("PARAM_NODE_19871", 0)
        vars(self).setdefault("PARAM_NODE_19874", 0)
        vars(self).setdefault("PARAM_NODE_19877", 0)
        vars(self).setdefault("NODE_19883", 0)
        vars(self).setdefault("NODE_19906", 0)
        vars(self).setdefault("NODE_19911", 0)
        vars(self).setdefault("NODE_19925", 0)
        vars(self).setdefault("NODE_19930", 0)
        vars(self).setdefault("NODE_19948", 0)
        vars(self).setdefault("PARAM_NODE_19956", 0)
        vars(self).setdefault("PARAM_NODE_19959", 0)
        vars(self).setdefault("PARAM_NODE_19962", 0)
        vars(self).setdefault("NODE_19968", 0)
        vars(self).setdefault("NODE_19973", 0)
        vars(self).setdefault("NODE_19987", 0)
        vars(self).setdefault("NODE_19992", 0)
        vars(self).setdefault("NODE_20010", 0)
        vars(self).setdefault("PARAM_NODE_20018", 0)
        vars(self).setdefault("PARAM_NODE_20021", 0)
        vars(self).setdefault("PARAM_NODE_20024", 0)
        vars(self).setdefault("NODE_20030", 0)
        vars(self).setdefault("NODE_20035", 0)
        vars(self).setdefault("NODE_20049", 0)
        vars(self).setdefault("NODE_20054", 0)
        vars(self).setdefault("NODE_20072", 0)
        vars(self).setdefault("PARAM_NODE_20080", 0)
        vars(self).setdefault("PARAM_NODE_20082", 0)
        vars(self).setdefault("PARAM_NODE_20085", 0)
        vars(self).setdefault("PARAM_NODE_20088", 0)
        vars(self).setdefault("PARAM_NODE_20091", 0)
        vars(self).setdefault("NODE_20094", 0)
        vars(self).setdefault("PARAM_NODE_20102", 0)
        vars(self).setdefault("PARAM_NODE_20104", 0)
        vars(self).setdefault("PARAM_NODE_20107", 0)
        vars(self).setdefault("PARAM_NODE_20110", 0)
        vars(self).setdefault("PARAM_NODE_</xsl:text><xsl:value-of select="$node20113"/><xsl:text>", 0)
        vars(self).setdefault("PARAM_NODE_20116", 0)
        vars(self).setdefault("NODE_20121", 0)
        vars(self).setdefault("NODE_20144", 0)
        vars(self).setdefault("NODE_20149", 0)
        vars(self).setdefault("NODE_20168", 0)
        vars(self).setdefault("PARAM_NODE_20176", 0)
        vars(self).setdefault("PARAM_NODE_20179", 0)
        vars(self).setdefault("NODE_20182", 0)
        vars(self).setdefault("PARAM_NODE_20190", 0)
        vars(self).setdefault("PARAM_NODE_20193", 0)
        vars(self).setdefault("NODE_20196", 0)
        vars(self).setdefault("PARAM_NODE_20204", 0)
        vars(self).setdefault("PARAM_NODE_20207", 0)
        vars(self).setdefault("PARAM_NODE_20210", 0)
        vars(self).setdefault("NODE_</xsl:text><xsl:value-of select="$node20214"/><xsl:text>", 0)
        vars(self).setdefault("PARAM_NODE_20222", 0)
        vars(self).setdefault("PARAM_NODE_20225", 0)
        vars(self).setdefault("PARAM_NODE_20228", 0)
        vars(self).setdefault("NODE_20232", 0)
        vars(self).setdefault("PARAM_NODE_20240", 0)
        vars(self).setdefault("PARAM_NODE_20242", 0)
        vars(self).setdefault("PARAM_NODE_20245", 0)
        vars(self).setdefault("PARAM_NODE_20248", 0)
        vars(self).setdefault("PARAM_NODE_20251", 0)
        vars(self).setdefault("PARAM_NODE_20254", 0)
        vars(self).setdefault("NODE_20258", 0)
        vars(self).setdefault("NODE_20263", 0)
        vars(self).setdefault("NODE_20282", 0)
        vars(self).setdefault("PARAM_NODE_20290", 0)
        vars(self).setdefault("PARAM_NODE_20293", 0)
        vars(self).setdefault("NODE_20296", 0)
        vars(self).setdefault("PARAM_NODE_20304", 0)
        vars(self).setdefault("PARAM_NODE_20307", 0)
        vars(self).setdefault("NODE_</xsl:text><xsl:value-of select="$node20310"/><xsl:text>", 0)
        vars(self).setdefault("PARAM_NODE_20318", 0)
        vars(self).setdefault("PARAM_NODE_20321", 0)
        vars(self).setdefault("PARAM_NODE_20324", 0)
        vars(self).setdefault("NODE_20328", 0)
        vars(self).setdefault("PARAM_NODE_20336", 0)
        vars(self).setdefault("PARAM_NODE_20338", 0)
        vars(self).setdefault("PARAM_NODE_20341", 0)
        vars(self).setdefault("PARAM_NODE_20344", 0)
        vars(self).setdefault("PARAM_NODE_20347", 0)
        vars(self).setdefault("PARAM_NODE_20350", 0)
        vars(self).setdefault("NODE_20354", 0)
        vars(self).setdefault("NODE_20359", 0)
        vars(self).setdefault("NODE_20378", 0)
        vars(self).setdefault("PARAM_NODE_20386", 0)
        vars(self).setdefault("PARAM_NODE_20389", 0)
        vars(self).setdefault("NODE_20392", 0)
        vars(self).setdefault("PARAM_NODE_20400", 0)
        vars(self).setdefault("PARAM_NODE_</xsl:text><xsl:value-of select="$node20403"/><xsl:text>", 0)
        vars(self).setdefault("NODE_20406", 0)
        vars(self).setdefault("PARAM_NODE_20414", 0)
        vars(self).setdefault("PARAM_NODE_20416", 0)
        vars(self).setdefault("PARAM_NODE_20419", 0)
        vars(self).setdefault("PARAM_NODE_20422", 0)
        vars(self).setdefault("PARAM_NODE_20425", 0)
        vars(self).setdefault("PARAM_NODE_20428", 0)
        vars(self).setdefault("NODE_20432", 0)
        vars(self).setdefault("NODE_20437", 0)
        vars(self).setdefault("PARAM_NODE_20445", 0)
        vars(self).setdefault("PARAM_NODE_20448", 0)
        vars(self).setdefault("PARAM_NODE_20451", 0)
        vars(self).setdefault("NODE_20455", 0)
        vars(self).setdefault("NODE_20460", 0)
        vars(self).setdefault("NODE_20478", 0)
        vars(self).setdefault("PARAM_NODE_20486", 0)
        vars(self).setdefault("PARAM_NODE_20489", 0)
        vars(self).setdefault("NODE_20497", 0)
        vars(self).setdefault("NODE_20520", 0)
        vars(self).setdefault("NODE_20525", 0)
        vars(self).setdefault("PARAM_NODE_20533", 0)
        vars(self).setdefault("PARAM_NODE_20536", 0)
        vars(self).setdefault("PARAM_NODE_20539", 0)
        vars(self).setdefault("NODE_20543", 0)
</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>        vars(self).setdefault("NODE_20548", 0)
        vars(self).setdefault("NODE_20566", 0)
        vars(self).setdefault("PARAM_NODE_20574", 0)
        vars(self).setdefault("PARAM_NODE_</xsl:text><xsl:value-of select="$node20577"/><xsl:text>", 0)
        vars(self).setdefault("NODE_20580", 0)
        vars(self).setdefault("PARAM_NODE_20588", 0)
        vars(self).setdefault("PARAM_NODE_20591", 0)
        vars(self).setdefault("PARAM_NODE_20594", 0)
        vars(self).setdefault("NODE_20603", 0)
        vars(self).setdefault("NODE_20608", 0)
        vars(self).setdefault("NODE_20627", 0)
        vars(self).setdefault("PARAM_NODE_20635", 0)
        vars(self).setdefault("PARAM_NODE_20638", 0)
        vars(self).setdefault("NODE_20641", 0)
        vars(self).setdefault("PARAM_NODE_20649", 0)
        vars(self).setdefault("PARAM_NODE_20652", 0)
        vars(self).setdefault("NODE_20655", 0)
        vars(self).setdefault("PARAM_NODE_20663", 0)
        vars(self).setdefault("PARAM_NODE_20666", 0)
        vars(self).setdefault("PARAM_NODE_20669", 0)
        vars(self).setdefault("NODE_20673", 0)
        vars(self).setdefault("PARAM_NODE_20681", 0)
        vars(self).setdefault("PARAM_NODE_</xsl:text><xsl:value-of select="$node20683"/><xsl:text>", 0)
        vars(self).setdefault("PARAM_NODE_20686", 0)
        vars(self).setdefault("PARAM_NODE_20689", 0)
        vars(self).setdefault("PARAM_NODE_20692", 0)
        vars(self).setdefault("PARAM_NODE_20695", 0)
        vars(self).setdefault("NODE_20699", 0)
        vars(self).setdefault("NODE_20722", 0)
        vars(self).setdefault("NODE_20727", 0)
        vars(self).setdefault("NODE_20744", 0)
        vars(self).setdefault("NODE_20749", 0)
        vars(self).setdefault("NODE_20767", 0)
        vars(self).setdefault("PARAM_NODE_20775", 0)
        vars(self).setdefault("PARAM_NODE_20777", 0)
        vars(self).setdefault("PARAM_NODE_20780", 0)
        vars(self).setdefault("PARAM_NODE_20783", 0)
        vars(self).setdefault("PARAM_NODE_20786", 0)
        vars(self).setdefault("NODE_20789", 0)
        vars(self).setdefault("PARAM_NODE_20797", 0)
        vars(self).setdefault("PARAM_NODE_20799", 0)
        vars(self).setdefault("NODE_20805", 0)
        vars(self).setdefault("NODE_20810", 0)
        vars(self).setdefault("PARAM_NODE_20818", 0)
        vars(self).setdefault("PARAM_NODE_20821", 0)
        vars(self).setdefault("PARAM_NODE_20824", 0)
        vars(self).setdefault("NODE_20828", 0)
        vars(self).setdefault("NODE_20833", 0)
        vars(self).setdefault("NODE_20847", 0)
        vars(self).setdefault("PARAM_NODE_20855", 0)
        vars(self).setdefault("PARAM_NODE_20857", 0)
        vars(self).setdefault("PARAM_NODE_20860", 0)
        vars(self).setdefault("PARAM_NODE_20863", 0)
        vars(self).setdefault("PARAM_NODE_20866", 0)
        vars(self).setdefault("PARAM_NODE_</xsl:text><xsl:value-of select="$node20869"/><xsl:text>", 0)
        vars(self).setdefault("NODE_20877", 0)
        vars(self).setdefault("NODE_20882", 0)
        vars(self).setdefault("NODE_20901", 0)
        vars(self).setdefault("PARAM_NODE_20909", 0)
        vars(self).setdefault("PARAM_NODE_20912", 0)
        vars(self).setdefault("NODE_20915", 0)
        vars(self).setdefault("PARAM_NODE_20923", 0)
        vars(self).setdefault("PARAM_NODE_20926", 0)
        vars(self).setdefault("NODE_20929", 0)
        vars(self).setdefault("PARAM_NODE_20937", 0)
        vars(self).setdefault("PARAM_NODE_20940", 0)
        vars(self).setdefault("PARAM_NODE_20943", 0)
        vars(self).setdefault("NODE_20947", 0)
        vars(self).setdefault("PARAM_NODE_</xsl:text><xsl:value-of select="$node20955"/><xsl:text>", 0)
        vars(self).setdefault("PARAM_NODE_20958", 0)
        vars(self).setdefault("PARAM_NODE_20961", 0)
        vars(self).setdefault("NODE_20965", 0)
        vars(self).setdefault("PARAM_NODE_20973", 0)
        vars(self).setdefault("PARAM_NODE_20975", 0)
        vars(self).setdefault("PARAM_NODE_20978", 0)
        vars(self).setdefault("PARAM_NODE_20981", 0)
        vars(self).setdefault("PARAM_NODE_20984", 0)
        vars(self).setdefault("PARAM_NODE_20987", 0)
        vars(self).setdefault("NODE_20991", 0)
        vars(self).setdefault("NODE_21014", 0)
        vars(self).setdefault("NODE_21019", 0)
        vars(self).setdefault("NODE_21037", 0)
        vars(self).setdefault("PARAM_NODE_21045", 0)
        vars(self).setdefault("PARAM_NODE_21047", 0)
        vars(self).setdefault("PARAM_NODE_21050", 0)
        vars(self).setdefault("NODE_</xsl:text><xsl:value-of select="$node21053"/><xsl:text>", 0)
        vars(self).setdefault("PARAM_NODE_21061", 0)
        vars(self).setdefault("PARAM_NODE_21064", 0)
        vars(self).setdefault("PARAM_NODE_21067", 0)
        vars(self).setdefault("NODE_21072", 0)
        vars(self).setdefault("NODE_21095", 0)
        vars(self).setdefault("NODE_21100", 0)
        vars(self).setdefault("PARAM_NODE_21108", 0)
        vars(self).setdefault("PARAM_NODE_21111", 0)
        vars(self).setdefault("PARAM_NODE_21114", 0)
        vars(self).setdefault("NODE_</xsl:text><xsl:value-of select="$node21119"/><xsl:text>", 0)
        vars(self).setdefault("NODE_21142", 0)
        vars(self).setdefault("NODE_21172", 0)
        vars(self).setdefault("NODE_21177", 0)
        vars(self).setdefault("NODE_21179", 0)
        vars(self).setdefault("NODE_21198", 0)
        vars(self).setdefault("NODE_21224", 0)
        vars(self).setdefault("PARAM_NODE_21232", 0)
        vars(self).setdefault("PARAM_NODE_21234", 0)
        vars(self).setdefault("PARAM_NODE_21237", 0)
        vars(self).setdefault("NODE_21241", 0)
        vars(self).setdefault("NODE_21267", 0)
        vars(self).setdefault("NODE_21272", 0)
        vars(self).setdefault("PARAM_NODE_21280", 0)
        vars(self).setdefault("PARAM_NODE_21283", 0)
        vars(self).setdefault("PARAM_NODE_21286", 0)
        vars(self).setdefault("NODE_21290", 0)
        vars(self).setdefault("PARAM_NODE_21298", 0)
        vars(self).setdefault("PARAM_NODE_21301", 0)
        vars(self).setdefault("PARAM_NODE_21304", 0)
        vars(self).setdefault("NODE_22250", 0)
        vars(self).setdefault("NODE_22255", 0)
        vars(self).setdefault("NODE_22266", 0)
        vars(self).setdefault("PARAM_NODE_22274", 0)
        vars(self).setdefault("PARAM_NODE_22277", 0)
        vars(self).setdefault("PARAM_NODE_22280", 0)
        vars(self).setdefault("NODE_22284", 0)
        vars(self).setdefault("PARAM_NODE_22292", 0)
        vars(self).setdefault("PARAM_NODE_22295", 0)
        vars(self).setdefault("PARAM_NODE_22298", 0)
        vars(self).setdefault("NODE_22302", 0)
        vars(self).setdefault("PARAM_NODE_22310", 0)
        vars(self).setdefault("PARAM_NODE_22313", 0)
        vars(self).setdefault("PARAM_NODE_22316", 0)
        vars(self).setdefault("NODE_22320", 0)
        vars(self).setdefault("PARAM_NODE_22328", 0)
        vars(self).setdefault("PARAM_NODE_22331", 0)
        vars(self).setdefault("PARAM_NODE_22334", 0)
        vars(self).setdefault("NODE_22338", 0)
        vars(self).setdefault("PARAM_NODE_22346", 0)
        vars(self).setdefault("PARAM_NODE_22349", 0)
        vars(self).setdefault("PARAM_NODE_22352", 0)
        vars(self).setdefault("NODE_22357", 0)
        vars(self).setdefault("NODE_22387", 0)
        vars(self).setdefault("NODE_22392", 0)
        vars(self).setdefault("NODE_22406", 0)
        vars(self).setdefault("PARAM_NODE_22414", 0)
        vars(self).setdefault("PARAM_NODE_22416", 0)
        vars(self).setdefault("PARAM_NODE_22419", 0)
        vars(self).setdefault("NODE_22424", 0)
        vars(self).setdefault("NODE_22429", 0)
        vars(self).setdefault("NODE_22440", 0)
        vars(self).setdefault("PARAM_NODE_22448", 0)
        vars(self).setdefault("PARAM_NODE_22450", 0)
        vars(self).setdefault("PARAM_NODE_22453", 0)
        vars(self).setdefault("MAX_NODES", 0)
        vars(self).setdefault("nodeArray", None)
        vars(self).setdefault("channelSoundArray", None)
        vars(self).setdefault("SPRITE", None)
        vars(self).setdefault("TEXTOBJECT__TEXT", None)
        vars(self).setdefault("eventListenerInterfaceLastPoint", None)
        vars(self).setdefault("scoreLong", 0)
        vars(self).setdefault("difficultyNominator", 0)
        vars(self).setdefault("defaultDenominator", 0)
        vars(self).setdefault("controlsTimeoutTime", 0)
        vars(self).setdefault("player_hold_num0_key", None)
        vars(self).setdefault("player_turnright_key", None)
        vars(self).setdefault("player_turnleft_key", None)
        vars(self).setdefault("tempGameLayerArray", None)
        vars(self).setdefault("creationIndex", None)
        vars(self).setdefault("layerManagerEventListener", None)

    def _init_fields(self) -&gt; None:
        from org.allbinary.game.layer.GDGameLayerStrings import GDGameLayerStrings
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        from org.allbinary.game.layout.GDNode import GDNode
        from org.allbinary.game.score.HighScoresHelper2 import HighScoresHelper2
        from org.allbinary.graphics.color.SmallBasicColorCacheFactory import SmallBasicColorCacheFactory
        from org.allbinary.graphics.color.BasicColorUtil import BasicColorUtil
        from org.allbinary.input.motion.gesture.observer.GDMotionGestureEventListener import GDMotionGestureEventListener
        from org.allbinary.logic.string.StringUtil import StringUtil
        from org.allbinary.logic.communication.log.LogUtil import LogUtil
        from org.allbinary.util.BasicArrayList import BasicArrayList
        self.logUtil: LogUtil = LogUtil.getInstance()
        self.stringUtil: StringUtil = StringUtil.getInstance()
        self.basicColorUtil: BasicColorUtil = BasicColorUtil.getInstance()
        self.smallBasicColorCacheFactory: SmallBasicColorCacheFactory = SmallBasicColorCacheFactory.getInstance()
        self.gameLayerStrings: GDGameLayerStrings = GDGameLayerStrings.getInstance()
        self.highScoresHelper: HighScoresHelperBase = HighScoresHelper2()
        self.NODE_106: int = 0
        self.NODE_7074: int = 1
        self.NODE_</xsl:text><xsl:value-of select="$node17091"/><xsl:text>: int = 2
        self.NODE_</xsl:text><xsl:value-of select="$node17114"/><xsl:text>: int = 3
        self.NODE_</xsl:text><xsl:value-of select="$node17119"/><xsl:text>: int = 4
        self.NODE_</xsl:text><xsl:value-of select="$node17130"/><xsl:text>: int = 5
        self.PARAM_NODE_17138: int = 6
        self.PARAM_NODE_17140: int = 7
        self.NODE_</xsl:text><xsl:value-of select="$node17144"/><xsl:text>: int = 8
        self.PARAM_NODE_17152: int = 9
        self.PARAM_NODE_17154: int = 10
        self.NODE_</xsl:text><xsl:value-of select="$node17158"/><xsl:text>: int = 11
        self.PARAM_NODE_17166: int = 12
        self.PARAM_NODE_17169: int = 13
        self.PARAM_NODE_17172: int = 14
        self.NODE_</xsl:text><xsl:value-of select="$node17176"/><xsl:text>: int = 15
</xsl:text>
</xsl:template>

<xsl:template name="fragment4">
<xsl:text>        self.PARAM_NODE_17184: int = 16
        self.PARAM_NODE_17187: int = 17
        self.PARAM_NODE_17190: int = 18
        self.NODE_</xsl:text><xsl:value-of select="$node17194"/><xsl:text>: int = 19
        self.PARAM_NODE_17202: int = 20
        self.PARAM_NODE_17205: int = 21
        self.PARAM_NODE_17208: int = 22
        self.NODE_</xsl:text><xsl:value-of select="$node17212"/><xsl:text>: int = 23
        self.PARAM_NODE_17220: int = 24
        self.PARAM_NODE_17223: int = 25
        self.PARAM_NODE_17226: int = 26
        self.NODE_</xsl:text><xsl:value-of select="$node17230"/><xsl:text>: int = 27
        self.PARAM_NODE_17238: int = 28
        self.PARAM_NODE_17241: int = 29
        self.PARAM_NODE_17244: int = 30
        self.NODE_</xsl:text><xsl:value-of select="$node17248"/><xsl:text>: int = 31
        self.PARAM_NODE_17256: int = 32
        self.PARAM_NODE_17259: int = 33
        self.PARAM_NODE_17262: int = 34
        self.NODE_</xsl:text><xsl:value-of select="$node17266"/><xsl:text>: int = 35
        self.PARAM_NODE_17274: int = 36
        self.PARAM_NODE_17277: int = 37
        self.PARAM_NODE_17280: int = 38
        self.NODE_</xsl:text><xsl:value-of select="$node17284"/><xsl:text>: int = 39
        self.PARAM_NODE_17292: int = 40
        self.PARAM_NODE_17295: int = 41
        self.PARAM_NODE_17298: int = 42
        self.NODE_</xsl:text><xsl:value-of select="$node17302"/><xsl:text>: int = 43
        self.PARAM_NODE_17310: int = 44
        self.PARAM_NODE_17313: int = 45
        self.PARAM_NODE_17316: int = 46
        self.NODE_</xsl:text><xsl:value-of select="$node17320"/><xsl:text>: int = 47
        self.PARAM_NODE_17328: int = 48
        self.PARAM_NODE_17331: int = 49
        self.PARAM_NODE_17334: int = 50
        self.NODE_</xsl:text><xsl:value-of select="$node17338"/><xsl:text>: int = 51
        self.PARAM_NODE_17346: int = 52
        self.PARAM_NODE_17349: int = 53
        self.PARAM_NODE_17352: int = 54
        self.NODE_</xsl:text><xsl:value-of select="$node17356"/><xsl:text>: int = 55
        self.NODE_</xsl:text><xsl:value-of select="$node17386"/><xsl:text>: int = 56
        self.NODE_</xsl:text><xsl:value-of select="$node17416"/><xsl:text>: int = 57
        self.NODE_</xsl:text><xsl:value-of select="$node17421"/><xsl:text>: int = 58
        self.PARAM_NODE_17429: int = 59
        self.PARAM_NODE_17432: int = 60
        self.PARAM_NODE_17435: int = 61
        self.NODE_</xsl:text><xsl:value-of select="$node17439"/><xsl:text>: int = 62
        self.PARAM_NODE_17447: int = 63
        self.PARAM_NODE_17450: int = 64
        self.PARAM_NODE_17453: int = 65
        self.NODE_</xsl:text><xsl:value-of select="$node17461"/><xsl:text>: int = 66
        self.NODE_</xsl:text><xsl:value-of select="$node17466"/><xsl:text>: int = 67
        self.PARAM_NODE_17474: int = 68
        self.PARAM_NODE_17477: int = 69
        self.PARAM_NODE_17480: int = 70
        self.NODE_</xsl:text><xsl:value-of select="$node17484"/><xsl:text>: int = 71
        self.PARAM_NODE_17492: int = 72
        self.PARAM_NODE_17495: int = 73
        self.PARAM_NODE_17498: int = 74
        self.NODE_</xsl:text><xsl:value-of select="$node17506"/><xsl:text>: int = 75
        self.NODE_</xsl:text><xsl:value-of select="$node17511"/><xsl:text>: int = 76
        self.PARAM_NODE_17519: int = 77
        self.PARAM_NODE_17522: int = 78
        self.PARAM_NODE_17525: int = 79
        self.NODE_</xsl:text><xsl:value-of select="$node17529"/><xsl:text>: int = 80
        self.PARAM_NODE_17537: int = 81
        self.PARAM_NODE_17540: int = 82
        self.PARAM_NODE_17543: int = 83
        self.NODE_</xsl:text><xsl:value-of select="$node17551"/><xsl:text>: int = 84
        self.NODE_</xsl:text><xsl:value-of select="$node17556"/><xsl:text>: int = 85
        self.PARAM_NODE_17564: int = 86
        self.PARAM_NODE_17567: int = 87
        self.PARAM_NODE_17570: int = 88
        self.NODE_</xsl:text><xsl:value-of select="$node17574"/><xsl:text>: int = 89
        self.PARAM_NODE_17582: int = 90
        self.PARAM_NODE_17585: int = 91
        self.PARAM_NODE_17588: int = 92
        self.NODE_</xsl:text><xsl:value-of select="$node17596"/><xsl:text>: int = 93
        self.NODE_</xsl:text><xsl:value-of select="$node17626"/><xsl:text>: int = 94
        self.NODE_17634: int = 95
        self.PARAM_NODE_17642: int = 96
        self.PARAM_NODE_17644: int = 97
        self.PARAM_NODE_17647: int = 98
        self.PARAM_NODE_17650: int = 99
        self.PARAM_NODE_17653: int = 100
        self.NODE_17658: int = 101
        self.NODE_17688: int = 102
        self.NODE_17699: int = 103
        self.PARAM_NODE_17707: int = 104
        self.PARAM_NODE_17709: int = 105
        self.PARAM_NODE_17712: int = 106
        self.PARAM_NODE_17715: int = 107
        self.PARAM_NODE_17718: int = 108
        self.NODE_17722: int = 109
        self.NODE_17727: int = 110
        self.PARAM_NODE_17735: int = 111
        self.PARAM_NODE_17738: int = 112
        self.PARAM_NODE_17741: int = 113
        self.PARAM_NODE_17744: int = 114
        self.NODE_17748: int = 115
        self.PARAM_NODE_17756: int = 116
        self.PARAM_NODE_17759: int = 117
        self.PARAM_NODE_17762: int = 118
        self.PARAM_NODE_</xsl:text><xsl:value-of select="$node17765"/><xsl:text>: int = 119
        self.NODE_17773: int = 120
        self.NODE_17778: int = 121
        self.PARAM_NODE_17786: int = 122
        self.PARAM_NODE_17789: int = 123
        self.PARAM_NODE_17792: int = 124
        self.NODE_17801: int = 125
        self.NODE_17831: int = 126
        self.NODE_</xsl:text><xsl:value-of select="$node17836"/><xsl:text>: int = 127
        self.PARAM_NODE_17844: int = 128
        self.PARAM_NODE_17846: int = 129
        self.PARAM_NODE_17849: int = 130
        self.PARAM_NODE_17852: int = 131
        self.PARAM_NODE_17855: int = 132
        self.NODE_17859: int = 133
        self.NODE_17864: int = 134
        self.PARAM_NODE_17872: int = 135
        self.PARAM_NODE_17875: int = 136
        self.PARAM_NODE_17878: int = 137
        self.PARAM_NODE_17881: int = 138
        self.NODE_17885: int = 139
        self.PARAM_NODE_17893: int = 140
        self.PARAM_NODE_17896: int = 141
        self.PARAM_NODE_17899: int = 142
        self.PARAM_NODE_17902: int = 143
        self.NODE_17910: int = 144
        self.NODE_17915: int = 145
        self.PARAM_NODE_17923: int = 146
        self.PARAM_NODE_17926: int = 147
        self.PARAM_NODE_17929: int = 148
        self.NODE_17933: int = 149
        self.PARAM_NODE_17941: int = 150
        self.PARAM_NODE_17944: int = 151
        self.PARAM_NODE_17947: int = 152
        self.NODE_17956: int = 153
        self.NODE_17961: int = 154
        self.NODE_17979: int = 155
        self.NODE_17981: int = 156
        self.NODE_</xsl:text><xsl:value-of select="$node18005"/><xsl:text>: int = 157
        self.PARAM_NODE_18013: int = 158
        self.PARAM_NODE_18015: int = 159
        self.PARAM_NODE_18018: int = 160
        self.PARAM_NODE_18021: int = 161
        self.PARAM_NODE_18024: int = 162
        self.NODE_18027: int = 163
        self.PARAM_NODE_18035: int = 164
        self.PARAM_NODE_18038: int = 165
        self.PARAM_NODE_18041: int = 166
        self.NODE_18045: int = 167
        self.PARAM_NODE_18053: int = 168
        self.PARAM_NODE_18055: int = 169
        self.PARAM_NODE_18058: int = 170
        self.PARAM_NODE_18061: int = 171
        self.PARAM_NODE_18064: int = 172
        self.NODE_18067: int = 173
        self.PARAM_NODE_18075: int = 174
        self.PARAM_NODE_18078: int = 175
        self.PARAM_NODE_18081: int = 176
        self.NODE_18085: int = 177
        self.PARAM_NODE_18093: int = 178
        self.PARAM_NODE_18095: int = 179
        self.PARAM_NODE_18098: int = 180
        self.PARAM_NODE_</xsl:text><xsl:value-of select="$node18101"/><xsl:text>: int = 181
        self.PARAM_NODE_18104: int = 182
        self.NODE_18107: int = 183
        self.PARAM_NODE_18115: int = 184
        self.PARAM_NODE_18118: int = 185
        self.PARAM_NODE_18121: int = 186
        self.NODE_18127: int = 187
        self.NODE_18132: int = 188
        self.PARAM_NODE_18140: int = 189
        self.PARAM_NODE_18143: int = 190
        self.PARAM_NODE_18146: int = 191
        self.NODE_18150: int = 192
        self.PARAM_NODE_18158: int = 193
        self.PARAM_NODE_</xsl:text><xsl:value-of select="$node18161"/><xsl:text>: int = 194
        self.PARAM_NODE_18164: int = 195
        self.NODE_18168: int = 196
        self.PARAM_NODE_18176: int = 197
        self.PARAM_NODE_</xsl:text><xsl:value-of select="$node18179"/><xsl:text>: int = 198
        self.PARAM_NODE_18182: int = 199
        self.NODE_18188: int = 200
        self.NODE_18211: int = 201
        self.NODE_18241: int = 202
        self.NODE_18246: int = 203
        self.NODE_18264: int = 204
        self.PARAM_NODE_18272: int = 205
        self.PARAM_NODE_</xsl:text><xsl:value-of select="$node18275"/><xsl:text>: int = 206
        self.PARAM_NODE_18278: int = 207
        self.NODE_18282: int = 208
        self.PARAM_NODE_18290: int = 209
        self.PARAM_NODE_</xsl:text><xsl:value-of select="$node18293"/><xsl:text>: int = 210
        self.PARAM_NODE_18296: int = 211
        self.NODE_18301: int = 212
        self.NODE_18306: int = 213
        self.NODE_18324: int = 214
        self.PARAM_NODE_18332: int = 215
        self.PARAM_NODE_18334: int = 216
        self.NODE_18338: int = 217
        self.PARAM_NODE_18346: int = 218
        self.NODE_18350: int = 219
        self.PARAM_NODE_18358: int = 220
        self.NODE_18362: int = 221
        self.PARAM_NODE_18370: int = 222
        self.NODE_18375: int = 223
        self.NODE_18380: int = 224
        self.NODE_18397: int = 225
        self.NODE_18402: int = 226
        self.PARAM_NODE_18410: int = 227
        self.PARAM_NODE_18413: int = 228
        self.PARAM_NODE_18416: int = 229
        self.NODE_18420: int = 230
        self.PARAM_NODE_18428: int = 231
        self.PARAM_NODE_18431: int = 232
        self.PARAM_NODE_18434: int = 233
        self.NODE_18438: int = 234
        self.PARAM_NODE_18446: int = 235
        self.PARAM_NODE_18449: int = 236
        self.PARAM_NODE_18452: int = 237
        self.NODE_18456: int = 238
        self.NODE_18461: int = 239
        self.NODE_18463: int = 240
        self.NODE_18481: int = 241
        self.NODE_18506: int = 242
        self.PARAM_NODE_18514: int = 243
        self.PARAM_NODE_18516: int = 244
        self.PARAM_NODE_18519: int = 245
        self.PARAM_NODE_18522: int = 246
        self.PARAM_NODE_18525: int = 247
        self.NODE_18528: int = 248
        self.PARAM_NODE_18536: int = 249
        self.PARAM_NODE_18539: int = 250
        self.PARAM_NODE_18542: int = 251
        self.NODE_18551: int = 252
        self.NODE_</xsl:text><xsl:value-of select="$node18556"/><xsl:text>: int = 253
        self.PARAM_NODE_18564: int = 254
        self.PARAM_NODE_18567: int = 255
        self.PARAM_NODE_18570: int = 256
</xsl:text>
</xsl:template>

<xsl:template name="fragment5">
<xsl:text>        self.NODE_18574: int = 257
        self.PARAM_NODE_18582: int = 258
        self.PARAM_NODE_18585: int = 259
        self.PARAM_NODE_18588: int = 260
        self.NODE_18592: int = 261
        self.PARAM_NODE_18600: int = 262
        self.PARAM_NODE_18603: int = 263
        self.PARAM_NODE_18606: int = 264
        self.NODE_18610: int = 265
        self.NODE_18615: int = 266
        self.NODE_18617: int = 267
        self.NODE_18635: int = 268
        self.NODE_18660: int = 269
        self.PARAM_NODE_18668: int = 270
        self.PARAM_NODE_18670: int = 271
        self.PARAM_NODE_18673: int = 272
        self.PARAM_NODE_18676: int = 273
        self.PARAM_NODE_18679: int = 274
        self.NODE_18682: int = 275
        self.PARAM_NODE_18690: int = 276
        self.PARAM_NODE_18693: int = 277
        self.PARAM_NODE_18696: int = 278
        self.NODE_18701: int = 279
        self.NODE_18711: int = 280
        self.NODE_18716: int = 281
        self.PARAM_NODE_18724: int = 282
        self.PARAM_NODE_18727: int = 283
        self.PARAM_NODE_18730: int = 284
        self.NODE_18734: int = 285
        self.PARAM_NODE_18742: int = 286
        self.PARAM_NODE_</xsl:text><xsl:value-of select="$node18745"/><xsl:text>: int = 287
        self.PARAM_NODE_18748: int = 288
        self.NODE_18752: int = 289
        self.PARAM_NODE_18760: int = 290
        self.PARAM_NODE_18763: int = 291
        self.PARAM_NODE_18766: int = 292
        self.NODE_18770: int = 293
        self.NODE_18775: int = 294
        self.NODE_18777: int = 295
        self.NODE_18795: int = 296
        self.NODE_</xsl:text><xsl:value-of select="$node18820"/><xsl:text>: int = 297
        self.PARAM_NODE_18828: int = 298
        self.PARAM_NODE_</xsl:text><xsl:value-of select="$node18830"/><xsl:text>: int = 299
        self.PARAM_NODE_18833: int = 300
        self.PARAM_NODE_18836: int = 301
        self.PARAM_NODE_18839: int = 302
        self.NODE_18842: int = 303
        self.PARAM_NODE_18850: int = 304
        self.PARAM_NODE_18853: int = 305
        self.PARAM_NODE_18856: int = 306
        self.NODE_18860: int = 307
        self.PARAM_NODE_18868: int = 308
        self.PARAM_NODE_18870: int = 309
        self.PARAM_NODE_18873: int = 310
        self.PARAM_NODE_18876: int = 311
        self.PARAM_NODE_18879: int = 312
        self.PARAM_NODE_18882: int = 313
        self.NODE_18890: int = 314
        self.NODE_18895: int = 315
        self.PARAM_NODE_18903: int = 316
        self.PARAM_NODE_18905: int = 317
        self.NODE_18909: int = 318
        self.PARAM_NODE_18917: int = 319
        self.PARAM_NODE_18919: int = 320
        self.PARAM_NODE_18922: int = 321
        self.PARAM_NODE_18925: int = 322
        self.PARAM_NODE_18928: int = 323
        self.PARAM_NODE_18931: int = 324
        self.NODE_18935: int = 325
        self.NODE_18965: int = 326
        self.NODE_18970: int = 327
        self.NODE_18975: int = 328
        self.NODE_18993: int = 329
        self.PARAM_NODE_19001: int = 330
        self.PARAM_NODE_19004: int = 331
        self.PARAM_NODE_19007: int = 332
        self.NODE_19011: int = 333
        self.PARAM_NODE_19019: int = 334
        self.PARAM_NODE_19022: int = 335
        self.PARAM_NODE_19025: int = 336
        self.NODE_19029: int = 337
        self.NODE_19034: int = 338
        self.NODE_19052: int = 339
        self.PARAM_NODE_19060: int = 340
        self.PARAM_NODE_19063: int = 341
        self.PARAM_NODE_19066: int = 342
        self.NODE_19072: int = 343
        self.NODE_19077: int = 344
        self.NODE_19095: int = 345
        self.PARAM_NODE_19103: int = 346
        self.PARAM_NODE_19106: int = 347
        self.PARAM_NODE_19109: int = 348
        self.NODE_19113: int = 349
        self.PARAM_NODE_19121: int = 350
        self.PARAM_NODE_19124: int = 351
        self.PARAM_NODE_19127: int = 352
        self.NODE_19136: int = 353
        self.NODE_19166: int = 354
        self.NODE_19171: int = 355
        self.NODE_19190: int = 356
        self.PARAM_NODE_19198: int = 357
        self.PARAM_NODE_19201: int = 358
        self.NODE_19206: int = 359
        self.NODE_19236: int = 360
        self.NODE_19241: int = 361
        self.NODE_19259: int = 362
        self.PARAM_NODE_19267: int = 363
        self.PARAM_NODE_19270: int = 364
        self.PARAM_NODE_19273: int = 365
        self.NODE_19277: int = 366
        self.PARAM_NODE_19285: int = 367
        self.PARAM_NODE_19288: int = 368
        self.PARAM_NODE_19291: int = 369
        self.NODE_19296: int = 370
        self.NODE_19301: int = 371
        self.NODE_19319: int = 372
        self.PARAM_NODE_19327: int = 373
        self.PARAM_NODE_19330: int = 374
        self.PARAM_NODE_19333: int = 375
        self.NODE_19337: int = 376
        self.PARAM_NODE_19345: int = 377
        self.PARAM_NODE_19348: int = 378
        self.PARAM_NODE_19351: int = 379
        self.NODE_19356: int = 380
        self.NODE_19361: int = 381
        self.NODE_19379: int = 382
        self.PARAM_NODE_19387: int = 383
        self.PARAM_NODE_19390: int = 384
        self.PARAM_NODE_19393: int = 385
        self.NODE_19397: int = 386
        self.PARAM_NODE_19405: int = 387
        self.PARAM_NODE_19408: int = 388
        self.PARAM_NODE_19411: int = 389
        self.NODE_19416: int = 390
        self.NODE_19421: int = 391
        self.NODE_19439: int = 392
        self.PARAM_NODE_</xsl:text><xsl:value-of select="$node19447"/><xsl:text>: int = 393
        self.PARAM_NODE_19450: int = 394
        self.PARAM_NODE_19453: int = 395
        self.NODE_19457: int = 396
        self.PARAM_NODE_19465: int = 397
        self.PARAM_NODE_19468: int = 398
        self.PARAM_NODE_19471: int = 399
        self.NODE_19476: int = 400
        self.NODE_19481: int = 401
        self.NODE_19499: int = 402
        self.PARAM_NODE_</xsl:text><xsl:value-of select="$node19507"/><xsl:text>: int = 403
        self.PARAM_NODE_19510: int = 404
        self.PARAM_NODE_19513: int = 405
        self.NODE_19517: int = 406
        self.PARAM_NODE_19525: int = 407
        self.PARAM_NODE_19528: int = 408
        self.PARAM_NODE_</xsl:text><xsl:value-of select="$node19531"/><xsl:text>: int = 409
        self.NODE_</xsl:text><xsl:value-of select="$node19536"/><xsl:text>: int = 410
        self.NODE_19559: int = 411
        self.NODE_19564: int = 412
        self.NODE_19578: int = 413
        self.PARAM_NODE_19586: int = 414
        self.PARAM_NODE_19588: int = 415
        self.NODE_19592: int = 416
        self.PARAM_NODE_19600: int = 417
        self.PARAM_NODE_</xsl:text><xsl:value-of select="$node19603"/><xsl:text>: int = 418
        self.NODE_19606: int = 419
        self.PARAM_NODE_19614: int = 420
        self.PARAM_NODE_19617: int = 421
        self.NODE_19620: int = 422
        self.PARAM_NODE_19628: int = 423
        self.PARAM_NODE_19631: int = 424
        self.NODE_19634: int = 425
        self.PARAM_NODE_19642: int = 426
        self.PARAM_NODE_19645: int = 427
        self.PARAM_NODE_19648: int = 428
        self.NODE_19652: int = 429
        self.NODE_19657: int = 430
        self.NODE_19676: int = 431
        self.NODE_19681: int = 432
        self.NODE_19699: int = 433
        self.PARAM_NODE_19707: int = 434
        self.PARAM_NODE_</xsl:text><xsl:value-of select="$node19710"/><xsl:text>: int = 435
        self.PARAM_NODE_19713: int = 436
        self.NODE_19719: int = 437
        self.NODE_19724: int = 438
        self.NODE_19743: int = 439
        self.NODE_19748: int = 440
        self.NODE_</xsl:text><xsl:value-of select="$node19766"/><xsl:text>: int = 441
        self.PARAM_NODE_19774: int = 442
        self.PARAM_NODE_19777: int = 443
        self.PARAM_NODE_</xsl:text><xsl:value-of select="$node19780"/><xsl:text>: int = 444
        self.NODE_19786: int = 445
        self.NODE_19791: int = 446
        self.NODE_19810: int = 447
        self.NODE_19815: int = 448
        self.NODE_19833: int = 449
        self.PARAM_NODE_19841: int = 450
        self.PARAM_NODE_19843: int = 451
        self.PARAM_NODE_19846: int = 452
        self.PARAM_NODE_19849: int = 453
        self.PARAM_NODE_19852: int = 454
        self.NODE_19855: int = 455
        self.PARAM_NODE_19863: int = 456
        self.PARAM_NODE_</xsl:text><xsl:value-of select="$node19865"/><xsl:text>: int = 457
        self.PARAM_NODE_19868: int = 458
        self.PARAM_NODE_19871: int = 459
        self.PARAM_NODE_19874: int = 460
        self.PARAM_NODE_19877: int = 461
        self.NODE_19883: int = 462
        self.NODE_19906: int = 463
        self.NODE_19911: int = 464
        self.NODE_19925: int = 465
        self.NODE_19930: int = 466
        self.NODE_19948: int = 467
        self.PARAM_NODE_19956: int = 468
        self.PARAM_NODE_19959: int = 469
        self.PARAM_NODE_19962: int = 470
        self.NODE_19968: int = 471
        self.NODE_19973: int = 472
        self.NODE_19987: int = 473
        self.NODE_19992: int = 474
        self.NODE_20010: int = 475
        self.PARAM_NODE_20018: int = 476
        self.PARAM_NODE_20021: int = 477
        self.PARAM_NODE_20024: int = 478
        self.NODE_20030: int = 479
        self.NODE_20035: int = 480
        self.NODE_20049: int = 481
        self.NODE_20054: int = 482
        self.NODE_20072: int = 483
        self.PARAM_NODE_20080: int = 484
        self.PARAM_NODE_20082: int = 485
        self.PARAM_NODE_20085: int = 486
        self.PARAM_NODE_20088: int = 487
        self.PARAM_NODE_20091: int = 488
        self.NODE_20094: int = 489
        self.PARAM_NODE_20102: int = 490
        self.PARAM_NODE_20104: int = 491
        self.PARAM_NODE_20107: int = 492
        self.PARAM_NODE_20110: int = 493
        self.PARAM_NODE_</xsl:text><xsl:value-of select="$node20113"/><xsl:text>: int = 494
        self.PARAM_NODE_20116: int = 495
        self.NODE_20121: int = 496
        self.NODE_20144: int = 497
        self.NODE_20149: int = 498
        self.NODE_20168: int = 499
        self.PARAM_NODE_20176: int = 500
        self.PARAM_NODE_20179: int = 501
        self.NODE_20182: int = 502
        self.PARAM_NODE_20190: int = 503
        self.PARAM_NODE_20193: int = 504
        self.NODE_20196: int = 505
        self.PARAM_NODE_20204: int = 506
        self.PARAM_NODE_20207: int = 507
        self.PARAM_NODE_20210: int = 508
        self.NODE_</xsl:text><xsl:value-of select="$node20214"/><xsl:text>: int = 509
        self.PARAM_NODE_20222: int = 510
        self.PARAM_NODE_20225: int = 511
        self.PARAM_NODE_20228: int = 512
        self.NODE_20232: int = 513
        self.PARAM_NODE_20240: int = 514
        self.PARAM_NODE_20242: int = 515
        self.PARAM_NODE_20245: int = 516
        self.PARAM_NODE_20248: int = 517
        self.PARAM_NODE_20251: int = 518
        self.PARAM_NODE_20254: int = 519
        self.NODE_20258: int = 520
        self.NODE_20263: int = 521
        self.NODE_20282: int = 522
        self.PARAM_NODE_20290: int = 523
        self.PARAM_NODE_20293: int = 524
</xsl:text>
</xsl:template>

<xsl:template name="fragment6">
<xsl:text>        self.NODE_20296: int = 525
        self.PARAM_NODE_20304: int = 526
        self.PARAM_NODE_20307: int = 527
        self.NODE_</xsl:text><xsl:value-of select="$node20310"/><xsl:text>: int = 528
        self.PARAM_NODE_20318: int = 529
        self.PARAM_NODE_20321: int = 530
        self.PARAM_NODE_20324: int = 531
        self.NODE_20328: int = 532
        self.PARAM_NODE_20336: int = 533
        self.PARAM_NODE_20338: int = 534
        self.PARAM_NODE_20341: int = 535
        self.PARAM_NODE_20344: int = 536
        self.PARAM_NODE_20347: int = 537
        self.PARAM_NODE_20350: int = 538
        self.NODE_20354: int = 539
        self.NODE_20359: int = 540
        self.NODE_20378: int = 541
        self.PARAM_NODE_20386: int = 542
        self.PARAM_NODE_20389: int = 543
        self.NODE_20392: int = 544
        self.PARAM_NODE_20400: int = 545
        self.PARAM_NODE_</xsl:text><xsl:value-of select="$node20403"/><xsl:text>: int = 546
        self.NODE_20406: int = 547
        self.PARAM_NODE_20414: int = 548
        self.PARAM_NODE_20416: int = 549
        self.PARAM_NODE_20419: int = 550
        self.PARAM_NODE_20422: int = 551
        self.PARAM_NODE_20425: int = 552
        self.PARAM_NODE_20428: int = 553
        self.NODE_20432: int = 554
        self.NODE_20437: int = 555
        self.PARAM_NODE_20445: int = 556
        self.PARAM_NODE_20448: int = 557
        self.PARAM_NODE_20451: int = 558
        self.NODE_20455: int = 559
        self.NODE_20460: int = 560
        self.NODE_20478: int = 561
        self.PARAM_NODE_20486: int = 562
        self.PARAM_NODE_20489: int = 563
        self.NODE_20497: int = 564
        self.NODE_20520: int = 565
        self.NODE_20525: int = 566
        self.PARAM_NODE_20533: int = 567
        self.PARAM_NODE_20536: int = 568
        self.PARAM_NODE_20539: int = 569
        self.NODE_20543: int = 570
        self.NODE_20548: int = 571
        self.NODE_20566: int = 572
        self.PARAM_NODE_20574: int = 573
        self.PARAM_NODE_</xsl:text><xsl:value-of select="$node20577"/><xsl:text>: int = 574
        self.NODE_20580: int = 575
        self.PARAM_NODE_20588: int = 576
        self.PARAM_NODE_20591: int = 577
        self.PARAM_NODE_20594: int = 578
        self.NODE_20603: int = 579
        self.NODE_20608: int = 580
        self.NODE_20627: int = 581
        self.PARAM_NODE_20635: int = 582
        self.PARAM_NODE_20638: int = 583
        self.NODE_20641: int = 584
        self.PARAM_NODE_20649: int = 585
        self.PARAM_NODE_20652: int = 586
        self.NODE_20655: int = 587
        self.PARAM_NODE_20663: int = 588
        self.PARAM_NODE_20666: int = 589
        self.PARAM_NODE_20669: int = 590
        self.NODE_20673: int = 591
        self.PARAM_NODE_20681: int = 592
        self.PARAM_NODE_</xsl:text><xsl:value-of select="$node20683"/><xsl:text>: int = 593
        self.PARAM_NODE_20686: int = 594
        self.PARAM_NODE_20689: int = 595
        self.PARAM_NODE_20692: int = 596
        self.PARAM_NODE_20695: int = 597
        self.NODE_20699: int = 598
        self.NODE_20722: int = 599
        self.NODE_20727: int = 600
        self.NODE_20744: int = 601
        self.NODE_20749: int = 602
        self.NODE_20767: int = 603
        self.PARAM_NODE_20775: int = 604
        self.PARAM_NODE_20777: int = 605
        self.PARAM_NODE_20780: int = 606
        self.PARAM_NODE_20783: int = 607
        self.PARAM_NODE_20786: int = 608
        self.NODE_20789: int = 609
        self.PARAM_NODE_20797: int = 610
        self.PARAM_NODE_20799: int = 611
        self.NODE_20805: int = 612
        self.NODE_20810: int = 613
        self.PARAM_NODE_20818: int = 614
        self.PARAM_NODE_20821: int = 615
        self.PARAM_NODE_20824: int = 616
        self.NODE_20828: int = 617
        self.NODE_20833: int = 618
        self.NODE_20847: int = 619
        self.PARAM_NODE_20855: int = 620
        self.PARAM_NODE_20857: int = 621
        self.PARAM_NODE_20860: int = 622
        self.PARAM_NODE_20863: int = 623
        self.PARAM_NODE_20866: int = 624
        self.PARAM_NODE_</xsl:text><xsl:value-of select="$node20869"/><xsl:text>: int = 625
        self.NODE_20877: int = 626
        self.NODE_20882: int = 627
        self.NODE_20901: int = 628
        self.PARAM_NODE_20909: int = 629
        self.PARAM_NODE_20912: int = 630
        self.NODE_20915: int = 631
        self.PARAM_NODE_20923: int = 632
        self.PARAM_NODE_20926: int = 633
        self.NODE_20929: int = 634
        self.PARAM_NODE_20937: int = 635
        self.PARAM_NODE_20940: int = 636
        self.PARAM_NODE_20943: int = 637
        self.NODE_20947: int = 638
        self.PARAM_NODE_</xsl:text><xsl:value-of select="$node20955"/><xsl:text>: int = 639
        self.PARAM_NODE_20958: int = 640
        self.PARAM_NODE_20961: int = 641
        self.NODE_20965: int = 642
        self.PARAM_NODE_20973: int = 643
        self.PARAM_NODE_20975: int = 644
        self.PARAM_NODE_20978: int = 645
        self.PARAM_NODE_20981: int = 646
        self.PARAM_NODE_20984: int = 647
        self.PARAM_NODE_20987: int = 648
        self.NODE_20991: int = 649
        self.NODE_21014: int = 650
        self.NODE_21019: int = 651
        self.NODE_21037: int = 652
        self.PARAM_NODE_21045: int = 653
        self.PARAM_NODE_21047: int = 654
        self.PARAM_NODE_21050: int = 655
        self.NODE_</xsl:text><xsl:value-of select="$node21053"/><xsl:text>: int = 656
        self.PARAM_NODE_21061: int = 657
        self.PARAM_NODE_21064: int = 658
        self.PARAM_NODE_21067: int = 659
        self.NODE_21072: int = 660
        self.NODE_21095: int = 661
        self.NODE_21100: int = 662
        self.PARAM_NODE_21108: int = 663
        self.PARAM_NODE_21111: int = 664
        self.PARAM_NODE_21114: int = 665
        self.NODE_</xsl:text><xsl:value-of select="$node21119"/><xsl:text>: int = 666
        self.NODE_21142: int = 667
        self.NODE_21172: int = 668
        self.NODE_21177: int = 669
        self.NODE_21179: int = 670
        self.NODE_21198: int = 671
        self.NODE_21224: int = 672
        self.PARAM_NODE_21232: int = 673
        self.PARAM_NODE_21234: int = 674
        self.PARAM_NODE_21237: int = 675
        self.NODE_21241: int = 676
        self.NODE_21267: int = 677
        self.NODE_21272: int = 678
        self.PARAM_NODE_21280: int = 679
        self.PARAM_NODE_21283: int = 680
        self.PARAM_NODE_21286: int = 681
        self.NODE_21290: int = 682
        self.PARAM_NODE_21298: int = 683
        self.PARAM_NODE_21301: int = 684
        self.PARAM_NODE_21304: int = 685
        self.NODE_22250: int = 686
        self.NODE_22255: int = 687
        self.NODE_22266: int = 688
        self.PARAM_NODE_22274: int = 689
        self.PARAM_NODE_22277: int = 690
        self.PARAM_NODE_22280: int = 691
        self.NODE_22284: int = 692
        self.PARAM_NODE_22292: int = 693
        self.PARAM_NODE_22295: int = 694
        self.PARAM_NODE_22298: int = 695
        self.NODE_22302: int = 696
        self.PARAM_NODE_22310: int = 697
        self.PARAM_NODE_22313: int = 698
        self.PARAM_NODE_22316: int = 699
        self.NODE_22320: int = 700
        self.PARAM_NODE_22328: int = 701
        self.PARAM_NODE_22331: int = 702
        self.PARAM_NODE_22334: int = 703
        self.NODE_22338: int = 704
        self.PARAM_NODE_22346: int = 705
        self.PARAM_NODE_22349: int = 706
        self.PARAM_NODE_22352: int = 707
        self.NODE_22357: int = 708
        self.NODE_22387: int = 709
        self.NODE_22392: int = 710
        self.NODE_22406: int = 711
        self.PARAM_NODE_22414: int = 712
        self.PARAM_NODE_22416: int = 713
        self.PARAM_NODE_22419: int = 714
        self.NODE_22424: int = 715
        self.NODE_22429: int = 716
        self.NODE_22440: int = 717
        self.PARAM_NODE_22448: int = 718
        self.PARAM_NODE_22450: int = 719
        self.PARAM_NODE_22453: int = 720
        self.MAX_NODES: int = 721
        self.nodeArray: list[GDNode] = [None] * (self.MAX_NODES)
        self.channelSoundArray: list[BasicArrayList] = [None] * (16)
        self.SPRITE: str = "Sprite"
        self.TEXTOBJECT__TEXT: str = "TextObject::Text"
        self.eventListenerInterfaceLastPoint: GDMotionGestureEventListener = GDMotionGestureEventListener.NULL_GD_MOTION_GESTURE_EVENT_LISTENER
        self.scoreLong: int = 0
        self.difficultyNominator: int = 1000
        self.defaultDenominator: int = 1000
        self.controlsTimeoutTime: int = -1
        self.player_hold_num0_key: str = self.stringUtil.EMPTY_STRING
        self.player_turnright_key: str = self.stringUtil.EMPTY_STRING
        self.player_turnleft_key: str = self.stringUtil.EMPTY_STRING
        self.tempGameLayerArray: list[GDGameLayer] = [None] * (51)
        self.creationIndex: list[int] = [0] * (26)
        if "layerManagerEventListener" not in vars(self): self.layerManagerEventListener: LayerManagerEventListener = None
    

    @staticmethod
    def getInstance() -&gt; GDGameGlobals:
        return GDGameGlobals.instance
    

    def __init__(self) -&gt; None:
        __class__._java_defaults(self)
        from org.allbinary.layer.AllBinaryLayer import AllBinaryLayer
        from org.allbinary.layer.event.LayerManagerEvent import LayerManagerEvent
        from org.allbinary.layer.event.LayerManagerEventHandler import LayerManagerEventHandler
        from org.allbinary.util.BasicArrayListD import BasicArrayListD
        super().__init__()
        __class__._init_fields(self)
        self.logUtil.putF(self.commonStrings.START, self, self.commonStrings.CONSTRUCTOR)
        size: int = len(self.channelSoundArray)
        for index in range(0, size):
            self.channelSoundArray.__setitem__(index, BasicArrayListD())
        layerManagerEventHandler: LayerManagerEventHandler = LayerManagerEventHandler.getInstance()
        @java_inherited_overloads
        class GlobalsLayerManagerEventListener(LayerManagerEventListener):
            def _java_defaults(self):
                vars(self).setdefault("gdGameGlobals", None)

            def _init_fields(self) -&gt; None:
                if "gdGameGlobals" not in vars(self): self.gdGameGlobals: GDGameGlobals = None
            

            def __init__(self, gdGameGlobals: GDGameGlobals) -&gt; None:
                __class__._java_defaults(self)
                super().__init__()
                __class__._init_fields(self)
                self.gdGameGlobals = gdGameGlobals
            

            # throws Exception
            def onDeleteLayerManagerEvent(self, layerManagerEvent: LayerManagerEvent) -&gt; None:
                from org.allbinary.layer.AllBinaryLayer import AllBinaryLayer
                from org.allbinary.layer.event.LayerManagerEvent import LayerManagerEvent
                layerInterface: AllBinaryLayer = layerManagerEvent.getLayerInterface()
                self.gdGameGlobals.layerManagerEventListenerRemove(layerInterface)
</xsl:text>
</xsl:template>

<xsl:template name="fragment7">
<xsl:text>        self.layerManagerEventListener = java_new_inner(self, GlobalsLayerManagerEventListener, self)
        layerManagerEventHandler.addListener(self.layerManagerEventListener)
        self.logUtil.putF(self.commonStrings.END, self, self.commonStrings.CONSTRUCTOR)
    

    def layerManagerEventListenerRemove(self, layerInterface: AllBinaryLayer) -&gt; None:
        from org.allbinary.layer.AllBinaryLayer import AllBinaryLayer
        pass
    

    def reset(self) -&gt; None:
        pass
    

    def VariableString(self, string: str) -&gt; str:
        return string
# from javax.microedition.lcdui.Font import Font
# from javax.microedition.lcdui.Graphics import Graphics
# from org.json.me.JSONArray import JSONArray
# from org.json.me.JSONObject import JSONObject
# from org.json.me.JSONTokener import JSONTokener
# from org.allbinary.AndroidUtil import AndroidUtil
# from org.allbinary.game.layout.GDConfig import GDConfig
# from org.allbinary.game.layer.SWTUtil import SWTUtil
# from org.allbinary.animation.text.CustomTextAnimation import CustomTextAnimation
# from org.allbinary.game.identification.Group import Group
# from org.allbinary.game.identification.GroupFactory import GroupFactory
# from org.allbinary.game.input.GameInputProcessor import GameInputProcessor
# from org.allbinary.game.input.InputFactory import InputFactory
# from org.allbinary.game.layer.GDGameLayerStrings import GDGameLayerStrings
# from org.allbinary.game.layer.GDGameLayer import GDGameLayer
# from org.allbinary.game.layer.special.GDConditionWithGroupActions import GDConditionWithGroupActions
# from org.allbinary.game.layout.GDNode import GDNode
# from org.allbinary.game.layer.special.TempGameLayerUtil import TempGameLayerUtil
# from org.allbinary.game.layout.GDObject import GDObject
# from org.allbinary.game.layer.behavior.DestroyOutsideBehavior import DestroyOutsideBehavior
# from org.allbinary.game.layer.behavior.GDBehavior import GDBehavior
# from org.allbinary.game.rand.MyRandomFactory import MyRandomFactory
# from org.allbinary.game.score.HighScoresHelper2 import HighScoresHelper2
# from org.allbinary.game.score.HighScoresHelperBase import HighScoresHelperBase
# from org.allbinary.graphics.color.BasicColor import BasicColor
# from org.allbinary.graphics.color.SmallBasicColorCacheFactory import SmallBasicColorCacheFactory
# from org.allbinary.graphics.color.BasicColorUtil import BasicColorUtil
# from org.allbinary.graphics.GPoint import GPoint
# from org.allbinary.graphics.PointFactory import PointFactory
# from org.allbinary.graphics.Rectangle import Rectangle
# from org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton import GameTickDisplayInfoSingleton
# from org.allbinary.input.motion.gesture.observer.BaseMotionGestureEventListener import BaseMotionGestureEventListener
# from org.allbinary.input.motion.gesture.observer.GDMotionGestureEventListener import GDMotionGestureEventListener
# from org.allbinary.layer.AllBinaryLayer import AllBinaryLayer
# from org.allbinary.layer.event.LayerManagerEvent import LayerManagerEvent
# from org.allbinary.layer.event.LayerManagerEventHandler import LayerManagerEventHandler
# from org.allbinary.logic.string.StringUtil import StringUtil
# from org.allbinary.string.CommonStrings import CommonStrings
# from org.allbinary.logic.string.StringMaker import StringMaker
# from org.allbinary.logic.util.event.EventListenerInterface import EventListenerInterface
# from org.allbinary.logic.io.file.FileSystem import FileSystem
# from org.allbinary.logic.communication.log.LogUtil import LogUtil
# from org.allbinary.media.audio.Sound import Sound
# from org.allbinary.time.TimeDelayHelper import TimeDelayHelper
# from org.allbinary.util.ArrayUtil import ArrayUtil
# from org.allbinary.util.BasicArrayList import BasicArrayList
# from org.allbinary.util.BasicArrayListD import BasicArrayListD
# from org.allbinary.TsUtil import TsUtil


def _GDGameGlobals_instance() -&gt; object:
    return GDGameGlobals()

lazy_static(GDGameGlobals, "instance", _GDGameGlobals_instance)

</xsl:text>
</xsl:template>
</xsl:stylesheet>
