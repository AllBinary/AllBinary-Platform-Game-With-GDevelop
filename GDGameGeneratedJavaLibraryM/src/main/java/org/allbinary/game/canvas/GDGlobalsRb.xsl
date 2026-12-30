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
<xsl:when test="true()"><xsl:call-template name="fragment0"/><xsl:call-template name="fragment1"/><xsl:call-template name="fragment2"/><xsl:call-template name="fragment3"/><xsl:call-template name="fragment4"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDGlobals</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>#game
# Generated Code Do Not Modify
# frozen_string_literal: false
# package org.allbinary.game.canvas

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"
require "org/allbinary/layer/event/LayerManagerEventListener"
require "org/allbinary/game/canvas/GDGlobals"

module ::Org; module Allbinary; module Game; module Canvas

#GameGlobals name=</xsl:text><xsl:value-of select="/game/properties/name"/><xsl:text>
class GDGameGlobals &lt; GDGlobals
    attr_accessor :logUtil, :stringUtil, :basicColorUtil, :smallBasicColorCacheFactory, :gameLayerStrings, :highScoresHelper, :NODE_106, :NODE_7074, :NODE_</xsl:text><xsl:value-of select="$node17091"/><xsl:text>, :NODE_</xsl:text><xsl:value-of select="$node17114"/><xsl:text>, :NODE_</xsl:text><xsl:value-of select="$node17119"/><xsl:text>, :NODE_</xsl:text><xsl:value-of select="$node17130"/><xsl:text>, :PARAM_NODE_17138, :PARAM_NODE_17140, :NODE_</xsl:text><xsl:value-of select="$node17144"/><xsl:text>, :PARAM_NODE_17152, :PARAM_NODE_17154, :NODE_</xsl:text><xsl:value-of select="$node17158"/><xsl:text>, :PARAM_NODE_17166, :PARAM_NODE_17169, :PARAM_NODE_17172, :NODE_</xsl:text><xsl:value-of select="$node17176"/><xsl:text>, :PARAM_NODE_17184, :PARAM_NODE_17187, :PARAM_NODE_17190, :NODE_</xsl:text><xsl:value-of select="$node17194"/><xsl:text>, :PARAM_NODE_17202, :PARAM_NODE_17205, :PARAM_NODE_17208, :NODE_</xsl:text><xsl:value-of select="$node17212"/><xsl:text>, :PARAM_NODE_17220, :PARAM_NODE_17223, :PARAM_NODE_17226, :NODE_</xsl:text><xsl:value-of select="$node17230"/><xsl:text>, :PARAM_NODE_17238, :PARAM_NODE_17241, :PARAM_NODE_17244, :NODE_</xsl:text><xsl:value-of select="$node17248"/><xsl:text>, :PARAM_NODE_17256, :PARAM_NODE_17259, :PARAM_NODE_17262, :NODE_</xsl:text><xsl:value-of select="$node17266"/><xsl:text>, :PARAM_NODE_17274, :PARAM_NODE_17277, :PARAM_NODE_17280, :NODE_</xsl:text><xsl:value-of select="$node17284"/><xsl:text>, :PARAM_NODE_17292, :PARAM_NODE_17295, :PARAM_NODE_17298, :NODE_</xsl:text><xsl:value-of select="$node17302"/><xsl:text>, :PARAM_NODE_17310, :PARAM_NODE_17313, :PARAM_NODE_17316, :NODE_</xsl:text><xsl:value-of select="$node17320"/><xsl:text>, :PARAM_NODE_17328, :PARAM_NODE_17331, :PARAM_NODE_17334, :NODE_</xsl:text><xsl:value-of select="$node17338"/><xsl:text>, :PARAM_NODE_17346, :PARAM_NODE_17349, :PARAM_NODE_17352, :NODE_</xsl:text><xsl:value-of select="$node17356"/><xsl:text>, :NODE_</xsl:text><xsl:value-of select="$node17386"/><xsl:text>, :NODE_</xsl:text><xsl:value-of select="$node17416"/><xsl:text>, :NODE_</xsl:text><xsl:value-of select="$node17421"/><xsl:text>, :PARAM_NODE_17429, :PARAM_NODE_17432, :PARAM_NODE_17435, :NODE_</xsl:text><xsl:value-of select="$node17439"/><xsl:text>, :PARAM_NODE_17447, :PARAM_NODE_17450, :PARAM_NODE_17453, :NODE_</xsl:text><xsl:value-of select="$node17461"/><xsl:text>, :NODE_</xsl:text><xsl:value-of select="$node17466"/><xsl:text>, :PARAM_NODE_17474, :PARAM_NODE_17477, :PARAM_NODE_17480, :NODE_</xsl:text><xsl:value-of select="$node17484"/><xsl:text>, :PARAM_NODE_17492, :PARAM_NODE_17495, :PARAM_NODE_17498, :NODE_</xsl:text><xsl:value-of select="$node17506"/><xsl:text>, :NODE_</xsl:text><xsl:value-of select="$node17511"/><xsl:text>, :PARAM_NODE_17519, :PARAM_NODE_17522, :PARAM_NODE_17525, :NODE_</xsl:text><xsl:value-of select="$node17529"/><xsl:text>, :PARAM_NODE_17537, :PARAM_NODE_17540, :PARAM_NODE_17543, :NODE_</xsl:text><xsl:value-of select="$node17551"/><xsl:text>, :NODE_</xsl:text><xsl:value-of select="$node17556"/><xsl:text>, :PARAM_NODE_17564, :PARAM_NODE_17567, :PARAM_NODE_17570, :NODE_</xsl:text><xsl:value-of select="$node17574"/><xsl:text>, :PARAM_NODE_17582, :PARAM_NODE_17585, :PARAM_NODE_17588, :NODE_</xsl:text><xsl:value-of select="$node17596"/><xsl:text>, :NODE_</xsl:text><xsl:value-of select="$node17626"/><xsl:text>, :NODE_17634, :PARAM_NODE_17642, :PARAM_NODE_17644, :PARAM_NODE_17647, :PARAM_NODE_17650, :PARAM_NODE_17653, :NODE_17658, :NODE_17688, :NODE_17699, :PARAM_NODE_17707, :PARAM_NODE_17709, :PARAM_NODE_17712, :PARAM_NODE_17715, :PARAM_NODE_17718, :NODE_17722, :NODE_17727, :PARAM_NODE_17735, :PARAM_NODE_17738, :PARAM_NODE_17741, :PARAM_NODE_17744, :NODE_17748, :PARAM_NODE_17756, :PARAM_NODE_17759, :PARAM_NODE_17762, :PARAM_NODE_</xsl:text><xsl:value-of select="$node17765"/><xsl:text>, :NODE_17773, :NODE_17778, :PARAM_NODE_17786, :PARAM_NODE_17789, :PARAM_NODE_17792, :NODE_17801, :NODE_17831, :NODE_</xsl:text><xsl:value-of select="$node17836"/><xsl:text>, :PARAM_NODE_17844, :PARAM_NODE_17846, :PARAM_NODE_17849, :PARAM_NODE_17852, :PARAM_NODE_17855, :NODE_17859, :NODE_17864, :PARAM_NODE_17872, :PARAM_NODE_17875, :PARAM_NODE_17878, :PARAM_NODE_17881, :NODE_17885, :PARAM_NODE_17893, :PARAM_NODE_17896, :PARAM_NODE_17899, :PARAM_NODE_17902, :NODE_17910, :NODE_17915, :PARAM_NODE_17923, :PARAM_NODE_17926, :PARAM_NODE_17929, :NODE_17933, :PARAM_NODE_17941, :PARAM_NODE_17944, :PARAM_NODE_17947, :NODE_17956, :NODE_17961, :NODE_17979, :NODE_17981, :NODE_</xsl:text><xsl:value-of select="$node18005"/><xsl:text>, :PARAM_NODE_18013, :PARAM_NODE_18015, :PARAM_NODE_18018, :PARAM_NODE_18021, :PARAM_NODE_18024, :NODE_18027, :PARAM_NODE_18035, :PARAM_NODE_18038, :PARAM_NODE_18041, :NODE_18045, :PARAM_NODE_18053, :PARAM_NODE_18055, :PARAM_NODE_18058, :PARAM_NODE_18061, :PARAM_NODE_18064, :NODE_18067, :PARAM_NODE_18075, :PARAM_NODE_18078, :PARAM_NODE_18081, :NODE_18085, :PARAM_NODE_18093, :PARAM_NODE_18095, :PARAM_NODE_18098, :PARAM_NODE_</xsl:text><xsl:value-of select="$node18101"/><xsl:text>, :PARAM_NODE_18104, :NODE_18107, :PARAM_NODE_18115, :PARAM_NODE_18118, :PARAM_NODE_18121, :NODE_18127, :NODE_18132, :PARAM_NODE_18140, :PARAM_NODE_18143, :PARAM_NODE_18146, :NODE_18150, :PARAM_NODE_18158, :PARAM_NODE_</xsl:text><xsl:value-of select="$node18161"/><xsl:text>, :PARAM_NODE_18164, :NODE_18168, :PARAM_NODE_18176, :PARAM_NODE_</xsl:text><xsl:value-of select="$node18179"/><xsl:text>, :PARAM_NODE_18182, :NODE_18188, :NODE_18211, :NODE_18241, :NODE_18246, :NODE_18264, :PARAM_NODE_18272, :PARAM_NODE_</xsl:text><xsl:value-of select="$node18275"/><xsl:text>, :PARAM_NODE_18278, :NODE_18282, :PARAM_NODE_18290, :PARAM_NODE_</xsl:text><xsl:value-of select="$node18293"/><xsl:text>, :PARAM_NODE_18296, :NODE_18301, :NODE_18306, :NODE_18324, :PARAM_NODE_18332, :PARAM_NODE_18334, :NODE_18338, :PARAM_NODE_18346, :NODE_18350, :PARAM_NODE_18358, :NODE_18362, :PARAM_NODE_18370, :NODE_18375, :NODE_18380, :NODE_18397, :NODE_18402, :PARAM_NODE_18410, :PARAM_NODE_18413, :PARAM_NODE_18416, :NODE_18420, :PARAM_NODE_18428, :PARAM_NODE_18431, :PARAM_NODE_18434, :NODE_18438, :PARAM_NODE_18446, :PARAM_NODE_18449, :PARAM_NODE_18452, :NODE_18456, :NODE_18461, :NODE_18463, :NODE_18481, :NODE_18506, :PARAM_NODE_18514, :PARAM_NODE_18516, :PARAM_NODE_18519, :PARAM_NODE_18522, :PARAM_NODE_18525, :NODE_18528, :PARAM_NODE_18536, :PARAM_NODE_18539, :PARAM_NODE_18542, :NODE_18551, :NODE_</xsl:text><xsl:value-of select="$node18556"/><xsl:text>, :PARAM_NODE_18564, :PARAM_NODE_18567, :PARAM_NODE_18570, :NODE_18574, :PARAM_NODE_18582, :PARAM_NODE_18585, :PARAM_NODE_18588, :NODE_18592, :PARAM_NODE_18600, :PARAM_NODE_18603, :PARAM_NODE_18606, :NODE_18610, :NODE_18615, :NODE_18617, :NODE_18635, :NODE_18660, :PARAM_NODE_18668, :PARAM_NODE_18670, :PARAM_NODE_18673, :PARAM_NODE_18676, :PARAM_NODE_18679, :NODE_18682, :PARAM_NODE_18690, :PARAM_NODE_18693, :PARAM_NODE_18696, :NODE_18701, :NODE_18711, :NODE_18716, :PARAM_NODE_18724, :PARAM_NODE_18727, :PARAM_NODE_18730, :NODE_18734, :PARAM_NODE_18742, :PARAM_NODE_</xsl:text><xsl:value-of select="$node18745"/><xsl:text>, :PARAM_NODE_18748, :NODE_18752, :PARAM_NODE_18760, :PARAM_NODE_18763, :PARAM_NODE_18766, :NODE_18770, :NODE_18775, :NODE_18777, :NODE_18795, :NODE_</xsl:text><xsl:value-of select="$node18820"/><xsl:text>, :PARAM_NODE_18828, :PARAM_NODE_</xsl:text><xsl:value-of select="$node18830"/><xsl:text>, :PARAM_NODE_18833, :PARAM_NODE_18836, :PARAM_NODE_18839, :NODE_18842, :PARAM_NODE_18850, :PARAM_NODE_18853, :PARAM_NODE_18856, :NODE_18860, :PARAM_NODE_18868, :PARAM_NODE_18870, :PARAM_NODE_18873, :PARAM_NODE_18876, :PARAM_NODE_18879, :PARAM_NODE_18882, :NODE_18890, :NODE_18895, :PARAM_NODE_18903, :PARAM_NODE_18905, :NODE_18909, :PARAM_NODE_18917, :PARAM_NODE_18919, :PARAM_NODE_18922, :PARAM_NODE_18925, :PARAM_NODE_18928, :PARAM_NODE_18931, :NODE_18935, :NODE_18965, :NODE_18970, :NODE_18975, :NODE_18993, :PARAM_NODE_19001, :PARAM_NODE_19004, :PARAM_NODE_19007, :NODE_19011, :PARAM_NODE_19019, :PARAM_NODE_19022, :PARAM_NODE_19025, :NODE_19029, :NODE_19034, :NODE_19052, :PARAM_NODE_19060, :PARAM_NODE_19063, :PARAM_NODE_19066, :NODE_19072, :NODE_19077, :NODE_19095, :PARAM_NODE_19103, :PARAM_NODE_19106, :PARAM_NODE_19109, :NODE_19113, :PARAM_NODE_19121, :PARAM_NODE_19124, :PARAM_NODE_19127, :NODE_19136, :NODE_19166, :NODE_19171, :NODE_19190, :PARAM_NODE_19198, :PARAM_NODE_19201, :NODE_19206, :NODE_19236, :NODE_19241, :NODE_19259, :PARAM_NODE_19267, :PARAM_NODE_19270, :PARAM_NODE_19273, :NODE_19277, :PARAM_NODE_19285, :PARAM_NODE_19288, :PARAM_NODE_19291, :NODE_19296, :NODE_19301, :NODE_19319, :PARAM_NODE_19327, :PARAM_NODE_19330, :PARAM_NODE_19333, :NODE_19337, :PARAM_NODE_19345, :PARAM_NODE_19348, :PARAM_NODE_19351, :NODE_19356, :NODE_19361, :NODE_19379, :PARAM_NODE_19387, :PARAM_NODE_19390, :PARAM_NODE_19393, :NODE_19397, :PARAM_NODE_19405, :PARAM_NODE_19408, :PARAM_NODE_19411, :NODE_19416, :NODE_19421, :NODE_19439, :PARAM_NODE_</xsl:text><xsl:value-of select="$node19447"/><xsl:text>, :PARAM_NODE_19450, :PARAM_NODE_19453, :NODE_19457, :PARAM_NODE_19465, :PARAM_NODE_19468, :PARAM_NODE_19471, :NODE_19476, :NODE_19481, :NODE_19499, :PARAM_NODE_</xsl:text><xsl:value-of select="$node19507"/><xsl:text>, :PARAM_NODE_19510, :PARAM_NODE_19513, :NODE_19517, :PARAM_NODE_19525, :PARAM_NODE_19528, :PARAM_NODE_</xsl:text><xsl:value-of select="$node19531"/><xsl:text>, :NODE_</xsl:text><xsl:value-of select="$node19536"/><xsl:text>, :NODE_19559, :NODE_19564, :NODE_19578, :PARAM_NODE_19586, :PARAM_NODE_19588, :NODE_19592, :PARAM_NODE_19600, :PARAM_NODE_</xsl:text><xsl:value-of select="$node19603"/><xsl:text>, :NODE_19606, :PARAM_NODE_19614, :PARAM_NODE_19617, :NODE_19620, :PARAM_NODE_19628, :PARAM_NODE_19631, :NODE_19634, :PARAM_NODE_19642, :PARAM_NODE_19645, :PARAM_NODE_19648, :NODE_19652, :NODE_19657, :NODE_19676, :NODE_19681, :NODE_19699, :PARAM_NODE_19707, :PARAM_NODE_</xsl:text><xsl:value-of select="$node19710"/><xsl:text>, :PARAM_NODE_19713, :NODE_19719, :NODE_19724, :NODE_19743, :NODE_19748, :NODE_</xsl:text><xsl:value-of select="$node19766"/><xsl:text>, :PARAM_NODE_19774, :PARAM_NODE_19777, :PARAM_NODE_</xsl:text><xsl:value-of select="$node19780"/><xsl:text>, :NODE_19786, :NODE_19791, :NODE_19810, :NODE_19815, :NODE_19833, :PARAM_NODE_19841, :PARAM_NODE_19843, :PARAM_NODE_19846, :PARAM_NODE_19849, :PARAM_NODE_19852, :NODE_19855, :PARAM_NODE_19863, :PARAM_NODE_</xsl:text><xsl:value-of select="$node19865"/><xsl:text>, :PARAM_NODE_19868, :PARAM_NODE_19871, :PARAM_NODE_19874, :PARAM_NODE_19877, :NODE_19883, :NODE_19906, :NODE_19911, :NODE_19925, :NODE_19930, :NODE_19948, :PARAM_NODE_19956, :PARAM_NODE_19959, :PARAM_NODE_19962, :NODE_19968, :NODE_19973, :NODE_19987, :NODE_19992, :NODE_20010, :PARAM_NODE_20018, :PARAM_NODE_20021, :PARAM_NODE_20024, :NODE_20030, :NODE_20035, :NODE_20049, :NODE_20054, :NODE_20072, :PARAM_NODE_20080, :PARAM_NODE_20082, :PARAM_NODE_20085, :PARAM_NODE_20088, :PARAM_NODE_20091, :NODE_20094, :PARAM_NODE_20102, :PARAM_NODE_20104, :PARAM_NODE_20107, :PARAM_NODE_20110, :PARAM_NODE_</xsl:text><xsl:value-of select="$node20113"/><xsl:text>, :PARAM_NODE_20116, :NODE_20121, :NODE_20144, :NODE_20149, :NODE_20168, :PARAM_NODE_20176, :PARAM_NODE_20179, :NODE_20182, :PARAM_NODE_20190, :PARAM_NODE_20193, :NODE_20196, :PARAM_NODE_20204, :PARAM_NODE_20207, :PARAM_NODE_20210, :NODE_</xsl:text><xsl:value-of select="$node20214"/><xsl:text>, :PARAM_NODE_20222, :PARAM_NODE_20225, :PARAM_NODE_20228, :NODE_20232, :PARAM_NODE_20240, :PARAM_NODE_20242, :PARAM_NODE_20245, :PARAM_NODE_20248, :PARAM_NODE_20251, :PARAM_NODE_20254, :NODE_20258, :NODE_20263, :NODE_20282, :PARAM_NODE_20290, :PARAM_NODE_20293, :NODE_20296, :PARAM_NODE_20304, :PARAM_NODE_20307, :NODE_</xsl:text><xsl:value-of select="$node20310"/><xsl:text>, :PARAM_NODE_20318, :PARAM_NODE_20321, :PARAM_NODE_20324, :NODE_20328, :PARAM_NODE_20336, :PARAM_NODE_20338, :PARAM_NODE_20341, :PARAM_NODE_20344, :PARAM_NODE_20347, :PARAM_NODE_20350, :NODE_20354, :NODE_20359, :NODE_20378, :PARAM_NODE_20386, :PARAM_NODE_20389, :NODE_20392, :PARAM_NODE_20400, :PARAM_NODE_</xsl:text><xsl:value-of select="$node20403"/><xsl:text>, :NODE_20406, :PARAM_NODE_20414, :PARAM_NODE_20416, :PARAM_NODE_20419, :PARAM_NODE_20422, :PARAM_NODE_20425, :PARAM_NODE_20428, :NODE_20432, :NODE_20437, :PARAM_NODE_20445, :PARAM_NODE_20448, :PARAM_NODE_20451, :NODE_20455, :NODE_20460, :NODE_20478, :PARAM_NODE_20486, :PARAM_NODE_20489, :NODE_20497, :NODE_20520, :NODE_20525, :PARAM_NODE_20533, :PARAM_NODE_20536, :PARAM_NODE_20539, :NODE_20543, :NODE_20548, :NODE_20566, :PARAM_NODE_20574, :PARAM_NODE_</xsl:text><xsl:value-of select="$node20577"/><xsl:text>, :NODE_20580, :PARAM_NODE_20588, :PARAM_NODE_20591, :PARAM_NODE_20594, :NODE_20603, :NODE_20608, :NODE_20627, :PARAM_NODE_20635, :PARAM_NODE_20638, :NODE_20641, :PARAM_NODE_20649, :PARAM_NODE_20652, :NODE_20655, :PARAM_NODE_20663, :PARAM_NODE_20666, :PARAM_NODE_20669, :NODE_20673, :PARAM_NODE_20681, :PARAM_NODE_</xsl:text><xsl:value-of select="$node20683"/><xsl:text>, :PARAM_NODE_20686, :PARAM_NODE_20689, :PARAM_NODE_20692, :PARAM_NODE_20695, :NODE_20699, :NODE_20722, :NODE_20727, :NODE_20744, :NODE_20749, :NODE_20767, :PARAM_NODE_20775, :PARAM_NODE_20777, :PARAM_NODE_20780, :PARAM_NODE_20783, :PARAM_NODE_20786, :NODE_20789, :PARAM_NODE_20797, :PARAM_NODE_20799, :NODE_20805, :NODE_20810, :PARAM_NODE_20818, :PARAM_NODE_20821, :PARAM_NODE_20824, :NODE_20828, :NODE_20833, :NODE_20847, :PARAM_NODE_20855, :PARAM_NODE_20857, :PARAM_NODE_20860, :PARAM_NODE_20863, :PARAM_NODE_20866, :PARAM_NODE_</xsl:text><xsl:value-of select="$node20869"/><xsl:text>, :NODE_20877, :NODE_20882, :NODE_20901, :PARAM_NODE_20909, :PARAM_NODE_20912, :NODE_20915, :PARAM_NODE_20923, :PARAM_NODE_20926, :NODE_20929, :PARAM_NODE_20937, :PARAM_NODE_20940, :PARAM_NODE_20943, :NODE_20947, :PARAM_NODE_</xsl:text><xsl:value-of select="$node20955"/><xsl:text>, :PARAM_NODE_20958, :PARAM_NODE_20961, :NODE_20965, :PARAM_NODE_20973, :PARAM_NODE_20975, :PARAM_NODE_20978, :PARAM_NODE_20981, :PARAM_NODE_20984, :PARAM_NODE_20987, :NODE_20991, :NODE_21014, :NODE_21019, :NODE_21037, :PARAM_NODE_21045, :PARAM_NODE_21047, :PARAM_NODE_21050, :NODE_</xsl:text><xsl:value-of select="$node21053"/><xsl:text>, :PARAM_NODE_21061, :PARAM_NODE_21064, :PARAM_NODE_21067, :NODE_21072, :NODE_21095, :NODE_21100, :PARAM_NODE_21108, :PARAM_NODE_21111, :PARAM_NODE_21114, :NODE_</xsl:text><xsl:value-of select="$node21119"/><xsl:text>, :NODE_21142, :NODE_21172, :NODE_21177, :NODE_21179, :NODE_21198, :NODE_21224, :PARAM_NODE_21232, :PARAM_NODE_21234, :PARAM_NODE_21237, :NODE_21241, :NODE_21267, :NODE_21272, :PARAM_NODE_21280, :PARAM_NODE_21283, :PARAM_NODE_21286, :NODE_21290, :PARAM_NODE_21298, :PARAM_NODE_21301, :PARAM_NODE_21304, :NODE_22250, :NODE_22255, :NODE_22266, :PARAM_NODE_22274, :PARAM_NODE_22277, :PARAM_NODE_22280, :NODE_22284, :PARAM_NODE_22292, :PARAM_NODE_22295, :PARAM_NODE_22298, :NODE_22302, :PARAM_NODE_22310, :PARAM_NODE_22313, :PARAM_NODE_22316, :NODE_22320, :PARAM_NODE_22328, :PARAM_NODE_22331, :PARAM_NODE_22334, :NODE_22338, :PARAM_NODE_22346, :PARAM_NODE_22349, :PARAM_NODE_22352, :NODE_22357, :NODE_22387, :NODE_22392, :NODE_22406, :PARAM_NODE_22414, :PARAM_NODE_22416, :PARAM_NODE_22419, :NODE_22424, :NODE_22429, :NODE_22440, :PARAM_NODE_22448, :PARAM_NODE_22450, :PARAM_NODE_22453, :MAX_NODES, :nodeArray, :channelSoundArray, :SPRITE, :TEXTOBJECT__TEXT, :eventListenerInterfaceLastPoint, :scoreLong, :difficultyNominator, :defaultDenominator, :controlsTimeoutTime, :player_hold_num0_key, :player_turnright_key, :player_turnleft_key, :tempGameLayerArray, :creationIndex, :layerManagerEventListener
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>class GlobalsLayerManagerEventListener &lt; ::Org::Allbinary::Layer::Event::LayerManagerEventListener
            attr_accessor :gdGameGlobals

            def jfields_org_allbinary_game_canvas_GDGameGlobals_GlobalsLayerManagerEventListener
                @gdGameGlobals = nil unless instance_variable_defined?(:@gdGameGlobals)
            end
            

            def initialize(gdGameGlobals)
                super()
                jfields_org_allbinary_game_canvas_GDGameGlobals_GlobalsLayerManagerEventListener
                @gdGameGlobals = gdGameGlobals
            end
            

            # throws Exception
            def onDeleteLayerManagerEvent(layerManagerEvent)
                layerInterface = layerManagerEvent.getLayerInterface()
                @gdGameGlobals.layerManagerEventListenerRemove(layerInterface)
            end
            java_overload :onDeleteLayerManagerEvent, 1, -&gt; { [::Org::Allbinary::Layer::Event::LayerManagerEvent] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Layer::Event::LayerManagerEvent)) end
        end

    def jfields_org_allbinary_game_canvas_GDGameGlobals
        @logUtil = ::Org::Allbinary::Logic::Communication::Log::LogUtil.getInstance()
        @stringUtil = ::Org::Allbinary::Logic::StringPackage::StringUtil.getInstance()
        @basicColorUtil = ::Org::Allbinary::Graphics::Color::BasicColorUtil.getInstance()
        @smallBasicColorCacheFactory = ::Org::Allbinary::Graphics::Color::SmallBasicColorCacheFactory.getInstance()
        @gameLayerStrings = ::Org::Allbinary::Game::Layer::GDGameLayerStrings.getInstance()
        @highScoresHelper = ::Org::Allbinary::Game::Score::HighScoresHelper2.new()
        @NODE_106 = 0
        @NODE_7074 = 1
        @NODE_</xsl:text><xsl:value-of select="$node17091"/><xsl:text> = 2
        @NODE_</xsl:text><xsl:value-of select="$node17114"/><xsl:text> = 3
        @NODE_</xsl:text><xsl:value-of select="$node17119"/><xsl:text> = 4
        @NODE_</xsl:text><xsl:value-of select="$node17130"/><xsl:text> = 5
        @PARAM_NODE_17138 = 6
        @PARAM_NODE_17140 = 7
        @NODE_</xsl:text><xsl:value-of select="$node17144"/><xsl:text> = 8
        @PARAM_NODE_17152 = 9
        @PARAM_NODE_17154 = 10
        @NODE_</xsl:text><xsl:value-of select="$node17158"/><xsl:text> = 11
        @PARAM_NODE_17166 = 12
        @PARAM_NODE_17169 = 13
        @PARAM_NODE_17172 = 14
        @NODE_</xsl:text><xsl:value-of select="$node17176"/><xsl:text> = 15
        @PARAM_NODE_17184 = 16
        @PARAM_NODE_17187 = 17
        @PARAM_NODE_17190 = 18
        @NODE_</xsl:text><xsl:value-of select="$node17194"/><xsl:text> = 19
        @PARAM_NODE_17202 = 20
        @PARAM_NODE_17205 = 21
        @PARAM_NODE_17208 = 22
        @NODE_</xsl:text><xsl:value-of select="$node17212"/><xsl:text> = 23
        @PARAM_NODE_17220 = 24
        @PARAM_NODE_17223 = 25
        @PARAM_NODE_17226 = 26
        @NODE_</xsl:text><xsl:value-of select="$node17230"/><xsl:text> = 27
        @PARAM_NODE_17238 = 28
        @PARAM_NODE_17241 = 29
        @PARAM_NODE_17244 = 30
        @NODE_</xsl:text><xsl:value-of select="$node17248"/><xsl:text> = 31
        @PARAM_NODE_17256 = 32
        @PARAM_NODE_17259 = 33
        @PARAM_NODE_17262 = 34
        @NODE_</xsl:text><xsl:value-of select="$node17266"/><xsl:text> = 35
        @PARAM_NODE_17274 = 36
        @PARAM_NODE_17277 = 37
        @PARAM_NODE_17280 = 38
        @NODE_</xsl:text><xsl:value-of select="$node17284"/><xsl:text> = 39
        @PARAM_NODE_17292 = 40
        @PARAM_NODE_17295 = 41
        @PARAM_NODE_17298 = 42
        @NODE_</xsl:text><xsl:value-of select="$node17302"/><xsl:text> = 43
        @PARAM_NODE_17310 = 44
        @PARAM_NODE_17313 = 45
        @PARAM_NODE_17316 = 46
        @NODE_</xsl:text><xsl:value-of select="$node17320"/><xsl:text> = 47
        @PARAM_NODE_17328 = 48
        @PARAM_NODE_17331 = 49
        @PARAM_NODE_17334 = 50
        @NODE_</xsl:text><xsl:value-of select="$node17338"/><xsl:text> = 51
        @PARAM_NODE_17346 = 52
        @PARAM_NODE_17349 = 53
        @PARAM_NODE_17352 = 54
        @NODE_</xsl:text><xsl:value-of select="$node17356"/><xsl:text> = 55
        @NODE_</xsl:text><xsl:value-of select="$node17386"/><xsl:text> = 56
        @NODE_</xsl:text><xsl:value-of select="$node17416"/><xsl:text> = 57
        @NODE_</xsl:text><xsl:value-of select="$node17421"/><xsl:text> = 58
        @PARAM_NODE_17429 = 59
        @PARAM_NODE_17432 = 60
        @PARAM_NODE_17435 = 61
        @NODE_</xsl:text><xsl:value-of select="$node17439"/><xsl:text> = 62
        @PARAM_NODE_17447 = 63
        @PARAM_NODE_17450 = 64
        @PARAM_NODE_17453 = 65
        @NODE_</xsl:text><xsl:value-of select="$node17461"/><xsl:text> = 66
        @NODE_</xsl:text><xsl:value-of select="$node17466"/><xsl:text> = 67
        @PARAM_NODE_17474 = 68
        @PARAM_NODE_17477 = 69
        @PARAM_NODE_17480 = 70
        @NODE_</xsl:text><xsl:value-of select="$node17484"/><xsl:text> = 71
        @PARAM_NODE_17492 = 72
        @PARAM_NODE_17495 = 73
        @PARAM_NODE_17498 = 74
        @NODE_</xsl:text><xsl:value-of select="$node17506"/><xsl:text> = 75
        @NODE_</xsl:text><xsl:value-of select="$node17511"/><xsl:text> = 76
        @PARAM_NODE_17519 = 77
        @PARAM_NODE_17522 = 78
        @PARAM_NODE_17525 = 79
        @NODE_</xsl:text><xsl:value-of select="$node17529"/><xsl:text> = 80
        @PARAM_NODE_17537 = 81
        @PARAM_NODE_17540 = 82
        @PARAM_NODE_17543 = 83
        @NODE_</xsl:text><xsl:value-of select="$node17551"/><xsl:text> = 84
        @NODE_</xsl:text><xsl:value-of select="$node17556"/><xsl:text> = 85
        @PARAM_NODE_17564 = 86
        @PARAM_NODE_17567 = 87
        @PARAM_NODE_17570 = 88
        @NODE_</xsl:text><xsl:value-of select="$node17574"/><xsl:text> = 89
        @PARAM_NODE_17582 = 90
        @PARAM_NODE_17585 = 91
        @PARAM_NODE_17588 = 92
        @NODE_</xsl:text><xsl:value-of select="$node17596"/><xsl:text> = 93
        @NODE_</xsl:text><xsl:value-of select="$node17626"/><xsl:text> = 94
        @NODE_17634 = 95
        @PARAM_NODE_17642 = 96
        @PARAM_NODE_17644 = 97
        @PARAM_NODE_17647 = 98
        @PARAM_NODE_17650 = 99
        @PARAM_NODE_17653 = 100
        @NODE_17658 = 101
        @NODE_17688 = 102
        @NODE_17699 = 103
        @PARAM_NODE_17707 = 104
        @PARAM_NODE_17709 = 105
        @PARAM_NODE_17712 = 106
        @PARAM_NODE_17715 = 107
        @PARAM_NODE_17718 = 108
        @NODE_17722 = 109
        @NODE_17727 = 110
        @PARAM_NODE_17735 = 111
        @PARAM_NODE_17738 = 112
        @PARAM_NODE_17741 = 113
        @PARAM_NODE_17744 = 114
        @NODE_17748 = 115
        @PARAM_NODE_17756 = 116
        @PARAM_NODE_17759 = 117
        @PARAM_NODE_17762 = 118
        @PARAM_NODE_</xsl:text><xsl:value-of select="$node17765"/><xsl:text> = 119
        @NODE_17773 = 120
        @NODE_17778 = 121
        @PARAM_NODE_17786 = 122
        @PARAM_NODE_17789 = 123
        @PARAM_NODE_17792 = 124
        @NODE_17801 = 125
        @NODE_17831 = 126
        @NODE_</xsl:text><xsl:value-of select="$node17836"/><xsl:text> = 127
        @PARAM_NODE_17844 = 128
        @PARAM_NODE_17846 = 129
        @PARAM_NODE_17849 = 130
        @PARAM_NODE_17852 = 131
        @PARAM_NODE_17855 = 132
        @NODE_17859 = 133
        @NODE_17864 = 134
        @PARAM_NODE_17872 = 135
        @PARAM_NODE_17875 = 136
        @PARAM_NODE_17878 = 137
        @PARAM_NODE_17881 = 138
        @NODE_17885 = 139
        @PARAM_NODE_17893 = 140
        @PARAM_NODE_17896 = 141
        @PARAM_NODE_17899 = 142
        @PARAM_NODE_17902 = 143
        @NODE_17910 = 144
        @NODE_17915 = 145
        @PARAM_NODE_17923 = 146
        @PARAM_NODE_17926 = 147
        @PARAM_NODE_17929 = 148
        @NODE_17933 = 149
        @PARAM_NODE_17941 = 150
        @PARAM_NODE_17944 = 151
        @PARAM_NODE_17947 = 152
        @NODE_17956 = 153
        @NODE_17961 = 154
        @NODE_17979 = 155
        @NODE_17981 = 156
        @NODE_</xsl:text><xsl:value-of select="$node18005"/><xsl:text> = 157
        @PARAM_NODE_18013 = 158
        @PARAM_NODE_18015 = 159
        @PARAM_NODE_18018 = 160
        @PARAM_NODE_18021 = 161
        @PARAM_NODE_18024 = 162
        @NODE_18027 = 163
        @PARAM_NODE_18035 = 164
        @PARAM_NODE_18038 = 165
        @PARAM_NODE_18041 = 166
        @NODE_18045 = 167
        @PARAM_NODE_18053 = 168
        @PARAM_NODE_18055 = 169
        @PARAM_NODE_18058 = 170
        @PARAM_NODE_18061 = 171
        @PARAM_NODE_18064 = 172
        @NODE_18067 = 173
        @PARAM_NODE_18075 = 174
        @PARAM_NODE_18078 = 175
        @PARAM_NODE_18081 = 176
        @NODE_18085 = 177
        @PARAM_NODE_18093 = 178
        @PARAM_NODE_18095 = 179
        @PARAM_NODE_18098 = 180
        @PARAM_NODE_</xsl:text><xsl:value-of select="$node18101"/><xsl:text> = 181
        @PARAM_NODE_18104 = 182
        @NODE_18107 = 183
        @PARAM_NODE_18115 = 184
        @PARAM_NODE_18118 = 185
        @PARAM_NODE_18121 = 186
        @NODE_18127 = 187
        @NODE_18132 = 188
        @PARAM_NODE_18140 = 189
        @PARAM_NODE_18143 = 190
        @PARAM_NODE_18146 = 191
        @NODE_18150 = 192
        @PARAM_NODE_18158 = 193
        @PARAM_NODE_</xsl:text><xsl:value-of select="$node18161"/><xsl:text> = 194
        @PARAM_NODE_18164 = 195
        @NODE_18168 = 196
        @PARAM_NODE_18176 = 197
        @PARAM_NODE_</xsl:text><xsl:value-of select="$node18179"/><xsl:text> = 198
        @PARAM_NODE_18182 = 199
        @NODE_18188 = 200
        @NODE_18211 = 201
        @NODE_18241 = 202
        @NODE_18246 = 203
        @NODE_18264 = 204
        @PARAM_NODE_18272 = 205
        @PARAM_NODE_</xsl:text><xsl:value-of select="$node18275"/><xsl:text> = 206
        @PARAM_NODE_18278 = 207
        @NODE_18282 = 208
        @PARAM_NODE_18290 = 209
        @PARAM_NODE_</xsl:text><xsl:value-of select="$node18293"/><xsl:text> = 210
        @PARAM_NODE_18296 = 211
        @NODE_18301 = 212
        @NODE_18306 = 213
        @NODE_18324 = 214
        @PARAM_NODE_18332 = 215
        @PARAM_NODE_18334 = 216
        @NODE_18338 = 217
        @PARAM_NODE_18346 = 218
        @NODE_18350 = 219
        @PARAM_NODE_18358 = 220
        @NODE_18362 = 221
        @PARAM_NODE_18370 = 222
        @NODE_18375 = 223
        @NODE_18380 = 224
        @NODE_18397 = 225
        @NODE_18402 = 226
        @PARAM_NODE_18410 = 227
        @PARAM_NODE_18413 = 228
        @PARAM_NODE_18416 = 229
        @NODE_18420 = 230
        @PARAM_NODE_18428 = 231
        @PARAM_NODE_18431 = 232
        @PARAM_NODE_18434 = 233
        @NODE_18438 = 234
        @PARAM_NODE_18446 = 235
        @PARAM_NODE_18449 = 236
        @PARAM_NODE_18452 = 237
        @NODE_18456 = 238
        @NODE_18461 = 239
        @NODE_18463 = 240
        @NODE_18481 = 241
        @NODE_18506 = 242
        @PARAM_NODE_18514 = 243
        @PARAM_NODE_18516 = 244
        @PARAM_NODE_18519 = 245
</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>        @PARAM_NODE_18522 = 246
        @PARAM_NODE_18525 = 247
        @NODE_18528 = 248
        @PARAM_NODE_18536 = 249
        @PARAM_NODE_18539 = 250
        @PARAM_NODE_18542 = 251
        @NODE_18551 = 252
        @NODE_</xsl:text><xsl:value-of select="$node18556"/><xsl:text> = 253
        @PARAM_NODE_18564 = 254
        @PARAM_NODE_18567 = 255
        @PARAM_NODE_18570 = 256
        @NODE_18574 = 257
        @PARAM_NODE_18582 = 258
        @PARAM_NODE_18585 = 259
        @PARAM_NODE_18588 = 260
        @NODE_18592 = 261
        @PARAM_NODE_18600 = 262
        @PARAM_NODE_18603 = 263
        @PARAM_NODE_18606 = 264
        @NODE_18610 = 265
        @NODE_18615 = 266
        @NODE_18617 = 267
        @NODE_18635 = 268
        @NODE_18660 = 269
        @PARAM_NODE_18668 = 270
        @PARAM_NODE_18670 = 271
        @PARAM_NODE_18673 = 272
        @PARAM_NODE_18676 = 273
        @PARAM_NODE_18679 = 274
        @NODE_18682 = 275
        @PARAM_NODE_18690 = 276
        @PARAM_NODE_18693 = 277
        @PARAM_NODE_18696 = 278
        @NODE_18701 = 279
        @NODE_18711 = 280
        @NODE_18716 = 281
        @PARAM_NODE_18724 = 282
        @PARAM_NODE_18727 = 283
        @PARAM_NODE_18730 = 284
        @NODE_18734 = 285
        @PARAM_NODE_18742 = 286
        @PARAM_NODE_</xsl:text><xsl:value-of select="$node18745"/><xsl:text> = 287
        @PARAM_NODE_18748 = 288
        @NODE_18752 = 289
        @PARAM_NODE_18760 = 290
        @PARAM_NODE_18763 = 291
        @PARAM_NODE_18766 = 292
        @NODE_18770 = 293
        @NODE_18775 = 294
        @NODE_18777 = 295
        @NODE_18795 = 296
        @NODE_</xsl:text><xsl:value-of select="$node18820"/><xsl:text> = 297
        @PARAM_NODE_18828 = 298
        @PARAM_NODE_</xsl:text><xsl:value-of select="$node18830"/><xsl:text> = 299
        @PARAM_NODE_18833 = 300
        @PARAM_NODE_18836 = 301
        @PARAM_NODE_18839 = 302
        @NODE_18842 = 303
        @PARAM_NODE_18850 = 304
        @PARAM_NODE_18853 = 305
        @PARAM_NODE_18856 = 306
        @NODE_18860 = 307
        @PARAM_NODE_18868 = 308
        @PARAM_NODE_18870 = 309
        @PARAM_NODE_18873 = 310
        @PARAM_NODE_18876 = 311
        @PARAM_NODE_18879 = 312
        @PARAM_NODE_18882 = 313
        @NODE_18890 = 314
        @NODE_18895 = 315
        @PARAM_NODE_18903 = 316
        @PARAM_NODE_18905 = 317
        @NODE_18909 = 318
        @PARAM_NODE_18917 = 319
        @PARAM_NODE_18919 = 320
        @PARAM_NODE_18922 = 321
        @PARAM_NODE_18925 = 322
        @PARAM_NODE_18928 = 323
        @PARAM_NODE_18931 = 324
        @NODE_18935 = 325
        @NODE_18965 = 326
        @NODE_18970 = 327
        @NODE_18975 = 328
        @NODE_18993 = 329
        @PARAM_NODE_19001 = 330
        @PARAM_NODE_19004 = 331
        @PARAM_NODE_19007 = 332
        @NODE_19011 = 333
        @PARAM_NODE_19019 = 334
        @PARAM_NODE_19022 = 335
        @PARAM_NODE_19025 = 336
        @NODE_19029 = 337
        @NODE_19034 = 338
        @NODE_19052 = 339
        @PARAM_NODE_19060 = 340
        @PARAM_NODE_19063 = 341
        @PARAM_NODE_19066 = 342
        @NODE_19072 = 343
        @NODE_19077 = 344
        @NODE_19095 = 345
        @PARAM_NODE_19103 = 346
        @PARAM_NODE_19106 = 347
        @PARAM_NODE_19109 = 348
        @NODE_19113 = 349
        @PARAM_NODE_19121 = 350
        @PARAM_NODE_19124 = 351
        @PARAM_NODE_19127 = 352
        @NODE_19136 = 353
        @NODE_19166 = 354
        @NODE_19171 = 355
        @NODE_19190 = 356
        @PARAM_NODE_19198 = 357
        @PARAM_NODE_19201 = 358
        @NODE_19206 = 359
        @NODE_19236 = 360
        @NODE_19241 = 361
        @NODE_19259 = 362
        @PARAM_NODE_19267 = 363
        @PARAM_NODE_19270 = 364
        @PARAM_NODE_19273 = 365
        @NODE_19277 = 366
        @PARAM_NODE_19285 = 367
        @PARAM_NODE_19288 = 368
        @PARAM_NODE_19291 = 369
        @NODE_19296 = 370
        @NODE_19301 = 371
        @NODE_19319 = 372
        @PARAM_NODE_19327 = 373
        @PARAM_NODE_19330 = 374
        @PARAM_NODE_19333 = 375
        @NODE_19337 = 376
        @PARAM_NODE_19345 = 377
        @PARAM_NODE_19348 = 378
        @PARAM_NODE_19351 = 379
        @NODE_19356 = 380
        @NODE_19361 = 381
        @NODE_19379 = 382
        @PARAM_NODE_19387 = 383
        @PARAM_NODE_19390 = 384
        @PARAM_NODE_19393 = 385
        @NODE_19397 = 386
        @PARAM_NODE_19405 = 387
        @PARAM_NODE_19408 = 388
        @PARAM_NODE_19411 = 389
        @NODE_19416 = 390
        @NODE_19421 = 391
        @NODE_19439 = 392
        @PARAM_NODE_</xsl:text><xsl:value-of select="$node19447"/><xsl:text> = 393
        @PARAM_NODE_19450 = 394
        @PARAM_NODE_19453 = 395
        @NODE_19457 = 396
        @PARAM_NODE_19465 = 397
        @PARAM_NODE_19468 = 398
        @PARAM_NODE_19471 = 399
        @NODE_19476 = 400
        @NODE_19481 = 401
        @NODE_19499 = 402
        @PARAM_NODE_</xsl:text><xsl:value-of select="$node19507"/><xsl:text> = 403
        @PARAM_NODE_19510 = 404
        @PARAM_NODE_19513 = 405
        @NODE_19517 = 406
        @PARAM_NODE_19525 = 407
        @PARAM_NODE_19528 = 408
        @PARAM_NODE_</xsl:text><xsl:value-of select="$node19531"/><xsl:text> = 409
        @NODE_</xsl:text><xsl:value-of select="$node19536"/><xsl:text> = 410
        @NODE_19559 = 411
        @NODE_19564 = 412
        @NODE_19578 = 413
        @PARAM_NODE_19586 = 414
        @PARAM_NODE_19588 = 415
        @NODE_19592 = 416
        @PARAM_NODE_19600 = 417
        @PARAM_NODE_</xsl:text><xsl:value-of select="$node19603"/><xsl:text> = 418
        @NODE_19606 = 419
        @PARAM_NODE_19614 = 420
        @PARAM_NODE_19617 = 421
        @NODE_19620 = 422
        @PARAM_NODE_19628 = 423
        @PARAM_NODE_19631 = 424
        @NODE_19634 = 425
        @PARAM_NODE_19642 = 426
        @PARAM_NODE_19645 = 427
        @PARAM_NODE_19648 = 428
        @NODE_19652 = 429
        @NODE_19657 = 430
        @NODE_19676 = 431
        @NODE_19681 = 432
        @NODE_19699 = 433
        @PARAM_NODE_19707 = 434
        @PARAM_NODE_</xsl:text><xsl:value-of select="$node19710"/><xsl:text> = 435
        @PARAM_NODE_19713 = 436
        @NODE_19719 = 437
        @NODE_19724 = 438
        @NODE_19743 = 439
        @NODE_19748 = 440
        @NODE_</xsl:text><xsl:value-of select="$node19766"/><xsl:text> = 441
        @PARAM_NODE_19774 = 442
        @PARAM_NODE_19777 = 443
        @PARAM_NODE_</xsl:text><xsl:value-of select="$node19780"/><xsl:text> = 444
        @NODE_19786 = 445
        @NODE_19791 = 446
        @NODE_19810 = 447
        @NODE_19815 = 448
        @NODE_19833 = 449
        @PARAM_NODE_19841 = 450
        @PARAM_NODE_19843 = 451
        @PARAM_NODE_19846 = 452
        @PARAM_NODE_19849 = 453
        @PARAM_NODE_19852 = 454
        @NODE_19855 = 455
        @PARAM_NODE_19863 = 456
        @PARAM_NODE_</xsl:text><xsl:value-of select="$node19865"/><xsl:text> = 457
        @PARAM_NODE_19868 = 458
        @PARAM_NODE_19871 = 459
        @PARAM_NODE_19874 = 460
        @PARAM_NODE_19877 = 461
        @NODE_19883 = 462
        @NODE_19906 = 463
        @NODE_19911 = 464
        @NODE_19925 = 465
        @NODE_19930 = 466
        @NODE_19948 = 467
        @PARAM_NODE_19956 = 468
        @PARAM_NODE_19959 = 469
        @PARAM_NODE_19962 = 470
        @NODE_19968 = 471
        @NODE_19973 = 472
        @NODE_19987 = 473
        @NODE_19992 = 474
        @NODE_20010 = 475
        @PARAM_NODE_20018 = 476
        @PARAM_NODE_20021 = 477
        @PARAM_NODE_20024 = 478
        @NODE_20030 = 479
        @NODE_20035 = 480
        @NODE_20049 = 481
        @NODE_20054 = 482
        @NODE_20072 = 483
        @PARAM_NODE_20080 = 484
        @PARAM_NODE_20082 = 485
        @PARAM_NODE_20085 = 486
        @PARAM_NODE_20088 = 487
        @PARAM_NODE_20091 = 488
        @NODE_20094 = 489
        @PARAM_NODE_20102 = 490
        @PARAM_NODE_20104 = 491
        @PARAM_NODE_20107 = 492
        @PARAM_NODE_20110 = 493
        @PARAM_NODE_</xsl:text><xsl:value-of select="$node20113"/><xsl:text> = 494
        @PARAM_NODE_20116 = 495
        @NODE_20121 = 496
        @NODE_20144 = 497
        @NODE_20149 = 498
        @NODE_20168 = 499
        @PARAM_NODE_20176 = 500
        @PARAM_NODE_20179 = 501
        @NODE_20182 = 502
        @PARAM_NODE_20190 = 503
        @PARAM_NODE_20193 = 504
        @NODE_20196 = 505
        @PARAM_NODE_20204 = 506
        @PARAM_NODE_20207 = 507
        @PARAM_NODE_20210 = 508
        @NODE_</xsl:text><xsl:value-of select="$node20214"/><xsl:text> = 509
        @PARAM_NODE_20222 = 510
        @PARAM_NODE_20225 = 511
        @PARAM_NODE_20228 = 512
        @NODE_20232 = 513
        @PARAM_NODE_20240 = 514
        @PARAM_NODE_20242 = 515
        @PARAM_NODE_20245 = 516
        @PARAM_NODE_20248 = 517
        @PARAM_NODE_20251 = 518
        @PARAM_NODE_20254 = 519
        @NODE_20258 = 520
        @NODE_20263 = 521
        @NODE_20282 = 522
        @PARAM_NODE_20290 = 523
        @PARAM_NODE_20293 = 524
        @NODE_20296 = 525
        @PARAM_NODE_20304 = 526
        @PARAM_NODE_20307 = 527
        @NODE_</xsl:text><xsl:value-of select="$node20310"/><xsl:text> = 528
        @PARAM_NODE_20318 = 529
        @PARAM_NODE_20321 = 530
        @PARAM_NODE_20324 = 531
        @NODE_20328 = 532
        @PARAM_NODE_20336 = 533
        @PARAM_NODE_20338 = 534
        @PARAM_NODE_20341 = 535
        @PARAM_NODE_20344 = 536
        @PARAM_NODE_20347 = 537
        @PARAM_NODE_20350 = 538
        @NODE_20354 = 539
        @NODE_20359 = 540
        @NODE_20378 = 541
        @PARAM_NODE_20386 = 542
        @PARAM_NODE_20389 = 543
        @NODE_20392 = 544
        @PARAM_NODE_20400 = 545
        @PARAM_NODE_</xsl:text><xsl:value-of select="$node20403"/><xsl:text> = 546
        @NODE_20406 = 547
        @PARAM_NODE_20414 = 548
        @PARAM_NODE_20416 = 549
        @PARAM_NODE_20419 = 550
        @PARAM_NODE_20422 = 551
        @PARAM_NODE_20425 = 552
        @PARAM_NODE_20428 = 553
        @NODE_20432 = 554
        @NODE_20437 = 555
        @PARAM_NODE_20445 = 556
        @PARAM_NODE_20448 = 557
        @PARAM_NODE_20451 = 558
        @NODE_20455 = 559
        @NODE_20460 = 560
        @NODE_20478 = 561
        @PARAM_NODE_20486 = 562
        @PARAM_NODE_20489 = 563
        @NODE_20497 = 564
        @NODE_20520 = 565
        @NODE_20525 = 566
        @PARAM_NODE_20533 = 567
        @PARAM_NODE_20536 = 568
        @PARAM_NODE_20539 = 569
        @NODE_20543 = 570
        @NODE_20548 = 571
        @NODE_20566 = 572
        @PARAM_NODE_20574 = 573
        @PARAM_NODE_</xsl:text><xsl:value-of select="$node20577"/><xsl:text> = 574
        @NODE_20580 = 575
        @PARAM_NODE_20588 = 576
        @PARAM_NODE_20591 = 577
        @PARAM_NODE_20594 = 578
        @NODE_20603 = 579
        @NODE_20608 = 580
        @NODE_20627 = 581
        @PARAM_NODE_20635 = 582
        @PARAM_NODE_20638 = 583
        @NODE_20641 = 584
        @PARAM_NODE_20649 = 585
        @PARAM_NODE_20652 = 586
        @NODE_20655 = 587
</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>        @PARAM_NODE_20663 = 588
        @PARAM_NODE_20666 = 589
        @PARAM_NODE_20669 = 590
        @NODE_20673 = 591
        @PARAM_NODE_20681 = 592
        @PARAM_NODE_</xsl:text><xsl:value-of select="$node20683"/><xsl:text> = 593
        @PARAM_NODE_20686 = 594
        @PARAM_NODE_20689 = 595
        @PARAM_NODE_20692 = 596
        @PARAM_NODE_20695 = 597
        @NODE_20699 = 598
        @NODE_20722 = 599
        @NODE_20727 = 600
        @NODE_20744 = 601
        @NODE_20749 = 602
        @NODE_20767 = 603
        @PARAM_NODE_20775 = 604
        @PARAM_NODE_20777 = 605
        @PARAM_NODE_20780 = 606
        @PARAM_NODE_20783 = 607
        @PARAM_NODE_20786 = 608
        @NODE_20789 = 609
        @PARAM_NODE_20797 = 610
        @PARAM_NODE_20799 = 611
        @NODE_20805 = 612
        @NODE_20810 = 613
        @PARAM_NODE_20818 = 614
        @PARAM_NODE_20821 = 615
        @PARAM_NODE_20824 = 616
        @NODE_20828 = 617
        @NODE_20833 = 618
        @NODE_20847 = 619
        @PARAM_NODE_20855 = 620
        @PARAM_NODE_20857 = 621
        @PARAM_NODE_20860 = 622
        @PARAM_NODE_20863 = 623
        @PARAM_NODE_20866 = 624
        @PARAM_NODE_</xsl:text><xsl:value-of select="$node20869"/><xsl:text> = 625
        @NODE_20877 = 626
        @NODE_20882 = 627
        @NODE_20901 = 628
        @PARAM_NODE_20909 = 629
        @PARAM_NODE_20912 = 630
        @NODE_20915 = 631
        @PARAM_NODE_20923 = 632
        @PARAM_NODE_20926 = 633
        @NODE_20929 = 634
        @PARAM_NODE_20937 = 635
        @PARAM_NODE_20940 = 636
        @PARAM_NODE_20943 = 637
        @NODE_20947 = 638
        @PARAM_NODE_</xsl:text><xsl:value-of select="$node20955"/><xsl:text> = 639
        @PARAM_NODE_20958 = 640
        @PARAM_NODE_20961 = 641
        @NODE_20965 = 642
        @PARAM_NODE_20973 = 643
        @PARAM_NODE_20975 = 644
        @PARAM_NODE_20978 = 645
        @PARAM_NODE_20981 = 646
        @PARAM_NODE_20984 = 647
        @PARAM_NODE_20987 = 648
        @NODE_20991 = 649
        @NODE_21014 = 650
        @NODE_21019 = 651
        @NODE_21037 = 652
        @PARAM_NODE_21045 = 653
        @PARAM_NODE_21047 = 654
        @PARAM_NODE_21050 = 655
        @NODE_</xsl:text><xsl:value-of select="$node21053"/><xsl:text> = 656
        @PARAM_NODE_21061 = 657
        @PARAM_NODE_21064 = 658
        @PARAM_NODE_21067 = 659
        @NODE_21072 = 660
        @NODE_21095 = 661
        @NODE_21100 = 662
        @PARAM_NODE_21108 = 663
        @PARAM_NODE_21111 = 664
        @PARAM_NODE_21114 = 665
        @NODE_</xsl:text><xsl:value-of select="$node21119"/><xsl:text> = 666
        @NODE_21142 = 667
        @NODE_21172 = 668
        @NODE_21177 = 669
        @NODE_21179 = 670
        @NODE_21198 = 671
        @NODE_21224 = 672
        @PARAM_NODE_21232 = 673
        @PARAM_NODE_21234 = 674
        @PARAM_NODE_21237 = 675
        @NODE_21241 = 676
        @NODE_21267 = 677
        @NODE_21272 = 678
        @PARAM_NODE_21280 = 679
        @PARAM_NODE_21283 = 680
        @PARAM_NODE_21286 = 681
        @NODE_21290 = 682
        @PARAM_NODE_21298 = 683
        @PARAM_NODE_21301 = 684
        @PARAM_NODE_21304 = 685
        @NODE_22250 = 686
        @NODE_22255 = 687
        @NODE_22266 = 688
        @PARAM_NODE_22274 = 689
        @PARAM_NODE_22277 = 690
        @PARAM_NODE_22280 = 691
        @NODE_22284 = 692
        @PARAM_NODE_22292 = 693
        @PARAM_NODE_22295 = 694
        @PARAM_NODE_22298 = 695
        @NODE_22302 = 696
        @PARAM_NODE_22310 = 697
        @PARAM_NODE_22313 = 698
        @PARAM_NODE_22316 = 699
        @NODE_22320 = 700
        @PARAM_NODE_22328 = 701
        @PARAM_NODE_22331 = 702
        @PARAM_NODE_22334 = 703
        @NODE_22338 = 704
        @PARAM_NODE_22346 = 705
        @PARAM_NODE_22349 = 706
        @PARAM_NODE_22352 = 707
        @NODE_22357 = 708
        @NODE_22387 = 709
        @NODE_22392 = 710
        @NODE_22406 = 711
        @PARAM_NODE_22414 = 712
        @PARAM_NODE_22416 = 713
        @PARAM_NODE_22419 = 714
        @NODE_22424 = 715
        @NODE_22429 = 716
        @NODE_22440 = 717
        @PARAM_NODE_22448 = 718
        @PARAM_NODE_22450 = 719
        @PARAM_NODE_22453 = 720
        @MAX_NODES = 721
        @nodeArray = Array.new(@MAX_NODES, nil)
        @channelSoundArray = Array.new(16, nil)
        @SPRITE = "Sprite"
        @TEXTOBJECT__TEXT = "TextObject::Text"
        @eventListenerInterfaceLastPoint = ::Org::Allbinary::Input::Motion::Gesture::Observer::GDMotionGestureEventListener::NULL_GD_MOTION_GESTURE_EVENT_LISTENER
        @scoreLong = 0
        @difficultyNominator = 1000
        @defaultDenominator = 1000
        @controlsTimeoutTime = -1
        @player_hold_num0_key = @stringUtil.EMPTY_STRING
        @player_turnright_key = @stringUtil.EMPTY_STRING
        @player_turnleft_key = @stringUtil.EMPTY_STRING
        @tempGameLayerArray = Array.new(51, nil)
        @creationIndex = (Array.new(26, 0)).tap { |java_array| java_array.instance_variable_set(:@java_component, :I) }
        @layerManagerEventListener = nil unless instance_variable_defined?(:@layerManagerEventListener)
    end
    

    def self.getInstance()
        return @@jfields_org_allbinary_game_canvas_GDGameGlobals_instance
    end
    

    def initialize()
        super()
        jfields_org_allbinary_game_canvas_GDGameGlobals
        @logUtil.putF(@commonStrings.START, self, @commonStrings.CONSTRUCTOR)
        size = @channelSoundArray.length
        index = 0
        while index &lt; size
            @channelSoundArray[index] = ::Org::Allbinary::Util::BasicArrayListD.new()
            index += 1
        end
        layerManagerEventHandler = ::Org::Allbinary::Layer::Event::LayerManagerEventHandler.getInstance()
        # local class GlobalsLayerManagerEventListener is defined in the class body
        @layerManagerEventListener = GlobalsLayerManagerEventListener.allocate.tap { |java_inner| java_inner.instance_variable_set(:@java_enclosing_instance, self); java_inner.__send__(:initialize, self) }
        layerManagerEventHandler.addListener(@layerManagerEventListener)
        @logUtil.putF(@commonStrings.END_, self, @commonStrings.CONSTRUCTOR)
    end
    

    def layerManagerEventListenerRemove(layerInterface)
    end
    java_overload :layerManagerEventListenerRemove, 1, -&gt; { [::Org::Allbinary::Layer::AllBinaryLayer] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Layer::AllBinaryLayer)) end
    

    def reset()
    end
    java_overload :reset, 0
    

    def VariableString(string)
        return string
    end
    java_overload :VariableString, 1, -&gt; { [nil] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || java_overload_args[0].is_a?(::String)) end

    def self.instance()
        GDGameGlobals.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_game_canvas_GDGameGlobals_instance) ? @@jfields_org_allbinary_game_canvas_GDGameGlobals_instance : nil
    end

    def self.instance=(value)
        GDGameGlobals.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_game_canvas_GDGameGlobals_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_game_canvas_GDGameGlobals_instance = GDGameGlobals.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            GDGameGlobals.java_static_fields
            return GDGameGlobals.const_get(name, false) if GDGameGlobals.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Javax; module Microedition; module Lcdui; autoload :Font, "javax/microedition/lcdui/Font" unless const_defined?(:Font, false); end; end; end
module ::Javax; module Microedition; module Lcdui; autoload :Graphics, "javax/microedition/lcdui/Graphics" unless const_defined?(:Graphics, false); end; end; end
module ::Org; module Json; module Me; autoload :JSONArray, "org/json/me/JSONArray" unless const_defined?(:JSONArray, false); end; end; end
module ::Org; module Json; module Me; autoload :JSONObject, "org/json/me/JSONObject" unless const_defined?(:JSONObject, false); end; end; end
module ::Org; module Json; module Me; autoload :JSONTokener, "org/json/me/JSONTokener" unless const_defined?(:JSONTokener, false); end; end; end
module ::Org; module Allbinary; autoload :AndroidUtil, "org/allbinary/AndroidUtil" unless const_defined?(:AndroidUtil, false); end; end
module ::Org; module Allbinary; module Game; module Layout; autoload :GDConfig, "org/allbinary/game/layout/GDConfig" unless const_defined?(:GDConfig, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; autoload :SWTUtil, "org/allbinary/game/layer/SWTUtil" unless const_defined?(:SWTUtil, false); end; end; end; end
module ::Org; module Allbinary; module Animation; module Text; autoload :CustomTextAnimation, "org/allbinary/animation/text/CustomTextAnimation" unless const_defined?(:CustomTextAnimation, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Identification; autoload :Group, "org/allbinary/game/identification/Group" unless const_defined?(:Group, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Identification; autoload :GroupFactory, "org/allbinary/game/identification/GroupFactory" unless const_defined?(:GroupFactory, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Input; autoload :GameInputProcessor, "org/allbinary/game/input/GameInputProcessor" unless const_defined?(:GameInputProcessor, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Input; autoload :InputFactory, "org/allbinary/game/input/InputFactory" unless const_defined?(:InputFactory, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; autoload :GDGameLayerStrings, "org/allbinary/game/layer/GDGameLayerStrings" unless const_defined?(:GDGameLayerStrings, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; autoload :GDGameLayer, "org/allbinary/game/layer/GDGameLayer" unless const_defined?(:GDGameLayer, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; module Special; autoload :GDConditionWithGroupActions, "org/allbinary/game/layer/special/GDConditionWithGroupActions" unless const_defined?(:GDConditionWithGroupActions, false); end; end; end; end; end
module ::Org; module Allbinary; module Game; module Layout; autoload :GDNode, "org/allbinary/game/layout/GDNode" unless const_defined?(:GDNode, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; module Special; autoload :TempGameLayerUtil, "org/allbinary/game/layer/special/TempGameLayerUtil" unless const_defined?(:TempGameLayerUtil, false); end; end; end; end; end
</xsl:text>
</xsl:template>

<xsl:template name="fragment4">
<xsl:text>module ::Org; module Allbinary; module Game; module Layout; autoload :GDObject, "org/allbinary/game/layout/GDObject" unless const_defined?(:GDObject, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; module Behavior; autoload :DestroyOutsideBehavior, "org/allbinary/game/layer/behavior/DestroyOutsideBehavior" unless const_defined?(:DestroyOutsideBehavior, false); end; end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; module Behavior; autoload :GDBehavior, "org/allbinary/game/layer/behavior/GDBehavior" unless const_defined?(:GDBehavior, false); end; end; end; end; end
module ::Org; module Allbinary; module Game; module Rand; autoload :MyRandomFactory, "org/allbinary/game/rand/MyRandomFactory" unless const_defined?(:MyRandomFactory, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Score; autoload :HighScoresHelper2, "org/allbinary/game/score/HighScoresHelper2" unless const_defined?(:HighScoresHelper2, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Score; autoload :HighScoresHelperBase, "org/allbinary/game/score/HighScoresHelperBase" unless const_defined?(:HighScoresHelperBase, false); end; end; end; end
module ::Org; module Allbinary; module Graphics; module Color; autoload :BasicColor, "org/allbinary/graphics/color/BasicColor" unless const_defined?(:BasicColor, false); end; end; end; end
module ::Org; module Allbinary; module Graphics; module Color; autoload :SmallBasicColorCacheFactory, "org/allbinary/graphics/color/SmallBasicColorCacheFactory" unless const_defined?(:SmallBasicColorCacheFactory, false); end; end; end; end
module ::Org; module Allbinary; module Graphics; module Color; autoload :BasicColorUtil, "org/allbinary/graphics/color/BasicColorUtil" unless const_defined?(:BasicColorUtil, false); end; end; end; end
module ::Org; module Allbinary; module Graphics; autoload :GPoint, "org/allbinary/graphics/GPoint" unless const_defined?(:GPoint, false); end; end; end
module ::Org; module Allbinary; module Graphics; autoload :PointFactory, "org/allbinary/graphics/PointFactory" unless const_defined?(:PointFactory, false); end; end; end
module ::Org; module Allbinary; module Graphics; autoload :Rectangle, "org/allbinary/graphics/Rectangle" unless const_defined?(:Rectangle, false); end; end; end
module ::Org; module Allbinary; module Graphics; module Displayable; autoload :GameTickDisplayInfoSingleton, "org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton" unless const_defined?(:GameTickDisplayInfoSingleton, false); end; end; end; end
module ::Org; module Allbinary; module Input; module Motion; module Gesture; module Observer; autoload :BaseMotionGestureEventListener, "org/allbinary/input/motion/gesture/observer/BaseMotionGestureEventListener" unless const_defined?(:BaseMotionGestureEventListener, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Input; module Motion; module Gesture; module Observer; autoload :GDMotionGestureEventListener, "org/allbinary/input/motion/gesture/observer/GDMotionGestureEventListener" unless const_defined?(:GDMotionGestureEventListener, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Layer; autoload :AllBinaryLayer, "org/allbinary/layer/AllBinaryLayer" unless const_defined?(:AllBinaryLayer, false); end; end; end
module ::Org; module Allbinary; module Layer; module Event; autoload :LayerManagerEvent, "org/allbinary/layer/event/LayerManagerEvent" unless const_defined?(:LayerManagerEvent, false); end; end; end; end
module ::Org; module Allbinary; module Layer; module Event; autoload :LayerManagerEventHandler, "org/allbinary/layer/event/LayerManagerEventHandler" unless const_defined?(:LayerManagerEventHandler, false); end; end; end; end
module ::Org; module Allbinary; module Logic; module StringPackage; autoload :StringUtil, "org/allbinary/logic/string/StringUtil" unless const_defined?(:StringUtil, false); end; end; end; end
module ::Org; module Allbinary; module StringPackage; autoload :CommonStrings, "org/allbinary/string/CommonStrings" unless const_defined?(:CommonStrings, false); end; end; end
module ::Org; module Allbinary; module Logic; module StringPackage; autoload :StringMaker, "org/allbinary/logic/string/StringMaker" unless const_defined?(:StringMaker, false); end; end; end; end
module ::Org; module Allbinary; module Logic; module Util; module Event; autoload :EventListenerInterface, "org/allbinary/logic/util/event/EventListenerInterface" unless const_defined?(:EventListenerInterface, false); end; end; end; end; end
module ::Org; module Allbinary; module Logic; module Io; module FilePackage; autoload :FileSystem, "org/allbinary/logic/io/file/FileSystem" unless const_defined?(:FileSystem, false); end; end; end; end; end
module ::Org; module Allbinary; module Logic; module Communication; module Log; autoload :LogUtil, "org/allbinary/logic/communication/log/LogUtil" unless const_defined?(:LogUtil, false); end; end; end; end; end
module ::Org; module Allbinary; module Media; module Audio; autoload :Sound, "org/allbinary/media/audio/Sound" unless const_defined?(:Sound, false); end; end; end; end
module ::Org; module Allbinary; module TimePackage; autoload :TimeDelayHelper, "org/allbinary/time/TimeDelayHelper" unless const_defined?(:TimeDelayHelper, false); end; end; end
module ::Org; module Allbinary; module Util; autoload :ArrayUtil, "org/allbinary/util/ArrayUtil" unless const_defined?(:ArrayUtil, false); end; end; end
module ::Org; module Allbinary; module Util; autoload :BasicArrayList, "org/allbinary/util/BasicArrayList" unless const_defined?(:BasicArrayList, false); end; end; end
module ::Org; module Allbinary; module Util; autoload :BasicArrayListD, "org/allbinary/util/BasicArrayListD" unless const_defined?(:BasicArrayListD, false); end; end; end
module ::Org; module Allbinary; autoload :TsUtil, "org/allbinary/TsUtil" unless const_defined?(:TsUtil, false); end; end

begin
    GDGameGlobals.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end

</xsl:text>
</xsl:template>
</xsl:stylesheet>
