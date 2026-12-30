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
<xsl:text>-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GDGameGlobals

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (&lt;- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "stringUtil" (&lt;- JR.callStatic "StringUtil" "getInstance_0" #[])
    JR.setField this "basicColorUtil" (&lt;- JR.callStatic "BasicColorUtil" "getInstance_0" #[])
    JR.setField this "smallBasicColorCacheFactory" (&lt;- JR.callStatic "SmallBasicColorCacheFactory" "getInstance_0" #[])
    JR.setField this "gameLayerStrings" (&lt;- JR.callStatic "GDGameLayerStrings" "getInstance_0" #[])
    JR.setField this "highScoresHelper" (&lt;- JR.new "HighScoresHelper2" #[])
    JR.setField this "NODE_106" (JR.asI (JV.int 0))
    JR.setField this "NODE_7074" (JR.asI (JV.int 1))
    JR.setField this "NODE_</xsl:text><xsl:value-of select="$node17091"/><xsl:text>" (JR.asI (JV.int 2))
    JR.setField this "NODE_</xsl:text><xsl:value-of select="$node17114"/><xsl:text>" (JR.asI (JV.int 3))
    JR.setField this "NODE_</xsl:text><xsl:value-of select="$node17119"/><xsl:text>" (JR.asI (JV.int 4))
    JR.setField this "NODE_</xsl:text><xsl:value-of select="$node17130"/><xsl:text>" (JR.asI (JV.int 5))
    JR.setField this "PARAM_NODE_17138" (JR.asI (JV.int 6))
    JR.setField this "PARAM_NODE_17140" (JR.asI (JV.int 7))
    JR.setField this "NODE_</xsl:text><xsl:value-of select="$node17144"/><xsl:text>" (JR.asI (JV.int 8))
    JR.setField this "PARAM_NODE_17152" (JR.asI (JV.int 9))
    JR.setField this "PARAM_NODE_17154" (JR.asI (JV.int 10))
    JR.setField this "NODE_</xsl:text><xsl:value-of select="$node17158"/><xsl:text>" (JR.asI (JV.int 11))
    JR.setField this "PARAM_NODE_17166" (JR.asI (JV.int 12))
    JR.setField this "PARAM_NODE_17169" (JR.asI (JV.int 13))
    JR.setField this "PARAM_NODE_17172" (JR.asI (JV.int 14))
    JR.setField this "NODE_</xsl:text><xsl:value-of select="$node17176"/><xsl:text>" (JR.asI (JV.int 15))
    JR.setField this "PARAM_NODE_17184" (JR.asI (JV.int 16))
    JR.setField this "PARAM_NODE_17187" (JR.asI (JV.int 17))
    JR.setField this "PARAM_NODE_17190" (JR.asI (JV.int 18))
    JR.setField this "NODE_</xsl:text><xsl:value-of select="$node17194"/><xsl:text>" (JR.asI (JV.int 19))
    JR.setField this "PARAM_NODE_17202" (JR.asI (JV.int 20))
    JR.setField this "PARAM_NODE_17205" (JR.asI (JV.int 21))
    JR.setField this "PARAM_NODE_17208" (JR.asI (JV.int 22))
    JR.setField this "NODE_</xsl:text><xsl:value-of select="$node17212"/><xsl:text>" (JR.asI (JV.int 23))
    JR.setField this "PARAM_NODE_17220" (JR.asI (JV.int 24))
    JR.setField this "PARAM_NODE_17223" (JR.asI (JV.int 25))
    JR.setField this "PARAM_NODE_17226" (JR.asI (JV.int 26))
    JR.setField this "NODE_</xsl:text><xsl:value-of select="$node17230"/><xsl:text>" (JR.asI (JV.int 27))
    JR.setField this "PARAM_NODE_17238" (JR.asI (JV.int 28))
    JR.setField this "PARAM_NODE_17241" (JR.asI (JV.int 29))
    JR.setField this "PARAM_NODE_17244" (JR.asI (JV.int 30))
    JR.setField this "NODE_</xsl:text><xsl:value-of select="$node17248"/><xsl:text>" (JR.asI (JV.int 31))
    JR.setField this "PARAM_NODE_17256" (JR.asI (JV.int 32))
    JR.setField this "PARAM_NODE_17259" (JR.asI (JV.int 33))
    JR.setField this "PARAM_NODE_17262" (JR.asI (JV.int 34))
    JR.setField this "NODE_</xsl:text><xsl:value-of select="$node17266"/><xsl:text>" (JR.asI (JV.int 35))
    JR.setField this "PARAM_NODE_17274" (JR.asI (JV.int 36))
    JR.setField this "PARAM_NODE_17277" (JR.asI (JV.int 37))
    JR.setField this "PARAM_NODE_17280" (JR.asI (JV.int 38))
    JR.setField this "NODE_</xsl:text><xsl:value-of select="$node17284"/><xsl:text>" (JR.asI (JV.int 39))
    JR.setField this "PARAM_NODE_17292" (JR.asI (JV.int 40))
    JR.setField this "PARAM_NODE_17295" (JR.asI (JV.int 41))
    JR.setField this "PARAM_NODE_17298" (JR.asI (JV.int 42))
    JR.setField this "NODE_</xsl:text><xsl:value-of select="$node17302"/><xsl:text>" (JR.asI (JV.int 43))
    JR.setField this "PARAM_NODE_17310" (JR.asI (JV.int 44))
    JR.setField this "PARAM_NODE_17313" (JR.asI (JV.int 45))
    JR.setField this "PARAM_NODE_17316" (JR.asI (JV.int 46))
    JR.setField this "NODE_</xsl:text><xsl:value-of select="$node17320"/><xsl:text>" (JR.asI (JV.int 47))
    JR.setField this "PARAM_NODE_17328" (JR.asI (JV.int 48))
    JR.setField this "PARAM_NODE_17331" (JR.asI (JV.int 49))
    JR.setField this "PARAM_NODE_17334" (JR.asI (JV.int 50))
    JR.setField this "NODE_</xsl:text><xsl:value-of select="$node17338"/><xsl:text>" (JR.asI (JV.int 51))
    JR.setField this "PARAM_NODE_17346" (JR.asI (JV.int 52))
    JR.setField this "PARAM_NODE_17349" (JR.asI (JV.int 53))
    JR.setField this "PARAM_NODE_17352" (JR.asI (JV.int 54))
    JR.setField this "NODE_</xsl:text><xsl:value-of select="$node17356"/><xsl:text>" (JR.asI (JV.int 55))
    JR.setField this "NODE_</xsl:text><xsl:value-of select="$node17386"/><xsl:text>" (JR.asI (JV.int 56))
    JR.setField this "NODE_</xsl:text><xsl:value-of select="$node17416"/><xsl:text>" (JR.asI (JV.int 57))
    JR.setField this "NODE_</xsl:text><xsl:value-of select="$node17421"/><xsl:text>" (JR.asI (JV.int 58))
    JR.setField this "PARAM_NODE_17429" (JR.asI (JV.int 59))
    JR.setField this "PARAM_NODE_17432" (JR.asI (JV.int 60))
    JR.setField this "PARAM_NODE_17435" (JR.asI (JV.int 61))
    JR.setField this "NODE_</xsl:text><xsl:value-of select="$node17439"/><xsl:text>" (JR.asI (JV.int 62))
    JR.setField this "PARAM_NODE_17447" (JR.asI (JV.int 63))
    JR.setField this "PARAM_NODE_17450" (JR.asI (JV.int 64))
    JR.setField this "PARAM_NODE_17453" (JR.asI (JV.int 65))
    JR.setField this "NODE_</xsl:text><xsl:value-of select="$node17461"/><xsl:text>" (JR.asI (JV.int 66))
    JR.setField this "NODE_</xsl:text><xsl:value-of select="$node17466"/><xsl:text>" (JR.asI (JV.int 67))
    JR.setField this "PARAM_NODE_17474" (JR.asI (JV.int 68))
    JR.setField this "PARAM_NODE_17477" (JR.asI (JV.int 69))
    JR.setField this "PARAM_NODE_17480" (JR.asI (JV.int 70))
    JR.setField this "NODE_</xsl:text><xsl:value-of select="$node17484"/><xsl:text>" (JR.asI (JV.int 71))
    JR.setField this "PARAM_NODE_17492" (JR.asI (JV.int 72))
    JR.setField this "PARAM_NODE_17495" (JR.asI (JV.int 73))
    JR.setField this "PARAM_NODE_17498" (JR.asI (JV.int 74))
    JR.setField this "NODE_</xsl:text><xsl:value-of select="$node17506"/><xsl:text>" (JR.asI (JV.int 75))
    JR.setField this "NODE_</xsl:text><xsl:value-of select="$node17511"/><xsl:text>" (JR.asI (JV.int 76))
    JR.setField this "PARAM_NODE_17519" (JR.asI (JV.int 77))
    JR.setField this "PARAM_NODE_17522" (JR.asI (JV.int 78))
    JR.setField this "PARAM_NODE_17525" (JR.asI (JV.int 79))
    JR.setField this "NODE_</xsl:text><xsl:value-of select="$node17529"/><xsl:text>" (JR.asI (JV.int 80))
    JR.setField this "PARAM_NODE_17537" (JR.asI (JV.int 81))
    JR.setField this "PARAM_NODE_17540" (JR.asI (JV.int 82))
    JR.setField this "PARAM_NODE_17543" (JR.asI (JV.int 83))
    JR.setField this "NODE_</xsl:text><xsl:value-of select="$node17551"/><xsl:text>" (JR.asI (JV.int 84))
    JR.setField this "NODE_</xsl:text><xsl:value-of select="$node17556"/><xsl:text>" (JR.asI (JV.int 85))
    JR.setField this "PARAM_NODE_17564" (JR.asI (JV.int 86))
    JR.setField this "PARAM_NODE_17567" (JR.asI (JV.int 87))
    JR.setField this "PARAM_NODE_17570" (JR.asI (JV.int 88))
    JR.setField this "NODE_</xsl:text><xsl:value-of select="$node17574"/><xsl:text>" (JR.asI (JV.int 89))
    JR.setField this "PARAM_NODE_17582" (JR.asI (JV.int 90))
    JR.setField this "PARAM_NODE_17585" (JR.asI (JV.int 91))
    JR.setField this "PARAM_NODE_17588" (JR.asI (JV.int 92))
    JR.setField this "NODE_</xsl:text><xsl:value-of select="$node17596"/><xsl:text>" (JR.asI (JV.int 93))
    JR.setField this "NODE_</xsl:text><xsl:value-of select="$node17626"/><xsl:text>" (JR.asI (JV.int 94))
    JR.setField this "NODE_17634" (JR.asI (JV.int 95))
    JR.setField this "PARAM_NODE_17642" (JR.asI (JV.int 96))
    JR.setField this "PARAM_NODE_17644" (JR.asI (JV.int 97))
    JR.setField this "PARAM_NODE_17647" (JR.asI (JV.int 98))
    JR.setField this "PARAM_NODE_17650" (JR.asI (JV.int 99))
    JR.setField this "PARAM_NODE_17653" (JR.asI (JV.int 100))
    JR.setField this "NODE_17658" (JR.asI (JV.int 101))
    JR.setField this "NODE_17688" (JR.asI (JV.int 102))
    JR.setField this "NODE_17699" (JR.asI (JV.int 103))
    JR.setField this "PARAM_NODE_17707" (JR.asI (JV.int 104))
    JR.setField this "PARAM_NODE_17709" (JR.asI (JV.int 105))
    JR.setField this "PARAM_NODE_17712" (JR.asI (JV.int 106))
    JR.setField this "PARAM_NODE_17715" (JR.asI (JV.int 107))
    JR.setField this "PARAM_NODE_17718" (JR.asI (JV.int 108))
    JR.setField this "NODE_17722" (JR.asI (JV.int 109))
    JR.setField this "NODE_17727" (JR.asI (JV.int 110))
    JR.setField this "PARAM_NODE_17735" (JR.asI (JV.int 111))
    JR.setField this "PARAM_NODE_17738" (JR.asI (JV.int 112))
    JR.setField this "PARAM_NODE_17741" (JR.asI (JV.int 113))
    JR.setField this "PARAM_NODE_17744" (JR.asI (JV.int 114))
    JR.setField this "NODE_17748" (JR.asI (JV.int 115))
    JR.setField this "PARAM_NODE_17756" (JR.asI (JV.int 116))
    JR.setField this "PARAM_NODE_17759" (JR.asI (JV.int 117))
    JR.setField this "PARAM_NODE_17762" (JR.asI (JV.int 118))
    JR.setField this "PARAM_NODE_</xsl:text><xsl:value-of select="$node17765"/><xsl:text>" (JR.asI (JV.int 119))
    JR.setField this "NODE_17773" (JR.asI (JV.int 120))
    JR.setField this "NODE_17778" (JR.asI (JV.int 121))
    JR.setField this "PARAM_NODE_17786" (JR.asI (JV.int 122))
    JR.setField this "PARAM_NODE_17789" (JR.asI (JV.int 123))
    JR.setField this "PARAM_NODE_17792" (JR.asI (JV.int 124))
    JR.setField this "NODE_17801" (JR.asI (JV.int 125))
    JR.setField this "NODE_17831" (JR.asI (JV.int 126))
    JR.setField this "NODE_</xsl:text><xsl:value-of select="$node17836"/><xsl:text>" (JR.asI (JV.int 127))
    JR.setField this "PARAM_NODE_17844" (JR.asI (JV.int 128))
    JR.setField this "PARAM_NODE_17846" (JR.asI (JV.int 129))
    JR.setField this "PARAM_NODE_17849" (JR.asI (JV.int 130))
    JR.setField this "PARAM_NODE_17852" (JR.asI (JV.int 131))
    JR.setField this "PARAM_NODE_17855" (JR.asI (JV.int 132))
    JR.setField this "NODE_17859" (JR.asI (JV.int 133))
    JR.setField this "NODE_17864" (JR.asI (JV.int 134))
    JR.setField this "PARAM_NODE_17872" (JR.asI (JV.int 135))
    JR.setField this "PARAM_NODE_17875" (JR.asI (JV.int 136))
    JR.setField this "PARAM_NODE_17878" (JR.asI (JV.int 137))
    JR.setField this "PARAM_NODE_17881" (JR.asI (JV.int 138))
    JR.setField this "NODE_17885" (JR.asI (JV.int 139))
    JR.setField this "PARAM_NODE_17893" (JR.asI (JV.int 140))
    JR.setField this "PARAM_NODE_17896" (JR.asI (JV.int 141))
    JR.setField this "PARAM_NODE_17899" (JR.asI (JV.int 142))
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>    JR.setField this "PARAM_NODE_17902" (JR.asI (JV.int 143))
    JR.setField this "NODE_17910" (JR.asI (JV.int 144))
    JR.setField this "NODE_17915" (JR.asI (JV.int 145))
    JR.setField this "PARAM_NODE_17923" (JR.asI (JV.int 146))
    JR.setField this "PARAM_NODE_17926" (JR.asI (JV.int 147))
    JR.setField this "PARAM_NODE_17929" (JR.asI (JV.int 148))
    JR.setField this "NODE_17933" (JR.asI (JV.int 149))
    JR.setField this "PARAM_NODE_17941" (JR.asI (JV.int 150))
    JR.setField this "PARAM_NODE_17944" (JR.asI (JV.int 151))
    JR.setField this "PARAM_NODE_17947" (JR.asI (JV.int 152))
    JR.setField this "NODE_17956" (JR.asI (JV.int 153))
    JR.setField this "NODE_17961" (JR.asI (JV.int 154))
    JR.setField this "NODE_17979" (JR.asI (JV.int 155))
    JR.setField this "NODE_17981" (JR.asI (JV.int 156))
    JR.setField this "NODE_</xsl:text><xsl:value-of select="$node18005"/><xsl:text>" (JR.asI (JV.int 157))
    JR.setField this "PARAM_NODE_18013" (JR.asI (JV.int 158))
    JR.setField this "PARAM_NODE_18015" (JR.asI (JV.int 159))
    JR.setField this "PARAM_NODE_18018" (JR.asI (JV.int 160))
    JR.setField this "PARAM_NODE_18021" (JR.asI (JV.int 161))
    JR.setField this "PARAM_NODE_18024" (JR.asI (JV.int 162))
    JR.setField this "NODE_18027" (JR.asI (JV.int 163))
    JR.setField this "PARAM_NODE_18035" (JR.asI (JV.int 164))
    JR.setField this "PARAM_NODE_18038" (JR.asI (JV.int 165))
    JR.setField this "PARAM_NODE_18041" (JR.asI (JV.int 166))
    JR.setField this "NODE_18045" (JR.asI (JV.int 167))
    JR.setField this "PARAM_NODE_18053" (JR.asI (JV.int 168))
    JR.setField this "PARAM_NODE_18055" (JR.asI (JV.int 169))
    JR.setField this "PARAM_NODE_18058" (JR.asI (JV.int 170))
    JR.setField this "PARAM_NODE_18061" (JR.asI (JV.int 171))
    JR.setField this "PARAM_NODE_18064" (JR.asI (JV.int 172))
    JR.setField this "NODE_18067" (JR.asI (JV.int 173))
    JR.setField this "PARAM_NODE_18075" (JR.asI (JV.int 174))
    JR.setField this "PARAM_NODE_18078" (JR.asI (JV.int 175))
    JR.setField this "PARAM_NODE_18081" (JR.asI (JV.int 176))
    JR.setField this "NODE_18085" (JR.asI (JV.int 177))
    JR.setField this "PARAM_NODE_18093" (JR.asI (JV.int 178))
    JR.setField this "PARAM_NODE_18095" (JR.asI (JV.int 179))
    JR.setField this "PARAM_NODE_18098" (JR.asI (JV.int 180))
    JR.setField this "PARAM_NODE_</xsl:text><xsl:value-of select="$node18101"/><xsl:text>" (JR.asI (JV.int 181))
    JR.setField this "PARAM_NODE_18104" (JR.asI (JV.int 182))
    JR.setField this "NODE_18107" (JR.asI (JV.int 183))
    JR.setField this "PARAM_NODE_18115" (JR.asI (JV.int 184))
    JR.setField this "PARAM_NODE_18118" (JR.asI (JV.int 185))
    JR.setField this "PARAM_NODE_18121" (JR.asI (JV.int 186))
    JR.setField this "NODE_18127" (JR.asI (JV.int 187))
    JR.setField this "NODE_18132" (JR.asI (JV.int 188))
    JR.setField this "PARAM_NODE_18140" (JR.asI (JV.int 189))
    JR.setField this "PARAM_NODE_18143" (JR.asI (JV.int 190))
    JR.setField this "PARAM_NODE_18146" (JR.asI (JV.int 191))
    JR.setField this "NODE_18150" (JR.asI (JV.int 192))
    JR.setField this "PARAM_NODE_18158" (JR.asI (JV.int 193))
    JR.setField this "PARAM_NODE_</xsl:text><xsl:value-of select="$node18161"/><xsl:text>" (JR.asI (JV.int 194))
    JR.setField this "PARAM_NODE_18164" (JR.asI (JV.int 195))
    JR.setField this "NODE_18168" (JR.asI (JV.int 196))
    JR.setField this "PARAM_NODE_18176" (JR.asI (JV.int 197))
    JR.setField this "PARAM_NODE_</xsl:text><xsl:value-of select="$node18179"/><xsl:text>" (JR.asI (JV.int 198))
    JR.setField this "PARAM_NODE_18182" (JR.asI (JV.int 199))
    JR.setField this "NODE_18188" (JR.asI (JV.int 200))
    JR.setField this "NODE_18211" (JR.asI (JV.int 201))
    JR.setField this "NODE_18241" (JR.asI (JV.int 202))
    JR.setField this "NODE_18246" (JR.asI (JV.int 203))
    JR.setField this "NODE_18264" (JR.asI (JV.int 204))
    JR.setField this "PARAM_NODE_18272" (JR.asI (JV.int 205))
    JR.setField this "PARAM_NODE_</xsl:text><xsl:value-of select="$node18275"/><xsl:text>" (JR.asI (JV.int 206))
    JR.setField this "PARAM_NODE_18278" (JR.asI (JV.int 207))
    JR.setField this "NODE_18282" (JR.asI (JV.int 208))
    JR.setField this "PARAM_NODE_18290" (JR.asI (JV.int 209))
    JR.setField this "PARAM_NODE_</xsl:text><xsl:value-of select="$node18293"/><xsl:text>" (JR.asI (JV.int 210))
    JR.setField this "PARAM_NODE_18296" (JR.asI (JV.int 211))
    JR.setField this "NODE_18301" (JR.asI (JV.int 212))
    JR.setField this "NODE_18306" (JR.asI (JV.int 213))
    JR.setField this "NODE_18324" (JR.asI (JV.int 214))
    JR.setField this "PARAM_NODE_18332" (JR.asI (JV.int 215))
    JR.setField this "PARAM_NODE_18334" (JR.asI (JV.int 216))
    JR.setField this "NODE_18338" (JR.asI (JV.int 217))
    JR.setField this "PARAM_NODE_18346" (JR.asI (JV.int 218))
    JR.setField this "NODE_18350" (JR.asI (JV.int 219))
    JR.setField this "PARAM_NODE_18358" (JR.asI (JV.int 220))
    JR.setField this "NODE_18362" (JR.asI (JV.int 221))
    JR.setField this "PARAM_NODE_18370" (JR.asI (JV.int 222))
    JR.setField this "NODE_18375" (JR.asI (JV.int 223))
    JR.setField this "NODE_18380" (JR.asI (JV.int 224))
    JR.setField this "NODE_18397" (JR.asI (JV.int 225))
    JR.setField this "NODE_18402" (JR.asI (JV.int 226))
    JR.setField this "PARAM_NODE_18410" (JR.asI (JV.int 227))
    JR.setField this "PARAM_NODE_18413" (JR.asI (JV.int 228))
    JR.setField this "PARAM_NODE_18416" (JR.asI (JV.int 229))
    JR.setField this "NODE_18420" (JR.asI (JV.int 230))
    JR.setField this "PARAM_NODE_18428" (JR.asI (JV.int 231))
    JR.setField this "PARAM_NODE_18431" (JR.asI (JV.int 232))
    JR.setField this "PARAM_NODE_18434" (JR.asI (JV.int 233))
    JR.setField this "NODE_18438" (JR.asI (JV.int 234))
    JR.setField this "PARAM_NODE_18446" (JR.asI (JV.int 235))
    JR.setField this "PARAM_NODE_18449" (JR.asI (JV.int 236))
    JR.setField this "PARAM_NODE_18452" (JR.asI (JV.int 237))
    JR.setField this "NODE_18456" (JR.asI (JV.int 238))
    JR.setField this "NODE_18461" (JR.asI (JV.int 239))
    JR.setField this "NODE_18463" (JR.asI (JV.int 240))
    JR.setField this "NODE_18481" (JR.asI (JV.int 241))
    JR.setField this "NODE_18506" (JR.asI (JV.int 242))
    JR.setField this "PARAM_NODE_18514" (JR.asI (JV.int 243))
    JR.setField this "PARAM_NODE_18516" (JR.asI (JV.int 244))
    JR.setField this "PARAM_NODE_18519" (JR.asI (JV.int 245))
    JR.setField this "PARAM_NODE_18522" (JR.asI (JV.int 246))
    JR.setField this "PARAM_NODE_18525" (JR.asI (JV.int 247))
    JR.setField this "NODE_18528" (JR.asI (JV.int 248))
    JR.setField this "PARAM_NODE_18536" (JR.asI (JV.int 249))
    JR.setField this "PARAM_NODE_18539" (JR.asI (JV.int 250))
    JR.setField this "PARAM_NODE_18542" (JR.asI (JV.int 251))
    JR.setField this "NODE_18551" (JR.asI (JV.int 252))
    JR.setField this "NODE_</xsl:text><xsl:value-of select="$node18556"/><xsl:text>" (JR.asI (JV.int 253))
    JR.setField this "PARAM_NODE_18564" (JR.asI (JV.int 254))
    JR.setField this "PARAM_NODE_18567" (JR.asI (JV.int 255))
    JR.setField this "PARAM_NODE_18570" (JR.asI (JV.int 256))
    JR.setField this "NODE_18574" (JR.asI (JV.int 257))
    JR.setField this "PARAM_NODE_18582" (JR.asI (JV.int 258))
    JR.setField this "PARAM_NODE_18585" (JR.asI (JV.int 259))
    JR.setField this "PARAM_NODE_18588" (JR.asI (JV.int 260))
    JR.setField this "NODE_18592" (JR.asI (JV.int 261))
    JR.setField this "PARAM_NODE_18600" (JR.asI (JV.int 262))
    JR.setField this "PARAM_NODE_18603" (JR.asI (JV.int 263))
    JR.setField this "PARAM_NODE_18606" (JR.asI (JV.int 264))
    JR.setField this "NODE_18610" (JR.asI (JV.int 265))
    JR.setField this "NODE_18615" (JR.asI (JV.int 266))
    JR.setField this "NODE_18617" (JR.asI (JV.int 267))
    JR.setField this "NODE_18635" (JR.asI (JV.int 268))
    JR.setField this "NODE_18660" (JR.asI (JV.int 269))
    JR.setField this "PARAM_NODE_18668" (JR.asI (JV.int 270))
    JR.setField this "PARAM_NODE_18670" (JR.asI (JV.int 271))
    JR.setField this "PARAM_NODE_18673" (JR.asI (JV.int 272))
    JR.setField this "PARAM_NODE_18676" (JR.asI (JV.int 273))
    JR.setField this "PARAM_NODE_18679" (JR.asI (JV.int 274))
    JR.setField this "NODE_18682" (JR.asI (JV.int 275))
    JR.setField this "PARAM_NODE_18690" (JR.asI (JV.int 276))
    JR.setField this "PARAM_NODE_18693" (JR.asI (JV.int 277))
    JR.setField this "PARAM_NODE_18696" (JR.asI (JV.int 278))
    JR.setField this "NODE_18701" (JR.asI (JV.int 279))
    JR.setField this "NODE_18711" (JR.asI (JV.int 280))
    JR.setField this "NODE_18716" (JR.asI (JV.int 281))
    JR.setField this "PARAM_NODE_18724" (JR.asI (JV.int 282))
    JR.setField this "PARAM_NODE_18727" (JR.asI (JV.int 283))
    JR.setField this "PARAM_NODE_18730" (JR.asI (JV.int 284))
    JR.setField this "NODE_18734" (JR.asI (JV.int 285))
    JR.setField this "PARAM_NODE_18742" (JR.asI (JV.int 286))
    JR.setField this "PARAM_NODE_</xsl:text><xsl:value-of select="$node18745"/><xsl:text>" (JR.asI (JV.int 287))
    JR.setField this "PARAM_NODE_18748" (JR.asI (JV.int 288))
    JR.setField this "NODE_18752" (JR.asI (JV.int 289))
    JR.setField this "PARAM_NODE_18760" (JR.asI (JV.int 290))
    JR.setField this "PARAM_NODE_18763" (JR.asI (JV.int 291))
    JR.setField this "PARAM_NODE_18766" (JR.asI (JV.int 292))
    JR.setField this "NODE_18770" (JR.asI (JV.int 293))
    JR.setField this "NODE_18775" (JR.asI (JV.int 294))
    JR.setField this "NODE_18777" (JR.asI (JV.int 295))
    JR.setField this "NODE_18795" (JR.asI (JV.int 296))
    JR.setField this "NODE_</xsl:text><xsl:value-of select="$node18820"/><xsl:text>" (JR.asI (JV.int 297))
    JR.setField this "PARAM_NODE_18828" (JR.asI (JV.int 298))
    JR.setField this "PARAM_NODE_</xsl:text><xsl:value-of select="$node18830"/><xsl:text>" (JR.asI (JV.int 299))
    JR.setField this "PARAM_NODE_18833" (JR.asI (JV.int 300))
    JR.setField this "PARAM_NODE_18836" (JR.asI (JV.int 301))
    JR.setField this "PARAM_NODE_18839" (JR.asI (JV.int 302))
    JR.setField this "NODE_18842" (JR.asI (JV.int 303))
    JR.setField this "PARAM_NODE_18850" (JR.asI (JV.int 304))
    JR.setField this "PARAM_NODE_18853" (JR.asI (JV.int 305))
    JR.setField this "PARAM_NODE_18856" (JR.asI (JV.int 306))
    JR.setField this "NODE_18860" (JR.asI (JV.int 307))
    JR.setField this "PARAM_NODE_18868" (JR.asI (JV.int 308))
    JR.setField this "PARAM_NODE_18870" (JR.asI (JV.int 309))
    JR.setField this "PARAM_NODE_18873" (JR.asI (JV.int 310))
    JR.setField this "PARAM_NODE_18876" (JR.asI (JV.int 311))
    JR.setField this "PARAM_NODE_18879" (JR.asI (JV.int 312))
    JR.setField this "PARAM_NODE_18882" (JR.asI (JV.int 313))
    JR.setField this "NODE_18890" (JR.asI (JV.int 314))
    JR.setField this "NODE_18895" (JR.asI (JV.int 315))
    JR.setField this "PARAM_NODE_18903" (JR.asI (JV.int 316))
    JR.setField this "PARAM_NODE_18905" (JR.asI (JV.int 317))
    JR.setField this "NODE_18909" (JR.asI (JV.int 318))
</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>    JR.setField this "PARAM_NODE_18917" (JR.asI (JV.int 319))
    JR.setField this "PARAM_NODE_18919" (JR.asI (JV.int 320))
    JR.setField this "PARAM_NODE_18922" (JR.asI (JV.int 321))
    JR.setField this "PARAM_NODE_18925" (JR.asI (JV.int 322))
    JR.setField this "PARAM_NODE_18928" (JR.asI (JV.int 323))
    JR.setField this "PARAM_NODE_18931" (JR.asI (JV.int 324))
    JR.setField this "NODE_18935" (JR.asI (JV.int 325))
    JR.setField this "NODE_18965" (JR.asI (JV.int 326))
    JR.setField this "NODE_18970" (JR.asI (JV.int 327))
    JR.setField this "NODE_18975" (JR.asI (JV.int 328))
    JR.setField this "NODE_18993" (JR.asI (JV.int 329))
    JR.setField this "PARAM_NODE_19001" (JR.asI (JV.int 330))
    JR.setField this "PARAM_NODE_19004" (JR.asI (JV.int 331))
    JR.setField this "PARAM_NODE_19007" (JR.asI (JV.int 332))
    JR.setField this "NODE_19011" (JR.asI (JV.int 333))
    JR.setField this "PARAM_NODE_19019" (JR.asI (JV.int 334))
    JR.setField this "PARAM_NODE_19022" (JR.asI (JV.int 335))
    JR.setField this "PARAM_NODE_19025" (JR.asI (JV.int 336))
    JR.setField this "NODE_19029" (JR.asI (JV.int 337))
    JR.setField this "NODE_19034" (JR.asI (JV.int 338))
    JR.setField this "NODE_19052" (JR.asI (JV.int 339))
    JR.setField this "PARAM_NODE_19060" (JR.asI (JV.int 340))
    JR.setField this "PARAM_NODE_19063" (JR.asI (JV.int 341))
    JR.setField this "PARAM_NODE_19066" (JR.asI (JV.int 342))
    JR.setField this "NODE_19072" (JR.asI (JV.int 343))
    JR.setField this "NODE_19077" (JR.asI (JV.int 344))
    JR.setField this "NODE_19095" (JR.asI (JV.int 345))
    JR.setField this "PARAM_NODE_19103" (JR.asI (JV.int 346))
    JR.setField this "PARAM_NODE_19106" (JR.asI (JV.int 347))
    JR.setField this "PARAM_NODE_19109" (JR.asI (JV.int 348))
    JR.setField this "NODE_19113" (JR.asI (JV.int 349))
    JR.setField this "PARAM_NODE_19121" (JR.asI (JV.int 350))
    JR.setField this "PARAM_NODE_19124" (JR.asI (JV.int 351))
    JR.setField this "PARAM_NODE_19127" (JR.asI (JV.int 352))
    JR.setField this "NODE_19136" (JR.asI (JV.int 353))
    JR.setField this "NODE_19166" (JR.asI (JV.int 354))
    JR.setField this "NODE_19171" (JR.asI (JV.int 355))
    JR.setField this "NODE_19190" (JR.asI (JV.int 356))
    JR.setField this "PARAM_NODE_19198" (JR.asI (JV.int 357))
    JR.setField this "PARAM_NODE_19201" (JR.asI (JV.int 358))
    JR.setField this "NODE_19206" (JR.asI (JV.int 359))
    JR.setField this "NODE_19236" (JR.asI (JV.int 360))
    JR.setField this "NODE_19241" (JR.asI (JV.int 361))
    JR.setField this "NODE_19259" (JR.asI (JV.int 362))
    JR.setField this "PARAM_NODE_19267" (JR.asI (JV.int 363))
    JR.setField this "PARAM_NODE_19270" (JR.asI (JV.int 364))
    JR.setField this "PARAM_NODE_19273" (JR.asI (JV.int 365))
    JR.setField this "NODE_19277" (JR.asI (JV.int 366))
    JR.setField this "PARAM_NODE_19285" (JR.asI (JV.int 367))
    JR.setField this "PARAM_NODE_19288" (JR.asI (JV.int 368))
    JR.setField this "PARAM_NODE_19291" (JR.asI (JV.int 369))
    JR.setField this "NODE_19296" (JR.asI (JV.int 370))
    JR.setField this "NODE_19301" (JR.asI (JV.int 371))
    JR.setField this "NODE_19319" (JR.asI (JV.int 372))
    JR.setField this "PARAM_NODE_19327" (JR.asI (JV.int 373))
    JR.setField this "PARAM_NODE_19330" (JR.asI (JV.int 374))
    JR.setField this "PARAM_NODE_19333" (JR.asI (JV.int 375))
    JR.setField this "NODE_19337" (JR.asI (JV.int 376))
    JR.setField this "PARAM_NODE_19345" (JR.asI (JV.int 377))
    JR.setField this "PARAM_NODE_19348" (JR.asI (JV.int 378))
    JR.setField this "PARAM_NODE_19351" (JR.asI (JV.int 379))
    JR.setField this "NODE_19356" (JR.asI (JV.int 380))
    JR.setField this "NODE_19361" (JR.asI (JV.int 381))
    JR.setField this "NODE_19379" (JR.asI (JV.int 382))
    JR.setField this "PARAM_NODE_19387" (JR.asI (JV.int 383))
    JR.setField this "PARAM_NODE_19390" (JR.asI (JV.int 384))
    JR.setField this "PARAM_NODE_19393" (JR.asI (JV.int 385))
    JR.setField this "NODE_19397" (JR.asI (JV.int 386))
    JR.setField this "PARAM_NODE_19405" (JR.asI (JV.int 387))
    JR.setField this "PARAM_NODE_19408" (JR.asI (JV.int 388))
    JR.setField this "PARAM_NODE_19411" (JR.asI (JV.int 389))
    JR.setField this "NODE_19416" (JR.asI (JV.int 390))
    JR.setField this "NODE_19421" (JR.asI (JV.int 391))
    JR.setField this "NODE_19439" (JR.asI (JV.int 392))
    JR.setField this "PARAM_NODE_</xsl:text><xsl:value-of select="$node19447"/><xsl:text>" (JR.asI (JV.int 393))
    JR.setField this "PARAM_NODE_19450" (JR.asI (JV.int 394))
    JR.setField this "PARAM_NODE_19453" (JR.asI (JV.int 395))
    JR.setField this "NODE_19457" (JR.asI (JV.int 396))
    JR.setField this "PARAM_NODE_19465" (JR.asI (JV.int 397))
    JR.setField this "PARAM_NODE_19468" (JR.asI (JV.int 398))
    JR.setField this "PARAM_NODE_19471" (JR.asI (JV.int 399))
    JR.setField this "NODE_19476" (JR.asI (JV.int 400))
    JR.setField this "NODE_19481" (JR.asI (JV.int 401))
    JR.setField this "NODE_19499" (JR.asI (JV.int 402))
    JR.setField this "PARAM_NODE_</xsl:text><xsl:value-of select="$node19507"/><xsl:text>" (JR.asI (JV.int 403))
    JR.setField this "PARAM_NODE_19510" (JR.asI (JV.int 404))
    JR.setField this "PARAM_NODE_19513" (JR.asI (JV.int 405))
    JR.setField this "NODE_19517" (JR.asI (JV.int 406))
    JR.setField this "PARAM_NODE_19525" (JR.asI (JV.int 407))
    JR.setField this "PARAM_NODE_19528" (JR.asI (JV.int 408))
    JR.setField this "PARAM_NODE_</xsl:text><xsl:value-of select="$node19531"/><xsl:text>" (JR.asI (JV.int 409))
    JR.setField this "NODE_</xsl:text><xsl:value-of select="$node19536"/><xsl:text>" (JR.asI (JV.int 410))
    JR.setField this "NODE_19559" (JR.asI (JV.int 411))
    JR.setField this "NODE_19564" (JR.asI (JV.int 412))
    JR.setField this "NODE_19578" (JR.asI (JV.int 413))
    JR.setField this "PARAM_NODE_19586" (JR.asI (JV.int 414))
    JR.setField this "PARAM_NODE_19588" (JR.asI (JV.int 415))
    JR.setField this "NODE_19592" (JR.asI (JV.int 416))
    JR.setField this "PARAM_NODE_19600" (JR.asI (JV.int 417))
    JR.setField this "PARAM_NODE_</xsl:text><xsl:value-of select="$node19603"/><xsl:text>" (JR.asI (JV.int 418))
    JR.setField this "NODE_19606" (JR.asI (JV.int 419))
    JR.setField this "PARAM_NODE_19614" (JR.asI (JV.int 420))
    JR.setField this "PARAM_NODE_19617" (JR.asI (JV.int 421))
    JR.setField this "NODE_19620" (JR.asI (JV.int 422))
    JR.setField this "PARAM_NODE_19628" (JR.asI (JV.int 423))
    JR.setField this "PARAM_NODE_19631" (JR.asI (JV.int 424))
    JR.setField this "NODE_19634" (JR.asI (JV.int 425))
    JR.setField this "PARAM_NODE_19642" (JR.asI (JV.int 426))
    JR.setField this "PARAM_NODE_19645" (JR.asI (JV.int 427))
    JR.setField this "PARAM_NODE_19648" (JR.asI (JV.int 428))
    JR.setField this "NODE_19652" (JR.asI (JV.int 429))
    JR.setField this "NODE_19657" (JR.asI (JV.int 430))
    JR.setField this "NODE_19676" (JR.asI (JV.int 431))
    JR.setField this "NODE_19681" (JR.asI (JV.int 432))
    JR.setField this "NODE_19699" (JR.asI (JV.int 433))
    JR.setField this "PARAM_NODE_19707" (JR.asI (JV.int 434))
    JR.setField this "PARAM_NODE_</xsl:text><xsl:value-of select="$node19710"/><xsl:text>" (JR.asI (JV.int 435))
    JR.setField this "PARAM_NODE_19713" (JR.asI (JV.int 436))
    JR.setField this "NODE_19719" (JR.asI (JV.int 437))
    JR.setField this "NODE_19724" (JR.asI (JV.int 438))
    JR.setField this "NODE_19743" (JR.asI (JV.int 439))
    JR.setField this "NODE_19748" (JR.asI (JV.int 440))
    JR.setField this "NODE_</xsl:text><xsl:value-of select="$node19766"/><xsl:text>" (JR.asI (JV.int 441))
    JR.setField this "PARAM_NODE_19774" (JR.asI (JV.int 442))
    JR.setField this "PARAM_NODE_19777" (JR.asI (JV.int 443))
    JR.setField this "PARAM_NODE_</xsl:text><xsl:value-of select="$node19780"/><xsl:text>" (JR.asI (JV.int 444))
    JR.setField this "NODE_19786" (JR.asI (JV.int 445))
    JR.setField this "NODE_19791" (JR.asI (JV.int 446))
    JR.setField this "NODE_19810" (JR.asI (JV.int 447))
    JR.setField this "NODE_19815" (JR.asI (JV.int 448))
    JR.setField this "NODE_19833" (JR.asI (JV.int 449))
    JR.setField this "PARAM_NODE_19841" (JR.asI (JV.int 450))
    JR.setField this "PARAM_NODE_19843" (JR.asI (JV.int 451))
    JR.setField this "PARAM_NODE_19846" (JR.asI (JV.int 452))
    JR.setField this "PARAM_NODE_19849" (JR.asI (JV.int 453))
    JR.setField this "PARAM_NODE_19852" (JR.asI (JV.int 454))
    JR.setField this "NODE_19855" (JR.asI (JV.int 455))
    JR.setField this "PARAM_NODE_19863" (JR.asI (JV.int 456))
    JR.setField this "PARAM_NODE_</xsl:text><xsl:value-of select="$node19865"/><xsl:text>" (JR.asI (JV.int 457))
    JR.setField this "PARAM_NODE_19868" (JR.asI (JV.int 458))
    JR.setField this "PARAM_NODE_19871" (JR.asI (JV.int 459))
    JR.setField this "PARAM_NODE_19874" (JR.asI (JV.int 460))
    JR.setField this "PARAM_NODE_19877" (JR.asI (JV.int 461))
    JR.setField this "NODE_19883" (JR.asI (JV.int 462))
    JR.setField this "NODE_19906" (JR.asI (JV.int 463))
    JR.setField this "NODE_19911" (JR.asI (JV.int 464))
    JR.setField this "NODE_19925" (JR.asI (JV.int 465))
    JR.setField this "NODE_19930" (JR.asI (JV.int 466))
    JR.setField this "NODE_19948" (JR.asI (JV.int 467))
    JR.setField this "PARAM_NODE_19956" (JR.asI (JV.int 468))
    JR.setField this "PARAM_NODE_19959" (JR.asI (JV.int 469))
    JR.setField this "PARAM_NODE_19962" (JR.asI (JV.int 470))
    JR.setField this "NODE_19968" (JR.asI (JV.int 471))
    JR.setField this "NODE_19973" (JR.asI (JV.int 472))
    JR.setField this "NODE_19987" (JR.asI (JV.int 473))
    JR.setField this "NODE_19992" (JR.asI (JV.int 474))
    JR.setField this "NODE_20010" (JR.asI (JV.int 475))
    JR.setField this "PARAM_NODE_20018" (JR.asI (JV.int 476))
    JR.setField this "PARAM_NODE_20021" (JR.asI (JV.int 477))
    JR.setField this "PARAM_NODE_20024" (JR.asI (JV.int 478))
    JR.setField this "NODE_20030" (JR.asI (JV.int 479))
    JR.setField this "NODE_20035" (JR.asI (JV.int 480))
    JR.setField this "NODE_20049" (JR.asI (JV.int 481))
    JR.setField this "NODE_20054" (JR.asI (JV.int 482))
    JR.setField this "NODE_20072" (JR.asI (JV.int 483))
    JR.setField this "PARAM_NODE_20080" (JR.asI (JV.int 484))
    JR.setField this "PARAM_NODE_20082" (JR.asI (JV.int 485))
    JR.setField this "PARAM_NODE_20085" (JR.asI (JV.int 486))
    JR.setField this "PARAM_NODE_20088" (JR.asI (JV.int 487))
    JR.setField this "PARAM_NODE_20091" (JR.asI (JV.int 488))
    JR.setField this "NODE_20094" (JR.asI (JV.int 489))
    JR.setField this "PARAM_NODE_20102" (JR.asI (JV.int 490))
    JR.setField this "PARAM_NODE_20104" (JR.asI (JV.int 491))
    JR.setField this "PARAM_NODE_20107" (JR.asI (JV.int 492))
    JR.setField this "PARAM_NODE_20110" (JR.asI (JV.int 493))
    JR.setField this "PARAM_NODE_</xsl:text><xsl:value-of select="$node20113"/><xsl:text>" (JR.asI (JV.int 494))
    JR.setField this "PARAM_NODE_20116" (JR.asI (JV.int 495))
</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>    JR.setField this "NODE_20121" (JR.asI (JV.int 496))
    JR.setField this "NODE_20144" (JR.asI (JV.int 497))
    JR.setField this "NODE_20149" (JR.asI (JV.int 498))
    JR.setField this "NODE_20168" (JR.asI (JV.int 499))
    JR.setField this "PARAM_NODE_20176" (JR.asI (JV.int 500))
    JR.setField this "PARAM_NODE_20179" (JR.asI (JV.int 501))
    JR.setField this "NODE_20182" (JR.asI (JV.int 502))
    JR.setField this "PARAM_NODE_20190" (JR.asI (JV.int 503))
    JR.setField this "PARAM_NODE_20193" (JR.asI (JV.int 504))
    JR.setField this "NODE_20196" (JR.asI (JV.int 505))
    JR.setField this "PARAM_NODE_20204" (JR.asI (JV.int 506))
    JR.setField this "PARAM_NODE_20207" (JR.asI (JV.int 507))
    JR.setField this "PARAM_NODE_20210" (JR.asI (JV.int 508))
    JR.setField this "NODE_</xsl:text><xsl:value-of select="$node20214"/><xsl:text>" (JR.asI (JV.int 509))
    JR.setField this "PARAM_NODE_20222" (JR.asI (JV.int 510))
    JR.setField this "PARAM_NODE_20225" (JR.asI (JV.int 511))
    JR.setField this "PARAM_NODE_20228" (JR.asI (JV.int 512))
    JR.setField this "NODE_20232" (JR.asI (JV.int 513))
    JR.setField this "PARAM_NODE_20240" (JR.asI (JV.int 514))
    JR.setField this "PARAM_NODE_20242" (JR.asI (JV.int 515))
    JR.setField this "PARAM_NODE_20245" (JR.asI (JV.int 516))
    JR.setField this "PARAM_NODE_20248" (JR.asI (JV.int 517))
    JR.setField this "PARAM_NODE_20251" (JR.asI (JV.int 518))
    JR.setField this "PARAM_NODE_20254" (JR.asI (JV.int 519))
    JR.setField this "NODE_20258" (JR.asI (JV.int 520))
    JR.setField this "NODE_20263" (JR.asI (JV.int 521))
    JR.setField this "NODE_20282" (JR.asI (JV.int 522))
    JR.setField this "PARAM_NODE_20290" (JR.asI (JV.int 523))
    JR.setField this "PARAM_NODE_20293" (JR.asI (JV.int 524))
    JR.setField this "NODE_20296" (JR.asI (JV.int 525))
    JR.setField this "PARAM_NODE_20304" (JR.asI (JV.int 526))
    JR.setField this "PARAM_NODE_20307" (JR.asI (JV.int 527))
    JR.setField this "NODE_</xsl:text><xsl:value-of select="$node20310"/><xsl:text>" (JR.asI (JV.int 528))
    JR.setField this "PARAM_NODE_20318" (JR.asI (JV.int 529))
    JR.setField this "PARAM_NODE_20321" (JR.asI (JV.int 530))
    JR.setField this "PARAM_NODE_20324" (JR.asI (JV.int 531))
    JR.setField this "NODE_20328" (JR.asI (JV.int 532))
    JR.setField this "PARAM_NODE_20336" (JR.asI (JV.int 533))
    JR.setField this "PARAM_NODE_20338" (JR.asI (JV.int 534))
    JR.setField this "PARAM_NODE_20341" (JR.asI (JV.int 535))
    JR.setField this "PARAM_NODE_20344" (JR.asI (JV.int 536))
    JR.setField this "PARAM_NODE_20347" (JR.asI (JV.int 537))
    JR.setField this "PARAM_NODE_20350" (JR.asI (JV.int 538))
    JR.setField this "NODE_20354" (JR.asI (JV.int 539))
    JR.setField this "NODE_20359" (JR.asI (JV.int 540))
    JR.setField this "NODE_20378" (JR.asI (JV.int 541))
    JR.setField this "PARAM_NODE_20386" (JR.asI (JV.int 542))
    JR.setField this "PARAM_NODE_20389" (JR.asI (JV.int 543))
    JR.setField this "NODE_20392" (JR.asI (JV.int 544))
    JR.setField this "PARAM_NODE_20400" (JR.asI (JV.int 545))
    JR.setField this "PARAM_NODE_</xsl:text><xsl:value-of select="$node20403"/><xsl:text>" (JR.asI (JV.int 546))
    JR.setField this "NODE_20406" (JR.asI (JV.int 547))
    JR.setField this "PARAM_NODE_20414" (JR.asI (JV.int 548))
    JR.setField this "PARAM_NODE_20416" (JR.asI (JV.int 549))
    JR.setField this "PARAM_NODE_20419" (JR.asI (JV.int 550))
    JR.setField this "PARAM_NODE_20422" (JR.asI (JV.int 551))
    JR.setField this "PARAM_NODE_20425" (JR.asI (JV.int 552))
    JR.setField this "PARAM_NODE_20428" (JR.asI (JV.int 553))
    JR.setField this "NODE_20432" (JR.asI (JV.int 554))
    JR.setField this "NODE_20437" (JR.asI (JV.int 555))
    JR.setField this "PARAM_NODE_20445" (JR.asI (JV.int 556))
    JR.setField this "PARAM_NODE_20448" (JR.asI (JV.int 557))
    JR.setField this "PARAM_NODE_20451" (JR.asI (JV.int 558))
    JR.setField this "NODE_20455" (JR.asI (JV.int 559))
    JR.setField this "NODE_20460" (JR.asI (JV.int 560))
    JR.setField this "NODE_20478" (JR.asI (JV.int 561))
    JR.setField this "PARAM_NODE_20486" (JR.asI (JV.int 562))
    JR.setField this "PARAM_NODE_20489" (JR.asI (JV.int 563))
    JR.setField this "NODE_20497" (JR.asI (JV.int 564))
    JR.setField this "NODE_20520" (JR.asI (JV.int 565))
    JR.setField this "NODE_20525" (JR.asI (JV.int 566))
    JR.setField this "PARAM_NODE_20533" (JR.asI (JV.int 567))
    JR.setField this "PARAM_NODE_20536" (JR.asI (JV.int 568))
    JR.setField this "PARAM_NODE_20539" (JR.asI (JV.int 569))
    JR.setField this "NODE_20543" (JR.asI (JV.int 570))
    JR.setField this "NODE_20548" (JR.asI (JV.int 571))
    JR.setField this "NODE_20566" (JR.asI (JV.int 572))
    JR.setField this "PARAM_NODE_20574" (JR.asI (JV.int 573))
    JR.setField this "PARAM_NODE_</xsl:text><xsl:value-of select="$node20577"/><xsl:text>" (JR.asI (JV.int 574))
    JR.setField this "NODE_20580" (JR.asI (JV.int 575))
    JR.setField this "PARAM_NODE_20588" (JR.asI (JV.int 576))
    JR.setField this "PARAM_NODE_20591" (JR.asI (JV.int 577))
    JR.setField this "PARAM_NODE_20594" (JR.asI (JV.int 578))
    JR.setField this "NODE_20603" (JR.asI (JV.int 579))
    JR.setField this "NODE_20608" (JR.asI (JV.int 580))
    JR.setField this "NODE_20627" (JR.asI (JV.int 581))
    JR.setField this "PARAM_NODE_20635" (JR.asI (JV.int 582))
    JR.setField this "PARAM_NODE_20638" (JR.asI (JV.int 583))
    JR.setField this "NODE_20641" (JR.asI (JV.int 584))
    JR.setField this "PARAM_NODE_20649" (JR.asI (JV.int 585))
    JR.setField this "PARAM_NODE_20652" (JR.asI (JV.int 586))
    JR.setField this "NODE_20655" (JR.asI (JV.int 587))
    JR.setField this "PARAM_NODE_20663" (JR.asI (JV.int 588))
    JR.setField this "PARAM_NODE_20666" (JR.asI (JV.int 589))
    JR.setField this "PARAM_NODE_20669" (JR.asI (JV.int 590))
    JR.setField this "NODE_20673" (JR.asI (JV.int 591))
    JR.setField this "PARAM_NODE_20681" (JR.asI (JV.int 592))
    JR.setField this "PARAM_NODE_</xsl:text><xsl:value-of select="$node20683"/><xsl:text>" (JR.asI (JV.int 593))
    JR.setField this "PARAM_NODE_20686" (JR.asI (JV.int 594))
    JR.setField this "PARAM_NODE_20689" (JR.asI (JV.int 595))
    JR.setField this "PARAM_NODE_20692" (JR.asI (JV.int 596))
    JR.setField this "PARAM_NODE_20695" (JR.asI (JV.int 597))
    JR.setField this "NODE_20699" (JR.asI (JV.int 598))
    JR.setField this "NODE_20722" (JR.asI (JV.int 599))
    JR.setField this "NODE_20727" (JR.asI (JV.int 600))
    JR.setField this "NODE_20744" (JR.asI (JV.int 601))
    JR.setField this "NODE_20749" (JR.asI (JV.int 602))
    JR.setField this "NODE_20767" (JR.asI (JV.int 603))
    JR.setField this "PARAM_NODE_20775" (JR.asI (JV.int 604))
    JR.setField this "PARAM_NODE_20777" (JR.asI (JV.int 605))
    JR.setField this "PARAM_NODE_20780" (JR.asI (JV.int 606))
    JR.setField this "PARAM_NODE_20783" (JR.asI (JV.int 607))
    JR.setField this "PARAM_NODE_20786" (JR.asI (JV.int 608))
    JR.setField this "NODE_20789" (JR.asI (JV.int 609))
    JR.setField this "PARAM_NODE_20797" (JR.asI (JV.int 610))
    JR.setField this "PARAM_NODE_20799" (JR.asI (JV.int 611))
    JR.setField this "NODE_20805" (JR.asI (JV.int 612))
    JR.setField this "NODE_20810" (JR.asI (JV.int 613))
    JR.setField this "PARAM_NODE_20818" (JR.asI (JV.int 614))
    JR.setField this "PARAM_NODE_20821" (JR.asI (JV.int 615))
    JR.setField this "PARAM_NODE_20824" (JR.asI (JV.int 616))
    JR.setField this "NODE_20828" (JR.asI (JV.int 617))
    JR.setField this "NODE_20833" (JR.asI (JV.int 618))
    JR.setField this "NODE_20847" (JR.asI (JV.int 619))
    JR.setField this "PARAM_NODE_20855" (JR.asI (JV.int 620))
    JR.setField this "PARAM_NODE_20857" (JR.asI (JV.int 621))
    JR.setField this "PARAM_NODE_20860" (JR.asI (JV.int 622))
    JR.setField this "PARAM_NODE_20863" (JR.asI (JV.int 623))
    JR.setField this "PARAM_NODE_20866" (JR.asI (JV.int 624))
    JR.setField this "PARAM_NODE_</xsl:text><xsl:value-of select="$node20869"/><xsl:text>" (JR.asI (JV.int 625))
    JR.setField this "NODE_20877" (JR.asI (JV.int 626))
    JR.setField this "NODE_20882" (JR.asI (JV.int 627))
    JR.setField this "NODE_20901" (JR.asI (JV.int 628))
    JR.setField this "PARAM_NODE_20909" (JR.asI (JV.int 629))
    JR.setField this "PARAM_NODE_20912" (JR.asI (JV.int 630))
    JR.setField this "NODE_20915" (JR.asI (JV.int 631))
    JR.setField this "PARAM_NODE_20923" (JR.asI (JV.int 632))
    JR.setField this "PARAM_NODE_20926" (JR.asI (JV.int 633))
    JR.setField this "NODE_20929" (JR.asI (JV.int 634))
    JR.setField this "PARAM_NODE_20937" (JR.asI (JV.int 635))
    JR.setField this "PARAM_NODE_20940" (JR.asI (JV.int 636))
    JR.setField this "PARAM_NODE_20943" (JR.asI (JV.int 637))
    JR.setField this "NODE_20947" (JR.asI (JV.int 638))
    JR.setField this "PARAM_NODE_</xsl:text><xsl:value-of select="$node20955"/><xsl:text>" (JR.asI (JV.int 639))
    JR.setField this "PARAM_NODE_20958" (JR.asI (JV.int 640))
    JR.setField this "PARAM_NODE_20961" (JR.asI (JV.int 641))
    JR.setField this "NODE_20965" (JR.asI (JV.int 642))
    JR.setField this "PARAM_NODE_20973" (JR.asI (JV.int 643))
    JR.setField this "PARAM_NODE_20975" (JR.asI (JV.int 644))
    JR.setField this "PARAM_NODE_20978" (JR.asI (JV.int 645))
    JR.setField this "PARAM_NODE_20981" (JR.asI (JV.int 646))
    JR.setField this "PARAM_NODE_20984" (JR.asI (JV.int 647))
    JR.setField this "PARAM_NODE_20987" (JR.asI (JV.int 648))
    JR.setField this "NODE_20991" (JR.asI (JV.int 649))
    JR.setField this "NODE_21014" (JR.asI (JV.int 650))
    JR.setField this "NODE_21019" (JR.asI (JV.int 651))
    JR.setField this "NODE_21037" (JR.asI (JV.int 652))
    JR.setField this "PARAM_NODE_21045" (JR.asI (JV.int 653))
    JR.setField this "PARAM_NODE_21047" (JR.asI (JV.int 654))
    JR.setField this "PARAM_NODE_21050" (JR.asI (JV.int 655))
    JR.setField this "NODE_</xsl:text><xsl:value-of select="$node21053"/><xsl:text>" (JR.asI (JV.int 656))
    JR.setField this "PARAM_NODE_21061" (JR.asI (JV.int 657))
    JR.setField this "PARAM_NODE_21064" (JR.asI (JV.int 658))
    JR.setField this "PARAM_NODE_21067" (JR.asI (JV.int 659))
    JR.setField this "NODE_21072" (JR.asI (JV.int 660))
    JR.setField this "NODE_21095" (JR.asI (JV.int 661))
    JR.setField this "NODE_21100" (JR.asI (JV.int 662))
    JR.setField this "PARAM_NODE_21108" (JR.asI (JV.int 663))
    JR.setField this "PARAM_NODE_21111" (JR.asI (JV.int 664))
    JR.setField this "PARAM_NODE_21114" (JR.asI (JV.int 665))
    JR.setField this "NODE_</xsl:text><xsl:value-of select="$node21119"/><xsl:text>" (JR.asI (JV.int 666))
    JR.setField this "NODE_21142" (JR.asI (JV.int 667))
    JR.setField this "NODE_21172" (JR.asI (JV.int 668))
    JR.setField this "NODE_21177" (JR.asI (JV.int 669))
    JR.setField this "NODE_21179" (JR.asI (JV.int 670))
    JR.setField this "NODE_21198" (JR.asI (JV.int 671))
    JR.setField this "NODE_21224" (JR.asI (JV.int 672))
</xsl:text>
</xsl:template>

<xsl:template name="fragment4">
<xsl:text>    JR.setField this "PARAM_NODE_21232" (JR.asI (JV.int 673))
    JR.setField this "PARAM_NODE_21234" (JR.asI (JV.int 674))
    JR.setField this "PARAM_NODE_21237" (JR.asI (JV.int 675))
    JR.setField this "NODE_21241" (JR.asI (JV.int 676))
    JR.setField this "NODE_21267" (JR.asI (JV.int 677))
    JR.setField this "NODE_21272" (JR.asI (JV.int 678))
    JR.setField this "PARAM_NODE_21280" (JR.asI (JV.int 679))
    JR.setField this "PARAM_NODE_21283" (JR.asI (JV.int 680))
    JR.setField this "PARAM_NODE_21286" (JR.asI (JV.int 681))
    JR.setField this "NODE_21290" (JR.asI (JV.int 682))
    JR.setField this "PARAM_NODE_21298" (JR.asI (JV.int 683))
    JR.setField this "PARAM_NODE_21301" (JR.asI (JV.int 684))
    JR.setField this "PARAM_NODE_21304" (JR.asI (JV.int 685))
    JR.setField this "NODE_22250" (JR.asI (JV.int 686))
    JR.setField this "NODE_22255" (JR.asI (JV.int 687))
    JR.setField this "NODE_22266" (JR.asI (JV.int 688))
    JR.setField this "PARAM_NODE_22274" (JR.asI (JV.int 689))
    JR.setField this "PARAM_NODE_22277" (JR.asI (JV.int 690))
    JR.setField this "PARAM_NODE_22280" (JR.asI (JV.int 691))
    JR.setField this "NODE_22284" (JR.asI (JV.int 692))
    JR.setField this "PARAM_NODE_22292" (JR.asI (JV.int 693))
    JR.setField this "PARAM_NODE_22295" (JR.asI (JV.int 694))
    JR.setField this "PARAM_NODE_22298" (JR.asI (JV.int 695))
    JR.setField this "NODE_22302" (JR.asI (JV.int 696))
    JR.setField this "PARAM_NODE_22310" (JR.asI (JV.int 697))
    JR.setField this "PARAM_NODE_22313" (JR.asI (JV.int 698))
    JR.setField this "PARAM_NODE_22316" (JR.asI (JV.int 699))
    JR.setField this "NODE_22320" (JR.asI (JV.int 700))
    JR.setField this "PARAM_NODE_22328" (JR.asI (JV.int 701))
    JR.setField this "PARAM_NODE_22331" (JR.asI (JV.int 702))
    JR.setField this "PARAM_NODE_22334" (JR.asI (JV.int 703))
    JR.setField this "NODE_22338" (JR.asI (JV.int 704))
    JR.setField this "PARAM_NODE_22346" (JR.asI (JV.int 705))
    JR.setField this "PARAM_NODE_22349" (JR.asI (JV.int 706))
    JR.setField this "PARAM_NODE_22352" (JR.asI (JV.int 707))
    JR.setField this "NODE_22357" (JR.asI (JV.int 708))
    JR.setField this "NODE_22387" (JR.asI (JV.int 709))
    JR.setField this "NODE_22392" (JR.asI (JV.int 710))
    JR.setField this "NODE_22406" (JR.asI (JV.int 711))
    JR.setField this "PARAM_NODE_22414" (JR.asI (JV.int 712))
    JR.setField this "PARAM_NODE_22416" (JR.asI (JV.int 713))
    JR.setField this "PARAM_NODE_22419" (JR.asI (JV.int 714))
    JR.setField this "NODE_22424" (JR.asI (JV.int 715))
    JR.setField this "NODE_22429" (JR.asI (JV.int 716))
    JR.setField this "NODE_22440" (JR.asI (JV.int 717))
    JR.setField this "PARAM_NODE_22448" (JR.asI (JV.int 718))
    JR.setField this "PARAM_NODE_22450" (JR.asI (JV.int 719))
    JR.setField this "PARAM_NODE_22453" (JR.asI (JV.int 720))
    JR.setField this "MAX_NODES" (JR.asI (JV.int 721))
    JR.setField this "nodeArray" (&lt;- JR.newArray "L" 1 #[(&lt;- JR.getField this "MAX_NODES")])
    JR.setField this "channelSoundArray" (&lt;- JR.newArray "L" 1 #[(JV.int 16)])
    JR.setField this "SPRITE" (JV.str "Sprite")
    JR.setField this "TEXTOBJECT__TEXT" (JV.str "TextObject::Text")
    JR.setField this "eventListenerInterfaceLastPoint" (&lt;- JR.getStatic "GDMotionGestureEventListener" "NULL_GD_MOTION_GESTURE_EVENT_LISTENER")
    JR.setField this "scoreLong" (JR.asJ (JV.long 0))
    JR.setField this "difficultyNominator" (JR.asI (JV.int 1000))
    JR.setField this "defaultDenominator" (JR.asI (JV.int 1000))
    JR.setField this "controlsTimeoutTime" (JR.asJ (JR.toJ (JV.int (-1))))
    JR.setField this "player_hold_num0_key" (&lt;- JR.getField (&lt;- JR.getField this "stringUtil") "EMPTY_STRING")
    JR.setField this "player_turnright_key" (&lt;- JR.getField (&lt;- JR.getField this "stringUtil") "EMPTY_STRING")
    JR.setField this "player_turnleft_key" (&lt;- JR.getField (&lt;- JR.getField this "stringUtil") "EMPTY_STRING")
    JR.setField this "tempGameLayerArray" (&lt;- JR.newArray "L" 1 #[(JV.int 51)])
    JR.setField this "creationIndex" (&lt;- JR.newArray "I" 1 #[(JV.int 26)])
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "GDGameGlobals" "instance" (&lt;- JR.new "GDGameGlobals" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (&lt;- JR.getStatic "GDGameGlobals" "instance")


def m_layerManagerEventListenerRemove_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layerInterface : JV := (JR.arg jargs 0)
    pure JV.null


def m_reset_0 (this : JV) (jargs : Array JV) : JM JV := do
    pure JV.null


def m_VariableString_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_string : JV := (JR.arg jargs 0)
    return l_string


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "GDGlobals" this #[]
    let _ &lt;- jfields this
    let _ := (&lt;- JR.call (&lt;- JR.getField this "logUtil") "putF_3" #[(&lt;- JR.getField (&lt;- JR.getInherited this "GDGameGlobals" "commonStrings") "START"), this, (&lt;- JR.getField (&lt;- JR.getInherited this "GDGameGlobals" "commonStrings") "CONSTRUCTOR")])
    let mut l_size : JV := (JR.asI (&lt;- JR.alen (&lt;- JR.getField this "channelSoundArray")))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (&lt;- JR.lt l_index l_size)) then break
            JR.aset (&lt;- JR.getField this "channelSoundArray") l_index (&lt;- JR.new "BasicArrayListD" #[])
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    let mut l_layerManagerEventHandler : JV := (&lt;- JR.callStatic "LayerManagerEventHandler" "getInstance_0" #[])
    pure ()
    JR.setField this "layerManagerEventListener" (&lt;- JR.newWith "GDGameGlobals_GlobalsLayerManagerEventListener" this #[] #[this])
    let _ := (&lt;- JR.call l_layerManagerEventHandler "addListener_1" #[(&lt;- JR.getField this "layerManagerEventListener")])
    let _ := (&lt;- JR.call (&lt;- JR.getField this "logUtil") "putF_3" #[(&lt;- JR.getField (&lt;- JR.getInherited this "GDGameGlobals" "commonStrings") "END"), this, (&lt;- JR.getField (&lt;- JR.getInherited this "GDGameGlobals" "commonStrings") "CONSTRUCTOR")])
    pure this

initialize JR.registerClass {
    name := "GDGameGlobals",
    javaName := "org.allbinary.game.canvas.GDGameGlobals",
    super := "GDGlobals",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("stringUtil", JV.null), ("basicColorUtil", JV.null), ("smallBasicColorCacheFactory", JV.null), ("gameLayerStrings", JV.null), ("highScoresHelper", JV.null), ("NODE_106", (JV.int 0)), ("NODE_7074", (JV.int 0)), ("NODE_</xsl:text><xsl:value-of select="$node17091"/><xsl:text>", (JV.int 0)), ("NODE_</xsl:text><xsl:value-of select="$node17114"/><xsl:text>", (JV.int 0)), ("NODE_</xsl:text><xsl:value-of select="$node17119"/><xsl:text>", (JV.int 0)), ("NODE_</xsl:text><xsl:value-of select="$node17130"/><xsl:text>", (JV.int 0)), ("PARAM_NODE_17138", (JV.int 0)), ("PARAM_NODE_17140", (JV.int 0)), ("NODE_</xsl:text><xsl:value-of select="$node17144"/><xsl:text>", (JV.int 0)), ("PARAM_NODE_17152", (JV.int 0)), ("PARAM_NODE_17154", (JV.int 0)), ("NODE_</xsl:text><xsl:value-of select="$node17158"/><xsl:text>", (JV.int 0)), ("PARAM_NODE_17166", (JV.int 0)), ("PARAM_NODE_17169", (JV.int 0)), ("PARAM_NODE_17172", (JV.int 0)), ("NODE_</xsl:text><xsl:value-of select="$node17176"/><xsl:text>", (JV.int 0)), ("PARAM_NODE_17184", (JV.int 0)), ("PARAM_NODE_17187", (JV.int 0)), ("PARAM_NODE_17190", (JV.int 0)), ("NODE_</xsl:text><xsl:value-of select="$node17194"/><xsl:text>", (JV.int 0)), ("PARAM_NODE_17202", (JV.int 0)), ("PARAM_NODE_17205", (JV.int 0)), ("PARAM_NODE_17208", (JV.int 0)), ("NODE_</xsl:text><xsl:value-of select="$node17212"/><xsl:text>", (JV.int 0)), ("PARAM_NODE_17220", (JV.int 0)), ("PARAM_NODE_17223", (JV.int 0)), ("PARAM_NODE_17226", (JV.int 0)), ("NODE_</xsl:text><xsl:value-of select="$node17230"/><xsl:text>", (JV.int 0)), ("PARAM_NODE_17238", (JV.int 0)), ("PARAM_NODE_17241", (JV.int 0)), ("PARAM_NODE_17244", (JV.int 0)), ("NODE_</xsl:text><xsl:value-of select="$node17248"/><xsl:text>", (JV.int 0)), ("PARAM_NODE_17256", (JV.int 0)), ("PARAM_NODE_17259", (JV.int 0)), ("PARAM_NODE_17262", (JV.int 0)), ("NODE_</xsl:text><xsl:value-of select="$node17266"/><xsl:text>", (JV.int 0)), ("PARAM_NODE_17274", (JV.int 0)), ("PARAM_NODE_17277", (JV.int 0)), ("PARAM_NODE_17280", (JV.int 0)), ("NODE_</xsl:text><xsl:value-of select="$node17284"/><xsl:text>", (JV.int 0)), ("PARAM_NODE_17292", (JV.int 0)), ("PARAM_NODE_17295", (JV.int 0)), ("PARAM_NODE_17298", (JV.int 0)), ("NODE_</xsl:text><xsl:value-of select="$node17302"/><xsl:text>", (JV.int 0)), ("PARAM_NODE_17310", (JV.int 0)), ("PARAM_NODE_17313", (JV.int 0)), ("PARAM_NODE_17316", (JV.int 0)), ("NODE_</xsl:text><xsl:value-of select="$node17320"/><xsl:text>", (JV.int 0)), ("PARAM_NODE_17328", (JV.int 0)), ("PARAM_NODE_17331", (JV.int 0)), ("PARAM_NODE_17334", (JV.int 0)), ("NODE_</xsl:text><xsl:value-of select="$node17338"/><xsl:text>", (JV.int 0)), ("PARAM_NODE_17346", (JV.int 0)), ("PARAM_NODE_17349", (JV.int 0)), ("PARAM_NODE_17352", (JV.int 0)), ("NODE_</xsl:text><xsl:value-of select="$node17356"/><xsl:text>", (JV.int 0)), ("NODE_</xsl:text><xsl:value-of select="$node17386"/><xsl:text>", (JV.int 0)), ("NODE_</xsl:text><xsl:value-of select="$node17416"/><xsl:text>", (JV.int 0)), ("NODE_</xsl:text><xsl:value-of select="$node17421"/><xsl:text>", (JV.int 0)), ("PARAM_NODE_17429", (JV.int 0)), ("PARAM_NODE_17432", (JV.int 0)), ("PARAM_NODE_17435", (JV.int 0)), ("NODE_</xsl:text><xsl:value-of select="$node17439"/><xsl:text>", (JV.int 0)), ("PARAM_NODE_17447", (JV.int 0)), ("PARAM_NODE_17450", (JV.int 0)), ("PARAM_NODE_17453", (JV.int 0)), ("NODE_</xsl:text><xsl:value-of select="$node17461"/><xsl:text>", (JV.int 0)), ("NODE_</xsl:text><xsl:value-of select="$node17466"/><xsl:text>", (JV.int 0)), ("PARAM_NODE_17474", (JV.int 0)), ("PARAM_NODE_17477", (JV.int 0)), ("PARAM_NODE_17480", (JV.int 0)), ("NODE_</xsl:text><xsl:value-of select="$node17484"/><xsl:text>", (JV.int 0)), ("PARAM_NODE_17492", (JV.int 0)), ("PARAM_NODE_17495", (JV.int 0)), ("PARAM_NODE_17498", (JV.int 0)), ("NODE_</xsl:text><xsl:value-of select="$node17506"/><xsl:text>", (JV.int 0)), ("NODE_</xsl:text><xsl:value-of select="$node17511"/><xsl:text>", (JV.int 0)), ("PARAM_NODE_17519", (JV.int 0)), ("PARAM_NODE_17522", (JV.int 0)), ("PARAM_NODE_17525", (JV.int 0)), ("NODE_</xsl:text><xsl:value-of select="$node17529"/><xsl:text>", (JV.int 0)), ("PARAM_NODE_17537", (JV.int 0)), ("PARAM_NODE_17540", (JV.int 0)), ("PARAM_NODE_17543", (JV.int 0)), ("NODE_</xsl:text><xsl:value-of select="$node17551"/><xsl:text>", (JV.int 0)), ("NODE_</xsl:text><xsl:value-of select="$node17556"/><xsl:text>", (JV.int 0)), ("PARAM_NODE_17564", (JV.int 0)), ("PARAM_NODE_17567", (JV.int 0)), ("PARAM_NODE_17570", (JV.int 0)), ("NODE_</xsl:text><xsl:value-of select="$node17574"/><xsl:text>", (JV.int 0)), ("PARAM_NODE_17582", (JV.int 0)), ("PARAM_NODE_17585", (JV.int 0)), ("PARAM_NODE_17588", (JV.int 0)), ("NODE_</xsl:text><xsl:value-of select="$node17596"/><xsl:text>", (JV.int 0)), ("NODE_</xsl:text><xsl:value-of select="$node17626"/><xsl:text>", (JV.int 0)), ("NODE_17634", (JV.int 0)), ("PARAM_NODE_17642", (JV.int 0)), ("PARAM_NODE_17644", (JV.int 0)), ("PARAM_NODE_17647", (JV.int 0)), ("PARAM_NODE_17650", (JV.int 0)), ("PARAM_NODE_17653", (JV.int 0)), ("NODE_17658", (JV.int 0)), ("NODE_17688", (JV.int 0)), ("NODE_17699", (JV.int 0)), ("PARAM_NODE_17707", (JV.int 0)), ("PARAM_NODE_17709", (JV.int 0)), ("PARAM_NODE_17712", (JV.int 0)), ("PARAM_NODE_17715", (JV.int 0)), ("PARAM_NODE_17718", (JV.int 0)), ("NODE_17722", (JV.int 0)), ("NODE_17727", (JV.int 0)), ("PARAM_NODE_17735", (JV.int 0)), ("PARAM_NODE_17738", (JV.int 0)), ("PARAM_NODE_17741", (JV.int 0)), ("PARAM_NODE_17744", (JV.int 0)), ("NODE_17748", (JV.int 0)), ("PARAM_NODE_17756", (JV.int 0)), ("PARAM_NODE_17759", (JV.int 0)), ("PARAM_NODE_17762", (JV.int 0)), ("PARAM_NODE_</xsl:text><xsl:value-of select="$node17765"/><xsl:text>", (JV.int 0)), ("NODE_17773", (JV.int 0)), ("NODE_17778", (JV.int 0)), ("PARAM_NODE_17786", (JV.int 0)), ("PARAM_NODE_17789", (JV.int 0)), ("PARAM_NODE_17792", (JV.int 0)), ("NODE_17801", (JV.int 0)), ("NODE_17831", (JV.int 0)), ("NODE_</xsl:text><xsl:value-of select="$node17836"/><xsl:text>", (JV.int 0)), ("PARAM_NODE_17844", (JV.int 0)), ("PARAM_NODE_17846", (JV.int 0)), ("PARAM_NODE_17849", (JV.int 0)), ("PARAM_NODE_17852", (JV.int 0)), ("PARAM_NODE_17855", (JV.int 0)), ("NODE_17859", (JV.int 0)), ("NODE_17864", (JV.int 0)), ("PARAM_NODE_17872", (JV.int 0)), ("PARAM_NODE_17875", (JV.int 0)), ("PARAM_NODE_17878", (JV.int 0)), ("PARAM_NODE_17881", (JV.int 0)), ("NODE_17885", (JV.int 0)), ("PARAM_NODE_17893", (JV.int 0)), ("PARAM_NODE_17896", (JV.int 0)), ("PARAM_NODE_17899", (JV.int 0)), ("PARAM_NODE_17902", (JV.int 0)), ("NODE_17910", (JV.int 0)), ("NODE_17915", (JV.int 0)), ("PARAM_NODE_17923", (JV.int 0)), ("PARAM_NODE_17926", (JV.int 0)), ("PARAM_NODE_17929", (JV.int 0)), ("NODE_17933", (JV.int 0)), ("PARAM_NODE_17941", (JV.int 0)), ("PARAM_NODE_17944", (JV.int 0)), ("PARAM_NODE_17947", (JV.int 0)), ("NODE_17956", (JV.int 0)), ("NODE_17961", (JV.int 0)), ("NODE_17979", (JV.int 0)), ("NODE_17981", (JV.int 0)), ("NODE_</xsl:text><xsl:value-of select="$node18005"/><xsl:text>", (JV.int 0)), ("PARAM_NODE_18013", (JV.int 0)), ("PARAM_NODE_18015", (JV.int 0)), ("PARAM_NODE_18018", (JV.int 0)), ("PARAM_NODE_18021", (JV.int 0)), ("PARAM_NODE_18024", (JV.int 0)), ("NODE_18027", (JV.int 0)), ("PARAM_NODE_18035", (JV.int 0)), ("PARAM_NODE_18038", (JV.int 0)), ("PARAM_NODE_18041", (JV.int 0)), ("NODE_18045", (JV.int 0)), ("PARAM_NODE_18053", (JV.int 0)), ("PARAM_NODE_18055", (JV.int 0)), ("PARAM_NODE_18058", (JV.int 0)), ("PARAM_NODE_18061", (JV.int 0)), ("PARAM_NODE_18064", (JV.int 0)), ("NODE_18067", (JV.int 0)), ("PARAM_NODE_18075", (JV.int 0)), ("PARAM_NODE_18078", (JV.int 0)), ("PARAM_NODE_18081", (JV.int 0)), ("NODE_18085", (JV.int 0)), ("PARAM_NODE_18093", (JV.int 0)), ("PARAM_NODE_18095", (JV.int 0)), ("PARAM_NODE_18098", (JV.int 0)), ("PARAM_NODE_</xsl:text><xsl:value-of select="$node18101"/><xsl:text>", (JV.int 0)), ("PARAM_NODE_18104", (JV.int 0)), ("NODE_18107", (JV.int 0)), ("PARAM_NODE_18115", (JV.int 0)), ("PARAM_NODE_18118", (JV.int 0)), ("PARAM_NODE_18121", (JV.int 0)), ("NODE_18127", (JV.int 0)), ("NODE_18132", (JV.int 0)), ("PARAM_NODE_18140", (JV.int 0)), ("PARAM_NODE_18143", (JV.int 0)), ("PARAM_NODE_18146", (JV.int 0)), ("NODE_18150", (JV.int 0)), ("PARAM_NODE_18158", (JV.int 0)), ("PARAM_NODE_</xsl:text><xsl:value-of select="$node18161"/><xsl:text>", (JV.int 0)), ("PARAM_NODE_18164", (JV.int 0)), ("NODE_18168", (JV.int 0)), ("PARAM_NODE_18176", (JV.int 0)), ("PARAM_NODE_</xsl:text><xsl:value-of select="$node18179"/><xsl:text>", (JV.int 0)), ("PARAM_NODE_18182", (JV.int 0)), ("NODE_18188", (JV.int 0)), ("NODE_18211", (JV.int 0)), ("NODE_18241", (JV.int 0)), ("NODE_18246", (JV.int 0)), ("NODE_18264", (JV.int 0)), ("PARAM_NODE_18272", (JV.int 0)), ("PARAM_NODE_</xsl:text><xsl:value-of select="$node18275"/><xsl:text>", (JV.int 0)), ("PARAM_NODE_18278", (JV.int 0)), ("NODE_18282", (JV.int 0)), ("PARAM_NODE_18290", (JV.int 0)), ("PARAM_NODE_</xsl:text><xsl:value-of select="$node18293"/><xsl:text>", (JV.int 0)), ("PARAM_NODE_18296", (JV.int 0)), ("NODE_18301", (JV.int 0)), ("NODE_18306", (JV.int 0)), ("NODE_18324", (JV.int 0)), ("PARAM_NODE_18332", (JV.int 0)), ("PARAM_NODE_18334", (JV.int 0)), ("NODE_18338", (JV.int 0)), ("PARAM_NODE_18346", (JV.int 0)), ("NODE_18350", (JV.int 0)), ("PARAM_NODE_18358", (JV.int 0)), ("NODE_18362", (JV.int 0)), ("PARAM_NODE_18370", (JV.int 0)), ("NODE_18375", (JV.int 0)), ("NODE_18380", (JV.int 0)), ("NODE_18397", (JV.int 0)), ("NODE_18402", (JV.int 0)), ("PARAM_NODE_18410", (JV.int 0)), ("PARAM_NODE_18413", (JV.int 0)), ("PARAM_NODE_18416", (JV.int 0)), ("NODE_18420", (JV.int 0)), ("PARAM_NODE_18428", (JV.int 0)), ("PARAM_NODE_18431", (JV.int 0)), ("PARAM_NODE_18434", (JV.int 0)), ("NODE_18438", (JV.int 0)), ("PARAM_NODE_18446", (JV.int 0)), ("PARAM_NODE_18449", (JV.int 0)), ("PARAM_NODE_18452", (JV.int 0)), ("NODE_18456", (JV.int 0)), ("NODE_18461", (JV.int 0)), ("NODE_18463", (JV.int 0)), ("NODE_18481", (JV.int 0)), ("NODE_18506", (JV.int 0)), ("PARAM_NODE_18514", (JV.int 0)), ("PARAM_NODE_18516", (JV.int 0)), ("PARAM_NODE_18519", (JV.int 0)), ("PARAM_NODE_18522", (JV.int 0)), ("PARAM_NODE_18525", (JV.int 0)), ("NODE_18528", (JV.int 0)), ("PARAM_NODE_18536", (JV.int 0)), ("PARAM_NODE_18539", (JV.int 0)), ("PARAM_NODE_18542", (JV.int 0)), ("NODE_18551", (JV.int 0)), ("NODE_</xsl:text><xsl:value-of select="$node18556"/><xsl:text>", (JV.int 0)), ("PARAM_NODE_18564", (JV.int 0)), ("PARAM_NODE_18567", (JV.int 0)), ("PARAM_NODE_18570", (JV.int 0)), ("NODE_18574", (JV.int 0)), ("PARAM_NODE_18582", (JV.int 0)), ("PARAM_NODE_18585", (JV.int 0)), ("PARAM_NODE_18588", (JV.int 0)), ("NODE_18592", (JV.int 0)), ("PARAM_NODE_18600", (JV.int 0)), ("PARAM_NODE_18603", (JV.int 0)), ("PARAM_NODE_18606", (JV.int 0)), ("NODE_18610", (JV.int 0)), ("NODE_18615", (JV.int 0)), ("NODE_18617", (JV.int 0)), ("NODE_18635", (JV.int 0)), ("NODE_18660", (JV.int 0)), ("PARAM_NODE_18668", (JV.int 0)), ("PARAM_NODE_18670", (JV.int 0)), ("PARAM_NODE_18673", (JV.int 0)), ("PARAM_NODE_18676", (JV.int 0)), ("PARAM_NODE_18679", (JV.int 0)), ("NODE_18682", (JV.int 0)), ("PARAM_NODE_18690", (JV.int 0)), ("PARAM_NODE_18693", (JV.int 0)), ("PARAM_NODE_18696", (JV.int 0)), ("NODE_18701", (JV.int 0)), ("NODE_18711", (JV.int 0)), ("NODE_18716", (JV.int 0)), ("PARAM_NODE_18724", (JV.int 0)), ("PARAM_NODE_18727", (JV.int 0)), ("PARAM_NODE_18730", (JV.int 0)), ("NODE_18734", (JV.int 0)), ("PARAM_NODE_18742", (JV.int 0)), ("PARAM_NODE_</xsl:text><xsl:value-of select="$node18745"/><xsl:text>", (JV.int 0)), ("PARAM_NODE_18748", (JV.int 0)), ("NODE_18752", (JV.int 0)), ("PARAM_NODE_18760", (JV.int 0)), ("PARAM_NODE_18763", (JV.int 0)), ("PARAM_NODE_18766", (JV.int 0)), ("NODE_18770", (JV.int 0)), ("NODE_18775", (JV.int 0)), ("NODE_18777", (JV.int 0)), ("NODE_18795", (JV.int 0)), ("NODE_</xsl:text><xsl:value-of select="$node18820"/><xsl:text>", (JV.int 0)), ("PARAM_NODE_18828", (JV.int 0)), ("PARAM_NODE_</xsl:text><xsl:value-of select="$node18830"/><xsl:text>", (JV.int 0)), ("PARAM_NODE_18833", (JV.int 0)), ("PARAM_NODE_18836", (JV.int 0)), ("PARAM_NODE_18839", (JV.int 0)), ("NODE_18842", (JV.int 0)), ("PARAM_NODE_18850", (JV.int 0)), ("PARAM_NODE_18853", (JV.int 0)), ("PARAM_NODE_18856", (JV.int 0)), ("NODE_18860", (JV.int 0)), ("PARAM_NODE_18868", (JV.int 0)), ("PARAM_NODE_18870", (JV.int 0)), ("PARAM_NODE_18873", (JV.int 0)), ("PARAM_NODE_18876", (JV.int 0)), ("PARAM_NODE_18879", (JV.int 0)), ("PARAM_NODE_18882", (JV.int 0)), ("NODE_18890", (JV.int 0)), ("NODE_18895", (JV.int 0)), ("PARAM_NODE_18903", (JV.int 0)), ("PARAM_NODE_18905", (JV.int 0)), ("NODE_18909", (JV.int 0)), ("PARAM_NODE_18917", (JV.int 0)), ("PARAM_NODE_18919", (JV.int 0)), ("PARAM_NODE_18922", (JV.int 0)), ("PARAM_NODE_18925", (JV.int 0)), ("PARAM_NODE_18928", (JV.int 0)), ("PARAM_NODE_18931", (JV.int 0)), ("NODE_18935", (JV.int 0)), ("NODE_18965", (JV.int 0)), ("NODE_18970", (JV.int 0)), ("NODE_18975", (JV.int 0)), ("NODE_18993", (JV.int 0)), ("PARAM_NODE_19001", (JV.int 0)), ("PARAM_NODE_19004", (JV.int 0)), ("PARAM_NODE_19007", (JV.int 0)), ("NODE_19011", (JV.int 0)), ("PARAM_NODE_19019", (JV.int 0)), ("PARAM_NODE_19022", (JV.int 0)), ("PARAM_NODE_19025", (JV.int 0)), ("NODE_19029", (JV.int 0)), ("NODE_19034", (JV.int 0)), ("NODE_19052", (JV.int 0)), ("PARAM_NODE_19060", (JV.int 0)), ("PARAM_NODE_19063", (JV.int 0)), ("PARAM_NODE_19066", (JV.int 0)), ("NODE_19072", (JV.int 0)), ("NODE_19077", (JV.int 0)), ("NODE_19095", (JV.int 0)), ("PARAM_NODE_19103", (JV.int 0)), ("PARAM_NODE_19106", (JV.int 0)), ("PARAM_NODE_19109", (JV.int 0)), ("NODE_19113", (JV.int 0)), ("PARAM_NODE_19121", (JV.int 0)), ("PARAM_NODE_19124", (JV.int 0)), ("PARAM_NODE_19127", (JV.int 0)), ("NODE_19136", (JV.int 0)), ("NODE_19166", (JV.int 0)), ("NODE_19171", (JV.int 0)), ("NODE_19190", (JV.int 0)), ("PARAM_NODE_19198", (JV.int 0)), ("PARAM_NODE_19201", (JV.int 0)), ("NODE_19206", (JV.int 0)), ("NODE_19236", (JV.int 0)), ("NODE_19241", (JV.int 0)), ("NODE_19259", (JV.int 0)), ("PARAM_NODE_19267", (JV.int 0)), ("PARAM_NODE_19270", (JV.int 0)), ("PARAM_NODE_19273", (JV.int 0)), ("NODE_19277", (JV.int 0)), ("PARAM_NODE_19285", (JV.int 0)), ("PARAM_NODE_19288", (JV.int 0)), ("PARAM_NODE_19291", (JV.int 0)), ("NODE_19296", (JV.int 0)), ("NODE_19301", (JV.int 0)), ("NODE_19319", (JV.int 0)), ("PARAM_NODE_19327", (JV.int 0)), ("PARAM_NODE_19330", (JV.int 0)), ("PARAM_NODE_19333", (JV.int 0)), ("NODE_19337", (JV.int 0)), ("PARAM_NODE_19345", (JV.int 0)), ("PARAM_NODE_19348", (JV.int 0)), ("PARAM_NODE_19351", (JV.int 0)), ("NODE_19356", (JV.int 0)), ("NODE_19361", (JV.int 0)), ("NODE_19379", (JV.int 0)), ("PARAM_NODE_19387", (JV.int 0)), ("PARAM_NODE_19390", (JV.int 0)), ("PARAM_NODE_19393", (JV.int 0)), ("NODE_19397", (JV.int 0)), ("PARAM_NODE_19405", (JV.int 0)), ("PARAM_NODE_19408", (JV.int 0)), ("PARAM_NODE_19411", (JV.int 0)), ("NODE_19416", (JV.int 0)), ("NODE_19421", (JV.int 0)), ("NODE_19439", (JV.int 0)), ("PARAM_NODE_</xsl:text><xsl:value-of select="$node19447"/><xsl:text>", (JV.int 0)), ("PARAM_NODE_19450", (JV.int 0)), ("PARAM_NODE_19453", (JV.int 0)), ("NODE_19457", (JV.int 0)), ("PARAM_NODE_19465", (JV.int 0)), ("PARAM_NODE_19468", (JV.int 0)), ("PARAM_NODE_19471", (JV.int 0)), ("NODE_19476", (JV.int 0)), ("NODE_19481", (JV.int 0)), ("NODE_19499", (JV.int 0)), ("PARAM_NODE_</xsl:text><xsl:value-of select="$node19507"/><xsl:text>", (JV.int 0)), ("PARAM_NODE_19510", (JV.int 0)), ("PARAM_NODE_19513", (JV.int 0)), ("NODE_19517", (JV.int 0)), ("PARAM_NODE_19525", (JV.int 0)), ("PARAM_NODE_19528", (JV.int 0)), ("PARAM_NODE_</xsl:text><xsl:value-of select="$node19531"/><xsl:text>", (JV.int 0)), ("NODE_</xsl:text><xsl:value-of select="$node19536"/><xsl:text>", (JV.int 0)), ("NODE_19559", (JV.int 0)), ("NODE_19564", (JV.int 0)), ("NODE_19578", (JV.int 0)), ("PARAM_NODE_19586", (JV.int 0)), ("PARAM_NODE_19588", (JV.int 0)), ("NODE_19592", (JV.int 0)), ("PARAM_NODE_19600", (JV.int 0)), ("PARAM_NODE_</xsl:text><xsl:value-of select="$node19603"/><xsl:text>", (JV.int 0)), ("NODE_19606", (JV.int 0)), ("PARAM_NODE_19614", (JV.int 0)), ("PARAM_NODE_19617", (JV.int 0)), ("NODE_19620", (JV.int 0)), ("PARAM_NODE_19628", (JV.int 0)), ("PARAM_NODE_19631", (JV.int 0)), ("NODE_19634", (JV.int 0)), ("PARAM_NODE_19642", (JV.int 0)), ("PARAM_NODE_19645", (JV.int 0)), ("PARAM_NODE_19648", (JV.int 0)), ("NODE_19652", (JV.int 0)), ("NODE_19657", (JV.int 0)), ("NODE_19676", (JV.int 0)), ("NODE_19681", (JV.int 0)), ("NODE_19699", (JV.int 0)), ("PARAM_NODE_19707", (JV.int 0)), ("PARAM_NODE_</xsl:text><xsl:value-of select="$node19710"/><xsl:text>", (JV.int 0)), ("PARAM_NODE_19713", (JV.int 0)), ("NODE_19719", (JV.int 0)), ("NODE_19724", (JV.int 0)), ("NODE_19743", (JV.int 0)), ("NODE_19748", (JV.int 0)), ("NODE_</xsl:text><xsl:value-of select="$node19766"/><xsl:text>", (JV.int 0)), ("PARAM_NODE_19774", (JV.int 0)), ("PARAM_NODE_19777", (JV.int 0)), ("PARAM_NODE_</xsl:text><xsl:value-of select="$node19780"/><xsl:text>", (JV.int 0)), ("NODE_19786", (JV.int 0)), ("NODE_19791", (JV.int 0)), ("NODE_19810", (JV.int 0)), ("NODE_19815", (JV.int 0)), ("NODE_19833", (JV.int 0)), ("PARAM_NODE_19841", (JV.int 0)), ("PARAM_NODE_19843", (JV.int 0)), ("PARAM_NODE_19846", (JV.int 0)), ("PARAM_NODE_19849", (JV.int 0)), ("PARAM_NODE_19852", (JV.int 0)), ("NODE_19855", (JV.int 0)), ("PARAM_NODE_19863", (JV.int 0)), ("PARAM_NODE_</xsl:text><xsl:value-of select="$node19865"/><xsl:text>", (JV.int 0)), ("PARAM_NODE_19868", (JV.int 0)), ("PARAM_NODE_19871", (JV.int 0)), ("PARAM_NODE_19874", (JV.int 0)), ("PARAM_NODE_19877", (JV.int 0)), ("NODE_19883", (JV.int 0)), ("NODE_19906", (JV.int 0)), ("NODE_19911", (JV.int 0)), ("NODE_19925", (JV.int 0)), ("NODE_19930", (JV.int 0)), ("NODE_19948", (JV.int 0)), ("PARAM_NODE_19956", (JV.int 0)), ("PARAM_NODE_19959", (JV.int 0)), ("PARAM_NODE_19962", (JV.int 0)), ("NODE_19968", (JV.int 0)), ("NODE_19973", (JV.int 0)), ("NODE_19987", (JV.int 0)), ("NODE_19992", (JV.int 0)), ("NODE_20010", (JV.int 0)), ("PARAM_NODE_20018", (JV.int 0)), ("PARAM_NODE_20021", (JV.int 0)), ("PARAM_NODE_20024", (JV.int 0)), ("NODE_20030", (JV.int 0)), ("NODE_20035", (JV.int 0)), ("NODE_20049", (JV.int 0)), ("NODE_20054", (JV.int 0)), ("NODE_20072", (JV.int 0)), ("PARAM_NODE_20080", (JV.int 0)), ("PARAM_NODE_20082", (JV.int 0)), ("PARAM_NODE_20085", (JV.int 0)), ("PARAM_NODE_20088", (JV.int 0)), ("PARAM_NODE_20091", (JV.int 0)), ("NODE_20094", (JV.int 0)), ("PARAM_NODE_20102", (JV.int 0)), ("PARAM_NODE_20104", (JV.int 0)), ("PARAM_NODE_20107", (JV.int 0)), ("PARAM_NODE_20110", (JV.int 0)), ("PARAM_NODE_</xsl:text><xsl:value-of select="$node20113"/><xsl:text>", (JV.int 0)), ("PARAM_NODE_20116", (JV.int 0)), ("NODE_20121", (JV.int 0)), ("NODE_20144", (JV.int 0)), ("NODE_20149", (JV.int 0)), ("NODE_20168", (JV.int 0)), ("PARAM_NODE_20176", (JV.int 0)), ("PARAM_NODE_20179", (JV.int 0)), ("NODE_20182", (JV.int 0)), ("PARAM_NODE_20190", (JV.int 0)), ("PARAM_NODE_20193", (JV.int 0)), ("NODE_20196", (JV.int 0)), ("PARAM_NODE_20204", (JV.int 0)), ("PARAM_NODE_20207", (JV.int 0)), ("PARAM_NODE_20210", (JV.int 0)), ("NODE_</xsl:text><xsl:value-of select="$node20214"/><xsl:text>", (JV.int 0)), ("PARAM_NODE_20222", (JV.int 0)), ("PARAM_NODE_20225", (JV.int 0)), ("PARAM_NODE_20228", (JV.int 0)), ("NODE_20232", (JV.int 0)), ("PARAM_NODE_20240", (JV.int 0)), ("PARAM_NODE_20242", (JV.int 0)), ("PARAM_NODE_20245", (JV.int 0)), ("PARAM_NODE_20248", (JV.int 0)), ("PARAM_NODE_20251", (JV.int 0)), ("PARAM_NODE_20254", (JV.int 0)), ("NODE_20258", (JV.int 0)), ("NODE_20263", (JV.int 0)), ("NODE_20282", (JV.int 0)), ("PARAM_NODE_20290", (JV.int 0)), ("PARAM_NODE_20293", (JV.int 0)), ("NODE_20296", (JV.int 0)), ("PARAM_NODE_20304", (JV.int 0)), ("PARAM_NODE_20307", (JV.int 0)), ("NODE_</xsl:text><xsl:value-of select="$node20310"/><xsl:text>", (JV.int 0)), ("PARAM_NODE_20318", (JV.int 0)), ("PARAM_NODE_20321", (JV.int 0)), ("PARAM_NODE_20324", (JV.int 0)), ("NODE_20328", (JV.int 0)), ("PARAM_NODE_20336", (JV.int 0)), ("PARAM_NODE_20338", (JV.int 0)), ("PARAM_NODE_20341", (JV.int 0)), ("PARAM_NODE_20344", (JV.int 0)), ("PARAM_NODE_20347", (JV.int 0)), ("PARAM_NODE_20350", (JV.int 0)), ("NODE_20354", (JV.int 0)), ("NODE_20359", (JV.int 0)), ("NODE_20378", (JV.int 0)), ("PARAM_NODE_20386", (JV.int 0)), ("PARAM_NODE_20389", (JV.int 0)), ("NODE_20392", (JV.int 0)), ("PARAM_NODE_20400", (JV.int 0)), ("PARAM_NODE_</xsl:text><xsl:value-of select="$node20403"/><xsl:text>", (JV.int 0)), ("NODE_20406", (JV.int 0)), ("PARAM_NODE_20414", (JV.int 0)), ("PARAM_NODE_20416", (JV.int 0)), ("PARAM_NODE_20419", (JV.int 0)), ("PARAM_NODE_20422", (JV.int 0)), ("PARAM_NODE_20425", (JV.int 0)), ("PARAM_NODE_20428", (JV.int 0)), ("NODE_20432", (JV.int 0)), ("NODE_20437", (JV.int 0)), ("PARAM_NODE_20445", (JV.int 0)), ("PARAM_NODE_20448", (JV.int 0)), ("PARAM_NODE_20451", (JV.int 0)), ("NODE_20455", (JV.int 0)), ("NODE_20460", (JV.int 0)), ("NODE_20478", (JV.int 0)), ("PARAM_NODE_20486", (JV.int 0)), ("PARAM_NODE_20489", (JV.int 0)), ("NODE_20497", (JV.int 0)), ("NODE_20520", (JV.int 0)), ("NODE_20525", (JV.int 0)), ("PARAM_NODE_20533", (JV.int 0)), ("PARAM_NODE_20536", (JV.int 0)), ("PARAM_NODE_20539", (JV.int 0)), ("NODE_20543", (JV.int 0)), ("NODE_20548", (JV.int 0)), ("NODE_20566", (JV.int 0)), ("PARAM_NODE_20574", (JV.int 0)), ("PARAM_NODE_</xsl:text><xsl:value-of select="$node20577"/><xsl:text>", (JV.int 0)), ("NODE_20580", (JV.int 0)), ("PARAM_NODE_20588", (JV.int 0)), ("PARAM_NODE_20591", (JV.int 0)), ("PARAM_NODE_20594", (JV.int 0)), ("NODE_20603", (JV.int 0)), ("NODE_20608", (JV.int 0)), ("NODE_20627", (JV.int 0)), ("PARAM_NODE_20635", (JV.int 0)), ("PARAM_NODE_20638", (JV.int 0)), ("NODE_20641", (JV.int 0)), ("PARAM_NODE_20649", (JV.int 0)), ("PARAM_NODE_20652", (JV.int 0)), ("NODE_20655", (JV.int 0)), ("PARAM_NODE_20663", (JV.int 0)), ("PARAM_NODE_20666", (JV.int 0)), ("PARAM_NODE_20669", (JV.int 0)), ("NODE_20673", (JV.int 0)), ("PARAM_NODE_20681", (JV.int 0)), ("PARAM_NODE_</xsl:text><xsl:value-of select="$node20683"/><xsl:text>", (JV.int 0)), ("PARAM_NODE_20686", (JV.int 0)), ("PARAM_NODE_20689", (JV.int 0)), ("PARAM_NODE_20692", (JV.int 0)), ("PARAM_NODE_20695", (JV.int 0)), ("NODE_20699", (JV.int 0)), ("NODE_20722", (JV.int 0)), ("NODE_20727", (JV.int 0)), ("NODE_20744", (JV.int 0)), ("NODE_20749", (JV.int 0)), ("NODE_20767", (JV.int 0)), ("PARAM_NODE_20775", (JV.int 0)), ("PARAM_NODE_20777", (JV.int 0)), ("PARAM_NODE_20780", (JV.int 0)), ("PARAM_NODE_20783", (JV.int 0)), ("PARAM_NODE_20786", (JV.int 0)), ("NODE_20789", (JV.int 0)), ("PARAM_NODE_20797", (JV.int 0)), ("PARAM_NODE_20799", (JV.int 0)), ("NODE_20805", (JV.int 0)), ("NODE_20810", (JV.int 0)), ("PARAM_NODE_20818", (JV.int 0)), ("PARAM_NODE_20821", (JV.int 0)), ("PARAM_NODE_20824", (JV.int 0)), ("NODE_20828", (JV.int 0)), ("NODE_20833", (JV.int 0)), ("NODE_20847", (JV.int 0)), ("PARAM_NODE_20855", (JV.int 0)), ("PARAM_NODE_20857", (JV.int 0)), ("PARAM_NODE_20860", (JV.int 0)), ("PARAM_NODE_20863", (JV.int 0)), ("PARAM_NODE_20866", (JV.int 0)), ("PARAM_NODE_</xsl:text><xsl:value-of select="$node20869"/><xsl:text>", (JV.int 0)), ("NODE_20877", (JV.int 0)), ("NODE_20882", (JV.int 0)), ("NODE_20901", (JV.int 0)), ("PARAM_NODE_20909", (JV.int 0)), ("PARAM_NODE_20912", (JV.int 0)), ("NODE_20915", (JV.int 0)), ("PARAM_NODE_20923", (JV.int 0)), ("PARAM_NODE_20926", (JV.int 0)), ("NODE_20929", (JV.int 0)), ("PARAM_NODE_20937", (JV.int 0)), ("PARAM_NODE_20940", (JV.int 0)), ("PARAM_NODE_20943", (JV.int 0)), ("NODE_20947", (JV.int 0)), ("PARAM_NODE_</xsl:text><xsl:value-of select="$node20955"/><xsl:text>", (JV.int 0)), ("PARAM_NODE_20958", (JV.int 0)), ("PARAM_NODE_20961", (JV.int 0)), ("NODE_20965", (JV.int 0)), ("PARAM_NODE_20973", (JV.int 0)), ("PARAM_NODE_20975", (JV.int 0)), ("PARAM_NODE_20978", (JV.int 0)), ("PARAM_NODE_20981", (JV.int 0)), ("PARAM_NODE_20984", (JV.int 0)), ("PARAM_NODE_20987", (JV.int 0)), ("NODE_20991", (JV.int 0)), ("NODE_21014", (JV.int 0)), ("NODE_21019", (JV.int 0)), ("NODE_21037", (JV.int 0)), ("PARAM_NODE_21045", (JV.int 0)), ("PARAM_NODE_21047", (JV.int 0)), ("PARAM_NODE_21050", (JV.int 0)), ("NODE_</xsl:text><xsl:value-of select="$node21053"/><xsl:text>", (JV.int 0)), ("PARAM_NODE_21061", (JV.int 0)), ("PARAM_NODE_21064", (JV.int 0)), ("PARAM_NODE_21067", (JV.int 0)), ("NODE_21072", (JV.int 0)), ("NODE_21095", (JV.int 0)), ("NODE_21100", (JV.int 0)), ("PARAM_NODE_21108", (JV.int 0)), ("PARAM_NODE_21111", (JV.int 0)), ("PARAM_NODE_21114", (JV.int 0)), ("NODE_</xsl:text><xsl:value-of select="$node21119"/><xsl:text>", (JV.int 0)), ("NODE_21142", (JV.int 0)), ("NODE_21172", (JV.int 0)), ("NODE_21177", (JV.int 0)), ("NODE_21179", (JV.int 0)), ("NODE_21198", (JV.int 0)), ("NODE_21224", (JV.int 0)), ("PARAM_NODE_21232", (JV.int 0)), ("PARAM_NODE_21234", (JV.int 0)), ("PARAM_NODE_21237", (JV.int 0)), ("NODE_21241", (JV.int 0)), ("NODE_21267", (JV.int 0)), ("NODE_21272", (JV.int 0)), ("PARAM_NODE_21280", (JV.int 0)), ("PARAM_NODE_21283", (JV.int 0)), ("PARAM_NODE_21286", (JV.int 0)), ("NODE_21290", (JV.int 0)), ("PARAM_NODE_21298", (JV.int 0)), ("PARAM_NODE_21301", (JV.int 0)), ("PARAM_NODE_21304", (JV.int 0)), ("NODE_22250", (JV.int 0)), ("NODE_22255", (JV.int 0)), ("NODE_22266", (JV.int 0)), ("PARAM_NODE_22274", (JV.int 0)), ("PARAM_NODE_22277", (JV.int 0)), ("PARAM_NODE_22280", (JV.int 0)), ("NODE_22284", (JV.int 0)), ("PARAM_NODE_22292", (JV.int 0)), ("PARAM_NODE_22295", (JV.int 0)), ("PARAM_NODE_22298", (JV.int 0)), ("NODE_22302", (JV.int 0)), ("PARAM_NODE_22310", (JV.int 0)), ("PARAM_NODE_22313", (JV.int 0)), ("PARAM_NODE_22316", (JV.int 0)), ("NODE_22320", (JV.int 0)), ("PARAM_NODE_22328", (JV.int 0)), ("PARAM_NODE_22331", (JV.int 0)), ("PARAM_NODE_22334", (JV.int 0)), ("NODE_22338", (JV.int 0)), ("PARAM_NODE_22346", (JV.int 0)), ("PARAM_NODE_22349", (JV.int 0)), ("PARAM_NODE_22352", (JV.int 0)), ("NODE_22357", (JV.int 0)), ("NODE_22387", (JV.int 0)), ("NODE_22392", (JV.int 0)), ("NODE_22406", (JV.int 0)), ("PARAM_NODE_22414", (JV.int 0)), ("PARAM_NODE_22416", (JV.int 0)), ("PARAM_NODE_22419", (JV.int 0)), ("NODE_22424", (JV.int 0)), ("NODE_22429", (JV.int 0)), ("NODE_22440", (JV.int 0)), ("PARAM_NODE_22448", (JV.int 0)), ("PARAM_NODE_22450", (JV.int 0)), ("PARAM_NODE_22453", (JV.int 0)), ("MAX_NODES", (JV.int 0)), ("nodeArray", JV.null), ("channelSoundArray", JV.null), ("SPRITE", JV.null), ("TEXTOBJECT__TEXT", JV.null), ("eventListenerInterfaceLastPoint", JV.null), ("scoreLong", (JV.long 0)), ("difficultyNominator", (JV.int 0)), ("defaultDenominator", (JV.int 0)), ("controlsTimeoutTime", (JV.long 0)), ("player_hold_num0_key", JV.null), ("player_turnright_key", JV.null), ("player_turnleft_key", JV.null), ("tempGameLayerArray", JV.null), ("creationIndex", JV.null), ("layerManagerEventListener", JV.null)],
</xsl:text>
</xsl:template>

<xsl:template name="fragment5">
<xsl:text>    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("layerManagerEventListenerRemove_1", #["AllBinaryLayer"], false, m_layerManagerEventListenerRemove_1), 
        ("reset_0", #[], false, m_reset_0), 
        ("VariableString_1", #["String"], false, m_VariableString_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDGameGlobals


namespace jclass_GDGameGlobals_GlobalsLayerManagerEventListener

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_onDeleteLayerManagerEvent_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layerManagerEvent : JV := (JR.arg jargs 0)
    let mut l_layerInterface : JV := (&lt;- JR.call l_layerManagerEvent "getLayerInterface_0" #[])
    let _ := (&lt;- JR.call (&lt;- JR.getField this "gdGameGlobals") "layerManagerEventListenerRemove_1" #[l_layerInterface])
    pure JV.null


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gdGameGlobals : JV := (JR.arg jargs 0)
    let _ &lt;- JR.superInit "LayerManagerEventListener" this #[]
    let _ &lt;- jfields this
    JR.setField this "gdGameGlobals" l_gdGameGlobals
    pure this

initialize JR.registerClass {
    name := "GDGameGlobals_GlobalsLayerManagerEventListener",
    javaName := "org.allbinary.game.canvas.GDGameGlobals$1GlobalsLayerManagerEventListener",
    super := "LayerManagerEventListener",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null), ("gdGameGlobals", JV.null)],
    statics := #[],
    methods := #[
        ("onDeleteLayerManagerEvent_1", #["LayerManagerEvent"], false, m_onDeleteLayerManagerEvent_1), 
        ("jinit_1", #["GDGameGlobals"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDGameGlobals_GlobalsLayerManagerEventListener


</xsl:text>
</xsl:template>
</xsl:stylesheet>
