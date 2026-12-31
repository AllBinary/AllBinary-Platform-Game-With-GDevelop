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
<xsl:text>(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.canvas*)

(*jclass GDGameGlobals extends GDGlobals*)
TYPE
  GDGameGlobals* = POINTER TO RECORD (GDGlobals)
    f_logUtil*: Object
    f_stringUtil*: Object
    f_basicColorUtil*: Object
    f_smallBasicColorCacheFactory*: Object
    f_gameLayerStrings*: Object
    f_highScoresHelper*: Object
    f_NODE_106*: INT32
    f_NODE_7074*: INT32
    f_NODE_</xsl:text><xsl:value-of select="$node17091"/><xsl:text>*: INT32
    f_NODE_</xsl:text><xsl:value-of select="$node17114"/><xsl:text>*: INT32
    f_NODE_</xsl:text><xsl:value-of select="$node17119"/><xsl:text>*: INT32
    f_NODE_</xsl:text><xsl:value-of select="$node17130"/><xsl:text>*: INT32
    f_PARAM_NODE_17138*: INT32
    f_PARAM_NODE_17140*: INT32
    f_NODE_</xsl:text><xsl:value-of select="$node17144"/><xsl:text>*: INT32
    f_PARAM_NODE_17152*: INT32
    f_PARAM_NODE_17154*: INT32
    f_NODE_</xsl:text><xsl:value-of select="$node17158"/><xsl:text>*: INT32
    f_PARAM_NODE_17166*: INT32
    f_PARAM_NODE_17169*: INT32
    f_PARAM_NODE_17172*: INT32
    f_NODE_</xsl:text><xsl:value-of select="$node17176"/><xsl:text>*: INT32
    f_PARAM_NODE_17184*: INT32
    f_PARAM_NODE_17187*: INT32
    f_PARAM_NODE_17190*: INT32
    f_NODE_</xsl:text><xsl:value-of select="$node17194"/><xsl:text>*: INT32
    f_PARAM_NODE_17202*: INT32
    f_PARAM_NODE_17205*: INT32
    f_PARAM_NODE_17208*: INT32
    f_NODE_</xsl:text><xsl:value-of select="$node17212"/><xsl:text>*: INT32
    f_PARAM_NODE_17220*: INT32
    f_PARAM_NODE_17223*: INT32
    f_PARAM_NODE_17226*: INT32
    f_NODE_</xsl:text><xsl:value-of select="$node17230"/><xsl:text>*: INT32
    f_PARAM_NODE_17238*: INT32
    f_PARAM_NODE_17241*: INT32
    f_PARAM_NODE_17244*: INT32
    f_NODE_</xsl:text><xsl:value-of select="$node17248"/><xsl:text>*: INT32
    f_PARAM_NODE_17256*: INT32
    f_PARAM_NODE_17259*: INT32
    f_PARAM_NODE_17262*: INT32
    f_NODE_</xsl:text><xsl:value-of select="$node17266"/><xsl:text>*: INT32
    f_PARAM_NODE_17274*: INT32
    f_PARAM_NODE_17277*: INT32
    f_PARAM_NODE_17280*: INT32
    f_NODE_</xsl:text><xsl:value-of select="$node17284"/><xsl:text>*: INT32
    f_PARAM_NODE_17292*: INT32
    f_PARAM_NODE_17295*: INT32
    f_PARAM_NODE_17298*: INT32
    f_NODE_</xsl:text><xsl:value-of select="$node17302"/><xsl:text>*: INT32
    f_PARAM_NODE_17310*: INT32
    f_PARAM_NODE_17313*: INT32
    f_PARAM_NODE_17316*: INT32
    f_NODE_</xsl:text><xsl:value-of select="$node17320"/><xsl:text>*: INT32
    f_PARAM_NODE_17328*: INT32
    f_PARAM_NODE_17331*: INT32
    f_PARAM_NODE_17334*: INT32
    f_NODE_</xsl:text><xsl:value-of select="$node17338"/><xsl:text>*: INT32
    f_PARAM_NODE_17346*: INT32
    f_PARAM_NODE_17349*: INT32
    f_PARAM_NODE_17352*: INT32
    f_NODE_</xsl:text><xsl:value-of select="$node17356"/><xsl:text>*: INT32
    f_NODE_</xsl:text><xsl:value-of select="$node17386"/><xsl:text>*: INT32
    f_NODE_</xsl:text><xsl:value-of select="$node17416"/><xsl:text>*: INT32
    f_NODE_</xsl:text><xsl:value-of select="$node17421"/><xsl:text>*: INT32
    f_PARAM_NODE_17429*: INT32
    f_PARAM_NODE_17432*: INT32
    f_PARAM_NODE_17435*: INT32
    f_NODE_</xsl:text><xsl:value-of select="$node17439"/><xsl:text>*: INT32
    f_PARAM_NODE_17447*: INT32
    f_PARAM_NODE_17450*: INT32
    f_PARAM_NODE_17453*: INT32
    f_NODE_</xsl:text><xsl:value-of select="$node17461"/><xsl:text>*: INT32
    f_NODE_</xsl:text><xsl:value-of select="$node17466"/><xsl:text>*: INT32
    f_PARAM_NODE_17474*: INT32
    f_PARAM_NODE_17477*: INT32
    f_PARAM_NODE_17480*: INT32
    f_NODE_</xsl:text><xsl:value-of select="$node17484"/><xsl:text>*: INT32
    f_PARAM_NODE_17492*: INT32
    f_PARAM_NODE_17495*: INT32
    f_PARAM_NODE_17498*: INT32
    f_NODE_</xsl:text><xsl:value-of select="$node17506"/><xsl:text>*: INT32
    f_NODE_</xsl:text><xsl:value-of select="$node17511"/><xsl:text>*: INT32
    f_PARAM_NODE_17519*: INT32
    f_PARAM_NODE_17522*: INT32
    f_PARAM_NODE_17525*: INT32
    f_NODE_</xsl:text><xsl:value-of select="$node17529"/><xsl:text>*: INT32
    f_PARAM_NODE_17537*: INT32
    f_PARAM_NODE_17540*: INT32
    f_PARAM_NODE_17543*: INT32
    f_NODE_</xsl:text><xsl:value-of select="$node17551"/><xsl:text>*: INT32
    f_NODE_</xsl:text><xsl:value-of select="$node17556"/><xsl:text>*: INT32
    f_PARAM_NODE_17564*: INT32
    f_PARAM_NODE_17567*: INT32
    f_PARAM_NODE_17570*: INT32
    f_NODE_</xsl:text><xsl:value-of select="$node17574"/><xsl:text>*: INT32
    f_PARAM_NODE_17582*: INT32
    f_PARAM_NODE_17585*: INT32
    f_PARAM_NODE_17588*: INT32
    f_NODE_</xsl:text><xsl:value-of select="$node17596"/><xsl:text>*: INT32
    f_NODE_</xsl:text><xsl:value-of select="$node17626"/><xsl:text>*: INT32
    f_NODE_17634*: INT32
    f_PARAM_NODE_17642*: INT32
    f_PARAM_NODE_17644*: INT32
    f_PARAM_NODE_17647*: INT32
    f_PARAM_NODE_17650*: INT32
    f_PARAM_NODE_17653*: INT32
    f_NODE_17658*: INT32
    f_NODE_17688*: INT32
    f_NODE_17699*: INT32
    f_PARAM_NODE_17707*: INT32
    f_PARAM_NODE_17709*: INT32
    f_PARAM_NODE_17712*: INT32
    f_PARAM_NODE_17715*: INT32
    f_PARAM_NODE_17718*: INT32
    f_NODE_17722*: INT32
    f_NODE_17727*: INT32
    f_PARAM_NODE_17735*: INT32
    f_PARAM_NODE_17738*: INT32
    f_PARAM_NODE_17741*: INT32
    f_PARAM_NODE_17744*: INT32
    f_NODE_17748*: INT32
    f_PARAM_NODE_17756*: INT32
    f_PARAM_NODE_17759*: INT32
    f_PARAM_NODE_17762*: INT32
    f_PARAM_NODE_</xsl:text><xsl:value-of select="$node17765"/><xsl:text>*: INT32
    f_NODE_17773*: INT32
    f_NODE_17778*: INT32
    f_PARAM_NODE_17786*: INT32
    f_PARAM_NODE_17789*: INT32
    f_PARAM_NODE_17792*: INT32
    f_NODE_17801*: INT32
    f_NODE_17831*: INT32
    f_NODE_</xsl:text><xsl:value-of select="$node17836"/><xsl:text>*: INT32
    f_PARAM_NODE_17844*: INT32
    f_PARAM_NODE_17846*: INT32
    f_PARAM_NODE_17849*: INT32
    f_PARAM_NODE_17852*: INT32
    f_PARAM_NODE_17855*: INT32
    f_NODE_17859*: INT32
    f_NODE_17864*: INT32
    f_PARAM_NODE_17872*: INT32
    f_PARAM_NODE_17875*: INT32
    f_PARAM_NODE_17878*: INT32
    f_PARAM_NODE_17881*: INT32
    f_NODE_17885*: INT32
    f_PARAM_NODE_17893*: INT32
    f_PARAM_NODE_17896*: INT32
    f_PARAM_NODE_17899*: INT32
    f_PARAM_NODE_17902*: INT32
    f_NODE_17910*: INT32
    f_NODE_17915*: INT32
    f_PARAM_NODE_17923*: INT32
    f_PARAM_NODE_17926*: INT32
    f_PARAM_NODE_17929*: INT32
    f_NODE_17933*: INT32
    f_PARAM_NODE_17941*: INT32
    f_PARAM_NODE_17944*: INT32
    f_PARAM_NODE_17947*: INT32
    f_NODE_17956*: INT32
    f_NODE_17961*: INT32
    f_NODE_17979*: INT32
    f_NODE_17981*: INT32
    f_NODE_</xsl:text><xsl:value-of select="$node18005"/><xsl:text>*: INT32
    f_PARAM_NODE_18013*: INT32
    f_PARAM_NODE_18015*: INT32
    f_PARAM_NODE_18018*: INT32
    f_PARAM_NODE_18021*: INT32
    f_PARAM_NODE_18024*: INT32
    f_NODE_18027*: INT32
    f_PARAM_NODE_18035*: INT32
    f_PARAM_NODE_18038*: INT32
    f_PARAM_NODE_18041*: INT32
    f_NODE_18045*: INT32
    f_PARAM_NODE_18053*: INT32
    f_PARAM_NODE_18055*: INT32
    f_PARAM_NODE_18058*: INT32
    f_PARAM_NODE_18061*: INT32
    f_PARAM_NODE_18064*: INT32
    f_NODE_18067*: INT32
    f_PARAM_NODE_18075*: INT32
    f_PARAM_NODE_18078*: INT32
    f_PARAM_NODE_18081*: INT32
    f_NODE_18085*: INT32
    f_PARAM_NODE_18093*: INT32
    f_PARAM_NODE_18095*: INT32
    f_PARAM_NODE_18098*: INT32
    f_PARAM_NODE_</xsl:text><xsl:value-of select="$node18101"/><xsl:text>*: INT32
    f_PARAM_NODE_18104*: INT32
    f_NODE_18107*: INT32
    f_PARAM_NODE_18115*: INT32
    f_PARAM_NODE_18118*: INT32
    f_PARAM_NODE_18121*: INT32
    f_NODE_18127*: INT32
    f_NODE_18132*: INT32
    f_PARAM_NODE_18140*: INT32
    f_PARAM_NODE_18143*: INT32
    f_PARAM_NODE_18146*: INT32
    f_NODE_18150*: INT32
    f_PARAM_NODE_18158*: INT32
    f_PARAM_NODE_</xsl:text><xsl:value-of select="$node18161"/><xsl:text>*: INT32
    f_PARAM_NODE_18164*: INT32
    f_NODE_18168*: INT32
    f_PARAM_NODE_18176*: INT32
    f_PARAM_NODE_</xsl:text><xsl:value-of select="$node18179"/><xsl:text>*: INT32
    f_PARAM_NODE_18182*: INT32
    f_NODE_18188*: INT32
    f_NODE_18211*: INT32
    f_NODE_18241*: INT32
    f_NODE_18246*: INT32
    f_NODE_18264*: INT32
    f_PARAM_NODE_18272*: INT32
    f_PARAM_NODE_</xsl:text><xsl:value-of select="$node18275"/><xsl:text>*: INT32
    f_PARAM_NODE_18278*: INT32
    f_NODE_18282*: INT32
    f_PARAM_NODE_18290*: INT32
    f_PARAM_NODE_</xsl:text><xsl:value-of select="$node18293"/><xsl:text>*: INT32
    f_PARAM_NODE_18296*: INT32
    f_NODE_18301*: INT32
    f_NODE_18306*: INT32
    f_NODE_18324*: INT32
    f_PARAM_NODE_18332*: INT32
    f_PARAM_NODE_18334*: INT32
    f_NODE_18338*: INT32
    f_PARAM_NODE_18346*: INT32
    f_NODE_18350*: INT32
    f_PARAM_NODE_18358*: INT32
    f_NODE_18362*: INT32
    f_PARAM_NODE_18370*: INT32
    f_NODE_18375*: INT32
    f_NODE_18380*: INT32
    f_NODE_18397*: INT32
    f_NODE_18402*: INT32
    f_PARAM_NODE_18410*: INT32
    f_PARAM_NODE_18413*: INT32
    f_PARAM_NODE_18416*: INT32
    f_NODE_18420*: INT32
    f_PARAM_NODE_18428*: INT32
    f_PARAM_NODE_18431*: INT32
    f_PARAM_NODE_18434*: INT32
    f_NODE_18438*: INT32
    f_PARAM_NODE_18446*: INT32
    f_PARAM_NODE_18449*: INT32
    f_PARAM_NODE_18452*: INT32
    f_NODE_18456*: INT32
    f_NODE_18461*: INT32
    f_NODE_18463*: INT32
    f_NODE_18481*: INT32
    f_NODE_18506*: INT32
    f_PARAM_NODE_18514*: INT32
    f_PARAM_NODE_18516*: INT32
    f_PARAM_NODE_18519*: INT32
    f_PARAM_NODE_18522*: INT32
    f_PARAM_NODE_18525*: INT32
    f_NODE_18528*: INT32
    f_PARAM_NODE_18536*: INT32
    f_PARAM_NODE_18539*: INT32
    f_PARAM_NODE_18542*: INT32
    f_NODE_18551*: INT32
    f_NODE_</xsl:text><xsl:value-of select="$node18556"/><xsl:text>*: INT32
    f_PARAM_NODE_18564*: INT32
    f_PARAM_NODE_18567*: INT32
    f_PARAM_NODE_18570*: INT32
    f_NODE_18574*: INT32
    f_PARAM_NODE_18582*: INT32
    f_PARAM_NODE_18585*: INT32
    f_PARAM_NODE_18588*: INT32
    f_NODE_18592*: INT32
    f_PARAM_NODE_18600*: INT32
    f_PARAM_NODE_18603*: INT32
    f_PARAM_NODE_18606*: INT32
    f_NODE_18610*: INT32
    f_NODE_18615*: INT32
    f_NODE_18617*: INT32
    f_NODE_18635*: INT32
    f_NODE_18660*: INT32
    f_PARAM_NODE_18668*: INT32
    f_PARAM_NODE_18670*: INT32
    f_PARAM_NODE_18673*: INT32
    f_PARAM_NODE_18676*: INT32
    f_PARAM_NODE_18679*: INT32
    f_NODE_18682*: INT32
    f_PARAM_NODE_18690*: INT32
    f_PARAM_NODE_18693*: INT32
    f_PARAM_NODE_18696*: INT32
    f_NODE_18701*: INT32
    f_NODE_18711*: INT32
    f_NODE_18716*: INT32
    f_PARAM_NODE_18724*: INT32
    f_PARAM_NODE_18727*: INT32
    f_PARAM_NODE_18730*: INT32
    f_NODE_18734*: INT32
    f_PARAM_NODE_18742*: INT32
    f_PARAM_NODE_</xsl:text><xsl:value-of select="$node18745"/><xsl:text>*: INT32
    f_PARAM_NODE_18748*: INT32
    f_NODE_18752*: INT32
    f_PARAM_NODE_18760*: INT32
    f_PARAM_NODE_18763*: INT32
    f_PARAM_NODE_18766*: INT32
    f_NODE_18770*: INT32
    f_NODE_18775*: INT32
    f_NODE_18777*: INT32
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>    f_NODE_18795*: INT32
    f_NODE_</xsl:text><xsl:value-of select="$node18820"/><xsl:text>*: INT32
    f_PARAM_NODE_18828*: INT32
    f_PARAM_NODE_</xsl:text><xsl:value-of select="$node18830"/><xsl:text>*: INT32
    f_PARAM_NODE_18833*: INT32
    f_PARAM_NODE_18836*: INT32
    f_PARAM_NODE_18839*: INT32
    f_NODE_18842*: INT32
    f_PARAM_NODE_18850*: INT32
    f_PARAM_NODE_18853*: INT32
    f_PARAM_NODE_18856*: INT32
    f_NODE_18860*: INT32
    f_PARAM_NODE_18868*: INT32
    f_PARAM_NODE_18870*: INT32
    f_PARAM_NODE_18873*: INT32
    f_PARAM_NODE_18876*: INT32
    f_PARAM_NODE_18879*: INT32
    f_PARAM_NODE_18882*: INT32
    f_NODE_18890*: INT32
    f_NODE_18895*: INT32
    f_PARAM_NODE_18903*: INT32
    f_PARAM_NODE_18905*: INT32
    f_NODE_18909*: INT32
    f_PARAM_NODE_18917*: INT32
    f_PARAM_NODE_18919*: INT32
    f_PARAM_NODE_18922*: INT32
    f_PARAM_NODE_18925*: INT32
    f_PARAM_NODE_18928*: INT32
    f_PARAM_NODE_18931*: INT32
    f_NODE_18935*: INT32
    f_NODE_18965*: INT32
    f_NODE_18970*: INT32
    f_NODE_18975*: INT32
    f_NODE_18993*: INT32
    f_PARAM_NODE_19001*: INT32
    f_PARAM_NODE_19004*: INT32
    f_PARAM_NODE_19007*: INT32
    f_NODE_19011*: INT32
    f_PARAM_NODE_19019*: INT32
    f_PARAM_NODE_19022*: INT32
    f_PARAM_NODE_19025*: INT32
    f_NODE_19029*: INT32
    f_NODE_19034*: INT32
    f_NODE_19052*: INT32
    f_PARAM_NODE_19060*: INT32
    f_PARAM_NODE_19063*: INT32
    f_PARAM_NODE_19066*: INT32
    f_NODE_19072*: INT32
    f_NODE_19077*: INT32
    f_NODE_19095*: INT32
    f_PARAM_NODE_19103*: INT32
    f_PARAM_NODE_19106*: INT32
    f_PARAM_NODE_19109*: INT32
    f_NODE_19113*: INT32
    f_PARAM_NODE_19121*: INT32
    f_PARAM_NODE_19124*: INT32
    f_PARAM_NODE_19127*: INT32
    f_NODE_19136*: INT32
    f_NODE_19166*: INT32
    f_NODE_19171*: INT32
    f_NODE_19190*: INT32
    f_PARAM_NODE_19198*: INT32
    f_PARAM_NODE_19201*: INT32
    f_NODE_19206*: INT32
    f_NODE_19236*: INT32
    f_NODE_19241*: INT32
    f_NODE_19259*: INT32
    f_PARAM_NODE_19267*: INT32
    f_PARAM_NODE_19270*: INT32
    f_PARAM_NODE_19273*: INT32
    f_NODE_19277*: INT32
    f_PARAM_NODE_19285*: INT32
    f_PARAM_NODE_19288*: INT32
    f_PARAM_NODE_19291*: INT32
    f_NODE_19296*: INT32
    f_NODE_19301*: INT32
    f_NODE_19319*: INT32
    f_PARAM_NODE_19327*: INT32
    f_PARAM_NODE_19330*: INT32
    f_PARAM_NODE_19333*: INT32
    f_NODE_19337*: INT32
    f_PARAM_NODE_19345*: INT32
    f_PARAM_NODE_19348*: INT32
    f_PARAM_NODE_19351*: INT32
    f_NODE_19356*: INT32
    f_NODE_19361*: INT32
    f_NODE_19379*: INT32
    f_PARAM_NODE_19387*: INT32
    f_PARAM_NODE_19390*: INT32
    f_PARAM_NODE_19393*: INT32
    f_NODE_19397*: INT32
    f_PARAM_NODE_19405*: INT32
    f_PARAM_NODE_19408*: INT32
    f_PARAM_NODE_19411*: INT32
    f_NODE_19416*: INT32
    f_NODE_19421*: INT32
    f_NODE_19439*: INT32
    f_PARAM_NODE_</xsl:text><xsl:value-of select="$node19447"/><xsl:text>*: INT32
    f_PARAM_NODE_19450*: INT32
    f_PARAM_NODE_19453*: INT32
    f_NODE_19457*: INT32
    f_PARAM_NODE_19465*: INT32
    f_PARAM_NODE_19468*: INT32
    f_PARAM_NODE_19471*: INT32
    f_NODE_19476*: INT32
    f_NODE_19481*: INT32
    f_NODE_19499*: INT32
    f_PARAM_NODE_</xsl:text><xsl:value-of select="$node19507"/><xsl:text>*: INT32
    f_PARAM_NODE_19510*: INT32
    f_PARAM_NODE_19513*: INT32
    f_NODE_19517*: INT32
    f_PARAM_NODE_19525*: INT32
    f_PARAM_NODE_19528*: INT32
    f_PARAM_NODE_</xsl:text><xsl:value-of select="$node19531"/><xsl:text>*: INT32
    f_NODE_</xsl:text><xsl:value-of select="$node19536"/><xsl:text>*: INT32
    f_NODE_19559*: INT32
    f_NODE_19564*: INT32
    f_NODE_19578*: INT32
    f_PARAM_NODE_19586*: INT32
    f_PARAM_NODE_19588*: INT32
    f_NODE_19592*: INT32
    f_PARAM_NODE_19600*: INT32
    f_PARAM_NODE_</xsl:text><xsl:value-of select="$node19603"/><xsl:text>*: INT32
    f_NODE_19606*: INT32
    f_PARAM_NODE_19614*: INT32
    f_PARAM_NODE_19617*: INT32
    f_NODE_19620*: INT32
    f_PARAM_NODE_19628*: INT32
    f_PARAM_NODE_19631*: INT32
    f_NODE_19634*: INT32
    f_PARAM_NODE_19642*: INT32
    f_PARAM_NODE_19645*: INT32
    f_PARAM_NODE_19648*: INT32
    f_NODE_19652*: INT32
    f_NODE_19657*: INT32
    f_NODE_19676*: INT32
    f_NODE_19681*: INT32
    f_NODE_19699*: INT32
    f_PARAM_NODE_19707*: INT32
    f_PARAM_NODE_</xsl:text><xsl:value-of select="$node19710"/><xsl:text>*: INT32
    f_PARAM_NODE_19713*: INT32
    f_NODE_19719*: INT32
    f_NODE_19724*: INT32
    f_NODE_19743*: INT32
    f_NODE_19748*: INT32
    f_NODE_</xsl:text><xsl:value-of select="$node19766"/><xsl:text>*: INT32
    f_PARAM_NODE_19774*: INT32
    f_PARAM_NODE_19777*: INT32
    f_PARAM_NODE_</xsl:text><xsl:value-of select="$node19780"/><xsl:text>*: INT32
    f_NODE_19786*: INT32
    f_NODE_19791*: INT32
    f_NODE_19810*: INT32
    f_NODE_19815*: INT32
    f_NODE_19833*: INT32
    f_PARAM_NODE_19841*: INT32
    f_PARAM_NODE_19843*: INT32
    f_PARAM_NODE_19846*: INT32
    f_PARAM_NODE_19849*: INT32
    f_PARAM_NODE_19852*: INT32
    f_NODE_19855*: INT32
    f_PARAM_NODE_19863*: INT32
    f_PARAM_NODE_</xsl:text><xsl:value-of select="$node19865"/><xsl:text>*: INT32
    f_PARAM_NODE_19868*: INT32
    f_PARAM_NODE_19871*: INT32
    f_PARAM_NODE_19874*: INT32
    f_PARAM_NODE_19877*: INT32
    f_NODE_19883*: INT32
    f_NODE_19906*: INT32
    f_NODE_19911*: INT32
    f_NODE_19925*: INT32
    f_NODE_19930*: INT32
    f_NODE_19948*: INT32
    f_PARAM_NODE_19956*: INT32
    f_PARAM_NODE_19959*: INT32
    f_PARAM_NODE_19962*: INT32
    f_NODE_19968*: INT32
    f_NODE_19973*: INT32
    f_NODE_19987*: INT32
    f_NODE_19992*: INT32
    f_NODE_20010*: INT32
    f_PARAM_NODE_20018*: INT32
    f_PARAM_NODE_20021*: INT32
    f_PARAM_NODE_20024*: INT32
    f_NODE_20030*: INT32
    f_NODE_20035*: INT32
    f_NODE_20049*: INT32
    f_NODE_20054*: INT32
    f_NODE_20072*: INT32
    f_PARAM_NODE_20080*: INT32
    f_PARAM_NODE_20082*: INT32
    f_PARAM_NODE_20085*: INT32
    f_PARAM_NODE_20088*: INT32
    f_PARAM_NODE_20091*: INT32
    f_NODE_20094*: INT32
    f_PARAM_NODE_20102*: INT32
    f_PARAM_NODE_20104*: INT32
    f_PARAM_NODE_20107*: INT32
    f_PARAM_NODE_20110*: INT32
    f_PARAM_NODE_</xsl:text><xsl:value-of select="$node20113"/><xsl:text>*: INT32
    f_PARAM_NODE_20116*: INT32
    f_NODE_20121*: INT32
    f_NODE_20144*: INT32
    f_NODE_20149*: INT32
    f_NODE_20168*: INT32
    f_PARAM_NODE_20176*: INT32
    f_PARAM_NODE_20179*: INT32
    f_NODE_20182*: INT32
    f_PARAM_NODE_20190*: INT32
    f_PARAM_NODE_20193*: INT32
    f_NODE_20196*: INT32
    f_PARAM_NODE_20204*: INT32
    f_PARAM_NODE_20207*: INT32
    f_PARAM_NODE_20210*: INT32
    f_NODE_</xsl:text><xsl:value-of select="$node20214"/><xsl:text>*: INT32
    f_PARAM_NODE_20222*: INT32
    f_PARAM_NODE_20225*: INT32
    f_PARAM_NODE_20228*: INT32
    f_NODE_20232*: INT32
    f_PARAM_NODE_20240*: INT32
    f_PARAM_NODE_20242*: INT32
    f_PARAM_NODE_20245*: INT32
    f_PARAM_NODE_20248*: INT32
    f_PARAM_NODE_20251*: INT32
    f_PARAM_NODE_20254*: INT32
    f_NODE_20258*: INT32
    f_NODE_20263*: INT32
    f_NODE_20282*: INT32
    f_PARAM_NODE_20290*: INT32
    f_PARAM_NODE_20293*: INT32
    f_NODE_20296*: INT32
    f_PARAM_NODE_20304*: INT32
    f_PARAM_NODE_20307*: INT32
    f_NODE_</xsl:text><xsl:value-of select="$node20310"/><xsl:text>*: INT32
    f_PARAM_NODE_20318*: INT32
    f_PARAM_NODE_20321*: INT32
    f_PARAM_NODE_20324*: INT32
    f_NODE_20328*: INT32
    f_PARAM_NODE_20336*: INT32
    f_PARAM_NODE_20338*: INT32
    f_PARAM_NODE_20341*: INT32
    f_PARAM_NODE_20344*: INT32
    f_PARAM_NODE_20347*: INT32
    f_PARAM_NODE_20350*: INT32
    f_NODE_20354*: INT32
    f_NODE_20359*: INT32
    f_NODE_20378*: INT32
    f_PARAM_NODE_20386*: INT32
    f_PARAM_NODE_20389*: INT32
    f_NODE_20392*: INT32
    f_PARAM_NODE_20400*: INT32
    f_PARAM_NODE_</xsl:text><xsl:value-of select="$node20403"/><xsl:text>*: INT32
    f_NODE_20406*: INT32
    f_PARAM_NODE_20414*: INT32
    f_PARAM_NODE_20416*: INT32
    f_PARAM_NODE_20419*: INT32
    f_PARAM_NODE_20422*: INT32
    f_PARAM_NODE_20425*: INT32
    f_PARAM_NODE_20428*: INT32
    f_NODE_20432*: INT32
    f_NODE_20437*: INT32
    f_PARAM_NODE_20445*: INT32
    f_PARAM_NODE_20448*: INT32
    f_PARAM_NODE_20451*: INT32
    f_NODE_20455*: INT32
    f_NODE_20460*: INT32
    f_NODE_20478*: INT32
    f_PARAM_NODE_20486*: INT32
    f_PARAM_NODE_20489*: INT32
    f_NODE_20497*: INT32
    f_NODE_20520*: INT32
    f_NODE_20525*: INT32
    f_PARAM_NODE_20533*: INT32
    f_PARAM_NODE_20536*: INT32
    f_PARAM_NODE_20539*: INT32
    f_NODE_20543*: INT32
    f_NODE_20548*: INT32
    f_NODE_20566*: INT32
    f_PARAM_NODE_20574*: INT32
    f_PARAM_NODE_</xsl:text><xsl:value-of select="$node20577"/><xsl:text>*: INT32
    f_NODE_20580*: INT32
    f_PARAM_NODE_20588*: INT32
    f_PARAM_NODE_20591*: INT32
    f_PARAM_NODE_20594*: INT32
    f_NODE_20603*: INT32
    f_NODE_20608*: INT32
    f_NODE_20627*: INT32
    f_PARAM_NODE_20635*: INT32
    f_PARAM_NODE_20638*: INT32
    f_NODE_20641*: INT32
    f_PARAM_NODE_20649*: INT32
    f_PARAM_NODE_20652*: INT32
    f_NODE_20655*: INT32
    f_PARAM_NODE_20663*: INT32
    f_PARAM_NODE_20666*: INT32
    f_PARAM_NODE_20669*: INT32
    f_NODE_20673*: INT32
    f_PARAM_NODE_20681*: INT32
    f_PARAM_NODE_</xsl:text><xsl:value-of select="$node20683"/><xsl:text>*: INT32
    f_PARAM_NODE_20686*: INT32
    f_PARAM_NODE_20689*: INT32
    f_PARAM_NODE_20692*: INT32
    f_PARAM_NODE_20695*: INT32
    f_NODE_20699*: INT32
    f_NODE_20722*: INT32
    f_NODE_20727*: INT32
    f_NODE_20744*: INT32
    f_NODE_20749*: INT32
    f_NODE_20767*: INT32
    f_PARAM_NODE_20775*: INT32
    f_PARAM_NODE_20777*: INT32
    f_PARAM_NODE_20780*: INT32
    f_PARAM_NODE_20783*: INT32
    f_PARAM_NODE_20786*: INT32
    f_NODE_20789*: INT32
    f_PARAM_NODE_20797*: INT32
    f_PARAM_NODE_20799*: INT32
    f_NODE_20805*: INT32
    f_NODE_20810*: INT32
    f_PARAM_NODE_20818*: INT32
    f_PARAM_NODE_20821*: INT32
    f_PARAM_NODE_20824*: INT32
    f_NODE_20828*: INT32
    f_NODE_20833*: INT32
    f_NODE_20847*: INT32
    f_PARAM_NODE_20855*: INT32
    f_PARAM_NODE_20857*: INT32
    f_PARAM_NODE_20860*: INT32
    f_PARAM_NODE_20863*: INT32
    f_PARAM_NODE_20866*: INT32
    f_PARAM_NODE_</xsl:text><xsl:value-of select="$node20869"/><xsl:text>*: INT32
    f_NODE_20877*: INT32
    f_NODE_20882*: INT32
    f_NODE_20901*: INT32
    f_PARAM_NODE_20909*: INT32
    f_PARAM_NODE_20912*: INT32
    f_NODE_20915*: INT32
    f_PARAM_NODE_20923*: INT32
    f_PARAM_NODE_20926*: INT32
    f_NODE_20929*: INT32
    f_PARAM_NODE_20937*: INT32
    f_PARAM_NODE_20940*: INT32
    f_PARAM_NODE_20943*: INT32
    f_NODE_20947*: INT32
    f_PARAM_NODE_</xsl:text><xsl:value-of select="$node20955"/><xsl:text>*: INT32
    f_PARAM_NODE_20958*: INT32
    f_PARAM_NODE_20961*: INT32
    f_NODE_20965*: INT32
    f_PARAM_NODE_20973*: INT32
    f_PARAM_NODE_20975*: INT32
    f_PARAM_NODE_20978*: INT32
    f_PARAM_NODE_20981*: INT32
    f_PARAM_NODE_20984*: INT32
</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>    f_PARAM_NODE_20987*: INT32
    f_NODE_20991*: INT32
    f_NODE_21014*: INT32
    f_NODE_21019*: INT32
    f_NODE_21037*: INT32
    f_PARAM_NODE_21045*: INT32
    f_PARAM_NODE_21047*: INT32
    f_PARAM_NODE_21050*: INT32
    f_NODE_</xsl:text><xsl:value-of select="$node21053"/><xsl:text>*: INT32
    f_PARAM_NODE_21061*: INT32
    f_PARAM_NODE_21064*: INT32
    f_PARAM_NODE_21067*: INT32
    f_NODE_21072*: INT32
    f_NODE_21095*: INT32
    f_NODE_21100*: INT32
    f_PARAM_NODE_21108*: INT32
    f_PARAM_NODE_21111*: INT32
    f_PARAM_NODE_21114*: INT32
    f_NODE_</xsl:text><xsl:value-of select="$node21119"/><xsl:text>*: INT32
    f_NODE_21142*: INT32
    f_NODE_21172*: INT32
    f_NODE_21177*: INT32
    f_NODE_21179*: INT32
    f_NODE_21198*: INT32
    f_NODE_21224*: INT32
    f_PARAM_NODE_21232*: INT32
    f_PARAM_NODE_21234*: INT32
    f_PARAM_NODE_21237*: INT32
    f_NODE_21241*: INT32
    f_NODE_21267*: INT32
    f_NODE_21272*: INT32
    f_PARAM_NODE_21280*: INT32
    f_PARAM_NODE_21283*: INT32
    f_PARAM_NODE_21286*: INT32
    f_NODE_21290*: INT32
    f_PARAM_NODE_21298*: INT32
    f_PARAM_NODE_21301*: INT32
    f_PARAM_NODE_21304*: INT32
    f_NODE_22250*: INT32
    f_NODE_22255*: INT32
    f_NODE_22266*: INT32
    f_PARAM_NODE_22274*: INT32
    f_PARAM_NODE_22277*: INT32
    f_PARAM_NODE_22280*: INT32
    f_NODE_22284*: INT32
    f_PARAM_NODE_22292*: INT32
    f_PARAM_NODE_22295*: INT32
    f_PARAM_NODE_22298*: INT32
    f_NODE_22302*: INT32
    f_PARAM_NODE_22310*: INT32
    f_PARAM_NODE_22313*: INT32
    f_PARAM_NODE_22316*: INT32
    f_NODE_22320*: INT32
    f_PARAM_NODE_22328*: INT32
    f_PARAM_NODE_22331*: INT32
    f_PARAM_NODE_22334*: INT32
    f_NODE_22338*: INT32
    f_PARAM_NODE_22346*: INT32
    f_PARAM_NODE_22349*: INT32
    f_PARAM_NODE_22352*: INT32
    f_NODE_22357*: INT32
    f_NODE_22387*: INT32
    f_NODE_22392*: INT32
    f_NODE_22406*: INT32
    f_PARAM_NODE_22414*: INT32
    f_PARAM_NODE_22416*: INT32
    f_PARAM_NODE_22419*: INT32
    f_NODE_22424*: INT32
    f_NODE_22429*: INT32
    f_NODE_22440*: INT32
    f_PARAM_NODE_22448*: INT32
    f_PARAM_NODE_22450*: INT32
    f_PARAM_NODE_22453*: INT32
    f_MAX_NODES*: INT32
    f_nodeArray*: JObjArray
    f_channelSoundArray*: JObjArray
    f_SPRITE*: Object
    f_TEXTOBJECT__TEXT*: Object
    f_eventListenerInterfaceLastPoint*: Object
    f_scoreLong*: INT64
    f_difficultyNominator*: INT32
    f_defaultDenominator*: INT32
    f_controlsTimeoutTime*: INT64
    f_player_hold_num0_key*: Object
    f_player_turnright_key*: Object
    f_player_turnleft_key*: Object
    f_tempGameLayerArray*: JObjArray
    f_creationIndex*: JIntArray
    f_layerManagerEventListener*: Object
  END
VAR
  GDGameGlobals__sinit: BOOLEAN
  GDGameGlobals__sv_instance*: Object
PROCEDURE GDGameGlobals__sget_instance*(): Object; BEGIN GDGameGlobals__clinit(); RETURN GDGameGlobals__sv_instance END GDGameGlobals__sget_instance;
PROCEDURE GDGameGlobals__sset_instance*(v: Object): Object; BEGIN GDGameGlobals__clinit(); GDGameGlobals__sv_instance := v; RETURN v END GDGameGlobals__sset_instance;
PROCEDURE GDGameGlobals__clinit*();
BEGIN
    IF GDGameGlobals__sinit THEN RETURN END
    GDGameGlobals__sinit := TRUE
    GDGlobals__clinit()
    GDGameGlobals__sv_instance := GDGameGlobals__new_0__h()
END GDGameGlobals__clinit;
PROCEDURE GDGameGlobals__initFields*(this: GDGameGlobals);
BEGIN
    this.f_logUtil := LogUtil__s_getInstance_0__h()
    this.f_stringUtil := StringUtil__s_getInstance_0__h()
    this.f_basicColorUtil := BasicColorUtil__s_getInstance_0__h()
    this.f_smallBasicColorCacheFactory := SmallBasicColorCacheFactory__s_getInstance_0__h()
    this.f_gameLayerStrings := GDGameLayerStrings__s_getInstance_0__h()
    this.f_highScoresHelper := HighScoresHelper2__new_0__h()
    this.f_NODE_106 := 0
    this.f_NODE_7074 := 1
    this.f_NODE_</xsl:text><xsl:value-of select="$node17091"/><xsl:text> := 2
    this.f_NODE_</xsl:text><xsl:value-of select="$node17114"/><xsl:text> := 3
    this.f_NODE_</xsl:text><xsl:value-of select="$node17119"/><xsl:text> := 4
    this.f_NODE_</xsl:text><xsl:value-of select="$node17130"/><xsl:text> := 5
    this.f_PARAM_NODE_17138 := 6
    this.f_PARAM_NODE_17140 := 7
    this.f_NODE_</xsl:text><xsl:value-of select="$node17144"/><xsl:text> := 8
    this.f_PARAM_NODE_17152 := 9
    this.f_PARAM_NODE_17154 := 10
    this.f_NODE_</xsl:text><xsl:value-of select="$node17158"/><xsl:text> := 11
    this.f_PARAM_NODE_17166 := 12
    this.f_PARAM_NODE_17169 := 13
    this.f_PARAM_NODE_17172 := 14
    this.f_NODE_</xsl:text><xsl:value-of select="$node17176"/><xsl:text> := 15
    this.f_PARAM_NODE_17184 := 16
    this.f_PARAM_NODE_17187 := 17
    this.f_PARAM_NODE_17190 := 18
    this.f_NODE_</xsl:text><xsl:value-of select="$node17194"/><xsl:text> := 19
    this.f_PARAM_NODE_17202 := 20
    this.f_PARAM_NODE_17205 := 21
    this.f_PARAM_NODE_17208 := 22
    this.f_NODE_</xsl:text><xsl:value-of select="$node17212"/><xsl:text> := 23
    this.f_PARAM_NODE_17220 := 24
    this.f_PARAM_NODE_17223 := 25
    this.f_PARAM_NODE_17226 := 26
    this.f_NODE_</xsl:text><xsl:value-of select="$node17230"/><xsl:text> := 27
    this.f_PARAM_NODE_17238 := 28
    this.f_PARAM_NODE_17241 := 29
    this.f_PARAM_NODE_17244 := 30
    this.f_NODE_</xsl:text><xsl:value-of select="$node17248"/><xsl:text> := 31
    this.f_PARAM_NODE_17256 := 32
    this.f_PARAM_NODE_17259 := 33
    this.f_PARAM_NODE_17262 := 34
    this.f_NODE_</xsl:text><xsl:value-of select="$node17266"/><xsl:text> := 35
    this.f_PARAM_NODE_17274 := 36
    this.f_PARAM_NODE_17277 := 37
    this.f_PARAM_NODE_17280 := 38
    this.f_NODE_</xsl:text><xsl:value-of select="$node17284"/><xsl:text> := 39
    this.f_PARAM_NODE_17292 := 40
    this.f_PARAM_NODE_17295 := 41
    this.f_PARAM_NODE_17298 := 42
    this.f_NODE_</xsl:text><xsl:value-of select="$node17302"/><xsl:text> := 43
    this.f_PARAM_NODE_17310 := 44
    this.f_PARAM_NODE_17313 := 45
    this.f_PARAM_NODE_17316 := 46
    this.f_NODE_</xsl:text><xsl:value-of select="$node17320"/><xsl:text> := 47
    this.f_PARAM_NODE_17328 := 48
    this.f_PARAM_NODE_17331 := 49
    this.f_PARAM_NODE_17334 := 50
    this.f_NODE_</xsl:text><xsl:value-of select="$node17338"/><xsl:text> := 51
    this.f_PARAM_NODE_17346 := 52
    this.f_PARAM_NODE_17349 := 53
    this.f_PARAM_NODE_17352 := 54
    this.f_NODE_</xsl:text><xsl:value-of select="$node17356"/><xsl:text> := 55
    this.f_NODE_</xsl:text><xsl:value-of select="$node17386"/><xsl:text> := 56
    this.f_NODE_</xsl:text><xsl:value-of select="$node17416"/><xsl:text> := 57
    this.f_NODE_</xsl:text><xsl:value-of select="$node17421"/><xsl:text> := 58
    this.f_PARAM_NODE_17429 := 59
    this.f_PARAM_NODE_17432 := 60
    this.f_PARAM_NODE_17435 := 61
    this.f_NODE_</xsl:text><xsl:value-of select="$node17439"/><xsl:text> := 62
    this.f_PARAM_NODE_17447 := 63
    this.f_PARAM_NODE_17450 := 64
    this.f_PARAM_NODE_17453 := 65
    this.f_NODE_</xsl:text><xsl:value-of select="$node17461"/><xsl:text> := 66
    this.f_NODE_</xsl:text><xsl:value-of select="$node17466"/><xsl:text> := 67
    this.f_PARAM_NODE_17474 := 68
    this.f_PARAM_NODE_17477 := 69
    this.f_PARAM_NODE_17480 := 70
    this.f_NODE_</xsl:text><xsl:value-of select="$node17484"/><xsl:text> := 71
    this.f_PARAM_NODE_17492 := 72
    this.f_PARAM_NODE_17495 := 73
    this.f_PARAM_NODE_17498 := 74
    this.f_NODE_</xsl:text><xsl:value-of select="$node17506"/><xsl:text> := 75
    this.f_NODE_</xsl:text><xsl:value-of select="$node17511"/><xsl:text> := 76
    this.f_PARAM_NODE_17519 := 77
    this.f_PARAM_NODE_17522 := 78
    this.f_PARAM_NODE_17525 := 79
    this.f_NODE_</xsl:text><xsl:value-of select="$node17529"/><xsl:text> := 80
    this.f_PARAM_NODE_17537 := 81
    this.f_PARAM_NODE_17540 := 82
    this.f_PARAM_NODE_17543 := 83
    this.f_NODE_</xsl:text><xsl:value-of select="$node17551"/><xsl:text> := 84
    this.f_NODE_</xsl:text><xsl:value-of select="$node17556"/><xsl:text> := 85
    this.f_PARAM_NODE_17564 := 86
    this.f_PARAM_NODE_17567 := 87
    this.f_PARAM_NODE_17570 := 88
    this.f_NODE_</xsl:text><xsl:value-of select="$node17574"/><xsl:text> := 89
    this.f_PARAM_NODE_17582 := 90
    this.f_PARAM_NODE_17585 := 91
    this.f_PARAM_NODE_17588 := 92
    this.f_NODE_</xsl:text><xsl:value-of select="$node17596"/><xsl:text> := 93
    this.f_NODE_</xsl:text><xsl:value-of select="$node17626"/><xsl:text> := 94
    this.f_NODE_17634 := 95
    this.f_PARAM_NODE_17642 := 96
    this.f_PARAM_NODE_17644 := 97
    this.f_PARAM_NODE_17647 := 98
    this.f_PARAM_NODE_17650 := 99
    this.f_PARAM_NODE_17653 := 100
    this.f_NODE_17658 := 101
    this.f_NODE_17688 := 102
    this.f_NODE_17699 := 103
    this.f_PARAM_NODE_17707 := 104
    this.f_PARAM_NODE_17709 := 105
    this.f_PARAM_NODE_17712 := 106
    this.f_PARAM_NODE_17715 := 107
    this.f_PARAM_NODE_17718 := 108
    this.f_NODE_17722 := 109
    this.f_NODE_17727 := 110
    this.f_PARAM_NODE_17735 := 111
    this.f_PARAM_NODE_17738 := 112
    this.f_PARAM_NODE_17741 := 113
    this.f_PARAM_NODE_17744 := 114
    this.f_NODE_17748 := 115
    this.f_PARAM_NODE_17756 := 116
    this.f_PARAM_NODE_17759 := 117
    this.f_PARAM_NODE_17762 := 118
    this.f_PARAM_NODE_</xsl:text><xsl:value-of select="$node17765"/><xsl:text> := 119
    this.f_NODE_17773 := 120
    this.f_NODE_17778 := 121
    this.f_PARAM_NODE_17786 := 122
    this.f_PARAM_NODE_17789 := 123
    this.f_PARAM_NODE_17792 := 124
    this.f_NODE_17801 := 125
    this.f_NODE_17831 := 126
    this.f_NODE_</xsl:text><xsl:value-of select="$node17836"/><xsl:text> := 127
    this.f_PARAM_NODE_17844 := 128
    this.f_PARAM_NODE_17846 := 129
    this.f_PARAM_NODE_17849 := 130
    this.f_PARAM_NODE_17852 := 131
    this.f_PARAM_NODE_17855 := 132
    this.f_NODE_17859 := 133
    this.f_NODE_17864 := 134
    this.f_PARAM_NODE_17872 := 135
    this.f_PARAM_NODE_17875 := 136
    this.f_PARAM_NODE_17878 := 137
    this.f_PARAM_NODE_17881 := 138
    this.f_NODE_17885 := 139
    this.f_PARAM_NODE_17893 := 140
    this.f_PARAM_NODE_17896 := 141
    this.f_PARAM_NODE_17899 := 142
    this.f_PARAM_NODE_17902 := 143
    this.f_NODE_17910 := 144
    this.f_NODE_17915 := 145
    this.f_PARAM_NODE_17923 := 146
    this.f_PARAM_NODE_17926 := 147
    this.f_PARAM_NODE_17929 := 148
    this.f_NODE_17933 := 149
    this.f_PARAM_NODE_17941 := 150
    this.f_PARAM_NODE_17944 := 151
    this.f_PARAM_NODE_17947 := 152
    this.f_NODE_17956 := 153
    this.f_NODE_17961 := 154
    this.f_NODE_17979 := 155
    this.f_NODE_17981 := 156
    this.f_NODE_</xsl:text><xsl:value-of select="$node18005"/><xsl:text> := 157
    this.f_PARAM_NODE_18013 := 158
    this.f_PARAM_NODE_18015 := 159
    this.f_PARAM_NODE_18018 := 160
    this.f_PARAM_NODE_18021 := 161
    this.f_PARAM_NODE_18024 := 162
    this.f_NODE_18027 := 163
    this.f_PARAM_NODE_18035 := 164
    this.f_PARAM_NODE_18038 := 165
    this.f_PARAM_NODE_18041 := 166
    this.f_NODE_18045 := 167
    this.f_PARAM_NODE_18053 := 168
</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>    this.f_PARAM_NODE_18055 := 169
    this.f_PARAM_NODE_18058 := 170
    this.f_PARAM_NODE_18061 := 171
    this.f_PARAM_NODE_18064 := 172
    this.f_NODE_18067 := 173
    this.f_PARAM_NODE_18075 := 174
    this.f_PARAM_NODE_18078 := 175
    this.f_PARAM_NODE_18081 := 176
    this.f_NODE_18085 := 177
    this.f_PARAM_NODE_18093 := 178
    this.f_PARAM_NODE_18095 := 179
    this.f_PARAM_NODE_18098 := 180
    this.f_PARAM_NODE_</xsl:text><xsl:value-of select="$node18101"/><xsl:text> := 181
    this.f_PARAM_NODE_18104 := 182
    this.f_NODE_18107 := 183
    this.f_PARAM_NODE_18115 := 184
    this.f_PARAM_NODE_18118 := 185
    this.f_PARAM_NODE_18121 := 186
    this.f_NODE_18127 := 187
    this.f_NODE_18132 := 188
    this.f_PARAM_NODE_18140 := 189
    this.f_PARAM_NODE_18143 := 190
    this.f_PARAM_NODE_18146 := 191
    this.f_NODE_18150 := 192
    this.f_PARAM_NODE_18158 := 193
    this.f_PARAM_NODE_</xsl:text><xsl:value-of select="$node18161"/><xsl:text> := 194
    this.f_PARAM_NODE_18164 := 195
    this.f_NODE_18168 := 196
    this.f_PARAM_NODE_18176 := 197
    this.f_PARAM_NODE_</xsl:text><xsl:value-of select="$node18179"/><xsl:text> := 198
    this.f_PARAM_NODE_18182 := 199
    this.f_NODE_18188 := 200
    this.f_NODE_18211 := 201
    this.f_NODE_18241 := 202
    this.f_NODE_18246 := 203
    this.f_NODE_18264 := 204
    this.f_PARAM_NODE_18272 := 205
    this.f_PARAM_NODE_</xsl:text><xsl:value-of select="$node18275"/><xsl:text> := 206
    this.f_PARAM_NODE_18278 := 207
    this.f_NODE_18282 := 208
    this.f_PARAM_NODE_18290 := 209
    this.f_PARAM_NODE_</xsl:text><xsl:value-of select="$node18293"/><xsl:text> := 210
    this.f_PARAM_NODE_18296 := 211
    this.f_NODE_18301 := 212
    this.f_NODE_18306 := 213
    this.f_NODE_18324 := 214
    this.f_PARAM_NODE_18332 := 215
    this.f_PARAM_NODE_18334 := 216
    this.f_NODE_18338 := 217
    this.f_PARAM_NODE_18346 := 218
    this.f_NODE_18350 := 219
    this.f_PARAM_NODE_18358 := 220
    this.f_NODE_18362 := 221
    this.f_PARAM_NODE_18370 := 222
    this.f_NODE_18375 := 223
    this.f_NODE_18380 := 224
    this.f_NODE_18397 := 225
    this.f_NODE_18402 := 226
    this.f_PARAM_NODE_18410 := 227
    this.f_PARAM_NODE_18413 := 228
    this.f_PARAM_NODE_18416 := 229
    this.f_NODE_18420 := 230
    this.f_PARAM_NODE_18428 := 231
    this.f_PARAM_NODE_18431 := 232
    this.f_PARAM_NODE_18434 := 233
    this.f_NODE_18438 := 234
    this.f_PARAM_NODE_18446 := 235
    this.f_PARAM_NODE_18449 := 236
    this.f_PARAM_NODE_18452 := 237
    this.f_NODE_18456 := 238
    this.f_NODE_18461 := 239
    this.f_NODE_18463 := 240
    this.f_NODE_18481 := 241
    this.f_NODE_18506 := 242
    this.f_PARAM_NODE_18514 := 243
    this.f_PARAM_NODE_18516 := 244
    this.f_PARAM_NODE_18519 := 245
    this.f_PARAM_NODE_18522 := 246
    this.f_PARAM_NODE_18525 := 247
    this.f_NODE_18528 := 248
    this.f_PARAM_NODE_18536 := 249
    this.f_PARAM_NODE_18539 := 250
    this.f_PARAM_NODE_18542 := 251
    this.f_NODE_18551 := 252
    this.f_NODE_</xsl:text><xsl:value-of select="$node18556"/><xsl:text> := 253
    this.f_PARAM_NODE_18564 := 254
    this.f_PARAM_NODE_18567 := 255
    this.f_PARAM_NODE_18570 := 256
    this.f_NODE_18574 := 257
    this.f_PARAM_NODE_18582 := 258
    this.f_PARAM_NODE_18585 := 259
    this.f_PARAM_NODE_18588 := 260
    this.f_NODE_18592 := 261
    this.f_PARAM_NODE_18600 := 262
    this.f_PARAM_NODE_18603 := 263
    this.f_PARAM_NODE_18606 := 264
    this.f_NODE_18610 := 265
    this.f_NODE_18615 := 266
    this.f_NODE_18617 := 267
    this.f_NODE_18635 := 268
    this.f_NODE_18660 := 269
    this.f_PARAM_NODE_18668 := 270
    this.f_PARAM_NODE_18670 := 271
    this.f_PARAM_NODE_18673 := 272
    this.f_PARAM_NODE_18676 := 273
    this.f_PARAM_NODE_18679 := 274
    this.f_NODE_18682 := 275
    this.f_PARAM_NODE_18690 := 276
    this.f_PARAM_NODE_18693 := 277
    this.f_PARAM_NODE_18696 := 278
    this.f_NODE_18701 := 279
    this.f_NODE_18711 := 280
    this.f_NODE_18716 := 281
    this.f_PARAM_NODE_18724 := 282
    this.f_PARAM_NODE_18727 := 283
    this.f_PARAM_NODE_18730 := 284
    this.f_NODE_18734 := 285
    this.f_PARAM_NODE_18742 := 286
    this.f_PARAM_NODE_</xsl:text><xsl:value-of select="$node18745"/><xsl:text> := 287
    this.f_PARAM_NODE_18748 := 288
    this.f_NODE_18752 := 289
    this.f_PARAM_NODE_18760 := 290
    this.f_PARAM_NODE_18763 := 291
    this.f_PARAM_NODE_18766 := 292
    this.f_NODE_18770 := 293
    this.f_NODE_18775 := 294
    this.f_NODE_18777 := 295
    this.f_NODE_18795 := 296
    this.f_NODE_</xsl:text><xsl:value-of select="$node18820"/><xsl:text> := 297
    this.f_PARAM_NODE_18828 := 298
    this.f_PARAM_NODE_</xsl:text><xsl:value-of select="$node18830"/><xsl:text> := 299
    this.f_PARAM_NODE_18833 := 300
    this.f_PARAM_NODE_18836 := 301
    this.f_PARAM_NODE_18839 := 302
    this.f_NODE_18842 := 303
    this.f_PARAM_NODE_18850 := 304
    this.f_PARAM_NODE_18853 := 305
    this.f_PARAM_NODE_18856 := 306
    this.f_NODE_18860 := 307
    this.f_PARAM_NODE_18868 := 308
    this.f_PARAM_NODE_18870 := 309
    this.f_PARAM_NODE_18873 := 310
    this.f_PARAM_NODE_18876 := 311
    this.f_PARAM_NODE_18879 := 312
    this.f_PARAM_NODE_18882 := 313
    this.f_NODE_18890 := 314
    this.f_NODE_18895 := 315
    this.f_PARAM_NODE_18903 := 316
    this.f_PARAM_NODE_18905 := 317
    this.f_NODE_18909 := 318
    this.f_PARAM_NODE_18917 := 319
    this.f_PARAM_NODE_18919 := 320
    this.f_PARAM_NODE_18922 := 321
    this.f_PARAM_NODE_18925 := 322
    this.f_PARAM_NODE_18928 := 323
    this.f_PARAM_NODE_18931 := 324
    this.f_NODE_18935 := 325
    this.f_NODE_18965 := 326
    this.f_NODE_18970 := 327
    this.f_NODE_18975 := 328
    this.f_NODE_18993 := 329
    this.f_PARAM_NODE_19001 := 330
    this.f_PARAM_NODE_19004 := 331
    this.f_PARAM_NODE_19007 := 332
    this.f_NODE_19011 := 333
    this.f_PARAM_NODE_19019 := 334
    this.f_PARAM_NODE_19022 := 335
    this.f_PARAM_NODE_19025 := 336
    this.f_NODE_19029 := 337
    this.f_NODE_19034 := 338
    this.f_NODE_19052 := 339
    this.f_PARAM_NODE_19060 := 340
    this.f_PARAM_NODE_19063 := 341
    this.f_PARAM_NODE_19066 := 342
    this.f_NODE_19072 := 343
    this.f_NODE_19077 := 344
    this.f_NODE_19095 := 345
    this.f_PARAM_NODE_19103 := 346
    this.f_PARAM_NODE_19106 := 347
    this.f_PARAM_NODE_19109 := 348
    this.f_NODE_19113 := 349
    this.f_PARAM_NODE_19121 := 350
    this.f_PARAM_NODE_19124 := 351
    this.f_PARAM_NODE_19127 := 352
    this.f_NODE_19136 := 353
    this.f_NODE_19166 := 354
    this.f_NODE_19171 := 355
    this.f_NODE_19190 := 356
    this.f_PARAM_NODE_19198 := 357
    this.f_PARAM_NODE_19201 := 358
    this.f_NODE_19206 := 359
    this.f_NODE_19236 := 360
    this.f_NODE_19241 := 361
    this.f_NODE_19259 := 362
    this.f_PARAM_NODE_19267 := 363
    this.f_PARAM_NODE_19270 := 364
    this.f_PARAM_NODE_19273 := 365
    this.f_NODE_19277 := 366
    this.f_PARAM_NODE_19285 := 367
    this.f_PARAM_NODE_19288 := 368
    this.f_PARAM_NODE_19291 := 369
    this.f_NODE_19296 := 370
    this.f_NODE_19301 := 371
    this.f_NODE_19319 := 372
    this.f_PARAM_NODE_19327 := 373
    this.f_PARAM_NODE_19330 := 374
    this.f_PARAM_NODE_19333 := 375
    this.f_NODE_19337 := 376
    this.f_PARAM_NODE_19345 := 377
    this.f_PARAM_NODE_19348 := 378
    this.f_PARAM_NODE_19351 := 379
    this.f_NODE_19356 := 380
    this.f_NODE_19361 := 381
    this.f_NODE_19379 := 382
    this.f_PARAM_NODE_19387 := 383
    this.f_PARAM_NODE_19390 := 384
    this.f_PARAM_NODE_19393 := 385
    this.f_NODE_19397 := 386
    this.f_PARAM_NODE_19405 := 387
    this.f_PARAM_NODE_19408 := 388
    this.f_PARAM_NODE_19411 := 389
    this.f_NODE_19416 := 390
    this.f_NODE_19421 := 391
    this.f_NODE_19439 := 392
    this.f_PARAM_NODE_</xsl:text><xsl:value-of select="$node19447"/><xsl:text> := 393
    this.f_PARAM_NODE_19450 := 394
    this.f_PARAM_NODE_19453 := 395
    this.f_NODE_19457 := 396
    this.f_PARAM_NODE_19465 := 397
    this.f_PARAM_NODE_19468 := 398
    this.f_PARAM_NODE_19471 := 399
    this.f_NODE_19476 := 400
    this.f_NODE_19481 := 401
    this.f_NODE_19499 := 402
    this.f_PARAM_NODE_</xsl:text><xsl:value-of select="$node19507"/><xsl:text> := 403
    this.f_PARAM_NODE_19510 := 404
    this.f_PARAM_NODE_19513 := 405
    this.f_NODE_19517 := 406
    this.f_PARAM_NODE_19525 := 407
    this.f_PARAM_NODE_19528 := 408
    this.f_PARAM_NODE_</xsl:text><xsl:value-of select="$node19531"/><xsl:text> := 409
    this.f_NODE_</xsl:text><xsl:value-of select="$node19536"/><xsl:text> := 410
    this.f_NODE_19559 := 411
    this.f_NODE_19564 := 412
    this.f_NODE_19578 := 413
    this.f_PARAM_NODE_19586 := 414
    this.f_PARAM_NODE_19588 := 415
    this.f_NODE_19592 := 416
    this.f_PARAM_NODE_19600 := 417
    this.f_PARAM_NODE_</xsl:text><xsl:value-of select="$node19603"/><xsl:text> := 418
    this.f_NODE_19606 := 419
    this.f_PARAM_NODE_19614 := 420
    this.f_PARAM_NODE_19617 := 421
    this.f_NODE_19620 := 422
    this.f_PARAM_NODE_19628 := 423
    this.f_PARAM_NODE_19631 := 424
    this.f_NODE_19634 := 425
    this.f_PARAM_NODE_19642 := 426
    this.f_PARAM_NODE_19645 := 427
    this.f_PARAM_NODE_19648 := 428
    this.f_NODE_19652 := 429
    this.f_NODE_19657 := 430
    this.f_NODE_19676 := 431
    this.f_NODE_19681 := 432
    this.f_NODE_19699 := 433
    this.f_PARAM_NODE_19707 := 434
    this.f_PARAM_NODE_</xsl:text><xsl:value-of select="$node19710"/><xsl:text> := 435
    this.f_PARAM_NODE_19713 := 436
    this.f_NODE_19719 := 437
    this.f_NODE_19724 := 438
    this.f_NODE_19743 := 439
    this.f_NODE_19748 := 440
    this.f_NODE_</xsl:text><xsl:value-of select="$node19766"/><xsl:text> := 441
    this.f_PARAM_NODE_19774 := 442
    this.f_PARAM_NODE_19777 := 443
    this.f_PARAM_NODE_</xsl:text><xsl:value-of select="$node19780"/><xsl:text> := 444
    this.f_NODE_19786 := 445
    this.f_NODE_19791 := 446
    this.f_NODE_19810 := 447
    this.f_NODE_19815 := 448
    this.f_NODE_19833 := 449
    this.f_PARAM_NODE_19841 := 450
    this.f_PARAM_NODE_19843 := 451
    this.f_PARAM_NODE_19846 := 452
    this.f_PARAM_NODE_19849 := 453
    this.f_PARAM_NODE_19852 := 454
    this.f_NODE_19855 := 455
    this.f_PARAM_NODE_19863 := 456
    this.f_PARAM_NODE_</xsl:text><xsl:value-of select="$node19865"/><xsl:text> := 457
    this.f_PARAM_NODE_19868 := 458
    this.f_PARAM_NODE_19871 := 459
    this.f_PARAM_NODE_19874 := 460
    this.f_PARAM_NODE_19877 := 461
    this.f_NODE_19883 := 462
    this.f_NODE_19906 := 463
    this.f_NODE_19911 := 464
    this.f_NODE_19925 := 465
    this.f_NODE_19930 := 466
    this.f_NODE_19948 := 467
    this.f_PARAM_NODE_19956 := 468
    this.f_PARAM_NODE_19959 := 469
    this.f_PARAM_NODE_19962 := 470
    this.f_NODE_19968 := 471
    this.f_NODE_19973 := 472
    this.f_NODE_19987 := 473
    this.f_NODE_19992 := 474
    this.f_NODE_20010 := 475
    this.f_PARAM_NODE_20018 := 476
    this.f_PARAM_NODE_20021 := 477
    this.f_PARAM_NODE_20024 := 478
    this.f_NODE_20030 := 479
</xsl:text>
</xsl:template>

<xsl:template name="fragment4">
<xsl:text>    this.f_NODE_20035 := 480
    this.f_NODE_20049 := 481
    this.f_NODE_20054 := 482
    this.f_NODE_20072 := 483
    this.f_PARAM_NODE_20080 := 484
    this.f_PARAM_NODE_20082 := 485
    this.f_PARAM_NODE_20085 := 486
    this.f_PARAM_NODE_20088 := 487
    this.f_PARAM_NODE_20091 := 488
    this.f_NODE_20094 := 489
    this.f_PARAM_NODE_20102 := 490
    this.f_PARAM_NODE_20104 := 491
    this.f_PARAM_NODE_20107 := 492
    this.f_PARAM_NODE_20110 := 493
    this.f_PARAM_NODE_</xsl:text><xsl:value-of select="$node20113"/><xsl:text> := 494
    this.f_PARAM_NODE_20116 := 495
    this.f_NODE_20121 := 496
    this.f_NODE_20144 := 497
    this.f_NODE_20149 := 498
    this.f_NODE_20168 := 499
    this.f_PARAM_NODE_20176 := 500
    this.f_PARAM_NODE_20179 := 501
    this.f_NODE_20182 := 502
    this.f_PARAM_NODE_20190 := 503
    this.f_PARAM_NODE_20193 := 504
    this.f_NODE_20196 := 505
    this.f_PARAM_NODE_20204 := 506
    this.f_PARAM_NODE_20207 := 507
    this.f_PARAM_NODE_20210 := 508
    this.f_NODE_</xsl:text><xsl:value-of select="$node20214"/><xsl:text> := 509
    this.f_PARAM_NODE_20222 := 510
    this.f_PARAM_NODE_20225 := 511
    this.f_PARAM_NODE_20228 := 512
    this.f_NODE_20232 := 513
    this.f_PARAM_NODE_20240 := 514
    this.f_PARAM_NODE_20242 := 515
    this.f_PARAM_NODE_20245 := 516
    this.f_PARAM_NODE_20248 := 517
    this.f_PARAM_NODE_20251 := 518
    this.f_PARAM_NODE_20254 := 519
    this.f_NODE_20258 := 520
    this.f_NODE_20263 := 521
    this.f_NODE_20282 := 522
    this.f_PARAM_NODE_20290 := 523
    this.f_PARAM_NODE_20293 := 524
    this.f_NODE_20296 := 525
    this.f_PARAM_NODE_20304 := 526
    this.f_PARAM_NODE_20307 := 527
    this.f_NODE_</xsl:text><xsl:value-of select="$node20310"/><xsl:text> := 528
    this.f_PARAM_NODE_20318 := 529
    this.f_PARAM_NODE_20321 := 530
    this.f_PARAM_NODE_20324 := 531
    this.f_NODE_20328 := 532
    this.f_PARAM_NODE_20336 := 533
    this.f_PARAM_NODE_20338 := 534
    this.f_PARAM_NODE_20341 := 535
    this.f_PARAM_NODE_20344 := 536
    this.f_PARAM_NODE_20347 := 537
    this.f_PARAM_NODE_20350 := 538
    this.f_NODE_20354 := 539
    this.f_NODE_20359 := 540
    this.f_NODE_20378 := 541
    this.f_PARAM_NODE_20386 := 542
    this.f_PARAM_NODE_20389 := 543
    this.f_NODE_20392 := 544
    this.f_PARAM_NODE_20400 := 545
    this.f_PARAM_NODE_</xsl:text><xsl:value-of select="$node20403"/><xsl:text> := 546
    this.f_NODE_20406 := 547
    this.f_PARAM_NODE_20414 := 548
    this.f_PARAM_NODE_20416 := 549
    this.f_PARAM_NODE_20419 := 550
    this.f_PARAM_NODE_20422 := 551
    this.f_PARAM_NODE_20425 := 552
    this.f_PARAM_NODE_20428 := 553
    this.f_NODE_20432 := 554
    this.f_NODE_20437 := 555
    this.f_PARAM_NODE_20445 := 556
    this.f_PARAM_NODE_20448 := 557
    this.f_PARAM_NODE_20451 := 558
    this.f_NODE_20455 := 559
    this.f_NODE_20460 := 560
    this.f_NODE_20478 := 561
    this.f_PARAM_NODE_20486 := 562
    this.f_PARAM_NODE_20489 := 563
    this.f_NODE_20497 := 564
    this.f_NODE_20520 := 565
    this.f_NODE_20525 := 566
    this.f_PARAM_NODE_20533 := 567
    this.f_PARAM_NODE_20536 := 568
    this.f_PARAM_NODE_20539 := 569
    this.f_NODE_20543 := 570
    this.f_NODE_20548 := 571
    this.f_NODE_20566 := 572
    this.f_PARAM_NODE_20574 := 573
    this.f_PARAM_NODE_</xsl:text><xsl:value-of select="$node20577"/><xsl:text> := 574
    this.f_NODE_20580 := 575
    this.f_PARAM_NODE_20588 := 576
    this.f_PARAM_NODE_20591 := 577
    this.f_PARAM_NODE_20594 := 578
    this.f_NODE_20603 := 579
    this.f_NODE_20608 := 580
    this.f_NODE_20627 := 581
    this.f_PARAM_NODE_20635 := 582
    this.f_PARAM_NODE_20638 := 583
    this.f_NODE_20641 := 584
    this.f_PARAM_NODE_20649 := 585
    this.f_PARAM_NODE_20652 := 586
    this.f_NODE_20655 := 587
    this.f_PARAM_NODE_20663 := 588
    this.f_PARAM_NODE_20666 := 589
    this.f_PARAM_NODE_20669 := 590
    this.f_NODE_20673 := 591
    this.f_PARAM_NODE_20681 := 592
    this.f_PARAM_NODE_</xsl:text><xsl:value-of select="$node20683"/><xsl:text> := 593
    this.f_PARAM_NODE_20686 := 594
    this.f_PARAM_NODE_20689 := 595
    this.f_PARAM_NODE_20692 := 596
    this.f_PARAM_NODE_20695 := 597
    this.f_NODE_20699 := 598
    this.f_NODE_20722 := 599
    this.f_NODE_20727 := 600
    this.f_NODE_20744 := 601
    this.f_NODE_20749 := 602
    this.f_NODE_20767 := 603
    this.f_PARAM_NODE_20775 := 604
    this.f_PARAM_NODE_20777 := 605
    this.f_PARAM_NODE_20780 := 606
    this.f_PARAM_NODE_20783 := 607
    this.f_PARAM_NODE_20786 := 608
    this.f_NODE_20789 := 609
    this.f_PARAM_NODE_20797 := 610
    this.f_PARAM_NODE_20799 := 611
    this.f_NODE_20805 := 612
    this.f_NODE_20810 := 613
    this.f_PARAM_NODE_20818 := 614
    this.f_PARAM_NODE_20821 := 615
    this.f_PARAM_NODE_20824 := 616
    this.f_NODE_20828 := 617
    this.f_NODE_20833 := 618
    this.f_NODE_20847 := 619
    this.f_PARAM_NODE_20855 := 620
    this.f_PARAM_NODE_20857 := 621
    this.f_PARAM_NODE_20860 := 622
    this.f_PARAM_NODE_20863 := 623
    this.f_PARAM_NODE_20866 := 624
    this.f_PARAM_NODE_</xsl:text><xsl:value-of select="$node20869"/><xsl:text> := 625
    this.f_NODE_20877 := 626
    this.f_NODE_20882 := 627
    this.f_NODE_20901 := 628
    this.f_PARAM_NODE_20909 := 629
    this.f_PARAM_NODE_20912 := 630
    this.f_NODE_20915 := 631
    this.f_PARAM_NODE_20923 := 632
    this.f_PARAM_NODE_20926 := 633
    this.f_NODE_20929 := 634
    this.f_PARAM_NODE_20937 := 635
    this.f_PARAM_NODE_20940 := 636
    this.f_PARAM_NODE_20943 := 637
    this.f_NODE_20947 := 638
    this.f_PARAM_NODE_</xsl:text><xsl:value-of select="$node20955"/><xsl:text> := 639
    this.f_PARAM_NODE_20958 := 640
    this.f_PARAM_NODE_20961 := 641
    this.f_NODE_20965 := 642
    this.f_PARAM_NODE_20973 := 643
    this.f_PARAM_NODE_20975 := 644
    this.f_PARAM_NODE_20978 := 645
    this.f_PARAM_NODE_20981 := 646
    this.f_PARAM_NODE_20984 := 647
    this.f_PARAM_NODE_20987 := 648
    this.f_NODE_20991 := 649
    this.f_NODE_21014 := 650
    this.f_NODE_21019 := 651
    this.f_NODE_21037 := 652
    this.f_PARAM_NODE_21045 := 653
    this.f_PARAM_NODE_21047 := 654
    this.f_PARAM_NODE_21050 := 655
    this.f_NODE_</xsl:text><xsl:value-of select="$node21053"/><xsl:text> := 656
    this.f_PARAM_NODE_21061 := 657
    this.f_PARAM_NODE_21064 := 658
    this.f_PARAM_NODE_21067 := 659
    this.f_NODE_21072 := 660
    this.f_NODE_21095 := 661
    this.f_NODE_21100 := 662
    this.f_PARAM_NODE_21108 := 663
    this.f_PARAM_NODE_21111 := 664
    this.f_PARAM_NODE_21114 := 665
    this.f_NODE_</xsl:text><xsl:value-of select="$node21119"/><xsl:text> := 666
    this.f_NODE_21142 := 667
    this.f_NODE_21172 := 668
    this.f_NODE_21177 := 669
    this.f_NODE_21179 := 670
    this.f_NODE_21198 := 671
    this.f_NODE_21224 := 672
    this.f_PARAM_NODE_21232 := 673
    this.f_PARAM_NODE_21234 := 674
    this.f_PARAM_NODE_21237 := 675
    this.f_NODE_21241 := 676
    this.f_NODE_21267 := 677
    this.f_NODE_21272 := 678
    this.f_PARAM_NODE_21280 := 679
    this.f_PARAM_NODE_21283 := 680
    this.f_PARAM_NODE_21286 := 681
    this.f_NODE_21290 := 682
    this.f_PARAM_NODE_21298 := 683
    this.f_PARAM_NODE_21301 := 684
    this.f_PARAM_NODE_21304 := 685
    this.f_NODE_22250 := 686
    this.f_NODE_22255 := 687
    this.f_NODE_22266 := 688
    this.f_PARAM_NODE_22274 := 689
    this.f_PARAM_NODE_22277 := 690
    this.f_PARAM_NODE_22280 := 691
    this.f_NODE_22284 := 692
    this.f_PARAM_NODE_22292 := 693
    this.f_PARAM_NODE_22295 := 694
    this.f_PARAM_NODE_22298 := 695
    this.f_NODE_22302 := 696
    this.f_PARAM_NODE_22310 := 697
    this.f_PARAM_NODE_22313 := 698
    this.f_PARAM_NODE_22316 := 699
    this.f_NODE_22320 := 700
    this.f_PARAM_NODE_22328 := 701
    this.f_PARAM_NODE_22331 := 702
    this.f_PARAM_NODE_22334 := 703
    this.f_NODE_22338 := 704
    this.f_PARAM_NODE_22346 := 705
    this.f_PARAM_NODE_22349 := 706
    this.f_PARAM_NODE_22352 := 707
    this.f_NODE_22357 := 708
    this.f_NODE_22387 := 709
    this.f_NODE_22392 := 710
    this.f_NODE_22406 := 711
    this.f_PARAM_NODE_22414 := 712
    this.f_PARAM_NODE_22416 := 713
    this.f_PARAM_NODE_22419 := 714
    this.f_NODE_22424 := 715
    this.f_NODE_22429 := 716
    this.f_NODE_22440 := 717
    this.f_PARAM_NODE_22448 := 718
    this.f_PARAM_NODE_22450 := 719
    this.f_PARAM_NODE_22453 := 720
    this.f_MAX_NODES := 721
    this.f_nodeArray := jr_newObjArray(this.f_MAX_NODES)
    this.f_channelSoundArray := jr_newObjArray(16)
    this.f_SPRITE := jr_str("Sprite")
    this.f_TEXTOBJECT__TEXT := jr_str("TextObject::Text")
    this.f_eventListenerInterfaceLastPoint := GDMotionGestureEventListener__sget_NULL_GD_MOTION_GESTURE_EVENT_LISTENER()
    this.f_scoreLong := 0
    this.f_difficultyNominator := 1000
    this.f_defaultDenominator := 1000
    this.f_controlsTimeoutTime := (-1)
    this.f_player_hold_num0_key := jgetf_EMPTY_STRING__cStringUtil(this.f_stringUtil)
    this.f_player_turnright_key := jgetf_EMPTY_STRING__cStringUtil(this.f_stringUtil)
    this.f_player_turnleft_key := jgetf_EMPTY_STRING__cStringUtil(this.f_stringUtil)
    this.f_tempGameLayerArray := jr_newObjArray(51)
    this.f_creationIndex := jr_newIntArray(26)
END GDGameGlobals__initFields;
PROCEDURE GDGameGlobals__s_getInstance_0__p*(): Object;
BEGIN
    GDGameGlobals__clinit()
        RETURN GDGameGlobals__sget_instance()
    RETURN NIL
END GDGameGlobals__s_getInstance_0__p;
PROCEDURE GDGameGlobals__init_0__p*(this: GDGameGlobals);
  VAR
    l_size: INT32
    l_index: INT32
    l_layerManagerEventHandler: Object
BEGIN
    GDGlobals__init_0__h(this)
    GDGameGlobals__initFields(this)
        jm_putF_3__hTOT__cLogUtil(this.f_logUtil, jgetf_START__cCommonStrings(this.f_commonStrings), this, jgetf_CONSTRUCTOR__cCommonStrings(this.f_commonStrings))
        l_size := jr_alen(this.f_channelSoundArray)
        l_index := 0
        WHILE (l_index &lt; l_size) DO
            this.f_channelSoundArray.a[l_index] := BasicArrayListD__new_0__h()
            l_index := l_index + 1
        END
        l_layerManagerEventHandler := LayerManagerEventHandler__s_getInstance_0__h()
        (* local class GlobalsLayerManagerEventListener *)
        this.f_layerManagerEventListener := GlobalsLayerManagerEventListener__new_1__hO(this)
        jm_addListener_1__hO__cLayerManagerEventHandler(l_layerManagerEventHandler, this.f_layerManagerEventListener)
        jm_putF_3__hTOT__cLogUtil(this.f_logUtil, jgetf_END__cCommonStrings(this.f_commonStrings), this, jgetf_CONSTRUCTOR__cCommonStrings(this.f_commonStrings))
END GDGameGlobals__init_0__p;
PROCEDURE GDGameGlobals__new_0__p*(): Object;
  VAR this: GDGameGlobals
BEGIN
    GDGameGlobals__clinit()
    NEW(this)
    GDGameGlobals__init_0__p(this)
    RETURN this
END GDGameGlobals__new_0__p;
(*jparams GDGameGlobals__m_layerManagerEventListenerRemove_1__pO_rV AllBinaryLayer*)
PROCEDURE (this: GDGameGlobals) m_layerManagerEventListenerRemove_1__pO_rV*(l_layerInterface: Object);
</xsl:text>
</xsl:template>

<xsl:template name="fragment5">
<xsl:text>BEGIN
END m_layerManagerEventListenerRemove_1__pO_rV;
PROCEDURE (this: GDGameGlobals) m_reset_0__p_rV*();
BEGIN
END m_reset_0__p_rV;
(*jparams GDGameGlobals__m_VariableString_1__pT_rT String*)
PROCEDURE (this: GDGameGlobals) m_VariableString_1__pT_rT*(l_string: Object): Object;
BEGIN
        RETURN l_string
    RETURN NIL
END m_VariableString_1__pT_rT;

(*jclass GlobalsLayerManagerEventListener extends LayerManagerEventListener*)
(*jouter GlobalsLayerManagerEventListener GDGameGlobals static*)
TYPE
  GlobalsLayerManagerEventListener* = POINTER TO RECORD (LayerManagerEventListener)
    f_gdGameGlobals*: Object
  END
VAR
  GlobalsLayerManagerEventListener__sinit: BOOLEAN
PROCEDURE GlobalsLayerManagerEventListener__clinit*();
BEGIN
    IF GlobalsLayerManagerEventListener__sinit THEN RETURN END
    GlobalsLayerManagerEventListener__sinit := TRUE
    LayerManagerEventListener__clinit()
END GlobalsLayerManagerEventListener__clinit;
PROCEDURE GlobalsLayerManagerEventListener__initFields*(this: GlobalsLayerManagerEventListener);
BEGIN
END GlobalsLayerManagerEventListener__initFields;
PROCEDURE GlobalsLayerManagerEventListener__init_1__pO*(this: GlobalsLayerManagerEventListener; l_gdGameGlobals: Object);
BEGIN
    LayerManagerEventListener__init_0__h(this)
    GlobalsLayerManagerEventListener__initFields(this)
                this.f_gdGameGlobals := l_gdGameGlobals
END GlobalsLayerManagerEventListener__init_1__pO;
PROCEDURE GlobalsLayerManagerEventListener__new_1__pO*(l_gdGameGlobals: Object): Object;
  VAR this: GlobalsLayerManagerEventListener
BEGIN
    GlobalsLayerManagerEventListener__clinit()
    NEW(this)
    GlobalsLayerManagerEventListener__init_1__pO(this, l_gdGameGlobals)
    RETURN this
END GlobalsLayerManagerEventListener__new_1__pO;
(*jparams GlobalsLayerManagerEventListener__m_onDeleteLayerManagerEvent_1__pO_rV LayerManagerEvent*)
PROCEDURE (this: GlobalsLayerManagerEventListener) m_onDeleteLayerManagerEvent_1__pO_rV*(l_layerManagerEvent: Object);
  VAR
    l_layerInterface: Object
BEGIN
                l_layerInterface := jm_getLayerInterface_0__h__cLayerManagerEvent(l_layerManagerEvent)
                jm_layerManagerEventListenerRemove_1__hO__cGDGameGlobals(this.f_gdGameGlobals, l_layerInterface)
END m_onDeleteLayerManagerEvent_1__pO_rV;

</xsl:text>
</xsl:template>
</xsl:stylesheet>
