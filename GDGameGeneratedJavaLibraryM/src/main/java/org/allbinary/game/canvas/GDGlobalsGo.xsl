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
<xsl:text>/*
 *game
 */
// Generated Code Do Not Modify

package allbinary

import (
    "errors"
    "fmt"
    "math"
    "math/rand"
    "os"
    "reflect"
    "runtime"
    "strconv"
    "strings"
    "time"
    "unicode"
)

var _ = errors.New
var _ = fmt.Sprint
var _ = math.Abs
var _ = rand.Float64
var _ = os.Exit
var _ = reflect.TypeOf
var _ = runtime.GC
var _ = strconv.Itoa
var _ = strings.Contains
var _ = time.Now
var _ = unicode.IsDigit

//GameGlobals name=</xsl:text><xsl:value-of select="/game/properties/name"/><xsl:text>
type GDGameGlobals struct {
    GDGlobals
    LogUtil *LogUtil
    StringUtil *StringUtil
    BasicColorUtil *BasicColorUtil
    SmallBasicColorCacheFactory *SmallBasicColorCacheFactory
    GameLayerStrings *GDGameLayerStrings
    HighScoresHelper IHighScoresHelperBase
    NODE_106 int
    NODE_7074 int
    NODE_</xsl:text><xsl:value-of select="$node17091"/><xsl:text> int
    NODE_</xsl:text><xsl:value-of select="$node17114"/><xsl:text> int
    NODE_</xsl:text><xsl:value-of select="$node17119"/><xsl:text> int
    NODE_</xsl:text><xsl:value-of select="$node17130"/><xsl:text> int
    PARAM_NODE_17138 int
    PARAM_NODE_17140 int
    NODE_</xsl:text><xsl:value-of select="$node17144"/><xsl:text> int
    PARAM_NODE_17152 int
    PARAM_NODE_17154 int
    NODE_</xsl:text><xsl:value-of select="$node17158"/><xsl:text> int
    PARAM_NODE_17166 int
    PARAM_NODE_17169 int
    PARAM_NODE_17172 int
    NODE_</xsl:text><xsl:value-of select="$node17176"/><xsl:text> int
    PARAM_NODE_17184 int
    PARAM_NODE_17187 int
    PARAM_NODE_17190 int
    NODE_</xsl:text><xsl:value-of select="$node17194"/><xsl:text> int
    PARAM_NODE_17202 int
    PARAM_NODE_17205 int
    PARAM_NODE_17208 int
    NODE_</xsl:text><xsl:value-of select="$node17212"/><xsl:text> int
    PARAM_NODE_17220 int
    PARAM_NODE_17223 int
    PARAM_NODE_17226 int
    NODE_</xsl:text><xsl:value-of select="$node17230"/><xsl:text> int
    PARAM_NODE_17238 int
    PARAM_NODE_17241 int
    PARAM_NODE_17244 int
    NODE_</xsl:text><xsl:value-of select="$node17248"/><xsl:text> int
    PARAM_NODE_17256 int
    PARAM_NODE_17259 int
    PARAM_NODE_17262 int
    NODE_</xsl:text><xsl:value-of select="$node17266"/><xsl:text> int
    PARAM_NODE_17274 int
    PARAM_NODE_17277 int
    PARAM_NODE_17280 int
    NODE_</xsl:text><xsl:value-of select="$node17284"/><xsl:text> int
    PARAM_NODE_17292 int
    PARAM_NODE_17295 int
    PARAM_NODE_17298 int
    NODE_</xsl:text><xsl:value-of select="$node17302"/><xsl:text> int
    PARAM_NODE_17310 int
    PARAM_NODE_17313 int
    PARAM_NODE_17316 int
    NODE_</xsl:text><xsl:value-of select="$node17320"/><xsl:text> int
    PARAM_NODE_17328 int
    PARAM_NODE_17331 int
    PARAM_NODE_17334 int
    NODE_</xsl:text><xsl:value-of select="$node17338"/><xsl:text> int
    PARAM_NODE_17346 int
    PARAM_NODE_17349 int
    PARAM_NODE_17352 int
    NODE_</xsl:text><xsl:value-of select="$node17356"/><xsl:text> int
    NODE_</xsl:text><xsl:value-of select="$node17386"/><xsl:text> int
    NODE_</xsl:text><xsl:value-of select="$node17416"/><xsl:text> int
    NODE_</xsl:text><xsl:value-of select="$node17421"/><xsl:text> int
    PARAM_NODE_17429 int
    PARAM_NODE_17432 int
    PARAM_NODE_17435 int
    NODE_</xsl:text><xsl:value-of select="$node17439"/><xsl:text> int
    PARAM_NODE_17447 int
    PARAM_NODE_17450 int
    PARAM_NODE_17453 int
    NODE_</xsl:text><xsl:value-of select="$node17461"/><xsl:text> int
    NODE_</xsl:text><xsl:value-of select="$node17466"/><xsl:text> int
    PARAM_NODE_17474 int
    PARAM_NODE_17477 int
    PARAM_NODE_17480 int
    NODE_</xsl:text><xsl:value-of select="$node17484"/><xsl:text> int
    PARAM_NODE_17492 int
    PARAM_NODE_17495 int
    PARAM_NODE_17498 int
    NODE_</xsl:text><xsl:value-of select="$node17506"/><xsl:text> int
    NODE_</xsl:text><xsl:value-of select="$node17511"/><xsl:text> int
    PARAM_NODE_17519 int
    PARAM_NODE_17522 int
    PARAM_NODE_17525 int
    NODE_</xsl:text><xsl:value-of select="$node17529"/><xsl:text> int
    PARAM_NODE_17537 int
    PARAM_NODE_17540 int
    PARAM_NODE_17543 int
    NODE_</xsl:text><xsl:value-of select="$node17551"/><xsl:text> int
    NODE_</xsl:text><xsl:value-of select="$node17556"/><xsl:text> int
    PARAM_NODE_17564 int
    PARAM_NODE_17567 int
    PARAM_NODE_17570 int
    NODE_</xsl:text><xsl:value-of select="$node17574"/><xsl:text> int
    PARAM_NODE_17582 int
    PARAM_NODE_17585 int
    PARAM_NODE_17588 int
    NODE_</xsl:text><xsl:value-of select="$node17596"/><xsl:text> int
    NODE_</xsl:text><xsl:value-of select="$node17626"/><xsl:text> int
    NODE_17634 int
    PARAM_NODE_17642 int
    PARAM_NODE_17644 int
    PARAM_NODE_17647 int
    PARAM_NODE_17650 int
    PARAM_NODE_17653 int
    NODE_17658 int
    NODE_17688 int
    NODE_17699 int
    PARAM_NODE_17707 int
    PARAM_NODE_17709 int
    PARAM_NODE_17712 int
    PARAM_NODE_17715 int
    PARAM_NODE_17718 int
    NODE_17722 int
    NODE_17727 int
    PARAM_NODE_17735 int
    PARAM_NODE_17738 int
    PARAM_NODE_17741 int
    PARAM_NODE_17744 int
    NODE_17748 int
    PARAM_NODE_17756 int
    PARAM_NODE_17759 int
    PARAM_NODE_17762 int
    PARAM_NODE_</xsl:text><xsl:value-of select="$node17765"/><xsl:text> int
    NODE_17773 int
    NODE_17778 int
    PARAM_NODE_17786 int
    PARAM_NODE_17789 int
    PARAM_NODE_17792 int
    NODE_17801 int
    NODE_17831 int
    NODE_</xsl:text><xsl:value-of select="$node17836"/><xsl:text> int
    PARAM_NODE_17844 int
    PARAM_NODE_17846 int
    PARAM_NODE_17849 int
    PARAM_NODE_17852 int
    PARAM_NODE_17855 int
    NODE_17859 int
    NODE_17864 int
    PARAM_NODE_17872 int
    PARAM_NODE_17875 int
    PARAM_NODE_17878 int
    PARAM_NODE_17881 int
    NODE_17885 int
    PARAM_NODE_17893 int
    PARAM_NODE_17896 int
    PARAM_NODE_17899 int
    PARAM_NODE_17902 int
    NODE_17910 int
    NODE_17915 int
    PARAM_NODE_17923 int
    PARAM_NODE_17926 int
    PARAM_NODE_17929 int
    NODE_17933 int
    PARAM_NODE_17941 int
    PARAM_NODE_17944 int
    PARAM_NODE_17947 int
    NODE_17956 int
    NODE_17961 int
    NODE_17979 int
    NODE_17981 int
    NODE_</xsl:text><xsl:value-of select="$node18005"/><xsl:text> int
    PARAM_NODE_18013 int
    PARAM_NODE_18015 int
    PARAM_NODE_18018 int
    PARAM_NODE_18021 int
    PARAM_NODE_18024 int
    NODE_18027 int
    PARAM_NODE_18035 int
    PARAM_NODE_18038 int
    PARAM_NODE_18041 int
    NODE_18045 int
    PARAM_NODE_18053 int
    PARAM_NODE_18055 int
    PARAM_NODE_18058 int
    PARAM_NODE_18061 int
    PARAM_NODE_18064 int
    NODE_18067 int
    PARAM_NODE_18075 int
    PARAM_NODE_18078 int
    PARAM_NODE_18081 int
    NODE_18085 int
    PARAM_NODE_18093 int
    PARAM_NODE_18095 int
    PARAM_NODE_18098 int
    PARAM_NODE_</xsl:text><xsl:value-of select="$node18101"/><xsl:text> int
    PARAM_NODE_18104 int
    NODE_18107 int
    PARAM_NODE_18115 int
    PARAM_NODE_18118 int
    PARAM_NODE_18121 int
    NODE_18127 int
    NODE_18132 int
    PARAM_NODE_18140 int
    PARAM_NODE_18143 int
    PARAM_NODE_18146 int
    NODE_18150 int
    PARAM_NODE_18158 int
    PARAM_NODE_</xsl:text><xsl:value-of select="$node18161"/><xsl:text> int
    PARAM_NODE_18164 int
    NODE_18168 int
    PARAM_NODE_18176 int
    PARAM_NODE_</xsl:text><xsl:value-of select="$node18179"/><xsl:text> int
    PARAM_NODE_18182 int
    NODE_18188 int
    NODE_18211 int
    NODE_18241 int
    NODE_18246 int
    NODE_18264 int
    PARAM_NODE_18272 int
    PARAM_NODE_</xsl:text><xsl:value-of select="$node18275"/><xsl:text> int
    PARAM_NODE_18278 int
    NODE_18282 int
    PARAM_NODE_18290 int
    PARAM_NODE_</xsl:text><xsl:value-of select="$node18293"/><xsl:text> int
    PARAM_NODE_18296 int
    NODE_18301 int
    NODE_18306 int
    NODE_18324 int
    PARAM_NODE_18332 int
    PARAM_NODE_18334 int
    NODE_18338 int
    PARAM_NODE_18346 int
    NODE_18350 int
    PARAM_NODE_18358 int
    NODE_18362 int
    PARAM_NODE_18370 int
    NODE_18375 int
    NODE_18380 int
    NODE_18397 int
    NODE_18402 int
    PARAM_NODE_18410 int
    PARAM_NODE_18413 int
    PARAM_NODE_18416 int
    NODE_18420 int
    PARAM_NODE_18428 int
    PARAM_NODE_18431 int
    PARAM_NODE_18434 int
    NODE_18438 int
    PARAM_NODE_18446 int
    PARAM_NODE_18449 int
    PARAM_NODE_18452 int
    NODE_18456 int
    NODE_18461 int
    NODE_18463 int
    NODE_18481 int
    NODE_18506 int
    PARAM_NODE_18514 int
    PARAM_NODE_18516 int
    PARAM_NODE_18519 int
    PARAM_NODE_18522 int
    PARAM_NODE_18525 int
    NODE_18528 int
    PARAM_NODE_18536 int
    PARAM_NODE_18539 int
    PARAM_NODE_18542 int
    NODE_18551 int
    NODE_</xsl:text><xsl:value-of select="$node18556"/><xsl:text> int
    PARAM_NODE_18564 int
    PARAM_NODE_18567 int
    PARAM_NODE_18570 int
    NODE_18574 int
    PARAM_NODE_18582 int
    PARAM_NODE_18585 int
    PARAM_NODE_18588 int
    NODE_18592 int
    PARAM_NODE_18600 int
    PARAM_NODE_18603 int
    PARAM_NODE_18606 int
    NODE_18610 int
    NODE_18615 int
    NODE_18617 int
    NODE_18635 int
    NODE_18660 int
    PARAM_NODE_18668 int
    PARAM_NODE_18670 int
    PARAM_NODE_18673 int
    PARAM_NODE_18676 int
    PARAM_NODE_18679 int
    NODE_18682 int
    PARAM_NODE_18690 int
    PARAM_NODE_18693 int
    PARAM_NODE_18696 int
    NODE_18701 int
    NODE_18711 int
    NODE_18716 int
    PARAM_NODE_18724 int
    PARAM_NODE_18727 int
    PARAM_NODE_18730 int
    NODE_18734 int
    PARAM_NODE_18742 int
    PARAM_NODE_</xsl:text><xsl:value-of select="$node18745"/><xsl:text> int
    PARAM_NODE_18748 int
    NODE_18752 int
    PARAM_NODE_18760 int
    PARAM_NODE_18763 int
    PARAM_NODE_18766 int
    NODE_18770 int
    NODE_18775 int
    NODE_18777 int
    NODE_18795 int
    NODE_</xsl:text><xsl:value-of select="$node18820"/><xsl:text> int
    PARAM_NODE_18828 int
    PARAM_NODE_</xsl:text><xsl:value-of select="$node18830"/><xsl:text> int
    PARAM_NODE_18833 int
    PARAM_NODE_18836 int
    PARAM_NODE_18839 int
    NODE_18842 int
    PARAM_NODE_18850 int
    PARAM_NODE_18853 int
    PARAM_NODE_18856 int
    NODE_18860 int
    PARAM_NODE_18868 int
    PARAM_NODE_18870 int
    PARAM_NODE_18873 int
    PARAM_NODE_18876 int
    PARAM_NODE_18879 int
    PARAM_NODE_18882 int
    NODE_18890 int
    NODE_18895 int
    PARAM_NODE_18903 int
    PARAM_NODE_18905 int
    NODE_18909 int
    PARAM_NODE_18917 int
    PARAM_NODE_18919 int
    PARAM_NODE_18922 int
    PARAM_NODE_18925 int
    PARAM_NODE_18928 int
    PARAM_NODE_18931 int
    NODE_18935 int
    NODE_18965 int
    NODE_18970 int
    NODE_18975 int
    NODE_18993 int
    PARAM_NODE_19001 int
    PARAM_NODE_19004 int
    PARAM_NODE_19007 int
    NODE_19011 int
    PARAM_NODE_19019 int
    PARAM_NODE_19022 int
    PARAM_NODE_19025 int
    NODE_19029 int
    NODE_19034 int
    NODE_19052 int
    PARAM_NODE_19060 int
    PARAM_NODE_19063 int
    PARAM_NODE_19066 int
    NODE_19072 int
    NODE_19077 int
    NODE_19095 int
    PARAM_NODE_19103 int
    PARAM_NODE_19106 int
    PARAM_NODE_19109 int
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>    NODE_19113 int
    PARAM_NODE_19121 int
    PARAM_NODE_19124 int
    PARAM_NODE_19127 int
    NODE_19136 int
    NODE_19166 int
    NODE_19171 int
    NODE_19190 int
    PARAM_NODE_19198 int
    PARAM_NODE_19201 int
    NODE_19206 int
    NODE_19236 int
    NODE_19241 int
    NODE_19259 int
    PARAM_NODE_19267 int
    PARAM_NODE_19270 int
    PARAM_NODE_19273 int
    NODE_19277 int
    PARAM_NODE_19285 int
    PARAM_NODE_19288 int
    PARAM_NODE_19291 int
    NODE_19296 int
    NODE_19301 int
    NODE_19319 int
    PARAM_NODE_19327 int
    PARAM_NODE_19330 int
    PARAM_NODE_19333 int
    NODE_19337 int
    PARAM_NODE_19345 int
    PARAM_NODE_19348 int
    PARAM_NODE_19351 int
    NODE_19356 int
    NODE_19361 int
    NODE_19379 int
    PARAM_NODE_19387 int
    PARAM_NODE_19390 int
    PARAM_NODE_19393 int
    NODE_19397 int
    PARAM_NODE_19405 int
    PARAM_NODE_19408 int
    PARAM_NODE_19411 int
    NODE_19416 int
    NODE_19421 int
    NODE_19439 int
    PARAM_NODE_</xsl:text><xsl:value-of select="$node19447"/><xsl:text> int
    PARAM_NODE_19450 int
    PARAM_NODE_19453 int
    NODE_19457 int
    PARAM_NODE_19465 int
    PARAM_NODE_19468 int
    PARAM_NODE_19471 int
    NODE_19476 int
    NODE_19481 int
    NODE_19499 int
    PARAM_NODE_</xsl:text><xsl:value-of select="$node19507"/><xsl:text> int
    PARAM_NODE_19510 int
    PARAM_NODE_19513 int
    NODE_19517 int
    PARAM_NODE_19525 int
    PARAM_NODE_19528 int
    PARAM_NODE_</xsl:text><xsl:value-of select="$node19531"/><xsl:text> int
    NODE_</xsl:text><xsl:value-of select="$node19536"/><xsl:text> int
    NODE_19559 int
    NODE_19564 int
    NODE_19578 int
    PARAM_NODE_19586 int
    PARAM_NODE_19588 int
    NODE_19592 int
    PARAM_NODE_19600 int
    PARAM_NODE_</xsl:text><xsl:value-of select="$node19603"/><xsl:text> int
    NODE_19606 int
    PARAM_NODE_19614 int
    PARAM_NODE_19617 int
    NODE_19620 int
    PARAM_NODE_19628 int
    PARAM_NODE_19631 int
    NODE_19634 int
    PARAM_NODE_19642 int
    PARAM_NODE_19645 int
    PARAM_NODE_19648 int
    NODE_19652 int
    NODE_19657 int
    NODE_19676 int
    NODE_19681 int
    NODE_19699 int
    PARAM_NODE_19707 int
    PARAM_NODE_</xsl:text><xsl:value-of select="$node19710"/><xsl:text> int
    PARAM_NODE_19713 int
    NODE_19719 int
    NODE_19724 int
    NODE_19743 int
    NODE_19748 int
    NODE_</xsl:text><xsl:value-of select="$node19766"/><xsl:text> int
    PARAM_NODE_19774 int
    PARAM_NODE_19777 int
    PARAM_NODE_</xsl:text><xsl:value-of select="$node19780"/><xsl:text> int
    NODE_19786 int
    NODE_19791 int
    NODE_19810 int
    NODE_19815 int
    NODE_19833 int
    PARAM_NODE_19841 int
    PARAM_NODE_19843 int
    PARAM_NODE_19846 int
    PARAM_NODE_19849 int
    PARAM_NODE_19852 int
    NODE_19855 int
    PARAM_NODE_19863 int
    PARAM_NODE_</xsl:text><xsl:value-of select="$node19865"/><xsl:text> int
    PARAM_NODE_19868 int
    PARAM_NODE_19871 int
    PARAM_NODE_19874 int
    PARAM_NODE_19877 int
    NODE_19883 int
    NODE_19906 int
    NODE_19911 int
    NODE_19925 int
    NODE_19930 int
    NODE_19948 int
    PARAM_NODE_19956 int
    PARAM_NODE_19959 int
    PARAM_NODE_19962 int
    NODE_19968 int
    NODE_19973 int
    NODE_19987 int
    NODE_19992 int
    NODE_20010 int
    PARAM_NODE_20018 int
    PARAM_NODE_20021 int
    PARAM_NODE_20024 int
    NODE_20030 int
    NODE_20035 int
    NODE_20049 int
    NODE_20054 int
    NODE_20072 int
    PARAM_NODE_20080 int
    PARAM_NODE_20082 int
    PARAM_NODE_20085 int
    PARAM_NODE_20088 int
    PARAM_NODE_20091 int
    NODE_20094 int
    PARAM_NODE_20102 int
    PARAM_NODE_20104 int
    PARAM_NODE_20107 int
    PARAM_NODE_20110 int
    PARAM_NODE_</xsl:text><xsl:value-of select="$node20113"/><xsl:text> int
    PARAM_NODE_20116 int
    NODE_20121 int
    NODE_20144 int
    NODE_20149 int
    NODE_20168 int
    PARAM_NODE_20176 int
    PARAM_NODE_20179 int
    NODE_20182 int
    PARAM_NODE_20190 int
    PARAM_NODE_20193 int
    NODE_20196 int
    PARAM_NODE_20204 int
    PARAM_NODE_20207 int
    PARAM_NODE_20210 int
    NODE_</xsl:text><xsl:value-of select="$node20214"/><xsl:text> int
    PARAM_NODE_20222 int
    PARAM_NODE_20225 int
    PARAM_NODE_20228 int
    NODE_20232 int
    PARAM_NODE_20240 int
    PARAM_NODE_20242 int
    PARAM_NODE_20245 int
    PARAM_NODE_20248 int
    PARAM_NODE_20251 int
    PARAM_NODE_20254 int
    NODE_20258 int
    NODE_20263 int
    NODE_20282 int
    PARAM_NODE_20290 int
    PARAM_NODE_20293 int
    NODE_20296 int
    PARAM_NODE_20304 int
    PARAM_NODE_20307 int
    NODE_</xsl:text><xsl:value-of select="$node20310"/><xsl:text> int
    PARAM_NODE_20318 int
    PARAM_NODE_20321 int
    PARAM_NODE_20324 int
    NODE_20328 int
    PARAM_NODE_20336 int
    PARAM_NODE_20338 int
    PARAM_NODE_20341 int
    PARAM_NODE_20344 int
    PARAM_NODE_20347 int
    PARAM_NODE_20350 int
    NODE_20354 int
    NODE_20359 int
    NODE_20378 int
    PARAM_NODE_20386 int
    PARAM_NODE_20389 int
    NODE_20392 int
    PARAM_NODE_20400 int
    PARAM_NODE_</xsl:text><xsl:value-of select="$node20403"/><xsl:text> int
    NODE_20406 int
    PARAM_NODE_20414 int
    PARAM_NODE_20416 int
    PARAM_NODE_20419 int
    PARAM_NODE_20422 int
    PARAM_NODE_20425 int
    PARAM_NODE_20428 int
    NODE_20432 int
    NODE_20437 int
    PARAM_NODE_20445 int
    PARAM_NODE_20448 int
    PARAM_NODE_20451 int
    NODE_20455 int
    NODE_20460 int
    NODE_20478 int
    PARAM_NODE_20486 int
    PARAM_NODE_20489 int
    NODE_20497 int
    NODE_20520 int
    NODE_20525 int
    PARAM_NODE_20533 int
    PARAM_NODE_20536 int
    PARAM_NODE_20539 int
    NODE_20543 int
    NODE_20548 int
    NODE_20566 int
    PARAM_NODE_20574 int
    PARAM_NODE_</xsl:text><xsl:value-of select="$node20577"/><xsl:text> int
    NODE_20580 int
    PARAM_NODE_20588 int
    PARAM_NODE_20591 int
    PARAM_NODE_20594 int
    NODE_20603 int
    NODE_20608 int
    NODE_20627 int
    PARAM_NODE_20635 int
    PARAM_NODE_20638 int
    NODE_20641 int
    PARAM_NODE_20649 int
    PARAM_NODE_20652 int
    NODE_20655 int
    PARAM_NODE_20663 int
    PARAM_NODE_20666 int
    PARAM_NODE_20669 int
    NODE_20673 int
    PARAM_NODE_20681 int
    PARAM_NODE_</xsl:text><xsl:value-of select="$node20683"/><xsl:text> int
    PARAM_NODE_20686 int
    PARAM_NODE_20689 int
    PARAM_NODE_20692 int
    PARAM_NODE_20695 int
    NODE_20699 int
    NODE_20722 int
    NODE_20727 int
    NODE_20744 int
    NODE_20749 int
    NODE_20767 int
    PARAM_NODE_20775 int
    PARAM_NODE_20777 int
    PARAM_NODE_20780 int
    PARAM_NODE_20783 int
    PARAM_NODE_20786 int
    NODE_20789 int
    PARAM_NODE_20797 int
    PARAM_NODE_20799 int
    NODE_20805 int
    NODE_20810 int
    PARAM_NODE_20818 int
    PARAM_NODE_20821 int
    PARAM_NODE_20824 int
    NODE_20828 int
    NODE_20833 int
    NODE_20847 int
    PARAM_NODE_20855 int
    PARAM_NODE_20857 int
    PARAM_NODE_20860 int
    PARAM_NODE_20863 int
    PARAM_NODE_20866 int
    PARAM_NODE_</xsl:text><xsl:value-of select="$node20869"/><xsl:text> int
    NODE_20877 int
    NODE_20882 int
    NODE_20901 int
    PARAM_NODE_20909 int
    PARAM_NODE_20912 int
    NODE_20915 int
    PARAM_NODE_20923 int
    PARAM_NODE_20926 int
    NODE_20929 int
    PARAM_NODE_20937 int
    PARAM_NODE_20940 int
    PARAM_NODE_20943 int
    NODE_20947 int
    PARAM_NODE_</xsl:text><xsl:value-of select="$node20955"/><xsl:text> int
    PARAM_NODE_20958 int
    PARAM_NODE_20961 int
    NODE_20965 int
    PARAM_NODE_20973 int
    PARAM_NODE_20975 int
    PARAM_NODE_20978 int
    PARAM_NODE_20981 int
    PARAM_NODE_20984 int
    PARAM_NODE_20987 int
    NODE_20991 int
    NODE_21014 int
    NODE_21019 int
    NODE_21037 int
    PARAM_NODE_21045 int
    PARAM_NODE_21047 int
    PARAM_NODE_21050 int
    NODE_</xsl:text><xsl:value-of select="$node21053"/><xsl:text> int
    PARAM_NODE_21061 int
    PARAM_NODE_21064 int
    PARAM_NODE_21067 int
    NODE_21072 int
    NODE_21095 int
    NODE_21100 int
    PARAM_NODE_21108 int
    PARAM_NODE_21111 int
    PARAM_NODE_21114 int
    NODE_</xsl:text><xsl:value-of select="$node21119"/><xsl:text> int
    NODE_21142 int
    NODE_21172 int
    NODE_21177 int
    NODE_21179 int
    NODE_21198 int
    NODE_21224 int
    PARAM_NODE_21232 int
    PARAM_NODE_21234 int
    PARAM_NODE_21237 int
    NODE_21241 int
    NODE_21267 int
    NODE_21272 int
    PARAM_NODE_21280 int
    PARAM_NODE_21283 int
    PARAM_NODE_21286 int
    NODE_21290 int
    PARAM_NODE_21298 int
    PARAM_NODE_21301 int
    PARAM_NODE_21304 int
    NODE_22250 int
    NODE_22255 int
    NODE_22266 int
    PARAM_NODE_22274 int
    PARAM_NODE_22277 int
    PARAM_NODE_22280 int
    NODE_22284 int
    PARAM_NODE_22292 int
    PARAM_NODE_22295 int
    PARAM_NODE_22298 int
    NODE_22302 int
    PARAM_NODE_22310 int
    PARAM_NODE_22313 int
    PARAM_NODE_22316 int
    NODE_22320 int
    PARAM_NODE_22328 int
    PARAM_NODE_22331 int
    PARAM_NODE_22334 int
    NODE_22338 int
    PARAM_NODE_22346 int
    PARAM_NODE_22349 int
    PARAM_NODE_22352 int
    NODE_22357 int
    NODE_22387 int
    NODE_22392 int
    NODE_22406 int
    PARAM_NODE_22414 int
    PARAM_NODE_22416 int
    PARAM_NODE_22419 int
    NODE_22424 int
    NODE_22429 int
    NODE_22440 int
    PARAM_NODE_22448 int
    PARAM_NODE_22450 int
    PARAM_NODE_22453 int
    MAX_NODES int
    NodeArray []IGDNode
    ChannelSoundArray []IBasicArrayList
    SPRITE string
    TEXTOBJECT__TEXT string
    EventListenerInterfaceLastPoint IGDMotionGestureEventListener
    ScoreLong int64
    DifficultyNominator int
    DefaultDenominator int
    ControlsTimeoutTime int64
    Player_hold_num0_key string
    Player_turnright_key string
    Player_turnleft_key string
    TempGameLayerArray []IGDGameLayer
    CreationIndex []int
    LayerManagerEventListener ILayerManagerEventListener
}

var GDGameGlobals_Instance *GDGameGlobals 

func (this *GDGameGlobals) initFields() {
    this.LogUtil = LogUtil_GetInstance()
    this.StringUtil = StringUtil_GetInstance()
    this.BasicColorUtil = BasicColorUtil_GetInstance()
    this.SmallBasicColorCacheFactory = SmallBasicColorCacheFactory_GetInstance()
    this.GameLayerStrings = GDGameLayerStrings_GetInstance()
    this.HighScoresHelper = NewHighScoresHelper2()
    this.NODE_106 = 0
    this.NODE_7074 = 1
    this.NODE_</xsl:text><xsl:value-of select="$node17091"/><xsl:text> = 2
    this.NODE_</xsl:text><xsl:value-of select="$node17114"/><xsl:text> = 3
    this.NODE_</xsl:text><xsl:value-of select="$node17119"/><xsl:text> = 4
    this.NODE_</xsl:text><xsl:value-of select="$node17130"/><xsl:text> = 5
    this.PARAM_NODE_17138 = 6
    this.PARAM_NODE_17140 = 7
    this.NODE_</xsl:text><xsl:value-of select="$node17144"/><xsl:text> = 8
    this.PARAM_NODE_17152 = 9
    this.PARAM_NODE_17154 = 10
    this.NODE_</xsl:text><xsl:value-of select="$node17158"/><xsl:text> = 11
    this.PARAM_NODE_17166 = 12
    this.PARAM_NODE_17169 = 13
    this.PARAM_NODE_17172 = 14
    this.NODE_</xsl:text><xsl:value-of select="$node17176"/><xsl:text> = 15
</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>    this.PARAM_NODE_17184 = 16
    this.PARAM_NODE_17187 = 17
    this.PARAM_NODE_17190 = 18
    this.NODE_</xsl:text><xsl:value-of select="$node17194"/><xsl:text> = 19
    this.PARAM_NODE_17202 = 20
    this.PARAM_NODE_17205 = 21
    this.PARAM_NODE_17208 = 22
    this.NODE_</xsl:text><xsl:value-of select="$node17212"/><xsl:text> = 23
    this.PARAM_NODE_17220 = 24
    this.PARAM_NODE_17223 = 25
    this.PARAM_NODE_17226 = 26
    this.NODE_</xsl:text><xsl:value-of select="$node17230"/><xsl:text> = 27
    this.PARAM_NODE_17238 = 28
    this.PARAM_NODE_17241 = 29
    this.PARAM_NODE_17244 = 30
    this.NODE_</xsl:text><xsl:value-of select="$node17248"/><xsl:text> = 31
    this.PARAM_NODE_17256 = 32
    this.PARAM_NODE_17259 = 33
    this.PARAM_NODE_17262 = 34
    this.NODE_</xsl:text><xsl:value-of select="$node17266"/><xsl:text> = 35
    this.PARAM_NODE_17274 = 36
    this.PARAM_NODE_17277 = 37
    this.PARAM_NODE_17280 = 38
    this.NODE_</xsl:text><xsl:value-of select="$node17284"/><xsl:text> = 39
    this.PARAM_NODE_17292 = 40
    this.PARAM_NODE_17295 = 41
    this.PARAM_NODE_17298 = 42
    this.NODE_</xsl:text><xsl:value-of select="$node17302"/><xsl:text> = 43
    this.PARAM_NODE_17310 = 44
    this.PARAM_NODE_17313 = 45
    this.PARAM_NODE_17316 = 46
    this.NODE_</xsl:text><xsl:value-of select="$node17320"/><xsl:text> = 47
    this.PARAM_NODE_17328 = 48
    this.PARAM_NODE_17331 = 49
    this.PARAM_NODE_17334 = 50
    this.NODE_</xsl:text><xsl:value-of select="$node17338"/><xsl:text> = 51
    this.PARAM_NODE_17346 = 52
    this.PARAM_NODE_17349 = 53
    this.PARAM_NODE_17352 = 54
    this.NODE_</xsl:text><xsl:value-of select="$node17356"/><xsl:text> = 55
    this.NODE_</xsl:text><xsl:value-of select="$node17386"/><xsl:text> = 56
    this.NODE_</xsl:text><xsl:value-of select="$node17416"/><xsl:text> = 57
    this.NODE_</xsl:text><xsl:value-of select="$node17421"/><xsl:text> = 58
    this.PARAM_NODE_17429 = 59
    this.PARAM_NODE_17432 = 60
    this.PARAM_NODE_17435 = 61
    this.NODE_</xsl:text><xsl:value-of select="$node17439"/><xsl:text> = 62
    this.PARAM_NODE_17447 = 63
    this.PARAM_NODE_17450 = 64
    this.PARAM_NODE_17453 = 65
    this.NODE_</xsl:text><xsl:value-of select="$node17461"/><xsl:text> = 66
    this.NODE_</xsl:text><xsl:value-of select="$node17466"/><xsl:text> = 67
    this.PARAM_NODE_17474 = 68
    this.PARAM_NODE_17477 = 69
    this.PARAM_NODE_17480 = 70
    this.NODE_</xsl:text><xsl:value-of select="$node17484"/><xsl:text> = 71
    this.PARAM_NODE_17492 = 72
    this.PARAM_NODE_17495 = 73
    this.PARAM_NODE_17498 = 74
    this.NODE_</xsl:text><xsl:value-of select="$node17506"/><xsl:text> = 75
    this.NODE_</xsl:text><xsl:value-of select="$node17511"/><xsl:text> = 76
    this.PARAM_NODE_17519 = 77
    this.PARAM_NODE_17522 = 78
    this.PARAM_NODE_17525 = 79
    this.NODE_</xsl:text><xsl:value-of select="$node17529"/><xsl:text> = 80
    this.PARAM_NODE_17537 = 81
    this.PARAM_NODE_17540 = 82
    this.PARAM_NODE_17543 = 83
    this.NODE_</xsl:text><xsl:value-of select="$node17551"/><xsl:text> = 84
    this.NODE_</xsl:text><xsl:value-of select="$node17556"/><xsl:text> = 85
    this.PARAM_NODE_17564 = 86
    this.PARAM_NODE_17567 = 87
    this.PARAM_NODE_17570 = 88
    this.NODE_</xsl:text><xsl:value-of select="$node17574"/><xsl:text> = 89
    this.PARAM_NODE_17582 = 90
    this.PARAM_NODE_17585 = 91
    this.PARAM_NODE_17588 = 92
    this.NODE_</xsl:text><xsl:value-of select="$node17596"/><xsl:text> = 93
    this.NODE_</xsl:text><xsl:value-of select="$node17626"/><xsl:text> = 94
    this.NODE_17634 = 95
    this.PARAM_NODE_17642 = 96
    this.PARAM_NODE_17644 = 97
    this.PARAM_NODE_17647 = 98
    this.PARAM_NODE_17650 = 99
    this.PARAM_NODE_17653 = 100
    this.NODE_17658 = 101
    this.NODE_17688 = 102
    this.NODE_17699 = 103
    this.PARAM_NODE_17707 = 104
    this.PARAM_NODE_17709 = 105
    this.PARAM_NODE_17712 = 106
    this.PARAM_NODE_17715 = 107
    this.PARAM_NODE_17718 = 108
    this.NODE_17722 = 109
    this.NODE_17727 = 110
    this.PARAM_NODE_17735 = 111
    this.PARAM_NODE_17738 = 112
    this.PARAM_NODE_17741 = 113
    this.PARAM_NODE_17744 = 114
    this.NODE_17748 = 115
    this.PARAM_NODE_17756 = 116
    this.PARAM_NODE_17759 = 117
    this.PARAM_NODE_17762 = 118
    this.PARAM_NODE_</xsl:text><xsl:value-of select="$node17765"/><xsl:text> = 119
    this.NODE_17773 = 120
    this.NODE_17778 = 121
    this.PARAM_NODE_17786 = 122
    this.PARAM_NODE_17789 = 123
    this.PARAM_NODE_17792 = 124
    this.NODE_17801 = 125
    this.NODE_17831 = 126
    this.NODE_</xsl:text><xsl:value-of select="$node17836"/><xsl:text> = 127
    this.PARAM_NODE_17844 = 128
    this.PARAM_NODE_17846 = 129
    this.PARAM_NODE_17849 = 130
    this.PARAM_NODE_17852 = 131
    this.PARAM_NODE_17855 = 132
    this.NODE_17859 = 133
    this.NODE_17864 = 134
    this.PARAM_NODE_17872 = 135
    this.PARAM_NODE_17875 = 136
    this.PARAM_NODE_17878 = 137
    this.PARAM_NODE_17881 = 138
    this.NODE_17885 = 139
    this.PARAM_NODE_17893 = 140
    this.PARAM_NODE_17896 = 141
    this.PARAM_NODE_17899 = 142
    this.PARAM_NODE_17902 = 143
    this.NODE_17910 = 144
    this.NODE_17915 = 145
    this.PARAM_NODE_17923 = 146
    this.PARAM_NODE_17926 = 147
    this.PARAM_NODE_17929 = 148
    this.NODE_17933 = 149
    this.PARAM_NODE_17941 = 150
    this.PARAM_NODE_17944 = 151
    this.PARAM_NODE_17947 = 152
    this.NODE_17956 = 153
    this.NODE_17961 = 154
    this.NODE_17979 = 155
    this.NODE_17981 = 156
    this.NODE_</xsl:text><xsl:value-of select="$node18005"/><xsl:text> = 157
    this.PARAM_NODE_18013 = 158
    this.PARAM_NODE_18015 = 159
    this.PARAM_NODE_18018 = 160
    this.PARAM_NODE_18021 = 161
    this.PARAM_NODE_18024 = 162
    this.NODE_18027 = 163
    this.PARAM_NODE_18035 = 164
    this.PARAM_NODE_18038 = 165
    this.PARAM_NODE_18041 = 166
    this.NODE_18045 = 167
    this.PARAM_NODE_18053 = 168
    this.PARAM_NODE_18055 = 169
    this.PARAM_NODE_18058 = 170
    this.PARAM_NODE_18061 = 171
    this.PARAM_NODE_18064 = 172
    this.NODE_18067 = 173
    this.PARAM_NODE_18075 = 174
    this.PARAM_NODE_18078 = 175
    this.PARAM_NODE_18081 = 176
    this.NODE_18085 = 177
    this.PARAM_NODE_18093 = 178
    this.PARAM_NODE_18095 = 179
    this.PARAM_NODE_18098 = 180
    this.PARAM_NODE_</xsl:text><xsl:value-of select="$node18101"/><xsl:text> = 181
    this.PARAM_NODE_18104 = 182
    this.NODE_18107 = 183
    this.PARAM_NODE_18115 = 184
    this.PARAM_NODE_18118 = 185
    this.PARAM_NODE_18121 = 186
    this.NODE_18127 = 187
    this.NODE_18132 = 188
    this.PARAM_NODE_18140 = 189
    this.PARAM_NODE_18143 = 190
    this.PARAM_NODE_18146 = 191
    this.NODE_18150 = 192
    this.PARAM_NODE_18158 = 193
    this.PARAM_NODE_</xsl:text><xsl:value-of select="$node18161"/><xsl:text> = 194
    this.PARAM_NODE_18164 = 195
    this.NODE_18168 = 196
    this.PARAM_NODE_18176 = 197
    this.PARAM_NODE_</xsl:text><xsl:value-of select="$node18179"/><xsl:text> = 198
    this.PARAM_NODE_18182 = 199
    this.NODE_18188 = 200
    this.NODE_18211 = 201
    this.NODE_18241 = 202
    this.NODE_18246 = 203
    this.NODE_18264 = 204
    this.PARAM_NODE_18272 = 205
    this.PARAM_NODE_</xsl:text><xsl:value-of select="$node18275"/><xsl:text> = 206
    this.PARAM_NODE_18278 = 207
    this.NODE_18282 = 208
    this.PARAM_NODE_18290 = 209
    this.PARAM_NODE_</xsl:text><xsl:value-of select="$node18293"/><xsl:text> = 210
    this.PARAM_NODE_18296 = 211
    this.NODE_18301 = 212
    this.NODE_18306 = 213
    this.NODE_18324 = 214
    this.PARAM_NODE_18332 = 215
    this.PARAM_NODE_18334 = 216
    this.NODE_18338 = 217
    this.PARAM_NODE_18346 = 218
    this.NODE_18350 = 219
    this.PARAM_NODE_18358 = 220
    this.NODE_18362 = 221
    this.PARAM_NODE_18370 = 222
    this.NODE_18375 = 223
    this.NODE_18380 = 224
    this.NODE_18397 = 225
    this.NODE_18402 = 226
    this.PARAM_NODE_18410 = 227
    this.PARAM_NODE_18413 = 228
    this.PARAM_NODE_18416 = 229
    this.NODE_18420 = 230
    this.PARAM_NODE_18428 = 231
    this.PARAM_NODE_18431 = 232
    this.PARAM_NODE_18434 = 233
    this.NODE_18438 = 234
    this.PARAM_NODE_18446 = 235
    this.PARAM_NODE_18449 = 236
    this.PARAM_NODE_18452 = 237
    this.NODE_18456 = 238
    this.NODE_18461 = 239
    this.NODE_18463 = 240
    this.NODE_18481 = 241
    this.NODE_18506 = 242
    this.PARAM_NODE_18514 = 243
    this.PARAM_NODE_18516 = 244
    this.PARAM_NODE_18519 = 245
    this.PARAM_NODE_18522 = 246
    this.PARAM_NODE_18525 = 247
    this.NODE_18528 = 248
    this.PARAM_NODE_18536 = 249
    this.PARAM_NODE_18539 = 250
    this.PARAM_NODE_18542 = 251
    this.NODE_18551 = 252
    this.NODE_</xsl:text><xsl:value-of select="$node18556"/><xsl:text> = 253
    this.PARAM_NODE_18564 = 254
    this.PARAM_NODE_18567 = 255
    this.PARAM_NODE_18570 = 256
    this.NODE_18574 = 257
    this.PARAM_NODE_18582 = 258
    this.PARAM_NODE_18585 = 259
    this.PARAM_NODE_18588 = 260
    this.NODE_18592 = 261
    this.PARAM_NODE_18600 = 262
    this.PARAM_NODE_18603 = 263
    this.PARAM_NODE_18606 = 264
    this.NODE_18610 = 265
    this.NODE_18615 = 266
    this.NODE_18617 = 267
    this.NODE_18635 = 268
    this.NODE_18660 = 269
    this.PARAM_NODE_18668 = 270
    this.PARAM_NODE_18670 = 271
    this.PARAM_NODE_18673 = 272
    this.PARAM_NODE_18676 = 273
    this.PARAM_NODE_18679 = 274
    this.NODE_18682 = 275
    this.PARAM_NODE_18690 = 276
    this.PARAM_NODE_18693 = 277
    this.PARAM_NODE_18696 = 278
    this.NODE_18701 = 279
    this.NODE_18711 = 280
    this.NODE_18716 = 281
    this.PARAM_NODE_18724 = 282
    this.PARAM_NODE_18727 = 283
    this.PARAM_NODE_18730 = 284
    this.NODE_18734 = 285
    this.PARAM_NODE_18742 = 286
    this.PARAM_NODE_</xsl:text><xsl:value-of select="$node18745"/><xsl:text> = 287
    this.PARAM_NODE_18748 = 288
    this.NODE_18752 = 289
    this.PARAM_NODE_18760 = 290
    this.PARAM_NODE_18763 = 291
    this.PARAM_NODE_18766 = 292
    this.NODE_18770 = 293
    this.NODE_18775 = 294
    this.NODE_18777 = 295
    this.NODE_18795 = 296
    this.NODE_</xsl:text><xsl:value-of select="$node18820"/><xsl:text> = 297
    this.PARAM_NODE_18828 = 298
    this.PARAM_NODE_</xsl:text><xsl:value-of select="$node18830"/><xsl:text> = 299
    this.PARAM_NODE_18833 = 300
    this.PARAM_NODE_18836 = 301
    this.PARAM_NODE_18839 = 302
    this.NODE_18842 = 303
    this.PARAM_NODE_18850 = 304
    this.PARAM_NODE_18853 = 305
    this.PARAM_NODE_18856 = 306
    this.NODE_18860 = 307
    this.PARAM_NODE_18868 = 308
    this.PARAM_NODE_18870 = 309
    this.PARAM_NODE_18873 = 310
    this.PARAM_NODE_18876 = 311
    this.PARAM_NODE_18879 = 312
    this.PARAM_NODE_18882 = 313
    this.NODE_18890 = 314
    this.NODE_18895 = 315
    this.PARAM_NODE_18903 = 316
    this.PARAM_NODE_18905 = 317
    this.NODE_18909 = 318
    this.PARAM_NODE_18917 = 319
    this.PARAM_NODE_18919 = 320
    this.PARAM_NODE_18922 = 321
    this.PARAM_NODE_18925 = 322
    this.PARAM_NODE_18928 = 323
</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>    this.PARAM_NODE_18931 = 324
    this.NODE_18935 = 325
    this.NODE_18965 = 326
    this.NODE_18970 = 327
    this.NODE_18975 = 328
    this.NODE_18993 = 329
    this.PARAM_NODE_19001 = 330
    this.PARAM_NODE_19004 = 331
    this.PARAM_NODE_19007 = 332
    this.NODE_19011 = 333
    this.PARAM_NODE_19019 = 334
    this.PARAM_NODE_19022 = 335
    this.PARAM_NODE_19025 = 336
    this.NODE_19029 = 337
    this.NODE_19034 = 338
    this.NODE_19052 = 339
    this.PARAM_NODE_19060 = 340
    this.PARAM_NODE_19063 = 341
    this.PARAM_NODE_19066 = 342
    this.NODE_19072 = 343
    this.NODE_19077 = 344
    this.NODE_19095 = 345
    this.PARAM_NODE_19103 = 346
    this.PARAM_NODE_19106 = 347
    this.PARAM_NODE_19109 = 348
    this.NODE_19113 = 349
    this.PARAM_NODE_19121 = 350
    this.PARAM_NODE_19124 = 351
    this.PARAM_NODE_19127 = 352
    this.NODE_19136 = 353
    this.NODE_19166 = 354
    this.NODE_19171 = 355
    this.NODE_19190 = 356
    this.PARAM_NODE_19198 = 357
    this.PARAM_NODE_19201 = 358
    this.NODE_19206 = 359
    this.NODE_19236 = 360
    this.NODE_19241 = 361
    this.NODE_19259 = 362
    this.PARAM_NODE_19267 = 363
    this.PARAM_NODE_19270 = 364
    this.PARAM_NODE_19273 = 365
    this.NODE_19277 = 366
    this.PARAM_NODE_19285 = 367
    this.PARAM_NODE_19288 = 368
    this.PARAM_NODE_19291 = 369
    this.NODE_19296 = 370
    this.NODE_19301 = 371
    this.NODE_19319 = 372
    this.PARAM_NODE_19327 = 373
    this.PARAM_NODE_19330 = 374
    this.PARAM_NODE_19333 = 375
    this.NODE_19337 = 376
    this.PARAM_NODE_19345 = 377
    this.PARAM_NODE_19348 = 378
    this.PARAM_NODE_19351 = 379
    this.NODE_19356 = 380
    this.NODE_19361 = 381
    this.NODE_19379 = 382
    this.PARAM_NODE_19387 = 383
    this.PARAM_NODE_19390 = 384
    this.PARAM_NODE_19393 = 385
    this.NODE_19397 = 386
    this.PARAM_NODE_19405 = 387
    this.PARAM_NODE_19408 = 388
    this.PARAM_NODE_19411 = 389
    this.NODE_19416 = 390
    this.NODE_19421 = 391
    this.NODE_19439 = 392
    this.PARAM_NODE_</xsl:text><xsl:value-of select="$node19447"/><xsl:text> = 393
    this.PARAM_NODE_19450 = 394
    this.PARAM_NODE_19453 = 395
    this.NODE_19457 = 396
    this.PARAM_NODE_19465 = 397
    this.PARAM_NODE_19468 = 398
    this.PARAM_NODE_19471 = 399
    this.NODE_19476 = 400
    this.NODE_19481 = 401
    this.NODE_19499 = 402
    this.PARAM_NODE_</xsl:text><xsl:value-of select="$node19507"/><xsl:text> = 403
    this.PARAM_NODE_19510 = 404
    this.PARAM_NODE_19513 = 405
    this.NODE_19517 = 406
    this.PARAM_NODE_19525 = 407
    this.PARAM_NODE_19528 = 408
    this.PARAM_NODE_</xsl:text><xsl:value-of select="$node19531"/><xsl:text> = 409
    this.NODE_</xsl:text><xsl:value-of select="$node19536"/><xsl:text> = 410
    this.NODE_19559 = 411
    this.NODE_19564 = 412
    this.NODE_19578 = 413
    this.PARAM_NODE_19586 = 414
    this.PARAM_NODE_19588 = 415
    this.NODE_19592 = 416
    this.PARAM_NODE_19600 = 417
    this.PARAM_NODE_</xsl:text><xsl:value-of select="$node19603"/><xsl:text> = 418
    this.NODE_19606 = 419
    this.PARAM_NODE_19614 = 420
    this.PARAM_NODE_19617 = 421
    this.NODE_19620 = 422
    this.PARAM_NODE_19628 = 423
    this.PARAM_NODE_19631 = 424
    this.NODE_19634 = 425
    this.PARAM_NODE_19642 = 426
    this.PARAM_NODE_19645 = 427
    this.PARAM_NODE_19648 = 428
    this.NODE_19652 = 429
    this.NODE_19657 = 430
    this.NODE_19676 = 431
    this.NODE_19681 = 432
    this.NODE_19699 = 433
    this.PARAM_NODE_19707 = 434
    this.PARAM_NODE_</xsl:text><xsl:value-of select="$node19710"/><xsl:text> = 435
    this.PARAM_NODE_19713 = 436
    this.NODE_19719 = 437
    this.NODE_19724 = 438
    this.NODE_19743 = 439
    this.NODE_19748 = 440
    this.NODE_</xsl:text><xsl:value-of select="$node19766"/><xsl:text> = 441
    this.PARAM_NODE_19774 = 442
    this.PARAM_NODE_19777 = 443
    this.PARAM_NODE_</xsl:text><xsl:value-of select="$node19780"/><xsl:text> = 444
    this.NODE_19786 = 445
    this.NODE_19791 = 446
    this.NODE_19810 = 447
    this.NODE_19815 = 448
    this.NODE_19833 = 449
    this.PARAM_NODE_19841 = 450
    this.PARAM_NODE_19843 = 451
    this.PARAM_NODE_19846 = 452
    this.PARAM_NODE_19849 = 453
    this.PARAM_NODE_19852 = 454
    this.NODE_19855 = 455
    this.PARAM_NODE_19863 = 456
    this.PARAM_NODE_</xsl:text><xsl:value-of select="$node19865"/><xsl:text> = 457
    this.PARAM_NODE_19868 = 458
    this.PARAM_NODE_19871 = 459
    this.PARAM_NODE_19874 = 460
    this.PARAM_NODE_19877 = 461
    this.NODE_19883 = 462
    this.NODE_19906 = 463
    this.NODE_19911 = 464
    this.NODE_19925 = 465
    this.NODE_19930 = 466
    this.NODE_19948 = 467
    this.PARAM_NODE_19956 = 468
    this.PARAM_NODE_19959 = 469
    this.PARAM_NODE_19962 = 470
    this.NODE_19968 = 471
    this.NODE_19973 = 472
    this.NODE_19987 = 473
    this.NODE_19992 = 474
    this.NODE_20010 = 475
    this.PARAM_NODE_20018 = 476
    this.PARAM_NODE_20021 = 477
    this.PARAM_NODE_20024 = 478
    this.NODE_20030 = 479
    this.NODE_20035 = 480
    this.NODE_20049 = 481
    this.NODE_20054 = 482
    this.NODE_20072 = 483
    this.PARAM_NODE_20080 = 484
    this.PARAM_NODE_20082 = 485
    this.PARAM_NODE_20085 = 486
    this.PARAM_NODE_20088 = 487
    this.PARAM_NODE_20091 = 488
    this.NODE_20094 = 489
    this.PARAM_NODE_20102 = 490
    this.PARAM_NODE_20104 = 491
    this.PARAM_NODE_20107 = 492
    this.PARAM_NODE_20110 = 493
    this.PARAM_NODE_</xsl:text><xsl:value-of select="$node20113"/><xsl:text> = 494
    this.PARAM_NODE_20116 = 495
    this.NODE_20121 = 496
    this.NODE_20144 = 497
    this.NODE_20149 = 498
    this.NODE_20168 = 499
    this.PARAM_NODE_20176 = 500
    this.PARAM_NODE_20179 = 501
    this.NODE_20182 = 502
    this.PARAM_NODE_20190 = 503
    this.PARAM_NODE_20193 = 504
    this.NODE_20196 = 505
    this.PARAM_NODE_20204 = 506
    this.PARAM_NODE_20207 = 507
    this.PARAM_NODE_20210 = 508
    this.NODE_</xsl:text><xsl:value-of select="$node20214"/><xsl:text> = 509
    this.PARAM_NODE_20222 = 510
    this.PARAM_NODE_20225 = 511
    this.PARAM_NODE_20228 = 512
    this.NODE_20232 = 513
    this.PARAM_NODE_20240 = 514
    this.PARAM_NODE_20242 = 515
    this.PARAM_NODE_20245 = 516
    this.PARAM_NODE_20248 = 517
    this.PARAM_NODE_20251 = 518
    this.PARAM_NODE_20254 = 519
    this.NODE_20258 = 520
    this.NODE_20263 = 521
    this.NODE_20282 = 522
    this.PARAM_NODE_20290 = 523
    this.PARAM_NODE_20293 = 524
    this.NODE_20296 = 525
    this.PARAM_NODE_20304 = 526
    this.PARAM_NODE_20307 = 527
    this.NODE_</xsl:text><xsl:value-of select="$node20310"/><xsl:text> = 528
    this.PARAM_NODE_20318 = 529
    this.PARAM_NODE_20321 = 530
    this.PARAM_NODE_20324 = 531
    this.NODE_20328 = 532
    this.PARAM_NODE_20336 = 533
    this.PARAM_NODE_20338 = 534
    this.PARAM_NODE_20341 = 535
    this.PARAM_NODE_20344 = 536
    this.PARAM_NODE_20347 = 537
    this.PARAM_NODE_20350 = 538
    this.NODE_20354 = 539
    this.NODE_20359 = 540
    this.NODE_20378 = 541
    this.PARAM_NODE_20386 = 542
    this.PARAM_NODE_20389 = 543
    this.NODE_20392 = 544
    this.PARAM_NODE_20400 = 545
    this.PARAM_NODE_</xsl:text><xsl:value-of select="$node20403"/><xsl:text> = 546
    this.NODE_20406 = 547
    this.PARAM_NODE_20414 = 548
    this.PARAM_NODE_20416 = 549
    this.PARAM_NODE_20419 = 550
    this.PARAM_NODE_20422 = 551
    this.PARAM_NODE_20425 = 552
    this.PARAM_NODE_20428 = 553
    this.NODE_20432 = 554
    this.NODE_20437 = 555
    this.PARAM_NODE_20445 = 556
    this.PARAM_NODE_20448 = 557
    this.PARAM_NODE_20451 = 558
    this.NODE_20455 = 559
    this.NODE_20460 = 560
    this.NODE_20478 = 561
    this.PARAM_NODE_20486 = 562
    this.PARAM_NODE_20489 = 563
    this.NODE_20497 = 564
    this.NODE_20520 = 565
    this.NODE_20525 = 566
    this.PARAM_NODE_20533 = 567
    this.PARAM_NODE_20536 = 568
    this.PARAM_NODE_20539 = 569
    this.NODE_20543 = 570
    this.NODE_20548 = 571
    this.NODE_20566 = 572
    this.PARAM_NODE_20574 = 573
    this.PARAM_NODE_</xsl:text><xsl:value-of select="$node20577"/><xsl:text> = 574
    this.NODE_20580 = 575
    this.PARAM_NODE_20588 = 576
    this.PARAM_NODE_20591 = 577
    this.PARAM_NODE_20594 = 578
    this.NODE_20603 = 579
    this.NODE_20608 = 580
    this.NODE_20627 = 581
    this.PARAM_NODE_20635 = 582
    this.PARAM_NODE_20638 = 583
    this.NODE_20641 = 584
    this.PARAM_NODE_20649 = 585
    this.PARAM_NODE_20652 = 586
    this.NODE_20655 = 587
    this.PARAM_NODE_20663 = 588
    this.PARAM_NODE_20666 = 589
    this.PARAM_NODE_20669 = 590
    this.NODE_20673 = 591
    this.PARAM_NODE_20681 = 592
    this.PARAM_NODE_</xsl:text><xsl:value-of select="$node20683"/><xsl:text> = 593
    this.PARAM_NODE_20686 = 594
    this.PARAM_NODE_20689 = 595
    this.PARAM_NODE_20692 = 596
    this.PARAM_NODE_20695 = 597
    this.NODE_20699 = 598
    this.NODE_20722 = 599
    this.NODE_20727 = 600
    this.NODE_20744 = 601
    this.NODE_20749 = 602
    this.NODE_20767 = 603
    this.PARAM_NODE_20775 = 604
    this.PARAM_NODE_20777 = 605
    this.PARAM_NODE_20780 = 606
    this.PARAM_NODE_20783 = 607
    this.PARAM_NODE_20786 = 608
    this.NODE_20789 = 609
    this.PARAM_NODE_20797 = 610
    this.PARAM_NODE_20799 = 611
    this.NODE_20805 = 612
    this.NODE_20810 = 613
    this.PARAM_NODE_20818 = 614
    this.PARAM_NODE_20821 = 615
    this.PARAM_NODE_20824 = 616
    this.NODE_20828 = 617
    this.NODE_20833 = 618
    this.NODE_20847 = 619
    this.PARAM_NODE_20855 = 620
    this.PARAM_NODE_20857 = 621
    this.PARAM_NODE_20860 = 622
    this.PARAM_NODE_20863 = 623
    this.PARAM_NODE_20866 = 624
    this.PARAM_NODE_</xsl:text><xsl:value-of select="$node20869"/><xsl:text> = 625
    this.NODE_20877 = 626
    this.NODE_20882 = 627
    this.NODE_20901 = 628
    this.PARAM_NODE_20909 = 629
    this.PARAM_NODE_20912 = 630
    this.NODE_20915 = 631
    this.PARAM_NODE_20923 = 632
    this.PARAM_NODE_20926 = 633
    this.NODE_20929 = 634
    this.PARAM_NODE_20937 = 635
    this.PARAM_NODE_20940 = 636
    this.PARAM_NODE_20943 = 637
    this.NODE_20947 = 638
    this.PARAM_NODE_</xsl:text><xsl:value-of select="$node20955"/><xsl:text> = 639
    this.PARAM_NODE_20958 = 640
    this.PARAM_NODE_20961 = 641
    this.NODE_20965 = 642
    this.PARAM_NODE_20973 = 643
    this.PARAM_NODE_20975 = 644
    this.PARAM_NODE_20978 = 645
    this.PARAM_NODE_20981 = 646
    this.PARAM_NODE_20984 = 647
    this.PARAM_NODE_20987 = 648
    this.NODE_20991 = 649
    this.NODE_21014 = 650
    this.NODE_21019 = 651
    this.NODE_21037 = 652
    this.PARAM_NODE_21045 = 653
    this.PARAM_NODE_21047 = 654
    this.PARAM_NODE_21050 = 655
    this.NODE_</xsl:text><xsl:value-of select="$node21053"/><xsl:text> = 656
    this.PARAM_NODE_21061 = 657
    this.PARAM_NODE_21064 = 658
    this.PARAM_NODE_21067 = 659
    this.NODE_21072 = 660
    this.NODE_21095 = 661
    this.NODE_21100 = 662
    this.PARAM_NODE_21108 = 663
    this.PARAM_NODE_21111 = 664
    this.PARAM_NODE_21114 = 665
</xsl:text>
</xsl:template>

<xsl:template name="fragment4">
<xsl:text>    this.NODE_</xsl:text><xsl:value-of select="$node21119"/><xsl:text> = 666
    this.NODE_21142 = 667
    this.NODE_21172 = 668
    this.NODE_21177 = 669
    this.NODE_21179 = 670
    this.NODE_21198 = 671
    this.NODE_21224 = 672
    this.PARAM_NODE_21232 = 673
    this.PARAM_NODE_21234 = 674
    this.PARAM_NODE_21237 = 675
    this.NODE_21241 = 676
    this.NODE_21267 = 677
    this.NODE_21272 = 678
    this.PARAM_NODE_21280 = 679
    this.PARAM_NODE_21283 = 680
    this.PARAM_NODE_21286 = 681
    this.NODE_21290 = 682
    this.PARAM_NODE_21298 = 683
    this.PARAM_NODE_21301 = 684
    this.PARAM_NODE_21304 = 685
    this.NODE_22250 = 686
    this.NODE_22255 = 687
    this.NODE_22266 = 688
    this.PARAM_NODE_22274 = 689
    this.PARAM_NODE_22277 = 690
    this.PARAM_NODE_22280 = 691
    this.NODE_22284 = 692
    this.PARAM_NODE_22292 = 693
    this.PARAM_NODE_22295 = 694
    this.PARAM_NODE_22298 = 695
    this.NODE_22302 = 696
    this.PARAM_NODE_22310 = 697
    this.PARAM_NODE_22313 = 698
    this.PARAM_NODE_22316 = 699
    this.NODE_22320 = 700
    this.PARAM_NODE_22328 = 701
    this.PARAM_NODE_22331 = 702
    this.PARAM_NODE_22334 = 703
    this.NODE_22338 = 704
    this.PARAM_NODE_22346 = 705
    this.PARAM_NODE_22349 = 706
    this.PARAM_NODE_22352 = 707
    this.NODE_22357 = 708
    this.NODE_22387 = 709
    this.NODE_22392 = 710
    this.NODE_22406 = 711
    this.PARAM_NODE_22414 = 712
    this.PARAM_NODE_22416 = 713
    this.PARAM_NODE_22419 = 714
    this.NODE_22424 = 715
    this.NODE_22429 = 716
    this.NODE_22440 = 717
    this.PARAM_NODE_22448 = 718
    this.PARAM_NODE_22450 = 719
    this.PARAM_NODE_22453 = 720
    this.MAX_NODES = 721
    this.NodeArray = make([]IGDNode, this.MAX_NODES)
    this.ChannelSoundArray = make([]IBasicArrayList, 16)
    this.SPRITE = "Sprite"
    this.TEXTOBJECT__TEXT = "TextObject::Text"
    this.EventListenerInterfaceLastPoint = (*GDMotionGestureEventListener_NULL_GD_MOTION_GESTURE_EVENT_LISTENER_Access())
    this.ScoreLong = 0
    this.DifficultyNominator = 1000
    this.DefaultDenominator = 1000
    this.ControlsTimeoutTime = int64(-1)
    this.Player_hold_num0_key = this.StringUtil.EMPTY_STRING
    this.Player_turnright_key = this.StringUtil.EMPTY_STRING
    this.Player_turnleft_key = this.StringUtil.EMPTY_STRING
    this.TempGameLayerArray = make([]IGDGameLayer, 51)
    this.CreationIndex = make([]int, 26)
    
}


func GDGameGlobals_GetInstance() *GDGameGlobals {
GDGameGlobals_EnsureInitialized()

        return (*GDGameGlobals_Instance_Access())
}


func NewGDGameGlobals() *GDGameGlobals {
javaObject := new(GDGameGlobals)
 return JavaInit_NewGDGameGlobals(javaObject, javaObject) }
func JavaInit_NewGDGameGlobals(this *GDGameGlobals, javaSelf any) *GDGameGlobals {
GDGameGlobals_EnsureInitialized()

    
    JavaInit_NewGDGlobals(&amp;this.GDGlobals, javaSelf)
    this.initFields()
        this.LogUtil.PutF(this.CommonStrings.START, this, this.CommonStrings.CONSTRUCTOR)
        var size int = len(this.ChannelSoundArray); _ = size
        for index := int(0); index &lt; size; index++ {
            this.ChannelSoundArray[index] = NewBasicArrayListD()
        }
        var layerManagerEventHandler *LayerManagerEventHandler = LayerManagerEventHandler_GetInstance(); _ = layerManagerEventHandler
        this.LayerManagerEventListener = NewGlobalsLayerManagerEventListener(this, this)
        layerManagerEventHandler.AddListener(this.LayerManagerEventListener)
        this.LogUtil.PutF(this.CommonStrings.END, this, this.CommonStrings.CONSTRUCTOR)
    return this
}


func (this *GDGameGlobals) LayerManagerEventListenerRemove(layerInterface IAllBinaryLayer) {
layerInterface = JavaDesktopDynamic(layerInterface)

}


func (this *GDGameGlobals) Reset() {
}


func (this *GDGameGlobals) VariableString(string_ string) string {
        return string_
}

type GlobalsLayerManagerEventListener struct {
    Outer *GDGameGlobals
    LayerManagerEventListener
    GdGameGlobals *GDGameGlobals
}


func (this *GlobalsLayerManagerEventListener) initFields() {
        
}
    

    func NewGlobalsLayerManagerEventListener(outer *GDGameGlobals, gdGameGlobals *GDGameGlobals) *GlobalsLayerManagerEventListener {
javaObject := new(GlobalsLayerManagerEventListener)
 return JavaInit_NewGlobalsLayerManagerEventListener(javaObject, javaObject, outer, gdGameGlobals) }
func JavaInit_NewGlobalsLayerManagerEventListener(this *GlobalsLayerManagerEventListener, javaSelf any, outer *GDGameGlobals, gdGameGlobals *GDGameGlobals) *GlobalsLayerManagerEventListener {
        
        this.Outer = outer
        JavaInit_NewLayerManagerEventListener(&amp;this.LayerManagerEventListener, javaSelf)
        this.initFields()
            this.GdGameGlobals = gdGameGlobals
        return this
    }
    

    // throws Exception
    func (this *GlobalsLayerManagerEventListener) OnDeleteLayerManagerEvent(layerManagerEvent *LayerManagerEvent) {
            var layerInterface IAllBinaryLayer = layerManagerEvent.GetLayerInterface(); _ = layerInterface
            this.GdGameGlobals.LayerManagerEventListenerRemove(layerInterface)
    }


var GDGameGlobals_classInit JavaClassInit
func GDGameGlobals_EnsureInitialized() {
GDGameGlobals_classInit.Ensure(func() {
GDGameGlobals_Instance = NewGDGameGlobals()
})
}
func GDGameGlobals_Instance_Access() **GDGameGlobals { GDGameGlobals_EnsureInitialized(); return &amp;GDGameGlobals_Instance }
</xsl:text>
</xsl:template>
</xsl:stylesheet>
