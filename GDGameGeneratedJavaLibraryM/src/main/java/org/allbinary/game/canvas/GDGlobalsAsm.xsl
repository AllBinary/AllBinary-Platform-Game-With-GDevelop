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
<xsl:when test="true()"><xsl:call-template name="fragment0"/><xsl:call-template name="fragment1"/><xsl:call-template name="fragment2"/><xsl:call-template name="fragment3"/><xsl:call-template name="fragment4"/><xsl:call-template name="fragment5"/><xsl:call-template name="fragment6"/><xsl:call-template name="fragment7"/><xsl:call-template name="fragment8"/><xsl:call-template name="fragment9"/><xsl:call-template name="fragment10"/><xsl:call-template name="fragment11"/><xsl:call-template name="fragment12"/><xsl:call-template name="fragment13"/><xsl:call-template name="fragment14"/><xsl:call-template name="fragment15"/><xsl:call-template name="fragment16"/><xsl:call-template name="fragment17"/><xsl:call-template name="fragment18"/><xsl:call-template name="fragment19"/><xsl:call-template name="fragment20"/><xsl:call-template name="fragment21"/><xsl:call-template name="fragment22"/><xsl:call-template name="fragment23"/><xsl:call-template name="fragment24"/><xsl:call-template name="fragment25"/><xsl:call-template name="fragment26"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDGlobals</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>;game
; Generated Code Do Not Modify
; jpackage org.allbinary.game.canvas

; jclass GDGameGlobals extends GDGlobals
; jfield GDGameGlobals logUtil stringUtil basicColorUtil smallBasicColorCacheFactory gameLayerStrings highScoresHelper NODE_106 NODE_7074 NODE_</xsl:text><xsl:value-of select="$node17091"/><xsl:text> NODE_</xsl:text><xsl:value-of select="$node17114"/><xsl:text> NODE_</xsl:text><xsl:value-of select="$node17119"/><xsl:text> NODE_</xsl:text><xsl:value-of select="$node17130"/><xsl:text> PARAM_NODE_17138 PARAM_NODE_17140 NODE_</xsl:text><xsl:value-of select="$node17144"/><xsl:text> PARAM_NODE_17152 PARAM_NODE_17154 NODE_</xsl:text><xsl:value-of select="$node17158"/><xsl:text> PARAM_NODE_17166 PARAM_NODE_17169 PARAM_NODE_17172 NODE_</xsl:text><xsl:value-of select="$node17176"/><xsl:text> PARAM_NODE_17184 PARAM_NODE_17187 PARAM_NODE_17190 NODE_</xsl:text><xsl:value-of select="$node17194"/><xsl:text> PARAM_NODE_17202 PARAM_NODE_17205 PARAM_NODE_17208 NODE_</xsl:text><xsl:value-of select="$node17212"/><xsl:text> PARAM_NODE_17220 PARAM_NODE_17223 PARAM_NODE_17226 NODE_</xsl:text><xsl:value-of select="$node17230"/><xsl:text> PARAM_NODE_17238 PARAM_NODE_17241 PARAM_NODE_17244 NODE_</xsl:text><xsl:value-of select="$node17248"/><xsl:text> PARAM_NODE_17256 PARAM_NODE_17259 PARAM_NODE_17262 NODE_</xsl:text><xsl:value-of select="$node17266"/><xsl:text> PARAM_NODE_17274 PARAM_NODE_17277 PARAM_NODE_17280 NODE_</xsl:text><xsl:value-of select="$node17284"/><xsl:text> PARAM_NODE_17292 PARAM_NODE_17295 PARAM_NODE_17298 NODE_</xsl:text><xsl:value-of select="$node17302"/><xsl:text> PARAM_NODE_17310 PARAM_NODE_17313 PARAM_NODE_17316 NODE_</xsl:text><xsl:value-of select="$node17320"/><xsl:text> PARAM_NODE_17328 PARAM_NODE_17331 PARAM_NODE_17334 NODE_</xsl:text><xsl:value-of select="$node17338"/><xsl:text> PARAM_NODE_17346 PARAM_NODE_17349 PARAM_NODE_17352 NODE_</xsl:text><xsl:value-of select="$node17356"/><xsl:text> NODE_</xsl:text><xsl:value-of select="$node17386"/><xsl:text> NODE_</xsl:text><xsl:value-of select="$node17416"/><xsl:text> NODE_</xsl:text><xsl:value-of select="$node17421"/><xsl:text> PARAM_NODE_17429 PARAM_NODE_17432 PARAM_NODE_17435 NODE_</xsl:text><xsl:value-of select="$node17439"/><xsl:text> PARAM_NODE_17447 PARAM_NODE_17450 PARAM_NODE_17453 NODE_</xsl:text><xsl:value-of select="$node17461"/><xsl:text> NODE_</xsl:text><xsl:value-of select="$node17466"/><xsl:text> PARAM_NODE_17474 PARAM_NODE_17477 PARAM_NODE_17480 NODE_</xsl:text><xsl:value-of select="$node17484"/><xsl:text> PARAM_NODE_17492 PARAM_NODE_17495 PARAM_NODE_17498 NODE_</xsl:text><xsl:value-of select="$node17506"/><xsl:text> NODE_</xsl:text><xsl:value-of select="$node17511"/><xsl:text> PARAM_NODE_17519 PARAM_NODE_17522 PARAM_NODE_17525 NODE_</xsl:text><xsl:value-of select="$node17529"/><xsl:text> PARAM_NODE_17537 PARAM_NODE_17540 PARAM_NODE_17543 NODE_</xsl:text><xsl:value-of select="$node17551"/><xsl:text> NODE_</xsl:text><xsl:value-of select="$node17556"/><xsl:text> PARAM_NODE_17564 PARAM_NODE_17567 PARAM_NODE_17570 NODE_</xsl:text><xsl:value-of select="$node17574"/><xsl:text> PARAM_NODE_17582 PARAM_NODE_17585 PARAM_NODE_17588 NODE_</xsl:text><xsl:value-of select="$node17596"/><xsl:text> NODE_</xsl:text><xsl:value-of select="$node17626"/><xsl:text> NODE_17634 PARAM_NODE_17642 PARAM_NODE_17644 PARAM_NODE_17647 PARAM_NODE_17650 PARAM_NODE_17653 NODE_17658 NODE_17688 NODE_17699 PARAM_NODE_17707 PARAM_NODE_17709 PARAM_NODE_17712 PARAM_NODE_17715 PARAM_NODE_17718 NODE_17722 NODE_17727 PARAM_NODE_17735 PARAM_NODE_17738 PARAM_NODE_17741 PARAM_NODE_17744 NODE_17748 PARAM_NODE_17756 PARAM_NODE_17759 PARAM_NODE_17762 PARAM_NODE_</xsl:text><xsl:value-of select="$node17765"/><xsl:text> NODE_17773 NODE_17778 PARAM_NODE_17786 PARAM_NODE_17789 PARAM_NODE_17792 NODE_17801 NODE_17831 NODE_</xsl:text><xsl:value-of select="$node17836"/><xsl:text> PARAM_NODE_17844 PARAM_NODE_17846 PARAM_NODE_17849 PARAM_NODE_17852 PARAM_NODE_17855 NODE_17859 NODE_17864 PARAM_NODE_17872 PARAM_NODE_17875 PARAM_NODE_17878 PARAM_NODE_17881 NODE_17885 PARAM_NODE_17893 PARAM_NODE_17896 PARAM_NODE_17899 PARAM_NODE_17902 NODE_17910 NODE_17915 PARAM_NODE_17923 PARAM_NODE_17926 PARAM_NODE_17929 NODE_17933 PARAM_NODE_17941 PARAM_NODE_17944 PARAM_NODE_17947 NODE_17956 NODE_17961 NODE_17979 NODE_17981 NODE_</xsl:text><xsl:value-of select="$node18005"/><xsl:text> PARAM_NODE_18013 PARAM_NODE_18015 PARAM_NODE_18018 PARAM_NODE_18021 PARAM_NODE_18024 NODE_18027 PARAM_NODE_18035 PARAM_NODE_18038 PARAM_NODE_18041 NODE_18045 PARAM_NODE_18053 PARAM_NODE_18055 PARAM_NODE_18058 PARAM_NODE_18061 PARAM_NODE_18064 NODE_18067 PARAM_NODE_18075 PARAM_NODE_18078 PARAM_NODE_18081 NODE_18085 PARAM_NODE_18093 PARAM_NODE_18095 PARAM_NODE_18098 PARAM_NODE_</xsl:text><xsl:value-of select="$node18101"/><xsl:text> PARAM_NODE_18104 NODE_18107 PARAM_NODE_18115 PARAM_NODE_18118 PARAM_NODE_18121 NODE_18127 NODE_18132 PARAM_NODE_18140 PARAM_NODE_18143 PARAM_NODE_18146 NODE_18150 PARAM_NODE_18158 PARAM_NODE_</xsl:text><xsl:value-of select="$node18161"/><xsl:text> PARAM_NODE_18164 NODE_18168 PARAM_NODE_18176 PARAM_NODE_</xsl:text><xsl:value-of select="$node18179"/><xsl:text> PARAM_NODE_18182 NODE_18188 NODE_18211 NODE_18241 NODE_18246 NODE_18264 PARAM_NODE_18272 PARAM_NODE_</xsl:text><xsl:value-of select="$node18275"/><xsl:text> PARAM_NODE_18278 NODE_18282 PARAM_NODE_18290 PARAM_NODE_</xsl:text><xsl:value-of select="$node18293"/><xsl:text> PARAM_NODE_18296 NODE_18301 NODE_18306 NODE_18324 PARAM_NODE_18332 PARAM_NODE_18334 NODE_18338 PARAM_NODE_18346 NODE_18350 PARAM_NODE_18358 NODE_18362 PARAM_NODE_18370 NODE_18375 NODE_18380 NODE_18397 NODE_18402 PARAM_NODE_18410 PARAM_NODE_18413 PARAM_NODE_18416 NODE_18420 PARAM_NODE_18428 PARAM_NODE_18431 PARAM_NODE_18434 NODE_18438 PARAM_NODE_18446 PARAM_NODE_18449 PARAM_NODE_18452 NODE_18456 NODE_18461 NODE_18463 NODE_18481 NODE_18506 PARAM_NODE_18514 PARAM_NODE_18516 PARAM_NODE_18519 PARAM_NODE_18522 PARAM_NODE_18525 NODE_18528 PARAM_NODE_18536 PARAM_NODE_18539 PARAM_NODE_18542 NODE_18551 NODE_</xsl:text><xsl:value-of select="$node18556"/><xsl:text> PARAM_NODE_18564 PARAM_NODE_18567 PARAM_NODE_18570 NODE_18574 PARAM_NODE_18582 PARAM_NODE_18585 PARAM_NODE_18588 NODE_18592 PARAM_NODE_18600 PARAM_NODE_18603 PARAM_NODE_18606 NODE_18610 NODE_18615 NODE_18617 NODE_18635 NODE_18660 PARAM_NODE_18668 PARAM_NODE_18670 PARAM_NODE_18673 PARAM_NODE_18676 PARAM_NODE_18679 NODE_18682 PARAM_NODE_18690 PARAM_NODE_18693 PARAM_NODE_18696 NODE_18701 NODE_18711 NODE_18716 PARAM_NODE_18724 PARAM_NODE_18727 PARAM_NODE_18730 NODE_18734 PARAM_NODE_18742 PARAM_NODE_</xsl:text><xsl:value-of select="$node18745"/><xsl:text> PARAM_NODE_18748 NODE_18752 PARAM_NODE_18760 PARAM_NODE_18763 PARAM_NODE_18766 NODE_18770 NODE_18775 NODE_18777 NODE_18795 NODE_</xsl:text><xsl:value-of select="$node18820"/><xsl:text> PARAM_NODE_18828 PARAM_NODE_</xsl:text><xsl:value-of select="$node18830"/><xsl:text> PARAM_NODE_18833 PARAM_NODE_18836 PARAM_NODE_18839 NODE_18842 PARAM_NODE_18850 PARAM_NODE_18853 PARAM_NODE_18856 NODE_18860 PARAM_NODE_18868 PARAM_NODE_18870 PARAM_NODE_18873 PARAM_NODE_18876 PARAM_NODE_18879 PARAM_NODE_18882 NODE_18890 NODE_18895 PARAM_NODE_18903 PARAM_NODE_18905 NODE_18909 PARAM_NODE_18917 PARAM_NODE_18919 PARAM_NODE_18922 PARAM_NODE_18925 PARAM_NODE_18928 PARAM_NODE_18931 NODE_18935 NODE_18965 NODE_18970 NODE_18975 NODE_18993 PARAM_NODE_19001 PARAM_NODE_19004 PARAM_NODE_19007 NODE_19011 PARAM_NODE_19019 PARAM_NODE_19022 PARAM_NODE_19025 NODE_19029 NODE_19034 NODE_19052 PARAM_NODE_19060 PARAM_NODE_19063 PARAM_NODE_19066 NODE_19072 NODE_19077 NODE_19095 PARAM_NODE_19103 PARAM_NODE_19106 PARAM_NODE_19109 NODE_19113 PARAM_NODE_19121 PARAM_NODE_19124 PARAM_NODE_19127 NODE_19136 NODE_19166 NODE_19171 NODE_19190 PARAM_NODE_19198 PARAM_NODE_19201 NODE_19206 NODE_19236 NODE_19241 NODE_19259 PARAM_NODE_19267 PARAM_NODE_19270 PARAM_NODE_19273 NODE_19277 PARAM_NODE_19285 PARAM_NODE_19288 PARAM_NODE_19291 NODE_19296 NODE_19301 NODE_19319 PARAM_NODE_19327 PARAM_NODE_19330 PARAM_NODE_19333 NODE_19337 PARAM_NODE_19345 PARAM_NODE_19348 PARAM_NODE_19351 NODE_19356 NODE_19361 NODE_19379 PARAM_NODE_19387 PARAM_NODE_19390 PARAM_NODE_19393 NODE_19397 PARAM_NODE_19405 PARAM_NODE_19408 PARAM_NODE_19411 NODE_19416 NODE_19421 NODE_19439 PARAM_NODE_</xsl:text><xsl:value-of select="$node19447"/><xsl:text> PARAM_NODE_19450 PARAM_NODE_19453 NODE_19457 PARAM_NODE_19465 PARAM_NODE_19468 PARAM_NODE_19471 NODE_19476 NODE_19481 NODE_19499 PARAM_NODE_</xsl:text><xsl:value-of select="$node19507"/><xsl:text> PARAM_NODE_19510 PARAM_NODE_19513 NODE_19517 PARAM_NODE_19525 PARAM_NODE_19528 PARAM_NODE_</xsl:text><xsl:value-of select="$node19531"/><xsl:text> NODE_</xsl:text><xsl:value-of select="$node19536"/><xsl:text> NODE_19559 NODE_19564 NODE_19578 PARAM_NODE_19586 PARAM_NODE_19588 NODE_19592 PARAM_NODE_19600 PARAM_NODE_</xsl:text><xsl:value-of select="$node19603"/><xsl:text> NODE_19606 PARAM_NODE_19614 PARAM_NODE_19617 NODE_19620 PARAM_NODE_19628 PARAM_NODE_19631 NODE_19634 PARAM_NODE_19642 PARAM_NODE_19645 PARAM_NODE_19648 NODE_19652 NODE_19657 NODE_19676 NODE_19681 NODE_19699 PARAM_NODE_19707 PARAM_NODE_</xsl:text><xsl:value-of select="$node19710"/><xsl:text> PARAM_NODE_19713 NODE_19719 NODE_19724 NODE_19743 NODE_19748 NODE_</xsl:text><xsl:value-of select="$node19766"/><xsl:text> PARAM_NODE_19774 PARAM_NODE_19777 PARAM_NODE_</xsl:text><xsl:value-of select="$node19780"/><xsl:text> NODE_19786 NODE_19791 NODE_19810 NODE_19815 NODE_19833 PARAM_NODE_19841 PARAM_NODE_19843 PARAM_NODE_19846 PARAM_NODE_19849 PARAM_NODE_19852 NODE_19855 PARAM_NODE_19863 PARAM_NODE_</xsl:text><xsl:value-of select="$node19865"/><xsl:text> PARAM_NODE_19868 PARAM_NODE_19871 PARAM_NODE_19874 PARAM_NODE_19877 NODE_19883 NODE_19906 NODE_19911 NODE_19925 NODE_19930 NODE_19948 PARAM_NODE_19956 PARAM_NODE_19959 PARAM_NODE_19962 NODE_19968 NODE_19973 NODE_19987 NODE_19992 NODE_20010 PARAM_NODE_20018 PARAM_NODE_20021 PARAM_NODE_20024 NODE_20030 NODE_20035 NODE_20049 NODE_20054 NODE_20072 PARAM_NODE_20080 PARAM_NODE_20082 PARAM_NODE_20085 PARAM_NODE_20088 PARAM_NODE_20091 NODE_20094 PARAM_NODE_20102 PARAM_NODE_20104 PARAM_NODE_20107 PARAM_NODE_20110 PARAM_NODE_</xsl:text><xsl:value-of select="$node20113"/><xsl:text> PARAM_NODE_20116 NODE_20121 NODE_20144 NODE_20149 NODE_20168 PARAM_NODE_20176 PARAM_NODE_20179 NODE_20182 PARAM_NODE_20190 PARAM_NODE_20193 NODE_20196 PARAM_NODE_20204 PARAM_NODE_20207 PARAM_NODE_20210 NODE_</xsl:text><xsl:value-of select="$node20214"/><xsl:text> PARAM_NODE_20222 PARAM_NODE_20225 PARAM_NODE_20228 NODE_20232 PARAM_NODE_20240 PARAM_NODE_20242 PARAM_NODE_20245 PARAM_NODE_20248 PARAM_NODE_20251 PARAM_NODE_20254 NODE_20258 NODE_20263 NODE_20282 PARAM_NODE_20290 PARAM_NODE_20293 NODE_20296 PARAM_NODE_20304 PARAM_NODE_20307 NODE_</xsl:text><xsl:value-of select="$node20310"/><xsl:text> PARAM_NODE_20318 PARAM_NODE_20321 PARAM_NODE_20324 NODE_20328 PARAM_NODE_20336 PARAM_NODE_20338 PARAM_NODE_20341 PARAM_NODE_20344 PARAM_NODE_20347 PARAM_NODE_20350 NODE_20354 NODE_20359 NODE_20378 PARAM_NODE_20386 PARAM_NODE_20389 NODE_20392 PARAM_NODE_20400 PARAM_NODE_</xsl:text><xsl:value-of select="$node20403"/><xsl:text> NODE_20406 PARAM_NODE_20414 PARAM_NODE_20416 PARAM_NODE_20419 PARAM_NODE_20422 PARAM_NODE_20425 PARAM_NODE_20428 NODE_20432 NODE_20437 PARAM_NODE_20445 PARAM_NODE_20448 PARAM_NODE_20451 NODE_20455 NODE_20460 NODE_20478 PARAM_NODE_20486 PARAM_NODE_20489 NODE_20497 NODE_20520 NODE_20525 PARAM_NODE_20533 PARAM_NODE_20536 PARAM_NODE_20539 NODE_20543 NODE_20548 NODE_20566 PARAM_NODE_20574 PARAM_NODE_</xsl:text><xsl:value-of select="$node20577"/><xsl:text> NODE_20580 PARAM_NODE_20588 PARAM_NODE_20591 PARAM_NODE_20594 NODE_20603 NODE_20608 NODE_20627 PARAM_NODE_20635 PARAM_NODE_20638 NODE_20641 PARAM_NODE_20649 PARAM_NODE_20652 NODE_20655 PARAM_NODE_20663 PARAM_NODE_20666 PARAM_NODE_20669 NODE_20673 PARAM_NODE_20681 PARAM_NODE_</xsl:text><xsl:value-of select="$node20683"/><xsl:text> PARAM_NODE_20686 PARAM_NODE_20689 PARAM_NODE_20692 PARAM_NODE_20695 NODE_20699 NODE_20722 NODE_20727 NODE_20744 NODE_20749 NODE_20767 PARAM_NODE_20775 PARAM_NODE_20777 PARAM_NODE_20780 PARAM_NODE_20783 PARAM_NODE_20786 NODE_20789 PARAM_NODE_20797 PARAM_NODE_20799 NODE_20805 NODE_20810 PARAM_NODE_20818 PARAM_NODE_20821 PARAM_NODE_20824 NODE_20828 NODE_20833 NODE_20847 PARAM_NODE_20855 PARAM_NODE_20857 PARAM_NODE_20860 PARAM_NODE_20863 PARAM_NODE_20866 PARAM_NODE_</xsl:text><xsl:value-of select="$node20869"/><xsl:text> NODE_20877 NODE_20882 NODE_20901 PARAM_NODE_20909 PARAM_NODE_20912 NODE_20915 PARAM_NODE_20923 PARAM_NODE_20926 NODE_20929 PARAM_NODE_20937 PARAM_NODE_20940 PARAM_NODE_20943 NODE_20947 PARAM_NODE_</xsl:text><xsl:value-of select="$node20955"/><xsl:text> PARAM_NODE_20958 PARAM_NODE_20961 NODE_20965 PARAM_NODE_20973 PARAM_NODE_20975 PARAM_NODE_20978 PARAM_NODE_20981 PARAM_NODE_20984 PARAM_NODE_20987 NODE_20991 NODE_21014 NODE_21019 NODE_21037 PARAM_NODE_21045 PARAM_NODE_21047 PARAM_NODE_21050 NODE_</xsl:text><xsl:value-of select="$node21053"/><xsl:text> PARAM_NODE_21061 PARAM_NODE_21064 PARAM_NODE_21067 NODE_21072 NODE_21095 NODE_21100 PARAM_NODE_21108 PARAM_NODE_21111 PARAM_NODE_21114 NODE_</xsl:text><xsl:value-of select="$node21119"/><xsl:text> NODE_21142 NODE_21172 NODE_21177 NODE_21179 NODE_21198 NODE_21224 PARAM_NODE_21232 PARAM_NODE_21234 PARAM_NODE_21237 NODE_21241 NODE_21267 NODE_21272 PARAM_NODE_21280 PARAM_NODE_21283 PARAM_NODE_21286 NODE_21290 PARAM_NODE_21298 PARAM_NODE_21301 PARAM_NODE_21304 NODE_22250 NODE_22255 NODE_22266 PARAM_NODE_22274 PARAM_NODE_22277 PARAM_NODE_22280 NODE_22284 PARAM_NODE_22292 PARAM_NODE_22295 PARAM_NODE_22298 NODE_22302 PARAM_NODE_22310 PARAM_NODE_22313 PARAM_NODE_22316 NODE_22320 PARAM_NODE_22328 PARAM_NODE_22331 PARAM_NODE_22334 NODE_22338 PARAM_NODE_22346 PARAM_NODE_22349 PARAM_NODE_22352 NODE_22357 NODE_22387 NODE_22392 NODE_22406 PARAM_NODE_22414 PARAM_NODE_22416 PARAM_NODE_22419 NODE_22424 NODE_22429 NODE_22440 PARAM_NODE_22448 PARAM_NODE_22450 PARAM_NODE_22453 MAX_NODES nodeArray channelSoundArray SPRITE TEXTOBJECT__TEXT eventListenerInterfaceLastPoint scoreLong difficultyNominator defaultDenominator controlsTimeoutTime player_hold_num0_key player_turnright_key player_turnleft_key tempGameLayerArray creationIndex layerManagerEventListener
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>; jreflect GDGameGlobals logUtil:20:LogUtil stringUtil:18:StringUtil basicColorUtil:18:BasicColorUtil smallBasicColorCacheFactory:18:SmallBasicColorCacheFactory gameLayerStrings:18:GDGameLayerStrings highScoresHelper:17:HighScoresHelperBase NODE_106:17:int NODE_7074:17:int NODE_</xsl:text><xsl:value-of select="$node17091"/><xsl:text>:17:int NODE_</xsl:text><xsl:value-of select="$node17114"/><xsl:text>:17:int NODE_</xsl:text><xsl:value-of select="$node17119"/><xsl:text>:17:int NODE_</xsl:text><xsl:value-of select="$node17130"/><xsl:text>:17:int PARAM_NODE_17138:16:int PARAM_NODE_17140:16:int NODE_</xsl:text><xsl:value-of select="$node17144"/><xsl:text>:17:int PARAM_NODE_17152:16:int PARAM_NODE_17154:16:int NODE_</xsl:text><xsl:value-of select="$node17158"/><xsl:text>:17:int PARAM_NODE_17166:16:int PARAM_NODE_17169:16:int PARAM_NODE_17172:16:int NODE_</xsl:text><xsl:value-of select="$node17176"/><xsl:text>:17:int PARAM_NODE_17184:16:int PARAM_NODE_17187:16:int PARAM_NODE_17190:16:int NODE_</xsl:text><xsl:value-of select="$node17194"/><xsl:text>:17:int PARAM_NODE_17202:16:int PARAM_NODE_17205:16:int PARAM_NODE_17208:16:int NODE_</xsl:text><xsl:value-of select="$node17212"/><xsl:text>:17:int PARAM_NODE_17220:16:int PARAM_NODE_17223:16:int PARAM_NODE_17226:16:int NODE_</xsl:text><xsl:value-of select="$node17230"/><xsl:text>:17:int PARAM_NODE_17238:16:int PARAM_NODE_17241:16:int PARAM_NODE_17244:16:int NODE_</xsl:text><xsl:value-of select="$node17248"/><xsl:text>:17:int PARAM_NODE_17256:16:int PARAM_NODE_17259:16:int PARAM_NODE_17262:16:int NODE_</xsl:text><xsl:value-of select="$node17266"/><xsl:text>:17:int PARAM_NODE_17274:16:int PARAM_NODE_17277:16:int PARAM_NODE_17280:16:int NODE_</xsl:text><xsl:value-of select="$node17284"/><xsl:text>:17:int PARAM_NODE_17292:16:int PARAM_NODE_17295:16:int PARAM_NODE_17298:16:int NODE_</xsl:text><xsl:value-of select="$node17302"/><xsl:text>:17:int PARAM_NODE_17310:16:int PARAM_NODE_17313:16:int PARAM_NODE_17316:16:int NODE_</xsl:text><xsl:value-of select="$node17320"/><xsl:text>:17:int PARAM_NODE_17328:16:int PARAM_NODE_17331:16:int PARAM_NODE_17334:16:int NODE_</xsl:text><xsl:value-of select="$node17338"/><xsl:text>:17:int PARAM_NODE_17346:16:int PARAM_NODE_17349:16:int PARAM_NODE_17352:16:int NODE_</xsl:text><xsl:value-of select="$node17356"/><xsl:text>:17:int NODE_</xsl:text><xsl:value-of select="$node17386"/><xsl:text>:17:int NODE_</xsl:text><xsl:value-of select="$node17416"/><xsl:text>:17:int NODE_</xsl:text><xsl:value-of select="$node17421"/><xsl:text>:17:int PARAM_NODE_17429:16:int PARAM_NODE_17432:16:int PARAM_NODE_17435:16:int NODE_</xsl:text><xsl:value-of select="$node17439"/><xsl:text>:17:int PARAM_NODE_17447:16:int PARAM_NODE_17450:16:int PARAM_NODE_17453:16:int NODE_</xsl:text><xsl:value-of select="$node17461"/><xsl:text>:17:int NODE_</xsl:text><xsl:value-of select="$node17466"/><xsl:text>:17:int PARAM_NODE_17474:16:int PARAM_NODE_17477:16:int PARAM_NODE_17480:16:int NODE_</xsl:text><xsl:value-of select="$node17484"/><xsl:text>:17:int PARAM_NODE_17492:16:int PARAM_NODE_17495:16:int PARAM_NODE_17498:16:int NODE_</xsl:text><xsl:value-of select="$node17506"/><xsl:text>:17:int NODE_</xsl:text><xsl:value-of select="$node17511"/><xsl:text>:17:int PARAM_NODE_17519:16:int PARAM_NODE_17522:16:int PARAM_NODE_17525:16:int NODE_</xsl:text><xsl:value-of select="$node17529"/><xsl:text>:17:int PARAM_NODE_17537:16:int PARAM_NODE_17540:16:int PARAM_NODE_17543:16:int NODE_</xsl:text><xsl:value-of select="$node17551"/><xsl:text>:17:int NODE_</xsl:text><xsl:value-of select="$node17556"/><xsl:text>:17:int PARAM_NODE_17564:16:int PARAM_NODE_17567:16:int PARAM_NODE_17570:16:int NODE_</xsl:text><xsl:value-of select="$node17574"/><xsl:text>:17:int PARAM_NODE_17582:16:int PARAM_NODE_17585:16:int PARAM_NODE_17588:16:int NODE_</xsl:text><xsl:value-of select="$node17596"/><xsl:text>:17:int NODE_</xsl:text><xsl:value-of select="$node17626"/><xsl:text>:17:int NODE_17634:17:int PARAM_NODE_17642:16:int PARAM_NODE_17644:16:int PARAM_NODE_17647:16:int PARAM_NODE_17650:16:int PARAM_NODE_17653:16:int NODE_17658:17:int NODE_17688:17:int NODE_17699:17:int PARAM_NODE_17707:16:int PARAM_NODE_17709:16:int PARAM_NODE_17712:16:int PARAM_NODE_17715:16:int PARAM_NODE_17718:16:int NODE_17722:17:int NODE_17727:17:int PARAM_NODE_17735:16:int PARAM_NODE_17738:16:int PARAM_NODE_17741:16:int PARAM_NODE_17744:16:int NODE_17748:17:int PARAM_NODE_17756:16:int PARAM_NODE_17759:16:int PARAM_NODE_17762:16:int PARAM_NODE_</xsl:text><xsl:value-of select="$node17765"/><xsl:text>:16:int NODE_17773:17:int NODE_17778:17:int PARAM_NODE_17786:16:int PARAM_NODE_17789:16:int PARAM_NODE_17792:16:int NODE_17801:17:int NODE_17831:17:int NODE_</xsl:text><xsl:value-of select="$node17836"/><xsl:text>:17:int PARAM_NODE_17844:16:int PARAM_NODE_17846:16:int PARAM_NODE_17849:16:int PARAM_NODE_17852:16:int PARAM_NODE_17855:16:int NODE_17859:17:int NODE_17864:17:int PARAM_NODE_17872:16:int PARAM_NODE_17875:16:int PARAM_NODE_17878:16:int PARAM_NODE_17881:16:int NODE_17885:17:int PARAM_NODE_17893:16:int PARAM_NODE_17896:16:int PARAM_NODE_17899:16:int PARAM_NODE_17902:16:int NODE_17910:17:int NODE_17915:17:int PARAM_NODE_17923:16:int PARAM_NODE_17926:16:int PARAM_NODE_17929:16:int NODE_17933:17:int PARAM_NODE_17941:16:int PARAM_NODE_17944:16:int PARAM_NODE_17947:16:int NODE_17956:17:int NODE_17961:17:int NODE_17979:17:int NODE_17981:17:int NODE_</xsl:text><xsl:value-of select="$node18005"/><xsl:text>:17:int PARAM_NODE_18013:16:int PARAM_NODE_18015:16:int PARAM_NODE_18018:16:int PARAM_NODE_18021:16:int PARAM_NODE_18024:16:int NODE_18027:17:int PARAM_NODE_18035:16:int PARAM_NODE_18038:16:int PARAM_NODE_18041:16:int NODE_18045:17:int PARAM_NODE_18053:16:int PARAM_NODE_18055:16:int PARAM_NODE_18058:16:int PARAM_NODE_18061:16:int PARAM_NODE_18064:16:int NODE_18067:17:int PARAM_NODE_18075:16:int PARAM_NODE_18078:16:int PARAM_NODE_18081:16:int NODE_18085:17:int PARAM_NODE_18093:16:int PARAM_NODE_18095:16:int PARAM_NODE_18098:16:int PARAM_NODE_</xsl:text><xsl:value-of select="$node18101"/><xsl:text>:16:int PARAM_NODE_18104:16:int NODE_18107:17:int PARAM_NODE_18115:16:int PARAM_NODE_18118:16:int PARAM_NODE_18121:16:int NODE_18127:17:int NODE_18132:17:int PARAM_NODE_18140:16:int PARAM_NODE_18143:16:int PARAM_NODE_18146:16:int NODE_18150:17:int PARAM_NODE_18158:16:int PARAM_NODE_</xsl:text><xsl:value-of select="$node18161"/><xsl:text>:16:int PARAM_NODE_18164:16:int NODE_18168:17:int PARAM_NODE_18176:16:int PARAM_NODE_</xsl:text><xsl:value-of select="$node18179"/><xsl:text>:16:int PARAM_NODE_18182:16:int NODE_18188:17:int NODE_18211:17:int NODE_18241:17:int NODE_18246:17:int NODE_18264:17:int PARAM_NODE_18272:16:int PARAM_NODE_</xsl:text><xsl:value-of select="$node18275"/><xsl:text>:16:int PARAM_NODE_18278:16:int NODE_18282:17:int PARAM_NODE_18290:16:int PARAM_NODE_</xsl:text><xsl:value-of select="$node18293"/><xsl:text>:16:int PARAM_NODE_18296:16:int NODE_18301:17:int NODE_18306:17:int NODE_18324:17:int PARAM_NODE_18332:16:int PARAM_NODE_18334:16:int NODE_18338:17:int PARAM_NODE_18346:16:int NODE_18350:17:int PARAM_NODE_18358:16:int NODE_18362:17:int PARAM_NODE_18370:16:int NODE_18375:17:int NODE_18380:17:int NODE_18397:17:int NODE_18402:17:int PARAM_NODE_18410:16:int PARAM_NODE_18413:16:int PARAM_NODE_18416:16:int NODE_18420:17:int PARAM_NODE_18428:16:int PARAM_NODE_18431:16:int PARAM_NODE_18434:16:int NODE_18438:17:int PARAM_NODE_18446:16:int PARAM_NODE_18449:16:int PARAM_NODE_18452:16:int NODE_18456:17:int NODE_18461:17:int NODE_18463:17:int NODE_18481:17:int NODE_18506:17:int PARAM_NODE_18514:16:int PARAM_NODE_18516:16:int PARAM_NODE_18519:16:int PARAM_NODE_18522:16:int PARAM_NODE_18525:16:int NODE_18528:17:int PARAM_NODE_18536:16:int PARAM_NODE_18539:16:int PARAM_NODE_18542:16:int NODE_18551:17:int NODE_</xsl:text><xsl:value-of select="$node18556"/><xsl:text>:17:int PARAM_NODE_18564:16:int PARAM_NODE_18567:16:int PARAM_NODE_18570:16:int NODE_18574:17:int PARAM_NODE_18582:16:int PARAM_NODE_18585:16:int PARAM_NODE_18588:16:int NODE_18592:17:int PARAM_NODE_18600:16:int PARAM_NODE_18603:16:int PARAM_NODE_18606:16:int NODE_18610:17:int NODE_18615:17:int NODE_18617:17:int NODE_18635:17:int NODE_18660:17:int PARAM_NODE_18668:16:int PARAM_NODE_18670:16:int PARAM_NODE_18673:16:int PARAM_NODE_18676:16:int PARAM_NODE_18679:16:int NODE_18682:17:int PARAM_NODE_18690:16:int PARAM_NODE_18693:16:int PARAM_NODE_18696:16:int NODE_18701:17:int NODE_18711:17:int NODE_18716:17:int PARAM_NODE_18724:16:int PARAM_NODE_18727:16:int PARAM_NODE_18730:16:int NODE_18734:17:int PARAM_NODE_18742:16:int PARAM_NODE_</xsl:text><xsl:value-of select="$node18745"/><xsl:text>:16:int PARAM_NODE_18748:16:int NODE_18752:17:int PARAM_NODE_18760:16:int PARAM_NODE_18763:16:int PARAM_NODE_18766:16:int NODE_18770:17:int NODE_18775:17:int NODE_18777:17:int NODE_18795:17:int NODE_</xsl:text><xsl:value-of select="$node18820"/><xsl:text>:17:int PARAM_NODE_18828:16:int PARAM_NODE_</xsl:text><xsl:value-of select="$node18830"/><xsl:text>:16:int PARAM_NODE_18833:16:int PARAM_NODE_18836:16:int PARAM_NODE_18839:16:int NODE_18842:17:int PARAM_NODE_18850:16:int PARAM_NODE_18853:16:int PARAM_NODE_18856:16:int NODE_18860:17:int PARAM_NODE_18868:16:int PARAM_NODE_18870:16:int PARAM_NODE_18873:16:int PARAM_NODE_18876:16:int PARAM_NODE_18879:16:int PARAM_NODE_18882:16:int NODE_18890:17:int NODE_18895:17:int PARAM_NODE_18903:16:int PARAM_NODE_18905:16:int NODE_18909:17:int PARAM_NODE_18917:16:int PARAM_NODE_18919:16:int PARAM_NODE_18922:16:int PARAM_NODE_18925:16:int PARAM_NODE_18928:16:int PARAM_NODE_18931:16:int NODE_18935:17:int NODE_18965:17:int NODE_18970:17:int NODE_18975:17:int NODE_18993:17:int PARAM_NODE_19001:16:int PARAM_NODE_19004:16:int PARAM_NODE_19007:16:int NODE_19011:17:int PARAM_NODE_19019:16:int PARAM_NODE_19022:16:int PARAM_NODE_19025:16:int NODE_19029:17:int NODE_19034:17:int NODE_19052:17:int PARAM_NODE_19060:16:int PARAM_NODE_19063:16:int PARAM_NODE_19066:16:int NODE_19072:17:int NODE_19077:17:int NODE_19095:17:int PARAM_NODE_19103:16:int PARAM_NODE_19106:16:int PARAM_NODE_19109:16:int NODE_19113:17:int PARAM_NODE_19121:16:int PARAM_NODE_19124:16:int PARAM_NODE_19127:16:int NODE_19136:17:int NODE_19166:17:int NODE_19171:17:int NODE_19190:17:int PARAM_NODE_19198:16:int PARAM_NODE_19201:16:int NODE_19206:17:int NODE_19236:17:int NODE_19241:17:int NODE_19259:17:int PARAM_NODE_19267:16:int PARAM_NODE_19270:16:int PARAM_NODE_19273:16:int NODE_19277:17:int PARAM_NODE_19285:16:int PARAM_NODE_19288:16:int PARAM_NODE_19291:16:int NODE_19296:17:int NODE_19301:17:int NODE_19319:17:int PARAM_NODE_19327:16:int PARAM_NODE_19330:16:int PARAM_NODE_19333:16:int NODE_19337:17:int PARAM_NODE_19345:16:int PARAM_NODE_19348:16:int PARAM_NODE_19351:16:int NODE_19356:17:int NODE_19361:17:int NODE_19379:17:int PARAM_NODE_19387:16:int PARAM_NODE_19390:16:int PARAM_NODE_19393:16:int NODE_19397:17:int PARAM_NODE_19405:16:int PARAM_NODE_19408:16:int PARAM_NODE_19411:16:int NODE_19416:17:int NODE_19421:17:int NODE_19439:17:int PARAM_NODE_</xsl:text><xsl:value-of select="$node19447"/><xsl:text>:16:int PARAM_NODE_19450:16:int PARAM_NODE_19453:16:int NODE_19457:17:int PARAM_NODE_19465:16:int PARAM_NODE_19468:16:int PARAM_NODE_19471:16:int NODE_19476:17:int NODE_19481:17:int NODE_19499:17:int PARAM_NODE_</xsl:text><xsl:value-of select="$node19507"/><xsl:text>:16:int PARAM_NODE_19510:16:int PARAM_NODE_19513:16:int NODE_19517:17:int PARAM_NODE_19525:16:int PARAM_NODE_19528:16:int PARAM_NODE_</xsl:text><xsl:value-of select="$node19531"/><xsl:text>:16:int NODE_</xsl:text><xsl:value-of select="$node19536"/><xsl:text>:17:int NODE_19559:17:int NODE_19564:17:int NODE_19578:17:int PARAM_NODE_19586:16:int PARAM_NODE_19588:16:int NODE_19592:17:int PARAM_NODE_19600:16:int PARAM_NODE_</xsl:text><xsl:value-of select="$node19603"/><xsl:text>:16:int NODE_19606:17:int PARAM_NODE_19614:16:int PARAM_NODE_19617:16:int NODE_19620:17:int PARAM_NODE_19628:16:int PARAM_NODE_19631:16:int NODE_19634:17:int PARAM_NODE_19642:16:int PARAM_NODE_19645:16:int PARAM_NODE_19648:16:int NODE_19652:17:int NODE_19657:17:int NODE_19676:17:int NODE_19681:17:int NODE_19699:17:int PARAM_NODE_19707:16:int PARAM_NODE_</xsl:text><xsl:value-of select="$node19710"/><xsl:text>:16:int PARAM_NODE_19713:16:int NODE_19719:17:int NODE_19724:17:int NODE_19743:17:int NODE_19748:17:int NODE_</xsl:text><xsl:value-of select="$node19766"/><xsl:text>:17:int PARAM_NODE_19774:16:int PARAM_NODE_19777:16:int PARAM_NODE_</xsl:text><xsl:value-of select="$node19780"/><xsl:text>:16:int NODE_19786:17:int NODE_19791:17:int NODE_19810:17:int NODE_19815:17:int NODE_19833:17:int PARAM_NODE_19841:16:int PARAM_NODE_19843:16:int PARAM_NODE_19846:16:int PARAM_NODE_19849:16:int PARAM_NODE_19852:16:int NODE_19855:17:int PARAM_NODE_19863:16:int PARAM_NODE_</xsl:text><xsl:value-of select="$node19865"/><xsl:text>:16:int PARAM_NODE_19868:16:int PARAM_NODE_19871:16:int PARAM_NODE_19874:16:int PARAM_NODE_19877:16:int NODE_19883:17:int NODE_19906:17:int NODE_19911:17:int NODE_19925:17:int NODE_19930:17:int NODE_19948:17:int PARAM_NODE_19956:16:int PARAM_NODE_19959:16:int PARAM_NODE_19962:16:int NODE_19968:17:int NODE_19973:17:int NODE_19987:17:int NODE_19992:17:int NODE_20010:17:int PARAM_NODE_20018:16:int PARAM_NODE_20021:16:int PARAM_NODE_20024:16:int NODE_20030:17:int NODE_20035:17:int NODE_20049:17:int NODE_20054:17:int NODE_20072:17:int PARAM_NODE_20080:16:int PARAM_NODE_20082:16:int PARAM_NODE_20085:16:int PARAM_NODE_20088:16:int PARAM_NODE_20091:16:int NODE_20094:17:int PARAM_NODE_20102:16:int PARAM_NODE_20104:16:int PARAM_NODE_20107:16:int PARAM_NODE_20110:16:int PARAM_NODE_</xsl:text><xsl:value-of select="$node20113"/><xsl:text>:16:int PARAM_NODE_20116:16:int NODE_20121:17:int NODE_20144:17:int NODE_20149:17:int NODE_20168:17:int PARAM_NODE_20176:16:int PARAM_NODE_20179:16:int NODE_20182:17:int PARAM_NODE_20190:16:int PARAM_NODE_20193:16:int NODE_20196:17:int PARAM_NODE_20204:16:int PARAM_NODE_20207:16:int PARAM_NODE_20210:16:int NODE_</xsl:text><xsl:value-of select="$node20214"/><xsl:text>:17:int PARAM_NODE_20222:16:int PARAM_NODE_20225:16:int PARAM_NODE_20228:16:int NODE_20232:17:int PARAM_NODE_20240:16:int PARAM_NODE_20242:16:int PARAM_NODE_20245:16:int PARAM_NODE_20248:16:int PARAM_NODE_20251:16:int PARAM_NODE_20254:16:int NODE_20258:17:int NODE_20263:17:int NODE_20282:17:int PARAM_NODE_20290:16:int PARAM_NODE_20293:16:int NODE_20296:17:int PARAM_NODE_20304:16:int PARAM_NODE_20307:16:int NODE_</xsl:text><xsl:value-of select="$node20310"/><xsl:text>:17:int PARAM_NODE_20318:16:int PARAM_NODE_20321:16:int PARAM_NODE_20324:16:int NODE_20328:17:int PARAM_NODE_20336:16:int PARAM_NODE_20338:16:int PARAM_NODE_20341:16:int PARAM_NODE_20344:16:int PARAM_NODE_20347:16:int PARAM_NODE_20350:16:int NODE_20354:17:int NODE_20359:17:int NODE_20378:17:int PARAM_NODE_20386:16:int PARAM_NODE_20389:16:int NODE_20392:17:int PARAM_NODE_20400:16:int PARAM_NODE_</xsl:text><xsl:value-of select="$node20403"/><xsl:text>:16:int NODE_20406:17:int PARAM_NODE_20414:16:int PARAM_NODE_20416:16:int PARAM_NODE_20419:16:int PARAM_NODE_20422:16:int PARAM_NODE_20425:16:int PARAM_NODE_20428:16:int NODE_20432:17:int NODE_20437:17:int PARAM_NODE_20445:16:int PARAM_NODE_20448:16:int PARAM_NODE_20451:16:int NODE_20455:17:int NODE_20460:17:int NODE_20478:17:int PARAM_NODE_20486:16:int PARAM_NODE_20489:16:int NODE_20497:17:int NODE_20520:17:int NODE_20525:17:int PARAM_NODE_20533:16:int PARAM_NODE_20536:16:int PARAM_NODE_20539:16:int NODE_20543:17:int NODE_20548:17:int NODE_20566:17:int PARAM_NODE_20574:16:int PARAM_NODE_</xsl:text><xsl:value-of select="$node20577"/><xsl:text>:16:int NODE_20580:17:int PARAM_NODE_20588:16:int PARAM_NODE_20591:16:int PARAM_NODE_20594:16:int NODE_20603:17:int NODE_20608:17:int NODE_20627:17:int PARAM_NODE_20635:16:int PARAM_NODE_20638:16:int NODE_20641:17:int PARAM_NODE_20649:16:int PARAM_NODE_20652:16:int NODE_20655:17:int PARAM_NODE_20663:16:int PARAM_NODE_20666:16:int PARAM_NODE_20669:16:int NODE_20673:17:int PARAM_NODE_20681:16:int PARAM_NODE_</xsl:text><xsl:value-of select="$node20683"/><xsl:text>:16:int PARAM_NODE_20686:16:int PARAM_NODE_20689:16:int PARAM_NODE_20692:16:int PARAM_NODE_20695:16:int NODE_20699:17:int NODE_20722:17:int NODE_20727:17:int NODE_20744:17:int NODE_20749:17:int NODE_20767:17:int PARAM_NODE_20775:16:int PARAM_NODE_20777:16:int PARAM_NODE_20780:16:int PARAM_NODE_20783:16:int PARAM_NODE_20786:16:int NODE_20789:17:int PARAM_NODE_20797:16:int PARAM_NODE_20799:16:int NODE_20805:17:int NODE_20810:17:int PARAM_NODE_20818:16:int PARAM_NODE_20821:16:int PARAM_NODE_20824:16:int NODE_20828:17:int NODE_20833:17:int NODE_20847:17:int PARAM_NODE_20855:16:int PARAM_NODE_20857:16:int PARAM_NODE_20860:16:int PARAM_NODE_20863:16:int PARAM_NODE_20866:16:int PARAM_NODE_</xsl:text><xsl:value-of select="$node20869"/><xsl:text>:16:int NODE_20877:17:int NODE_20882:17:int NODE_20901:17:int PARAM_NODE_20909:16:int PARAM_NODE_20912:16:int NODE_20915:17:int PARAM_NODE_20923:16:int PARAM_NODE_20926:16:int NODE_20929:17:int PARAM_NODE_20937:16:int PARAM_NODE_20940:16:int PARAM_NODE_20943:16:int NODE_20947:17:int PARAM_NODE_</xsl:text><xsl:value-of select="$node20955"/><xsl:text>:16:int PARAM_NODE_20958:16:int PARAM_NODE_20961:16:int NODE_20965:17:int PARAM_NODE_20973:16:int PARAM_NODE_20975:16:int PARAM_NODE_20978:16:int PARAM_NODE_20981:16:int PARAM_NODE_20984:16:int PARAM_NODE_20987:16:int NODE_20991:17:int NODE_21014:17:int NODE_21019:17:int NODE_21037:17:int PARAM_NODE_21045:16:int PARAM_NODE_21047:16:int PARAM_NODE_21050:16:int NODE_</xsl:text><xsl:value-of select="$node21053"/><xsl:text>:17:int PARAM_NODE_21061:16:int PARAM_NODE_21064:16:int PARAM_NODE_21067:16:int NODE_21072:17:int NODE_21095:17:int NODE_21100:17:int PARAM_NODE_21108:16:int PARAM_NODE_21111:16:int PARAM_NODE_21114:16:int NODE_</xsl:text><xsl:value-of select="$node21119"/><xsl:text>:17:int NODE_21142:17:int NODE_21172:17:int NODE_21177:17:int NODE_21179:17:int NODE_21198:17:int NODE_21224:17:int PARAM_NODE_21232:16:int PARAM_NODE_21234:16:int PARAM_NODE_21237:16:int NODE_21241:17:int NODE_21267:17:int NODE_21272:17:int PARAM_NODE_21280:16:int PARAM_NODE_21283:16:int PARAM_NODE_21286:16:int NODE_21290:17:int PARAM_NODE_21298:16:int PARAM_NODE_21301:16:int PARAM_NODE_21304:16:int NODE_22250:17:int NODE_22255:17:int NODE_22266:17:int PARAM_NODE_22274:16:int PARAM_NODE_22277:16:int PARAM_NODE_22280:16:int NODE_22284:17:int PARAM_NODE_22292:16:int PARAM_NODE_22295:16:int PARAM_NODE_22298:16:int NODE_22302:17:int PARAM_NODE_22310:16:int PARAM_NODE_22313:16:int PARAM_NODE_22316:16:int NODE_22320:17:int PARAM_NODE_22328:16:int PARAM_NODE_22331:16:int PARAM_NODE_22334:16:int NODE_22338:17:int PARAM_NODE_22346:16:int PARAM_NODE_22349:16:int PARAM_NODE_22352:16:int NODE_22357:17:int NODE_22387:17:int NODE_22392:17:int NODE_22406:17:int PARAM_NODE_22414:16:int PARAM_NODE_22416:16:int PARAM_NODE_22419:16:int NODE_22424:17:int NODE_22429:17:int NODE_22440:17:int PARAM_NODE_22448:16:int PARAM_NODE_22450:16:int PARAM_NODE_22453:16:int MAX_NODES:18:int nodeArray:17:GDNode[] channelSoundArray:17:BasicArrayList[] SPRITE:17:String TEXTOBJECT__TEXT:17:String eventListenerInterfaceLastPoint:1:GDMotionGestureEventListener scoreLong:1:long difficultyNominator:1:int defaultDenominator:1:int controlsTimeoutTime:1:long player_hold_num0_key:1:String player_turnright_key:1:String player_turnleft_key:1:String tempGameLayerArray:17:GDGameLayer[] creationIndex:17:int[] layerManagerEventListener:18:LayerManagerEventListener
</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>; jprim GDGameGlobals NODE_106 NODE_7074 NODE_</xsl:text><xsl:value-of select="$node17091"/><xsl:text> NODE_</xsl:text><xsl:value-of select="$node17114"/><xsl:text> NODE_</xsl:text><xsl:value-of select="$node17119"/><xsl:text> NODE_</xsl:text><xsl:value-of select="$node17130"/><xsl:text> PARAM_NODE_17138 PARAM_NODE_17140 NODE_</xsl:text><xsl:value-of select="$node17144"/><xsl:text> PARAM_NODE_17152 PARAM_NODE_17154 NODE_</xsl:text><xsl:value-of select="$node17158"/><xsl:text> PARAM_NODE_17166 PARAM_NODE_17169 PARAM_NODE_17172 NODE_</xsl:text><xsl:value-of select="$node17176"/><xsl:text> PARAM_NODE_17184 PARAM_NODE_17187 PARAM_NODE_17190 NODE_</xsl:text><xsl:value-of select="$node17194"/><xsl:text> PARAM_NODE_17202 PARAM_NODE_17205 PARAM_NODE_17208 NODE_</xsl:text><xsl:value-of select="$node17212"/><xsl:text> PARAM_NODE_17220 PARAM_NODE_17223 PARAM_NODE_17226 NODE_</xsl:text><xsl:value-of select="$node17230"/><xsl:text> PARAM_NODE_17238 PARAM_NODE_17241 PARAM_NODE_17244 NODE_</xsl:text><xsl:value-of select="$node17248"/><xsl:text> PARAM_NODE_17256 PARAM_NODE_17259 PARAM_NODE_17262 NODE_</xsl:text><xsl:value-of select="$node17266"/><xsl:text> PARAM_NODE_17274 PARAM_NODE_17277 PARAM_NODE_17280 NODE_</xsl:text><xsl:value-of select="$node17284"/><xsl:text> PARAM_NODE_17292 PARAM_NODE_17295 PARAM_NODE_17298 NODE_</xsl:text><xsl:value-of select="$node17302"/><xsl:text> PARAM_NODE_17310 PARAM_NODE_17313 PARAM_NODE_17316 NODE_</xsl:text><xsl:value-of select="$node17320"/><xsl:text> PARAM_NODE_17328 PARAM_NODE_17331 PARAM_NODE_17334 NODE_</xsl:text><xsl:value-of select="$node17338"/><xsl:text> PARAM_NODE_17346 PARAM_NODE_17349 PARAM_NODE_17352 NODE_</xsl:text><xsl:value-of select="$node17356"/><xsl:text> NODE_</xsl:text><xsl:value-of select="$node17386"/><xsl:text> NODE_</xsl:text><xsl:value-of select="$node17416"/><xsl:text> NODE_</xsl:text><xsl:value-of select="$node17421"/><xsl:text> PARAM_NODE_17429 PARAM_NODE_17432 PARAM_NODE_17435 NODE_</xsl:text><xsl:value-of select="$node17439"/><xsl:text> PARAM_NODE_17447 PARAM_NODE_17450 PARAM_NODE_17453 NODE_</xsl:text><xsl:value-of select="$node17461"/><xsl:text> NODE_</xsl:text><xsl:value-of select="$node17466"/><xsl:text> PARAM_NODE_17474 PARAM_NODE_17477 PARAM_NODE_17480 NODE_</xsl:text><xsl:value-of select="$node17484"/><xsl:text> PARAM_NODE_17492 PARAM_NODE_17495 PARAM_NODE_17498 NODE_</xsl:text><xsl:value-of select="$node17506"/><xsl:text> NODE_</xsl:text><xsl:value-of select="$node17511"/><xsl:text> PARAM_NODE_17519 PARAM_NODE_17522 PARAM_NODE_17525 NODE_</xsl:text><xsl:value-of select="$node17529"/><xsl:text> PARAM_NODE_17537 PARAM_NODE_17540 PARAM_NODE_17543 NODE_</xsl:text><xsl:value-of select="$node17551"/><xsl:text> NODE_</xsl:text><xsl:value-of select="$node17556"/><xsl:text> PARAM_NODE_17564 PARAM_NODE_17567 PARAM_NODE_17570 NODE_</xsl:text><xsl:value-of select="$node17574"/><xsl:text> PARAM_NODE_17582 PARAM_NODE_17585 PARAM_NODE_17588 NODE_</xsl:text><xsl:value-of select="$node17596"/><xsl:text> NODE_</xsl:text><xsl:value-of select="$node17626"/><xsl:text> NODE_17634 PARAM_NODE_17642 PARAM_NODE_17644 PARAM_NODE_17647 PARAM_NODE_17650 PARAM_NODE_17653 NODE_17658 NODE_17688 NODE_17699 PARAM_NODE_17707 PARAM_NODE_17709 PARAM_NODE_17712 PARAM_NODE_17715 PARAM_NODE_17718 NODE_17722 NODE_17727 PARAM_NODE_17735 PARAM_NODE_17738 PARAM_NODE_17741 PARAM_NODE_17744 NODE_17748 PARAM_NODE_17756 PARAM_NODE_17759 PARAM_NODE_17762 PARAM_NODE_</xsl:text><xsl:value-of select="$node17765"/><xsl:text> NODE_17773 NODE_17778 PARAM_NODE_17786 PARAM_NODE_17789 PARAM_NODE_17792 NODE_17801 NODE_17831 NODE_</xsl:text><xsl:value-of select="$node17836"/><xsl:text> PARAM_NODE_17844 PARAM_NODE_17846 PARAM_NODE_17849 PARAM_NODE_17852 PARAM_NODE_17855 NODE_17859 NODE_17864 PARAM_NODE_17872 PARAM_NODE_17875 PARAM_NODE_17878 PARAM_NODE_17881 NODE_17885 PARAM_NODE_17893 PARAM_NODE_17896 PARAM_NODE_17899 PARAM_NODE_17902 NODE_17910 NODE_17915 PARAM_NODE_17923 PARAM_NODE_17926 PARAM_NODE_17929 NODE_17933 PARAM_NODE_17941 PARAM_NODE_17944 PARAM_NODE_17947 NODE_17956 NODE_17961 NODE_17979 NODE_17981 NODE_</xsl:text><xsl:value-of select="$node18005"/><xsl:text> PARAM_NODE_18013 PARAM_NODE_18015 PARAM_NODE_18018 PARAM_NODE_18021 PARAM_NODE_18024 NODE_18027 PARAM_NODE_18035 PARAM_NODE_18038 PARAM_NODE_18041 NODE_18045 PARAM_NODE_18053 PARAM_NODE_18055 PARAM_NODE_18058 PARAM_NODE_18061 PARAM_NODE_18064 NODE_18067 PARAM_NODE_18075 PARAM_NODE_18078 PARAM_NODE_18081 NODE_18085 PARAM_NODE_18093 PARAM_NODE_18095 PARAM_NODE_18098 PARAM_NODE_</xsl:text><xsl:value-of select="$node18101"/><xsl:text> PARAM_NODE_18104 NODE_18107 PARAM_NODE_18115 PARAM_NODE_18118 PARAM_NODE_18121 NODE_18127 NODE_18132 PARAM_NODE_18140 PARAM_NODE_18143 PARAM_NODE_18146 NODE_18150 PARAM_NODE_18158 PARAM_NODE_</xsl:text><xsl:value-of select="$node18161"/><xsl:text> PARAM_NODE_18164 NODE_18168 PARAM_NODE_18176 PARAM_NODE_</xsl:text><xsl:value-of select="$node18179"/><xsl:text> PARAM_NODE_18182 NODE_18188 NODE_18211 NODE_18241 NODE_18246 NODE_18264 PARAM_NODE_18272 PARAM_NODE_</xsl:text><xsl:value-of select="$node18275"/><xsl:text> PARAM_NODE_18278 NODE_18282 PARAM_NODE_18290 PARAM_NODE_</xsl:text><xsl:value-of select="$node18293"/><xsl:text> PARAM_NODE_18296 NODE_18301 NODE_18306 NODE_18324 PARAM_NODE_18332 PARAM_NODE_18334 NODE_18338 PARAM_NODE_18346 NODE_18350 PARAM_NODE_18358 NODE_18362 PARAM_NODE_18370 NODE_18375 NODE_18380 NODE_18397 NODE_18402 PARAM_NODE_18410 PARAM_NODE_18413 PARAM_NODE_18416 NODE_18420 PARAM_NODE_18428 PARAM_NODE_18431 PARAM_NODE_18434 NODE_18438 PARAM_NODE_18446 PARAM_NODE_18449 PARAM_NODE_18452 NODE_18456 NODE_18461 NODE_18463 NODE_18481 NODE_18506 PARAM_NODE_18514 PARAM_NODE_18516 PARAM_NODE_18519 PARAM_NODE_18522 PARAM_NODE_18525 NODE_18528 PARAM_NODE_18536 PARAM_NODE_18539 PARAM_NODE_18542 NODE_18551 NODE_</xsl:text><xsl:value-of select="$node18556"/><xsl:text> PARAM_NODE_18564 PARAM_NODE_18567 PARAM_NODE_18570 NODE_18574 PARAM_NODE_18582 PARAM_NODE_18585 PARAM_NODE_18588 NODE_18592 PARAM_NODE_18600 PARAM_NODE_18603 PARAM_NODE_18606 NODE_18610 NODE_18615 NODE_18617 NODE_18635 NODE_18660 PARAM_NODE_18668 PARAM_NODE_18670 PARAM_NODE_18673 PARAM_NODE_18676 PARAM_NODE_18679 NODE_18682 PARAM_NODE_18690 PARAM_NODE_18693 PARAM_NODE_18696 NODE_18701 NODE_18711 NODE_18716 PARAM_NODE_18724 PARAM_NODE_18727 PARAM_NODE_18730 NODE_18734 PARAM_NODE_18742 PARAM_NODE_</xsl:text><xsl:value-of select="$node18745"/><xsl:text> PARAM_NODE_18748 NODE_18752 PARAM_NODE_18760 PARAM_NODE_18763 PARAM_NODE_18766 NODE_18770 NODE_18775 NODE_18777 NODE_18795 NODE_</xsl:text><xsl:value-of select="$node18820"/><xsl:text> PARAM_NODE_18828 PARAM_NODE_</xsl:text><xsl:value-of select="$node18830"/><xsl:text> PARAM_NODE_18833 PARAM_NODE_18836 PARAM_NODE_18839 NODE_18842 PARAM_NODE_18850 PARAM_NODE_18853 PARAM_NODE_18856 NODE_18860 PARAM_NODE_18868 PARAM_NODE_18870 PARAM_NODE_18873 PARAM_NODE_18876 PARAM_NODE_18879 PARAM_NODE_18882 NODE_18890 NODE_18895 PARAM_NODE_18903 PARAM_NODE_18905 NODE_18909 PARAM_NODE_18917 PARAM_NODE_18919 PARAM_NODE_18922 PARAM_NODE_18925 PARAM_NODE_18928 PARAM_NODE_18931 NODE_18935 NODE_18965 NODE_18970 NODE_18975 NODE_18993 PARAM_NODE_19001 PARAM_NODE_19004 PARAM_NODE_19007 NODE_19011 PARAM_NODE_19019 PARAM_NODE_19022 PARAM_NODE_19025 NODE_19029 NODE_19034 NODE_19052 PARAM_NODE_19060 PARAM_NODE_19063 PARAM_NODE_19066 NODE_19072 NODE_19077 NODE_19095 PARAM_NODE_19103 PARAM_NODE_19106 PARAM_NODE_19109 NODE_19113 PARAM_NODE_19121 PARAM_NODE_19124 PARAM_NODE_19127 NODE_19136 NODE_19166 NODE_19171 NODE_19190 PARAM_NODE_19198 PARAM_NODE_19201 NODE_19206 NODE_19236 NODE_19241 NODE_19259 PARAM_NODE_19267 PARAM_NODE_19270 PARAM_NODE_19273 NODE_19277 PARAM_NODE_19285 PARAM_NODE_19288 PARAM_NODE_19291 NODE_19296 NODE_19301 NODE_19319 PARAM_NODE_19327 PARAM_NODE_19330 PARAM_NODE_19333 NODE_19337 PARAM_NODE_19345 PARAM_NODE_19348 PARAM_NODE_19351 NODE_19356 NODE_19361 NODE_19379 PARAM_NODE_19387 PARAM_NODE_19390 PARAM_NODE_19393 NODE_19397 PARAM_NODE_19405 PARAM_NODE_19408 PARAM_NODE_19411 NODE_19416 NODE_19421 NODE_19439 PARAM_NODE_</xsl:text><xsl:value-of select="$node19447"/><xsl:text> PARAM_NODE_19450 PARAM_NODE_19453 NODE_19457 PARAM_NODE_19465 PARAM_NODE_19468 PARAM_NODE_19471 NODE_19476 NODE_19481 NODE_19499 PARAM_NODE_</xsl:text><xsl:value-of select="$node19507"/><xsl:text> PARAM_NODE_19510 PARAM_NODE_19513 NODE_19517 PARAM_NODE_19525 PARAM_NODE_19528 PARAM_NODE_</xsl:text><xsl:value-of select="$node19531"/><xsl:text> NODE_</xsl:text><xsl:value-of select="$node19536"/><xsl:text> NODE_19559 NODE_19564 NODE_19578 PARAM_NODE_19586 PARAM_NODE_19588 NODE_19592 PARAM_NODE_19600 PARAM_NODE_</xsl:text><xsl:value-of select="$node19603"/><xsl:text> NODE_19606 PARAM_NODE_19614 PARAM_NODE_19617 NODE_19620 PARAM_NODE_19628 PARAM_NODE_19631 NODE_19634 PARAM_NODE_19642 PARAM_NODE_19645 PARAM_NODE_19648 NODE_19652 NODE_19657 NODE_19676 NODE_19681 NODE_19699 PARAM_NODE_19707 PARAM_NODE_</xsl:text><xsl:value-of select="$node19710"/><xsl:text> PARAM_NODE_19713 NODE_19719 NODE_19724 NODE_19743 NODE_19748 NODE_</xsl:text><xsl:value-of select="$node19766"/><xsl:text> PARAM_NODE_19774 PARAM_NODE_19777 PARAM_NODE_</xsl:text><xsl:value-of select="$node19780"/><xsl:text> NODE_19786 NODE_19791 NODE_19810 NODE_19815 NODE_19833 PARAM_NODE_19841 PARAM_NODE_19843 PARAM_NODE_19846 PARAM_NODE_19849 PARAM_NODE_19852 NODE_19855 PARAM_NODE_19863 PARAM_NODE_</xsl:text><xsl:value-of select="$node19865"/><xsl:text> PARAM_NODE_19868 PARAM_NODE_19871 PARAM_NODE_19874 PARAM_NODE_19877 NODE_19883 NODE_19906 NODE_19911 NODE_19925 NODE_19930 NODE_19948 PARAM_NODE_19956 PARAM_NODE_19959 PARAM_NODE_19962 NODE_19968 NODE_19973 NODE_19987 NODE_19992 NODE_20010 PARAM_NODE_20018 PARAM_NODE_20021 PARAM_NODE_20024 NODE_20030 NODE_20035 NODE_20049 NODE_20054 NODE_20072 PARAM_NODE_20080 PARAM_NODE_20082 PARAM_NODE_20085 PARAM_NODE_20088 PARAM_NODE_20091 NODE_20094 PARAM_NODE_20102 PARAM_NODE_20104 PARAM_NODE_20107 PARAM_NODE_20110 PARAM_NODE_</xsl:text><xsl:value-of select="$node20113"/><xsl:text> PARAM_NODE_20116 NODE_20121 NODE_20144 NODE_20149 NODE_20168 PARAM_NODE_20176 PARAM_NODE_20179 NODE_20182 PARAM_NODE_20190 PARAM_NODE_20193 NODE_20196 PARAM_NODE_20204 PARAM_NODE_20207 PARAM_NODE_20210 NODE_</xsl:text><xsl:value-of select="$node20214"/><xsl:text> PARAM_NODE_20222 PARAM_NODE_20225 PARAM_NODE_20228 NODE_20232 PARAM_NODE_20240 PARAM_NODE_20242 PARAM_NODE_20245 PARAM_NODE_20248 PARAM_NODE_20251 PARAM_NODE_20254 NODE_20258 NODE_20263 NODE_20282 PARAM_NODE_20290 PARAM_NODE_20293 NODE_20296 PARAM_NODE_20304 PARAM_NODE_20307 NODE_</xsl:text><xsl:value-of select="$node20310"/><xsl:text> PARAM_NODE_20318 PARAM_NODE_20321 PARAM_NODE_20324 NODE_20328 PARAM_NODE_20336 PARAM_NODE_20338 PARAM_NODE_20341 PARAM_NODE_20344 PARAM_NODE_20347 PARAM_NODE_20350 NODE_20354 NODE_20359 NODE_20378 PARAM_NODE_20386 PARAM_NODE_20389 NODE_20392 PARAM_NODE_20400 PARAM_NODE_</xsl:text><xsl:value-of select="$node20403"/><xsl:text> NODE_20406 PARAM_NODE_20414 PARAM_NODE_20416 PARAM_NODE_20419 PARAM_NODE_20422 PARAM_NODE_20425 PARAM_NODE_20428 NODE_20432 NODE_20437 PARAM_NODE_20445 PARAM_NODE_20448 PARAM_NODE_20451 NODE_20455 NODE_20460 NODE_20478 PARAM_NODE_20486 PARAM_NODE_20489 NODE_20497 NODE_20520 NODE_20525 PARAM_NODE_20533 PARAM_NODE_20536 PARAM_NODE_20539 NODE_20543 NODE_20548 NODE_20566 PARAM_NODE_20574 PARAM_NODE_</xsl:text><xsl:value-of select="$node20577"/><xsl:text> NODE_20580 PARAM_NODE_20588 PARAM_NODE_20591 PARAM_NODE_20594 NODE_20603 NODE_20608 NODE_20627 PARAM_NODE_20635 PARAM_NODE_20638 NODE_20641 PARAM_NODE_20649 PARAM_NODE_20652 NODE_20655 PARAM_NODE_20663 PARAM_NODE_20666 PARAM_NODE_20669 NODE_20673 PARAM_NODE_20681 PARAM_NODE_</xsl:text><xsl:value-of select="$node20683"/><xsl:text> PARAM_NODE_20686 PARAM_NODE_20689 PARAM_NODE_20692 PARAM_NODE_20695 NODE_20699 NODE_20722 NODE_20727 NODE_20744 NODE_20749 NODE_20767 PARAM_NODE_20775 PARAM_NODE_20777 PARAM_NODE_20780 PARAM_NODE_20783 PARAM_NODE_20786 NODE_20789 PARAM_NODE_20797 PARAM_NODE_20799 NODE_20805 NODE_20810 PARAM_NODE_20818 PARAM_NODE_20821 PARAM_NODE_20824 NODE_20828 NODE_20833 NODE_20847 PARAM_NODE_20855 PARAM_NODE_20857 PARAM_NODE_20860 PARAM_NODE_20863 PARAM_NODE_20866 PARAM_NODE_</xsl:text><xsl:value-of select="$node20869"/><xsl:text> NODE_20877 NODE_20882 NODE_20901 PARAM_NODE_20909 PARAM_NODE_20912 NODE_20915 PARAM_NODE_20923 PARAM_NODE_20926 NODE_20929 PARAM_NODE_20937 PARAM_NODE_20940 PARAM_NODE_20943 NODE_20947 PARAM_NODE_</xsl:text><xsl:value-of select="$node20955"/><xsl:text> PARAM_NODE_20958 PARAM_NODE_20961 NODE_20965 PARAM_NODE_20973 PARAM_NODE_20975 PARAM_NODE_20978 PARAM_NODE_20981 PARAM_NODE_20984 PARAM_NODE_20987 NODE_20991 NODE_21014 NODE_21019 NODE_21037 PARAM_NODE_21045 PARAM_NODE_21047 PARAM_NODE_21050 NODE_</xsl:text><xsl:value-of select="$node21053"/><xsl:text> PARAM_NODE_21061 PARAM_NODE_21064 PARAM_NODE_21067 NODE_21072 NODE_21095 NODE_21100 PARAM_NODE_21108 PARAM_NODE_21111 PARAM_NODE_21114 NODE_</xsl:text><xsl:value-of select="$node21119"/><xsl:text> NODE_21142 NODE_21172 NODE_21177 NODE_21179 NODE_21198 NODE_21224 PARAM_NODE_21232 PARAM_NODE_21234 PARAM_NODE_21237 NODE_21241 NODE_21267 NODE_21272 PARAM_NODE_21280 PARAM_NODE_21283 PARAM_NODE_21286 NODE_21290 PARAM_NODE_21298 PARAM_NODE_21301 PARAM_NODE_21304 NODE_22250 NODE_22255 NODE_22266 PARAM_NODE_22274 PARAM_NODE_22277 PARAM_NODE_22280 NODE_22284 PARAM_NODE_22292 PARAM_NODE_22295 PARAM_NODE_22298 NODE_22302 PARAM_NODE_22310 PARAM_NODE_22313 PARAM_NODE_22316 NODE_22320 PARAM_NODE_22328 PARAM_NODE_22331 PARAM_NODE_22334 NODE_22338 PARAM_NODE_22346 PARAM_NODE_22349 PARAM_NODE_22352 NODE_22357 NODE_22387 NODE_22392 NODE_22406 PARAM_NODE_22414 PARAM_NODE_22416 PARAM_NODE_22419 NODE_22424 NODE_22429 NODE_22440 PARAM_NODE_22448 PARAM_NODE_22450 PARAM_NODE_22453 MAX_NODES scoreLong difficultyNominator defaultDenominator controlsTimeoutTime
</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>; jfref GDGameGlobals logUtil:LogUtil stringUtil:StringUtil basicColorUtil:BasicColorUtil smallBasicColorCacheFactory:SmallBasicColorCacheFactory gameLayerStrings:GDGameLayerStrings highScoresHelper:HighScoresHelperBase nodeArray:GDNode[] channelSoundArray:BasicArrayList[] SPRITE:String TEXTOBJECT__TEXT:String eventListenerInterfaceLastPoint:GDMotionGestureEventListener player_hold_num0_key:String player_turnright_key:String player_turnleft_key:String tempGameLayerArray:GDGameLayer[] creationIndex:int[] layerManagerEventListener:LayerManagerEventListener
section .data
g_GDGameGlobals__sinit: dq 0
g_GDGameGlobals__sv_instance: dq 0
section .text
f_GDGameGlobals__sget_instance: ; jsig &gt;I
    push rbp
    mov rbp, rsp
    call f_GDGameGlobals__clinit ; jsig &gt;I
    push qword [g_GDGameGlobals__sv_instance]
    call f_jr_rd ; jsig I&gt;I
    add rsp, 8
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDGameGlobals__sset_instance: ; jsig I&gt;I
    push rbp
    mov rbp, rsp
    call f_GDGameGlobals__clinit ; jsig &gt;I
    cmp qword [g_jexc], 0
    jne .L0
    lea rax, [g_GDGameGlobals__sv_instance]
    push rax
    push qword [rbp+16]
    call f_jr_sset ; jsig II&gt;I
    add rsp, 16
.L0:
    mov rax, [rbp+16]
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDGameGlobals__clinit: ; jsig &gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 8
    cmp qword [g_GDGameGlobals__sinit], 0
    jne .L1
    cmp qword [g_jexc], 0
    je .L0
.L1:
    xor eax, eax
    jmp .ret
.L0:
    mov qword [g_GDGameGlobals__sinit], 1
    cmp qword [g_jexc], 0
    je .L2
    xor eax, eax
    jmp .ret
.L2:
    call f_jr_enter ; jsig &gt;I
    mov [rbp-8], rax
    call f_GDGlobals__clinit ; jsig &gt;I
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L3
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L3:
    lea rax, [g_GDGameGlobals__sv_instance]
    push rax
    call f_GDGameGlobals__new_0 ; jsig &gt;I
    push rax
    call f_jr_sset ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L4
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L4:
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
; jstr 6c532d527878a9f97ff9 6 83 112 114 105 116 101
; jstr c6c3e24051eca9862142 16 84 101 120 116 79 98 106 101 99 116 58 58 84 101 120 116
f_GDGameGlobals__initFields: ; jsig I&gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 8
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig &gt;I
    mov [rbp-8], rax
    push qword [rbp+16]
    call f_LogUtil__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GDGameGlobals__uset_logUtil ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L1
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L1:
    push qword [rbp+16]
    call f_StringUtil__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GDGameGlobals__uset_stringUtil ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L2
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L2:
    push qword [rbp+16]
    call f_BasicColorUtil__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GDGameGlobals__uset_basicColorUtil ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L3
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L3:
    push qword [rbp+16]
    call f_SmallBasicColorCacheFactory__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GDGameGlobals__uset_smallBasicColorCacheFactory ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L4
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L4:
    push qword [rbp+16]
    call f_GDGameLayerStrings__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GDGameGlobals__uset_gameLayerStrings ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L5
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L5:
    push qword [rbp+16]
    call f_HighScoresHelper2__new_0 ; jsig &gt;I
    push rax
    call f_GDGameGlobals__uset_highScoresHelper ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L6
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L6:
    push qword [rbp+16]
    push 0
    call f_GDGameGlobals__uset_NODE_106 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L7
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L7:
    push qword [rbp+16]
    push 1
    call f_GDGameGlobals__uset_NODE_7074 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L8
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L8:
    push qword [rbp+16]
    push 2
    call f_GDGameGlobals__uset_NODE_</xsl:text><xsl:value-of select="$node17091"/><xsl:text> ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L9
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L9:
    push qword [rbp+16]
    push 3
    call f_GDGameGlobals__uset_NODE_</xsl:text><xsl:value-of select="$node17114"/><xsl:text> ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L10
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L10:
    push qword [rbp+16]
    push 4
    call f_GDGameGlobals__uset_NODE_</xsl:text><xsl:value-of select="$node17119"/><xsl:text> ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L11
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L11:
    push qword [rbp+16]
    push 5
    call f_GDGameGlobals__uset_NODE_</xsl:text><xsl:value-of select="$node17130"/><xsl:text> ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L12
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L12:
    push qword [rbp+16]
    push 6
    call f_GDGameGlobals__uset_PARAM_NODE_17138 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L13
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L13:
    push qword [rbp+16]
    push 7
    call f_GDGameGlobals__uset_PARAM_NODE_17140 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L14
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L14:
    push qword [rbp+16]
    push 8
    call f_GDGameGlobals__uset_NODE_</xsl:text><xsl:value-of select="$node17144"/><xsl:text> ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L15
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L15:
    push qword [rbp+16]
    push 9
    call f_GDGameGlobals__uset_PARAM_NODE_17152 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L16
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L16:
    push qword [rbp+16]
    push 10
    call f_GDGameGlobals__uset_PARAM_NODE_17154 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L17
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L17:
    push qword [rbp+16]
    push 11
    call f_GDGameGlobals__uset_NODE_</xsl:text><xsl:value-of select="$node17158"/><xsl:text> ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L18
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L18:
    push qword [rbp+16]
    push 12
    call f_GDGameGlobals__uset_PARAM_NODE_17166 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L19
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L19:
    push qword [rbp+16]
    push 13
    call f_GDGameGlobals__uset_PARAM_NODE_17169 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L20
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L20:
    push qword [rbp+16]
    push 14
    call f_GDGameGlobals__uset_PARAM_NODE_17172 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L21
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L21:
    push qword [rbp+16]
    push 15
    call f_GDGameGlobals__uset_NODE_</xsl:text><xsl:value-of select="$node17176"/><xsl:text> ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L22
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L22:
    push qword [rbp+16]
    push 16
    call f_GDGameGlobals__uset_PARAM_NODE_17184 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L23
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L23:
    push qword [rbp+16]
    push 17
    call f_GDGameGlobals__uset_PARAM_NODE_17187 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L24
    push qword [rbp-8]
    push 0
</xsl:text>
</xsl:template>

<xsl:template name="fragment4">
<xsl:text>    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L24:
    push qword [rbp+16]
    push 18
    call f_GDGameGlobals__uset_PARAM_NODE_17190 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L25
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L25:
    push qword [rbp+16]
    push 19
    call f_GDGameGlobals__uset_NODE_</xsl:text><xsl:value-of select="$node17194"/><xsl:text> ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L26
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L26:
    push qword [rbp+16]
    push 20
    call f_GDGameGlobals__uset_PARAM_NODE_17202 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L27
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L27:
    push qword [rbp+16]
    push 21
    call f_GDGameGlobals__uset_PARAM_NODE_17205 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L28
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L28:
    push qword [rbp+16]
    push 22
    call f_GDGameGlobals__uset_PARAM_NODE_17208 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L29
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L29:
    push qword [rbp+16]
    push 23
    call f_GDGameGlobals__uset_NODE_</xsl:text><xsl:value-of select="$node17212"/><xsl:text> ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L30
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L30:
    push qword [rbp+16]
    push 24
    call f_GDGameGlobals__uset_PARAM_NODE_17220 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L31
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L31:
    push qword [rbp+16]
    push 25
    call f_GDGameGlobals__uset_PARAM_NODE_17223 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L32
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L32:
    push qword [rbp+16]
    push 26
    call f_GDGameGlobals__uset_PARAM_NODE_17226 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L33
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L33:
    push qword [rbp+16]
    push 27
    call f_GDGameGlobals__uset_NODE_</xsl:text><xsl:value-of select="$node17230"/><xsl:text> ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L34
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L34:
    push qword [rbp+16]
    push 28
    call f_GDGameGlobals__uset_PARAM_NODE_17238 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L35
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L35:
    push qword [rbp+16]
    push 29
    call f_GDGameGlobals__uset_PARAM_NODE_17241 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L36
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L36:
    push qword [rbp+16]
    push 30
    call f_GDGameGlobals__uset_PARAM_NODE_17244 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L37
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L37:
    push qword [rbp+16]
    push 31
    call f_GDGameGlobals__uset_NODE_</xsl:text><xsl:value-of select="$node17248"/><xsl:text> ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L38
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L38:
    push qword [rbp+16]
    push 32
    call f_GDGameGlobals__uset_PARAM_NODE_17256 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L39
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L39:
    push qword [rbp+16]
    push 33
    call f_GDGameGlobals__uset_PARAM_NODE_17259 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L40
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L40:
    push qword [rbp+16]
    push 34
    call f_GDGameGlobals__uset_PARAM_NODE_17262 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L41
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L41:
    push qword [rbp+16]
    push 35
    call f_GDGameGlobals__uset_NODE_</xsl:text><xsl:value-of select="$node17266"/><xsl:text> ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L42
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L42:
    push qword [rbp+16]
    push 36
    call f_GDGameGlobals__uset_PARAM_NODE_17274 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L43
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L43:
    push qword [rbp+16]
    push 37
    call f_GDGameGlobals__uset_PARAM_NODE_17277 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L44
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L44:
    push qword [rbp+16]
    push 38
    call f_GDGameGlobals__uset_PARAM_NODE_17280 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L45
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L45:
    push qword [rbp+16]
    push 39
    call f_GDGameGlobals__uset_NODE_</xsl:text><xsl:value-of select="$node17284"/><xsl:text> ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L46
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L46:
    push qword [rbp+16]
    push 40
    call f_GDGameGlobals__uset_PARAM_NODE_17292 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L47
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L47:
    push qword [rbp+16]
    push 41
    call f_GDGameGlobals__uset_PARAM_NODE_17295 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L48
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L48:
    push qword [rbp+16]
    push 42
    call f_GDGameGlobals__uset_PARAM_NODE_17298 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L49
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L49:
    push qword [rbp+16]
    push 43
    call f_GDGameGlobals__uset_NODE_</xsl:text><xsl:value-of select="$node17302"/><xsl:text> ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L50
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L50:
    push qword [rbp+16]
    push 44
    call f_GDGameGlobals__uset_PARAM_NODE_17310 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L51
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L51:
    push qword [rbp+16]
    push 45
    call f_GDGameGlobals__uset_PARAM_NODE_17313 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L52
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L52:
    push qword [rbp+16]
    push 46
    call f_GDGameGlobals__uset_PARAM_NODE_17316 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L53
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L53:
    push qword [rbp+16]
    push 47
    call f_GDGameGlobals__uset_NODE_</xsl:text><xsl:value-of select="$node17320"/><xsl:text> ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L54
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L54:
    push qword [rbp+16]
    push 48
    call f_GDGameGlobals__uset_PARAM_NODE_17328 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L55
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L55:
    push qword [rbp+16]
    push 49
    call f_GDGameGlobals__uset_PARAM_NODE_17331 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L56
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L56:
    push qword [rbp+16]
    push 50
    call f_GDGameGlobals__uset_PARAM_NODE_17334 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L57
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L57:
    push qword [rbp+16]
    push 51
    call f_GDGameGlobals__uset_NODE_</xsl:text><xsl:value-of select="$node17338"/><xsl:text> ; jsig II&gt;I
</xsl:text>
</xsl:template>

<xsl:template name="fragment5">
<xsl:text>    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L58
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L58:
    push qword [rbp+16]
    push 52
    call f_GDGameGlobals__uset_PARAM_NODE_17346 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L59
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L59:
    push qword [rbp+16]
    push 53
    call f_GDGameGlobals__uset_PARAM_NODE_17349 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L60
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L60:
    push qword [rbp+16]
    push 54
    call f_GDGameGlobals__uset_PARAM_NODE_17352 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L61
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L61:
    push qword [rbp+16]
    push 55
    call f_GDGameGlobals__uset_NODE_</xsl:text><xsl:value-of select="$node17356"/><xsl:text> ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L62
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L62:
    push qword [rbp+16]
    push 56
    call f_GDGameGlobals__uset_NODE_</xsl:text><xsl:value-of select="$node17386"/><xsl:text> ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L63
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L63:
    push qword [rbp+16]
    push 57
    call f_GDGameGlobals__uset_NODE_</xsl:text><xsl:value-of select="$node17416"/><xsl:text> ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L64
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L64:
    push qword [rbp+16]
    push 58
    call f_GDGameGlobals__uset_NODE_</xsl:text><xsl:value-of select="$node17421"/><xsl:text> ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L65
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L65:
    push qword [rbp+16]
    push 59
    call f_GDGameGlobals__uset_PARAM_NODE_17429 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L66
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L66:
    push qword [rbp+16]
    push 60
    call f_GDGameGlobals__uset_PARAM_NODE_17432 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L67
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L67:
    push qword [rbp+16]
    push 61
    call f_GDGameGlobals__uset_PARAM_NODE_17435 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L68
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L68:
    push qword [rbp+16]
    push 62
    call f_GDGameGlobals__uset_NODE_</xsl:text><xsl:value-of select="$node17439"/><xsl:text> ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L69
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L69:
    push qword [rbp+16]
    push 63
    call f_GDGameGlobals__uset_PARAM_NODE_17447 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L70
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L70:
    push qword [rbp+16]
    push 64
    call f_GDGameGlobals__uset_PARAM_NODE_17450 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L71
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L71:
    push qword [rbp+16]
    push 65
    call f_GDGameGlobals__uset_PARAM_NODE_17453 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L72
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L72:
    push qword [rbp+16]
    push 66
    call f_GDGameGlobals__uset_NODE_</xsl:text><xsl:value-of select="$node17461"/><xsl:text> ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L73
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L73:
    push qword [rbp+16]
    push 67
    call f_GDGameGlobals__uset_NODE_</xsl:text><xsl:value-of select="$node17466"/><xsl:text> ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L74
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L74:
    push qword [rbp+16]
    push 68
    call f_GDGameGlobals__uset_PARAM_NODE_17474 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L75
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L75:
    push qword [rbp+16]
    push 69
    call f_GDGameGlobals__uset_PARAM_NODE_17477 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L76
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L76:
    push qword [rbp+16]
    push 70
    call f_GDGameGlobals__uset_PARAM_NODE_17480 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L77
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L77:
    push qword [rbp+16]
    push 71
    call f_GDGameGlobals__uset_NODE_</xsl:text><xsl:value-of select="$node17484"/><xsl:text> ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L78
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L78:
    push qword [rbp+16]
    push 72
    call f_GDGameGlobals__uset_PARAM_NODE_17492 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L79
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L79:
    push qword [rbp+16]
    push 73
    call f_GDGameGlobals__uset_PARAM_NODE_17495 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L80
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L80:
    push qword [rbp+16]
    push 74
    call f_GDGameGlobals__uset_PARAM_NODE_17498 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L81
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L81:
    push qword [rbp+16]
    push 75
    call f_GDGameGlobals__uset_NODE_</xsl:text><xsl:value-of select="$node17506"/><xsl:text> ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L82
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L82:
    push qword [rbp+16]
    push 76
    call f_GDGameGlobals__uset_NODE_</xsl:text><xsl:value-of select="$node17511"/><xsl:text> ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L83
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L83:
    push qword [rbp+16]
    push 77
    call f_GDGameGlobals__uset_PARAM_NODE_17519 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L84
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L84:
    push qword [rbp+16]
    push 78
    call f_GDGameGlobals__uset_PARAM_NODE_17522 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L85
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L85:
    push qword [rbp+16]
    push 79
    call f_GDGameGlobals__uset_PARAM_NODE_17525 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L86
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L86:
    push qword [rbp+16]
    push 80
    call f_GDGameGlobals__uset_NODE_</xsl:text><xsl:value-of select="$node17529"/><xsl:text> ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L87
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L87:
    push qword [rbp+16]
    push 81
    call f_GDGameGlobals__uset_PARAM_NODE_17537 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L88
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L88:
    push qword [rbp+16]
    push 82
    call f_GDGameGlobals__uset_PARAM_NODE_17540 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L89
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L89:
    push qword [rbp+16]
    push 83
    call f_GDGameGlobals__uset_PARAM_NODE_17543 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L90
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L90:
    push qword [rbp+16]
    push 84
    call f_GDGameGlobals__uset_NODE_</xsl:text><xsl:value-of select="$node17551"/><xsl:text> ; jsig II&gt;I
</xsl:text>
</xsl:template>

<xsl:template name="fragment6">
<xsl:text>    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L91
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L91:
    push qword [rbp+16]
    push 85
    call f_GDGameGlobals__uset_NODE_</xsl:text><xsl:value-of select="$node17556"/><xsl:text> ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L92
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L92:
    push qword [rbp+16]
    push 86
    call f_GDGameGlobals__uset_PARAM_NODE_17564 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L93
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L93:
    push qword [rbp+16]
    push 87
    call f_GDGameGlobals__uset_PARAM_NODE_17567 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L94
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L94:
    push qword [rbp+16]
    push 88
    call f_GDGameGlobals__uset_PARAM_NODE_17570 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L95
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L95:
    push qword [rbp+16]
    push 89
    call f_GDGameGlobals__uset_NODE_</xsl:text><xsl:value-of select="$node17574"/><xsl:text> ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L96
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L96:
    push qword [rbp+16]
    push 90
    call f_GDGameGlobals__uset_PARAM_NODE_17582 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L97
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L97:
    push qword [rbp+16]
    push 91
    call f_GDGameGlobals__uset_PARAM_NODE_17585 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L98
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L98:
    push qword [rbp+16]
    push 92
    call f_GDGameGlobals__uset_PARAM_NODE_17588 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L99
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L99:
    push qword [rbp+16]
    push 93
    call f_GDGameGlobals__uset_NODE_</xsl:text><xsl:value-of select="$node17596"/><xsl:text> ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L100
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L100:
    push qword [rbp+16]
    push 94
    call f_GDGameGlobals__uset_NODE_</xsl:text><xsl:value-of select="$node17626"/><xsl:text> ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L101
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L101:
    push qword [rbp+16]
    push 95
    call f_GDGameGlobals__uset_NODE_17634 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L102
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L102:
    push qword [rbp+16]
    push 96
    call f_GDGameGlobals__uset_PARAM_NODE_17642 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L103
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L103:
    push qword [rbp+16]
    push 97
    call f_GDGameGlobals__uset_PARAM_NODE_17644 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L104
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L104:
    push qword [rbp+16]
    push 98
    call f_GDGameGlobals__uset_PARAM_NODE_17647 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L105
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L105:
    push qword [rbp+16]
    push 99
    call f_GDGameGlobals__uset_PARAM_NODE_17650 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L106
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L106:
    push qword [rbp+16]
    push 100
    call f_GDGameGlobals__uset_PARAM_NODE_17653 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L107
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L107:
    push qword [rbp+16]
    push 101
    call f_GDGameGlobals__uset_NODE_17658 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L108
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L108:
    push qword [rbp+16]
    push 102
    call f_GDGameGlobals__uset_NODE_17688 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L109
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L109:
    push qword [rbp+16]
    push 103
    call f_GDGameGlobals__uset_NODE_17699 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L110
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L110:
    push qword [rbp+16]
    push 104
    call f_GDGameGlobals__uset_PARAM_NODE_17707 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L111
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L111:
    push qword [rbp+16]
    push 105
    call f_GDGameGlobals__uset_PARAM_NODE_17709 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L112
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L112:
    push qword [rbp+16]
    push 106
    call f_GDGameGlobals__uset_PARAM_NODE_17712 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L113
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L113:
    push qword [rbp+16]
    push 107
    call f_GDGameGlobals__uset_PARAM_NODE_17715 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L114
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L114:
    push qword [rbp+16]
    push 108
    call f_GDGameGlobals__uset_PARAM_NODE_17718 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L115
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L115:
    push qword [rbp+16]
    push 109
    call f_GDGameGlobals__uset_NODE_17722 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L116
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L116:
    push qword [rbp+16]
    push 110
    call f_GDGameGlobals__uset_NODE_17727 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L117
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L117:
    push qword [rbp+16]
    push 111
    call f_GDGameGlobals__uset_PARAM_NODE_17735 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L118
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L118:
    push qword [rbp+16]
    push 112
    call f_GDGameGlobals__uset_PARAM_NODE_17738 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L119
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L119:
    push qword [rbp+16]
    push 113
    call f_GDGameGlobals__uset_PARAM_NODE_17741 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L120
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L120:
    push qword [rbp+16]
    push 114
    call f_GDGameGlobals__uset_PARAM_NODE_17744 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L121
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L121:
    push qword [rbp+16]
    push 115
    call f_GDGameGlobals__uset_NODE_17748 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L122
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L122:
    push qword [rbp+16]
    push 116
    call f_GDGameGlobals__uset_PARAM_NODE_17756 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L123
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L123:
    push qword [rbp+16]
    push 117
    call f_GDGameGlobals__uset_PARAM_NODE_17759 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L124
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L124:
    push qword [rbp+16]
    push 118
    call f_GDGameGlobals__uset_PARAM_NODE_17762 ; jsig II&gt;I
</xsl:text>
</xsl:template>

<xsl:template name="fragment7">
<xsl:text>    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L125
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L125:
    push qword [rbp+16]
    push 119
    call f_GDGameGlobals__uset_PARAM_NODE_</xsl:text><xsl:value-of select="$node17765"/><xsl:text> ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L126
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L126:
    push qword [rbp+16]
    push 120
    call f_GDGameGlobals__uset_NODE_17773 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L127
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L127:
    push qword [rbp+16]
    push 121
    call f_GDGameGlobals__uset_NODE_17778 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L128
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L128:
    push qword [rbp+16]
    push 122
    call f_GDGameGlobals__uset_PARAM_NODE_17786 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L129
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L129:
    push qword [rbp+16]
    push 123
    call f_GDGameGlobals__uset_PARAM_NODE_17789 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L130
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L130:
    push qword [rbp+16]
    push 124
    call f_GDGameGlobals__uset_PARAM_NODE_17792 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L131
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L131:
    push qword [rbp+16]
    push 125
    call f_GDGameGlobals__uset_NODE_17801 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L132
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L132:
    push qword [rbp+16]
    push 126
    call f_GDGameGlobals__uset_NODE_17831 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L133
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L133:
    push qword [rbp+16]
    push 127
    call f_GDGameGlobals__uset_NODE_</xsl:text><xsl:value-of select="$node17836"/><xsl:text> ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L134
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L134:
    push qword [rbp+16]
    push 128
    call f_GDGameGlobals__uset_PARAM_NODE_17844 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L135
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L135:
    push qword [rbp+16]
    push 129
    call f_GDGameGlobals__uset_PARAM_NODE_17846 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L136
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L136:
    push qword [rbp+16]
    push 130
    call f_GDGameGlobals__uset_PARAM_NODE_17849 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L137
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L137:
    push qword [rbp+16]
    push 131
    call f_GDGameGlobals__uset_PARAM_NODE_17852 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L138
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L138:
    push qword [rbp+16]
    push 132
    call f_GDGameGlobals__uset_PARAM_NODE_17855 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L139
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L139:
    push qword [rbp+16]
    push 133
    call f_GDGameGlobals__uset_NODE_17859 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L140
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L140:
    push qword [rbp+16]
    push 134
    call f_GDGameGlobals__uset_NODE_17864 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L141
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L141:
    push qword [rbp+16]
    push 135
    call f_GDGameGlobals__uset_PARAM_NODE_17872 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L142
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L142:
    push qword [rbp+16]
    push 136
    call f_GDGameGlobals__uset_PARAM_NODE_17875 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L143
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L143:
    push qword [rbp+16]
    push 137
    call f_GDGameGlobals__uset_PARAM_NODE_17878 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L144
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L144:
    push qword [rbp+16]
    push 138
    call f_GDGameGlobals__uset_PARAM_NODE_17881 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L145
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L145:
    push qword [rbp+16]
    push 139
    call f_GDGameGlobals__uset_NODE_17885 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L146
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L146:
    push qword [rbp+16]
    push 140
    call f_GDGameGlobals__uset_PARAM_NODE_17893 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L147
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L147:
    push qword [rbp+16]
    push 141
    call f_GDGameGlobals__uset_PARAM_NODE_17896 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L148
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L148:
    push qword [rbp+16]
    push 142
    call f_GDGameGlobals__uset_PARAM_NODE_17899 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L149
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L149:
    push qword [rbp+16]
    push 143
    call f_GDGameGlobals__uset_PARAM_NODE_17902 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L150
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L150:
    push qword [rbp+16]
    push 144
    call f_GDGameGlobals__uset_NODE_17910 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L151
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L151:
    push qword [rbp+16]
    push 145
    call f_GDGameGlobals__uset_NODE_17915 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L152
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L152:
    push qword [rbp+16]
    push 146
    call f_GDGameGlobals__uset_PARAM_NODE_17923 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L153
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L153:
    push qword [rbp+16]
    push 147
    call f_GDGameGlobals__uset_PARAM_NODE_17926 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L154
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L154:
    push qword [rbp+16]
    push 148
    call f_GDGameGlobals__uset_PARAM_NODE_17929 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L155
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L155:
    push qword [rbp+16]
    push 149
    call f_GDGameGlobals__uset_NODE_17933 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L156
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L156:
    push qword [rbp+16]
    push 150
    call f_GDGameGlobals__uset_PARAM_NODE_17941 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L157
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L157:
    push qword [rbp+16]
    push 151
    call f_GDGameGlobals__uset_PARAM_NODE_17944 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L158
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L158:
    push qword [rbp+16]
    push 152
    call f_GDGameGlobals__uset_PARAM_NODE_17947 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
</xsl:text>
</xsl:template>

<xsl:template name="fragment8">
<xsl:text>    add rsp, 8
    test rax, rax
    jz .L159
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L159:
    push qword [rbp+16]
    push 153
    call f_GDGameGlobals__uset_NODE_17956 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L160
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L160:
    push qword [rbp+16]
    push 154
    call f_GDGameGlobals__uset_NODE_17961 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L161
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L161:
    push qword [rbp+16]
    push 155
    call f_GDGameGlobals__uset_NODE_17979 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L162
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L162:
    push qword [rbp+16]
    push 156
    call f_GDGameGlobals__uset_NODE_17981 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L163
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L163:
    push qword [rbp+16]
    push 157
    call f_GDGameGlobals__uset_NODE_</xsl:text><xsl:value-of select="$node18005"/><xsl:text> ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L164
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L164:
    push qword [rbp+16]
    push 158
    call f_GDGameGlobals__uset_PARAM_NODE_18013 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L165
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L165:
    push qword [rbp+16]
    push 159
    call f_GDGameGlobals__uset_PARAM_NODE_18015 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L166
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L166:
    push qword [rbp+16]
    push 160
    call f_GDGameGlobals__uset_PARAM_NODE_18018 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L167
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L167:
    push qword [rbp+16]
    push 161
    call f_GDGameGlobals__uset_PARAM_NODE_18021 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L168
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L168:
    push qword [rbp+16]
    push 162
    call f_GDGameGlobals__uset_PARAM_NODE_18024 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L169
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L169:
    push qword [rbp+16]
    push 163
    call f_GDGameGlobals__uset_NODE_18027 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L170
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L170:
    push qword [rbp+16]
    push 164
    call f_GDGameGlobals__uset_PARAM_NODE_18035 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L171
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L171:
    push qword [rbp+16]
    push 165
    call f_GDGameGlobals__uset_PARAM_NODE_18038 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L172
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L172:
    push qword [rbp+16]
    push 166
    call f_GDGameGlobals__uset_PARAM_NODE_18041 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L173
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L173:
    push qword [rbp+16]
    push 167
    call f_GDGameGlobals__uset_NODE_18045 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L174
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L174:
    push qword [rbp+16]
    push 168
    call f_GDGameGlobals__uset_PARAM_NODE_18053 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L175
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L175:
    push qword [rbp+16]
    push 169
    call f_GDGameGlobals__uset_PARAM_NODE_18055 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L176
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L176:
    push qword [rbp+16]
    push 170
    call f_GDGameGlobals__uset_PARAM_NODE_18058 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L177
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L177:
    push qword [rbp+16]
    push 171
    call f_GDGameGlobals__uset_PARAM_NODE_18061 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L178
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L178:
    push qword [rbp+16]
    push 172
    call f_GDGameGlobals__uset_PARAM_NODE_18064 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L179
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L179:
    push qword [rbp+16]
    push 173
    call f_GDGameGlobals__uset_NODE_18067 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L180
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L180:
    push qword [rbp+16]
    push 174
    call f_GDGameGlobals__uset_PARAM_NODE_18075 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L181
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L181:
    push qword [rbp+16]
    push 175
    call f_GDGameGlobals__uset_PARAM_NODE_18078 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L182
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L182:
    push qword [rbp+16]
    push 176
    call f_GDGameGlobals__uset_PARAM_NODE_18081 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L183
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L183:
    push qword [rbp+16]
    push 177
    call f_GDGameGlobals__uset_NODE_18085 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L184
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L184:
    push qword [rbp+16]
    push 178
    call f_GDGameGlobals__uset_PARAM_NODE_18093 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L185
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L185:
    push qword [rbp+16]
    push 179
    call f_GDGameGlobals__uset_PARAM_NODE_18095 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L186
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L186:
    push qword [rbp+16]
    push 180
    call f_GDGameGlobals__uset_PARAM_NODE_18098 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L187
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L187:
    push qword [rbp+16]
    push 181
    call f_GDGameGlobals__uset_PARAM_NODE_</xsl:text><xsl:value-of select="$node18101"/><xsl:text> ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L188
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L188:
    push qword [rbp+16]
    push 182
    call f_GDGameGlobals__uset_PARAM_NODE_18104 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L189
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L189:
    push qword [rbp+16]
    push 183
    call f_GDGameGlobals__uset_NODE_18107 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L190
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L190:
    push qword [rbp+16]
    push 184
    call f_GDGameGlobals__uset_PARAM_NODE_18115 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L191
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L191:
    push qword [rbp+16]
    push 185
    call f_GDGameGlobals__uset_PARAM_NODE_18118 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L192
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L192:
    push qword [rbp+16]
    push 186
    call f_GDGameGlobals__uset_PARAM_NODE_18121 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L193
</xsl:text>
</xsl:template>

<xsl:template name="fragment9">
<xsl:text>    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L193:
    push qword [rbp+16]
    push 187
    call f_GDGameGlobals__uset_NODE_18127 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L194
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L194:
    push qword [rbp+16]
    push 188
    call f_GDGameGlobals__uset_NODE_18132 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L195
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L195:
    push qword [rbp+16]
    push 189
    call f_GDGameGlobals__uset_PARAM_NODE_18140 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L196
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L196:
    push qword [rbp+16]
    push 190
    call f_GDGameGlobals__uset_PARAM_NODE_18143 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L197
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L197:
    push qword [rbp+16]
    push 191
    call f_GDGameGlobals__uset_PARAM_NODE_18146 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L198
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L198:
    push qword [rbp+16]
    push 192
    call f_GDGameGlobals__uset_NODE_18150 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L199
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L199:
    push qword [rbp+16]
    push 193
    call f_GDGameGlobals__uset_PARAM_NODE_18158 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L200
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L200:
    push qword [rbp+16]
    push 194
    call f_GDGameGlobals__uset_PARAM_NODE_</xsl:text><xsl:value-of select="$node18161"/><xsl:text> ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L201
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L201:
    push qword [rbp+16]
    push 195
    call f_GDGameGlobals__uset_PARAM_NODE_18164 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L202
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L202:
    push qword [rbp+16]
    push 196
    call f_GDGameGlobals__uset_NODE_18168 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L203
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L203:
    push qword [rbp+16]
    push 197
    call f_GDGameGlobals__uset_PARAM_NODE_18176 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L204
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L204:
    push qword [rbp+16]
    push 198
    call f_GDGameGlobals__uset_PARAM_NODE_</xsl:text><xsl:value-of select="$node18179"/><xsl:text> ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L205
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L205:
    push qword [rbp+16]
    push 199
    call f_GDGameGlobals__uset_PARAM_NODE_18182 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L206
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L206:
    push qword [rbp+16]
    push 200
    call f_GDGameGlobals__uset_NODE_18188 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L207
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L207:
    push qword [rbp+16]
    push 201
    call f_GDGameGlobals__uset_NODE_18211 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L208
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L208:
    push qword [rbp+16]
    push 202
    call f_GDGameGlobals__uset_NODE_18241 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L209
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L209:
    push qword [rbp+16]
    push 203
    call f_GDGameGlobals__uset_NODE_18246 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L210
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L210:
    push qword [rbp+16]
    push 204
    call f_GDGameGlobals__uset_NODE_18264 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L211
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L211:
    push qword [rbp+16]
    push 205
    call f_GDGameGlobals__uset_PARAM_NODE_18272 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L212
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L212:
    push qword [rbp+16]
    push 206
    call f_GDGameGlobals__uset_PARAM_NODE_</xsl:text><xsl:value-of select="$node18275"/><xsl:text> ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L213
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L213:
    push qword [rbp+16]
    push 207
    call f_GDGameGlobals__uset_PARAM_NODE_18278 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L214
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L214:
    push qword [rbp+16]
    push 208
    call f_GDGameGlobals__uset_NODE_18282 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L215
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L215:
    push qword [rbp+16]
    push 209
    call f_GDGameGlobals__uset_PARAM_NODE_18290 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L216
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L216:
    push qword [rbp+16]
    push 210
    call f_GDGameGlobals__uset_PARAM_NODE_</xsl:text><xsl:value-of select="$node18293"/><xsl:text> ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L217
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L217:
    push qword [rbp+16]
    push 211
    call f_GDGameGlobals__uset_PARAM_NODE_18296 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L218
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L218:
    push qword [rbp+16]
    push 212
    call f_GDGameGlobals__uset_NODE_18301 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L219
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L219:
    push qword [rbp+16]
    push 213
    call f_GDGameGlobals__uset_NODE_18306 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L220
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L220:
    push qword [rbp+16]
    push 214
    call f_GDGameGlobals__uset_NODE_18324 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L221
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L221:
    push qword [rbp+16]
    push 215
    call f_GDGameGlobals__uset_PARAM_NODE_18332 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L222
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L222:
    push qword [rbp+16]
    push 216
    call f_GDGameGlobals__uset_PARAM_NODE_18334 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L223
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L223:
    push qword [rbp+16]
    push 217
    call f_GDGameGlobals__uset_NODE_18338 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L224
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L224:
    push qword [rbp+16]
    push 218
    call f_GDGameGlobals__uset_PARAM_NODE_18346 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L225
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L225:
    push qword [rbp+16]
    push 219
    call f_GDGameGlobals__uset_NODE_18350 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L226
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L226:
    push qword [rbp+16]
    push 220
    call f_GDGameGlobals__uset_PARAM_NODE_18358 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
</xsl:text>
</xsl:template>

<xsl:template name="fragment10">
<xsl:text>    jz .L227
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L227:
    push qword [rbp+16]
    push 221
    call f_GDGameGlobals__uset_NODE_18362 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L228
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L228:
    push qword [rbp+16]
    push 222
    call f_GDGameGlobals__uset_PARAM_NODE_18370 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L229
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L229:
    push qword [rbp+16]
    push 223
    call f_GDGameGlobals__uset_NODE_18375 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L230
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L230:
    push qword [rbp+16]
    push 224
    call f_GDGameGlobals__uset_NODE_18380 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L231
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L231:
    push qword [rbp+16]
    push 225
    call f_GDGameGlobals__uset_NODE_18397 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L232
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L232:
    push qword [rbp+16]
    push 226
    call f_GDGameGlobals__uset_NODE_18402 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L233
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L233:
    push qword [rbp+16]
    push 227
    call f_GDGameGlobals__uset_PARAM_NODE_18410 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L234
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L234:
    push qword [rbp+16]
    push 228
    call f_GDGameGlobals__uset_PARAM_NODE_18413 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L235
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L235:
    push qword [rbp+16]
    push 229
    call f_GDGameGlobals__uset_PARAM_NODE_18416 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L236
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L236:
    push qword [rbp+16]
    push 230
    call f_GDGameGlobals__uset_NODE_18420 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L237
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L237:
    push qword [rbp+16]
    push 231
    call f_GDGameGlobals__uset_PARAM_NODE_18428 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L238
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L238:
    push qword [rbp+16]
    push 232
    call f_GDGameGlobals__uset_PARAM_NODE_18431 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L239
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L239:
    push qword [rbp+16]
    push 233
    call f_GDGameGlobals__uset_PARAM_NODE_18434 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L240
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L240:
    push qword [rbp+16]
    push 234
    call f_GDGameGlobals__uset_NODE_18438 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L241
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L241:
    push qword [rbp+16]
    push 235
    call f_GDGameGlobals__uset_PARAM_NODE_18446 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L242
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L242:
    push qword [rbp+16]
    push 236
    call f_GDGameGlobals__uset_PARAM_NODE_18449 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L243
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L243:
    push qword [rbp+16]
    push 237
    call f_GDGameGlobals__uset_PARAM_NODE_18452 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L244
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L244:
    push qword [rbp+16]
    push 238
    call f_GDGameGlobals__uset_NODE_18456 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L245
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L245:
    push qword [rbp+16]
    push 239
    call f_GDGameGlobals__uset_NODE_18461 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L246
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L246:
    push qword [rbp+16]
    push 240
    call f_GDGameGlobals__uset_NODE_18463 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L247
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L247:
    push qword [rbp+16]
    push 241
    call f_GDGameGlobals__uset_NODE_18481 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L248
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L248:
    push qword [rbp+16]
    push 242
    call f_GDGameGlobals__uset_NODE_18506 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L249
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L249:
    push qword [rbp+16]
    push 243
    call f_GDGameGlobals__uset_PARAM_NODE_18514 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L250
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L250:
    push qword [rbp+16]
    push 244
    call f_GDGameGlobals__uset_PARAM_NODE_18516 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L251
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L251:
    push qword [rbp+16]
    push 245
    call f_GDGameGlobals__uset_PARAM_NODE_18519 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L252
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L252:
    push qword [rbp+16]
    push 246
    call f_GDGameGlobals__uset_PARAM_NODE_18522 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L253
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L253:
    push qword [rbp+16]
    push 247
    call f_GDGameGlobals__uset_PARAM_NODE_18525 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L254
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L254:
    push qword [rbp+16]
    push 248
    call f_GDGameGlobals__uset_NODE_18528 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L255
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L255:
    push qword [rbp+16]
    push 249
    call f_GDGameGlobals__uset_PARAM_NODE_18536 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L256
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L256:
    push qword [rbp+16]
    push 250
    call f_GDGameGlobals__uset_PARAM_NODE_18539 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L257
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L257:
    push qword [rbp+16]
    push 251
    call f_GDGameGlobals__uset_PARAM_NODE_18542 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L258
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L258:
    push qword [rbp+16]
    push 252
    call f_GDGameGlobals__uset_NODE_18551 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L259
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L259:
    push qword [rbp+16]
    push 253
    call f_GDGameGlobals__uset_NODE_</xsl:text><xsl:value-of select="$node18556"/><xsl:text> ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L260
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L260:
    push qword [rbp+16]
    push 254
    call f_GDGameGlobals__uset_PARAM_NODE_18564 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L261
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L261:
    push qword [rbp+16]
</xsl:text>
</xsl:template>

<xsl:template name="fragment11">
<xsl:text>    push 255
    call f_GDGameGlobals__uset_PARAM_NODE_18567 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L262
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L262:
    push qword [rbp+16]
    push 256
    call f_GDGameGlobals__uset_PARAM_NODE_18570 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L263
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L263:
    push qword [rbp+16]
    push 257
    call f_GDGameGlobals__uset_NODE_18574 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L264
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L264:
    push qword [rbp+16]
    push 258
    call f_GDGameGlobals__uset_PARAM_NODE_18582 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L265
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L265:
    push qword [rbp+16]
    push 259
    call f_GDGameGlobals__uset_PARAM_NODE_18585 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L266
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L266:
    push qword [rbp+16]
    push 260
    call f_GDGameGlobals__uset_PARAM_NODE_18588 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L267
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L267:
    push qword [rbp+16]
    push 261
    call f_GDGameGlobals__uset_NODE_18592 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L268
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L268:
    push qword [rbp+16]
    push 262
    call f_GDGameGlobals__uset_PARAM_NODE_18600 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L269
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L269:
    push qword [rbp+16]
    push 263
    call f_GDGameGlobals__uset_PARAM_NODE_18603 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L270
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L270:
    push qword [rbp+16]
    push 264
    call f_GDGameGlobals__uset_PARAM_NODE_18606 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L271
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L271:
    push qword [rbp+16]
    push 265
    call f_GDGameGlobals__uset_NODE_18610 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L272
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L272:
    push qword [rbp+16]
    push 266
    call f_GDGameGlobals__uset_NODE_18615 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L273
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L273:
    push qword [rbp+16]
    push 267
    call f_GDGameGlobals__uset_NODE_18617 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L274
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L274:
    push qword [rbp+16]
    push 268
    call f_GDGameGlobals__uset_NODE_18635 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L275
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L275:
    push qword [rbp+16]
    push 269
    call f_GDGameGlobals__uset_NODE_18660 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L276
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L276:
    push qword [rbp+16]
    push 270
    call f_GDGameGlobals__uset_PARAM_NODE_18668 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L277
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L277:
    push qword [rbp+16]
    push 271
    call f_GDGameGlobals__uset_PARAM_NODE_18670 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L278
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L278:
    push qword [rbp+16]
    push 272
    call f_GDGameGlobals__uset_PARAM_NODE_18673 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L279
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L279:
    push qword [rbp+16]
    push 273
    call f_GDGameGlobals__uset_PARAM_NODE_18676 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L280
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L280:
    push qword [rbp+16]
    push 274
    call f_GDGameGlobals__uset_PARAM_NODE_18679 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L281
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L281:
    push qword [rbp+16]
    push 275
    call f_GDGameGlobals__uset_NODE_18682 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L282
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L282:
    push qword [rbp+16]
    push 276
    call f_GDGameGlobals__uset_PARAM_NODE_18690 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L283
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L283:
    push qword [rbp+16]
    push 277
    call f_GDGameGlobals__uset_PARAM_NODE_18693 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L284
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L284:
    push qword [rbp+16]
    push 278
    call f_GDGameGlobals__uset_PARAM_NODE_18696 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L285
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L285:
    push qword [rbp+16]
    push 279
    call f_GDGameGlobals__uset_NODE_18701 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L286
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L286:
    push qword [rbp+16]
    push 280
    call f_GDGameGlobals__uset_NODE_18711 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L287
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L287:
    push qword [rbp+16]
    push 281
    call f_GDGameGlobals__uset_NODE_18716 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L288
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L288:
    push qword [rbp+16]
    push 282
    call f_GDGameGlobals__uset_PARAM_NODE_18724 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L289
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L289:
    push qword [rbp+16]
    push 283
    call f_GDGameGlobals__uset_PARAM_NODE_18727 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L290
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L290:
    push qword [rbp+16]
    push 284
    call f_GDGameGlobals__uset_PARAM_NODE_18730 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L291
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L291:
    push qword [rbp+16]
    push 285
    call f_GDGameGlobals__uset_NODE_18734 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L292
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L292:
    push qword [rbp+16]
    push 286
    call f_GDGameGlobals__uset_PARAM_NODE_18742 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L293
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L293:
    push qword [rbp+16]
    push 287
    call f_GDGameGlobals__uset_PARAM_NODE_</xsl:text><xsl:value-of select="$node18745"/><xsl:text> ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L294
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L294:
    push qword [rbp+16]
    push 288
    call f_GDGameGlobals__uset_PARAM_NODE_18748 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L295
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L295:
    push qword [rbp+16]
    push 289
    call f_GDGameGlobals__uset_NODE_18752 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
</xsl:text>
</xsl:template>

<xsl:template name="fragment12">
<xsl:text>    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L296
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L296:
    push qword [rbp+16]
    push 290
    call f_GDGameGlobals__uset_PARAM_NODE_18760 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L297
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L297:
    push qword [rbp+16]
    push 291
    call f_GDGameGlobals__uset_PARAM_NODE_18763 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L298
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L298:
    push qword [rbp+16]
    push 292
    call f_GDGameGlobals__uset_PARAM_NODE_18766 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L299
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L299:
    push qword [rbp+16]
    push 293
    call f_GDGameGlobals__uset_NODE_18770 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L300
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L300:
    push qword [rbp+16]
    push 294
    call f_GDGameGlobals__uset_NODE_18775 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L301
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L301:
    push qword [rbp+16]
    push 295
    call f_GDGameGlobals__uset_NODE_18777 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L302
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L302:
    push qword [rbp+16]
    push 296
    call f_GDGameGlobals__uset_NODE_18795 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L303
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L303:
    push qword [rbp+16]
    push 297
    call f_GDGameGlobals__uset_NODE_</xsl:text><xsl:value-of select="$node18820"/><xsl:text> ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L304
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L304:
    push qword [rbp+16]
    push 298
    call f_GDGameGlobals__uset_PARAM_NODE_18828 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L305
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L305:
    push qword [rbp+16]
    push 299
    call f_GDGameGlobals__uset_PARAM_NODE_</xsl:text><xsl:value-of select="$node18830"/><xsl:text> ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L306
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L306:
    push qword [rbp+16]
    push 300
    call f_GDGameGlobals__uset_PARAM_NODE_18833 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L307
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L307:
    push qword [rbp+16]
    push 301
    call f_GDGameGlobals__uset_PARAM_NODE_18836 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L308
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L308:
    push qword [rbp+16]
    push 302
    call f_GDGameGlobals__uset_PARAM_NODE_18839 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L309
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L309:
    push qword [rbp+16]
    push 303
    call f_GDGameGlobals__uset_NODE_18842 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L310
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L310:
    push qword [rbp+16]
    push 304
    call f_GDGameGlobals__uset_PARAM_NODE_18850 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L311
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L311:
    push qword [rbp+16]
    push 305
    call f_GDGameGlobals__uset_PARAM_NODE_18853 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L312
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L312:
    push qword [rbp+16]
    push 306
    call f_GDGameGlobals__uset_PARAM_NODE_18856 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L313
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L313:
    push qword [rbp+16]
    push 307
    call f_GDGameGlobals__uset_NODE_18860 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L314
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L314:
    push qword [rbp+16]
    push 308
    call f_GDGameGlobals__uset_PARAM_NODE_18868 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L315
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L315:
    push qword [rbp+16]
    push 309
    call f_GDGameGlobals__uset_PARAM_NODE_18870 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L316
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L316:
    push qword [rbp+16]
    push 310
    call f_GDGameGlobals__uset_PARAM_NODE_18873 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L317
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L317:
    push qword [rbp+16]
    push 311
    call f_GDGameGlobals__uset_PARAM_NODE_18876 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L318
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L318:
    push qword [rbp+16]
    push 312
    call f_GDGameGlobals__uset_PARAM_NODE_18879 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L319
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L319:
    push qword [rbp+16]
    push 313
    call f_GDGameGlobals__uset_PARAM_NODE_18882 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L320
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L320:
    push qword [rbp+16]
    push 314
    call f_GDGameGlobals__uset_NODE_18890 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L321
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L321:
    push qword [rbp+16]
    push 315
    call f_GDGameGlobals__uset_NODE_18895 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L322
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L322:
    push qword [rbp+16]
    push 316
    call f_GDGameGlobals__uset_PARAM_NODE_18903 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L323
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L323:
    push qword [rbp+16]
    push 317
    call f_GDGameGlobals__uset_PARAM_NODE_18905 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L324
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L324:
    push qword [rbp+16]
    push 318
    call f_GDGameGlobals__uset_NODE_18909 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L325
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L325:
    push qword [rbp+16]
    push 319
    call f_GDGameGlobals__uset_PARAM_NODE_18917 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L326
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L326:
    push qword [rbp+16]
    push 320
    call f_GDGameGlobals__uset_PARAM_NODE_18919 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L327
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L327:
    push qword [rbp+16]
    push 321
    call f_GDGameGlobals__uset_PARAM_NODE_18922 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L328
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L328:
    push qword [rbp+16]
    push 322
    call f_GDGameGlobals__uset_PARAM_NODE_18925 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L329
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L329:
    push qword [rbp+16]
    push 323
    call f_GDGameGlobals__uset_PARAM_NODE_18928 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
</xsl:text>
</xsl:template>

<xsl:template name="fragment13">
<xsl:text>    test rax, rax
    jz .L330
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L330:
    push qword [rbp+16]
    push 324
    call f_GDGameGlobals__uset_PARAM_NODE_18931 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L331
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L331:
    push qword [rbp+16]
    push 325
    call f_GDGameGlobals__uset_NODE_18935 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L332
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L332:
    push qword [rbp+16]
    push 326
    call f_GDGameGlobals__uset_NODE_18965 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L333
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L333:
    push qword [rbp+16]
    push 327
    call f_GDGameGlobals__uset_NODE_18970 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L334
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L334:
    push qword [rbp+16]
    push 328
    call f_GDGameGlobals__uset_NODE_18975 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L335
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L335:
    push qword [rbp+16]
    push 329
    call f_GDGameGlobals__uset_NODE_18993 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L336
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L336:
    push qword [rbp+16]
    push 330
    call f_GDGameGlobals__uset_PARAM_NODE_19001 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L337
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L337:
    push qword [rbp+16]
    push 331
    call f_GDGameGlobals__uset_PARAM_NODE_19004 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L338
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L338:
    push qword [rbp+16]
    push 332
    call f_GDGameGlobals__uset_PARAM_NODE_19007 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L339
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L339:
    push qword [rbp+16]
    push 333
    call f_GDGameGlobals__uset_NODE_19011 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L340
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L340:
    push qword [rbp+16]
    push 334
    call f_GDGameGlobals__uset_PARAM_NODE_19019 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L341
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L341:
    push qword [rbp+16]
    push 335
    call f_GDGameGlobals__uset_PARAM_NODE_19022 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L342
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L342:
    push qword [rbp+16]
    push 336
    call f_GDGameGlobals__uset_PARAM_NODE_19025 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L343
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L343:
    push qword [rbp+16]
    push 337
    call f_GDGameGlobals__uset_NODE_19029 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L344
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L344:
    push qword [rbp+16]
    push 338
    call f_GDGameGlobals__uset_NODE_19034 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L345
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L345:
    push qword [rbp+16]
    push 339
    call f_GDGameGlobals__uset_NODE_19052 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L346
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L346:
    push qword [rbp+16]
    push 340
    call f_GDGameGlobals__uset_PARAM_NODE_19060 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L347
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L347:
    push qword [rbp+16]
    push 341
    call f_GDGameGlobals__uset_PARAM_NODE_19063 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L348
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L348:
    push qword [rbp+16]
    push 342
    call f_GDGameGlobals__uset_PARAM_NODE_19066 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L349
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L349:
    push qword [rbp+16]
    push 343
    call f_GDGameGlobals__uset_NODE_19072 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L350
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L350:
    push qword [rbp+16]
    push 344
    call f_GDGameGlobals__uset_NODE_19077 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L351
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L351:
    push qword [rbp+16]
    push 345
    call f_GDGameGlobals__uset_NODE_19095 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L352
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L352:
    push qword [rbp+16]
    push 346
    call f_GDGameGlobals__uset_PARAM_NODE_19103 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L353
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L353:
    push qword [rbp+16]
    push 347
    call f_GDGameGlobals__uset_PARAM_NODE_19106 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L354
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L354:
    push qword [rbp+16]
    push 348
    call f_GDGameGlobals__uset_PARAM_NODE_19109 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L355
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L355:
    push qword [rbp+16]
    push 349
    call f_GDGameGlobals__uset_NODE_19113 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L356
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L356:
    push qword [rbp+16]
    push 350
    call f_GDGameGlobals__uset_PARAM_NODE_19121 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L357
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L357:
    push qword [rbp+16]
    push 351
    call f_GDGameGlobals__uset_PARAM_NODE_19124 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L358
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L358:
    push qword [rbp+16]
    push 352
    call f_GDGameGlobals__uset_PARAM_NODE_19127 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L359
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L359:
    push qword [rbp+16]
    push 353
    call f_GDGameGlobals__uset_NODE_19136 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L360
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L360:
    push qword [rbp+16]
    push 354
    call f_GDGameGlobals__uset_NODE_19166 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L361
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L361:
    push qword [rbp+16]
    push 355
    call f_GDGameGlobals__uset_NODE_19171 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L362
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L362:
    push qword [rbp+16]
    push 356
    call f_GDGameGlobals__uset_NODE_19190 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L363
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L363:
    push qword [rbp+16]
    push 357
    call f_GDGameGlobals__uset_PARAM_NODE_19198 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L364
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L364:
    push qword [rbp+16]
    push 358
    call f_GDGameGlobals__uset_PARAM_NODE_19201 ; jsig II&gt;I
</xsl:text>
</xsl:template>

<xsl:template name="fragment14">
<xsl:text>    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L365
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L365:
    push qword [rbp+16]
    push 359
    call f_GDGameGlobals__uset_NODE_19206 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L366
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L366:
    push qword [rbp+16]
    push 360
    call f_GDGameGlobals__uset_NODE_19236 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L367
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L367:
    push qword [rbp+16]
    push 361
    call f_GDGameGlobals__uset_NODE_19241 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L368
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L368:
    push qword [rbp+16]
    push 362
    call f_GDGameGlobals__uset_NODE_19259 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L369
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L369:
    push qword [rbp+16]
    push 363
    call f_GDGameGlobals__uset_PARAM_NODE_19267 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L370
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L370:
    push qword [rbp+16]
    push 364
    call f_GDGameGlobals__uset_PARAM_NODE_19270 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L371
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L371:
    push qword [rbp+16]
    push 365
    call f_GDGameGlobals__uset_PARAM_NODE_19273 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L372
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L372:
    push qword [rbp+16]
    push 366
    call f_GDGameGlobals__uset_NODE_19277 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L373
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L373:
    push qword [rbp+16]
    push 367
    call f_GDGameGlobals__uset_PARAM_NODE_19285 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L374
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L374:
    push qword [rbp+16]
    push 368
    call f_GDGameGlobals__uset_PARAM_NODE_19288 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L375
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L375:
    push qword [rbp+16]
    push 369
    call f_GDGameGlobals__uset_PARAM_NODE_19291 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L376
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L376:
    push qword [rbp+16]
    push 370
    call f_GDGameGlobals__uset_NODE_19296 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L377
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L377:
    push qword [rbp+16]
    push 371
    call f_GDGameGlobals__uset_NODE_19301 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L378
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L378:
    push qword [rbp+16]
    push 372
    call f_GDGameGlobals__uset_NODE_19319 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L379
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L379:
    push qword [rbp+16]
    push 373
    call f_GDGameGlobals__uset_PARAM_NODE_19327 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L380
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L380:
    push qword [rbp+16]
    push 374
    call f_GDGameGlobals__uset_PARAM_NODE_19330 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L381
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L381:
    push qword [rbp+16]
    push 375
    call f_GDGameGlobals__uset_PARAM_NODE_19333 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L382
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L382:
    push qword [rbp+16]
    push 376
    call f_GDGameGlobals__uset_NODE_19337 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L383
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L383:
    push qword [rbp+16]
    push 377
    call f_GDGameGlobals__uset_PARAM_NODE_19345 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L384
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L384:
    push qword [rbp+16]
    push 378
    call f_GDGameGlobals__uset_PARAM_NODE_19348 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L385
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L385:
    push qword [rbp+16]
    push 379
    call f_GDGameGlobals__uset_PARAM_NODE_19351 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L386
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L386:
    push qword [rbp+16]
    push 380
    call f_GDGameGlobals__uset_NODE_19356 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L387
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L387:
    push qword [rbp+16]
    push 381
    call f_GDGameGlobals__uset_NODE_19361 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L388
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L388:
    push qword [rbp+16]
    push 382
    call f_GDGameGlobals__uset_NODE_19379 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L389
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L389:
    push qword [rbp+16]
    push 383
    call f_GDGameGlobals__uset_PARAM_NODE_19387 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L390
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L390:
    push qword [rbp+16]
    push 384
    call f_GDGameGlobals__uset_PARAM_NODE_19390 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L391
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L391:
    push qword [rbp+16]
    push 385
    call f_GDGameGlobals__uset_PARAM_NODE_19393 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L392
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L392:
    push qword [rbp+16]
    push 386
    call f_GDGameGlobals__uset_NODE_19397 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L393
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L393:
    push qword [rbp+16]
    push 387
    call f_GDGameGlobals__uset_PARAM_NODE_19405 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L394
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L394:
    push qword [rbp+16]
    push 388
    call f_GDGameGlobals__uset_PARAM_NODE_19408 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L395
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L395:
    push qword [rbp+16]
    push 389
    call f_GDGameGlobals__uset_PARAM_NODE_19411 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L396
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L396:
    push qword [rbp+16]
    push 390
    call f_GDGameGlobals__uset_NODE_19416 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L397
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L397:
    push qword [rbp+16]
    push 391
    call f_GDGameGlobals__uset_NODE_19421 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L398
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L398:
    push qword [rbp+16]
    push 392
    call f_GDGameGlobals__uset_NODE_19439 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L399
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
</xsl:text>
</xsl:template>

<xsl:template name="fragment15">
<xsl:text>    add rsp, 16
    jmp .ret
.L399:
    push qword [rbp+16]
    push 393
    call f_GDGameGlobals__uset_PARAM_NODE_</xsl:text><xsl:value-of select="$node19447"/><xsl:text> ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L400
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L400:
    push qword [rbp+16]
    push 394
    call f_GDGameGlobals__uset_PARAM_NODE_19450 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L401
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L401:
    push qword [rbp+16]
    push 395
    call f_GDGameGlobals__uset_PARAM_NODE_19453 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L402
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L402:
    push qword [rbp+16]
    push 396
    call f_GDGameGlobals__uset_NODE_19457 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L403
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L403:
    push qword [rbp+16]
    push 397
    call f_GDGameGlobals__uset_PARAM_NODE_19465 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L404
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L404:
    push qword [rbp+16]
    push 398
    call f_GDGameGlobals__uset_PARAM_NODE_19468 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L405
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L405:
    push qword [rbp+16]
    push 399
    call f_GDGameGlobals__uset_PARAM_NODE_19471 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L406
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L406:
    push qword [rbp+16]
    push 400
    call f_GDGameGlobals__uset_NODE_19476 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L407
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L407:
    push qword [rbp+16]
    push 401
    call f_GDGameGlobals__uset_NODE_19481 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L408
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L408:
    push qword [rbp+16]
    push 402
    call f_GDGameGlobals__uset_NODE_19499 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L409
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L409:
    push qword [rbp+16]
    push 403
    call f_GDGameGlobals__uset_PARAM_NODE_</xsl:text><xsl:value-of select="$node19507"/><xsl:text> ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L410
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L410:
    push qword [rbp+16]
    push 404
    call f_GDGameGlobals__uset_PARAM_NODE_19510 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L411
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L411:
    push qword [rbp+16]
    push 405
    call f_GDGameGlobals__uset_PARAM_NODE_19513 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L412
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L412:
    push qword [rbp+16]
    push 406
    call f_GDGameGlobals__uset_NODE_19517 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L413
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L413:
    push qword [rbp+16]
    push 407
    call f_GDGameGlobals__uset_PARAM_NODE_19525 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L414
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L414:
    push qword [rbp+16]
    push 408
    call f_GDGameGlobals__uset_PARAM_NODE_19528 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L415
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L415:
    push qword [rbp+16]
    push 409
    call f_GDGameGlobals__uset_PARAM_NODE_</xsl:text><xsl:value-of select="$node19531"/><xsl:text> ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L416
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L416:
    push qword [rbp+16]
    push 410
    call f_GDGameGlobals__uset_NODE_</xsl:text><xsl:value-of select="$node19536"/><xsl:text> ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L417
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L417:
    push qword [rbp+16]
    push 411
    call f_GDGameGlobals__uset_NODE_19559 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L418
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L418:
    push qword [rbp+16]
    push 412
    call f_GDGameGlobals__uset_NODE_19564 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L419
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L419:
    push qword [rbp+16]
    push 413
    call f_GDGameGlobals__uset_NODE_19578 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L420
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L420:
    push qword [rbp+16]
    push 414
    call f_GDGameGlobals__uset_PARAM_NODE_19586 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L421
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L421:
    push qword [rbp+16]
    push 415
    call f_GDGameGlobals__uset_PARAM_NODE_19588 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L422
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L422:
    push qword [rbp+16]
    push 416
    call f_GDGameGlobals__uset_NODE_19592 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L423
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L423:
    push qword [rbp+16]
    push 417
    call f_GDGameGlobals__uset_PARAM_NODE_19600 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L424
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L424:
    push qword [rbp+16]
    push 418
    call f_GDGameGlobals__uset_PARAM_NODE_</xsl:text><xsl:value-of select="$node19603"/><xsl:text> ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L425
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L425:
    push qword [rbp+16]
    push 419
    call f_GDGameGlobals__uset_NODE_19606 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L426
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L426:
    push qword [rbp+16]
    push 420
    call f_GDGameGlobals__uset_PARAM_NODE_19614 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L427
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L427:
    push qword [rbp+16]
    push 421
    call f_GDGameGlobals__uset_PARAM_NODE_19617 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L428
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L428:
    push qword [rbp+16]
    push 422
    call f_GDGameGlobals__uset_NODE_19620 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L429
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L429:
    push qword [rbp+16]
    push 423
    call f_GDGameGlobals__uset_PARAM_NODE_19628 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L430
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L430:
    push qword [rbp+16]
    push 424
    call f_GDGameGlobals__uset_PARAM_NODE_19631 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L431
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L431:
    push qword [rbp+16]
    push 425
    call f_GDGameGlobals__uset_NODE_19634 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L432
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L432:
    push qword [rbp+16]
    push 426
    call f_GDGameGlobals__uset_PARAM_NODE_19642 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
</xsl:text>
</xsl:template>

<xsl:template name="fragment16">
<xsl:text>    jz .L433
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L433:
    push qword [rbp+16]
    push 427
    call f_GDGameGlobals__uset_PARAM_NODE_19645 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L434
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L434:
    push qword [rbp+16]
    push 428
    call f_GDGameGlobals__uset_PARAM_NODE_19648 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L435
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L435:
    push qword [rbp+16]
    push 429
    call f_GDGameGlobals__uset_NODE_19652 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L436
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L436:
    push qword [rbp+16]
    push 430
    call f_GDGameGlobals__uset_NODE_19657 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L437
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L437:
    push qword [rbp+16]
    push 431
    call f_GDGameGlobals__uset_NODE_19676 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L438
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L438:
    push qword [rbp+16]
    push 432
    call f_GDGameGlobals__uset_NODE_19681 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L439
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L439:
    push qword [rbp+16]
    push 433
    call f_GDGameGlobals__uset_NODE_19699 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L440
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L440:
    push qword [rbp+16]
    push 434
    call f_GDGameGlobals__uset_PARAM_NODE_19707 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L441
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L441:
    push qword [rbp+16]
    push 435
    call f_GDGameGlobals__uset_PARAM_NODE_</xsl:text><xsl:value-of select="$node19710"/><xsl:text> ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L442
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L442:
    push qword [rbp+16]
    push 436
    call f_GDGameGlobals__uset_PARAM_NODE_19713 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L443
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L443:
    push qword [rbp+16]
    push 437
    call f_GDGameGlobals__uset_NODE_19719 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L444
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L444:
    push qword [rbp+16]
    push 438
    call f_GDGameGlobals__uset_NODE_19724 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L445
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L445:
    push qword [rbp+16]
    push 439
    call f_GDGameGlobals__uset_NODE_19743 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L446
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L446:
    push qword [rbp+16]
    push 440
    call f_GDGameGlobals__uset_NODE_19748 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L447
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L447:
    push qword [rbp+16]
    push 441
    call f_GDGameGlobals__uset_NODE_</xsl:text><xsl:value-of select="$node19766"/><xsl:text> ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L448
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L448:
    push qword [rbp+16]
    push 442
    call f_GDGameGlobals__uset_PARAM_NODE_19774 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L449
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L449:
    push qword [rbp+16]
    push 443
    call f_GDGameGlobals__uset_PARAM_NODE_19777 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L450
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L450:
    push qword [rbp+16]
    push 444
    call f_GDGameGlobals__uset_PARAM_NODE_</xsl:text><xsl:value-of select="$node19780"/><xsl:text> ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L451
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L451:
    push qword [rbp+16]
    push 445
    call f_GDGameGlobals__uset_NODE_19786 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L452
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L452:
    push qword [rbp+16]
    push 446
    call f_GDGameGlobals__uset_NODE_19791 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L453
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L453:
    push qword [rbp+16]
    push 447
    call f_GDGameGlobals__uset_NODE_19810 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L454
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L454:
    push qword [rbp+16]
    push 448
    call f_GDGameGlobals__uset_NODE_19815 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L455
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L455:
    push qword [rbp+16]
    push 449
    call f_GDGameGlobals__uset_NODE_19833 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L456
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L456:
    push qword [rbp+16]
    push 450
    call f_GDGameGlobals__uset_PARAM_NODE_19841 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L457
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L457:
    push qword [rbp+16]
    push 451
    call f_GDGameGlobals__uset_PARAM_NODE_19843 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L458
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L458:
    push qword [rbp+16]
    push 452
    call f_GDGameGlobals__uset_PARAM_NODE_19846 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L459
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L459:
    push qword [rbp+16]
    push 453
    call f_GDGameGlobals__uset_PARAM_NODE_19849 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L460
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L460:
    push qword [rbp+16]
    push 454
    call f_GDGameGlobals__uset_PARAM_NODE_19852 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L461
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L461:
    push qword [rbp+16]
    push 455
    call f_GDGameGlobals__uset_NODE_19855 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L462
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L462:
    push qword [rbp+16]
    push 456
    call f_GDGameGlobals__uset_PARAM_NODE_19863 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L463
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L463:
    push qword [rbp+16]
    push 457
    call f_GDGameGlobals__uset_PARAM_NODE_</xsl:text><xsl:value-of select="$node19865"/><xsl:text> ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L464
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L464:
    push qword [rbp+16]
    push 458
    call f_GDGameGlobals__uset_PARAM_NODE_19868 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L465
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L465:
    push qword [rbp+16]
    push 459
    call f_GDGameGlobals__uset_PARAM_NODE_19871 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L466
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L466:
    push qword [rbp+16]
    push 460
    call f_GDGameGlobals__uset_PARAM_NODE_19874 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
</xsl:text>
</xsl:template>

<xsl:template name="fragment17">
<xsl:text>    test rax, rax
    jz .L467
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L467:
    push qword [rbp+16]
    push 461
    call f_GDGameGlobals__uset_PARAM_NODE_19877 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L468
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L468:
    push qword [rbp+16]
    push 462
    call f_GDGameGlobals__uset_NODE_19883 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L469
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L469:
    push qword [rbp+16]
    push 463
    call f_GDGameGlobals__uset_NODE_19906 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L470
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L470:
    push qword [rbp+16]
    push 464
    call f_GDGameGlobals__uset_NODE_19911 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L471
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L471:
    push qword [rbp+16]
    push 465
    call f_GDGameGlobals__uset_NODE_19925 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L472
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L472:
    push qword [rbp+16]
    push 466
    call f_GDGameGlobals__uset_NODE_19930 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L473
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L473:
    push qword [rbp+16]
    push 467
    call f_GDGameGlobals__uset_NODE_19948 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L474
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L474:
    push qword [rbp+16]
    push 468
    call f_GDGameGlobals__uset_PARAM_NODE_19956 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L475
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L475:
    push qword [rbp+16]
    push 469
    call f_GDGameGlobals__uset_PARAM_NODE_19959 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L476
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L476:
    push qword [rbp+16]
    push 470
    call f_GDGameGlobals__uset_PARAM_NODE_19962 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L477
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L477:
    push qword [rbp+16]
    push 471
    call f_GDGameGlobals__uset_NODE_19968 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L478
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L478:
    push qword [rbp+16]
    push 472
    call f_GDGameGlobals__uset_NODE_19973 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L479
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L479:
    push qword [rbp+16]
    push 473
    call f_GDGameGlobals__uset_NODE_19987 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L480
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L480:
    push qword [rbp+16]
    push 474
    call f_GDGameGlobals__uset_NODE_19992 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L481
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L481:
    push qword [rbp+16]
    push 475
    call f_GDGameGlobals__uset_NODE_20010 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L482
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L482:
    push qword [rbp+16]
    push 476
    call f_GDGameGlobals__uset_PARAM_NODE_20018 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L483
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L483:
    push qword [rbp+16]
    push 477
    call f_GDGameGlobals__uset_PARAM_NODE_20021 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L484
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L484:
    push qword [rbp+16]
    push 478
    call f_GDGameGlobals__uset_PARAM_NODE_20024 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L485
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L485:
    push qword [rbp+16]
    push 479
    call f_GDGameGlobals__uset_NODE_20030 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L486
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L486:
    push qword [rbp+16]
    push 480
    call f_GDGameGlobals__uset_NODE_20035 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L487
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L487:
    push qword [rbp+16]
    push 481
    call f_GDGameGlobals__uset_NODE_20049 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L488
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L488:
    push qword [rbp+16]
    push 482
    call f_GDGameGlobals__uset_NODE_20054 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L489
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L489:
    push qword [rbp+16]
    push 483
    call f_GDGameGlobals__uset_NODE_20072 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L490
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L490:
    push qword [rbp+16]
    push 484
    call f_GDGameGlobals__uset_PARAM_NODE_20080 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L491
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L491:
    push qword [rbp+16]
    push 485
    call f_GDGameGlobals__uset_PARAM_NODE_20082 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L492
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L492:
    push qword [rbp+16]
    push 486
    call f_GDGameGlobals__uset_PARAM_NODE_20085 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L493
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L493:
    push qword [rbp+16]
    push 487
    call f_GDGameGlobals__uset_PARAM_NODE_20088 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L494
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L494:
    push qword [rbp+16]
    push 488
    call f_GDGameGlobals__uset_PARAM_NODE_20091 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L495
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L495:
    push qword [rbp+16]
    push 489
    call f_GDGameGlobals__uset_NODE_20094 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L496
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L496:
    push qword [rbp+16]
    push 490
    call f_GDGameGlobals__uset_PARAM_NODE_20102 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L497
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L497:
    push qword [rbp+16]
    push 491
    call f_GDGameGlobals__uset_PARAM_NODE_20104 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L498
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L498:
    push qword [rbp+16]
    push 492
    call f_GDGameGlobals__uset_PARAM_NODE_20107 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L499
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L499:
    push qword [rbp+16]
    push 493
    call f_GDGameGlobals__uset_PARAM_NODE_20110 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L500
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L500:
    push qword [rbp+16]
    push 494
    call f_GDGameGlobals__uset_PARAM_NODE_</xsl:text><xsl:value-of select="$node20113"/><xsl:text> ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L501
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L501:
    push qword [rbp+16]
</xsl:text>
</xsl:template>

<xsl:template name="fragment18">
<xsl:text>    push 495
    call f_GDGameGlobals__uset_PARAM_NODE_20116 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L502
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L502:
    push qword [rbp+16]
    push 496
    call f_GDGameGlobals__uset_NODE_20121 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L503
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L503:
    push qword [rbp+16]
    push 497
    call f_GDGameGlobals__uset_NODE_20144 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L504
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L504:
    push qword [rbp+16]
    push 498
    call f_GDGameGlobals__uset_NODE_20149 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L505
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L505:
    push qword [rbp+16]
    push 499
    call f_GDGameGlobals__uset_NODE_20168 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L506
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L506:
    push qword [rbp+16]
    push 500
    call f_GDGameGlobals__uset_PARAM_NODE_20176 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L507
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L507:
    push qword [rbp+16]
    push 501
    call f_GDGameGlobals__uset_PARAM_NODE_20179 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L508
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L508:
    push qword [rbp+16]
    push 502
    call f_GDGameGlobals__uset_NODE_20182 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L509
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L509:
    push qword [rbp+16]
    push 503
    call f_GDGameGlobals__uset_PARAM_NODE_20190 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L510
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L510:
    push qword [rbp+16]
    push 504
    call f_GDGameGlobals__uset_PARAM_NODE_20193 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L511
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L511:
    push qword [rbp+16]
    push 505
    call f_GDGameGlobals__uset_NODE_20196 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L512
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L512:
    push qword [rbp+16]
    push 506
    call f_GDGameGlobals__uset_PARAM_NODE_20204 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L513
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L513:
    push qword [rbp+16]
    push 507
    call f_GDGameGlobals__uset_PARAM_NODE_20207 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L514
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L514:
    push qword [rbp+16]
    push 508
    call f_GDGameGlobals__uset_PARAM_NODE_20210 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L515
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L515:
    push qword [rbp+16]
    push 509
    call f_GDGameGlobals__uset_NODE_</xsl:text><xsl:value-of select="$node20214"/><xsl:text> ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L516
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L516:
    push qword [rbp+16]
    push 510
    call f_GDGameGlobals__uset_PARAM_NODE_20222 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L517
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L517:
    push qword [rbp+16]
    push 511
    call f_GDGameGlobals__uset_PARAM_NODE_20225 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L518
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L518:
    push qword [rbp+16]
    push 512
    call f_GDGameGlobals__uset_PARAM_NODE_20228 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L519
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L519:
    push qword [rbp+16]
    push 513
    call f_GDGameGlobals__uset_NODE_20232 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L520
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L520:
    push qword [rbp+16]
    push 514
    call f_GDGameGlobals__uset_PARAM_NODE_20240 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L521
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L521:
    push qword [rbp+16]
    push 515
    call f_GDGameGlobals__uset_PARAM_NODE_20242 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L522
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L522:
    push qword [rbp+16]
    push 516
    call f_GDGameGlobals__uset_PARAM_NODE_20245 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L523
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L523:
    push qword [rbp+16]
    push 517
    call f_GDGameGlobals__uset_PARAM_NODE_20248 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L524
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L524:
    push qword [rbp+16]
    push 518
    call f_GDGameGlobals__uset_PARAM_NODE_20251 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L525
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L525:
    push qword [rbp+16]
    push 519
    call f_GDGameGlobals__uset_PARAM_NODE_20254 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L526
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L526:
    push qword [rbp+16]
    push 520
    call f_GDGameGlobals__uset_NODE_20258 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L527
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L527:
    push qword [rbp+16]
    push 521
    call f_GDGameGlobals__uset_NODE_20263 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L528
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L528:
    push qword [rbp+16]
    push 522
    call f_GDGameGlobals__uset_NODE_20282 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L529
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L529:
    push qword [rbp+16]
    push 523
    call f_GDGameGlobals__uset_PARAM_NODE_20290 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L530
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L530:
    push qword [rbp+16]
    push 524
    call f_GDGameGlobals__uset_PARAM_NODE_20293 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L531
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L531:
    push qword [rbp+16]
    push 525
    call f_GDGameGlobals__uset_NODE_20296 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L532
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L532:
    push qword [rbp+16]
    push 526
    call f_GDGameGlobals__uset_PARAM_NODE_20304 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L533
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L533:
    push qword [rbp+16]
    push 527
    call f_GDGameGlobals__uset_PARAM_NODE_20307 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L534
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L534:
    push qword [rbp+16]
    push 528
    call f_GDGameGlobals__uset_NODE_</xsl:text><xsl:value-of select="$node20310"/><xsl:text> ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L535
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L535:
    push qword [rbp+16]
    push 529
    call f_GDGameGlobals__uset_PARAM_NODE_20318 ; jsig II&gt;I
</xsl:text>
</xsl:template>

<xsl:template name="fragment19">
<xsl:text>    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L536
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L536:
    push qword [rbp+16]
    push 530
    call f_GDGameGlobals__uset_PARAM_NODE_20321 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L537
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L537:
    push qword [rbp+16]
    push 531
    call f_GDGameGlobals__uset_PARAM_NODE_20324 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L538
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L538:
    push qword [rbp+16]
    push 532
    call f_GDGameGlobals__uset_NODE_20328 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L539
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L539:
    push qword [rbp+16]
    push 533
    call f_GDGameGlobals__uset_PARAM_NODE_20336 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L540
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L540:
    push qword [rbp+16]
    push 534
    call f_GDGameGlobals__uset_PARAM_NODE_20338 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L541
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L541:
    push qword [rbp+16]
    push 535
    call f_GDGameGlobals__uset_PARAM_NODE_20341 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L542
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L542:
    push qword [rbp+16]
    push 536
    call f_GDGameGlobals__uset_PARAM_NODE_20344 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L543
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L543:
    push qword [rbp+16]
    push 537
    call f_GDGameGlobals__uset_PARAM_NODE_20347 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L544
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L544:
    push qword [rbp+16]
    push 538
    call f_GDGameGlobals__uset_PARAM_NODE_20350 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L545
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L545:
    push qword [rbp+16]
    push 539
    call f_GDGameGlobals__uset_NODE_20354 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L546
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L546:
    push qword [rbp+16]
    push 540
    call f_GDGameGlobals__uset_NODE_20359 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L547
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L547:
    push qword [rbp+16]
    push 541
    call f_GDGameGlobals__uset_NODE_20378 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L548
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L548:
    push qword [rbp+16]
    push 542
    call f_GDGameGlobals__uset_PARAM_NODE_20386 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L549
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L549:
    push qword [rbp+16]
    push 543
    call f_GDGameGlobals__uset_PARAM_NODE_20389 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L550
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L550:
    push qword [rbp+16]
    push 544
    call f_GDGameGlobals__uset_NODE_20392 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L551
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L551:
    push qword [rbp+16]
    push 545
    call f_GDGameGlobals__uset_PARAM_NODE_20400 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L552
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L552:
    push qword [rbp+16]
    push 546
    call f_GDGameGlobals__uset_PARAM_NODE_</xsl:text><xsl:value-of select="$node20403"/><xsl:text> ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L553
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L553:
    push qword [rbp+16]
    push 547
    call f_GDGameGlobals__uset_NODE_20406 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L554
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L554:
    push qword [rbp+16]
    push 548
    call f_GDGameGlobals__uset_PARAM_NODE_20414 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L555
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L555:
    push qword [rbp+16]
    push 549
    call f_GDGameGlobals__uset_PARAM_NODE_20416 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L556
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L556:
    push qword [rbp+16]
    push 550
    call f_GDGameGlobals__uset_PARAM_NODE_20419 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L557
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L557:
    push qword [rbp+16]
    push 551
    call f_GDGameGlobals__uset_PARAM_NODE_20422 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L558
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L558:
    push qword [rbp+16]
    push 552
    call f_GDGameGlobals__uset_PARAM_NODE_20425 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L559
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L559:
    push qword [rbp+16]
    push 553
    call f_GDGameGlobals__uset_PARAM_NODE_20428 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L560
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L560:
    push qword [rbp+16]
    push 554
    call f_GDGameGlobals__uset_NODE_20432 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L561
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L561:
    push qword [rbp+16]
    push 555
    call f_GDGameGlobals__uset_NODE_20437 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L562
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L562:
    push qword [rbp+16]
    push 556
    call f_GDGameGlobals__uset_PARAM_NODE_20445 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L563
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L563:
    push qword [rbp+16]
    push 557
    call f_GDGameGlobals__uset_PARAM_NODE_20448 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L564
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L564:
    push qword [rbp+16]
    push 558
    call f_GDGameGlobals__uset_PARAM_NODE_20451 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L565
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L565:
    push qword [rbp+16]
    push 559
    call f_GDGameGlobals__uset_NODE_20455 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L566
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L566:
    push qword [rbp+16]
    push 560
    call f_GDGameGlobals__uset_NODE_20460 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L567
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L567:
    push qword [rbp+16]
    push 561
    call f_GDGameGlobals__uset_NODE_20478 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L568
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L568:
    push qword [rbp+16]
    push 562
    call f_GDGameGlobals__uset_PARAM_NODE_20486 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L569
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L569:
    push qword [rbp+16]
    push 563
    call f_GDGameGlobals__uset_PARAM_NODE_20489 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
</xsl:text>
</xsl:template>

<xsl:template name="fragment20">
<xsl:text>    jz .L570
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L570:
    push qword [rbp+16]
    push 564
    call f_GDGameGlobals__uset_NODE_20497 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L571
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L571:
    push qword [rbp+16]
    push 565
    call f_GDGameGlobals__uset_NODE_20520 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L572
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L572:
    push qword [rbp+16]
    push 566
    call f_GDGameGlobals__uset_NODE_20525 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L573
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L573:
    push qword [rbp+16]
    push 567
    call f_GDGameGlobals__uset_PARAM_NODE_20533 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L574
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L574:
    push qword [rbp+16]
    push 568
    call f_GDGameGlobals__uset_PARAM_NODE_20536 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L575
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L575:
    push qword [rbp+16]
    push 569
    call f_GDGameGlobals__uset_PARAM_NODE_20539 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L576
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L576:
    push qword [rbp+16]
    push 570
    call f_GDGameGlobals__uset_NODE_20543 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L577
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L577:
    push qword [rbp+16]
    push 571
    call f_GDGameGlobals__uset_NODE_20548 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L578
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L578:
    push qword [rbp+16]
    push 572
    call f_GDGameGlobals__uset_NODE_20566 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L579
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L579:
    push qword [rbp+16]
    push 573
    call f_GDGameGlobals__uset_PARAM_NODE_20574 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L580
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L580:
    push qword [rbp+16]
    push 574
    call f_GDGameGlobals__uset_PARAM_NODE_</xsl:text><xsl:value-of select="$node20577"/><xsl:text> ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L581
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L581:
    push qword [rbp+16]
    push 575
    call f_GDGameGlobals__uset_NODE_20580 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L582
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L582:
    push qword [rbp+16]
    push 576
    call f_GDGameGlobals__uset_PARAM_NODE_20588 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L583
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L583:
    push qword [rbp+16]
    push 577
    call f_GDGameGlobals__uset_PARAM_NODE_20591 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L584
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L584:
    push qword [rbp+16]
    push 578
    call f_GDGameGlobals__uset_PARAM_NODE_20594 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L585
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L585:
    push qword [rbp+16]
    push 579
    call f_GDGameGlobals__uset_NODE_20603 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L586
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L586:
    push qword [rbp+16]
    push 580
    call f_GDGameGlobals__uset_NODE_20608 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L587
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L587:
    push qword [rbp+16]
    push 581
    call f_GDGameGlobals__uset_NODE_20627 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L588
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L588:
    push qword [rbp+16]
    push 582
    call f_GDGameGlobals__uset_PARAM_NODE_20635 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L589
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L589:
    push qword [rbp+16]
    push 583
    call f_GDGameGlobals__uset_PARAM_NODE_20638 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L590
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L590:
    push qword [rbp+16]
    push 584
    call f_GDGameGlobals__uset_NODE_20641 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L591
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L591:
    push qword [rbp+16]
    push 585
    call f_GDGameGlobals__uset_PARAM_NODE_20649 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L592
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L592:
    push qword [rbp+16]
    push 586
    call f_GDGameGlobals__uset_PARAM_NODE_20652 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L593
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L593:
    push qword [rbp+16]
    push 587
    call f_GDGameGlobals__uset_NODE_20655 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L594
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L594:
    push qword [rbp+16]
    push 588
    call f_GDGameGlobals__uset_PARAM_NODE_20663 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L595
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L595:
    push qword [rbp+16]
    push 589
    call f_GDGameGlobals__uset_PARAM_NODE_20666 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L596
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L596:
    push qword [rbp+16]
    push 590
    call f_GDGameGlobals__uset_PARAM_NODE_20669 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L597
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L597:
    push qword [rbp+16]
    push 591
    call f_GDGameGlobals__uset_NODE_20673 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L598
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L598:
    push qword [rbp+16]
    push 592
    call f_GDGameGlobals__uset_PARAM_NODE_20681 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L599
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L599:
    push qword [rbp+16]
    push 593
    call f_GDGameGlobals__uset_PARAM_NODE_</xsl:text><xsl:value-of select="$node20683"/><xsl:text> ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L600
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L600:
    push qword [rbp+16]
    push 594
    call f_GDGameGlobals__uset_PARAM_NODE_20686 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L601
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L601:
    push qword [rbp+16]
    push 595
    call f_GDGameGlobals__uset_PARAM_NODE_20689 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L602
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L602:
    push qword [rbp+16]
    push 596
    call f_GDGameGlobals__uset_PARAM_NODE_20692 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L603
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L603:
    push qword [rbp+16]
    push 597
    call f_GDGameGlobals__uset_PARAM_NODE_20695 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L604
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
</xsl:text>
</xsl:template>

<xsl:template name="fragment21">
<xsl:text>    add rsp, 16
    jmp .ret
.L604:
    push qword [rbp+16]
    push 598
    call f_GDGameGlobals__uset_NODE_20699 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L605
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L605:
    push qword [rbp+16]
    push 599
    call f_GDGameGlobals__uset_NODE_20722 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L606
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L606:
    push qword [rbp+16]
    push 600
    call f_GDGameGlobals__uset_NODE_20727 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L607
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L607:
    push qword [rbp+16]
    push 601
    call f_GDGameGlobals__uset_NODE_20744 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L608
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L608:
    push qword [rbp+16]
    push 602
    call f_GDGameGlobals__uset_NODE_20749 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L609
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L609:
    push qword [rbp+16]
    push 603
    call f_GDGameGlobals__uset_NODE_20767 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L610
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L610:
    push qword [rbp+16]
    push 604
    call f_GDGameGlobals__uset_PARAM_NODE_20775 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L611
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L611:
    push qword [rbp+16]
    push 605
    call f_GDGameGlobals__uset_PARAM_NODE_20777 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L612
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L612:
    push qword [rbp+16]
    push 606
    call f_GDGameGlobals__uset_PARAM_NODE_20780 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L613
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L613:
    push qword [rbp+16]
    push 607
    call f_GDGameGlobals__uset_PARAM_NODE_20783 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L614
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L614:
    push qword [rbp+16]
    push 608
    call f_GDGameGlobals__uset_PARAM_NODE_20786 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L615
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L615:
    push qword [rbp+16]
    push 609
    call f_GDGameGlobals__uset_NODE_20789 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L616
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L616:
    push qword [rbp+16]
    push 610
    call f_GDGameGlobals__uset_PARAM_NODE_20797 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L617
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L617:
    push qword [rbp+16]
    push 611
    call f_GDGameGlobals__uset_PARAM_NODE_20799 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L618
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L618:
    push qword [rbp+16]
    push 612
    call f_GDGameGlobals__uset_NODE_20805 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L619
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L619:
    push qword [rbp+16]
    push 613
    call f_GDGameGlobals__uset_NODE_20810 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L620
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L620:
    push qword [rbp+16]
    push 614
    call f_GDGameGlobals__uset_PARAM_NODE_20818 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L621
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L621:
    push qword [rbp+16]
    push 615
    call f_GDGameGlobals__uset_PARAM_NODE_20821 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L622
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L622:
    push qword [rbp+16]
    push 616
    call f_GDGameGlobals__uset_PARAM_NODE_20824 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L623
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L623:
    push qword [rbp+16]
    push 617
    call f_GDGameGlobals__uset_NODE_20828 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L624
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L624:
    push qword [rbp+16]
    push 618
    call f_GDGameGlobals__uset_NODE_20833 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L625
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L625:
    push qword [rbp+16]
    push 619
    call f_GDGameGlobals__uset_NODE_20847 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L626
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L626:
    push qword [rbp+16]
    push 620
    call f_GDGameGlobals__uset_PARAM_NODE_20855 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L627
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L627:
    push qword [rbp+16]
    push 621
    call f_GDGameGlobals__uset_PARAM_NODE_20857 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L628
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L628:
    push qword [rbp+16]
    push 622
    call f_GDGameGlobals__uset_PARAM_NODE_20860 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L629
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L629:
    push qword [rbp+16]
    push 623
    call f_GDGameGlobals__uset_PARAM_NODE_20863 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L630
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L630:
    push qword [rbp+16]
    push 624
    call f_GDGameGlobals__uset_PARAM_NODE_20866 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L631
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L631:
    push qword [rbp+16]
    push 625
    call f_GDGameGlobals__uset_PARAM_NODE_</xsl:text><xsl:value-of select="$node20869"/><xsl:text> ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L632
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L632:
    push qword [rbp+16]
    push 626
    call f_GDGameGlobals__uset_NODE_20877 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L633
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L633:
    push qword [rbp+16]
    push 627
    call f_GDGameGlobals__uset_NODE_20882 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L634
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L634:
    push qword [rbp+16]
    push 628
    call f_GDGameGlobals__uset_NODE_20901 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L635
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L635:
    push qword [rbp+16]
    push 629
    call f_GDGameGlobals__uset_PARAM_NODE_20909 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L636
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L636:
    push qword [rbp+16]
    push 630
    call f_GDGameGlobals__uset_PARAM_NODE_20912 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L637
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L637:
    push qword [rbp+16]
    push 631
    call f_GDGameGlobals__uset_NODE_20915 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L638
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L638:
    push qword [rbp+16]
    push 632
    call f_GDGameGlobals__uset_PARAM_NODE_20923 ; jsig II&gt;I
</xsl:text>
</xsl:template>

<xsl:template name="fragment22">
<xsl:text>    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L639
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L639:
    push qword [rbp+16]
    push 633
    call f_GDGameGlobals__uset_PARAM_NODE_20926 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L640
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L640:
    push qword [rbp+16]
    push 634
    call f_GDGameGlobals__uset_NODE_20929 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L641
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L641:
    push qword [rbp+16]
    push 635
    call f_GDGameGlobals__uset_PARAM_NODE_20937 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L642
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L642:
    push qword [rbp+16]
    push 636
    call f_GDGameGlobals__uset_PARAM_NODE_20940 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L643
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L643:
    push qword [rbp+16]
    push 637
    call f_GDGameGlobals__uset_PARAM_NODE_20943 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L644
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L644:
    push qword [rbp+16]
    push 638
    call f_GDGameGlobals__uset_NODE_20947 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L645
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L645:
    push qword [rbp+16]
    push 639
    call f_GDGameGlobals__uset_PARAM_NODE_</xsl:text><xsl:value-of select="$node20955"/><xsl:text> ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L646
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L646:
    push qword [rbp+16]
    push 640
    call f_GDGameGlobals__uset_PARAM_NODE_20958 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L647
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L647:
    push qword [rbp+16]
    push 641
    call f_GDGameGlobals__uset_PARAM_NODE_20961 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L648
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L648:
    push qword [rbp+16]
    push 642
    call f_GDGameGlobals__uset_NODE_20965 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L649
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L649:
    push qword [rbp+16]
    push 643
    call f_GDGameGlobals__uset_PARAM_NODE_20973 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L650
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L650:
    push qword [rbp+16]
    push 644
    call f_GDGameGlobals__uset_PARAM_NODE_20975 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L651
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L651:
    push qword [rbp+16]
    push 645
    call f_GDGameGlobals__uset_PARAM_NODE_20978 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L652
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L652:
    push qword [rbp+16]
    push 646
    call f_GDGameGlobals__uset_PARAM_NODE_20981 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L653
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L653:
    push qword [rbp+16]
    push 647
    call f_GDGameGlobals__uset_PARAM_NODE_20984 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L654
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L654:
    push qword [rbp+16]
    push 648
    call f_GDGameGlobals__uset_PARAM_NODE_20987 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L655
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L655:
    push qword [rbp+16]
    push 649
    call f_GDGameGlobals__uset_NODE_20991 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L656
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L656:
    push qword [rbp+16]
    push 650
    call f_GDGameGlobals__uset_NODE_21014 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L657
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L657:
    push qword [rbp+16]
    push 651
    call f_GDGameGlobals__uset_NODE_21019 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L658
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L658:
    push qword [rbp+16]
    push 652
    call f_GDGameGlobals__uset_NODE_21037 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L659
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L659:
    push qword [rbp+16]
    push 653
    call f_GDGameGlobals__uset_PARAM_NODE_21045 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L660
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L660:
    push qword [rbp+16]
    push 654
    call f_GDGameGlobals__uset_PARAM_NODE_21047 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L661
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L661:
    push qword [rbp+16]
    push 655
    call f_GDGameGlobals__uset_PARAM_NODE_21050 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L662
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L662:
    push qword [rbp+16]
    push 656
    call f_GDGameGlobals__uset_NODE_</xsl:text><xsl:value-of select="$node21053"/><xsl:text> ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L663
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L663:
    push qword [rbp+16]
    push 657
    call f_GDGameGlobals__uset_PARAM_NODE_21061 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L664
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L664:
    push qword [rbp+16]
    push 658
    call f_GDGameGlobals__uset_PARAM_NODE_21064 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L665
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L665:
    push qword [rbp+16]
    push 659
    call f_GDGameGlobals__uset_PARAM_NODE_21067 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L666
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L666:
    push qword [rbp+16]
    push 660
    call f_GDGameGlobals__uset_NODE_21072 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L667
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L667:
    push qword [rbp+16]
    push 661
    call f_GDGameGlobals__uset_NODE_21095 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L668
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L668:
    push qword [rbp+16]
    push 662
    call f_GDGameGlobals__uset_NODE_21100 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L669
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L669:
    push qword [rbp+16]
    push 663
    call f_GDGameGlobals__uset_PARAM_NODE_21108 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L670
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L670:
    push qword [rbp+16]
    push 664
    call f_GDGameGlobals__uset_PARAM_NODE_21111 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L671
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L671:
    push qword [rbp+16]
    push 665
    call f_GDGameGlobals__uset_PARAM_NODE_21114 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L672
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L672:
    push qword [rbp+16]
    push 666
    call f_GDGameGlobals__uset_NODE_</xsl:text><xsl:value-of select="$node21119"/><xsl:text> ; jsig II&gt;I
    add rsp, 16
</xsl:text>
</xsl:template>

<xsl:template name="fragment23">
<xsl:text>    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L673
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L673:
    push qword [rbp+16]
    push 667
    call f_GDGameGlobals__uset_NODE_21142 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L674
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L674:
    push qword [rbp+16]
    push 668
    call f_GDGameGlobals__uset_NODE_21172 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L675
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L675:
    push qword [rbp+16]
    push 669
    call f_GDGameGlobals__uset_NODE_21177 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L676
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L676:
    push qword [rbp+16]
    push 670
    call f_GDGameGlobals__uset_NODE_21179 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L677
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L677:
    push qword [rbp+16]
    push 671
    call f_GDGameGlobals__uset_NODE_21198 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L678
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L678:
    push qword [rbp+16]
    push 672
    call f_GDGameGlobals__uset_NODE_21224 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L679
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L679:
    push qword [rbp+16]
    push 673
    call f_GDGameGlobals__uset_PARAM_NODE_21232 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L680
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L680:
    push qword [rbp+16]
    push 674
    call f_GDGameGlobals__uset_PARAM_NODE_21234 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L681
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L681:
    push qword [rbp+16]
    push 675
    call f_GDGameGlobals__uset_PARAM_NODE_21237 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L682
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L682:
    push qword [rbp+16]
    push 676
    call f_GDGameGlobals__uset_NODE_21241 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L683
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L683:
    push qword [rbp+16]
    push 677
    call f_GDGameGlobals__uset_NODE_21267 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L684
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L684:
    push qword [rbp+16]
    push 678
    call f_GDGameGlobals__uset_NODE_21272 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L685
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L685:
    push qword [rbp+16]
    push 679
    call f_GDGameGlobals__uset_PARAM_NODE_21280 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L686
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L686:
    push qword [rbp+16]
    push 680
    call f_GDGameGlobals__uset_PARAM_NODE_21283 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L687
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L687:
    push qword [rbp+16]
    push 681
    call f_GDGameGlobals__uset_PARAM_NODE_21286 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L688
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L688:
    push qword [rbp+16]
    push 682
    call f_GDGameGlobals__uset_NODE_21290 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L689
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L689:
    push qword [rbp+16]
    push 683
    call f_GDGameGlobals__uset_PARAM_NODE_21298 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L690
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L690:
    push qword [rbp+16]
    push 684
    call f_GDGameGlobals__uset_PARAM_NODE_21301 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L691
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L691:
    push qword [rbp+16]
    push 685
    call f_GDGameGlobals__uset_PARAM_NODE_21304 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L692
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L692:
    push qword [rbp+16]
    push 686
    call f_GDGameGlobals__uset_NODE_22250 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L693
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L693:
    push qword [rbp+16]
    push 687
    call f_GDGameGlobals__uset_NODE_22255 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L694
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L694:
    push qword [rbp+16]
    push 688
    call f_GDGameGlobals__uset_NODE_22266 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L695
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L695:
    push qword [rbp+16]
    push 689
    call f_GDGameGlobals__uset_PARAM_NODE_22274 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L696
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L696:
    push qword [rbp+16]
    push 690
    call f_GDGameGlobals__uset_PARAM_NODE_22277 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L697
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L697:
    push qword [rbp+16]
    push 691
    call f_GDGameGlobals__uset_PARAM_NODE_22280 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L698
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L698:
    push qword [rbp+16]
    push 692
    call f_GDGameGlobals__uset_NODE_22284 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L699
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L699:
    push qword [rbp+16]
    push 693
    call f_GDGameGlobals__uset_PARAM_NODE_22292 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L700
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L700:
    push qword [rbp+16]
    push 694
    call f_GDGameGlobals__uset_PARAM_NODE_22295 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L701
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L701:
    push qword [rbp+16]
    push 695
    call f_GDGameGlobals__uset_PARAM_NODE_22298 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L702
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L702:
    push qword [rbp+16]
    push 696
    call f_GDGameGlobals__uset_NODE_22302 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L703
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L703:
    push qword [rbp+16]
    push 697
    call f_GDGameGlobals__uset_PARAM_NODE_22310 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L704
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L704:
    push qword [rbp+16]
    push 698
    call f_GDGameGlobals__uset_PARAM_NODE_22313 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L705
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L705:
    push qword [rbp+16]
    push 699
    call f_GDGameGlobals__uset_PARAM_NODE_22316 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L706
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L706:
    push qword [rbp+16]
    push 700
    call f_GDGameGlobals__uset_NODE_22320 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L707
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
</xsl:text>
</xsl:template>

<xsl:template name="fragment24">
<xsl:text>    jmp .ret
.L707:
    push qword [rbp+16]
    push 701
    call f_GDGameGlobals__uset_PARAM_NODE_22328 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L708
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L708:
    push qword [rbp+16]
    push 702
    call f_GDGameGlobals__uset_PARAM_NODE_22331 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L709
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L709:
    push qword [rbp+16]
    push 703
    call f_GDGameGlobals__uset_PARAM_NODE_22334 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L710
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L710:
    push qword [rbp+16]
    push 704
    call f_GDGameGlobals__uset_NODE_22338 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L711
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L711:
    push qword [rbp+16]
    push 705
    call f_GDGameGlobals__uset_PARAM_NODE_22346 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L712
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L712:
    push qword [rbp+16]
    push 706
    call f_GDGameGlobals__uset_PARAM_NODE_22349 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L713
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L713:
    push qword [rbp+16]
    push 707
    call f_GDGameGlobals__uset_PARAM_NODE_22352 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L714
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L714:
    push qword [rbp+16]
    push 708
    call f_GDGameGlobals__uset_NODE_22357 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L715
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L715:
    push qword [rbp+16]
    push 709
    call f_GDGameGlobals__uset_NODE_22387 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L716
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L716:
    push qword [rbp+16]
    push 710
    call f_GDGameGlobals__uset_NODE_22392 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L717
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L717:
    push qword [rbp+16]
    push 711
    call f_GDGameGlobals__uset_NODE_22406 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L718
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L718:
    push qword [rbp+16]
    push 712
    call f_GDGameGlobals__uset_PARAM_NODE_22414 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L719
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L719:
    push qword [rbp+16]
    push 713
    call f_GDGameGlobals__uset_PARAM_NODE_22416 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L720
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L720:
    push qword [rbp+16]
    push 714
    call f_GDGameGlobals__uset_PARAM_NODE_22419 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L721
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L721:
    push qword [rbp+16]
    push 715
    call f_GDGameGlobals__uset_NODE_22424 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L722
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L722:
    push qword [rbp+16]
    push 716
    call f_GDGameGlobals__uset_NODE_22429 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L723
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L723:
    push qword [rbp+16]
    push 717
    call f_GDGameGlobals__uset_NODE_22440 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L724
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L724:
    push qword [rbp+16]
    push 718
    call f_GDGameGlobals__uset_PARAM_NODE_22448 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L725
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L725:
    push qword [rbp+16]
    push 719
    call f_GDGameGlobals__uset_PARAM_NODE_22450 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L726
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L726:
    push qword [rbp+16]
    push 720
    call f_GDGameGlobals__uset_PARAM_NODE_22453 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L727
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L727:
    push qword [rbp+16]
    push 721
    call f_GDGameGlobals__uset_MAX_NODES ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L728
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L728:
    push qword [rbp+16]
    push qword [rbp+16]
    call f_GDGameGlobals__uget_MAX_NODES ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_newArrayR ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GDGameGlobals__uset_nodeArray ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L729
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L729:
    push qword [rbp+16]
    push 16
    call f_jr_newArrayR ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GDGameGlobals__uset_channelSoundArray ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L730
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L730:
    push qword [rbp+16]
    lea rax, [jlso_6c532d527878a9f97ff9]
    shr rax, 3
    push rax
    call f_GDGameGlobals__uset_SPRITE ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L731
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L731:
    push qword [rbp+16]
    lea rax, [jlso_c6c3e24051eca9862142]
    shr rax, 3
    push rax
    call f_GDGameGlobals__uset_TEXTOBJECT__TEXT ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L732
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L732:
    push qword [rbp+16]
    call f_GDMotionGestureEventListener__sget_NULL_GD_MOTION_GESTURE_EVENT_LISTENER ; jsig &gt;I
    push rax
    call f_GDGameGlobals__uset_eventListenerInterfaceLastPoint ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L733
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L733:
    push qword [rbp+16]
    push 0
    call f_GDGameGlobals__uset_scoreLong ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L734
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L734:
    push qword [rbp+16]
    push 1000
    call f_GDGameGlobals__uset_difficultyNominator ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L735
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L735:
    push qword [rbp+16]
    push 1000
    call f_GDGameGlobals__uset_defaultDenominator ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L736
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L736:
    push qword [rbp+16]
    push -1
    call f_GDGameGlobals__uset_controlsTimeoutTime ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L737
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L737:
    push qword [rbp+16]
    push qword [rbp+16]
    call f_GDGameGlobals__uget_stringUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_EMPTY_STRING ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GDGameGlobals__uset_player_hold_num0_key ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L738
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L738:
    push qword [rbp+16]
    push qword [rbp+16]
    call f_GDGameGlobals__uget_stringUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_EMPTY_STRING ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GDGameGlobals__uset_player_turnright_key ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L739
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
</xsl:text>
</xsl:template>

<xsl:template name="fragment25">
<xsl:text>.L739:
    push qword [rbp+16]
    push qword [rbp+16]
    call f_GDGameGlobals__uget_stringUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_EMPTY_STRING ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GDGameGlobals__uset_player_turnleft_key ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L740
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L740:
    push qword [rbp+16]
    push 51
    call f_jr_newArrayR ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GDGameGlobals__uset_tempGameLayerArray ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L741
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L741:
    push qword [rbp+16]
    push 26
    call f_jr_newArrayP ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GDGameGlobals__uset_creationIndex ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L742
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L742:
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDGameGlobals__s_getInstance_0: ; jsig &gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 8
    call f_GDGameGlobals__clinit ; jsig &gt;I
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig &gt;I
    mov [rbp-8], rax
    push qword [rbp-8]
    call f_GDGameGlobals__sget_instance ; jsig &gt;I
    push rax
    call f_jr_fret ; jsig II&gt;I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDGameGlobals__init_0: ; jsig I&gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 32
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig &gt;I
    mov [rbp-8], rax
    push qword [rbp+16]
    call f_GDGlobals__init_0 ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L1
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L1:
    push qword [rbp+16]
    call f_GDGameGlobals__initFields ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L2
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L2:
    push qword [rbp+16]
    call f_GDGameGlobals__uget_logUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GDGameGlobals__uget_commonStrings ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_START ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    push qword [rbp+16]
    call f_GDGameGlobals__uget_commonStrings ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_CONSTRUCTOR ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_putF_3__hUOU ; jsig IIII&gt;I
    add rsp, 32
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L3
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L3:
    push qword [rbp+16]
    call f_GDGameGlobals__uget_channelSoundArray ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_alen ; jsig I&gt;I
    add rsp, 8
    mov [rbp-16], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L4
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L4:
    xor eax, eax
    mov [rbp-24], rax
    mov rax, 1
    mov [rbp-32], rax
.L5:
    cmp qword [rbp-32], 0
    jnz .L7
    mov rax, [rbp-24]
    add rax, 1
    movsxd rax, eax
    mov [rbp-24], rax
.L7:
    mov qword [rbp-32], 0
    mov rax, [rbp-24]
    cmp rax, [rbp-16]
    jl .L8
    jmp .L6
.L8:
    push qword [rbp+16]
    call f_GDGameGlobals__uget_channelSoundArray ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-24]
    call f_BasicArrayListD__new_0 ; jsig &gt;I
    push rax
    call f_jr_aset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L9
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L9:
    jmp .L5
.L6:
    call f_LayerManagerEventHandler__s_getInstance_0 ; jsig &gt;I
    mov [rbp-24], rax
    push qword [rbp-24]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L10
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L10:
    push qword [rbp+16]
    push qword [rbp+16]
    push qword [rbp+16]
    call f_GlobalsLayerManagerEventListener__new_2 ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_GDGameGlobals__uset_layerManagerEventListener ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L11
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L11:
    push qword [rbp-24]
    push qword [rbp+16]
    call f_GDGameGlobals__uget_layerManagerEventListener ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_addListener_1__hO ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L12
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L12:
    push qword [rbp+16]
    call f_GDGameGlobals__uget_logUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GDGameGlobals__uget_commonStrings ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_END ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    push qword [rbp+16]
    call f_GDGameGlobals__uget_commonStrings ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_CONSTRUCTOR ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_putF_3__hUOU ; jsig IIII&gt;I
    add rsp, 32
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L13
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L13:
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDGameGlobals__new_0: ; jsig &gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 16
    call f_GDGameGlobals__clinit ; jsig &gt;I
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig &gt;I
    mov [rbp-8], rax
    push jcid_GDGameGlobals
    push jsize_GDGameGlobals
    call f_jnew ; jsig II&gt;I
    add rsp, 16
    mov [rbp-16], rax
    push qword [rbp-16]
    call f_GDGameGlobals__init_0 ; jsig I&gt;I
    add rsp, 8
    cmp qword [g_jexc], 0
    je .L1
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L1:
    push qword [rbp-8]
    push qword [rbp-16]
    call f_jr_fret ; jsig II&gt;I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDGameGlobals__m_layerManagerEventListenerRemove_1__pO__xAllBinaryLayer: ; jsig II&gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 16
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig &gt;I
    mov [rbp-8], rax
    mov rax, [rbp+16]
    mov [rbp-16], rax
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDGameGlobals__m_reset_0: ; jsig I&gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 8
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig &gt;I
    mov [rbp-8], rax
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDGameGlobals__m_VariableString_1__pS: ; jsig II&gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 16
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig &gt;I
    mov [rbp-8], rax
    mov rax, [rbp+16]
    mov [rbp-16], rax
    push qword [rbp-8]
    push qword [rbp-16]
    call f_jr_fret ; jsig II&gt;I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret

; jclass GlobalsLayerManagerEventListener extends LayerManagerEventListener
; jfield GlobalsLayerManagerEventListener jouter gdGameGlobals
; jreflect GlobalsLayerManagerEventListener gdGameGlobals:18:GDGameGlobals
; jfref GlobalsLayerManagerEventListener jouter:GDGameGlobals gdGameGlobals:GDGameGlobals
; jouter GlobalsLayerManagerEventListener GDGameGlobals
section .data
g_GlobalsLayerManagerEventListener__sinit: dq 0
section .text
f_GlobalsLayerManagerEventListener__clinit: ; jsig &gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 8
    cmp qword [g_GlobalsLayerManagerEventListener__sinit], 0
    jne .L1
    cmp qword [g_jexc], 0
    je .L0
.L1:
    xor eax, eax
    jmp .ret
.L0:
    mov qword [g_GlobalsLayerManagerEventListener__sinit], 1
    cmp qword [g_jexc], 0
    je .L2
    xor eax, eax
    jmp .ret
.L2:
    call f_jr_enter ; jsig &gt;I
    mov [rbp-8], rax
    call f_LayerManagerEventListener__clinit ; jsig &gt;I
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L3
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L3:
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GlobalsLayerManagerEventListener__initFields: ; jsig I&gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 8
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig &gt;I
    mov [rbp-8], rax
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GlobalsLayerManagerEventListener__init_2: ; jsig III&gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 16
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig &gt;I
    mov [rbp-8], rax
    push qword [rbp+32]
    push qword [rbp+24]
    call f_GlobalsLayerManagerEventListener__uset_jouter ; jsig II&gt;I
    add rsp, 16
    mov rax, [rbp+16]
    mov [rbp-16], rax
    push qword [rbp+32]
    call f_LayerManagerEventListener__init_0 ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
</xsl:text>
</xsl:template>

<xsl:template name="fragment26">
<xsl:text>    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L1
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L1:
    push qword [rbp+32]
    call f_GlobalsLayerManagerEventListener__initFields ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L2
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L2:
    push qword [rbp+32]
    push qword [rbp-16]
    call f_GlobalsLayerManagerEventListener__uset_gdGameGlobals ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GlobalsLayerManagerEventListener__new_2: ; jsig II&gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 16
    call f_GlobalsLayerManagerEventListener__clinit ; jsig &gt;I
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig &gt;I
    mov [rbp-8], rax
    push jcid_GlobalsLayerManagerEventListener
    push jsize_GlobalsLayerManagerEventListener
    call f_jnew ; jsig II&gt;I
    add rsp, 16
    mov [rbp-16], rax
    push qword [rbp-16]
    push qword [rbp+24]
    push qword [rbp+16]
    call f_GlobalsLayerManagerEventListener__init_2 ; jsig III&gt;I
    add rsp, 24
    cmp qword [g_jexc], 0
    je .L1
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L1:
    push qword [rbp-8]
    push qword [rbp-16]
    call f_jr_fret ; jsig II&gt;I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GlobalsLayerManagerEventListener__m_onDeleteLayerManagerEvent_1__pO__xLayerManagerEvent: ; jsig II&gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 24
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig &gt;I
    mov [rbp-8], rax
    mov rax, [rbp+16]
    mov [rbp-16], rax
    push qword [rbp-16]
    call f_jm_getLayerInterface_0 ; jsig I&gt;I
    add rsp, 8
    mov [rbp-24], rax
    push qword [rbp-24]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L1
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L1:
    push qword [rbp+24]
    call f_GlobalsLayerManagerEventListener__uget_gdGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-24]
    call f_jm_layerManagerEventListenerRemove_1__hO__xAllBinaryLayer ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L2
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L2:
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret

</xsl:text>
</xsl:template>
</xsl:stylesheet>
