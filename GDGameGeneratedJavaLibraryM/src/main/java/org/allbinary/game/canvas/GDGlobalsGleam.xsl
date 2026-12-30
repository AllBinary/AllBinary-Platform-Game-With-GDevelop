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
<xsl:when test="true()"><xsl:call-template name="fragment0"/><xsl:call-template name="fragment1"/><xsl:call-template name="fragment2"/><xsl:call-template name="fragment3"/><xsl:call-template name="fragment4"/><xsl:call-template name="fragment5"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDGlobals</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>// Generated Code Do Not Modify
// package org.allbinary.game.canvas
import jr

pub fn jclasses() -&gt; List(jr.Class) {
    [c1_class(), c2_class()]
}

// class GDGameGlobals

fn c1_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "logUtil", jr.call_static("LogUtil", "getInstance_0", []))
    jr.set_field(this, "stringUtil", jr.call_static("StringUtil", "getInstance_0", []))
    jr.set_field(this, "basicColorUtil", jr.call_static("BasicColorUtil", "getInstance_0", []))
    jr.set_field(this, "smallBasicColorCacheFactory", jr.call_static("SmallBasicColorCacheFactory", "getInstance_0", []))
    jr.set_field(this, "gameLayerStrings", jr.call_static("GDGameLayerStrings", "getInstance_0", []))
    jr.set_field(this, "highScoresHelper", jr.new("HighScoresHelper2", []))
    jr.set_field(this, "NODE_106", jr.as_i(jr.JInt(0)))
    jr.set_field(this, "NODE_7074", jr.as_i(jr.JInt(1)))
    jr.set_field(this, "NODE_</xsl:text><xsl:value-of select="$node17091"/><xsl:text>", jr.as_i(jr.JInt(2)))
    jr.set_field(this, "NODE_</xsl:text><xsl:value-of select="$node17114"/><xsl:text>", jr.as_i(jr.JInt(3)))
    jr.set_field(this, "NODE_</xsl:text><xsl:value-of select="$node17119"/><xsl:text>", jr.as_i(jr.JInt(4)))
    jr.set_field(this, "NODE_</xsl:text><xsl:value-of select="$node17130"/><xsl:text>", jr.as_i(jr.JInt(5)))
    jr.set_field(this, "PARAM_NODE_17138", jr.as_i(jr.JInt(6)))
    jr.set_field(this, "PARAM_NODE_17140", jr.as_i(jr.JInt(7)))
    jr.set_field(this, "NODE_</xsl:text><xsl:value-of select="$node17144"/><xsl:text>", jr.as_i(jr.JInt(8)))
    jr.set_field(this, "PARAM_NODE_17152", jr.as_i(jr.JInt(9)))
    jr.set_field(this, "PARAM_NODE_17154", jr.as_i(jr.JInt(10)))
    jr.set_field(this, "NODE_</xsl:text><xsl:value-of select="$node17158"/><xsl:text>", jr.as_i(jr.JInt(11)))
    jr.set_field(this, "PARAM_NODE_17166", jr.as_i(jr.JInt(12)))
    jr.set_field(this, "PARAM_NODE_17169", jr.as_i(jr.JInt(13)))
    jr.set_field(this, "PARAM_NODE_17172", jr.as_i(jr.JInt(14)))
    jr.set_field(this, "NODE_</xsl:text><xsl:value-of select="$node17176"/><xsl:text>", jr.as_i(jr.JInt(15)))
    jr.set_field(this, "PARAM_NODE_17184", jr.as_i(jr.JInt(16)))
    jr.set_field(this, "PARAM_NODE_17187", jr.as_i(jr.JInt(17)))
    jr.set_field(this, "PARAM_NODE_17190", jr.as_i(jr.JInt(18)))
    jr.set_field(this, "NODE_</xsl:text><xsl:value-of select="$node17194"/><xsl:text>", jr.as_i(jr.JInt(19)))
    jr.set_field(this, "PARAM_NODE_17202", jr.as_i(jr.JInt(20)))
    jr.set_field(this, "PARAM_NODE_17205", jr.as_i(jr.JInt(21)))
    jr.set_field(this, "PARAM_NODE_17208", jr.as_i(jr.JInt(22)))
    jr.set_field(this, "NODE_</xsl:text><xsl:value-of select="$node17212"/><xsl:text>", jr.as_i(jr.JInt(23)))
    jr.set_field(this, "PARAM_NODE_17220", jr.as_i(jr.JInt(24)))
    jr.set_field(this, "PARAM_NODE_17223", jr.as_i(jr.JInt(25)))
    jr.set_field(this, "PARAM_NODE_17226", jr.as_i(jr.JInt(26)))
    jr.set_field(this, "NODE_</xsl:text><xsl:value-of select="$node17230"/><xsl:text>", jr.as_i(jr.JInt(27)))
    jr.set_field(this, "PARAM_NODE_17238", jr.as_i(jr.JInt(28)))
    jr.set_field(this, "PARAM_NODE_17241", jr.as_i(jr.JInt(29)))
    jr.set_field(this, "PARAM_NODE_17244", jr.as_i(jr.JInt(30)))
    jr.set_field(this, "NODE_</xsl:text><xsl:value-of select="$node17248"/><xsl:text>", jr.as_i(jr.JInt(31)))
    jr.set_field(this, "PARAM_NODE_17256", jr.as_i(jr.JInt(32)))
    jr.set_field(this, "PARAM_NODE_17259", jr.as_i(jr.JInt(33)))
    jr.set_field(this, "PARAM_NODE_17262", jr.as_i(jr.JInt(34)))
    jr.set_field(this, "NODE_</xsl:text><xsl:value-of select="$node17266"/><xsl:text>", jr.as_i(jr.JInt(35)))
    jr.set_field(this, "PARAM_NODE_17274", jr.as_i(jr.JInt(36)))
    jr.set_field(this, "PARAM_NODE_17277", jr.as_i(jr.JInt(37)))
    jr.set_field(this, "PARAM_NODE_17280", jr.as_i(jr.JInt(38)))
    jr.set_field(this, "NODE_</xsl:text><xsl:value-of select="$node17284"/><xsl:text>", jr.as_i(jr.JInt(39)))
    jr.set_field(this, "PARAM_NODE_17292", jr.as_i(jr.JInt(40)))
    jr.set_field(this, "PARAM_NODE_17295", jr.as_i(jr.JInt(41)))
    jr.set_field(this, "PARAM_NODE_17298", jr.as_i(jr.JInt(42)))
    jr.set_field(this, "NODE_</xsl:text><xsl:value-of select="$node17302"/><xsl:text>", jr.as_i(jr.JInt(43)))
    jr.set_field(this, "PARAM_NODE_17310", jr.as_i(jr.JInt(44)))
    jr.set_field(this, "PARAM_NODE_17313", jr.as_i(jr.JInt(45)))
    jr.set_field(this, "PARAM_NODE_17316", jr.as_i(jr.JInt(46)))
    jr.set_field(this, "NODE_</xsl:text><xsl:value-of select="$node17320"/><xsl:text>", jr.as_i(jr.JInt(47)))
    jr.set_field(this, "PARAM_NODE_17328", jr.as_i(jr.JInt(48)))
    jr.set_field(this, "PARAM_NODE_17331", jr.as_i(jr.JInt(49)))
    jr.set_field(this, "PARAM_NODE_17334", jr.as_i(jr.JInt(50)))
    jr.set_field(this, "NODE_</xsl:text><xsl:value-of select="$node17338"/><xsl:text>", jr.as_i(jr.JInt(51)))
    jr.set_field(this, "PARAM_NODE_17346", jr.as_i(jr.JInt(52)))
    jr.set_field(this, "PARAM_NODE_17349", jr.as_i(jr.JInt(53)))
    jr.set_field(this, "PARAM_NODE_17352", jr.as_i(jr.JInt(54)))
    jr.set_field(this, "NODE_</xsl:text><xsl:value-of select="$node17356"/><xsl:text>", jr.as_i(jr.JInt(55)))
    jr.set_field(this, "NODE_</xsl:text><xsl:value-of select="$node17386"/><xsl:text>", jr.as_i(jr.JInt(56)))
    jr.set_field(this, "NODE_</xsl:text><xsl:value-of select="$node17416"/><xsl:text>", jr.as_i(jr.JInt(57)))
    jr.set_field(this, "NODE_</xsl:text><xsl:value-of select="$node17421"/><xsl:text>", jr.as_i(jr.JInt(58)))
    jr.set_field(this, "PARAM_NODE_17429", jr.as_i(jr.JInt(59)))
    jr.set_field(this, "PARAM_NODE_17432", jr.as_i(jr.JInt(60)))
    jr.set_field(this, "PARAM_NODE_17435", jr.as_i(jr.JInt(61)))
    jr.set_field(this, "NODE_</xsl:text><xsl:value-of select="$node17439"/><xsl:text>", jr.as_i(jr.JInt(62)))
    jr.set_field(this, "PARAM_NODE_17447", jr.as_i(jr.JInt(63)))
    jr.set_field(this, "PARAM_NODE_17450", jr.as_i(jr.JInt(64)))
    jr.set_field(this, "PARAM_NODE_17453", jr.as_i(jr.JInt(65)))
    jr.set_field(this, "NODE_</xsl:text><xsl:value-of select="$node17461"/><xsl:text>", jr.as_i(jr.JInt(66)))
    jr.set_field(this, "NODE_</xsl:text><xsl:value-of select="$node17466"/><xsl:text>", jr.as_i(jr.JInt(67)))
    jr.set_field(this, "PARAM_NODE_17474", jr.as_i(jr.JInt(68)))
    jr.set_field(this, "PARAM_NODE_17477", jr.as_i(jr.JInt(69)))
    jr.set_field(this, "PARAM_NODE_17480", jr.as_i(jr.JInt(70)))
    jr.set_field(this, "NODE_</xsl:text><xsl:value-of select="$node17484"/><xsl:text>", jr.as_i(jr.JInt(71)))
    jr.set_field(this, "PARAM_NODE_17492", jr.as_i(jr.JInt(72)))
    jr.set_field(this, "PARAM_NODE_17495", jr.as_i(jr.JInt(73)))
    jr.set_field(this, "PARAM_NODE_17498", jr.as_i(jr.JInt(74)))
    jr.set_field(this, "NODE_</xsl:text><xsl:value-of select="$node17506"/><xsl:text>", jr.as_i(jr.JInt(75)))
    jr.set_field(this, "NODE_</xsl:text><xsl:value-of select="$node17511"/><xsl:text>", jr.as_i(jr.JInt(76)))
    jr.set_field(this, "PARAM_NODE_17519", jr.as_i(jr.JInt(77)))
    jr.set_field(this, "PARAM_NODE_17522", jr.as_i(jr.JInt(78)))
    jr.set_field(this, "PARAM_NODE_17525", jr.as_i(jr.JInt(79)))
    jr.set_field(this, "NODE_</xsl:text><xsl:value-of select="$node17529"/><xsl:text>", jr.as_i(jr.JInt(80)))
    jr.set_field(this, "PARAM_NODE_17537", jr.as_i(jr.JInt(81)))
    jr.set_field(this, "PARAM_NODE_17540", jr.as_i(jr.JInt(82)))
    jr.set_field(this, "PARAM_NODE_17543", jr.as_i(jr.JInt(83)))
    jr.set_field(this, "NODE_</xsl:text><xsl:value-of select="$node17551"/><xsl:text>", jr.as_i(jr.JInt(84)))
    jr.set_field(this, "NODE_</xsl:text><xsl:value-of select="$node17556"/><xsl:text>", jr.as_i(jr.JInt(85)))
    jr.set_field(this, "PARAM_NODE_17564", jr.as_i(jr.JInt(86)))
    jr.set_field(this, "PARAM_NODE_17567", jr.as_i(jr.JInt(87)))
    jr.set_field(this, "PARAM_NODE_17570", jr.as_i(jr.JInt(88)))
    jr.set_field(this, "NODE_</xsl:text><xsl:value-of select="$node17574"/><xsl:text>", jr.as_i(jr.JInt(89)))
    jr.set_field(this, "PARAM_NODE_17582", jr.as_i(jr.JInt(90)))
    jr.set_field(this, "PARAM_NODE_17585", jr.as_i(jr.JInt(91)))
    jr.set_field(this, "PARAM_NODE_17588", jr.as_i(jr.JInt(92)))
    jr.set_field(this, "NODE_</xsl:text><xsl:value-of select="$node17596"/><xsl:text>", jr.as_i(jr.JInt(93)))
    jr.set_field(this, "NODE_</xsl:text><xsl:value-of select="$node17626"/><xsl:text>", jr.as_i(jr.JInt(94)))
    jr.set_field(this, "NODE_17634", jr.as_i(jr.JInt(95)))
    jr.set_field(this, "PARAM_NODE_17642", jr.as_i(jr.JInt(96)))
    jr.set_field(this, "PARAM_NODE_17644", jr.as_i(jr.JInt(97)))
    jr.set_field(this, "PARAM_NODE_17647", jr.as_i(jr.JInt(98)))
    jr.set_field(this, "PARAM_NODE_17650", jr.as_i(jr.JInt(99)))
    jr.set_field(this, "PARAM_NODE_17653", jr.as_i(jr.JInt(100)))
    jr.set_field(this, "NODE_17658", jr.as_i(jr.JInt(101)))
    jr.set_field(this, "NODE_17688", jr.as_i(jr.JInt(102)))
    jr.set_field(this, "NODE_17699", jr.as_i(jr.JInt(103)))
    jr.set_field(this, "PARAM_NODE_17707", jr.as_i(jr.JInt(104)))
    jr.set_field(this, "PARAM_NODE_17709", jr.as_i(jr.JInt(105)))
    jr.set_field(this, "PARAM_NODE_17712", jr.as_i(jr.JInt(106)))
    jr.set_field(this, "PARAM_NODE_17715", jr.as_i(jr.JInt(107)))
    jr.set_field(this, "PARAM_NODE_17718", jr.as_i(jr.JInt(108)))
    jr.set_field(this, "NODE_17722", jr.as_i(jr.JInt(109)))
    jr.set_field(this, "NODE_17727", jr.as_i(jr.JInt(110)))
    jr.set_field(this, "PARAM_NODE_17735", jr.as_i(jr.JInt(111)))
    jr.set_field(this, "PARAM_NODE_17738", jr.as_i(jr.JInt(112)))
    jr.set_field(this, "PARAM_NODE_17741", jr.as_i(jr.JInt(113)))
    jr.set_field(this, "PARAM_NODE_17744", jr.as_i(jr.JInt(114)))
    jr.set_field(this, "NODE_17748", jr.as_i(jr.JInt(115)))
    jr.set_field(this, "PARAM_NODE_17756", jr.as_i(jr.JInt(116)))
    jr.set_field(this, "PARAM_NODE_17759", jr.as_i(jr.JInt(117)))
    jr.set_field(this, "PARAM_NODE_17762", jr.as_i(jr.JInt(118)))
    jr.set_field(this, "PARAM_NODE_</xsl:text><xsl:value-of select="$node17765"/><xsl:text>", jr.as_i(jr.JInt(119)))
    jr.set_field(this, "NODE_17773", jr.as_i(jr.JInt(120)))
    jr.set_field(this, "NODE_17778", jr.as_i(jr.JInt(121)))
    jr.set_field(this, "PARAM_NODE_17786", jr.as_i(jr.JInt(122)))
    jr.set_field(this, "PARAM_NODE_17789", jr.as_i(jr.JInt(123)))
    jr.set_field(this, "PARAM_NODE_17792", jr.as_i(jr.JInt(124)))
    jr.set_field(this, "NODE_17801", jr.as_i(jr.JInt(125)))
    jr.set_field(this, "NODE_17831", jr.as_i(jr.JInt(126)))
    jr.set_field(this, "NODE_</xsl:text><xsl:value-of select="$node17836"/><xsl:text>", jr.as_i(jr.JInt(127)))
    jr.set_field(this, "PARAM_NODE_17844", jr.as_i(jr.JInt(128)))
    jr.set_field(this, "PARAM_NODE_17846", jr.as_i(jr.JInt(129)))
    jr.set_field(this, "PARAM_NODE_17849", jr.as_i(jr.JInt(130)))
    jr.set_field(this, "PARAM_NODE_17852", jr.as_i(jr.JInt(131)))
    jr.set_field(this, "PARAM_NODE_17855", jr.as_i(jr.JInt(132)))
    jr.set_field(this, "NODE_17859", jr.as_i(jr.JInt(133)))
    jr.set_field(this, "NODE_17864", jr.as_i(jr.JInt(134)))
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>    jr.set_field(this, "PARAM_NODE_17872", jr.as_i(jr.JInt(135)))
    jr.set_field(this, "PARAM_NODE_17875", jr.as_i(jr.JInt(136)))
    jr.set_field(this, "PARAM_NODE_17878", jr.as_i(jr.JInt(137)))
    jr.set_field(this, "PARAM_NODE_17881", jr.as_i(jr.JInt(138)))
    jr.set_field(this, "NODE_17885", jr.as_i(jr.JInt(139)))
    jr.set_field(this, "PARAM_NODE_17893", jr.as_i(jr.JInt(140)))
    jr.set_field(this, "PARAM_NODE_17896", jr.as_i(jr.JInt(141)))
    jr.set_field(this, "PARAM_NODE_17899", jr.as_i(jr.JInt(142)))
    jr.set_field(this, "PARAM_NODE_17902", jr.as_i(jr.JInt(143)))
    jr.set_field(this, "NODE_17910", jr.as_i(jr.JInt(144)))
    jr.set_field(this, "NODE_17915", jr.as_i(jr.JInt(145)))
    jr.set_field(this, "PARAM_NODE_17923", jr.as_i(jr.JInt(146)))
    jr.set_field(this, "PARAM_NODE_17926", jr.as_i(jr.JInt(147)))
    jr.set_field(this, "PARAM_NODE_17929", jr.as_i(jr.JInt(148)))
    jr.set_field(this, "NODE_17933", jr.as_i(jr.JInt(149)))
    jr.set_field(this, "PARAM_NODE_17941", jr.as_i(jr.JInt(150)))
    jr.set_field(this, "PARAM_NODE_17944", jr.as_i(jr.JInt(151)))
    jr.set_field(this, "PARAM_NODE_17947", jr.as_i(jr.JInt(152)))
    jr.set_field(this, "NODE_17956", jr.as_i(jr.JInt(153)))
    jr.set_field(this, "NODE_17961", jr.as_i(jr.JInt(154)))
    jr.set_field(this, "NODE_17979", jr.as_i(jr.JInt(155)))
    jr.set_field(this, "NODE_17981", jr.as_i(jr.JInt(156)))
    jr.set_field(this, "NODE_</xsl:text><xsl:value-of select="$node18005"/><xsl:text>", jr.as_i(jr.JInt(157)))
    jr.set_field(this, "PARAM_NODE_18013", jr.as_i(jr.JInt(158)))
    jr.set_field(this, "PARAM_NODE_18015", jr.as_i(jr.JInt(159)))
    jr.set_field(this, "PARAM_NODE_18018", jr.as_i(jr.JInt(160)))
    jr.set_field(this, "PARAM_NODE_18021", jr.as_i(jr.JInt(161)))
    jr.set_field(this, "PARAM_NODE_18024", jr.as_i(jr.JInt(162)))
    jr.set_field(this, "NODE_18027", jr.as_i(jr.JInt(163)))
    jr.set_field(this, "PARAM_NODE_18035", jr.as_i(jr.JInt(164)))
    jr.set_field(this, "PARAM_NODE_18038", jr.as_i(jr.JInt(165)))
    jr.set_field(this, "PARAM_NODE_18041", jr.as_i(jr.JInt(166)))
    jr.set_field(this, "NODE_18045", jr.as_i(jr.JInt(167)))
    jr.set_field(this, "PARAM_NODE_18053", jr.as_i(jr.JInt(168)))
    jr.set_field(this, "PARAM_NODE_18055", jr.as_i(jr.JInt(169)))
    jr.set_field(this, "PARAM_NODE_18058", jr.as_i(jr.JInt(170)))
    jr.set_field(this, "PARAM_NODE_18061", jr.as_i(jr.JInt(171)))
    jr.set_field(this, "PARAM_NODE_18064", jr.as_i(jr.JInt(172)))
    jr.set_field(this, "NODE_18067", jr.as_i(jr.JInt(173)))
    jr.set_field(this, "PARAM_NODE_18075", jr.as_i(jr.JInt(174)))
    jr.set_field(this, "PARAM_NODE_18078", jr.as_i(jr.JInt(175)))
    jr.set_field(this, "PARAM_NODE_18081", jr.as_i(jr.JInt(176)))
    jr.set_field(this, "NODE_18085", jr.as_i(jr.JInt(177)))
    jr.set_field(this, "PARAM_NODE_18093", jr.as_i(jr.JInt(178)))
    jr.set_field(this, "PARAM_NODE_18095", jr.as_i(jr.JInt(179)))
    jr.set_field(this, "PARAM_NODE_18098", jr.as_i(jr.JInt(180)))
    jr.set_field(this, "PARAM_NODE_</xsl:text><xsl:value-of select="$node18101"/><xsl:text>", jr.as_i(jr.JInt(181)))
    jr.set_field(this, "PARAM_NODE_18104", jr.as_i(jr.JInt(182)))
    jr.set_field(this, "NODE_18107", jr.as_i(jr.JInt(183)))
    jr.set_field(this, "PARAM_NODE_18115", jr.as_i(jr.JInt(184)))
    jr.set_field(this, "PARAM_NODE_18118", jr.as_i(jr.JInt(185)))
    jr.set_field(this, "PARAM_NODE_18121", jr.as_i(jr.JInt(186)))
    jr.set_field(this, "NODE_18127", jr.as_i(jr.JInt(187)))
    jr.set_field(this, "NODE_18132", jr.as_i(jr.JInt(188)))
    jr.set_field(this, "PARAM_NODE_18140", jr.as_i(jr.JInt(189)))
    jr.set_field(this, "PARAM_NODE_18143", jr.as_i(jr.JInt(190)))
    jr.set_field(this, "PARAM_NODE_18146", jr.as_i(jr.JInt(191)))
    jr.set_field(this, "NODE_18150", jr.as_i(jr.JInt(192)))
    jr.set_field(this, "PARAM_NODE_18158", jr.as_i(jr.JInt(193)))
    jr.set_field(this, "PARAM_NODE_</xsl:text><xsl:value-of select="$node18161"/><xsl:text>", jr.as_i(jr.JInt(194)))
    jr.set_field(this, "PARAM_NODE_18164", jr.as_i(jr.JInt(195)))
    jr.set_field(this, "NODE_18168", jr.as_i(jr.JInt(196)))
    jr.set_field(this, "PARAM_NODE_18176", jr.as_i(jr.JInt(197)))
    jr.set_field(this, "PARAM_NODE_</xsl:text><xsl:value-of select="$node18179"/><xsl:text>", jr.as_i(jr.JInt(198)))
    jr.set_field(this, "PARAM_NODE_18182", jr.as_i(jr.JInt(199)))
    jr.set_field(this, "NODE_18188", jr.as_i(jr.JInt(200)))
    jr.set_field(this, "NODE_18211", jr.as_i(jr.JInt(201)))
    jr.set_field(this, "NODE_18241", jr.as_i(jr.JInt(202)))
    jr.set_field(this, "NODE_18246", jr.as_i(jr.JInt(203)))
    jr.set_field(this, "NODE_18264", jr.as_i(jr.JInt(204)))
    jr.set_field(this, "PARAM_NODE_18272", jr.as_i(jr.JInt(205)))
    jr.set_field(this, "PARAM_NODE_</xsl:text><xsl:value-of select="$node18275"/><xsl:text>", jr.as_i(jr.JInt(206)))
    jr.set_field(this, "PARAM_NODE_18278", jr.as_i(jr.JInt(207)))
    jr.set_field(this, "NODE_18282", jr.as_i(jr.JInt(208)))
    jr.set_field(this, "PARAM_NODE_18290", jr.as_i(jr.JInt(209)))
    jr.set_field(this, "PARAM_NODE_</xsl:text><xsl:value-of select="$node18293"/><xsl:text>", jr.as_i(jr.JInt(210)))
    jr.set_field(this, "PARAM_NODE_18296", jr.as_i(jr.JInt(211)))
    jr.set_field(this, "NODE_18301", jr.as_i(jr.JInt(212)))
    jr.set_field(this, "NODE_18306", jr.as_i(jr.JInt(213)))
    jr.set_field(this, "NODE_18324", jr.as_i(jr.JInt(214)))
    jr.set_field(this, "PARAM_NODE_18332", jr.as_i(jr.JInt(215)))
    jr.set_field(this, "PARAM_NODE_18334", jr.as_i(jr.JInt(216)))
    jr.set_field(this, "NODE_18338", jr.as_i(jr.JInt(217)))
    jr.set_field(this, "PARAM_NODE_18346", jr.as_i(jr.JInt(218)))
    jr.set_field(this, "NODE_18350", jr.as_i(jr.JInt(219)))
    jr.set_field(this, "PARAM_NODE_18358", jr.as_i(jr.JInt(220)))
    jr.set_field(this, "NODE_18362", jr.as_i(jr.JInt(221)))
    jr.set_field(this, "PARAM_NODE_18370", jr.as_i(jr.JInt(222)))
    jr.set_field(this, "NODE_18375", jr.as_i(jr.JInt(223)))
    jr.set_field(this, "NODE_18380", jr.as_i(jr.JInt(224)))
    jr.set_field(this, "NODE_18397", jr.as_i(jr.JInt(225)))
    jr.set_field(this, "NODE_18402", jr.as_i(jr.JInt(226)))
    jr.set_field(this, "PARAM_NODE_18410", jr.as_i(jr.JInt(227)))
    jr.set_field(this, "PARAM_NODE_18413", jr.as_i(jr.JInt(228)))
    jr.set_field(this, "PARAM_NODE_18416", jr.as_i(jr.JInt(229)))
    jr.set_field(this, "NODE_18420", jr.as_i(jr.JInt(230)))
    jr.set_field(this, "PARAM_NODE_18428", jr.as_i(jr.JInt(231)))
    jr.set_field(this, "PARAM_NODE_18431", jr.as_i(jr.JInt(232)))
    jr.set_field(this, "PARAM_NODE_18434", jr.as_i(jr.JInt(233)))
    jr.set_field(this, "NODE_18438", jr.as_i(jr.JInt(234)))
    jr.set_field(this, "PARAM_NODE_18446", jr.as_i(jr.JInt(235)))
    jr.set_field(this, "PARAM_NODE_18449", jr.as_i(jr.JInt(236)))
    jr.set_field(this, "PARAM_NODE_18452", jr.as_i(jr.JInt(237)))
    jr.set_field(this, "NODE_18456", jr.as_i(jr.JInt(238)))
    jr.set_field(this, "NODE_18461", jr.as_i(jr.JInt(239)))
    jr.set_field(this, "NODE_18463", jr.as_i(jr.JInt(240)))
    jr.set_field(this, "NODE_18481", jr.as_i(jr.JInt(241)))
    jr.set_field(this, "NODE_18506", jr.as_i(jr.JInt(242)))
    jr.set_field(this, "PARAM_NODE_18514", jr.as_i(jr.JInt(243)))
    jr.set_field(this, "PARAM_NODE_18516", jr.as_i(jr.JInt(244)))
    jr.set_field(this, "PARAM_NODE_18519", jr.as_i(jr.JInt(245)))
    jr.set_field(this, "PARAM_NODE_18522", jr.as_i(jr.JInt(246)))
    jr.set_field(this, "PARAM_NODE_18525", jr.as_i(jr.JInt(247)))
    jr.set_field(this, "NODE_18528", jr.as_i(jr.JInt(248)))
    jr.set_field(this, "PARAM_NODE_18536", jr.as_i(jr.JInt(249)))
    jr.set_field(this, "PARAM_NODE_18539", jr.as_i(jr.JInt(250)))
    jr.set_field(this, "PARAM_NODE_18542", jr.as_i(jr.JInt(251)))
    jr.set_field(this, "NODE_18551", jr.as_i(jr.JInt(252)))
    jr.set_field(this, "NODE_</xsl:text><xsl:value-of select="$node18556"/><xsl:text>", jr.as_i(jr.JInt(253)))
    jr.set_field(this, "PARAM_NODE_18564", jr.as_i(jr.JInt(254)))
    jr.set_field(this, "PARAM_NODE_18567", jr.as_i(jr.JInt(255)))
    jr.set_field(this, "PARAM_NODE_18570", jr.as_i(jr.JInt(256)))
    jr.set_field(this, "NODE_18574", jr.as_i(jr.JInt(257)))
    jr.set_field(this, "PARAM_NODE_18582", jr.as_i(jr.JInt(258)))
    jr.set_field(this, "PARAM_NODE_18585", jr.as_i(jr.JInt(259)))
    jr.set_field(this, "PARAM_NODE_18588", jr.as_i(jr.JInt(260)))
    jr.set_field(this, "NODE_18592", jr.as_i(jr.JInt(261)))
    jr.set_field(this, "PARAM_NODE_18600", jr.as_i(jr.JInt(262)))
    jr.set_field(this, "PARAM_NODE_18603", jr.as_i(jr.JInt(263)))
    jr.set_field(this, "PARAM_NODE_18606", jr.as_i(jr.JInt(264)))
    jr.set_field(this, "NODE_18610", jr.as_i(jr.JInt(265)))
    jr.set_field(this, "NODE_18615", jr.as_i(jr.JInt(266)))
    jr.set_field(this, "NODE_18617", jr.as_i(jr.JInt(267)))
    jr.set_field(this, "NODE_18635", jr.as_i(jr.JInt(268)))
    jr.set_field(this, "NODE_18660", jr.as_i(jr.JInt(269)))
    jr.set_field(this, "PARAM_NODE_18668", jr.as_i(jr.JInt(270)))
    jr.set_field(this, "PARAM_NODE_18670", jr.as_i(jr.JInt(271)))
    jr.set_field(this, "PARAM_NODE_18673", jr.as_i(jr.JInt(272)))
    jr.set_field(this, "PARAM_NODE_18676", jr.as_i(jr.JInt(273)))
    jr.set_field(this, "PARAM_NODE_18679", jr.as_i(jr.JInt(274)))
    jr.set_field(this, "NODE_18682", jr.as_i(jr.JInt(275)))
    jr.set_field(this, "PARAM_NODE_18690", jr.as_i(jr.JInt(276)))
    jr.set_field(this, "PARAM_NODE_18693", jr.as_i(jr.JInt(277)))
    jr.set_field(this, "PARAM_NODE_18696", jr.as_i(jr.JInt(278)))
    jr.set_field(this, "NODE_18701", jr.as_i(jr.JInt(279)))
    jr.set_field(this, "NODE_18711", jr.as_i(jr.JInt(280)))
    jr.set_field(this, "NODE_18716", jr.as_i(jr.JInt(281)))
    jr.set_field(this, "PARAM_NODE_18724", jr.as_i(jr.JInt(282)))
    jr.set_field(this, "PARAM_NODE_18727", jr.as_i(jr.JInt(283)))
    jr.set_field(this, "PARAM_NODE_18730", jr.as_i(jr.JInt(284)))
    jr.set_field(this, "NODE_18734", jr.as_i(jr.JInt(285)))
    jr.set_field(this, "PARAM_NODE_18742", jr.as_i(jr.JInt(286)))
    jr.set_field(this, "PARAM_NODE_</xsl:text><xsl:value-of select="$node18745"/><xsl:text>", jr.as_i(jr.JInt(287)))
    jr.set_field(this, "PARAM_NODE_18748", jr.as_i(jr.JInt(288)))
    jr.set_field(this, "NODE_18752", jr.as_i(jr.JInt(289)))
    jr.set_field(this, "PARAM_NODE_18760", jr.as_i(jr.JInt(290)))
    jr.set_field(this, "PARAM_NODE_18763", jr.as_i(jr.JInt(291)))
    jr.set_field(this, "PARAM_NODE_18766", jr.as_i(jr.JInt(292)))
    jr.set_field(this, "NODE_18770", jr.as_i(jr.JInt(293)))
    jr.set_field(this, "NODE_18775", jr.as_i(jr.JInt(294)))
    jr.set_field(this, "NODE_18777", jr.as_i(jr.JInt(295)))
    jr.set_field(this, "NODE_18795", jr.as_i(jr.JInt(296)))
    jr.set_field(this, "NODE_</xsl:text><xsl:value-of select="$node18820"/><xsl:text>", jr.as_i(jr.JInt(297)))
    jr.set_field(this, "PARAM_NODE_18828", jr.as_i(jr.JInt(298)))
    jr.set_field(this, "PARAM_NODE_</xsl:text><xsl:value-of select="$node18830"/><xsl:text>", jr.as_i(jr.JInt(299)))
</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>    jr.set_field(this, "PARAM_NODE_18833", jr.as_i(jr.JInt(300)))
    jr.set_field(this, "PARAM_NODE_18836", jr.as_i(jr.JInt(301)))
    jr.set_field(this, "PARAM_NODE_18839", jr.as_i(jr.JInt(302)))
    jr.set_field(this, "NODE_18842", jr.as_i(jr.JInt(303)))
    jr.set_field(this, "PARAM_NODE_18850", jr.as_i(jr.JInt(304)))
    jr.set_field(this, "PARAM_NODE_18853", jr.as_i(jr.JInt(305)))
    jr.set_field(this, "PARAM_NODE_18856", jr.as_i(jr.JInt(306)))
    jr.set_field(this, "NODE_18860", jr.as_i(jr.JInt(307)))
    jr.set_field(this, "PARAM_NODE_18868", jr.as_i(jr.JInt(308)))
    jr.set_field(this, "PARAM_NODE_18870", jr.as_i(jr.JInt(309)))
    jr.set_field(this, "PARAM_NODE_18873", jr.as_i(jr.JInt(310)))
    jr.set_field(this, "PARAM_NODE_18876", jr.as_i(jr.JInt(311)))
    jr.set_field(this, "PARAM_NODE_18879", jr.as_i(jr.JInt(312)))
    jr.set_field(this, "PARAM_NODE_18882", jr.as_i(jr.JInt(313)))
    jr.set_field(this, "NODE_18890", jr.as_i(jr.JInt(314)))
    jr.set_field(this, "NODE_18895", jr.as_i(jr.JInt(315)))
    jr.set_field(this, "PARAM_NODE_18903", jr.as_i(jr.JInt(316)))
    jr.set_field(this, "PARAM_NODE_18905", jr.as_i(jr.JInt(317)))
    jr.set_field(this, "NODE_18909", jr.as_i(jr.JInt(318)))
    jr.set_field(this, "PARAM_NODE_18917", jr.as_i(jr.JInt(319)))
    jr.set_field(this, "PARAM_NODE_18919", jr.as_i(jr.JInt(320)))
    jr.set_field(this, "PARAM_NODE_18922", jr.as_i(jr.JInt(321)))
    jr.set_field(this, "PARAM_NODE_18925", jr.as_i(jr.JInt(322)))
    jr.set_field(this, "PARAM_NODE_18928", jr.as_i(jr.JInt(323)))
    jr.set_field(this, "PARAM_NODE_18931", jr.as_i(jr.JInt(324)))
    jr.set_field(this, "NODE_18935", jr.as_i(jr.JInt(325)))
    jr.set_field(this, "NODE_18965", jr.as_i(jr.JInt(326)))
    jr.set_field(this, "NODE_18970", jr.as_i(jr.JInt(327)))
    jr.set_field(this, "NODE_18975", jr.as_i(jr.JInt(328)))
    jr.set_field(this, "NODE_18993", jr.as_i(jr.JInt(329)))
    jr.set_field(this, "PARAM_NODE_19001", jr.as_i(jr.JInt(330)))
    jr.set_field(this, "PARAM_NODE_19004", jr.as_i(jr.JInt(331)))
    jr.set_field(this, "PARAM_NODE_19007", jr.as_i(jr.JInt(332)))
    jr.set_field(this, "NODE_19011", jr.as_i(jr.JInt(333)))
    jr.set_field(this, "PARAM_NODE_19019", jr.as_i(jr.JInt(334)))
    jr.set_field(this, "PARAM_NODE_19022", jr.as_i(jr.JInt(335)))
    jr.set_field(this, "PARAM_NODE_19025", jr.as_i(jr.JInt(336)))
    jr.set_field(this, "NODE_19029", jr.as_i(jr.JInt(337)))
    jr.set_field(this, "NODE_19034", jr.as_i(jr.JInt(338)))
    jr.set_field(this, "NODE_19052", jr.as_i(jr.JInt(339)))
    jr.set_field(this, "PARAM_NODE_19060", jr.as_i(jr.JInt(340)))
    jr.set_field(this, "PARAM_NODE_19063", jr.as_i(jr.JInt(341)))
    jr.set_field(this, "PARAM_NODE_19066", jr.as_i(jr.JInt(342)))
    jr.set_field(this, "NODE_19072", jr.as_i(jr.JInt(343)))
    jr.set_field(this, "NODE_19077", jr.as_i(jr.JInt(344)))
    jr.set_field(this, "NODE_19095", jr.as_i(jr.JInt(345)))
    jr.set_field(this, "PARAM_NODE_19103", jr.as_i(jr.JInt(346)))
    jr.set_field(this, "PARAM_NODE_19106", jr.as_i(jr.JInt(347)))
    jr.set_field(this, "PARAM_NODE_19109", jr.as_i(jr.JInt(348)))
    jr.set_field(this, "NODE_19113", jr.as_i(jr.JInt(349)))
    jr.set_field(this, "PARAM_NODE_19121", jr.as_i(jr.JInt(350)))
    jr.set_field(this, "PARAM_NODE_19124", jr.as_i(jr.JInt(351)))
    jr.set_field(this, "PARAM_NODE_19127", jr.as_i(jr.JInt(352)))
    jr.set_field(this, "NODE_19136", jr.as_i(jr.JInt(353)))
    jr.set_field(this, "NODE_19166", jr.as_i(jr.JInt(354)))
    jr.set_field(this, "NODE_19171", jr.as_i(jr.JInt(355)))
    jr.set_field(this, "NODE_19190", jr.as_i(jr.JInt(356)))
    jr.set_field(this, "PARAM_NODE_19198", jr.as_i(jr.JInt(357)))
    jr.set_field(this, "PARAM_NODE_19201", jr.as_i(jr.JInt(358)))
    jr.set_field(this, "NODE_19206", jr.as_i(jr.JInt(359)))
    jr.set_field(this, "NODE_19236", jr.as_i(jr.JInt(360)))
    jr.set_field(this, "NODE_19241", jr.as_i(jr.JInt(361)))
    jr.set_field(this, "NODE_19259", jr.as_i(jr.JInt(362)))
    jr.set_field(this, "PARAM_NODE_19267", jr.as_i(jr.JInt(363)))
    jr.set_field(this, "PARAM_NODE_19270", jr.as_i(jr.JInt(364)))
    jr.set_field(this, "PARAM_NODE_19273", jr.as_i(jr.JInt(365)))
    jr.set_field(this, "NODE_19277", jr.as_i(jr.JInt(366)))
    jr.set_field(this, "PARAM_NODE_19285", jr.as_i(jr.JInt(367)))
    jr.set_field(this, "PARAM_NODE_19288", jr.as_i(jr.JInt(368)))
    jr.set_field(this, "PARAM_NODE_19291", jr.as_i(jr.JInt(369)))
    jr.set_field(this, "NODE_19296", jr.as_i(jr.JInt(370)))
    jr.set_field(this, "NODE_19301", jr.as_i(jr.JInt(371)))
    jr.set_field(this, "NODE_19319", jr.as_i(jr.JInt(372)))
    jr.set_field(this, "PARAM_NODE_19327", jr.as_i(jr.JInt(373)))
    jr.set_field(this, "PARAM_NODE_19330", jr.as_i(jr.JInt(374)))
    jr.set_field(this, "PARAM_NODE_19333", jr.as_i(jr.JInt(375)))
    jr.set_field(this, "NODE_19337", jr.as_i(jr.JInt(376)))
    jr.set_field(this, "PARAM_NODE_19345", jr.as_i(jr.JInt(377)))
    jr.set_field(this, "PARAM_NODE_19348", jr.as_i(jr.JInt(378)))
    jr.set_field(this, "PARAM_NODE_19351", jr.as_i(jr.JInt(379)))
    jr.set_field(this, "NODE_19356", jr.as_i(jr.JInt(380)))
    jr.set_field(this, "NODE_19361", jr.as_i(jr.JInt(381)))
    jr.set_field(this, "NODE_19379", jr.as_i(jr.JInt(382)))
    jr.set_field(this, "PARAM_NODE_19387", jr.as_i(jr.JInt(383)))
    jr.set_field(this, "PARAM_NODE_19390", jr.as_i(jr.JInt(384)))
    jr.set_field(this, "PARAM_NODE_19393", jr.as_i(jr.JInt(385)))
    jr.set_field(this, "NODE_19397", jr.as_i(jr.JInt(386)))
    jr.set_field(this, "PARAM_NODE_19405", jr.as_i(jr.JInt(387)))
    jr.set_field(this, "PARAM_NODE_19408", jr.as_i(jr.JInt(388)))
    jr.set_field(this, "PARAM_NODE_19411", jr.as_i(jr.JInt(389)))
    jr.set_field(this, "NODE_19416", jr.as_i(jr.JInt(390)))
    jr.set_field(this, "NODE_19421", jr.as_i(jr.JInt(391)))
    jr.set_field(this, "NODE_19439", jr.as_i(jr.JInt(392)))
    jr.set_field(this, "PARAM_NODE_</xsl:text><xsl:value-of select="$node19447"/><xsl:text>", jr.as_i(jr.JInt(393)))
    jr.set_field(this, "PARAM_NODE_19450", jr.as_i(jr.JInt(394)))
    jr.set_field(this, "PARAM_NODE_19453", jr.as_i(jr.JInt(395)))
    jr.set_field(this, "NODE_19457", jr.as_i(jr.JInt(396)))
    jr.set_field(this, "PARAM_NODE_19465", jr.as_i(jr.JInt(397)))
    jr.set_field(this, "PARAM_NODE_19468", jr.as_i(jr.JInt(398)))
    jr.set_field(this, "PARAM_NODE_19471", jr.as_i(jr.JInt(399)))
    jr.set_field(this, "NODE_19476", jr.as_i(jr.JInt(400)))
    jr.set_field(this, "NODE_19481", jr.as_i(jr.JInt(401)))
    jr.set_field(this, "NODE_19499", jr.as_i(jr.JInt(402)))
    jr.set_field(this, "PARAM_NODE_</xsl:text><xsl:value-of select="$node19507"/><xsl:text>", jr.as_i(jr.JInt(403)))
    jr.set_field(this, "PARAM_NODE_19510", jr.as_i(jr.JInt(404)))
    jr.set_field(this, "PARAM_NODE_19513", jr.as_i(jr.JInt(405)))
    jr.set_field(this, "NODE_19517", jr.as_i(jr.JInt(406)))
    jr.set_field(this, "PARAM_NODE_19525", jr.as_i(jr.JInt(407)))
    jr.set_field(this, "PARAM_NODE_19528", jr.as_i(jr.JInt(408)))
    jr.set_field(this, "PARAM_NODE_</xsl:text><xsl:value-of select="$node19531"/><xsl:text>", jr.as_i(jr.JInt(409)))
    jr.set_field(this, "NODE_</xsl:text><xsl:value-of select="$node19536"/><xsl:text>", jr.as_i(jr.JInt(410)))
    jr.set_field(this, "NODE_19559", jr.as_i(jr.JInt(411)))
    jr.set_field(this, "NODE_19564", jr.as_i(jr.JInt(412)))
    jr.set_field(this, "NODE_19578", jr.as_i(jr.JInt(413)))
    jr.set_field(this, "PARAM_NODE_19586", jr.as_i(jr.JInt(414)))
    jr.set_field(this, "PARAM_NODE_19588", jr.as_i(jr.JInt(415)))
    jr.set_field(this, "NODE_19592", jr.as_i(jr.JInt(416)))
    jr.set_field(this, "PARAM_NODE_19600", jr.as_i(jr.JInt(417)))
    jr.set_field(this, "PARAM_NODE_</xsl:text><xsl:value-of select="$node19603"/><xsl:text>", jr.as_i(jr.JInt(418)))
    jr.set_field(this, "NODE_19606", jr.as_i(jr.JInt(419)))
    jr.set_field(this, "PARAM_NODE_19614", jr.as_i(jr.JInt(420)))
    jr.set_field(this, "PARAM_NODE_19617", jr.as_i(jr.JInt(421)))
    jr.set_field(this, "NODE_19620", jr.as_i(jr.JInt(422)))
    jr.set_field(this, "PARAM_NODE_19628", jr.as_i(jr.JInt(423)))
    jr.set_field(this, "PARAM_NODE_19631", jr.as_i(jr.JInt(424)))
    jr.set_field(this, "NODE_19634", jr.as_i(jr.JInt(425)))
    jr.set_field(this, "PARAM_NODE_19642", jr.as_i(jr.JInt(426)))
    jr.set_field(this, "PARAM_NODE_19645", jr.as_i(jr.JInt(427)))
    jr.set_field(this, "PARAM_NODE_19648", jr.as_i(jr.JInt(428)))
    jr.set_field(this, "NODE_19652", jr.as_i(jr.JInt(429)))
    jr.set_field(this, "NODE_19657", jr.as_i(jr.JInt(430)))
    jr.set_field(this, "NODE_19676", jr.as_i(jr.JInt(431)))
    jr.set_field(this, "NODE_19681", jr.as_i(jr.JInt(432)))
    jr.set_field(this, "NODE_19699", jr.as_i(jr.JInt(433)))
    jr.set_field(this, "PARAM_NODE_19707", jr.as_i(jr.JInt(434)))
    jr.set_field(this, "PARAM_NODE_</xsl:text><xsl:value-of select="$node19710"/><xsl:text>", jr.as_i(jr.JInt(435)))
    jr.set_field(this, "PARAM_NODE_19713", jr.as_i(jr.JInt(436)))
    jr.set_field(this, "NODE_19719", jr.as_i(jr.JInt(437)))
    jr.set_field(this, "NODE_19724", jr.as_i(jr.JInt(438)))
    jr.set_field(this, "NODE_19743", jr.as_i(jr.JInt(439)))
    jr.set_field(this, "NODE_19748", jr.as_i(jr.JInt(440)))
    jr.set_field(this, "NODE_</xsl:text><xsl:value-of select="$node19766"/><xsl:text>", jr.as_i(jr.JInt(441)))
    jr.set_field(this, "PARAM_NODE_19774", jr.as_i(jr.JInt(442)))
    jr.set_field(this, "PARAM_NODE_19777", jr.as_i(jr.JInt(443)))
    jr.set_field(this, "PARAM_NODE_</xsl:text><xsl:value-of select="$node19780"/><xsl:text>", jr.as_i(jr.JInt(444)))
    jr.set_field(this, "NODE_19786", jr.as_i(jr.JInt(445)))
    jr.set_field(this, "NODE_19791", jr.as_i(jr.JInt(446)))
    jr.set_field(this, "NODE_19810", jr.as_i(jr.JInt(447)))
    jr.set_field(this, "NODE_19815", jr.as_i(jr.JInt(448)))
    jr.set_field(this, "NODE_19833", jr.as_i(jr.JInt(449)))
    jr.set_field(this, "PARAM_NODE_19841", jr.as_i(jr.JInt(450)))
    jr.set_field(this, "PARAM_NODE_19843", jr.as_i(jr.JInt(451)))
    jr.set_field(this, "PARAM_NODE_19846", jr.as_i(jr.JInt(452)))
    jr.set_field(this, "PARAM_NODE_19849", jr.as_i(jr.JInt(453)))
    jr.set_field(this, "PARAM_NODE_19852", jr.as_i(jr.JInt(454)))
    jr.set_field(this, "NODE_19855", jr.as_i(jr.JInt(455)))
    jr.set_field(this, "PARAM_NODE_19863", jr.as_i(jr.JInt(456)))
    jr.set_field(this, "PARAM_NODE_</xsl:text><xsl:value-of select="$node19865"/><xsl:text>", jr.as_i(jr.JInt(457)))
    jr.set_field(this, "PARAM_NODE_19868", jr.as_i(jr.JInt(458)))
    jr.set_field(this, "PARAM_NODE_19871", jr.as_i(jr.JInt(459)))
    jr.set_field(this, "PARAM_NODE_19874", jr.as_i(jr.JInt(460)))
    jr.set_field(this, "PARAM_NODE_19877", jr.as_i(jr.JInt(461)))
    jr.set_field(this, "NODE_19883", jr.as_i(jr.JInt(462)))
    jr.set_field(this, "NODE_19906", jr.as_i(jr.JInt(463)))
    jr.set_field(this, "NODE_19911", jr.as_i(jr.JInt(464)))
    jr.set_field(this, "NODE_19925", jr.as_i(jr.JInt(465)))
    jr.set_field(this, "NODE_19930", jr.as_i(jr.JInt(466)))
</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>    jr.set_field(this, "NODE_19948", jr.as_i(jr.JInt(467)))
    jr.set_field(this, "PARAM_NODE_19956", jr.as_i(jr.JInt(468)))
    jr.set_field(this, "PARAM_NODE_19959", jr.as_i(jr.JInt(469)))
    jr.set_field(this, "PARAM_NODE_19962", jr.as_i(jr.JInt(470)))
    jr.set_field(this, "NODE_19968", jr.as_i(jr.JInt(471)))
    jr.set_field(this, "NODE_19973", jr.as_i(jr.JInt(472)))
    jr.set_field(this, "NODE_19987", jr.as_i(jr.JInt(473)))
    jr.set_field(this, "NODE_19992", jr.as_i(jr.JInt(474)))
    jr.set_field(this, "NODE_20010", jr.as_i(jr.JInt(475)))
    jr.set_field(this, "PARAM_NODE_20018", jr.as_i(jr.JInt(476)))
    jr.set_field(this, "PARAM_NODE_20021", jr.as_i(jr.JInt(477)))
    jr.set_field(this, "PARAM_NODE_20024", jr.as_i(jr.JInt(478)))
    jr.set_field(this, "NODE_20030", jr.as_i(jr.JInt(479)))
    jr.set_field(this, "NODE_20035", jr.as_i(jr.JInt(480)))
    jr.set_field(this, "NODE_20049", jr.as_i(jr.JInt(481)))
    jr.set_field(this, "NODE_20054", jr.as_i(jr.JInt(482)))
    jr.set_field(this, "NODE_20072", jr.as_i(jr.JInt(483)))
    jr.set_field(this, "PARAM_NODE_20080", jr.as_i(jr.JInt(484)))
    jr.set_field(this, "PARAM_NODE_20082", jr.as_i(jr.JInt(485)))
    jr.set_field(this, "PARAM_NODE_20085", jr.as_i(jr.JInt(486)))
    jr.set_field(this, "PARAM_NODE_20088", jr.as_i(jr.JInt(487)))
    jr.set_field(this, "PARAM_NODE_20091", jr.as_i(jr.JInt(488)))
    jr.set_field(this, "NODE_20094", jr.as_i(jr.JInt(489)))
    jr.set_field(this, "PARAM_NODE_20102", jr.as_i(jr.JInt(490)))
    jr.set_field(this, "PARAM_NODE_20104", jr.as_i(jr.JInt(491)))
    jr.set_field(this, "PARAM_NODE_20107", jr.as_i(jr.JInt(492)))
    jr.set_field(this, "PARAM_NODE_20110", jr.as_i(jr.JInt(493)))
    jr.set_field(this, "PARAM_NODE_</xsl:text><xsl:value-of select="$node20113"/><xsl:text>", jr.as_i(jr.JInt(494)))
    jr.set_field(this, "PARAM_NODE_20116", jr.as_i(jr.JInt(495)))
    jr.set_field(this, "NODE_20121", jr.as_i(jr.JInt(496)))
    jr.set_field(this, "NODE_20144", jr.as_i(jr.JInt(497)))
    jr.set_field(this, "NODE_20149", jr.as_i(jr.JInt(498)))
    jr.set_field(this, "NODE_20168", jr.as_i(jr.JInt(499)))
    jr.set_field(this, "PARAM_NODE_20176", jr.as_i(jr.JInt(500)))
    jr.set_field(this, "PARAM_NODE_20179", jr.as_i(jr.JInt(501)))
    jr.set_field(this, "NODE_20182", jr.as_i(jr.JInt(502)))
    jr.set_field(this, "PARAM_NODE_20190", jr.as_i(jr.JInt(503)))
    jr.set_field(this, "PARAM_NODE_20193", jr.as_i(jr.JInt(504)))
    jr.set_field(this, "NODE_20196", jr.as_i(jr.JInt(505)))
    jr.set_field(this, "PARAM_NODE_20204", jr.as_i(jr.JInt(506)))
    jr.set_field(this, "PARAM_NODE_20207", jr.as_i(jr.JInt(507)))
    jr.set_field(this, "PARAM_NODE_20210", jr.as_i(jr.JInt(508)))
    jr.set_field(this, "NODE_</xsl:text><xsl:value-of select="$node20214"/><xsl:text>", jr.as_i(jr.JInt(509)))
    jr.set_field(this, "PARAM_NODE_20222", jr.as_i(jr.JInt(510)))
    jr.set_field(this, "PARAM_NODE_20225", jr.as_i(jr.JInt(511)))
    jr.set_field(this, "PARAM_NODE_20228", jr.as_i(jr.JInt(512)))
    jr.set_field(this, "NODE_20232", jr.as_i(jr.JInt(513)))
    jr.set_field(this, "PARAM_NODE_20240", jr.as_i(jr.JInt(514)))
    jr.set_field(this, "PARAM_NODE_20242", jr.as_i(jr.JInt(515)))
    jr.set_field(this, "PARAM_NODE_20245", jr.as_i(jr.JInt(516)))
    jr.set_field(this, "PARAM_NODE_20248", jr.as_i(jr.JInt(517)))
    jr.set_field(this, "PARAM_NODE_20251", jr.as_i(jr.JInt(518)))
    jr.set_field(this, "PARAM_NODE_20254", jr.as_i(jr.JInt(519)))
    jr.set_field(this, "NODE_20258", jr.as_i(jr.JInt(520)))
    jr.set_field(this, "NODE_20263", jr.as_i(jr.JInt(521)))
    jr.set_field(this, "NODE_20282", jr.as_i(jr.JInt(522)))
    jr.set_field(this, "PARAM_NODE_20290", jr.as_i(jr.JInt(523)))
    jr.set_field(this, "PARAM_NODE_20293", jr.as_i(jr.JInt(524)))
    jr.set_field(this, "NODE_20296", jr.as_i(jr.JInt(525)))
    jr.set_field(this, "PARAM_NODE_20304", jr.as_i(jr.JInt(526)))
    jr.set_field(this, "PARAM_NODE_20307", jr.as_i(jr.JInt(527)))
    jr.set_field(this, "NODE_</xsl:text><xsl:value-of select="$node20310"/><xsl:text>", jr.as_i(jr.JInt(528)))
    jr.set_field(this, "PARAM_NODE_20318", jr.as_i(jr.JInt(529)))
    jr.set_field(this, "PARAM_NODE_20321", jr.as_i(jr.JInt(530)))
    jr.set_field(this, "PARAM_NODE_20324", jr.as_i(jr.JInt(531)))
    jr.set_field(this, "NODE_20328", jr.as_i(jr.JInt(532)))
    jr.set_field(this, "PARAM_NODE_20336", jr.as_i(jr.JInt(533)))
    jr.set_field(this, "PARAM_NODE_20338", jr.as_i(jr.JInt(534)))
    jr.set_field(this, "PARAM_NODE_20341", jr.as_i(jr.JInt(535)))
    jr.set_field(this, "PARAM_NODE_20344", jr.as_i(jr.JInt(536)))
    jr.set_field(this, "PARAM_NODE_20347", jr.as_i(jr.JInt(537)))
    jr.set_field(this, "PARAM_NODE_20350", jr.as_i(jr.JInt(538)))
    jr.set_field(this, "NODE_20354", jr.as_i(jr.JInt(539)))
    jr.set_field(this, "NODE_20359", jr.as_i(jr.JInt(540)))
    jr.set_field(this, "NODE_20378", jr.as_i(jr.JInt(541)))
    jr.set_field(this, "PARAM_NODE_20386", jr.as_i(jr.JInt(542)))
    jr.set_field(this, "PARAM_NODE_20389", jr.as_i(jr.JInt(543)))
    jr.set_field(this, "NODE_20392", jr.as_i(jr.JInt(544)))
    jr.set_field(this, "PARAM_NODE_20400", jr.as_i(jr.JInt(545)))
    jr.set_field(this, "PARAM_NODE_</xsl:text><xsl:value-of select="$node20403"/><xsl:text>", jr.as_i(jr.JInt(546)))
    jr.set_field(this, "NODE_20406", jr.as_i(jr.JInt(547)))
    jr.set_field(this, "PARAM_NODE_20414", jr.as_i(jr.JInt(548)))
    jr.set_field(this, "PARAM_NODE_20416", jr.as_i(jr.JInt(549)))
    jr.set_field(this, "PARAM_NODE_20419", jr.as_i(jr.JInt(550)))
    jr.set_field(this, "PARAM_NODE_20422", jr.as_i(jr.JInt(551)))
    jr.set_field(this, "PARAM_NODE_20425", jr.as_i(jr.JInt(552)))
    jr.set_field(this, "PARAM_NODE_20428", jr.as_i(jr.JInt(553)))
    jr.set_field(this, "NODE_20432", jr.as_i(jr.JInt(554)))
    jr.set_field(this, "NODE_20437", jr.as_i(jr.JInt(555)))
    jr.set_field(this, "PARAM_NODE_20445", jr.as_i(jr.JInt(556)))
    jr.set_field(this, "PARAM_NODE_20448", jr.as_i(jr.JInt(557)))
    jr.set_field(this, "PARAM_NODE_20451", jr.as_i(jr.JInt(558)))
    jr.set_field(this, "NODE_20455", jr.as_i(jr.JInt(559)))
    jr.set_field(this, "NODE_20460", jr.as_i(jr.JInt(560)))
    jr.set_field(this, "NODE_20478", jr.as_i(jr.JInt(561)))
    jr.set_field(this, "PARAM_NODE_20486", jr.as_i(jr.JInt(562)))
    jr.set_field(this, "PARAM_NODE_20489", jr.as_i(jr.JInt(563)))
    jr.set_field(this, "NODE_20497", jr.as_i(jr.JInt(564)))
    jr.set_field(this, "NODE_20520", jr.as_i(jr.JInt(565)))
    jr.set_field(this, "NODE_20525", jr.as_i(jr.JInt(566)))
    jr.set_field(this, "PARAM_NODE_20533", jr.as_i(jr.JInt(567)))
    jr.set_field(this, "PARAM_NODE_20536", jr.as_i(jr.JInt(568)))
    jr.set_field(this, "PARAM_NODE_20539", jr.as_i(jr.JInt(569)))
    jr.set_field(this, "NODE_20543", jr.as_i(jr.JInt(570)))
    jr.set_field(this, "NODE_20548", jr.as_i(jr.JInt(571)))
    jr.set_field(this, "NODE_20566", jr.as_i(jr.JInt(572)))
    jr.set_field(this, "PARAM_NODE_20574", jr.as_i(jr.JInt(573)))
    jr.set_field(this, "PARAM_NODE_</xsl:text><xsl:value-of select="$node20577"/><xsl:text>", jr.as_i(jr.JInt(574)))
    jr.set_field(this, "NODE_20580", jr.as_i(jr.JInt(575)))
    jr.set_field(this, "PARAM_NODE_20588", jr.as_i(jr.JInt(576)))
    jr.set_field(this, "PARAM_NODE_20591", jr.as_i(jr.JInt(577)))
    jr.set_field(this, "PARAM_NODE_20594", jr.as_i(jr.JInt(578)))
    jr.set_field(this, "NODE_20603", jr.as_i(jr.JInt(579)))
    jr.set_field(this, "NODE_20608", jr.as_i(jr.JInt(580)))
    jr.set_field(this, "NODE_20627", jr.as_i(jr.JInt(581)))
    jr.set_field(this, "PARAM_NODE_20635", jr.as_i(jr.JInt(582)))
    jr.set_field(this, "PARAM_NODE_20638", jr.as_i(jr.JInt(583)))
    jr.set_field(this, "NODE_20641", jr.as_i(jr.JInt(584)))
    jr.set_field(this, "PARAM_NODE_20649", jr.as_i(jr.JInt(585)))
    jr.set_field(this, "PARAM_NODE_20652", jr.as_i(jr.JInt(586)))
    jr.set_field(this, "NODE_20655", jr.as_i(jr.JInt(587)))
    jr.set_field(this, "PARAM_NODE_20663", jr.as_i(jr.JInt(588)))
    jr.set_field(this, "PARAM_NODE_20666", jr.as_i(jr.JInt(589)))
    jr.set_field(this, "PARAM_NODE_20669", jr.as_i(jr.JInt(590)))
    jr.set_field(this, "NODE_20673", jr.as_i(jr.JInt(591)))
    jr.set_field(this, "PARAM_NODE_20681", jr.as_i(jr.JInt(592)))
    jr.set_field(this, "PARAM_NODE_</xsl:text><xsl:value-of select="$node20683"/><xsl:text>", jr.as_i(jr.JInt(593)))
    jr.set_field(this, "PARAM_NODE_20686", jr.as_i(jr.JInt(594)))
    jr.set_field(this, "PARAM_NODE_20689", jr.as_i(jr.JInt(595)))
    jr.set_field(this, "PARAM_NODE_20692", jr.as_i(jr.JInt(596)))
    jr.set_field(this, "PARAM_NODE_20695", jr.as_i(jr.JInt(597)))
    jr.set_field(this, "NODE_20699", jr.as_i(jr.JInt(598)))
    jr.set_field(this, "NODE_20722", jr.as_i(jr.JInt(599)))
    jr.set_field(this, "NODE_20727", jr.as_i(jr.JInt(600)))
    jr.set_field(this, "NODE_20744", jr.as_i(jr.JInt(601)))
    jr.set_field(this, "NODE_20749", jr.as_i(jr.JInt(602)))
    jr.set_field(this, "NODE_20767", jr.as_i(jr.JInt(603)))
    jr.set_field(this, "PARAM_NODE_20775", jr.as_i(jr.JInt(604)))
    jr.set_field(this, "PARAM_NODE_20777", jr.as_i(jr.JInt(605)))
    jr.set_field(this, "PARAM_NODE_20780", jr.as_i(jr.JInt(606)))
    jr.set_field(this, "PARAM_NODE_20783", jr.as_i(jr.JInt(607)))
    jr.set_field(this, "PARAM_NODE_20786", jr.as_i(jr.JInt(608)))
    jr.set_field(this, "NODE_20789", jr.as_i(jr.JInt(609)))
    jr.set_field(this, "PARAM_NODE_20797", jr.as_i(jr.JInt(610)))
    jr.set_field(this, "PARAM_NODE_20799", jr.as_i(jr.JInt(611)))
    jr.set_field(this, "NODE_20805", jr.as_i(jr.JInt(612)))
    jr.set_field(this, "NODE_20810", jr.as_i(jr.JInt(613)))
    jr.set_field(this, "PARAM_NODE_20818", jr.as_i(jr.JInt(614)))
    jr.set_field(this, "PARAM_NODE_20821", jr.as_i(jr.JInt(615)))
    jr.set_field(this, "PARAM_NODE_20824", jr.as_i(jr.JInt(616)))
    jr.set_field(this, "NODE_20828", jr.as_i(jr.JInt(617)))
    jr.set_field(this, "NODE_20833", jr.as_i(jr.JInt(618)))
    jr.set_field(this, "NODE_20847", jr.as_i(jr.JInt(619)))
    jr.set_field(this, "PARAM_NODE_20855", jr.as_i(jr.JInt(620)))
    jr.set_field(this, "PARAM_NODE_20857", jr.as_i(jr.JInt(621)))
    jr.set_field(this, "PARAM_NODE_20860", jr.as_i(jr.JInt(622)))
    jr.set_field(this, "PARAM_NODE_20863", jr.as_i(jr.JInt(623)))
    jr.set_field(this, "PARAM_NODE_20866", jr.as_i(jr.JInt(624)))
    jr.set_field(this, "PARAM_NODE_</xsl:text><xsl:value-of select="$node20869"/><xsl:text>", jr.as_i(jr.JInt(625)))
    jr.set_field(this, "NODE_20877", jr.as_i(jr.JInt(626)))
    jr.set_field(this, "NODE_20882", jr.as_i(jr.JInt(627)))
    jr.set_field(this, "NODE_20901", jr.as_i(jr.JInt(628)))
    jr.set_field(this, "PARAM_NODE_20909", jr.as_i(jr.JInt(629)))
    jr.set_field(this, "PARAM_NODE_20912", jr.as_i(jr.JInt(630)))
    jr.set_field(this, "NODE_20915", jr.as_i(jr.JInt(631)))
    jr.set_field(this, "PARAM_NODE_20923", jr.as_i(jr.JInt(632)))
    jr.set_field(this, "PARAM_NODE_20926", jr.as_i(jr.JInt(633)))
    jr.set_field(this, "NODE_20929", jr.as_i(jr.JInt(634)))
</xsl:text>
</xsl:template>

<xsl:template name="fragment4">
<xsl:text>    jr.set_field(this, "PARAM_NODE_20937", jr.as_i(jr.JInt(635)))
    jr.set_field(this, "PARAM_NODE_20940", jr.as_i(jr.JInt(636)))
    jr.set_field(this, "PARAM_NODE_20943", jr.as_i(jr.JInt(637)))
    jr.set_field(this, "NODE_20947", jr.as_i(jr.JInt(638)))
    jr.set_field(this, "PARAM_NODE_</xsl:text><xsl:value-of select="$node20955"/><xsl:text>", jr.as_i(jr.JInt(639)))
    jr.set_field(this, "PARAM_NODE_20958", jr.as_i(jr.JInt(640)))
    jr.set_field(this, "PARAM_NODE_20961", jr.as_i(jr.JInt(641)))
    jr.set_field(this, "NODE_20965", jr.as_i(jr.JInt(642)))
    jr.set_field(this, "PARAM_NODE_20973", jr.as_i(jr.JInt(643)))
    jr.set_field(this, "PARAM_NODE_20975", jr.as_i(jr.JInt(644)))
    jr.set_field(this, "PARAM_NODE_20978", jr.as_i(jr.JInt(645)))
    jr.set_field(this, "PARAM_NODE_20981", jr.as_i(jr.JInt(646)))
    jr.set_field(this, "PARAM_NODE_20984", jr.as_i(jr.JInt(647)))
    jr.set_field(this, "PARAM_NODE_20987", jr.as_i(jr.JInt(648)))
    jr.set_field(this, "NODE_20991", jr.as_i(jr.JInt(649)))
    jr.set_field(this, "NODE_21014", jr.as_i(jr.JInt(650)))
    jr.set_field(this, "NODE_21019", jr.as_i(jr.JInt(651)))
    jr.set_field(this, "NODE_21037", jr.as_i(jr.JInt(652)))
    jr.set_field(this, "PARAM_NODE_21045", jr.as_i(jr.JInt(653)))
    jr.set_field(this, "PARAM_NODE_21047", jr.as_i(jr.JInt(654)))
    jr.set_field(this, "PARAM_NODE_21050", jr.as_i(jr.JInt(655)))
    jr.set_field(this, "NODE_</xsl:text><xsl:value-of select="$node21053"/><xsl:text>", jr.as_i(jr.JInt(656)))
    jr.set_field(this, "PARAM_NODE_21061", jr.as_i(jr.JInt(657)))
    jr.set_field(this, "PARAM_NODE_21064", jr.as_i(jr.JInt(658)))
    jr.set_field(this, "PARAM_NODE_21067", jr.as_i(jr.JInt(659)))
    jr.set_field(this, "NODE_21072", jr.as_i(jr.JInt(660)))
    jr.set_field(this, "NODE_21095", jr.as_i(jr.JInt(661)))
    jr.set_field(this, "NODE_21100", jr.as_i(jr.JInt(662)))
    jr.set_field(this, "PARAM_NODE_21108", jr.as_i(jr.JInt(663)))
    jr.set_field(this, "PARAM_NODE_21111", jr.as_i(jr.JInt(664)))
    jr.set_field(this, "PARAM_NODE_21114", jr.as_i(jr.JInt(665)))
    jr.set_field(this, "NODE_</xsl:text><xsl:value-of select="$node21119"/><xsl:text>", jr.as_i(jr.JInt(666)))
    jr.set_field(this, "NODE_21142", jr.as_i(jr.JInt(667)))
    jr.set_field(this, "NODE_21172", jr.as_i(jr.JInt(668)))
    jr.set_field(this, "NODE_21177", jr.as_i(jr.JInt(669)))
    jr.set_field(this, "NODE_21179", jr.as_i(jr.JInt(670)))
    jr.set_field(this, "NODE_21198", jr.as_i(jr.JInt(671)))
    jr.set_field(this, "NODE_21224", jr.as_i(jr.JInt(672)))
    jr.set_field(this, "PARAM_NODE_21232", jr.as_i(jr.JInt(673)))
    jr.set_field(this, "PARAM_NODE_21234", jr.as_i(jr.JInt(674)))
    jr.set_field(this, "PARAM_NODE_21237", jr.as_i(jr.JInt(675)))
    jr.set_field(this, "NODE_21241", jr.as_i(jr.JInt(676)))
    jr.set_field(this, "NODE_21267", jr.as_i(jr.JInt(677)))
    jr.set_field(this, "NODE_21272", jr.as_i(jr.JInt(678)))
    jr.set_field(this, "PARAM_NODE_21280", jr.as_i(jr.JInt(679)))
    jr.set_field(this, "PARAM_NODE_21283", jr.as_i(jr.JInt(680)))
    jr.set_field(this, "PARAM_NODE_21286", jr.as_i(jr.JInt(681)))
    jr.set_field(this, "NODE_21290", jr.as_i(jr.JInt(682)))
    jr.set_field(this, "PARAM_NODE_21298", jr.as_i(jr.JInt(683)))
    jr.set_field(this, "PARAM_NODE_21301", jr.as_i(jr.JInt(684)))
    jr.set_field(this, "PARAM_NODE_21304", jr.as_i(jr.JInt(685)))
    jr.set_field(this, "NODE_22250", jr.as_i(jr.JInt(686)))
    jr.set_field(this, "NODE_22255", jr.as_i(jr.JInt(687)))
    jr.set_field(this, "NODE_22266", jr.as_i(jr.JInt(688)))
    jr.set_field(this, "PARAM_NODE_22274", jr.as_i(jr.JInt(689)))
    jr.set_field(this, "PARAM_NODE_22277", jr.as_i(jr.JInt(690)))
    jr.set_field(this, "PARAM_NODE_22280", jr.as_i(jr.JInt(691)))
    jr.set_field(this, "NODE_22284", jr.as_i(jr.JInt(692)))
    jr.set_field(this, "PARAM_NODE_22292", jr.as_i(jr.JInt(693)))
    jr.set_field(this, "PARAM_NODE_22295", jr.as_i(jr.JInt(694)))
    jr.set_field(this, "PARAM_NODE_22298", jr.as_i(jr.JInt(695)))
    jr.set_field(this, "NODE_22302", jr.as_i(jr.JInt(696)))
    jr.set_field(this, "PARAM_NODE_22310", jr.as_i(jr.JInt(697)))
    jr.set_field(this, "PARAM_NODE_22313", jr.as_i(jr.JInt(698)))
    jr.set_field(this, "PARAM_NODE_22316", jr.as_i(jr.JInt(699)))
    jr.set_field(this, "NODE_22320", jr.as_i(jr.JInt(700)))
    jr.set_field(this, "PARAM_NODE_22328", jr.as_i(jr.JInt(701)))
    jr.set_field(this, "PARAM_NODE_22331", jr.as_i(jr.JInt(702)))
    jr.set_field(this, "PARAM_NODE_22334", jr.as_i(jr.JInt(703)))
    jr.set_field(this, "NODE_22338", jr.as_i(jr.JInt(704)))
    jr.set_field(this, "PARAM_NODE_22346", jr.as_i(jr.JInt(705)))
    jr.set_field(this, "PARAM_NODE_22349", jr.as_i(jr.JInt(706)))
    jr.set_field(this, "PARAM_NODE_22352", jr.as_i(jr.JInt(707)))
    jr.set_field(this, "NODE_22357", jr.as_i(jr.JInt(708)))
    jr.set_field(this, "NODE_22387", jr.as_i(jr.JInt(709)))
    jr.set_field(this, "NODE_22392", jr.as_i(jr.JInt(710)))
    jr.set_field(this, "NODE_22406", jr.as_i(jr.JInt(711)))
    jr.set_field(this, "PARAM_NODE_22414", jr.as_i(jr.JInt(712)))
    jr.set_field(this, "PARAM_NODE_22416", jr.as_i(jr.JInt(713)))
    jr.set_field(this, "PARAM_NODE_22419", jr.as_i(jr.JInt(714)))
    jr.set_field(this, "NODE_22424", jr.as_i(jr.JInt(715)))
    jr.set_field(this, "NODE_22429", jr.as_i(jr.JInt(716)))
    jr.set_field(this, "NODE_22440", jr.as_i(jr.JInt(717)))
    jr.set_field(this, "PARAM_NODE_22448", jr.as_i(jr.JInt(718)))
    jr.set_field(this, "PARAM_NODE_22450", jr.as_i(jr.JInt(719)))
    jr.set_field(this, "PARAM_NODE_22453", jr.as_i(jr.JInt(720)))
    jr.set_field(this, "MAX_NODES", jr.as_i(jr.JInt(721)))
    jr.set_field(this, "nodeArray", jr.new_array("L", 1, [jr.get_field(this, "MAX_NODES")]))
    jr.set_field(this, "channelSoundArray", jr.new_array("L", 1, [jr.JInt(16)]))
    jr.set_field(this, "SPRITE", jr.JStr("Sprite"))
    jr.set_field(this, "TEXTOBJECT__TEXT", jr.JStr("TextObject::Text"))
    jr.set_field(this, "eventListenerInterfaceLastPoint", jr.get_static("GDMotionGestureEventListener", "NULL_GD_MOTION_GESTURE_EVENT_LISTENER"))
    jr.set_field(this, "scoreLong", jr.as_j(jr.JLong(0)))
    jr.set_field(this, "difficultyNominator", jr.as_i(jr.JInt(1000)))
    jr.set_field(this, "defaultDenominator", jr.as_i(jr.JInt(1000)))
    jr.set_field(this, "controlsTimeoutTime", jr.as_j(jr.to_j(jr.JInt(-1))))
    jr.set_field(this, "player_hold_num0_key", jr.get_field(jr.get_field(this, "stringUtil"), "EMPTY_STRING"))
    jr.set_field(this, "player_turnright_key", jr.get_field(jr.get_field(this, "stringUtil"), "EMPTY_STRING"))
    jr.set_field(this, "player_turnleft_key", jr.get_field(jr.get_field(this, "stringUtil"), "EMPTY_STRING"))
    jr.set_field(this, "tempGameLayerArray", jr.new_array("L", 1, [jr.JInt(51)]))
    jr.set_field(this, "creationIndex", jr.new_array("I", 1, [jr.JInt(26)]))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -&gt; jr.V {
    jr.set_static("GDGameGlobals", "instance", jr.new("GDGameGlobals", []))
    jr.JNull
}

fn c1_m2__getinstance(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.get_static("GDGameGlobals", "instance")
}

fn c1_m747__layermanagereventlistenerremove(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_layer_interface] = jargs
    jr.JNull
}

fn c1_m748__reset(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.JNull
}

fn c1_m749__variablestring(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_string] = jargs
    l_string
}

fn c1_jinit746(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.super_init("GDGlobals", this, [])
    c1_jfields(this)
        jr.call(jr.get_field(this, "logUtil"), "putF_3", [jr.get_field(jr.get_inherited(this, "GDGameGlobals", "commonStrings"), "START"), this, jr.get_field(jr.get_inherited(this, "GDGameGlobals", "commonStrings"), "CONSTRUCTOR")])
        let l_size = jr.as_i(jr.alen(jr.get_field(this, "channelSoundArray")))
        {
            let l_index = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_simple(fn() { jr.lt(jr.get(l_index), l_size) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
            jr.aset(jr.get_field(this, "channelSoundArray"), jr.get(l_index), jr.new("BasicArrayListD", []))
            Nil
        })
            Nil
        }
        let l_layer_manager_event_handler = jr.call_static("LayerManagerEventHandler", "getInstance_0", [])
        Nil
        jr.set_field(this, "layerManagerEventListener", jr.new_with("GDGameGlobals$1GlobalsLayerManagerEventListener", this, [], [this]))
        jr.call(l_layer_manager_event_handler, "addListener_1", [jr.get_field(this, "layerManagerEventListener")])
        jr.call(jr.get_field(this, "logUtil"), "putF_3", [jr.get_field(jr.get_inherited(this, "GDGameGlobals", "commonStrings"), "END"), this, jr.get_field(jr.get_inherited(this, "GDGameGlobals", "commonStrings"), "CONSTRUCTOR")])
    this
}

fn c1_class() -&gt; jr.Class {
    jr.Class(
        "GDGameGlobals",
        "org.allbinary.game.canvas.GDGameGlobals",
        "GDGlobals",
        [],
        False,
        [#("logUtil", jr.JNull), #("stringUtil", jr.JNull), #("basicColorUtil", jr.JNull), #("smallBasicColorCacheFactory", jr.JNull), #("gameLayerStrings", jr.JNull), #("highScoresHelper", jr.JNull), #("NODE_106", jr.JInt(0)), #("NODE_7074", jr.JInt(0)), #("NODE_</xsl:text><xsl:value-of select="$node17091"/><xsl:text>", jr.JInt(0)), #("NODE_</xsl:text><xsl:value-of select="$node17114"/><xsl:text>", jr.JInt(0)), #("NODE_</xsl:text><xsl:value-of select="$node17119"/><xsl:text>", jr.JInt(0)), #("NODE_</xsl:text><xsl:value-of select="$node17130"/><xsl:text>", jr.JInt(0)), #("PARAM_NODE_17138", jr.JInt(0)), #("PARAM_NODE_17140", jr.JInt(0)), #("NODE_</xsl:text><xsl:value-of select="$node17144"/><xsl:text>", jr.JInt(0)), #("PARAM_NODE_17152", jr.JInt(0)), #("PARAM_NODE_17154", jr.JInt(0)), #("NODE_</xsl:text><xsl:value-of select="$node17158"/><xsl:text>", jr.JInt(0)), #("PARAM_NODE_17166", jr.JInt(0)), #("PARAM_NODE_17169", jr.JInt(0)), #("PARAM_NODE_17172", jr.JInt(0)), #("NODE_</xsl:text><xsl:value-of select="$node17176"/><xsl:text>", jr.JInt(0)), #("PARAM_NODE_17184", jr.JInt(0)), #("PARAM_NODE_17187", jr.JInt(0)), #("PARAM_NODE_17190", jr.JInt(0)), #("NODE_</xsl:text><xsl:value-of select="$node17194"/><xsl:text>", jr.JInt(0)), #("PARAM_NODE_17202", jr.JInt(0)), #("PARAM_NODE_17205", jr.JInt(0)), #("PARAM_NODE_17208", jr.JInt(0)), #("NODE_</xsl:text><xsl:value-of select="$node17212"/><xsl:text>", jr.JInt(0)), #("PARAM_NODE_17220", jr.JInt(0)), #("PARAM_NODE_17223", jr.JInt(0)), #("PARAM_NODE_17226", jr.JInt(0)), #("NODE_</xsl:text><xsl:value-of select="$node17230"/><xsl:text>", jr.JInt(0)), #("PARAM_NODE_17238", jr.JInt(0)), #("PARAM_NODE_17241", jr.JInt(0)), #("PARAM_NODE_17244", jr.JInt(0)), #("NODE_</xsl:text><xsl:value-of select="$node17248"/><xsl:text>", jr.JInt(0)), #("PARAM_NODE_17256", jr.JInt(0)), #("PARAM_NODE_17259", jr.JInt(0)), #("PARAM_NODE_17262", jr.JInt(0)), #("NODE_</xsl:text><xsl:value-of select="$node17266"/><xsl:text>", jr.JInt(0)), #("PARAM_NODE_17274", jr.JInt(0)), #("PARAM_NODE_17277", jr.JInt(0)), #("PARAM_NODE_17280", jr.JInt(0)), #("NODE_</xsl:text><xsl:value-of select="$node17284"/><xsl:text>", jr.JInt(0)), #("PARAM_NODE_17292", jr.JInt(0)), #("PARAM_NODE_17295", jr.JInt(0)), #("PARAM_NODE_17298", jr.JInt(0)), #("NODE_</xsl:text><xsl:value-of select="$node17302"/><xsl:text>", jr.JInt(0)), #("PARAM_NODE_17310", jr.JInt(0)), #("PARAM_NODE_17313", jr.JInt(0)), #("PARAM_NODE_17316", jr.JInt(0)), #("NODE_</xsl:text><xsl:value-of select="$node17320"/><xsl:text>", jr.JInt(0)), #("PARAM_NODE_17328", jr.JInt(0)), #("PARAM_NODE_17331", jr.JInt(0)), #("PARAM_NODE_17334", jr.JInt(0)), #("NODE_</xsl:text><xsl:value-of select="$node17338"/><xsl:text>", jr.JInt(0)), #("PARAM_NODE_17346", jr.JInt(0)), #("PARAM_NODE_17349", jr.JInt(0)), #("PARAM_NODE_17352", jr.JInt(0)), #("NODE_</xsl:text><xsl:value-of select="$node17356"/><xsl:text>", jr.JInt(0)), #("NODE_</xsl:text><xsl:value-of select="$node17386"/><xsl:text>", jr.JInt(0)), #("NODE_</xsl:text><xsl:value-of select="$node17416"/><xsl:text>", jr.JInt(0)), #("NODE_</xsl:text><xsl:value-of select="$node17421"/><xsl:text>", jr.JInt(0)), #("PARAM_NODE_17429", jr.JInt(0)), #("PARAM_NODE_17432", jr.JInt(0)), #("PARAM_NODE_17435", jr.JInt(0)), #("NODE_</xsl:text><xsl:value-of select="$node17439"/><xsl:text>", jr.JInt(0)), #("PARAM_NODE_17447", jr.JInt(0)), #("PARAM_NODE_17450", jr.JInt(0)), #("PARAM_NODE_17453", jr.JInt(0)), #("NODE_</xsl:text><xsl:value-of select="$node17461"/><xsl:text>", jr.JInt(0)), #("NODE_</xsl:text><xsl:value-of select="$node17466"/><xsl:text>", jr.JInt(0)), #("PARAM_NODE_17474", jr.JInt(0)), #("PARAM_NODE_17477", jr.JInt(0)), #("PARAM_NODE_17480", jr.JInt(0)), #("NODE_</xsl:text><xsl:value-of select="$node17484"/><xsl:text>", jr.JInt(0)), #("PARAM_NODE_17492", jr.JInt(0)), #("PARAM_NODE_17495", jr.JInt(0)), #("PARAM_NODE_17498", jr.JInt(0)), #("NODE_</xsl:text><xsl:value-of select="$node17506"/><xsl:text>", jr.JInt(0)), #("NODE_</xsl:text><xsl:value-of select="$node17511"/><xsl:text>", jr.JInt(0)), #("PARAM_NODE_17519", jr.JInt(0)), #("PARAM_NODE_17522", jr.JInt(0)), #("PARAM_NODE_17525", jr.JInt(0)), #("NODE_</xsl:text><xsl:value-of select="$node17529"/><xsl:text>", jr.JInt(0)), #("PARAM_NODE_17537", jr.JInt(0)), #("PARAM_NODE_17540", jr.JInt(0)), #("PARAM_NODE_17543", jr.JInt(0)), #("NODE_</xsl:text><xsl:value-of select="$node17551"/><xsl:text>", jr.JInt(0)), #("NODE_</xsl:text><xsl:value-of select="$node17556"/><xsl:text>", jr.JInt(0)), #("PARAM_NODE_17564", jr.JInt(0)), #("PARAM_NODE_17567", jr.JInt(0)), #("PARAM_NODE_17570", jr.JInt(0)), #("NODE_</xsl:text><xsl:value-of select="$node17574"/><xsl:text>", jr.JInt(0)), #("PARAM_NODE_17582", jr.JInt(0)), #("PARAM_NODE_17585", jr.JInt(0)), #("PARAM_NODE_17588", jr.JInt(0)), #("NODE_</xsl:text><xsl:value-of select="$node17596"/><xsl:text>", jr.JInt(0)), #("NODE_</xsl:text><xsl:value-of select="$node17626"/><xsl:text>", jr.JInt(0)), #("NODE_17634", jr.JInt(0)), #("PARAM_NODE_17642", jr.JInt(0)), #("PARAM_NODE_17644", jr.JInt(0)), #("PARAM_NODE_17647", jr.JInt(0)), #("PARAM_NODE_17650", jr.JInt(0)), #("PARAM_NODE_17653", jr.JInt(0)), #("NODE_17658", jr.JInt(0)), #("NODE_17688", jr.JInt(0)), #("NODE_17699", jr.JInt(0)), #("PARAM_NODE_17707", jr.JInt(0)), #("PARAM_NODE_17709", jr.JInt(0)), #("PARAM_NODE_17712", jr.JInt(0)), #("PARAM_NODE_17715", jr.JInt(0)), #("PARAM_NODE_17718", jr.JInt(0)), #("NODE_17722", jr.JInt(0)), #("NODE_17727", jr.JInt(0)), #("PARAM_NODE_17735", jr.JInt(0)), #("PARAM_NODE_17738", jr.JInt(0)), #("PARAM_NODE_17741", jr.JInt(0)), #("PARAM_NODE_17744", jr.JInt(0)), #("NODE_17748", jr.JInt(0)), #("PARAM_NODE_17756", jr.JInt(0)), #("PARAM_NODE_17759", jr.JInt(0)), #("PARAM_NODE_17762", jr.JInt(0)), #("PARAM_NODE_</xsl:text><xsl:value-of select="$node17765"/><xsl:text>", jr.JInt(0)), #("NODE_17773", jr.JInt(0)), #("NODE_17778", jr.JInt(0)), #("PARAM_NODE_17786", jr.JInt(0)), #("PARAM_NODE_17789", jr.JInt(0)), #("PARAM_NODE_17792", jr.JInt(0)), #("NODE_17801", jr.JInt(0)), #("NODE_17831", jr.JInt(0)), #("NODE_</xsl:text><xsl:value-of select="$node17836"/><xsl:text>", jr.JInt(0)), #("PARAM_NODE_17844", jr.JInt(0)), #("PARAM_NODE_17846", jr.JInt(0)), #("PARAM_NODE_17849", jr.JInt(0)), #("PARAM_NODE_17852", jr.JInt(0)), #("PARAM_NODE_17855", jr.JInt(0)), #("NODE_17859", jr.JInt(0)), #("NODE_17864", jr.JInt(0)), #("PARAM_NODE_17872", jr.JInt(0)), #("PARAM_NODE_17875", jr.JInt(0)), #("PARAM_NODE_17878", jr.JInt(0)), #("PARAM_NODE_17881", jr.JInt(0)), #("NODE_17885", jr.JInt(0)), #("PARAM_NODE_17893", jr.JInt(0)), #("PARAM_NODE_17896", jr.JInt(0)), #("PARAM_NODE_17899", jr.JInt(0)), #("PARAM_NODE_17902", jr.JInt(0)), #("NODE_17910", jr.JInt(0)), #("NODE_17915", jr.JInt(0)), #("PARAM_NODE_17923", jr.JInt(0)), #("PARAM_NODE_17926", jr.JInt(0)), #("PARAM_NODE_17929", jr.JInt(0)), #("NODE_17933", jr.JInt(0)), #("PARAM_NODE_17941", jr.JInt(0)), #("PARAM_NODE_17944", jr.JInt(0)), #("PARAM_NODE_17947", jr.JInt(0)), #("NODE_17956", jr.JInt(0)), #("NODE_17961", jr.JInt(0)), #("NODE_17979", jr.JInt(0)), #("NODE_17981", jr.JInt(0)), #("NODE_</xsl:text><xsl:value-of select="$node18005"/><xsl:text>", jr.JInt(0)), #("PARAM_NODE_18013", jr.JInt(0)), #("PARAM_NODE_18015", jr.JInt(0)), #("PARAM_NODE_18018", jr.JInt(0)), #("PARAM_NODE_18021", jr.JInt(0)), #("PARAM_NODE_18024", jr.JInt(0)), #("NODE_18027", jr.JInt(0)), #("PARAM_NODE_18035", jr.JInt(0)), #("PARAM_NODE_18038", jr.JInt(0)), #("PARAM_NODE_18041", jr.JInt(0)), #("NODE_18045", jr.JInt(0)), #("PARAM_NODE_18053", jr.JInt(0)), #("PARAM_NODE_18055", jr.JInt(0)), #("PARAM_NODE_18058", jr.JInt(0)), #("PARAM_NODE_18061", jr.JInt(0)), #("PARAM_NODE_18064", jr.JInt(0)), #("NODE_18067", jr.JInt(0)), #("PARAM_NODE_18075", jr.JInt(0)), #("PARAM_NODE_18078", jr.JInt(0)), #("PARAM_NODE_18081", jr.JInt(0)), #("NODE_18085", jr.JInt(0)), #("PARAM_NODE_18093", jr.JInt(0)), #("PARAM_NODE_18095", jr.JInt(0)), #("PARAM_NODE_18098", jr.JInt(0)), #("PARAM_NODE_</xsl:text><xsl:value-of select="$node18101"/><xsl:text>", jr.JInt(0)), #("PARAM_NODE_18104", jr.JInt(0)), #("NODE_18107", jr.JInt(0)), #("PARAM_NODE_18115", jr.JInt(0)), #("PARAM_NODE_18118", jr.JInt(0)), #("PARAM_NODE_18121", jr.JInt(0)), #("NODE_18127", jr.JInt(0)), #("NODE_18132", jr.JInt(0)), #("PARAM_NODE_18140", jr.JInt(0)), #("PARAM_NODE_18143", jr.JInt(0)), #("PARAM_NODE_18146", jr.JInt(0)), #("NODE_18150", jr.JInt(0)), #("PARAM_NODE_18158", jr.JInt(0)), #("PARAM_NODE_</xsl:text><xsl:value-of select="$node18161"/><xsl:text>", jr.JInt(0)), #("PARAM_NODE_18164", jr.JInt(0)), #("NODE_18168", jr.JInt(0)), #("PARAM_NODE_18176", jr.JInt(0)), #("PARAM_NODE_</xsl:text><xsl:value-of select="$node18179"/><xsl:text>", jr.JInt(0)), #("PARAM_NODE_18182", jr.JInt(0)), #("NODE_18188", jr.JInt(0)), #("NODE_18211", jr.JInt(0)), #("NODE_18241", jr.JInt(0)), #("NODE_18246", jr.JInt(0)), #("NODE_18264", jr.JInt(0)), #("PARAM_NODE_18272", jr.JInt(0)), #("PARAM_NODE_</xsl:text><xsl:value-of select="$node18275"/><xsl:text>", jr.JInt(0)), #("PARAM_NODE_18278", jr.JInt(0)), #("NODE_18282", jr.JInt(0)), #("PARAM_NODE_18290", jr.JInt(0)), #("PARAM_NODE_</xsl:text><xsl:value-of select="$node18293"/><xsl:text>", jr.JInt(0)), #("PARAM_NODE_18296", jr.JInt(0)), #("NODE_18301", jr.JInt(0)), #("NODE_18306", jr.JInt(0)), #("NODE_18324", jr.JInt(0)), #("PARAM_NODE_18332", jr.JInt(0)), #("PARAM_NODE_18334", jr.JInt(0)), #("NODE_18338", jr.JInt(0)), #("PARAM_NODE_18346", jr.JInt(0)), #("NODE_18350", jr.JInt(0)), #("PARAM_NODE_18358", jr.JInt(0)), #("NODE_18362", jr.JInt(0)), #("PARAM_NODE_18370", jr.JInt(0)), #("NODE_18375", jr.JInt(0)), #("NODE_18380", jr.JInt(0)), #("NODE_18397", jr.JInt(0)), #("NODE_18402", jr.JInt(0)), #("PARAM_NODE_18410", jr.JInt(0)), #("PARAM_NODE_18413", jr.JInt(0)), #("PARAM_NODE_18416", jr.JInt(0)), #("NODE_18420", jr.JInt(0)), #("PARAM_NODE_18428", jr.JInt(0)), #("PARAM_NODE_18431", jr.JInt(0)), #("PARAM_NODE_18434", jr.JInt(0)), #("NODE_18438", jr.JInt(0)), #("PARAM_NODE_18446", jr.JInt(0)), #("PARAM_NODE_18449", jr.JInt(0)), #("PARAM_NODE_18452", jr.JInt(0)), #("NODE_18456", jr.JInt(0)), #("NODE_18461", jr.JInt(0)), #("NODE_18463", jr.JInt(0)), #("NODE_18481", jr.JInt(0)), #("NODE_18506", jr.JInt(0)), #("PARAM_NODE_18514", jr.JInt(0)), #("PARAM_NODE_18516", jr.JInt(0)), #("PARAM_NODE_18519", jr.JInt(0)), #("PARAM_NODE_18522", jr.JInt(0)), #("PARAM_NODE_18525", jr.JInt(0)), #("NODE_18528", jr.JInt(0)), #("PARAM_NODE_18536", jr.JInt(0)), #("PARAM_NODE_18539", jr.JInt(0)), #("PARAM_NODE_18542", jr.JInt(0)), #("NODE_18551", jr.JInt(0)), #("NODE_</xsl:text><xsl:value-of select="$node18556"/><xsl:text>", jr.JInt(0)), #("PARAM_NODE_18564", jr.JInt(0)), #("PARAM_NODE_18567", jr.JInt(0)), #("PARAM_NODE_18570", jr.JInt(0)), #("NODE_18574", jr.JInt(0)), #("PARAM_NODE_18582", jr.JInt(0)), #("PARAM_NODE_18585", jr.JInt(0)), #("PARAM_NODE_18588", jr.JInt(0)), #("NODE_18592", jr.JInt(0)), #("PARAM_NODE_18600", jr.JInt(0)), #("PARAM_NODE_18603", jr.JInt(0)), #("PARAM_NODE_18606", jr.JInt(0)), #("NODE_18610", jr.JInt(0)), #("NODE_18615", jr.JInt(0)), #("NODE_18617", jr.JInt(0)), #("NODE_18635", jr.JInt(0)), #("NODE_18660", jr.JInt(0)), #("PARAM_NODE_18668", jr.JInt(0)), #("PARAM_NODE_18670", jr.JInt(0)), #("PARAM_NODE_18673", jr.JInt(0)), #("PARAM_NODE_18676", jr.JInt(0)), #("PARAM_NODE_18679", jr.JInt(0)), #("NODE_18682", jr.JInt(0)), #("PARAM_NODE_18690", jr.JInt(0)), #("PARAM_NODE_18693", jr.JInt(0)), #("PARAM_NODE_18696", jr.JInt(0)), #("NODE_18701", jr.JInt(0)), #("NODE_18711", jr.JInt(0)), #("NODE_18716", jr.JInt(0)), #("PARAM_NODE_18724", jr.JInt(0)), #("PARAM_NODE_18727", jr.JInt(0)), #("PARAM_NODE_18730", jr.JInt(0)), #("NODE_18734", jr.JInt(0)), #("PARAM_NODE_18742", jr.JInt(0)), #("PARAM_NODE_</xsl:text><xsl:value-of select="$node18745"/><xsl:text>", jr.JInt(0)), #("PARAM_NODE_18748", jr.JInt(0)), #("NODE_18752", jr.JInt(0)), #("PARAM_NODE_18760", jr.JInt(0)), #("PARAM_NODE_18763", jr.JInt(0)), #("PARAM_NODE_18766", jr.JInt(0)), #("NODE_18770", jr.JInt(0)), #("NODE_18775", jr.JInt(0)), #("NODE_18777", jr.JInt(0)), #("NODE_18795", jr.JInt(0)), #("NODE_</xsl:text><xsl:value-of select="$node18820"/><xsl:text>", jr.JInt(0)), #("PARAM_NODE_18828", jr.JInt(0)), #("PARAM_NODE_</xsl:text><xsl:value-of select="$node18830"/><xsl:text>", jr.JInt(0)), #("PARAM_NODE_18833", jr.JInt(0)), #("PARAM_NODE_18836", jr.JInt(0)), #("PARAM_NODE_18839", jr.JInt(0)), #("NODE_18842", jr.JInt(0)), #("PARAM_NODE_18850", jr.JInt(0)), #("PARAM_NODE_18853", jr.JInt(0)), #("PARAM_NODE_18856", jr.JInt(0)), #("NODE_18860", jr.JInt(0)), #("PARAM_NODE_18868", jr.JInt(0)), #("PARAM_NODE_18870", jr.JInt(0)), #("PARAM_NODE_18873", jr.JInt(0)), #("PARAM_NODE_18876", jr.JInt(0)), #("PARAM_NODE_18879", jr.JInt(0)), #("PARAM_NODE_18882", jr.JInt(0)), #("NODE_18890", jr.JInt(0)), #("NODE_18895", jr.JInt(0)), #("PARAM_NODE_18903", jr.JInt(0)), #("PARAM_NODE_18905", jr.JInt(0)), #("NODE_18909", jr.JInt(0)), #("PARAM_NODE_18917", jr.JInt(0)), #("PARAM_NODE_18919", jr.JInt(0)), #("PARAM_NODE_18922", jr.JInt(0)), #("PARAM_NODE_18925", jr.JInt(0)), #("PARAM_NODE_18928", jr.JInt(0)), #("PARAM_NODE_18931", jr.JInt(0)), #("NODE_18935", jr.JInt(0)), #("NODE_18965", jr.JInt(0)), #("NODE_18970", jr.JInt(0)), #("NODE_18975", jr.JInt(0)), #("NODE_18993", jr.JInt(0)), #("PARAM_NODE_19001", jr.JInt(0)), #("PARAM_NODE_19004", jr.JInt(0)), #("PARAM_NODE_19007", jr.JInt(0)), #("NODE_19011", jr.JInt(0)), #("PARAM_NODE_19019", jr.JInt(0)), #("PARAM_NODE_19022", jr.JInt(0)), #("PARAM_NODE_19025", jr.JInt(0)), #("NODE_19029", jr.JInt(0)), #("NODE_19034", jr.JInt(0)), #("NODE_19052", jr.JInt(0)), #("PARAM_NODE_19060", jr.JInt(0)), #("PARAM_NODE_19063", jr.JInt(0)), #("PARAM_NODE_19066", jr.JInt(0)), #("NODE_19072", jr.JInt(0)), #("NODE_19077", jr.JInt(0)), #("NODE_19095", jr.JInt(0)), #("PARAM_NODE_19103", jr.JInt(0)), #("PARAM_NODE_19106", jr.JInt(0)), #("PARAM_NODE_19109", jr.JInt(0)), #("NODE_19113", jr.JInt(0)), #("PARAM_NODE_19121", jr.JInt(0)), #("PARAM_NODE_19124", jr.JInt(0)), #("PARAM_NODE_19127", jr.JInt(0)), #("NODE_19136", jr.JInt(0)), #("NODE_19166", jr.JInt(0)), #("NODE_19171", jr.JInt(0)), #("NODE_19190", jr.JInt(0)), #("PARAM_NODE_19198", jr.JInt(0)), #("PARAM_NODE_19201", jr.JInt(0)), #("NODE_19206", jr.JInt(0)), #("NODE_19236", jr.JInt(0)), #("NODE_19241", jr.JInt(0)), #("NODE_19259", jr.JInt(0)), #("PARAM_NODE_19267", jr.JInt(0)), #("PARAM_NODE_19270", jr.JInt(0)), #("PARAM_NODE_19273", jr.JInt(0)), #("NODE_19277", jr.JInt(0)), #("PARAM_NODE_19285", jr.JInt(0)), #("PARAM_NODE_19288", jr.JInt(0)), #("PARAM_NODE_19291", jr.JInt(0)), #("NODE_19296", jr.JInt(0)), #("NODE_19301", jr.JInt(0)), #("NODE_19319", jr.JInt(0)), #("PARAM_NODE_19327", jr.JInt(0)), #("PARAM_NODE_19330", jr.JInt(0)), #("PARAM_NODE_19333", jr.JInt(0)), #("NODE_19337", jr.JInt(0)), #("PARAM_NODE_19345", jr.JInt(0)), #("PARAM_NODE_19348", jr.JInt(0)), #("PARAM_NODE_19351", jr.JInt(0)), #("NODE_19356", jr.JInt(0)), #("NODE_19361", jr.JInt(0)), #("NODE_19379", jr.JInt(0)), #("PARAM_NODE_19387", jr.JInt(0)), #("PARAM_NODE_19390", jr.JInt(0)), #("PARAM_NODE_19393", jr.JInt(0)), #("NODE_19397", jr.JInt(0)), #("PARAM_NODE_19405", jr.JInt(0)), #("PARAM_NODE_19408", jr.JInt(0)), #("PARAM_NODE_19411", jr.JInt(0)), #("NODE_19416", jr.JInt(0)), #("NODE_19421", jr.JInt(0)), #("NODE_19439", jr.JInt(0)), #("PARAM_NODE_</xsl:text><xsl:value-of select="$node19447"/><xsl:text>", jr.JInt(0)), #("PARAM_NODE_19450", jr.JInt(0)), #("PARAM_NODE_19453", jr.JInt(0)), #("NODE_19457", jr.JInt(0)), #("PARAM_NODE_19465", jr.JInt(0)), #("PARAM_NODE_19468", jr.JInt(0)), #("PARAM_NODE_19471", jr.JInt(0)), #("NODE_19476", jr.JInt(0)), #("NODE_19481", jr.JInt(0)), #("NODE_19499", jr.JInt(0)), #("PARAM_NODE_</xsl:text><xsl:value-of select="$node19507"/><xsl:text>", jr.JInt(0)), #("PARAM_NODE_19510", jr.JInt(0)), #("PARAM_NODE_19513", jr.JInt(0)), #("NODE_19517", jr.JInt(0)), #("PARAM_NODE_19525", jr.JInt(0)), #("PARAM_NODE_19528", jr.JInt(0)), #("PARAM_NODE_</xsl:text><xsl:value-of select="$node19531"/><xsl:text>", jr.JInt(0)), #("NODE_</xsl:text><xsl:value-of select="$node19536"/><xsl:text>", jr.JInt(0)), #("NODE_19559", jr.JInt(0)), #("NODE_19564", jr.JInt(0)), #("NODE_19578", jr.JInt(0)), #("PARAM_NODE_19586", jr.JInt(0)), #("PARAM_NODE_19588", jr.JInt(0)), #("NODE_19592", jr.JInt(0)), #("PARAM_NODE_19600", jr.JInt(0)), #("PARAM_NODE_</xsl:text><xsl:value-of select="$node19603"/><xsl:text>", jr.JInt(0)), #("NODE_19606", jr.JInt(0)), #("PARAM_NODE_19614", jr.JInt(0)), #("PARAM_NODE_19617", jr.JInt(0)), #("NODE_19620", jr.JInt(0)), #("PARAM_NODE_19628", jr.JInt(0)), #("PARAM_NODE_19631", jr.JInt(0)), #("NODE_19634", jr.JInt(0)), #("PARAM_NODE_19642", jr.JInt(0)), #("PARAM_NODE_19645", jr.JInt(0)), #("PARAM_NODE_19648", jr.JInt(0)), #("NODE_19652", jr.JInt(0)), #("NODE_19657", jr.JInt(0)), #("NODE_19676", jr.JInt(0)), #("NODE_19681", jr.JInt(0)), #("NODE_19699", jr.JInt(0)), #("PARAM_NODE_19707", jr.JInt(0)), #("PARAM_NODE_</xsl:text><xsl:value-of select="$node19710"/><xsl:text>", jr.JInt(0)), #("PARAM_NODE_19713", jr.JInt(0)), #("NODE_19719", jr.JInt(0)), #("NODE_19724", jr.JInt(0)), #("NODE_19743", jr.JInt(0)), #("NODE_19748", jr.JInt(0)), #("NODE_</xsl:text><xsl:value-of select="$node19766"/><xsl:text>", jr.JInt(0)), #("PARAM_NODE_19774", jr.JInt(0)), #("PARAM_NODE_19777", jr.JInt(0)), #("PARAM_NODE_</xsl:text><xsl:value-of select="$node19780"/><xsl:text>", jr.JInt(0)), #("NODE_19786", jr.JInt(0)), #("NODE_19791", jr.JInt(0)), #("NODE_19810", jr.JInt(0)), #("NODE_19815", jr.JInt(0)), #("NODE_19833", jr.JInt(0)), #("PARAM_NODE_19841", jr.JInt(0)), #("PARAM_NODE_19843", jr.JInt(0)), #("PARAM_NODE_19846", jr.JInt(0)), #("PARAM_NODE_19849", jr.JInt(0)), #("PARAM_NODE_19852", jr.JInt(0)), #("NODE_19855", jr.JInt(0)), #("PARAM_NODE_19863", jr.JInt(0)), #("PARAM_NODE_</xsl:text><xsl:value-of select="$node19865"/><xsl:text>", jr.JInt(0)), #("PARAM_NODE_19868", jr.JInt(0)), #("PARAM_NODE_19871", jr.JInt(0)), #("PARAM_NODE_19874", jr.JInt(0)), #("PARAM_NODE_19877", jr.JInt(0)), #("NODE_19883", jr.JInt(0)), #("NODE_19906", jr.JInt(0)), #("NODE_19911", jr.JInt(0)), #("NODE_19925", jr.JInt(0)), #("NODE_19930", jr.JInt(0)), #("NODE_19948", jr.JInt(0)), #("PARAM_NODE_19956", jr.JInt(0)), #("PARAM_NODE_19959", jr.JInt(0)), #("PARAM_NODE_19962", jr.JInt(0)), #("NODE_19968", jr.JInt(0)), #("NODE_19973", jr.JInt(0)), #("NODE_19987", jr.JInt(0)), #("NODE_19992", jr.JInt(0)), #("NODE_20010", jr.JInt(0)), #("PARAM_NODE_20018", jr.JInt(0)), #("PARAM_NODE_20021", jr.JInt(0)), #("PARAM_NODE_20024", jr.JInt(0)), #("NODE_20030", jr.JInt(0)), #("NODE_20035", jr.JInt(0)), #("NODE_20049", jr.JInt(0)), #("NODE_20054", jr.JInt(0)), #("NODE_20072", jr.JInt(0)), #("PARAM_NODE_20080", jr.JInt(0)), #("PARAM_NODE_20082", jr.JInt(0)), #("PARAM_NODE_20085", jr.JInt(0)), #("PARAM_NODE_20088", jr.JInt(0)), #("PARAM_NODE_20091", jr.JInt(0)), #("NODE_20094", jr.JInt(0)), #("PARAM_NODE_20102", jr.JInt(0)), #("PARAM_NODE_20104", jr.JInt(0)), #("PARAM_NODE_20107", jr.JInt(0)), #("PARAM_NODE_20110", jr.JInt(0)), #("PARAM_NODE_</xsl:text><xsl:value-of select="$node20113"/><xsl:text>", jr.JInt(0)), #("PARAM_NODE_20116", jr.JInt(0)), #("NODE_20121", jr.JInt(0)), #("NODE_20144", jr.JInt(0)), #("NODE_20149", jr.JInt(0)), #("NODE_20168", jr.JInt(0)), #("PARAM_NODE_20176", jr.JInt(0)), #("PARAM_NODE_20179", jr.JInt(0)), #("NODE_20182", jr.JInt(0)), #("PARAM_NODE_20190", jr.JInt(0)), #("PARAM_NODE_20193", jr.JInt(0)), #("NODE_20196", jr.JInt(0)), #("PARAM_NODE_20204", jr.JInt(0)), #("PARAM_NODE_20207", jr.JInt(0)), #("PARAM_NODE_20210", jr.JInt(0)), #("NODE_</xsl:text><xsl:value-of select="$node20214"/><xsl:text>", jr.JInt(0)), #("PARAM_NODE_20222", jr.JInt(0)), #("PARAM_NODE_20225", jr.JInt(0)), #("PARAM_NODE_20228", jr.JInt(0)), #("NODE_20232", jr.JInt(0)), #("PARAM_NODE_20240", jr.JInt(0)), #("PARAM_NODE_20242", jr.JInt(0)), #("PARAM_NODE_20245", jr.JInt(0)), #("PARAM_NODE_20248", jr.JInt(0)), #("PARAM_NODE_20251", jr.JInt(0)), #("PARAM_NODE_20254", jr.JInt(0)), #("NODE_20258", jr.JInt(0)), #("NODE_20263", jr.JInt(0)), #("NODE_20282", jr.JInt(0)), #("PARAM_NODE_20290", jr.JInt(0)), #("PARAM_NODE_20293", jr.JInt(0)), #("NODE_20296", jr.JInt(0)), #("PARAM_NODE_20304", jr.JInt(0)), #("PARAM_NODE_20307", jr.JInt(0)), #("NODE_</xsl:text><xsl:value-of select="$node20310"/><xsl:text>", jr.JInt(0)), #("PARAM_NODE_20318", jr.JInt(0)), #("PARAM_NODE_20321", jr.JInt(0)), #("PARAM_NODE_20324", jr.JInt(0)), #("NODE_20328", jr.JInt(0)), #("PARAM_NODE_20336", jr.JInt(0)), #("PARAM_NODE_20338", jr.JInt(0)), #("PARAM_NODE_20341", jr.JInt(0)), #("PARAM_NODE_20344", jr.JInt(0)), #("PARAM_NODE_20347", jr.JInt(0)), #("PARAM_NODE_20350", jr.JInt(0)), #("NODE_20354", jr.JInt(0)), #("NODE_20359", jr.JInt(0)), #("NODE_20378", jr.JInt(0)), #("PARAM_NODE_20386", jr.JInt(0)), #("PARAM_NODE_20389", jr.JInt(0)), #("NODE_20392", jr.JInt(0)), #("PARAM_NODE_20400", jr.JInt(0)), #("PARAM_NODE_</xsl:text><xsl:value-of select="$node20403"/><xsl:text>", jr.JInt(0)), #("NODE_20406", jr.JInt(0)), #("PARAM_NODE_20414", jr.JInt(0)), #("PARAM_NODE_20416", jr.JInt(0)), #("PARAM_NODE_20419", jr.JInt(0)), #("PARAM_NODE_20422", jr.JInt(0)), #("PARAM_NODE_20425", jr.JInt(0)), #("PARAM_NODE_20428", jr.JInt(0)), #("NODE_20432", jr.JInt(0)), #("NODE_20437", jr.JInt(0)), #("PARAM_NODE_20445", jr.JInt(0)), #("PARAM_NODE_20448", jr.JInt(0)), #("PARAM_NODE_20451", jr.JInt(0)), #("NODE_20455", jr.JInt(0)), #("NODE_20460", jr.JInt(0)), #("NODE_20478", jr.JInt(0)), #("PARAM_NODE_20486", jr.JInt(0)), #("PARAM_NODE_20489", jr.JInt(0)), #("NODE_20497", jr.JInt(0)), #("NODE_20520", jr.JInt(0)), #("NODE_20525", jr.JInt(0)), #("PARAM_NODE_20533", jr.JInt(0)), #("PARAM_NODE_20536", jr.JInt(0)), #("PARAM_NODE_20539", jr.JInt(0)), #("NODE_20543", jr.JInt(0)), #("NODE_20548", jr.JInt(0)), #("NODE_20566", jr.JInt(0)), #("PARAM_NODE_20574", jr.JInt(0)), #("PARAM_NODE_</xsl:text><xsl:value-of select="$node20577"/><xsl:text>", jr.JInt(0)), #("NODE_20580", jr.JInt(0)), #("PARAM_NODE_20588", jr.JInt(0)), #("PARAM_NODE_20591", jr.JInt(0)), #("PARAM_NODE_20594", jr.JInt(0)), #("NODE_20603", jr.JInt(0)), #("NODE_20608", jr.JInt(0)), #("NODE_20627", jr.JInt(0)), #("PARAM_NODE_20635", jr.JInt(0)), #("PARAM_NODE_20638", jr.JInt(0)), #("NODE_20641", jr.JInt(0)), #("PARAM_NODE_20649", jr.JInt(0)), #("PARAM_NODE_20652", jr.JInt(0)), #("NODE_20655", jr.JInt(0)), #("PARAM_NODE_20663", jr.JInt(0)), #("PARAM_NODE_20666", jr.JInt(0)), #("PARAM_NODE_20669", jr.JInt(0)), #("NODE_20673", jr.JInt(0)), #("PARAM_NODE_20681", jr.JInt(0)), #("PARAM_NODE_</xsl:text><xsl:value-of select="$node20683"/><xsl:text>", jr.JInt(0)), #("PARAM_NODE_20686", jr.JInt(0)), #("PARAM_NODE_20689", jr.JInt(0)), #("PARAM_NODE_20692", jr.JInt(0)), #("PARAM_NODE_20695", jr.JInt(0)), #("NODE_20699", jr.JInt(0)), #("NODE_20722", jr.JInt(0)), #("NODE_20727", jr.JInt(0)), #("NODE_20744", jr.JInt(0)), #("NODE_20749", jr.JInt(0)), #("NODE_20767", jr.JInt(0)), #("PARAM_NODE_20775", jr.JInt(0)), #("PARAM_NODE_20777", jr.JInt(0)), #("PARAM_NODE_20780", jr.JInt(0)), #("PARAM_NODE_20783", jr.JInt(0)), #("PARAM_NODE_20786", jr.JInt(0)), #("NODE_20789", jr.JInt(0)), #("PARAM_NODE_20797", jr.JInt(0)), #("PARAM_NODE_20799", jr.JInt(0)), #("NODE_20805", jr.JInt(0)), #("NODE_20810", jr.JInt(0)), #("PARAM_NODE_20818", jr.JInt(0)), #("PARAM_NODE_20821", jr.JInt(0)), #("PARAM_NODE_20824", jr.JInt(0)), #("NODE_20828", jr.JInt(0)), #("NODE_20833", jr.JInt(0)), #("NODE_20847", jr.JInt(0)), #("PARAM_NODE_20855", jr.JInt(0)), #("PARAM_NODE_20857", jr.JInt(0)), #("PARAM_NODE_20860", jr.JInt(0)), #("PARAM_NODE_20863", jr.JInt(0)), #("PARAM_NODE_20866", jr.JInt(0)), #("PARAM_NODE_</xsl:text><xsl:value-of select="$node20869"/><xsl:text>", jr.JInt(0)), #("NODE_20877", jr.JInt(0)), #("NODE_20882", jr.JInt(0)), #("NODE_20901", jr.JInt(0)), #("PARAM_NODE_20909", jr.JInt(0)), #("PARAM_NODE_20912", jr.JInt(0)), #("NODE_20915", jr.JInt(0)), #("PARAM_NODE_20923", jr.JInt(0)), #("PARAM_NODE_20926", jr.JInt(0)), #("NODE_20929", jr.JInt(0)), #("PARAM_NODE_20937", jr.JInt(0)), #("PARAM_NODE_20940", jr.JInt(0)), #("PARAM_NODE_20943", jr.JInt(0)), #("NODE_20947", jr.JInt(0)), #("PARAM_NODE_</xsl:text><xsl:value-of select="$node20955"/><xsl:text>", jr.JInt(0)), #("PARAM_NODE_20958", jr.JInt(0)), #("PARAM_NODE_20961", jr.JInt(0)), #("NODE_20965", jr.JInt(0)), #("PARAM_NODE_20973", jr.JInt(0)), #("PARAM_NODE_20975", jr.JInt(0)), #("PARAM_NODE_20978", jr.JInt(0)), #("PARAM_NODE_20981", jr.JInt(0)), #("PARAM_NODE_20984", jr.JInt(0)), #("PARAM_NODE_20987", jr.JInt(0)), #("NODE_20991", jr.JInt(0)), #("NODE_21014", jr.JInt(0)), #("NODE_21019", jr.JInt(0)), #("NODE_21037", jr.JInt(0)), #("PARAM_NODE_21045", jr.JInt(0)), #("PARAM_NODE_21047", jr.JInt(0)), #("PARAM_NODE_21050", jr.JInt(0)), #("NODE_</xsl:text><xsl:value-of select="$node21053"/><xsl:text>", jr.JInt(0)), #("PARAM_NODE_21061", jr.JInt(0)), #("PARAM_NODE_21064", jr.JInt(0)), #("PARAM_NODE_21067", jr.JInt(0)), #("NODE_21072", jr.JInt(0)), #("NODE_21095", jr.JInt(0)), #("NODE_21100", jr.JInt(0)), #("PARAM_NODE_21108", jr.JInt(0)), #("PARAM_NODE_21111", jr.JInt(0)), #("PARAM_NODE_21114", jr.JInt(0)), #("NODE_</xsl:text><xsl:value-of select="$node21119"/><xsl:text>", jr.JInt(0)), #("NODE_21142", jr.JInt(0)), #("NODE_21172", jr.JInt(0)), #("NODE_21177", jr.JInt(0)), #("NODE_21179", jr.JInt(0)), #("NODE_21198", jr.JInt(0)), #("NODE_21224", jr.JInt(0)), #("PARAM_NODE_21232", jr.JInt(0)), #("PARAM_NODE_21234", jr.JInt(0)), #("PARAM_NODE_21237", jr.JInt(0)), #("NODE_21241", jr.JInt(0)), #("NODE_21267", jr.JInt(0)), #("NODE_21272", jr.JInt(0)), #("PARAM_NODE_21280", jr.JInt(0)), #("PARAM_NODE_21283", jr.JInt(0)), #("PARAM_NODE_21286", jr.JInt(0)), #("NODE_21290", jr.JInt(0)), #("PARAM_NODE_21298", jr.JInt(0)), #("PARAM_NODE_21301", jr.JInt(0)), #("PARAM_NODE_21304", jr.JInt(0)), #("NODE_22250", jr.JInt(0)), #("NODE_22255", jr.JInt(0)), #("NODE_22266", jr.JInt(0)), #("PARAM_NODE_22274", jr.JInt(0)), #("PARAM_NODE_22277", jr.JInt(0)), #("PARAM_NODE_22280", jr.JInt(0)), #("NODE_22284", jr.JInt(0)), #("PARAM_NODE_22292", jr.JInt(0)), #("PARAM_NODE_22295", jr.JInt(0)), #("PARAM_NODE_22298", jr.JInt(0)), #("NODE_22302", jr.JInt(0)), #("PARAM_NODE_22310", jr.JInt(0)), #("PARAM_NODE_22313", jr.JInt(0)), #("PARAM_NODE_22316", jr.JInt(0)), #("NODE_22320", jr.JInt(0)), #("PARAM_NODE_22328", jr.JInt(0)), #("PARAM_NODE_22331", jr.JInt(0)), #("PARAM_NODE_22334", jr.JInt(0)), #("NODE_22338", jr.JInt(0)), #("PARAM_NODE_22346", jr.JInt(0)), #("PARAM_NODE_22349", jr.JInt(0)), #("PARAM_NODE_22352", jr.JInt(0)), #("NODE_22357", jr.JInt(0)), #("NODE_22387", jr.JInt(0)), #("NODE_22392", jr.JInt(0)), #("NODE_22406", jr.JInt(0)), #("PARAM_NODE_22414", jr.JInt(0)), #("PARAM_NODE_22416", jr.JInt(0)), #("PARAM_NODE_22419", jr.JInt(0)), #("NODE_22424", jr.JInt(0)), #("NODE_22429", jr.JInt(0)), #("NODE_22440", jr.JInt(0)), #("PARAM_NODE_22448", jr.JInt(0)), #("PARAM_NODE_22450", jr.JInt(0)), #("PARAM_NODE_22453", jr.JInt(0)), #("MAX_NODES", jr.JInt(0)), #("nodeArray", jr.JNull), #("channelSoundArray", jr.JNull), #("SPRITE", jr.JNull), #("TEXTOBJECT__TEXT", jr.JNull), #("eventListenerInterfaceLastPoint", jr.JNull), #("scoreLong", jr.JLong(0)), #("difficultyNominator", jr.JInt(0)), #("defaultDenominator", jr.JInt(0)), #("controlsTimeoutTime", jr.JLong(0)), #("player_hold_num0_key", jr.JNull), #("player_turnright_key", jr.JNull), #("player_turnleft_key", jr.JNull), #("tempGameLayerArray", jr.JNull), #("creationIndex", jr.JNull), #("layerManagerEventListener", jr.JNull)],
</xsl:text>
</xsl:template>

<xsl:template name="fragment5">
<xsl:text>        [#("instance", jr.JNull)],
        [
            jr.Method("getInstance_0", [], True, c1_m2__getinstance), 
            jr.Method("layerManagerEventListenerRemove_1", ["AllBinaryLayer"], False, c1_m747__layermanagereventlistenerremove), 
            jr.Method("reset_0", [], False, c1_m748__reset), 
            jr.Method("VariableString_1", ["String"], False, c1_m749__variablestring), 
            jr.Method("jinit_0", [], False, c1_jinit746)],
        c1_jfields,
        c1_jclinit,
    )
}

// class GDGameGlobals$1GlobalsLayerManagerEventListener

fn c2_jfields(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c2_jclinit(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c2_m3__ondeletelayermanagerevent(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_layer_manager_event] = jargs
                let l_layer_interface = jr.call(l_layer_manager_event, "getLayerInterface_0", [])
                jr.call(jr.get_field(this, "gdGameGlobals"), "layerManagerEventListenerRemove_1", [l_layer_interface])
    jr.JNull
}

fn c2_jinit2(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_gd_game_globals] = jargs
    jr.super_init("LayerManagerEventListener", this, [])
    c2_jfields(this)
                jr.set_field(this, "gdGameGlobals", l_gd_game_globals)
    this
}

fn c2_class() -&gt; jr.Class {
    jr.Class(
        "GDGameGlobals$1GlobalsLayerManagerEventListener",
        "org.allbinary.game.canvas.GDGameGlobals$1GlobalsLayerManagerEventListener",
        "LayerManagerEventListener",
        [],
        False,
        [#("jouter", jr.JNull), #("gdGameGlobals", jr.JNull)],
        [],
        [
            jr.Method("onDeleteLayerManagerEvent_1", ["LayerManagerEvent"], False, c2_m3__ondeletelayermanagerevent), 
            jr.Method("jinit_1", ["GDGameGlobals"], False, c2_jinit2)],
        c2_jfields,
        c2_jclinit,
    )
}

</xsl:text>
</xsl:template>
</xsl:stylesheet>
