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
<xsl:variable name="selected" select="$actions[contains($GD_NODE_IDS, concat(',',number(substring(generate-id(.),2)) - 65536,','))]"/>
<xsl:variable name="id0" select="number(substring(generate-id($actions[1]),2)) - 65536"/>
<xsl:variable name="id1" select="number(substring(generate-id($actions[2]),2)) - 65536"/>
<xsl:variable name="id2" select="number(substring(generate-id($actions[5]),2)) - 65536"/>
<xsl:variable name="id3" select="number(substring(generate-id($actions[6]),2)) - 65536"/>
<xsl:variable name="id4" select="number(substring(generate-id($actions[7]),2)) - 65536"/>
<xsl:variable name="id5" select="number(substring(generate-id($actions[10]),2)) - 65536"/>
<xsl:variable name="id6" select="number(substring(generate-id($actions[11]),2)) - 65536"/>
<xsl:variable name="id7" select="number(substring(generate-id($actions[12]),2)) - 65536"/>
<xsl:variable name="id8" select="number(substring(generate-id($actions[14]),2)) - 65536"/>
<xsl:variable name="id9" select="number(substring(generate-id($actions[17]),2)) - 65536"/>
<xsl:variable name="id10" select="number(substring(generate-id($actions[18]),2)) - 65536"/>
<xsl:variable name="id11" select="number(substring(generate-id($actions[21]),2)) - 65536"/>
<xsl:variable name="id12" select="number(substring(generate-id($actions[22]),2)) - 65536"/>
<xsl:variable name="id13" select="number(substring(generate-id($actions[28]),2)) - 65536"/>
<xsl:variable name="id14" select="number(substring(generate-id($actions[31]),2)) - 65536"/>
<xsl:variable name="id15" select="number(substring(generate-id($actions[38]),2)) - 65536"/>
<xsl:variable name="id16" select="number(substring(generate-id($actions[39]),2)) - 65536"/>
<xsl:variable name="id17" select="number(substring(generate-id($actions[41]),2)) - 65536"/>
<xsl:variable name="id18" select="number(substring(generate-id($actions[42]),2)) - 65536"/>
<xsl:variable name="id19" select="number(substring(generate-id($actions[43]),2)) - 65536"/>
<xsl:variable name="id20" select="number(substring(generate-id($actions[45]),2)) - 65536"/>
<xsl:variable name="id21" select="number(substring(generate-id($actions[46]),2)) - 65536"/>
<xsl:variable name="id22" select="number(substring(generate-id($actions[47]),2)) - 65536"/>
<xsl:variable name="id23" select="number(substring(generate-id($actions[48]),2)) - 65536"/>
<xsl:variable name="id24" select="number(substring(generate-id($actions[53]),2)) - 65536"/>
<xsl:variable name="id25" select="number(substring(generate-id($actions[54]),2)) - 65536"/>
<xsl:variable name="id26" select="number(substring(generate-id($actions[55]),2)) - 65536"/>
<xsl:variable name="id27" select="number(substring(generate-id($actions[56]),2)) - 65536"/>
<xsl:variable name="id28" select="number(substring(generate-id($actions[58]),2)) - 65536"/>
<xsl:variable name="id29" select="number(substring(generate-id($actions[59]),2)) - 65536"/>
<xsl:variable name="id30" select="number(substring(generate-id($actions[60]),2)) - 65536"/>
<xsl:variable name="id31" select="number(substring(generate-id($actions[61]),2)) - 65536"/>
<xsl:variable name="id32" select="number(substring(generate-id($actions[62]),2)) - 65536"/>
<xsl:variable name="id33" select="number(substring(generate-id($actions[65]),2)) - 65536"/>
<xsl:variable name="id34" select="number(substring(generate-id($actions[66]),2)) - 65536"/>
<xsl:variable name="id35" select="number(substring(generate-id($actions[67]),2)) - 65536"/>
<xsl:variable name="id36" select="number(substring(generate-id($actions[69]),2)) - 65536"/>
<xsl:variable name="id37" select="number(substring(generate-id($actions[70]),2)) - 65536"/>
<xsl:variable name="id38" select="number(substring(generate-id($actions[82]),2)) - 65536"/>
<xsl:variable name="id39" select="number(substring(generate-id($actions[84]),2)) - 65536"/>
<xsl:variable name="id40" select="number(substring(generate-id($actions[85]),2)) - 65536"/>
<xsl:variable name="id41" select="number(substring(generate-id($actions[88]),2)) - 65536"/>
<xsl:variable name="id42" select="number(substring(generate-id($actions[91]),2)) - 65536"/>
<xsl:variable name="id43" select="number(substring(generate-id($actions[92]),2)) - 65536"/>
<xsl:variable name="id44" select="number(substring(generate-id($actions[93]),2)) - 65536"/>
<xsl:variable name="id45" select="number(substring(generate-id($actions[95]),2)) - 65536"/>
<xsl:variable name="id46" select="number(substring(generate-id($actions[97]),2)) - 65536"/>
<xsl:variable name="id47" select="number(substring(generate-id($actions[98]),2)) - 65536"/>
<xsl:variable name="id48" select="number(substring(generate-id($actions[99]),2)) - 65536"/>
<xsl:variable name="id49" select="number(substring(generate-id($actions[101]),2)) - 65536"/>
<xsl:variable name="id50" select="number(substring(generate-id($actions[104]),2)) - 65536"/>
<xsl:variable name="id51" select="number(substring(generate-id($actions[110]),2)) - 65536"/>
<xsl:variable name="id52" select="number(substring(generate-id($actions[112]),2)) - 65536"/>
<xsl:variable name="id53" select="number(substring(generate-id($actions[114]),2)) - 65536"/>
<xsl:variable name="id54" select="number(substring(generate-id($actions[117]),2)) - 65536"/>
<xsl:variable name="id55" select="number(substring(generate-id($actions[119]),2)) - 65536"/>
<xsl:variable name="id56" select="number(substring(generate-id($actions[125]),2)) - 65536"/>
<xsl:variable name="id57" select="number(substring(generate-id($actions[126]),2)) - 65536"/>
<xsl:variable name="id58" select="number(substring(generate-id($actions[127]),2)) - 65536"/>
<xsl:variable name="id59" select="number(substring(generate-id($actions[128]),2)) - 65536"/>
<xsl:variable name="id60" select="number(substring(generate-id($actions[129]),2)) - 65536"/>
<xsl:variable name="id61" select="number(substring(generate-id($actions[3]),2)) - 65536"/>
<xsl:variable name="id62" select="number(substring(generate-id($actions[4]),2)) - 65536"/>
<xsl:variable name="id63" select="number(substring(generate-id($actions[8]),2)) - 65536"/>
<xsl:variable name="id64" select="number(substring(generate-id($actions[9]),2)) - 65536"/>
<xsl:variable name="id65" select="number(substring(generate-id($actions[13]),2)) - 65536"/>
<xsl:variable name="id66" select="number(substring(generate-id($actions[15]),2)) - 65536"/>
<xsl:variable name="id67" select="number(substring(generate-id($actions[16]),2)) - 65536"/>
<xsl:variable name="id68" select="number(substring(generate-id($actions[19]),2)) - 65536"/>
<xsl:variable name="id69" select="number(substring(generate-id($actions[20]),2)) - 65536"/>
<xsl:variable name="id70" select="number(substring(generate-id($actions[23]),2)) - 65536"/>
<xsl:variable name="id71" select="number(substring(generate-id($actions[24]),2)) - 65536"/>
<xsl:variable name="id72" select="number(substring(generate-id($actions[25]),2)) - 65536"/>
<xsl:variable name="id73" select="number(substring(generate-id($actions[26]),2)) - 65536"/>
<xsl:variable name="id74" select="number(substring(generate-id($actions[27]),2)) - 65536"/>
<xsl:variable name="id75" select="number(substring(generate-id($actions[29]),2)) - 65536"/>
<xsl:variable name="id76" select="number(substring(generate-id($actions[30]),2)) - 65536"/>
<xsl:variable name="id77" select="number(substring(generate-id($actions[32]),2)) - 65536"/>
<xsl:variable name="id78" select="number(substring(generate-id($actions[33]),2)) - 65536"/>
<xsl:variable name="id79" select="number(substring(generate-id($actions[34]),2)) - 65536"/>
<xsl:variable name="id80" select="number(substring(generate-id($actions[35]),2)) - 65536"/>
<xsl:variable name="id81" select="number(substring(generate-id($actions[36]),2)) - 65536"/>
<xsl:variable name="id82" select="number(substring(generate-id($actions[37]),2)) - 65536"/>
<xsl:variable name="id83" select="number(substring(generate-id($actions[40]),2)) - 65536"/>
<xsl:variable name="id84" select="number(substring(generate-id($actions[44]),2)) - 65536"/>
<xsl:variable name="id85" select="number(substring(generate-id($actions[49]),2)) - 65536"/>
<xsl:variable name="id86" select="number(substring(generate-id($actions[50]),2)) - 65536"/>
<xsl:variable name="id87" select="number(substring(generate-id($actions[51]),2)) - 65536"/>
<xsl:variable name="id88" select="number(substring(generate-id($actions[52]),2)) - 65536"/>
<xsl:variable name="id89" select="number(substring(generate-id($actions[57]),2)) - 65536"/>
<xsl:variable name="id90" select="number(substring(generate-id($actions[63]),2)) - 65536"/>
<xsl:variable name="id91" select="number(substring(generate-id($actions[64]),2)) - 65536"/>
<xsl:variable name="id92" select="number(substring(generate-id($actions[68]),2)) - 65536"/>
<xsl:variable name="id93" select="number(substring(generate-id($actions[71]),2)) - 65536"/>
<xsl:variable name="id94" select="number(substring(generate-id($actions[72]),2)) - 65536"/>
<xsl:variable name="id95" select="number(substring(generate-id($actions[73]),2)) - 65536"/>
<xsl:variable name="id96" select="number(substring(generate-id($actions[74]),2)) - 65536"/>
<xsl:variable name="id97" select="number(substring(generate-id($actions[75]),2)) - 65536"/>
<xsl:variable name="id98" select="number(substring(generate-id($actions[76]),2)) - 65536"/>
<xsl:variable name="id99" select="number(substring(generate-id($actions[77]),2)) - 65536"/>
<xsl:variable name="id100" select="number(substring(generate-id($actions[78]),2)) - 65536"/>
<xsl:variable name="id101" select="number(substring(generate-id($actions[79]),2)) - 65536"/>
<xsl:variable name="id102" select="number(substring(generate-id($actions[80]),2)) - 65536"/>
<xsl:variable name="id103" select="number(substring(generate-id($actions[81]),2)) - 65536"/>
<xsl:variable name="id104" select="number(substring(generate-id($actions[83]),2)) - 65536"/>
<xsl:variable name="id105" select="number(substring(generate-id($actions[86]),2)) - 65536"/>
<xsl:variable name="id106" select="number(substring(generate-id($actions[87]),2)) - 65536"/>
<xsl:variable name="id107" select="number(substring(generate-id($actions[89]),2)) - 65536"/>
<xsl:variable name="id108" select="number(substring(generate-id($actions[90]),2)) - 65536"/>
<xsl:variable name="id109" select="number(substring(generate-id($actions[94]),2)) - 65536"/>
<xsl:variable name="id110" select="number(substring(generate-id($actions[96]),2)) - 65536"/>
<xsl:variable name="id111" select="number(substring(generate-id($actions[100]),2)) - 65536"/>
<xsl:variable name="id112" select="number(substring(generate-id($actions[102]),2)) - 65536"/>
<xsl:variable name="id113" select="number(substring(generate-id($actions[103]),2)) - 65536"/>
<xsl:variable name="id114" select="number(substring(generate-id($actions[105]),2)) - 65536"/>
<xsl:variable name="id115" select="number(substring(generate-id($actions[106]),2)) - 65536"/>
<xsl:variable name="id116" select="number(substring(generate-id($actions[107]),2)) - 65536"/>
<xsl:variable name="id117" select="number(substring(generate-id($actions[108]),2)) - 65536"/>
<xsl:variable name="id118" select="number(substring(generate-id($actions[109]),2)) - 65536"/>
<xsl:variable name="id119" select="number(substring(generate-id($actions[111]),2)) - 65536"/>
<xsl:variable name="id120" select="number(substring(generate-id($actions[113]),2)) - 65536"/>
<xsl:variable name="id121" select="number(substring(generate-id($actions[115]),2)) - 65536"/>
<xsl:variable name="id122" select="number(substring(generate-id($actions[116]),2)) - 65536"/>
<xsl:variable name="id123" select="number(substring(generate-id($actions[118]),2)) - 65536"/>
<xsl:variable name="id124" select="number(substring(generate-id($actions[120]),2)) - 65536"/>
<xsl:variable name="id125" select="number(substring(generate-id($actions[121]),2)) - 65536"/>
<xsl:variable name="id126" select="number(substring(generate-id($actions[122]),2)) - 65536"/>
<xsl:variable name="id127" select="number(substring(generate-id($actions[123]),2)) - 65536"/>
<xsl:variable name="id128" select="number(substring(generate-id($actions[124]),2)) - 65536"/>
<xsl:template match="/game"><xsl:choose>
<xsl:when test="$index = 0 and $partition = 0"><xsl:call-template name="layout0part0"/></xsl:when>
<xsl:when test="$index = 0 and $partition = 1"><xsl:call-template name="layout0part1"/></xsl:when>
<xsl:when test="$index = 1 and $partition = 0"><xsl:call-template name="layout1part0"/></xsl:when>
<xsl:when test="$index = 1 and $partition = 1"><xsl:call-template name="layout1part1"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported layout or partition</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="layout0part0">
<xsl:variable name="signature">
  <xsl:for-each select="$actions">
    <xsl:value-of select="type/value | type[not(value)]"/><xsl:text>:</xsl:text>
    <xsl:value-of select="floor(((number(substring(generate-id(),2)) - 65536) mod 10) div 5)"/><xsl:text>;</xsl:text>
  </xsl:for-each>
</xsl:variable>
<xsl:if test="string($signature) != 'ResetTimer:0;ResetTimer:0;ModVarScene:1;ModVarScene:1;ModVarScene:0;ModVarScene:0;ModVarScene:0;ModVarScene:1;ModVarScene:1;ModVarScene:0;ModVarScene:0;ModVarScene:0;ModVarScene:1;SetX:0;SetY:1;SetX:1;SetY:0;SetX:0;SetY:1;SetX:1;SetY:0;BuiltinExternalLayouts::CreateObjectsFromExternalLayout:0;BuiltinExternalLayouts::CreateObjectsFromExternalLayout:1;ResizableCapability::ResizableBehavior::SetSize:1;ScalableCapability::ScalableBehavior::SetValue:1;SetY:1;BuiltinExternalLayouts::CreateObjectsFromExternalLayout:1;ResizableCapability::ResizableBehavior::SetSize:0;ScalableCapability::ScalableBehavior::SetValue:1;SetY:1;SetX:0;Create:1;ModVarScene:1;Create:1;ModVarScene:1;Create:1;ModVarScene:1;ModVarGlobalTxt:0;ModVarGlobalTxt:0;ModVarGlobalTxt:1;SetNumberVariable:0;SetX:0;HideLayer:0;Hide:1;Hide:0;Hide:0;MettreX:0;MettreY:0;ModVarScene:1;Create:1;ModVarScene:1;MettreX:1;MettreY:0;ModVarScene:0;Create:0;ModVarScene:0;MettreX:1;MettreY:0;ModVarScene:0;Create:0;ModVarScene:0;PlaySoundOnChannel:0;ResetTimer:1;PlaySoundOnChannel:1;ModVarScene:0;ModVarScene:0;ModVarScene:0;ModVarScene:1;ModVarScene:0;Delete:0;ModVarScene:1;ModVarScene:1;ModVarScene:1;ModVarScene:1;ModVarScene:1;ModVarScene:1;ModVarScene:1;ModVarScene:1;ModVarScene:1;ModVarScene:1;ShowLayer:1;Show:0;Show:1;Show:0;SetNumberVariable:0;MettreX:1;MettreX:1;Create:0;PlaySoundOnChannel:1;MettreX:1;MettreX:0;Create:0;PlaySoundOnChannel:0;Delete:1;Delete:0;ModVarScene:1;ModVarGlobal:0;PlaySoundOnChannel:0;Delete:0;Delete:1;ModVarScene:0;PlaySoundOnChannel:1;Delete:1;Delete:0;PlaySoundOnChannel:1;MettreY:1;Delete:1;MettreY:1;Delete:1;ModVarScene:0;Delete:1;Delete:0;ModVarScene:1;PlaySoundOnChannel:0;Create:1;ResetTimer:1;MettreX:0;PlaySoundOnChannel:1;Delete:0;Delete:1;ModVarGlobal:1;ModVarScene:1;PlaySoundOnChannel:1;Scene:1;SetNumberVariable:0;TextObject::String:0;Scene:0;TextObject::String:0;TextObject::String:0;'">
  <xsl:message terminate="yes">The event structure changed. Update the native event templates before generating this layout.</xsl:message>
</xsl:if>
<xsl:text># package org.allbinary.game.canvas.node.action
# Generated Code Do Not Modify
# package org.allbinary.game.canvas.node.action
class_name GD0Action0GDNodes
extends JObject

const jinterfaces_GD0Action0GDNodes = " "
const jclassname_GD0Action0GDNodes = "org.allbinary.game.canvas.node.action.GD0Action0GDNodes"
var nullUtil_pGD0Action0GDNodes = null
var arrayUtil_pGD0Action0GDNodes = null
var pointFactory_pGD0Action0GDNodes = null
var stringUtil_pGD0Action0GDNodes = null
var EMPTY_STRING_pGD0Action0GDNodes = null
var basicColorUtil_pGD0Action0GDNodes = null
var virtualKeyboardEventHandler_pGD0Action0GDNodes = null
var smallBasicColorCacheFactory_pGD0Action0GDNodes = null
var gameTickTimeDelayHelper_pGD0Action0GDNodes = null
var gameTickDisplayInfoSingleton_pGD0Action0GDNodes = null
var smallIntegerSingletonFactory_pGD0Action0GDNodes = null
var gameGlobalsFactory_pGD0Action0GDNodes = null
var gdStrings_pGD0Action0GDNodes = null
var gdBehaviorUtil_pGD0Action0GDNodes = null
var gdUtil_pGD0Action0GDNodes = null
var gameGlobals_pGD0Action0GDNodes = null
var gdExtensionGDNodes_pGD0Action0GDNodes = null
var globalResources_pGD0Action0GDNodes = null
var gdGlobalsObjectsFactory_pGD0Action0GDNodes = null
var globals_pGD0Action0GDNodes = null
var gdObjectsFactory_pGD0Action0GDNodes = null
var imageResources_pGD0Action0GDNodes = null
var resources_pGD0Action0GDNodes = null
var abeClientInformation_pGD0Action0GDNodes = null
var scale_pGD0Action0GDNodes = 0.0
var halfScale_pGD0Action0GDNodes = 0.0
var scaleTouchButtons_pGD0Action0GDNodes = 1.0
var NODE_</xsl:text><xsl:value-of select="$id0"/><xsl:text> = null
var NODE_</xsl:text><xsl:value-of select="$id1"/><xsl:text> = null
var NODE_</xsl:text><xsl:value-of select="$id2"/><xsl:text> = null
var NODE_</xsl:text><xsl:value-of select="$id3"/><xsl:text> = null
var NODE_</xsl:text><xsl:value-of select="$id4"/><xsl:text> = null
var NODE_</xsl:text><xsl:value-of select="$id5"/><xsl:text> = null
var NODE_</xsl:text><xsl:value-of select="$id6"/><xsl:text> = null
var NODE_</xsl:text><xsl:value-of select="$id7"/><xsl:text> = null
var NODE_</xsl:text><xsl:value-of select="$id8"/><xsl:text> = null
var NODE_</xsl:text><xsl:value-of select="$id9"/><xsl:text> = null
var NODE_</xsl:text><xsl:value-of select="$id10"/><xsl:text> = null
var NODE_</xsl:text><xsl:value-of select="$id11"/><xsl:text> = null
var NODE_</xsl:text><xsl:value-of select="$id12"/><xsl:text> = null
var NODE_</xsl:text><xsl:value-of select="$id13"/><xsl:text> = null
var NODE_</xsl:text><xsl:value-of select="$id14"/><xsl:text> = null
var NODE_</xsl:text><xsl:value-of select="$id15"/><xsl:text> = null
var NODE_</xsl:text><xsl:value-of select="$id16"/><xsl:text> = null
var NODE_</xsl:text><xsl:value-of select="$id17"/><xsl:text> = null
var NODE_</xsl:text><xsl:value-of select="$id18"/><xsl:text> = null
var NODE_</xsl:text><xsl:value-of select="$id19"/><xsl:text> = null
var NODE_</xsl:text><xsl:value-of select="$id20"/><xsl:text> = null
var NODE_</xsl:text><xsl:value-of select="$id21"/><xsl:text> = null
var NODE_</xsl:text><xsl:value-of select="$id22"/><xsl:text> = null
var NODE_</xsl:text><xsl:value-of select="$id23"/><xsl:text> = null
var NODE_</xsl:text><xsl:value-of select="$id24"/><xsl:text> = null
var NODE_</xsl:text><xsl:value-of select="$id25"/><xsl:text> = null
var NODE_</xsl:text><xsl:value-of select="$id26"/><xsl:text> = null
var NODE_</xsl:text><xsl:value-of select="$id27"/><xsl:text> = null
var NODE_</xsl:text><xsl:value-of select="$id28"/><xsl:text> = null
var NODE_</xsl:text><xsl:value-of select="$id29"/><xsl:text> = null
var NODE_</xsl:text><xsl:value-of select="$id30"/><xsl:text> = null
var NODE_</xsl:text><xsl:value-of select="$id31"/><xsl:text> = null
var NODE_</xsl:text><xsl:value-of select="$id32"/><xsl:text> = null
var NODE_</xsl:text><xsl:value-of select="$id33"/><xsl:text> = null
var NODE_</xsl:text><xsl:value-of select="$id34"/><xsl:text> = null
var NODE_</xsl:text><xsl:value-of select="$id35"/><xsl:text> = null
var NODE_</xsl:text><xsl:value-of select="$id36"/><xsl:text> = null
var NODE_</xsl:text><xsl:value-of select="$id37"/><xsl:text> = null
var NODE_</xsl:text><xsl:value-of select="$id38"/><xsl:text> = null
var NODE_</xsl:text><xsl:value-of select="$id39"/><xsl:text> = null
var NODE_</xsl:text><xsl:value-of select="$id40"/><xsl:text> = null
var NODE_</xsl:text><xsl:value-of select="$id41"/><xsl:text> = null
var NODE_</xsl:text><xsl:value-of select="$id42"/><xsl:text> = null
var NODE_</xsl:text><xsl:value-of select="$id43"/><xsl:text> = null
var NODE_</xsl:text><xsl:value-of select="$id44"/><xsl:text> = null
var NODE_</xsl:text><xsl:value-of select="$id45"/><xsl:text> = null
var NODE_</xsl:text><xsl:value-of select="$id46"/><xsl:text> = null
var NODE_</xsl:text><xsl:value-of select="$id47"/><xsl:text> = null
var NODE_</xsl:text><xsl:value-of select="$id48"/><xsl:text> = null
var NODE_</xsl:text><xsl:value-of select="$id49"/><xsl:text> = null
var NODE_</xsl:text><xsl:value-of select="$id50"/><xsl:text> = null
var NODE_</xsl:text><xsl:value-of select="$id51"/><xsl:text> = null
var NODE_</xsl:text><xsl:value-of select="$id52"/><xsl:text> = null
var NODE_</xsl:text><xsl:value-of select="$id53"/><xsl:text> = null
var NODE_</xsl:text><xsl:value-of select="$id54"/><xsl:text> = null
var NODE_</xsl:text><xsl:value-of select="$id55"/><xsl:text> = null
var NODE_</xsl:text><xsl:value-of select="$id56"/><xsl:text> = null
var NODE_</xsl:text><xsl:value-of select="$id57"/><xsl:text> = null
var NODE_</xsl:text><xsl:value-of select="$id58"/><xsl:text> = null
var NODE_</xsl:text><xsl:value-of select="$id59"/><xsl:text> = null
var NODE_</xsl:text><xsl:value-of select="$id60"/><xsl:text> = null
static var instance = null
static func jget_instance():
    jclinit_GD0Action0GDNodes()
    return instance
static func jset_instance(value):
    jclinit_GD0Action0GDNodes()
    instance = value
    return value

static var jclinitstate_GD0Action0GDNodes = false
static func jclinit_GD0Action0GDNodes():
    if jclinitstate_GD0Action0GDNodes:
        return
    jclinitstate_GD0Action0GDNodes = true
    instance = NullUtil.getInstance_0().NULL_OBJECT

func jfields_GD0Action0GDNodes():
    self.nullUtil_pGD0Action0GDNodes = NullUtil.getInstance_0()
    self.arrayUtil_pGD0Action0GDNodes = ArrayUtil.getInstance_0()
    self.pointFactory_pGD0Action0GDNodes = PointFactory.getInstance_0()
    self.stringUtil_pGD0Action0GDNodes = StringUtil.getInstance_0()
    self.EMPTY_STRING_pGD0Action0GDNodes = self.stringUtil_pGD0Action0GDNodes.EMPTY_STRING
    self.basicColorUtil_pGD0Action0GDNodes = BasicColorUtil.getInstance_0()
    self.virtualKeyboardEventHandler_pGD0Action0GDNodes = VirtualKeyboardEventHandler.getInstance_0()
    self.smallBasicColorCacheFactory_pGD0Action0GDNodes = SmallBasicColorCacheFactory.getInstance_0()
    self.gameTickTimeDelayHelper_pGD0Action0GDNodes = GameTickTimeDelayHelperFactory.getInstance_0()
    self.gameTickDisplayInfoSingleton_pGD0Action0GDNodes = GameTickDisplayInfoSingleton.getInstance_0()
    self.smallIntegerSingletonFactory_pGD0Action0GDNodes = SmallIntegerSingletonFactory.getInstance_0()
    self.gameGlobalsFactory_pGD0Action0GDNodes = GameGlobalsFactory.getInstance_0()
    self.gdStrings_pGD0Action0GDNodes = GDStrings.getInstance_0()
    self.gdBehaviorUtil_pGD0Action0GDNodes = GDBehaviorUtil.getInstance_0()
    self.gdUtil_pGD0Action0GDNodes = GDUtil.getInstance_0()
    self.gameGlobals_pGD0Action0GDNodes = GDGameGlobals.getInstance_0()
    self.gdExtensionGDNodes_pGD0Action0GDNodes = GDExtensionGDNodes.getInstance_0()
    self.globalResources_pGD0Action0GDNodes = GDGlobalsGDResources.getInstance_0()
    self.gdGlobalsObjectsFactory_pGD0Action0GDNodes = GDGlobalsGDObjectsFactory.getInstance_0()
    self.globals_pGD0Action0GDNodes = GD0SpecialAnimationGlobals.getInstance_0()
    self.gdObjectsFactory_pGD0Action0GDNodes = GD0GDObjectsFactory.getInstance_0()
    self.imageResources_pGD0Action0GDNodes = GD0SpecialAnimationImageResources.getInstance_0()
    self.resources_pGD0Action0GDNodes = GD0SpecialAnimationGDResources.getInstance_0()
    self.abeClientInformation_pGD0Action0GDNodes = GDGameSoftwareInfo.jget_TEMP_HACK_CLIENT_INFORMATION()
    self.scale_pGD0Action0GDNodes = GD0LayoutUtil.getInstance_0().scale
    self.halfScale_pGD0Action0GDNodes = J.jtofloat((self.scale_pGD0Action0GDNodes) / 2.0)
    self.NODE_</xsl:text><xsl:value-of select="$id0"/><xsl:text> = GD</xsl:text><xsl:value-of select="$id0"/><xsl:text>GDNode.jnew(self).jinit_GD</xsl:text><xsl:value-of select="$id0"/><xsl:text>GDNode_0()
    self.NODE_</xsl:text><xsl:value-of select="$id1"/><xsl:text> = GD</xsl:text><xsl:value-of select="$id1"/><xsl:text>GDNode.jnew(self).jinit_GD</xsl:text><xsl:value-of select="$id1"/><xsl:text>GDNode_0()
    self.NODE_</xsl:text><xsl:value-of select="$id2"/><xsl:text> = GD</xsl:text><xsl:value-of select="$id2"/><xsl:text>GDNode.jnew(self).jinit_GD</xsl:text><xsl:value-of select="$id2"/><xsl:text>GDNode_0()
    self.NODE_</xsl:text><xsl:value-of select="$id3"/><xsl:text> = GD</xsl:text><xsl:value-of select="$id3"/><xsl:text>GDNode.jnew(self).jinit_GD</xsl:text><xsl:value-of select="$id3"/><xsl:text>GDNode_0()
    self.NODE_</xsl:text><xsl:value-of select="$id4"/><xsl:text> = GD</xsl:text><xsl:value-of select="$id4"/><xsl:text>GDNode.jnew(self).jinit_GD</xsl:text><xsl:value-of select="$id4"/><xsl:text>GDNode_0()
    self.NODE_</xsl:text><xsl:value-of select="$id5"/><xsl:text> = GD</xsl:text><xsl:value-of select="$id5"/><xsl:text>GDNode.jnew(self).jinit_GD</xsl:text><xsl:value-of select="$id5"/><xsl:text>GDNode_0()
    self.NODE_</xsl:text><xsl:value-of select="$id6"/><xsl:text> = GD</xsl:text><xsl:value-of select="$id6"/><xsl:text>GDNode.jnew(self).jinit_GD</xsl:text><xsl:value-of select="$id6"/><xsl:text>GDNode_0()
    self.NODE_</xsl:text><xsl:value-of select="$id7"/><xsl:text> = GD</xsl:text><xsl:value-of select="$id7"/><xsl:text>GDNode.jnew(self).jinit_GD</xsl:text><xsl:value-of select="$id7"/><xsl:text>GDNode_0()
    self.NODE_</xsl:text><xsl:value-of select="$id8"/><xsl:text> = GD</xsl:text><xsl:value-of select="$id8"/><xsl:text>GDNode.jnew(self).jinit_GD</xsl:text><xsl:value-of select="$id8"/><xsl:text>GDNode_0()
    self.NODE_</xsl:text><xsl:value-of select="$id9"/><xsl:text> = GD</xsl:text><xsl:value-of select="$id9"/><xsl:text>GDNode.jnew(self).jinit_GD</xsl:text><xsl:value-of select="$id9"/><xsl:text>GDNode_0()
    self.NODE_</xsl:text><xsl:value-of select="$id10"/><xsl:text> = GD</xsl:text><xsl:value-of select="$id10"/><xsl:text>GDNode.jnew(self).jinit_GD</xsl:text><xsl:value-of select="$id10"/><xsl:text>GDNode_0()
    self.NODE_</xsl:text><xsl:value-of select="$id11"/><xsl:text> = GD</xsl:text><xsl:value-of select="$id11"/><xsl:text>GDNode.jnew(self).jinit_GD</xsl:text><xsl:value-of select="$id11"/><xsl:text>GDNode_0()
    self.NODE_</xsl:text><xsl:value-of select="$id12"/><xsl:text> = GD</xsl:text><xsl:value-of select="$id12"/><xsl:text>GDNode.jnew(self).jinit_GD</xsl:text><xsl:value-of select="$id12"/><xsl:text>GDNode_0()
    self.NODE_</xsl:text><xsl:value-of select="$id13"/><xsl:text> = GD</xsl:text><xsl:value-of select="$id13"/><xsl:text>GDNode.jnew(self).jinit_GD</xsl:text><xsl:value-of select="$id13"/><xsl:text>GDNode_0()
    self.NODE_</xsl:text><xsl:value-of select="$id14"/><xsl:text> = GD</xsl:text><xsl:value-of select="$id14"/><xsl:text>GDNode.jnew(self).jinit_GD</xsl:text><xsl:value-of select="$id14"/><xsl:text>GDNode_0()
    self.NODE_</xsl:text><xsl:value-of select="$id15"/><xsl:text> = GD</xsl:text><xsl:value-of select="$id15"/><xsl:text>GDNode.jnew(self).jinit_GD</xsl:text><xsl:value-of select="$id15"/><xsl:text>GDNode_0()
    self.NODE_</xsl:text><xsl:value-of select="$id16"/><xsl:text> = GD</xsl:text><xsl:value-of select="$id16"/><xsl:text>GDNode.jnew(self).jinit_GD</xsl:text><xsl:value-of select="$id16"/><xsl:text>GDNode_0()
    self.NODE_</xsl:text><xsl:value-of select="$id17"/><xsl:text> = GD</xsl:text><xsl:value-of select="$id17"/><xsl:text>GDNode.jnew(self).jinit_GD</xsl:text><xsl:value-of select="$id17"/><xsl:text>GDNode_0()
    self.NODE_</xsl:text><xsl:value-of select="$id18"/><xsl:text> = GD</xsl:text><xsl:value-of select="$id18"/><xsl:text>GDNode.jnew(self).jinit_GD</xsl:text><xsl:value-of select="$id18"/><xsl:text>GDNode_0()
    self.NODE_</xsl:text><xsl:value-of select="$id19"/><xsl:text> = GD</xsl:text><xsl:value-of select="$id19"/><xsl:text>GDNode.jnew(self).jinit_GD</xsl:text><xsl:value-of select="$id19"/><xsl:text>GDNode_0()
    self.NODE_</xsl:text><xsl:value-of select="$id20"/><xsl:text> = GD</xsl:text><xsl:value-of select="$id20"/><xsl:text>GDNode.jnew(self).jinit_GD</xsl:text><xsl:value-of select="$id20"/><xsl:text>GDNode_0()
    self.NODE_</xsl:text><xsl:value-of select="$id21"/><xsl:text> = GD</xsl:text><xsl:value-of select="$id21"/><xsl:text>GDNode.jnew(self).jinit_GD</xsl:text><xsl:value-of select="$id21"/><xsl:text>GDNode_0()
    self.NODE_</xsl:text><xsl:value-of select="$id22"/><xsl:text> = GD</xsl:text><xsl:value-of select="$id22"/><xsl:text>GDNode.jnew(self).jinit_GD</xsl:text><xsl:value-of select="$id22"/><xsl:text>GDNode_0()
    self.NODE_</xsl:text><xsl:value-of select="$id23"/><xsl:text> = GD</xsl:text><xsl:value-of select="$id23"/><xsl:text>GDNode.jnew(self).jinit_GD</xsl:text><xsl:value-of select="$id23"/><xsl:text>GDNode_0()
    self.NODE_</xsl:text><xsl:value-of select="$id24"/><xsl:text> = GD</xsl:text><xsl:value-of select="$id24"/><xsl:text>GDNode.jnew(self).jinit_GD</xsl:text><xsl:value-of select="$id24"/><xsl:text>GDNode_0()
    self.NODE_</xsl:text><xsl:value-of select="$id25"/><xsl:text> = GD</xsl:text><xsl:value-of select="$id25"/><xsl:text>GDNode.jnew(self).jinit_GD</xsl:text><xsl:value-of select="$id25"/><xsl:text>GDNode_0()
    self.NODE_</xsl:text><xsl:value-of select="$id26"/><xsl:text> = GD</xsl:text><xsl:value-of select="$id26"/><xsl:text>GDNode.jnew(self).jinit_GD</xsl:text><xsl:value-of select="$id26"/><xsl:text>GDNode_0()
    self.NODE_</xsl:text><xsl:value-of select="$id27"/><xsl:text> = GD</xsl:text><xsl:value-of select="$id27"/><xsl:text>GDNode.jnew(self).jinit_GD</xsl:text><xsl:value-of select="$id27"/><xsl:text>GDNode_0()
    self.NODE_</xsl:text><xsl:value-of select="$id28"/><xsl:text> = GD</xsl:text><xsl:value-of select="$id28"/><xsl:text>GDNode.jnew(self).jinit_GD</xsl:text><xsl:value-of select="$id28"/><xsl:text>GDNode_0()
    self.NODE_</xsl:text><xsl:value-of select="$id29"/><xsl:text> = GD</xsl:text><xsl:value-of select="$id29"/><xsl:text>GDNode.jnew(self).jinit_GD</xsl:text><xsl:value-of select="$id29"/><xsl:text>GDNode_0()
    self.NODE_</xsl:text><xsl:value-of select="$id30"/><xsl:text> = GD</xsl:text><xsl:value-of select="$id30"/><xsl:text>GDNode.jnew(self).jinit_GD</xsl:text><xsl:value-of select="$id30"/><xsl:text>GDNode_0()
    self.NODE_</xsl:text><xsl:value-of select="$id31"/><xsl:text> = GD</xsl:text><xsl:value-of select="$id31"/><xsl:text>GDNode.jnew(self).jinit_GD</xsl:text><xsl:value-of select="$id31"/><xsl:text>GDNode_0()
    self.NODE_</xsl:text><xsl:value-of select="$id32"/><xsl:text> = GD</xsl:text><xsl:value-of select="$id32"/><xsl:text>GDNode.jnew(self).jinit_GD</xsl:text><xsl:value-of select="$id32"/><xsl:text>GDNode_0()
    self.NODE_</xsl:text><xsl:value-of select="$id33"/><xsl:text> = GD</xsl:text><xsl:value-of select="$id33"/><xsl:text>GDNode.jnew(self).jinit_GD</xsl:text><xsl:value-of select="$id33"/><xsl:text>GDNode_0()
    self.NODE_</xsl:text><xsl:value-of select="$id34"/><xsl:text> = GD</xsl:text><xsl:value-of select="$id34"/><xsl:text>GDNode.jnew(self).jinit_GD</xsl:text><xsl:value-of select="$id34"/><xsl:text>GDNode_0()
    self.NODE_</xsl:text><xsl:value-of select="$id35"/><xsl:text> = GD</xsl:text><xsl:value-of select="$id35"/><xsl:text>GDNode.jnew(self).jinit_GD</xsl:text><xsl:value-of select="$id35"/><xsl:text>GDNode_0()
    self.NODE_</xsl:text><xsl:value-of select="$id36"/><xsl:text> = GD</xsl:text><xsl:value-of select="$id36"/><xsl:text>GDNode.jnew(self).jinit_GD</xsl:text><xsl:value-of select="$id36"/><xsl:text>GDNode_0()
    self.NODE_</xsl:text><xsl:value-of select="$id37"/><xsl:text> = GD</xsl:text><xsl:value-of select="$id37"/><xsl:text>GDNode.jnew(self).jinit_GD</xsl:text><xsl:value-of select="$id37"/><xsl:text>GDNode_0()
    self.NODE_</xsl:text><xsl:value-of select="$id38"/><xsl:text> = GD</xsl:text><xsl:value-of select="$id38"/><xsl:text>GDNode.jnew(self).jinit_GD</xsl:text><xsl:value-of select="$id38"/><xsl:text>GDNode_0()
    self.NODE_</xsl:text><xsl:value-of select="$id39"/><xsl:text> = GD</xsl:text><xsl:value-of select="$id39"/><xsl:text>GDNode.jnew(self).jinit_GD</xsl:text><xsl:value-of select="$id39"/><xsl:text>GDNode_0()
    self.NODE_</xsl:text><xsl:value-of select="$id40"/><xsl:text> = GD</xsl:text><xsl:value-of select="$id40"/><xsl:text>GDNode.jnew(self).jinit_GD</xsl:text><xsl:value-of select="$id40"/><xsl:text>GDNode_0()
    self.NODE_</xsl:text><xsl:value-of select="$id41"/><xsl:text> = GD</xsl:text><xsl:value-of select="$id41"/><xsl:text>GDNode.jnew(self).jinit_GD</xsl:text><xsl:value-of select="$id41"/><xsl:text>GDNode_0()
    self.NODE_</xsl:text><xsl:value-of select="$id42"/><xsl:text> = GD</xsl:text><xsl:value-of select="$id42"/><xsl:text>GDNode.jnew(self).jinit_GD</xsl:text><xsl:value-of select="$id42"/><xsl:text>GDNode_0()
    self.NODE_</xsl:text><xsl:value-of select="$id43"/><xsl:text> = GD</xsl:text><xsl:value-of select="$id43"/><xsl:text>GDNode.jnew(self).jinit_GD</xsl:text><xsl:value-of select="$id43"/><xsl:text>GDNode_0()
    self.NODE_</xsl:text><xsl:value-of select="$id44"/><xsl:text> = GD</xsl:text><xsl:value-of select="$id44"/><xsl:text>GDNode.jnew(self).jinit_GD</xsl:text><xsl:value-of select="$id44"/><xsl:text>GDNode_0()
    self.NODE_</xsl:text><xsl:value-of select="$id45"/><xsl:text> = GD</xsl:text><xsl:value-of select="$id45"/><xsl:text>GDNode.jnew(self).jinit_GD</xsl:text><xsl:value-of select="$id45"/><xsl:text>GDNode_0()
    self.NODE_</xsl:text><xsl:value-of select="$id46"/><xsl:text> = GD</xsl:text><xsl:value-of select="$id46"/><xsl:text>GDNode.jnew(self).jinit_GD</xsl:text><xsl:value-of select="$id46"/><xsl:text>GDNode_0()
    self.NODE_</xsl:text><xsl:value-of select="$id47"/><xsl:text> = GD</xsl:text><xsl:value-of select="$id47"/><xsl:text>GDNode.jnew(self).jinit_GD</xsl:text><xsl:value-of select="$id47"/><xsl:text>GDNode_0()
    self.NODE_</xsl:text><xsl:value-of select="$id48"/><xsl:text> = GD</xsl:text><xsl:value-of select="$id48"/><xsl:text>GDNode.jnew(self).jinit_GD</xsl:text><xsl:value-of select="$id48"/><xsl:text>GDNode_0()
    self.NODE_</xsl:text><xsl:value-of select="$id49"/><xsl:text> = GD</xsl:text><xsl:value-of select="$id49"/><xsl:text>GDNode.jnew(self).jinit_GD</xsl:text><xsl:value-of select="$id49"/><xsl:text>GDNode_0()
    self.NODE_</xsl:text><xsl:value-of select="$id50"/><xsl:text> = GD</xsl:text><xsl:value-of select="$id50"/><xsl:text>GDNode.jnew(self).jinit_GD</xsl:text><xsl:value-of select="$id50"/><xsl:text>GDNode_0()
    self.NODE_</xsl:text><xsl:value-of select="$id51"/><xsl:text> = GD</xsl:text><xsl:value-of select="$id51"/><xsl:text>GDNode.jnew(self).jinit_GD</xsl:text><xsl:value-of select="$id51"/><xsl:text>GDNode_0()
    self.NODE_</xsl:text><xsl:value-of select="$id52"/><xsl:text> = GD</xsl:text><xsl:value-of select="$id52"/><xsl:text>GDNode.jnew(self).jinit_GD</xsl:text><xsl:value-of select="$id52"/><xsl:text>GDNode_0()
    self.NODE_</xsl:text><xsl:value-of select="$id53"/><xsl:text> = GD</xsl:text><xsl:value-of select="$id53"/><xsl:text>GDNode.jnew(self).jinit_GD</xsl:text><xsl:value-of select="$id53"/><xsl:text>GDNode_0()
    self.NODE_</xsl:text><xsl:value-of select="$id54"/><xsl:text> = GD</xsl:text><xsl:value-of select="$id54"/><xsl:text>GDNode.jnew(self).jinit_GD</xsl:text><xsl:value-of select="$id54"/><xsl:text>GDNode_0()
    self.NODE_</xsl:text><xsl:value-of select="$id55"/><xsl:text> = GD</xsl:text><xsl:value-of select="$id55"/><xsl:text>GDNode.jnew(self).jinit_GD</xsl:text><xsl:value-of select="$id55"/><xsl:text>GDNode_0()
    self.NODE_</xsl:text><xsl:value-of select="$id56"/><xsl:text> = GD</xsl:text><xsl:value-of select="$id56"/><xsl:text>GDNode.jnew(self).jinit_GD</xsl:text><xsl:value-of select="$id56"/><xsl:text>GDNode_0()
    self.NODE_</xsl:text><xsl:value-of select="$id57"/><xsl:text> = GD</xsl:text><xsl:value-of select="$id57"/><xsl:text>GDNode.jnew(self).jinit_GD</xsl:text><xsl:value-of select="$id57"/><xsl:text>GDNode_0()
    self.NODE_</xsl:text><xsl:value-of select="$id58"/><xsl:text> = GD</xsl:text><xsl:value-of select="$id58"/><xsl:text>GDNode.jnew(self).jinit_GD</xsl:text><xsl:value-of select="$id58"/><xsl:text>GDNode_0()
    self.NODE_</xsl:text><xsl:value-of select="$id59"/><xsl:text> = GD</xsl:text><xsl:value-of select="$id59"/><xsl:text>GDNode.jnew(self).jinit_GD</xsl:text><xsl:value-of select="$id59"/><xsl:text>GDNode_0()
    self.NODE_</xsl:text><xsl:value-of select="$id60"/><xsl:text> = GD</xsl:text><xsl:value-of select="$id60"/><xsl:text>GDNode.jnew(self).jinit_GD</xsl:text><xsl:value-of select="$id60"/><xsl:text>GDNode_0()
    return self

func jinit_GD0Action0GDNodes_0():
    jclinit_GD0Action0GDNodes()
    super.jinit_JObject_0()
    self.jfields_GD0Action0GDNodes()
    return self

static func getInstance_0():
    jclinit_GD0Action0GDNodes()
    if J.jsame(GD0Action0GDNodes.instance, NullUtil.getInstance_0().NULL_OBJECT):
        GD0Action0GDNodes.instance = GD0Action0GDNodes.new().jinit_GD0Action0GDNodes_0()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return GD0Action0GDNodes.instance
</xsl:text>
<xsl:for-each select="$selected"><xsl:choose>
<xsl:when test="generate-id()=generate-id($actions[1])"><xsl:call-template name="actions0"/></xsl:when>
<xsl:when test="generate-id()=generate-id($actions[2])"><xsl:call-template name="actions1"/></xsl:when>
<xsl:when test="generate-id()=generate-id($actions[5]) or generate-id()=generate-id($actions[6]) or generate-id()=generate-id($actions[7]) or generate-id()=generate-id($actions[10]) or generate-id()=generate-id($actions[11]) or generate-id()=generate-id($actions[12])"><xsl:call-template name="actions2"/></xsl:when>
<xsl:when test="generate-id()=generate-id($actions[14])"><xsl:call-template name="actions3"/></xsl:when>
<xsl:when test="generate-id()=generate-id($actions[17])"><xsl:call-template name="actions4"/></xsl:when>
<xsl:when test="generate-id()=generate-id($actions[18])"><xsl:call-template name="actions5"/></xsl:when>
<xsl:when test="generate-id()=generate-id($actions[21])"><xsl:call-template name="actions6"/></xsl:when>
<xsl:when test="generate-id()=generate-id($actions[22])"><xsl:call-template name="actions7"/></xsl:when>
<xsl:when test="generate-id()=generate-id($actions[28])"><xsl:call-template name="actions8"/></xsl:when>
<xsl:when test="generate-id()=generate-id($actions[31])"><xsl:call-template name="actions9"/></xsl:when>
<xsl:when test="generate-id()=generate-id($actions[38])"><xsl:call-template name="actions10"/></xsl:when>
<xsl:when test="generate-id()=generate-id($actions[39])"><xsl:call-template name="actions11"/></xsl:when>
<xsl:when test="generate-id()=generate-id($actions[41]) or generate-id()=generate-id($actions[85])"><xsl:call-template name="actions12"/></xsl:when>
<xsl:when test="generate-id()=generate-id($actions[42])"><xsl:call-template name="actions13"/></xsl:when>
<xsl:when test="generate-id()=generate-id($actions[43])"><xsl:call-template name="actions14"/></xsl:when>
<xsl:when test="generate-id()=generate-id($actions[45]) or generate-id()=generate-id($actions[46])"><xsl:call-template name="actions15"/></xsl:when>
<xsl:when test="generate-id()=generate-id($actions[47])"><xsl:call-template name="actions16"/></xsl:when>
<xsl:when test="generate-id()=generate-id($actions[48])"><xsl:call-template name="actions17"/></xsl:when>
<xsl:when test="generate-id()=generate-id($actions[53])"><xsl:call-template name="actions18"/></xsl:when>
<xsl:when test="generate-id()=generate-id($actions[54])"><xsl:call-template name="actions19"/></xsl:when>
<xsl:when test="generate-id()=generate-id($actions[55])"><xsl:call-template name="actions20"/></xsl:when>
<xsl:when test="generate-id()=generate-id($actions[56])"><xsl:call-template name="actions21"/></xsl:when>
<xsl:when test="generate-id()=generate-id($actions[58])"><xsl:call-template name="actions22"/></xsl:when>
<xsl:when test="generate-id()=generate-id($actions[59])"><xsl:call-template name="actions23"/></xsl:when>
<xsl:when test="generate-id()=generate-id($actions[60])"><xsl:call-template name="actions24"/></xsl:when>
<xsl:when test="generate-id()=generate-id($actions[61])"><xsl:call-template name="actions25"/></xsl:when>
<xsl:when test="generate-id()=generate-id($actions[62])"><xsl:call-template name="actions26"/></xsl:when>
<xsl:when test="generate-id()=generate-id($actions[65])"><xsl:call-template name="actions27"/></xsl:when>
<xsl:when test="generate-id()=generate-id($actions[66]) or generate-id()=generate-id($actions[69])"><xsl:call-template name="actions28"/></xsl:when>
<xsl:when test="generate-id()=generate-id($actions[67])"><xsl:call-template name="actions29"/></xsl:when>
<xsl:when test="generate-id()=generate-id($actions[70])"><xsl:call-template name="actions30"/></xsl:when>
<xsl:when test="generate-id()=generate-id($actions[82]) or generate-id()=generate-id($actions[84])"><xsl:call-template name="actions31"/></xsl:when>
<xsl:when test="generate-id()=generate-id($actions[88]) or generate-id()=generate-id($actions[92])"><xsl:call-template name="actions32"/></xsl:when>
<xsl:when test="generate-id()=generate-id($actions[91])"><xsl:call-template name="actions33"/></xsl:when>
<xsl:when test="generate-id()=generate-id($actions[93])"><xsl:call-template name="actions34"/></xsl:when>
<xsl:when test="generate-id()=generate-id($actions[95])"><xsl:call-template name="actions35"/></xsl:when>
<xsl:when test="generate-id()=generate-id($actions[97])"><xsl:call-template name="actions36"/></xsl:when>
<xsl:when test="generate-id()=generate-id($actions[98])"><xsl:call-template name="actions37"/></xsl:when>
<xsl:when test="generate-id()=generate-id($actions[99])"><xsl:call-template name="actions38"/></xsl:when>
<xsl:when test="generate-id()=generate-id($actions[101])"><xsl:call-template name="actions39"/></xsl:when>
<xsl:when test="generate-id()=generate-id($actions[104])"><xsl:call-template name="actions40"/></xsl:when>
<xsl:when test="generate-id()=generate-id($actions[110])"><xsl:call-template name="actions41"/></xsl:when>
<xsl:when test="generate-id()=generate-id($actions[112])"><xsl:call-template name="actions42"/></xsl:when>
<xsl:when test="generate-id()=generate-id($actions[114])"><xsl:call-template name="actions43"/></xsl:when>
<xsl:when test="generate-id()=generate-id($actions[117])"><xsl:call-template name="actions44"/></xsl:when>
<xsl:when test="generate-id()=generate-id($actions[119])"><xsl:call-template name="actions45"/></xsl:when>
<xsl:when test="generate-id()=generate-id($actions[125])"><xsl:call-template name="actions46"/></xsl:when>
<xsl:when test="generate-id()=generate-id($actions[126])"><xsl:call-template name="actions47"/></xsl:when>
<xsl:when test="generate-id()=generate-id($actions[127])"><xsl:call-template name="actions48"/></xsl:when>
<xsl:when test="generate-id()=generate-id($actions[128])"><xsl:call-template name="actions49"/></xsl:when>
<xsl:when test="generate-id()=generate-id($actions[129])"><xsl:call-template name="actions50"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported event graph</xsl:message></xsl:otherwise></xsl:choose></xsl:for-each>
<xsl:text></xsl:text>
</xsl:template>

<xsl:template name="layout0part1">
<xsl:variable name="signature">
  <xsl:for-each select="$actions">
    <xsl:value-of select="type/value | type[not(value)]"/><xsl:text>:</xsl:text>
    <xsl:value-of select="floor(((number(substring(generate-id(),2)) - 65536) mod 10) div 5)"/><xsl:text>;</xsl:text>
  </xsl:for-each>
</xsl:variable>
<xsl:if test="string($signature) != 'ResetTimer:0;ResetTimer:0;ModVarScene:1;ModVarScene:1;ModVarScene:0;ModVarScene:0;ModVarScene:0;ModVarScene:1;ModVarScene:1;ModVarScene:0;ModVarScene:0;ModVarScene:0;ModVarScene:1;SetX:0;SetY:1;SetX:1;SetY:0;SetX:0;SetY:1;SetX:1;SetY:0;BuiltinExternalLayouts::CreateObjectsFromExternalLayout:0;BuiltinExternalLayouts::CreateObjectsFromExternalLayout:1;ResizableCapability::ResizableBehavior::SetSize:1;ScalableCapability::ScalableBehavior::SetValue:1;SetY:1;BuiltinExternalLayouts::CreateObjectsFromExternalLayout:1;ResizableCapability::ResizableBehavior::SetSize:0;ScalableCapability::ScalableBehavior::SetValue:1;SetY:1;SetX:0;Create:1;ModVarScene:1;Create:1;ModVarScene:1;Create:1;ModVarScene:1;ModVarGlobalTxt:0;ModVarGlobalTxt:0;ModVarGlobalTxt:1;SetNumberVariable:0;SetX:0;HideLayer:0;Hide:1;Hide:0;Hide:0;MettreX:0;MettreY:0;ModVarScene:1;Create:1;ModVarScene:1;MettreX:1;MettreY:0;ModVarScene:0;Create:0;ModVarScene:0;MettreX:1;MettreY:0;ModVarScene:0;Create:0;ModVarScene:0;PlaySoundOnChannel:0;ResetTimer:1;PlaySoundOnChannel:1;ModVarScene:0;ModVarScene:0;ModVarScene:0;ModVarScene:1;ModVarScene:0;Delete:0;ModVarScene:1;ModVarScene:1;ModVarScene:1;ModVarScene:1;ModVarScene:1;ModVarScene:1;ModVarScene:1;ModVarScene:1;ModVarScene:1;ModVarScene:1;ShowLayer:1;Show:0;Show:1;Show:0;SetNumberVariable:0;MettreX:1;MettreX:1;Create:0;PlaySoundOnChannel:1;MettreX:1;MettreX:0;Create:0;PlaySoundOnChannel:0;Delete:1;Delete:0;ModVarScene:1;ModVarGlobal:0;PlaySoundOnChannel:0;Delete:0;Delete:1;ModVarScene:0;PlaySoundOnChannel:1;Delete:1;Delete:0;PlaySoundOnChannel:1;MettreY:1;Delete:1;MettreY:1;Delete:1;ModVarScene:0;Delete:1;Delete:0;ModVarScene:1;PlaySoundOnChannel:0;Create:1;ResetTimer:1;MettreX:0;PlaySoundOnChannel:1;Delete:0;Delete:1;ModVarGlobal:1;ModVarScene:1;PlaySoundOnChannel:1;Scene:1;SetNumberVariable:0;TextObject::String:0;Scene:0;TextObject::String:0;TextObject::String:0;'">
  <xsl:message terminate="yes">The event structure changed. Update the native event templates before generating this layout.</xsl:message>
</xsl:if>
<xsl:text># package org.allbinary.game.canvas.node.action
# Generated Code Do Not Modify
# package org.allbinary.game.canvas.node.action
class_name GD0Action1GDNodes
extends JObject

const jinterfaces_GD0Action1GDNodes = " "
const jclassname_GD0Action1GDNodes = "org.allbinary.game.canvas.node.action.GD0Action1GDNodes"
var nullUtil_pGD0Action1GDNodes = null
var arrayUtil_pGD0Action1GDNodes = null
var pointFactory_pGD0Action1GDNodes = null
var stringUtil_pGD0Action1GDNodes = null
var EMPTY_STRING_pGD0Action1GDNodes = null
var basicColorUtil_pGD0Action1GDNodes = null
var virtualKeyboardEventHandler_pGD0Action1GDNodes = null
var smallBasicColorCacheFactory_pGD0Action1GDNodes = null
var gameTickTimeDelayHelper_pGD0Action1GDNodes = null
var gameTickDisplayInfoSingleton_pGD0Action1GDNodes = null
var smallIntegerSingletonFactory_pGD0Action1GDNodes = null
var gameGlobalsFactory_pGD0Action1GDNodes = null
var gdStrings_pGD0Action1GDNodes = null
var gdBehaviorUtil_pGD0Action1GDNodes = null
var gdUtil_pGD0Action1GDNodes = null
var gameGlobals_pGD0Action1GDNodes = null
var gdExtensionGDNodes_pGD0Action1GDNodes = null
var globalResources_pGD0Action1GDNodes = null
var gdGlobalsObjectsFactory_pGD0Action1GDNodes = null
var globals_pGD0Action1GDNodes = null
var gdObjectsFactory_pGD0Action1GDNodes = null
var imageResources_pGD0Action1GDNodes = null
var resources_pGD0Action1GDNodes = null
var abeClientInformation_pGD0Action1GDNodes = null
var scale_pGD0Action1GDNodes = 0.0
var halfScale_pGD0Action1GDNodes = 0.0
var scaleTouchButtons_pGD0Action1GDNodes = 1.0
var NODE_</xsl:text><xsl:value-of select="$id61"/><xsl:text> = null
var NODE_</xsl:text><xsl:value-of select="$id62"/><xsl:text> = null
var NODE_</xsl:text><xsl:value-of select="$id63"/><xsl:text> = null
var NODE_</xsl:text><xsl:value-of select="$id64"/><xsl:text> = null
var NODE_</xsl:text><xsl:value-of select="$id65"/><xsl:text> = null
var NODE_</xsl:text><xsl:value-of select="$id66"/><xsl:text> = null
var NODE_</xsl:text><xsl:value-of select="$id67"/><xsl:text> = null
var NODE_</xsl:text><xsl:value-of select="$id68"/><xsl:text> = null
var NODE_</xsl:text><xsl:value-of select="$id69"/><xsl:text> = null
var NODE_</xsl:text><xsl:value-of select="$id70"/><xsl:text> = null
var NODE_</xsl:text><xsl:value-of select="$id71"/><xsl:text> = null
var NODE_</xsl:text><xsl:value-of select="$id72"/><xsl:text> = null
var NODE_</xsl:text><xsl:value-of select="$id73"/><xsl:text> = null
var NODE_</xsl:text><xsl:value-of select="$id74"/><xsl:text> = null
var NODE_</xsl:text><xsl:value-of select="$id75"/><xsl:text> = null
var NODE_</xsl:text><xsl:value-of select="$id76"/><xsl:text> = null
var NODE_</xsl:text><xsl:value-of select="$id77"/><xsl:text> = null
var NODE_</xsl:text><xsl:value-of select="$id78"/><xsl:text> = null
var NODE_</xsl:text><xsl:value-of select="$id79"/><xsl:text> = null
var NODE_</xsl:text><xsl:value-of select="$id80"/><xsl:text> = null
var NODE_</xsl:text><xsl:value-of select="$id81"/><xsl:text> = null
var NODE_</xsl:text><xsl:value-of select="$id82"/><xsl:text> = null
var NODE_</xsl:text><xsl:value-of select="$id83"/><xsl:text> = null
var NODE_</xsl:text><xsl:value-of select="$id84"/><xsl:text> = null
var NODE_</xsl:text><xsl:value-of select="$id85"/><xsl:text> = null
var NODE_</xsl:text><xsl:value-of select="$id86"/><xsl:text> = null
var NODE_</xsl:text><xsl:value-of select="$id87"/><xsl:text> = null
var NODE_</xsl:text><xsl:value-of select="$id88"/><xsl:text> = null
var NODE_</xsl:text><xsl:value-of select="$id89"/><xsl:text> = null
var NODE_</xsl:text><xsl:value-of select="$id90"/><xsl:text> = null
var NODE_</xsl:text><xsl:value-of select="$id91"/><xsl:text> = null
var NODE_</xsl:text><xsl:value-of select="$id92"/><xsl:text> = null
var NODE_</xsl:text><xsl:value-of select="$id93"/><xsl:text> = null
var NODE_</xsl:text><xsl:value-of select="$id94"/><xsl:text> = null
var NODE_</xsl:text><xsl:value-of select="$id95"/><xsl:text> = null
var NODE_</xsl:text><xsl:value-of select="$id96"/><xsl:text> = null
var NODE_</xsl:text><xsl:value-of select="$id97"/><xsl:text> = null
var NODE_</xsl:text><xsl:value-of select="$id98"/><xsl:text> = null
var NODE_</xsl:text><xsl:value-of select="$id99"/><xsl:text> = null
var NODE_</xsl:text><xsl:value-of select="$id100"/><xsl:text> = null
var NODE_</xsl:text><xsl:value-of select="$id101"/><xsl:text> = null
var NODE_</xsl:text><xsl:value-of select="$id102"/><xsl:text> = null
var NODE_</xsl:text><xsl:value-of select="$id103"/><xsl:text> = null
var NODE_</xsl:text><xsl:value-of select="$id104"/><xsl:text> = null
var NODE_</xsl:text><xsl:value-of select="$id105"/><xsl:text> = null
var NODE_</xsl:text><xsl:value-of select="$id106"/><xsl:text> = null
var NODE_</xsl:text><xsl:value-of select="$id107"/><xsl:text> = null
var NODE_</xsl:text><xsl:value-of select="$id108"/><xsl:text> = null
var NODE_</xsl:text><xsl:value-of select="$id109"/><xsl:text> = null
var NODE_</xsl:text><xsl:value-of select="$id110"/><xsl:text> = null
var NODE_</xsl:text><xsl:value-of select="$id111"/><xsl:text> = null
var NODE_</xsl:text><xsl:value-of select="$id112"/><xsl:text> = null
var NODE_</xsl:text><xsl:value-of select="$id113"/><xsl:text> = null
var NODE_</xsl:text><xsl:value-of select="$id114"/><xsl:text> = null
var NODE_</xsl:text><xsl:value-of select="$id115"/><xsl:text> = null
var NODE_</xsl:text><xsl:value-of select="$id116"/><xsl:text> = null
var NODE_</xsl:text><xsl:value-of select="$id117"/><xsl:text> = null
var NODE_</xsl:text><xsl:value-of select="$id118"/><xsl:text> = null
var NODE_</xsl:text><xsl:value-of select="$id119"/><xsl:text> = null
var NODE_</xsl:text><xsl:value-of select="$id120"/><xsl:text> = null
var NODE_</xsl:text><xsl:value-of select="$id121"/><xsl:text> = null
var NODE_</xsl:text><xsl:value-of select="$id122"/><xsl:text> = null
var NODE_</xsl:text><xsl:value-of select="$id123"/><xsl:text> = null
var NODE_</xsl:text><xsl:value-of select="$id124"/><xsl:text> = null
var NODE_</xsl:text><xsl:value-of select="$id125"/><xsl:text> = null
var NODE_</xsl:text><xsl:value-of select="$id126"/><xsl:text> = null
var NODE_</xsl:text><xsl:value-of select="$id127"/><xsl:text> = null
var NODE_</xsl:text><xsl:value-of select="$id128"/><xsl:text> = null
static var instance = null
static func jget_instance():
    jclinit_GD0Action1GDNodes()
    return instance
static func jset_instance(value):
    jclinit_GD0Action1GDNodes()
    instance = value
    return value

static var jclinitstate_GD0Action1GDNodes = false
static func jclinit_GD0Action1GDNodes():
    if jclinitstate_GD0Action1GDNodes:
        return
    jclinitstate_GD0Action1GDNodes = true
    instance = NullUtil.getInstance_0().NULL_OBJECT

func jfields_GD0Action1GDNodes():
    self.nullUtil_pGD0Action1GDNodes = NullUtil.getInstance_0()
    self.arrayUtil_pGD0Action1GDNodes = ArrayUtil.getInstance_0()
    self.pointFactory_pGD0Action1GDNodes = PointFactory.getInstance_0()
    self.stringUtil_pGD0Action1GDNodes = StringUtil.getInstance_0()
    self.EMPTY_STRING_pGD0Action1GDNodes = self.stringUtil_pGD0Action1GDNodes.EMPTY_STRING
    self.basicColorUtil_pGD0Action1GDNodes = BasicColorUtil.getInstance_0()
    self.virtualKeyboardEventHandler_pGD0Action1GDNodes = VirtualKeyboardEventHandler.getInstance_0()
    self.smallBasicColorCacheFactory_pGD0Action1GDNodes = SmallBasicColorCacheFactory.getInstance_0()
    self.gameTickTimeDelayHelper_pGD0Action1GDNodes = GameTickTimeDelayHelperFactory.getInstance_0()
    self.gameTickDisplayInfoSingleton_pGD0Action1GDNodes = GameTickDisplayInfoSingleton.getInstance_0()
    self.smallIntegerSingletonFactory_pGD0Action1GDNodes = SmallIntegerSingletonFactory.getInstance_0()
    self.gameGlobalsFactory_pGD0Action1GDNodes = GameGlobalsFactory.getInstance_0()
    self.gdStrings_pGD0Action1GDNodes = GDStrings.getInstance_0()
    self.gdBehaviorUtil_pGD0Action1GDNodes = GDBehaviorUtil.getInstance_0()
    self.gdUtil_pGD0Action1GDNodes = GDUtil.getInstance_0()
    self.gameGlobals_pGD0Action1GDNodes = GDGameGlobals.getInstance_0()
    self.gdExtensionGDNodes_pGD0Action1GDNodes = GDExtensionGDNodes.getInstance_0()
    self.globalResources_pGD0Action1GDNodes = GDGlobalsGDResources.getInstance_0()
    self.gdGlobalsObjectsFactory_pGD0Action1GDNodes = GDGlobalsGDObjectsFactory.getInstance_0()
    self.globals_pGD0Action1GDNodes = GD0SpecialAnimationGlobals.getInstance_0()
    self.gdObjectsFactory_pGD0Action1GDNodes = GD0GDObjectsFactory.getInstance_0()
    self.imageResources_pGD0Action1GDNodes = GD0SpecialAnimationImageResources.getInstance_0()
    self.resources_pGD0Action1GDNodes = GD0SpecialAnimationGDResources.getInstance_0()
    self.abeClientInformation_pGD0Action1GDNodes = GDGameSoftwareInfo.jget_TEMP_HACK_CLIENT_INFORMATION()
    self.scale_pGD0Action1GDNodes = GD0LayoutUtil.getInstance_0().scale
    self.halfScale_pGD0Action1GDNodes = J.jtofloat((self.scale_pGD0Action1GDNodes) / 2.0)
    self.NODE_</xsl:text><xsl:value-of select="$id61"/><xsl:text> = GD</xsl:text><xsl:value-of select="$id61"/><xsl:text>GDNode.jnew(self).jinit_GD</xsl:text><xsl:value-of select="$id61"/><xsl:text>GDNode_0()
    self.NODE_</xsl:text><xsl:value-of select="$id62"/><xsl:text> = GD</xsl:text><xsl:value-of select="$id62"/><xsl:text>GDNode.jnew(self).jinit_GD</xsl:text><xsl:value-of select="$id62"/><xsl:text>GDNode_0()
    self.NODE_</xsl:text><xsl:value-of select="$id63"/><xsl:text> = GD</xsl:text><xsl:value-of select="$id63"/><xsl:text>GDNode.jnew(self).jinit_GD</xsl:text><xsl:value-of select="$id63"/><xsl:text>GDNode_0()
    self.NODE_</xsl:text><xsl:value-of select="$id64"/><xsl:text> = GD</xsl:text><xsl:value-of select="$id64"/><xsl:text>GDNode.jnew(self).jinit_GD</xsl:text><xsl:value-of select="$id64"/><xsl:text>GDNode_0()
    self.NODE_</xsl:text><xsl:value-of select="$id65"/><xsl:text> = GD</xsl:text><xsl:value-of select="$id65"/><xsl:text>GDNode.jnew(self).jinit_GD</xsl:text><xsl:value-of select="$id65"/><xsl:text>GDNode_0()
    self.NODE_</xsl:text><xsl:value-of select="$id66"/><xsl:text> = GD</xsl:text><xsl:value-of select="$id66"/><xsl:text>GDNode.jnew(self).jinit_GD</xsl:text><xsl:value-of select="$id66"/><xsl:text>GDNode_0()
    self.NODE_</xsl:text><xsl:value-of select="$id67"/><xsl:text> = GD</xsl:text><xsl:value-of select="$id67"/><xsl:text>GDNode.jnew(self).jinit_GD</xsl:text><xsl:value-of select="$id67"/><xsl:text>GDNode_0()
    self.NODE_</xsl:text><xsl:value-of select="$id68"/><xsl:text> = GD</xsl:text><xsl:value-of select="$id68"/><xsl:text>GDNode.jnew(self).jinit_GD</xsl:text><xsl:value-of select="$id68"/><xsl:text>GDNode_0()
    self.NODE_</xsl:text><xsl:value-of select="$id69"/><xsl:text> = GD</xsl:text><xsl:value-of select="$id69"/><xsl:text>GDNode.jnew(self).jinit_GD</xsl:text><xsl:value-of select="$id69"/><xsl:text>GDNode_0()
    self.NODE_</xsl:text><xsl:value-of select="$id70"/><xsl:text> = GD</xsl:text><xsl:value-of select="$id70"/><xsl:text>GDNode.jnew(self).jinit_GD</xsl:text><xsl:value-of select="$id70"/><xsl:text>GDNode_0()
    self.NODE_</xsl:text><xsl:value-of select="$id71"/><xsl:text> = GD</xsl:text><xsl:value-of select="$id71"/><xsl:text>GDNode.jnew(self).jinit_GD</xsl:text><xsl:value-of select="$id71"/><xsl:text>GDNode_0()
    self.NODE_</xsl:text><xsl:value-of select="$id72"/><xsl:text> = GD</xsl:text><xsl:value-of select="$id72"/><xsl:text>GDNode.jnew(self).jinit_GD</xsl:text><xsl:value-of select="$id72"/><xsl:text>GDNode_0()
    self.NODE_</xsl:text><xsl:value-of select="$id73"/><xsl:text> = GD</xsl:text><xsl:value-of select="$id73"/><xsl:text>GDNode.jnew(self).jinit_GD</xsl:text><xsl:value-of select="$id73"/><xsl:text>GDNode_0()
    self.NODE_</xsl:text><xsl:value-of select="$id74"/><xsl:text> = GD</xsl:text><xsl:value-of select="$id74"/><xsl:text>GDNode.jnew(self).jinit_GD</xsl:text><xsl:value-of select="$id74"/><xsl:text>GDNode_0()
    self.NODE_</xsl:text><xsl:value-of select="$id75"/><xsl:text> = GD</xsl:text><xsl:value-of select="$id75"/><xsl:text>GDNode.jnew(self).jinit_GD</xsl:text><xsl:value-of select="$id75"/><xsl:text>GDNode_0()
    self.NODE_</xsl:text><xsl:value-of select="$id76"/><xsl:text> = GD</xsl:text><xsl:value-of select="$id76"/><xsl:text>GDNode.jnew(self).jinit_GD</xsl:text><xsl:value-of select="$id76"/><xsl:text>GDNode_0()
    self.NODE_</xsl:text><xsl:value-of select="$id77"/><xsl:text> = GD</xsl:text><xsl:value-of select="$id77"/><xsl:text>GDNode.jnew(self).jinit_GD</xsl:text><xsl:value-of select="$id77"/><xsl:text>GDNode_0()
    self.NODE_</xsl:text><xsl:value-of select="$id78"/><xsl:text> = GD</xsl:text><xsl:value-of select="$id78"/><xsl:text>GDNode.jnew(self).jinit_GD</xsl:text><xsl:value-of select="$id78"/><xsl:text>GDNode_0()
    self.NODE_</xsl:text><xsl:value-of select="$id79"/><xsl:text> = GD</xsl:text><xsl:value-of select="$id79"/><xsl:text>GDNode.jnew(self).jinit_GD</xsl:text><xsl:value-of select="$id79"/><xsl:text>GDNode_0()
    self.NODE_</xsl:text><xsl:value-of select="$id80"/><xsl:text> = GD</xsl:text><xsl:value-of select="$id80"/><xsl:text>GDNode.jnew(self).jinit_GD</xsl:text><xsl:value-of select="$id80"/><xsl:text>GDNode_0()
    self.NODE_</xsl:text><xsl:value-of select="$id81"/><xsl:text> = GD</xsl:text><xsl:value-of select="$id81"/><xsl:text>GDNode.jnew(self).jinit_GD</xsl:text><xsl:value-of select="$id81"/><xsl:text>GDNode_0()
    self.NODE_</xsl:text><xsl:value-of select="$id82"/><xsl:text> = GD</xsl:text><xsl:value-of select="$id82"/><xsl:text>GDNode.jnew(self).jinit_GD</xsl:text><xsl:value-of select="$id82"/><xsl:text>GDNode_0()
    self.NODE_</xsl:text><xsl:value-of select="$id83"/><xsl:text> = GD</xsl:text><xsl:value-of select="$id83"/><xsl:text>GDNode.jnew(self).jinit_GD</xsl:text><xsl:value-of select="$id83"/><xsl:text>GDNode_0()
    self.NODE_</xsl:text><xsl:value-of select="$id84"/><xsl:text> = GD</xsl:text><xsl:value-of select="$id84"/><xsl:text>GDNode.jnew(self).jinit_GD</xsl:text><xsl:value-of select="$id84"/><xsl:text>GDNode_0()
    self.NODE_</xsl:text><xsl:value-of select="$id85"/><xsl:text> = GD</xsl:text><xsl:value-of select="$id85"/><xsl:text>GDNode.jnew(self).jinit_GD</xsl:text><xsl:value-of select="$id85"/><xsl:text>GDNode_0()
    self.NODE_</xsl:text><xsl:value-of select="$id86"/><xsl:text> = GD</xsl:text><xsl:value-of select="$id86"/><xsl:text>GDNode.jnew(self).jinit_GD</xsl:text><xsl:value-of select="$id86"/><xsl:text>GDNode_0()
    self.NODE_</xsl:text><xsl:value-of select="$id87"/><xsl:text> = GD</xsl:text><xsl:value-of select="$id87"/><xsl:text>GDNode.jnew(self).jinit_GD</xsl:text><xsl:value-of select="$id87"/><xsl:text>GDNode_0()
    self.NODE_</xsl:text><xsl:value-of select="$id88"/><xsl:text> = GD</xsl:text><xsl:value-of select="$id88"/><xsl:text>GDNode.jnew(self).jinit_GD</xsl:text><xsl:value-of select="$id88"/><xsl:text>GDNode_0()
    self.NODE_</xsl:text><xsl:value-of select="$id89"/><xsl:text> = GD</xsl:text><xsl:value-of select="$id89"/><xsl:text>GDNode.jnew(self).jinit_GD</xsl:text><xsl:value-of select="$id89"/><xsl:text>GDNode_0()
    self.NODE_</xsl:text><xsl:value-of select="$id90"/><xsl:text> = GD</xsl:text><xsl:value-of select="$id90"/><xsl:text>GDNode.jnew(self).jinit_GD</xsl:text><xsl:value-of select="$id90"/><xsl:text>GDNode_0()
    self.NODE_</xsl:text><xsl:value-of select="$id91"/><xsl:text> = GD</xsl:text><xsl:value-of select="$id91"/><xsl:text>GDNode.jnew(self).jinit_GD</xsl:text><xsl:value-of select="$id91"/><xsl:text>GDNode_0()
    self.NODE_</xsl:text><xsl:value-of select="$id92"/><xsl:text> = GD</xsl:text><xsl:value-of select="$id92"/><xsl:text>GDNode.jnew(self).jinit_GD</xsl:text><xsl:value-of select="$id92"/><xsl:text>GDNode_0()
    self.NODE_</xsl:text><xsl:value-of select="$id93"/><xsl:text> = GD</xsl:text><xsl:value-of select="$id93"/><xsl:text>GDNode.jnew(self).jinit_GD</xsl:text><xsl:value-of select="$id93"/><xsl:text>GDNode_0()
    self.NODE_</xsl:text><xsl:value-of select="$id94"/><xsl:text> = GD</xsl:text><xsl:value-of select="$id94"/><xsl:text>GDNode.jnew(self).jinit_GD</xsl:text><xsl:value-of select="$id94"/><xsl:text>GDNode_0()
    self.NODE_</xsl:text><xsl:value-of select="$id95"/><xsl:text> = GD</xsl:text><xsl:value-of select="$id95"/><xsl:text>GDNode.jnew(self).jinit_GD</xsl:text><xsl:value-of select="$id95"/><xsl:text>GDNode_0()
    self.NODE_</xsl:text><xsl:value-of select="$id96"/><xsl:text> = GD</xsl:text><xsl:value-of select="$id96"/><xsl:text>GDNode.jnew(self).jinit_GD</xsl:text><xsl:value-of select="$id96"/><xsl:text>GDNode_0()
    self.NODE_</xsl:text><xsl:value-of select="$id97"/><xsl:text> = GD</xsl:text><xsl:value-of select="$id97"/><xsl:text>GDNode.jnew(self).jinit_GD</xsl:text><xsl:value-of select="$id97"/><xsl:text>GDNode_0()
    self.NODE_</xsl:text><xsl:value-of select="$id98"/><xsl:text> = GD</xsl:text><xsl:value-of select="$id98"/><xsl:text>GDNode.jnew(self).jinit_GD</xsl:text><xsl:value-of select="$id98"/><xsl:text>GDNode_0()
    self.NODE_</xsl:text><xsl:value-of select="$id99"/><xsl:text> = GD</xsl:text><xsl:value-of select="$id99"/><xsl:text>GDNode.jnew(self).jinit_GD</xsl:text><xsl:value-of select="$id99"/><xsl:text>GDNode_0()
    self.NODE_</xsl:text><xsl:value-of select="$id100"/><xsl:text> = GD</xsl:text><xsl:value-of select="$id100"/><xsl:text>GDNode.jnew(self).jinit_GD</xsl:text><xsl:value-of select="$id100"/><xsl:text>GDNode_0()
    self.NODE_</xsl:text><xsl:value-of select="$id101"/><xsl:text> = GD</xsl:text><xsl:value-of select="$id101"/><xsl:text>GDNode.jnew(self).jinit_GD</xsl:text><xsl:value-of select="$id101"/><xsl:text>GDNode_0()
    self.NODE_</xsl:text><xsl:value-of select="$id102"/><xsl:text> = GD</xsl:text><xsl:value-of select="$id102"/><xsl:text>GDNode.jnew(self).jinit_GD</xsl:text><xsl:value-of select="$id102"/><xsl:text>GDNode_0()
    self.NODE_</xsl:text><xsl:value-of select="$id103"/><xsl:text> = GD</xsl:text><xsl:value-of select="$id103"/><xsl:text>GDNode.jnew(self).jinit_GD</xsl:text><xsl:value-of select="$id103"/><xsl:text>GDNode_0()
    self.NODE_</xsl:text><xsl:value-of select="$id104"/><xsl:text> = GD</xsl:text><xsl:value-of select="$id104"/><xsl:text>GDNode.jnew(self).jinit_GD</xsl:text><xsl:value-of select="$id104"/><xsl:text>GDNode_0()
    self.NODE_</xsl:text><xsl:value-of select="$id105"/><xsl:text> = GD</xsl:text><xsl:value-of select="$id105"/><xsl:text>GDNode.jnew(self).jinit_GD</xsl:text><xsl:value-of select="$id105"/><xsl:text>GDNode_0()
    self.NODE_</xsl:text><xsl:value-of select="$id106"/><xsl:text> = GD</xsl:text><xsl:value-of select="$id106"/><xsl:text>GDNode.jnew(self).jinit_GD</xsl:text><xsl:value-of select="$id106"/><xsl:text>GDNode_0()
    self.NODE_</xsl:text><xsl:value-of select="$id107"/><xsl:text> = GD</xsl:text><xsl:value-of select="$id107"/><xsl:text>GDNode.jnew(self).jinit_GD</xsl:text><xsl:value-of select="$id107"/><xsl:text>GDNode_0()
    self.NODE_</xsl:text><xsl:value-of select="$id108"/><xsl:text> = GD</xsl:text><xsl:value-of select="$id108"/><xsl:text>GDNode.jnew(self).jinit_GD</xsl:text><xsl:value-of select="$id108"/><xsl:text>GDNode_0()
    self.NODE_</xsl:text><xsl:value-of select="$id109"/><xsl:text> = GD</xsl:text><xsl:value-of select="$id109"/><xsl:text>GDNode.jnew(self).jinit_GD</xsl:text><xsl:value-of select="$id109"/><xsl:text>GDNode_0()
    self.NODE_</xsl:text><xsl:value-of select="$id110"/><xsl:text> = GD</xsl:text><xsl:value-of select="$id110"/><xsl:text>GDNode.jnew(self).jinit_GD</xsl:text><xsl:value-of select="$id110"/><xsl:text>GDNode_0()
    self.NODE_</xsl:text><xsl:value-of select="$id111"/><xsl:text> = GD</xsl:text><xsl:value-of select="$id111"/><xsl:text>GDNode.jnew(self).jinit_GD</xsl:text><xsl:value-of select="$id111"/><xsl:text>GDNode_0()
    self.NODE_</xsl:text><xsl:value-of select="$id112"/><xsl:text> = GD</xsl:text><xsl:value-of select="$id112"/><xsl:text>GDNode.jnew(self).jinit_GD</xsl:text><xsl:value-of select="$id112"/><xsl:text>GDNode_0()
    self.NODE_</xsl:text><xsl:value-of select="$id113"/><xsl:text> = GD</xsl:text><xsl:value-of select="$id113"/><xsl:text>GDNode.jnew(self).jinit_GD</xsl:text><xsl:value-of select="$id113"/><xsl:text>GDNode_0()
    self.NODE_</xsl:text><xsl:value-of select="$id114"/><xsl:text> = GD</xsl:text><xsl:value-of select="$id114"/><xsl:text>GDNode.jnew(self).jinit_GD</xsl:text><xsl:value-of select="$id114"/><xsl:text>GDNode_0()
    self.NODE_</xsl:text><xsl:value-of select="$id115"/><xsl:text> = GD</xsl:text><xsl:value-of select="$id115"/><xsl:text>GDNode.jnew(self).jinit_GD</xsl:text><xsl:value-of select="$id115"/><xsl:text>GDNode_0()
    self.NODE_</xsl:text><xsl:value-of select="$id116"/><xsl:text> = GD</xsl:text><xsl:value-of select="$id116"/><xsl:text>GDNode.jnew(self).jinit_GD</xsl:text><xsl:value-of select="$id116"/><xsl:text>GDNode_0()
    self.NODE_</xsl:text><xsl:value-of select="$id117"/><xsl:text> = GD</xsl:text><xsl:value-of select="$id117"/><xsl:text>GDNode.jnew(self).jinit_GD</xsl:text><xsl:value-of select="$id117"/><xsl:text>GDNode_0()
    self.NODE_</xsl:text><xsl:value-of select="$id118"/><xsl:text> = GD</xsl:text><xsl:value-of select="$id118"/><xsl:text>GDNode.jnew(self).jinit_GD</xsl:text><xsl:value-of select="$id118"/><xsl:text>GDNode_0()
    self.NODE_</xsl:text><xsl:value-of select="$id119"/><xsl:text> = GD</xsl:text><xsl:value-of select="$id119"/><xsl:text>GDNode.jnew(self).jinit_GD</xsl:text><xsl:value-of select="$id119"/><xsl:text>GDNode_0()
    self.NODE_</xsl:text><xsl:value-of select="$id120"/><xsl:text> = GD</xsl:text><xsl:value-of select="$id120"/><xsl:text>GDNode.jnew(self).jinit_GD</xsl:text><xsl:value-of select="$id120"/><xsl:text>GDNode_0()
    self.NODE_</xsl:text><xsl:value-of select="$id121"/><xsl:text> = GD</xsl:text><xsl:value-of select="$id121"/><xsl:text>GDNode.jnew(self).jinit_GD</xsl:text><xsl:value-of select="$id121"/><xsl:text>GDNode_0()
    self.NODE_</xsl:text><xsl:value-of select="$id122"/><xsl:text> = GD</xsl:text><xsl:value-of select="$id122"/><xsl:text>GDNode.jnew(self).jinit_GD</xsl:text><xsl:value-of select="$id122"/><xsl:text>GDNode_0()
    self.NODE_</xsl:text><xsl:value-of select="$id123"/><xsl:text> = GD</xsl:text><xsl:value-of select="$id123"/><xsl:text>GDNode.jnew(self).jinit_GD</xsl:text><xsl:value-of select="$id123"/><xsl:text>GDNode_0()
    self.NODE_</xsl:text><xsl:value-of select="$id124"/><xsl:text> = GD</xsl:text><xsl:value-of select="$id124"/><xsl:text>GDNode.jnew(self).jinit_GD</xsl:text><xsl:value-of select="$id124"/><xsl:text>GDNode_0()
    self.NODE_</xsl:text><xsl:value-of select="$id125"/><xsl:text> = GD</xsl:text><xsl:value-of select="$id125"/><xsl:text>GDNode.jnew(self).jinit_GD</xsl:text><xsl:value-of select="$id125"/><xsl:text>GDNode_0()
    self.NODE_</xsl:text><xsl:value-of select="$id126"/><xsl:text> = GD</xsl:text><xsl:value-of select="$id126"/><xsl:text>GDNode.jnew(self).jinit_GD</xsl:text><xsl:value-of select="$id126"/><xsl:text>GDNode_0()
    self.NODE_</xsl:text><xsl:value-of select="$id127"/><xsl:text> = GD</xsl:text><xsl:value-of select="$id127"/><xsl:text>GDNode.jnew(self).jinit_GD</xsl:text><xsl:value-of select="$id127"/><xsl:text>GDNode_0()
    self.NODE_</xsl:text><xsl:value-of select="$id128"/><xsl:text> = GD</xsl:text><xsl:value-of select="$id128"/><xsl:text>GDNode.jnew(self).jinit_GD</xsl:text><xsl:value-of select="$id128"/><xsl:text>GDNode_0()
    return self

func jinit_GD0Action1GDNodes_0():
    jclinit_GD0Action1GDNodes()
    super.jinit_JObject_0()
    self.jfields_GD0Action1GDNodes()
    return self

static func getInstance_0():
    jclinit_GD0Action1GDNodes()
    if J.jsame(GD0Action1GDNodes.instance, NullUtil.getInstance_0().NULL_OBJECT):
        GD0Action1GDNodes.instance = GD0Action1GDNodes.new().jinit_GD0Action1GDNodes_0()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return GD0Action1GDNodes.instance
</xsl:text>
<xsl:for-each select="$selected"><xsl:choose>
<xsl:when test="generate-id()=generate-id($actions[3]) or generate-id()=generate-id($actions[4]) or generate-id()=generate-id($actions[8]) or generate-id()=generate-id($actions[9]) or generate-id()=generate-id($actions[13]) or generate-id()=generate-id($actions[72]) or generate-id()=generate-id($actions[74]) or generate-id()=generate-id($actions[76]) or generate-id()=generate-id($actions[78]) or generate-id()=generate-id($actions[80])"><xsl:call-template name="actions2"/></xsl:when>
<xsl:when test="generate-id()=generate-id($actions[15])"><xsl:call-template name="actions51"/></xsl:when>
<xsl:when test="generate-id()=generate-id($actions[16])"><xsl:call-template name="actions52"/></xsl:when>
<xsl:when test="generate-id()=generate-id($actions[19])"><xsl:call-template name="actions53"/></xsl:when>
<xsl:when test="generate-id()=generate-id($actions[20])"><xsl:call-template name="actions54"/></xsl:when>
<xsl:when test="generate-id()=generate-id($actions[23]) or generate-id()=generate-id($actions[27])"><xsl:call-template name="actions7"/></xsl:when>
<xsl:when test="generate-id()=generate-id($actions[24])"><xsl:call-template name="actions8"/></xsl:when>
<xsl:when test="generate-id()=generate-id($actions[25])"><xsl:call-template name="actions55"/></xsl:when>
<xsl:when test="generate-id()=generate-id($actions[26])"><xsl:call-template name="actions56"/></xsl:when>
<xsl:when test="generate-id()=generate-id($actions[29])"><xsl:call-template name="actions57"/></xsl:when>
<xsl:when test="generate-id()=generate-id($actions[30])"><xsl:call-template name="actions58"/></xsl:when>
<xsl:when test="generate-id()=generate-id($actions[32])"><xsl:call-template name="actions59"/></xsl:when>
<xsl:when test="generate-id()=generate-id($actions[33]) or generate-id()=generate-id($actions[35]) or generate-id()=generate-id($actions[37])"><xsl:call-template name="actions60"/></xsl:when>
<xsl:when test="generate-id()=generate-id($actions[34])"><xsl:call-template name="actions61"/></xsl:when>
<xsl:when test="generate-id()=generate-id($actions[36])"><xsl:call-template name="actions62"/></xsl:when>
<xsl:when test="generate-id()=generate-id($actions[40])"><xsl:call-template name="actions63"/></xsl:when>
<xsl:when test="generate-id()=generate-id($actions[44])"><xsl:call-template name="actions15"/></xsl:when>
<xsl:when test="generate-id()=generate-id($actions[49])"><xsl:call-template name="actions64"/></xsl:when>
<xsl:when test="generate-id()=generate-id($actions[50])"><xsl:call-template name="actions65"/></xsl:when>
<xsl:when test="generate-id()=generate-id($actions[51])"><xsl:call-template name="actions66"/></xsl:when>
<xsl:when test="generate-id()=generate-id($actions[52])"><xsl:call-template name="actions67"/></xsl:when>
<xsl:when test="generate-id()=generate-id($actions[57])"><xsl:call-template name="actions68"/></xsl:when>
<xsl:when test="generate-id()=generate-id($actions[63])"><xsl:call-template name="actions69"/></xsl:when>
<xsl:when test="generate-id()=generate-id($actions[64])"><xsl:call-template name="actions70"/></xsl:when>
<xsl:when test="generate-id()=generate-id($actions[68])"><xsl:call-template name="actions71"/></xsl:when>
<xsl:when test="generate-id()=generate-id($actions[71])"><xsl:call-template name="actions72"/></xsl:when>
<xsl:when test="generate-id()=generate-id($actions[73])"><xsl:call-template name="actions73"/></xsl:when>
<xsl:when test="generate-id()=generate-id($actions[75])"><xsl:call-template name="actions74"/></xsl:when>
<xsl:when test="generate-id()=generate-id($actions[77])"><xsl:call-template name="actions75"/></xsl:when>
<xsl:when test="generate-id()=generate-id($actions[79])"><xsl:call-template name="actions76"/></xsl:when>
<xsl:when test="generate-id()=generate-id($actions[81])"><xsl:call-template name="actions77"/></xsl:when>
<xsl:when test="generate-id()=generate-id($actions[83])"><xsl:call-template name="actions31"/></xsl:when>
<xsl:when test="generate-id()=generate-id($actions[86]) or generate-id()=generate-id($actions[90])"><xsl:call-template name="actions78"/></xsl:when>
<xsl:when test="generate-id()=generate-id($actions[87])"><xsl:call-template name="actions33"/></xsl:when>
<xsl:when test="generate-id()=generate-id($actions[89])"><xsl:call-template name="actions79"/></xsl:when>
<xsl:when test="generate-id()=generate-id($actions[94])"><xsl:call-template name="actions80"/></xsl:when>
<xsl:when test="generate-id()=generate-id($actions[96])"><xsl:call-template name="actions81"/></xsl:when>
<xsl:when test="generate-id()=generate-id($actions[100])"><xsl:call-template name="actions82"/></xsl:when>
<xsl:when test="generate-id()=generate-id($actions[102])"><xsl:call-template name="actions83"/></xsl:when>
<xsl:when test="generate-id()=generate-id($actions[103])"><xsl:call-template name="actions84"/></xsl:when>
<xsl:when test="generate-id()=generate-id($actions[105])"><xsl:call-template name="actions85"/></xsl:when>
<xsl:when test="generate-id()=generate-id($actions[106])"><xsl:call-template name="actions86"/></xsl:when>
<xsl:when test="generate-id()=generate-id($actions[107])"><xsl:call-template name="actions87"/></xsl:when>
<xsl:when test="generate-id()=generate-id($actions[108])"><xsl:call-template name="actions88"/></xsl:when>
<xsl:when test="generate-id()=generate-id($actions[109])"><xsl:call-template name="actions89"/></xsl:when>
<xsl:when test="generate-id()=generate-id($actions[111])"><xsl:call-template name="actions90"/></xsl:when>
<xsl:when test="generate-id()=generate-id($actions[113])"><xsl:call-template name="actions91"/></xsl:when>
<xsl:when test="generate-id()=generate-id($actions[115])"><xsl:call-template name="actions92"/></xsl:when>
<xsl:when test="generate-id()=generate-id($actions[116])"><xsl:call-template name="actions93"/></xsl:when>
<xsl:when test="generate-id()=generate-id($actions[118])"><xsl:call-template name="actions94"/></xsl:when>
<xsl:when test="generate-id()=generate-id($actions[120])"><xsl:call-template name="actions95"/></xsl:when>
<xsl:when test="generate-id()=generate-id($actions[121])"><xsl:call-template name="actions96"/></xsl:when>
<xsl:when test="generate-id()=generate-id($actions[122])"><xsl:call-template name="actions97"/></xsl:when>
<xsl:when test="generate-id()=generate-id($actions[123])"><xsl:call-template name="actions98"/></xsl:when>
<xsl:when test="generate-id()=generate-id($actions[124])"><xsl:call-template name="actions99"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported event graph</xsl:message></xsl:otherwise></xsl:choose></xsl:for-each>
<xsl:text></xsl:text>
</xsl:template>

<xsl:template name="layout1part0">
<xsl:variable name="signature">
  <xsl:for-each select="$actions">
    <xsl:value-of select="type/value | type[not(value)]"/><xsl:text>:</xsl:text>
    <xsl:value-of select="floor(((number(substring(generate-id(),2)) - 65536) mod 10) div 5)"/><xsl:text>;</xsl:text>
  </xsl:for-each>
</xsl:variable>
<xsl:if test="string($signature) != 'ModVarGlobal:1;SetX:0;SetX:0;SetX:0;SetX:1;Scene:1;Scene:0;'">
  <xsl:message terminate="yes">The event structure changed. Update the native event templates before generating this layout.</xsl:message>
</xsl:if>
<xsl:text># package org.allbinary.game.canvas.node.action
# Generated Code Do Not Modify
# package org.allbinary.game.canvas.node.action
class_name GD1Action0GDNodes
extends JObject

const jinterfaces_GD1Action0GDNodes = " "
const jclassname_GD1Action0GDNodes = "org.allbinary.game.canvas.node.action.GD1Action0GDNodes"
var nullUtil_pGD1Action0GDNodes = null
var arrayUtil_pGD1Action0GDNodes = null
var pointFactory_pGD1Action0GDNodes = null
var stringUtil_pGD1Action0GDNodes = null
var EMPTY_STRING_pGD1Action0GDNodes = null
var basicColorUtil_pGD1Action0GDNodes = null
var virtualKeyboardEventHandler_pGD1Action0GDNodes = null
var smallBasicColorCacheFactory_pGD1Action0GDNodes = null
var gameTickTimeDelayHelper_pGD1Action0GDNodes = null
var gameTickDisplayInfoSingleton_pGD1Action0GDNodes = null
var smallIntegerSingletonFactory_pGD1Action0GDNodes = null
var gameGlobalsFactory_pGD1Action0GDNodes = null
var gdStrings_pGD1Action0GDNodes = null
var gdBehaviorUtil_pGD1Action0GDNodes = null
var gdUtil_pGD1Action0GDNodes = null
var gameGlobals_pGD1Action0GDNodes = null
var gdExtensionGDNodes_pGD1Action0GDNodes = null
var globalResources_pGD1Action0GDNodes = null
var gdGlobalsObjectsFactory_pGD1Action0GDNodes = null
var globals_pGD1Action0GDNodes = null
var gdObjectsFactory_pGD1Action0GDNodes = null
var imageResources_pGD1Action0GDNodes = null
var resources_pGD1Action0GDNodes = null
var abeClientInformation_pGD1Action0GDNodes = null
var scale_pGD1Action0GDNodes = 0.0
var halfScale_pGD1Action0GDNodes = 0.0
var scaleTouchButtons_pGD1Action0GDNodes = 0.0
var NODE_</xsl:text><xsl:value-of select="$id1"/><xsl:text> = null
var NODE_</xsl:text><xsl:value-of select="$id61"/><xsl:text> = null
var NODE_</xsl:text><xsl:value-of select="$id62"/><xsl:text> = null
var NODE_</xsl:text><xsl:value-of select="$id4"/><xsl:text> = null
static var instance = null
static func jget_instance():
    jclinit_GD1Action0GDNodes()
    return instance
static func jset_instance(value):
    jclinit_GD1Action0GDNodes()
    instance = value
    return value

static var jclinitstate_GD1Action0GDNodes = false
static func jclinit_GD1Action0GDNodes():
    if jclinitstate_GD1Action0GDNodes:
        return
    jclinitstate_GD1Action0GDNodes = true
    instance = NullUtil.getInstance_0().NULL_OBJECT

func jfields_GD1Action0GDNodes():
    self.nullUtil_pGD1Action0GDNodes = NullUtil.getInstance_0()
    self.arrayUtil_pGD1Action0GDNodes = ArrayUtil.getInstance_0()
    self.pointFactory_pGD1Action0GDNodes = PointFactory.getInstance_0()
    self.stringUtil_pGD1Action0GDNodes = StringUtil.getInstance_0()
    self.EMPTY_STRING_pGD1Action0GDNodes = self.stringUtil_pGD1Action0GDNodes.EMPTY_STRING
    self.basicColorUtil_pGD1Action0GDNodes = BasicColorUtil.getInstance_0()
    self.virtualKeyboardEventHandler_pGD1Action0GDNodes = VirtualKeyboardEventHandler.getInstance_0()
    self.smallBasicColorCacheFactory_pGD1Action0GDNodes = SmallBasicColorCacheFactory.getInstance_0()
    self.gameTickTimeDelayHelper_pGD1Action0GDNodes = GameTickTimeDelayHelperFactory.getInstance_0()
    self.gameTickDisplayInfoSingleton_pGD1Action0GDNodes = GameTickDisplayInfoSingleton.getInstance_0()
    self.smallIntegerSingletonFactory_pGD1Action0GDNodes = SmallIntegerSingletonFactory.getInstance_0()
    self.gameGlobalsFactory_pGD1Action0GDNodes = GameGlobalsFactory.getInstance_0()
    self.gdStrings_pGD1Action0GDNodes = GDStrings.getInstance_0()
    self.gdBehaviorUtil_pGD1Action0GDNodes = GDBehaviorUtil.getInstance_0()
    self.gdUtil_pGD1Action0GDNodes = GDUtil.getInstance_0()
    self.gameGlobals_pGD1Action0GDNodes = GDGameGlobals.getInstance_0()
    self.gdExtensionGDNodes_pGD1Action0GDNodes = GDExtensionGDNodes.getInstance_0()
    self.globalResources_pGD1Action0GDNodes = GDGlobalsGDResources.getInstance_0()
    self.gdGlobalsObjectsFactory_pGD1Action0GDNodes = GDGlobalsGDObjectsFactory.getInstance_0()
    self.globals_pGD1Action0GDNodes = GD1SpecialAnimationGlobals.getInstance_0()
    self.gdObjectsFactory_pGD1Action0GDNodes = GD1GDObjectsFactory.getInstance_0()
    self.imageResources_pGD1Action0GDNodes = GD1SpecialAnimationImageResources.getInstance_0()
    self.resources_pGD1Action0GDNodes = GD1SpecialAnimationGDResources.getInstance_0()
    self.abeClientInformation_pGD1Action0GDNodes = GDGameSoftwareInfo.jget_TEMP_HACK_CLIENT_INFORMATION()
    self.scale_pGD1Action0GDNodes = GD1LayoutUtil.getInstance_0().scale
    self.halfScale_pGD1Action0GDNodes = J.jtofloat((self.scale_pGD1Action0GDNodes) / 2.0)
    self.scaleTouchButtons_pGD1Action0GDNodes = GDConfig.getInstance_0().getGameScale_3(1.0, 1.0, 1.0)
    self.NODE_</xsl:text><xsl:value-of select="$id1"/><xsl:text> = GD</xsl:text><xsl:value-of select="$id1"/><xsl:text>GDNode.jnew(self).jinit_GD</xsl:text><xsl:value-of select="$id1"/><xsl:text>GDNode_0()
    self.NODE_</xsl:text><xsl:value-of select="$id61"/><xsl:text> = GD</xsl:text><xsl:value-of select="$id61"/><xsl:text>GDNode.jnew(self).jinit_GD</xsl:text><xsl:value-of select="$id61"/><xsl:text>GDNode_0()
    self.NODE_</xsl:text><xsl:value-of select="$id62"/><xsl:text> = GD</xsl:text><xsl:value-of select="$id62"/><xsl:text>GDNode.jnew(self).jinit_GD</xsl:text><xsl:value-of select="$id62"/><xsl:text>GDNode_0()
    self.NODE_</xsl:text><xsl:value-of select="$id4"/><xsl:text> = GD</xsl:text><xsl:value-of select="$id4"/><xsl:text>GDNode.jnew(self).jinit_GD</xsl:text><xsl:value-of select="$id4"/><xsl:text>GDNode_0()
    return self

func jinit_GD1Action0GDNodes_0():
    jclinit_GD1Action0GDNodes()
    super.jinit_JObject_0()
    self.jfields_GD1Action0GDNodes()
    return self

static func getInstance_0():
    jclinit_GD1Action0GDNodes()
    if J.jsame(GD1Action0GDNodes.instance, NullUtil.getInstance_0().NULL_OBJECT):
        GD1Action0GDNodes.instance = GD1Action0GDNodes.new().jinit_GD1Action0GDNodes_0()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return GD1Action0GDNodes.instance
</xsl:text>
<xsl:for-each select="$selected"><xsl:choose>
<xsl:when test="generate-id()=generate-id($actions[2]) or generate-id()=generate-id($actions[3]) or generate-id()=generate-id($actions[4])"><xsl:call-template name="actions100"/></xsl:when>
<xsl:when test="generate-id()=generate-id($actions[7])"><xsl:call-template name="actions101"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported event graph</xsl:message></xsl:otherwise></xsl:choose></xsl:for-each>
<xsl:text></xsl:text>
</xsl:template>

<xsl:template name="layout1part1">
<xsl:variable name="signature">
  <xsl:for-each select="$actions">
    <xsl:value-of select="type/value | type[not(value)]"/><xsl:text>:</xsl:text>
    <xsl:value-of select="floor(((number(substring(generate-id(),2)) - 65536) mod 10) div 5)"/><xsl:text>;</xsl:text>
  </xsl:for-each>
</xsl:variable>
<xsl:if test="string($signature) != 'ModVarGlobal:1;SetX:0;SetX:0;SetX:0;SetX:1;Scene:1;Scene:0;'">
  <xsl:message terminate="yes">The event structure changed. Update the native event templates before generating this layout.</xsl:message>
</xsl:if>
<xsl:text># package org.allbinary.game.canvas.node.action
# Generated Code Do Not Modify
# package org.allbinary.game.canvas.node.action
class_name GD1Action1GDNodes
extends JObject

const jinterfaces_GD1Action1GDNodes = " "
const jclassname_GD1Action1GDNodes = "org.allbinary.game.canvas.node.action.GD1Action1GDNodes"
var nullUtil_pGD1Action1GDNodes = null
var arrayUtil_pGD1Action1GDNodes = null
var pointFactory_pGD1Action1GDNodes = null
var stringUtil_pGD1Action1GDNodes = null
var EMPTY_STRING_pGD1Action1GDNodes = null
var basicColorUtil_pGD1Action1GDNodes = null
var virtualKeyboardEventHandler_pGD1Action1GDNodes = null
var smallBasicColorCacheFactory_pGD1Action1GDNodes = null
var gameTickTimeDelayHelper_pGD1Action1GDNodes = null
var gameTickDisplayInfoSingleton_pGD1Action1GDNodes = null
var smallIntegerSingletonFactory_pGD1Action1GDNodes = null
var gameGlobalsFactory_pGD1Action1GDNodes = null
var gdStrings_pGD1Action1GDNodes = null
var gdBehaviorUtil_pGD1Action1GDNodes = null
var gdUtil_pGD1Action1GDNodes = null
var gameGlobals_pGD1Action1GDNodes = null
var gdExtensionGDNodes_pGD1Action1GDNodes = null
var globalResources_pGD1Action1GDNodes = null
var gdGlobalsObjectsFactory_pGD1Action1GDNodes = null
var globals_pGD1Action1GDNodes = null
var gdObjectsFactory_pGD1Action1GDNodes = null
var imageResources_pGD1Action1GDNodes = null
var resources_pGD1Action1GDNodes = null
var abeClientInformation_pGD1Action1GDNodes = null
var scale_pGD1Action1GDNodes = 0.0
var halfScale_pGD1Action1GDNodes = 0.0
var scaleTouchButtons_pGD1Action1GDNodes = 0.0
var NODE_</xsl:text><xsl:value-of select="$id0"/><xsl:text> = null
var NODE_</xsl:text><xsl:value-of select="$id2"/><xsl:text> = null
var NODE_</xsl:text><xsl:value-of select="$id3"/><xsl:text> = null
static var instance = null
static func jget_instance():
    jclinit_GD1Action1GDNodes()
    return instance
static func jset_instance(value):
    jclinit_GD1Action1GDNodes()
    instance = value
    return value

static var jclinitstate_GD1Action1GDNodes = false
static func jclinit_GD1Action1GDNodes():
    if jclinitstate_GD1Action1GDNodes:
        return
    jclinitstate_GD1Action1GDNodes = true
    instance = NullUtil.getInstance_0().NULL_OBJECT

func jfields_GD1Action1GDNodes():
    self.nullUtil_pGD1Action1GDNodes = NullUtil.getInstance_0()
    self.arrayUtil_pGD1Action1GDNodes = ArrayUtil.getInstance_0()
    self.pointFactory_pGD1Action1GDNodes = PointFactory.getInstance_0()
    self.stringUtil_pGD1Action1GDNodes = StringUtil.getInstance_0()
    self.EMPTY_STRING_pGD1Action1GDNodes = self.stringUtil_pGD1Action1GDNodes.EMPTY_STRING
    self.basicColorUtil_pGD1Action1GDNodes = BasicColorUtil.getInstance_0()
    self.virtualKeyboardEventHandler_pGD1Action1GDNodes = VirtualKeyboardEventHandler.getInstance_0()
    self.smallBasicColorCacheFactory_pGD1Action1GDNodes = SmallBasicColorCacheFactory.getInstance_0()
    self.gameTickTimeDelayHelper_pGD1Action1GDNodes = GameTickTimeDelayHelperFactory.getInstance_0()
    self.gameTickDisplayInfoSingleton_pGD1Action1GDNodes = GameTickDisplayInfoSingleton.getInstance_0()
    self.smallIntegerSingletonFactory_pGD1Action1GDNodes = SmallIntegerSingletonFactory.getInstance_0()
    self.gameGlobalsFactory_pGD1Action1GDNodes = GameGlobalsFactory.getInstance_0()
    self.gdStrings_pGD1Action1GDNodes = GDStrings.getInstance_0()
    self.gdBehaviorUtil_pGD1Action1GDNodes = GDBehaviorUtil.getInstance_0()
    self.gdUtil_pGD1Action1GDNodes = GDUtil.getInstance_0()
    self.gameGlobals_pGD1Action1GDNodes = GDGameGlobals.getInstance_0()
    self.gdExtensionGDNodes_pGD1Action1GDNodes = GDExtensionGDNodes.getInstance_0()
    self.globalResources_pGD1Action1GDNodes = GDGlobalsGDResources.getInstance_0()
    self.gdGlobalsObjectsFactory_pGD1Action1GDNodes = GDGlobalsGDObjectsFactory.getInstance_0()
    self.globals_pGD1Action1GDNodes = GD1SpecialAnimationGlobals.getInstance_0()
    self.gdObjectsFactory_pGD1Action1GDNodes = GD1GDObjectsFactory.getInstance_0()
    self.imageResources_pGD1Action1GDNodes = GD1SpecialAnimationImageResources.getInstance_0()
    self.resources_pGD1Action1GDNodes = GD1SpecialAnimationGDResources.getInstance_0()
    self.abeClientInformation_pGD1Action1GDNodes = GDGameSoftwareInfo.jget_TEMP_HACK_CLIENT_INFORMATION()
    self.scale_pGD1Action1GDNodes = GD1LayoutUtil.getInstance_0().scale
    self.halfScale_pGD1Action1GDNodes = J.jtofloat((self.scale_pGD1Action1GDNodes) / 2.0)
    self.scaleTouchButtons_pGD1Action1GDNodes = GDConfig.getInstance_0().getGameScale_3(1.0, 1.0, 1.0)
    self.NODE_</xsl:text><xsl:value-of select="$id0"/><xsl:text> = GD</xsl:text><xsl:value-of select="$id0"/><xsl:text>GDNode.jnew(self).jinit_GD</xsl:text><xsl:value-of select="$id0"/><xsl:text>GDNode_0()
    self.NODE_</xsl:text><xsl:value-of select="$id2"/><xsl:text> = GD</xsl:text><xsl:value-of select="$id2"/><xsl:text>GDNode.jnew(self).jinit_GD</xsl:text><xsl:value-of select="$id2"/><xsl:text>GDNode_0()
    self.NODE_</xsl:text><xsl:value-of select="$id3"/><xsl:text> = GD</xsl:text><xsl:value-of select="$id3"/><xsl:text>GDNode.jnew(self).jinit_GD</xsl:text><xsl:value-of select="$id3"/><xsl:text>GDNode_0()
    return self

func jinit_GD1Action1GDNodes_0():
    jclinit_GD1Action1GDNodes()
    super.jinit_JObject_0()
    self.jfields_GD1Action1GDNodes()
    return self

static func getInstance_0():
    jclinit_GD1Action1GDNodes()
    if J.jsame(GD1Action1GDNodes.instance, NullUtil.getInstance_0().NULL_OBJECT):
        GD1Action1GDNodes.instance = GD1Action1GDNodes.new().jinit_GD1Action1GDNodes_0()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return GD1Action1GDNodes.instance
</xsl:text>
<xsl:for-each select="$selected"><xsl:choose>
<xsl:when test="generate-id()=generate-id($actions[1])"><xsl:call-template name="actions102"/></xsl:when>
<xsl:when test="generate-id()=generate-id($actions[5])"><xsl:call-template name="actions100"/></xsl:when>
<xsl:when test="generate-id()=generate-id($actions[6])"><xsl:call-template name="actions103"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported event graph</xsl:message></xsl:otherwise></xsl:choose></xsl:for-each>
<xsl:text></xsl:text>
</xsl:template>

<xsl:template name="actions0">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:variable name="arg0" select="translate(normalize-space(parameters[2]),'&quot;','')"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>class GD@NODE_ID@GDNode extends GDNode:
    const jinterfaces_GD@NODE_ID@GDNode = " "
    const jclassname_GD@NODE_ID@GDNode = "org.allbinary.game.canvas.node.action.GD@NODE_ID@GDNode"
    var jouter = null
    static func jnew(o):
        var r = GD@NODE_ID@GDNode.new()
        r.jouter = o
        return r
    var nullUtil_pGD@NODE_ID@GDNode = null
    var arrayUtil_pGD@NODE_ID@GDNode = null
    var stringUtil_pGD@NODE_ID@GDNode = null
    var tsUtil_pGD@NODE_ID@GDNode = null
    var basicColorUtil_pGD@NODE_ID@GDNode = null
    var virtualKeyboardEventHandler_pGD@NODE_ID@GDNode = null
    var smallBasicColorCacheFactory_pGD@NODE_ID@GDNode = null
    var gameTickTimeDelayHelper_pGD@NODE_ID@GDNode = null
    var gameGlobalsFactory_pGD@NODE_ID@GDNode = null
    var gdStrings_pGD@NODE_ID@GDNode = null
    var gdBehaviorUtil_pGD@NODE_ID@GDNode = null
    var abeClientInformation_pGD@NODE_ID@GDNode = null
    var gdUtil_pGD@NODE_ID@GDNode = null
    var gameGlobals_pGD@NODE_ID@GDNode = null
    var gdExtensionGDNodes_pGD@NODE_ID@GDNode = null
    var globalResources_pGD@NODE_ID@GDNode = null
    var gdGlobalsObjectsFactory_pGD@NODE_ID@GDNode = null
    var globals_pGD@NODE_ID@GDNode = null
    var gdObjectsFactory_pGD@NODE_ID@GDNode = null
    var imageResources_pGD@NODE_ID@GDNode = null
    var resources_pGD@NODE_ID@GDNode = null
    var scale_pGD@NODE_ID@GDNode = 0.0
    var ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode = "B: Action nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ type=ResetTimer parameters=,</xsl:text><xsl:value-of select="$arg0"/><xsl:text>,"
    
    func jfields_GD@NODE_ID@GDNode():
        self.nullUtil_pGD@NODE_ID@GDNode = NullUtil.getInstance_0()
        self.arrayUtil_pGD@NODE_ID@GDNode = ArrayUtil.getInstance_0()
        self.stringUtil_pGD@NODE_ID@GDNode = StringUtil.getInstance_0()
        self.tsUtil_pGD@NODE_ID@GDNode = TsUtil.getInstance_0()
        self.basicColorUtil_pGD@NODE_ID@GDNode = BasicColorUtil.getInstance_0()
        self.virtualKeyboardEventHandler_pGD@NODE_ID@GDNode = VirtualKeyboardEventHandler.getInstance_0()
        self.smallBasicColorCacheFactory_pGD@NODE_ID@GDNode = SmallBasicColorCacheFactory.getInstance_0()
        self.gameTickTimeDelayHelper_pGD@NODE_ID@GDNode = GameTickTimeDelayHelperFactory.getInstance_0()
        self.gameGlobalsFactory_pGD@NODE_ID@GDNode = GameGlobalsFactory.getInstance_0()
        self.gdStrings_pGD@NODE_ID@GDNode = GDStrings.getInstance_0()
        self.gdBehaviorUtil_pGD@NODE_ID@GDNode = GDBehaviorUtil.getInstance_0()
        self.abeClientInformation_pGD@NODE_ID@GDNode = GDGameSoftwareInfo.jget_TEMP_HACK_CLIENT_INFORMATION()
        self.gdUtil_pGD@NODE_ID@GDNode = GDUtil.getInstance_0()
        self.gameGlobals_pGD@NODE_ID@GDNode = GDGameGlobals.getInstance_0()
        self.gdExtensionGDNodes_pGD@NODE_ID@GDNode = GDExtensionGDNodes.getInstance_0()
        self.globalResources_pGD@NODE_ID@GDNode = GDGlobalsGDResources.getInstance_0()
        self.gdGlobalsObjectsFactory_pGD@NODE_ID@GDNode = GDGlobalsGDObjectsFactory.getInstance_0()
        self.globals_pGD@NODE_ID@GDNode = GD0SpecialAnimationGlobals.getInstance_0()
        self.gdObjectsFactory_pGD@NODE_ID@GDNode = GD0GDObjectsFactory.getInstance_0()
        self.imageResources_pGD@NODE_ID@GDNode = GD0SpecialAnimationImageResources.getInstance_0()
        self.resources_pGD@NODE_ID@GDNode = GD0SpecialAnimationGDResources.getInstance_0()
        self.scale_pGD@NODE_ID@GDNode = GD0LayoutUtil.getInstance_0().scale
        return self
    
    func jinit_GD@NODE_ID@GDNode_0():
        super.jinit_GDNode_1(@NODE_ID@)
        self.jfields_GD@NODE_ID@GDNode()
        if JThrowable.any_pending and JThrowable.pending != null: return self
        return self
    
    func process_0():
        super.processStats_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        self.globals_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text>TimeDelayHelper.setStartTime_1(self.gdUtil_pGD@NODE_ID@GDNode.globalsGameTickTimeDelayHelper.lastStartTime)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    
    func processIndex_1(index):
        return process_0()
    
    func processMotion_2(motionGestureEvent, lastMotionGestureInput):
        super.processMotionStats_1(motionGestureEvent)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return process_0()
    
    func processGD_1(gameLayerArray):
        super.processGDStats_1(gameLayerArray)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        while true:
            var jreturnN149858 = process_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            return jreturnN149858
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            self.logUtil.put_4((J.jstrs(self.commonStrings.EXCEPTION_LABEL) + J.jstrs(self.ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode)), self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    
    func processGDGameLayer_3(gameLayer, x, y):
        var gdObject = gameLayer.gdObject
        processGDObject_3(gdObject, x, y)
        if JThrowable.any_pending and JThrowable.pending != null: return
    
    func processGDObject_3(gdObject, x, y):
        JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
        return
</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="actions1">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:variable name="arg0" select="translate(normalize-space(parameters[2]),'&quot;','')"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>class GD@NODE_ID@GDNode extends GDNode:
    const jinterfaces_GD@NODE_ID@GDNode = " "
    const jclassname_GD@NODE_ID@GDNode = "org.allbinary.game.canvas.node.action.GD@NODE_ID@GDNode"
    var jouter = null
    static func jnew(o):
        var r = GD@NODE_ID@GDNode.new()
        r.jouter = o
        return r
    var nullUtil_pGD@NODE_ID@GDNode = null
    var arrayUtil_pGD@NODE_ID@GDNode = null
    var stringUtil_pGD@NODE_ID@GDNode = null
    var tsUtil_pGD@NODE_ID@GDNode = null
    var basicColorUtil_pGD@NODE_ID@GDNode = null
    var virtualKeyboardEventHandler_pGD@NODE_ID@GDNode = null
    var smallBasicColorCacheFactory_pGD@NODE_ID@GDNode = null
    var gameTickTimeDelayHelper_pGD@NODE_ID@GDNode = null
    var gameGlobalsFactory_pGD@NODE_ID@GDNode = null
    var gdStrings_pGD@NODE_ID@GDNode = null
    var gdBehaviorUtil_pGD@NODE_ID@GDNode = null
    var abeClientInformation_pGD@NODE_ID@GDNode = null
    var gdUtil_pGD@NODE_ID@GDNode = null
    var gameGlobals_pGD@NODE_ID@GDNode = null
    var gdExtensionGDNodes_pGD@NODE_ID@GDNode = null
    var globalResources_pGD@NODE_ID@GDNode = null
    var gdGlobalsObjectsFactory_pGD@NODE_ID@GDNode = null
    var globals_pGD@NODE_ID@GDNode = null
    var gdObjectsFactory_pGD@NODE_ID@GDNode = null
    var imageResources_pGD@NODE_ID@GDNode = null
    var resources_pGD@NODE_ID@GDNode = null
    var scale_pGD@NODE_ID@GDNode = 0.0
    var ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode = "B: Action nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ type=ResetTimer parameters=,</xsl:text><xsl:value-of select="$arg0"/><xsl:text>,"
    
    func jfields_GD@NODE_ID@GDNode():
        self.nullUtil_pGD@NODE_ID@GDNode = NullUtil.getInstance_0()
        self.arrayUtil_pGD@NODE_ID@GDNode = ArrayUtil.getInstance_0()
        self.stringUtil_pGD@NODE_ID@GDNode = StringUtil.getInstance_0()
        self.tsUtil_pGD@NODE_ID@GDNode = TsUtil.getInstance_0()
        self.basicColorUtil_pGD@NODE_ID@GDNode = BasicColorUtil.getInstance_0()
        self.virtualKeyboardEventHandler_pGD@NODE_ID@GDNode = VirtualKeyboardEventHandler.getInstance_0()
        self.smallBasicColorCacheFactory_pGD@NODE_ID@GDNode = SmallBasicColorCacheFactory.getInstance_0()
        self.gameTickTimeDelayHelper_pGD@NODE_ID@GDNode = GameTickTimeDelayHelperFactory.getInstance_0()
        self.gameGlobalsFactory_pGD@NODE_ID@GDNode = GameGlobalsFactory.getInstance_0()
        self.gdStrings_pGD@NODE_ID@GDNode = GDStrings.getInstance_0()
        self.gdBehaviorUtil_pGD@NODE_ID@GDNode = GDBehaviorUtil.getInstance_0()
        self.abeClientInformation_pGD@NODE_ID@GDNode = GDGameSoftwareInfo.jget_TEMP_HACK_CLIENT_INFORMATION()
        self.gdUtil_pGD@NODE_ID@GDNode = GDUtil.getInstance_0()
        self.gameGlobals_pGD@NODE_ID@GDNode = GDGameGlobals.getInstance_0()
        self.gdExtensionGDNodes_pGD@NODE_ID@GDNode = GDExtensionGDNodes.getInstance_0()
        self.globalResources_pGD@NODE_ID@GDNode = GDGlobalsGDResources.getInstance_0()
        self.gdGlobalsObjectsFactory_pGD@NODE_ID@GDNode = GDGlobalsGDObjectsFactory.getInstance_0()
        self.globals_pGD@NODE_ID@GDNode = GD0SpecialAnimationGlobals.getInstance_0()
        self.gdObjectsFactory_pGD@NODE_ID@GDNode = GD0GDObjectsFactory.getInstance_0()
        self.imageResources_pGD@NODE_ID@GDNode = GD0SpecialAnimationImageResources.getInstance_0()
        self.resources_pGD@NODE_ID@GDNode = GD0SpecialAnimationGDResources.getInstance_0()
        self.scale_pGD@NODE_ID@GDNode = GD0LayoutUtil.getInstance_0().scale
        return self
    
    func jinit_GD@NODE_ID@GDNode_0():
        super.jinit_GDNode_1(@NODE_ID@)
        self.jfields_GD@NODE_ID@GDNode()
        if JThrowable.any_pending and JThrowable.pending != null: return self
        return self
    
    func process_0():
        super.processStats_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        self.globals_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text>TimeDelayHelper.setStartTime_1(self.gdUtil_pGD@NODE_ID@GDNode.globalsGameTickTimeDelayHelper.lastStartTime)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    
    func processIndex_1(index):
        return process_0()
    
    func processMotion_2(motionGestureEvent, lastMotionGestureInput):
        super.processMotionStats_1(motionGestureEvent)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return process_0()
    
    func processGD_1(gameLayerArray):
        super.processGDStats_1(gameLayerArray)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        while true:
            var jreturnN152084 = process_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            return jreturnN152084
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            self.logUtil.put_4((J.jstrs(self.commonStrings.EXCEPTION_LABEL) + J.jstrs(self.ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode)), self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    
    func processGDGameLayer_3(gameLayer, x, y):
        var gdObject = gameLayer.gdObject
        processGDObject_3(gdObject, x, y)
        if JThrowable.any_pending and JThrowable.pending != null: return
    
    func processGDObject_3(gdObject, x, y):
        JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
        return
</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="actions2">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:variable name="amount" select="normalize-space(parameters[3])"/><xsl:if test="string-length($amount)=0 or translate($amount,'0123456789','')!=''"><xsl:message terminate="yes">Expected an integer assignment</xsl:message></xsl:if><xsl:variable name="arg0" select="translate(normalize-space(parameters[1]),'&quot;','')"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>class GD@NODE_ID@GDNode extends GDNode:
    const jinterfaces_GD@NODE_ID@GDNode = " "
    const jclassname_GD@NODE_ID@GDNode = "org.allbinary.game.canvas.node.action.GD@NODE_ID@GDNode"
    var jouter = null
    static func jnew(o):
        var r = GD@NODE_ID@GDNode.new()
        r.jouter = o
        return r
    var nullUtil_pGD@NODE_ID@GDNode = null
    var arrayUtil_pGD@NODE_ID@GDNode = null
    var stringUtil_pGD@NODE_ID@GDNode = null
    var tsUtil_pGD@NODE_ID@GDNode = null
    var basicColorUtil_pGD@NODE_ID@GDNode = null
    var virtualKeyboardEventHandler_pGD@NODE_ID@GDNode = null
    var smallBasicColorCacheFactory_pGD@NODE_ID@GDNode = null
    var gameTickTimeDelayHelper_pGD@NODE_ID@GDNode = null
    var gameGlobalsFactory_pGD@NODE_ID@GDNode = null
    var gdStrings_pGD@NODE_ID@GDNode = null
    var gdBehaviorUtil_pGD@NODE_ID@GDNode = null
    var abeClientInformation_pGD@NODE_ID@GDNode = null
    var gdUtil_pGD@NODE_ID@GDNode = null
    var gameGlobals_pGD@NODE_ID@GDNode = null
    var gdExtensionGDNodes_pGD@NODE_ID@GDNode = null
    var globalResources_pGD@NODE_ID@GDNode = null
    var gdGlobalsObjectsFactory_pGD@NODE_ID@GDNode = null
    var globals_pGD@NODE_ID@GDNode = null
    var gdObjectsFactory_pGD@NODE_ID@GDNode = null
    var imageResources_pGD@NODE_ID@GDNode = null
    var resources_pGD@NODE_ID@GDNode = null
    var scale_pGD@NODE_ID@GDNode = 0.0
    var ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode = "B: Action nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ type=ModVarScene parameters=</xsl:text><xsl:value-of select="$arg0"/><xsl:text>,=,</xsl:text><xsl:value-of select="$amount"/><xsl:text>,"
    
    func jfields_GD@NODE_ID@GDNode():
        self.nullUtil_pGD@NODE_ID@GDNode = NullUtil.getInstance_0()
        self.arrayUtil_pGD@NODE_ID@GDNode = ArrayUtil.getInstance_0()
        self.stringUtil_pGD@NODE_ID@GDNode = StringUtil.getInstance_0()
        self.tsUtil_pGD@NODE_ID@GDNode = TsUtil.getInstance_0()
        self.basicColorUtil_pGD@NODE_ID@GDNode = BasicColorUtil.getInstance_0()
        self.virtualKeyboardEventHandler_pGD@NODE_ID@GDNode = VirtualKeyboardEventHandler.getInstance_0()
        self.smallBasicColorCacheFactory_pGD@NODE_ID@GDNode = SmallBasicColorCacheFactory.getInstance_0()
        self.gameTickTimeDelayHelper_pGD@NODE_ID@GDNode = GameTickTimeDelayHelperFactory.getInstance_0()
        self.gameGlobalsFactory_pGD@NODE_ID@GDNode = GameGlobalsFactory.getInstance_0()
        self.gdStrings_pGD@NODE_ID@GDNode = GDStrings.getInstance_0()
        self.gdBehaviorUtil_pGD@NODE_ID@GDNode = GDBehaviorUtil.getInstance_0()
        self.abeClientInformation_pGD@NODE_ID@GDNode = GDGameSoftwareInfo.jget_TEMP_HACK_CLIENT_INFORMATION()
        self.gdUtil_pGD@NODE_ID@GDNode = GDUtil.getInstance_0()
        self.gameGlobals_pGD@NODE_ID@GDNode = GDGameGlobals.getInstance_0()
        self.gdExtensionGDNodes_pGD@NODE_ID@GDNode = GDExtensionGDNodes.getInstance_0()
        self.globalResources_pGD@NODE_ID@GDNode = GDGlobalsGDResources.getInstance_0()
        self.gdGlobalsObjectsFactory_pGD@NODE_ID@GDNode = GDGlobalsGDObjectsFactory.getInstance_0()
        self.globals_pGD@NODE_ID@GDNode = GD0SpecialAnimationGlobals.getInstance_0()
        self.gdObjectsFactory_pGD@NODE_ID@GDNode = GD0GDObjectsFactory.getInstance_0()
        self.imageResources_pGD@NODE_ID@GDNode = GD0SpecialAnimationImageResources.getInstance_0()
        self.resources_pGD@NODE_ID@GDNode = GD0SpecialAnimationGDResources.getInstance_0()
        self.scale_pGD@NODE_ID@GDNode = GD0LayoutUtil.getInstance_0().scale
        return self
    
    func jinit_GD@NODE_ID@GDNode_0():
        super.jinit_GDNode_1(@NODE_ID@)
        self.jfields_GD@NODE_ID@GDNode()
        if JThrowable.any_pending and JThrowable.pending != null: return self
        return self
    
    func process_0():
        super.processStats_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        while true:
            self.globals_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text> = </xsl:text><xsl:value-of select="$amount"/><xsl:text>
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            self.logUtil.put_4((J.jstrs(self.commonStrings.EXCEPTION_LABEL) + J.jstrs(self.ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode)), self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    
    func processMotion_2(motionGestureEvent, lastMotionGestureInput):
        super.processMotionStats_1(motionGestureEvent)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return process_0()
    
    func processGD_1(gameLayerArray):
        super.processGDStats_1(gameLayerArray)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        while true:
            self.globals_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text> = </xsl:text><xsl:value-of select="$amount"/><xsl:text>
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            self.logUtil.put_4((J.jstrs(self.commonStrings.EXCEPTION_LABEL) + J.jstrs(self.ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode)), self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    
    func processGDGameLayer_3(gameLayer, x, y):
        var gdObject = gameLayer.gdObject
        processGDObject_3(gdObject, x, y)
        if JThrowable.any_pending and JThrowable.pending != null: return
    
    func processGDObject_3(gdObject, x, y):
        JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
        return
</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="actions3">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:variable name="arg0" select="translate(normalize-space(parameters[1]),'&quot;','')"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>class GD@NODE_ID@GDNode extends GDNode:
    const jinterfaces_GD@NODE_ID@GDNode = " "
    const jclassname_GD@NODE_ID@GDNode = "org.allbinary.game.canvas.node.action.GD@NODE_ID@GDNode"
    var jouter = null
    static func jnew(o):
        var r = GD@NODE_ID@GDNode.new()
        r.jouter = o
        return r
    var nullUtil_pGD@NODE_ID@GDNode = null
    var arrayUtil_pGD@NODE_ID@GDNode = null
    var stringUtil_pGD@NODE_ID@GDNode = null
    var tsUtil_pGD@NODE_ID@GDNode = null
    var basicColorUtil_pGD@NODE_ID@GDNode = null
    var virtualKeyboardEventHandler_pGD@NODE_ID@GDNode = null
    var smallBasicColorCacheFactory_pGD@NODE_ID@GDNode = null
    var gameTickTimeDelayHelper_pGD@NODE_ID@GDNode = null
    var gameGlobalsFactory_pGD@NODE_ID@GDNode = null
    var gdStrings_pGD@NODE_ID@GDNode = null
    var gdBehaviorUtil_pGD@NODE_ID@GDNode = null
    var abeClientInformation_pGD@NODE_ID@GDNode = null
    var gdUtil_pGD@NODE_ID@GDNode = null
    var gameGlobals_pGD@NODE_ID@GDNode = null
    var gdExtensionGDNodes_pGD@NODE_ID@GDNode = null
    var globalResources_pGD@NODE_ID@GDNode = null
    var gdGlobalsObjectsFactory_pGD@NODE_ID@GDNode = null
    var globals_pGD@NODE_ID@GDNode = null
    var gdObjectsFactory_pGD@NODE_ID@GDNode = null
    var imageResources_pGD@NODE_ID@GDNode = null
    var resources_pGD@NODE_ID@GDNode = null
    var scale_pGD@NODE_ID@GDNode = 0.0
    var ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode = "B: Action nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ type=SetX parameters=</xsl:text><xsl:value-of select="$arg0"/><xsl:text>,=,0,"
    
    func jfields_GD@NODE_ID@GDNode():
        self.nullUtil_pGD@NODE_ID@GDNode = NullUtil.getInstance_0()
        self.arrayUtil_pGD@NODE_ID@GDNode = ArrayUtil.getInstance_0()
        self.stringUtil_pGD@NODE_ID@GDNode = StringUtil.getInstance_0()
        self.tsUtil_pGD@NODE_ID@GDNode = TsUtil.getInstance_0()
        self.basicColorUtil_pGD@NODE_ID@GDNode = BasicColorUtil.getInstance_0()
        self.virtualKeyboardEventHandler_pGD@NODE_ID@GDNode = VirtualKeyboardEventHandler.getInstance_0()
        self.smallBasicColorCacheFactory_pGD@NODE_ID@GDNode = SmallBasicColorCacheFactory.getInstance_0()
        self.gameTickTimeDelayHelper_pGD@NODE_ID@GDNode = GameTickTimeDelayHelperFactory.getInstance_0()
        self.gameGlobalsFactory_pGD@NODE_ID@GDNode = GameGlobalsFactory.getInstance_0()
        self.gdStrings_pGD@NODE_ID@GDNode = GDStrings.getInstance_0()
        self.gdBehaviorUtil_pGD@NODE_ID@GDNode = GDBehaviorUtil.getInstance_0()
        self.abeClientInformation_pGD@NODE_ID@GDNode = GDGameSoftwareInfo.jget_TEMP_HACK_CLIENT_INFORMATION()
        self.gdUtil_pGD@NODE_ID@GDNode = GDUtil.getInstance_0()
        self.gameGlobals_pGD@NODE_ID@GDNode = GDGameGlobals.getInstance_0()
        self.gdExtensionGDNodes_pGD@NODE_ID@GDNode = GDExtensionGDNodes.getInstance_0()
        self.globalResources_pGD@NODE_ID@GDNode = GDGlobalsGDResources.getInstance_0()
        self.gdGlobalsObjectsFactory_pGD@NODE_ID@GDNode = GDGlobalsGDObjectsFactory.getInstance_0()
        self.globals_pGD@NODE_ID@GDNode = GD0SpecialAnimationGlobals.getInstance_0()
        self.gdObjectsFactory_pGD@NODE_ID@GDNode = GD0GDObjectsFactory.getInstance_0()
        self.imageResources_pGD@NODE_ID@GDNode = GD0SpecialAnimationImageResources.getInstance_0()
        self.resources_pGD@NODE_ID@GDNode = GD0SpecialAnimationGDResources.getInstance_0()
        self.scale_pGD@NODE_ID@GDNode = GD0LayoutUtil.getInstance_0().scale
        return self
    
    func jinit_GD@NODE_ID@GDNode_0():
        super.jinit_GDNode_1(@NODE_ID@)
        self.jfields_GD@NODE_ID@GDNode()
        if JThrowable.any_pending and JThrowable.pending != null: return self
        return self
    
    func process_0():
        var result = true
        while true:
            var gameLayerArray = self.gameGlobals_pGD@NODE_ID@GDNode.tempGameLayerArray
            var </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayerList = self.globals_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayerList
            var size2 = </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayerList.size_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            var </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer = null
            var </xsl:text><xsl:value-of select="$arg0"/><xsl:text> = null
            if true:
                var index2 = 0
                while (index2 &lt; size2):
                    </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer = </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayerList.get_1(index2)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    </xsl:text><xsl:value-of select="$arg0"/><xsl:text> = </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer.gdObject
                    </xsl:text><xsl:value-of select="$arg0"/><xsl:text>.setX_1_int(0)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer.updatePosition_0()
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    index2 = J.jint(index2 + 1)
            if JThrowable.any_pending and JThrowable.pending != null: break
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            self.logUtil.put_4((J.jstrs(self.commonStrings.EXCEPTION_LABEL) + J.jstrs(self.ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode)), self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return result
    
    func processMotion_2(motionGestureEvent, lastMotionGestureInput):
        super.processMotionStats_1(motionGestureEvent)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return process_0()
    
    func processGD_1(gameLayerArray):
        while true:
            var </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer = gameLayerArray[10]
            var </xsl:text><xsl:value-of select="$arg0"/><xsl:text> = </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer.gdObject
            </xsl:text><xsl:value-of select="$arg0"/><xsl:text>.setX_1_int(0)
            if JThrowable.any_pending and JThrowable.pending != null: break
            </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer.updatePosition_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            self.logUtil.put_4((J.jstrs(self.commonStrings.EXCEPTION_LABEL) + J.jstrs(self.ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode)), self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    
    func processGDGameLayer_3(gameLayer, x, y):
        var gdObject = gameLayer.gdObject
        processGDObject_3(gdObject, x, y)
        if JThrowable.any_pending and JThrowable.pending != null: return
    
    func processGDObject_3(gdObject, x, y):
        gdObject.setX_1_int(x)
        if JThrowable.any_pending and JThrowable.pending != null: return
</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="actions4">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:variable name="arg0" select="translate(normalize-space(parameters[1]),'&quot;','')"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>class GD@NODE_ID@GDNode extends GDNode:
    const jinterfaces_GD@NODE_ID@GDNode = " "
    const jclassname_GD@NODE_ID@GDNode = "org.allbinary.game.canvas.node.action.GD@NODE_ID@GDNode"
    var jouter = null
    static func jnew(o):
        var r = GD@NODE_ID@GDNode.new()
        r.jouter = o
        return r
    var nullUtil_pGD@NODE_ID@GDNode = null
    var arrayUtil_pGD@NODE_ID@GDNode = null
    var stringUtil_pGD@NODE_ID@GDNode = null
    var tsUtil_pGD@NODE_ID@GDNode = null
    var basicColorUtil_pGD@NODE_ID@GDNode = null
    var virtualKeyboardEventHandler_pGD@NODE_ID@GDNode = null
    var smallBasicColorCacheFactory_pGD@NODE_ID@GDNode = null
    var gameTickTimeDelayHelper_pGD@NODE_ID@GDNode = null
    var gameGlobalsFactory_pGD@NODE_ID@GDNode = null
    var gdStrings_pGD@NODE_ID@GDNode = null
    var gdBehaviorUtil_pGD@NODE_ID@GDNode = null
    var abeClientInformation_pGD@NODE_ID@GDNode = null
    var gdUtil_pGD@NODE_ID@GDNode = null
    var gameGlobals_pGD@NODE_ID@GDNode = null
    var gdExtensionGDNodes_pGD@NODE_ID@GDNode = null
    var globalResources_pGD@NODE_ID@GDNode = null
    var gdGlobalsObjectsFactory_pGD@NODE_ID@GDNode = null
    var globals_pGD@NODE_ID@GDNode = null
    var gdObjectsFactory_pGD@NODE_ID@GDNode = null
    var imageResources_pGD@NODE_ID@GDNode = null
    var resources_pGD@NODE_ID@GDNode = null
    var scale_pGD@NODE_ID@GDNode = 0.0
    var ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode = "B: Action nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ type=SetY parameters=</xsl:text><xsl:value-of select="$arg0"/><xsl:text>,=,this.gdUtil.SceneWindowHeight() - </xsl:text><xsl:value-of select="$arg0"/><xsl:text>.Height(null),"
    
    func jfields_GD@NODE_ID@GDNode():
        self.nullUtil_pGD@NODE_ID@GDNode = NullUtil.getInstance_0()
        self.arrayUtil_pGD@NODE_ID@GDNode = ArrayUtil.getInstance_0()
        self.stringUtil_pGD@NODE_ID@GDNode = StringUtil.getInstance_0()
        self.tsUtil_pGD@NODE_ID@GDNode = TsUtil.getInstance_0()
        self.basicColorUtil_pGD@NODE_ID@GDNode = BasicColorUtil.getInstance_0()
        self.virtualKeyboardEventHandler_pGD@NODE_ID@GDNode = VirtualKeyboardEventHandler.getInstance_0()
        self.smallBasicColorCacheFactory_pGD@NODE_ID@GDNode = SmallBasicColorCacheFactory.getInstance_0()
        self.gameTickTimeDelayHelper_pGD@NODE_ID@GDNode = GameTickTimeDelayHelperFactory.getInstance_0()
        self.gameGlobalsFactory_pGD@NODE_ID@GDNode = GameGlobalsFactory.getInstance_0()
        self.gdStrings_pGD@NODE_ID@GDNode = GDStrings.getInstance_0()
        self.gdBehaviorUtil_pGD@NODE_ID@GDNode = GDBehaviorUtil.getInstance_0()
        self.abeClientInformation_pGD@NODE_ID@GDNode = GDGameSoftwareInfo.jget_TEMP_HACK_CLIENT_INFORMATION()
        self.gdUtil_pGD@NODE_ID@GDNode = GDUtil.getInstance_0()
        self.gameGlobals_pGD@NODE_ID@GDNode = GDGameGlobals.getInstance_0()
        self.gdExtensionGDNodes_pGD@NODE_ID@GDNode = GDExtensionGDNodes.getInstance_0()
        self.globalResources_pGD@NODE_ID@GDNode = GDGlobalsGDResources.getInstance_0()
        self.gdGlobalsObjectsFactory_pGD@NODE_ID@GDNode = GDGlobalsGDObjectsFactory.getInstance_0()
        self.globals_pGD@NODE_ID@GDNode = GD0SpecialAnimationGlobals.getInstance_0()
        self.gdObjectsFactory_pGD@NODE_ID@GDNode = GD0GDObjectsFactory.getInstance_0()
        self.imageResources_pGD@NODE_ID@GDNode = GD0SpecialAnimationImageResources.getInstance_0()
        self.resources_pGD@NODE_ID@GDNode = GD0SpecialAnimationGDResources.getInstance_0()
        self.scale_pGD@NODE_ID@GDNode = GD0LayoutUtil.getInstance_0().scale
        return self
    
    func jinit_GD@NODE_ID@GDNode_0():
        super.jinit_GDNode_1(@NODE_ID@)
        self.jfields_GD@NODE_ID@GDNode()
        if JThrowable.any_pending and JThrowable.pending != null: return self
        return self
    
    func process_0():
        var result = true
        while true:
            var gameLayerArray = self.gameGlobals_pGD@NODE_ID@GDNode.tempGameLayerArray
            var </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayerList = self.globals_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayerList
            var size2 = </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayerList.size_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            var </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer = null
            var </xsl:text><xsl:value-of select="$arg0"/><xsl:text> = null
            if true:
                var index2 = 0
                while (index2 &lt; size2):
                    </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer = </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayerList.get_1(index2)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    </xsl:text><xsl:value-of select="$arg0"/><xsl:text> = </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer.gdObject
                    </xsl:text><xsl:value-of select="$arg0"/><xsl:text>.setY_1_int((((int(self.gdUtil_pGD@NODE_ID@GDNode.SceneWindowHeight_0() - </xsl:text><xsl:value-of select="$arg0"/><xsl:text>.Height_1(null)) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000))
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer.updatePosition_0()
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    index2 = J.jint(index2 + 1)
            if JThrowable.any_pending and JThrowable.pending != null: break
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            self.logUtil.put_4((J.jstrs(self.commonStrings.EXCEPTION_LABEL) + J.jstrs(self.ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode)), self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return result
    
    func processMotion_2(motionGestureEvent, lastMotionGestureInput):
        super.processMotionStats_1(motionGestureEvent)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return process_0()
    
    func processGD_1(gameLayerArray):
        while true:
            var </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer = gameLayerArray[11]
            var </xsl:text><xsl:value-of select="$arg0"/><xsl:text> = </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer.gdObject
            </xsl:text><xsl:value-of select="$arg0"/><xsl:text>.setY_1_int((((int(self.gdUtil_pGD@NODE_ID@GDNode.SceneWindowHeight_0() - </xsl:text><xsl:value-of select="$arg0"/><xsl:text>.Height_1(null)) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000))
            if JThrowable.any_pending and JThrowable.pending != null: break
            </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer.updatePosition_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            self.logUtil.put_4((J.jstrs(self.commonStrings.EXCEPTION_LABEL) + J.jstrs(self.ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode)), self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    
    func processGDGameLayer_3(gameLayer, x, y):
        var gdObject = gameLayer.gdObject
        processGDObject_3(gdObject, x, y)
        if JThrowable.any_pending and JThrowable.pending != null: return
    
    func processGDObject_3(gdObject, x, y):
        gdObject.setY_1_int(y)
        if JThrowable.any_pending and JThrowable.pending != null: return
</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="actions5">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:variable name="arg0" select="translate(normalize-space(parameters[1]),'&quot;','')"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>class GD@NODE_ID@GDNode extends GDNode:
    const jinterfaces_GD@NODE_ID@GDNode = " "
    const jclassname_GD@NODE_ID@GDNode = "org.allbinary.game.canvas.node.action.GD@NODE_ID@GDNode"
    var jouter = null
    static func jnew(o):
        var r = GD@NODE_ID@GDNode.new()
        r.jouter = o
        return r
    var nullUtil_pGD@NODE_ID@GDNode = null
    var arrayUtil_pGD@NODE_ID@GDNode = null
    var stringUtil_pGD@NODE_ID@GDNode = null
    var tsUtil_pGD@NODE_ID@GDNode = null
    var basicColorUtil_pGD@NODE_ID@GDNode = null
    var virtualKeyboardEventHandler_pGD@NODE_ID@GDNode = null
    var smallBasicColorCacheFactory_pGD@NODE_ID@GDNode = null
    var gameTickTimeDelayHelper_pGD@NODE_ID@GDNode = null
    var gameGlobalsFactory_pGD@NODE_ID@GDNode = null
    var gdStrings_pGD@NODE_ID@GDNode = null
    var gdBehaviorUtil_pGD@NODE_ID@GDNode = null
    var abeClientInformation_pGD@NODE_ID@GDNode = null
    var gdUtil_pGD@NODE_ID@GDNode = null
    var gameGlobals_pGD@NODE_ID@GDNode = null
    var gdExtensionGDNodes_pGD@NODE_ID@GDNode = null
    var globalResources_pGD@NODE_ID@GDNode = null
    var gdGlobalsObjectsFactory_pGD@NODE_ID@GDNode = null
    var globals_pGD@NODE_ID@GDNode = null
    var gdObjectsFactory_pGD@NODE_ID@GDNode = null
    var imageResources_pGD@NODE_ID@GDNode = null
    var resources_pGD@NODE_ID@GDNode = null
    var scale_pGD@NODE_ID@GDNode = 0.0
    var ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode = "B: Action nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ type=SetX parameters=</xsl:text><xsl:value-of select="$arg0"/><xsl:text>,=,this.gdUtil.SceneWindowWidth() - </xsl:text><xsl:value-of select="$arg0"/><xsl:text>.Width(null),"
    
    func jfields_GD@NODE_ID@GDNode():
        self.nullUtil_pGD@NODE_ID@GDNode = NullUtil.getInstance_0()
        self.arrayUtil_pGD@NODE_ID@GDNode = ArrayUtil.getInstance_0()
        self.stringUtil_pGD@NODE_ID@GDNode = StringUtil.getInstance_0()
        self.tsUtil_pGD@NODE_ID@GDNode = TsUtil.getInstance_0()
        self.basicColorUtil_pGD@NODE_ID@GDNode = BasicColorUtil.getInstance_0()
        self.virtualKeyboardEventHandler_pGD@NODE_ID@GDNode = VirtualKeyboardEventHandler.getInstance_0()
        self.smallBasicColorCacheFactory_pGD@NODE_ID@GDNode = SmallBasicColorCacheFactory.getInstance_0()
        self.gameTickTimeDelayHelper_pGD@NODE_ID@GDNode = GameTickTimeDelayHelperFactory.getInstance_0()
        self.gameGlobalsFactory_pGD@NODE_ID@GDNode = GameGlobalsFactory.getInstance_0()
        self.gdStrings_pGD@NODE_ID@GDNode = GDStrings.getInstance_0()
        self.gdBehaviorUtil_pGD@NODE_ID@GDNode = GDBehaviorUtil.getInstance_0()
        self.abeClientInformation_pGD@NODE_ID@GDNode = GDGameSoftwareInfo.jget_TEMP_HACK_CLIENT_INFORMATION()
        self.gdUtil_pGD@NODE_ID@GDNode = GDUtil.getInstance_0()
        self.gameGlobals_pGD@NODE_ID@GDNode = GDGameGlobals.getInstance_0()
        self.gdExtensionGDNodes_pGD@NODE_ID@GDNode = GDExtensionGDNodes.getInstance_0()
        self.globalResources_pGD@NODE_ID@GDNode = GDGlobalsGDResources.getInstance_0()
        self.gdGlobalsObjectsFactory_pGD@NODE_ID@GDNode = GDGlobalsGDObjectsFactory.getInstance_0()
        self.globals_pGD@NODE_ID@GDNode = GD0SpecialAnimationGlobals.getInstance_0()
        self.gdObjectsFactory_pGD@NODE_ID@GDNode = GD0GDObjectsFactory.getInstance_0()
        self.imageResources_pGD@NODE_ID@GDNode = GD0SpecialAnimationImageResources.getInstance_0()
        self.resources_pGD@NODE_ID@GDNode = GD0SpecialAnimationGDResources.getInstance_0()
        self.scale_pGD@NODE_ID@GDNode = GD0LayoutUtil.getInstance_0().scale
        return self
    
    func jinit_GD@NODE_ID@GDNode_0():
        super.jinit_GDNode_1(@NODE_ID@)
        self.jfields_GD@NODE_ID@GDNode()
        if JThrowable.any_pending and JThrowable.pending != null: return self
        return self
    
    func process_0():
        var result = true
        while true:
            var gameLayerArray = self.gameGlobals_pGD@NODE_ID@GDNode.tempGameLayerArray
            var </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayerList = self.globals_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayerList
            var size2 = </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayerList.size_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            var </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer = null
            var </xsl:text><xsl:value-of select="$arg0"/><xsl:text> = null
            if true:
                var index2 = 0
                while (index2 &lt; size2):
                    </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer = </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayerList.get_1(index2)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    </xsl:text><xsl:value-of select="$arg0"/><xsl:text> = </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer.gdObject
                    </xsl:text><xsl:value-of select="$arg0"/><xsl:text>.setX_1_int((((int(self.gdUtil_pGD@NODE_ID@GDNode.SceneWindowWidth_0() - </xsl:text><xsl:value-of select="$arg0"/><xsl:text>.Width_1(null)) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000))
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer.updatePosition_0()
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    index2 = J.jint(index2 + 1)
            if JThrowable.any_pending and JThrowable.pending != null: break
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            self.logUtil.put_4((J.jstrs(self.commonStrings.EXCEPTION_LABEL) + J.jstrs(self.ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode)), self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return result
    
    func processMotion_2(motionGestureEvent, lastMotionGestureInput):
        super.processMotionStats_1(motionGestureEvent)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return process_0()
    
    func processGD_1(gameLayerArray):
        while true:
            var </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer = gameLayerArray[12]
            var </xsl:text><xsl:value-of select="$arg0"/><xsl:text> = </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer.gdObject
            </xsl:text><xsl:value-of select="$arg0"/><xsl:text>.setX_1_int((((int(self.gdUtil_pGD@NODE_ID@GDNode.SceneWindowWidth_0() - </xsl:text><xsl:value-of select="$arg0"/><xsl:text>.Width_1(null)) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000))
            if JThrowable.any_pending and JThrowable.pending != null: break
            </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer.updatePosition_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            self.logUtil.put_4((J.jstrs(self.commonStrings.EXCEPTION_LABEL) + J.jstrs(self.ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode)), self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    
    func processGDGameLayer_3(gameLayer, x, y):
        var gdObject = gameLayer.gdObject
        processGDObject_3(gdObject, x, y)
        if JThrowable.any_pending and JThrowable.pending != null: return
    
    func processGDObject_3(gdObject, x, y):
        gdObject.setX_1_int(x)
        if JThrowable.any_pending and JThrowable.pending != null: return
</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="actions6">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:variable name="arg0" select="translate(normalize-space(parameters[1]),'&quot;','')"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>class GD@NODE_ID@GDNode extends GDNode:
    const jinterfaces_GD@NODE_ID@GDNode = " "
    const jclassname_GD@NODE_ID@GDNode = "org.allbinary.game.canvas.node.action.GD@NODE_ID@GDNode"
    var jouter = null
    static func jnew(o):
        var r = GD@NODE_ID@GDNode.new()
        r.jouter = o
        return r
    var nullUtil_pGD@NODE_ID@GDNode = null
    var arrayUtil_pGD@NODE_ID@GDNode = null
    var stringUtil_pGD@NODE_ID@GDNode = null
    var tsUtil_pGD@NODE_ID@GDNode = null
    var basicColorUtil_pGD@NODE_ID@GDNode = null
    var virtualKeyboardEventHandler_pGD@NODE_ID@GDNode = null
    var smallBasicColorCacheFactory_pGD@NODE_ID@GDNode = null
    var gameTickTimeDelayHelper_pGD@NODE_ID@GDNode = null
    var gameGlobalsFactory_pGD@NODE_ID@GDNode = null
    var gdStrings_pGD@NODE_ID@GDNode = null
    var gdBehaviorUtil_pGD@NODE_ID@GDNode = null
    var abeClientInformation_pGD@NODE_ID@GDNode = null
    var gdUtil_pGD@NODE_ID@GDNode = null
    var gameGlobals_pGD@NODE_ID@GDNode = null
    var gdExtensionGDNodes_pGD@NODE_ID@GDNode = null
    var globalResources_pGD@NODE_ID@GDNode = null
    var gdGlobalsObjectsFactory_pGD@NODE_ID@GDNode = null
    var globals_pGD@NODE_ID@GDNode = null
    var gdObjectsFactory_pGD@NODE_ID@GDNode = null
    var imageResources_pGD@NODE_ID@GDNode = null
    var resources_pGD@NODE_ID@GDNode = null
    var scale_pGD@NODE_ID@GDNode = 0.0
    var ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode = "B: Action nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ type=SetY parameters=</xsl:text><xsl:value-of select="$arg0"/><xsl:text>,=,this.gdUtil.SceneWindowHeight() - </xsl:text><xsl:value-of select="$arg0"/><xsl:text>.Height(null) - (this.gdUtil.SceneWindowHeight() / 10),"
    
    func jfields_GD@NODE_ID@GDNode():
        self.nullUtil_pGD@NODE_ID@GDNode = NullUtil.getInstance_0()
        self.arrayUtil_pGD@NODE_ID@GDNode = ArrayUtil.getInstance_0()
        self.stringUtil_pGD@NODE_ID@GDNode = StringUtil.getInstance_0()
        self.tsUtil_pGD@NODE_ID@GDNode = TsUtil.getInstance_0()
        self.basicColorUtil_pGD@NODE_ID@GDNode = BasicColorUtil.getInstance_0()
        self.virtualKeyboardEventHandler_pGD@NODE_ID@GDNode = VirtualKeyboardEventHandler.getInstance_0()
        self.smallBasicColorCacheFactory_pGD@NODE_ID@GDNode = SmallBasicColorCacheFactory.getInstance_0()
        self.gameTickTimeDelayHelper_pGD@NODE_ID@GDNode = GameTickTimeDelayHelperFactory.getInstance_0()
        self.gameGlobalsFactory_pGD@NODE_ID@GDNode = GameGlobalsFactory.getInstance_0()
        self.gdStrings_pGD@NODE_ID@GDNode = GDStrings.getInstance_0()
        self.gdBehaviorUtil_pGD@NODE_ID@GDNode = GDBehaviorUtil.getInstance_0()
        self.abeClientInformation_pGD@NODE_ID@GDNode = GDGameSoftwareInfo.jget_TEMP_HACK_CLIENT_INFORMATION()
        self.gdUtil_pGD@NODE_ID@GDNode = GDUtil.getInstance_0()
        self.gameGlobals_pGD@NODE_ID@GDNode = GDGameGlobals.getInstance_0()
        self.gdExtensionGDNodes_pGD@NODE_ID@GDNode = GDExtensionGDNodes.getInstance_0()
        self.globalResources_pGD@NODE_ID@GDNode = GDGlobalsGDResources.getInstance_0()
        self.gdGlobalsObjectsFactory_pGD@NODE_ID@GDNode = GDGlobalsGDObjectsFactory.getInstance_0()
        self.globals_pGD@NODE_ID@GDNode = GD0SpecialAnimationGlobals.getInstance_0()
        self.gdObjectsFactory_pGD@NODE_ID@GDNode = GD0GDObjectsFactory.getInstance_0()
        self.imageResources_pGD@NODE_ID@GDNode = GD0SpecialAnimationImageResources.getInstance_0()
        self.resources_pGD@NODE_ID@GDNode = GD0SpecialAnimationGDResources.getInstance_0()
        self.scale_pGD@NODE_ID@GDNode = GD0LayoutUtil.getInstance_0().scale
        return self
    
    func jinit_GD@NODE_ID@GDNode_0():
        super.jinit_GDNode_1(@NODE_ID@)
        self.jfields_GD@NODE_ID@GDNode()
        if JThrowable.any_pending and JThrowable.pending != null: return self
        return self
    
    func process_0():
        var result = true
        while true:
            var gameLayerArray = self.gameGlobals_pGD@NODE_ID@GDNode.tempGameLayerArray
            var </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayerList = self.globals_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayerList
            var size2 = </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayerList.size_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            var </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer = null
            var </xsl:text><xsl:value-of select="$arg0"/><xsl:text> = null
            if true:
                var index2 = 0
                while (index2 &lt; size2):
                    </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer = </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayerList.get_1(index2)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    </xsl:text><xsl:value-of select="$arg0"/><xsl:text> = </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer.gdObject
                    </xsl:text><xsl:value-of select="$arg0"/><xsl:text>.setY_1_int((((int((((int(self.gdUtil_pGD@NODE_ID@GDNode.SceneWindowHeight_0() - </xsl:text><xsl:value-of select="$arg0"/><xsl:text>.Height_1(null)) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000) - (J.jdiv(self.gdUtil_pGD@NODE_ID@GDNode.SceneWindowHeight_0(), 10))) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000))
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer.updatePosition_0()
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    index2 = J.jint(index2 + 1)
            if JThrowable.any_pending and JThrowable.pending != null: break
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            self.logUtil.put_4((J.jstrs(self.commonStrings.EXCEPTION_LABEL) + J.jstrs(self.ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode)), self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return result
    
    func processMotion_2(motionGestureEvent, lastMotionGestureInput):
        super.processMotionStats_1(motionGestureEvent)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return process_0()
    
    func processGD_1(gameLayerArray):
        while true:
            var </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer = gameLayerArray[7]
            var </xsl:text><xsl:value-of select="$arg0"/><xsl:text> = </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer.gdObject
            </xsl:text><xsl:value-of select="$arg0"/><xsl:text>.setY_1_int((((int((((int(self.gdUtil_pGD@NODE_ID@GDNode.SceneWindowHeight_0() - </xsl:text><xsl:value-of select="$arg0"/><xsl:text>.Height_1(null)) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000) - (J.jdiv(self.gdUtil_pGD@NODE_ID@GDNode.SceneWindowHeight_0(), 10))) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000))
            if JThrowable.any_pending and JThrowable.pending != null: break
            </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer.updatePosition_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            self.logUtil.put_4((J.jstrs(self.commonStrings.EXCEPTION_LABEL) + J.jstrs(self.ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode)), self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    
    func processGDGameLayer_3(gameLayer, x, y):
        var gdObject = gameLayer.gdObject
        processGDObject_3(gdObject, x, y)
        if JThrowable.any_pending and JThrowable.pending != null: return
    
    func processGDObject_3(gdObject, x, y):
        gdObject.setY_1_int(y)
        if JThrowable.any_pending and JThrowable.pending != null: return
</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="actions7">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:variable name="arg0" select="translate(normalize-space(parameters[2]),'&quot;','')"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>class GD@NODE_ID@GDNode extends GDNode:
    const jinterfaces_GD@NODE_ID@GDNode = " "
    const jclassname_GD@NODE_ID@GDNode = "org.allbinary.game.canvas.node.action.GD@NODE_ID@GDNode"
    var jouter = null
    static func jnew(o):
        var r = GD@NODE_ID@GDNode.new()
        r.jouter = o
        return r
    var nullUtil_pGD@NODE_ID@GDNode = null
    var arrayUtil_pGD@NODE_ID@GDNode = null
    var stringUtil_pGD@NODE_ID@GDNode = null
    var tsUtil_pGD@NODE_ID@GDNode = null
    var basicColorUtil_pGD@NODE_ID@GDNode = null
    var virtualKeyboardEventHandler_pGD@NODE_ID@GDNode = null
    var smallBasicColorCacheFactory_pGD@NODE_ID@GDNode = null
    var gameTickTimeDelayHelper_pGD@NODE_ID@GDNode = null
    var gameGlobalsFactory_pGD@NODE_ID@GDNode = null
    var gdStrings_pGD@NODE_ID@GDNode = null
    var gdBehaviorUtil_pGD@NODE_ID@GDNode = null
    var abeClientInformation_pGD@NODE_ID@GDNode = null
    var gdUtil_pGD@NODE_ID@GDNode = null
    var gameGlobals_pGD@NODE_ID@GDNode = null
    var gdExtensionGDNodes_pGD@NODE_ID@GDNode = null
    var globalResources_pGD@NODE_ID@GDNode = null
    var gdGlobalsObjectsFactory_pGD@NODE_ID@GDNode = null
    var globals_pGD@NODE_ID@GDNode = null
    var gdObjectsFactory_pGD@NODE_ID@GDNode = null
    var imageResources_pGD@NODE_ID@GDNode = null
    var resources_pGD@NODE_ID@GDNode = null
    var scale_pGD@NODE_ID@GDNode = 0.0
    var ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode = "B: Action nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ type=BuiltinExternalLayouts::CreateObjectsFromExternalLayout parameters=,</xsl:text><xsl:value-of select="$arg0"/><xsl:text>,0,0,1,"
    
    func jfields_GD@NODE_ID@GDNode():
        self.nullUtil_pGD@NODE_ID@GDNode = NullUtil.getInstance_0()
        self.arrayUtil_pGD@NODE_ID@GDNode = ArrayUtil.getInstance_0()
        self.stringUtil_pGD@NODE_ID@GDNode = StringUtil.getInstance_0()
        self.tsUtil_pGD@NODE_ID@GDNode = TsUtil.getInstance_0()
        self.basicColorUtil_pGD@NODE_ID@GDNode = BasicColorUtil.getInstance_0()
        self.virtualKeyboardEventHandler_pGD@NODE_ID@GDNode = VirtualKeyboardEventHandler.getInstance_0()
        self.smallBasicColorCacheFactory_pGD@NODE_ID@GDNode = SmallBasicColorCacheFactory.getInstance_0()
        self.gameTickTimeDelayHelper_pGD@NODE_ID@GDNode = GameTickTimeDelayHelperFactory.getInstance_0()
        self.gameGlobalsFactory_pGD@NODE_ID@GDNode = GameGlobalsFactory.getInstance_0()
        self.gdStrings_pGD@NODE_ID@GDNode = GDStrings.getInstance_0()
        self.gdBehaviorUtil_pGD@NODE_ID@GDNode = GDBehaviorUtil.getInstance_0()
        self.abeClientInformation_pGD@NODE_ID@GDNode = GDGameSoftwareInfo.jget_TEMP_HACK_CLIENT_INFORMATION()
        self.gdUtil_pGD@NODE_ID@GDNode = GDUtil.getInstance_0()
        self.gameGlobals_pGD@NODE_ID@GDNode = GDGameGlobals.getInstance_0()
        self.gdExtensionGDNodes_pGD@NODE_ID@GDNode = GDExtensionGDNodes.getInstance_0()
        self.globalResources_pGD@NODE_ID@GDNode = GDGlobalsGDResources.getInstance_0()
        self.gdGlobalsObjectsFactory_pGD@NODE_ID@GDNode = GDGlobalsGDObjectsFactory.getInstance_0()
        self.globals_pGD@NODE_ID@GDNode = GD0SpecialAnimationGlobals.getInstance_0()
        self.gdObjectsFactory_pGD@NODE_ID@GDNode = GD0GDObjectsFactory.getInstance_0()
        self.imageResources_pGD@NODE_ID@GDNode = GD0SpecialAnimationImageResources.getInstance_0()
        self.resources_pGD@NODE_ID@GDNode = GD0SpecialAnimationGDResources.getInstance_0()
        self.scale_pGD@NODE_ID@GDNode = GD0LayoutUtil.getInstance_0().scale
        return self
    
    func jinit_GD@NODE_ID@GDNode_0():
        super.jinit_GDNode_1(@NODE_ID@)
        self.jfields_GD@NODE_ID@GDNode()
        if JThrowable.any_pending and JThrowable.pending != null: return self
        return self
    
    func process_0():
        super.processStats_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        var gdLayoutGDNodes = GD0SpecialAnimationExternalLayoutGDNodes.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        var LAYOUT = "</xsl:text><xsl:value-of select="$arg0"/><xsl:text>"
        var size = gdLayoutGDNodes.layoutNameList.size_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        var key = null
        var index = 0
        while (index &lt; size):
            key = gdLayoutGDNodes.layoutNameList.get_1(index)
            if JThrowable.any_pending and JThrowable.pending != null: return false
            if (self.tsUtil_pGD@NODE_ID@GDNode.compareTo_2(key, LAYOUT) == 0):
                break
            if JThrowable.any_pending and JThrowable.pending != null: return false
            index = J.jint(index + 1)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        var layoutGDNode = gdLayoutGDNodes.layoutGDNodeList.get_1(index)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        layoutGDNode.process_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    
    func processGD_1(gameLayerArray):
        super.processGDStats_1(gameLayerArray)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return process_0()
</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="actions8">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:variable name="arg0" select="translate(normalize-space(parameters[2]),'&quot;','')"/><xsl:variable name="arg1" select="translate(normalize-space(parameters[1]),'&quot;','')"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>class GD@NODE_ID@GDNode extends GDNode:
    const jinterfaces_GD@NODE_ID@GDNode = " "
    const jclassname_GD@NODE_ID@GDNode = "org.allbinary.game.canvas.node.action.GD@NODE_ID@GDNode"
    var jouter = null
    static func jnew(o):
        var r = GD@NODE_ID@GDNode.new()
        r.jouter = o
        return r
    var nullUtil_pGD@NODE_ID@GDNode = null
    var arrayUtil_pGD@NODE_ID@GDNode = null
    var stringUtil_pGD@NODE_ID@GDNode = null
    var tsUtil_pGD@NODE_ID@GDNode = null
    var basicColorUtil_pGD@NODE_ID@GDNode = null
    var virtualKeyboardEventHandler_pGD@NODE_ID@GDNode = null
    var smallBasicColorCacheFactory_pGD@NODE_ID@GDNode = null
    var gameTickTimeDelayHelper_pGD@NODE_ID@GDNode = null
    var gameGlobalsFactory_pGD@NODE_ID@GDNode = null
    var gdStrings_pGD@NODE_ID@GDNode = null
    var gdBehaviorUtil_pGD@NODE_ID@GDNode = null
    var abeClientInformation_pGD@NODE_ID@GDNode = null
    var gdUtil_pGD@NODE_ID@GDNode = null
    var gameGlobals_pGD@NODE_ID@GDNode = null
    var gdExtensionGDNodes_pGD@NODE_ID@GDNode = null
    var globalResources_pGD@NODE_ID@GDNode = null
    var gdGlobalsObjectsFactory_pGD@NODE_ID@GDNode = null
    var globals_pGD@NODE_ID@GDNode = null
    var gdObjectsFactory_pGD@NODE_ID@GDNode = null
    var imageResources_pGD@NODE_ID@GDNode = null
    var resources_pGD@NODE_ID@GDNode = null
    var scale_pGD@NODE_ID@GDNode = 0.0
    var ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode = "B: Action nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ type=</xsl:text><xsl:value-of select="$arg0"/><xsl:text>Capability::</xsl:text><xsl:value-of select="$arg0"/><xsl:text>Behavior::SetSize parameters=</xsl:text><xsl:value-of select="$arg1"/><xsl:text>,</xsl:text><xsl:value-of select="$arg0"/><xsl:text>,this.gdUtil.SceneWindowWidth() + 30,this.gdUtil.SceneWindowHeight() + 30,"
    
    func jfields_GD@NODE_ID@GDNode():
        self.nullUtil_pGD@NODE_ID@GDNode = NullUtil.getInstance_0()
        self.arrayUtil_pGD@NODE_ID@GDNode = ArrayUtil.getInstance_0()
        self.stringUtil_pGD@NODE_ID@GDNode = StringUtil.getInstance_0()
        self.tsUtil_pGD@NODE_ID@GDNode = TsUtil.getInstance_0()
        self.basicColorUtil_pGD@NODE_ID@GDNode = BasicColorUtil.getInstance_0()
        self.virtualKeyboardEventHandler_pGD@NODE_ID@GDNode = VirtualKeyboardEventHandler.getInstance_0()
        self.smallBasicColorCacheFactory_pGD@NODE_ID@GDNode = SmallBasicColorCacheFactory.getInstance_0()
        self.gameTickTimeDelayHelper_pGD@NODE_ID@GDNode = GameTickTimeDelayHelperFactory.getInstance_0()
        self.gameGlobalsFactory_pGD@NODE_ID@GDNode = GameGlobalsFactory.getInstance_0()
        self.gdStrings_pGD@NODE_ID@GDNode = GDStrings.getInstance_0()
        self.gdBehaviorUtil_pGD@NODE_ID@GDNode = GDBehaviorUtil.getInstance_0()
        self.abeClientInformation_pGD@NODE_ID@GDNode = GDGameSoftwareInfo.jget_TEMP_HACK_CLIENT_INFORMATION()
        self.gdUtil_pGD@NODE_ID@GDNode = GDUtil.getInstance_0()
        self.gameGlobals_pGD@NODE_ID@GDNode = GDGameGlobals.getInstance_0()
        self.gdExtensionGDNodes_pGD@NODE_ID@GDNode = GDExtensionGDNodes.getInstance_0()
        self.globalResources_pGD@NODE_ID@GDNode = GDGlobalsGDResources.getInstance_0()
        self.gdGlobalsObjectsFactory_pGD@NODE_ID@GDNode = GDGlobalsGDObjectsFactory.getInstance_0()
        self.globals_pGD@NODE_ID@GDNode = GD0SpecialAnimationGlobals.getInstance_0()
        self.gdObjectsFactory_pGD@NODE_ID@GDNode = GD0GDObjectsFactory.getInstance_0()
        self.imageResources_pGD@NODE_ID@GDNode = GD0SpecialAnimationImageResources.getInstance_0()
        self.resources_pGD@NODE_ID@GDNode = GD0SpecialAnimationGDResources.getInstance_0()
        self.scale_pGD@NODE_ID@GDNode = GD0LayoutUtil.getInstance_0().scale
        return self
    
    func jinit_GD@NODE_ID@GDNode_0():
        super.jinit_GDNode_1(@NODE_ID@)
        self.jfields_GD@NODE_ID@GDNode()
        if JThrowable.any_pending and JThrowable.pending != null: return self
        return self
    
    func process_0():
        super.processStats_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        while true:
            var </xsl:text><xsl:value-of select="$arg1"/><xsl:text>GDGameLayerList = self.globals_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg1"/><xsl:text>GDGameLayerList
            var size = </xsl:text><xsl:value-of select="$arg1"/><xsl:text>GDGameLayerList.size_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            var </xsl:text><xsl:value-of select="$arg1"/><xsl:text>GDGameLayer = null
            var </xsl:text><xsl:value-of select="$arg1"/><xsl:text> = null
            if true:
                var index = 0
                while (index &lt; size):
                    </xsl:text><xsl:value-of select="$arg1"/><xsl:text>GDGameLayer = </xsl:text><xsl:value-of select="$arg1"/><xsl:text>GDGameLayerList.get_1(index)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    </xsl:text><xsl:value-of select="$arg1"/><xsl:text> = </xsl:text><xsl:value-of select="$arg1"/><xsl:text>GDGameLayer.gdObject
                    </xsl:text><xsl:value-of select="$arg1"/><xsl:text>.updateSize_2((((int(self.gdUtil_pGD@NODE_ID@GDNode.SceneWindowWidth_0() + 30) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000), (((int(self.gdUtil_pGD@NODE_ID@GDNode.SceneWindowHeight_0() + 30) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000))
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    </xsl:text><xsl:value-of select="$arg1"/><xsl:text>GDGameLayer.updateSize_0()
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    </xsl:text><xsl:value-of select="$arg1"/><xsl:text>GDGameLayer.setScalable_0()
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    </xsl:text><xsl:value-of select="$arg1"/><xsl:text>GDGameLayer.updateGDObject_1(self.gdUtil_pGD@NODE_ID@GDNode.globalsGameTickTimeDelayHelper.timeDelta)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    index = J.jint(index + 1)
            if JThrowable.any_pending and JThrowable.pending != null: break
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            self.logUtil.put_4((J.jstrs(self.commonStrings.EXCEPTION_LABEL) + J.jstrs(self.ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode)), self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    
    func processIndex_1(index):
        super.processStats_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        while true:
            var </xsl:text><xsl:value-of select="$arg1"/><xsl:text>GDGameLayerList = self.globals_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg1"/><xsl:text>GDGameLayerList
            var </xsl:text><xsl:value-of select="$arg1"/><xsl:text>GDGameLayer = </xsl:text><xsl:value-of select="$arg1"/><xsl:text>GDGameLayerList.get_1(index)
            if JThrowable.any_pending and JThrowable.pending != null: break
            var </xsl:text><xsl:value-of select="$arg1"/><xsl:text> = </xsl:text><xsl:value-of select="$arg1"/><xsl:text>GDGameLayer.gdObject
            </xsl:text><xsl:value-of select="$arg1"/><xsl:text>.updateSize_2((((int(self.gdUtil_pGD@NODE_ID@GDNode.SceneWindowWidth_0() + 30) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000), (((int(self.gdUtil_pGD@NODE_ID@GDNode.SceneWindowHeight_0() + 30) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000))
            if JThrowable.any_pending and JThrowable.pending != null: break
            </xsl:text><xsl:value-of select="$arg1"/><xsl:text>GDGameLayer.updateSize_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            </xsl:text><xsl:value-of select="$arg1"/><xsl:text>GDGameLayer.setScalable_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            </xsl:text><xsl:value-of select="$arg1"/><xsl:text>GDGameLayer.updateGDObject_1(self.gdUtil_pGD@NODE_ID@GDNode.globalsGameTickTimeDelayHelper.timeDelta)
            if JThrowable.any_pending and JThrowable.pending != null: break
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            self.logUtil.put_4((J.jstrs(self.commonStrings.EXCEPTION_LABEL) + J.jstrs(self.ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode)), self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    
    func processMotion_2(motionGestureEvent, lastMotionGestureInput):
        super.processMotionStats_1(motionGestureEvent)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return process_0()
    
    func processGD_1(gameLayerArray):
        super.processGDStats_1(gameLayerArray)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        while true:
            var </xsl:text><xsl:value-of select="$arg1"/><xsl:text>GDGameLayer = gameLayerArray[8]
            var </xsl:text><xsl:value-of select="$arg1"/><xsl:text> = </xsl:text><xsl:value-of select="$arg1"/><xsl:text>GDGameLayer.gdObject
            </xsl:text><xsl:value-of select="$arg1"/><xsl:text>.updateSize_2((((int(self.gdUtil_pGD@NODE_ID@GDNode.SceneWindowWidth_0() + 30) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000), (((int(self.gdUtil_pGD@NODE_ID@GDNode.SceneWindowHeight_0() + 30) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000))
            if JThrowable.any_pending and JThrowable.pending != null: break
            </xsl:text><xsl:value-of select="$arg1"/><xsl:text>GDGameLayer.updateSize_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            </xsl:text><xsl:value-of select="$arg1"/><xsl:text>GDGameLayer.setScalable_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            </xsl:text><xsl:value-of select="$arg1"/><xsl:text>GDGameLayer.updateGDObject_1(self.gdUtil_pGD@NODE_ID@GDNode.globalsGameTickTimeDelayHelper.timeDelta)
            if JThrowable.any_pending and JThrowable.pending != null: break
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            self.logUtil.put_4((J.jstrs(self.commonStrings.EXCEPTION_LABEL) + J.jstrs(self.ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode)), self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    
    func processGDGameLayer_3(gameLayer, x, y):
        var gdObject = gameLayer.gdObject
        processGDObject_3(gdObject, x, y)
        if JThrowable.any_pending and JThrowable.pending != null: return
    
    func processGDObject_3(gdObject, x, y):
        JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
        return
</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="actions9">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:variable name="arg0" select="translate(normalize-space(parameters[1]),'&quot;','')"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>class GD@NODE_ID@GDNode extends GDNode:
    const jinterfaces_GD@NODE_ID@GDNode = " "
    const jclassname_GD@NODE_ID@GDNode = "org.allbinary.game.canvas.node.action.GD@NODE_ID@GDNode"
    var jouter = null
    static func jnew(o):
        var r = GD@NODE_ID@GDNode.new()
        r.jouter = o
        return r
    var nullUtil_pGD@NODE_ID@GDNode = null
    var arrayUtil_pGD@NODE_ID@GDNode = null
    var stringUtil_pGD@NODE_ID@GDNode = null
    var tsUtil_pGD@NODE_ID@GDNode = null
    var basicColorUtil_pGD@NODE_ID@GDNode = null
    var virtualKeyboardEventHandler_pGD@NODE_ID@GDNode = null
    var smallBasicColorCacheFactory_pGD@NODE_ID@GDNode = null
    var gameTickTimeDelayHelper_pGD@NODE_ID@GDNode = null
    var gameGlobalsFactory_pGD@NODE_ID@GDNode = null
    var gdStrings_pGD@NODE_ID@GDNode = null
    var gdBehaviorUtil_pGD@NODE_ID@GDNode = null
    var abeClientInformation_pGD@NODE_ID@GDNode = null
    var gdUtil_pGD@NODE_ID@GDNode = null
    var gameGlobals_pGD@NODE_ID@GDNode = null
    var gdExtensionGDNodes_pGD@NODE_ID@GDNode = null
    var globalResources_pGD@NODE_ID@GDNode = null
    var gdGlobalsObjectsFactory_pGD@NODE_ID@GDNode = null
    var globals_pGD@NODE_ID@GDNode = null
    var gdObjectsFactory_pGD@NODE_ID@GDNode = null
    var imageResources_pGD@NODE_ID@GDNode = null
    var resources_pGD@NODE_ID@GDNode = null
    var scale_pGD@NODE_ID@GDNode = 0.0
    var ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode = "B: Action nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ type=SetX parameters=</xsl:text><xsl:value-of select="$arg0"/><xsl:text>,+,75,"
    
    func jfields_GD@NODE_ID@GDNode():
        self.nullUtil_pGD@NODE_ID@GDNode = NullUtil.getInstance_0()
        self.arrayUtil_pGD@NODE_ID@GDNode = ArrayUtil.getInstance_0()
        self.stringUtil_pGD@NODE_ID@GDNode = StringUtil.getInstance_0()
        self.tsUtil_pGD@NODE_ID@GDNode = TsUtil.getInstance_0()
        self.basicColorUtil_pGD@NODE_ID@GDNode = BasicColorUtil.getInstance_0()
        self.virtualKeyboardEventHandler_pGD@NODE_ID@GDNode = VirtualKeyboardEventHandler.getInstance_0()
        self.smallBasicColorCacheFactory_pGD@NODE_ID@GDNode = SmallBasicColorCacheFactory.getInstance_0()
        self.gameTickTimeDelayHelper_pGD@NODE_ID@GDNode = GameTickTimeDelayHelperFactory.getInstance_0()
        self.gameGlobalsFactory_pGD@NODE_ID@GDNode = GameGlobalsFactory.getInstance_0()
        self.gdStrings_pGD@NODE_ID@GDNode = GDStrings.getInstance_0()
        self.gdBehaviorUtil_pGD@NODE_ID@GDNode = GDBehaviorUtil.getInstance_0()
        self.abeClientInformation_pGD@NODE_ID@GDNode = GDGameSoftwareInfo.jget_TEMP_HACK_CLIENT_INFORMATION()
        self.gdUtil_pGD@NODE_ID@GDNode = GDUtil.getInstance_0()
        self.gameGlobals_pGD@NODE_ID@GDNode = GDGameGlobals.getInstance_0()
        self.gdExtensionGDNodes_pGD@NODE_ID@GDNode = GDExtensionGDNodes.getInstance_0()
        self.globalResources_pGD@NODE_ID@GDNode = GDGlobalsGDResources.getInstance_0()
        self.gdGlobalsObjectsFactory_pGD@NODE_ID@GDNode = GDGlobalsGDObjectsFactory.getInstance_0()
        self.globals_pGD@NODE_ID@GDNode = GD0SpecialAnimationGlobals.getInstance_0()
        self.gdObjectsFactory_pGD@NODE_ID@GDNode = GD0GDObjectsFactory.getInstance_0()
        self.imageResources_pGD@NODE_ID@GDNode = GD0SpecialAnimationImageResources.getInstance_0()
        self.resources_pGD@NODE_ID@GDNode = GD0SpecialAnimationGDResources.getInstance_0()
        self.scale_pGD@NODE_ID@GDNode = GD0LayoutUtil.getInstance_0().scale
        return self
    
    func jinit_GD@NODE_ID@GDNode_0():
        super.jinit_GDNode_1(@NODE_ID@)
        self.jfields_GD@NODE_ID@GDNode()
        if JThrowable.any_pending and JThrowable.pending != null: return self
        return self
    
    func process_0():
        var result = true
        while true:
            var gameLayerArray = self.gameGlobals_pGD@NODE_ID@GDNode.tempGameLayerArray
            var </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayerList = self.globals_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayerList
            var size2 = </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayerList.size_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            var </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer = null
            var </xsl:text><xsl:value-of select="$arg0"/><xsl:text> = null
            if true:
                var index2 = 0
                while (index2 &lt; size2):
                    </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer = </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayerList.get_1(index2)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    </xsl:text><xsl:value-of select="$arg0"/><xsl:text> = </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer.gdObject
                    </xsl:text><xsl:value-of select="$arg0"/><xsl:text>.setX_1_int((((int(</xsl:text><xsl:value-of select="$arg0"/><xsl:text>.xP + 75) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000))
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer.updatePosition_0()
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    index2 = J.jint(index2 + 1)
            if JThrowable.any_pending and JThrowable.pending != null: break
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            self.logUtil.put_4((J.jstrs(self.commonStrings.EXCEPTION_LABEL) + J.jstrs(self.ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode)), self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return result
    
    func processMotion_2(motionGestureEvent, lastMotionGestureInput):
        super.processMotionStats_1(motionGestureEvent)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return process_0()
    
    func processGD_1(gameLayerArray):
        while true:
            var </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer = gameLayerArray[19]
            var </xsl:text><xsl:value-of select="$arg0"/><xsl:text> = </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer.gdObject
            </xsl:text><xsl:value-of select="$arg0"/><xsl:text>.setX_1_int((((int(</xsl:text><xsl:value-of select="$arg0"/><xsl:text>.xP + 75) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000))
            if JThrowable.any_pending and JThrowable.pending != null: break
            </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer.updatePosition_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            self.logUtil.put_4((J.jstrs(self.commonStrings.EXCEPTION_LABEL) + J.jstrs(self.ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode)), self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    
    func processGDGameLayer_3(gameLayer, x, y):
        var gdObject = gameLayer.gdObject
        processGDObject_3(gdObject, x, y)
        if JThrowable.any_pending and JThrowable.pending != null: return
    
    func processGDObject_3(gdObject, x, y):
        gdObject.setX_1_int(x)
        if JThrowable.any_pending and JThrowable.pending != null: return
</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="actions10">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:variable name="arg0" select="translate(normalize-space(parameters[1]),'&quot;','')"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>class GD@NODE_ID@GDNode extends GDNode:
    const jinterfaces_GD@NODE_ID@GDNode = " "
    const jclassname_GD@NODE_ID@GDNode = "org.allbinary.game.canvas.node.action.GD@NODE_ID@GDNode"
    var jouter = null
    static func jnew(o):
        var r = GD@NODE_ID@GDNode.new()
        r.jouter = o
        return r
    var nullUtil_pGD@NODE_ID@GDNode = null
    var arrayUtil_pGD@NODE_ID@GDNode = null
    var stringUtil_pGD@NODE_ID@GDNode = null
    var tsUtil_pGD@NODE_ID@GDNode = null
    var basicColorUtil_pGD@NODE_ID@GDNode = null
    var virtualKeyboardEventHandler_pGD@NODE_ID@GDNode = null
    var smallBasicColorCacheFactory_pGD@NODE_ID@GDNode = null
    var gameTickTimeDelayHelper_pGD@NODE_ID@GDNode = null
    var gameGlobalsFactory_pGD@NODE_ID@GDNode = null
    var gdStrings_pGD@NODE_ID@GDNode = null
    var gdBehaviorUtil_pGD@NODE_ID@GDNode = null
    var abeClientInformation_pGD@NODE_ID@GDNode = null
    var gdUtil_pGD@NODE_ID@GDNode = null
    var gameGlobals_pGD@NODE_ID@GDNode = null
    var gdExtensionGDNodes_pGD@NODE_ID@GDNode = null
    var globalResources_pGD@NODE_ID@GDNode = null
    var gdGlobalsObjectsFactory_pGD@NODE_ID@GDNode = null
    var globals_pGD@NODE_ID@GDNode = null
    var gdObjectsFactory_pGD@NODE_ID@GDNode = null
    var imageResources_pGD@NODE_ID@GDNode = null
    var resources_pGD@NODE_ID@GDNode = null
    var scale_pGD@NODE_ID@GDNode = 0.0
    var ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode = "B: Action nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ type=ModVarGlobalTxt parameters=</xsl:text><xsl:value-of select="$arg0"/><xsl:text>,=,w,"
    var __W_pGD@NODE_ID@GDNode = "w"
    
    func jfields_GD@NODE_ID@GDNode():
        self.nullUtil_pGD@NODE_ID@GDNode = NullUtil.getInstance_0()
        self.arrayUtil_pGD@NODE_ID@GDNode = ArrayUtil.getInstance_0()
        self.stringUtil_pGD@NODE_ID@GDNode = StringUtil.getInstance_0()
        self.tsUtil_pGD@NODE_ID@GDNode = TsUtil.getInstance_0()
        self.basicColorUtil_pGD@NODE_ID@GDNode = BasicColorUtil.getInstance_0()
        self.virtualKeyboardEventHandler_pGD@NODE_ID@GDNode = VirtualKeyboardEventHandler.getInstance_0()
        self.smallBasicColorCacheFactory_pGD@NODE_ID@GDNode = SmallBasicColorCacheFactory.getInstance_0()
        self.gameTickTimeDelayHelper_pGD@NODE_ID@GDNode = GameTickTimeDelayHelperFactory.getInstance_0()
        self.gameGlobalsFactory_pGD@NODE_ID@GDNode = GameGlobalsFactory.getInstance_0()
        self.gdStrings_pGD@NODE_ID@GDNode = GDStrings.getInstance_0()
        self.gdBehaviorUtil_pGD@NODE_ID@GDNode = GDBehaviorUtil.getInstance_0()
        self.abeClientInformation_pGD@NODE_ID@GDNode = GDGameSoftwareInfo.jget_TEMP_HACK_CLIENT_INFORMATION()
        self.gdUtil_pGD@NODE_ID@GDNode = GDUtil.getInstance_0()
        self.gameGlobals_pGD@NODE_ID@GDNode = GDGameGlobals.getInstance_0()
        self.gdExtensionGDNodes_pGD@NODE_ID@GDNode = GDExtensionGDNodes.getInstance_0()
        self.globalResources_pGD@NODE_ID@GDNode = GDGlobalsGDResources.getInstance_0()
        self.gdGlobalsObjectsFactory_pGD@NODE_ID@GDNode = GDGlobalsGDObjectsFactory.getInstance_0()
        self.globals_pGD@NODE_ID@GDNode = GD0SpecialAnimationGlobals.getInstance_0()
        self.gdObjectsFactory_pGD@NODE_ID@GDNode = GD0GDObjectsFactory.getInstance_0()
        self.imageResources_pGD@NODE_ID@GDNode = GD0SpecialAnimationImageResources.getInstance_0()
        self.resources_pGD@NODE_ID@GDNode = GD0SpecialAnimationGDResources.getInstance_0()
        self.scale_pGD@NODE_ID@GDNode = GD0LayoutUtil.getInstance_0().scale
        return self
    
    func jinit_GD@NODE_ID@GDNode_0():
        super.jinit_GDNode_1(@NODE_ID@)
        self.jfields_GD@NODE_ID@GDNode()
        if JThrowable.any_pending and JThrowable.pending != null: return self
        return self
    
    func process_0():
        super.processStats_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        self.gameGlobals_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text> = self.__W_pGD@NODE_ID@GDNode
        return true
    
    func processMotion_2(motionGestureEvent, lastMotionGestureInput):
        super.processMotionStats_1(motionGestureEvent)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return process_0()
    
    func processGD_1(gameLayerArray):
        while true:
            self.gameGlobals_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text> = "w"
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            self.logUtil.put_4((J.jstrs(self.commonStrings.EXCEPTION_LABEL) + J.jstrs(self.ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode)), self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    
    func processGDGameLayer_3(gameLayer, x, y):
        var gdObject = gameLayer.gdObject
        processGDObject_3(gdObject, x, y)
        if JThrowable.any_pending and JThrowable.pending != null: return
    
    func processGDObject_3(gdObject, x, y):
        JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
        return
</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="actions11">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:variable name="arg0" select="translate(normalize-space(parameters[1]),'&quot;','')"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>class GD@NODE_ID@GDNode extends GDNode:
    const jinterfaces_GD@NODE_ID@GDNode = " "
    const jclassname_GD@NODE_ID@GDNode = "org.allbinary.game.canvas.node.action.GD@NODE_ID@GDNode"
    var jouter = null
    static func jnew(o):
        var r = GD@NODE_ID@GDNode.new()
        r.jouter = o
        return r
    var nullUtil_pGD@NODE_ID@GDNode = null
    var arrayUtil_pGD@NODE_ID@GDNode = null
    var stringUtil_pGD@NODE_ID@GDNode = null
    var tsUtil_pGD@NODE_ID@GDNode = null
    var basicColorUtil_pGD@NODE_ID@GDNode = null
    var virtualKeyboardEventHandler_pGD@NODE_ID@GDNode = null
    var smallBasicColorCacheFactory_pGD@NODE_ID@GDNode = null
    var gameTickTimeDelayHelper_pGD@NODE_ID@GDNode = null
    var gameGlobalsFactory_pGD@NODE_ID@GDNode = null
    var gdStrings_pGD@NODE_ID@GDNode = null
    var gdBehaviorUtil_pGD@NODE_ID@GDNode = null
    var abeClientInformation_pGD@NODE_ID@GDNode = null
    var gdUtil_pGD@NODE_ID@GDNode = null
    var gameGlobals_pGD@NODE_ID@GDNode = null
    var gdExtensionGDNodes_pGD@NODE_ID@GDNode = null
    var globalResources_pGD@NODE_ID@GDNode = null
    var gdGlobalsObjectsFactory_pGD@NODE_ID@GDNode = null
    var globals_pGD@NODE_ID@GDNode = null
    var gdObjectsFactory_pGD@NODE_ID@GDNode = null
    var imageResources_pGD@NODE_ID@GDNode = null
    var resources_pGD@NODE_ID@GDNode = null
    var scale_pGD@NODE_ID@GDNode = 0.0
    var ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode = "B: Action nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ type=ModVarGlobalTxt parameters=</xsl:text><xsl:value-of select="$arg0"/><xsl:text>,=,d,"
    var __D_pGD@NODE_ID@GDNode = "d"
    
    func jfields_GD@NODE_ID@GDNode():
        self.nullUtil_pGD@NODE_ID@GDNode = NullUtil.getInstance_0()
        self.arrayUtil_pGD@NODE_ID@GDNode = ArrayUtil.getInstance_0()
        self.stringUtil_pGD@NODE_ID@GDNode = StringUtil.getInstance_0()
        self.tsUtil_pGD@NODE_ID@GDNode = TsUtil.getInstance_0()
        self.basicColorUtil_pGD@NODE_ID@GDNode = BasicColorUtil.getInstance_0()
        self.virtualKeyboardEventHandler_pGD@NODE_ID@GDNode = VirtualKeyboardEventHandler.getInstance_0()
        self.smallBasicColorCacheFactory_pGD@NODE_ID@GDNode = SmallBasicColorCacheFactory.getInstance_0()
        self.gameTickTimeDelayHelper_pGD@NODE_ID@GDNode = GameTickTimeDelayHelperFactory.getInstance_0()
        self.gameGlobalsFactory_pGD@NODE_ID@GDNode = GameGlobalsFactory.getInstance_0()
        self.gdStrings_pGD@NODE_ID@GDNode = GDStrings.getInstance_0()
        self.gdBehaviorUtil_pGD@NODE_ID@GDNode = GDBehaviorUtil.getInstance_0()
        self.abeClientInformation_pGD@NODE_ID@GDNode = GDGameSoftwareInfo.jget_TEMP_HACK_CLIENT_INFORMATION()
        self.gdUtil_pGD@NODE_ID@GDNode = GDUtil.getInstance_0()
        self.gameGlobals_pGD@NODE_ID@GDNode = GDGameGlobals.getInstance_0()
        self.gdExtensionGDNodes_pGD@NODE_ID@GDNode = GDExtensionGDNodes.getInstance_0()
        self.globalResources_pGD@NODE_ID@GDNode = GDGlobalsGDResources.getInstance_0()
        self.gdGlobalsObjectsFactory_pGD@NODE_ID@GDNode = GDGlobalsGDObjectsFactory.getInstance_0()
        self.globals_pGD@NODE_ID@GDNode = GD0SpecialAnimationGlobals.getInstance_0()
        self.gdObjectsFactory_pGD@NODE_ID@GDNode = GD0GDObjectsFactory.getInstance_0()
        self.imageResources_pGD@NODE_ID@GDNode = GD0SpecialAnimationImageResources.getInstance_0()
        self.resources_pGD@NODE_ID@GDNode = GD0SpecialAnimationGDResources.getInstance_0()
        self.scale_pGD@NODE_ID@GDNode = GD0LayoutUtil.getInstance_0().scale
        return self
    
    func jinit_GD@NODE_ID@GDNode_0():
        super.jinit_GDNode_1(@NODE_ID@)
        self.jfields_GD@NODE_ID@GDNode()
        if JThrowable.any_pending and JThrowable.pending != null: return self
        return self
    
    func process_0():
        super.processStats_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        self.gameGlobals_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text> = self.__D_pGD@NODE_ID@GDNode
        return true
    
    func processMotion_2(motionGestureEvent, lastMotionGestureInput):
        super.processMotionStats_1(motionGestureEvent)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return process_0()
    
    func processGD_1(gameLayerArray):
        while true:
            self.gameGlobals_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text> = "d"
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            self.logUtil.put_4((J.jstrs(self.commonStrings.EXCEPTION_LABEL) + J.jstrs(self.ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode)), self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    
    func processGDGameLayer_3(gameLayer, x, y):
        var gdObject = gameLayer.gdObject
        processGDObject_3(gdObject, x, y)
        if JThrowable.any_pending and JThrowable.pending != null: return
    
    func processGDObject_3(gdObject, x, y):
        JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
        return
</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="actions12">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:variable name="arg0" select="translate(normalize-space(parameters[1]),'&quot;','')"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>class GD@NODE_ID@GDNode extends GDNode:
    const jinterfaces_GD@NODE_ID@GDNode = " "
    const jclassname_GD@NODE_ID@GDNode = "org.allbinary.game.canvas.node.action.GD@NODE_ID@GDNode"
    var jouter = null
    static func jnew(o):
        var r = GD@NODE_ID@GDNode.new()
        r.jouter = o
        return r
    var nullUtil_pGD@NODE_ID@GDNode = null
    var arrayUtil_pGD@NODE_ID@GDNode = null
    var stringUtil_pGD@NODE_ID@GDNode = null
    var tsUtil_pGD@NODE_ID@GDNode = null
    var basicColorUtil_pGD@NODE_ID@GDNode = null
    var virtualKeyboardEventHandler_pGD@NODE_ID@GDNode = null
    var smallBasicColorCacheFactory_pGD@NODE_ID@GDNode = null
    var gameTickTimeDelayHelper_pGD@NODE_ID@GDNode = null
    var gameGlobalsFactory_pGD@NODE_ID@GDNode = null
    var gdStrings_pGD@NODE_ID@GDNode = null
    var gdBehaviorUtil_pGD@NODE_ID@GDNode = null
    var abeClientInformation_pGD@NODE_ID@GDNode = null
    var gdUtil_pGD@NODE_ID@GDNode = null
    var gameGlobals_pGD@NODE_ID@GDNode = null
    var gdExtensionGDNodes_pGD@NODE_ID@GDNode = null
    var globalResources_pGD@NODE_ID@GDNode = null
    var gdGlobalsObjectsFactory_pGD@NODE_ID@GDNode = null
    var globals_pGD@NODE_ID@GDNode = null
    var gdObjectsFactory_pGD@NODE_ID@GDNode = null
    var imageResources_pGD@NODE_ID@GDNode = null
    var resources_pGD@NODE_ID@GDNode = null
    var scale_pGD@NODE_ID@GDNode = 0.0
    var ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode = "B: Action nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ type=SetNumberVariable parameters=</xsl:text><xsl:value-of select="$arg0"/><xsl:text>,=,gameTickTimeDelayHelper.startTime,"
    
    func jfields_GD@NODE_ID@GDNode():
        self.nullUtil_pGD@NODE_ID@GDNode = NullUtil.getInstance_0()
        self.arrayUtil_pGD@NODE_ID@GDNode = ArrayUtil.getInstance_0()
        self.stringUtil_pGD@NODE_ID@GDNode = StringUtil.getInstance_0()
        self.tsUtil_pGD@NODE_ID@GDNode = TsUtil.getInstance_0()
        self.basicColorUtil_pGD@NODE_ID@GDNode = BasicColorUtil.getInstance_0()
        self.virtualKeyboardEventHandler_pGD@NODE_ID@GDNode = VirtualKeyboardEventHandler.getInstance_0()
        self.smallBasicColorCacheFactory_pGD@NODE_ID@GDNode = SmallBasicColorCacheFactory.getInstance_0()
        self.gameTickTimeDelayHelper_pGD@NODE_ID@GDNode = GameTickTimeDelayHelperFactory.getInstance_0()
        self.gameGlobalsFactory_pGD@NODE_ID@GDNode = GameGlobalsFactory.getInstance_0()
        self.gdStrings_pGD@NODE_ID@GDNode = GDStrings.getInstance_0()
        self.gdBehaviorUtil_pGD@NODE_ID@GDNode = GDBehaviorUtil.getInstance_0()
        self.abeClientInformation_pGD@NODE_ID@GDNode = GDGameSoftwareInfo.jget_TEMP_HACK_CLIENT_INFORMATION()
        self.gdUtil_pGD@NODE_ID@GDNode = GDUtil.getInstance_0()
        self.gameGlobals_pGD@NODE_ID@GDNode = GDGameGlobals.getInstance_0()
        self.gdExtensionGDNodes_pGD@NODE_ID@GDNode = GDExtensionGDNodes.getInstance_0()
        self.globalResources_pGD@NODE_ID@GDNode = GDGlobalsGDResources.getInstance_0()
        self.gdGlobalsObjectsFactory_pGD@NODE_ID@GDNode = GDGlobalsGDObjectsFactory.getInstance_0()
        self.globals_pGD@NODE_ID@GDNode = GD0SpecialAnimationGlobals.getInstance_0()
        self.gdObjectsFactory_pGD@NODE_ID@GDNode = GD0GDObjectsFactory.getInstance_0()
        self.imageResources_pGD@NODE_ID@GDNode = GD0SpecialAnimationImageResources.getInstance_0()
        self.resources_pGD@NODE_ID@GDNode = GD0SpecialAnimationGDResources.getInstance_0()
        self.scale_pGD@NODE_ID@GDNode = GD0LayoutUtil.getInstance_0().scale
        return self
    
    func jinit_GD@NODE_ID@GDNode_0():
        super.jinit_GDNode_1(@NODE_ID@)
        self.jfields_GD@NODE_ID@GDNode()
        if JThrowable.any_pending and JThrowable.pending != null: return self
        return self
    
    func process_0():
        super.processStats_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        var gameLayerArray = self.gameGlobals_pGD@NODE_ID@GDNode.tempGameLayerArray
        self.gameGlobals_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text> = self.gameTickTimeDelayHelper_pGD@NODE_ID@GDNode.startTime
        return true
    
    func processMotion_2(motionGestureEvent, lastMotionGestureInput):
        super.processMotionStats_1(motionGestureEvent)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return process_0()
    
    func processGD_1(gameLayerArray):
        while true:
            self.gameGlobals_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text> = self.gameTickTimeDelayHelper_pGD@NODE_ID@GDNode.startTime
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            self.logUtil.put_4((J.jstrs(self.commonStrings.EXCEPTION_LABEL) + J.jstrs(self.ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode)), self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    
    func processGDGameLayer_3(gameLayer, x, y):
        var gdObject = gameLayer.gdObject
        processGDObject_3(gdObject, x, y)
        if JThrowable.any_pending and JThrowable.pending != null: return
    
    func processGDObject_3(gdObject, x, y):
        JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
        return
</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="actions13">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:variable name="arg0" select="translate(normalize-space(parameters[1]),'&quot;','')"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>class GD@NODE_ID@GDNode extends GDNode:
    const jinterfaces_GD@NODE_ID@GDNode = " "
    const jclassname_GD@NODE_ID@GDNode = "org.allbinary.game.canvas.node.action.GD@NODE_ID@GDNode"
    var jouter = null
    static func jnew(o):
        var r = GD@NODE_ID@GDNode.new()
        r.jouter = o
        return r
    var nullUtil_pGD@NODE_ID@GDNode = null
    var arrayUtil_pGD@NODE_ID@GDNode = null
    var stringUtil_pGD@NODE_ID@GDNode = null
    var tsUtil_pGD@NODE_ID@GDNode = null
    var basicColorUtil_pGD@NODE_ID@GDNode = null
    var virtualKeyboardEventHandler_pGD@NODE_ID@GDNode = null
    var smallBasicColorCacheFactory_pGD@NODE_ID@GDNode = null
    var gameTickTimeDelayHelper_pGD@NODE_ID@GDNode = null
    var gameGlobalsFactory_pGD@NODE_ID@GDNode = null
    var gdStrings_pGD@NODE_ID@GDNode = null
    var gdBehaviorUtil_pGD@NODE_ID@GDNode = null
    var abeClientInformation_pGD@NODE_ID@GDNode = null
    var gdUtil_pGD@NODE_ID@GDNode = null
    var gameGlobals_pGD@NODE_ID@GDNode = null
    var gdExtensionGDNodes_pGD@NODE_ID@GDNode = null
    var globalResources_pGD@NODE_ID@GDNode = null
    var gdGlobalsObjectsFactory_pGD@NODE_ID@GDNode = null
    var globals_pGD@NODE_ID@GDNode = null
    var gdObjectsFactory_pGD@NODE_ID@GDNode = null
    var imageResources_pGD@NODE_ID@GDNode = null
    var resources_pGD@NODE_ID@GDNode = null
    var scale_pGD@NODE_ID@GDNode = 0.0
    var ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode = "B: Action nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ type=SetX parameters=</xsl:text><xsl:value-of select="$arg0"/><xsl:text>,=,this.gdUtil.SceneWindowWidth() - </xsl:text><xsl:value-of select="$arg0"/><xsl:text>.Width(null),"
    
    func jfields_GD@NODE_ID@GDNode():
        self.nullUtil_pGD@NODE_ID@GDNode = NullUtil.getInstance_0()
        self.arrayUtil_pGD@NODE_ID@GDNode = ArrayUtil.getInstance_0()
        self.stringUtil_pGD@NODE_ID@GDNode = StringUtil.getInstance_0()
        self.tsUtil_pGD@NODE_ID@GDNode = TsUtil.getInstance_0()
        self.basicColorUtil_pGD@NODE_ID@GDNode = BasicColorUtil.getInstance_0()
        self.virtualKeyboardEventHandler_pGD@NODE_ID@GDNode = VirtualKeyboardEventHandler.getInstance_0()
        self.smallBasicColorCacheFactory_pGD@NODE_ID@GDNode = SmallBasicColorCacheFactory.getInstance_0()
        self.gameTickTimeDelayHelper_pGD@NODE_ID@GDNode = GameTickTimeDelayHelperFactory.getInstance_0()
        self.gameGlobalsFactory_pGD@NODE_ID@GDNode = GameGlobalsFactory.getInstance_0()
        self.gdStrings_pGD@NODE_ID@GDNode = GDStrings.getInstance_0()
        self.gdBehaviorUtil_pGD@NODE_ID@GDNode = GDBehaviorUtil.getInstance_0()
        self.abeClientInformation_pGD@NODE_ID@GDNode = GDGameSoftwareInfo.jget_TEMP_HACK_CLIENT_INFORMATION()
        self.gdUtil_pGD@NODE_ID@GDNode = GDUtil.getInstance_0()
        self.gameGlobals_pGD@NODE_ID@GDNode = GDGameGlobals.getInstance_0()
        self.gdExtensionGDNodes_pGD@NODE_ID@GDNode = GDExtensionGDNodes.getInstance_0()
        self.globalResources_pGD@NODE_ID@GDNode = GDGlobalsGDResources.getInstance_0()
        self.gdGlobalsObjectsFactory_pGD@NODE_ID@GDNode = GDGlobalsGDObjectsFactory.getInstance_0()
        self.globals_pGD@NODE_ID@GDNode = GD0SpecialAnimationGlobals.getInstance_0()
        self.gdObjectsFactory_pGD@NODE_ID@GDNode = GD0GDObjectsFactory.getInstance_0()
        self.imageResources_pGD@NODE_ID@GDNode = GD0SpecialAnimationImageResources.getInstance_0()
        self.resources_pGD@NODE_ID@GDNode = GD0SpecialAnimationGDResources.getInstance_0()
        self.scale_pGD@NODE_ID@GDNode = GD0LayoutUtil.getInstance_0().scale
        return self
    
    func jinit_GD@NODE_ID@GDNode_0():
        super.jinit_GDNode_1(@NODE_ID@)
        self.jfields_GD@NODE_ID@GDNode()
        if JThrowable.any_pending and JThrowable.pending != null: return self
        return self
    
    func process_0():
        var result = true
        while true:
            var gameLayerArray = self.gameGlobals_pGD@NODE_ID@GDNode.tempGameLayerArray
            var </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayerList = self.globals_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayerList
            var size2 = </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayerList.size_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            var </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer = null
            var </xsl:text><xsl:value-of select="$arg0"/><xsl:text> = null
            if true:
                var index2 = 0
                while (index2 &lt; size2):
                    </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer = </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayerList.get_1(index2)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    </xsl:text><xsl:value-of select="$arg0"/><xsl:text> = </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer.gdObject
                    </xsl:text><xsl:value-of select="$arg0"/><xsl:text>.setX_1_int((((int(self.gdUtil_pGD@NODE_ID@GDNode.SceneWindowWidth_0() - </xsl:text><xsl:value-of select="$arg0"/><xsl:text>.Width_1(null)) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000))
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer.updatePosition_0()
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    index2 = J.jint(index2 + 1)
            if JThrowable.any_pending and JThrowable.pending != null: break
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            self.logUtil.put_4((J.jstrs(self.commonStrings.EXCEPTION_LABEL) + J.jstrs(self.ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode)), self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return result
    
    func processMotion_2(motionGestureEvent, lastMotionGestureInput):
        super.processMotionStats_1(motionGestureEvent)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return process_0()
    
    func processGD_1(gameLayerArray):
        while true:
            var </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayerList = self.globals_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayerList
            if (</xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayerList.size_0() == 0):
                return false
            if JThrowable.any_pending and JThrowable.pending != null: break
            var </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer = </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayerList.get_1(0)
            if JThrowable.any_pending and JThrowable.pending != null: break
            var </xsl:text><xsl:value-of select="$arg0"/><xsl:text> = </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer.gdObject
            </xsl:text><xsl:value-of select="$arg0"/><xsl:text>.setX_1_int((((int(self.gdUtil_pGD@NODE_ID@GDNode.SceneWindowWidth_0() - </xsl:text><xsl:value-of select="$arg0"/><xsl:text>.Width_1(null)) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000))
            if JThrowable.any_pending and JThrowable.pending != null: break
            </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer.updatePosition_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            self.logUtil.put_4((J.jstrs(self.commonStrings.EXCEPTION_LABEL) + J.jstrs(self.ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode)), self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    
    func processGDGameLayer_3(gameLayer, x, y):
        var gdObject = gameLayer.gdObject
        processGDObject_3(gdObject, x, y)
        if JThrowable.any_pending and JThrowable.pending != null: return
    
    func processGDObject_3(gdObject, x, y):
        gdObject.setX_1_int(x)
        if JThrowable.any_pending and JThrowable.pending != null: return
</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="actions14">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:variable name="arg0" select="translate(normalize-space(parameters[2]),'&quot;','')"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>class GD@NODE_ID@GDNode extends GDNode:
    const jinterfaces_GD@NODE_ID@GDNode = " "
    const jclassname_GD@NODE_ID@GDNode = "org.allbinary.game.canvas.node.action.GD@NODE_ID@GDNode"
    var jouter = null
    static func jnew(o):
        var r = GD@NODE_ID@GDNode.new()
        r.jouter = o
        return r
    var nullUtil_pGD@NODE_ID@GDNode = null
    var arrayUtil_pGD@NODE_ID@GDNode = null
    var stringUtil_pGD@NODE_ID@GDNode = null
    var tsUtil_pGD@NODE_ID@GDNode = null
    var basicColorUtil_pGD@NODE_ID@GDNode = null
    var virtualKeyboardEventHandler_pGD@NODE_ID@GDNode = null
    var smallBasicColorCacheFactory_pGD@NODE_ID@GDNode = null
    var gameTickTimeDelayHelper_pGD@NODE_ID@GDNode = null
    var gameGlobalsFactory_pGD@NODE_ID@GDNode = null
    var gdStrings_pGD@NODE_ID@GDNode = null
    var gdBehaviorUtil_pGD@NODE_ID@GDNode = null
    var abeClientInformation_pGD@NODE_ID@GDNode = null
    var gdUtil_pGD@NODE_ID@GDNode = null
    var gameGlobals_pGD@NODE_ID@GDNode = null
    var gdExtensionGDNodes_pGD@NODE_ID@GDNode = null
    var globalResources_pGD@NODE_ID@GDNode = null
    var gdGlobalsObjectsFactory_pGD@NODE_ID@GDNode = null
    var globals_pGD@NODE_ID@GDNode = null
    var gdObjectsFactory_pGD@NODE_ID@GDNode = null
    var imageResources_pGD@NODE_ID@GDNode = null
    var resources_pGD@NODE_ID@GDNode = null
    var scale_pGD@NODE_ID@GDNode = 0.0
    var ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode = "B: Action nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ type=HideLayer parameters=,</xsl:text><xsl:value-of select="$arg0"/><xsl:text>,"
    
    func jfields_GD@NODE_ID@GDNode():
        self.nullUtil_pGD@NODE_ID@GDNode = NullUtil.getInstance_0()
        self.arrayUtil_pGD@NODE_ID@GDNode = ArrayUtil.getInstance_0()
        self.stringUtil_pGD@NODE_ID@GDNode = StringUtil.getInstance_0()
        self.tsUtil_pGD@NODE_ID@GDNode = TsUtil.getInstance_0()
        self.basicColorUtil_pGD@NODE_ID@GDNode = BasicColorUtil.getInstance_0()
        self.virtualKeyboardEventHandler_pGD@NODE_ID@GDNode = VirtualKeyboardEventHandler.getInstance_0()
        self.smallBasicColorCacheFactory_pGD@NODE_ID@GDNode = SmallBasicColorCacheFactory.getInstance_0()
        self.gameTickTimeDelayHelper_pGD@NODE_ID@GDNode = GameTickTimeDelayHelperFactory.getInstance_0()
        self.gameGlobalsFactory_pGD@NODE_ID@GDNode = GameGlobalsFactory.getInstance_0()
        self.gdStrings_pGD@NODE_ID@GDNode = GDStrings.getInstance_0()
        self.gdBehaviorUtil_pGD@NODE_ID@GDNode = GDBehaviorUtil.getInstance_0()
        self.abeClientInformation_pGD@NODE_ID@GDNode = GDGameSoftwareInfo.jget_TEMP_HACK_CLIENT_INFORMATION()
        self.gdUtil_pGD@NODE_ID@GDNode = GDUtil.getInstance_0()
        self.gameGlobals_pGD@NODE_ID@GDNode = GDGameGlobals.getInstance_0()
        self.gdExtensionGDNodes_pGD@NODE_ID@GDNode = GDExtensionGDNodes.getInstance_0()
        self.globalResources_pGD@NODE_ID@GDNode = GDGlobalsGDResources.getInstance_0()
        self.gdGlobalsObjectsFactory_pGD@NODE_ID@GDNode = GDGlobalsGDObjectsFactory.getInstance_0()
        self.globals_pGD@NODE_ID@GDNode = GD0SpecialAnimationGlobals.getInstance_0()
        self.gdObjectsFactory_pGD@NODE_ID@GDNode = GD0GDObjectsFactory.getInstance_0()
        self.imageResources_pGD@NODE_ID@GDNode = GD0SpecialAnimationImageResources.getInstance_0()
        self.resources_pGD@NODE_ID@GDNode = GD0SpecialAnimationGDResources.getInstance_0()
        self.scale_pGD@NODE_ID@GDNode = GD0LayoutUtil.getInstance_0().scale
        return self
    
    func jinit_GD@NODE_ID@GDNode_0():
        super.jinit_GDNode_1(@NODE_ID@)
        self.jfields_GD@NODE_ID@GDNode()
        if JThrowable.any_pending and JThrowable.pending != null: return self
        return self
    
    func process_0():
        super.processStats_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    
    func processMotion_2(motionGestureEvent, lastMotionGestureInput):
        super.processMotionStats_1(motionGestureEvent)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return process_0()
    
    func processGD_1(gameLayerArray):
        super.processGDStats_1(gameLayerArray)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        while true:
            var jreturnN197327 = process_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            return jreturnN197327
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            self.logUtil.put_4((J.jstrs(self.commonStrings.EXCEPTION_LABEL) + J.jstrs(self.ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode)), self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    
    func processGDGameLayer_3(gameLayer, x, y):
        var gdObject = gameLayer.gdObject
        processGDObject_3(gdObject, x, y)
        if JThrowable.any_pending and JThrowable.pending != null: return
    
    func processGDObject_3(gdObject, x, y):
        JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
        return
</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="actions15">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:variable name="arg0" select="translate(normalize-space(parameters[1]),'&quot;','')"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>class GD@NODE_ID@GDNode extends GDNode:
    const jinterfaces_GD@NODE_ID@GDNode = " "
    const jclassname_GD@NODE_ID@GDNode = "org.allbinary.game.canvas.node.action.GD@NODE_ID@GDNode"
    var jouter = null
    static func jnew(o):
        var r = GD@NODE_ID@GDNode.new()
        r.jouter = o
        return r
    var nullUtil_pGD@NODE_ID@GDNode = null
    var arrayUtil_pGD@NODE_ID@GDNode = null
    var stringUtil_pGD@NODE_ID@GDNode = null
    var tsUtil_pGD@NODE_ID@GDNode = null
    var basicColorUtil_pGD@NODE_ID@GDNode = null
    var virtualKeyboardEventHandler_pGD@NODE_ID@GDNode = null
    var smallBasicColorCacheFactory_pGD@NODE_ID@GDNode = null
    var gameTickTimeDelayHelper_pGD@NODE_ID@GDNode = null
    var gameGlobalsFactory_pGD@NODE_ID@GDNode = null
    var gdStrings_pGD@NODE_ID@GDNode = null
    var gdBehaviorUtil_pGD@NODE_ID@GDNode = null
    var abeClientInformation_pGD@NODE_ID@GDNode = null
    var gdUtil_pGD@NODE_ID@GDNode = null
    var gameGlobals_pGD@NODE_ID@GDNode = null
    var gdExtensionGDNodes_pGD@NODE_ID@GDNode = null
    var globalResources_pGD@NODE_ID@GDNode = null
    var gdGlobalsObjectsFactory_pGD@NODE_ID@GDNode = null
    var globals_pGD@NODE_ID@GDNode = null
    var gdObjectsFactory_pGD@NODE_ID@GDNode = null
    var imageResources_pGD@NODE_ID@GDNode = null
    var resources_pGD@NODE_ID@GDNode = null
    var scale_pGD@NODE_ID@GDNode = 0.0
    var ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode = "B: Action nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ type=Hide parameters=</xsl:text><xsl:value-of select="$arg0"/><xsl:text>,"
    
    func jfields_GD@NODE_ID@GDNode():
        self.nullUtil_pGD@NODE_ID@GDNode = NullUtil.getInstance_0()
        self.arrayUtil_pGD@NODE_ID@GDNode = ArrayUtil.getInstance_0()
        self.stringUtil_pGD@NODE_ID@GDNode = StringUtil.getInstance_0()
        self.tsUtil_pGD@NODE_ID@GDNode = TsUtil.getInstance_0()
        self.basicColorUtil_pGD@NODE_ID@GDNode = BasicColorUtil.getInstance_0()
        self.virtualKeyboardEventHandler_pGD@NODE_ID@GDNode = VirtualKeyboardEventHandler.getInstance_0()
        self.smallBasicColorCacheFactory_pGD@NODE_ID@GDNode = SmallBasicColorCacheFactory.getInstance_0()
        self.gameTickTimeDelayHelper_pGD@NODE_ID@GDNode = GameTickTimeDelayHelperFactory.getInstance_0()
        self.gameGlobalsFactory_pGD@NODE_ID@GDNode = GameGlobalsFactory.getInstance_0()
        self.gdStrings_pGD@NODE_ID@GDNode = GDStrings.getInstance_0()
        self.gdBehaviorUtil_pGD@NODE_ID@GDNode = GDBehaviorUtil.getInstance_0()
        self.abeClientInformation_pGD@NODE_ID@GDNode = GDGameSoftwareInfo.jget_TEMP_HACK_CLIENT_INFORMATION()
        self.gdUtil_pGD@NODE_ID@GDNode = GDUtil.getInstance_0()
        self.gameGlobals_pGD@NODE_ID@GDNode = GDGameGlobals.getInstance_0()
        self.gdExtensionGDNodes_pGD@NODE_ID@GDNode = GDExtensionGDNodes.getInstance_0()
        self.globalResources_pGD@NODE_ID@GDNode = GDGlobalsGDResources.getInstance_0()
        self.gdGlobalsObjectsFactory_pGD@NODE_ID@GDNode = GDGlobalsGDObjectsFactory.getInstance_0()
        self.globals_pGD@NODE_ID@GDNode = GD0SpecialAnimationGlobals.getInstance_0()
        self.gdObjectsFactory_pGD@NODE_ID@GDNode = GD0GDObjectsFactory.getInstance_0()
        self.imageResources_pGD@NODE_ID@GDNode = GD0SpecialAnimationImageResources.getInstance_0()
        self.resources_pGD@NODE_ID@GDNode = GD0SpecialAnimationGDResources.getInstance_0()
        self.scale_pGD@NODE_ID@GDNode = GD0LayoutUtil.getInstance_0().scale
        return self
    
    func jinit_GD@NODE_ID@GDNode_0():
        super.jinit_GDNode_1(@NODE_ID@)
        self.jfields_GD@NODE_ID@GDNode()
        if JThrowable.any_pending and JThrowable.pending != null: return self
        return self
    
    func process_0():
        super.processStats_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        var gdGameLayerList = self.globals_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayerList
        var size2 = gdGameLayerList.size_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        var gdGameLayer = null
        if true:
            var index2 = 0
            while (index2 &lt; size2):
                gdGameLayer = gdGameLayerList.get_1(index2)
                if JThrowable.any_pending and JThrowable.pending != null: return false
                gdGameLayer.setVisible_1(false)
                if JThrowable.any_pending and JThrowable.pending != null: return false
                index2 = J.jint(index2 + 1)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    
    func processIndex_1(index3):
        super.processIndexStats_1(index3)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        var gdGameLayerList = self.globals_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayerList
        var gdGameLayer = gdGameLayerList.get_1(index3)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        gdGameLayer.setVisible_1(false)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    
    func processMotion_2(motionGestureEvent, lastMotionGestureInput):
        super.processMotionStats_1(motionGestureEvent)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return process_0()
    
    func processGD_1(gameLayerArray):
        super.processGDStats_1(gameLayerArray)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        while true:
            var </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayerList = self.globals_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayerList
            if (</xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayerList.size_0() == 0):
                return false
            if JThrowable.any_pending and JThrowable.pending != null: break
            var </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer = </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayerList.get_1(0)
            if JThrowable.any_pending and JThrowable.pending != null: break
            var </xsl:text><xsl:value-of select="$arg0"/><xsl:text> = </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer.gdObject
            </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer.setVisible_1(false)
            if JThrowable.any_pending and JThrowable.pending != null: break
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            self.logUtil.put_4((J.jstrs(self.commonStrings.EXCEPTION_LABEL) + J.jstrs(self.ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode)), self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    
    func processGDGameLayer_3(gameLayer, x, y):
        var gdObject = gameLayer.gdObject
        processGDObject_3(gdObject, x, y)
        if JThrowable.any_pending and JThrowable.pending != null: return
    
    func processGDObject_3(gdObject, x, y):
        JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
        return
</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="actions16">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:variable name="arg0" select="translate(normalize-space(parameters[1]),'&quot;','')"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>class GD@NODE_ID@GDNode extends GDNode:
    const jinterfaces_GD@NODE_ID@GDNode = " "
    const jclassname_GD@NODE_ID@GDNode = "org.allbinary.game.canvas.node.action.GD@NODE_ID@GDNode"
    var jouter = null
    static func jnew(o):
        var r = GD@NODE_ID@GDNode.new()
        r.jouter = o
        return r
    var nullUtil_pGD@NODE_ID@GDNode = null
    var arrayUtil_pGD@NODE_ID@GDNode = null
    var stringUtil_pGD@NODE_ID@GDNode = null
    var tsUtil_pGD@NODE_ID@GDNode = null
    var basicColorUtil_pGD@NODE_ID@GDNode = null
    var virtualKeyboardEventHandler_pGD@NODE_ID@GDNode = null
    var smallBasicColorCacheFactory_pGD@NODE_ID@GDNode = null
    var gameTickTimeDelayHelper_pGD@NODE_ID@GDNode = null
    var gameGlobalsFactory_pGD@NODE_ID@GDNode = null
    var gdStrings_pGD@NODE_ID@GDNode = null
    var gdBehaviorUtil_pGD@NODE_ID@GDNode = null
    var abeClientInformation_pGD@NODE_ID@GDNode = null
    var gdUtil_pGD@NODE_ID@GDNode = null
    var gameGlobals_pGD@NODE_ID@GDNode = null
    var gdExtensionGDNodes_pGD@NODE_ID@GDNode = null
    var globalResources_pGD@NODE_ID@GDNode = null
    var gdGlobalsObjectsFactory_pGD@NODE_ID@GDNode = null
    var globals_pGD@NODE_ID@GDNode = null
    var gdObjectsFactory_pGD@NODE_ID@GDNode = null
    var imageResources_pGD@NODE_ID@GDNode = null
    var resources_pGD@NODE_ID@GDNode = null
    var scale_pGD@NODE_ID@GDNode = 0.0
    var ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode = "B: Action nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ type=MettreX parameters=</xsl:text><xsl:value-of select="$arg0"/><xsl:text>,+,20 * this.gdUtil.Variable(this.globals.enemyDirection),"
    
    func jfields_GD@NODE_ID@GDNode():
        self.nullUtil_pGD@NODE_ID@GDNode = NullUtil.getInstance_0()
        self.arrayUtil_pGD@NODE_ID@GDNode = ArrayUtil.getInstance_0()
        self.stringUtil_pGD@NODE_ID@GDNode = StringUtil.getInstance_0()
        self.tsUtil_pGD@NODE_ID@GDNode = TsUtil.getInstance_0()
        self.basicColorUtil_pGD@NODE_ID@GDNode = BasicColorUtil.getInstance_0()
        self.virtualKeyboardEventHandler_pGD@NODE_ID@GDNode = VirtualKeyboardEventHandler.getInstance_0()
        self.smallBasicColorCacheFactory_pGD@NODE_ID@GDNode = SmallBasicColorCacheFactory.getInstance_0()
        self.gameTickTimeDelayHelper_pGD@NODE_ID@GDNode = GameTickTimeDelayHelperFactory.getInstance_0()
        self.gameGlobalsFactory_pGD@NODE_ID@GDNode = GameGlobalsFactory.getInstance_0()
        self.gdStrings_pGD@NODE_ID@GDNode = GDStrings.getInstance_0()
        self.gdBehaviorUtil_pGD@NODE_ID@GDNode = GDBehaviorUtil.getInstance_0()
        self.abeClientInformation_pGD@NODE_ID@GDNode = GDGameSoftwareInfo.jget_TEMP_HACK_CLIENT_INFORMATION()
        self.gdUtil_pGD@NODE_ID@GDNode = GDUtil.getInstance_0()
        self.gameGlobals_pGD@NODE_ID@GDNode = GDGameGlobals.getInstance_0()
        self.gdExtensionGDNodes_pGD@NODE_ID@GDNode = GDExtensionGDNodes.getInstance_0()
        self.globalResources_pGD@NODE_ID@GDNode = GDGlobalsGDResources.getInstance_0()
        self.gdGlobalsObjectsFactory_pGD@NODE_ID@GDNode = GDGlobalsGDObjectsFactory.getInstance_0()
        self.globals_pGD@NODE_ID@GDNode = GD0SpecialAnimationGlobals.getInstance_0()
        self.gdObjectsFactory_pGD@NODE_ID@GDNode = GD0GDObjectsFactory.getInstance_0()
        self.imageResources_pGD@NODE_ID@GDNode = GD0SpecialAnimationImageResources.getInstance_0()
        self.resources_pGD@NODE_ID@GDNode = GD0SpecialAnimationGDResources.getInstance_0()
        self.scale_pGD@NODE_ID@GDNode = GD0LayoutUtil.getInstance_0().scale
        return self
    
    func jinit_GD@NODE_ID@GDNode_0():
        super.jinit_GDNode_1(@NODE_ID@)
        self.jfields_GD@NODE_ID@GDNode()
        if JThrowable.any_pending and JThrowable.pending != null: return self
        return self
    
    func process_0():
        var result = true
        while true:
            var gameLayerArray = self.gameGlobals_pGD@NODE_ID@GDNode.tempGameLayerArray
            var </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayerList = self.globals_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayerList
            var size2 = </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayerList.size_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            var </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer = null
            var </xsl:text><xsl:value-of select="$arg0"/><xsl:text> = null
            if true:
                var index2 = 0
                while (index2 &lt; size2):
                    </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer = </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayerList.get_1(index2)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    </xsl:text><xsl:value-of select="$arg0"/><xsl:text> = </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer.gdObject
                    </xsl:text><xsl:value-of select="$arg0"/><xsl:text>.setX_1_double((</xsl:text><xsl:value-of select="$arg0"/><xsl:text>.xP + (20 * self.gdUtil_pGD@NODE_ID@GDNode.Variable_1_int(self.globals_pGD@NODE_ID@GDNode.enemyDirection))))
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer.updatePosition_0()
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    index2 = J.jint(index2 + 1)
            if JThrowable.any_pending and JThrowable.pending != null: break
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            self.logUtil.put_4((J.jstrs(self.commonStrings.EXCEPTION_LABEL) + J.jstrs(self.ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode)), self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return result
    
    func processMotion_2(motionGestureEvent, lastMotionGestureInput):
        super.processMotionStats_1(motionGestureEvent)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return process_0()
    
    func processGD_1(gameLayerArray):
        while true:
            var </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer = gameLayerArray[4]
            var </xsl:text><xsl:value-of select="$arg0"/><xsl:text> = </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer.gdObject
            </xsl:text><xsl:value-of select="$arg0"/><xsl:text>.setX_1_double((</xsl:text><xsl:value-of select="$arg0"/><xsl:text>.xP + (20 * self.gdUtil_pGD@NODE_ID@GDNode.Variable_1_int(self.globals_pGD@NODE_ID@GDNode.enemyDirection))))
            if JThrowable.any_pending and JThrowable.pending != null: break
            </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer.updatePosition_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            self.logUtil.put_4((J.jstrs(self.commonStrings.EXCEPTION_LABEL) + J.jstrs(self.ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode)), self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    
    func processGDGameLayer_3(gameLayer, x, y):
        var gdObject = gameLayer.gdObject
        processGDObject_3(gdObject, x, y)
        if JThrowable.any_pending and JThrowable.pending != null: return
    
    func processGDObject_3(gdObject, x, y):
        gdObject.setX_1_int(x)
        if JThrowable.any_pending and JThrowable.pending != null: return
</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="actions17">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:variable name="arg0" select="translate(normalize-space(parameters[1]),'&quot;','')"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>class GD@NODE_ID@GDNode extends GDNode:
    const jinterfaces_GD@NODE_ID@GDNode = " "
    const jclassname_GD@NODE_ID@GDNode = "org.allbinary.game.canvas.node.action.GD@NODE_ID@GDNode"
    var jouter = null
    static func jnew(o):
        var r = GD@NODE_ID@GDNode.new()
        r.jouter = o
        return r
    var nullUtil_pGD@NODE_ID@GDNode = null
    var arrayUtil_pGD@NODE_ID@GDNode = null
    var stringUtil_pGD@NODE_ID@GDNode = null
    var tsUtil_pGD@NODE_ID@GDNode = null
    var basicColorUtil_pGD@NODE_ID@GDNode = null
    var virtualKeyboardEventHandler_pGD@NODE_ID@GDNode = null
    var smallBasicColorCacheFactory_pGD@NODE_ID@GDNode = null
    var gameTickTimeDelayHelper_pGD@NODE_ID@GDNode = null
    var gameGlobalsFactory_pGD@NODE_ID@GDNode = null
    var gdStrings_pGD@NODE_ID@GDNode = null
    var gdBehaviorUtil_pGD@NODE_ID@GDNode = null
    var abeClientInformation_pGD@NODE_ID@GDNode = null
    var gdUtil_pGD@NODE_ID@GDNode = null
    var gameGlobals_pGD@NODE_ID@GDNode = null
    var gdExtensionGDNodes_pGD@NODE_ID@GDNode = null
    var globalResources_pGD@NODE_ID@GDNode = null
    var gdGlobalsObjectsFactory_pGD@NODE_ID@GDNode = null
    var globals_pGD@NODE_ID@GDNode = null
    var gdObjectsFactory_pGD@NODE_ID@GDNode = null
    var imageResources_pGD@NODE_ID@GDNode = null
    var resources_pGD@NODE_ID@GDNode = null
    var scale_pGD@NODE_ID@GDNode = 0.0
    var ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode = "B: Action nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ type=MettreY parameters=</xsl:text><xsl:value-of select="$arg0"/><xsl:text>,=,24 + (20 * this.gdUtil.Variable(this.globals.enemyRow)),"
    
    func jfields_GD@NODE_ID@GDNode():
        self.nullUtil_pGD@NODE_ID@GDNode = NullUtil.getInstance_0()
        self.arrayUtil_pGD@NODE_ID@GDNode = ArrayUtil.getInstance_0()
        self.stringUtil_pGD@NODE_ID@GDNode = StringUtil.getInstance_0()
        self.tsUtil_pGD@NODE_ID@GDNode = TsUtil.getInstance_0()
        self.basicColorUtil_pGD@NODE_ID@GDNode = BasicColorUtil.getInstance_0()
        self.virtualKeyboardEventHandler_pGD@NODE_ID@GDNode = VirtualKeyboardEventHandler.getInstance_0()
        self.smallBasicColorCacheFactory_pGD@NODE_ID@GDNode = SmallBasicColorCacheFactory.getInstance_0()
        self.gameTickTimeDelayHelper_pGD@NODE_ID@GDNode = GameTickTimeDelayHelperFactory.getInstance_0()
        self.gameGlobalsFactory_pGD@NODE_ID@GDNode = GameGlobalsFactory.getInstance_0()
        self.gdStrings_pGD@NODE_ID@GDNode = GDStrings.getInstance_0()
        self.gdBehaviorUtil_pGD@NODE_ID@GDNode = GDBehaviorUtil.getInstance_0()
        self.abeClientInformation_pGD@NODE_ID@GDNode = GDGameSoftwareInfo.jget_TEMP_HACK_CLIENT_INFORMATION()
        self.gdUtil_pGD@NODE_ID@GDNode = GDUtil.getInstance_0()
        self.gameGlobals_pGD@NODE_ID@GDNode = GDGameGlobals.getInstance_0()
        self.gdExtensionGDNodes_pGD@NODE_ID@GDNode = GDExtensionGDNodes.getInstance_0()
        self.globalResources_pGD@NODE_ID@GDNode = GDGlobalsGDResources.getInstance_0()
        self.gdGlobalsObjectsFactory_pGD@NODE_ID@GDNode = GDGlobalsGDObjectsFactory.getInstance_0()
        self.globals_pGD@NODE_ID@GDNode = GD0SpecialAnimationGlobals.getInstance_0()
        self.gdObjectsFactory_pGD@NODE_ID@GDNode = GD0GDObjectsFactory.getInstance_0()
        self.imageResources_pGD@NODE_ID@GDNode = GD0SpecialAnimationImageResources.getInstance_0()
        self.resources_pGD@NODE_ID@GDNode = GD0SpecialAnimationGDResources.getInstance_0()
        self.scale_pGD@NODE_ID@GDNode = GD0LayoutUtil.getInstance_0().scale
        return self
    
    func jinit_GD@NODE_ID@GDNode_0():
        super.jinit_GDNode_1(@NODE_ID@)
        self.jfields_GD@NODE_ID@GDNode()
        if JThrowable.any_pending and JThrowable.pending != null: return self
        return self
    
    func process_0():
        var result = true
        while true:
            var gameLayerArray = self.gameGlobals_pGD@NODE_ID@GDNode.tempGameLayerArray
            var </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayerList = self.globals_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayerList
            var size2 = </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayerList.size_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            var </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer = null
            var </xsl:text><xsl:value-of select="$arg0"/><xsl:text> = null
            if true:
                var index2 = 0
                while (index2 &lt; size2):
                    </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer = </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayerList.get_1(index2)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    </xsl:text><xsl:value-of select="$arg0"/><xsl:text> = </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer.gdObject
                    </xsl:text><xsl:value-of select="$arg0"/><xsl:text>.setY_1_double((24 + ((20 * self.gdUtil_pGD@NODE_ID@GDNode.Variable_1_int(self.globals_pGD@NODE_ID@GDNode.enemyRow)))))
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer.updatePosition_0()
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    index2 = J.jint(index2 + 1)
            if JThrowable.any_pending and JThrowable.pending != null: break
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            self.logUtil.put_4((J.jstrs(self.commonStrings.EXCEPTION_LABEL) + J.jstrs(self.ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode)), self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return result
    
    func processMotion_2(motionGestureEvent, lastMotionGestureInput):
        super.processMotionStats_1(motionGestureEvent)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return process_0()
    
    func processGD_1(gameLayerArray):
        while true:
            var </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer = gameLayerArray[4]
            var </xsl:text><xsl:value-of select="$arg0"/><xsl:text> = </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer.gdObject
            </xsl:text><xsl:value-of select="$arg0"/><xsl:text>.setY_1_double((24 + ((20 * self.gdUtil_pGD@NODE_ID@GDNode.Variable_1_int(self.globals_pGD@NODE_ID@GDNode.enemyRow)))))
            if JThrowable.any_pending and JThrowable.pending != null: break
            </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer.updatePosition_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            self.logUtil.put_4((J.jstrs(self.commonStrings.EXCEPTION_LABEL) + J.jstrs(self.ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode)), self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    
    func processGDGameLayer_3(gameLayer, x, y):
        var gdObject = gameLayer.gdObject
        processGDObject_3(gdObject, x, y)
        if JThrowable.any_pending and JThrowable.pending != null: return
    
    func processGDObject_3(gdObject, x, y):
        gdObject.setY_1_int(y)
        if JThrowable.any_pending and JThrowable.pending != null: return
</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="actions18">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:variable name="arg0" select="translate(normalize-space(parameters[1]),'&quot;','')"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>class GD@NODE_ID@GDNode extends GDNode:
    const jinterfaces_GD@NODE_ID@GDNode = " "
    const jclassname_GD@NODE_ID@GDNode = "org.allbinary.game.canvas.node.action.GD@NODE_ID@GDNode"
    var jouter = null
    static func jnew(o):
        var r = GD@NODE_ID@GDNode.new()
        r.jouter = o
        return r
    var nullUtil_pGD@NODE_ID@GDNode = null
    var arrayUtil_pGD@NODE_ID@GDNode = null
    var stringUtil_pGD@NODE_ID@GDNode = null
    var tsUtil_pGD@NODE_ID@GDNode = null
    var basicColorUtil_pGD@NODE_ID@GDNode = null
    var virtualKeyboardEventHandler_pGD@NODE_ID@GDNode = null
    var smallBasicColorCacheFactory_pGD@NODE_ID@GDNode = null
    var gameTickTimeDelayHelper_pGD@NODE_ID@GDNode = null
    var gameGlobalsFactory_pGD@NODE_ID@GDNode = null
    var gdStrings_pGD@NODE_ID@GDNode = null
    var gdBehaviorUtil_pGD@NODE_ID@GDNode = null
    var abeClientInformation_pGD@NODE_ID@GDNode = null
    var gdUtil_pGD@NODE_ID@GDNode = null
    var gameGlobals_pGD@NODE_ID@GDNode = null
    var gdExtensionGDNodes_pGD@NODE_ID@GDNode = null
    var globalResources_pGD@NODE_ID@GDNode = null
    var gdGlobalsObjectsFactory_pGD@NODE_ID@GDNode = null
    var globals_pGD@NODE_ID@GDNode = null
    var gdObjectsFactory_pGD@NODE_ID@GDNode = null
    var imageResources_pGD@NODE_ID@GDNode = null
    var resources_pGD@NODE_ID@GDNode = null
    var scale_pGD@NODE_ID@GDNode = 0.0
    var ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode = "B: Action nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ type=MettreY parameters=</xsl:text><xsl:value-of select="$arg0"/><xsl:text>,=,88 + (20 * this.gdUtil.Variable(this.globals.enemyRow)),"
    
    func jfields_GD@NODE_ID@GDNode():
        self.nullUtil_pGD@NODE_ID@GDNode = NullUtil.getInstance_0()
        self.arrayUtil_pGD@NODE_ID@GDNode = ArrayUtil.getInstance_0()
        self.stringUtil_pGD@NODE_ID@GDNode = StringUtil.getInstance_0()
        self.tsUtil_pGD@NODE_ID@GDNode = TsUtil.getInstance_0()
        self.basicColorUtil_pGD@NODE_ID@GDNode = BasicColorUtil.getInstance_0()
        self.virtualKeyboardEventHandler_pGD@NODE_ID@GDNode = VirtualKeyboardEventHandler.getInstance_0()
        self.smallBasicColorCacheFactory_pGD@NODE_ID@GDNode = SmallBasicColorCacheFactory.getInstance_0()
        self.gameTickTimeDelayHelper_pGD@NODE_ID@GDNode = GameTickTimeDelayHelperFactory.getInstance_0()
        self.gameGlobalsFactory_pGD@NODE_ID@GDNode = GameGlobalsFactory.getInstance_0()
        self.gdStrings_pGD@NODE_ID@GDNode = GDStrings.getInstance_0()
        self.gdBehaviorUtil_pGD@NODE_ID@GDNode = GDBehaviorUtil.getInstance_0()
        self.abeClientInformation_pGD@NODE_ID@GDNode = GDGameSoftwareInfo.jget_TEMP_HACK_CLIENT_INFORMATION()
        self.gdUtil_pGD@NODE_ID@GDNode = GDUtil.getInstance_0()
        self.gameGlobals_pGD@NODE_ID@GDNode = GDGameGlobals.getInstance_0()
        self.gdExtensionGDNodes_pGD@NODE_ID@GDNode = GDExtensionGDNodes.getInstance_0()
        self.globalResources_pGD@NODE_ID@GDNode = GDGlobalsGDResources.getInstance_0()
        self.gdGlobalsObjectsFactory_pGD@NODE_ID@GDNode = GDGlobalsGDObjectsFactory.getInstance_0()
        self.globals_pGD@NODE_ID@GDNode = GD0SpecialAnimationGlobals.getInstance_0()
        self.gdObjectsFactory_pGD@NODE_ID@GDNode = GD0GDObjectsFactory.getInstance_0()
        self.imageResources_pGD@NODE_ID@GDNode = GD0SpecialAnimationImageResources.getInstance_0()
        self.resources_pGD@NODE_ID@GDNode = GD0SpecialAnimationGDResources.getInstance_0()
        self.scale_pGD@NODE_ID@GDNode = GD0LayoutUtil.getInstance_0().scale
        return self
    
    func jinit_GD@NODE_ID@GDNode_0():
        super.jinit_GDNode_1(@NODE_ID@)
        self.jfields_GD@NODE_ID@GDNode()
        if JThrowable.any_pending and JThrowable.pending != null: return self
        return self
    
    func process_0():
        var result = true
        while true:
            var gameLayerArray = self.gameGlobals_pGD@NODE_ID@GDNode.tempGameLayerArray
            var </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayerList = self.globals_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayerList
            var size2 = </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayerList.size_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            var </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer = null
            var </xsl:text><xsl:value-of select="$arg0"/><xsl:text> = null
            if true:
                var index2 = 0
                while (index2 &lt; size2):
                    </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer = </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayerList.get_1(index2)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    </xsl:text><xsl:value-of select="$arg0"/><xsl:text> = </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer.gdObject
                    </xsl:text><xsl:value-of select="$arg0"/><xsl:text>.setY_1_double((88 + ((20 * self.gdUtil_pGD@NODE_ID@GDNode.Variable_1_int(self.globals_pGD@NODE_ID@GDNode.enemyRow)))))
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer.updatePosition_0()
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    index2 = J.jint(index2 + 1)
            if JThrowable.any_pending and JThrowable.pending != null: break
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            self.logUtil.put_4((J.jstrs(self.commonStrings.EXCEPTION_LABEL) + J.jstrs(self.ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode)), self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return result
    
    func processMotion_2(motionGestureEvent, lastMotionGestureInput):
        super.processMotionStats_1(motionGestureEvent)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return process_0()
    
    func processGD_1(gameLayerArray):
        while true:
            var </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer = gameLayerArray[5]
            var </xsl:text><xsl:value-of select="$arg0"/><xsl:text> = </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer.gdObject
            </xsl:text><xsl:value-of select="$arg0"/><xsl:text>.setY_1_double((88 + ((20 * self.gdUtil_pGD@NODE_ID@GDNode.Variable_1_int(self.globals_pGD@NODE_ID@GDNode.enemyRow)))))
            if JThrowable.any_pending and JThrowable.pending != null: break
            </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer.updatePosition_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            self.logUtil.put_4((J.jstrs(self.commonStrings.EXCEPTION_LABEL) + J.jstrs(self.ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode)), self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    
    func processGDGameLayer_3(gameLayer, x, y):
        var gdObject = gameLayer.gdObject
        processGDObject_3(gdObject, x, y)
        if JThrowable.any_pending and JThrowable.pending != null: return
    
    func processGDObject_3(gdObject, x, y):
        gdObject.setY_1_int(y)
        if JThrowable.any_pending and JThrowable.pending != null: return
</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="actions19">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:variable name="arg0" select="translate(normalize-space(parameters[1]),'&quot;','')"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>class GD@NODE_ID@GDNode extends GDNode:
    const jinterfaces_GD@NODE_ID@GDNode = " "
    const jclassname_GD@NODE_ID@GDNode = "org.allbinary.game.canvas.node.action.GD@NODE_ID@GDNode"
    var jouter = null
    static func jnew(o):
        var r = GD@NODE_ID@GDNode.new()
        r.jouter = o
        return r
    var nullUtil_pGD@NODE_ID@GDNode = null
    var arrayUtil_pGD@NODE_ID@GDNode = null
    var stringUtil_pGD@NODE_ID@GDNode = null
    var tsUtil_pGD@NODE_ID@GDNode = null
    var basicColorUtil_pGD@NODE_ID@GDNode = null
    var virtualKeyboardEventHandler_pGD@NODE_ID@GDNode = null
    var smallBasicColorCacheFactory_pGD@NODE_ID@GDNode = null
    var gameTickTimeDelayHelper_pGD@NODE_ID@GDNode = null
    var gameGlobalsFactory_pGD@NODE_ID@GDNode = null
    var gdStrings_pGD@NODE_ID@GDNode = null
    var gdBehaviorUtil_pGD@NODE_ID@GDNode = null
    var abeClientInformation_pGD@NODE_ID@GDNode = null
    var gdUtil_pGD@NODE_ID@GDNode = null
    var gameGlobals_pGD@NODE_ID@GDNode = null
    var gdExtensionGDNodes_pGD@NODE_ID@GDNode = null
    var globalResources_pGD@NODE_ID@GDNode = null
    var gdGlobalsObjectsFactory_pGD@NODE_ID@GDNode = null
    var globals_pGD@NODE_ID@GDNode = null
    var gdObjectsFactory_pGD@NODE_ID@GDNode = null
    var imageResources_pGD@NODE_ID@GDNode = null
    var resources_pGD@NODE_ID@GDNode = null
    var scale_pGD@NODE_ID@GDNode = 0.0
    var ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode = "B: Action nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ type=ModVarScene parameters=</xsl:text><xsl:value-of select="$arg0"/><xsl:text>,=,this.gdUtil.Random(30),"
    
    func jfields_GD@NODE_ID@GDNode():
        self.nullUtil_pGD@NODE_ID@GDNode = NullUtil.getInstance_0()
        self.arrayUtil_pGD@NODE_ID@GDNode = ArrayUtil.getInstance_0()
        self.stringUtil_pGD@NODE_ID@GDNode = StringUtil.getInstance_0()
        self.tsUtil_pGD@NODE_ID@GDNode = TsUtil.getInstance_0()
        self.basicColorUtil_pGD@NODE_ID@GDNode = BasicColorUtil.getInstance_0()
        self.virtualKeyboardEventHandler_pGD@NODE_ID@GDNode = VirtualKeyboardEventHandler.getInstance_0()
        self.smallBasicColorCacheFactory_pGD@NODE_ID@GDNode = SmallBasicColorCacheFactory.getInstance_0()
        self.gameTickTimeDelayHelper_pGD@NODE_ID@GDNode = GameTickTimeDelayHelperFactory.getInstance_0()
        self.gameGlobalsFactory_pGD@NODE_ID@GDNode = GameGlobalsFactory.getInstance_0()
        self.gdStrings_pGD@NODE_ID@GDNode = GDStrings.getInstance_0()
        self.gdBehaviorUtil_pGD@NODE_ID@GDNode = GDBehaviorUtil.getInstance_0()
        self.abeClientInformation_pGD@NODE_ID@GDNode = GDGameSoftwareInfo.jget_TEMP_HACK_CLIENT_INFORMATION()
        self.gdUtil_pGD@NODE_ID@GDNode = GDUtil.getInstance_0()
        self.gameGlobals_pGD@NODE_ID@GDNode = GDGameGlobals.getInstance_0()
        self.gdExtensionGDNodes_pGD@NODE_ID@GDNode = GDExtensionGDNodes.getInstance_0()
        self.globalResources_pGD@NODE_ID@GDNode = GDGlobalsGDResources.getInstance_0()
        self.gdGlobalsObjectsFactory_pGD@NODE_ID@GDNode = GDGlobalsGDObjectsFactory.getInstance_0()
        self.globals_pGD@NODE_ID@GDNode = GD0SpecialAnimationGlobals.getInstance_0()
        self.gdObjectsFactory_pGD@NODE_ID@GDNode = GD0GDObjectsFactory.getInstance_0()
        self.imageResources_pGD@NODE_ID@GDNode = GD0SpecialAnimationImageResources.getInstance_0()
        self.resources_pGD@NODE_ID@GDNode = GD0SpecialAnimationGDResources.getInstance_0()
        self.scale_pGD@NODE_ID@GDNode = GD0LayoutUtil.getInstance_0().scale
        return self
    
    func jinit_GD@NODE_ID@GDNode_0():
        super.jinit_GDNode_1(@NODE_ID@)
        self.jfields_GD@NODE_ID@GDNode()
        if JThrowable.any_pending and JThrowable.pending != null: return self
        return self
    
    func process_0():
        super.processStats_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        while true:
            self.globals_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text> = self.gdUtil_pGD@NODE_ID@GDNode.Random_1_int(30)
            if JThrowable.any_pending and JThrowable.pending != null: break
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            self.logUtil.put_4((J.jstrs(self.commonStrings.EXCEPTION_LABEL) + J.jstrs(self.ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode)), self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    
    func processMotion_2(motionGestureEvent, lastMotionGestureInput):
        super.processMotionStats_1(motionGestureEvent)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return process_0()
    
    func processGD_1(gameLayerArray):
        super.processGDStats_1(gameLayerArray)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        while true:
            var Invader2GDGameLayer = gameLayerArray[5]
            var Invader2 = Invader2GDGameLayer.gdObject
            self.globals_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text> = self.gdUtil_pGD@NODE_ID@GDNode.Random_1_int(30)
            if JThrowable.any_pending and JThrowable.pending != null: break
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            self.logUtil.put_4((J.jstrs(self.commonStrings.EXCEPTION_LABEL) + J.jstrs(self.ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode)), self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    
    func processGDGameLayer_3(gameLayer, x, y):
        var gdObject = gameLayer.gdObject
        processGDObject_3(gdObject, x, y)
        if JThrowable.any_pending and JThrowable.pending != null: return
    
    func processGDObject_3(gdObject, x, y):
        JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
        return
</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="actions20">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:variable name="arg0" select="translate(normalize-space(parameters[2]),'&quot;','')"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>class GD@NODE_ID@GDNode extends GDNode:
    const jinterfaces_GD@NODE_ID@GDNode = " "
    const jclassname_GD@NODE_ID@GDNode = "org.allbinary.game.canvas.node.action.GD@NODE_ID@GDNode"
    var jouter = null
    static func jnew(o):
        var r = GD@NODE_ID@GDNode.new()
        r.jouter = o
        return r
    var nullUtil_pGD@NODE_ID@GDNode = null
    var arrayUtil_pGD@NODE_ID@GDNode = null
    var stringUtil_pGD@NODE_ID@GDNode = null
    var tsUtil_pGD@NODE_ID@GDNode = null
    var basicColorUtil_pGD@NODE_ID@GDNode = null
    var virtualKeyboardEventHandler_pGD@NODE_ID@GDNode = null
    var smallBasicColorCacheFactory_pGD@NODE_ID@GDNode = null
    var gameTickTimeDelayHelper_pGD@NODE_ID@GDNode = null
    var gameGlobalsFactory_pGD@NODE_ID@GDNode = null
    var gdStrings_pGD@NODE_ID@GDNode = null
    var gdBehaviorUtil_pGD@NODE_ID@GDNode = null
    var abeClientInformation_pGD@NODE_ID@GDNode = null
    var gdUtil_pGD@NODE_ID@GDNode = null
    var gameGlobals_pGD@NODE_ID@GDNode = null
    var gdExtensionGDNodes_pGD@NODE_ID@GDNode = null
    var globalResources_pGD@NODE_ID@GDNode = null
    var gdGlobalsObjectsFactory_pGD@NODE_ID@GDNode = null
    var globals_pGD@NODE_ID@GDNode = null
    var gdObjectsFactory_pGD@NODE_ID@GDNode = null
    var imageResources_pGD@NODE_ID@GDNode = null
    var resources_pGD@NODE_ID@GDNode = null
    var scale_pGD@NODE_ID@GDNode = 0.0
    var ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode = "B: Action nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ type=Create parameters=,</xsl:text><xsl:value-of select="$arg0"/><xsl:text>,Invader2.X() + (Invader2.Width(null) / 2),Invader2.Y(),,"
    var createdGameLayer_pGD@NODE_ID@GDNode = null
    
    func jfields_GD@NODE_ID@GDNode():
        self.nullUtil_pGD@NODE_ID@GDNode = NullUtil.getInstance_0()
        self.arrayUtil_pGD@NODE_ID@GDNode = ArrayUtil.getInstance_0()
        self.stringUtil_pGD@NODE_ID@GDNode = StringUtil.getInstance_0()
        self.tsUtil_pGD@NODE_ID@GDNode = TsUtil.getInstance_0()
        self.basicColorUtil_pGD@NODE_ID@GDNode = BasicColorUtil.getInstance_0()
        self.virtualKeyboardEventHandler_pGD@NODE_ID@GDNode = VirtualKeyboardEventHandler.getInstance_0()
        self.smallBasicColorCacheFactory_pGD@NODE_ID@GDNode = SmallBasicColorCacheFactory.getInstance_0()
        self.gameTickTimeDelayHelper_pGD@NODE_ID@GDNode = GameTickTimeDelayHelperFactory.getInstance_0()
        self.gameGlobalsFactory_pGD@NODE_ID@GDNode = GameGlobalsFactory.getInstance_0()
        self.gdStrings_pGD@NODE_ID@GDNode = GDStrings.getInstance_0()
        self.gdBehaviorUtil_pGD@NODE_ID@GDNode = GDBehaviorUtil.getInstance_0()
        self.abeClientInformation_pGD@NODE_ID@GDNode = GDGameSoftwareInfo.jget_TEMP_HACK_CLIENT_INFORMATION()
        self.gdUtil_pGD@NODE_ID@GDNode = GDUtil.getInstance_0()
        self.gameGlobals_pGD@NODE_ID@GDNode = GDGameGlobals.getInstance_0()
        self.gdExtensionGDNodes_pGD@NODE_ID@GDNode = GDExtensionGDNodes.getInstance_0()
        self.globalResources_pGD@NODE_ID@GDNode = GDGlobalsGDResources.getInstance_0()
        self.gdGlobalsObjectsFactory_pGD@NODE_ID@GDNode = GDGlobalsGDObjectsFactory.getInstance_0()
        self.globals_pGD@NODE_ID@GDNode = GD0SpecialAnimationGlobals.getInstance_0()
        self.gdObjectsFactory_pGD@NODE_ID@GDNode = GD0GDObjectsFactory.getInstance_0()
        self.imageResources_pGD@NODE_ID@GDNode = GD0SpecialAnimationImageResources.getInstance_0()
        self.resources_pGD@NODE_ID@GDNode = GD0SpecialAnimationGDResources.getInstance_0()
        self.scale_pGD@NODE_ID@GDNode = GD0LayoutUtil.getInstance_0().scale
        self.createdGameLayer_pGD@NODE_ID@GDNode = CollidableDestroyableDamageableLayer.getNullInstance_0()
        return self
    
    func jinit_GD@NODE_ID@GDNode_0():
        super.jinit_GDNode_1(@NODE_ID@)
        self.jfields_GD@NODE_ID@GDNode()
        if JThrowable.any_pending and JThrowable.pending != null: return self
        return self
    
    func process_0():
        super.processStats_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        var gameLayerArray = self.gameGlobals_pGD@NODE_ID@GDNode.tempGameLayerArray
        var Invader2GDGameLayer = gameLayerArray[5]
        var Invader2 = Invader2GDGameLayer.gdObject
        var </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayerList = self.globals_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayerList
        var </xsl:text><xsl:value-of select="$arg0"/><xsl:text> = self.gdObjectsFactory_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDObjectFactory.get_3(((self.imageResources_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text>Height_1(0))), ((self.imageResources_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text>Height_1(0))), self.globals_pGD@NODE_ID@GDNode.BOMB_OBJECT_NAME)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        </xsl:text><xsl:value-of select="$arg0"/><xsl:text>.set_4(self.stringUtil_pGD@NODE_ID@GDNode.EMPTY_STRING, (((int(Invader2.X_0() + (J.jdiv(Invader2.Width_1(null), 2))) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000), Invader2.Y_0(), 6)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        processCreateWithGDObject_1(</xsl:text><xsl:value-of select="$arg0"/><xsl:text>)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        processEnd_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    
    func processCreate_0():
        super.processStats_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        var gameLayerArray = self.gameGlobals_pGD@NODE_ID@GDNode.tempGameLayerArray
        var Invader2GDGameLayer = gameLayerArray[5]
        var Invader2 = Invader2GDGameLayer.gdObject
        var </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayerList = self.globals_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayerList
        var </xsl:text><xsl:value-of select="$arg0"/><xsl:text> = self.gdObjectsFactory_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDObjectFactory.get_3(((self.imageResources_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text>Height_1(0))), ((self.imageResources_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text>Height_1(0))), self.globals_pGD@NODE_ID@GDNode.BOMB_OBJECT_NAME)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        </xsl:text><xsl:value-of select="$arg0"/><xsl:text>.set_4(self.stringUtil_pGD@NODE_ID@GDNode.EMPTY_STRING, (((int(Invader2.X_0() + (J.jdiv(Invader2.Width_1(null), 2))) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000), Invader2.Y_0(), 6)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        processCreateWithGDObject_1(</xsl:text><xsl:value-of select="$arg0"/><xsl:text>)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    
    func processCreateWithGDObject_1(gdObject):
        super.processCreateStats_1(gdObject)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        var stringBuilder = StringMaker.new().jinit_StringMaker_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        var </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer = null
        if (self.globals_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text>CacheGDGameLayerList.size_0() &lt; 1):
            if (self.gameGlobals_pGD@NODE_ID@GDNode.creationIndex[16] == Integer.MAX_VALUE):
                self.gameGlobals_pGD@NODE_ID@GDNode.creationIndex[16] = 0
            </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer = self.resources_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayerFactory.create_6(0, J.d_toString_0(stringBuilder.append_1(self.globals_pGD@NODE_ID@GDNode.BOMB_OBJECT_NAME).append_1(CommonSeps.getInstance_0().UNDERSCORE).appendint_1(self.gameGlobals_pGD@NODE_ID@GDNode.creationIndex[16])), gdObject, self.scale_pGD@NODE_ID@GDNode, self.scale_pGD@NODE_ID@GDNode, GDConditionWithGroupActions.jget_NULL_GD_CONDITION_WITH_GROUP_ACTIONS())
            if JThrowable.any_pending and JThrowable.pending != null: return false
            self.gameGlobals_pGD@NODE_ID@GDNode.creationIndex[16] = (self.gameGlobals_pGD@NODE_ID@GDNode.creationIndex[16] + 1)
        else:
            </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer = self.globals_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text>CacheGDGameLayerList.removeAt_1(0)
            if JThrowable.any_pending and JThrowable.pending != null: return false
            </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer.setGDObject_1(gdObject)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        var abToGBUtil = ABToGBUtil.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        var allBinaryGameLayerManager = abToGBUtil.allBinaryGameLayerManager
        self.gameGlobals_pGD@NODE_ID@GDNode.tempGameLayerArray[16] = </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer
        </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer.setAllBinaryGameLayerManager_1(allBinaryGameLayerManager)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        self.globals_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayerList.add_1(</xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        self.createdGameLayer_pGD@NODE_ID@GDNode = </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer
        return false
    
    func processMotion_2(motionGestureEvent, lastMotionGestureInput):
        super.processMotionStats_1(motionGestureEvent)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return process_0()
    
    func processCreateGD_1(gameLayerArray):
        var Invader2GDGameLayer = gameLayerArray[5]
        var Invader2 = Invader2GDGameLayer.gdObject
        var </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayerList = self.globals_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayerList
        var </xsl:text><xsl:value-of select="$arg0"/><xsl:text> = self.gdObjectsFactory_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDObjectFactory.get_3(((self.imageResources_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text>Height_1(0))), ((self.imageResources_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text>Height_1(0))), self.globals_pGD@NODE_ID@GDNode.BOMB_OBJECT_NAME)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        </xsl:text><xsl:value-of select="$arg0"/><xsl:text>.set_4(self.stringUtil_pGD@NODE_ID@GDNode.EMPTY_STRING, (((int(Invader2.X_0() + (J.jdiv(Invader2.Width_1(null), 2))) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000), Invader2.Y_0(), 6)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        processCreateWithGDObject_1(</xsl:text><xsl:value-of select="$arg0"/><xsl:text>)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return false
    
    func processGD_1(gameLayerArray):
        super.processGDStats_1(gameLayerArray)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        while true:
            var Invader2GDGameLayer = gameLayerArray[5]
            var Invader2 = Invader2GDGameLayer.gdObject
            var </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayerList = self.globals_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayerList
            var </xsl:text><xsl:value-of select="$arg0"/><xsl:text> = self.gdObjectsFactory_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDObjectFactory.get_3(((self.imageResources_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text>Height_1(0))), ((self.imageResources_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text>Height_1(0))), self.globals_pGD@NODE_ID@GDNode.BOMB_OBJECT_NAME)
            if JThrowable.any_pending and JThrowable.pending != null: break
            </xsl:text><xsl:value-of select="$arg0"/><xsl:text>.set_4(self.stringUtil_pGD@NODE_ID@GDNode.EMPTY_STRING, (((int(Invader2.X_0() + (J.jdiv(Invader2.Width_1(null), 2))) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000), Invader2.Y_0(), 6)
            if JThrowable.any_pending and JThrowable.pending != null: break
            processCreateWithGDObject_1(</xsl:text><xsl:value-of select="$arg0"/><xsl:text>)
            if JThrowable.any_pending and JThrowable.pending != null: break
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            self.logUtil.put_4((J.jstrs(self.commonStrings.EXCEPTION_LABEL) + J.jstrs(self.ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode)), self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    
    func processGDGameLayer_3(gameLayer, x, y):
        var gdObject = gameLayer.gdObject
        processGDObject_3(gdObject, x, y)
        if JThrowable.any_pending and JThrowable.pending != null: return
    
    func processGDObject_3(gdObject, x, y):
        JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
        return
    
    func processEnd_0():
        super.processEndStats_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        if not J.jsame(self.createdGameLayer_pGD@NODE_ID@GDNode, CollidableDestroyableDamageableLayer.getNullInstance_0()):
            var </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer = self.createdGameLayer_pGD@NODE_ID@GDNode
            </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer.updateGDObject_1(self.gdUtil_pGD@NODE_ID@GDNode.globalsGameTickTimeDelayHelper.timeDelta)
            if JThrowable.any_pending and JThrowable.pending != null: return
            var abToGBUtil = ABToGBUtil.getInstance_0()
            if JThrowable.any_pending and JThrowable.pending != null: return
            var allBinaryGameLayerManager = abToGBUtil.allBinaryGameLayerManager
            allBinaryGameLayerManager.insert_1(</xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer)
            if JThrowable.any_pending and JThrowable.pending != null: return
        else:
            pass
        if JThrowable.any_pending and JThrowable.pending != null: return
</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="actions21">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:variable name="arg0" select="translate(normalize-space(parameters[1]),'&quot;','')"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>class GD@NODE_ID@GDNode extends GDNode:
    const jinterfaces_GD@NODE_ID@GDNode = " "
    const jclassname_GD@NODE_ID@GDNode = "org.allbinary.game.canvas.node.action.GD@NODE_ID@GDNode"
    var jouter = null
    static func jnew(o):
        var r = GD@NODE_ID@GDNode.new()
        r.jouter = o
        return r
    var nullUtil_pGD@NODE_ID@GDNode = null
    var arrayUtil_pGD@NODE_ID@GDNode = null
    var stringUtil_pGD@NODE_ID@GDNode = null
    var tsUtil_pGD@NODE_ID@GDNode = null
    var basicColorUtil_pGD@NODE_ID@GDNode = null
    var virtualKeyboardEventHandler_pGD@NODE_ID@GDNode = null
    var smallBasicColorCacheFactory_pGD@NODE_ID@GDNode = null
    var gameTickTimeDelayHelper_pGD@NODE_ID@GDNode = null
    var gameGlobalsFactory_pGD@NODE_ID@GDNode = null
    var gdStrings_pGD@NODE_ID@GDNode = null
    var gdBehaviorUtil_pGD@NODE_ID@GDNode = null
    var abeClientInformation_pGD@NODE_ID@GDNode = null
    var gdUtil_pGD@NODE_ID@GDNode = null
    var gameGlobals_pGD@NODE_ID@GDNode = null
    var gdExtensionGDNodes_pGD@NODE_ID@GDNode = null
    var globalResources_pGD@NODE_ID@GDNode = null
    var gdGlobalsObjectsFactory_pGD@NODE_ID@GDNode = null
    var globals_pGD@NODE_ID@GDNode = null
    var gdObjectsFactory_pGD@NODE_ID@GDNode = null
    var imageResources_pGD@NODE_ID@GDNode = null
    var resources_pGD@NODE_ID@GDNode = null
    var scale_pGD@NODE_ID@GDNode = 0.0
    var ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode = "B: Action nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ type=ModVarScene parameters=</xsl:text><xsl:value-of select="$arg0"/><xsl:text>,+,1,"
    
    func jfields_GD@NODE_ID@GDNode():
        self.nullUtil_pGD@NODE_ID@GDNode = NullUtil.getInstance_0()
        self.arrayUtil_pGD@NODE_ID@GDNode = ArrayUtil.getInstance_0()
        self.stringUtil_pGD@NODE_ID@GDNode = StringUtil.getInstance_0()
        self.tsUtil_pGD@NODE_ID@GDNode = TsUtil.getInstance_0()
        self.basicColorUtil_pGD@NODE_ID@GDNode = BasicColorUtil.getInstance_0()
        self.virtualKeyboardEventHandler_pGD@NODE_ID@GDNode = VirtualKeyboardEventHandler.getInstance_0()
        self.smallBasicColorCacheFactory_pGD@NODE_ID@GDNode = SmallBasicColorCacheFactory.getInstance_0()
        self.gameTickTimeDelayHelper_pGD@NODE_ID@GDNode = GameTickTimeDelayHelperFactory.getInstance_0()
        self.gameGlobalsFactory_pGD@NODE_ID@GDNode = GameGlobalsFactory.getInstance_0()
        self.gdStrings_pGD@NODE_ID@GDNode = GDStrings.getInstance_0()
        self.gdBehaviorUtil_pGD@NODE_ID@GDNode = GDBehaviorUtil.getInstance_0()
        self.abeClientInformation_pGD@NODE_ID@GDNode = GDGameSoftwareInfo.jget_TEMP_HACK_CLIENT_INFORMATION()
        self.gdUtil_pGD@NODE_ID@GDNode = GDUtil.getInstance_0()
        self.gameGlobals_pGD@NODE_ID@GDNode = GDGameGlobals.getInstance_0()
        self.gdExtensionGDNodes_pGD@NODE_ID@GDNode = GDExtensionGDNodes.getInstance_0()
        self.globalResources_pGD@NODE_ID@GDNode = GDGlobalsGDResources.getInstance_0()
        self.gdGlobalsObjectsFactory_pGD@NODE_ID@GDNode = GDGlobalsGDObjectsFactory.getInstance_0()
        self.globals_pGD@NODE_ID@GDNode = GD0SpecialAnimationGlobals.getInstance_0()
        self.gdObjectsFactory_pGD@NODE_ID@GDNode = GD0GDObjectsFactory.getInstance_0()
        self.imageResources_pGD@NODE_ID@GDNode = GD0SpecialAnimationImageResources.getInstance_0()
        self.resources_pGD@NODE_ID@GDNode = GD0SpecialAnimationGDResources.getInstance_0()
        self.scale_pGD@NODE_ID@GDNode = GD0LayoutUtil.getInstance_0().scale
        return self
    
    func jinit_GD@NODE_ID@GDNode_0():
        super.jinit_GDNode_1(@NODE_ID@)
        self.jfields_GD@NODE_ID@GDNode()
        if JThrowable.any_pending and JThrowable.pending != null: return self
        return self
    
    func process_0():
        super.processStats_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        while true:
            self.globals_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text> = (((int(self.globals_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text> + 1) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000)
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            self.logUtil.put_4((J.jstrs(self.commonStrings.EXCEPTION_LABEL) + J.jstrs(self.ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode)), self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    
    func processMotion_2(motionGestureEvent, lastMotionGestureInput):
        super.processMotionStats_1(motionGestureEvent)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return process_0()
    
    func processGD_1(gameLayerArray):
        super.processGDStats_1(gameLayerArray)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        while true:
            var Invader2GDGameLayer = gameLayerArray[5]
            var Invader2 = Invader2GDGameLayer.gdObject
            self.globals_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text> = (((int(self.globals_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text> + 1) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000)
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            self.logUtil.put_4((J.jstrs(self.commonStrings.EXCEPTION_LABEL) + J.jstrs(self.ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode)), self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    
    func processGDGameLayer_3(gameLayer, x, y):
        var gdObject = gameLayer.gdObject
        processGDObject_3(gdObject, x, y)
        if JThrowable.any_pending and JThrowable.pending != null: return
    
    func processGDObject_3(gdObject, x, y):
        JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
        return
</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="actions22">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:variable name="arg0" select="translate(normalize-space(parameters[1]),'&quot;','')"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>class GD@NODE_ID@GDNode extends GDNode:
    const jinterfaces_GD@NODE_ID@GDNode = " "
    const jclassname_GD@NODE_ID@GDNode = "org.allbinary.game.canvas.node.action.GD@NODE_ID@GDNode"
    var jouter = null
    static func jnew(o):
        var r = GD@NODE_ID@GDNode.new()
        r.jouter = o
        return r
    var nullUtil_pGD@NODE_ID@GDNode = null
    var arrayUtil_pGD@NODE_ID@GDNode = null
    var stringUtil_pGD@NODE_ID@GDNode = null
    var tsUtil_pGD@NODE_ID@GDNode = null
    var basicColorUtil_pGD@NODE_ID@GDNode = null
    var virtualKeyboardEventHandler_pGD@NODE_ID@GDNode = null
    var smallBasicColorCacheFactory_pGD@NODE_ID@GDNode = null
    var gameTickTimeDelayHelper_pGD@NODE_ID@GDNode = null
    var gameGlobalsFactory_pGD@NODE_ID@GDNode = null
    var gdStrings_pGD@NODE_ID@GDNode = null
    var gdBehaviorUtil_pGD@NODE_ID@GDNode = null
    var abeClientInformation_pGD@NODE_ID@GDNode = null
    var gdUtil_pGD@NODE_ID@GDNode = null
    var gameGlobals_pGD@NODE_ID@GDNode = null
    var gdExtensionGDNodes_pGD@NODE_ID@GDNode = null
    var globalResources_pGD@NODE_ID@GDNode = null
    var gdGlobalsObjectsFactory_pGD@NODE_ID@GDNode = null
    var globals_pGD@NODE_ID@GDNode = null
    var gdObjectsFactory_pGD@NODE_ID@GDNode = null
    var imageResources_pGD@NODE_ID@GDNode = null
    var resources_pGD@NODE_ID@GDNode = null
    var scale_pGD@NODE_ID@GDNode = 0.0
    var ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode = "B: Action nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ type=MettreY parameters=</xsl:text><xsl:value-of select="$arg0"/><xsl:text>,=,152 + (20 * this.gdUtil.Variable(this.globals.enemyRow)),"
    
    func jfields_GD@NODE_ID@GDNode():
        self.nullUtil_pGD@NODE_ID@GDNode = NullUtil.getInstance_0()
        self.arrayUtil_pGD@NODE_ID@GDNode = ArrayUtil.getInstance_0()
        self.stringUtil_pGD@NODE_ID@GDNode = StringUtil.getInstance_0()
        self.tsUtil_pGD@NODE_ID@GDNode = TsUtil.getInstance_0()
        self.basicColorUtil_pGD@NODE_ID@GDNode = BasicColorUtil.getInstance_0()
        self.virtualKeyboardEventHandler_pGD@NODE_ID@GDNode = VirtualKeyboardEventHandler.getInstance_0()
        self.smallBasicColorCacheFactory_pGD@NODE_ID@GDNode = SmallBasicColorCacheFactory.getInstance_0()
        self.gameTickTimeDelayHelper_pGD@NODE_ID@GDNode = GameTickTimeDelayHelperFactory.getInstance_0()
        self.gameGlobalsFactory_pGD@NODE_ID@GDNode = GameGlobalsFactory.getInstance_0()
        self.gdStrings_pGD@NODE_ID@GDNode = GDStrings.getInstance_0()
        self.gdBehaviorUtil_pGD@NODE_ID@GDNode = GDBehaviorUtil.getInstance_0()
        self.abeClientInformation_pGD@NODE_ID@GDNode = GDGameSoftwareInfo.jget_TEMP_HACK_CLIENT_INFORMATION()
        self.gdUtil_pGD@NODE_ID@GDNode = GDUtil.getInstance_0()
        self.gameGlobals_pGD@NODE_ID@GDNode = GDGameGlobals.getInstance_0()
        self.gdExtensionGDNodes_pGD@NODE_ID@GDNode = GDExtensionGDNodes.getInstance_0()
        self.globalResources_pGD@NODE_ID@GDNode = GDGlobalsGDResources.getInstance_0()
        self.gdGlobalsObjectsFactory_pGD@NODE_ID@GDNode = GDGlobalsGDObjectsFactory.getInstance_0()
        self.globals_pGD@NODE_ID@GDNode = GD0SpecialAnimationGlobals.getInstance_0()
        self.gdObjectsFactory_pGD@NODE_ID@GDNode = GD0GDObjectsFactory.getInstance_0()
        self.imageResources_pGD@NODE_ID@GDNode = GD0SpecialAnimationImageResources.getInstance_0()
        self.resources_pGD@NODE_ID@GDNode = GD0SpecialAnimationGDResources.getInstance_0()
        self.scale_pGD@NODE_ID@GDNode = GD0LayoutUtil.getInstance_0().scale
        return self
    
    func jinit_GD@NODE_ID@GDNode_0():
        super.jinit_GDNode_1(@NODE_ID@)
        self.jfields_GD@NODE_ID@GDNode()
        if JThrowable.any_pending and JThrowable.pending != null: return self
        return self
    
    func process_0():
        var result = true
        while true:
            var gameLayerArray = self.gameGlobals_pGD@NODE_ID@GDNode.tempGameLayerArray
            var </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayerList = self.globals_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayerList
            var size2 = </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayerList.size_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            var </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer = null
            var </xsl:text><xsl:value-of select="$arg0"/><xsl:text> = null
            if true:
                var index2 = 0
                while (index2 &lt; size2):
                    </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer = </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayerList.get_1(index2)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    </xsl:text><xsl:value-of select="$arg0"/><xsl:text> = </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer.gdObject
                    </xsl:text><xsl:value-of select="$arg0"/><xsl:text>.setY_1_double((152 + ((20 * self.gdUtil_pGD@NODE_ID@GDNode.Variable_1_int(self.globals_pGD@NODE_ID@GDNode.enemyRow)))))
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer.updatePosition_0()
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    index2 = J.jint(index2 + 1)
            if JThrowable.any_pending and JThrowable.pending != null: break
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            self.logUtil.put_4((J.jstrs(self.commonStrings.EXCEPTION_LABEL) + J.jstrs(self.ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode)), self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return result
    
    func processMotion_2(motionGestureEvent, lastMotionGestureInput):
        super.processMotionStats_1(motionGestureEvent)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return process_0()
    
    func processGD_1(gameLayerArray):
        while true:
            var </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer = gameLayerArray[6]
            var </xsl:text><xsl:value-of select="$arg0"/><xsl:text> = </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer.gdObject
            </xsl:text><xsl:value-of select="$arg0"/><xsl:text>.setY_1_double((152 + ((20 * self.gdUtil_pGD@NODE_ID@GDNode.Variable_1_int(self.globals_pGD@NODE_ID@GDNode.enemyRow)))))
            if JThrowable.any_pending and JThrowable.pending != null: break
            </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer.updatePosition_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            self.logUtil.put_4((J.jstrs(self.commonStrings.EXCEPTION_LABEL) + J.jstrs(self.ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode)), self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    
    func processGDGameLayer_3(gameLayer, x, y):
        var gdObject = gameLayer.gdObject
        processGDObject_3(gdObject, x, y)
        if JThrowable.any_pending and JThrowable.pending != null: return
    
    func processGDObject_3(gdObject, x, y):
        gdObject.setY_1_int(y)
        if JThrowable.any_pending and JThrowable.pending != null: return
</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="actions23">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:variable name="arg0" select="translate(normalize-space(parameters[1]),'&quot;','')"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>class GD@NODE_ID@GDNode extends GDNode:
    const jinterfaces_GD@NODE_ID@GDNode = " "
    const jclassname_GD@NODE_ID@GDNode = "org.allbinary.game.canvas.node.action.GD@NODE_ID@GDNode"
    var jouter = null
    static func jnew(o):
        var r = GD@NODE_ID@GDNode.new()
        r.jouter = o
        return r
    var nullUtil_pGD@NODE_ID@GDNode = null
    var arrayUtil_pGD@NODE_ID@GDNode = null
    var stringUtil_pGD@NODE_ID@GDNode = null
    var tsUtil_pGD@NODE_ID@GDNode = null
    var basicColorUtil_pGD@NODE_ID@GDNode = null
    var virtualKeyboardEventHandler_pGD@NODE_ID@GDNode = null
    var smallBasicColorCacheFactory_pGD@NODE_ID@GDNode = null
    var gameTickTimeDelayHelper_pGD@NODE_ID@GDNode = null
    var gameGlobalsFactory_pGD@NODE_ID@GDNode = null
    var gdStrings_pGD@NODE_ID@GDNode = null
    var gdBehaviorUtil_pGD@NODE_ID@GDNode = null
    var abeClientInformation_pGD@NODE_ID@GDNode = null
    var gdUtil_pGD@NODE_ID@GDNode = null
    var gameGlobals_pGD@NODE_ID@GDNode = null
    var gdExtensionGDNodes_pGD@NODE_ID@GDNode = null
    var globalResources_pGD@NODE_ID@GDNode = null
    var gdGlobalsObjectsFactory_pGD@NODE_ID@GDNode = null
    var globals_pGD@NODE_ID@GDNode = null
    var gdObjectsFactory_pGD@NODE_ID@GDNode = null
    var imageResources_pGD@NODE_ID@GDNode = null
    var resources_pGD@NODE_ID@GDNode = null
    var scale_pGD@NODE_ID@GDNode = 0.0
    var ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode = "B: Action nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ type=ModVarScene parameters=</xsl:text><xsl:value-of select="$arg0"/><xsl:text>,=,this.gdUtil.Random(30),"
    
    func jfields_GD@NODE_ID@GDNode():
        self.nullUtil_pGD@NODE_ID@GDNode = NullUtil.getInstance_0()
        self.arrayUtil_pGD@NODE_ID@GDNode = ArrayUtil.getInstance_0()
        self.stringUtil_pGD@NODE_ID@GDNode = StringUtil.getInstance_0()
        self.tsUtil_pGD@NODE_ID@GDNode = TsUtil.getInstance_0()
        self.basicColorUtil_pGD@NODE_ID@GDNode = BasicColorUtil.getInstance_0()
        self.virtualKeyboardEventHandler_pGD@NODE_ID@GDNode = VirtualKeyboardEventHandler.getInstance_0()
        self.smallBasicColorCacheFactory_pGD@NODE_ID@GDNode = SmallBasicColorCacheFactory.getInstance_0()
        self.gameTickTimeDelayHelper_pGD@NODE_ID@GDNode = GameTickTimeDelayHelperFactory.getInstance_0()
        self.gameGlobalsFactory_pGD@NODE_ID@GDNode = GameGlobalsFactory.getInstance_0()
        self.gdStrings_pGD@NODE_ID@GDNode = GDStrings.getInstance_0()
        self.gdBehaviorUtil_pGD@NODE_ID@GDNode = GDBehaviorUtil.getInstance_0()
        self.abeClientInformation_pGD@NODE_ID@GDNode = GDGameSoftwareInfo.jget_TEMP_HACK_CLIENT_INFORMATION()
        self.gdUtil_pGD@NODE_ID@GDNode = GDUtil.getInstance_0()
        self.gameGlobals_pGD@NODE_ID@GDNode = GDGameGlobals.getInstance_0()
        self.gdExtensionGDNodes_pGD@NODE_ID@GDNode = GDExtensionGDNodes.getInstance_0()
        self.globalResources_pGD@NODE_ID@GDNode = GDGlobalsGDResources.getInstance_0()
        self.gdGlobalsObjectsFactory_pGD@NODE_ID@GDNode = GDGlobalsGDObjectsFactory.getInstance_0()
        self.globals_pGD@NODE_ID@GDNode = GD0SpecialAnimationGlobals.getInstance_0()
        self.gdObjectsFactory_pGD@NODE_ID@GDNode = GD0GDObjectsFactory.getInstance_0()
        self.imageResources_pGD@NODE_ID@GDNode = GD0SpecialAnimationImageResources.getInstance_0()
        self.resources_pGD@NODE_ID@GDNode = GD0SpecialAnimationGDResources.getInstance_0()
        self.scale_pGD@NODE_ID@GDNode = GD0LayoutUtil.getInstance_0().scale
        return self
    
    func jinit_GD@NODE_ID@GDNode_0():
        super.jinit_GDNode_1(@NODE_ID@)
        self.jfields_GD@NODE_ID@GDNode()
        if JThrowable.any_pending and JThrowable.pending != null: return self
        return self
    
    func process_0():
        super.processStats_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        while true:
            self.globals_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text> = self.gdUtil_pGD@NODE_ID@GDNode.Random_1_int(30)
            if JThrowable.any_pending and JThrowable.pending != null: break
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            self.logUtil.put_4((J.jstrs(self.commonStrings.EXCEPTION_LABEL) + J.jstrs(self.ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode)), self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    
    func processMotion_2(motionGestureEvent, lastMotionGestureInput):
        super.processMotionStats_1(motionGestureEvent)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return process_0()
    
    func processGD_1(gameLayerArray):
        super.processGDStats_1(gameLayerArray)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        while true:
            var Invader3GDGameLayer = gameLayerArray[6]
            var Invader3 = Invader3GDGameLayer.gdObject
            self.globals_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text> = self.gdUtil_pGD@NODE_ID@GDNode.Random_1_int(30)
            if JThrowable.any_pending and JThrowable.pending != null: break
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            self.logUtil.put_4((J.jstrs(self.commonStrings.EXCEPTION_LABEL) + J.jstrs(self.ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode)), self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    
    func processGDGameLayer_3(gameLayer, x, y):
        var gdObject = gameLayer.gdObject
        processGDObject_3(gdObject, x, y)
        if JThrowable.any_pending and JThrowable.pending != null: return
    
    func processGDObject_3(gdObject, x, y):
        JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
        return
</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="actions24">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:variable name="arg0" select="translate(normalize-space(parameters[2]),'&quot;','')"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>class GD@NODE_ID@GDNode extends GDNode:
    const jinterfaces_GD@NODE_ID@GDNode = " "
    const jclassname_GD@NODE_ID@GDNode = "org.allbinary.game.canvas.node.action.GD@NODE_ID@GDNode"
    var jouter = null
    static func jnew(o):
        var r = GD@NODE_ID@GDNode.new()
        r.jouter = o
        return r
    var nullUtil_pGD@NODE_ID@GDNode = null
    var arrayUtil_pGD@NODE_ID@GDNode = null
    var stringUtil_pGD@NODE_ID@GDNode = null
    var tsUtil_pGD@NODE_ID@GDNode = null
    var basicColorUtil_pGD@NODE_ID@GDNode = null
    var virtualKeyboardEventHandler_pGD@NODE_ID@GDNode = null
    var smallBasicColorCacheFactory_pGD@NODE_ID@GDNode = null
    var gameTickTimeDelayHelper_pGD@NODE_ID@GDNode = null
    var gameGlobalsFactory_pGD@NODE_ID@GDNode = null
    var gdStrings_pGD@NODE_ID@GDNode = null
    var gdBehaviorUtil_pGD@NODE_ID@GDNode = null
    var abeClientInformation_pGD@NODE_ID@GDNode = null
    var gdUtil_pGD@NODE_ID@GDNode = null
    var gameGlobals_pGD@NODE_ID@GDNode = null
    var gdExtensionGDNodes_pGD@NODE_ID@GDNode = null
    var globalResources_pGD@NODE_ID@GDNode = null
    var gdGlobalsObjectsFactory_pGD@NODE_ID@GDNode = null
    var globals_pGD@NODE_ID@GDNode = null
    var gdObjectsFactory_pGD@NODE_ID@GDNode = null
    var imageResources_pGD@NODE_ID@GDNode = null
    var resources_pGD@NODE_ID@GDNode = null
    var scale_pGD@NODE_ID@GDNode = 0.0
    var ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode = "B: Action nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ type=Create parameters=,</xsl:text><xsl:value-of select="$arg0"/><xsl:text>,Invader3.X() + (Invader3.Width(null) / 2),Invader3.Y(),,"
    var createdGameLayer_pGD@NODE_ID@GDNode = null
    
    func jfields_GD@NODE_ID@GDNode():
        self.nullUtil_pGD@NODE_ID@GDNode = NullUtil.getInstance_0()
        self.arrayUtil_pGD@NODE_ID@GDNode = ArrayUtil.getInstance_0()
        self.stringUtil_pGD@NODE_ID@GDNode = StringUtil.getInstance_0()
        self.tsUtil_pGD@NODE_ID@GDNode = TsUtil.getInstance_0()
        self.basicColorUtil_pGD@NODE_ID@GDNode = BasicColorUtil.getInstance_0()
        self.virtualKeyboardEventHandler_pGD@NODE_ID@GDNode = VirtualKeyboardEventHandler.getInstance_0()
        self.smallBasicColorCacheFactory_pGD@NODE_ID@GDNode = SmallBasicColorCacheFactory.getInstance_0()
        self.gameTickTimeDelayHelper_pGD@NODE_ID@GDNode = GameTickTimeDelayHelperFactory.getInstance_0()
        self.gameGlobalsFactory_pGD@NODE_ID@GDNode = GameGlobalsFactory.getInstance_0()
        self.gdStrings_pGD@NODE_ID@GDNode = GDStrings.getInstance_0()
        self.gdBehaviorUtil_pGD@NODE_ID@GDNode = GDBehaviorUtil.getInstance_0()
        self.abeClientInformation_pGD@NODE_ID@GDNode = GDGameSoftwareInfo.jget_TEMP_HACK_CLIENT_INFORMATION()
        self.gdUtil_pGD@NODE_ID@GDNode = GDUtil.getInstance_0()
        self.gameGlobals_pGD@NODE_ID@GDNode = GDGameGlobals.getInstance_0()
        self.gdExtensionGDNodes_pGD@NODE_ID@GDNode = GDExtensionGDNodes.getInstance_0()
        self.globalResources_pGD@NODE_ID@GDNode = GDGlobalsGDResources.getInstance_0()
        self.gdGlobalsObjectsFactory_pGD@NODE_ID@GDNode = GDGlobalsGDObjectsFactory.getInstance_0()
        self.globals_pGD@NODE_ID@GDNode = GD0SpecialAnimationGlobals.getInstance_0()
        self.gdObjectsFactory_pGD@NODE_ID@GDNode = GD0GDObjectsFactory.getInstance_0()
        self.imageResources_pGD@NODE_ID@GDNode = GD0SpecialAnimationImageResources.getInstance_0()
        self.resources_pGD@NODE_ID@GDNode = GD0SpecialAnimationGDResources.getInstance_0()
        self.scale_pGD@NODE_ID@GDNode = GD0LayoutUtil.getInstance_0().scale
        self.createdGameLayer_pGD@NODE_ID@GDNode = CollidableDestroyableDamageableLayer.getNullInstance_0()
        return self
    
    func jinit_GD@NODE_ID@GDNode_0():
        super.jinit_GDNode_1(@NODE_ID@)
        self.jfields_GD@NODE_ID@GDNode()
        if JThrowable.any_pending and JThrowable.pending != null: return self
        return self
    
    func process_0():
        super.processStats_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        var gameLayerArray = self.gameGlobals_pGD@NODE_ID@GDNode.tempGameLayerArray
        var Invader3GDGameLayer = gameLayerArray[6]
        var Invader3 = Invader3GDGameLayer.gdObject
        var </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayerList = self.globals_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayerList
        var </xsl:text><xsl:value-of select="$arg0"/><xsl:text> = self.gdObjectsFactory_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDObjectFactory.get_3(((self.imageResources_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text>Height_1(0))), ((self.imageResources_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text>Height_1(0))), self.globals_pGD@NODE_ID@GDNode.BOMB_OBJECT_NAME)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        </xsl:text><xsl:value-of select="$arg0"/><xsl:text>.set_4(self.stringUtil_pGD@NODE_ID@GDNode.EMPTY_STRING, (((int(Invader3.X_0() + (J.jdiv(Invader3.Width_1(null), 2))) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000), Invader3.Y_0(), 6)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        processCreateWithGDObject_1(</xsl:text><xsl:value-of select="$arg0"/><xsl:text>)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        processEnd_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    
    func processCreate_0():
        super.processStats_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        var gameLayerArray = self.gameGlobals_pGD@NODE_ID@GDNode.tempGameLayerArray
        var Invader3GDGameLayer = gameLayerArray[6]
        var Invader3 = Invader3GDGameLayer.gdObject
        var </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayerList = self.globals_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayerList
        var </xsl:text><xsl:value-of select="$arg0"/><xsl:text> = self.gdObjectsFactory_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDObjectFactory.get_3(((self.imageResources_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text>Height_1(0))), ((self.imageResources_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text>Height_1(0))), self.globals_pGD@NODE_ID@GDNode.BOMB_OBJECT_NAME)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        </xsl:text><xsl:value-of select="$arg0"/><xsl:text>.set_4(self.stringUtil_pGD@NODE_ID@GDNode.EMPTY_STRING, (((int(Invader3.X_0() + (J.jdiv(Invader3.Width_1(null), 2))) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000), Invader3.Y_0(), 6)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        processCreateWithGDObject_1(</xsl:text><xsl:value-of select="$arg0"/><xsl:text>)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    
    func processCreateWithGDObject_1(gdObject):
        super.processCreateStats_1(gdObject)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        var stringBuilder = StringMaker.new().jinit_StringMaker_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        var </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer = null
        if (self.globals_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text>CacheGDGameLayerList.size_0() &lt; 1):
            if (self.gameGlobals_pGD@NODE_ID@GDNode.creationIndex[16] == Integer.MAX_VALUE):
                self.gameGlobals_pGD@NODE_ID@GDNode.creationIndex[16] = 0
            </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer = self.resources_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayerFactory.create_6(0, J.d_toString_0(stringBuilder.append_1(self.globals_pGD@NODE_ID@GDNode.BOMB_OBJECT_NAME).append_1(CommonSeps.getInstance_0().UNDERSCORE).appendint_1(self.gameGlobals_pGD@NODE_ID@GDNode.creationIndex[16])), gdObject, self.scale_pGD@NODE_ID@GDNode, self.scale_pGD@NODE_ID@GDNode, GDConditionWithGroupActions.jget_NULL_GD_CONDITION_WITH_GROUP_ACTIONS())
            if JThrowable.any_pending and JThrowable.pending != null: return false
            self.gameGlobals_pGD@NODE_ID@GDNode.creationIndex[16] = (self.gameGlobals_pGD@NODE_ID@GDNode.creationIndex[16] + 1)
        else:
            </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer = self.globals_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text>CacheGDGameLayerList.removeAt_1(0)
            if JThrowable.any_pending and JThrowable.pending != null: return false
            </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer.setGDObject_1(gdObject)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        var abToGBUtil = ABToGBUtil.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        var allBinaryGameLayerManager = abToGBUtil.allBinaryGameLayerManager
        self.gameGlobals_pGD@NODE_ID@GDNode.tempGameLayerArray[16] = </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer
        </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer.setAllBinaryGameLayerManager_1(allBinaryGameLayerManager)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        self.globals_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayerList.add_1(</xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        self.createdGameLayer_pGD@NODE_ID@GDNode = </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer
        return false
    
    func processMotion_2(motionGestureEvent, lastMotionGestureInput):
        super.processMotionStats_1(motionGestureEvent)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return process_0()
    
    func processCreateGD_1(gameLayerArray):
        var Invader3GDGameLayer = gameLayerArray[6]
        var Invader3 = Invader3GDGameLayer.gdObject
        var </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayerList = self.globals_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayerList
        var </xsl:text><xsl:value-of select="$arg0"/><xsl:text> = self.gdObjectsFactory_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDObjectFactory.get_3(((self.imageResources_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text>Height_1(0))), ((self.imageResources_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text>Height_1(0))), self.globals_pGD@NODE_ID@GDNode.BOMB_OBJECT_NAME)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        </xsl:text><xsl:value-of select="$arg0"/><xsl:text>.set_4(self.stringUtil_pGD@NODE_ID@GDNode.EMPTY_STRING, (((int(Invader3.X_0() + (J.jdiv(Invader3.Width_1(null), 2))) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000), Invader3.Y_0(), 6)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        processCreateWithGDObject_1(</xsl:text><xsl:value-of select="$arg0"/><xsl:text>)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return false
    
    func processGD_1(gameLayerArray):
        super.processGDStats_1(gameLayerArray)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        while true:
            var Invader3GDGameLayer = gameLayerArray[6]
            var Invader3 = Invader3GDGameLayer.gdObject
            var </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayerList = self.globals_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayerList
            var </xsl:text><xsl:value-of select="$arg0"/><xsl:text> = self.gdObjectsFactory_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDObjectFactory.get_3(((self.imageResources_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text>Height_1(0))), ((self.imageResources_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text>Height_1(0))), self.globals_pGD@NODE_ID@GDNode.BOMB_OBJECT_NAME)
            if JThrowable.any_pending and JThrowable.pending != null: break
            </xsl:text><xsl:value-of select="$arg0"/><xsl:text>.set_4(self.stringUtil_pGD@NODE_ID@GDNode.EMPTY_STRING, (((int(Invader3.X_0() + (J.jdiv(Invader3.Width_1(null), 2))) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000), Invader3.Y_0(), 6)
            if JThrowable.any_pending and JThrowable.pending != null: break
            processCreateWithGDObject_1(</xsl:text><xsl:value-of select="$arg0"/><xsl:text>)
            if JThrowable.any_pending and JThrowable.pending != null: break
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            self.logUtil.put_4((J.jstrs(self.commonStrings.EXCEPTION_LABEL) + J.jstrs(self.ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode)), self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    
    func processGDGameLayer_3(gameLayer, x, y):
        var gdObject = gameLayer.gdObject
        processGDObject_3(gdObject, x, y)
        if JThrowable.any_pending and JThrowable.pending != null: return
    
    func processGDObject_3(gdObject, x, y):
        JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
        return
    
    func processEnd_0():
        super.processEndStats_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        if not J.jsame(self.createdGameLayer_pGD@NODE_ID@GDNode, CollidableDestroyableDamageableLayer.getNullInstance_0()):
            var </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer = self.createdGameLayer_pGD@NODE_ID@GDNode
            </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer.updateGDObject_1(self.gdUtil_pGD@NODE_ID@GDNode.globalsGameTickTimeDelayHelper.timeDelta)
            if JThrowable.any_pending and JThrowable.pending != null: return
            var abToGBUtil = ABToGBUtil.getInstance_0()
            if JThrowable.any_pending and JThrowable.pending != null: return
            var allBinaryGameLayerManager = abToGBUtil.allBinaryGameLayerManager
            allBinaryGameLayerManager.insert_1(</xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer)
            if JThrowable.any_pending and JThrowable.pending != null: return
        else:
            pass
        if JThrowable.any_pending and JThrowable.pending != null: return
</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="actions25">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:variable name="arg0" select="translate(normalize-space(parameters[1]),'&quot;','')"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>class GD@NODE_ID@GDNode extends GDNode:
    const jinterfaces_GD@NODE_ID@GDNode = " "
    const jclassname_GD@NODE_ID@GDNode = "org.allbinary.game.canvas.node.action.GD@NODE_ID@GDNode"
    var jouter = null
    static func jnew(o):
        var r = GD@NODE_ID@GDNode.new()
        r.jouter = o
        return r
    var nullUtil_pGD@NODE_ID@GDNode = null
    var arrayUtil_pGD@NODE_ID@GDNode = null
    var stringUtil_pGD@NODE_ID@GDNode = null
    var tsUtil_pGD@NODE_ID@GDNode = null
    var basicColorUtil_pGD@NODE_ID@GDNode = null
    var virtualKeyboardEventHandler_pGD@NODE_ID@GDNode = null
    var smallBasicColorCacheFactory_pGD@NODE_ID@GDNode = null
    var gameTickTimeDelayHelper_pGD@NODE_ID@GDNode = null
    var gameGlobalsFactory_pGD@NODE_ID@GDNode = null
    var gdStrings_pGD@NODE_ID@GDNode = null
    var gdBehaviorUtil_pGD@NODE_ID@GDNode = null
    var abeClientInformation_pGD@NODE_ID@GDNode = null
    var gdUtil_pGD@NODE_ID@GDNode = null
    var gameGlobals_pGD@NODE_ID@GDNode = null
    var gdExtensionGDNodes_pGD@NODE_ID@GDNode = null
    var globalResources_pGD@NODE_ID@GDNode = null
    var gdGlobalsObjectsFactory_pGD@NODE_ID@GDNode = null
    var globals_pGD@NODE_ID@GDNode = null
    var gdObjectsFactory_pGD@NODE_ID@GDNode = null
    var imageResources_pGD@NODE_ID@GDNode = null
    var resources_pGD@NODE_ID@GDNode = null
    var scale_pGD@NODE_ID@GDNode = 0.0
    var ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode = "B: Action nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ type=ModVarScene parameters=</xsl:text><xsl:value-of select="$arg0"/><xsl:text>,+,1,"
    
    func jfields_GD@NODE_ID@GDNode():
        self.nullUtil_pGD@NODE_ID@GDNode = NullUtil.getInstance_0()
        self.arrayUtil_pGD@NODE_ID@GDNode = ArrayUtil.getInstance_0()
        self.stringUtil_pGD@NODE_ID@GDNode = StringUtil.getInstance_0()
        self.tsUtil_pGD@NODE_ID@GDNode = TsUtil.getInstance_0()
        self.basicColorUtil_pGD@NODE_ID@GDNode = BasicColorUtil.getInstance_0()
        self.virtualKeyboardEventHandler_pGD@NODE_ID@GDNode = VirtualKeyboardEventHandler.getInstance_0()
        self.smallBasicColorCacheFactory_pGD@NODE_ID@GDNode = SmallBasicColorCacheFactory.getInstance_0()
        self.gameTickTimeDelayHelper_pGD@NODE_ID@GDNode = GameTickTimeDelayHelperFactory.getInstance_0()
        self.gameGlobalsFactory_pGD@NODE_ID@GDNode = GameGlobalsFactory.getInstance_0()
        self.gdStrings_pGD@NODE_ID@GDNode = GDStrings.getInstance_0()
        self.gdBehaviorUtil_pGD@NODE_ID@GDNode = GDBehaviorUtil.getInstance_0()
        self.abeClientInformation_pGD@NODE_ID@GDNode = GDGameSoftwareInfo.jget_TEMP_HACK_CLIENT_INFORMATION()
        self.gdUtil_pGD@NODE_ID@GDNode = GDUtil.getInstance_0()
        self.gameGlobals_pGD@NODE_ID@GDNode = GDGameGlobals.getInstance_0()
        self.gdExtensionGDNodes_pGD@NODE_ID@GDNode = GDExtensionGDNodes.getInstance_0()
        self.globalResources_pGD@NODE_ID@GDNode = GDGlobalsGDResources.getInstance_0()
        self.gdGlobalsObjectsFactory_pGD@NODE_ID@GDNode = GDGlobalsGDObjectsFactory.getInstance_0()
        self.globals_pGD@NODE_ID@GDNode = GD0SpecialAnimationGlobals.getInstance_0()
        self.gdObjectsFactory_pGD@NODE_ID@GDNode = GD0GDObjectsFactory.getInstance_0()
        self.imageResources_pGD@NODE_ID@GDNode = GD0SpecialAnimationImageResources.getInstance_0()
        self.resources_pGD@NODE_ID@GDNode = GD0SpecialAnimationGDResources.getInstance_0()
        self.scale_pGD@NODE_ID@GDNode = GD0LayoutUtil.getInstance_0().scale
        return self
    
    func jinit_GD@NODE_ID@GDNode_0():
        super.jinit_GDNode_1(@NODE_ID@)
        self.jfields_GD@NODE_ID@GDNode()
        if JThrowable.any_pending and JThrowable.pending != null: return self
        return self
    
    func process_0():
        super.processStats_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        while true:
            self.globals_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text> = (((int(self.globals_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text> + 1) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000)
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            self.logUtil.put_4((J.jstrs(self.commonStrings.EXCEPTION_LABEL) + J.jstrs(self.ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode)), self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    
    func processMotion_2(motionGestureEvent, lastMotionGestureInput):
        super.processMotionStats_1(motionGestureEvent)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return process_0()
    
    func processGD_1(gameLayerArray):
        super.processGDStats_1(gameLayerArray)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        while true:
            var Invader3GDGameLayer = gameLayerArray[6]
            var Invader3 = Invader3GDGameLayer.gdObject
            self.globals_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text> = (((int(self.globals_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text> + 1) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000)
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            self.logUtil.put_4((J.jstrs(self.commonStrings.EXCEPTION_LABEL) + J.jstrs(self.ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode)), self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    
    func processGDGameLayer_3(gameLayer, x, y):
        var gdObject = gameLayer.gdObject
        processGDObject_3(gdObject, x, y)
        if JThrowable.any_pending and JThrowable.pending != null: return
    
    func processGDObject_3(gdObject, x, y):
        JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
        return
</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="actions26">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>class GD@NODE_ID@GDNode extends GDNode:
    const jinterfaces_GD@NODE_ID@GDNode = " "
    const jclassname_GD@NODE_ID@GDNode = "org.allbinary.game.canvas.node.action.GD@NODE_ID@GDNode"
    var jouter = null
    static func jnew(o):
        var r = GD@NODE_ID@GDNode.new()
        r.jouter = o
        return r
    var nullUtil_pGD@NODE_ID@GDNode = null
    var arrayUtil_pGD@NODE_ID@GDNode = null
    var stringUtil_pGD@NODE_ID@GDNode = null
    var tsUtil_pGD@NODE_ID@GDNode = null
    var basicColorUtil_pGD@NODE_ID@GDNode = null
    var virtualKeyboardEventHandler_pGD@NODE_ID@GDNode = null
    var smallBasicColorCacheFactory_pGD@NODE_ID@GDNode = null
    var gameTickTimeDelayHelper_pGD@NODE_ID@GDNode = null
    var gameGlobalsFactory_pGD@NODE_ID@GDNode = null
    var gdStrings_pGD@NODE_ID@GDNode = null
    var gdBehaviorUtil_pGD@NODE_ID@GDNode = null
    var abeClientInformation_pGD@NODE_ID@GDNode = null
    var gdUtil_pGD@NODE_ID@GDNode = null
    var gameGlobals_pGD@NODE_ID@GDNode = null
    var gdExtensionGDNodes_pGD@NODE_ID@GDNode = null
    var globalResources_pGD@NODE_ID@GDNode = null
    var gdGlobalsObjectsFactory_pGD@NODE_ID@GDNode = null
    var globals_pGD@NODE_ID@GDNode = null
    var gdObjectsFactory_pGD@NODE_ID@GDNode = null
    var imageResources_pGD@NODE_ID@GDNode = null
    var resources_pGD@NODE_ID@GDNode = null
    var scale_pGD@NODE_ID@GDNode = 0.0
    var ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode = "B: Action nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ type=PlaySoundOnChannel parameters=,bomb_laserretro_003.ogg,3,30,100,,"
    
    func jfields_GD@NODE_ID@GDNode():
        self.nullUtil_pGD@NODE_ID@GDNode = NullUtil.getInstance_0()
        self.arrayUtil_pGD@NODE_ID@GDNode = ArrayUtil.getInstance_0()
        self.stringUtil_pGD@NODE_ID@GDNode = StringUtil.getInstance_0()
        self.tsUtil_pGD@NODE_ID@GDNode = TsUtil.getInstance_0()
        self.basicColorUtil_pGD@NODE_ID@GDNode = BasicColorUtil.getInstance_0()
        self.virtualKeyboardEventHandler_pGD@NODE_ID@GDNode = VirtualKeyboardEventHandler.getInstance_0()
        self.smallBasicColorCacheFactory_pGD@NODE_ID@GDNode = SmallBasicColorCacheFactory.getInstance_0()
        self.gameTickTimeDelayHelper_pGD@NODE_ID@GDNode = GameTickTimeDelayHelperFactory.getInstance_0()
        self.gameGlobalsFactory_pGD@NODE_ID@GDNode = GameGlobalsFactory.getInstance_0()
        self.gdStrings_pGD@NODE_ID@GDNode = GDStrings.getInstance_0()
        self.gdBehaviorUtil_pGD@NODE_ID@GDNode = GDBehaviorUtil.getInstance_0()
        self.abeClientInformation_pGD@NODE_ID@GDNode = GDGameSoftwareInfo.jget_TEMP_HACK_CLIENT_INFORMATION()
        self.gdUtil_pGD@NODE_ID@GDNode = GDUtil.getInstance_0()
        self.gameGlobals_pGD@NODE_ID@GDNode = GDGameGlobals.getInstance_0()
        self.gdExtensionGDNodes_pGD@NODE_ID@GDNode = GDExtensionGDNodes.getInstance_0()
        self.globalResources_pGD@NODE_ID@GDNode = GDGlobalsGDResources.getInstance_0()
        self.gdGlobalsObjectsFactory_pGD@NODE_ID@GDNode = GDGlobalsGDObjectsFactory.getInstance_0()
        self.globals_pGD@NODE_ID@GDNode = GD0SpecialAnimationGlobals.getInstance_0()
        self.gdObjectsFactory_pGD@NODE_ID@GDNode = GD0GDObjectsFactory.getInstance_0()
        self.imageResources_pGD@NODE_ID@GDNode = GD0SpecialAnimationImageResources.getInstance_0()
        self.resources_pGD@NODE_ID@GDNode = GD0SpecialAnimationGDResources.getInstance_0()
        self.scale_pGD@NODE_ID@GDNode = GD0LayoutUtil.getInstance_0().scale
        return self
    
    func jinit_GD@NODE_ID@GDNode_0():
        super.jinit_GDNode_1(@NODE_ID@)
        self.jfields_GD@NODE_ID@GDNode()
        if JThrowable.any_pending and JThrowable.pending != null: return self
        return self
    
    func process_0():
        super.processStats_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        while true:
            var sound = GDBombLaserretro003Sound.getInstance_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            var player = sound.getPlayerP_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            var leftVolume = 100
            var rightVolume = 100
            var volume = 100
            leftVolume = volume
            rightVolume = volume
            player.setVolume_2(leftVolume, rightVolume)
            if JThrowable.any_pending and JThrowable.pending != null: break
            if (not self.gameGlobals_pGD@NODE_ID@GDNode.channelSoundArray[3].contains_1(sound)):
                self.gameGlobals_pGD@NODE_ID@GDNode.channelSoundArray[3].add_1(sound)
                if JThrowable.any_pending and JThrowable.pending != null: break
            if JThrowable.any_pending and JThrowable.pending != null: break
            player.start_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            self.logUtil.put_4(self.ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode, self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    
    func processIndex_1(index):
        return process_0()
    
    func processMotion_2(motionGestureEvent, lastMotionGestureInput):
        super.processMotionStats_1(motionGestureEvent)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return process_0()
    
    func processGD_1(gameLayerArray):
        super.processGDStats_1(gameLayerArray)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        while true:
            var jreturnN239276 = process_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            return jreturnN239276
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            self.logUtil.put_4((J.jstrs(self.commonStrings.EXCEPTION_LABEL) + J.jstrs(self.ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode)), self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    
    func processGDGameLayer_3(gameLayer, x, y):
        var gdObject = gameLayer.gdObject
        processGDObject_3(gdObject, x, y)
        if JThrowable.any_pending and JThrowable.pending != null: return
    
    func processGDObject_3(gdObject, x, y):
        JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
        return
</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="actions27">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:variable name="amount" select="normalize-space(parameters[3])"/><xsl:if test="string-length($amount)=0 or translate($amount,'0123456789','')!=''"><xsl:message terminate="yes">Expected an integer assignment</xsl:message></xsl:if><xsl:variable name="arg0" select="translate(normalize-space(parameters[1]),'&quot;','')"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>class GD@NODE_ID@GDNode extends GDNode:
    const jinterfaces_GD@NODE_ID@GDNode = " "
    const jclassname_GD@NODE_ID@GDNode = "org.allbinary.game.canvas.node.action.GD@NODE_ID@GDNode"
    var jouter = null
    static func jnew(o):
        var r = GD@NODE_ID@GDNode.new()
        r.jouter = o
        return r
    var nullUtil_pGD@NODE_ID@GDNode = null
    var arrayUtil_pGD@NODE_ID@GDNode = null
    var stringUtil_pGD@NODE_ID@GDNode = null
    var tsUtil_pGD@NODE_ID@GDNode = null
    var basicColorUtil_pGD@NODE_ID@GDNode = null
    var virtualKeyboardEventHandler_pGD@NODE_ID@GDNode = null
    var smallBasicColorCacheFactory_pGD@NODE_ID@GDNode = null
    var gameTickTimeDelayHelper_pGD@NODE_ID@GDNode = null
    var gameGlobalsFactory_pGD@NODE_ID@GDNode = null
    var gdStrings_pGD@NODE_ID@GDNode = null
    var gdBehaviorUtil_pGD@NODE_ID@GDNode = null
    var abeClientInformation_pGD@NODE_ID@GDNode = null
    var gdUtil_pGD@NODE_ID@GDNode = null
    var gameGlobals_pGD@NODE_ID@GDNode = null
    var gdExtensionGDNodes_pGD@NODE_ID@GDNode = null
    var globalResources_pGD@NODE_ID@GDNode = null
    var gdGlobalsObjectsFactory_pGD@NODE_ID@GDNode = null
    var globals_pGD@NODE_ID@GDNode = null
    var gdObjectsFactory_pGD@NODE_ID@GDNode = null
    var imageResources_pGD@NODE_ID@GDNode = null
    var resources_pGD@NODE_ID@GDNode = null
    var scale_pGD@NODE_ID@GDNode = 0.0
    var ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode = "B: Action nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ type=ModVarScene parameters=</xsl:text><xsl:value-of select="$arg0"/><xsl:text>,=,</xsl:text><xsl:value-of select="$amount"/><xsl:text>,"
    
    func jfields_GD@NODE_ID@GDNode():
        self.nullUtil_pGD@NODE_ID@GDNode = NullUtil.getInstance_0()
        self.arrayUtil_pGD@NODE_ID@GDNode = ArrayUtil.getInstance_0()
        self.stringUtil_pGD@NODE_ID@GDNode = StringUtil.getInstance_0()
        self.tsUtil_pGD@NODE_ID@GDNode = TsUtil.getInstance_0()
        self.basicColorUtil_pGD@NODE_ID@GDNode = BasicColorUtil.getInstance_0()
        self.virtualKeyboardEventHandler_pGD@NODE_ID@GDNode = VirtualKeyboardEventHandler.getInstance_0()
        self.smallBasicColorCacheFactory_pGD@NODE_ID@GDNode = SmallBasicColorCacheFactory.getInstance_0()
        self.gameTickTimeDelayHelper_pGD@NODE_ID@GDNode = GameTickTimeDelayHelperFactory.getInstance_0()
        self.gameGlobalsFactory_pGD@NODE_ID@GDNode = GameGlobalsFactory.getInstance_0()
        self.gdStrings_pGD@NODE_ID@GDNode = GDStrings.getInstance_0()
        self.gdBehaviorUtil_pGD@NODE_ID@GDNode = GDBehaviorUtil.getInstance_0()
        self.abeClientInformation_pGD@NODE_ID@GDNode = GDGameSoftwareInfo.jget_TEMP_HACK_CLIENT_INFORMATION()
        self.gdUtil_pGD@NODE_ID@GDNode = GDUtil.getInstance_0()
        self.gameGlobals_pGD@NODE_ID@GDNode = GDGameGlobals.getInstance_0()
        self.gdExtensionGDNodes_pGD@NODE_ID@GDNode = GDExtensionGDNodes.getInstance_0()
        self.globalResources_pGD@NODE_ID@GDNode = GDGlobalsGDResources.getInstance_0()
        self.gdGlobalsObjectsFactory_pGD@NODE_ID@GDNode = GDGlobalsGDObjectsFactory.getInstance_0()
        self.globals_pGD@NODE_ID@GDNode = GD0SpecialAnimationGlobals.getInstance_0()
        self.gdObjectsFactory_pGD@NODE_ID@GDNode = GD0GDObjectsFactory.getInstance_0()
        self.imageResources_pGD@NODE_ID@GDNode = GD0SpecialAnimationImageResources.getInstance_0()
        self.resources_pGD@NODE_ID@GDNode = GD0SpecialAnimationGDResources.getInstance_0()
        self.scale_pGD@NODE_ID@GDNode = GD0LayoutUtil.getInstance_0().scale
        return self
    
    func jinit_GD@NODE_ID@GDNode_0():
        super.jinit_GDNode_1(@NODE_ID@)
        self.jfields_GD@NODE_ID@GDNode()
        if JThrowable.any_pending and JThrowable.pending != null: return self
        return self
    
    func process_0():
        super.processStats_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        while true:
            self.globals_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text> = </xsl:text><xsl:value-of select="$amount"/><xsl:text>
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            self.logUtil.put_4((J.jstrs(self.commonStrings.EXCEPTION_LABEL) + J.jstrs(self.ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode)), self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    
    func processMotion_2(motionGestureEvent, lastMotionGestureInput):
        super.processMotionStats_1(motionGestureEvent)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return process_0()
    
    func processGD_1(gameLayerArray):
        super.processGDStats_1(gameLayerArray)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        while true:
            var EnemyGDGameLayer = gameLayerArray[0]
            var Enemy = EnemyGDGameLayer.gdObject
            self.globals_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text> = </xsl:text><xsl:value-of select="$amount"/><xsl:text>
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            self.logUtil.put_4((J.jstrs(self.commonStrings.EXCEPTION_LABEL) + J.jstrs(self.ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode)), self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    
    func processGDGameLayer_3(gameLayer, x, y):
        var gdObject = gameLayer.gdObject
        processGDObject_3(gdObject, x, y)
        if JThrowable.any_pending and JThrowable.pending != null: return
    
    func processGDObject_3(gdObject, x, y):
        JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
        return
</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="actions28">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:variable name="arg0" select="translate(normalize-space(parameters[1]),'&quot;','')"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>class GD@NODE_ID@GDNode extends GDNode:
    const jinterfaces_GD@NODE_ID@GDNode = " "
    const jclassname_GD@NODE_ID@GDNode = "org.allbinary.game.canvas.node.action.GD@NODE_ID@GDNode"
    var jouter = null
    static func jnew(o):
        var r = GD@NODE_ID@GDNode.new()
        r.jouter = o
        return r
    var nullUtil_pGD@NODE_ID@GDNode = null
    var arrayUtil_pGD@NODE_ID@GDNode = null
    var stringUtil_pGD@NODE_ID@GDNode = null
    var tsUtil_pGD@NODE_ID@GDNode = null
    var basicColorUtil_pGD@NODE_ID@GDNode = null
    var virtualKeyboardEventHandler_pGD@NODE_ID@GDNode = null
    var smallBasicColorCacheFactory_pGD@NODE_ID@GDNode = null
    var gameTickTimeDelayHelper_pGD@NODE_ID@GDNode = null
    var gameGlobalsFactory_pGD@NODE_ID@GDNode = null
    var gdStrings_pGD@NODE_ID@GDNode = null
    var gdBehaviorUtil_pGD@NODE_ID@GDNode = null
    var abeClientInformation_pGD@NODE_ID@GDNode = null
    var gdUtil_pGD@NODE_ID@GDNode = null
    var gameGlobals_pGD@NODE_ID@GDNode = null
    var gdExtensionGDNodes_pGD@NODE_ID@GDNode = null
    var globalResources_pGD@NODE_ID@GDNode = null
    var gdGlobalsObjectsFactory_pGD@NODE_ID@GDNode = null
    var globals_pGD@NODE_ID@GDNode = null
    var gdObjectsFactory_pGD@NODE_ID@GDNode = null
    var imageResources_pGD@NODE_ID@GDNode = null
    var resources_pGD@NODE_ID@GDNode = null
    var scale_pGD@NODE_ID@GDNode = 0.0
    var ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode = "B: Action nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ type=ModVarScene parameters=</xsl:text><xsl:value-of select="$arg0"/><xsl:text>,+,1,"
    
    func jfields_GD@NODE_ID@GDNode():
        self.nullUtil_pGD@NODE_ID@GDNode = NullUtil.getInstance_0()
        self.arrayUtil_pGD@NODE_ID@GDNode = ArrayUtil.getInstance_0()
        self.stringUtil_pGD@NODE_ID@GDNode = StringUtil.getInstance_0()
        self.tsUtil_pGD@NODE_ID@GDNode = TsUtil.getInstance_0()
        self.basicColorUtil_pGD@NODE_ID@GDNode = BasicColorUtil.getInstance_0()
        self.virtualKeyboardEventHandler_pGD@NODE_ID@GDNode = VirtualKeyboardEventHandler.getInstance_0()
        self.smallBasicColorCacheFactory_pGD@NODE_ID@GDNode = SmallBasicColorCacheFactory.getInstance_0()
        self.gameTickTimeDelayHelper_pGD@NODE_ID@GDNode = GameTickTimeDelayHelperFactory.getInstance_0()
        self.gameGlobalsFactory_pGD@NODE_ID@GDNode = GameGlobalsFactory.getInstance_0()
        self.gdStrings_pGD@NODE_ID@GDNode = GDStrings.getInstance_0()
        self.gdBehaviorUtil_pGD@NODE_ID@GDNode = GDBehaviorUtil.getInstance_0()
        self.abeClientInformation_pGD@NODE_ID@GDNode = GDGameSoftwareInfo.jget_TEMP_HACK_CLIENT_INFORMATION()
        self.gdUtil_pGD@NODE_ID@GDNode = GDUtil.getInstance_0()
        self.gameGlobals_pGD@NODE_ID@GDNode = GDGameGlobals.getInstance_0()
        self.gdExtensionGDNodes_pGD@NODE_ID@GDNode = GDExtensionGDNodes.getInstance_0()
        self.globalResources_pGD@NODE_ID@GDNode = GDGlobalsGDResources.getInstance_0()
        self.gdGlobalsObjectsFactory_pGD@NODE_ID@GDNode = GDGlobalsGDObjectsFactory.getInstance_0()
        self.globals_pGD@NODE_ID@GDNode = GD0SpecialAnimationGlobals.getInstance_0()
        self.gdObjectsFactory_pGD@NODE_ID@GDNode = GD0GDObjectsFactory.getInstance_0()
        self.imageResources_pGD@NODE_ID@GDNode = GD0SpecialAnimationImageResources.getInstance_0()
        self.resources_pGD@NODE_ID@GDNode = GD0SpecialAnimationGDResources.getInstance_0()
        self.scale_pGD@NODE_ID@GDNode = GD0LayoutUtil.getInstance_0().scale
        return self
    
    func jinit_GD@NODE_ID@GDNode_0():
        super.jinit_GDNode_1(@NODE_ID@)
        self.jfields_GD@NODE_ID@GDNode()
        if JThrowable.any_pending and JThrowable.pending != null: return self
        return self
    
    func process_0():
        super.processStats_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        while true:
            self.globals_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text> = (((int(self.globals_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text> + 1) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000)
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            self.logUtil.put_4((J.jstrs(self.commonStrings.EXCEPTION_LABEL) + J.jstrs(self.ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode)), self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    
    func processMotion_2(motionGestureEvent, lastMotionGestureInput):
        super.processMotionStats_1(motionGestureEvent)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return process_0()
    
    func processGD_1(gameLayerArray):
        super.processGDStats_1(gameLayerArray)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        while true:
            var EnemyGDGameLayer = gameLayerArray[0]
            var Enemy = EnemyGDGameLayer.gdObject
            self.globals_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text> = (((int(self.globals_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text> + 1) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000)
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            self.logUtil.put_4((J.jstrs(self.commonStrings.EXCEPTION_LABEL) + J.jstrs(self.ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode)), self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    
    func processGDGameLayer_3(gameLayer, x, y):
        var gdObject = gameLayer.gdObject
        processGDObject_3(gdObject, x, y)
        if JThrowable.any_pending and JThrowable.pending != null: return
    
    func processGDObject_3(gdObject, x, y):
        JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
        return
</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="actions29">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:variable name="arg0" select="translate(normalize-space(parameters[1]),'&quot;','')"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>class GD@NODE_ID@GDNode extends GDNode:
    const jinterfaces_GD@NODE_ID@GDNode = " "
    const jclassname_GD@NODE_ID@GDNode = "org.allbinary.game.canvas.node.action.GD@NODE_ID@GDNode"
    var jouter = null
    static func jnew(o):
        var r = GD@NODE_ID@GDNode.new()
        r.jouter = o
        return r
    var nullUtil_pGD@NODE_ID@GDNode = null
    var arrayUtil_pGD@NODE_ID@GDNode = null
    var stringUtil_pGD@NODE_ID@GDNode = null
    var tsUtil_pGD@NODE_ID@GDNode = null
    var basicColorUtil_pGD@NODE_ID@GDNode = null
    var virtualKeyboardEventHandler_pGD@NODE_ID@GDNode = null
    var smallBasicColorCacheFactory_pGD@NODE_ID@GDNode = null
    var gameTickTimeDelayHelper_pGD@NODE_ID@GDNode = null
    var gameGlobalsFactory_pGD@NODE_ID@GDNode = null
    var gdStrings_pGD@NODE_ID@GDNode = null
    var gdBehaviorUtil_pGD@NODE_ID@GDNode = null
    var abeClientInformation_pGD@NODE_ID@GDNode = null
    var gdUtil_pGD@NODE_ID@GDNode = null
    var gameGlobals_pGD@NODE_ID@GDNode = null
    var gdExtensionGDNodes_pGD@NODE_ID@GDNode = null
    var globalResources_pGD@NODE_ID@GDNode = null
    var gdGlobalsObjectsFactory_pGD@NODE_ID@GDNode = null
    var globals_pGD@NODE_ID@GDNode = null
    var gdObjectsFactory_pGD@NODE_ID@GDNode = null
    var imageResources_pGD@NODE_ID@GDNode = null
    var resources_pGD@NODE_ID@GDNode = null
    var scale_pGD@NODE_ID@GDNode = 0.0
    var ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode = "B: Action nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ type=ModVarScene parameters=</xsl:text><xsl:value-of select="$arg0"/><xsl:text>,-,100,"
    
    func jfields_GD@NODE_ID@GDNode():
        self.nullUtil_pGD@NODE_ID@GDNode = NullUtil.getInstance_0()
        self.arrayUtil_pGD@NODE_ID@GDNode = ArrayUtil.getInstance_0()
        self.stringUtil_pGD@NODE_ID@GDNode = StringUtil.getInstance_0()
        self.tsUtil_pGD@NODE_ID@GDNode = TsUtil.getInstance_0()
        self.basicColorUtil_pGD@NODE_ID@GDNode = BasicColorUtil.getInstance_0()
        self.virtualKeyboardEventHandler_pGD@NODE_ID@GDNode = VirtualKeyboardEventHandler.getInstance_0()
        self.smallBasicColorCacheFactory_pGD@NODE_ID@GDNode = SmallBasicColorCacheFactory.getInstance_0()
        self.gameTickTimeDelayHelper_pGD@NODE_ID@GDNode = GameTickTimeDelayHelperFactory.getInstance_0()
        self.gameGlobalsFactory_pGD@NODE_ID@GDNode = GameGlobalsFactory.getInstance_0()
        self.gdStrings_pGD@NODE_ID@GDNode = GDStrings.getInstance_0()
        self.gdBehaviorUtil_pGD@NODE_ID@GDNode = GDBehaviorUtil.getInstance_0()
        self.abeClientInformation_pGD@NODE_ID@GDNode = GDGameSoftwareInfo.jget_TEMP_HACK_CLIENT_INFORMATION()
        self.gdUtil_pGD@NODE_ID@GDNode = GDUtil.getInstance_0()
        self.gameGlobals_pGD@NODE_ID@GDNode = GDGameGlobals.getInstance_0()
        self.gdExtensionGDNodes_pGD@NODE_ID@GDNode = GDExtensionGDNodes.getInstance_0()
        self.globalResources_pGD@NODE_ID@GDNode = GDGlobalsGDResources.getInstance_0()
        self.gdGlobalsObjectsFactory_pGD@NODE_ID@GDNode = GDGlobalsGDObjectsFactory.getInstance_0()
        self.globals_pGD@NODE_ID@GDNode = GD0SpecialAnimationGlobals.getInstance_0()
        self.gdObjectsFactory_pGD@NODE_ID@GDNode = GD0GDObjectsFactory.getInstance_0()
        self.imageResources_pGD@NODE_ID@GDNode = GD0SpecialAnimationImageResources.getInstance_0()
        self.resources_pGD@NODE_ID@GDNode = GD0SpecialAnimationGDResources.getInstance_0()
        self.scale_pGD@NODE_ID@GDNode = GD0LayoutUtil.getInstance_0().scale
        return self
    
    func jinit_GD@NODE_ID@GDNode_0():
        super.jinit_GDNode_1(@NODE_ID@)
        self.jfields_GD@NODE_ID@GDNode()
        if JThrowable.any_pending and JThrowable.pending != null: return self
        return self
    
    func process_0():
        super.processStats_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        while true:
            self.globals_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text> = (((int(self.globals_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text> - 100) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000)
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            self.logUtil.put_4((J.jstrs(self.commonStrings.EXCEPTION_LABEL) + J.jstrs(self.ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode)), self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    
    func processMotion_2(motionGestureEvent, lastMotionGestureInput):
        super.processMotionStats_1(motionGestureEvent)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return process_0()
    
    func processGD_1(gameLayerArray):
        super.processGDStats_1(gameLayerArray)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        while true:
            var EnemyGDGameLayer = gameLayerArray[0]
            var Enemy = EnemyGDGameLayer.gdObject
            self.globals_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text> = (((int(self.globals_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text> - 100) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000)
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            self.logUtil.put_4((J.jstrs(self.commonStrings.EXCEPTION_LABEL) + J.jstrs(self.ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode)), self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    
    func processGDGameLayer_3(gameLayer, x, y):
        var gdObject = gameLayer.gdObject
        processGDObject_3(gdObject, x, y)
        if JThrowable.any_pending and JThrowable.pending != null: return
    
    func processGDObject_3(gdObject, x, y):
        JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
        return
</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="actions30">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:variable name="arg0" select="translate(normalize-space(parameters[1]),'&quot;','')"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>class GD@NODE_ID@GDNode extends GDNode:
    const jinterfaces_GD@NODE_ID@GDNode = " "
    const jclassname_GD@NODE_ID@GDNode = "org.allbinary.game.canvas.node.action.GD@NODE_ID@GDNode"
    var jouter = null
    static func jnew(o):
        var r = GD@NODE_ID@GDNode.new()
        r.jouter = o
        return r
    var nullUtil_pGD@NODE_ID@GDNode = null
    var arrayUtil_pGD@NODE_ID@GDNode = null
    var stringUtil_pGD@NODE_ID@GDNode = null
    var tsUtil_pGD@NODE_ID@GDNode = null
    var basicColorUtil_pGD@NODE_ID@GDNode = null
    var virtualKeyboardEventHandler_pGD@NODE_ID@GDNode = null
    var smallBasicColorCacheFactory_pGD@NODE_ID@GDNode = null
    var gameTickTimeDelayHelper_pGD@NODE_ID@GDNode = null
    var gameGlobalsFactory_pGD@NODE_ID@GDNode = null
    var gdStrings_pGD@NODE_ID@GDNode = null
    var gdBehaviorUtil_pGD@NODE_ID@GDNode = null
    var abeClientInformation_pGD@NODE_ID@GDNode = null
    var gdUtil_pGD@NODE_ID@GDNode = null
    var gameGlobals_pGD@NODE_ID@GDNode = null
    var gdExtensionGDNodes_pGD@NODE_ID@GDNode = null
    var globalResources_pGD@NODE_ID@GDNode = null
    var gdGlobalsObjectsFactory_pGD@NODE_ID@GDNode = null
    var globals_pGD@NODE_ID@GDNode = null
    var gdObjectsFactory_pGD@NODE_ID@GDNode = null
    var imageResources_pGD@NODE_ID@GDNode = null
    var resources_pGD@NODE_ID@GDNode = null
    var scale_pGD@NODE_ID@GDNode = 0.0
    var ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode = "B: Action nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ type=Delete parameters=</xsl:text><xsl:value-of select="$arg0"/><xsl:text>,,"
    
    func jfields_GD@NODE_ID@GDNode():
        self.nullUtil_pGD@NODE_ID@GDNode = NullUtil.getInstance_0()
        self.arrayUtil_pGD@NODE_ID@GDNode = ArrayUtil.getInstance_0()
        self.stringUtil_pGD@NODE_ID@GDNode = StringUtil.getInstance_0()
        self.tsUtil_pGD@NODE_ID@GDNode = TsUtil.getInstance_0()
        self.basicColorUtil_pGD@NODE_ID@GDNode = BasicColorUtil.getInstance_0()
        self.virtualKeyboardEventHandler_pGD@NODE_ID@GDNode = VirtualKeyboardEventHandler.getInstance_0()
        self.smallBasicColorCacheFactory_pGD@NODE_ID@GDNode = SmallBasicColorCacheFactory.getInstance_0()
        self.gameTickTimeDelayHelper_pGD@NODE_ID@GDNode = GameTickTimeDelayHelperFactory.getInstance_0()
        self.gameGlobalsFactory_pGD@NODE_ID@GDNode = GameGlobalsFactory.getInstance_0()
        self.gdStrings_pGD@NODE_ID@GDNode = GDStrings.getInstance_0()
        self.gdBehaviorUtil_pGD@NODE_ID@GDNode = GDBehaviorUtil.getInstance_0()
        self.abeClientInformation_pGD@NODE_ID@GDNode = GDGameSoftwareInfo.jget_TEMP_HACK_CLIENT_INFORMATION()
        self.gdUtil_pGD@NODE_ID@GDNode = GDUtil.getInstance_0()
        self.gameGlobals_pGD@NODE_ID@GDNode = GDGameGlobals.getInstance_0()
        self.gdExtensionGDNodes_pGD@NODE_ID@GDNode = GDExtensionGDNodes.getInstance_0()
        self.globalResources_pGD@NODE_ID@GDNode = GDGlobalsGDResources.getInstance_0()
        self.gdGlobalsObjectsFactory_pGD@NODE_ID@GDNode = GDGlobalsGDObjectsFactory.getInstance_0()
        self.globals_pGD@NODE_ID@GDNode = GD0SpecialAnimationGlobals.getInstance_0()
        self.gdObjectsFactory_pGD@NODE_ID@GDNode = GD0GDObjectsFactory.getInstance_0()
        self.imageResources_pGD@NODE_ID@GDNode = GD0SpecialAnimationImageResources.getInstance_0()
        self.resources_pGD@NODE_ID@GDNode = GD0SpecialAnimationGDResources.getInstance_0()
        self.scale_pGD@NODE_ID@GDNode = GD0LayoutUtil.getInstance_0().scale
        return self
    
    func jinit_GD@NODE_ID@GDNode_0():
        super.jinit_GDNode_1(@NODE_ID@)
        self.jfields_GD@NODE_ID@GDNode()
        if JThrowable.any_pending and JThrowable.pending != null: return self
        return self
    
    func process_0():
        var gdGameLayerRemoveList = self.globals_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text>RemoveList
        var size = gdGameLayerRemoveList.size_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        var </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer = null
        if true:
            var index = 0
            while (index &lt; size):
                </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer = gdGameLayerRemoveList.get_1(index)
                if JThrowable.any_pending and JThrowable.pending != null: return false
                self.gameGlobals_pGD@NODE_ID@GDNode.tempGameLayerArray[19] = </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer
                processGD2_1(self.gameGlobals_pGD@NODE_ID@GDNode.tempGameLayerArray)
                if JThrowable.any_pending and JThrowable.pending != null: return false
                index = J.jint(index + 1)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        gdGameLayerRemoveList.clear_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    
    func processMotion_2(motionGestureEvent, lastMotionGestureInput):
        super.processMotionStats_1(motionGestureEvent)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return process_0()
    
    func processGD_1(gameLayerArray):
        super.processGDStats_1(gameLayerArray)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        while true:
            var EnemyGDGameLayer = gameLayerArray[0]
            var Enemy = EnemyGDGameLayer.gdObject
            var </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer = gameLayerArray[44]
            var </xsl:text><xsl:value-of select="$arg0"/><xsl:text> = </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer.gdObject
            </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer.setDestroyed_1(true)
            if JThrowable.any_pending and JThrowable.pending != null: break
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            self.logUtil.put_4((J.jstrs(self.commonStrings.EXCEPTION_LABEL) + J.jstrs(self.ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode)), self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    
    func processGD2_1(gameLayerArray):
        while true:
            var EnemyGDGameLayer = gameLayerArray[0]
            var Enemy = EnemyGDGameLayer.gdObject
            var </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer = gameLayerArray[44]
            var </xsl:text><xsl:value-of select="$arg0"/><xsl:text> = </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer.gdObject
            </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer.setDestroyed_1(true)
            if JThrowable.any_pending and JThrowable.pending != null: break
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            self.logUtil.put_4((J.jstrs(self.commonStrings.EXCEPTION_LABEL) + J.jstrs(self.ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode)), self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    
    func processGDGameLayer_3(gameLayer, x, y):
        var gdObject = gameLayer.gdObject
        processGDObject_3(gdObject, x, y)
        if JThrowable.any_pending and JThrowable.pending != null: return
    
    func processGDObject_3(gdObject, x, y):
        JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
        return
</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="actions31">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:variable name="arg0" select="translate(normalize-space(parameters[1]),'&quot;','')"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>class GD@NODE_ID@GDNode extends GDNode:
    const jinterfaces_GD@NODE_ID@GDNode = " "
    const jclassname_GD@NODE_ID@GDNode = "org.allbinary.game.canvas.node.action.GD@NODE_ID@GDNode"
    var jouter = null
    static func jnew(o):
        var r = GD@NODE_ID@GDNode.new()
        r.jouter = o
        return r
    var nullUtil_pGD@NODE_ID@GDNode = null
    var arrayUtil_pGD@NODE_ID@GDNode = null
    var stringUtil_pGD@NODE_ID@GDNode = null
    var tsUtil_pGD@NODE_ID@GDNode = null
    var basicColorUtil_pGD@NODE_ID@GDNode = null
    var virtualKeyboardEventHandler_pGD@NODE_ID@GDNode = null
    var smallBasicColorCacheFactory_pGD@NODE_ID@GDNode = null
    var gameTickTimeDelayHelper_pGD@NODE_ID@GDNode = null
    var gameGlobalsFactory_pGD@NODE_ID@GDNode = null
    var gdStrings_pGD@NODE_ID@GDNode = null
    var gdBehaviorUtil_pGD@NODE_ID@GDNode = null
    var abeClientInformation_pGD@NODE_ID@GDNode = null
    var gdUtil_pGD@NODE_ID@GDNode = null
    var gameGlobals_pGD@NODE_ID@GDNode = null
    var gdExtensionGDNodes_pGD@NODE_ID@GDNode = null
    var globalResources_pGD@NODE_ID@GDNode = null
    var gdGlobalsObjectsFactory_pGD@NODE_ID@GDNode = null
    var globals_pGD@NODE_ID@GDNode = null
    var gdObjectsFactory_pGD@NODE_ID@GDNode = null
    var imageResources_pGD@NODE_ID@GDNode = null
    var resources_pGD@NODE_ID@GDNode = null
    var scale_pGD@NODE_ID@GDNode = 0.0
    var ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode = "B: Action nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ type=Show parameters=</xsl:text><xsl:value-of select="$arg0"/><xsl:text>,,"
    
    func jfields_GD@NODE_ID@GDNode():
        self.nullUtil_pGD@NODE_ID@GDNode = NullUtil.getInstance_0()
        self.arrayUtil_pGD@NODE_ID@GDNode = ArrayUtil.getInstance_0()
        self.stringUtil_pGD@NODE_ID@GDNode = StringUtil.getInstance_0()
        self.tsUtil_pGD@NODE_ID@GDNode = TsUtil.getInstance_0()
        self.basicColorUtil_pGD@NODE_ID@GDNode = BasicColorUtil.getInstance_0()
        self.virtualKeyboardEventHandler_pGD@NODE_ID@GDNode = VirtualKeyboardEventHandler.getInstance_0()
        self.smallBasicColorCacheFactory_pGD@NODE_ID@GDNode = SmallBasicColorCacheFactory.getInstance_0()
        self.gameTickTimeDelayHelper_pGD@NODE_ID@GDNode = GameTickTimeDelayHelperFactory.getInstance_0()
        self.gameGlobalsFactory_pGD@NODE_ID@GDNode = GameGlobalsFactory.getInstance_0()
        self.gdStrings_pGD@NODE_ID@GDNode = GDStrings.getInstance_0()
        self.gdBehaviorUtil_pGD@NODE_ID@GDNode = GDBehaviorUtil.getInstance_0()
        self.abeClientInformation_pGD@NODE_ID@GDNode = GDGameSoftwareInfo.jget_TEMP_HACK_CLIENT_INFORMATION()
        self.gdUtil_pGD@NODE_ID@GDNode = GDUtil.getInstance_0()
        self.gameGlobals_pGD@NODE_ID@GDNode = GDGameGlobals.getInstance_0()
        self.gdExtensionGDNodes_pGD@NODE_ID@GDNode = GDExtensionGDNodes.getInstance_0()
        self.globalResources_pGD@NODE_ID@GDNode = GDGlobalsGDResources.getInstance_0()
        self.gdGlobalsObjectsFactory_pGD@NODE_ID@GDNode = GDGlobalsGDObjectsFactory.getInstance_0()
        self.globals_pGD@NODE_ID@GDNode = GD0SpecialAnimationGlobals.getInstance_0()
        self.gdObjectsFactory_pGD@NODE_ID@GDNode = GD0GDObjectsFactory.getInstance_0()
        self.imageResources_pGD@NODE_ID@GDNode = GD0SpecialAnimationImageResources.getInstance_0()
        self.resources_pGD@NODE_ID@GDNode = GD0SpecialAnimationGDResources.getInstance_0()
        self.scale_pGD@NODE_ID@GDNode = GD0LayoutUtil.getInstance_0().scale
        return self
    
    func jinit_GD@NODE_ID@GDNode_0():
        super.jinit_GDNode_1(@NODE_ID@)
        self.jfields_GD@NODE_ID@GDNode()
        if JThrowable.any_pending and JThrowable.pending != null: return self
        return self
    
    func process_0():
        super.processStats_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        var gdGameLayerList = self.globals_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayerList
        var size2 = gdGameLayerList.size_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        var gdGameLayer = null
        if true:
            var index2 = 0
            while (index2 &lt; size2):
                gdGameLayer = gdGameLayerList.get_1(index2)
                if JThrowable.any_pending and JThrowable.pending != null: return false
                gdGameLayer.setVisible_1(true)
                if JThrowable.any_pending and JThrowable.pending != null: return false
                index2 = J.jint(index2 + 1)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    
    func processIndex_1(index3):
        super.processIndexStats_1(index3)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        var gdGameLayerList = self.globals_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayerList
        var gdGameLayer = gdGameLayerList.get_1(index3)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        gdGameLayer.setVisible_1(true)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    
    func processMotion_2(motionGestureEvent, lastMotionGestureInput):
        super.processMotionStats_1(motionGestureEvent)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return process_0()
    
    func processGD_1(gameLayerArray):
        super.processGDStats_1(gameLayerArray)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        while true:
            var </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayerList = self.globals_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayerList
            if (</xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayerList.size_0() == 0):
                return false
            if JThrowable.any_pending and JThrowable.pending != null: break
            var </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer = </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayerList.get_1(0)
            if JThrowable.any_pending and JThrowable.pending != null: break
            var </xsl:text><xsl:value-of select="$arg0"/><xsl:text> = </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer.gdObject
            </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer.setVisible_1(true)
            if JThrowable.any_pending and JThrowable.pending != null: break
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            self.logUtil.put_4((J.jstrs(self.commonStrings.EXCEPTION_LABEL) + J.jstrs(self.ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode)), self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    
    func processGDGameLayer_3(gameLayer, x, y):
        var gdObject = gameLayer.gdObject
        processGDObject_3(gdObject, x, y)
        if JThrowable.any_pending and JThrowable.pending != null: return
    
    func processGDObject_3(gdObject, x, y):
        JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
        return
</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="actions32">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:variable name="arg0" select="translate(normalize-space(parameters[2]),'&quot;','')"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>class GD@NODE_ID@GDNode extends GDNode:
    const jinterfaces_GD@NODE_ID@GDNode = " "
    const jclassname_GD@NODE_ID@GDNode = "org.allbinary.game.canvas.node.action.GD@NODE_ID@GDNode"
    var jouter = null
    static func jnew(o):
        var r = GD@NODE_ID@GDNode.new()
        r.jouter = o
        return r
    var nullUtil_pGD@NODE_ID@GDNode = null
    var arrayUtil_pGD@NODE_ID@GDNode = null
    var stringUtil_pGD@NODE_ID@GDNode = null
    var tsUtil_pGD@NODE_ID@GDNode = null
    var basicColorUtil_pGD@NODE_ID@GDNode = null
    var virtualKeyboardEventHandler_pGD@NODE_ID@GDNode = null
    var smallBasicColorCacheFactory_pGD@NODE_ID@GDNode = null
    var gameTickTimeDelayHelper_pGD@NODE_ID@GDNode = null
    var gameGlobalsFactory_pGD@NODE_ID@GDNode = null
    var gdStrings_pGD@NODE_ID@GDNode = null
    var gdBehaviorUtil_pGD@NODE_ID@GDNode = null
    var abeClientInformation_pGD@NODE_ID@GDNode = null
    var gdUtil_pGD@NODE_ID@GDNode = null
    var gameGlobals_pGD@NODE_ID@GDNode = null
    var gdExtensionGDNodes_pGD@NODE_ID@GDNode = null
    var globalResources_pGD@NODE_ID@GDNode = null
    var gdGlobalsObjectsFactory_pGD@NODE_ID@GDNode = null
    var globals_pGD@NODE_ID@GDNode = null
    var gdObjectsFactory_pGD@NODE_ID@GDNode = null
    var imageResources_pGD@NODE_ID@GDNode = null
    var resources_pGD@NODE_ID@GDNode = null
    var scale_pGD@NODE_ID@GDNode = 0.0
    var ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode = "B: Action nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ type=Create parameters=,</xsl:text><xsl:value-of select="$arg0"/><xsl:text>,Ship.X() + (Ship.Width(null) / 2) - 4,Ship.Y(),,"
    var createdGameLayer_pGD@NODE_ID@GDNode = null
    
    func jfields_GD@NODE_ID@GDNode():
        self.nullUtil_pGD@NODE_ID@GDNode = NullUtil.getInstance_0()
        self.arrayUtil_pGD@NODE_ID@GDNode = ArrayUtil.getInstance_0()
        self.stringUtil_pGD@NODE_ID@GDNode = StringUtil.getInstance_0()
        self.tsUtil_pGD@NODE_ID@GDNode = TsUtil.getInstance_0()
        self.basicColorUtil_pGD@NODE_ID@GDNode = BasicColorUtil.getInstance_0()
        self.virtualKeyboardEventHandler_pGD@NODE_ID@GDNode = VirtualKeyboardEventHandler.getInstance_0()
        self.smallBasicColorCacheFactory_pGD@NODE_ID@GDNode = SmallBasicColorCacheFactory.getInstance_0()
        self.gameTickTimeDelayHelper_pGD@NODE_ID@GDNode = GameTickTimeDelayHelperFactory.getInstance_0()
        self.gameGlobalsFactory_pGD@NODE_ID@GDNode = GameGlobalsFactory.getInstance_0()
        self.gdStrings_pGD@NODE_ID@GDNode = GDStrings.getInstance_0()
        self.gdBehaviorUtil_pGD@NODE_ID@GDNode = GDBehaviorUtil.getInstance_0()
        self.abeClientInformation_pGD@NODE_ID@GDNode = GDGameSoftwareInfo.jget_TEMP_HACK_CLIENT_INFORMATION()
        self.gdUtil_pGD@NODE_ID@GDNode = GDUtil.getInstance_0()
        self.gameGlobals_pGD@NODE_ID@GDNode = GDGameGlobals.getInstance_0()
        self.gdExtensionGDNodes_pGD@NODE_ID@GDNode = GDExtensionGDNodes.getInstance_0()
        self.globalResources_pGD@NODE_ID@GDNode = GDGlobalsGDResources.getInstance_0()
        self.gdGlobalsObjectsFactory_pGD@NODE_ID@GDNode = GDGlobalsGDObjectsFactory.getInstance_0()
        self.globals_pGD@NODE_ID@GDNode = GD0SpecialAnimationGlobals.getInstance_0()
        self.gdObjectsFactory_pGD@NODE_ID@GDNode = GD0GDObjectsFactory.getInstance_0()
        self.imageResources_pGD@NODE_ID@GDNode = GD0SpecialAnimationImageResources.getInstance_0()
        self.resources_pGD@NODE_ID@GDNode = GD0SpecialAnimationGDResources.getInstance_0()
        self.scale_pGD@NODE_ID@GDNode = GD0LayoutUtil.getInstance_0().scale
        self.createdGameLayer_pGD@NODE_ID@GDNode = CollidableDestroyableDamageableLayer.getNullInstance_0()
        return self
    
    func jinit_GD@NODE_ID@GDNode_0():
        super.jinit_GDNode_1(@NODE_ID@)
        self.jfields_GD@NODE_ID@GDNode()
        if JThrowable.any_pending and JThrowable.pending != null: return self
        return self
    
    func process_0():
        super.processStats_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        var gameLayerArray = self.gameGlobals_pGD@NODE_ID@GDNode.tempGameLayerArray
        var ShipGDGameLayerList = self.globals_pGD@NODE_ID@GDNode.ShipGDGameLayerList
        if (ShipGDGameLayerList.size_0() == 0):
            return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        var ShipGDGameLayer = ShipGDGameLayerList.get_1(0)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        var Ship = ShipGDGameLayer.gdObject
        var </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayerList = self.globals_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayerList
        var </xsl:text><xsl:value-of select="$arg0"/><xsl:text> = self.gdObjectsFactory_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDObjectFactory.get_3(((self.imageResources_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text>Height_1(0))), ((self.imageResources_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text>Height_1(0))), self.globals_pGD@NODE_ID@GDNode.BULLET_OBJECT_NAME)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        </xsl:text><xsl:value-of select="$arg0"/><xsl:text>.set_4(self.stringUtil_pGD@NODE_ID@GDNode.EMPTY_STRING, (((int((((int(Ship.X_0() + (J.jdiv(Ship.Width_1(null), 2))) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000) - 4) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000), Ship.Y_0(), 6)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        processCreateWithGDObject_1(</xsl:text><xsl:value-of select="$arg0"/><xsl:text>)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        processEnd_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    
    func processCreate_0():
        super.processStats_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        var gameLayerArray = self.gameGlobals_pGD@NODE_ID@GDNode.tempGameLayerArray
        var ShipGDGameLayerList = self.globals_pGD@NODE_ID@GDNode.ShipGDGameLayerList
        if (ShipGDGameLayerList.size_0() == 0):
            return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        var ShipGDGameLayer = ShipGDGameLayerList.get_1(0)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        var Ship = ShipGDGameLayer.gdObject
        var </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayerList = self.globals_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayerList
        var </xsl:text><xsl:value-of select="$arg0"/><xsl:text> = self.gdObjectsFactory_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDObjectFactory.get_3(((self.imageResources_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text>Height_1(0))), ((self.imageResources_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text>Height_1(0))), self.globals_pGD@NODE_ID@GDNode.BULLET_OBJECT_NAME)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        </xsl:text><xsl:value-of select="$arg0"/><xsl:text>.set_4(self.stringUtil_pGD@NODE_ID@GDNode.EMPTY_STRING, (((int((((int(Ship.X_0() + (J.jdiv(Ship.Width_1(null), 2))) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000) - 4) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000), Ship.Y_0(), 6)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        processCreateWithGDObject_1(</xsl:text><xsl:value-of select="$arg0"/><xsl:text>)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    
    func processCreateWithGDObject_1(gdObject):
        super.processCreateStats_1(gdObject)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        var stringBuilder = StringMaker.new().jinit_StringMaker_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        var </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer = null
        if (self.globals_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text>CacheGDGameLayerList.size_0() &lt; 1):
            if (self.gameGlobals_pGD@NODE_ID@GDNode.creationIndex[9] == Integer.MAX_VALUE):
                self.gameGlobals_pGD@NODE_ID@GDNode.creationIndex[9] = 0
            </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer = self.resources_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayerFactory.create_6(0, J.d_toString_0(stringBuilder.append_1(self.globals_pGD@NODE_ID@GDNode.BULLET_OBJECT_NAME).append_1(CommonSeps.getInstance_0().UNDERSCORE).appendint_1(self.gameGlobals_pGD@NODE_ID@GDNode.creationIndex[9])), gdObject, self.scale_pGD@NODE_ID@GDNode, self.scale_pGD@NODE_ID@GDNode, GDConditionWithGroupActions.jget_NULL_GD_CONDITION_WITH_GROUP_ACTIONS())
            if JThrowable.any_pending and JThrowable.pending != null: return false
            self.gameGlobals_pGD@NODE_ID@GDNode.creationIndex[9] = (self.gameGlobals_pGD@NODE_ID@GDNode.creationIndex[9] + 1)
        else:
            </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer = self.globals_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text>CacheGDGameLayerList.removeAt_1(0)
            if JThrowable.any_pending and JThrowable.pending != null: return false
            </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer.setGDObject_1(gdObject)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        var abToGBUtil = ABToGBUtil.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        var allBinaryGameLayerManager = abToGBUtil.allBinaryGameLayerManager
        self.gameGlobals_pGD@NODE_ID@GDNode.tempGameLayerArray[9] = </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer
        </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer.setAllBinaryGameLayerManager_1(allBinaryGameLayerManager)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        self.globals_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayerList.add_1(</xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        self.createdGameLayer_pGD@NODE_ID@GDNode = </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer
        return false
    
    func processMotion_2(motionGestureEvent, lastMotionGestureInput):
        super.processMotionStats_1(motionGestureEvent)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return process_0()
    
    func processCreateGD_1(gameLayerArray):
        var ShipGDGameLayerList = self.globals_pGD@NODE_ID@GDNode.ShipGDGameLayerList
        if (ShipGDGameLayerList.size_0() == 0):
            return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        var ShipGDGameLayer = ShipGDGameLayerList.get_1(0)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        var Ship = ShipGDGameLayer.gdObject
        var </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayerList = self.globals_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayerList
        var </xsl:text><xsl:value-of select="$arg0"/><xsl:text> = self.gdObjectsFactory_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDObjectFactory.get_3(((self.imageResources_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text>Height_1(0))), ((self.imageResources_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text>Height_1(0))), self.globals_pGD@NODE_ID@GDNode.BULLET_OBJECT_NAME)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        </xsl:text><xsl:value-of select="$arg0"/><xsl:text>.set_4(self.stringUtil_pGD@NODE_ID@GDNode.EMPTY_STRING, (((int((((int(Ship.X_0() + (J.jdiv(Ship.Width_1(null), 2))) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000) - 4) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000), Ship.Y_0(), 6)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        processCreateWithGDObject_1(</xsl:text><xsl:value-of select="$arg0"/><xsl:text>)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return false
    
    func processGD_1(gameLayerArray):
        super.processGDStats_1(gameLayerArray)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        while true:
            var ShipGDGameLayerList = self.globals_pGD@NODE_ID@GDNode.ShipGDGameLayerList
            if (ShipGDGameLayerList.size_0() == 0):
                return false
            if JThrowable.any_pending and JThrowable.pending != null: break
            var ShipGDGameLayer = ShipGDGameLayerList.get_1(0)
            if JThrowable.any_pending and JThrowable.pending != null: break
            var Ship = ShipGDGameLayer.gdObject
            var </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayerList = self.globals_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayerList
            var </xsl:text><xsl:value-of select="$arg0"/><xsl:text> = self.gdObjectsFactory_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDObjectFactory.get_3(((self.imageResources_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text>Height_1(0))), ((self.imageResources_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text>Height_1(0))), self.globals_pGD@NODE_ID@GDNode.BULLET_OBJECT_NAME)
            if JThrowable.any_pending and JThrowable.pending != null: break
            </xsl:text><xsl:value-of select="$arg0"/><xsl:text>.set_4(self.stringUtil_pGD@NODE_ID@GDNode.EMPTY_STRING, (((int((((int(Ship.X_0() + (J.jdiv(Ship.Width_1(null), 2))) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000) - 4) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000), Ship.Y_0(), 6)
            if JThrowable.any_pending and JThrowable.pending != null: break
            processCreateWithGDObject_1(</xsl:text><xsl:value-of select="$arg0"/><xsl:text>)
            if JThrowable.any_pending and JThrowable.pending != null: break
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            self.logUtil.put_4((J.jstrs(self.commonStrings.EXCEPTION_LABEL) + J.jstrs(self.ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode)), self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    
    func processGDGameLayer_3(gameLayer, x, y):
        var gdObject = gameLayer.gdObject
        processGDObject_3(gdObject, x, y)
        if JThrowable.any_pending and JThrowable.pending != null: return
    
    func processGDObject_3(gdObject, x, y):
        JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
        return
    
    func processEnd_0():
        super.processEndStats_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        if not J.jsame(self.createdGameLayer_pGD@NODE_ID@GDNode, CollidableDestroyableDamageableLayer.getNullInstance_0()):
            var </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer = self.createdGameLayer_pGD@NODE_ID@GDNode
            </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer.updateGDObject_1(self.gdUtil_pGD@NODE_ID@GDNode.globalsGameTickTimeDelayHelper.timeDelta)
            if JThrowable.any_pending and JThrowable.pending != null: return
            var abToGBUtil = ABToGBUtil.getInstance_0()
            if JThrowable.any_pending and JThrowable.pending != null: return
            var allBinaryGameLayerManager = abToGBUtil.allBinaryGameLayerManager
            allBinaryGameLayerManager.insert_1(</xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer)
            if JThrowable.any_pending and JThrowable.pending != null: return
        else:
            pass
        if JThrowable.any_pending and JThrowable.pending != null: return
</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="actions33">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:variable name="arg0" select="translate(normalize-space(parameters[1]),'&quot;','')"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>class GD@NODE_ID@GDNode extends GDNode:
    const jinterfaces_GD@NODE_ID@GDNode = " "
    const jclassname_GD@NODE_ID@GDNode = "org.allbinary.game.canvas.node.action.GD@NODE_ID@GDNode"
    var jouter = null
    static func jnew(o):
        var r = GD@NODE_ID@GDNode.new()
        r.jouter = o
        return r
    var nullUtil_pGD@NODE_ID@GDNode = null
    var arrayUtil_pGD@NODE_ID@GDNode = null
    var stringUtil_pGD@NODE_ID@GDNode = null
    var tsUtil_pGD@NODE_ID@GDNode = null
    var basicColorUtil_pGD@NODE_ID@GDNode = null
    var virtualKeyboardEventHandler_pGD@NODE_ID@GDNode = null
    var smallBasicColorCacheFactory_pGD@NODE_ID@GDNode = null
    var gameTickTimeDelayHelper_pGD@NODE_ID@GDNode = null
    var gameGlobalsFactory_pGD@NODE_ID@GDNode = null
    var gdStrings_pGD@NODE_ID@GDNode = null
    var gdBehaviorUtil_pGD@NODE_ID@GDNode = null
    var abeClientInformation_pGD@NODE_ID@GDNode = null
    var gdUtil_pGD@NODE_ID@GDNode = null
    var gameGlobals_pGD@NODE_ID@GDNode = null
    var gdExtensionGDNodes_pGD@NODE_ID@GDNode = null
    var globalResources_pGD@NODE_ID@GDNode = null
    var gdGlobalsObjectsFactory_pGD@NODE_ID@GDNode = null
    var globals_pGD@NODE_ID@GDNode = null
    var gdObjectsFactory_pGD@NODE_ID@GDNode = null
    var imageResources_pGD@NODE_ID@GDNode = null
    var resources_pGD@NODE_ID@GDNode = null
    var scale_pGD@NODE_ID@GDNode = 0.0
    var ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode = "B: Action nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ type=MettreX parameters=</xsl:text><xsl:value-of select="$arg0"/><xsl:text>,+,180 * this.gdUtil.TimeDelta(),"
    
    func jfields_GD@NODE_ID@GDNode():
        self.nullUtil_pGD@NODE_ID@GDNode = NullUtil.getInstance_0()
        self.arrayUtil_pGD@NODE_ID@GDNode = ArrayUtil.getInstance_0()
        self.stringUtil_pGD@NODE_ID@GDNode = StringUtil.getInstance_0()
        self.tsUtil_pGD@NODE_ID@GDNode = TsUtil.getInstance_0()
        self.basicColorUtil_pGD@NODE_ID@GDNode = BasicColorUtil.getInstance_0()
        self.virtualKeyboardEventHandler_pGD@NODE_ID@GDNode = VirtualKeyboardEventHandler.getInstance_0()
        self.smallBasicColorCacheFactory_pGD@NODE_ID@GDNode = SmallBasicColorCacheFactory.getInstance_0()
        self.gameTickTimeDelayHelper_pGD@NODE_ID@GDNode = GameTickTimeDelayHelperFactory.getInstance_0()
        self.gameGlobalsFactory_pGD@NODE_ID@GDNode = GameGlobalsFactory.getInstance_0()
        self.gdStrings_pGD@NODE_ID@GDNode = GDStrings.getInstance_0()
        self.gdBehaviorUtil_pGD@NODE_ID@GDNode = GDBehaviorUtil.getInstance_0()
        self.abeClientInformation_pGD@NODE_ID@GDNode = GDGameSoftwareInfo.jget_TEMP_HACK_CLIENT_INFORMATION()
        self.gdUtil_pGD@NODE_ID@GDNode = GDUtil.getInstance_0()
        self.gameGlobals_pGD@NODE_ID@GDNode = GDGameGlobals.getInstance_0()
        self.gdExtensionGDNodes_pGD@NODE_ID@GDNode = GDExtensionGDNodes.getInstance_0()
        self.globalResources_pGD@NODE_ID@GDNode = GDGlobalsGDResources.getInstance_0()
        self.gdGlobalsObjectsFactory_pGD@NODE_ID@GDNode = GDGlobalsGDObjectsFactory.getInstance_0()
        self.globals_pGD@NODE_ID@GDNode = GD0SpecialAnimationGlobals.getInstance_0()
        self.gdObjectsFactory_pGD@NODE_ID@GDNode = GD0GDObjectsFactory.getInstance_0()
        self.imageResources_pGD@NODE_ID@GDNode = GD0SpecialAnimationImageResources.getInstance_0()
        self.resources_pGD@NODE_ID@GDNode = GD0SpecialAnimationGDResources.getInstance_0()
        self.scale_pGD@NODE_ID@GDNode = GD0LayoutUtil.getInstance_0().scale
        return self
    
    func jinit_GD@NODE_ID@GDNode_0():
        super.jinit_GDNode_1(@NODE_ID@)
        self.jfields_GD@NODE_ID@GDNode()
        if JThrowable.any_pending and JThrowable.pending != null: return self
        return self
    
    func process_0():
        var result = true
        while true:
            var gameLayerArray = self.gameGlobals_pGD@NODE_ID@GDNode.tempGameLayerArray
            var </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayerList = self.globals_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayerList
            var size2 = </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayerList.size_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            var </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer = null
            var </xsl:text><xsl:value-of select="$arg0"/><xsl:text> = null
            if true:
                var index2 = 0
                while (index2 &lt; size2):
                    </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer = </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayerList.get_1(index2)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    </xsl:text><xsl:value-of select="$arg0"/><xsl:text> = </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer.gdObject
                    </xsl:text><xsl:value-of select="$arg0"/><xsl:text>.setX_1_double((float(</xsl:text><xsl:value-of select="$arg0"/><xsl:text>.xP) + (180.0 * self.gdUtil_pGD@NODE_ID@GDNode.TimeDelta_0())))
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer.updatePosition_0()
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    index2 = J.jint(index2 + 1)
            if JThrowable.any_pending and JThrowable.pending != null: break
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            self.logUtil.put_4((J.jstrs(self.commonStrings.EXCEPTION_LABEL) + J.jstrs(self.ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode)), self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return result
    
    func processMotion_2(motionGestureEvent, lastMotionGestureInput):
        super.processMotionStats_1(motionGestureEvent)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return process_0()
    
    func processGD_1(gameLayerArray):
        while true:
            var </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayerList = self.globals_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayerList
            if (</xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayerList.size_0() == 0):
                return false
            if JThrowable.any_pending and JThrowable.pending != null: break
            var </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer = </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayerList.get_1(0)
            if JThrowable.any_pending and JThrowable.pending != null: break
            var </xsl:text><xsl:value-of select="$arg0"/><xsl:text> = </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer.gdObject
            </xsl:text><xsl:value-of select="$arg0"/><xsl:text>.setX_1_double((float(</xsl:text><xsl:value-of select="$arg0"/><xsl:text>.xP) + (180.0 * self.gdUtil_pGD@NODE_ID@GDNode.TimeDelta_0())))
            if JThrowable.any_pending and JThrowable.pending != null: break
            </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer.updatePosition_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            self.logUtil.put_4((J.jstrs(self.commonStrings.EXCEPTION_LABEL) + J.jstrs(self.ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode)), self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    
    func processGDGameLayer_3(gameLayer, x, y):
        var gdObject = gameLayer.gdObject
        processGDObject_3(gdObject, x, y)
        if JThrowable.any_pending and JThrowable.pending != null: return
    
    func processGDObject_3(gdObject, x, y):
        gdObject.setX_1_int(x)
        if JThrowable.any_pending and JThrowable.pending != null: return
</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="actions34">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>class GD@NODE_ID@GDNode extends GDNode:
    const jinterfaces_GD@NODE_ID@GDNode = " "
    const jclassname_GD@NODE_ID@GDNode = "org.allbinary.game.canvas.node.action.GD@NODE_ID@GDNode"
    var jouter = null
    static func jnew(o):
        var r = GD@NODE_ID@GDNode.new()
        r.jouter = o
        return r
    var nullUtil_pGD@NODE_ID@GDNode = null
    var arrayUtil_pGD@NODE_ID@GDNode = null
    var stringUtil_pGD@NODE_ID@GDNode = null
    var tsUtil_pGD@NODE_ID@GDNode = null
    var basicColorUtil_pGD@NODE_ID@GDNode = null
    var virtualKeyboardEventHandler_pGD@NODE_ID@GDNode = null
    var smallBasicColorCacheFactory_pGD@NODE_ID@GDNode = null
    var gameTickTimeDelayHelper_pGD@NODE_ID@GDNode = null
    var gameGlobalsFactory_pGD@NODE_ID@GDNode = null
    var gdStrings_pGD@NODE_ID@GDNode = null
    var gdBehaviorUtil_pGD@NODE_ID@GDNode = null
    var abeClientInformation_pGD@NODE_ID@GDNode = null
    var gdUtil_pGD@NODE_ID@GDNode = null
    var gameGlobals_pGD@NODE_ID@GDNode = null
    var gdExtensionGDNodes_pGD@NODE_ID@GDNode = null
    var globalResources_pGD@NODE_ID@GDNode = null
    var gdGlobalsObjectsFactory_pGD@NODE_ID@GDNode = null
    var globals_pGD@NODE_ID@GDNode = null
    var gdObjectsFactory_pGD@NODE_ID@GDNode = null
    var imageResources_pGD@NODE_ID@GDNode = null
    var resources_pGD@NODE_ID@GDNode = null
    var scale_pGD@NODE_ID@GDNode = 0.0
    var ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode = "B: Action nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ type=PlaySoundOnChannel parameters=,laserretro_004.ogg,1,30,100,,"
    
    func jfields_GD@NODE_ID@GDNode():
        self.nullUtil_pGD@NODE_ID@GDNode = NullUtil.getInstance_0()
        self.arrayUtil_pGD@NODE_ID@GDNode = ArrayUtil.getInstance_0()
        self.stringUtil_pGD@NODE_ID@GDNode = StringUtil.getInstance_0()
        self.tsUtil_pGD@NODE_ID@GDNode = TsUtil.getInstance_0()
        self.basicColorUtil_pGD@NODE_ID@GDNode = BasicColorUtil.getInstance_0()
        self.virtualKeyboardEventHandler_pGD@NODE_ID@GDNode = VirtualKeyboardEventHandler.getInstance_0()
        self.smallBasicColorCacheFactory_pGD@NODE_ID@GDNode = SmallBasicColorCacheFactory.getInstance_0()
        self.gameTickTimeDelayHelper_pGD@NODE_ID@GDNode = GameTickTimeDelayHelperFactory.getInstance_0()
        self.gameGlobalsFactory_pGD@NODE_ID@GDNode = GameGlobalsFactory.getInstance_0()
        self.gdStrings_pGD@NODE_ID@GDNode = GDStrings.getInstance_0()
        self.gdBehaviorUtil_pGD@NODE_ID@GDNode = GDBehaviorUtil.getInstance_0()
        self.abeClientInformation_pGD@NODE_ID@GDNode = GDGameSoftwareInfo.jget_TEMP_HACK_CLIENT_INFORMATION()
        self.gdUtil_pGD@NODE_ID@GDNode = GDUtil.getInstance_0()
        self.gameGlobals_pGD@NODE_ID@GDNode = GDGameGlobals.getInstance_0()
        self.gdExtensionGDNodes_pGD@NODE_ID@GDNode = GDExtensionGDNodes.getInstance_0()
        self.globalResources_pGD@NODE_ID@GDNode = GDGlobalsGDResources.getInstance_0()
        self.gdGlobalsObjectsFactory_pGD@NODE_ID@GDNode = GDGlobalsGDObjectsFactory.getInstance_0()
        self.globals_pGD@NODE_ID@GDNode = GD0SpecialAnimationGlobals.getInstance_0()
        self.gdObjectsFactory_pGD@NODE_ID@GDNode = GD0GDObjectsFactory.getInstance_0()
        self.imageResources_pGD@NODE_ID@GDNode = GD0SpecialAnimationImageResources.getInstance_0()
        self.resources_pGD@NODE_ID@GDNode = GD0SpecialAnimationGDResources.getInstance_0()
        self.scale_pGD@NODE_ID@GDNode = GD0LayoutUtil.getInstance_0().scale
        return self
    
    func jinit_GD@NODE_ID@GDNode_0():
        super.jinit_GDNode_1(@NODE_ID@)
        self.jfields_GD@NODE_ID@GDNode()
        if JThrowable.any_pending and JThrowable.pending != null: return self
        return self
    
    func process_0():
        super.processStats_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        while true:
            var sound = GDLaserretro004Sound.getInstance_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            var player = sound.getPlayerP_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            var leftVolume = 100
            var rightVolume = 100
            var volume = 100
            leftVolume = volume
            rightVolume = volume
            player.setVolume_2(leftVolume, rightVolume)
            if JThrowable.any_pending and JThrowable.pending != null: break
            if (not self.gameGlobals_pGD@NODE_ID@GDNode.channelSoundArray[1].contains_1(sound)):
                self.gameGlobals_pGD@NODE_ID@GDNode.channelSoundArray[1].add_1(sound)
                if JThrowable.any_pending and JThrowable.pending != null: break
            if JThrowable.any_pending and JThrowable.pending != null: break
            player.start_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            self.logUtil.put_4(self.ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode, self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    
    func processIndex_1(index):
        return process_0()
    
    func processMotion_2(motionGestureEvent, lastMotionGestureInput):
        super.processMotionStats_1(motionGestureEvent)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return process_0()
    
    func processGD_1(gameLayerArray):
        super.processGDStats_1(gameLayerArray)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        while true:
            var jreturnN278766 = process_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            return jreturnN278766
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            self.logUtil.put_4((J.jstrs(self.commonStrings.EXCEPTION_LABEL) + J.jstrs(self.ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode)), self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    
    func processGDGameLayer_3(gameLayer, x, y):
        var gdObject = gameLayer.gdObject
        processGDObject_3(gdObject, x, y)
        if JThrowable.any_pending and JThrowable.pending != null: return
    
    func processGDObject_3(gdObject, x, y):
        JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
        return
</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="actions35">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:variable name="arg0" select="translate(normalize-space(parameters[1]),'&quot;','')"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>class GD@NODE_ID@GDNode extends GDNode:
    const jinterfaces_GD@NODE_ID@GDNode = " "
    const jclassname_GD@NODE_ID@GDNode = "org.allbinary.game.canvas.node.action.GD@NODE_ID@GDNode"
    var jouter = null
    static func jnew(o):
        var r = GD@NODE_ID@GDNode.new()
        r.jouter = o
        return r
    var nullUtil_pGD@NODE_ID@GDNode = null
    var arrayUtil_pGD@NODE_ID@GDNode = null
    var stringUtil_pGD@NODE_ID@GDNode = null
    var tsUtil_pGD@NODE_ID@GDNode = null
    var basicColorUtil_pGD@NODE_ID@GDNode = null
    var virtualKeyboardEventHandler_pGD@NODE_ID@GDNode = null
    var smallBasicColorCacheFactory_pGD@NODE_ID@GDNode = null
    var gameTickTimeDelayHelper_pGD@NODE_ID@GDNode = null
    var gameGlobalsFactory_pGD@NODE_ID@GDNode = null
    var gdStrings_pGD@NODE_ID@GDNode = null
    var gdBehaviorUtil_pGD@NODE_ID@GDNode = null
    var abeClientInformation_pGD@NODE_ID@GDNode = null
    var gdUtil_pGD@NODE_ID@GDNode = null
    var gameGlobals_pGD@NODE_ID@GDNode = null
    var gdExtensionGDNodes_pGD@NODE_ID@GDNode = null
    var globalResources_pGD@NODE_ID@GDNode = null
    var gdGlobalsObjectsFactory_pGD@NODE_ID@GDNode = null
    var globals_pGD@NODE_ID@GDNode = null
    var gdObjectsFactory_pGD@NODE_ID@GDNode = null
    var imageResources_pGD@NODE_ID@GDNode = null
    var resources_pGD@NODE_ID@GDNode = null
    var scale_pGD@NODE_ID@GDNode = 0.0
    var ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode = "B: Action nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ type=Delete parameters=</xsl:text><xsl:value-of select="$arg0"/><xsl:text>,,"
    
    func jfields_GD@NODE_ID@GDNode():
        self.nullUtil_pGD@NODE_ID@GDNode = NullUtil.getInstance_0()
        self.arrayUtil_pGD@NODE_ID@GDNode = ArrayUtil.getInstance_0()
        self.stringUtil_pGD@NODE_ID@GDNode = StringUtil.getInstance_0()
        self.tsUtil_pGD@NODE_ID@GDNode = TsUtil.getInstance_0()
        self.basicColorUtil_pGD@NODE_ID@GDNode = BasicColorUtil.getInstance_0()
        self.virtualKeyboardEventHandler_pGD@NODE_ID@GDNode = VirtualKeyboardEventHandler.getInstance_0()
        self.smallBasicColorCacheFactory_pGD@NODE_ID@GDNode = SmallBasicColorCacheFactory.getInstance_0()
        self.gameTickTimeDelayHelper_pGD@NODE_ID@GDNode = GameTickTimeDelayHelperFactory.getInstance_0()
        self.gameGlobalsFactory_pGD@NODE_ID@GDNode = GameGlobalsFactory.getInstance_0()
        self.gdStrings_pGD@NODE_ID@GDNode = GDStrings.getInstance_0()
        self.gdBehaviorUtil_pGD@NODE_ID@GDNode = GDBehaviorUtil.getInstance_0()
        self.abeClientInformation_pGD@NODE_ID@GDNode = GDGameSoftwareInfo.jget_TEMP_HACK_CLIENT_INFORMATION()
        self.gdUtil_pGD@NODE_ID@GDNode = GDUtil.getInstance_0()
        self.gameGlobals_pGD@NODE_ID@GDNode = GDGameGlobals.getInstance_0()
        self.gdExtensionGDNodes_pGD@NODE_ID@GDNode = GDExtensionGDNodes.getInstance_0()
        self.globalResources_pGD@NODE_ID@GDNode = GDGlobalsGDResources.getInstance_0()
        self.gdGlobalsObjectsFactory_pGD@NODE_ID@GDNode = GDGlobalsGDObjectsFactory.getInstance_0()
        self.globals_pGD@NODE_ID@GDNode = GD0SpecialAnimationGlobals.getInstance_0()
        self.gdObjectsFactory_pGD@NODE_ID@GDNode = GD0GDObjectsFactory.getInstance_0()
        self.imageResources_pGD@NODE_ID@GDNode = GD0SpecialAnimationImageResources.getInstance_0()
        self.resources_pGD@NODE_ID@GDNode = GD0SpecialAnimationGDResources.getInstance_0()
        self.scale_pGD@NODE_ID@GDNode = GD0LayoutUtil.getInstance_0().scale
        return self
    
    func jinit_GD@NODE_ID@GDNode_0():
        super.jinit_GDNode_1(@NODE_ID@)
        self.jfields_GD@NODE_ID@GDNode()
        if JThrowable.any_pending and JThrowable.pending != null: return self
        return self
    
    func process_0():
        var size3 = self.globals_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayerListOfList.size_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        if true:
            var index3 = 0
            while (index3 &lt; size3):
                var gdGameLayerRemoveList = (self.globals_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayerRemoveListOfList.get_1(index3))
                if JThrowable.any_pending and JThrowable.pending != null: return false
                var size = gdGameLayerRemoveList.size_0()
                if JThrowable.any_pending and JThrowable.pending != null: return false
                var </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer = null
                if true:
                    var index = 0
                    while (index &lt; size):
                        </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer = gdGameLayerRemoveList.get_1(index)
                        if JThrowable.any_pending and JThrowable.pending != null: return false
                        self.gameGlobals_pGD@NODE_ID@GDNode.tempGameLayerArray[0] = </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer
                        processGD2_1(self.gameGlobals_pGD@NODE_ID@GDNode.tempGameLayerArray)
                        if JThrowable.any_pending and JThrowable.pending != null: return false
                        index = J.jint(index + 1)
                if JThrowable.any_pending and JThrowable.pending != null: return false
                gdGameLayerRemoveList.clear_0()
                if JThrowable.any_pending and JThrowable.pending != null: return false
                index3 = J.jint(index3 + 1)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    
    func processMotion_2(motionGestureEvent, lastMotionGestureInput):
        super.processMotionStats_1(motionGestureEvent)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return process_0()
    
    func processGD_1(gameLayerArray):
        super.processGDStats_1(gameLayerArray)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        while true:
            var BulletGDGameLayer = gameLayerArray[9]
            var Bullet = BulletGDGameLayer.gdObject
            var </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer = gameLayerArray[25]
            var </xsl:text><xsl:value-of select="$arg0"/><xsl:text> = </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer.gdObject
            </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer.setDestroyed_1(true)
            if JThrowable.any_pending and JThrowable.pending != null: break
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            self.logUtil.put_4((J.jstrs(self.commonStrings.EXCEPTION_LABEL) + J.jstrs(self.ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode)), self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    
    func processGD2_1(gameLayerArray):
        while true:
            var BulletGDGameLayer = gameLayerArray[9]
            var Bullet = BulletGDGameLayer.gdObject
            var </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer = gameLayerArray[25]
            var </xsl:text><xsl:value-of select="$arg0"/><xsl:text> = </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer.gdObject
            </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer.setDestroyed_1(true)
            if JThrowable.any_pending and JThrowable.pending != null: break
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            self.logUtil.put_4((J.jstrs(self.commonStrings.EXCEPTION_LABEL) + J.jstrs(self.ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode)), self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    
    func processGDGameLayer_3(gameLayer, x, y):
        var gdObject = gameLayer.gdObject
        processGDObject_3(gdObject, x, y)
        if JThrowable.any_pending and JThrowable.pending != null: return
    
    func processGDObject_3(gdObject, x, y):
        JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
        return
</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="actions36">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:variable name="arg0" select="translate(normalize-space(parameters[1]),'&quot;','')"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>class GD@NODE_ID@GDNode extends GDNode:
    const jinterfaces_GD@NODE_ID@GDNode = " "
    const jclassname_GD@NODE_ID@GDNode = "org.allbinary.game.canvas.node.action.GD@NODE_ID@GDNode"
    var jouter = null
    static func jnew(o):
        var r = GD@NODE_ID@GDNode.new()
        r.jouter = o
        return r
    var nullUtil_pGD@NODE_ID@GDNode = null
    var arrayUtil_pGD@NODE_ID@GDNode = null
    var stringUtil_pGD@NODE_ID@GDNode = null
    var tsUtil_pGD@NODE_ID@GDNode = null
    var basicColorUtil_pGD@NODE_ID@GDNode = null
    var virtualKeyboardEventHandler_pGD@NODE_ID@GDNode = null
    var smallBasicColorCacheFactory_pGD@NODE_ID@GDNode = null
    var gameTickTimeDelayHelper_pGD@NODE_ID@GDNode = null
    var gameGlobalsFactory_pGD@NODE_ID@GDNode = null
    var gdStrings_pGD@NODE_ID@GDNode = null
    var gdBehaviorUtil_pGD@NODE_ID@GDNode = null
    var abeClientInformation_pGD@NODE_ID@GDNode = null
    var gdUtil_pGD@NODE_ID@GDNode = null
    var gameGlobals_pGD@NODE_ID@GDNode = null
    var gdExtensionGDNodes_pGD@NODE_ID@GDNode = null
    var globalResources_pGD@NODE_ID@GDNode = null
    var gdGlobalsObjectsFactory_pGD@NODE_ID@GDNode = null
    var globals_pGD@NODE_ID@GDNode = null
    var gdObjectsFactory_pGD@NODE_ID@GDNode = null
    var imageResources_pGD@NODE_ID@GDNode = null
    var resources_pGD@NODE_ID@GDNode = null
    var scale_pGD@NODE_ID@GDNode = 0.0
    var ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode = "B: Action nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ type=ModVarGlobal parameters=</xsl:text><xsl:value-of select="$arg0"/><xsl:text>,+,10000 * this.gdUtil.Variable(this.globals.delayNominator) / this.gdUtil.GlobalVariable(this.gameGlobals.defaultDenominator),"
    
    func jfields_GD@NODE_ID@GDNode():
        self.nullUtil_pGD@NODE_ID@GDNode = NullUtil.getInstance_0()
        self.arrayUtil_pGD@NODE_ID@GDNode = ArrayUtil.getInstance_0()
        self.stringUtil_pGD@NODE_ID@GDNode = StringUtil.getInstance_0()
        self.tsUtil_pGD@NODE_ID@GDNode = TsUtil.getInstance_0()
        self.basicColorUtil_pGD@NODE_ID@GDNode = BasicColorUtil.getInstance_0()
        self.virtualKeyboardEventHandler_pGD@NODE_ID@GDNode = VirtualKeyboardEventHandler.getInstance_0()
        self.smallBasicColorCacheFactory_pGD@NODE_ID@GDNode = SmallBasicColorCacheFactory.getInstance_0()
        self.gameTickTimeDelayHelper_pGD@NODE_ID@GDNode = GameTickTimeDelayHelperFactory.getInstance_0()
        self.gameGlobalsFactory_pGD@NODE_ID@GDNode = GameGlobalsFactory.getInstance_0()
        self.gdStrings_pGD@NODE_ID@GDNode = GDStrings.getInstance_0()
        self.gdBehaviorUtil_pGD@NODE_ID@GDNode = GDBehaviorUtil.getInstance_0()
        self.abeClientInformation_pGD@NODE_ID@GDNode = GDGameSoftwareInfo.jget_TEMP_HACK_CLIENT_INFORMATION()
        self.gdUtil_pGD@NODE_ID@GDNode = GDUtil.getInstance_0()
        self.gameGlobals_pGD@NODE_ID@GDNode = GDGameGlobals.getInstance_0()
        self.gdExtensionGDNodes_pGD@NODE_ID@GDNode = GDExtensionGDNodes.getInstance_0()
        self.globalResources_pGD@NODE_ID@GDNode = GDGlobalsGDResources.getInstance_0()
        self.gdGlobalsObjectsFactory_pGD@NODE_ID@GDNode = GDGlobalsGDObjectsFactory.getInstance_0()
        self.globals_pGD@NODE_ID@GDNode = GD0SpecialAnimationGlobals.getInstance_0()
        self.gdObjectsFactory_pGD@NODE_ID@GDNode = GD0GDObjectsFactory.getInstance_0()
        self.imageResources_pGD@NODE_ID@GDNode = GD0SpecialAnimationImageResources.getInstance_0()
        self.resources_pGD@NODE_ID@GDNode = GD0SpecialAnimationGDResources.getInstance_0()
        self.scale_pGD@NODE_ID@GDNode = GD0LayoutUtil.getInstance_0().scale
        return self
    
    func jinit_GD@NODE_ID@GDNode_0():
        super.jinit_GDNode_1(@NODE_ID@)
        self.jfields_GD@NODE_ID@GDNode()
        if JThrowable.any_pending and JThrowable.pending != null: return self
        return self
    
    func process_0():
        super.processStats_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        var gameLayerArray = self.gameGlobals_pGD@NODE_ID@GDNode.tempGameLayerArray
        var BulletGDGameLayer = gameLayerArray[9]
        var Bullet = BulletGDGameLayer.gdObject
        var EnemyGDGameLayer = gameLayerArray[25]
        var Enemy = EnemyGDGameLayer.gdObject
        self.gameGlobals_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text> = (self.gameGlobals_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text> + ((10000 * self.gdUtil_pGD@NODE_ID@GDNode.Variable_1_int(self.globals_pGD@NODE_ID@GDNode.delayNominator)) / self.gdUtil_pGD@NODE_ID@GDNode.GlobalVariable_1_int(self.gameGlobals_pGD@NODE_ID@GDNode.defaultDenominator)))
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    
    func processMotion_2(motionGestureEvent, lastMotionGestureInput):
        super.processMotionStats_1(motionGestureEvent)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return process_0()
    
    func processGD_1(gameLayerArray):
        while true:
            var BulletGDGameLayer = gameLayerArray[9]
            var Bullet = BulletGDGameLayer.gdObject
            var EnemyGDGameLayer = gameLayerArray[25]
            var Enemy = EnemyGDGameLayer.gdObject
            self.gameGlobals_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text> = (self.gameGlobals_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text> + ((10000 * self.gdUtil_pGD@NODE_ID@GDNode.Variable_1_int(self.globals_pGD@NODE_ID@GDNode.delayNominator)) / self.gdUtil_pGD@NODE_ID@GDNode.GlobalVariable_1_int(self.gameGlobals_pGD@NODE_ID@GDNode.defaultDenominator)))
            if JThrowable.any_pending and JThrowable.pending != null: break
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            self.logUtil.put_4((J.jstrs(self.commonStrings.EXCEPTION_LABEL) + J.jstrs(self.ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode)), self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    
    func processGDGameLayer_3(gameLayer, x, y):
        var gdObject = gameLayer.gdObject
        processGDObject_3(gdObject, x, y)
        if JThrowable.any_pending and JThrowable.pending != null: return
    
    func processGDObject_3(gdObject, x, y):
        JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
        return
</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="actions37">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>class GD@NODE_ID@GDNode extends GDNode:
    const jinterfaces_GD@NODE_ID@GDNode = " "
    const jclassname_GD@NODE_ID@GDNode = "org.allbinary.game.canvas.node.action.GD@NODE_ID@GDNode"
    var jouter = null
    static func jnew(o):
        var r = GD@NODE_ID@GDNode.new()
        r.jouter = o
        return r
    var nullUtil_pGD@NODE_ID@GDNode = null
    var arrayUtil_pGD@NODE_ID@GDNode = null
    var stringUtil_pGD@NODE_ID@GDNode = null
    var tsUtil_pGD@NODE_ID@GDNode = null
    var basicColorUtil_pGD@NODE_ID@GDNode = null
    var virtualKeyboardEventHandler_pGD@NODE_ID@GDNode = null
    var smallBasicColorCacheFactory_pGD@NODE_ID@GDNode = null
    var gameTickTimeDelayHelper_pGD@NODE_ID@GDNode = null
    var gameGlobalsFactory_pGD@NODE_ID@GDNode = null
    var gdStrings_pGD@NODE_ID@GDNode = null
    var gdBehaviorUtil_pGD@NODE_ID@GDNode = null
    var abeClientInformation_pGD@NODE_ID@GDNode = null
    var gdUtil_pGD@NODE_ID@GDNode = null
    var gameGlobals_pGD@NODE_ID@GDNode = null
    var gdExtensionGDNodes_pGD@NODE_ID@GDNode = null
    var globalResources_pGD@NODE_ID@GDNode = null
    var gdGlobalsObjectsFactory_pGD@NODE_ID@GDNode = null
    var globals_pGD@NODE_ID@GDNode = null
    var gdObjectsFactory_pGD@NODE_ID@GDNode = null
    var imageResources_pGD@NODE_ID@GDNode = null
    var resources_pGD@NODE_ID@GDNode = null
    var scale_pGD@NODE_ID@GDNode = 0.0
    var ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode = "B: Action nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ type=PlaySoundOnChannel parameters=,retro_explosion_short_08.ogg,2,30,100,,"
    
    func jfields_GD@NODE_ID@GDNode():
        self.nullUtil_pGD@NODE_ID@GDNode = NullUtil.getInstance_0()
        self.arrayUtil_pGD@NODE_ID@GDNode = ArrayUtil.getInstance_0()
        self.stringUtil_pGD@NODE_ID@GDNode = StringUtil.getInstance_0()
        self.tsUtil_pGD@NODE_ID@GDNode = TsUtil.getInstance_0()
        self.basicColorUtil_pGD@NODE_ID@GDNode = BasicColorUtil.getInstance_0()
        self.virtualKeyboardEventHandler_pGD@NODE_ID@GDNode = VirtualKeyboardEventHandler.getInstance_0()
        self.smallBasicColorCacheFactory_pGD@NODE_ID@GDNode = SmallBasicColorCacheFactory.getInstance_0()
        self.gameTickTimeDelayHelper_pGD@NODE_ID@GDNode = GameTickTimeDelayHelperFactory.getInstance_0()
        self.gameGlobalsFactory_pGD@NODE_ID@GDNode = GameGlobalsFactory.getInstance_0()
        self.gdStrings_pGD@NODE_ID@GDNode = GDStrings.getInstance_0()
        self.gdBehaviorUtil_pGD@NODE_ID@GDNode = GDBehaviorUtil.getInstance_0()
        self.abeClientInformation_pGD@NODE_ID@GDNode = GDGameSoftwareInfo.jget_TEMP_HACK_CLIENT_INFORMATION()
        self.gdUtil_pGD@NODE_ID@GDNode = GDUtil.getInstance_0()
        self.gameGlobals_pGD@NODE_ID@GDNode = GDGameGlobals.getInstance_0()
        self.gdExtensionGDNodes_pGD@NODE_ID@GDNode = GDExtensionGDNodes.getInstance_0()
        self.globalResources_pGD@NODE_ID@GDNode = GDGlobalsGDResources.getInstance_0()
        self.gdGlobalsObjectsFactory_pGD@NODE_ID@GDNode = GDGlobalsGDObjectsFactory.getInstance_0()
        self.globals_pGD@NODE_ID@GDNode = GD0SpecialAnimationGlobals.getInstance_0()
        self.gdObjectsFactory_pGD@NODE_ID@GDNode = GD0GDObjectsFactory.getInstance_0()
        self.imageResources_pGD@NODE_ID@GDNode = GD0SpecialAnimationImageResources.getInstance_0()
        self.resources_pGD@NODE_ID@GDNode = GD0SpecialAnimationGDResources.getInstance_0()
        self.scale_pGD@NODE_ID@GDNode = GD0LayoutUtil.getInstance_0().scale
        return self
    
    func jinit_GD@NODE_ID@GDNode_0():
        super.jinit_GDNode_1(@NODE_ID@)
        self.jfields_GD@NODE_ID@GDNode()
        if JThrowable.any_pending and JThrowable.pending != null: return self
        return self
    
    func process_0():
        super.processStats_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        while true:
            var sound = GDRetroExplosionShort08Sound.getInstance_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            var player = sound.getPlayerP_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            var leftVolume = 100
            var rightVolume = 100
            var volume = 100
            leftVolume = volume
            rightVolume = volume
            player.setVolume_2(leftVolume, rightVolume)
            if JThrowable.any_pending and JThrowable.pending != null: break
            if (not self.gameGlobals_pGD@NODE_ID@GDNode.channelSoundArray[2].contains_1(sound)):
                self.gameGlobals_pGD@NODE_ID@GDNode.channelSoundArray[2].add_1(sound)
                if JThrowable.any_pending and JThrowable.pending != null: break
            if JThrowable.any_pending and JThrowable.pending != null: break
            player.start_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            self.logUtil.put_4(self.ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode, self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    
    func processIndex_1(index):
        return process_0()
    
    func processMotion_2(motionGestureEvent, lastMotionGestureInput):
        super.processMotionStats_1(motionGestureEvent)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return process_0()
    
    func processGD_1(gameLayerArray):
        super.processGDStats_1(gameLayerArray)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        while true:
            var jreturnN287697 = process_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            return jreturnN287697
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            self.logUtil.put_4((J.jstrs(self.commonStrings.EXCEPTION_LABEL) + J.jstrs(self.ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode)), self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    
    func processGDGameLayer_3(gameLayer, x, y):
        var gdObject = gameLayer.gdObject
        processGDObject_3(gdObject, x, y)
        if JThrowable.any_pending and JThrowable.pending != null: return
    
    func processGDObject_3(gdObject, x, y):
        JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
        return
</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="actions38">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:variable name="arg0" select="translate(normalize-space(parameters[1]),'&quot;','')"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>class GD@NODE_ID@GDNode extends GDNode:
    const jinterfaces_GD@NODE_ID@GDNode = " "
    const jclassname_GD@NODE_ID@GDNode = "org.allbinary.game.canvas.node.action.GD@NODE_ID@GDNode"
    var jouter = null
    static func jnew(o):
        var r = GD@NODE_ID@GDNode.new()
        r.jouter = o
        return r
    var nullUtil_pGD@NODE_ID@GDNode = null
    var arrayUtil_pGD@NODE_ID@GDNode = null
    var stringUtil_pGD@NODE_ID@GDNode = null
    var tsUtil_pGD@NODE_ID@GDNode = null
    var basicColorUtil_pGD@NODE_ID@GDNode = null
    var virtualKeyboardEventHandler_pGD@NODE_ID@GDNode = null
    var smallBasicColorCacheFactory_pGD@NODE_ID@GDNode = null
    var gameTickTimeDelayHelper_pGD@NODE_ID@GDNode = null
    var gameGlobalsFactory_pGD@NODE_ID@GDNode = null
    var gdStrings_pGD@NODE_ID@GDNode = null
    var gdBehaviorUtil_pGD@NODE_ID@GDNode = null
    var abeClientInformation_pGD@NODE_ID@GDNode = null
    var gdUtil_pGD@NODE_ID@GDNode = null
    var gameGlobals_pGD@NODE_ID@GDNode = null
    var gdExtensionGDNodes_pGD@NODE_ID@GDNode = null
    var globalResources_pGD@NODE_ID@GDNode = null
    var gdGlobalsObjectsFactory_pGD@NODE_ID@GDNode = null
    var globals_pGD@NODE_ID@GDNode = null
    var gdObjectsFactory_pGD@NODE_ID@GDNode = null
    var imageResources_pGD@NODE_ID@GDNode = null
    var resources_pGD@NODE_ID@GDNode = null
    var scale_pGD@NODE_ID@GDNode = 0.0
    var ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode = "B: Action nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ type=Delete parameters=</xsl:text><xsl:value-of select="$arg0"/><xsl:text>,,"
    
    func jfields_GD@NODE_ID@GDNode():
        self.nullUtil_pGD@NODE_ID@GDNode = NullUtil.getInstance_0()
        self.arrayUtil_pGD@NODE_ID@GDNode = ArrayUtil.getInstance_0()
        self.stringUtil_pGD@NODE_ID@GDNode = StringUtil.getInstance_0()
        self.tsUtil_pGD@NODE_ID@GDNode = TsUtil.getInstance_0()
        self.basicColorUtil_pGD@NODE_ID@GDNode = BasicColorUtil.getInstance_0()
        self.virtualKeyboardEventHandler_pGD@NODE_ID@GDNode = VirtualKeyboardEventHandler.getInstance_0()
        self.smallBasicColorCacheFactory_pGD@NODE_ID@GDNode = SmallBasicColorCacheFactory.getInstance_0()
        self.gameTickTimeDelayHelper_pGD@NODE_ID@GDNode = GameTickTimeDelayHelperFactory.getInstance_0()
        self.gameGlobalsFactory_pGD@NODE_ID@GDNode = GameGlobalsFactory.getInstance_0()
        self.gdStrings_pGD@NODE_ID@GDNode = GDStrings.getInstance_0()
        self.gdBehaviorUtil_pGD@NODE_ID@GDNode = GDBehaviorUtil.getInstance_0()
        self.abeClientInformation_pGD@NODE_ID@GDNode = GDGameSoftwareInfo.jget_TEMP_HACK_CLIENT_INFORMATION()
        self.gdUtil_pGD@NODE_ID@GDNode = GDUtil.getInstance_0()
        self.gameGlobals_pGD@NODE_ID@GDNode = GDGameGlobals.getInstance_0()
        self.gdExtensionGDNodes_pGD@NODE_ID@GDNode = GDExtensionGDNodes.getInstance_0()
        self.globalResources_pGD@NODE_ID@GDNode = GDGlobalsGDResources.getInstance_0()
        self.gdGlobalsObjectsFactory_pGD@NODE_ID@GDNode = GDGlobalsGDObjectsFactory.getInstance_0()
        self.globals_pGD@NODE_ID@GDNode = GD0SpecialAnimationGlobals.getInstance_0()
        self.gdObjectsFactory_pGD@NODE_ID@GDNode = GD0GDObjectsFactory.getInstance_0()
        self.imageResources_pGD@NODE_ID@GDNode = GD0SpecialAnimationImageResources.getInstance_0()
        self.resources_pGD@NODE_ID@GDNode = GD0SpecialAnimationGDResources.getInstance_0()
        self.scale_pGD@NODE_ID@GDNode = GD0LayoutUtil.getInstance_0().scale
        return self
    
    func jinit_GD@NODE_ID@GDNode_0():
        super.jinit_GDNode_1(@NODE_ID@)
        self.jfields_GD@NODE_ID@GDNode()
        if JThrowable.any_pending and JThrowable.pending != null: return self
        return self
    
    func process_0():
        var gdGameLayerRemoveList = self.globals_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text>RemoveList
        var size = gdGameLayerRemoveList.size_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        var </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer = null
        if true:
            var index = 0
            while (index &lt; size):
                </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer = gdGameLayerRemoveList.get_1(index)
                if JThrowable.any_pending and JThrowable.pending != null: return false
                self.gameGlobals_pGD@NODE_ID@GDNode.tempGameLayerArray[9] = </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer
                processGD2_1(self.gameGlobals_pGD@NODE_ID@GDNode.tempGameLayerArray)
                if JThrowable.any_pending and JThrowable.pending != null: return false
                index = J.jint(index + 1)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        gdGameLayerRemoveList.clear_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    
    func processMotion_2(motionGestureEvent, lastMotionGestureInput):
        super.processMotionStats_1(motionGestureEvent)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return process_0()
    
    func processGD_1(gameLayerArray):
        super.processGDStats_1(gameLayerArray)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        while true:
            var </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer = gameLayerArray[9]
            var </xsl:text><xsl:value-of select="$arg0"/><xsl:text> = </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer.gdObject
            var BombGDGameLayer = gameLayerArray[41]
            var Bomb = BombGDGameLayer.gdObject
            </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer.setDestroyed_1(true)
            if JThrowable.any_pending and JThrowable.pending != null: break
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            self.logUtil.put_4((J.jstrs(self.commonStrings.EXCEPTION_LABEL) + J.jstrs(self.ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode)), self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    
    func processGD2_1(gameLayerArray):
        while true:
            var </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer = gameLayerArray[9]
            var </xsl:text><xsl:value-of select="$arg0"/><xsl:text> = </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer.gdObject
            var BombGDGameLayer = gameLayerArray[41]
            var Bomb = BombGDGameLayer.gdObject
            </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer.setDestroyed_1(true)
            if JThrowable.any_pending and JThrowable.pending != null: break
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            self.logUtil.put_4((J.jstrs(self.commonStrings.EXCEPTION_LABEL) + J.jstrs(self.ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode)), self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    
    func processGDGameLayer_3(gameLayer, x, y):
        var gdObject = gameLayer.gdObject
        processGDObject_3(gdObject, x, y)
        if JThrowable.any_pending and JThrowable.pending != null: return
    
    func processGDObject_3(gdObject, x, y):
        JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
        return
</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="actions39">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:variable name="arg0" select="translate(normalize-space(parameters[1]),'&quot;','')"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>class GD@NODE_ID@GDNode extends GDNode:
    const jinterfaces_GD@NODE_ID@GDNode = " "
    const jclassname_GD@NODE_ID@GDNode = "org.allbinary.game.canvas.node.action.GD@NODE_ID@GDNode"
    var jouter = null
    static func jnew(o):
        var r = GD@NODE_ID@GDNode.new()
        r.jouter = o
        return r
    var nullUtil_pGD@NODE_ID@GDNode = null
    var arrayUtil_pGD@NODE_ID@GDNode = null
    var stringUtil_pGD@NODE_ID@GDNode = null
    var tsUtil_pGD@NODE_ID@GDNode = null
    var basicColorUtil_pGD@NODE_ID@GDNode = null
    var virtualKeyboardEventHandler_pGD@NODE_ID@GDNode = null
    var smallBasicColorCacheFactory_pGD@NODE_ID@GDNode = null
    var gameTickTimeDelayHelper_pGD@NODE_ID@GDNode = null
    var gameGlobalsFactory_pGD@NODE_ID@GDNode = null
    var gdStrings_pGD@NODE_ID@GDNode = null
    var gdBehaviorUtil_pGD@NODE_ID@GDNode = null
    var abeClientInformation_pGD@NODE_ID@GDNode = null
    var gdUtil_pGD@NODE_ID@GDNode = null
    var gameGlobals_pGD@NODE_ID@GDNode = null
    var gdExtensionGDNodes_pGD@NODE_ID@GDNode = null
    var globalResources_pGD@NODE_ID@GDNode = null
    var gdGlobalsObjectsFactory_pGD@NODE_ID@GDNode = null
    var globals_pGD@NODE_ID@GDNode = null
    var gdObjectsFactory_pGD@NODE_ID@GDNode = null
    var imageResources_pGD@NODE_ID@GDNode = null
    var resources_pGD@NODE_ID@GDNode = null
    var scale_pGD@NODE_ID@GDNode = 0.0
    var ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode = "B: Action nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ type=ModVarScene parameters=</xsl:text><xsl:value-of select="$arg0"/><xsl:text>,-,1,"
    
    func jfields_GD@NODE_ID@GDNode():
        self.nullUtil_pGD@NODE_ID@GDNode = NullUtil.getInstance_0()
        self.arrayUtil_pGD@NODE_ID@GDNode = ArrayUtil.getInstance_0()
        self.stringUtil_pGD@NODE_ID@GDNode = StringUtil.getInstance_0()
        self.tsUtil_pGD@NODE_ID@GDNode = TsUtil.getInstance_0()
        self.basicColorUtil_pGD@NODE_ID@GDNode = BasicColorUtil.getInstance_0()
        self.virtualKeyboardEventHandler_pGD@NODE_ID@GDNode = VirtualKeyboardEventHandler.getInstance_0()
        self.smallBasicColorCacheFactory_pGD@NODE_ID@GDNode = SmallBasicColorCacheFactory.getInstance_0()
        self.gameTickTimeDelayHelper_pGD@NODE_ID@GDNode = GameTickTimeDelayHelperFactory.getInstance_0()
        self.gameGlobalsFactory_pGD@NODE_ID@GDNode = GameGlobalsFactory.getInstance_0()
        self.gdStrings_pGD@NODE_ID@GDNode = GDStrings.getInstance_0()
        self.gdBehaviorUtil_pGD@NODE_ID@GDNode = GDBehaviorUtil.getInstance_0()
        self.abeClientInformation_pGD@NODE_ID@GDNode = GDGameSoftwareInfo.jget_TEMP_HACK_CLIENT_INFORMATION()
        self.gdUtil_pGD@NODE_ID@GDNode = GDUtil.getInstance_0()
        self.gameGlobals_pGD@NODE_ID@GDNode = GDGameGlobals.getInstance_0()
        self.gdExtensionGDNodes_pGD@NODE_ID@GDNode = GDExtensionGDNodes.getInstance_0()
        self.globalResources_pGD@NODE_ID@GDNode = GDGlobalsGDResources.getInstance_0()
        self.gdGlobalsObjectsFactory_pGD@NODE_ID@GDNode = GDGlobalsGDObjectsFactory.getInstance_0()
        self.globals_pGD@NODE_ID@GDNode = GD0SpecialAnimationGlobals.getInstance_0()
        self.gdObjectsFactory_pGD@NODE_ID@GDNode = GD0GDObjectsFactory.getInstance_0()
        self.imageResources_pGD@NODE_ID@GDNode = GD0SpecialAnimationImageResources.getInstance_0()
        self.resources_pGD@NODE_ID@GDNode = GD0SpecialAnimationGDResources.getInstance_0()
        self.scale_pGD@NODE_ID@GDNode = GD0LayoutUtil.getInstance_0().scale
        return self
    
    func jinit_GD@NODE_ID@GDNode_0():
        super.jinit_GDNode_1(@NODE_ID@)
        self.jfields_GD@NODE_ID@GDNode()
        if JThrowable.any_pending and JThrowable.pending != null: return self
        return self
    
    func process_0():
        super.processStats_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        while true:
            self.globals_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text> = (((int(self.globals_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text> - 1) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000)
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            self.logUtil.put_4((J.jstrs(self.commonStrings.EXCEPTION_LABEL) + J.jstrs(self.ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode)), self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    
    func processMotion_2(motionGestureEvent, lastMotionGestureInput):
        super.processMotionStats_1(motionGestureEvent)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return process_0()
    
    func processGD_1(gameLayerArray):
        super.processGDStats_1(gameLayerArray)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        while true:
            var BulletGDGameLayer = gameLayerArray[9]
            var Bullet = BulletGDGameLayer.gdObject
            var BombGDGameLayer = gameLayerArray[41]
            var Bomb = BombGDGameLayer.gdObject
            self.globals_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text> = (((int(self.globals_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text> - 1) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000)
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            self.logUtil.put_4((J.jstrs(self.commonStrings.EXCEPTION_LABEL) + J.jstrs(self.ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode)), self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    
    func processGDGameLayer_3(gameLayer, x, y):
        var gdObject = gameLayer.gdObject
        processGDObject_3(gdObject, x, y)
        if JThrowable.any_pending and JThrowable.pending != null: return
    
    func processGDObject_3(gdObject, x, y):
        JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
        return
</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="actions40">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:variable name="arg0" select="translate(normalize-space(parameters[1]),'&quot;','')"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>class GD@NODE_ID@GDNode extends GDNode:
    const jinterfaces_GD@NODE_ID@GDNode = " "
    const jclassname_GD@NODE_ID@GDNode = "org.allbinary.game.canvas.node.action.GD@NODE_ID@GDNode"
    var jouter = null
    static func jnew(o):
        var r = GD@NODE_ID@GDNode.new()
        r.jouter = o
        return r
    var nullUtil_pGD@NODE_ID@GDNode = null
    var arrayUtil_pGD@NODE_ID@GDNode = null
    var stringUtil_pGD@NODE_ID@GDNode = null
    var tsUtil_pGD@NODE_ID@GDNode = null
    var basicColorUtil_pGD@NODE_ID@GDNode = null
    var virtualKeyboardEventHandler_pGD@NODE_ID@GDNode = null
    var smallBasicColorCacheFactory_pGD@NODE_ID@GDNode = null
    var gameTickTimeDelayHelper_pGD@NODE_ID@GDNode = null
    var gameGlobalsFactory_pGD@NODE_ID@GDNode = null
    var gdStrings_pGD@NODE_ID@GDNode = null
    var gdBehaviorUtil_pGD@NODE_ID@GDNode = null
    var abeClientInformation_pGD@NODE_ID@GDNode = null
    var gdUtil_pGD@NODE_ID@GDNode = null
    var gameGlobals_pGD@NODE_ID@GDNode = null
    var gdExtensionGDNodes_pGD@NODE_ID@GDNode = null
    var globalResources_pGD@NODE_ID@GDNode = null
    var gdGlobalsObjectsFactory_pGD@NODE_ID@GDNode = null
    var globals_pGD@NODE_ID@GDNode = null
    var gdObjectsFactory_pGD@NODE_ID@GDNode = null
    var imageResources_pGD@NODE_ID@GDNode = null
    var resources_pGD@NODE_ID@GDNode = null
    var scale_pGD@NODE_ID@GDNode = 0.0
    var ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode = "B: Action nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ type=Delete parameters=</xsl:text><xsl:value-of select="$arg0"/><xsl:text>,,"
    
    func jfields_GD@NODE_ID@GDNode():
        self.nullUtil_pGD@NODE_ID@GDNode = NullUtil.getInstance_0()
        self.arrayUtil_pGD@NODE_ID@GDNode = ArrayUtil.getInstance_0()
        self.stringUtil_pGD@NODE_ID@GDNode = StringUtil.getInstance_0()
        self.tsUtil_pGD@NODE_ID@GDNode = TsUtil.getInstance_0()
        self.basicColorUtil_pGD@NODE_ID@GDNode = BasicColorUtil.getInstance_0()
        self.virtualKeyboardEventHandler_pGD@NODE_ID@GDNode = VirtualKeyboardEventHandler.getInstance_0()
        self.smallBasicColorCacheFactory_pGD@NODE_ID@GDNode = SmallBasicColorCacheFactory.getInstance_0()
        self.gameTickTimeDelayHelper_pGD@NODE_ID@GDNode = GameTickTimeDelayHelperFactory.getInstance_0()
        self.gameGlobalsFactory_pGD@NODE_ID@GDNode = GameGlobalsFactory.getInstance_0()
        self.gdStrings_pGD@NODE_ID@GDNode = GDStrings.getInstance_0()
        self.gdBehaviorUtil_pGD@NODE_ID@GDNode = GDBehaviorUtil.getInstance_0()
        self.abeClientInformation_pGD@NODE_ID@GDNode = GDGameSoftwareInfo.jget_TEMP_HACK_CLIENT_INFORMATION()
        self.gdUtil_pGD@NODE_ID@GDNode = GDUtil.getInstance_0()
        self.gameGlobals_pGD@NODE_ID@GDNode = GDGameGlobals.getInstance_0()
        self.gdExtensionGDNodes_pGD@NODE_ID@GDNode = GDExtensionGDNodes.getInstance_0()
        self.globalResources_pGD@NODE_ID@GDNode = GDGlobalsGDResources.getInstance_0()
        self.gdGlobalsObjectsFactory_pGD@NODE_ID@GDNode = GDGlobalsGDObjectsFactory.getInstance_0()
        self.globals_pGD@NODE_ID@GDNode = GD0SpecialAnimationGlobals.getInstance_0()
        self.gdObjectsFactory_pGD@NODE_ID@GDNode = GD0GDObjectsFactory.getInstance_0()
        self.imageResources_pGD@NODE_ID@GDNode = GD0SpecialAnimationImageResources.getInstance_0()
        self.resources_pGD@NODE_ID@GDNode = GD0SpecialAnimationGDResources.getInstance_0()
        self.scale_pGD@NODE_ID@GDNode = GD0LayoutUtil.getInstance_0().scale
        return self
    
    func jinit_GD@NODE_ID@GDNode_0():
        super.jinit_GDNode_1(@NODE_ID@)
        self.jfields_GD@NODE_ID@GDNode()
        if JThrowable.any_pending and JThrowable.pending != null: return self
        return self
    
    func process_0():
        var gdGameLayerRemoveList = self.globals_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text>RemoveList
        var size = gdGameLayerRemoveList.size_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        var </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer = null
        if true:
            var index = 0
            while (index &lt; size):
                </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer = gdGameLayerRemoveList.get_1(index)
                if JThrowable.any_pending and JThrowable.pending != null: return false
                self.gameGlobals_pGD@NODE_ID@GDNode.tempGameLayerArray[19] = </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer
                processGD2_1(self.gameGlobals_pGD@NODE_ID@GDNode.tempGameLayerArray)
                if JThrowable.any_pending and JThrowable.pending != null: return false
                index = J.jint(index + 1)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        gdGameLayerRemoveList.clear_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    
    func processMotion_2(motionGestureEvent, lastMotionGestureInput):
        super.processMotionStats_1(motionGestureEvent)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return process_0()
    
    func processGD_1(gameLayerArray):
        super.processGDStats_1(gameLayerArray)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        while true:
            var BulletGDGameLayer = gameLayerArray[9]
            var Bullet = BulletGDGameLayer.gdObject
            var </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer = gameLayerArray[44]
            var </xsl:text><xsl:value-of select="$arg0"/><xsl:text> = </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer.gdObject
            </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer.setDestroyed_1(true)
            if JThrowable.any_pending and JThrowable.pending != null: break
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            self.logUtil.put_4((J.jstrs(self.commonStrings.EXCEPTION_LABEL) + J.jstrs(self.ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode)), self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    
    func processGD2_1(gameLayerArray):
        while true:
            var BulletGDGameLayer = gameLayerArray[9]
            var Bullet = BulletGDGameLayer.gdObject
            var </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer = gameLayerArray[44]
            var </xsl:text><xsl:value-of select="$arg0"/><xsl:text> = </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer.gdObject
            </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer.setDestroyed_1(true)
            if JThrowable.any_pending and JThrowable.pending != null: break
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            self.logUtil.put_4((J.jstrs(self.commonStrings.EXCEPTION_LABEL) + J.jstrs(self.ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode)), self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    
    func processGDGameLayer_3(gameLayer, x, y):
        var gdObject = gameLayer.gdObject
        processGDObject_3(gdObject, x, y)
        if JThrowable.any_pending and JThrowable.pending != null: return
    
    func processGDObject_3(gdObject, x, y):
        JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
        return
</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="actions41">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:variable name="arg0" select="translate(normalize-space(parameters[1]),'&quot;','')"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>class GD@NODE_ID@GDNode extends GDNode:
    const jinterfaces_GD@NODE_ID@GDNode = " "
    const jclassname_GD@NODE_ID@GDNode = "org.allbinary.game.canvas.node.action.GD@NODE_ID@GDNode"
    var jouter = null
    static func jnew(o):
        var r = GD@NODE_ID@GDNode.new()
        r.jouter = o
        return r
    var nullUtil_pGD@NODE_ID@GDNode = null
    var arrayUtil_pGD@NODE_ID@GDNode = null
    var stringUtil_pGD@NODE_ID@GDNode = null
    var tsUtil_pGD@NODE_ID@GDNode = null
    var basicColorUtil_pGD@NODE_ID@GDNode = null
    var virtualKeyboardEventHandler_pGD@NODE_ID@GDNode = null
    var smallBasicColorCacheFactory_pGD@NODE_ID@GDNode = null
    var gameTickTimeDelayHelper_pGD@NODE_ID@GDNode = null
    var gameGlobalsFactory_pGD@NODE_ID@GDNode = null
    var gdStrings_pGD@NODE_ID@GDNode = null
    var gdBehaviorUtil_pGD@NODE_ID@GDNode = null
    var abeClientInformation_pGD@NODE_ID@GDNode = null
    var gdUtil_pGD@NODE_ID@GDNode = null
    var gameGlobals_pGD@NODE_ID@GDNode = null
    var gdExtensionGDNodes_pGD@NODE_ID@GDNode = null
    var globalResources_pGD@NODE_ID@GDNode = null
    var gdGlobalsObjectsFactory_pGD@NODE_ID@GDNode = null
    var globals_pGD@NODE_ID@GDNode = null
    var gdObjectsFactory_pGD@NODE_ID@GDNode = null
    var imageResources_pGD@NODE_ID@GDNode = null
    var resources_pGD@NODE_ID@GDNode = null
    var scale_pGD@NODE_ID@GDNode = 0.0
    var ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode = "B: Action nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ type=ModVarScene parameters=</xsl:text><xsl:value-of select="$arg0"/><xsl:text>,-,1,"
    
    func jfields_GD@NODE_ID@GDNode():
        self.nullUtil_pGD@NODE_ID@GDNode = NullUtil.getInstance_0()
        self.arrayUtil_pGD@NODE_ID@GDNode = ArrayUtil.getInstance_0()
        self.stringUtil_pGD@NODE_ID@GDNode = StringUtil.getInstance_0()
        self.tsUtil_pGD@NODE_ID@GDNode = TsUtil.getInstance_0()
        self.basicColorUtil_pGD@NODE_ID@GDNode = BasicColorUtil.getInstance_0()
        self.virtualKeyboardEventHandler_pGD@NODE_ID@GDNode = VirtualKeyboardEventHandler.getInstance_0()
        self.smallBasicColorCacheFactory_pGD@NODE_ID@GDNode = SmallBasicColorCacheFactory.getInstance_0()
        self.gameTickTimeDelayHelper_pGD@NODE_ID@GDNode = GameTickTimeDelayHelperFactory.getInstance_0()
        self.gameGlobalsFactory_pGD@NODE_ID@GDNode = GameGlobalsFactory.getInstance_0()
        self.gdStrings_pGD@NODE_ID@GDNode = GDStrings.getInstance_0()
        self.gdBehaviorUtil_pGD@NODE_ID@GDNode = GDBehaviorUtil.getInstance_0()
        self.abeClientInformation_pGD@NODE_ID@GDNode = GDGameSoftwareInfo.jget_TEMP_HACK_CLIENT_INFORMATION()
        self.gdUtil_pGD@NODE_ID@GDNode = GDUtil.getInstance_0()
        self.gameGlobals_pGD@NODE_ID@GDNode = GDGameGlobals.getInstance_0()
        self.gdExtensionGDNodes_pGD@NODE_ID@GDNode = GDExtensionGDNodes.getInstance_0()
        self.globalResources_pGD@NODE_ID@GDNode = GDGlobalsGDResources.getInstance_0()
        self.gdGlobalsObjectsFactory_pGD@NODE_ID@GDNode = GDGlobalsGDObjectsFactory.getInstance_0()
        self.globals_pGD@NODE_ID@GDNode = GD0SpecialAnimationGlobals.getInstance_0()
        self.gdObjectsFactory_pGD@NODE_ID@GDNode = GD0GDObjectsFactory.getInstance_0()
        self.imageResources_pGD@NODE_ID@GDNode = GD0SpecialAnimationImageResources.getInstance_0()
        self.resources_pGD@NODE_ID@GDNode = GD0SpecialAnimationGDResources.getInstance_0()
        self.scale_pGD@NODE_ID@GDNode = GD0LayoutUtil.getInstance_0().scale
        return self
    
    func jinit_GD@NODE_ID@GDNode_0():
        super.jinit_GDNode_1(@NODE_ID@)
        self.jfields_GD@NODE_ID@GDNode()
        if JThrowable.any_pending and JThrowable.pending != null: return self
        return self
    
    func process_0():
        super.processStats_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        while true:
            self.globals_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text> = (((int(self.globals_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text> - 1) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000)
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            self.logUtil.put_4((J.jstrs(self.commonStrings.EXCEPTION_LABEL) + J.jstrs(self.ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode)), self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    
    func processMotion_2(motionGestureEvent, lastMotionGestureInput):
        super.processMotionStats_1(motionGestureEvent)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return process_0()
    
    func processGD_1(gameLayerArray):
        super.processGDStats_1(gameLayerArray)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        while true:
            var BombGDGameLayer = gameLayerArray[16]
            var Bomb = BombGDGameLayer.gdObject
            self.globals_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text> = (((int(self.globals_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text> - 1) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000)
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            self.logUtil.put_4((J.jstrs(self.commonStrings.EXCEPTION_LABEL) + J.jstrs(self.ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode)), self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    
    func processGDGameLayer_3(gameLayer, x, y):
        var gdObject = gameLayer.gdObject
        processGDObject_3(gdObject, x, y)
        if JThrowable.any_pending and JThrowable.pending != null: return
    
    func processGDObject_3(gdObject, x, y):
        JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
        return
</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="actions42">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:variable name="arg0" select="translate(normalize-space(parameters[1]),'&quot;','')"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>class GD@NODE_ID@GDNode extends GDNode:
    const jinterfaces_GD@NODE_ID@GDNode = " "
    const jclassname_GD@NODE_ID@GDNode = "org.allbinary.game.canvas.node.action.GD@NODE_ID@GDNode"
    var jouter = null
    static func jnew(o):
        var r = GD@NODE_ID@GDNode.new()
        r.jouter = o
        return r
    var nullUtil_pGD@NODE_ID@GDNode = null
    var arrayUtil_pGD@NODE_ID@GDNode = null
    var stringUtil_pGD@NODE_ID@GDNode = null
    var tsUtil_pGD@NODE_ID@GDNode = null
    var basicColorUtil_pGD@NODE_ID@GDNode = null
    var virtualKeyboardEventHandler_pGD@NODE_ID@GDNode = null
    var smallBasicColorCacheFactory_pGD@NODE_ID@GDNode = null
    var gameTickTimeDelayHelper_pGD@NODE_ID@GDNode = null
    var gameGlobalsFactory_pGD@NODE_ID@GDNode = null
    var gdStrings_pGD@NODE_ID@GDNode = null
    var gdBehaviorUtil_pGD@NODE_ID@GDNode = null
    var abeClientInformation_pGD@NODE_ID@GDNode = null
    var gdUtil_pGD@NODE_ID@GDNode = null
    var gameGlobals_pGD@NODE_ID@GDNode = null
    var gdExtensionGDNodes_pGD@NODE_ID@GDNode = null
    var globalResources_pGD@NODE_ID@GDNode = null
    var gdGlobalsObjectsFactory_pGD@NODE_ID@GDNode = null
    var globals_pGD@NODE_ID@GDNode = null
    var gdObjectsFactory_pGD@NODE_ID@GDNode = null
    var imageResources_pGD@NODE_ID@GDNode = null
    var resources_pGD@NODE_ID@GDNode = null
    var scale_pGD@NODE_ID@GDNode = 0.0
    var ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode = "B: Action nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ type=Delete parameters=</xsl:text><xsl:value-of select="$arg0"/><xsl:text>,,"
    
    func jfields_GD@NODE_ID@GDNode():
        self.nullUtil_pGD@NODE_ID@GDNode = NullUtil.getInstance_0()
        self.arrayUtil_pGD@NODE_ID@GDNode = ArrayUtil.getInstance_0()
        self.stringUtil_pGD@NODE_ID@GDNode = StringUtil.getInstance_0()
        self.tsUtil_pGD@NODE_ID@GDNode = TsUtil.getInstance_0()
        self.basicColorUtil_pGD@NODE_ID@GDNode = BasicColorUtil.getInstance_0()
        self.virtualKeyboardEventHandler_pGD@NODE_ID@GDNode = VirtualKeyboardEventHandler.getInstance_0()
        self.smallBasicColorCacheFactory_pGD@NODE_ID@GDNode = SmallBasicColorCacheFactory.getInstance_0()
        self.gameTickTimeDelayHelper_pGD@NODE_ID@GDNode = GameTickTimeDelayHelperFactory.getInstance_0()
        self.gameGlobalsFactory_pGD@NODE_ID@GDNode = GameGlobalsFactory.getInstance_0()
        self.gdStrings_pGD@NODE_ID@GDNode = GDStrings.getInstance_0()
        self.gdBehaviorUtil_pGD@NODE_ID@GDNode = GDBehaviorUtil.getInstance_0()
        self.abeClientInformation_pGD@NODE_ID@GDNode = GDGameSoftwareInfo.jget_TEMP_HACK_CLIENT_INFORMATION()
        self.gdUtil_pGD@NODE_ID@GDNode = GDUtil.getInstance_0()
        self.gameGlobals_pGD@NODE_ID@GDNode = GDGameGlobals.getInstance_0()
        self.gdExtensionGDNodes_pGD@NODE_ID@GDNode = GDExtensionGDNodes.getInstance_0()
        self.globalResources_pGD@NODE_ID@GDNode = GDGlobalsGDResources.getInstance_0()
        self.gdGlobalsObjectsFactory_pGD@NODE_ID@GDNode = GDGlobalsGDObjectsFactory.getInstance_0()
        self.globals_pGD@NODE_ID@GDNode = GD0SpecialAnimationGlobals.getInstance_0()
        self.gdObjectsFactory_pGD@NODE_ID@GDNode = GD0GDObjectsFactory.getInstance_0()
        self.imageResources_pGD@NODE_ID@GDNode = GD0SpecialAnimationImageResources.getInstance_0()
        self.resources_pGD@NODE_ID@GDNode = GD0SpecialAnimationGDResources.getInstance_0()
        self.scale_pGD@NODE_ID@GDNode = GD0LayoutUtil.getInstance_0().scale
        return self
    
    func jinit_GD@NODE_ID@GDNode_0():
        super.jinit_GDNode_1(@NODE_ID@)
        self.jfields_GD@NODE_ID@GDNode()
        if JThrowable.any_pending and JThrowable.pending != null: return self
        return self
    
    func process_0():
        var gdGameLayerRemoveList = self.globals_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text>RemoveList
        var size = gdGameLayerRemoveList.size_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        var </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer = null
        if true:
            var index = 0
            while (index &lt; size):
                </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer = gdGameLayerRemoveList.get_1(index)
                if JThrowable.any_pending and JThrowable.pending != null: return false
                self.gameGlobals_pGD@NODE_ID@GDNode.tempGameLayerArray[19] = </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer
                processGD2_1(self.gameGlobals_pGD@NODE_ID@GDNode.tempGameLayerArray)
                if JThrowable.any_pending and JThrowable.pending != null: return false
                index = J.jint(index + 1)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        gdGameLayerRemoveList.clear_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    
    func processMotion_2(motionGestureEvent, lastMotionGestureInput):
        super.processMotionStats_1(motionGestureEvent)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return process_0()
    
    func processGD_1(gameLayerArray):
        super.processGDStats_1(gameLayerArray)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        while true:
            var BombGDGameLayer = gameLayerArray[16]
            var Bomb = BombGDGameLayer.gdObject
            var </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer = gameLayerArray[44]
            var </xsl:text><xsl:value-of select="$arg0"/><xsl:text> = </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer.gdObject
            </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer.setDestroyed_1(true)
            if JThrowable.any_pending and JThrowable.pending != null: break
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            self.logUtil.put_4((J.jstrs(self.commonStrings.EXCEPTION_LABEL) + J.jstrs(self.ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode)), self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    
    func processGD2_1(gameLayerArray):
        while true:
            var BombGDGameLayer = gameLayerArray[16]
            var Bomb = BombGDGameLayer.gdObject
            var </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer = gameLayerArray[44]
            var </xsl:text><xsl:value-of select="$arg0"/><xsl:text> = </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer.gdObject
            </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer.setDestroyed_1(true)
            if JThrowable.any_pending and JThrowable.pending != null: break
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            self.logUtil.put_4((J.jstrs(self.commonStrings.EXCEPTION_LABEL) + J.jstrs(self.ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode)), self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    
    func processGDGameLayer_3(gameLayer, x, y):
        var gdObject = gameLayer.gdObject
        processGDObject_3(gdObject, x, y)
        if JThrowable.any_pending and JThrowable.pending != null: return
    
    func processGDObject_3(gdObject, x, y):
        JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
        return
</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="actions43">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>class GD@NODE_ID@GDNode extends GDNode:
    const jinterfaces_GD@NODE_ID@GDNode = " "
    const jclassname_GD@NODE_ID@GDNode = "org.allbinary.game.canvas.node.action.GD@NODE_ID@GDNode"
    var jouter = null
    static func jnew(o):
        var r = GD@NODE_ID@GDNode.new()
        r.jouter = o
        return r
    var nullUtil_pGD@NODE_ID@GDNode = null
    var arrayUtil_pGD@NODE_ID@GDNode = null
    var stringUtil_pGD@NODE_ID@GDNode = null
    var tsUtil_pGD@NODE_ID@GDNode = null
    var basicColorUtil_pGD@NODE_ID@GDNode = null
    var virtualKeyboardEventHandler_pGD@NODE_ID@GDNode = null
    var smallBasicColorCacheFactory_pGD@NODE_ID@GDNode = null
    var gameTickTimeDelayHelper_pGD@NODE_ID@GDNode = null
    var gameGlobalsFactory_pGD@NODE_ID@GDNode = null
    var gdStrings_pGD@NODE_ID@GDNode = null
    var gdBehaviorUtil_pGD@NODE_ID@GDNode = null
    var abeClientInformation_pGD@NODE_ID@GDNode = null
    var gdUtil_pGD@NODE_ID@GDNode = null
    var gameGlobals_pGD@NODE_ID@GDNode = null
    var gdExtensionGDNodes_pGD@NODE_ID@GDNode = null
    var globalResources_pGD@NODE_ID@GDNode = null
    var gdGlobalsObjectsFactory_pGD@NODE_ID@GDNode = null
    var globals_pGD@NODE_ID@GDNode = null
    var gdObjectsFactory_pGD@NODE_ID@GDNode = null
    var imageResources_pGD@NODE_ID@GDNode = null
    var resources_pGD@NODE_ID@GDNode = null
    var scale_pGD@NODE_ID@GDNode = 0.0
    var ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode = "B: Action nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ type=PlaySoundOnChannel parameters=,retro_explosion_short_10.ogg,2,30,100,,"
    
    func jfields_GD@NODE_ID@GDNode():
        self.nullUtil_pGD@NODE_ID@GDNode = NullUtil.getInstance_0()
        self.arrayUtil_pGD@NODE_ID@GDNode = ArrayUtil.getInstance_0()
        self.stringUtil_pGD@NODE_ID@GDNode = StringUtil.getInstance_0()
        self.tsUtil_pGD@NODE_ID@GDNode = TsUtil.getInstance_0()
        self.basicColorUtil_pGD@NODE_ID@GDNode = BasicColorUtil.getInstance_0()
        self.virtualKeyboardEventHandler_pGD@NODE_ID@GDNode = VirtualKeyboardEventHandler.getInstance_0()
        self.smallBasicColorCacheFactory_pGD@NODE_ID@GDNode = SmallBasicColorCacheFactory.getInstance_0()
        self.gameTickTimeDelayHelper_pGD@NODE_ID@GDNode = GameTickTimeDelayHelperFactory.getInstance_0()
        self.gameGlobalsFactory_pGD@NODE_ID@GDNode = GameGlobalsFactory.getInstance_0()
        self.gdStrings_pGD@NODE_ID@GDNode = GDStrings.getInstance_0()
        self.gdBehaviorUtil_pGD@NODE_ID@GDNode = GDBehaviorUtil.getInstance_0()
        self.abeClientInformation_pGD@NODE_ID@GDNode = GDGameSoftwareInfo.jget_TEMP_HACK_CLIENT_INFORMATION()
        self.gdUtil_pGD@NODE_ID@GDNode = GDUtil.getInstance_0()
        self.gameGlobals_pGD@NODE_ID@GDNode = GDGameGlobals.getInstance_0()
        self.gdExtensionGDNodes_pGD@NODE_ID@GDNode = GDExtensionGDNodes.getInstance_0()
        self.globalResources_pGD@NODE_ID@GDNode = GDGlobalsGDResources.getInstance_0()
        self.gdGlobalsObjectsFactory_pGD@NODE_ID@GDNode = GDGlobalsGDObjectsFactory.getInstance_0()
        self.globals_pGD@NODE_ID@GDNode = GD0SpecialAnimationGlobals.getInstance_0()
        self.gdObjectsFactory_pGD@NODE_ID@GDNode = GD0GDObjectsFactory.getInstance_0()
        self.imageResources_pGD@NODE_ID@GDNode = GD0SpecialAnimationImageResources.getInstance_0()
        self.resources_pGD@NODE_ID@GDNode = GD0SpecialAnimationGDResources.getInstance_0()
        self.scale_pGD@NODE_ID@GDNode = GD0LayoutUtil.getInstance_0().scale
        return self
    
    func jinit_GD@NODE_ID@GDNode_0():
        super.jinit_GDNode_1(@NODE_ID@)
        self.jfields_GD@NODE_ID@GDNode()
        if JThrowable.any_pending and JThrowable.pending != null: return self
        return self
    
    func process_0():
        super.processStats_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        while true:
            var sound = GDRetroExplosionShort10Sound.getInstance_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            var player = sound.getPlayerP_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            var leftVolume = 100
            var rightVolume = 100
            var volume = 100
            leftVolume = volume
            rightVolume = volume
            player.setVolume_2(leftVolume, rightVolume)
            if JThrowable.any_pending and JThrowable.pending != null: break
            if (not self.gameGlobals_pGD@NODE_ID@GDNode.channelSoundArray[2].contains_1(sound)):
                self.gameGlobals_pGD@NODE_ID@GDNode.channelSoundArray[2].add_1(sound)
                if JThrowable.any_pending and JThrowable.pending != null: break
            if JThrowable.any_pending and JThrowable.pending != null: break
            player.start_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            self.logUtil.put_4(self.ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode, self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    
    func processIndex_1(index):
        return process_0()
    
    func processMotion_2(motionGestureEvent, lastMotionGestureInput):
        super.processMotionStats_1(motionGestureEvent)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return process_0()
    
    func processGD_1(gameLayerArray):
        super.processGDStats_1(gameLayerArray)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        while true:
            var jreturnN304888 = process_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            return jreturnN304888
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            self.logUtil.put_4((J.jstrs(self.commonStrings.EXCEPTION_LABEL) + J.jstrs(self.ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode)), self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    
    func processGDGameLayer_3(gameLayer, x, y):
        var gdObject = gameLayer.gdObject
        processGDObject_3(gdObject, x, y)
        if JThrowable.any_pending and JThrowable.pending != null: return
    
    func processGDObject_3(gdObject, x, y):
        JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
        return
</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="actions44">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:variable name="arg0" select="translate(normalize-space(parameters[1]),'&quot;','')"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>class GD@NODE_ID@GDNode extends GDNode:
    const jinterfaces_GD@NODE_ID@GDNode = " "
    const jclassname_GD@NODE_ID@GDNode = "org.allbinary.game.canvas.node.action.GD@NODE_ID@GDNode"
    var jouter = null
    static func jnew(o):
        var r = GD@NODE_ID@GDNode.new()
        r.jouter = o
        return r
    var nullUtil_pGD@NODE_ID@GDNode = null
    var arrayUtil_pGD@NODE_ID@GDNode = null
    var stringUtil_pGD@NODE_ID@GDNode = null
    var tsUtil_pGD@NODE_ID@GDNode = null
    var basicColorUtil_pGD@NODE_ID@GDNode = null
    var virtualKeyboardEventHandler_pGD@NODE_ID@GDNode = null
    var smallBasicColorCacheFactory_pGD@NODE_ID@GDNode = null
    var gameTickTimeDelayHelper_pGD@NODE_ID@GDNode = null
    var gameGlobalsFactory_pGD@NODE_ID@GDNode = null
    var gdStrings_pGD@NODE_ID@GDNode = null
    var gdBehaviorUtil_pGD@NODE_ID@GDNode = null
    var abeClientInformation_pGD@NODE_ID@GDNode = null
    var gdUtil_pGD@NODE_ID@GDNode = null
    var gameGlobals_pGD@NODE_ID@GDNode = null
    var gdExtensionGDNodes_pGD@NODE_ID@GDNode = null
    var globalResources_pGD@NODE_ID@GDNode = null
    var gdGlobalsObjectsFactory_pGD@NODE_ID@GDNode = null
    var globals_pGD@NODE_ID@GDNode = null
    var gdObjectsFactory_pGD@NODE_ID@GDNode = null
    var imageResources_pGD@NODE_ID@GDNode = null
    var resources_pGD@NODE_ID@GDNode = null
    var scale_pGD@NODE_ID@GDNode = 0.0
    var ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode = "B: Action nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ type=MettreX parameters=</xsl:text><xsl:value-of select="$arg0"/><xsl:text>,+,90 * this.gdUtil.TimeDelta() * this.gdUtil.GlobalVariable(this.gameGlobals.defaultDenominator) / this.gdUtil.GlobalVariable(this.gameGlobals.difficultyNominator),"
    
    func jfields_GD@NODE_ID@GDNode():
        self.nullUtil_pGD@NODE_ID@GDNode = NullUtil.getInstance_0()
        self.arrayUtil_pGD@NODE_ID@GDNode = ArrayUtil.getInstance_0()
        self.stringUtil_pGD@NODE_ID@GDNode = StringUtil.getInstance_0()
        self.tsUtil_pGD@NODE_ID@GDNode = TsUtil.getInstance_0()
        self.basicColorUtil_pGD@NODE_ID@GDNode = BasicColorUtil.getInstance_0()
        self.virtualKeyboardEventHandler_pGD@NODE_ID@GDNode = VirtualKeyboardEventHandler.getInstance_0()
        self.smallBasicColorCacheFactory_pGD@NODE_ID@GDNode = SmallBasicColorCacheFactory.getInstance_0()
        self.gameTickTimeDelayHelper_pGD@NODE_ID@GDNode = GameTickTimeDelayHelperFactory.getInstance_0()
        self.gameGlobalsFactory_pGD@NODE_ID@GDNode = GameGlobalsFactory.getInstance_0()
        self.gdStrings_pGD@NODE_ID@GDNode = GDStrings.getInstance_0()
        self.gdBehaviorUtil_pGD@NODE_ID@GDNode = GDBehaviorUtil.getInstance_0()
        self.abeClientInformation_pGD@NODE_ID@GDNode = GDGameSoftwareInfo.jget_TEMP_HACK_CLIENT_INFORMATION()
        self.gdUtil_pGD@NODE_ID@GDNode = GDUtil.getInstance_0()
        self.gameGlobals_pGD@NODE_ID@GDNode = GDGameGlobals.getInstance_0()
        self.gdExtensionGDNodes_pGD@NODE_ID@GDNode = GDExtensionGDNodes.getInstance_0()
        self.globalResources_pGD@NODE_ID@GDNode = GDGlobalsGDResources.getInstance_0()
        self.gdGlobalsObjectsFactory_pGD@NODE_ID@GDNode = GDGlobalsGDObjectsFactory.getInstance_0()
        self.globals_pGD@NODE_ID@GDNode = GD0SpecialAnimationGlobals.getInstance_0()
        self.gdObjectsFactory_pGD@NODE_ID@GDNode = GD0GDObjectsFactory.getInstance_0()
        self.imageResources_pGD@NODE_ID@GDNode = GD0SpecialAnimationImageResources.getInstance_0()
        self.resources_pGD@NODE_ID@GDNode = GD0SpecialAnimationGDResources.getInstance_0()
        self.scale_pGD@NODE_ID@GDNode = GD0LayoutUtil.getInstance_0().scale
        return self
    
    func jinit_GD@NODE_ID@GDNode_0():
        super.jinit_GDNode_1(@NODE_ID@)
        self.jfields_GD@NODE_ID@GDNode()
        if JThrowable.any_pending and JThrowable.pending != null: return self
        return self
    
    func process_0():
        var result = true
        while true:
            var gameLayerArray = self.gameGlobals_pGD@NODE_ID@GDNode.tempGameLayerArray
            var </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayerList = self.globals_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayerList
            var size2 = </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayerList.size_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            var </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer = null
            var </xsl:text><xsl:value-of select="$arg0"/><xsl:text> = null
            if true:
                var index2 = 0
                while (index2 &lt; size2):
                    </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer = </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayerList.get_1(index2)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    </xsl:text><xsl:value-of select="$arg0"/><xsl:text> = </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer.gdObject
                    </xsl:text><xsl:value-of select="$arg0"/><xsl:text>.setX_1_double((</xsl:text><xsl:value-of select="$arg0"/><xsl:text>.xP + (((90.0 * self.gdUtil_pGD@NODE_ID@GDNode.TimeDelta_0()) * self.gdUtil_pGD@NODE_ID@GDNode.GlobalVariable_1_int(self.gameGlobals_pGD@NODE_ID@GDNode.defaultDenominator)) / self.gdUtil_pGD@NODE_ID@GDNode.GlobalVariable_1_int(self.gameGlobals_pGD@NODE_ID@GDNode.difficultyNominator))))
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer.updatePosition_0()
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    index2 = J.jint(index2 + 1)
            if JThrowable.any_pending and JThrowable.pending != null: break
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            self.logUtil.put_4((J.jstrs(self.commonStrings.EXCEPTION_LABEL) + J.jstrs(self.ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode)), self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return result
    
    func processMotion_2(motionGestureEvent, lastMotionGestureInput):
        super.processMotionStats_1(motionGestureEvent)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return process_0()
    
    func processGD_1(gameLayerArray):
        while true:
            var </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer = gameLayerArray[15]
            var </xsl:text><xsl:value-of select="$arg0"/><xsl:text> = </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer.gdObject
            </xsl:text><xsl:value-of select="$arg0"/><xsl:text>.setX_1_double((</xsl:text><xsl:value-of select="$arg0"/><xsl:text>.xP + (((90.0 * self.gdUtil_pGD@NODE_ID@GDNode.TimeDelta_0()) * self.gdUtil_pGD@NODE_ID@GDNode.GlobalVariable_1_int(self.gameGlobals_pGD@NODE_ID@GDNode.defaultDenominator)) / self.gdUtil_pGD@NODE_ID@GDNode.GlobalVariable_1_int(self.gameGlobals_pGD@NODE_ID@GDNode.difficultyNominator))))
            if JThrowable.any_pending and JThrowable.pending != null: break
            </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer.updatePosition_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            self.logUtil.put_4((J.jstrs(self.commonStrings.EXCEPTION_LABEL) + J.jstrs(self.ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode)), self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    
    func processGDGameLayer_3(gameLayer, x, y):
        var gdObject = gameLayer.gdObject
        processGDObject_3(gdObject, x, y)
        if JThrowable.any_pending and JThrowable.pending != null: return
    
    func processGDObject_3(gdObject, x, y):
        gdObject.setX_1_int(x)
        if JThrowable.any_pending and JThrowable.pending != null: return
</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="actions45">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:variable name="arg0" select="translate(normalize-space(parameters[1]),'&quot;','')"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>class GD@NODE_ID@GDNode extends GDNode:
    const jinterfaces_GD@NODE_ID@GDNode = " "
    const jclassname_GD@NODE_ID@GDNode = "org.allbinary.game.canvas.node.action.GD@NODE_ID@GDNode"
    var jouter = null
    static func jnew(o):
        var r = GD@NODE_ID@GDNode.new()
        r.jouter = o
        return r
    var nullUtil_pGD@NODE_ID@GDNode = null
    var arrayUtil_pGD@NODE_ID@GDNode = null
    var stringUtil_pGD@NODE_ID@GDNode = null
    var tsUtil_pGD@NODE_ID@GDNode = null
    var basicColorUtil_pGD@NODE_ID@GDNode = null
    var virtualKeyboardEventHandler_pGD@NODE_ID@GDNode = null
    var smallBasicColorCacheFactory_pGD@NODE_ID@GDNode = null
    var gameTickTimeDelayHelper_pGD@NODE_ID@GDNode = null
    var gameGlobalsFactory_pGD@NODE_ID@GDNode = null
    var gdStrings_pGD@NODE_ID@GDNode = null
    var gdBehaviorUtil_pGD@NODE_ID@GDNode = null
    var abeClientInformation_pGD@NODE_ID@GDNode = null
    var gdUtil_pGD@NODE_ID@GDNode = null
    var gameGlobals_pGD@NODE_ID@GDNode = null
    var gdExtensionGDNodes_pGD@NODE_ID@GDNode = null
    var globalResources_pGD@NODE_ID@GDNode = null
    var gdGlobalsObjectsFactory_pGD@NODE_ID@GDNode = null
    var globals_pGD@NODE_ID@GDNode = null
    var gdObjectsFactory_pGD@NODE_ID@GDNode = null
    var imageResources_pGD@NODE_ID@GDNode = null
    var resources_pGD@NODE_ID@GDNode = null
    var scale_pGD@NODE_ID@GDNode = 0.0
    var ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode = "B: Action nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ type=Delete parameters=</xsl:text><xsl:value-of select="$arg0"/><xsl:text>,,"
    
    func jfields_GD@NODE_ID@GDNode():
        self.nullUtil_pGD@NODE_ID@GDNode = NullUtil.getInstance_0()
        self.arrayUtil_pGD@NODE_ID@GDNode = ArrayUtil.getInstance_0()
        self.stringUtil_pGD@NODE_ID@GDNode = StringUtil.getInstance_0()
        self.tsUtil_pGD@NODE_ID@GDNode = TsUtil.getInstance_0()
        self.basicColorUtil_pGD@NODE_ID@GDNode = BasicColorUtil.getInstance_0()
        self.virtualKeyboardEventHandler_pGD@NODE_ID@GDNode = VirtualKeyboardEventHandler.getInstance_0()
        self.smallBasicColorCacheFactory_pGD@NODE_ID@GDNode = SmallBasicColorCacheFactory.getInstance_0()
        self.gameTickTimeDelayHelper_pGD@NODE_ID@GDNode = GameTickTimeDelayHelperFactory.getInstance_0()
        self.gameGlobalsFactory_pGD@NODE_ID@GDNode = GameGlobalsFactory.getInstance_0()
        self.gdStrings_pGD@NODE_ID@GDNode = GDStrings.getInstance_0()
        self.gdBehaviorUtil_pGD@NODE_ID@GDNode = GDBehaviorUtil.getInstance_0()
        self.abeClientInformation_pGD@NODE_ID@GDNode = GDGameSoftwareInfo.jget_TEMP_HACK_CLIENT_INFORMATION()
        self.gdUtil_pGD@NODE_ID@GDNode = GDUtil.getInstance_0()
        self.gameGlobals_pGD@NODE_ID@GDNode = GDGameGlobals.getInstance_0()
        self.gdExtensionGDNodes_pGD@NODE_ID@GDNode = GDExtensionGDNodes.getInstance_0()
        self.globalResources_pGD@NODE_ID@GDNode = GDGlobalsGDResources.getInstance_0()
        self.gdGlobalsObjectsFactory_pGD@NODE_ID@GDNode = GDGlobalsGDObjectsFactory.getInstance_0()
        self.globals_pGD@NODE_ID@GDNode = GD0SpecialAnimationGlobals.getInstance_0()
        self.gdObjectsFactory_pGD@NODE_ID@GDNode = GD0GDObjectsFactory.getInstance_0()
        self.imageResources_pGD@NODE_ID@GDNode = GD0SpecialAnimationImageResources.getInstance_0()
        self.resources_pGD@NODE_ID@GDNode = GD0SpecialAnimationGDResources.getInstance_0()
        self.scale_pGD@NODE_ID@GDNode = GD0LayoutUtil.getInstance_0().scale
        return self
    
    func jinit_GD@NODE_ID@GDNode_0():
        super.jinit_GDNode_1(@NODE_ID@)
        self.jfields_GD@NODE_ID@GDNode()
        if JThrowable.any_pending and JThrowable.pending != null: return self
        return self
    
    func process_0():
        var gdGameLayerRemoveList = self.globals_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text>RemoveList
        var size = gdGameLayerRemoveList.size_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        var </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer = null
        if true:
            var index = 0
            while (index &lt; size):
                </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer = gdGameLayerRemoveList.get_1(index)
                if JThrowable.any_pending and JThrowable.pending != null: return false
                self.gameGlobals_pGD@NODE_ID@GDNode.tempGameLayerArray[9] = </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer
                processGD2_1(self.gameGlobals_pGD@NODE_ID@GDNode.tempGameLayerArray)
                if JThrowable.any_pending and JThrowable.pending != null: return false
                index = J.jint(index + 1)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        gdGameLayerRemoveList.clear_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    
    func processMotion_2(motionGestureEvent, lastMotionGestureInput):
        super.processMotionStats_1(motionGestureEvent)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return process_0()
    
    func processGD_1(gameLayerArray):
        super.processGDStats_1(gameLayerArray)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        while true:
            var UFOGDGameLayer = gameLayerArray[15]
            var UFO = UFOGDGameLayer.gdObject
            var </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer = gameLayerArray[34]
            var </xsl:text><xsl:value-of select="$arg0"/><xsl:text> = </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer.gdObject
            </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer.setDestroyed_1(true)
            if JThrowable.any_pending and JThrowable.pending != null: break
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            self.logUtil.put_4((J.jstrs(self.commonStrings.EXCEPTION_LABEL) + J.jstrs(self.ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode)), self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    
    func processGD2_1(gameLayerArray):
        while true:
            var UFOGDGameLayer = gameLayerArray[15]
            var UFO = UFOGDGameLayer.gdObject
            var </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer = gameLayerArray[34]
            var </xsl:text><xsl:value-of select="$arg0"/><xsl:text> = </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer.gdObject
            </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer.setDestroyed_1(true)
            if JThrowable.any_pending and JThrowable.pending != null: break
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            self.logUtil.put_4((J.jstrs(self.commonStrings.EXCEPTION_LABEL) + J.jstrs(self.ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode)), self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    
    func processGDGameLayer_3(gameLayer, x, y):
        var gdObject = gameLayer.gdObject
        processGDObject_3(gdObject, x, y)
        if JThrowable.any_pending and JThrowable.pending != null: return
    
    func processGDObject_3(gdObject, x, y):
        JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
        return
</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="actions46">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:variable name="arg0" select="translate(normalize-space(parameters[1]),'&quot;','')"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>class GD@NODE_ID@GDNode extends GDNode:
    const jinterfaces_GD@NODE_ID@GDNode = " "
    const jclassname_GD@NODE_ID@GDNode = "org.allbinary.game.canvas.node.action.GD@NODE_ID@GDNode"
    var jouter = null
    static func jnew(o):
        var r = GD@NODE_ID@GDNode.new()
        r.jouter = o
        return r
    var nullUtil_pGD@NODE_ID@GDNode = null
    var arrayUtil_pGD@NODE_ID@GDNode = null
    var stringUtil_pGD@NODE_ID@GDNode = null
    var tsUtil_pGD@NODE_ID@GDNode = null
    var basicColorUtil_pGD@NODE_ID@GDNode = null
    var virtualKeyboardEventHandler_pGD@NODE_ID@GDNode = null
    var smallBasicColorCacheFactory_pGD@NODE_ID@GDNode = null
    var gameTickTimeDelayHelper_pGD@NODE_ID@GDNode = null
    var gameGlobalsFactory_pGD@NODE_ID@GDNode = null
    var gdStrings_pGD@NODE_ID@GDNode = null
    var gdBehaviorUtil_pGD@NODE_ID@GDNode = null
    var abeClientInformation_pGD@NODE_ID@GDNode = null
    var gdUtil_pGD@NODE_ID@GDNode = null
    var gameGlobals_pGD@NODE_ID@GDNode = null
    var gdExtensionGDNodes_pGD@NODE_ID@GDNode = null
    var globalResources_pGD@NODE_ID@GDNode = null
    var gdGlobalsObjectsFactory_pGD@NODE_ID@GDNode = null
    var globals_pGD@NODE_ID@GDNode = null
    var gdObjectsFactory_pGD@NODE_ID@GDNode = null
    var imageResources_pGD@NODE_ID@GDNode = null
    var resources_pGD@NODE_ID@GDNode = null
    var scale_pGD@NODE_ID@GDNode = 0.0
    var ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode = "B: Action nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ type=SetNumberVariable parameters=</xsl:text><xsl:value-of select="$arg0"/><xsl:text>,-,50,"
    
    func jfields_GD@NODE_ID@GDNode():
        self.nullUtil_pGD@NODE_ID@GDNode = NullUtil.getInstance_0()
        self.arrayUtil_pGD@NODE_ID@GDNode = ArrayUtil.getInstance_0()
        self.stringUtil_pGD@NODE_ID@GDNode = StringUtil.getInstance_0()
        self.tsUtil_pGD@NODE_ID@GDNode = TsUtil.getInstance_0()
        self.basicColorUtil_pGD@NODE_ID@GDNode = BasicColorUtil.getInstance_0()
        self.virtualKeyboardEventHandler_pGD@NODE_ID@GDNode = VirtualKeyboardEventHandler.getInstance_0()
        self.smallBasicColorCacheFactory_pGD@NODE_ID@GDNode = SmallBasicColorCacheFactory.getInstance_0()
        self.gameTickTimeDelayHelper_pGD@NODE_ID@GDNode = GameTickTimeDelayHelperFactory.getInstance_0()
        self.gameGlobalsFactory_pGD@NODE_ID@GDNode = GameGlobalsFactory.getInstance_0()
        self.gdStrings_pGD@NODE_ID@GDNode = GDStrings.getInstance_0()
        self.gdBehaviorUtil_pGD@NODE_ID@GDNode = GDBehaviorUtil.getInstance_0()
        self.abeClientInformation_pGD@NODE_ID@GDNode = GDGameSoftwareInfo.jget_TEMP_HACK_CLIENT_INFORMATION()
        self.gdUtil_pGD@NODE_ID@GDNode = GDUtil.getInstance_0()
        self.gameGlobals_pGD@NODE_ID@GDNode = GDGameGlobals.getInstance_0()
        self.gdExtensionGDNodes_pGD@NODE_ID@GDNode = GDExtensionGDNodes.getInstance_0()
        self.globalResources_pGD@NODE_ID@GDNode = GDGlobalsGDResources.getInstance_0()
        self.gdGlobalsObjectsFactory_pGD@NODE_ID@GDNode = GDGlobalsGDObjectsFactory.getInstance_0()
        self.globals_pGD@NODE_ID@GDNode = GD0SpecialAnimationGlobals.getInstance_0()
        self.gdObjectsFactory_pGD@NODE_ID@GDNode = GD0GDObjectsFactory.getInstance_0()
        self.imageResources_pGD@NODE_ID@GDNode = GD0SpecialAnimationImageResources.getInstance_0()
        self.resources_pGD@NODE_ID@GDNode = GD0SpecialAnimationGDResources.getInstance_0()
        self.scale_pGD@NODE_ID@GDNode = GD0LayoutUtil.getInstance_0().scale
        return self
    
    func jinit_GD@NODE_ID@GDNode_0():
        super.jinit_GDNode_1(@NODE_ID@)
        self.jfields_GD@NODE_ID@GDNode()
        if JThrowable.any_pending and JThrowable.pending != null: return self
        return self
    
    func process_0():
        super.processStats_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        var gameLayerArray = self.gameGlobals_pGD@NODE_ID@GDNode.tempGameLayerArray
        self.gameGlobals_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text> = (((int(self.gameGlobals_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text> - 50) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000)
        return true
    
    func processMotion_2(motionGestureEvent, lastMotionGestureInput):
        super.processMotionStats_1(motionGestureEvent)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return process_0()
    
    func processGD_1(gameLayerArray):
        while true:
            self.gameGlobals_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text> = (((int(self.gameGlobals_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text> - 50) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000)
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            self.logUtil.put_4((J.jstrs(self.commonStrings.EXCEPTION_LABEL) + J.jstrs(self.ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode)), self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    
    func processGDGameLayer_3(gameLayer, x, y):
        var gdObject = gameLayer.gdObject
        processGDObject_3(gdObject, x, y)
        if JThrowable.any_pending and JThrowable.pending != null: return
    
    func processGDObject_3(gdObject, x, y):
        JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
        return
</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="actions47">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:variable name="arg0" select="translate(normalize-space(parameters[1]),'&quot;','')"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>class GD@NODE_ID@GDNode extends GDNode:
    const jinterfaces_GD@NODE_ID@GDNode = " "
    const jclassname_GD@NODE_ID@GDNode = "org.allbinary.game.canvas.node.action.GD@NODE_ID@GDNode"
    var jouter = null
    static func jnew(o):
        var r = GD@NODE_ID@GDNode.new()
        r.jouter = o
        return r
    var nullUtil_pGD@NODE_ID@GDNode = null
    var arrayUtil_pGD@NODE_ID@GDNode = null
    var stringUtil_pGD@NODE_ID@GDNode = null
    var tsUtil_pGD@NODE_ID@GDNode = null
    var basicColorUtil_pGD@NODE_ID@GDNode = null
    var virtualKeyboardEventHandler_pGD@NODE_ID@GDNode = null
    var smallBasicColorCacheFactory_pGD@NODE_ID@GDNode = null
    var gameTickTimeDelayHelper_pGD@NODE_ID@GDNode = null
    var gameGlobalsFactory_pGD@NODE_ID@GDNode = null
    var gdStrings_pGD@NODE_ID@GDNode = null
    var gdBehaviorUtil_pGD@NODE_ID@GDNode = null
    var abeClientInformation_pGD@NODE_ID@GDNode = null
    var gdUtil_pGD@NODE_ID@GDNode = null
    var gameGlobals_pGD@NODE_ID@GDNode = null
    var gdExtensionGDNodes_pGD@NODE_ID@GDNode = null
    var globalResources_pGD@NODE_ID@GDNode = null
    var gdGlobalsObjectsFactory_pGD@NODE_ID@GDNode = null
    var globals_pGD@NODE_ID@GDNode = null
    var gdObjectsFactory_pGD@NODE_ID@GDNode = null
    var imageResources_pGD@NODE_ID@GDNode = null
    var resources_pGD@NODE_ID@GDNode = null
    var scale_pGD@NODE_ID@GDNode = 0.0
    var ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode = "B: Action nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ type=TextObject::String parameters=</xsl:text><xsl:value-of select="$arg0"/><xsl:text>,=,this.gdUtil.LargeNumberToString(this.gdUtil.floor(this.gdUtil.GlobalVariable(this.gameGlobals.scoreLong) / 1000)),"
    
    func jfields_GD@NODE_ID@GDNode():
        self.nullUtil_pGD@NODE_ID@GDNode = NullUtil.getInstance_0()
        self.arrayUtil_pGD@NODE_ID@GDNode = ArrayUtil.getInstance_0()
        self.stringUtil_pGD@NODE_ID@GDNode = StringUtil.getInstance_0()
        self.tsUtil_pGD@NODE_ID@GDNode = TsUtil.getInstance_0()
        self.basicColorUtil_pGD@NODE_ID@GDNode = BasicColorUtil.getInstance_0()
        self.virtualKeyboardEventHandler_pGD@NODE_ID@GDNode = VirtualKeyboardEventHandler.getInstance_0()
        self.smallBasicColorCacheFactory_pGD@NODE_ID@GDNode = SmallBasicColorCacheFactory.getInstance_0()
        self.gameTickTimeDelayHelper_pGD@NODE_ID@GDNode = GameTickTimeDelayHelperFactory.getInstance_0()
        self.gameGlobalsFactory_pGD@NODE_ID@GDNode = GameGlobalsFactory.getInstance_0()
        self.gdStrings_pGD@NODE_ID@GDNode = GDStrings.getInstance_0()
        self.gdBehaviorUtil_pGD@NODE_ID@GDNode = GDBehaviorUtil.getInstance_0()
        self.abeClientInformation_pGD@NODE_ID@GDNode = GDGameSoftwareInfo.jget_TEMP_HACK_CLIENT_INFORMATION()
        self.gdUtil_pGD@NODE_ID@GDNode = GDUtil.getInstance_0()
        self.gameGlobals_pGD@NODE_ID@GDNode = GDGameGlobals.getInstance_0()
        self.gdExtensionGDNodes_pGD@NODE_ID@GDNode = GDExtensionGDNodes.getInstance_0()
        self.globalResources_pGD@NODE_ID@GDNode = GDGlobalsGDResources.getInstance_0()
        self.gdGlobalsObjectsFactory_pGD@NODE_ID@GDNode = GDGlobalsGDObjectsFactory.getInstance_0()
        self.globals_pGD@NODE_ID@GDNode = GD0SpecialAnimationGlobals.getInstance_0()
        self.gdObjectsFactory_pGD@NODE_ID@GDNode = GD0GDObjectsFactory.getInstance_0()
        self.imageResources_pGD@NODE_ID@GDNode = GD0SpecialAnimationImageResources.getInstance_0()
        self.resources_pGD@NODE_ID@GDNode = GD0SpecialAnimationGDResources.getInstance_0()
        self.scale_pGD@NODE_ID@GDNode = GD0LayoutUtil.getInstance_0().scale
        return self
    
    func jinit_GD@NODE_ID@GDNode_0():
        super.jinit_GDNode_1(@NODE_ID@)
        self.jfields_GD@NODE_ID@GDNode()
        if JThrowable.any_pending and JThrowable.pending != null: return self
        return self
    
    func process_0():
        super.processStats_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        var size = self.globals_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayerList.size_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        var gameLayer = null
        if true:
            var index = 0
            while (index &lt; size):
                gameLayer = self.globals_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayerList.get_1(index)
                if JThrowable.any_pending and JThrowable.pending != null: return false
                gameLayer.setText_1_String(self.gdUtil_pGD@NODE_ID@GDNode.LargeNumberToString_1_long(self.gdUtil_pGD@NODE_ID@GDNode.floor_1_int((self.gdUtil_pGD@NODE_ID@GDNode.GlobalVariable_1_long(self.gameGlobals_pGD@NODE_ID@GDNode.scoreLong) / 1000))))
                if JThrowable.any_pending and JThrowable.pending != null: return false
                index = J.jint(index + 1)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    
    func processMotion_2(motionGestureEvent, lastMotionGestureInput):
        super.processMotionStats_1(motionGestureEvent)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return process_0()
    
    func processGD_1(gameLayerArray):
        super.processGDStats_1(gameLayerArray)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        var </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayerList = self.globals_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayerList
        if (</xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayerList.size_0() == 0):
            return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        var </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer = </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayerList.get_1(0)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        var </xsl:text><xsl:value-of select="$arg0"/><xsl:text> = </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer.gdObject
        </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer.setText_1_String(self.gdUtil_pGD@NODE_ID@GDNode.LargeNumberToString_1_long(self.gdUtil_pGD@NODE_ID@GDNode.floor_1_int((self.gdUtil_pGD@NODE_ID@GDNode.GlobalVariable_1_long(self.gameGlobals_pGD@NODE_ID@GDNode.scoreLong) / 1000))))
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    
    func processGDGameLayer_3(gameLayer, x, y):
        var gdObject = gameLayer.gdObject
        processGDObject_3(gdObject, x, y)
        if JThrowable.any_pending and JThrowable.pending != null: return
    
    func processGDObject_3(gdObject, x, y):
        JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
        return
</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="actions48">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:variable name="arg0" select="translate(normalize-space(parameters[2]),'&quot;','')"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>class GD@NODE_ID@GDNode extends GDNode:
    const jinterfaces_GD@NODE_ID@GDNode = " "
    const jclassname_GD@NODE_ID@GDNode = "org.allbinary.game.canvas.node.action.GD@NODE_ID@GDNode"
    var jouter = null
    static func jnew(o):
        var r = GD@NODE_ID@GDNode.new()
        r.jouter = o
        return r
    var nullUtil_pGD@NODE_ID@GDNode = null
    var arrayUtil_pGD@NODE_ID@GDNode = null
    var stringUtil_pGD@NODE_ID@GDNode = null
    var tsUtil_pGD@NODE_ID@GDNode = null
    var basicColorUtil_pGD@NODE_ID@GDNode = null
    var virtualKeyboardEventHandler_pGD@NODE_ID@GDNode = null
    var smallBasicColorCacheFactory_pGD@NODE_ID@GDNode = null
    var gameTickTimeDelayHelper_pGD@NODE_ID@GDNode = null
    var gameGlobalsFactory_pGD@NODE_ID@GDNode = null
    var gdStrings_pGD@NODE_ID@GDNode = null
    var gdBehaviorUtil_pGD@NODE_ID@GDNode = null
    var abeClientInformation_pGD@NODE_ID@GDNode = null
    var gdUtil_pGD@NODE_ID@GDNode = null
    var gameGlobals_pGD@NODE_ID@GDNode = null
    var gdExtensionGDNodes_pGD@NODE_ID@GDNode = null
    var globalResources_pGD@NODE_ID@GDNode = null
    var gdGlobalsObjectsFactory_pGD@NODE_ID@GDNode = null
    var globals_pGD@NODE_ID@GDNode = null
    var gdObjectsFactory_pGD@NODE_ID@GDNode = null
    var imageResources_pGD@NODE_ID@GDNode = null
    var resources_pGD@NODE_ID@GDNode = null
    var scale_pGD@NODE_ID@GDNode = 0.0
    var ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode = "B: Action nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ type=Scene parameters=,</xsl:text><xsl:value-of select="$arg0"/><xsl:text>,,"
    
    func jfields_GD@NODE_ID@GDNode():
        self.nullUtil_pGD@NODE_ID@GDNode = NullUtil.getInstance_0()
        self.arrayUtil_pGD@NODE_ID@GDNode = ArrayUtil.getInstance_0()
        self.stringUtil_pGD@NODE_ID@GDNode = StringUtil.getInstance_0()
        self.tsUtil_pGD@NODE_ID@GDNode = TsUtil.getInstance_0()
        self.basicColorUtil_pGD@NODE_ID@GDNode = BasicColorUtil.getInstance_0()
        self.virtualKeyboardEventHandler_pGD@NODE_ID@GDNode = VirtualKeyboardEventHandler.getInstance_0()
        self.smallBasicColorCacheFactory_pGD@NODE_ID@GDNode = SmallBasicColorCacheFactory.getInstance_0()
        self.gameTickTimeDelayHelper_pGD@NODE_ID@GDNode = GameTickTimeDelayHelperFactory.getInstance_0()
        self.gameGlobalsFactory_pGD@NODE_ID@GDNode = GameGlobalsFactory.getInstance_0()
        self.gdStrings_pGD@NODE_ID@GDNode = GDStrings.getInstance_0()
        self.gdBehaviorUtil_pGD@NODE_ID@GDNode = GDBehaviorUtil.getInstance_0()
        self.abeClientInformation_pGD@NODE_ID@GDNode = GDGameSoftwareInfo.jget_TEMP_HACK_CLIENT_INFORMATION()
        self.gdUtil_pGD@NODE_ID@GDNode = GDUtil.getInstance_0()
        self.gameGlobals_pGD@NODE_ID@GDNode = GDGameGlobals.getInstance_0()
        self.gdExtensionGDNodes_pGD@NODE_ID@GDNode = GDExtensionGDNodes.getInstance_0()
        self.globalResources_pGD@NODE_ID@GDNode = GDGlobalsGDResources.getInstance_0()
        self.gdGlobalsObjectsFactory_pGD@NODE_ID@GDNode = GDGlobalsGDObjectsFactory.getInstance_0()
        self.globals_pGD@NODE_ID@GDNode = GD0SpecialAnimationGlobals.getInstance_0()
        self.gdObjectsFactory_pGD@NODE_ID@GDNode = GD0GDObjectsFactory.getInstance_0()
        self.imageResources_pGD@NODE_ID@GDNode = GD0SpecialAnimationImageResources.getInstance_0()
        self.resources_pGD@NODE_ID@GDNode = GD0SpecialAnimationGDResources.getInstance_0()
        self.scale_pGD@NODE_ID@GDNode = GD0LayoutUtil.getInstance_0().scale
        return self
    
    func jinit_GD@NODE_ID@GDNode_0():
        super.jinit_GDNode_1(@NODE_ID@)
        self.jfields_GD@NODE_ID@GDNode()
        if JThrowable.any_pending and JThrowable.pending != null: return self
        return self
    
    func process_0():
        super.processStats_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        while true:
            var inputOnNewScene = (self.gameGlobalsFactory_pGD@NODE_ID@GDNode.newDisplaybleTime &gt; (self.gameTickTimeDelayHelper_pGD@NODE_ID@GDNode.startTime - 250))
            if self.gameGlobalsFactory_pGD@NODE_ID@GDNode.newCanvas:
                self.logUtil.putF_3((J.jstrs(self.gdStrings_pGD@NODE_ID@GDNode.CANVAS_NEW) + J.jstrs(self.ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode)), self, self.commonStrings.PROCESS)
                if JThrowable.any_pending and JThrowable.pending != null: break
            elif inputOnNewScene:
                self.logUtil.putF_3((J.jstrs(self.gdStrings_pGD@NODE_ID@GDNode.SCENE_NEW) + J.jstrs(self.ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode)), self, self.commonStrings.PROCESS)
                if JThrowable.any_pending and JThrowable.pending != null: break
            else:
                self.logUtil.putF_3(self.ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode, self, self.commonStrings.PROCESS)
                if JThrowable.any_pending and JThrowable.pending != null: break
                PathFindingThreadPool.getInstance_0().clear_0()
                if JThrowable.any_pending and JThrowable.pending != null: break
                var abToGBUtil = ABToGBUtil.getInstance_0()
                if JThrowable.any_pending and JThrowable.pending != null: break
                var abCanvas = abToGBUtil.abCanvas
                abCanvas.getCustomCommandListener_0().commandAction_2(GDGameCommandFactory.getInstance_0().TITLE_GD_LAYOUT, ProgressCanvasFactory.getInstance_0())
                if JThrowable.any_pending and JThrowable.pending != null: break
            if JThrowable.any_pending and JThrowable.pending != null: break
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            self.logUtil.put_4((J.jstrs(self.commonStrings.EXCEPTION_LABEL) + J.jstrs(self.ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode)), self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    
    func processMotion_2(motionGestureEvent, lastMotionGestureInput):
        super.processMotionStats_1(motionGestureEvent)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return process_0()
    
    func processGD_1(gameLayerArray):
        super.processGDStats_1(gameLayerArray)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        while true:
            var jreturnN318779 = process_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            return jreturnN318779
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            self.logUtil.put_4((J.jstrs(self.commonStrings.EXCEPTION_LABEL) + J.jstrs(self.ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode)), self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    
    func processGDGameLayer_3(gameLayer, x, y):
        var gdObject = gameLayer.gdObject
        processGDObject_3(gdObject, x, y)
        if JThrowable.any_pending and JThrowable.pending != null: return
    
    func processGDObject_3(gdObject, x, y):
        JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
        return
</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="actions49">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:variable name="arg0" select="translate(normalize-space(parameters[1]),'&quot;','')"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>class GD@NODE_ID@GDNode extends GDNode:
    const jinterfaces_GD@NODE_ID@GDNode = " "
    const jclassname_GD@NODE_ID@GDNode = "org.allbinary.game.canvas.node.action.GD@NODE_ID@GDNode"
    var jouter = null
    static func jnew(o):
        var r = GD@NODE_ID@GDNode.new()
        r.jouter = o
        return r
    var nullUtil_pGD@NODE_ID@GDNode = null
    var arrayUtil_pGD@NODE_ID@GDNode = null
    var stringUtil_pGD@NODE_ID@GDNode = null
    var tsUtil_pGD@NODE_ID@GDNode = null
    var basicColorUtil_pGD@NODE_ID@GDNode = null
    var virtualKeyboardEventHandler_pGD@NODE_ID@GDNode = null
    var smallBasicColorCacheFactory_pGD@NODE_ID@GDNode = null
    var gameTickTimeDelayHelper_pGD@NODE_ID@GDNode = null
    var gameGlobalsFactory_pGD@NODE_ID@GDNode = null
    var gdStrings_pGD@NODE_ID@GDNode = null
    var gdBehaviorUtil_pGD@NODE_ID@GDNode = null
    var abeClientInformation_pGD@NODE_ID@GDNode = null
    var gdUtil_pGD@NODE_ID@GDNode = null
    var gameGlobals_pGD@NODE_ID@GDNode = null
    var gdExtensionGDNodes_pGD@NODE_ID@GDNode = null
    var globalResources_pGD@NODE_ID@GDNode = null
    var gdGlobalsObjectsFactory_pGD@NODE_ID@GDNode = null
    var globals_pGD@NODE_ID@GDNode = null
    var gdObjectsFactory_pGD@NODE_ID@GDNode = null
    var imageResources_pGD@NODE_ID@GDNode = null
    var resources_pGD@NODE_ID@GDNode = null
    var scale_pGD@NODE_ID@GDNode = 0.0
    var ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode = "B: Action nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ type=TextObject::String parameters=</xsl:text><xsl:value-of select="$arg0"/><xsl:text>,=,this.gdUtil.VariableString(this.globals.enemyCount),"
    
    func jfields_GD@NODE_ID@GDNode():
        self.nullUtil_pGD@NODE_ID@GDNode = NullUtil.getInstance_0()
        self.arrayUtil_pGD@NODE_ID@GDNode = ArrayUtil.getInstance_0()
        self.stringUtil_pGD@NODE_ID@GDNode = StringUtil.getInstance_0()
        self.tsUtil_pGD@NODE_ID@GDNode = TsUtil.getInstance_0()
        self.basicColorUtil_pGD@NODE_ID@GDNode = BasicColorUtil.getInstance_0()
        self.virtualKeyboardEventHandler_pGD@NODE_ID@GDNode = VirtualKeyboardEventHandler.getInstance_0()
        self.smallBasicColorCacheFactory_pGD@NODE_ID@GDNode = SmallBasicColorCacheFactory.getInstance_0()
        self.gameTickTimeDelayHelper_pGD@NODE_ID@GDNode = GameTickTimeDelayHelperFactory.getInstance_0()
        self.gameGlobalsFactory_pGD@NODE_ID@GDNode = GameGlobalsFactory.getInstance_0()
        self.gdStrings_pGD@NODE_ID@GDNode = GDStrings.getInstance_0()
        self.gdBehaviorUtil_pGD@NODE_ID@GDNode = GDBehaviorUtil.getInstance_0()
        self.abeClientInformation_pGD@NODE_ID@GDNode = GDGameSoftwareInfo.jget_TEMP_HACK_CLIENT_INFORMATION()
        self.gdUtil_pGD@NODE_ID@GDNode = GDUtil.getInstance_0()
        self.gameGlobals_pGD@NODE_ID@GDNode = GDGameGlobals.getInstance_0()
        self.gdExtensionGDNodes_pGD@NODE_ID@GDNode = GDExtensionGDNodes.getInstance_0()
        self.globalResources_pGD@NODE_ID@GDNode = GDGlobalsGDResources.getInstance_0()
        self.gdGlobalsObjectsFactory_pGD@NODE_ID@GDNode = GDGlobalsGDObjectsFactory.getInstance_0()
        self.globals_pGD@NODE_ID@GDNode = GD0SpecialAnimationGlobals.getInstance_0()
        self.gdObjectsFactory_pGD@NODE_ID@GDNode = GD0GDObjectsFactory.getInstance_0()
        self.imageResources_pGD@NODE_ID@GDNode = GD0SpecialAnimationImageResources.getInstance_0()
        self.resources_pGD@NODE_ID@GDNode = GD0SpecialAnimationGDResources.getInstance_0()
        self.scale_pGD@NODE_ID@GDNode = GD0LayoutUtil.getInstance_0().scale
        return self
    
    func jinit_GD@NODE_ID@GDNode_0():
        super.jinit_GDNode_1(@NODE_ID@)
        self.jfields_GD@NODE_ID@GDNode()
        if JThrowable.any_pending and JThrowable.pending != null: return self
        return self
    
    func process_0():
        super.processStats_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        var size = self.globals_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayerList.size_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        var gameLayer = null
        if true:
            var index = 0
            while (index &lt; size):
                gameLayer = self.globals_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayerList.get_1(index)
                if JThrowable.any_pending and JThrowable.pending != null: return false
                gameLayer.setText_1_int(self.gdUtil_pGD@NODE_ID@GDNode.VariableString_1_int(self.globals_pGD@NODE_ID@GDNode.enemyCount))
                if JThrowable.any_pending and JThrowable.pending != null: return false
                index = J.jint(index + 1)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    
    func processMotion_2(motionGestureEvent, lastMotionGestureInput):
        super.processMotionStats_1(motionGestureEvent)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return process_0()
    
    func processGD_1(gameLayerArray):
        super.processGDStats_1(gameLayerArray)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        var </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayerList = self.globals_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayerList
        if (</xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayerList.size_0() == 0):
            return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        var </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer = </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayerList.get_1(0)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        var </xsl:text><xsl:value-of select="$arg0"/><xsl:text> = </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer.gdObject
        </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer.setText_1_int(self.gdUtil_pGD@NODE_ID@GDNode.VariableString_1_int(self.globals_pGD@NODE_ID@GDNode.enemyCount))
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    
    func processGDGameLayer_3(gameLayer, x, y):
        var gdObject = gameLayer.gdObject
        processGDObject_3(gdObject, x, y)
        if JThrowable.any_pending and JThrowable.pending != null: return
    
    func processGDObject_3(gdObject, x, y):
        JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
        return
</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="actions50">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:variable name="arg0" select="translate(normalize-space(parameters[1]),'&quot;','')"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>class GD@NODE_ID@GDNode extends GDNode:
    const jinterfaces_GD@NODE_ID@GDNode = " "
    const jclassname_GD@NODE_ID@GDNode = "org.allbinary.game.canvas.node.action.GD@NODE_ID@GDNode"
    var jouter = null
    static func jnew(o):
        var r = GD@NODE_ID@GDNode.new()
        r.jouter = o
        return r
    var nullUtil_pGD@NODE_ID@GDNode = null
    var arrayUtil_pGD@NODE_ID@GDNode = null
    var stringUtil_pGD@NODE_ID@GDNode = null
    var tsUtil_pGD@NODE_ID@GDNode = null
    var basicColorUtil_pGD@NODE_ID@GDNode = null
    var virtualKeyboardEventHandler_pGD@NODE_ID@GDNode = null
    var smallBasicColorCacheFactory_pGD@NODE_ID@GDNode = null
    var gameTickTimeDelayHelper_pGD@NODE_ID@GDNode = null
    var gameGlobalsFactory_pGD@NODE_ID@GDNode = null
    var gdStrings_pGD@NODE_ID@GDNode = null
    var gdBehaviorUtil_pGD@NODE_ID@GDNode = null
    var abeClientInformation_pGD@NODE_ID@GDNode = null
    var gdUtil_pGD@NODE_ID@GDNode = null
    var gameGlobals_pGD@NODE_ID@GDNode = null
    var gdExtensionGDNodes_pGD@NODE_ID@GDNode = null
    var globalResources_pGD@NODE_ID@GDNode = null
    var gdGlobalsObjectsFactory_pGD@NODE_ID@GDNode = null
    var globals_pGD@NODE_ID@GDNode = null
    var gdObjectsFactory_pGD@NODE_ID@GDNode = null
    var imageResources_pGD@NODE_ID@GDNode = null
    var resources_pGD@NODE_ID@GDNode = null
    var scale_pGD@NODE_ID@GDNode = 0.0
    var ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode = "B: Action nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ type=TextObject::String parameters=</xsl:text><xsl:value-of select="$arg0"/><xsl:text>,=,this.gdUtil.VariableString(this.globals.bombCount),"
    
    func jfields_GD@NODE_ID@GDNode():
        self.nullUtil_pGD@NODE_ID@GDNode = NullUtil.getInstance_0()
        self.arrayUtil_pGD@NODE_ID@GDNode = ArrayUtil.getInstance_0()
        self.stringUtil_pGD@NODE_ID@GDNode = StringUtil.getInstance_0()
        self.tsUtil_pGD@NODE_ID@GDNode = TsUtil.getInstance_0()
        self.basicColorUtil_pGD@NODE_ID@GDNode = BasicColorUtil.getInstance_0()
        self.virtualKeyboardEventHandler_pGD@NODE_ID@GDNode = VirtualKeyboardEventHandler.getInstance_0()
        self.smallBasicColorCacheFactory_pGD@NODE_ID@GDNode = SmallBasicColorCacheFactory.getInstance_0()
        self.gameTickTimeDelayHelper_pGD@NODE_ID@GDNode = GameTickTimeDelayHelperFactory.getInstance_0()
        self.gameGlobalsFactory_pGD@NODE_ID@GDNode = GameGlobalsFactory.getInstance_0()
        self.gdStrings_pGD@NODE_ID@GDNode = GDStrings.getInstance_0()
        self.gdBehaviorUtil_pGD@NODE_ID@GDNode = GDBehaviorUtil.getInstance_0()
        self.abeClientInformation_pGD@NODE_ID@GDNode = GDGameSoftwareInfo.jget_TEMP_HACK_CLIENT_INFORMATION()
        self.gdUtil_pGD@NODE_ID@GDNode = GDUtil.getInstance_0()
        self.gameGlobals_pGD@NODE_ID@GDNode = GDGameGlobals.getInstance_0()
        self.gdExtensionGDNodes_pGD@NODE_ID@GDNode = GDExtensionGDNodes.getInstance_0()
        self.globalResources_pGD@NODE_ID@GDNode = GDGlobalsGDResources.getInstance_0()
        self.gdGlobalsObjectsFactory_pGD@NODE_ID@GDNode = GDGlobalsGDObjectsFactory.getInstance_0()
        self.globals_pGD@NODE_ID@GDNode = GD0SpecialAnimationGlobals.getInstance_0()
        self.gdObjectsFactory_pGD@NODE_ID@GDNode = GD0GDObjectsFactory.getInstance_0()
        self.imageResources_pGD@NODE_ID@GDNode = GD0SpecialAnimationImageResources.getInstance_0()
        self.resources_pGD@NODE_ID@GDNode = GD0SpecialAnimationGDResources.getInstance_0()
        self.scale_pGD@NODE_ID@GDNode = GD0LayoutUtil.getInstance_0().scale
        return self
    
    func jinit_GD@NODE_ID@GDNode_0():
        super.jinit_GDNode_1(@NODE_ID@)
        self.jfields_GD@NODE_ID@GDNode()
        if JThrowable.any_pending and JThrowable.pending != null: return self
        return self
    
    func process_0():
        super.processStats_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        var size = self.globals_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayerList.size_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        var gameLayer = null
        if true:
            var index = 0
            while (index &lt; size):
                gameLayer = self.globals_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayerList.get_1(index)
                if JThrowable.any_pending and JThrowable.pending != null: return false
                gameLayer.setText_1_int(self.gdUtil_pGD@NODE_ID@GDNode.VariableString_1_int(self.globals_pGD@NODE_ID@GDNode.bombCount))
                if JThrowable.any_pending and JThrowable.pending != null: return false
                index = J.jint(index + 1)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    
    func processMotion_2(motionGestureEvent, lastMotionGestureInput):
        super.processMotionStats_1(motionGestureEvent)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return process_0()
    
    func processGD_1(gameLayerArray):
        super.processGDStats_1(gameLayerArray)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        var </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayerList = self.globals_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayerList
        if (</xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayerList.size_0() == 0):
            return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        var </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer = </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayerList.get_1(0)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        var </xsl:text><xsl:value-of select="$arg0"/><xsl:text> = </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer.gdObject
        </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer.setText_1_int(self.gdUtil_pGD@NODE_ID@GDNode.VariableString_1_int(self.globals_pGD@NODE_ID@GDNode.bombCount))
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    
    func processGDGameLayer_3(gameLayer, x, y):
        var gdObject = gameLayer.gdObject
        processGDObject_3(gdObject, x, y)
        if JThrowable.any_pending and JThrowable.pending != null: return
    
    func processGDObject_3(gdObject, x, y):
        JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
        return

</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="actions51">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:variable name="arg0" select="translate(normalize-space(parameters[1]),'&quot;','')"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>class GD@NODE_ID@GDNode extends GDNode:
    const jinterfaces_GD@NODE_ID@GDNode = " "
    const jclassname_GD@NODE_ID@GDNode = "org.allbinary.game.canvas.node.action.GD@NODE_ID@GDNode"
    var jouter = null
    static func jnew(o):
        var r = GD@NODE_ID@GDNode.new()
        r.jouter = o
        return r
    var nullUtil_pGD@NODE_ID@GDNode = null
    var arrayUtil_pGD@NODE_ID@GDNode = null
    var stringUtil_pGD@NODE_ID@GDNode = null
    var tsUtil_pGD@NODE_ID@GDNode = null
    var basicColorUtil_pGD@NODE_ID@GDNode = null
    var virtualKeyboardEventHandler_pGD@NODE_ID@GDNode = null
    var smallBasicColorCacheFactory_pGD@NODE_ID@GDNode = null
    var gameTickTimeDelayHelper_pGD@NODE_ID@GDNode = null
    var gameGlobalsFactory_pGD@NODE_ID@GDNode = null
    var gdStrings_pGD@NODE_ID@GDNode = null
    var gdBehaviorUtil_pGD@NODE_ID@GDNode = null
    var abeClientInformation_pGD@NODE_ID@GDNode = null
    var gdUtil_pGD@NODE_ID@GDNode = null
    var gameGlobals_pGD@NODE_ID@GDNode = null
    var gdExtensionGDNodes_pGD@NODE_ID@GDNode = null
    var globalResources_pGD@NODE_ID@GDNode = null
    var gdGlobalsObjectsFactory_pGD@NODE_ID@GDNode = null
    var globals_pGD@NODE_ID@GDNode = null
    var gdObjectsFactory_pGD@NODE_ID@GDNode = null
    var imageResources_pGD@NODE_ID@GDNode = null
    var resources_pGD@NODE_ID@GDNode = null
    var scale_pGD@NODE_ID@GDNode = 0.0
    var ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode = "B: Action nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ type=SetY parameters=</xsl:text><xsl:value-of select="$arg0"/><xsl:text>,=,this.gdUtil.SceneWindowHeight() - </xsl:text><xsl:value-of select="$arg0"/><xsl:text>.Height(null),"
    
    func jfields_GD@NODE_ID@GDNode():
        self.nullUtil_pGD@NODE_ID@GDNode = NullUtil.getInstance_0()
        self.arrayUtil_pGD@NODE_ID@GDNode = ArrayUtil.getInstance_0()
        self.stringUtil_pGD@NODE_ID@GDNode = StringUtil.getInstance_0()
        self.tsUtil_pGD@NODE_ID@GDNode = TsUtil.getInstance_0()
        self.basicColorUtil_pGD@NODE_ID@GDNode = BasicColorUtil.getInstance_0()
        self.virtualKeyboardEventHandler_pGD@NODE_ID@GDNode = VirtualKeyboardEventHandler.getInstance_0()
        self.smallBasicColorCacheFactory_pGD@NODE_ID@GDNode = SmallBasicColorCacheFactory.getInstance_0()
        self.gameTickTimeDelayHelper_pGD@NODE_ID@GDNode = GameTickTimeDelayHelperFactory.getInstance_0()
        self.gameGlobalsFactory_pGD@NODE_ID@GDNode = GameGlobalsFactory.getInstance_0()
        self.gdStrings_pGD@NODE_ID@GDNode = GDStrings.getInstance_0()
        self.gdBehaviorUtil_pGD@NODE_ID@GDNode = GDBehaviorUtil.getInstance_0()
        self.abeClientInformation_pGD@NODE_ID@GDNode = GDGameSoftwareInfo.jget_TEMP_HACK_CLIENT_INFORMATION()
        self.gdUtil_pGD@NODE_ID@GDNode = GDUtil.getInstance_0()
        self.gameGlobals_pGD@NODE_ID@GDNode = GDGameGlobals.getInstance_0()
        self.gdExtensionGDNodes_pGD@NODE_ID@GDNode = GDExtensionGDNodes.getInstance_0()
        self.globalResources_pGD@NODE_ID@GDNode = GDGlobalsGDResources.getInstance_0()
        self.gdGlobalsObjectsFactory_pGD@NODE_ID@GDNode = GDGlobalsGDObjectsFactory.getInstance_0()
        self.globals_pGD@NODE_ID@GDNode = GD0SpecialAnimationGlobals.getInstance_0()
        self.gdObjectsFactory_pGD@NODE_ID@GDNode = GD0GDObjectsFactory.getInstance_0()
        self.imageResources_pGD@NODE_ID@GDNode = GD0SpecialAnimationImageResources.getInstance_0()
        self.resources_pGD@NODE_ID@GDNode = GD0SpecialAnimationGDResources.getInstance_0()
        self.scale_pGD@NODE_ID@GDNode = GD0LayoutUtil.getInstance_0().scale
        return self
    
    func jinit_GD@NODE_ID@GDNode_0():
        super.jinit_GDNode_1(@NODE_ID@)
        self.jfields_GD@NODE_ID@GDNode()
        if JThrowable.any_pending and JThrowable.pending != null: return self
        return self
    
    func process_0():
        var result = true
        while true:
            var gameLayerArray = self.gameGlobals_pGD@NODE_ID@GDNode.tempGameLayerArray
            var </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayerList = self.globals_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayerList
            var size2 = </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayerList.size_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            var </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer = null
            var </xsl:text><xsl:value-of select="$arg0"/><xsl:text> = null
            if true:
                var index2 = 0
                while (index2 &lt; size2):
                    </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer = </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayerList.get_1(index2)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    </xsl:text><xsl:value-of select="$arg0"/><xsl:text> = </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer.gdObject
                    </xsl:text><xsl:value-of select="$arg0"/><xsl:text>.setY_1_int((((int(self.gdUtil_pGD@NODE_ID@GDNode.SceneWindowHeight_0() - </xsl:text><xsl:value-of select="$arg0"/><xsl:text>.Height_1(null)) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000))
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer.updatePosition_0()
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    index2 = J.jint(index2 + 1)
            if JThrowable.any_pending and JThrowable.pending != null: break
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            self.logUtil.put_4((J.jstrs(self.commonStrings.EXCEPTION_LABEL) + J.jstrs(self.ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode)), self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return result
    
    func processMotion_2(motionGestureEvent, lastMotionGestureInput):
        super.processMotionStats_1(motionGestureEvent)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return process_0()
    
    func processGD_1(gameLayerArray):
        while true:
            var </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer = gameLayerArray[10]
            var </xsl:text><xsl:value-of select="$arg0"/><xsl:text> = </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer.gdObject
            </xsl:text><xsl:value-of select="$arg0"/><xsl:text>.setY_1_int((((int(self.gdUtil_pGD@NODE_ID@GDNode.SceneWindowHeight_0() - </xsl:text><xsl:value-of select="$arg0"/><xsl:text>.Height_1(null)) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000))
            if JThrowable.any_pending and JThrowable.pending != null: break
            </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer.updatePosition_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            self.logUtil.put_4((J.jstrs(self.commonStrings.EXCEPTION_LABEL) + J.jstrs(self.ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode)), self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    
    func processGDGameLayer_3(gameLayer, x, y):
        var gdObject = gameLayer.gdObject
        processGDObject_3(gdObject, x, y)
        if JThrowable.any_pending and JThrowable.pending != null: return
    
    func processGDObject_3(gdObject, x, y):
        gdObject.setY_1_int(y)
        if JThrowable.any_pending and JThrowable.pending != null: return
</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="actions52">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:variable name="arg0" select="translate(normalize-space(parameters[1]),'&quot;','')"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>class GD@NODE_ID@GDNode extends GDNode:
    const jinterfaces_GD@NODE_ID@GDNode = " "
    const jclassname_GD@NODE_ID@GDNode = "org.allbinary.game.canvas.node.action.GD@NODE_ID@GDNode"
    var jouter = null
    static func jnew(o):
        var r = GD@NODE_ID@GDNode.new()
        r.jouter = o
        return r
    var nullUtil_pGD@NODE_ID@GDNode = null
    var arrayUtil_pGD@NODE_ID@GDNode = null
    var stringUtil_pGD@NODE_ID@GDNode = null
    var tsUtil_pGD@NODE_ID@GDNode = null
    var basicColorUtil_pGD@NODE_ID@GDNode = null
    var virtualKeyboardEventHandler_pGD@NODE_ID@GDNode = null
    var smallBasicColorCacheFactory_pGD@NODE_ID@GDNode = null
    var gameTickTimeDelayHelper_pGD@NODE_ID@GDNode = null
    var gameGlobalsFactory_pGD@NODE_ID@GDNode = null
    var gdStrings_pGD@NODE_ID@GDNode = null
    var gdBehaviorUtil_pGD@NODE_ID@GDNode = null
    var abeClientInformation_pGD@NODE_ID@GDNode = null
    var gdUtil_pGD@NODE_ID@GDNode = null
    var gameGlobals_pGD@NODE_ID@GDNode = null
    var gdExtensionGDNodes_pGD@NODE_ID@GDNode = null
    var globalResources_pGD@NODE_ID@GDNode = null
    var gdGlobalsObjectsFactory_pGD@NODE_ID@GDNode = null
    var globals_pGD@NODE_ID@GDNode = null
    var gdObjectsFactory_pGD@NODE_ID@GDNode = null
    var imageResources_pGD@NODE_ID@GDNode = null
    var resources_pGD@NODE_ID@GDNode = null
    var scale_pGD@NODE_ID@GDNode = 0.0
    var ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode = "B: Action nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ type=SetX parameters=</xsl:text><xsl:value-of select="$arg0"/><xsl:text>,=,</xsl:text><xsl:value-of select="$arg0"/><xsl:text>.Width(null),"
    
    func jfields_GD@NODE_ID@GDNode():
        self.nullUtil_pGD@NODE_ID@GDNode = NullUtil.getInstance_0()
        self.arrayUtil_pGD@NODE_ID@GDNode = ArrayUtil.getInstance_0()
        self.stringUtil_pGD@NODE_ID@GDNode = StringUtil.getInstance_0()
        self.tsUtil_pGD@NODE_ID@GDNode = TsUtil.getInstance_0()
        self.basicColorUtil_pGD@NODE_ID@GDNode = BasicColorUtil.getInstance_0()
        self.virtualKeyboardEventHandler_pGD@NODE_ID@GDNode = VirtualKeyboardEventHandler.getInstance_0()
        self.smallBasicColorCacheFactory_pGD@NODE_ID@GDNode = SmallBasicColorCacheFactory.getInstance_0()
        self.gameTickTimeDelayHelper_pGD@NODE_ID@GDNode = GameTickTimeDelayHelperFactory.getInstance_0()
        self.gameGlobalsFactory_pGD@NODE_ID@GDNode = GameGlobalsFactory.getInstance_0()
        self.gdStrings_pGD@NODE_ID@GDNode = GDStrings.getInstance_0()
        self.gdBehaviorUtil_pGD@NODE_ID@GDNode = GDBehaviorUtil.getInstance_0()
        self.abeClientInformation_pGD@NODE_ID@GDNode = GDGameSoftwareInfo.jget_TEMP_HACK_CLIENT_INFORMATION()
        self.gdUtil_pGD@NODE_ID@GDNode = GDUtil.getInstance_0()
        self.gameGlobals_pGD@NODE_ID@GDNode = GDGameGlobals.getInstance_0()
        self.gdExtensionGDNodes_pGD@NODE_ID@GDNode = GDExtensionGDNodes.getInstance_0()
        self.globalResources_pGD@NODE_ID@GDNode = GDGlobalsGDResources.getInstance_0()
        self.gdGlobalsObjectsFactory_pGD@NODE_ID@GDNode = GDGlobalsGDObjectsFactory.getInstance_0()
        self.globals_pGD@NODE_ID@GDNode = GD0SpecialAnimationGlobals.getInstance_0()
        self.gdObjectsFactory_pGD@NODE_ID@GDNode = GD0GDObjectsFactory.getInstance_0()
        self.imageResources_pGD@NODE_ID@GDNode = GD0SpecialAnimationImageResources.getInstance_0()
        self.resources_pGD@NODE_ID@GDNode = GD0SpecialAnimationGDResources.getInstance_0()
        self.scale_pGD@NODE_ID@GDNode = GD0LayoutUtil.getInstance_0().scale
        return self
    
    func jinit_GD@NODE_ID@GDNode_0():
        super.jinit_GDNode_1(@NODE_ID@)
        self.jfields_GD@NODE_ID@GDNode()
        if JThrowable.any_pending and JThrowable.pending != null: return self
        return self
    
    func process_0():
        var result = true
        while true:
            var gameLayerArray = self.gameGlobals_pGD@NODE_ID@GDNode.tempGameLayerArray
            var </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayerList = self.globals_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayerList
            var size2 = </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayerList.size_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            var </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer = null
            var </xsl:text><xsl:value-of select="$arg0"/><xsl:text> = null
            if true:
                var index2 = 0
                while (index2 &lt; size2):
                    </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer = </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayerList.get_1(index2)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    </xsl:text><xsl:value-of select="$arg0"/><xsl:text> = </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer.gdObject
                    </xsl:text><xsl:value-of select="$arg0"/><xsl:text>.setX_1_int(</xsl:text><xsl:value-of select="$arg0"/><xsl:text>.Width_1(null))
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer.updatePosition_0()
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    index2 = J.jint(index2 + 1)
            if JThrowable.any_pending and JThrowable.pending != null: break
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            self.logUtil.put_4((J.jstrs(self.commonStrings.EXCEPTION_LABEL) + J.jstrs(self.ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode)), self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return result
    
    func processMotion_2(motionGestureEvent, lastMotionGestureInput):
        super.processMotionStats_1(motionGestureEvent)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return process_0()
    
    func processGD_1(gameLayerArray):
        while true:
            var </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer = gameLayerArray[11]
            var </xsl:text><xsl:value-of select="$arg0"/><xsl:text> = </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer.gdObject
            </xsl:text><xsl:value-of select="$arg0"/><xsl:text>.setX_1_int(</xsl:text><xsl:value-of select="$arg0"/><xsl:text>.Width_1(null))
            if JThrowable.any_pending and JThrowable.pending != null: break
            </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer.updatePosition_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            self.logUtil.put_4((J.jstrs(self.commonStrings.EXCEPTION_LABEL) + J.jstrs(self.ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode)), self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    
    func processGDGameLayer_3(gameLayer, x, y):
        var gdObject = gameLayer.gdObject
        processGDObject_3(gdObject, x, y)
        if JThrowable.any_pending and JThrowable.pending != null: return
    
    func processGDObject_3(gdObject, x, y):
        gdObject.setX_1_int(x)
        if JThrowable.any_pending and JThrowable.pending != null: return
</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="actions53">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:variable name="arg0" select="translate(normalize-space(parameters[1]),'&quot;','')"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>class GD@NODE_ID@GDNode extends GDNode:
    const jinterfaces_GD@NODE_ID@GDNode = " "
    const jclassname_GD@NODE_ID@GDNode = "org.allbinary.game.canvas.node.action.GD@NODE_ID@GDNode"
    var jouter = null
    static func jnew(o):
        var r = GD@NODE_ID@GDNode.new()
        r.jouter = o
        return r
    var nullUtil_pGD@NODE_ID@GDNode = null
    var arrayUtil_pGD@NODE_ID@GDNode = null
    var stringUtil_pGD@NODE_ID@GDNode = null
    var tsUtil_pGD@NODE_ID@GDNode = null
    var basicColorUtil_pGD@NODE_ID@GDNode = null
    var virtualKeyboardEventHandler_pGD@NODE_ID@GDNode = null
    var smallBasicColorCacheFactory_pGD@NODE_ID@GDNode = null
    var gameTickTimeDelayHelper_pGD@NODE_ID@GDNode = null
    var gameGlobalsFactory_pGD@NODE_ID@GDNode = null
    var gdStrings_pGD@NODE_ID@GDNode = null
    var gdBehaviorUtil_pGD@NODE_ID@GDNode = null
    var abeClientInformation_pGD@NODE_ID@GDNode = null
    var gdUtil_pGD@NODE_ID@GDNode = null
    var gameGlobals_pGD@NODE_ID@GDNode = null
    var gdExtensionGDNodes_pGD@NODE_ID@GDNode = null
    var globalResources_pGD@NODE_ID@GDNode = null
    var gdGlobalsObjectsFactory_pGD@NODE_ID@GDNode = null
    var globals_pGD@NODE_ID@GDNode = null
    var gdObjectsFactory_pGD@NODE_ID@GDNode = null
    var imageResources_pGD@NODE_ID@GDNode = null
    var resources_pGD@NODE_ID@GDNode = null
    var scale_pGD@NODE_ID@GDNode = 0.0
    var ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode = "B: Action nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ type=SetY parameters=</xsl:text><xsl:value-of select="$arg0"/><xsl:text>,=,this.gdUtil.SceneWindowHeight() - </xsl:text><xsl:value-of select="$arg0"/><xsl:text>.Height(null),"
    
    func jfields_GD@NODE_ID@GDNode():
        self.nullUtil_pGD@NODE_ID@GDNode = NullUtil.getInstance_0()
        self.arrayUtil_pGD@NODE_ID@GDNode = ArrayUtil.getInstance_0()
        self.stringUtil_pGD@NODE_ID@GDNode = StringUtil.getInstance_0()
        self.tsUtil_pGD@NODE_ID@GDNode = TsUtil.getInstance_0()
        self.basicColorUtil_pGD@NODE_ID@GDNode = BasicColorUtil.getInstance_0()
        self.virtualKeyboardEventHandler_pGD@NODE_ID@GDNode = VirtualKeyboardEventHandler.getInstance_0()
        self.smallBasicColorCacheFactory_pGD@NODE_ID@GDNode = SmallBasicColorCacheFactory.getInstance_0()
        self.gameTickTimeDelayHelper_pGD@NODE_ID@GDNode = GameTickTimeDelayHelperFactory.getInstance_0()
        self.gameGlobalsFactory_pGD@NODE_ID@GDNode = GameGlobalsFactory.getInstance_0()
        self.gdStrings_pGD@NODE_ID@GDNode = GDStrings.getInstance_0()
        self.gdBehaviorUtil_pGD@NODE_ID@GDNode = GDBehaviorUtil.getInstance_0()
        self.abeClientInformation_pGD@NODE_ID@GDNode = GDGameSoftwareInfo.jget_TEMP_HACK_CLIENT_INFORMATION()
        self.gdUtil_pGD@NODE_ID@GDNode = GDUtil.getInstance_0()
        self.gameGlobals_pGD@NODE_ID@GDNode = GDGameGlobals.getInstance_0()
        self.gdExtensionGDNodes_pGD@NODE_ID@GDNode = GDExtensionGDNodes.getInstance_0()
        self.globalResources_pGD@NODE_ID@GDNode = GDGlobalsGDResources.getInstance_0()
        self.gdGlobalsObjectsFactory_pGD@NODE_ID@GDNode = GDGlobalsGDObjectsFactory.getInstance_0()
        self.globals_pGD@NODE_ID@GDNode = GD0SpecialAnimationGlobals.getInstance_0()
        self.gdObjectsFactory_pGD@NODE_ID@GDNode = GD0GDObjectsFactory.getInstance_0()
        self.imageResources_pGD@NODE_ID@GDNode = GD0SpecialAnimationImageResources.getInstance_0()
        self.resources_pGD@NODE_ID@GDNode = GD0SpecialAnimationGDResources.getInstance_0()
        self.scale_pGD@NODE_ID@GDNode = GD0LayoutUtil.getInstance_0().scale
        return self
    
    func jinit_GD@NODE_ID@GDNode_0():
        super.jinit_GDNode_1(@NODE_ID@)
        self.jfields_GD@NODE_ID@GDNode()
        if JThrowable.any_pending and JThrowable.pending != null: return self
        return self
    
    func process_0():
        var result = true
        while true:
            var gameLayerArray = self.gameGlobals_pGD@NODE_ID@GDNode.tempGameLayerArray
            var </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayerList = self.globals_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayerList
            var size2 = </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayerList.size_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            var </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer = null
            var </xsl:text><xsl:value-of select="$arg0"/><xsl:text> = null
            if true:
                var index2 = 0
                while (index2 &lt; size2):
                    </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer = </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayerList.get_1(index2)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    </xsl:text><xsl:value-of select="$arg0"/><xsl:text> = </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer.gdObject
                    </xsl:text><xsl:value-of select="$arg0"/><xsl:text>.setY_1_int((((int(self.gdUtil_pGD@NODE_ID@GDNode.SceneWindowHeight_0() - </xsl:text><xsl:value-of select="$arg0"/><xsl:text>.Height_1(null)) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000))
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer.updatePosition_0()
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    index2 = J.jint(index2 + 1)
            if JThrowable.any_pending and JThrowable.pending != null: break
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            self.logUtil.put_4((J.jstrs(self.commonStrings.EXCEPTION_LABEL) + J.jstrs(self.ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode)), self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return result
    
    func processMotion_2(motionGestureEvent, lastMotionGestureInput):
        super.processMotionStats_1(motionGestureEvent)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return process_0()
    
    func processGD_1(gameLayerArray):
        while true:
            var </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer = gameLayerArray[12]
            var </xsl:text><xsl:value-of select="$arg0"/><xsl:text> = </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer.gdObject
            </xsl:text><xsl:value-of select="$arg0"/><xsl:text>.setY_1_int((((int(self.gdUtil_pGD@NODE_ID@GDNode.SceneWindowHeight_0() - </xsl:text><xsl:value-of select="$arg0"/><xsl:text>.Height_1(null)) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000))
            if JThrowable.any_pending and JThrowable.pending != null: break
            </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer.updatePosition_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            self.logUtil.put_4((J.jstrs(self.commonStrings.EXCEPTION_LABEL) + J.jstrs(self.ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode)), self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    
    func processGDGameLayer_3(gameLayer, x, y):
        var gdObject = gameLayer.gdObject
        processGDObject_3(gdObject, x, y)
        if JThrowable.any_pending and JThrowable.pending != null: return
    
    func processGDObject_3(gdObject, x, y):
        gdObject.setY_1_int(y)
        if JThrowable.any_pending and JThrowable.pending != null: return
</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="actions54">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:variable name="arg0" select="translate(normalize-space(parameters[1]),'&quot;','')"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>class GD@NODE_ID@GDNode extends GDNode:
    const jinterfaces_GD@NODE_ID@GDNode = " "
    const jclassname_GD@NODE_ID@GDNode = "org.allbinary.game.canvas.node.action.GD@NODE_ID@GDNode"
    var jouter = null
    static func jnew(o):
        var r = GD@NODE_ID@GDNode.new()
        r.jouter = o
        return r
    var nullUtil_pGD@NODE_ID@GDNode = null
    var arrayUtil_pGD@NODE_ID@GDNode = null
    var stringUtil_pGD@NODE_ID@GDNode = null
    var tsUtil_pGD@NODE_ID@GDNode = null
    var basicColorUtil_pGD@NODE_ID@GDNode = null
    var virtualKeyboardEventHandler_pGD@NODE_ID@GDNode = null
    var smallBasicColorCacheFactory_pGD@NODE_ID@GDNode = null
    var gameTickTimeDelayHelper_pGD@NODE_ID@GDNode = null
    var gameGlobalsFactory_pGD@NODE_ID@GDNode = null
    var gdStrings_pGD@NODE_ID@GDNode = null
    var gdBehaviorUtil_pGD@NODE_ID@GDNode = null
    var abeClientInformation_pGD@NODE_ID@GDNode = null
    var gdUtil_pGD@NODE_ID@GDNode = null
    var gameGlobals_pGD@NODE_ID@GDNode = null
    var gdExtensionGDNodes_pGD@NODE_ID@GDNode = null
    var globalResources_pGD@NODE_ID@GDNode = null
    var gdGlobalsObjectsFactory_pGD@NODE_ID@GDNode = null
    var globals_pGD@NODE_ID@GDNode = null
    var gdObjectsFactory_pGD@NODE_ID@GDNode = null
    var imageResources_pGD@NODE_ID@GDNode = null
    var resources_pGD@NODE_ID@GDNode = null
    var scale_pGD@NODE_ID@GDNode = 0.0
    var ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode = "B: Action nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ type=SetX parameters=</xsl:text><xsl:value-of select="$arg0"/><xsl:text>,=,(this.gdUtil.SceneWindowWidth() / 2) - (</xsl:text><xsl:value-of select="$arg0"/><xsl:text>.Width(null) / 2),"
    
    func jfields_GD@NODE_ID@GDNode():
        self.nullUtil_pGD@NODE_ID@GDNode = NullUtil.getInstance_0()
        self.arrayUtil_pGD@NODE_ID@GDNode = ArrayUtil.getInstance_0()
        self.stringUtil_pGD@NODE_ID@GDNode = StringUtil.getInstance_0()
        self.tsUtil_pGD@NODE_ID@GDNode = TsUtil.getInstance_0()
        self.basicColorUtil_pGD@NODE_ID@GDNode = BasicColorUtil.getInstance_0()
        self.virtualKeyboardEventHandler_pGD@NODE_ID@GDNode = VirtualKeyboardEventHandler.getInstance_0()
        self.smallBasicColorCacheFactory_pGD@NODE_ID@GDNode = SmallBasicColorCacheFactory.getInstance_0()
        self.gameTickTimeDelayHelper_pGD@NODE_ID@GDNode = GameTickTimeDelayHelperFactory.getInstance_0()
        self.gameGlobalsFactory_pGD@NODE_ID@GDNode = GameGlobalsFactory.getInstance_0()
        self.gdStrings_pGD@NODE_ID@GDNode = GDStrings.getInstance_0()
        self.gdBehaviorUtil_pGD@NODE_ID@GDNode = GDBehaviorUtil.getInstance_0()
        self.abeClientInformation_pGD@NODE_ID@GDNode = GDGameSoftwareInfo.jget_TEMP_HACK_CLIENT_INFORMATION()
        self.gdUtil_pGD@NODE_ID@GDNode = GDUtil.getInstance_0()
        self.gameGlobals_pGD@NODE_ID@GDNode = GDGameGlobals.getInstance_0()
        self.gdExtensionGDNodes_pGD@NODE_ID@GDNode = GDExtensionGDNodes.getInstance_0()
        self.globalResources_pGD@NODE_ID@GDNode = GDGlobalsGDResources.getInstance_0()
        self.gdGlobalsObjectsFactory_pGD@NODE_ID@GDNode = GDGlobalsGDObjectsFactory.getInstance_0()
        self.globals_pGD@NODE_ID@GDNode = GD0SpecialAnimationGlobals.getInstance_0()
        self.gdObjectsFactory_pGD@NODE_ID@GDNode = GD0GDObjectsFactory.getInstance_0()
        self.imageResources_pGD@NODE_ID@GDNode = GD0SpecialAnimationImageResources.getInstance_0()
        self.resources_pGD@NODE_ID@GDNode = GD0SpecialAnimationGDResources.getInstance_0()
        self.scale_pGD@NODE_ID@GDNode = GD0LayoutUtil.getInstance_0().scale
        return self
    
    func jinit_GD@NODE_ID@GDNode_0():
        super.jinit_GDNode_1(@NODE_ID@)
        self.jfields_GD@NODE_ID@GDNode()
        if JThrowable.any_pending and JThrowable.pending != null: return self
        return self
    
    func process_0():
        var result = true
        while true:
            var gameLayerArray = self.gameGlobals_pGD@NODE_ID@GDNode.tempGameLayerArray
            var </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayerList = self.globals_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayerList
            var size2 = </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayerList.size_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            var </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer = null
            var </xsl:text><xsl:value-of select="$arg0"/><xsl:text> = null
            if true:
                var index2 = 0
                while (index2 &lt; size2):
                    </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer = </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayerList.get_1(index2)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    </xsl:text><xsl:value-of select="$arg0"/><xsl:text> = </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer.gdObject
                    </xsl:text><xsl:value-of select="$arg0"/><xsl:text>.setX_1_int((((int((J.jdiv(self.gdUtil_pGD@NODE_ID@GDNode.SceneWindowWidth_0(), 2)) - (J.jdiv(</xsl:text><xsl:value-of select="$arg0"/><xsl:text>.Width_1(null), 2))) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000))
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer.updatePosition_0()
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    index2 = J.jint(index2 + 1)
            if JThrowable.any_pending and JThrowable.pending != null: break
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            self.logUtil.put_4((J.jstrs(self.commonStrings.EXCEPTION_LABEL) + J.jstrs(self.ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode)), self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return result
    
    func processMotion_2(motionGestureEvent, lastMotionGestureInput):
        super.processMotionStats_1(motionGestureEvent)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return process_0()
    
    func processGD_1(gameLayerArray):
        while true:
            var </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer = gameLayerArray[7]
            var </xsl:text><xsl:value-of select="$arg0"/><xsl:text> = </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer.gdObject
            </xsl:text><xsl:value-of select="$arg0"/><xsl:text>.setX_1_int((((int((J.jdiv(self.gdUtil_pGD@NODE_ID@GDNode.SceneWindowWidth_0(), 2)) - (J.jdiv(</xsl:text><xsl:value-of select="$arg0"/><xsl:text>.Width_1(null), 2))) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000))
            if JThrowable.any_pending and JThrowable.pending != null: break
            </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer.updatePosition_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            self.logUtil.put_4((J.jstrs(self.commonStrings.EXCEPTION_LABEL) + J.jstrs(self.ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode)), self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    
    func processGDGameLayer_3(gameLayer, x, y):
        var gdObject = gameLayer.gdObject
        processGDObject_3(gdObject, x, y)
        if JThrowable.any_pending and JThrowable.pending != null: return
    
    func processGDObject_3(gdObject, x, y):
        gdObject.setX_1_int(x)
        if JThrowable.any_pending and JThrowable.pending != null: return
</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="actions55">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:variable name="arg0" select="translate(normalize-space(parameters[1]),'&quot;','')"/><xsl:variable name="arg1" select="translate(normalize-space(parameters[2]),'&quot;','')"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>class GD@NODE_ID@GDNode extends GDNode:
    const jinterfaces_GD@NODE_ID@GDNode = " "
    const jclassname_GD@NODE_ID@GDNode = "org.allbinary.game.canvas.node.action.GD@NODE_ID@GDNode"
    var jouter = null
    static func jnew(o):
        var r = GD@NODE_ID@GDNode.new()
        r.jouter = o
        return r
    var nullUtil_pGD@NODE_ID@GDNode = null
    var arrayUtil_pGD@NODE_ID@GDNode = null
    var stringUtil_pGD@NODE_ID@GDNode = null
    var tsUtil_pGD@NODE_ID@GDNode = null
    var basicColorUtil_pGD@NODE_ID@GDNode = null
    var virtualKeyboardEventHandler_pGD@NODE_ID@GDNode = null
    var smallBasicColorCacheFactory_pGD@NODE_ID@GDNode = null
    var gameTickTimeDelayHelper_pGD@NODE_ID@GDNode = null
    var gameGlobalsFactory_pGD@NODE_ID@GDNode = null
    var gdStrings_pGD@NODE_ID@GDNode = null
    var gdBehaviorUtil_pGD@NODE_ID@GDNode = null
    var abeClientInformation_pGD@NODE_ID@GDNode = null
    var gdUtil_pGD@NODE_ID@GDNode = null
    var gameGlobals_pGD@NODE_ID@GDNode = null
    var gdExtensionGDNodes_pGD@NODE_ID@GDNode = null
    var globalResources_pGD@NODE_ID@GDNode = null
    var gdGlobalsObjectsFactory_pGD@NODE_ID@GDNode = null
    var globals_pGD@NODE_ID@GDNode = null
    var gdObjectsFactory_pGD@NODE_ID@GDNode = null
    var imageResources_pGD@NODE_ID@GDNode = null
    var resources_pGD@NODE_ID@GDNode = null
    var scale_pGD@NODE_ID@GDNode = 0.0
    var ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode = "B: Action nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ type=ScalableCapability::ScalableBehavior::SetValue parameters=</xsl:text><xsl:value-of select="$arg0"/><xsl:text>,</xsl:text><xsl:value-of select="$arg1"/><xsl:text>,=,58 / 100,"
    
    func jfields_GD@NODE_ID@GDNode():
        self.nullUtil_pGD@NODE_ID@GDNode = NullUtil.getInstance_0()
        self.arrayUtil_pGD@NODE_ID@GDNode = ArrayUtil.getInstance_0()
        self.stringUtil_pGD@NODE_ID@GDNode = StringUtil.getInstance_0()
        self.tsUtil_pGD@NODE_ID@GDNode = TsUtil.getInstance_0()
        self.basicColorUtil_pGD@NODE_ID@GDNode = BasicColorUtil.getInstance_0()
        self.virtualKeyboardEventHandler_pGD@NODE_ID@GDNode = VirtualKeyboardEventHandler.getInstance_0()
        self.smallBasicColorCacheFactory_pGD@NODE_ID@GDNode = SmallBasicColorCacheFactory.getInstance_0()
        self.gameTickTimeDelayHelper_pGD@NODE_ID@GDNode = GameTickTimeDelayHelperFactory.getInstance_0()
        self.gameGlobalsFactory_pGD@NODE_ID@GDNode = GameGlobalsFactory.getInstance_0()
        self.gdStrings_pGD@NODE_ID@GDNode = GDStrings.getInstance_0()
        self.gdBehaviorUtil_pGD@NODE_ID@GDNode = GDBehaviorUtil.getInstance_0()
        self.abeClientInformation_pGD@NODE_ID@GDNode = GDGameSoftwareInfo.jget_TEMP_HACK_CLIENT_INFORMATION()
        self.gdUtil_pGD@NODE_ID@GDNode = GDUtil.getInstance_0()
        self.gameGlobals_pGD@NODE_ID@GDNode = GDGameGlobals.getInstance_0()
        self.gdExtensionGDNodes_pGD@NODE_ID@GDNode = GDExtensionGDNodes.getInstance_0()
        self.globalResources_pGD@NODE_ID@GDNode = GDGlobalsGDResources.getInstance_0()
        self.gdGlobalsObjectsFactory_pGD@NODE_ID@GDNode = GDGlobalsGDObjectsFactory.getInstance_0()
        self.globals_pGD@NODE_ID@GDNode = GD0SpecialAnimationGlobals.getInstance_0()
        self.gdObjectsFactory_pGD@NODE_ID@GDNode = GD0GDObjectsFactory.getInstance_0()
        self.imageResources_pGD@NODE_ID@GDNode = GD0SpecialAnimationImageResources.getInstance_0()
        self.resources_pGD@NODE_ID@GDNode = GD0SpecialAnimationGDResources.getInstance_0()
        self.scale_pGD@NODE_ID@GDNode = GD0LayoutUtil.getInstance_0().scale
        return self
    
    func jinit_GD@NODE_ID@GDNode_0():
        super.jinit_GDNode_1(@NODE_ID@)
        self.jfields_GD@NODE_ID@GDNode()
        if JThrowable.any_pending and JThrowable.pending != null: return self
        return self
    
    func process_0():
        super.processStats_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        while true:
            var size = self.globals_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayerList.size_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            var </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer = null
            var </xsl:text><xsl:value-of select="$arg0"/><xsl:text> = null
            if true:
                var index = 0
                while (index &lt; size):
                    </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer = self.globals_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayerList.get_1(index)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    </xsl:text><xsl:value-of select="$arg0"/><xsl:text> = </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer.gdObject
                    </xsl:text><xsl:value-of select="$arg0"/><xsl:text>.scaleY = J.jtofloat((J.jdiv(58, 100)))
                    </xsl:text><xsl:value-of select="$arg0"/><xsl:text>.scaleX = </xsl:text><xsl:value-of select="$arg0"/><xsl:text>.scaleY
                    </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer.setScalable_0()
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer.updateGDObject_1(self.gdUtil_pGD@NODE_ID@GDNode.globalsGameTickTimeDelayHelper.timeDelta)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    index = J.jint(index + 1)
            if JThrowable.any_pending and JThrowable.pending != null: break
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            self.logUtil.put_4((J.jstrs(self.commonStrings.EXCEPTION_LABEL) + J.jstrs(self.ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode)), self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    
    func processIndex_1(index):
        super.processStats_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        while true:
            var </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer = self.globals_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayerList.get_1(index)
            if JThrowable.any_pending and JThrowable.pending != null: break
            var </xsl:text><xsl:value-of select="$arg0"/><xsl:text> = </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer.gdObject
            </xsl:text><xsl:value-of select="$arg0"/><xsl:text>.scaleY = J.jtofloat((J.jdiv(58, 100)))
            </xsl:text><xsl:value-of select="$arg0"/><xsl:text>.scaleX = </xsl:text><xsl:value-of select="$arg0"/><xsl:text>.scaleY
            </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer.setScalable_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer.updateGDObject_1(self.gdUtil_pGD@NODE_ID@GDNode.globalsGameTickTimeDelayHelper.timeDelta)
            if JThrowable.any_pending and JThrowable.pending != null: break
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            self.logUtil.put_4((J.jstrs(self.commonStrings.EXCEPTION_LABEL) + J.jstrs(self.ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode)), self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    
    func processMotion_2(motionGestureEvent, lastMotionGestureInput):
        super.processMotionStats_1(motionGestureEvent)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return process_0()
    
    func processGD_1(gameLayerArray):
        super.processGDStats_1(gameLayerArray)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        while true:
            var </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer = gameLayerArray[8]
            var </xsl:text><xsl:value-of select="$arg0"/><xsl:text> = </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer.gdObject
            </xsl:text><xsl:value-of select="$arg0"/><xsl:text>.scaleY = J.jtofloat((J.jdiv(58, 100)))
            </xsl:text><xsl:value-of select="$arg0"/><xsl:text>.scaleX = </xsl:text><xsl:value-of select="$arg0"/><xsl:text>.scaleY
            </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer.setScalable_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer.updateGDObject_1(self.gdUtil_pGD@NODE_ID@GDNode.globalsGameTickTimeDelayHelper.timeDelta)
            if JThrowable.any_pending and JThrowable.pending != null: break
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            self.logUtil.put_4((J.jstrs(self.commonStrings.EXCEPTION_LABEL) + J.jstrs(self.ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode)), self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    
    func processGDGameLayer_3(gameLayer, x, y):
        var gdObject = gameLayer.gdObject
        processGDObject_3(gdObject, x, y)
        if JThrowable.any_pending and JThrowable.pending != null: return
    
    func processGDObject_3(gdObject, x, y):
        JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
        return
</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="actions56">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:variable name="arg0" select="translate(normalize-space(parameters[1]),'&quot;','')"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>class GD@NODE_ID@GDNode extends GDNode:
    const jinterfaces_GD@NODE_ID@GDNode = " "
    const jclassname_GD@NODE_ID@GDNode = "org.allbinary.game.canvas.node.action.GD@NODE_ID@GDNode"
    var jouter = null
    static func jnew(o):
        var r = GD@NODE_ID@GDNode.new()
        r.jouter = o
        return r
    var nullUtil_pGD@NODE_ID@GDNode = null
    var arrayUtil_pGD@NODE_ID@GDNode = null
    var stringUtil_pGD@NODE_ID@GDNode = null
    var tsUtil_pGD@NODE_ID@GDNode = null
    var basicColorUtil_pGD@NODE_ID@GDNode = null
    var virtualKeyboardEventHandler_pGD@NODE_ID@GDNode = null
    var smallBasicColorCacheFactory_pGD@NODE_ID@GDNode = null
    var gameTickTimeDelayHelper_pGD@NODE_ID@GDNode = null
    var gameGlobalsFactory_pGD@NODE_ID@GDNode = null
    var gdStrings_pGD@NODE_ID@GDNode = null
    var gdBehaviorUtil_pGD@NODE_ID@GDNode = null
    var abeClientInformation_pGD@NODE_ID@GDNode = null
    var gdUtil_pGD@NODE_ID@GDNode = null
    var gameGlobals_pGD@NODE_ID@GDNode = null
    var gdExtensionGDNodes_pGD@NODE_ID@GDNode = null
    var globalResources_pGD@NODE_ID@GDNode = null
    var gdGlobalsObjectsFactory_pGD@NODE_ID@GDNode = null
    var globals_pGD@NODE_ID@GDNode = null
    var gdObjectsFactory_pGD@NODE_ID@GDNode = null
    var imageResources_pGD@NODE_ID@GDNode = null
    var resources_pGD@NODE_ID@GDNode = null
    var scale_pGD@NODE_ID@GDNode = 0.0
    var ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode = "B: Action nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ type=SetY parameters=</xsl:text><xsl:value-of select="$arg0"/><xsl:text>,=,(</xsl:text><xsl:value-of select="$arg0"/><xsl:text>.Y() - 362 - 156 - 444) + this.gdUtil.SceneWindowHeight(),"
    
    func jfields_GD@NODE_ID@GDNode():
        self.nullUtil_pGD@NODE_ID@GDNode = NullUtil.getInstance_0()
        self.arrayUtil_pGD@NODE_ID@GDNode = ArrayUtil.getInstance_0()
        self.stringUtil_pGD@NODE_ID@GDNode = StringUtil.getInstance_0()
        self.tsUtil_pGD@NODE_ID@GDNode = TsUtil.getInstance_0()
        self.basicColorUtil_pGD@NODE_ID@GDNode = BasicColorUtil.getInstance_0()
        self.virtualKeyboardEventHandler_pGD@NODE_ID@GDNode = VirtualKeyboardEventHandler.getInstance_0()
        self.smallBasicColorCacheFactory_pGD@NODE_ID@GDNode = SmallBasicColorCacheFactory.getInstance_0()
        self.gameTickTimeDelayHelper_pGD@NODE_ID@GDNode = GameTickTimeDelayHelperFactory.getInstance_0()
        self.gameGlobalsFactory_pGD@NODE_ID@GDNode = GameGlobalsFactory.getInstance_0()
        self.gdStrings_pGD@NODE_ID@GDNode = GDStrings.getInstance_0()
        self.gdBehaviorUtil_pGD@NODE_ID@GDNode = GDBehaviorUtil.getInstance_0()
        self.abeClientInformation_pGD@NODE_ID@GDNode = GDGameSoftwareInfo.jget_TEMP_HACK_CLIENT_INFORMATION()
        self.gdUtil_pGD@NODE_ID@GDNode = GDUtil.getInstance_0()
        self.gameGlobals_pGD@NODE_ID@GDNode = GDGameGlobals.getInstance_0()
        self.gdExtensionGDNodes_pGD@NODE_ID@GDNode = GDExtensionGDNodes.getInstance_0()
        self.globalResources_pGD@NODE_ID@GDNode = GDGlobalsGDResources.getInstance_0()
        self.gdGlobalsObjectsFactory_pGD@NODE_ID@GDNode = GDGlobalsGDObjectsFactory.getInstance_0()
        self.globals_pGD@NODE_ID@GDNode = GD0SpecialAnimationGlobals.getInstance_0()
        self.gdObjectsFactory_pGD@NODE_ID@GDNode = GD0GDObjectsFactory.getInstance_0()
        self.imageResources_pGD@NODE_ID@GDNode = GD0SpecialAnimationImageResources.getInstance_0()
        self.resources_pGD@NODE_ID@GDNode = GD0SpecialAnimationGDResources.getInstance_0()
        self.scale_pGD@NODE_ID@GDNode = GD0LayoutUtil.getInstance_0().scale
        return self
    
    func jinit_GD@NODE_ID@GDNode_0():
        super.jinit_GDNode_1(@NODE_ID@)
        self.jfields_GD@NODE_ID@GDNode()
        if JThrowable.any_pending and JThrowable.pending != null: return self
        return self
    
    func process_0():
        var result = true
        while true:
            var gameLayerArray = self.gameGlobals_pGD@NODE_ID@GDNode.tempGameLayerArray
            var </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayerList = self.globals_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayerList
            var size2 = </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayerList.size_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            var </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer = null
            var </xsl:text><xsl:value-of select="$arg0"/><xsl:text> = null
            if true:
                var index2 = 0
                while (index2 &lt; size2):
                    </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer = </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayerList.get_1(index2)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    </xsl:text><xsl:value-of select="$arg0"/><xsl:text> = </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer.gdObject
                    </xsl:text><xsl:value-of select="$arg0"/><xsl:text>.setY_1_int((((int(((((int((((int((((int(</xsl:text><xsl:value-of select="$arg0"/><xsl:text>.Y_0() - 362) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000) - 156) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000) - 444) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000)) + self.gdUtil_pGD@NODE_ID@GDNode.SceneWindowHeight_0()) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000))
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer.updatePosition_0()
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    index2 = J.jint(index2 + 1)
            if JThrowable.any_pending and JThrowable.pending != null: break
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            self.logUtil.put_4((J.jstrs(self.commonStrings.EXCEPTION_LABEL) + J.jstrs(self.ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode)), self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return result
    
    func processMotion_2(motionGestureEvent, lastMotionGestureInput):
        super.processMotionStats_1(motionGestureEvent)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return process_0()
    
    func processGD_1(gameLayerArray):
        while true:
            var </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer = gameLayerArray[19]
            var </xsl:text><xsl:value-of select="$arg0"/><xsl:text> = </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer.gdObject
            </xsl:text><xsl:value-of select="$arg0"/><xsl:text>.setY_1_int((((int(((((int((((int((((int(</xsl:text><xsl:value-of select="$arg0"/><xsl:text>.Y_0() - 362) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000) - 156) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000) - 444) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000)) + self.gdUtil_pGD@NODE_ID@GDNode.SceneWindowHeight_0()) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000))
            if JThrowable.any_pending and JThrowable.pending != null: break
            </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer.updatePosition_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            self.logUtil.put_4((J.jstrs(self.commonStrings.EXCEPTION_LABEL) + J.jstrs(self.ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode)), self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    
    func processGDGameLayer_3(gameLayer, x, y):
        var gdObject = gameLayer.gdObject
        processGDObject_3(gdObject, x, y)
        if JThrowable.any_pending and JThrowable.pending != null: return
    
    func processGDObject_3(gdObject, x, y):
        gdObject.setY_1_int(y)
        if JThrowable.any_pending and JThrowable.pending != null: return
</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="actions57">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:variable name="arg0" select="translate(normalize-space(parameters[1]),'&quot;','')"/><xsl:variable name="arg1" select="translate(normalize-space(parameters[2]),'&quot;','')"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>class GD@NODE_ID@GDNode extends GDNode:
    const jinterfaces_GD@NODE_ID@GDNode = " "
    const jclassname_GD@NODE_ID@GDNode = "org.allbinary.game.canvas.node.action.GD@NODE_ID@GDNode"
    var jouter = null
    static func jnew(o):
        var r = GD@NODE_ID@GDNode.new()
        r.jouter = o
        return r
    var nullUtil_pGD@NODE_ID@GDNode = null
    var arrayUtil_pGD@NODE_ID@GDNode = null
    var stringUtil_pGD@NODE_ID@GDNode = null
    var tsUtil_pGD@NODE_ID@GDNode = null
    var basicColorUtil_pGD@NODE_ID@GDNode = null
    var virtualKeyboardEventHandler_pGD@NODE_ID@GDNode = null
    var smallBasicColorCacheFactory_pGD@NODE_ID@GDNode = null
    var gameTickTimeDelayHelper_pGD@NODE_ID@GDNode = null
    var gameGlobalsFactory_pGD@NODE_ID@GDNode = null
    var gdStrings_pGD@NODE_ID@GDNode = null
    var gdBehaviorUtil_pGD@NODE_ID@GDNode = null
    var abeClientInformation_pGD@NODE_ID@GDNode = null
    var gdUtil_pGD@NODE_ID@GDNode = null
    var gameGlobals_pGD@NODE_ID@GDNode = null
    var gdExtensionGDNodes_pGD@NODE_ID@GDNode = null
    var globalResources_pGD@NODE_ID@GDNode = null
    var gdGlobalsObjectsFactory_pGD@NODE_ID@GDNode = null
    var globals_pGD@NODE_ID@GDNode = null
    var gdObjectsFactory_pGD@NODE_ID@GDNode = null
    var imageResources_pGD@NODE_ID@GDNode = null
    var resources_pGD@NODE_ID@GDNode = null
    var scale_pGD@NODE_ID@GDNode = 0.0
    var ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode = "B: Action nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ type=ScalableCapability::ScalableBehavior::SetValue parameters=</xsl:text><xsl:value-of select="$arg0"/><xsl:text>,</xsl:text><xsl:value-of select="$arg1"/><xsl:text>,=,116 / 100,"
    
    func jfields_GD@NODE_ID@GDNode():
        self.nullUtil_pGD@NODE_ID@GDNode = NullUtil.getInstance_0()
        self.arrayUtil_pGD@NODE_ID@GDNode = ArrayUtil.getInstance_0()
        self.stringUtil_pGD@NODE_ID@GDNode = StringUtil.getInstance_0()
        self.tsUtil_pGD@NODE_ID@GDNode = TsUtil.getInstance_0()
        self.basicColorUtil_pGD@NODE_ID@GDNode = BasicColorUtil.getInstance_0()
        self.virtualKeyboardEventHandler_pGD@NODE_ID@GDNode = VirtualKeyboardEventHandler.getInstance_0()
        self.smallBasicColorCacheFactory_pGD@NODE_ID@GDNode = SmallBasicColorCacheFactory.getInstance_0()
        self.gameTickTimeDelayHelper_pGD@NODE_ID@GDNode = GameTickTimeDelayHelperFactory.getInstance_0()
        self.gameGlobalsFactory_pGD@NODE_ID@GDNode = GameGlobalsFactory.getInstance_0()
        self.gdStrings_pGD@NODE_ID@GDNode = GDStrings.getInstance_0()
        self.gdBehaviorUtil_pGD@NODE_ID@GDNode = GDBehaviorUtil.getInstance_0()
        self.abeClientInformation_pGD@NODE_ID@GDNode = GDGameSoftwareInfo.jget_TEMP_HACK_CLIENT_INFORMATION()
        self.gdUtil_pGD@NODE_ID@GDNode = GDUtil.getInstance_0()
        self.gameGlobals_pGD@NODE_ID@GDNode = GDGameGlobals.getInstance_0()
        self.gdExtensionGDNodes_pGD@NODE_ID@GDNode = GDExtensionGDNodes.getInstance_0()
        self.globalResources_pGD@NODE_ID@GDNode = GDGlobalsGDResources.getInstance_0()
        self.gdGlobalsObjectsFactory_pGD@NODE_ID@GDNode = GDGlobalsGDObjectsFactory.getInstance_0()
        self.globals_pGD@NODE_ID@GDNode = GD0SpecialAnimationGlobals.getInstance_0()
        self.gdObjectsFactory_pGD@NODE_ID@GDNode = GD0GDObjectsFactory.getInstance_0()
        self.imageResources_pGD@NODE_ID@GDNode = GD0SpecialAnimationImageResources.getInstance_0()
        self.resources_pGD@NODE_ID@GDNode = GD0SpecialAnimationGDResources.getInstance_0()
        self.scale_pGD@NODE_ID@GDNode = GD0LayoutUtil.getInstance_0().scale
        return self
    
    func jinit_GD@NODE_ID@GDNode_0():
        super.jinit_GDNode_1(@NODE_ID@)
        self.jfields_GD@NODE_ID@GDNode()
        if JThrowable.any_pending and JThrowable.pending != null: return self
        return self
    
    func process_0():
        super.processStats_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        while true:
            var size = self.globals_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayerList.size_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            var </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer = null
            var </xsl:text><xsl:value-of select="$arg0"/><xsl:text> = null
            if true:
                var index = 0
                while (index &lt; size):
                    </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer = self.globals_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayerList.get_1(index)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    </xsl:text><xsl:value-of select="$arg0"/><xsl:text> = </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer.gdObject
                    </xsl:text><xsl:value-of select="$arg0"/><xsl:text>.scaleY = J.jtofloat((J.jdiv(116, 100)))
                    </xsl:text><xsl:value-of select="$arg0"/><xsl:text>.scaleX = </xsl:text><xsl:value-of select="$arg0"/><xsl:text>.scaleY
                    </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer.setScalable_0()
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer.updateGDObject_1(self.gdUtil_pGD@NODE_ID@GDNode.globalsGameTickTimeDelayHelper.timeDelta)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    index = J.jint(index + 1)
            if JThrowable.any_pending and JThrowable.pending != null: break
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            self.logUtil.put_4((J.jstrs(self.commonStrings.EXCEPTION_LABEL) + J.jstrs(self.ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode)), self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    
    func processIndex_1(index):
        super.processStats_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        while true:
            var </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer = self.globals_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayerList.get_1(index)
            if JThrowable.any_pending and JThrowable.pending != null: break
            var </xsl:text><xsl:value-of select="$arg0"/><xsl:text> = </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer.gdObject
            </xsl:text><xsl:value-of select="$arg0"/><xsl:text>.scaleY = J.jtofloat((J.jdiv(116, 100)))
            </xsl:text><xsl:value-of select="$arg0"/><xsl:text>.scaleX = </xsl:text><xsl:value-of select="$arg0"/><xsl:text>.scaleY
            </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer.setScalable_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer.updateGDObject_1(self.gdUtil_pGD@NODE_ID@GDNode.globalsGameTickTimeDelayHelper.timeDelta)
            if JThrowable.any_pending and JThrowable.pending != null: break
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            self.logUtil.put_4((J.jstrs(self.commonStrings.EXCEPTION_LABEL) + J.jstrs(self.ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode)), self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    
    func processMotion_2(motionGestureEvent, lastMotionGestureInput):
        super.processMotionStats_1(motionGestureEvent)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return process_0()
    
    func processGD_1(gameLayerArray):
        super.processGDStats_1(gameLayerArray)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        while true:
            var </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer = gameLayerArray[8]
            var </xsl:text><xsl:value-of select="$arg0"/><xsl:text> = </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer.gdObject
            </xsl:text><xsl:value-of select="$arg0"/><xsl:text>.scaleY = J.jtofloat((J.jdiv(116, 100)))
            </xsl:text><xsl:value-of select="$arg0"/><xsl:text>.scaleX = </xsl:text><xsl:value-of select="$arg0"/><xsl:text>.scaleY
            </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer.setScalable_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer.updateGDObject_1(self.gdUtil_pGD@NODE_ID@GDNode.globalsGameTickTimeDelayHelper.timeDelta)
            if JThrowable.any_pending and JThrowable.pending != null: break
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            self.logUtil.put_4((J.jstrs(self.commonStrings.EXCEPTION_LABEL) + J.jstrs(self.ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode)), self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    
    func processGDGameLayer_3(gameLayer, x, y):
        var gdObject = gameLayer.gdObject
        processGDObject_3(gdObject, x, y)
        if JThrowable.any_pending and JThrowable.pending != null: return
    
    func processGDObject_3(gdObject, x, y):
        JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
        return
</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="actions58">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:variable name="arg0" select="translate(normalize-space(parameters[1]),'&quot;','')"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>class GD@NODE_ID@GDNode extends GDNode:
    const jinterfaces_GD@NODE_ID@GDNode = " "
    const jclassname_GD@NODE_ID@GDNode = "org.allbinary.game.canvas.node.action.GD@NODE_ID@GDNode"
    var jouter = null
    static func jnew(o):
        var r = GD@NODE_ID@GDNode.new()
        r.jouter = o
        return r
    var nullUtil_pGD@NODE_ID@GDNode = null
    var arrayUtil_pGD@NODE_ID@GDNode = null
    var stringUtil_pGD@NODE_ID@GDNode = null
    var tsUtil_pGD@NODE_ID@GDNode = null
    var basicColorUtil_pGD@NODE_ID@GDNode = null
    var virtualKeyboardEventHandler_pGD@NODE_ID@GDNode = null
    var smallBasicColorCacheFactory_pGD@NODE_ID@GDNode = null
    var gameTickTimeDelayHelper_pGD@NODE_ID@GDNode = null
    var gameGlobalsFactory_pGD@NODE_ID@GDNode = null
    var gdStrings_pGD@NODE_ID@GDNode = null
    var gdBehaviorUtil_pGD@NODE_ID@GDNode = null
    var abeClientInformation_pGD@NODE_ID@GDNode = null
    var gdUtil_pGD@NODE_ID@GDNode = null
    var gameGlobals_pGD@NODE_ID@GDNode = null
    var gdExtensionGDNodes_pGD@NODE_ID@GDNode = null
    var globalResources_pGD@NODE_ID@GDNode = null
    var gdGlobalsObjectsFactory_pGD@NODE_ID@GDNode = null
    var globals_pGD@NODE_ID@GDNode = null
    var gdObjectsFactory_pGD@NODE_ID@GDNode = null
    var imageResources_pGD@NODE_ID@GDNode = null
    var resources_pGD@NODE_ID@GDNode = null
    var scale_pGD@NODE_ID@GDNode = 0.0
    var ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode = "B: Action nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ type=SetY parameters=</xsl:text><xsl:value-of select="$arg0"/><xsl:text>,=,(</xsl:text><xsl:value-of select="$arg0"/><xsl:text>.Y() - 362 - 156 - 30) + this.gdUtil.SceneWindowHeight(),"
    
    func jfields_GD@NODE_ID@GDNode():
        self.nullUtil_pGD@NODE_ID@GDNode = NullUtil.getInstance_0()
        self.arrayUtil_pGD@NODE_ID@GDNode = ArrayUtil.getInstance_0()
        self.stringUtil_pGD@NODE_ID@GDNode = StringUtil.getInstance_0()
        self.tsUtil_pGD@NODE_ID@GDNode = TsUtil.getInstance_0()
        self.basicColorUtil_pGD@NODE_ID@GDNode = BasicColorUtil.getInstance_0()
        self.virtualKeyboardEventHandler_pGD@NODE_ID@GDNode = VirtualKeyboardEventHandler.getInstance_0()
        self.smallBasicColorCacheFactory_pGD@NODE_ID@GDNode = SmallBasicColorCacheFactory.getInstance_0()
        self.gameTickTimeDelayHelper_pGD@NODE_ID@GDNode = GameTickTimeDelayHelperFactory.getInstance_0()
        self.gameGlobalsFactory_pGD@NODE_ID@GDNode = GameGlobalsFactory.getInstance_0()
        self.gdStrings_pGD@NODE_ID@GDNode = GDStrings.getInstance_0()
        self.gdBehaviorUtil_pGD@NODE_ID@GDNode = GDBehaviorUtil.getInstance_0()
        self.abeClientInformation_pGD@NODE_ID@GDNode = GDGameSoftwareInfo.jget_TEMP_HACK_CLIENT_INFORMATION()
        self.gdUtil_pGD@NODE_ID@GDNode = GDUtil.getInstance_0()
        self.gameGlobals_pGD@NODE_ID@GDNode = GDGameGlobals.getInstance_0()
        self.gdExtensionGDNodes_pGD@NODE_ID@GDNode = GDExtensionGDNodes.getInstance_0()
        self.globalResources_pGD@NODE_ID@GDNode = GDGlobalsGDResources.getInstance_0()
        self.gdGlobalsObjectsFactory_pGD@NODE_ID@GDNode = GDGlobalsGDObjectsFactory.getInstance_0()
        self.globals_pGD@NODE_ID@GDNode = GD0SpecialAnimationGlobals.getInstance_0()
        self.gdObjectsFactory_pGD@NODE_ID@GDNode = GD0GDObjectsFactory.getInstance_0()
        self.imageResources_pGD@NODE_ID@GDNode = GD0SpecialAnimationImageResources.getInstance_0()
        self.resources_pGD@NODE_ID@GDNode = GD0SpecialAnimationGDResources.getInstance_0()
        self.scale_pGD@NODE_ID@GDNode = GD0LayoutUtil.getInstance_0().scale
        return self
    
    func jinit_GD@NODE_ID@GDNode_0():
        super.jinit_GDNode_1(@NODE_ID@)
        self.jfields_GD@NODE_ID@GDNode()
        if JThrowable.any_pending and JThrowable.pending != null: return self
        return self
    
    func process_0():
        var result = true
        while true:
            var gameLayerArray = self.gameGlobals_pGD@NODE_ID@GDNode.tempGameLayerArray
            var </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayerList = self.globals_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayerList
            var size2 = </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayerList.size_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            var </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer = null
            var </xsl:text><xsl:value-of select="$arg0"/><xsl:text> = null
            if true:
                var index2 = 0
                while (index2 &lt; size2):
                    </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer = </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayerList.get_1(index2)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    </xsl:text><xsl:value-of select="$arg0"/><xsl:text> = </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer.gdObject
                    </xsl:text><xsl:value-of select="$arg0"/><xsl:text>.setY_1_int((((int(((((int((((int((((int(</xsl:text><xsl:value-of select="$arg0"/><xsl:text>.Y_0() - 362) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000) - 156) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000) - 30) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000)) + self.gdUtil_pGD@NODE_ID@GDNode.SceneWindowHeight_0()) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000))
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer.updatePosition_0()
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    index2 = J.jint(index2 + 1)
            if JThrowable.any_pending and JThrowable.pending != null: break
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            self.logUtil.put_4((J.jstrs(self.commonStrings.EXCEPTION_LABEL) + J.jstrs(self.ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode)), self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return result
    
    func processMotion_2(motionGestureEvent, lastMotionGestureInput):
        super.processMotionStats_1(motionGestureEvent)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return process_0()
    
    func processGD_1(gameLayerArray):
        while true:
            var </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer = gameLayerArray[19]
            var </xsl:text><xsl:value-of select="$arg0"/><xsl:text> = </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer.gdObject
            </xsl:text><xsl:value-of select="$arg0"/><xsl:text>.setY_1_int((((int(((((int((((int((((int(</xsl:text><xsl:value-of select="$arg0"/><xsl:text>.Y_0() - 362) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000) - 156) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000) - 30) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000)) + self.gdUtil_pGD@NODE_ID@GDNode.SceneWindowHeight_0()) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000))
            if JThrowable.any_pending and JThrowable.pending != null: break
            </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer.updatePosition_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            self.logUtil.put_4((J.jstrs(self.commonStrings.EXCEPTION_LABEL) + J.jstrs(self.ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode)), self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    
    func processGDGameLayer_3(gameLayer, x, y):
        var gdObject = gameLayer.gdObject
        processGDObject_3(gdObject, x, y)
        if JThrowable.any_pending and JThrowable.pending != null: return
    
    func processGDObject_3(gdObject, x, y):
        gdObject.setY_1_int(y)
        if JThrowable.any_pending and JThrowable.pending != null: return
</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="actions59">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:variable name="arg0" select="translate(normalize-space(parameters[2]),'&quot;','')"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>class GD@NODE_ID@GDNode extends GDNode:
    const jinterfaces_GD@NODE_ID@GDNode = " "
    const jclassname_GD@NODE_ID@GDNode = "org.allbinary.game.canvas.node.action.GD@NODE_ID@GDNode"
    var jouter = null
    static func jnew(o):
        var r = GD@NODE_ID@GDNode.new()
        r.jouter = o
        return r
    var nullUtil_pGD@NODE_ID@GDNode = null
    var arrayUtil_pGD@NODE_ID@GDNode = null
    var stringUtil_pGD@NODE_ID@GDNode = null
    var tsUtil_pGD@NODE_ID@GDNode = null
    var basicColorUtil_pGD@NODE_ID@GDNode = null
    var virtualKeyboardEventHandler_pGD@NODE_ID@GDNode = null
    var smallBasicColorCacheFactory_pGD@NODE_ID@GDNode = null
    var gameTickTimeDelayHelper_pGD@NODE_ID@GDNode = null
    var gameGlobalsFactory_pGD@NODE_ID@GDNode = null
    var gdStrings_pGD@NODE_ID@GDNode = null
    var gdBehaviorUtil_pGD@NODE_ID@GDNode = null
    var abeClientInformation_pGD@NODE_ID@GDNode = null
    var gdUtil_pGD@NODE_ID@GDNode = null
    var gameGlobals_pGD@NODE_ID@GDNode = null
    var gdExtensionGDNodes_pGD@NODE_ID@GDNode = null
    var globalResources_pGD@NODE_ID@GDNode = null
    var gdGlobalsObjectsFactory_pGD@NODE_ID@GDNode = null
    var globals_pGD@NODE_ID@GDNode = null
    var gdObjectsFactory_pGD@NODE_ID@GDNode = null
    var imageResources_pGD@NODE_ID@GDNode = null
    var resources_pGD@NODE_ID@GDNode = null
    var scale_pGD@NODE_ID@GDNode = 0.0
    var ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode = "B: Action nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ type=Create parameters=,</xsl:text><xsl:value-of select="$arg0"/><xsl:text>,this.gdUtil.Variable(this.globals.invader1Count) * 64,24,,"
    var createdGameLayer_pGD@NODE_ID@GDNode = null
    
    func jfields_GD@NODE_ID@GDNode():
        self.nullUtil_pGD@NODE_ID@GDNode = NullUtil.getInstance_0()
        self.arrayUtil_pGD@NODE_ID@GDNode = ArrayUtil.getInstance_0()
        self.stringUtil_pGD@NODE_ID@GDNode = StringUtil.getInstance_0()
        self.tsUtil_pGD@NODE_ID@GDNode = TsUtil.getInstance_0()
        self.basicColorUtil_pGD@NODE_ID@GDNode = BasicColorUtil.getInstance_0()
        self.virtualKeyboardEventHandler_pGD@NODE_ID@GDNode = VirtualKeyboardEventHandler.getInstance_0()
        self.smallBasicColorCacheFactory_pGD@NODE_ID@GDNode = SmallBasicColorCacheFactory.getInstance_0()
        self.gameTickTimeDelayHelper_pGD@NODE_ID@GDNode = GameTickTimeDelayHelperFactory.getInstance_0()
        self.gameGlobalsFactory_pGD@NODE_ID@GDNode = GameGlobalsFactory.getInstance_0()
        self.gdStrings_pGD@NODE_ID@GDNode = GDStrings.getInstance_0()
        self.gdBehaviorUtil_pGD@NODE_ID@GDNode = GDBehaviorUtil.getInstance_0()
        self.abeClientInformation_pGD@NODE_ID@GDNode = GDGameSoftwareInfo.jget_TEMP_HACK_CLIENT_INFORMATION()
        self.gdUtil_pGD@NODE_ID@GDNode = GDUtil.getInstance_0()
        self.gameGlobals_pGD@NODE_ID@GDNode = GDGameGlobals.getInstance_0()
        self.gdExtensionGDNodes_pGD@NODE_ID@GDNode = GDExtensionGDNodes.getInstance_0()
        self.globalResources_pGD@NODE_ID@GDNode = GDGlobalsGDResources.getInstance_0()
        self.gdGlobalsObjectsFactory_pGD@NODE_ID@GDNode = GDGlobalsGDObjectsFactory.getInstance_0()
        self.globals_pGD@NODE_ID@GDNode = GD0SpecialAnimationGlobals.getInstance_0()
        self.gdObjectsFactory_pGD@NODE_ID@GDNode = GD0GDObjectsFactory.getInstance_0()
        self.imageResources_pGD@NODE_ID@GDNode = GD0SpecialAnimationImageResources.getInstance_0()
        self.resources_pGD@NODE_ID@GDNode = GD0SpecialAnimationGDResources.getInstance_0()
        self.scale_pGD@NODE_ID@GDNode = GD0LayoutUtil.getInstance_0().scale
        self.createdGameLayer_pGD@NODE_ID@GDNode = CollidableDestroyableDamageableLayer.getNullInstance_0()
        return self
    
    func jinit_GD@NODE_ID@GDNode_0():
        super.jinit_GDNode_1(@NODE_ID@)
        self.jfields_GD@NODE_ID@GDNode()
        if JThrowable.any_pending and JThrowable.pending != null: return self
        return self
    
    func process_0():
        super.processStats_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        var gameLayerArray = self.gameGlobals_pGD@NODE_ID@GDNode.tempGameLayerArray
        var </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayerList = self.globals_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayerList
        var </xsl:text><xsl:value-of select="$arg0"/><xsl:text> = self.gdObjectsFactory_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDObjectFactory.get_3(((self.imageResources_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text>Height_1(0))), ((self.imageResources_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text>Height_1(0))), self.globals_pGD@NODE_ID@GDNode.INVADER1_OBJECT_NAME)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        </xsl:text><xsl:value-of select="$arg0"/><xsl:text>.set_4(self.stringUtil_pGD@NODE_ID@GDNode.EMPTY_STRING, (self.gdUtil_pGD@NODE_ID@GDNode.Variable_1_int(self.globals_pGD@NODE_ID@GDNode.invader1Count) * 64), 24, 6)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        processCreateWithGDObject_1(</xsl:text><xsl:value-of select="$arg0"/><xsl:text>)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        processEnd_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    
    func processCreate_0():
        super.processStats_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        var gameLayerArray = self.gameGlobals_pGD@NODE_ID@GDNode.tempGameLayerArray
        var </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayerList = self.globals_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayerList
        var </xsl:text><xsl:value-of select="$arg0"/><xsl:text> = self.gdObjectsFactory_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDObjectFactory.get_3(((self.imageResources_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text>Height_1(0))), ((self.imageResources_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text>Height_1(0))), self.globals_pGD@NODE_ID@GDNode.INVADER1_OBJECT_NAME)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        </xsl:text><xsl:value-of select="$arg0"/><xsl:text>.set_4(self.stringUtil_pGD@NODE_ID@GDNode.EMPTY_STRING, (self.gdUtil_pGD@NODE_ID@GDNode.Variable_1_int(self.globals_pGD@NODE_ID@GDNode.invader1Count) * 64), 24, 6)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        processCreateWithGDObject_1(</xsl:text><xsl:value-of select="$arg0"/><xsl:text>)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    
    func processCreateWithGDObject_1(gdObject):
        super.processCreateStats_1(gdObject)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        var stringBuilder = StringMaker.new().jinit_StringMaker_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        var </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer = null
        if (self.globals_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text>CacheGDGameLayerList.size_0() &lt; 1):
            if (self.gameGlobals_pGD@NODE_ID@GDNode.creationIndex[4] == Integer.MAX_VALUE):
                self.gameGlobals_pGD@NODE_ID@GDNode.creationIndex[4] = 0
            </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer = self.resources_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayerFactory.create_6(0, J.d_toString_0(stringBuilder.append_1(self.globals_pGD@NODE_ID@GDNode.INVADER1_OBJECT_NAME).append_1(CommonSeps.getInstance_0().UNDERSCORE).appendint_1(self.gameGlobals_pGD@NODE_ID@GDNode.creationIndex[4])), gdObject, self.scale_pGD@NODE_ID@GDNode, self.scale_pGD@NODE_ID@GDNode, GDConditionWithGroupActions.jget_NULL_GD_CONDITION_WITH_GROUP_ACTIONS())
            if JThrowable.any_pending and JThrowable.pending != null: return false
            self.gameGlobals_pGD@NODE_ID@GDNode.creationIndex[4] = (self.gameGlobals_pGD@NODE_ID@GDNode.creationIndex[4] + 1)
        else:
            </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer = self.globals_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text>CacheGDGameLayerList.removeAt_1(0)
            if JThrowable.any_pending and JThrowable.pending != null: return false
            </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer.setGDObject_1(gdObject)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        var abToGBUtil = ABToGBUtil.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        var allBinaryGameLayerManager = abToGBUtil.allBinaryGameLayerManager
        self.gameGlobals_pGD@NODE_ID@GDNode.tempGameLayerArray[4] = </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer
        </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer.setAllBinaryGameLayerManager_1(allBinaryGameLayerManager)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        self.globals_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayerList.add_1(</xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        self.createdGameLayer_pGD@NODE_ID@GDNode = </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer
        return false
    
    func processMotion_2(motionGestureEvent, lastMotionGestureInput):
        super.processMotionStats_1(motionGestureEvent)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return process_0()
    
    func processCreateGD_1(gameLayerArray):
        var </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayerList = self.globals_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayerList
        var </xsl:text><xsl:value-of select="$arg0"/><xsl:text> = self.gdObjectsFactory_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDObjectFactory.get_3(((self.imageResources_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text>Height_1(0))), ((self.imageResources_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text>Height_1(0))), self.globals_pGD@NODE_ID@GDNode.INVADER1_OBJECT_NAME)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        </xsl:text><xsl:value-of select="$arg0"/><xsl:text>.set_4(self.stringUtil_pGD@NODE_ID@GDNode.EMPTY_STRING, (self.gdUtil_pGD@NODE_ID@GDNode.Variable_1_int(self.globals_pGD@NODE_ID@GDNode.invader1Count) * 64), 24, 6)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        processCreateWithGDObject_1(</xsl:text><xsl:value-of select="$arg0"/><xsl:text>)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return false
    
    func processGD_1(gameLayerArray):
        super.processGDStats_1(gameLayerArray)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        while true:
            var </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayerList = self.globals_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayerList
            var </xsl:text><xsl:value-of select="$arg0"/><xsl:text> = self.gdObjectsFactory_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDObjectFactory.get_3(((self.imageResources_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text>Height_1(0))), ((self.imageResources_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text>Height_1(0))), self.globals_pGD@NODE_ID@GDNode.INVADER1_OBJECT_NAME)
            if JThrowable.any_pending and JThrowable.pending != null: break
            </xsl:text><xsl:value-of select="$arg0"/><xsl:text>.set_4(self.stringUtil_pGD@NODE_ID@GDNode.EMPTY_STRING, (self.gdUtil_pGD@NODE_ID@GDNode.Variable_1_int(self.globals_pGD@NODE_ID@GDNode.invader1Count) * 64), 24, 6)
            if JThrowable.any_pending and JThrowable.pending != null: break
            processCreateWithGDObject_1(</xsl:text><xsl:value-of select="$arg0"/><xsl:text>)
            if JThrowable.any_pending and JThrowable.pending != null: break
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            self.logUtil.put_4((J.jstrs(self.commonStrings.EXCEPTION_LABEL) + J.jstrs(self.ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode)), self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    
    func processGDGameLayer_3(gameLayer, x, y):
        var gdObject = gameLayer.gdObject
        processGDObject_3(gdObject, x, y)
        if JThrowable.any_pending and JThrowable.pending != null: return
    
    func processGDObject_3(gdObject, x, y):
        JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
        return
    
    func processEnd_0():
        super.processEndStats_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        if not J.jsame(self.createdGameLayer_pGD@NODE_ID@GDNode, CollidableDestroyableDamageableLayer.getNullInstance_0()):
            var </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer = self.createdGameLayer_pGD@NODE_ID@GDNode
            </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer.updateGDObject_1(self.gdUtil_pGD@NODE_ID@GDNode.globalsGameTickTimeDelayHelper.timeDelta)
            if JThrowable.any_pending and JThrowable.pending != null: return
            var abToGBUtil = ABToGBUtil.getInstance_0()
            if JThrowable.any_pending and JThrowable.pending != null: return
            var allBinaryGameLayerManager = abToGBUtil.allBinaryGameLayerManager
            allBinaryGameLayerManager.insert_1(</xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer)
            if JThrowable.any_pending and JThrowable.pending != null: return
        else:
            pass
        if JThrowable.any_pending and JThrowable.pending != null: return
</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="actions60">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:variable name="arg0" select="translate(normalize-space(parameters[1]),'&quot;','')"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>class GD@NODE_ID@GDNode extends GDNode:
    const jinterfaces_GD@NODE_ID@GDNode = " "
    const jclassname_GD@NODE_ID@GDNode = "org.allbinary.game.canvas.node.action.GD@NODE_ID@GDNode"
    var jouter = null
    static func jnew(o):
        var r = GD@NODE_ID@GDNode.new()
        r.jouter = o
        return r
    var nullUtil_pGD@NODE_ID@GDNode = null
    var arrayUtil_pGD@NODE_ID@GDNode = null
    var stringUtil_pGD@NODE_ID@GDNode = null
    var tsUtil_pGD@NODE_ID@GDNode = null
    var basicColorUtil_pGD@NODE_ID@GDNode = null
    var virtualKeyboardEventHandler_pGD@NODE_ID@GDNode = null
    var smallBasicColorCacheFactory_pGD@NODE_ID@GDNode = null
    var gameTickTimeDelayHelper_pGD@NODE_ID@GDNode = null
    var gameGlobalsFactory_pGD@NODE_ID@GDNode = null
    var gdStrings_pGD@NODE_ID@GDNode = null
    var gdBehaviorUtil_pGD@NODE_ID@GDNode = null
    var abeClientInformation_pGD@NODE_ID@GDNode = null
    var gdUtil_pGD@NODE_ID@GDNode = null
    var gameGlobals_pGD@NODE_ID@GDNode = null
    var gdExtensionGDNodes_pGD@NODE_ID@GDNode = null
    var globalResources_pGD@NODE_ID@GDNode = null
    var gdGlobalsObjectsFactory_pGD@NODE_ID@GDNode = null
    var globals_pGD@NODE_ID@GDNode = null
    var gdObjectsFactory_pGD@NODE_ID@GDNode = null
    var imageResources_pGD@NODE_ID@GDNode = null
    var resources_pGD@NODE_ID@GDNode = null
    var scale_pGD@NODE_ID@GDNode = 0.0
    var ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode = "B: Action nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ type=ModVarScene parameters=</xsl:text><xsl:value-of select="$arg0"/><xsl:text>,+,1,"
    
    func jfields_GD@NODE_ID@GDNode():
        self.nullUtil_pGD@NODE_ID@GDNode = NullUtil.getInstance_0()
        self.arrayUtil_pGD@NODE_ID@GDNode = ArrayUtil.getInstance_0()
        self.stringUtil_pGD@NODE_ID@GDNode = StringUtil.getInstance_0()
        self.tsUtil_pGD@NODE_ID@GDNode = TsUtil.getInstance_0()
        self.basicColorUtil_pGD@NODE_ID@GDNode = BasicColorUtil.getInstance_0()
        self.virtualKeyboardEventHandler_pGD@NODE_ID@GDNode = VirtualKeyboardEventHandler.getInstance_0()
        self.smallBasicColorCacheFactory_pGD@NODE_ID@GDNode = SmallBasicColorCacheFactory.getInstance_0()
        self.gameTickTimeDelayHelper_pGD@NODE_ID@GDNode = GameTickTimeDelayHelperFactory.getInstance_0()
        self.gameGlobalsFactory_pGD@NODE_ID@GDNode = GameGlobalsFactory.getInstance_0()
        self.gdStrings_pGD@NODE_ID@GDNode = GDStrings.getInstance_0()
        self.gdBehaviorUtil_pGD@NODE_ID@GDNode = GDBehaviorUtil.getInstance_0()
        self.abeClientInformation_pGD@NODE_ID@GDNode = GDGameSoftwareInfo.jget_TEMP_HACK_CLIENT_INFORMATION()
        self.gdUtil_pGD@NODE_ID@GDNode = GDUtil.getInstance_0()
        self.gameGlobals_pGD@NODE_ID@GDNode = GDGameGlobals.getInstance_0()
        self.gdExtensionGDNodes_pGD@NODE_ID@GDNode = GDExtensionGDNodes.getInstance_0()
        self.globalResources_pGD@NODE_ID@GDNode = GDGlobalsGDResources.getInstance_0()
        self.gdGlobalsObjectsFactory_pGD@NODE_ID@GDNode = GDGlobalsGDObjectsFactory.getInstance_0()
        self.globals_pGD@NODE_ID@GDNode = GD0SpecialAnimationGlobals.getInstance_0()
        self.gdObjectsFactory_pGD@NODE_ID@GDNode = GD0GDObjectsFactory.getInstance_0()
        self.imageResources_pGD@NODE_ID@GDNode = GD0SpecialAnimationImageResources.getInstance_0()
        self.resources_pGD@NODE_ID@GDNode = GD0SpecialAnimationGDResources.getInstance_0()
        self.scale_pGD@NODE_ID@GDNode = GD0LayoutUtil.getInstance_0().scale
        return self
    
    func jinit_GD@NODE_ID@GDNode_0():
        super.jinit_GDNode_1(@NODE_ID@)
        self.jfields_GD@NODE_ID@GDNode()
        if JThrowable.any_pending and JThrowable.pending != null: return self
        return self
    
    func process_0():
        super.processStats_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        while true:
            self.globals_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text> = (((int(self.globals_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text> + 1) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000)
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            self.logUtil.put_4((J.jstrs(self.commonStrings.EXCEPTION_LABEL) + J.jstrs(self.ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode)), self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    
    func processMotion_2(motionGestureEvent, lastMotionGestureInput):
        super.processMotionStats_1(motionGestureEvent)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return process_0()
    
    func processGD_1(gameLayerArray):
        super.processGDStats_1(gameLayerArray)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        while true:
            self.globals_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text> = (((int(self.globals_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text> + 1) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000)
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            self.logUtil.put_4((J.jstrs(self.commonStrings.EXCEPTION_LABEL) + J.jstrs(self.ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode)), self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    
    func processGDGameLayer_3(gameLayer, x, y):
        var gdObject = gameLayer.gdObject
        processGDObject_3(gdObject, x, y)
        if JThrowable.any_pending and JThrowable.pending != null: return
    
    func processGDObject_3(gdObject, x, y):
        JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
        return
</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="actions61">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:variable name="arg0" select="translate(normalize-space(parameters[2]),'&quot;','')"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>class GD@NODE_ID@GDNode extends GDNode:
    const jinterfaces_GD@NODE_ID@GDNode = " "
    const jclassname_GD@NODE_ID@GDNode = "org.allbinary.game.canvas.node.action.GD@NODE_ID@GDNode"
    var jouter = null
    static func jnew(o):
        var r = GD@NODE_ID@GDNode.new()
        r.jouter = o
        return r
    var nullUtil_pGD@NODE_ID@GDNode = null
    var arrayUtil_pGD@NODE_ID@GDNode = null
    var stringUtil_pGD@NODE_ID@GDNode = null
    var tsUtil_pGD@NODE_ID@GDNode = null
    var basicColorUtil_pGD@NODE_ID@GDNode = null
    var virtualKeyboardEventHandler_pGD@NODE_ID@GDNode = null
    var smallBasicColorCacheFactory_pGD@NODE_ID@GDNode = null
    var gameTickTimeDelayHelper_pGD@NODE_ID@GDNode = null
    var gameGlobalsFactory_pGD@NODE_ID@GDNode = null
    var gdStrings_pGD@NODE_ID@GDNode = null
    var gdBehaviorUtil_pGD@NODE_ID@GDNode = null
    var abeClientInformation_pGD@NODE_ID@GDNode = null
    var gdUtil_pGD@NODE_ID@GDNode = null
    var gameGlobals_pGD@NODE_ID@GDNode = null
    var gdExtensionGDNodes_pGD@NODE_ID@GDNode = null
    var globalResources_pGD@NODE_ID@GDNode = null
    var gdGlobalsObjectsFactory_pGD@NODE_ID@GDNode = null
    var globals_pGD@NODE_ID@GDNode = null
    var gdObjectsFactory_pGD@NODE_ID@GDNode = null
    var imageResources_pGD@NODE_ID@GDNode = null
    var resources_pGD@NODE_ID@GDNode = null
    var scale_pGD@NODE_ID@GDNode = 0.0
    var ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode = "B: Action nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ type=Create parameters=,</xsl:text><xsl:value-of select="$arg0"/><xsl:text>,this.gdUtil.Variable(this.globals.invader2Count) * 64,88,,"
    var createdGameLayer_pGD@NODE_ID@GDNode = null
    
    func jfields_GD@NODE_ID@GDNode():
        self.nullUtil_pGD@NODE_ID@GDNode = NullUtil.getInstance_0()
        self.arrayUtil_pGD@NODE_ID@GDNode = ArrayUtil.getInstance_0()
        self.stringUtil_pGD@NODE_ID@GDNode = StringUtil.getInstance_0()
        self.tsUtil_pGD@NODE_ID@GDNode = TsUtil.getInstance_0()
        self.basicColorUtil_pGD@NODE_ID@GDNode = BasicColorUtil.getInstance_0()
        self.virtualKeyboardEventHandler_pGD@NODE_ID@GDNode = VirtualKeyboardEventHandler.getInstance_0()
        self.smallBasicColorCacheFactory_pGD@NODE_ID@GDNode = SmallBasicColorCacheFactory.getInstance_0()
        self.gameTickTimeDelayHelper_pGD@NODE_ID@GDNode = GameTickTimeDelayHelperFactory.getInstance_0()
        self.gameGlobalsFactory_pGD@NODE_ID@GDNode = GameGlobalsFactory.getInstance_0()
        self.gdStrings_pGD@NODE_ID@GDNode = GDStrings.getInstance_0()
        self.gdBehaviorUtil_pGD@NODE_ID@GDNode = GDBehaviorUtil.getInstance_0()
        self.abeClientInformation_pGD@NODE_ID@GDNode = GDGameSoftwareInfo.jget_TEMP_HACK_CLIENT_INFORMATION()
        self.gdUtil_pGD@NODE_ID@GDNode = GDUtil.getInstance_0()
        self.gameGlobals_pGD@NODE_ID@GDNode = GDGameGlobals.getInstance_0()
        self.gdExtensionGDNodes_pGD@NODE_ID@GDNode = GDExtensionGDNodes.getInstance_0()
        self.globalResources_pGD@NODE_ID@GDNode = GDGlobalsGDResources.getInstance_0()
        self.gdGlobalsObjectsFactory_pGD@NODE_ID@GDNode = GDGlobalsGDObjectsFactory.getInstance_0()
        self.globals_pGD@NODE_ID@GDNode = GD0SpecialAnimationGlobals.getInstance_0()
        self.gdObjectsFactory_pGD@NODE_ID@GDNode = GD0GDObjectsFactory.getInstance_0()
        self.imageResources_pGD@NODE_ID@GDNode = GD0SpecialAnimationImageResources.getInstance_0()
        self.resources_pGD@NODE_ID@GDNode = GD0SpecialAnimationGDResources.getInstance_0()
        self.scale_pGD@NODE_ID@GDNode = GD0LayoutUtil.getInstance_0().scale
        self.createdGameLayer_pGD@NODE_ID@GDNode = CollidableDestroyableDamageableLayer.getNullInstance_0()
        return self
    
    func jinit_GD@NODE_ID@GDNode_0():
        super.jinit_GDNode_1(@NODE_ID@)
        self.jfields_GD@NODE_ID@GDNode()
        if JThrowable.any_pending and JThrowable.pending != null: return self
        return self
    
    func process_0():
        super.processStats_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        var gameLayerArray = self.gameGlobals_pGD@NODE_ID@GDNode.tempGameLayerArray
        var Invader1GDGameLayer = gameLayerArray[4]
        var Invader1 = Invader1GDGameLayer.gdObject
        var </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayerList = self.globals_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayerList
        var </xsl:text><xsl:value-of select="$arg0"/><xsl:text> = self.gdObjectsFactory_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDObjectFactory.get_3(((self.imageResources_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text>Height_1(0))), ((self.imageResources_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text>Height_1(0))), self.globals_pGD@NODE_ID@GDNode.INVADER2_OBJECT_NAME)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        </xsl:text><xsl:value-of select="$arg0"/><xsl:text>.set_4(self.stringUtil_pGD@NODE_ID@GDNode.EMPTY_STRING, (self.gdUtil_pGD@NODE_ID@GDNode.Variable_1_int(self.globals_pGD@NODE_ID@GDNode.invader2Count) * 64), 88, 6)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        processCreateWithGDObject_1(</xsl:text><xsl:value-of select="$arg0"/><xsl:text>)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        processEnd_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    
    func processCreate_0():
        super.processStats_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        var gameLayerArray = self.gameGlobals_pGD@NODE_ID@GDNode.tempGameLayerArray
        var Invader1GDGameLayer = gameLayerArray[4]
        var Invader1 = Invader1GDGameLayer.gdObject
        var </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayerList = self.globals_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayerList
        var </xsl:text><xsl:value-of select="$arg0"/><xsl:text> = self.gdObjectsFactory_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDObjectFactory.get_3(((self.imageResources_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text>Height_1(0))), ((self.imageResources_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text>Height_1(0))), self.globals_pGD@NODE_ID@GDNode.INVADER2_OBJECT_NAME)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        </xsl:text><xsl:value-of select="$arg0"/><xsl:text>.set_4(self.stringUtil_pGD@NODE_ID@GDNode.EMPTY_STRING, (self.gdUtil_pGD@NODE_ID@GDNode.Variable_1_int(self.globals_pGD@NODE_ID@GDNode.invader2Count) * 64), 88, 6)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        processCreateWithGDObject_1(</xsl:text><xsl:value-of select="$arg0"/><xsl:text>)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    
    func processCreateWithGDObject_1(gdObject):
        super.processCreateStats_1(gdObject)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        var stringBuilder = StringMaker.new().jinit_StringMaker_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        var </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer = null
        if (self.globals_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text>CacheGDGameLayerList.size_0() &lt; 1):
            if (self.gameGlobals_pGD@NODE_ID@GDNode.creationIndex[5] == Integer.MAX_VALUE):
                self.gameGlobals_pGD@NODE_ID@GDNode.creationIndex[5] = 0
            </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer = self.resources_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayerFactory.create_6(0, J.d_toString_0(stringBuilder.append_1(self.globals_pGD@NODE_ID@GDNode.INVADER2_OBJECT_NAME).append_1(CommonSeps.getInstance_0().UNDERSCORE).appendint_1(self.gameGlobals_pGD@NODE_ID@GDNode.creationIndex[5])), gdObject, self.scale_pGD@NODE_ID@GDNode, self.scale_pGD@NODE_ID@GDNode, GDConditionWithGroupActions.jget_NULL_GD_CONDITION_WITH_GROUP_ACTIONS())
            if JThrowable.any_pending and JThrowable.pending != null: return false
            self.gameGlobals_pGD@NODE_ID@GDNode.creationIndex[5] = (self.gameGlobals_pGD@NODE_ID@GDNode.creationIndex[5] + 1)
        else:
            </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer = self.globals_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text>CacheGDGameLayerList.removeAt_1(0)
            if JThrowable.any_pending and JThrowable.pending != null: return false
            </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer.setGDObject_1(gdObject)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        var abToGBUtil = ABToGBUtil.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        var allBinaryGameLayerManager = abToGBUtil.allBinaryGameLayerManager
        self.gameGlobals_pGD@NODE_ID@GDNode.tempGameLayerArray[5] = </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer
        </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer.setAllBinaryGameLayerManager_1(allBinaryGameLayerManager)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        self.globals_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayerList.add_1(</xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        self.createdGameLayer_pGD@NODE_ID@GDNode = </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer
        return false
    
    func processMotion_2(motionGestureEvent, lastMotionGestureInput):
        super.processMotionStats_1(motionGestureEvent)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return process_0()
    
    func processCreateGD_1(gameLayerArray):
        var Invader1GDGameLayer = gameLayerArray[4]
        var Invader1 = Invader1GDGameLayer.gdObject
        var </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayerList = self.globals_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayerList
        var </xsl:text><xsl:value-of select="$arg0"/><xsl:text> = self.gdObjectsFactory_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDObjectFactory.get_3(((self.imageResources_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text>Height_1(0))), ((self.imageResources_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text>Height_1(0))), self.globals_pGD@NODE_ID@GDNode.INVADER2_OBJECT_NAME)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        </xsl:text><xsl:value-of select="$arg0"/><xsl:text>.set_4(self.stringUtil_pGD@NODE_ID@GDNode.EMPTY_STRING, (self.gdUtil_pGD@NODE_ID@GDNode.Variable_1_int(self.globals_pGD@NODE_ID@GDNode.invader2Count) * 64), 88, 6)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        processCreateWithGDObject_1(</xsl:text><xsl:value-of select="$arg0"/><xsl:text>)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return false
    
    func processGD_1(gameLayerArray):
        super.processGDStats_1(gameLayerArray)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        while true:
            var Invader1GDGameLayer = gameLayerArray[4]
            var Invader1 = Invader1GDGameLayer.gdObject
            var </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayerList = self.globals_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayerList
            var </xsl:text><xsl:value-of select="$arg0"/><xsl:text> = self.gdObjectsFactory_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDObjectFactory.get_3(((self.imageResources_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text>Height_1(0))), ((self.imageResources_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text>Height_1(0))), self.globals_pGD@NODE_ID@GDNode.INVADER2_OBJECT_NAME)
            if JThrowable.any_pending and JThrowable.pending != null: break
            </xsl:text><xsl:value-of select="$arg0"/><xsl:text>.set_4(self.stringUtil_pGD@NODE_ID@GDNode.EMPTY_STRING, (self.gdUtil_pGD@NODE_ID@GDNode.Variable_1_int(self.globals_pGD@NODE_ID@GDNode.invader2Count) * 64), 88, 6)
            if JThrowable.any_pending and JThrowable.pending != null: break
            processCreateWithGDObject_1(</xsl:text><xsl:value-of select="$arg0"/><xsl:text>)
            if JThrowable.any_pending and JThrowable.pending != null: break
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            self.logUtil.put_4((J.jstrs(self.commonStrings.EXCEPTION_LABEL) + J.jstrs(self.ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode)), self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    
    func processGDGameLayer_3(gameLayer, x, y):
        var gdObject = gameLayer.gdObject
        processGDObject_3(gdObject, x, y)
        if JThrowable.any_pending and JThrowable.pending != null: return
    
    func processGDObject_3(gdObject, x, y):
        JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
        return
    
    func processEnd_0():
        super.processEndStats_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        if not J.jsame(self.createdGameLayer_pGD@NODE_ID@GDNode, CollidableDestroyableDamageableLayer.getNullInstance_0()):
            var </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer = self.createdGameLayer_pGD@NODE_ID@GDNode
            </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer.updateGDObject_1(self.gdUtil_pGD@NODE_ID@GDNode.globalsGameTickTimeDelayHelper.timeDelta)
            if JThrowable.any_pending and JThrowable.pending != null: return
            var abToGBUtil = ABToGBUtil.getInstance_0()
            if JThrowable.any_pending and JThrowable.pending != null: return
            var allBinaryGameLayerManager = abToGBUtil.allBinaryGameLayerManager
            allBinaryGameLayerManager.insert_1(</xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer)
            if JThrowable.any_pending and JThrowable.pending != null: return
        else:
            pass
        if JThrowable.any_pending and JThrowable.pending != null: return
</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="actions62">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:variable name="arg0" select="translate(normalize-space(parameters[2]),'&quot;','')"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>class GD@NODE_ID@GDNode extends GDNode:
    const jinterfaces_GD@NODE_ID@GDNode = " "
    const jclassname_GD@NODE_ID@GDNode = "org.allbinary.game.canvas.node.action.GD@NODE_ID@GDNode"
    var jouter = null
    static func jnew(o):
        var r = GD@NODE_ID@GDNode.new()
        r.jouter = o
        return r
    var nullUtil_pGD@NODE_ID@GDNode = null
    var arrayUtil_pGD@NODE_ID@GDNode = null
    var stringUtil_pGD@NODE_ID@GDNode = null
    var tsUtil_pGD@NODE_ID@GDNode = null
    var basicColorUtil_pGD@NODE_ID@GDNode = null
    var virtualKeyboardEventHandler_pGD@NODE_ID@GDNode = null
    var smallBasicColorCacheFactory_pGD@NODE_ID@GDNode = null
    var gameTickTimeDelayHelper_pGD@NODE_ID@GDNode = null
    var gameGlobalsFactory_pGD@NODE_ID@GDNode = null
    var gdStrings_pGD@NODE_ID@GDNode = null
    var gdBehaviorUtil_pGD@NODE_ID@GDNode = null
    var abeClientInformation_pGD@NODE_ID@GDNode = null
    var gdUtil_pGD@NODE_ID@GDNode = null
    var gameGlobals_pGD@NODE_ID@GDNode = null
    var gdExtensionGDNodes_pGD@NODE_ID@GDNode = null
    var globalResources_pGD@NODE_ID@GDNode = null
    var gdGlobalsObjectsFactory_pGD@NODE_ID@GDNode = null
    var globals_pGD@NODE_ID@GDNode = null
    var gdObjectsFactory_pGD@NODE_ID@GDNode = null
    var imageResources_pGD@NODE_ID@GDNode = null
    var resources_pGD@NODE_ID@GDNode = null
    var scale_pGD@NODE_ID@GDNode = 0.0
    var ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode = "B: Action nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ type=Create parameters=,</xsl:text><xsl:value-of select="$arg0"/><xsl:text>,this.gdUtil.Variable(this.globals.invader3Count) * 64,152,,"
    var createdGameLayer_pGD@NODE_ID@GDNode = null
    
    func jfields_GD@NODE_ID@GDNode():
        self.nullUtil_pGD@NODE_ID@GDNode = NullUtil.getInstance_0()
        self.arrayUtil_pGD@NODE_ID@GDNode = ArrayUtil.getInstance_0()
        self.stringUtil_pGD@NODE_ID@GDNode = StringUtil.getInstance_0()
        self.tsUtil_pGD@NODE_ID@GDNode = TsUtil.getInstance_0()
        self.basicColorUtil_pGD@NODE_ID@GDNode = BasicColorUtil.getInstance_0()
        self.virtualKeyboardEventHandler_pGD@NODE_ID@GDNode = VirtualKeyboardEventHandler.getInstance_0()
        self.smallBasicColorCacheFactory_pGD@NODE_ID@GDNode = SmallBasicColorCacheFactory.getInstance_0()
        self.gameTickTimeDelayHelper_pGD@NODE_ID@GDNode = GameTickTimeDelayHelperFactory.getInstance_0()
        self.gameGlobalsFactory_pGD@NODE_ID@GDNode = GameGlobalsFactory.getInstance_0()
        self.gdStrings_pGD@NODE_ID@GDNode = GDStrings.getInstance_0()
        self.gdBehaviorUtil_pGD@NODE_ID@GDNode = GDBehaviorUtil.getInstance_0()
        self.abeClientInformation_pGD@NODE_ID@GDNode = GDGameSoftwareInfo.jget_TEMP_HACK_CLIENT_INFORMATION()
        self.gdUtil_pGD@NODE_ID@GDNode = GDUtil.getInstance_0()
        self.gameGlobals_pGD@NODE_ID@GDNode = GDGameGlobals.getInstance_0()
        self.gdExtensionGDNodes_pGD@NODE_ID@GDNode = GDExtensionGDNodes.getInstance_0()
        self.globalResources_pGD@NODE_ID@GDNode = GDGlobalsGDResources.getInstance_0()
        self.gdGlobalsObjectsFactory_pGD@NODE_ID@GDNode = GDGlobalsGDObjectsFactory.getInstance_0()
        self.globals_pGD@NODE_ID@GDNode = GD0SpecialAnimationGlobals.getInstance_0()
        self.gdObjectsFactory_pGD@NODE_ID@GDNode = GD0GDObjectsFactory.getInstance_0()
        self.imageResources_pGD@NODE_ID@GDNode = GD0SpecialAnimationImageResources.getInstance_0()
        self.resources_pGD@NODE_ID@GDNode = GD0SpecialAnimationGDResources.getInstance_0()
        self.scale_pGD@NODE_ID@GDNode = GD0LayoutUtil.getInstance_0().scale
        self.createdGameLayer_pGD@NODE_ID@GDNode = CollidableDestroyableDamageableLayer.getNullInstance_0()
        return self
    
    func jinit_GD@NODE_ID@GDNode_0():
        super.jinit_GDNode_1(@NODE_ID@)
        self.jfields_GD@NODE_ID@GDNode()
        if JThrowable.any_pending and JThrowable.pending != null: return self
        return self
    
    func process_0():
        super.processStats_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        var gameLayerArray = self.gameGlobals_pGD@NODE_ID@GDNode.tempGameLayerArray
        var Invader1GDGameLayer = gameLayerArray[4]
        var Invader1 = Invader1GDGameLayer.gdObject
        var Invader2GDGameLayer = gameLayerArray[5]
        var Invader2 = Invader2GDGameLayer.gdObject
        var </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayerList = self.globals_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayerList
        var </xsl:text><xsl:value-of select="$arg0"/><xsl:text> = self.gdObjectsFactory_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDObjectFactory.get_3(((self.imageResources_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text>Height_1(0))), ((self.imageResources_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text>Height_1(0))), self.globals_pGD@NODE_ID@GDNode.INVADER3_OBJECT_NAME)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        </xsl:text><xsl:value-of select="$arg0"/><xsl:text>.set_4(self.stringUtil_pGD@NODE_ID@GDNode.EMPTY_STRING, (self.gdUtil_pGD@NODE_ID@GDNode.Variable_1_int(self.globals_pGD@NODE_ID@GDNode.invader3Count) * 64), 152, 6)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        processCreateWithGDObject_1(</xsl:text><xsl:value-of select="$arg0"/><xsl:text>)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        processEnd_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    
    func processCreate_0():
        super.processStats_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        var gameLayerArray = self.gameGlobals_pGD@NODE_ID@GDNode.tempGameLayerArray
        var Invader1GDGameLayer = gameLayerArray[4]
        var Invader1 = Invader1GDGameLayer.gdObject
        var Invader2GDGameLayer = gameLayerArray[5]
        var Invader2 = Invader2GDGameLayer.gdObject
        var </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayerList = self.globals_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayerList
        var </xsl:text><xsl:value-of select="$arg0"/><xsl:text> = self.gdObjectsFactory_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDObjectFactory.get_3(((self.imageResources_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text>Height_1(0))), ((self.imageResources_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text>Height_1(0))), self.globals_pGD@NODE_ID@GDNode.INVADER3_OBJECT_NAME)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        </xsl:text><xsl:value-of select="$arg0"/><xsl:text>.set_4(self.stringUtil_pGD@NODE_ID@GDNode.EMPTY_STRING, (self.gdUtil_pGD@NODE_ID@GDNode.Variable_1_int(self.globals_pGD@NODE_ID@GDNode.invader3Count) * 64), 152, 6)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        processCreateWithGDObject_1(</xsl:text><xsl:value-of select="$arg0"/><xsl:text>)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    
    func processCreateWithGDObject_1(gdObject):
        super.processCreateStats_1(gdObject)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        var stringBuilder = StringMaker.new().jinit_StringMaker_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        var </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer = null
        if (self.globals_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text>CacheGDGameLayerList.size_0() &lt; 1):
            if (self.gameGlobals_pGD@NODE_ID@GDNode.creationIndex[6] == Integer.MAX_VALUE):
                self.gameGlobals_pGD@NODE_ID@GDNode.creationIndex[6] = 0
            </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer = self.resources_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayerFactory.create_6(0, J.d_toString_0(stringBuilder.append_1(self.globals_pGD@NODE_ID@GDNode.INVADER3_OBJECT_NAME).append_1(CommonSeps.getInstance_0().UNDERSCORE).appendint_1(self.gameGlobals_pGD@NODE_ID@GDNode.creationIndex[6])), gdObject, self.scale_pGD@NODE_ID@GDNode, self.scale_pGD@NODE_ID@GDNode, GDConditionWithGroupActions.jget_NULL_GD_CONDITION_WITH_GROUP_ACTIONS())
            if JThrowable.any_pending and JThrowable.pending != null: return false
            self.gameGlobals_pGD@NODE_ID@GDNode.creationIndex[6] = (self.gameGlobals_pGD@NODE_ID@GDNode.creationIndex[6] + 1)
        else:
            </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer = self.globals_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text>CacheGDGameLayerList.removeAt_1(0)
            if JThrowable.any_pending and JThrowable.pending != null: return false
            </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer.setGDObject_1(gdObject)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        var abToGBUtil = ABToGBUtil.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        var allBinaryGameLayerManager = abToGBUtil.allBinaryGameLayerManager
        self.gameGlobals_pGD@NODE_ID@GDNode.tempGameLayerArray[6] = </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer
        </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer.setAllBinaryGameLayerManager_1(allBinaryGameLayerManager)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        self.globals_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayerList.add_1(</xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        self.createdGameLayer_pGD@NODE_ID@GDNode = </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer
        return false
    
    func processMotion_2(motionGestureEvent, lastMotionGestureInput):
        super.processMotionStats_1(motionGestureEvent)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return process_0()
    
    func processCreateGD_1(gameLayerArray):
        var Invader1GDGameLayer = gameLayerArray[4]
        var Invader1 = Invader1GDGameLayer.gdObject
        var Invader2GDGameLayer = gameLayerArray[5]
        var Invader2 = Invader2GDGameLayer.gdObject
        var </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayerList = self.globals_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayerList
        var </xsl:text><xsl:value-of select="$arg0"/><xsl:text> = self.gdObjectsFactory_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDObjectFactory.get_3(((self.imageResources_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text>Height_1(0))), ((self.imageResources_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text>Height_1(0))), self.globals_pGD@NODE_ID@GDNode.INVADER3_OBJECT_NAME)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        </xsl:text><xsl:value-of select="$arg0"/><xsl:text>.set_4(self.stringUtil_pGD@NODE_ID@GDNode.EMPTY_STRING, (self.gdUtil_pGD@NODE_ID@GDNode.Variable_1_int(self.globals_pGD@NODE_ID@GDNode.invader3Count) * 64), 152, 6)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        processCreateWithGDObject_1(</xsl:text><xsl:value-of select="$arg0"/><xsl:text>)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return false
    
    func processGD_1(gameLayerArray):
        super.processGDStats_1(gameLayerArray)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        while true:
            var Invader1GDGameLayer = gameLayerArray[4]
            var Invader1 = Invader1GDGameLayer.gdObject
            var Invader2GDGameLayer = gameLayerArray[5]
            var Invader2 = Invader2GDGameLayer.gdObject
            var </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayerList = self.globals_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayerList
            var </xsl:text><xsl:value-of select="$arg0"/><xsl:text> = self.gdObjectsFactory_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDObjectFactory.get_3(((self.imageResources_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text>Height_1(0))), ((self.imageResources_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text>Height_1(0))), self.globals_pGD@NODE_ID@GDNode.INVADER3_OBJECT_NAME)
            if JThrowable.any_pending and JThrowable.pending != null: break
            </xsl:text><xsl:value-of select="$arg0"/><xsl:text>.set_4(self.stringUtil_pGD@NODE_ID@GDNode.EMPTY_STRING, (self.gdUtil_pGD@NODE_ID@GDNode.Variable_1_int(self.globals_pGD@NODE_ID@GDNode.invader3Count) * 64), 152, 6)
            if JThrowable.any_pending and JThrowable.pending != null: break
            processCreateWithGDObject_1(</xsl:text><xsl:value-of select="$arg0"/><xsl:text>)
            if JThrowable.any_pending and JThrowable.pending != null: break
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            self.logUtil.put_4((J.jstrs(self.commonStrings.EXCEPTION_LABEL) + J.jstrs(self.ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode)), self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    
    func processGDGameLayer_3(gameLayer, x, y):
        var gdObject = gameLayer.gdObject
        processGDObject_3(gdObject, x, y)
        if JThrowable.any_pending and JThrowable.pending != null: return
    
    func processGDObject_3(gdObject, x, y):
        JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
        return
    
    func processEnd_0():
        super.processEndStats_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        if not J.jsame(self.createdGameLayer_pGD@NODE_ID@GDNode, CollidableDestroyableDamageableLayer.getNullInstance_0()):
            var </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer = self.createdGameLayer_pGD@NODE_ID@GDNode
            </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer.updateGDObject_1(self.gdUtil_pGD@NODE_ID@GDNode.globalsGameTickTimeDelayHelper.timeDelta)
            if JThrowable.any_pending and JThrowable.pending != null: return
            var abToGBUtil = ABToGBUtil.getInstance_0()
            if JThrowable.any_pending and JThrowable.pending != null: return
            var allBinaryGameLayerManager = abToGBUtil.allBinaryGameLayerManager
            allBinaryGameLayerManager.insert_1(</xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer)
            if JThrowable.any_pending and JThrowable.pending != null: return
        else:
            pass
        if JThrowable.any_pending and JThrowable.pending != null: return
</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="actions63">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:variable name="arg0" select="translate(normalize-space(parameters[1]),'&quot;','')"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>class GD@NODE_ID@GDNode extends GDNode:
    const jinterfaces_GD@NODE_ID@GDNode = " "
    const jclassname_GD@NODE_ID@GDNode = "org.allbinary.game.canvas.node.action.GD@NODE_ID@GDNode"
    var jouter = null
    static func jnew(o):
        var r = GD@NODE_ID@GDNode.new()
        r.jouter = o
        return r
    var nullUtil_pGD@NODE_ID@GDNode = null
    var arrayUtil_pGD@NODE_ID@GDNode = null
    var stringUtil_pGD@NODE_ID@GDNode = null
    var tsUtil_pGD@NODE_ID@GDNode = null
    var basicColorUtil_pGD@NODE_ID@GDNode = null
    var virtualKeyboardEventHandler_pGD@NODE_ID@GDNode = null
    var smallBasicColorCacheFactory_pGD@NODE_ID@GDNode = null
    var gameTickTimeDelayHelper_pGD@NODE_ID@GDNode = null
    var gameGlobalsFactory_pGD@NODE_ID@GDNode = null
    var gdStrings_pGD@NODE_ID@GDNode = null
    var gdBehaviorUtil_pGD@NODE_ID@GDNode = null
    var abeClientInformation_pGD@NODE_ID@GDNode = null
    var gdUtil_pGD@NODE_ID@GDNode = null
    var gameGlobals_pGD@NODE_ID@GDNode = null
    var gdExtensionGDNodes_pGD@NODE_ID@GDNode = null
    var globalResources_pGD@NODE_ID@GDNode = null
    var gdGlobalsObjectsFactory_pGD@NODE_ID@GDNode = null
    var globals_pGD@NODE_ID@GDNode = null
    var gdObjectsFactory_pGD@NODE_ID@GDNode = null
    var imageResources_pGD@NODE_ID@GDNode = null
    var resources_pGD@NODE_ID@GDNode = null
    var scale_pGD@NODE_ID@GDNode = 0.0
    var ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode = "B: Action nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ type=ModVarGlobalTxt parameters=</xsl:text><xsl:value-of select="$arg0"/><xsl:text>,=,a,"
    var __A_pGD@NODE_ID@GDNode = "a"
    
    func jfields_GD@NODE_ID@GDNode():
        self.nullUtil_pGD@NODE_ID@GDNode = NullUtil.getInstance_0()
        self.arrayUtil_pGD@NODE_ID@GDNode = ArrayUtil.getInstance_0()
        self.stringUtil_pGD@NODE_ID@GDNode = StringUtil.getInstance_0()
        self.tsUtil_pGD@NODE_ID@GDNode = TsUtil.getInstance_0()
        self.basicColorUtil_pGD@NODE_ID@GDNode = BasicColorUtil.getInstance_0()
        self.virtualKeyboardEventHandler_pGD@NODE_ID@GDNode = VirtualKeyboardEventHandler.getInstance_0()
        self.smallBasicColorCacheFactory_pGD@NODE_ID@GDNode = SmallBasicColorCacheFactory.getInstance_0()
        self.gameTickTimeDelayHelper_pGD@NODE_ID@GDNode = GameTickTimeDelayHelperFactory.getInstance_0()
        self.gameGlobalsFactory_pGD@NODE_ID@GDNode = GameGlobalsFactory.getInstance_0()
        self.gdStrings_pGD@NODE_ID@GDNode = GDStrings.getInstance_0()
        self.gdBehaviorUtil_pGD@NODE_ID@GDNode = GDBehaviorUtil.getInstance_0()
        self.abeClientInformation_pGD@NODE_ID@GDNode = GDGameSoftwareInfo.jget_TEMP_HACK_CLIENT_INFORMATION()
        self.gdUtil_pGD@NODE_ID@GDNode = GDUtil.getInstance_0()
        self.gameGlobals_pGD@NODE_ID@GDNode = GDGameGlobals.getInstance_0()
        self.gdExtensionGDNodes_pGD@NODE_ID@GDNode = GDExtensionGDNodes.getInstance_0()
        self.globalResources_pGD@NODE_ID@GDNode = GDGlobalsGDResources.getInstance_0()
        self.gdGlobalsObjectsFactory_pGD@NODE_ID@GDNode = GDGlobalsGDObjectsFactory.getInstance_0()
        self.globals_pGD@NODE_ID@GDNode = GD0SpecialAnimationGlobals.getInstance_0()
        self.gdObjectsFactory_pGD@NODE_ID@GDNode = GD0GDObjectsFactory.getInstance_0()
        self.imageResources_pGD@NODE_ID@GDNode = GD0SpecialAnimationImageResources.getInstance_0()
        self.resources_pGD@NODE_ID@GDNode = GD0SpecialAnimationGDResources.getInstance_0()
        self.scale_pGD@NODE_ID@GDNode = GD0LayoutUtil.getInstance_0().scale
        return self
    
    func jinit_GD@NODE_ID@GDNode_0():
        super.jinit_GDNode_1(@NODE_ID@)
        self.jfields_GD@NODE_ID@GDNode()
        if JThrowable.any_pending and JThrowable.pending != null: return self
        return self
    
    func process_0():
        super.processStats_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        self.gameGlobals_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text> = self.__A_pGD@NODE_ID@GDNode
        return true
    
    func processMotion_2(motionGestureEvent, lastMotionGestureInput):
        super.processMotionStats_1(motionGestureEvent)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return process_0()
    
    func processGD_1(gameLayerArray):
        while true:
            self.gameGlobals_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text> = "a"
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            self.logUtil.put_4((J.jstrs(self.commonStrings.EXCEPTION_LABEL) + J.jstrs(self.ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode)), self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    
    func processGDGameLayer_3(gameLayer, x, y):
        var gdObject = gameLayer.gdObject
        processGDObject_3(gdObject, x, y)
        if JThrowable.any_pending and JThrowable.pending != null: return
    
    func processGDObject_3(gdObject, x, y):
        JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
        return
</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="actions64">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:variable name="arg0" select="translate(normalize-space(parameters[1]),'&quot;','')"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>class GD@NODE_ID@GDNode extends GDNode:
    const jinterfaces_GD@NODE_ID@GDNode = " "
    const jclassname_GD@NODE_ID@GDNode = "org.allbinary.game.canvas.node.action.GD@NODE_ID@GDNode"
    var jouter = null
    static func jnew(o):
        var r = GD@NODE_ID@GDNode.new()
        r.jouter = o
        return r
    var nullUtil_pGD@NODE_ID@GDNode = null
    var arrayUtil_pGD@NODE_ID@GDNode = null
    var stringUtil_pGD@NODE_ID@GDNode = null
    var tsUtil_pGD@NODE_ID@GDNode = null
    var basicColorUtil_pGD@NODE_ID@GDNode = null
    var virtualKeyboardEventHandler_pGD@NODE_ID@GDNode = null
    var smallBasicColorCacheFactory_pGD@NODE_ID@GDNode = null
    var gameTickTimeDelayHelper_pGD@NODE_ID@GDNode = null
    var gameGlobalsFactory_pGD@NODE_ID@GDNode = null
    var gdStrings_pGD@NODE_ID@GDNode = null
    var gdBehaviorUtil_pGD@NODE_ID@GDNode = null
    var abeClientInformation_pGD@NODE_ID@GDNode = null
    var gdUtil_pGD@NODE_ID@GDNode = null
    var gameGlobals_pGD@NODE_ID@GDNode = null
    var gdExtensionGDNodes_pGD@NODE_ID@GDNode = null
    var globalResources_pGD@NODE_ID@GDNode = null
    var gdGlobalsObjectsFactory_pGD@NODE_ID@GDNode = null
    var globals_pGD@NODE_ID@GDNode = null
    var gdObjectsFactory_pGD@NODE_ID@GDNode = null
    var imageResources_pGD@NODE_ID@GDNode = null
    var resources_pGD@NODE_ID@GDNode = null
    var scale_pGD@NODE_ID@GDNode = 0.0
    var ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode = "B: Action nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ type=ModVarScene parameters=</xsl:text><xsl:value-of select="$arg0"/><xsl:text>,=,this.gdUtil.Random(30),"
    
    func jfields_GD@NODE_ID@GDNode():
        self.nullUtil_pGD@NODE_ID@GDNode = NullUtil.getInstance_0()
        self.arrayUtil_pGD@NODE_ID@GDNode = ArrayUtil.getInstance_0()
        self.stringUtil_pGD@NODE_ID@GDNode = StringUtil.getInstance_0()
        self.tsUtil_pGD@NODE_ID@GDNode = TsUtil.getInstance_0()
        self.basicColorUtil_pGD@NODE_ID@GDNode = BasicColorUtil.getInstance_0()
        self.virtualKeyboardEventHandler_pGD@NODE_ID@GDNode = VirtualKeyboardEventHandler.getInstance_0()
        self.smallBasicColorCacheFactory_pGD@NODE_ID@GDNode = SmallBasicColorCacheFactory.getInstance_0()
        self.gameTickTimeDelayHelper_pGD@NODE_ID@GDNode = GameTickTimeDelayHelperFactory.getInstance_0()
        self.gameGlobalsFactory_pGD@NODE_ID@GDNode = GameGlobalsFactory.getInstance_0()
        self.gdStrings_pGD@NODE_ID@GDNode = GDStrings.getInstance_0()
        self.gdBehaviorUtil_pGD@NODE_ID@GDNode = GDBehaviorUtil.getInstance_0()
        self.abeClientInformation_pGD@NODE_ID@GDNode = GDGameSoftwareInfo.jget_TEMP_HACK_CLIENT_INFORMATION()
        self.gdUtil_pGD@NODE_ID@GDNode = GDUtil.getInstance_0()
        self.gameGlobals_pGD@NODE_ID@GDNode = GDGameGlobals.getInstance_0()
        self.gdExtensionGDNodes_pGD@NODE_ID@GDNode = GDExtensionGDNodes.getInstance_0()
        self.globalResources_pGD@NODE_ID@GDNode = GDGlobalsGDResources.getInstance_0()
        self.gdGlobalsObjectsFactory_pGD@NODE_ID@GDNode = GDGlobalsGDObjectsFactory.getInstance_0()
        self.globals_pGD@NODE_ID@GDNode = GD0SpecialAnimationGlobals.getInstance_0()
        self.gdObjectsFactory_pGD@NODE_ID@GDNode = GD0GDObjectsFactory.getInstance_0()
        self.imageResources_pGD@NODE_ID@GDNode = GD0SpecialAnimationImageResources.getInstance_0()
        self.resources_pGD@NODE_ID@GDNode = GD0SpecialAnimationGDResources.getInstance_0()
        self.scale_pGD@NODE_ID@GDNode = GD0LayoutUtil.getInstance_0().scale
        return self
    
    func jinit_GD@NODE_ID@GDNode_0():
        super.jinit_GDNode_1(@NODE_ID@)
        self.jfields_GD@NODE_ID@GDNode()
        if JThrowable.any_pending and JThrowable.pending != null: return self
        return self
    
    func process_0():
        super.processStats_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        while true:
            self.globals_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text> = self.gdUtil_pGD@NODE_ID@GDNode.Random_1_int(30)
            if JThrowable.any_pending and JThrowable.pending != null: break
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            self.logUtil.put_4((J.jstrs(self.commonStrings.EXCEPTION_LABEL) + J.jstrs(self.ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode)), self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    
    func processMotion_2(motionGestureEvent, lastMotionGestureInput):
        super.processMotionStats_1(motionGestureEvent)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return process_0()
    
    func processGD_1(gameLayerArray):
        super.processGDStats_1(gameLayerArray)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        while true:
            var Invader1GDGameLayer = gameLayerArray[4]
            var Invader1 = Invader1GDGameLayer.gdObject
            self.globals_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text> = self.gdUtil_pGD@NODE_ID@GDNode.Random_1_int(30)
            if JThrowable.any_pending and JThrowable.pending != null: break
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            self.logUtil.put_4((J.jstrs(self.commonStrings.EXCEPTION_LABEL) + J.jstrs(self.ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode)), self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    
    func processGDGameLayer_3(gameLayer, x, y):
        var gdObject = gameLayer.gdObject
        processGDObject_3(gdObject, x, y)
        if JThrowable.any_pending and JThrowable.pending != null: return
    
    func processGDObject_3(gdObject, x, y):
        JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
        return
</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="actions65">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:variable name="arg0" select="translate(normalize-space(parameters[2]),'&quot;','')"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>class GD@NODE_ID@GDNode extends GDNode:
    const jinterfaces_GD@NODE_ID@GDNode = " "
    const jclassname_GD@NODE_ID@GDNode = "org.allbinary.game.canvas.node.action.GD@NODE_ID@GDNode"
    var jouter = null
    static func jnew(o):
        var r = GD@NODE_ID@GDNode.new()
        r.jouter = o
        return r
    var nullUtil_pGD@NODE_ID@GDNode = null
    var arrayUtil_pGD@NODE_ID@GDNode = null
    var stringUtil_pGD@NODE_ID@GDNode = null
    var tsUtil_pGD@NODE_ID@GDNode = null
    var basicColorUtil_pGD@NODE_ID@GDNode = null
    var virtualKeyboardEventHandler_pGD@NODE_ID@GDNode = null
    var smallBasicColorCacheFactory_pGD@NODE_ID@GDNode = null
    var gameTickTimeDelayHelper_pGD@NODE_ID@GDNode = null
    var gameGlobalsFactory_pGD@NODE_ID@GDNode = null
    var gdStrings_pGD@NODE_ID@GDNode = null
    var gdBehaviorUtil_pGD@NODE_ID@GDNode = null
    var abeClientInformation_pGD@NODE_ID@GDNode = null
    var gdUtil_pGD@NODE_ID@GDNode = null
    var gameGlobals_pGD@NODE_ID@GDNode = null
    var gdExtensionGDNodes_pGD@NODE_ID@GDNode = null
    var globalResources_pGD@NODE_ID@GDNode = null
    var gdGlobalsObjectsFactory_pGD@NODE_ID@GDNode = null
    var globals_pGD@NODE_ID@GDNode = null
    var gdObjectsFactory_pGD@NODE_ID@GDNode = null
    var imageResources_pGD@NODE_ID@GDNode = null
    var resources_pGD@NODE_ID@GDNode = null
    var scale_pGD@NODE_ID@GDNode = 0.0
    var ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode = "B: Action nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ type=Create parameters=,</xsl:text><xsl:value-of select="$arg0"/><xsl:text>,Invader1.X() + (Invader1.Width(null) / 2),Invader1.Y(),,"
    var createdGameLayer_pGD@NODE_ID@GDNode = null
    
    func jfields_GD@NODE_ID@GDNode():
        self.nullUtil_pGD@NODE_ID@GDNode = NullUtil.getInstance_0()
        self.arrayUtil_pGD@NODE_ID@GDNode = ArrayUtil.getInstance_0()
        self.stringUtil_pGD@NODE_ID@GDNode = StringUtil.getInstance_0()
        self.tsUtil_pGD@NODE_ID@GDNode = TsUtil.getInstance_0()
        self.basicColorUtil_pGD@NODE_ID@GDNode = BasicColorUtil.getInstance_0()
        self.virtualKeyboardEventHandler_pGD@NODE_ID@GDNode = VirtualKeyboardEventHandler.getInstance_0()
        self.smallBasicColorCacheFactory_pGD@NODE_ID@GDNode = SmallBasicColorCacheFactory.getInstance_0()
        self.gameTickTimeDelayHelper_pGD@NODE_ID@GDNode = GameTickTimeDelayHelperFactory.getInstance_0()
        self.gameGlobalsFactory_pGD@NODE_ID@GDNode = GameGlobalsFactory.getInstance_0()
        self.gdStrings_pGD@NODE_ID@GDNode = GDStrings.getInstance_0()
        self.gdBehaviorUtil_pGD@NODE_ID@GDNode = GDBehaviorUtil.getInstance_0()
        self.abeClientInformation_pGD@NODE_ID@GDNode = GDGameSoftwareInfo.jget_TEMP_HACK_CLIENT_INFORMATION()
        self.gdUtil_pGD@NODE_ID@GDNode = GDUtil.getInstance_0()
        self.gameGlobals_pGD@NODE_ID@GDNode = GDGameGlobals.getInstance_0()
        self.gdExtensionGDNodes_pGD@NODE_ID@GDNode = GDExtensionGDNodes.getInstance_0()
        self.globalResources_pGD@NODE_ID@GDNode = GDGlobalsGDResources.getInstance_0()
        self.gdGlobalsObjectsFactory_pGD@NODE_ID@GDNode = GDGlobalsGDObjectsFactory.getInstance_0()
        self.globals_pGD@NODE_ID@GDNode = GD0SpecialAnimationGlobals.getInstance_0()
        self.gdObjectsFactory_pGD@NODE_ID@GDNode = GD0GDObjectsFactory.getInstance_0()
        self.imageResources_pGD@NODE_ID@GDNode = GD0SpecialAnimationImageResources.getInstance_0()
        self.resources_pGD@NODE_ID@GDNode = GD0SpecialAnimationGDResources.getInstance_0()
        self.scale_pGD@NODE_ID@GDNode = GD0LayoutUtil.getInstance_0().scale
        self.createdGameLayer_pGD@NODE_ID@GDNode = CollidableDestroyableDamageableLayer.getNullInstance_0()
        return self
    
    func jinit_GD@NODE_ID@GDNode_0():
        super.jinit_GDNode_1(@NODE_ID@)
        self.jfields_GD@NODE_ID@GDNode()
        if JThrowable.any_pending and JThrowable.pending != null: return self
        return self
    
    func process_0():
        super.processStats_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        var gameLayerArray = self.gameGlobals_pGD@NODE_ID@GDNode.tempGameLayerArray
        var Invader1GDGameLayer = gameLayerArray[4]
        var Invader1 = Invader1GDGameLayer.gdObject
        var </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayerList = self.globals_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayerList
        var </xsl:text><xsl:value-of select="$arg0"/><xsl:text> = self.gdObjectsFactory_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDObjectFactory.get_3(((self.imageResources_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text>Height_1(0))), ((self.imageResources_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text>Height_1(0))), self.globals_pGD@NODE_ID@GDNode.BOMB_OBJECT_NAME)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        </xsl:text><xsl:value-of select="$arg0"/><xsl:text>.set_4(self.stringUtil_pGD@NODE_ID@GDNode.EMPTY_STRING, (((int(Invader1.X_0() + (J.jdiv(Invader1.Width_1(null), 2))) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000), Invader1.Y_0(), 6)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        processCreateWithGDObject_1(</xsl:text><xsl:value-of select="$arg0"/><xsl:text>)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        processEnd_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    
    func processCreate_0():
        super.processStats_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        var gameLayerArray = self.gameGlobals_pGD@NODE_ID@GDNode.tempGameLayerArray
        var Invader1GDGameLayer = gameLayerArray[4]
        var Invader1 = Invader1GDGameLayer.gdObject
        var </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayerList = self.globals_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayerList
        var </xsl:text><xsl:value-of select="$arg0"/><xsl:text> = self.gdObjectsFactory_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDObjectFactory.get_3(((self.imageResources_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text>Height_1(0))), ((self.imageResources_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text>Height_1(0))), self.globals_pGD@NODE_ID@GDNode.BOMB_OBJECT_NAME)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        </xsl:text><xsl:value-of select="$arg0"/><xsl:text>.set_4(self.stringUtil_pGD@NODE_ID@GDNode.EMPTY_STRING, (((int(Invader1.X_0() + (J.jdiv(Invader1.Width_1(null), 2))) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000), Invader1.Y_0(), 6)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        processCreateWithGDObject_1(</xsl:text><xsl:value-of select="$arg0"/><xsl:text>)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    
    func processCreateWithGDObject_1(gdObject):
        super.processCreateStats_1(gdObject)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        var stringBuilder = StringMaker.new().jinit_StringMaker_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        var </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer = null
        if (self.globals_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text>CacheGDGameLayerList.size_0() &lt; 1):
            if (self.gameGlobals_pGD@NODE_ID@GDNode.creationIndex[16] == Integer.MAX_VALUE):
                self.gameGlobals_pGD@NODE_ID@GDNode.creationIndex[16] = 0
            </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer = self.resources_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayerFactory.create_6(0, J.d_toString_0(stringBuilder.append_1(self.globals_pGD@NODE_ID@GDNode.BOMB_OBJECT_NAME).append_1(CommonSeps.getInstance_0().UNDERSCORE).appendint_1(self.gameGlobals_pGD@NODE_ID@GDNode.creationIndex[16])), gdObject, self.scale_pGD@NODE_ID@GDNode, self.scale_pGD@NODE_ID@GDNode, GDConditionWithGroupActions.jget_NULL_GD_CONDITION_WITH_GROUP_ACTIONS())
            if JThrowable.any_pending and JThrowable.pending != null: return false
            self.gameGlobals_pGD@NODE_ID@GDNode.creationIndex[16] = (self.gameGlobals_pGD@NODE_ID@GDNode.creationIndex[16] + 1)
        else:
            </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer = self.globals_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text>CacheGDGameLayerList.removeAt_1(0)
            if JThrowable.any_pending and JThrowable.pending != null: return false
            </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer.setGDObject_1(gdObject)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        var abToGBUtil = ABToGBUtil.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        var allBinaryGameLayerManager = abToGBUtil.allBinaryGameLayerManager
        self.gameGlobals_pGD@NODE_ID@GDNode.tempGameLayerArray[16] = </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer
        </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer.setAllBinaryGameLayerManager_1(allBinaryGameLayerManager)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        self.globals_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayerList.add_1(</xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        self.createdGameLayer_pGD@NODE_ID@GDNode = </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer
        return false
    
    func processMotion_2(motionGestureEvent, lastMotionGestureInput):
        super.processMotionStats_1(motionGestureEvent)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return process_0()
    
    func processCreateGD_1(gameLayerArray):
        var Invader1GDGameLayer = gameLayerArray[4]
        var Invader1 = Invader1GDGameLayer.gdObject
        var </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayerList = self.globals_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayerList
        var </xsl:text><xsl:value-of select="$arg0"/><xsl:text> = self.gdObjectsFactory_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDObjectFactory.get_3(((self.imageResources_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text>Height_1(0))), ((self.imageResources_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text>Height_1(0))), self.globals_pGD@NODE_ID@GDNode.BOMB_OBJECT_NAME)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        </xsl:text><xsl:value-of select="$arg0"/><xsl:text>.set_4(self.stringUtil_pGD@NODE_ID@GDNode.EMPTY_STRING, (((int(Invader1.X_0() + (J.jdiv(Invader1.Width_1(null), 2))) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000), Invader1.Y_0(), 6)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        processCreateWithGDObject_1(</xsl:text><xsl:value-of select="$arg0"/><xsl:text>)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return false
    
    func processGD_1(gameLayerArray):
        super.processGDStats_1(gameLayerArray)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        while true:
            var Invader1GDGameLayer = gameLayerArray[4]
            var Invader1 = Invader1GDGameLayer.gdObject
            var </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayerList = self.globals_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayerList
            var </xsl:text><xsl:value-of select="$arg0"/><xsl:text> = self.gdObjectsFactory_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDObjectFactory.get_3(((self.imageResources_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text>Height_1(0))), ((self.imageResources_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text>Height_1(0))), self.globals_pGD@NODE_ID@GDNode.BOMB_OBJECT_NAME)
            if JThrowable.any_pending and JThrowable.pending != null: break
            </xsl:text><xsl:value-of select="$arg0"/><xsl:text>.set_4(self.stringUtil_pGD@NODE_ID@GDNode.EMPTY_STRING, (((int(Invader1.X_0() + (J.jdiv(Invader1.Width_1(null), 2))) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000), Invader1.Y_0(), 6)
            if JThrowable.any_pending and JThrowable.pending != null: break
            processCreateWithGDObject_1(</xsl:text><xsl:value-of select="$arg0"/><xsl:text>)
            if JThrowable.any_pending and JThrowable.pending != null: break
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            self.logUtil.put_4((J.jstrs(self.commonStrings.EXCEPTION_LABEL) + J.jstrs(self.ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode)), self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    
    func processGDGameLayer_3(gameLayer, x, y):
        var gdObject = gameLayer.gdObject
        processGDObject_3(gdObject, x, y)
        if JThrowable.any_pending and JThrowable.pending != null: return
    
    func processGDObject_3(gdObject, x, y):
        JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
        return
    
    func processEnd_0():
        super.processEndStats_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        if not J.jsame(self.createdGameLayer_pGD@NODE_ID@GDNode, CollidableDestroyableDamageableLayer.getNullInstance_0()):
            var </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer = self.createdGameLayer_pGD@NODE_ID@GDNode
            </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer.updateGDObject_1(self.gdUtil_pGD@NODE_ID@GDNode.globalsGameTickTimeDelayHelper.timeDelta)
            if JThrowable.any_pending and JThrowable.pending != null: return
            var abToGBUtil = ABToGBUtil.getInstance_0()
            if JThrowable.any_pending and JThrowable.pending != null: return
            var allBinaryGameLayerManager = abToGBUtil.allBinaryGameLayerManager
            allBinaryGameLayerManager.insert_1(</xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer)
            if JThrowable.any_pending and JThrowable.pending != null: return
        else:
            pass
        if JThrowable.any_pending and JThrowable.pending != null: return
</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="actions66">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:variable name="arg0" select="translate(normalize-space(parameters[1]),'&quot;','')"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>class GD@NODE_ID@GDNode extends GDNode:
    const jinterfaces_GD@NODE_ID@GDNode = " "
    const jclassname_GD@NODE_ID@GDNode = "org.allbinary.game.canvas.node.action.GD@NODE_ID@GDNode"
    var jouter = null
    static func jnew(o):
        var r = GD@NODE_ID@GDNode.new()
        r.jouter = o
        return r
    var nullUtil_pGD@NODE_ID@GDNode = null
    var arrayUtil_pGD@NODE_ID@GDNode = null
    var stringUtil_pGD@NODE_ID@GDNode = null
    var tsUtil_pGD@NODE_ID@GDNode = null
    var basicColorUtil_pGD@NODE_ID@GDNode = null
    var virtualKeyboardEventHandler_pGD@NODE_ID@GDNode = null
    var smallBasicColorCacheFactory_pGD@NODE_ID@GDNode = null
    var gameTickTimeDelayHelper_pGD@NODE_ID@GDNode = null
    var gameGlobalsFactory_pGD@NODE_ID@GDNode = null
    var gdStrings_pGD@NODE_ID@GDNode = null
    var gdBehaviorUtil_pGD@NODE_ID@GDNode = null
    var abeClientInformation_pGD@NODE_ID@GDNode = null
    var gdUtil_pGD@NODE_ID@GDNode = null
    var gameGlobals_pGD@NODE_ID@GDNode = null
    var gdExtensionGDNodes_pGD@NODE_ID@GDNode = null
    var globalResources_pGD@NODE_ID@GDNode = null
    var gdGlobalsObjectsFactory_pGD@NODE_ID@GDNode = null
    var globals_pGD@NODE_ID@GDNode = null
    var gdObjectsFactory_pGD@NODE_ID@GDNode = null
    var imageResources_pGD@NODE_ID@GDNode = null
    var resources_pGD@NODE_ID@GDNode = null
    var scale_pGD@NODE_ID@GDNode = 0.0
    var ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode = "B: Action nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ type=ModVarScene parameters=</xsl:text><xsl:value-of select="$arg0"/><xsl:text>,+,1,"
    
    func jfields_GD@NODE_ID@GDNode():
        self.nullUtil_pGD@NODE_ID@GDNode = NullUtil.getInstance_0()
        self.arrayUtil_pGD@NODE_ID@GDNode = ArrayUtil.getInstance_0()
        self.stringUtil_pGD@NODE_ID@GDNode = StringUtil.getInstance_0()
        self.tsUtil_pGD@NODE_ID@GDNode = TsUtil.getInstance_0()
        self.basicColorUtil_pGD@NODE_ID@GDNode = BasicColorUtil.getInstance_0()
        self.virtualKeyboardEventHandler_pGD@NODE_ID@GDNode = VirtualKeyboardEventHandler.getInstance_0()
        self.smallBasicColorCacheFactory_pGD@NODE_ID@GDNode = SmallBasicColorCacheFactory.getInstance_0()
        self.gameTickTimeDelayHelper_pGD@NODE_ID@GDNode = GameTickTimeDelayHelperFactory.getInstance_0()
        self.gameGlobalsFactory_pGD@NODE_ID@GDNode = GameGlobalsFactory.getInstance_0()
        self.gdStrings_pGD@NODE_ID@GDNode = GDStrings.getInstance_0()
        self.gdBehaviorUtil_pGD@NODE_ID@GDNode = GDBehaviorUtil.getInstance_0()
        self.abeClientInformation_pGD@NODE_ID@GDNode = GDGameSoftwareInfo.jget_TEMP_HACK_CLIENT_INFORMATION()
        self.gdUtil_pGD@NODE_ID@GDNode = GDUtil.getInstance_0()
        self.gameGlobals_pGD@NODE_ID@GDNode = GDGameGlobals.getInstance_0()
        self.gdExtensionGDNodes_pGD@NODE_ID@GDNode = GDExtensionGDNodes.getInstance_0()
        self.globalResources_pGD@NODE_ID@GDNode = GDGlobalsGDResources.getInstance_0()
        self.gdGlobalsObjectsFactory_pGD@NODE_ID@GDNode = GDGlobalsGDObjectsFactory.getInstance_0()
        self.globals_pGD@NODE_ID@GDNode = GD0SpecialAnimationGlobals.getInstance_0()
        self.gdObjectsFactory_pGD@NODE_ID@GDNode = GD0GDObjectsFactory.getInstance_0()
        self.imageResources_pGD@NODE_ID@GDNode = GD0SpecialAnimationImageResources.getInstance_0()
        self.resources_pGD@NODE_ID@GDNode = GD0SpecialAnimationGDResources.getInstance_0()
        self.scale_pGD@NODE_ID@GDNode = GD0LayoutUtil.getInstance_0().scale
        return self
    
    func jinit_GD@NODE_ID@GDNode_0():
        super.jinit_GDNode_1(@NODE_ID@)
        self.jfields_GD@NODE_ID@GDNode()
        if JThrowable.any_pending and JThrowable.pending != null: return self
        return self
    
    func process_0():
        super.processStats_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        while true:
            self.globals_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text> = (((int(self.globals_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text> + 1) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000)
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            self.logUtil.put_4((J.jstrs(self.commonStrings.EXCEPTION_LABEL) + J.jstrs(self.ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode)), self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    
    func processMotion_2(motionGestureEvent, lastMotionGestureInput):
        super.processMotionStats_1(motionGestureEvent)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return process_0()
    
    func processGD_1(gameLayerArray):
        super.processGDStats_1(gameLayerArray)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        while true:
            var Invader1GDGameLayer = gameLayerArray[4]
            var Invader1 = Invader1GDGameLayer.gdObject
            self.globals_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text> = (((int(self.globals_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text> + 1) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000)
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            self.logUtil.put_4((J.jstrs(self.commonStrings.EXCEPTION_LABEL) + J.jstrs(self.ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode)), self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    
    func processGDGameLayer_3(gameLayer, x, y):
        var gdObject = gameLayer.gdObject
        processGDObject_3(gdObject, x, y)
        if JThrowable.any_pending and JThrowable.pending != null: return
    
    func processGDObject_3(gdObject, x, y):
        JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
        return
</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="actions67">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:variable name="arg0" select="translate(normalize-space(parameters[1]),'&quot;','')"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>class GD@NODE_ID@GDNode extends GDNode:
    const jinterfaces_GD@NODE_ID@GDNode = " "
    const jclassname_GD@NODE_ID@GDNode = "org.allbinary.game.canvas.node.action.GD@NODE_ID@GDNode"
    var jouter = null
    static func jnew(o):
        var r = GD@NODE_ID@GDNode.new()
        r.jouter = o
        return r
    var nullUtil_pGD@NODE_ID@GDNode = null
    var arrayUtil_pGD@NODE_ID@GDNode = null
    var stringUtil_pGD@NODE_ID@GDNode = null
    var tsUtil_pGD@NODE_ID@GDNode = null
    var basicColorUtil_pGD@NODE_ID@GDNode = null
    var virtualKeyboardEventHandler_pGD@NODE_ID@GDNode = null
    var smallBasicColorCacheFactory_pGD@NODE_ID@GDNode = null
    var gameTickTimeDelayHelper_pGD@NODE_ID@GDNode = null
    var gameGlobalsFactory_pGD@NODE_ID@GDNode = null
    var gdStrings_pGD@NODE_ID@GDNode = null
    var gdBehaviorUtil_pGD@NODE_ID@GDNode = null
    var abeClientInformation_pGD@NODE_ID@GDNode = null
    var gdUtil_pGD@NODE_ID@GDNode = null
    var gameGlobals_pGD@NODE_ID@GDNode = null
    var gdExtensionGDNodes_pGD@NODE_ID@GDNode = null
    var globalResources_pGD@NODE_ID@GDNode = null
    var gdGlobalsObjectsFactory_pGD@NODE_ID@GDNode = null
    var globals_pGD@NODE_ID@GDNode = null
    var gdObjectsFactory_pGD@NODE_ID@GDNode = null
    var imageResources_pGD@NODE_ID@GDNode = null
    var resources_pGD@NODE_ID@GDNode = null
    var scale_pGD@NODE_ID@GDNode = 0.0
    var ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode = "B: Action nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ type=MettreX parameters=</xsl:text><xsl:value-of select="$arg0"/><xsl:text>,+,20 * this.gdUtil.Variable(this.globals.enemyDirection),"
    
    func jfields_GD@NODE_ID@GDNode():
        self.nullUtil_pGD@NODE_ID@GDNode = NullUtil.getInstance_0()
        self.arrayUtil_pGD@NODE_ID@GDNode = ArrayUtil.getInstance_0()
        self.stringUtil_pGD@NODE_ID@GDNode = StringUtil.getInstance_0()
        self.tsUtil_pGD@NODE_ID@GDNode = TsUtil.getInstance_0()
        self.basicColorUtil_pGD@NODE_ID@GDNode = BasicColorUtil.getInstance_0()
        self.virtualKeyboardEventHandler_pGD@NODE_ID@GDNode = VirtualKeyboardEventHandler.getInstance_0()
        self.smallBasicColorCacheFactory_pGD@NODE_ID@GDNode = SmallBasicColorCacheFactory.getInstance_0()
        self.gameTickTimeDelayHelper_pGD@NODE_ID@GDNode = GameTickTimeDelayHelperFactory.getInstance_0()
        self.gameGlobalsFactory_pGD@NODE_ID@GDNode = GameGlobalsFactory.getInstance_0()
        self.gdStrings_pGD@NODE_ID@GDNode = GDStrings.getInstance_0()
        self.gdBehaviorUtil_pGD@NODE_ID@GDNode = GDBehaviorUtil.getInstance_0()
        self.abeClientInformation_pGD@NODE_ID@GDNode = GDGameSoftwareInfo.jget_TEMP_HACK_CLIENT_INFORMATION()
        self.gdUtil_pGD@NODE_ID@GDNode = GDUtil.getInstance_0()
        self.gameGlobals_pGD@NODE_ID@GDNode = GDGameGlobals.getInstance_0()
        self.gdExtensionGDNodes_pGD@NODE_ID@GDNode = GDExtensionGDNodes.getInstance_0()
        self.globalResources_pGD@NODE_ID@GDNode = GDGlobalsGDResources.getInstance_0()
        self.gdGlobalsObjectsFactory_pGD@NODE_ID@GDNode = GDGlobalsGDObjectsFactory.getInstance_0()
        self.globals_pGD@NODE_ID@GDNode = GD0SpecialAnimationGlobals.getInstance_0()
        self.gdObjectsFactory_pGD@NODE_ID@GDNode = GD0GDObjectsFactory.getInstance_0()
        self.imageResources_pGD@NODE_ID@GDNode = GD0SpecialAnimationImageResources.getInstance_0()
        self.resources_pGD@NODE_ID@GDNode = GD0SpecialAnimationGDResources.getInstance_0()
        self.scale_pGD@NODE_ID@GDNode = GD0LayoutUtil.getInstance_0().scale
        return self
    
    func jinit_GD@NODE_ID@GDNode_0():
        super.jinit_GDNode_1(@NODE_ID@)
        self.jfields_GD@NODE_ID@GDNode()
        if JThrowable.any_pending and JThrowable.pending != null: return self
        return self
    
    func process_0():
        var result = true
        while true:
            var gameLayerArray = self.gameGlobals_pGD@NODE_ID@GDNode.tempGameLayerArray
            var </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayerList = self.globals_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayerList
            var size2 = </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayerList.size_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            var </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer = null
            var </xsl:text><xsl:value-of select="$arg0"/><xsl:text> = null
            if true:
                var index2 = 0
                while (index2 &lt; size2):
                    </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer = </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayerList.get_1(index2)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    </xsl:text><xsl:value-of select="$arg0"/><xsl:text> = </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer.gdObject
                    </xsl:text><xsl:value-of select="$arg0"/><xsl:text>.setX_1_double((</xsl:text><xsl:value-of select="$arg0"/><xsl:text>.xP + (20 * self.gdUtil_pGD@NODE_ID@GDNode.Variable_1_int(self.globals_pGD@NODE_ID@GDNode.enemyDirection))))
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer.updatePosition_0()
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    index2 = J.jint(index2 + 1)
            if JThrowable.any_pending and JThrowable.pending != null: break
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            self.logUtil.put_4((J.jstrs(self.commonStrings.EXCEPTION_LABEL) + J.jstrs(self.ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode)), self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return result
    
    func processMotion_2(motionGestureEvent, lastMotionGestureInput):
        super.processMotionStats_1(motionGestureEvent)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return process_0()
    
    func processGD_1(gameLayerArray):
        while true:
            var </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer = gameLayerArray[5]
            var </xsl:text><xsl:value-of select="$arg0"/><xsl:text> = </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer.gdObject
            </xsl:text><xsl:value-of select="$arg0"/><xsl:text>.setX_1_double((</xsl:text><xsl:value-of select="$arg0"/><xsl:text>.xP + (20 * self.gdUtil_pGD@NODE_ID@GDNode.Variable_1_int(self.globals_pGD@NODE_ID@GDNode.enemyDirection))))
            if JThrowable.any_pending and JThrowable.pending != null: break
            </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer.updatePosition_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            self.logUtil.put_4((J.jstrs(self.commonStrings.EXCEPTION_LABEL) + J.jstrs(self.ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode)), self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    
    func processGDGameLayer_3(gameLayer, x, y):
        var gdObject = gameLayer.gdObject
        processGDObject_3(gdObject, x, y)
        if JThrowable.any_pending and JThrowable.pending != null: return
    
    func processGDObject_3(gdObject, x, y):
        gdObject.setX_1_int(x)
        if JThrowable.any_pending and JThrowable.pending != null: return
</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="actions68">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:variable name="arg0" select="translate(normalize-space(parameters[1]),'&quot;','')"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>class GD@NODE_ID@GDNode extends GDNode:
    const jinterfaces_GD@NODE_ID@GDNode = " "
    const jclassname_GD@NODE_ID@GDNode = "org.allbinary.game.canvas.node.action.GD@NODE_ID@GDNode"
    var jouter = null
    static func jnew(o):
        var r = GD@NODE_ID@GDNode.new()
        r.jouter = o
        return r
    var nullUtil_pGD@NODE_ID@GDNode = null
    var arrayUtil_pGD@NODE_ID@GDNode = null
    var stringUtil_pGD@NODE_ID@GDNode = null
    var tsUtil_pGD@NODE_ID@GDNode = null
    var basicColorUtil_pGD@NODE_ID@GDNode = null
    var virtualKeyboardEventHandler_pGD@NODE_ID@GDNode = null
    var smallBasicColorCacheFactory_pGD@NODE_ID@GDNode = null
    var gameTickTimeDelayHelper_pGD@NODE_ID@GDNode = null
    var gameGlobalsFactory_pGD@NODE_ID@GDNode = null
    var gdStrings_pGD@NODE_ID@GDNode = null
    var gdBehaviorUtil_pGD@NODE_ID@GDNode = null
    var abeClientInformation_pGD@NODE_ID@GDNode = null
    var gdUtil_pGD@NODE_ID@GDNode = null
    var gameGlobals_pGD@NODE_ID@GDNode = null
    var gdExtensionGDNodes_pGD@NODE_ID@GDNode = null
    var globalResources_pGD@NODE_ID@GDNode = null
    var gdGlobalsObjectsFactory_pGD@NODE_ID@GDNode = null
    var globals_pGD@NODE_ID@GDNode = null
    var gdObjectsFactory_pGD@NODE_ID@GDNode = null
    var imageResources_pGD@NODE_ID@GDNode = null
    var resources_pGD@NODE_ID@GDNode = null
    var scale_pGD@NODE_ID@GDNode = 0.0
    var ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode = "B: Action nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ type=MettreX parameters=</xsl:text><xsl:value-of select="$arg0"/><xsl:text>,+,20 * this.gdUtil.Variable(this.globals.enemyDirection),"
    
    func jfields_GD@NODE_ID@GDNode():
        self.nullUtil_pGD@NODE_ID@GDNode = NullUtil.getInstance_0()
        self.arrayUtil_pGD@NODE_ID@GDNode = ArrayUtil.getInstance_0()
        self.stringUtil_pGD@NODE_ID@GDNode = StringUtil.getInstance_0()
        self.tsUtil_pGD@NODE_ID@GDNode = TsUtil.getInstance_0()
        self.basicColorUtil_pGD@NODE_ID@GDNode = BasicColorUtil.getInstance_0()
        self.virtualKeyboardEventHandler_pGD@NODE_ID@GDNode = VirtualKeyboardEventHandler.getInstance_0()
        self.smallBasicColorCacheFactory_pGD@NODE_ID@GDNode = SmallBasicColorCacheFactory.getInstance_0()
        self.gameTickTimeDelayHelper_pGD@NODE_ID@GDNode = GameTickTimeDelayHelperFactory.getInstance_0()
        self.gameGlobalsFactory_pGD@NODE_ID@GDNode = GameGlobalsFactory.getInstance_0()
        self.gdStrings_pGD@NODE_ID@GDNode = GDStrings.getInstance_0()
        self.gdBehaviorUtil_pGD@NODE_ID@GDNode = GDBehaviorUtil.getInstance_0()
        self.abeClientInformation_pGD@NODE_ID@GDNode = GDGameSoftwareInfo.jget_TEMP_HACK_CLIENT_INFORMATION()
        self.gdUtil_pGD@NODE_ID@GDNode = GDUtil.getInstance_0()
        self.gameGlobals_pGD@NODE_ID@GDNode = GDGameGlobals.getInstance_0()
        self.gdExtensionGDNodes_pGD@NODE_ID@GDNode = GDExtensionGDNodes.getInstance_0()
        self.globalResources_pGD@NODE_ID@GDNode = GDGlobalsGDResources.getInstance_0()
        self.gdGlobalsObjectsFactory_pGD@NODE_ID@GDNode = GDGlobalsGDObjectsFactory.getInstance_0()
        self.globals_pGD@NODE_ID@GDNode = GD0SpecialAnimationGlobals.getInstance_0()
        self.gdObjectsFactory_pGD@NODE_ID@GDNode = GD0GDObjectsFactory.getInstance_0()
        self.imageResources_pGD@NODE_ID@GDNode = GD0SpecialAnimationImageResources.getInstance_0()
        self.resources_pGD@NODE_ID@GDNode = GD0SpecialAnimationGDResources.getInstance_0()
        self.scale_pGD@NODE_ID@GDNode = GD0LayoutUtil.getInstance_0().scale
        return self
    
    func jinit_GD@NODE_ID@GDNode_0():
        super.jinit_GDNode_1(@NODE_ID@)
        self.jfields_GD@NODE_ID@GDNode()
        if JThrowable.any_pending and JThrowable.pending != null: return self
        return self
    
    func process_0():
        var result = true
        while true:
            var gameLayerArray = self.gameGlobals_pGD@NODE_ID@GDNode.tempGameLayerArray
            var </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayerList = self.globals_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayerList
            var size2 = </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayerList.size_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            var </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer = null
            var </xsl:text><xsl:value-of select="$arg0"/><xsl:text> = null
            if true:
                var index2 = 0
                while (index2 &lt; size2):
                    </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer = </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayerList.get_1(index2)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    </xsl:text><xsl:value-of select="$arg0"/><xsl:text> = </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer.gdObject
                    </xsl:text><xsl:value-of select="$arg0"/><xsl:text>.setX_1_double((</xsl:text><xsl:value-of select="$arg0"/><xsl:text>.xP + (20 * self.gdUtil_pGD@NODE_ID@GDNode.Variable_1_int(self.globals_pGD@NODE_ID@GDNode.enemyDirection))))
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer.updatePosition_0()
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    index2 = J.jint(index2 + 1)
            if JThrowable.any_pending and JThrowable.pending != null: break
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            self.logUtil.put_4((J.jstrs(self.commonStrings.EXCEPTION_LABEL) + J.jstrs(self.ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode)), self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return result
    
    func processMotion_2(motionGestureEvent, lastMotionGestureInput):
        super.processMotionStats_1(motionGestureEvent)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return process_0()
    
    func processGD_1(gameLayerArray):
        while true:
            var </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer = gameLayerArray[6]
            var </xsl:text><xsl:value-of select="$arg0"/><xsl:text> = </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer.gdObject
            </xsl:text><xsl:value-of select="$arg0"/><xsl:text>.setX_1_double((</xsl:text><xsl:value-of select="$arg0"/><xsl:text>.xP + (20 * self.gdUtil_pGD@NODE_ID@GDNode.Variable_1_int(self.globals_pGD@NODE_ID@GDNode.enemyDirection))))
            if JThrowable.any_pending and JThrowable.pending != null: break
            </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer.updatePosition_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            self.logUtil.put_4((J.jstrs(self.commonStrings.EXCEPTION_LABEL) + J.jstrs(self.ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode)), self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    
    func processGDGameLayer_3(gameLayer, x, y):
        var gdObject = gameLayer.gdObject
        processGDObject_3(gdObject, x, y)
        if JThrowable.any_pending and JThrowable.pending != null: return
    
    func processGDObject_3(gdObject, x, y):
        gdObject.setX_1_int(x)
        if JThrowable.any_pending and JThrowable.pending != null: return
</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="actions69">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:variable name="arg0" select="translate(normalize-space(parameters[2]),'&quot;','')"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>class GD@NODE_ID@GDNode extends GDNode:
    const jinterfaces_GD@NODE_ID@GDNode = " "
    const jclassname_GD@NODE_ID@GDNode = "org.allbinary.game.canvas.node.action.GD@NODE_ID@GDNode"
    var jouter = null
    static func jnew(o):
        var r = GD@NODE_ID@GDNode.new()
        r.jouter = o
        return r
    var nullUtil_pGD@NODE_ID@GDNode = null
    var arrayUtil_pGD@NODE_ID@GDNode = null
    var stringUtil_pGD@NODE_ID@GDNode = null
    var tsUtil_pGD@NODE_ID@GDNode = null
    var basicColorUtil_pGD@NODE_ID@GDNode = null
    var virtualKeyboardEventHandler_pGD@NODE_ID@GDNode = null
    var smallBasicColorCacheFactory_pGD@NODE_ID@GDNode = null
    var gameTickTimeDelayHelper_pGD@NODE_ID@GDNode = null
    var gameGlobalsFactory_pGD@NODE_ID@GDNode = null
    var gdStrings_pGD@NODE_ID@GDNode = null
    var gdBehaviorUtil_pGD@NODE_ID@GDNode = null
    var abeClientInformation_pGD@NODE_ID@GDNode = null
    var gdUtil_pGD@NODE_ID@GDNode = null
    var gameGlobals_pGD@NODE_ID@GDNode = null
    var gdExtensionGDNodes_pGD@NODE_ID@GDNode = null
    var globalResources_pGD@NODE_ID@GDNode = null
    var gdGlobalsObjectsFactory_pGD@NODE_ID@GDNode = null
    var globals_pGD@NODE_ID@GDNode = null
    var gdObjectsFactory_pGD@NODE_ID@GDNode = null
    var imageResources_pGD@NODE_ID@GDNode = null
    var resources_pGD@NODE_ID@GDNode = null
    var scale_pGD@NODE_ID@GDNode = 0.0
    var ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode = "B: Action nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ type=ResetTimer parameters=,</xsl:text><xsl:value-of select="$arg0"/><xsl:text>,"
    
    func jfields_GD@NODE_ID@GDNode():
        self.nullUtil_pGD@NODE_ID@GDNode = NullUtil.getInstance_0()
        self.arrayUtil_pGD@NODE_ID@GDNode = ArrayUtil.getInstance_0()
        self.stringUtil_pGD@NODE_ID@GDNode = StringUtil.getInstance_0()
        self.tsUtil_pGD@NODE_ID@GDNode = TsUtil.getInstance_0()
        self.basicColorUtil_pGD@NODE_ID@GDNode = BasicColorUtil.getInstance_0()
        self.virtualKeyboardEventHandler_pGD@NODE_ID@GDNode = VirtualKeyboardEventHandler.getInstance_0()
        self.smallBasicColorCacheFactory_pGD@NODE_ID@GDNode = SmallBasicColorCacheFactory.getInstance_0()
        self.gameTickTimeDelayHelper_pGD@NODE_ID@GDNode = GameTickTimeDelayHelperFactory.getInstance_0()
        self.gameGlobalsFactory_pGD@NODE_ID@GDNode = GameGlobalsFactory.getInstance_0()
        self.gdStrings_pGD@NODE_ID@GDNode = GDStrings.getInstance_0()
        self.gdBehaviorUtil_pGD@NODE_ID@GDNode = GDBehaviorUtil.getInstance_0()
        self.abeClientInformation_pGD@NODE_ID@GDNode = GDGameSoftwareInfo.jget_TEMP_HACK_CLIENT_INFORMATION()
        self.gdUtil_pGD@NODE_ID@GDNode = GDUtil.getInstance_0()
        self.gameGlobals_pGD@NODE_ID@GDNode = GDGameGlobals.getInstance_0()
        self.gdExtensionGDNodes_pGD@NODE_ID@GDNode = GDExtensionGDNodes.getInstance_0()
        self.globalResources_pGD@NODE_ID@GDNode = GDGlobalsGDResources.getInstance_0()
        self.gdGlobalsObjectsFactory_pGD@NODE_ID@GDNode = GDGlobalsGDObjectsFactory.getInstance_0()
        self.globals_pGD@NODE_ID@GDNode = GD0SpecialAnimationGlobals.getInstance_0()
        self.gdObjectsFactory_pGD@NODE_ID@GDNode = GD0GDObjectsFactory.getInstance_0()
        self.imageResources_pGD@NODE_ID@GDNode = GD0SpecialAnimationImageResources.getInstance_0()
        self.resources_pGD@NODE_ID@GDNode = GD0SpecialAnimationGDResources.getInstance_0()
        self.scale_pGD@NODE_ID@GDNode = GD0LayoutUtil.getInstance_0().scale
        return self
    
    func jinit_GD@NODE_ID@GDNode_0():
        super.jinit_GDNode_1(@NODE_ID@)
        self.jfields_GD@NODE_ID@GDNode()
        if JThrowable.any_pending and JThrowable.pending != null: return self
        return self
    
    func process_0():
        super.processStats_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        self.globals_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text>TimeDelayHelper.setStartTime_1(self.gdUtil_pGD@NODE_ID@GDNode.globalsGameTickTimeDelayHelper.lastStartTime)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    
    func processIndex_1(index):
        return process_0()
    
    func processMotion_2(motionGestureEvent, lastMotionGestureInput):
        super.processMotionStats_1(motionGestureEvent)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return process_0()
    
    func processGD_1(gameLayerArray):
        super.processGDStats_1(gameLayerArray)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        while true:
            var jreturnN240588 = process_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            return jreturnN240588
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            self.logUtil.put_4((J.jstrs(self.commonStrings.EXCEPTION_LABEL) + J.jstrs(self.ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode)), self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    
    func processGDGameLayer_3(gameLayer, x, y):
        var gdObject = gameLayer.gdObject
        processGDObject_3(gdObject, x, y)
        if JThrowable.any_pending and JThrowable.pending != null: return
    
    func processGDObject_3(gdObject, x, y):
        JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
        return
</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="actions70">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>class GD@NODE_ID@GDNode extends GDNode:
    const jinterfaces_GD@NODE_ID@GDNode = " "
    const jclassname_GD@NODE_ID@GDNode = "org.allbinary.game.canvas.node.action.GD@NODE_ID@GDNode"
    var jouter = null
    static func jnew(o):
        var r = GD@NODE_ID@GDNode.new()
        r.jouter = o
        return r
    var nullUtil_pGD@NODE_ID@GDNode = null
    var arrayUtil_pGD@NODE_ID@GDNode = null
    var stringUtil_pGD@NODE_ID@GDNode = null
    var tsUtil_pGD@NODE_ID@GDNode = null
    var basicColorUtil_pGD@NODE_ID@GDNode = null
    var virtualKeyboardEventHandler_pGD@NODE_ID@GDNode = null
    var smallBasicColorCacheFactory_pGD@NODE_ID@GDNode = null
    var gameTickTimeDelayHelper_pGD@NODE_ID@GDNode = null
    var gameGlobalsFactory_pGD@NODE_ID@GDNode = null
    var gdStrings_pGD@NODE_ID@GDNode = null
    var gdBehaviorUtil_pGD@NODE_ID@GDNode = null
    var abeClientInformation_pGD@NODE_ID@GDNode = null
    var gdUtil_pGD@NODE_ID@GDNode = null
    var gameGlobals_pGD@NODE_ID@GDNode = null
    var gdExtensionGDNodes_pGD@NODE_ID@GDNode = null
    var globalResources_pGD@NODE_ID@GDNode = null
    var gdGlobalsObjectsFactory_pGD@NODE_ID@GDNode = null
    var globals_pGD@NODE_ID@GDNode = null
    var gdObjectsFactory_pGD@NODE_ID@GDNode = null
    var imageResources_pGD@NODE_ID@GDNode = null
    var resources_pGD@NODE_ID@GDNode = null
    var scale_pGD@NODE_ID@GDNode = 0.0
    var ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode = "B: Action nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ type=PlaySoundOnChannel parameters=,lowrandom.ogg,0,30,100,,"
    
    func jfields_GD@NODE_ID@GDNode():
        self.nullUtil_pGD@NODE_ID@GDNode = NullUtil.getInstance_0()
        self.arrayUtil_pGD@NODE_ID@GDNode = ArrayUtil.getInstance_0()
        self.stringUtil_pGD@NODE_ID@GDNode = StringUtil.getInstance_0()
        self.tsUtil_pGD@NODE_ID@GDNode = TsUtil.getInstance_0()
        self.basicColorUtil_pGD@NODE_ID@GDNode = BasicColorUtil.getInstance_0()
        self.virtualKeyboardEventHandler_pGD@NODE_ID@GDNode = VirtualKeyboardEventHandler.getInstance_0()
        self.smallBasicColorCacheFactory_pGD@NODE_ID@GDNode = SmallBasicColorCacheFactory.getInstance_0()
        self.gameTickTimeDelayHelper_pGD@NODE_ID@GDNode = GameTickTimeDelayHelperFactory.getInstance_0()
        self.gameGlobalsFactory_pGD@NODE_ID@GDNode = GameGlobalsFactory.getInstance_0()
        self.gdStrings_pGD@NODE_ID@GDNode = GDStrings.getInstance_0()
        self.gdBehaviorUtil_pGD@NODE_ID@GDNode = GDBehaviorUtil.getInstance_0()
        self.abeClientInformation_pGD@NODE_ID@GDNode = GDGameSoftwareInfo.jget_TEMP_HACK_CLIENT_INFORMATION()
        self.gdUtil_pGD@NODE_ID@GDNode = GDUtil.getInstance_0()
        self.gameGlobals_pGD@NODE_ID@GDNode = GDGameGlobals.getInstance_0()
        self.gdExtensionGDNodes_pGD@NODE_ID@GDNode = GDExtensionGDNodes.getInstance_0()
        self.globalResources_pGD@NODE_ID@GDNode = GDGlobalsGDResources.getInstance_0()
        self.gdGlobalsObjectsFactory_pGD@NODE_ID@GDNode = GDGlobalsGDObjectsFactory.getInstance_0()
        self.globals_pGD@NODE_ID@GDNode = GD0SpecialAnimationGlobals.getInstance_0()
        self.gdObjectsFactory_pGD@NODE_ID@GDNode = GD0GDObjectsFactory.getInstance_0()
        self.imageResources_pGD@NODE_ID@GDNode = GD0SpecialAnimationImageResources.getInstance_0()
        self.resources_pGD@NODE_ID@GDNode = GD0SpecialAnimationGDResources.getInstance_0()
        self.scale_pGD@NODE_ID@GDNode = GD0LayoutUtil.getInstance_0().scale
        return self
    
    func jinit_GD@NODE_ID@GDNode_0():
        super.jinit_GDNode_1(@NODE_ID@)
        self.jfields_GD@NODE_ID@GDNode()
        if JThrowable.any_pending and JThrowable.pending != null: return self
        return self
    
    func process_0():
        super.processStats_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        while true:
            var sound = GDLowrandomSound.getInstance_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            var player = sound.getPlayerP_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            var leftVolume = 100
            var rightVolume = 100
            var volume = 100
            leftVolume = volume
            rightVolume = volume
            player.setVolume_2(leftVolume, rightVolume)
            if JThrowable.any_pending and JThrowable.pending != null: break
            if (not self.gameGlobals_pGD@NODE_ID@GDNode.channelSoundArray[0].contains_1(sound)):
                self.gameGlobals_pGD@NODE_ID@GDNode.channelSoundArray[0].add_1(sound)
                if JThrowable.any_pending and JThrowable.pending != null: break
            if JThrowable.any_pending and JThrowable.pending != null: break
            player.start_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            self.logUtil.put_4(self.ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode, self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    
    func processIndex_1(index):
        return process_0()
    
    func processMotion_2(motionGestureEvent, lastMotionGestureInput):
        super.processMotionStats_1(motionGestureEvent)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return process_0()
    
    func processGD_1(gameLayerArray):
        super.processGDStats_1(gameLayerArray)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        while true:
            var jreturnN243287 = process_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            return jreturnN243287
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            self.logUtil.put_4((J.jstrs(self.commonStrings.EXCEPTION_LABEL) + J.jstrs(self.ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode)), self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    
    func processGDGameLayer_3(gameLayer, x, y):
        var gdObject = gameLayer.gdObject
        processGDObject_3(gdObject, x, y)
        if JThrowable.any_pending and JThrowable.pending != null: return
    
    func processGDObject_3(gdObject, x, y):
        JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
        return
</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="actions71">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:variable name="arg0" select="translate(normalize-space(parameters[1]),'&quot;','')"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>class GD@NODE_ID@GDNode extends GDNode:
    const jinterfaces_GD@NODE_ID@GDNode = " "
    const jclassname_GD@NODE_ID@GDNode = "org.allbinary.game.canvas.node.action.GD@NODE_ID@GDNode"
    var jouter = null
    static func jnew(o):
        var r = GD@NODE_ID@GDNode.new()
        r.jouter = o
        return r
    var nullUtil_pGD@NODE_ID@GDNode = null
    var arrayUtil_pGD@NODE_ID@GDNode = null
    var stringUtil_pGD@NODE_ID@GDNode = null
    var tsUtil_pGD@NODE_ID@GDNode = null
    var basicColorUtil_pGD@NODE_ID@GDNode = null
    var virtualKeyboardEventHandler_pGD@NODE_ID@GDNode = null
    var smallBasicColorCacheFactory_pGD@NODE_ID@GDNode = null
    var gameTickTimeDelayHelper_pGD@NODE_ID@GDNode = null
    var gameGlobalsFactory_pGD@NODE_ID@GDNode = null
    var gdStrings_pGD@NODE_ID@GDNode = null
    var gdBehaviorUtil_pGD@NODE_ID@GDNode = null
    var abeClientInformation_pGD@NODE_ID@GDNode = null
    var gdUtil_pGD@NODE_ID@GDNode = null
    var gameGlobals_pGD@NODE_ID@GDNode = null
    var gdExtensionGDNodes_pGD@NODE_ID@GDNode = null
    var globalResources_pGD@NODE_ID@GDNode = null
    var gdGlobalsObjectsFactory_pGD@NODE_ID@GDNode = null
    var globals_pGD@NODE_ID@GDNode = null
    var gdObjectsFactory_pGD@NODE_ID@GDNode = null
    var imageResources_pGD@NODE_ID@GDNode = null
    var resources_pGD@NODE_ID@GDNode = null
    var scale_pGD@NODE_ID@GDNode = 0.0
    var ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode = "B: Action nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ type=ModVarScene parameters=</xsl:text><xsl:value-of select="$arg0"/><xsl:text>,=,-1,"
    
    func jfields_GD@NODE_ID@GDNode():
        self.nullUtil_pGD@NODE_ID@GDNode = NullUtil.getInstance_0()
        self.arrayUtil_pGD@NODE_ID@GDNode = ArrayUtil.getInstance_0()
        self.stringUtil_pGD@NODE_ID@GDNode = StringUtil.getInstance_0()
        self.tsUtil_pGD@NODE_ID@GDNode = TsUtil.getInstance_0()
        self.basicColorUtil_pGD@NODE_ID@GDNode = BasicColorUtil.getInstance_0()
        self.virtualKeyboardEventHandler_pGD@NODE_ID@GDNode = VirtualKeyboardEventHandler.getInstance_0()
        self.smallBasicColorCacheFactory_pGD@NODE_ID@GDNode = SmallBasicColorCacheFactory.getInstance_0()
        self.gameTickTimeDelayHelper_pGD@NODE_ID@GDNode = GameTickTimeDelayHelperFactory.getInstance_0()
        self.gameGlobalsFactory_pGD@NODE_ID@GDNode = GameGlobalsFactory.getInstance_0()
        self.gdStrings_pGD@NODE_ID@GDNode = GDStrings.getInstance_0()
        self.gdBehaviorUtil_pGD@NODE_ID@GDNode = GDBehaviorUtil.getInstance_0()
        self.abeClientInformation_pGD@NODE_ID@GDNode = GDGameSoftwareInfo.jget_TEMP_HACK_CLIENT_INFORMATION()
        self.gdUtil_pGD@NODE_ID@GDNode = GDUtil.getInstance_0()
        self.gameGlobals_pGD@NODE_ID@GDNode = GDGameGlobals.getInstance_0()
        self.gdExtensionGDNodes_pGD@NODE_ID@GDNode = GDExtensionGDNodes.getInstance_0()
        self.globalResources_pGD@NODE_ID@GDNode = GDGlobalsGDResources.getInstance_0()
        self.gdGlobalsObjectsFactory_pGD@NODE_ID@GDNode = GDGlobalsGDObjectsFactory.getInstance_0()
        self.globals_pGD@NODE_ID@GDNode = GD0SpecialAnimationGlobals.getInstance_0()
        self.gdObjectsFactory_pGD@NODE_ID@GDNode = GD0GDObjectsFactory.getInstance_0()
        self.imageResources_pGD@NODE_ID@GDNode = GD0SpecialAnimationImageResources.getInstance_0()
        self.resources_pGD@NODE_ID@GDNode = GD0SpecialAnimationGDResources.getInstance_0()
        self.scale_pGD@NODE_ID@GDNode = GD0LayoutUtil.getInstance_0().scale
        return self
    
    func jinit_GD@NODE_ID@GDNode_0():
        super.jinit_GDNode_1(@NODE_ID@)
        self.jfields_GD@NODE_ID@GDNode()
        if JThrowable.any_pending and JThrowable.pending != null: return self
        return self
    
    func process_0():
        super.processStats_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        while true:
            self.globals_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text> = J.jint(-1)
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            self.logUtil.put_4((J.jstrs(self.commonStrings.EXCEPTION_LABEL) + J.jstrs(self.ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode)), self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    
    func processMotion_2(motionGestureEvent, lastMotionGestureInput):
        super.processMotionStats_1(motionGestureEvent)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return process_0()
    
    func processGD_1(gameLayerArray):
        super.processGDStats_1(gameLayerArray)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        while true:
            var EnemyGDGameLayer = gameLayerArray[0]
            var Enemy = EnemyGDGameLayer.gdObject
            self.globals_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text> = J.jint(-1)
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            self.logUtil.put_4((J.jstrs(self.commonStrings.EXCEPTION_LABEL) + J.jstrs(self.ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode)), self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    
    func processGDGameLayer_3(gameLayer, x, y):
        var gdObject = gameLayer.gdObject
        processGDObject_3(gdObject, x, y)
        if JThrowable.any_pending and JThrowable.pending != null: return
    
    func processGDObject_3(gdObject, x, y):
        JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
        return
</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="actions72">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:variable name="arg0" select="translate(normalize-space(parameters[1]),'&quot;','')"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>class GD@NODE_ID@GDNode extends GDNode:
    const jinterfaces_GD@NODE_ID@GDNode = " "
    const jclassname_GD@NODE_ID@GDNode = "org.allbinary.game.canvas.node.action.GD@NODE_ID@GDNode"
    var jouter = null
    static func jnew(o):
        var r = GD@NODE_ID@GDNode.new()
        r.jouter = o
        return r
    var nullUtil_pGD@NODE_ID@GDNode = null
    var arrayUtil_pGD@NODE_ID@GDNode = null
    var stringUtil_pGD@NODE_ID@GDNode = null
    var tsUtil_pGD@NODE_ID@GDNode = null
    var basicColorUtil_pGD@NODE_ID@GDNode = null
    var virtualKeyboardEventHandler_pGD@NODE_ID@GDNode = null
    var smallBasicColorCacheFactory_pGD@NODE_ID@GDNode = null
    var gameTickTimeDelayHelper_pGD@NODE_ID@GDNode = null
    var gameGlobalsFactory_pGD@NODE_ID@GDNode = null
    var gdStrings_pGD@NODE_ID@GDNode = null
    var gdBehaviorUtil_pGD@NODE_ID@GDNode = null
    var abeClientInformation_pGD@NODE_ID@GDNode = null
    var gdUtil_pGD@NODE_ID@GDNode = null
    var gameGlobals_pGD@NODE_ID@GDNode = null
    var gdExtensionGDNodes_pGD@NODE_ID@GDNode = null
    var globalResources_pGD@NODE_ID@GDNode = null
    var gdGlobalsObjectsFactory_pGD@NODE_ID@GDNode = null
    var globals_pGD@NODE_ID@GDNode = null
    var gdObjectsFactory_pGD@NODE_ID@GDNode = null
    var imageResources_pGD@NODE_ID@GDNode = null
    var resources_pGD@NODE_ID@GDNode = null
    var scale_pGD@NODE_ID@GDNode = 0.0
    var ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode = "B: Action nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ type=ModVarScene parameters=</xsl:text><xsl:value-of select="$arg0"/><xsl:text>,=,125 * this.gdUtil.GlobalVariable(this.gameGlobals.difficultyNominator) / this.gdUtil.GlobalVariable(this.gameGlobals.defaultDenominator),"
    
    func jfields_GD@NODE_ID@GDNode():
        self.nullUtil_pGD@NODE_ID@GDNode = NullUtil.getInstance_0()
        self.arrayUtil_pGD@NODE_ID@GDNode = ArrayUtil.getInstance_0()
        self.stringUtil_pGD@NODE_ID@GDNode = StringUtil.getInstance_0()
        self.tsUtil_pGD@NODE_ID@GDNode = TsUtil.getInstance_0()
        self.basicColorUtil_pGD@NODE_ID@GDNode = BasicColorUtil.getInstance_0()
        self.virtualKeyboardEventHandler_pGD@NODE_ID@GDNode = VirtualKeyboardEventHandler.getInstance_0()
        self.smallBasicColorCacheFactory_pGD@NODE_ID@GDNode = SmallBasicColorCacheFactory.getInstance_0()
        self.gameTickTimeDelayHelper_pGD@NODE_ID@GDNode = GameTickTimeDelayHelperFactory.getInstance_0()
        self.gameGlobalsFactory_pGD@NODE_ID@GDNode = GameGlobalsFactory.getInstance_0()
        self.gdStrings_pGD@NODE_ID@GDNode = GDStrings.getInstance_0()
        self.gdBehaviorUtil_pGD@NODE_ID@GDNode = GDBehaviorUtil.getInstance_0()
        self.abeClientInformation_pGD@NODE_ID@GDNode = GDGameSoftwareInfo.jget_TEMP_HACK_CLIENT_INFORMATION()
        self.gdUtil_pGD@NODE_ID@GDNode = GDUtil.getInstance_0()
        self.gameGlobals_pGD@NODE_ID@GDNode = GDGameGlobals.getInstance_0()
        self.gdExtensionGDNodes_pGD@NODE_ID@GDNode = GDExtensionGDNodes.getInstance_0()
        self.globalResources_pGD@NODE_ID@GDNode = GDGlobalsGDResources.getInstance_0()
        self.gdGlobalsObjectsFactory_pGD@NODE_ID@GDNode = GDGlobalsGDObjectsFactory.getInstance_0()
        self.globals_pGD@NODE_ID@GDNode = GD0SpecialAnimationGlobals.getInstance_0()
        self.gdObjectsFactory_pGD@NODE_ID@GDNode = GD0GDObjectsFactory.getInstance_0()
        self.imageResources_pGD@NODE_ID@GDNode = GD0SpecialAnimationImageResources.getInstance_0()
        self.resources_pGD@NODE_ID@GDNode = GD0SpecialAnimationGDResources.getInstance_0()
        self.scale_pGD@NODE_ID@GDNode = GD0LayoutUtil.getInstance_0().scale
        return self
    
    func jinit_GD@NODE_ID@GDNode_0():
        super.jinit_GDNode_1(@NODE_ID@)
        self.jfields_GD@NODE_ID@GDNode()
        if JThrowable.any_pending and JThrowable.pending != null: return self
        return self
    
    func process_0():
        super.processStats_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        while true:
            self.globals_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text> = ((125 * self.gdUtil_pGD@NODE_ID@GDNode.GlobalVariable_1_int(self.gameGlobals_pGD@NODE_ID@GDNode.difficultyNominator)) / self.gdUtil_pGD@NODE_ID@GDNode.GlobalVariable_1_int(self.gameGlobals_pGD@NODE_ID@GDNode.defaultDenominator))
            if JThrowable.any_pending and JThrowable.pending != null: break
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            self.logUtil.put_4((J.jstrs(self.commonStrings.EXCEPTION_LABEL) + J.jstrs(self.ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode)), self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    
    func processMotion_2(motionGestureEvent, lastMotionGestureInput):
        super.processMotionStats_1(motionGestureEvent)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return process_0()
    
    func processGD_1(gameLayerArray):
        super.processGDStats_1(gameLayerArray)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        while true:
            self.globals_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text> = ((125 * self.gdUtil_pGD@NODE_ID@GDNode.GlobalVariable_1_int(self.gameGlobals_pGD@NODE_ID@GDNode.difficultyNominator)) / self.gdUtil_pGD@NODE_ID@GDNode.GlobalVariable_1_int(self.gameGlobals_pGD@NODE_ID@GDNode.defaultDenominator))
            if JThrowable.any_pending and JThrowable.pending != null: break
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            self.logUtil.put_4((J.jstrs(self.commonStrings.EXCEPTION_LABEL) + J.jstrs(self.ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode)), self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    
    func processGDGameLayer_3(gameLayer, x, y):
        var gdObject = gameLayer.gdObject
        processGDObject_3(gdObject, x, y)
        if JThrowable.any_pending and JThrowable.pending != null: return
    
    func processGDObject_3(gdObject, x, y):
        JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
        return
</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="actions73">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:variable name="arg0" select="translate(normalize-space(parameters[1]),'&quot;','')"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>class GD@NODE_ID@GDNode extends GDNode:
    const jinterfaces_GD@NODE_ID@GDNode = " "
    const jclassname_GD@NODE_ID@GDNode = "org.allbinary.game.canvas.node.action.GD@NODE_ID@GDNode"
    var jouter = null
    static func jnew(o):
        var r = GD@NODE_ID@GDNode.new()
        r.jouter = o
        return r
    var nullUtil_pGD@NODE_ID@GDNode = null
    var arrayUtil_pGD@NODE_ID@GDNode = null
    var stringUtil_pGD@NODE_ID@GDNode = null
    var tsUtil_pGD@NODE_ID@GDNode = null
    var basicColorUtil_pGD@NODE_ID@GDNode = null
    var virtualKeyboardEventHandler_pGD@NODE_ID@GDNode = null
    var smallBasicColorCacheFactory_pGD@NODE_ID@GDNode = null
    var gameTickTimeDelayHelper_pGD@NODE_ID@GDNode = null
    var gameGlobalsFactory_pGD@NODE_ID@GDNode = null
    var gdStrings_pGD@NODE_ID@GDNode = null
    var gdBehaviorUtil_pGD@NODE_ID@GDNode = null
    var abeClientInformation_pGD@NODE_ID@GDNode = null
    var gdUtil_pGD@NODE_ID@GDNode = null
    var gameGlobals_pGD@NODE_ID@GDNode = null
    var gdExtensionGDNodes_pGD@NODE_ID@GDNode = null
    var globalResources_pGD@NODE_ID@GDNode = null
    var gdGlobalsObjectsFactory_pGD@NODE_ID@GDNode = null
    var globals_pGD@NODE_ID@GDNode = null
    var gdObjectsFactory_pGD@NODE_ID@GDNode = null
    var imageResources_pGD@NODE_ID@GDNode = null
    var resources_pGD@NODE_ID@GDNode = null
    var scale_pGD@NODE_ID@GDNode = 0.0
    var ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode = "B: Action nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ type=ModVarScene parameters=</xsl:text><xsl:value-of select="$arg0"/><xsl:text>,=,200 * this.gdUtil.GlobalVariable(this.gameGlobals.difficultyNominator) / this.gdUtil.GlobalVariable(this.gameGlobals.defaultDenominator),"
    
    func jfields_GD@NODE_ID@GDNode():
        self.nullUtil_pGD@NODE_ID@GDNode = NullUtil.getInstance_0()
        self.arrayUtil_pGD@NODE_ID@GDNode = ArrayUtil.getInstance_0()
        self.stringUtil_pGD@NODE_ID@GDNode = StringUtil.getInstance_0()
        self.tsUtil_pGD@NODE_ID@GDNode = TsUtil.getInstance_0()
        self.basicColorUtil_pGD@NODE_ID@GDNode = BasicColorUtil.getInstance_0()
        self.virtualKeyboardEventHandler_pGD@NODE_ID@GDNode = VirtualKeyboardEventHandler.getInstance_0()
        self.smallBasicColorCacheFactory_pGD@NODE_ID@GDNode = SmallBasicColorCacheFactory.getInstance_0()
        self.gameTickTimeDelayHelper_pGD@NODE_ID@GDNode = GameTickTimeDelayHelperFactory.getInstance_0()
        self.gameGlobalsFactory_pGD@NODE_ID@GDNode = GameGlobalsFactory.getInstance_0()
        self.gdStrings_pGD@NODE_ID@GDNode = GDStrings.getInstance_0()
        self.gdBehaviorUtil_pGD@NODE_ID@GDNode = GDBehaviorUtil.getInstance_0()
        self.abeClientInformation_pGD@NODE_ID@GDNode = GDGameSoftwareInfo.jget_TEMP_HACK_CLIENT_INFORMATION()
        self.gdUtil_pGD@NODE_ID@GDNode = GDUtil.getInstance_0()
        self.gameGlobals_pGD@NODE_ID@GDNode = GDGameGlobals.getInstance_0()
        self.gdExtensionGDNodes_pGD@NODE_ID@GDNode = GDExtensionGDNodes.getInstance_0()
        self.globalResources_pGD@NODE_ID@GDNode = GDGlobalsGDResources.getInstance_0()
        self.gdGlobalsObjectsFactory_pGD@NODE_ID@GDNode = GDGlobalsGDObjectsFactory.getInstance_0()
        self.globals_pGD@NODE_ID@GDNode = GD0SpecialAnimationGlobals.getInstance_0()
        self.gdObjectsFactory_pGD@NODE_ID@GDNode = GD0GDObjectsFactory.getInstance_0()
        self.imageResources_pGD@NODE_ID@GDNode = GD0SpecialAnimationImageResources.getInstance_0()
        self.resources_pGD@NODE_ID@GDNode = GD0SpecialAnimationGDResources.getInstance_0()
        self.scale_pGD@NODE_ID@GDNode = GD0LayoutUtil.getInstance_0().scale
        return self
    
    func jinit_GD@NODE_ID@GDNode_0():
        super.jinit_GDNode_1(@NODE_ID@)
        self.jfields_GD@NODE_ID@GDNode()
        if JThrowable.any_pending and JThrowable.pending != null: return self
        return self
    
    func process_0():
        super.processStats_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        while true:
            self.globals_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text> = ((200 * self.gdUtil_pGD@NODE_ID@GDNode.GlobalVariable_1_int(self.gameGlobals_pGD@NODE_ID@GDNode.difficultyNominator)) / self.gdUtil_pGD@NODE_ID@GDNode.GlobalVariable_1_int(self.gameGlobals_pGD@NODE_ID@GDNode.defaultDenominator))
            if JThrowable.any_pending and JThrowable.pending != null: break
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            self.logUtil.put_4((J.jstrs(self.commonStrings.EXCEPTION_LABEL) + J.jstrs(self.ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode)), self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    
    func processMotion_2(motionGestureEvent, lastMotionGestureInput):
        super.processMotionStats_1(motionGestureEvent)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return process_0()
    
    func processGD_1(gameLayerArray):
        super.processGDStats_1(gameLayerArray)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        while true:
            self.globals_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text> = ((200 * self.gdUtil_pGD@NODE_ID@GDNode.GlobalVariable_1_int(self.gameGlobals_pGD@NODE_ID@GDNode.difficultyNominator)) / self.gdUtil_pGD@NODE_ID@GDNode.GlobalVariable_1_int(self.gameGlobals_pGD@NODE_ID@GDNode.defaultDenominator))
            if JThrowable.any_pending and JThrowable.pending != null: break
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            self.logUtil.put_4((J.jstrs(self.commonStrings.EXCEPTION_LABEL) + J.jstrs(self.ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode)), self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    
    func processGDGameLayer_3(gameLayer, x, y):
        var gdObject = gameLayer.gdObject
        processGDObject_3(gdObject, x, y)
        if JThrowable.any_pending and JThrowable.pending != null: return
    
    func processGDObject_3(gdObject, x, y):
        JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
        return
</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="actions74">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:variable name="arg0" select="translate(normalize-space(parameters[1]),'&quot;','')"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>class GD@NODE_ID@GDNode extends GDNode:
    const jinterfaces_GD@NODE_ID@GDNode = " "
    const jclassname_GD@NODE_ID@GDNode = "org.allbinary.game.canvas.node.action.GD@NODE_ID@GDNode"
    var jouter = null
    static func jnew(o):
        var r = GD@NODE_ID@GDNode.new()
        r.jouter = o
        return r
    var nullUtil_pGD@NODE_ID@GDNode = null
    var arrayUtil_pGD@NODE_ID@GDNode = null
    var stringUtil_pGD@NODE_ID@GDNode = null
    var tsUtil_pGD@NODE_ID@GDNode = null
    var basicColorUtil_pGD@NODE_ID@GDNode = null
    var virtualKeyboardEventHandler_pGD@NODE_ID@GDNode = null
    var smallBasicColorCacheFactory_pGD@NODE_ID@GDNode = null
    var gameTickTimeDelayHelper_pGD@NODE_ID@GDNode = null
    var gameGlobalsFactory_pGD@NODE_ID@GDNode = null
    var gdStrings_pGD@NODE_ID@GDNode = null
    var gdBehaviorUtil_pGD@NODE_ID@GDNode = null
    var abeClientInformation_pGD@NODE_ID@GDNode = null
    var gdUtil_pGD@NODE_ID@GDNode = null
    var gameGlobals_pGD@NODE_ID@GDNode = null
    var gdExtensionGDNodes_pGD@NODE_ID@GDNode = null
    var globalResources_pGD@NODE_ID@GDNode = null
    var gdGlobalsObjectsFactory_pGD@NODE_ID@GDNode = null
    var globals_pGD@NODE_ID@GDNode = null
    var gdObjectsFactory_pGD@NODE_ID@GDNode = null
    var imageResources_pGD@NODE_ID@GDNode = null
    var resources_pGD@NODE_ID@GDNode = null
    var scale_pGD@NODE_ID@GDNode = 0.0
    var ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode = "B: Action nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ type=ModVarScene parameters=</xsl:text><xsl:value-of select="$arg0"/><xsl:text>,=,300 * this.gdUtil.GlobalVariable(this.gameGlobals.difficultyNominator) / this.gdUtil.GlobalVariable(this.gameGlobals.defaultDenominator),"
    
    func jfields_GD@NODE_ID@GDNode():
        self.nullUtil_pGD@NODE_ID@GDNode = NullUtil.getInstance_0()
        self.arrayUtil_pGD@NODE_ID@GDNode = ArrayUtil.getInstance_0()
        self.stringUtil_pGD@NODE_ID@GDNode = StringUtil.getInstance_0()
        self.tsUtil_pGD@NODE_ID@GDNode = TsUtil.getInstance_0()
        self.basicColorUtil_pGD@NODE_ID@GDNode = BasicColorUtil.getInstance_0()
        self.virtualKeyboardEventHandler_pGD@NODE_ID@GDNode = VirtualKeyboardEventHandler.getInstance_0()
        self.smallBasicColorCacheFactory_pGD@NODE_ID@GDNode = SmallBasicColorCacheFactory.getInstance_0()
        self.gameTickTimeDelayHelper_pGD@NODE_ID@GDNode = GameTickTimeDelayHelperFactory.getInstance_0()
        self.gameGlobalsFactory_pGD@NODE_ID@GDNode = GameGlobalsFactory.getInstance_0()
        self.gdStrings_pGD@NODE_ID@GDNode = GDStrings.getInstance_0()
        self.gdBehaviorUtil_pGD@NODE_ID@GDNode = GDBehaviorUtil.getInstance_0()
        self.abeClientInformation_pGD@NODE_ID@GDNode = GDGameSoftwareInfo.jget_TEMP_HACK_CLIENT_INFORMATION()
        self.gdUtil_pGD@NODE_ID@GDNode = GDUtil.getInstance_0()
        self.gameGlobals_pGD@NODE_ID@GDNode = GDGameGlobals.getInstance_0()
        self.gdExtensionGDNodes_pGD@NODE_ID@GDNode = GDExtensionGDNodes.getInstance_0()
        self.globalResources_pGD@NODE_ID@GDNode = GDGlobalsGDResources.getInstance_0()
        self.gdGlobalsObjectsFactory_pGD@NODE_ID@GDNode = GDGlobalsGDObjectsFactory.getInstance_0()
        self.globals_pGD@NODE_ID@GDNode = GD0SpecialAnimationGlobals.getInstance_0()
        self.gdObjectsFactory_pGD@NODE_ID@GDNode = GD0GDObjectsFactory.getInstance_0()
        self.imageResources_pGD@NODE_ID@GDNode = GD0SpecialAnimationImageResources.getInstance_0()
        self.resources_pGD@NODE_ID@GDNode = GD0SpecialAnimationGDResources.getInstance_0()
        self.scale_pGD@NODE_ID@GDNode = GD0LayoutUtil.getInstance_0().scale
        return self
    
    func jinit_GD@NODE_ID@GDNode_0():
        super.jinit_GDNode_1(@NODE_ID@)
        self.jfields_GD@NODE_ID@GDNode()
        if JThrowable.any_pending and JThrowable.pending != null: return self
        return self
    
    func process_0():
        super.processStats_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        while true:
            self.globals_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text> = ((300 * self.gdUtil_pGD@NODE_ID@GDNode.GlobalVariable_1_int(self.gameGlobals_pGD@NODE_ID@GDNode.difficultyNominator)) / self.gdUtil_pGD@NODE_ID@GDNode.GlobalVariable_1_int(self.gameGlobals_pGD@NODE_ID@GDNode.defaultDenominator))
            if JThrowable.any_pending and JThrowable.pending != null: break
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            self.logUtil.put_4((J.jstrs(self.commonStrings.EXCEPTION_LABEL) + J.jstrs(self.ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode)), self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    
    func processMotion_2(motionGestureEvent, lastMotionGestureInput):
        super.processMotionStats_1(motionGestureEvent)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return process_0()
    
    func processGD_1(gameLayerArray):
        super.processGDStats_1(gameLayerArray)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        while true:
            self.globals_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text> = ((300 * self.gdUtil_pGD@NODE_ID@GDNode.GlobalVariable_1_int(self.gameGlobals_pGD@NODE_ID@GDNode.difficultyNominator)) / self.gdUtil_pGD@NODE_ID@GDNode.GlobalVariable_1_int(self.gameGlobals_pGD@NODE_ID@GDNode.defaultDenominator))
            if JThrowable.any_pending and JThrowable.pending != null: break
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            self.logUtil.put_4((J.jstrs(self.commonStrings.EXCEPTION_LABEL) + J.jstrs(self.ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode)), self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    
    func processGDGameLayer_3(gameLayer, x, y):
        var gdObject = gameLayer.gdObject
        processGDObject_3(gdObject, x, y)
        if JThrowable.any_pending and JThrowable.pending != null: return
    
    func processGDObject_3(gdObject, x, y):
        JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
        return
</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="actions75">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:variable name="arg0" select="translate(normalize-space(parameters[1]),'&quot;','')"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>class GD@NODE_ID@GDNode extends GDNode:
    const jinterfaces_GD@NODE_ID@GDNode = " "
    const jclassname_GD@NODE_ID@GDNode = "org.allbinary.game.canvas.node.action.GD@NODE_ID@GDNode"
    var jouter = null
    static func jnew(o):
        var r = GD@NODE_ID@GDNode.new()
        r.jouter = o
        return r
    var nullUtil_pGD@NODE_ID@GDNode = null
    var arrayUtil_pGD@NODE_ID@GDNode = null
    var stringUtil_pGD@NODE_ID@GDNode = null
    var tsUtil_pGD@NODE_ID@GDNode = null
    var basicColorUtil_pGD@NODE_ID@GDNode = null
    var virtualKeyboardEventHandler_pGD@NODE_ID@GDNode = null
    var smallBasicColorCacheFactory_pGD@NODE_ID@GDNode = null
    var gameTickTimeDelayHelper_pGD@NODE_ID@GDNode = null
    var gameGlobalsFactory_pGD@NODE_ID@GDNode = null
    var gdStrings_pGD@NODE_ID@GDNode = null
    var gdBehaviorUtil_pGD@NODE_ID@GDNode = null
    var abeClientInformation_pGD@NODE_ID@GDNode = null
    var gdUtil_pGD@NODE_ID@GDNode = null
    var gameGlobals_pGD@NODE_ID@GDNode = null
    var gdExtensionGDNodes_pGD@NODE_ID@GDNode = null
    var globalResources_pGD@NODE_ID@GDNode = null
    var gdGlobalsObjectsFactory_pGD@NODE_ID@GDNode = null
    var globals_pGD@NODE_ID@GDNode = null
    var gdObjectsFactory_pGD@NODE_ID@GDNode = null
    var imageResources_pGD@NODE_ID@GDNode = null
    var resources_pGD@NODE_ID@GDNode = null
    var scale_pGD@NODE_ID@GDNode = 0.0
    var ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode = "B: Action nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ type=ModVarScene parameters=</xsl:text><xsl:value-of select="$arg0"/><xsl:text>,=,400 * this.gdUtil.GlobalVariable(this.gameGlobals.difficultyNominator) / this.gdUtil.GlobalVariable(this.gameGlobals.defaultDenominator),"
    
    func jfields_GD@NODE_ID@GDNode():
        self.nullUtil_pGD@NODE_ID@GDNode = NullUtil.getInstance_0()
        self.arrayUtil_pGD@NODE_ID@GDNode = ArrayUtil.getInstance_0()
        self.stringUtil_pGD@NODE_ID@GDNode = StringUtil.getInstance_0()
        self.tsUtil_pGD@NODE_ID@GDNode = TsUtil.getInstance_0()
        self.basicColorUtil_pGD@NODE_ID@GDNode = BasicColorUtil.getInstance_0()
        self.virtualKeyboardEventHandler_pGD@NODE_ID@GDNode = VirtualKeyboardEventHandler.getInstance_0()
        self.smallBasicColorCacheFactory_pGD@NODE_ID@GDNode = SmallBasicColorCacheFactory.getInstance_0()
        self.gameTickTimeDelayHelper_pGD@NODE_ID@GDNode = GameTickTimeDelayHelperFactory.getInstance_0()
        self.gameGlobalsFactory_pGD@NODE_ID@GDNode = GameGlobalsFactory.getInstance_0()
        self.gdStrings_pGD@NODE_ID@GDNode = GDStrings.getInstance_0()
        self.gdBehaviorUtil_pGD@NODE_ID@GDNode = GDBehaviorUtil.getInstance_0()
        self.abeClientInformation_pGD@NODE_ID@GDNode = GDGameSoftwareInfo.jget_TEMP_HACK_CLIENT_INFORMATION()
        self.gdUtil_pGD@NODE_ID@GDNode = GDUtil.getInstance_0()
        self.gameGlobals_pGD@NODE_ID@GDNode = GDGameGlobals.getInstance_0()
        self.gdExtensionGDNodes_pGD@NODE_ID@GDNode = GDExtensionGDNodes.getInstance_0()
        self.globalResources_pGD@NODE_ID@GDNode = GDGlobalsGDResources.getInstance_0()
        self.gdGlobalsObjectsFactory_pGD@NODE_ID@GDNode = GDGlobalsGDObjectsFactory.getInstance_0()
        self.globals_pGD@NODE_ID@GDNode = GD0SpecialAnimationGlobals.getInstance_0()
        self.gdObjectsFactory_pGD@NODE_ID@GDNode = GD0GDObjectsFactory.getInstance_0()
        self.imageResources_pGD@NODE_ID@GDNode = GD0SpecialAnimationImageResources.getInstance_0()
        self.resources_pGD@NODE_ID@GDNode = GD0SpecialAnimationGDResources.getInstance_0()
        self.scale_pGD@NODE_ID@GDNode = GD0LayoutUtil.getInstance_0().scale
        return self
    
    func jinit_GD@NODE_ID@GDNode_0():
        super.jinit_GDNode_1(@NODE_ID@)
        self.jfields_GD@NODE_ID@GDNode()
        if JThrowable.any_pending and JThrowable.pending != null: return self
        return self
    
    func process_0():
        super.processStats_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        while true:
            self.globals_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text> = ((400 * self.gdUtil_pGD@NODE_ID@GDNode.GlobalVariable_1_int(self.gameGlobals_pGD@NODE_ID@GDNode.difficultyNominator)) / self.gdUtil_pGD@NODE_ID@GDNode.GlobalVariable_1_int(self.gameGlobals_pGD@NODE_ID@GDNode.defaultDenominator))
            if JThrowable.any_pending and JThrowable.pending != null: break
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            self.logUtil.put_4((J.jstrs(self.commonStrings.EXCEPTION_LABEL) + J.jstrs(self.ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode)), self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    
    func processMotion_2(motionGestureEvent, lastMotionGestureInput):
        super.processMotionStats_1(motionGestureEvent)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return process_0()
    
    func processGD_1(gameLayerArray):
        super.processGDStats_1(gameLayerArray)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        while true:
            self.globals_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text> = ((400 * self.gdUtil_pGD@NODE_ID@GDNode.GlobalVariable_1_int(self.gameGlobals_pGD@NODE_ID@GDNode.difficultyNominator)) / self.gdUtil_pGD@NODE_ID@GDNode.GlobalVariable_1_int(self.gameGlobals_pGD@NODE_ID@GDNode.defaultDenominator))
            if JThrowable.any_pending and JThrowable.pending != null: break
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            self.logUtil.put_4((J.jstrs(self.commonStrings.EXCEPTION_LABEL) + J.jstrs(self.ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode)), self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    
    func processGDGameLayer_3(gameLayer, x, y):
        var gdObject = gameLayer.gdObject
        processGDObject_3(gdObject, x, y)
        if JThrowable.any_pending and JThrowable.pending != null: return
    
    func processGDObject_3(gdObject, x, y):
        JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
        return
</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="actions76">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:variable name="arg0" select="translate(normalize-space(parameters[1]),'&quot;','')"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>class GD@NODE_ID@GDNode extends GDNode:
    const jinterfaces_GD@NODE_ID@GDNode = " "
    const jclassname_GD@NODE_ID@GDNode = "org.allbinary.game.canvas.node.action.GD@NODE_ID@GDNode"
    var jouter = null
    static func jnew(o):
        var r = GD@NODE_ID@GDNode.new()
        r.jouter = o
        return r
    var nullUtil_pGD@NODE_ID@GDNode = null
    var arrayUtil_pGD@NODE_ID@GDNode = null
    var stringUtil_pGD@NODE_ID@GDNode = null
    var tsUtil_pGD@NODE_ID@GDNode = null
    var basicColorUtil_pGD@NODE_ID@GDNode = null
    var virtualKeyboardEventHandler_pGD@NODE_ID@GDNode = null
    var smallBasicColorCacheFactory_pGD@NODE_ID@GDNode = null
    var gameTickTimeDelayHelper_pGD@NODE_ID@GDNode = null
    var gameGlobalsFactory_pGD@NODE_ID@GDNode = null
    var gdStrings_pGD@NODE_ID@GDNode = null
    var gdBehaviorUtil_pGD@NODE_ID@GDNode = null
    var abeClientInformation_pGD@NODE_ID@GDNode = null
    var gdUtil_pGD@NODE_ID@GDNode = null
    var gameGlobals_pGD@NODE_ID@GDNode = null
    var gdExtensionGDNodes_pGD@NODE_ID@GDNode = null
    var globalResources_pGD@NODE_ID@GDNode = null
    var gdGlobalsObjectsFactory_pGD@NODE_ID@GDNode = null
    var globals_pGD@NODE_ID@GDNode = null
    var gdObjectsFactory_pGD@NODE_ID@GDNode = null
    var imageResources_pGD@NODE_ID@GDNode = null
    var resources_pGD@NODE_ID@GDNode = null
    var scale_pGD@NODE_ID@GDNode = 0.0
    var ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode = "B: Action nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ type=ModVarScene parameters=</xsl:text><xsl:value-of select="$arg0"/><xsl:text>,=,500 * this.gdUtil.GlobalVariable(this.gameGlobals.difficultyNominator) / this.gdUtil.GlobalVariable(this.gameGlobals.defaultDenominator),"
    
    func jfields_GD@NODE_ID@GDNode():
        self.nullUtil_pGD@NODE_ID@GDNode = NullUtil.getInstance_0()
        self.arrayUtil_pGD@NODE_ID@GDNode = ArrayUtil.getInstance_0()
        self.stringUtil_pGD@NODE_ID@GDNode = StringUtil.getInstance_0()
        self.tsUtil_pGD@NODE_ID@GDNode = TsUtil.getInstance_0()
        self.basicColorUtil_pGD@NODE_ID@GDNode = BasicColorUtil.getInstance_0()
        self.virtualKeyboardEventHandler_pGD@NODE_ID@GDNode = VirtualKeyboardEventHandler.getInstance_0()
        self.smallBasicColorCacheFactory_pGD@NODE_ID@GDNode = SmallBasicColorCacheFactory.getInstance_0()
        self.gameTickTimeDelayHelper_pGD@NODE_ID@GDNode = GameTickTimeDelayHelperFactory.getInstance_0()
        self.gameGlobalsFactory_pGD@NODE_ID@GDNode = GameGlobalsFactory.getInstance_0()
        self.gdStrings_pGD@NODE_ID@GDNode = GDStrings.getInstance_0()
        self.gdBehaviorUtil_pGD@NODE_ID@GDNode = GDBehaviorUtil.getInstance_0()
        self.abeClientInformation_pGD@NODE_ID@GDNode = GDGameSoftwareInfo.jget_TEMP_HACK_CLIENT_INFORMATION()
        self.gdUtil_pGD@NODE_ID@GDNode = GDUtil.getInstance_0()
        self.gameGlobals_pGD@NODE_ID@GDNode = GDGameGlobals.getInstance_0()
        self.gdExtensionGDNodes_pGD@NODE_ID@GDNode = GDExtensionGDNodes.getInstance_0()
        self.globalResources_pGD@NODE_ID@GDNode = GDGlobalsGDResources.getInstance_0()
        self.gdGlobalsObjectsFactory_pGD@NODE_ID@GDNode = GDGlobalsGDObjectsFactory.getInstance_0()
        self.globals_pGD@NODE_ID@GDNode = GD0SpecialAnimationGlobals.getInstance_0()
        self.gdObjectsFactory_pGD@NODE_ID@GDNode = GD0GDObjectsFactory.getInstance_0()
        self.imageResources_pGD@NODE_ID@GDNode = GD0SpecialAnimationImageResources.getInstance_0()
        self.resources_pGD@NODE_ID@GDNode = GD0SpecialAnimationGDResources.getInstance_0()
        self.scale_pGD@NODE_ID@GDNode = GD0LayoutUtil.getInstance_0().scale
        return self
    
    func jinit_GD@NODE_ID@GDNode_0():
        super.jinit_GDNode_1(@NODE_ID@)
        self.jfields_GD@NODE_ID@GDNode()
        if JThrowable.any_pending and JThrowable.pending != null: return self
        return self
    
    func process_0():
        super.processStats_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        while true:
            self.globals_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text> = ((500 * self.gdUtil_pGD@NODE_ID@GDNode.GlobalVariable_1_int(self.gameGlobals_pGD@NODE_ID@GDNode.difficultyNominator)) / self.gdUtil_pGD@NODE_ID@GDNode.GlobalVariable_1_int(self.gameGlobals_pGD@NODE_ID@GDNode.defaultDenominator))
            if JThrowable.any_pending and JThrowable.pending != null: break
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            self.logUtil.put_4((J.jstrs(self.commonStrings.EXCEPTION_LABEL) + J.jstrs(self.ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode)), self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    
    func processMotion_2(motionGestureEvent, lastMotionGestureInput):
        super.processMotionStats_1(motionGestureEvent)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return process_0()
    
    func processGD_1(gameLayerArray):
        super.processGDStats_1(gameLayerArray)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        while true:
            self.globals_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text> = ((500 * self.gdUtil_pGD@NODE_ID@GDNode.GlobalVariable_1_int(self.gameGlobals_pGD@NODE_ID@GDNode.difficultyNominator)) / self.gdUtil_pGD@NODE_ID@GDNode.GlobalVariable_1_int(self.gameGlobals_pGD@NODE_ID@GDNode.defaultDenominator))
            if JThrowable.any_pending and JThrowable.pending != null: break
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            self.logUtil.put_4((J.jstrs(self.commonStrings.EXCEPTION_LABEL) + J.jstrs(self.ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode)), self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    
    func processGDGameLayer_3(gameLayer, x, y):
        var gdObject = gameLayer.gdObject
        processGDObject_3(gdObject, x, y)
        if JThrowable.any_pending and JThrowable.pending != null: return
    
    func processGDObject_3(gdObject, x, y):
        JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
        return
</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="actions77">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:variable name="arg0" select="translate(normalize-space(parameters[2]),'&quot;','')"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>class GD@NODE_ID@GDNode extends GDNode:
    const jinterfaces_GD@NODE_ID@GDNode = " "
    const jclassname_GD@NODE_ID@GDNode = "org.allbinary.game.canvas.node.action.GD@NODE_ID@GDNode"
    var jouter = null
    static func jnew(o):
        var r = GD@NODE_ID@GDNode.new()
        r.jouter = o
        return r
    var nullUtil_pGD@NODE_ID@GDNode = null
    var arrayUtil_pGD@NODE_ID@GDNode = null
    var stringUtil_pGD@NODE_ID@GDNode = null
    var tsUtil_pGD@NODE_ID@GDNode = null
    var basicColorUtil_pGD@NODE_ID@GDNode = null
    var virtualKeyboardEventHandler_pGD@NODE_ID@GDNode = null
    var smallBasicColorCacheFactory_pGD@NODE_ID@GDNode = null
    var gameTickTimeDelayHelper_pGD@NODE_ID@GDNode = null
    var gameGlobalsFactory_pGD@NODE_ID@GDNode = null
    var gdStrings_pGD@NODE_ID@GDNode = null
    var gdBehaviorUtil_pGD@NODE_ID@GDNode = null
    var abeClientInformation_pGD@NODE_ID@GDNode = null
    var gdUtil_pGD@NODE_ID@GDNode = null
    var gameGlobals_pGD@NODE_ID@GDNode = null
    var gdExtensionGDNodes_pGD@NODE_ID@GDNode = null
    var globalResources_pGD@NODE_ID@GDNode = null
    var gdGlobalsObjectsFactory_pGD@NODE_ID@GDNode = null
    var globals_pGD@NODE_ID@GDNode = null
    var gdObjectsFactory_pGD@NODE_ID@GDNode = null
    var imageResources_pGD@NODE_ID@GDNode = null
    var resources_pGD@NODE_ID@GDNode = null
    var scale_pGD@NODE_ID@GDNode = 0.0
    var ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode = "B: Action nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ type=ShowLayer parameters=,</xsl:text><xsl:value-of select="$arg0"/><xsl:text>,"
    
    func jfields_GD@NODE_ID@GDNode():
        self.nullUtil_pGD@NODE_ID@GDNode = NullUtil.getInstance_0()
        self.arrayUtil_pGD@NODE_ID@GDNode = ArrayUtil.getInstance_0()
        self.stringUtil_pGD@NODE_ID@GDNode = StringUtil.getInstance_0()
        self.tsUtil_pGD@NODE_ID@GDNode = TsUtil.getInstance_0()
        self.basicColorUtil_pGD@NODE_ID@GDNode = BasicColorUtil.getInstance_0()
        self.virtualKeyboardEventHandler_pGD@NODE_ID@GDNode = VirtualKeyboardEventHandler.getInstance_0()
        self.smallBasicColorCacheFactory_pGD@NODE_ID@GDNode = SmallBasicColorCacheFactory.getInstance_0()
        self.gameTickTimeDelayHelper_pGD@NODE_ID@GDNode = GameTickTimeDelayHelperFactory.getInstance_0()
        self.gameGlobalsFactory_pGD@NODE_ID@GDNode = GameGlobalsFactory.getInstance_0()
        self.gdStrings_pGD@NODE_ID@GDNode = GDStrings.getInstance_0()
        self.gdBehaviorUtil_pGD@NODE_ID@GDNode = GDBehaviorUtil.getInstance_0()
        self.abeClientInformation_pGD@NODE_ID@GDNode = GDGameSoftwareInfo.jget_TEMP_HACK_CLIENT_INFORMATION()
        self.gdUtil_pGD@NODE_ID@GDNode = GDUtil.getInstance_0()
        self.gameGlobals_pGD@NODE_ID@GDNode = GDGameGlobals.getInstance_0()
        self.gdExtensionGDNodes_pGD@NODE_ID@GDNode = GDExtensionGDNodes.getInstance_0()
        self.globalResources_pGD@NODE_ID@GDNode = GDGlobalsGDResources.getInstance_0()
        self.gdGlobalsObjectsFactory_pGD@NODE_ID@GDNode = GDGlobalsGDObjectsFactory.getInstance_0()
        self.globals_pGD@NODE_ID@GDNode = GD0SpecialAnimationGlobals.getInstance_0()
        self.gdObjectsFactory_pGD@NODE_ID@GDNode = GD0GDObjectsFactory.getInstance_0()
        self.imageResources_pGD@NODE_ID@GDNode = GD0SpecialAnimationImageResources.getInstance_0()
        self.resources_pGD@NODE_ID@GDNode = GD0SpecialAnimationGDResources.getInstance_0()
        self.scale_pGD@NODE_ID@GDNode = GD0LayoutUtil.getInstance_0().scale
        return self
    
    func jinit_GD@NODE_ID@GDNode_0():
        super.jinit_GDNode_1(@NODE_ID@)
        self.jfields_GD@NODE_ID@GDNode()
        if JThrowable.any_pending and JThrowable.pending != null: return self
        return self
    
    func process_0():
        super.processStats_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    
    func processMotion_2(motionGestureEvent, lastMotionGestureInput):
        super.processMotionStats_1(motionGestureEvent)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return process_0()
    
    func processGD_1(gameLayerArray):
        super.processGDStats_1(gameLayerArray)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        while true:
            var jreturnN271251 = process_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            return jreturnN271251
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            self.logUtil.put_4((J.jstrs(self.commonStrings.EXCEPTION_LABEL) + J.jstrs(self.ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode)), self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    
    func processGDGameLayer_3(gameLayer, x, y):
        var gdObject = gameLayer.gdObject
        processGDObject_3(gdObject, x, y)
        if JThrowable.any_pending and JThrowable.pending != null: return
    
    func processGDObject_3(gdObject, x, y):
        JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
        return
</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="actions78">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:variable name="arg0" select="translate(normalize-space(parameters[1]),'&quot;','')"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>class GD@NODE_ID@GDNode extends GDNode:
    const jinterfaces_GD@NODE_ID@GDNode = " "
    const jclassname_GD@NODE_ID@GDNode = "org.allbinary.game.canvas.node.action.GD@NODE_ID@GDNode"
    var jouter = null
    static func jnew(o):
        var r = GD@NODE_ID@GDNode.new()
        r.jouter = o
        return r
    var nullUtil_pGD@NODE_ID@GDNode = null
    var arrayUtil_pGD@NODE_ID@GDNode = null
    var stringUtil_pGD@NODE_ID@GDNode = null
    var tsUtil_pGD@NODE_ID@GDNode = null
    var basicColorUtil_pGD@NODE_ID@GDNode = null
    var virtualKeyboardEventHandler_pGD@NODE_ID@GDNode = null
    var smallBasicColorCacheFactory_pGD@NODE_ID@GDNode = null
    var gameTickTimeDelayHelper_pGD@NODE_ID@GDNode = null
    var gameGlobalsFactory_pGD@NODE_ID@GDNode = null
    var gdStrings_pGD@NODE_ID@GDNode = null
    var gdBehaviorUtil_pGD@NODE_ID@GDNode = null
    var abeClientInformation_pGD@NODE_ID@GDNode = null
    var gdUtil_pGD@NODE_ID@GDNode = null
    var gameGlobals_pGD@NODE_ID@GDNode = null
    var gdExtensionGDNodes_pGD@NODE_ID@GDNode = null
    var globalResources_pGD@NODE_ID@GDNode = null
    var gdGlobalsObjectsFactory_pGD@NODE_ID@GDNode = null
    var globals_pGD@NODE_ID@GDNode = null
    var gdObjectsFactory_pGD@NODE_ID@GDNode = null
    var imageResources_pGD@NODE_ID@GDNode = null
    var resources_pGD@NODE_ID@GDNode = null
    var scale_pGD@NODE_ID@GDNode = 0.0
    var ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode = "B: Action nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ type=MettreX parameters=</xsl:text><xsl:value-of select="$arg0"/><xsl:text>,-,180 * this.gdUtil.TimeDelta(),"
    
    func jfields_GD@NODE_ID@GDNode():
        self.nullUtil_pGD@NODE_ID@GDNode = NullUtil.getInstance_0()
        self.arrayUtil_pGD@NODE_ID@GDNode = ArrayUtil.getInstance_0()
        self.stringUtil_pGD@NODE_ID@GDNode = StringUtil.getInstance_0()
        self.tsUtil_pGD@NODE_ID@GDNode = TsUtil.getInstance_0()
        self.basicColorUtil_pGD@NODE_ID@GDNode = BasicColorUtil.getInstance_0()
        self.virtualKeyboardEventHandler_pGD@NODE_ID@GDNode = VirtualKeyboardEventHandler.getInstance_0()
        self.smallBasicColorCacheFactory_pGD@NODE_ID@GDNode = SmallBasicColorCacheFactory.getInstance_0()
        self.gameTickTimeDelayHelper_pGD@NODE_ID@GDNode = GameTickTimeDelayHelperFactory.getInstance_0()
        self.gameGlobalsFactory_pGD@NODE_ID@GDNode = GameGlobalsFactory.getInstance_0()
        self.gdStrings_pGD@NODE_ID@GDNode = GDStrings.getInstance_0()
        self.gdBehaviorUtil_pGD@NODE_ID@GDNode = GDBehaviorUtil.getInstance_0()
        self.abeClientInformation_pGD@NODE_ID@GDNode = GDGameSoftwareInfo.jget_TEMP_HACK_CLIENT_INFORMATION()
        self.gdUtil_pGD@NODE_ID@GDNode = GDUtil.getInstance_0()
        self.gameGlobals_pGD@NODE_ID@GDNode = GDGameGlobals.getInstance_0()
        self.gdExtensionGDNodes_pGD@NODE_ID@GDNode = GDExtensionGDNodes.getInstance_0()
        self.globalResources_pGD@NODE_ID@GDNode = GDGlobalsGDResources.getInstance_0()
        self.gdGlobalsObjectsFactory_pGD@NODE_ID@GDNode = GDGlobalsGDObjectsFactory.getInstance_0()
        self.globals_pGD@NODE_ID@GDNode = GD0SpecialAnimationGlobals.getInstance_0()
        self.gdObjectsFactory_pGD@NODE_ID@GDNode = GD0GDObjectsFactory.getInstance_0()
        self.imageResources_pGD@NODE_ID@GDNode = GD0SpecialAnimationImageResources.getInstance_0()
        self.resources_pGD@NODE_ID@GDNode = GD0SpecialAnimationGDResources.getInstance_0()
        self.scale_pGD@NODE_ID@GDNode = GD0LayoutUtil.getInstance_0().scale
        return self
    
    func jinit_GD@NODE_ID@GDNode_0():
        super.jinit_GDNode_1(@NODE_ID@)
        self.jfields_GD@NODE_ID@GDNode()
        if JThrowable.any_pending and JThrowable.pending != null: return self
        return self
    
    func process_0():
        var result = true
        while true:
            var gameLayerArray = self.gameGlobals_pGD@NODE_ID@GDNode.tempGameLayerArray
            var </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayerList = self.globals_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayerList
            var size2 = </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayerList.size_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            var </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer = null
            var </xsl:text><xsl:value-of select="$arg0"/><xsl:text> = null
            if true:
                var index2 = 0
                while (index2 &lt; size2):
                    </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer = </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayerList.get_1(index2)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    </xsl:text><xsl:value-of select="$arg0"/><xsl:text> = </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer.gdObject
                    </xsl:text><xsl:value-of select="$arg0"/><xsl:text>.setX_1_double((float(</xsl:text><xsl:value-of select="$arg0"/><xsl:text>.xP) - (180.0 * self.gdUtil_pGD@NODE_ID@GDNode.TimeDelta_0())))
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer.updatePosition_0()
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    index2 = J.jint(index2 + 1)
            if JThrowable.any_pending and JThrowable.pending != null: break
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            self.logUtil.put_4((J.jstrs(self.commonStrings.EXCEPTION_LABEL) + J.jstrs(self.ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode)), self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return result
    
    func processMotion_2(motionGestureEvent, lastMotionGestureInput):
        super.processMotionStats_1(motionGestureEvent)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return process_0()
    
    func processGD_1(gameLayerArray):
        while true:
            var </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayerList = self.globals_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayerList
            if (</xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayerList.size_0() == 0):
                return false
            if JThrowable.any_pending and JThrowable.pending != null: break
            var </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer = </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayerList.get_1(0)
            if JThrowable.any_pending and JThrowable.pending != null: break
            var </xsl:text><xsl:value-of select="$arg0"/><xsl:text> = </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer.gdObject
            </xsl:text><xsl:value-of select="$arg0"/><xsl:text>.setX_1_double((float(</xsl:text><xsl:value-of select="$arg0"/><xsl:text>.xP) - (180.0 * self.gdUtil_pGD@NODE_ID@GDNode.TimeDelta_0())))
            if JThrowable.any_pending and JThrowable.pending != null: break
            </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer.updatePosition_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            self.logUtil.put_4((J.jstrs(self.commonStrings.EXCEPTION_LABEL) + J.jstrs(self.ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode)), self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    
    func processGDGameLayer_3(gameLayer, x, y):
        var gdObject = gameLayer.gdObject
        processGDObject_3(gdObject, x, y)
        if JThrowable.any_pending and JThrowable.pending != null: return
    
    func processGDObject_3(gdObject, x, y):
        gdObject.setX_1_int(x)
        if JThrowable.any_pending and JThrowable.pending != null: return
</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="actions79">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>class GD@NODE_ID@GDNode extends GDNode:
    const jinterfaces_GD@NODE_ID@GDNode = " "
    const jclassname_GD@NODE_ID@GDNode = "org.allbinary.game.canvas.node.action.GD@NODE_ID@GDNode"
    var jouter = null
    static func jnew(o):
        var r = GD@NODE_ID@GDNode.new()
        r.jouter = o
        return r
    var nullUtil_pGD@NODE_ID@GDNode = null
    var arrayUtil_pGD@NODE_ID@GDNode = null
    var stringUtil_pGD@NODE_ID@GDNode = null
    var tsUtil_pGD@NODE_ID@GDNode = null
    var basicColorUtil_pGD@NODE_ID@GDNode = null
    var virtualKeyboardEventHandler_pGD@NODE_ID@GDNode = null
    var smallBasicColorCacheFactory_pGD@NODE_ID@GDNode = null
    var gameTickTimeDelayHelper_pGD@NODE_ID@GDNode = null
    var gameGlobalsFactory_pGD@NODE_ID@GDNode = null
    var gdStrings_pGD@NODE_ID@GDNode = null
    var gdBehaviorUtil_pGD@NODE_ID@GDNode = null
    var abeClientInformation_pGD@NODE_ID@GDNode = null
    var gdUtil_pGD@NODE_ID@GDNode = null
    var gameGlobals_pGD@NODE_ID@GDNode = null
    var gdExtensionGDNodes_pGD@NODE_ID@GDNode = null
    var globalResources_pGD@NODE_ID@GDNode = null
    var gdGlobalsObjectsFactory_pGD@NODE_ID@GDNode = null
    var globals_pGD@NODE_ID@GDNode = null
    var gdObjectsFactory_pGD@NODE_ID@GDNode = null
    var imageResources_pGD@NODE_ID@GDNode = null
    var resources_pGD@NODE_ID@GDNode = null
    var scale_pGD@NODE_ID@GDNode = 0.0
    var ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode = "B: Action nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ type=PlaySoundOnChannel parameters=,laserretro_004.ogg,1,30,100,,"
    
    func jfields_GD@NODE_ID@GDNode():
        self.nullUtil_pGD@NODE_ID@GDNode = NullUtil.getInstance_0()
        self.arrayUtil_pGD@NODE_ID@GDNode = ArrayUtil.getInstance_0()
        self.stringUtil_pGD@NODE_ID@GDNode = StringUtil.getInstance_0()
        self.tsUtil_pGD@NODE_ID@GDNode = TsUtil.getInstance_0()
        self.basicColorUtil_pGD@NODE_ID@GDNode = BasicColorUtil.getInstance_0()
        self.virtualKeyboardEventHandler_pGD@NODE_ID@GDNode = VirtualKeyboardEventHandler.getInstance_0()
        self.smallBasicColorCacheFactory_pGD@NODE_ID@GDNode = SmallBasicColorCacheFactory.getInstance_0()
        self.gameTickTimeDelayHelper_pGD@NODE_ID@GDNode = GameTickTimeDelayHelperFactory.getInstance_0()
        self.gameGlobalsFactory_pGD@NODE_ID@GDNode = GameGlobalsFactory.getInstance_0()
        self.gdStrings_pGD@NODE_ID@GDNode = GDStrings.getInstance_0()
        self.gdBehaviorUtil_pGD@NODE_ID@GDNode = GDBehaviorUtil.getInstance_0()
        self.abeClientInformation_pGD@NODE_ID@GDNode = GDGameSoftwareInfo.jget_TEMP_HACK_CLIENT_INFORMATION()
        self.gdUtil_pGD@NODE_ID@GDNode = GDUtil.getInstance_0()
        self.gameGlobals_pGD@NODE_ID@GDNode = GDGameGlobals.getInstance_0()
        self.gdExtensionGDNodes_pGD@NODE_ID@GDNode = GDExtensionGDNodes.getInstance_0()
        self.globalResources_pGD@NODE_ID@GDNode = GDGlobalsGDResources.getInstance_0()
        self.gdGlobalsObjectsFactory_pGD@NODE_ID@GDNode = GDGlobalsGDObjectsFactory.getInstance_0()
        self.globals_pGD@NODE_ID@GDNode = GD0SpecialAnimationGlobals.getInstance_0()
        self.gdObjectsFactory_pGD@NODE_ID@GDNode = GD0GDObjectsFactory.getInstance_0()
        self.imageResources_pGD@NODE_ID@GDNode = GD0SpecialAnimationImageResources.getInstance_0()
        self.resources_pGD@NODE_ID@GDNode = GD0SpecialAnimationGDResources.getInstance_0()
        self.scale_pGD@NODE_ID@GDNode = GD0LayoutUtil.getInstance_0().scale
        return self
    
    func jinit_GD@NODE_ID@GDNode_0():
        super.jinit_GDNode_1(@NODE_ID@)
        self.jfields_GD@NODE_ID@GDNode()
        if JThrowable.any_pending and JThrowable.pending != null: return self
        return self
    
    func process_0():
        super.processStats_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        while true:
            var sound = GDLaserretro004Sound.getInstance_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            var player = sound.getPlayerP_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            var leftVolume = 100
            var rightVolume = 100
            var volume = 100
            leftVolume = volume
            rightVolume = volume
            player.setVolume_2(leftVolume, rightVolume)
            if JThrowable.any_pending and JThrowable.pending != null: break
            if (not self.gameGlobals_pGD@NODE_ID@GDNode.channelSoundArray[1].contains_1(sound)):
                self.gameGlobals_pGD@NODE_ID@GDNode.channelSoundArray[1].add_1(sound)
                if JThrowable.any_pending and JThrowable.pending != null: break
            if JThrowable.any_pending and JThrowable.pending != null: break
            player.start_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            self.logUtil.put_4(self.ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode, self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    
    func processIndex_1(index):
        return process_0()
    
    func processMotion_2(motionGestureEvent, lastMotionGestureInput):
        super.processMotionStats_1(motionGestureEvent)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return process_0()
    
    func processGD_1(gameLayerArray):
        super.processGDStats_1(gameLayerArray)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        while true:
            var jreturnN282912 = process_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            return jreturnN282912
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            self.logUtil.put_4((J.jstrs(self.commonStrings.EXCEPTION_LABEL) + J.jstrs(self.ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode)), self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    
    func processGDGameLayer_3(gameLayer, x, y):
        var gdObject = gameLayer.gdObject
        processGDObject_3(gdObject, x, y)
        if JThrowable.any_pending and JThrowable.pending != null: return
    
    func processGDObject_3(gdObject, x, y):
        JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
        return
</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="actions80">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:variable name="arg0" select="translate(normalize-space(parameters[1]),'&quot;','')"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>class GD@NODE_ID@GDNode extends GDNode:
    const jinterfaces_GD@NODE_ID@GDNode = " "
    const jclassname_GD@NODE_ID@GDNode = "org.allbinary.game.canvas.node.action.GD@NODE_ID@GDNode"
    var jouter = null
    static func jnew(o):
        var r = GD@NODE_ID@GDNode.new()
        r.jouter = o
        return r
    var nullUtil_pGD@NODE_ID@GDNode = null
    var arrayUtil_pGD@NODE_ID@GDNode = null
    var stringUtil_pGD@NODE_ID@GDNode = null
    var tsUtil_pGD@NODE_ID@GDNode = null
    var basicColorUtil_pGD@NODE_ID@GDNode = null
    var virtualKeyboardEventHandler_pGD@NODE_ID@GDNode = null
    var smallBasicColorCacheFactory_pGD@NODE_ID@GDNode = null
    var gameTickTimeDelayHelper_pGD@NODE_ID@GDNode = null
    var gameGlobalsFactory_pGD@NODE_ID@GDNode = null
    var gdStrings_pGD@NODE_ID@GDNode = null
    var gdBehaviorUtil_pGD@NODE_ID@GDNode = null
    var abeClientInformation_pGD@NODE_ID@GDNode = null
    var gdUtil_pGD@NODE_ID@GDNode = null
    var gameGlobals_pGD@NODE_ID@GDNode = null
    var gdExtensionGDNodes_pGD@NODE_ID@GDNode = null
    var globalResources_pGD@NODE_ID@GDNode = null
    var gdGlobalsObjectsFactory_pGD@NODE_ID@GDNode = null
    var globals_pGD@NODE_ID@GDNode = null
    var gdObjectsFactory_pGD@NODE_ID@GDNode = null
    var imageResources_pGD@NODE_ID@GDNode = null
    var resources_pGD@NODE_ID@GDNode = null
    var scale_pGD@NODE_ID@GDNode = 0.0
    var ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode = "B: Action nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ type=Delete parameters=</xsl:text><xsl:value-of select="$arg0"/><xsl:text>,,"
    
    func jfields_GD@NODE_ID@GDNode():
        self.nullUtil_pGD@NODE_ID@GDNode = NullUtil.getInstance_0()
        self.arrayUtil_pGD@NODE_ID@GDNode = ArrayUtil.getInstance_0()
        self.stringUtil_pGD@NODE_ID@GDNode = StringUtil.getInstance_0()
        self.tsUtil_pGD@NODE_ID@GDNode = TsUtil.getInstance_0()
        self.basicColorUtil_pGD@NODE_ID@GDNode = BasicColorUtil.getInstance_0()
        self.virtualKeyboardEventHandler_pGD@NODE_ID@GDNode = VirtualKeyboardEventHandler.getInstance_0()
        self.smallBasicColorCacheFactory_pGD@NODE_ID@GDNode = SmallBasicColorCacheFactory.getInstance_0()
        self.gameTickTimeDelayHelper_pGD@NODE_ID@GDNode = GameTickTimeDelayHelperFactory.getInstance_0()
        self.gameGlobalsFactory_pGD@NODE_ID@GDNode = GameGlobalsFactory.getInstance_0()
        self.gdStrings_pGD@NODE_ID@GDNode = GDStrings.getInstance_0()
        self.gdBehaviorUtil_pGD@NODE_ID@GDNode = GDBehaviorUtil.getInstance_0()
        self.abeClientInformation_pGD@NODE_ID@GDNode = GDGameSoftwareInfo.jget_TEMP_HACK_CLIENT_INFORMATION()
        self.gdUtil_pGD@NODE_ID@GDNode = GDUtil.getInstance_0()
        self.gameGlobals_pGD@NODE_ID@GDNode = GDGameGlobals.getInstance_0()
        self.gdExtensionGDNodes_pGD@NODE_ID@GDNode = GDExtensionGDNodes.getInstance_0()
        self.globalResources_pGD@NODE_ID@GDNode = GDGlobalsGDResources.getInstance_0()
        self.gdGlobalsObjectsFactory_pGD@NODE_ID@GDNode = GDGlobalsGDObjectsFactory.getInstance_0()
        self.globals_pGD@NODE_ID@GDNode = GD0SpecialAnimationGlobals.getInstance_0()
        self.gdObjectsFactory_pGD@NODE_ID@GDNode = GD0GDObjectsFactory.getInstance_0()
        self.imageResources_pGD@NODE_ID@GDNode = GD0SpecialAnimationImageResources.getInstance_0()
        self.resources_pGD@NODE_ID@GDNode = GD0SpecialAnimationGDResources.getInstance_0()
        self.scale_pGD@NODE_ID@GDNode = GD0LayoutUtil.getInstance_0().scale
        return self
    
    func jinit_GD@NODE_ID@GDNode_0():
        super.jinit_GDNode_1(@NODE_ID@)
        self.jfields_GD@NODE_ID@GDNode()
        if JThrowable.any_pending and JThrowable.pending != null: return self
        return self
    
    func process_0():
        var gdGameLayerRemoveList = self.globals_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text>RemoveList
        var size = gdGameLayerRemoveList.size_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        var </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer = null
        if true:
            var index = 0
            while (index &lt; size):
                </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer = gdGameLayerRemoveList.get_1(index)
                if JThrowable.any_pending and JThrowable.pending != null: return false
                self.gameGlobals_pGD@NODE_ID@GDNode.tempGameLayerArray[9] = </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer
                processGD2_1(self.gameGlobals_pGD@NODE_ID@GDNode.tempGameLayerArray)
                if JThrowable.any_pending and JThrowable.pending != null: return false
                index = J.jint(index + 1)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        gdGameLayerRemoveList.clear_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    
    func processMotion_2(motionGestureEvent, lastMotionGestureInput):
        super.processMotionStats_1(motionGestureEvent)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return process_0()
    
    func processGD_1(gameLayerArray):
        super.processGDStats_1(gameLayerArray)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        while true:
            var </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer = gameLayerArray[9]
            var </xsl:text><xsl:value-of select="$arg0"/><xsl:text> = </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer.gdObject
            var EnemyGDGameLayer = gameLayerArray[25]
            var Enemy = EnemyGDGameLayer.gdObject
            </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer.setDestroyed_1(true)
            if JThrowable.any_pending and JThrowable.pending != null: break
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            self.logUtil.put_4((J.jstrs(self.commonStrings.EXCEPTION_LABEL) + J.jstrs(self.ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode)), self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    
    func processGD2_1(gameLayerArray):
        while true:
            var </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer = gameLayerArray[9]
            var </xsl:text><xsl:value-of select="$arg0"/><xsl:text> = </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer.gdObject
            var EnemyGDGameLayer = gameLayerArray[25]
            var Enemy = EnemyGDGameLayer.gdObject
            </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer.setDestroyed_1(true)
            if JThrowable.any_pending and JThrowable.pending != null: break
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            self.logUtil.put_4((J.jstrs(self.commonStrings.EXCEPTION_LABEL) + J.jstrs(self.ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode)), self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    
    func processGDGameLayer_3(gameLayer, x, y):
        var gdObject = gameLayer.gdObject
        processGDObject_3(gdObject, x, y)
        if JThrowable.any_pending and JThrowable.pending != null: return
    
    func processGDObject_3(gdObject, x, y):
        JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
        return
</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="actions81">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:variable name="arg0" select="translate(normalize-space(parameters[1]),'&quot;','')"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>class GD@NODE_ID@GDNode extends GDNode:
    const jinterfaces_GD@NODE_ID@GDNode = " "
    const jclassname_GD@NODE_ID@GDNode = "org.allbinary.game.canvas.node.action.GD@NODE_ID@GDNode"
    var jouter = null
    static func jnew(o):
        var r = GD@NODE_ID@GDNode.new()
        r.jouter = o
        return r
    var nullUtil_pGD@NODE_ID@GDNode = null
    var arrayUtil_pGD@NODE_ID@GDNode = null
    var stringUtil_pGD@NODE_ID@GDNode = null
    var tsUtil_pGD@NODE_ID@GDNode = null
    var basicColorUtil_pGD@NODE_ID@GDNode = null
    var virtualKeyboardEventHandler_pGD@NODE_ID@GDNode = null
    var smallBasicColorCacheFactory_pGD@NODE_ID@GDNode = null
    var gameTickTimeDelayHelper_pGD@NODE_ID@GDNode = null
    var gameGlobalsFactory_pGD@NODE_ID@GDNode = null
    var gdStrings_pGD@NODE_ID@GDNode = null
    var gdBehaviorUtil_pGD@NODE_ID@GDNode = null
    var abeClientInformation_pGD@NODE_ID@GDNode = null
    var gdUtil_pGD@NODE_ID@GDNode = null
    var gameGlobals_pGD@NODE_ID@GDNode = null
    var gdExtensionGDNodes_pGD@NODE_ID@GDNode = null
    var globalResources_pGD@NODE_ID@GDNode = null
    var gdGlobalsObjectsFactory_pGD@NODE_ID@GDNode = null
    var globals_pGD@NODE_ID@GDNode = null
    var gdObjectsFactory_pGD@NODE_ID@GDNode = null
    var imageResources_pGD@NODE_ID@GDNode = null
    var resources_pGD@NODE_ID@GDNode = null
    var scale_pGD@NODE_ID@GDNode = 0.0
    var ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode = "B: Action nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ type=ModVarScene parameters=</xsl:text><xsl:value-of select="$arg0"/><xsl:text>,-,1,"
    
    func jfields_GD@NODE_ID@GDNode():
        self.nullUtil_pGD@NODE_ID@GDNode = NullUtil.getInstance_0()
        self.arrayUtil_pGD@NODE_ID@GDNode = ArrayUtil.getInstance_0()
        self.stringUtil_pGD@NODE_ID@GDNode = StringUtil.getInstance_0()
        self.tsUtil_pGD@NODE_ID@GDNode = TsUtil.getInstance_0()
        self.basicColorUtil_pGD@NODE_ID@GDNode = BasicColorUtil.getInstance_0()
        self.virtualKeyboardEventHandler_pGD@NODE_ID@GDNode = VirtualKeyboardEventHandler.getInstance_0()
        self.smallBasicColorCacheFactory_pGD@NODE_ID@GDNode = SmallBasicColorCacheFactory.getInstance_0()
        self.gameTickTimeDelayHelper_pGD@NODE_ID@GDNode = GameTickTimeDelayHelperFactory.getInstance_0()
        self.gameGlobalsFactory_pGD@NODE_ID@GDNode = GameGlobalsFactory.getInstance_0()
        self.gdStrings_pGD@NODE_ID@GDNode = GDStrings.getInstance_0()
        self.gdBehaviorUtil_pGD@NODE_ID@GDNode = GDBehaviorUtil.getInstance_0()
        self.abeClientInformation_pGD@NODE_ID@GDNode = GDGameSoftwareInfo.jget_TEMP_HACK_CLIENT_INFORMATION()
        self.gdUtil_pGD@NODE_ID@GDNode = GDUtil.getInstance_0()
        self.gameGlobals_pGD@NODE_ID@GDNode = GDGameGlobals.getInstance_0()
        self.gdExtensionGDNodes_pGD@NODE_ID@GDNode = GDExtensionGDNodes.getInstance_0()
        self.globalResources_pGD@NODE_ID@GDNode = GDGlobalsGDResources.getInstance_0()
        self.gdGlobalsObjectsFactory_pGD@NODE_ID@GDNode = GDGlobalsGDObjectsFactory.getInstance_0()
        self.globals_pGD@NODE_ID@GDNode = GD0SpecialAnimationGlobals.getInstance_0()
        self.gdObjectsFactory_pGD@NODE_ID@GDNode = GD0GDObjectsFactory.getInstance_0()
        self.imageResources_pGD@NODE_ID@GDNode = GD0SpecialAnimationImageResources.getInstance_0()
        self.resources_pGD@NODE_ID@GDNode = GD0SpecialAnimationGDResources.getInstance_0()
        self.scale_pGD@NODE_ID@GDNode = GD0LayoutUtil.getInstance_0().scale
        return self
    
    func jinit_GD@NODE_ID@GDNode_0():
        super.jinit_GDNode_1(@NODE_ID@)
        self.jfields_GD@NODE_ID@GDNode()
        if JThrowable.any_pending and JThrowable.pending != null: return self
        return self
    
    func process_0():
        super.processStats_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        while true:
            self.globals_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text> = (((int(self.globals_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text> - 1) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000)
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            self.logUtil.put_4((J.jstrs(self.commonStrings.EXCEPTION_LABEL) + J.jstrs(self.ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode)), self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    
    func processMotion_2(motionGestureEvent, lastMotionGestureInput):
        super.processMotionStats_1(motionGestureEvent)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return process_0()
    
    func processGD_1(gameLayerArray):
        super.processGDStats_1(gameLayerArray)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        while true:
            var BulletGDGameLayer = gameLayerArray[9]
            var Bullet = BulletGDGameLayer.gdObject
            var EnemyGDGameLayer = gameLayerArray[25]
            var Enemy = EnemyGDGameLayer.gdObject
            self.globals_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text> = (((int(self.globals_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text> - 1) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000)
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            self.logUtil.put_4((J.jstrs(self.commonStrings.EXCEPTION_LABEL) + J.jstrs(self.ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode)), self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    
    func processGDGameLayer_3(gameLayer, x, y):
        var gdObject = gameLayer.gdObject
        processGDObject_3(gdObject, x, y)
        if JThrowable.any_pending and JThrowable.pending != null: return
    
    func processGDObject_3(gdObject, x, y):
        JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
        return
</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="actions82">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:variable name="arg0" select="translate(normalize-space(parameters[1]),'&quot;','')"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>class GD@NODE_ID@GDNode extends GDNode:
    const jinterfaces_GD@NODE_ID@GDNode = " "
    const jclassname_GD@NODE_ID@GDNode = "org.allbinary.game.canvas.node.action.GD@NODE_ID@GDNode"
    var jouter = null
    static func jnew(o):
        var r = GD@NODE_ID@GDNode.new()
        r.jouter = o
        return r
    var nullUtil_pGD@NODE_ID@GDNode = null
    var arrayUtil_pGD@NODE_ID@GDNode = null
    var stringUtil_pGD@NODE_ID@GDNode = null
    var tsUtil_pGD@NODE_ID@GDNode = null
    var basicColorUtil_pGD@NODE_ID@GDNode = null
    var virtualKeyboardEventHandler_pGD@NODE_ID@GDNode = null
    var smallBasicColorCacheFactory_pGD@NODE_ID@GDNode = null
    var gameTickTimeDelayHelper_pGD@NODE_ID@GDNode = null
    var gameGlobalsFactory_pGD@NODE_ID@GDNode = null
    var gdStrings_pGD@NODE_ID@GDNode = null
    var gdBehaviorUtil_pGD@NODE_ID@GDNode = null
    var abeClientInformation_pGD@NODE_ID@GDNode = null
    var gdUtil_pGD@NODE_ID@GDNode = null
    var gameGlobals_pGD@NODE_ID@GDNode = null
    var gdExtensionGDNodes_pGD@NODE_ID@GDNode = null
    var globalResources_pGD@NODE_ID@GDNode = null
    var gdGlobalsObjectsFactory_pGD@NODE_ID@GDNode = null
    var globals_pGD@NODE_ID@GDNode = null
    var gdObjectsFactory_pGD@NODE_ID@GDNode = null
    var imageResources_pGD@NODE_ID@GDNode = null
    var resources_pGD@NODE_ID@GDNode = null
    var scale_pGD@NODE_ID@GDNode = 0.0
    var ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode = "B: Action nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ type=Delete parameters=</xsl:text><xsl:value-of select="$arg0"/><xsl:text>,,"
    
    func jfields_GD@NODE_ID@GDNode():
        self.nullUtil_pGD@NODE_ID@GDNode = NullUtil.getInstance_0()
        self.arrayUtil_pGD@NODE_ID@GDNode = ArrayUtil.getInstance_0()
        self.stringUtil_pGD@NODE_ID@GDNode = StringUtil.getInstance_0()
        self.tsUtil_pGD@NODE_ID@GDNode = TsUtil.getInstance_0()
        self.basicColorUtil_pGD@NODE_ID@GDNode = BasicColorUtil.getInstance_0()
        self.virtualKeyboardEventHandler_pGD@NODE_ID@GDNode = VirtualKeyboardEventHandler.getInstance_0()
        self.smallBasicColorCacheFactory_pGD@NODE_ID@GDNode = SmallBasicColorCacheFactory.getInstance_0()
        self.gameTickTimeDelayHelper_pGD@NODE_ID@GDNode = GameTickTimeDelayHelperFactory.getInstance_0()
        self.gameGlobalsFactory_pGD@NODE_ID@GDNode = GameGlobalsFactory.getInstance_0()
        self.gdStrings_pGD@NODE_ID@GDNode = GDStrings.getInstance_0()
        self.gdBehaviorUtil_pGD@NODE_ID@GDNode = GDBehaviorUtil.getInstance_0()
        self.abeClientInformation_pGD@NODE_ID@GDNode = GDGameSoftwareInfo.jget_TEMP_HACK_CLIENT_INFORMATION()
        self.gdUtil_pGD@NODE_ID@GDNode = GDUtil.getInstance_0()
        self.gameGlobals_pGD@NODE_ID@GDNode = GDGameGlobals.getInstance_0()
        self.gdExtensionGDNodes_pGD@NODE_ID@GDNode = GDExtensionGDNodes.getInstance_0()
        self.globalResources_pGD@NODE_ID@GDNode = GDGlobalsGDResources.getInstance_0()
        self.gdGlobalsObjectsFactory_pGD@NODE_ID@GDNode = GDGlobalsGDObjectsFactory.getInstance_0()
        self.globals_pGD@NODE_ID@GDNode = GD0SpecialAnimationGlobals.getInstance_0()
        self.gdObjectsFactory_pGD@NODE_ID@GDNode = GD0GDObjectsFactory.getInstance_0()
        self.imageResources_pGD@NODE_ID@GDNode = GD0SpecialAnimationImageResources.getInstance_0()
        self.resources_pGD@NODE_ID@GDNode = GD0SpecialAnimationGDResources.getInstance_0()
        self.scale_pGD@NODE_ID@GDNode = GD0LayoutUtil.getInstance_0().scale
        return self
    
    func jinit_GD@NODE_ID@GDNode_0():
        super.jinit_GDNode_1(@NODE_ID@)
        self.jfields_GD@NODE_ID@GDNode()
        if JThrowable.any_pending and JThrowable.pending != null: return self
        return self
    
    func process_0():
        var gdGameLayerRemoveList = self.globals_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text>RemoveList
        var size = gdGameLayerRemoveList.size_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        var </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer = null
        if true:
            var index = 0
            while (index &lt; size):
                </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer = gdGameLayerRemoveList.get_1(index)
                if JThrowable.any_pending and JThrowable.pending != null: return false
                self.gameGlobals_pGD@NODE_ID@GDNode.tempGameLayerArray[16] = </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer
                processGD2_1(self.gameGlobals_pGD@NODE_ID@GDNode.tempGameLayerArray)
                if JThrowable.any_pending and JThrowable.pending != null: return false
                index = J.jint(index + 1)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        gdGameLayerRemoveList.clear_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    
    func processMotion_2(motionGestureEvent, lastMotionGestureInput):
        super.processMotionStats_1(motionGestureEvent)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return process_0()
    
    func processGD_1(gameLayerArray):
        super.processGDStats_1(gameLayerArray)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        while true:
            var BulletGDGameLayer = gameLayerArray[9]
            var Bullet = BulletGDGameLayer.gdObject
            var </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer = gameLayerArray[41]
            var </xsl:text><xsl:value-of select="$arg0"/><xsl:text> = </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer.gdObject
            </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer.setDestroyed_1(true)
            if JThrowable.any_pending and JThrowable.pending != null: break
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            self.logUtil.put_4((J.jstrs(self.commonStrings.EXCEPTION_LABEL) + J.jstrs(self.ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode)), self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    
    func processGD2_1(gameLayerArray):
        while true:
            var BulletGDGameLayer = gameLayerArray[9]
            var Bullet = BulletGDGameLayer.gdObject
            var </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer = gameLayerArray[41]
            var </xsl:text><xsl:value-of select="$arg0"/><xsl:text> = </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer.gdObject
            </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer.setDestroyed_1(true)
            if JThrowable.any_pending and JThrowable.pending != null: break
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            self.logUtil.put_4((J.jstrs(self.commonStrings.EXCEPTION_LABEL) + J.jstrs(self.ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode)), self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    
    func processGDGameLayer_3(gameLayer, x, y):
        var gdObject = gameLayer.gdObject
        processGDObject_3(gdObject, x, y)
        if JThrowable.any_pending and JThrowable.pending != null: return
    
    func processGDObject_3(gdObject, x, y):
        JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
        return
</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="actions83">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>class GD@NODE_ID@GDNode extends GDNode:
    const jinterfaces_GD@NODE_ID@GDNode = " "
    const jclassname_GD@NODE_ID@GDNode = "org.allbinary.game.canvas.node.action.GD@NODE_ID@GDNode"
    var jouter = null
    static func jnew(o):
        var r = GD@NODE_ID@GDNode.new()
        r.jouter = o
        return r
    var nullUtil_pGD@NODE_ID@GDNode = null
    var arrayUtil_pGD@NODE_ID@GDNode = null
    var stringUtil_pGD@NODE_ID@GDNode = null
    var tsUtil_pGD@NODE_ID@GDNode = null
    var basicColorUtil_pGD@NODE_ID@GDNode = null
    var virtualKeyboardEventHandler_pGD@NODE_ID@GDNode = null
    var smallBasicColorCacheFactory_pGD@NODE_ID@GDNode = null
    var gameTickTimeDelayHelper_pGD@NODE_ID@GDNode = null
    var gameGlobalsFactory_pGD@NODE_ID@GDNode = null
    var gdStrings_pGD@NODE_ID@GDNode = null
    var gdBehaviorUtil_pGD@NODE_ID@GDNode = null
    var abeClientInformation_pGD@NODE_ID@GDNode = null
    var gdUtil_pGD@NODE_ID@GDNode = null
    var gameGlobals_pGD@NODE_ID@GDNode = null
    var gdExtensionGDNodes_pGD@NODE_ID@GDNode = null
    var globalResources_pGD@NODE_ID@GDNode = null
    var gdGlobalsObjectsFactory_pGD@NODE_ID@GDNode = null
    var globals_pGD@NODE_ID@GDNode = null
    var gdObjectsFactory_pGD@NODE_ID@GDNode = null
    var imageResources_pGD@NODE_ID@GDNode = null
    var resources_pGD@NODE_ID@GDNode = null
    var scale_pGD@NODE_ID@GDNode = 0.0
    var ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode = "B: Action nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ type=PlaySoundOnChannel parameters=,retro_explosion_short_07.ogg,2,30,100,,"
    
    func jfields_GD@NODE_ID@GDNode():
        self.nullUtil_pGD@NODE_ID@GDNode = NullUtil.getInstance_0()
        self.arrayUtil_pGD@NODE_ID@GDNode = ArrayUtil.getInstance_0()
        self.stringUtil_pGD@NODE_ID@GDNode = StringUtil.getInstance_0()
        self.tsUtil_pGD@NODE_ID@GDNode = TsUtil.getInstance_0()
        self.basicColorUtil_pGD@NODE_ID@GDNode = BasicColorUtil.getInstance_0()
        self.virtualKeyboardEventHandler_pGD@NODE_ID@GDNode = VirtualKeyboardEventHandler.getInstance_0()
        self.smallBasicColorCacheFactory_pGD@NODE_ID@GDNode = SmallBasicColorCacheFactory.getInstance_0()
        self.gameTickTimeDelayHelper_pGD@NODE_ID@GDNode = GameTickTimeDelayHelperFactory.getInstance_0()
        self.gameGlobalsFactory_pGD@NODE_ID@GDNode = GameGlobalsFactory.getInstance_0()
        self.gdStrings_pGD@NODE_ID@GDNode = GDStrings.getInstance_0()
        self.gdBehaviorUtil_pGD@NODE_ID@GDNode = GDBehaviorUtil.getInstance_0()
        self.abeClientInformation_pGD@NODE_ID@GDNode = GDGameSoftwareInfo.jget_TEMP_HACK_CLIENT_INFORMATION()
        self.gdUtil_pGD@NODE_ID@GDNode = GDUtil.getInstance_0()
        self.gameGlobals_pGD@NODE_ID@GDNode = GDGameGlobals.getInstance_0()
        self.gdExtensionGDNodes_pGD@NODE_ID@GDNode = GDExtensionGDNodes.getInstance_0()
        self.globalResources_pGD@NODE_ID@GDNode = GDGlobalsGDResources.getInstance_0()
        self.gdGlobalsObjectsFactory_pGD@NODE_ID@GDNode = GDGlobalsGDObjectsFactory.getInstance_0()
        self.globals_pGD@NODE_ID@GDNode = GD0SpecialAnimationGlobals.getInstance_0()
        self.gdObjectsFactory_pGD@NODE_ID@GDNode = GD0GDObjectsFactory.getInstance_0()
        self.imageResources_pGD@NODE_ID@GDNode = GD0SpecialAnimationImageResources.getInstance_0()
        self.resources_pGD@NODE_ID@GDNode = GD0SpecialAnimationGDResources.getInstance_0()
        self.scale_pGD@NODE_ID@GDNode = GD0LayoutUtil.getInstance_0().scale
        return self
    
    func jinit_GD@NODE_ID@GDNode_0():
        super.jinit_GDNode_1(@NODE_ID@)
        self.jfields_GD@NODE_ID@GDNode()
        if JThrowable.any_pending and JThrowable.pending != null: return self
        return self
    
    func process_0():
        super.processStats_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        while true:
            var sound = GDRetroExplosionShort07Sound.getInstance_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            var player = sound.getPlayerP_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            var leftVolume = 100
            var rightVolume = 100
            var volume = 100
            leftVolume = volume
            rightVolume = volume
            player.setVolume_2(leftVolume, rightVolume)
            if JThrowable.any_pending and JThrowable.pending != null: break
            if (not self.gameGlobals_pGD@NODE_ID@GDNode.channelSoundArray[2].contains_1(sound)):
                self.gameGlobals_pGD@NODE_ID@GDNode.channelSoundArray[2].add_1(sound)
                if JThrowable.any_pending and JThrowable.pending != null: break
            if JThrowable.any_pending and JThrowable.pending != null: break
            player.start_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            self.logUtil.put_4(self.ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode, self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    
    func processIndex_1(index):
        return process_0()
    
    func processMotion_2(motionGestureEvent, lastMotionGestureInput):
        super.processMotionStats_1(motionGestureEvent)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return process_0()
    
    func processGD_1(gameLayerArray):
        super.processGDStats_1(gameLayerArray)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        while true:
            var jreturnN297561 = process_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            return jreturnN297561
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            self.logUtil.put_4((J.jstrs(self.commonStrings.EXCEPTION_LABEL) + J.jstrs(self.ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode)), self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    
    func processGDGameLayer_3(gameLayer, x, y):
        var gdObject = gameLayer.gdObject
        processGDObject_3(gdObject, x, y)
        if JThrowable.any_pending and JThrowable.pending != null: return
    
    func processGDObject_3(gdObject, x, y):
        JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
        return
</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="actions84">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:variable name="arg0" select="translate(normalize-space(parameters[1]),'&quot;','')"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>class GD@NODE_ID@GDNode extends GDNode:
    const jinterfaces_GD@NODE_ID@GDNode = " "
    const jclassname_GD@NODE_ID@GDNode = "org.allbinary.game.canvas.node.action.GD@NODE_ID@GDNode"
    var jouter = null
    static func jnew(o):
        var r = GD@NODE_ID@GDNode.new()
        r.jouter = o
        return r
    var nullUtil_pGD@NODE_ID@GDNode = null
    var arrayUtil_pGD@NODE_ID@GDNode = null
    var stringUtil_pGD@NODE_ID@GDNode = null
    var tsUtil_pGD@NODE_ID@GDNode = null
    var basicColorUtil_pGD@NODE_ID@GDNode = null
    var virtualKeyboardEventHandler_pGD@NODE_ID@GDNode = null
    var smallBasicColorCacheFactory_pGD@NODE_ID@GDNode = null
    var gameTickTimeDelayHelper_pGD@NODE_ID@GDNode = null
    var gameGlobalsFactory_pGD@NODE_ID@GDNode = null
    var gdStrings_pGD@NODE_ID@GDNode = null
    var gdBehaviorUtil_pGD@NODE_ID@GDNode = null
    var abeClientInformation_pGD@NODE_ID@GDNode = null
    var gdUtil_pGD@NODE_ID@GDNode = null
    var gameGlobals_pGD@NODE_ID@GDNode = null
    var gdExtensionGDNodes_pGD@NODE_ID@GDNode = null
    var globalResources_pGD@NODE_ID@GDNode = null
    var gdGlobalsObjectsFactory_pGD@NODE_ID@GDNode = null
    var globals_pGD@NODE_ID@GDNode = null
    var gdObjectsFactory_pGD@NODE_ID@GDNode = null
    var imageResources_pGD@NODE_ID@GDNode = null
    var resources_pGD@NODE_ID@GDNode = null
    var scale_pGD@NODE_ID@GDNode = 0.0
    var ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode = "B: Action nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ type=Delete parameters=</xsl:text><xsl:value-of select="$arg0"/><xsl:text>,,"
    
    func jfields_GD@NODE_ID@GDNode():
        self.nullUtil_pGD@NODE_ID@GDNode = NullUtil.getInstance_0()
        self.arrayUtil_pGD@NODE_ID@GDNode = ArrayUtil.getInstance_0()
        self.stringUtil_pGD@NODE_ID@GDNode = StringUtil.getInstance_0()
        self.tsUtil_pGD@NODE_ID@GDNode = TsUtil.getInstance_0()
        self.basicColorUtil_pGD@NODE_ID@GDNode = BasicColorUtil.getInstance_0()
        self.virtualKeyboardEventHandler_pGD@NODE_ID@GDNode = VirtualKeyboardEventHandler.getInstance_0()
        self.smallBasicColorCacheFactory_pGD@NODE_ID@GDNode = SmallBasicColorCacheFactory.getInstance_0()
        self.gameTickTimeDelayHelper_pGD@NODE_ID@GDNode = GameTickTimeDelayHelperFactory.getInstance_0()
        self.gameGlobalsFactory_pGD@NODE_ID@GDNode = GameGlobalsFactory.getInstance_0()
        self.gdStrings_pGD@NODE_ID@GDNode = GDStrings.getInstance_0()
        self.gdBehaviorUtil_pGD@NODE_ID@GDNode = GDBehaviorUtil.getInstance_0()
        self.abeClientInformation_pGD@NODE_ID@GDNode = GDGameSoftwareInfo.jget_TEMP_HACK_CLIENT_INFORMATION()
        self.gdUtil_pGD@NODE_ID@GDNode = GDUtil.getInstance_0()
        self.gameGlobals_pGD@NODE_ID@GDNode = GDGameGlobals.getInstance_0()
        self.gdExtensionGDNodes_pGD@NODE_ID@GDNode = GDExtensionGDNodes.getInstance_0()
        self.globalResources_pGD@NODE_ID@GDNode = GDGlobalsGDResources.getInstance_0()
        self.gdGlobalsObjectsFactory_pGD@NODE_ID@GDNode = GDGlobalsGDObjectsFactory.getInstance_0()
        self.globals_pGD@NODE_ID@GDNode = GD0SpecialAnimationGlobals.getInstance_0()
        self.gdObjectsFactory_pGD@NODE_ID@GDNode = GD0GDObjectsFactory.getInstance_0()
        self.imageResources_pGD@NODE_ID@GDNode = GD0SpecialAnimationImageResources.getInstance_0()
        self.resources_pGD@NODE_ID@GDNode = GD0SpecialAnimationGDResources.getInstance_0()
        self.scale_pGD@NODE_ID@GDNode = GD0LayoutUtil.getInstance_0().scale
        return self
    
    func jinit_GD@NODE_ID@GDNode_0():
        super.jinit_GDNode_1(@NODE_ID@)
        self.jfields_GD@NODE_ID@GDNode()
        if JThrowable.any_pending and JThrowable.pending != null: return self
        return self
    
    func process_0():
        var gdGameLayerRemoveList = self.globals_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text>RemoveList
        var size = gdGameLayerRemoveList.size_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        var </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer = null
        if true:
            var index = 0
            while (index &lt; size):
                </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer = gdGameLayerRemoveList.get_1(index)
                if JThrowable.any_pending and JThrowable.pending != null: return false
                self.gameGlobals_pGD@NODE_ID@GDNode.tempGameLayerArray[9] = </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer
                processGD2_1(self.gameGlobals_pGD@NODE_ID@GDNode.tempGameLayerArray)
                if JThrowable.any_pending and JThrowable.pending != null: return false
                index = J.jint(index + 1)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        gdGameLayerRemoveList.clear_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    
    func processMotion_2(motionGestureEvent, lastMotionGestureInput):
        super.processMotionStats_1(motionGestureEvent)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return process_0()
    
    func processGD_1(gameLayerArray):
        super.processGDStats_1(gameLayerArray)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        while true:
            var </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer = gameLayerArray[9]
            var </xsl:text><xsl:value-of select="$arg0"/><xsl:text> = </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer.gdObject
            var BaseGDGameLayer = gameLayerArray[44]
            var Base = BaseGDGameLayer.gdObject
            </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer.setDestroyed_1(true)
            if JThrowable.any_pending and JThrowable.pending != null: break
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            self.logUtil.put_4((J.jstrs(self.commonStrings.EXCEPTION_LABEL) + J.jstrs(self.ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode)), self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    
    func processGD2_1(gameLayerArray):
        while true:
            var </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer = gameLayerArray[9]
            var </xsl:text><xsl:value-of select="$arg0"/><xsl:text> = </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer.gdObject
            var BaseGDGameLayer = gameLayerArray[44]
            var Base = BaseGDGameLayer.gdObject
            </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer.setDestroyed_1(true)
            if JThrowable.any_pending and JThrowable.pending != null: break
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            self.logUtil.put_4((J.jstrs(self.commonStrings.EXCEPTION_LABEL) + J.jstrs(self.ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode)), self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    
    func processGDGameLayer_3(gameLayer, x, y):
        var gdObject = gameLayer.gdObject
        processGDObject_3(gdObject, x, y)
        if JThrowable.any_pending and JThrowable.pending != null: return
    
    func processGDObject_3(gdObject, x, y):
        JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
        return
</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="actions85">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>class GD@NODE_ID@GDNode extends GDNode:
    const jinterfaces_GD@NODE_ID@GDNode = " "
    const jclassname_GD@NODE_ID@GDNode = "org.allbinary.game.canvas.node.action.GD@NODE_ID@GDNode"
    var jouter = null
    static func jnew(o):
        var r = GD@NODE_ID@GDNode.new()
        r.jouter = o
        return r
    var nullUtil_pGD@NODE_ID@GDNode = null
    var arrayUtil_pGD@NODE_ID@GDNode = null
    var stringUtil_pGD@NODE_ID@GDNode = null
    var tsUtil_pGD@NODE_ID@GDNode = null
    var basicColorUtil_pGD@NODE_ID@GDNode = null
    var virtualKeyboardEventHandler_pGD@NODE_ID@GDNode = null
    var smallBasicColorCacheFactory_pGD@NODE_ID@GDNode = null
    var gameTickTimeDelayHelper_pGD@NODE_ID@GDNode = null
    var gameGlobalsFactory_pGD@NODE_ID@GDNode = null
    var gdStrings_pGD@NODE_ID@GDNode = null
    var gdBehaviorUtil_pGD@NODE_ID@GDNode = null
    var abeClientInformation_pGD@NODE_ID@GDNode = null
    var gdUtil_pGD@NODE_ID@GDNode = null
    var gameGlobals_pGD@NODE_ID@GDNode = null
    var gdExtensionGDNodes_pGD@NODE_ID@GDNode = null
    var globalResources_pGD@NODE_ID@GDNode = null
    var gdGlobalsObjectsFactory_pGD@NODE_ID@GDNode = null
    var globals_pGD@NODE_ID@GDNode = null
    var gdObjectsFactory_pGD@NODE_ID@GDNode = null
    var imageResources_pGD@NODE_ID@GDNode = null
    var resources_pGD@NODE_ID@GDNode = null
    var scale_pGD@NODE_ID@GDNode = 0.0
    var ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode = "B: Action nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ type=PlaySoundOnChannel parameters=,retro_explosion_short_10.ogg,2,30,100,,"
    
    func jfields_GD@NODE_ID@GDNode():
        self.nullUtil_pGD@NODE_ID@GDNode = NullUtil.getInstance_0()
        self.arrayUtil_pGD@NODE_ID@GDNode = ArrayUtil.getInstance_0()
        self.stringUtil_pGD@NODE_ID@GDNode = StringUtil.getInstance_0()
        self.tsUtil_pGD@NODE_ID@GDNode = TsUtil.getInstance_0()
        self.basicColorUtil_pGD@NODE_ID@GDNode = BasicColorUtil.getInstance_0()
        self.virtualKeyboardEventHandler_pGD@NODE_ID@GDNode = VirtualKeyboardEventHandler.getInstance_0()
        self.smallBasicColorCacheFactory_pGD@NODE_ID@GDNode = SmallBasicColorCacheFactory.getInstance_0()
        self.gameTickTimeDelayHelper_pGD@NODE_ID@GDNode = GameTickTimeDelayHelperFactory.getInstance_0()
        self.gameGlobalsFactory_pGD@NODE_ID@GDNode = GameGlobalsFactory.getInstance_0()
        self.gdStrings_pGD@NODE_ID@GDNode = GDStrings.getInstance_0()
        self.gdBehaviorUtil_pGD@NODE_ID@GDNode = GDBehaviorUtil.getInstance_0()
        self.abeClientInformation_pGD@NODE_ID@GDNode = GDGameSoftwareInfo.jget_TEMP_HACK_CLIENT_INFORMATION()
        self.gdUtil_pGD@NODE_ID@GDNode = GDUtil.getInstance_0()
        self.gameGlobals_pGD@NODE_ID@GDNode = GDGameGlobals.getInstance_0()
        self.gdExtensionGDNodes_pGD@NODE_ID@GDNode = GDExtensionGDNodes.getInstance_0()
        self.globalResources_pGD@NODE_ID@GDNode = GDGlobalsGDResources.getInstance_0()
        self.gdGlobalsObjectsFactory_pGD@NODE_ID@GDNode = GDGlobalsGDObjectsFactory.getInstance_0()
        self.globals_pGD@NODE_ID@GDNode = GD0SpecialAnimationGlobals.getInstance_0()
        self.gdObjectsFactory_pGD@NODE_ID@GDNode = GD0GDObjectsFactory.getInstance_0()
        self.imageResources_pGD@NODE_ID@GDNode = GD0SpecialAnimationImageResources.getInstance_0()
        self.resources_pGD@NODE_ID@GDNode = GD0SpecialAnimationGDResources.getInstance_0()
        self.scale_pGD@NODE_ID@GDNode = GD0LayoutUtil.getInstance_0().scale
        return self
    
    func jinit_GD@NODE_ID@GDNode_0():
        super.jinit_GDNode_1(@NODE_ID@)
        self.jfields_GD@NODE_ID@GDNode()
        if JThrowable.any_pending and JThrowable.pending != null: return self
        return self
    
    func process_0():
        super.processStats_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        while true:
            var sound = GDRetroExplosionShort10Sound.getInstance_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            var player = sound.getPlayerP_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            var leftVolume = 100
            var rightVolume = 100
            var volume = 100
            leftVolume = volume
            rightVolume = volume
            player.setVolume_2(leftVolume, rightVolume)
            if JThrowable.any_pending and JThrowable.pending != null: break
            if (not self.gameGlobals_pGD@NODE_ID@GDNode.channelSoundArray[2].contains_1(sound)):
                self.gameGlobals_pGD@NODE_ID@GDNode.channelSoundArray[2].add_1(sound)
                if JThrowable.any_pending and JThrowable.pending != null: break
            if JThrowable.any_pending and JThrowable.pending != null: break
            player.start_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            self.logUtil.put_4(self.ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode, self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    
    func processIndex_1(index):
        return process_0()
    
    func processMotion_2(motionGestureEvent, lastMotionGestureInput):
        super.processMotionStats_1(motionGestureEvent)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return process_0()
    
    func processGD_1(gameLayerArray):
        super.processGDStats_1(gameLayerArray)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        while true:
            var jreturnN303454 = process_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            return jreturnN303454
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            self.logUtil.put_4((J.jstrs(self.commonStrings.EXCEPTION_LABEL) + J.jstrs(self.ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode)), self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    
    func processGDGameLayer_3(gameLayer, x, y):
        var gdObject = gameLayer.gdObject
        processGDObject_3(gdObject, x, y)
        if JThrowable.any_pending and JThrowable.pending != null: return
    
    func processGDObject_3(gdObject, x, y):
        JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
        return
</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="actions86">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:variable name="arg0" select="translate(normalize-space(parameters[1]),'&quot;','')"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>class GD@NODE_ID@GDNode extends GDNode:
    const jinterfaces_GD@NODE_ID@GDNode = " "
    const jclassname_GD@NODE_ID@GDNode = "org.allbinary.game.canvas.node.action.GD@NODE_ID@GDNode"
    var jouter = null
    static func jnew(o):
        var r = GD@NODE_ID@GDNode.new()
        r.jouter = o
        return r
    var nullUtil_pGD@NODE_ID@GDNode = null
    var arrayUtil_pGD@NODE_ID@GDNode = null
    var stringUtil_pGD@NODE_ID@GDNode = null
    var tsUtil_pGD@NODE_ID@GDNode = null
    var basicColorUtil_pGD@NODE_ID@GDNode = null
    var virtualKeyboardEventHandler_pGD@NODE_ID@GDNode = null
    var smallBasicColorCacheFactory_pGD@NODE_ID@GDNode = null
    var gameTickTimeDelayHelper_pGD@NODE_ID@GDNode = null
    var gameGlobalsFactory_pGD@NODE_ID@GDNode = null
    var gdStrings_pGD@NODE_ID@GDNode = null
    var gdBehaviorUtil_pGD@NODE_ID@GDNode = null
    var abeClientInformation_pGD@NODE_ID@GDNode = null
    var gdUtil_pGD@NODE_ID@GDNode = null
    var gameGlobals_pGD@NODE_ID@GDNode = null
    var gdExtensionGDNodes_pGD@NODE_ID@GDNode = null
    var globalResources_pGD@NODE_ID@GDNode = null
    var gdGlobalsObjectsFactory_pGD@NODE_ID@GDNode = null
    var globals_pGD@NODE_ID@GDNode = null
    var gdObjectsFactory_pGD@NODE_ID@GDNode = null
    var imageResources_pGD@NODE_ID@GDNode = null
    var resources_pGD@NODE_ID@GDNode = null
    var scale_pGD@NODE_ID@GDNode = 0.0
    var ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode = "B: Action nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ type=MettreY parameters=</xsl:text><xsl:value-of select="$arg0"/><xsl:text>,-,(340 * this.gdUtil.TimeDelta()) * this.gdUtil.GlobalVariable(this.gameGlobals.difficultyNominator) / this.gdUtil.GlobalVariable(this.gameGlobals.defaultDenominator),"
    
    func jfields_GD@NODE_ID@GDNode():
        self.nullUtil_pGD@NODE_ID@GDNode = NullUtil.getInstance_0()
        self.arrayUtil_pGD@NODE_ID@GDNode = ArrayUtil.getInstance_0()
        self.stringUtil_pGD@NODE_ID@GDNode = StringUtil.getInstance_0()
        self.tsUtil_pGD@NODE_ID@GDNode = TsUtil.getInstance_0()
        self.basicColorUtil_pGD@NODE_ID@GDNode = BasicColorUtil.getInstance_0()
        self.virtualKeyboardEventHandler_pGD@NODE_ID@GDNode = VirtualKeyboardEventHandler.getInstance_0()
        self.smallBasicColorCacheFactory_pGD@NODE_ID@GDNode = SmallBasicColorCacheFactory.getInstance_0()
        self.gameTickTimeDelayHelper_pGD@NODE_ID@GDNode = GameTickTimeDelayHelperFactory.getInstance_0()
        self.gameGlobalsFactory_pGD@NODE_ID@GDNode = GameGlobalsFactory.getInstance_0()
        self.gdStrings_pGD@NODE_ID@GDNode = GDStrings.getInstance_0()
        self.gdBehaviorUtil_pGD@NODE_ID@GDNode = GDBehaviorUtil.getInstance_0()
        self.abeClientInformation_pGD@NODE_ID@GDNode = GDGameSoftwareInfo.jget_TEMP_HACK_CLIENT_INFORMATION()
        self.gdUtil_pGD@NODE_ID@GDNode = GDUtil.getInstance_0()
        self.gameGlobals_pGD@NODE_ID@GDNode = GDGameGlobals.getInstance_0()
        self.gdExtensionGDNodes_pGD@NODE_ID@GDNode = GDExtensionGDNodes.getInstance_0()
        self.globalResources_pGD@NODE_ID@GDNode = GDGlobalsGDResources.getInstance_0()
        self.gdGlobalsObjectsFactory_pGD@NODE_ID@GDNode = GDGlobalsGDObjectsFactory.getInstance_0()
        self.globals_pGD@NODE_ID@GDNode = GD0SpecialAnimationGlobals.getInstance_0()
        self.gdObjectsFactory_pGD@NODE_ID@GDNode = GD0GDObjectsFactory.getInstance_0()
        self.imageResources_pGD@NODE_ID@GDNode = GD0SpecialAnimationImageResources.getInstance_0()
        self.resources_pGD@NODE_ID@GDNode = GD0SpecialAnimationGDResources.getInstance_0()
        self.scale_pGD@NODE_ID@GDNode = GD0LayoutUtil.getInstance_0().scale
        return self
    
    func jinit_GD@NODE_ID@GDNode_0():
        super.jinit_GDNode_1(@NODE_ID@)
        self.jfields_GD@NODE_ID@GDNode()
        if JThrowable.any_pending and JThrowable.pending != null: return self
        return self
    
    func process_0():
        var result = true
        while true:
            var gameLayerArray = self.gameGlobals_pGD@NODE_ID@GDNode.tempGameLayerArray
            var </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayerList = self.globals_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayerList
            var size2 = </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayerList.size_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            var </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer = null
            var </xsl:text><xsl:value-of select="$arg0"/><xsl:text> = null
            if true:
                var index2 = 0
                while (index2 &lt; size2):
                    </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer = </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayerList.get_1(index2)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    </xsl:text><xsl:value-of select="$arg0"/><xsl:text> = </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer.gdObject
                    </xsl:text><xsl:value-of select="$arg0"/><xsl:text>.setY_1_double((</xsl:text><xsl:value-of select="$arg0"/><xsl:text>.yP - ((((340.0 * self.gdUtil_pGD@NODE_ID@GDNode.TimeDelta_0())) * self.gdUtil_pGD@NODE_ID@GDNode.GlobalVariable_1_int(self.gameGlobals_pGD@NODE_ID@GDNode.difficultyNominator)) / self.gdUtil_pGD@NODE_ID@GDNode.GlobalVariable_1_int(self.gameGlobals_pGD@NODE_ID@GDNode.defaultDenominator))))
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer.updatePosition_0()
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    index2 = J.jint(index2 + 1)
            if JThrowable.any_pending and JThrowable.pending != null: break
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            self.logUtil.put_4((J.jstrs(self.commonStrings.EXCEPTION_LABEL) + J.jstrs(self.ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode)), self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return result
    
    func processMotion_2(motionGestureEvent, lastMotionGestureInput):
        super.processMotionStats_1(motionGestureEvent)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return process_0()
    
    func processGD_1(gameLayerArray):
        while true:
            var </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer = gameLayerArray[9]
            var </xsl:text><xsl:value-of select="$arg0"/><xsl:text> = </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer.gdObject
            </xsl:text><xsl:value-of select="$arg0"/><xsl:text>.setY_1_double((</xsl:text><xsl:value-of select="$arg0"/><xsl:text>.yP - ((((340.0 * self.gdUtil_pGD@NODE_ID@GDNode.TimeDelta_0())) * self.gdUtil_pGD@NODE_ID@GDNode.GlobalVariable_1_int(self.gameGlobals_pGD@NODE_ID@GDNode.difficultyNominator)) / self.gdUtil_pGD@NODE_ID@GDNode.GlobalVariable_1_int(self.gameGlobals_pGD@NODE_ID@GDNode.defaultDenominator))))
            if JThrowable.any_pending and JThrowable.pending != null: break
            </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer.updatePosition_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            self.logUtil.put_4((J.jstrs(self.commonStrings.EXCEPTION_LABEL) + J.jstrs(self.ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode)), self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    
    func processGDGameLayer_3(gameLayer, x, y):
        var gdObject = gameLayer.gdObject
        processGDObject_3(gdObject, x, y)
        if JThrowable.any_pending and JThrowable.pending != null: return
    
    func processGDObject_3(gdObject, x, y):
        gdObject.setY_1_int(y)
        if JThrowable.any_pending and JThrowable.pending != null: return
</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="actions87">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:variable name="arg0" select="translate(normalize-space(parameters[1]),'&quot;','')"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>class GD@NODE_ID@GDNode extends GDNode:
    const jinterfaces_GD@NODE_ID@GDNode = " "
    const jclassname_GD@NODE_ID@GDNode = "org.allbinary.game.canvas.node.action.GD@NODE_ID@GDNode"
    var jouter = null
    static func jnew(o):
        var r = GD@NODE_ID@GDNode.new()
        r.jouter = o
        return r
    var nullUtil_pGD@NODE_ID@GDNode = null
    var arrayUtil_pGD@NODE_ID@GDNode = null
    var stringUtil_pGD@NODE_ID@GDNode = null
    var tsUtil_pGD@NODE_ID@GDNode = null
    var basicColorUtil_pGD@NODE_ID@GDNode = null
    var virtualKeyboardEventHandler_pGD@NODE_ID@GDNode = null
    var smallBasicColorCacheFactory_pGD@NODE_ID@GDNode = null
    var gameTickTimeDelayHelper_pGD@NODE_ID@GDNode = null
    var gameGlobalsFactory_pGD@NODE_ID@GDNode = null
    var gdStrings_pGD@NODE_ID@GDNode = null
    var gdBehaviorUtil_pGD@NODE_ID@GDNode = null
    var abeClientInformation_pGD@NODE_ID@GDNode = null
    var gdUtil_pGD@NODE_ID@GDNode = null
    var gameGlobals_pGD@NODE_ID@GDNode = null
    var gdExtensionGDNodes_pGD@NODE_ID@GDNode = null
    var globalResources_pGD@NODE_ID@GDNode = null
    var gdGlobalsObjectsFactory_pGD@NODE_ID@GDNode = null
    var globals_pGD@NODE_ID@GDNode = null
    var gdObjectsFactory_pGD@NODE_ID@GDNode = null
    var imageResources_pGD@NODE_ID@GDNode = null
    var resources_pGD@NODE_ID@GDNode = null
    var scale_pGD@NODE_ID@GDNode = 0.0
    var ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode = "B: Action nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ type=Delete parameters=</xsl:text><xsl:value-of select="$arg0"/><xsl:text>,,"
    
    func jfields_GD@NODE_ID@GDNode():
        self.nullUtil_pGD@NODE_ID@GDNode = NullUtil.getInstance_0()
        self.arrayUtil_pGD@NODE_ID@GDNode = ArrayUtil.getInstance_0()
        self.stringUtil_pGD@NODE_ID@GDNode = StringUtil.getInstance_0()
        self.tsUtil_pGD@NODE_ID@GDNode = TsUtil.getInstance_0()
        self.basicColorUtil_pGD@NODE_ID@GDNode = BasicColorUtil.getInstance_0()
        self.virtualKeyboardEventHandler_pGD@NODE_ID@GDNode = VirtualKeyboardEventHandler.getInstance_0()
        self.smallBasicColorCacheFactory_pGD@NODE_ID@GDNode = SmallBasicColorCacheFactory.getInstance_0()
        self.gameTickTimeDelayHelper_pGD@NODE_ID@GDNode = GameTickTimeDelayHelperFactory.getInstance_0()
        self.gameGlobalsFactory_pGD@NODE_ID@GDNode = GameGlobalsFactory.getInstance_0()
        self.gdStrings_pGD@NODE_ID@GDNode = GDStrings.getInstance_0()
        self.gdBehaviorUtil_pGD@NODE_ID@GDNode = GDBehaviorUtil.getInstance_0()
        self.abeClientInformation_pGD@NODE_ID@GDNode = GDGameSoftwareInfo.jget_TEMP_HACK_CLIENT_INFORMATION()
        self.gdUtil_pGD@NODE_ID@GDNode = GDUtil.getInstance_0()
        self.gameGlobals_pGD@NODE_ID@GDNode = GDGameGlobals.getInstance_0()
        self.gdExtensionGDNodes_pGD@NODE_ID@GDNode = GDExtensionGDNodes.getInstance_0()
        self.globalResources_pGD@NODE_ID@GDNode = GDGlobalsGDResources.getInstance_0()
        self.gdGlobalsObjectsFactory_pGD@NODE_ID@GDNode = GDGlobalsGDObjectsFactory.getInstance_0()
        self.globals_pGD@NODE_ID@GDNode = GD0SpecialAnimationGlobals.getInstance_0()
        self.gdObjectsFactory_pGD@NODE_ID@GDNode = GD0GDObjectsFactory.getInstance_0()
        self.imageResources_pGD@NODE_ID@GDNode = GD0SpecialAnimationImageResources.getInstance_0()
        self.resources_pGD@NODE_ID@GDNode = GD0SpecialAnimationGDResources.getInstance_0()
        self.scale_pGD@NODE_ID@GDNode = GD0LayoutUtil.getInstance_0().scale
        return self
    
    func jinit_GD@NODE_ID@GDNode_0():
        super.jinit_GDNode_1(@NODE_ID@)
        self.jfields_GD@NODE_ID@GDNode()
        if JThrowable.any_pending and JThrowable.pending != null: return self
        return self
    
    func process_0():
        var gdGameLayerRemoveList = self.globals_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text>RemoveList
        var size = gdGameLayerRemoveList.size_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        var </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer = null
        if true:
            var index = 0
            while (index &lt; size):
                </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer = gdGameLayerRemoveList.get_1(index)
                if JThrowable.any_pending and JThrowable.pending != null: return false
                self.gameGlobals_pGD@NODE_ID@GDNode.tempGameLayerArray[9] = </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer
                processGD2_1(self.gameGlobals_pGD@NODE_ID@GDNode.tempGameLayerArray)
                if JThrowable.any_pending and JThrowable.pending != null: return false
                index = J.jint(index + 1)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        gdGameLayerRemoveList.clear_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    
    func processMotion_2(motionGestureEvent, lastMotionGestureInput):
        super.processMotionStats_1(motionGestureEvent)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return process_0()
    
    func processGD_1(gameLayerArray):
        super.processGDStats_1(gameLayerArray)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        while true:
            var </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer = gameLayerArray[9]
            var </xsl:text><xsl:value-of select="$arg0"/><xsl:text> = </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer.gdObject
            </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer.setDestroyed_1(true)
            if JThrowable.any_pending and JThrowable.pending != null: break
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            self.logUtil.put_4((J.jstrs(self.commonStrings.EXCEPTION_LABEL) + J.jstrs(self.ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode)), self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    
    func processGD2_1(gameLayerArray):
        while true:
            var </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer = gameLayerArray[9]
            var </xsl:text><xsl:value-of select="$arg0"/><xsl:text> = </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer.gdObject
            </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer.setDestroyed_1(true)
            if JThrowable.any_pending and JThrowable.pending != null: break
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            self.logUtil.put_4((J.jstrs(self.commonStrings.EXCEPTION_LABEL) + J.jstrs(self.ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode)), self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    
    func processGDGameLayer_3(gameLayer, x, y):
        var gdObject = gameLayer.gdObject
        processGDObject_3(gdObject, x, y)
        if JThrowable.any_pending and JThrowable.pending != null: return
    
    func processGDObject_3(gdObject, x, y):
        JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
        return
</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="actions88">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:variable name="arg0" select="translate(normalize-space(parameters[1]),'&quot;','')"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>class GD@NODE_ID@GDNode extends GDNode:
    const jinterfaces_GD@NODE_ID@GDNode = " "
    const jclassname_GD@NODE_ID@GDNode = "org.allbinary.game.canvas.node.action.GD@NODE_ID@GDNode"
    var jouter = null
    static func jnew(o):
        var r = GD@NODE_ID@GDNode.new()
        r.jouter = o
        return r
    var nullUtil_pGD@NODE_ID@GDNode = null
    var arrayUtil_pGD@NODE_ID@GDNode = null
    var stringUtil_pGD@NODE_ID@GDNode = null
    var tsUtil_pGD@NODE_ID@GDNode = null
    var basicColorUtil_pGD@NODE_ID@GDNode = null
    var virtualKeyboardEventHandler_pGD@NODE_ID@GDNode = null
    var smallBasicColorCacheFactory_pGD@NODE_ID@GDNode = null
    var gameTickTimeDelayHelper_pGD@NODE_ID@GDNode = null
    var gameGlobalsFactory_pGD@NODE_ID@GDNode = null
    var gdStrings_pGD@NODE_ID@GDNode = null
    var gdBehaviorUtil_pGD@NODE_ID@GDNode = null
    var abeClientInformation_pGD@NODE_ID@GDNode = null
    var gdUtil_pGD@NODE_ID@GDNode = null
    var gameGlobals_pGD@NODE_ID@GDNode = null
    var gdExtensionGDNodes_pGD@NODE_ID@GDNode = null
    var globalResources_pGD@NODE_ID@GDNode = null
    var gdGlobalsObjectsFactory_pGD@NODE_ID@GDNode = null
    var globals_pGD@NODE_ID@GDNode = null
    var gdObjectsFactory_pGD@NODE_ID@GDNode = null
    var imageResources_pGD@NODE_ID@GDNode = null
    var resources_pGD@NODE_ID@GDNode = null
    var scale_pGD@NODE_ID@GDNode = 0.0
    var ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode = "B: Action nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ type=MettreY parameters=</xsl:text><xsl:value-of select="$arg0"/><xsl:text>,+,180 * this.gdUtil.TimeDelta(),"
    
    func jfields_GD@NODE_ID@GDNode():
        self.nullUtil_pGD@NODE_ID@GDNode = NullUtil.getInstance_0()
        self.arrayUtil_pGD@NODE_ID@GDNode = ArrayUtil.getInstance_0()
        self.stringUtil_pGD@NODE_ID@GDNode = StringUtil.getInstance_0()
        self.tsUtil_pGD@NODE_ID@GDNode = TsUtil.getInstance_0()
        self.basicColorUtil_pGD@NODE_ID@GDNode = BasicColorUtil.getInstance_0()
        self.virtualKeyboardEventHandler_pGD@NODE_ID@GDNode = VirtualKeyboardEventHandler.getInstance_0()
        self.smallBasicColorCacheFactory_pGD@NODE_ID@GDNode = SmallBasicColorCacheFactory.getInstance_0()
        self.gameTickTimeDelayHelper_pGD@NODE_ID@GDNode = GameTickTimeDelayHelperFactory.getInstance_0()
        self.gameGlobalsFactory_pGD@NODE_ID@GDNode = GameGlobalsFactory.getInstance_0()
        self.gdStrings_pGD@NODE_ID@GDNode = GDStrings.getInstance_0()
        self.gdBehaviorUtil_pGD@NODE_ID@GDNode = GDBehaviorUtil.getInstance_0()
        self.abeClientInformation_pGD@NODE_ID@GDNode = GDGameSoftwareInfo.jget_TEMP_HACK_CLIENT_INFORMATION()
        self.gdUtil_pGD@NODE_ID@GDNode = GDUtil.getInstance_0()
        self.gameGlobals_pGD@NODE_ID@GDNode = GDGameGlobals.getInstance_0()
        self.gdExtensionGDNodes_pGD@NODE_ID@GDNode = GDExtensionGDNodes.getInstance_0()
        self.globalResources_pGD@NODE_ID@GDNode = GDGlobalsGDResources.getInstance_0()
        self.gdGlobalsObjectsFactory_pGD@NODE_ID@GDNode = GDGlobalsGDObjectsFactory.getInstance_0()
        self.globals_pGD@NODE_ID@GDNode = GD0SpecialAnimationGlobals.getInstance_0()
        self.gdObjectsFactory_pGD@NODE_ID@GDNode = GD0GDObjectsFactory.getInstance_0()
        self.imageResources_pGD@NODE_ID@GDNode = GD0SpecialAnimationImageResources.getInstance_0()
        self.resources_pGD@NODE_ID@GDNode = GD0SpecialAnimationGDResources.getInstance_0()
        self.scale_pGD@NODE_ID@GDNode = GD0LayoutUtil.getInstance_0().scale
        return self
    
    func jinit_GD@NODE_ID@GDNode_0():
        super.jinit_GDNode_1(@NODE_ID@)
        self.jfields_GD@NODE_ID@GDNode()
        if JThrowable.any_pending and JThrowable.pending != null: return self
        return self
    
    func process_0():
        var result = true
        while true:
            var gameLayerArray = self.gameGlobals_pGD@NODE_ID@GDNode.tempGameLayerArray
            var </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayerList = self.globals_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayerList
            var size2 = </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayerList.size_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            var </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer = null
            var </xsl:text><xsl:value-of select="$arg0"/><xsl:text> = null
            if true:
                var index2 = 0
                while (index2 &lt; size2):
                    </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer = </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayerList.get_1(index2)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    </xsl:text><xsl:value-of select="$arg0"/><xsl:text> = </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer.gdObject
                    </xsl:text><xsl:value-of select="$arg0"/><xsl:text>.setY_1_double((float(</xsl:text><xsl:value-of select="$arg0"/><xsl:text>.yP) + (180.0 * self.gdUtil_pGD@NODE_ID@GDNode.TimeDelta_0())))
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer.updatePosition_0()
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    index2 = J.jint(index2 + 1)
            if JThrowable.any_pending and JThrowable.pending != null: break
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            self.logUtil.put_4((J.jstrs(self.commonStrings.EXCEPTION_LABEL) + J.jstrs(self.ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode)), self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return result
    
    func processMotion_2(motionGestureEvent, lastMotionGestureInput):
        super.processMotionStats_1(motionGestureEvent)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return process_0()
    
    func processGD_1(gameLayerArray):
        while true:
            var </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer = gameLayerArray[16]
            var </xsl:text><xsl:value-of select="$arg0"/><xsl:text> = </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer.gdObject
            </xsl:text><xsl:value-of select="$arg0"/><xsl:text>.setY_1_double((float(</xsl:text><xsl:value-of select="$arg0"/><xsl:text>.yP) + (180.0 * self.gdUtil_pGD@NODE_ID@GDNode.TimeDelta_0())))
            if JThrowable.any_pending and JThrowable.pending != null: break
            </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer.updatePosition_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            self.logUtil.put_4((J.jstrs(self.commonStrings.EXCEPTION_LABEL) + J.jstrs(self.ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode)), self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    
    func processGDGameLayer_3(gameLayer, x, y):
        var gdObject = gameLayer.gdObject
        processGDObject_3(gdObject, x, y)
        if JThrowable.any_pending and JThrowable.pending != null: return
    
    func processGDObject_3(gdObject, x, y):
        gdObject.setY_1_int(y)
        if JThrowable.any_pending and JThrowable.pending != null: return
</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="actions89">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:variable name="arg0" select="translate(normalize-space(parameters[1]),'&quot;','')"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>class GD@NODE_ID@GDNode extends GDNode:
    const jinterfaces_GD@NODE_ID@GDNode = " "
    const jclassname_GD@NODE_ID@GDNode = "org.allbinary.game.canvas.node.action.GD@NODE_ID@GDNode"
    var jouter = null
    static func jnew(o):
        var r = GD@NODE_ID@GDNode.new()
        r.jouter = o
        return r
    var nullUtil_pGD@NODE_ID@GDNode = null
    var arrayUtil_pGD@NODE_ID@GDNode = null
    var stringUtil_pGD@NODE_ID@GDNode = null
    var tsUtil_pGD@NODE_ID@GDNode = null
    var basicColorUtil_pGD@NODE_ID@GDNode = null
    var virtualKeyboardEventHandler_pGD@NODE_ID@GDNode = null
    var smallBasicColorCacheFactory_pGD@NODE_ID@GDNode = null
    var gameTickTimeDelayHelper_pGD@NODE_ID@GDNode = null
    var gameGlobalsFactory_pGD@NODE_ID@GDNode = null
    var gdStrings_pGD@NODE_ID@GDNode = null
    var gdBehaviorUtil_pGD@NODE_ID@GDNode = null
    var abeClientInformation_pGD@NODE_ID@GDNode = null
    var gdUtil_pGD@NODE_ID@GDNode = null
    var gameGlobals_pGD@NODE_ID@GDNode = null
    var gdExtensionGDNodes_pGD@NODE_ID@GDNode = null
    var globalResources_pGD@NODE_ID@GDNode = null
    var gdGlobalsObjectsFactory_pGD@NODE_ID@GDNode = null
    var globals_pGD@NODE_ID@GDNode = null
    var gdObjectsFactory_pGD@NODE_ID@GDNode = null
    var imageResources_pGD@NODE_ID@GDNode = null
    var resources_pGD@NODE_ID@GDNode = null
    var scale_pGD@NODE_ID@GDNode = 0.0
    var ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode = "B: Action nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ type=Delete parameters=</xsl:text><xsl:value-of select="$arg0"/><xsl:text>,,"
    
    func jfields_GD@NODE_ID@GDNode():
        self.nullUtil_pGD@NODE_ID@GDNode = NullUtil.getInstance_0()
        self.arrayUtil_pGD@NODE_ID@GDNode = ArrayUtil.getInstance_0()
        self.stringUtil_pGD@NODE_ID@GDNode = StringUtil.getInstance_0()
        self.tsUtil_pGD@NODE_ID@GDNode = TsUtil.getInstance_0()
        self.basicColorUtil_pGD@NODE_ID@GDNode = BasicColorUtil.getInstance_0()
        self.virtualKeyboardEventHandler_pGD@NODE_ID@GDNode = VirtualKeyboardEventHandler.getInstance_0()
        self.smallBasicColorCacheFactory_pGD@NODE_ID@GDNode = SmallBasicColorCacheFactory.getInstance_0()
        self.gameTickTimeDelayHelper_pGD@NODE_ID@GDNode = GameTickTimeDelayHelperFactory.getInstance_0()
        self.gameGlobalsFactory_pGD@NODE_ID@GDNode = GameGlobalsFactory.getInstance_0()
        self.gdStrings_pGD@NODE_ID@GDNode = GDStrings.getInstance_0()
        self.gdBehaviorUtil_pGD@NODE_ID@GDNode = GDBehaviorUtil.getInstance_0()
        self.abeClientInformation_pGD@NODE_ID@GDNode = GDGameSoftwareInfo.jget_TEMP_HACK_CLIENT_INFORMATION()
        self.gdUtil_pGD@NODE_ID@GDNode = GDUtil.getInstance_0()
        self.gameGlobals_pGD@NODE_ID@GDNode = GDGameGlobals.getInstance_0()
        self.gdExtensionGDNodes_pGD@NODE_ID@GDNode = GDExtensionGDNodes.getInstance_0()
        self.globalResources_pGD@NODE_ID@GDNode = GDGlobalsGDResources.getInstance_0()
        self.gdGlobalsObjectsFactory_pGD@NODE_ID@GDNode = GDGlobalsGDObjectsFactory.getInstance_0()
        self.globals_pGD@NODE_ID@GDNode = GD0SpecialAnimationGlobals.getInstance_0()
        self.gdObjectsFactory_pGD@NODE_ID@GDNode = GD0GDObjectsFactory.getInstance_0()
        self.imageResources_pGD@NODE_ID@GDNode = GD0SpecialAnimationImageResources.getInstance_0()
        self.resources_pGD@NODE_ID@GDNode = GD0SpecialAnimationGDResources.getInstance_0()
        self.scale_pGD@NODE_ID@GDNode = GD0LayoutUtil.getInstance_0().scale
        return self
    
    func jinit_GD@NODE_ID@GDNode_0():
        super.jinit_GDNode_1(@NODE_ID@)
        self.jfields_GD@NODE_ID@GDNode()
        if JThrowable.any_pending and JThrowable.pending != null: return self
        return self
    
    func process_0():
        var gdGameLayerRemoveList = self.globals_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text>RemoveList
        var size = gdGameLayerRemoveList.size_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        var </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer = null
        if true:
            var index = 0
            while (index &lt; size):
                </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer = gdGameLayerRemoveList.get_1(index)
                if JThrowable.any_pending and JThrowable.pending != null: return false
                self.gameGlobals_pGD@NODE_ID@GDNode.tempGameLayerArray[16] = </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer
                processGD2_1(self.gameGlobals_pGD@NODE_ID@GDNode.tempGameLayerArray)
                if JThrowable.any_pending and JThrowable.pending != null: return false
                index = J.jint(index + 1)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        gdGameLayerRemoveList.clear_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    
    func processMotion_2(motionGestureEvent, lastMotionGestureInput):
        super.processMotionStats_1(motionGestureEvent)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return process_0()
    
    func processGD_1(gameLayerArray):
        super.processGDStats_1(gameLayerArray)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        while true:
            var </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer = gameLayerArray[16]
            var </xsl:text><xsl:value-of select="$arg0"/><xsl:text> = </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer.gdObject
            </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer.setDestroyed_1(true)
            if JThrowable.any_pending and JThrowable.pending != null: break
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            self.logUtil.put_4((J.jstrs(self.commonStrings.EXCEPTION_LABEL) + J.jstrs(self.ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode)), self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    
    func processGD2_1(gameLayerArray):
        while true:
            var </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer = gameLayerArray[16]
            var </xsl:text><xsl:value-of select="$arg0"/><xsl:text> = </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer.gdObject
            </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer.setDestroyed_1(true)
            if JThrowable.any_pending and JThrowable.pending != null: break
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            self.logUtil.put_4((J.jstrs(self.commonStrings.EXCEPTION_LABEL) + J.jstrs(self.ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode)), self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    
    func processGDGameLayer_3(gameLayer, x, y):
        var gdObject = gameLayer.gdObject
        processGDObject_3(gdObject, x, y)
        if JThrowable.any_pending and JThrowable.pending != null: return
    
    func processGDObject_3(gdObject, x, y):
        JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
        return
</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="actions90">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:variable name="arg0" select="translate(normalize-space(parameters[1]),'&quot;','')"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>class GD@NODE_ID@GDNode extends GDNode:
    const jinterfaces_GD@NODE_ID@GDNode = " "
    const jclassname_GD@NODE_ID@GDNode = "org.allbinary.game.canvas.node.action.GD@NODE_ID@GDNode"
    var jouter = null
    static func jnew(o):
        var r = GD@NODE_ID@GDNode.new()
        r.jouter = o
        return r
    var nullUtil_pGD@NODE_ID@GDNode = null
    var arrayUtil_pGD@NODE_ID@GDNode = null
    var stringUtil_pGD@NODE_ID@GDNode = null
    var tsUtil_pGD@NODE_ID@GDNode = null
    var basicColorUtil_pGD@NODE_ID@GDNode = null
    var virtualKeyboardEventHandler_pGD@NODE_ID@GDNode = null
    var smallBasicColorCacheFactory_pGD@NODE_ID@GDNode = null
    var gameTickTimeDelayHelper_pGD@NODE_ID@GDNode = null
    var gameGlobalsFactory_pGD@NODE_ID@GDNode = null
    var gdStrings_pGD@NODE_ID@GDNode = null
    var gdBehaviorUtil_pGD@NODE_ID@GDNode = null
    var abeClientInformation_pGD@NODE_ID@GDNode = null
    var gdUtil_pGD@NODE_ID@GDNode = null
    var gameGlobals_pGD@NODE_ID@GDNode = null
    var gdExtensionGDNodes_pGD@NODE_ID@GDNode = null
    var globalResources_pGD@NODE_ID@GDNode = null
    var gdGlobalsObjectsFactory_pGD@NODE_ID@GDNode = null
    var globals_pGD@NODE_ID@GDNode = null
    var gdObjectsFactory_pGD@NODE_ID@GDNode = null
    var imageResources_pGD@NODE_ID@GDNode = null
    var resources_pGD@NODE_ID@GDNode = null
    var scale_pGD@NODE_ID@GDNode = 0.0
    var ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode = "B: Action nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ type=Delete parameters=</xsl:text><xsl:value-of select="$arg0"/><xsl:text>,,"
    
    func jfields_GD@NODE_ID@GDNode():
        self.nullUtil_pGD@NODE_ID@GDNode = NullUtil.getInstance_0()
        self.arrayUtil_pGD@NODE_ID@GDNode = ArrayUtil.getInstance_0()
        self.stringUtil_pGD@NODE_ID@GDNode = StringUtil.getInstance_0()
        self.tsUtil_pGD@NODE_ID@GDNode = TsUtil.getInstance_0()
        self.basicColorUtil_pGD@NODE_ID@GDNode = BasicColorUtil.getInstance_0()
        self.virtualKeyboardEventHandler_pGD@NODE_ID@GDNode = VirtualKeyboardEventHandler.getInstance_0()
        self.smallBasicColorCacheFactory_pGD@NODE_ID@GDNode = SmallBasicColorCacheFactory.getInstance_0()
        self.gameTickTimeDelayHelper_pGD@NODE_ID@GDNode = GameTickTimeDelayHelperFactory.getInstance_0()
        self.gameGlobalsFactory_pGD@NODE_ID@GDNode = GameGlobalsFactory.getInstance_0()
        self.gdStrings_pGD@NODE_ID@GDNode = GDStrings.getInstance_0()
        self.gdBehaviorUtil_pGD@NODE_ID@GDNode = GDBehaviorUtil.getInstance_0()
        self.abeClientInformation_pGD@NODE_ID@GDNode = GDGameSoftwareInfo.jget_TEMP_HACK_CLIENT_INFORMATION()
        self.gdUtil_pGD@NODE_ID@GDNode = GDUtil.getInstance_0()
        self.gameGlobals_pGD@NODE_ID@GDNode = GDGameGlobals.getInstance_0()
        self.gdExtensionGDNodes_pGD@NODE_ID@GDNode = GDExtensionGDNodes.getInstance_0()
        self.globalResources_pGD@NODE_ID@GDNode = GDGlobalsGDResources.getInstance_0()
        self.gdGlobalsObjectsFactory_pGD@NODE_ID@GDNode = GDGlobalsGDObjectsFactory.getInstance_0()
        self.globals_pGD@NODE_ID@GDNode = GD0SpecialAnimationGlobals.getInstance_0()
        self.gdObjectsFactory_pGD@NODE_ID@GDNode = GD0GDObjectsFactory.getInstance_0()
        self.imageResources_pGD@NODE_ID@GDNode = GD0SpecialAnimationImageResources.getInstance_0()
        self.resources_pGD@NODE_ID@GDNode = GD0SpecialAnimationGDResources.getInstance_0()
        self.scale_pGD@NODE_ID@GDNode = GD0LayoutUtil.getInstance_0().scale
        return self
    
    func jinit_GD@NODE_ID@GDNode_0():
        super.jinit_GDNode_1(@NODE_ID@)
        self.jfields_GD@NODE_ID@GDNode()
        if JThrowable.any_pending and JThrowable.pending != null: return self
        return self
    
    func process_0():
        var gdGameLayerRemoveList = self.globals_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text>RemoveList
        var size = gdGameLayerRemoveList.size_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        var </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer = null
        if true:
            var index = 0
            while (index &lt; size):
                </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer = gdGameLayerRemoveList.get_1(index)
                if JThrowable.any_pending and JThrowable.pending != null: return false
                self.gameGlobals_pGD@NODE_ID@GDNode.tempGameLayerArray[16] = </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer
                processGD2_1(self.gameGlobals_pGD@NODE_ID@GDNode.tempGameLayerArray)
                if JThrowable.any_pending and JThrowable.pending != null: return false
                index = J.jint(index + 1)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        gdGameLayerRemoveList.clear_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    
    func processMotion_2(motionGestureEvent, lastMotionGestureInput):
        super.processMotionStats_1(motionGestureEvent)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return process_0()
    
    func processGD_1(gameLayerArray):
        super.processGDStats_1(gameLayerArray)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        while true:
            var </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer = gameLayerArray[16]
            var </xsl:text><xsl:value-of select="$arg0"/><xsl:text> = </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer.gdObject
            var BaseGDGameLayer = gameLayerArray[44]
            var Base = BaseGDGameLayer.gdObject
            </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer.setDestroyed_1(true)
            if JThrowable.any_pending and JThrowable.pending != null: break
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            self.logUtil.put_4((J.jstrs(self.commonStrings.EXCEPTION_LABEL) + J.jstrs(self.ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode)), self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    
    func processGD2_1(gameLayerArray):
        while true:
            var </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer = gameLayerArray[16]
            var </xsl:text><xsl:value-of select="$arg0"/><xsl:text> = </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer.gdObject
            var BaseGDGameLayer = gameLayerArray[44]
            var Base = BaseGDGameLayer.gdObject
            </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer.setDestroyed_1(true)
            if JThrowable.any_pending and JThrowable.pending != null: break
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            self.logUtil.put_4((J.jstrs(self.commonStrings.EXCEPTION_LABEL) + J.jstrs(self.ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode)), self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    
    func processGDGameLayer_3(gameLayer, x, y):
        var gdObject = gameLayer.gdObject
        processGDObject_3(gdObject, x, y)
        if JThrowable.any_pending and JThrowable.pending != null: return
    
    func processGDObject_3(gdObject, x, y):
        JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
        return
</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="actions91">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:variable name="arg0" select="translate(normalize-space(parameters[1]),'&quot;','')"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>class GD@NODE_ID@GDNode extends GDNode:
    const jinterfaces_GD@NODE_ID@GDNode = " "
    const jclassname_GD@NODE_ID@GDNode = "org.allbinary.game.canvas.node.action.GD@NODE_ID@GDNode"
    var jouter = null
    static func jnew(o):
        var r = GD@NODE_ID@GDNode.new()
        r.jouter = o
        return r
    var nullUtil_pGD@NODE_ID@GDNode = null
    var arrayUtil_pGD@NODE_ID@GDNode = null
    var stringUtil_pGD@NODE_ID@GDNode = null
    var tsUtil_pGD@NODE_ID@GDNode = null
    var basicColorUtil_pGD@NODE_ID@GDNode = null
    var virtualKeyboardEventHandler_pGD@NODE_ID@GDNode = null
    var smallBasicColorCacheFactory_pGD@NODE_ID@GDNode = null
    var gameTickTimeDelayHelper_pGD@NODE_ID@GDNode = null
    var gameGlobalsFactory_pGD@NODE_ID@GDNode = null
    var gdStrings_pGD@NODE_ID@GDNode = null
    var gdBehaviorUtil_pGD@NODE_ID@GDNode = null
    var abeClientInformation_pGD@NODE_ID@GDNode = null
    var gdUtil_pGD@NODE_ID@GDNode = null
    var gameGlobals_pGD@NODE_ID@GDNode = null
    var gdExtensionGDNodes_pGD@NODE_ID@GDNode = null
    var globalResources_pGD@NODE_ID@GDNode = null
    var gdGlobalsObjectsFactory_pGD@NODE_ID@GDNode = null
    var globals_pGD@NODE_ID@GDNode = null
    var gdObjectsFactory_pGD@NODE_ID@GDNode = null
    var imageResources_pGD@NODE_ID@GDNode = null
    var resources_pGD@NODE_ID@GDNode = null
    var scale_pGD@NODE_ID@GDNode = 0.0
    var ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode = "B: Action nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ type=ModVarScene parameters=</xsl:text><xsl:value-of select="$arg0"/><xsl:text>,-,1,"
    
    func jfields_GD@NODE_ID@GDNode():
        self.nullUtil_pGD@NODE_ID@GDNode = NullUtil.getInstance_0()
        self.arrayUtil_pGD@NODE_ID@GDNode = ArrayUtil.getInstance_0()
        self.stringUtil_pGD@NODE_ID@GDNode = StringUtil.getInstance_0()
        self.tsUtil_pGD@NODE_ID@GDNode = TsUtil.getInstance_0()
        self.basicColorUtil_pGD@NODE_ID@GDNode = BasicColorUtil.getInstance_0()
        self.virtualKeyboardEventHandler_pGD@NODE_ID@GDNode = VirtualKeyboardEventHandler.getInstance_0()
        self.smallBasicColorCacheFactory_pGD@NODE_ID@GDNode = SmallBasicColorCacheFactory.getInstance_0()
        self.gameTickTimeDelayHelper_pGD@NODE_ID@GDNode = GameTickTimeDelayHelperFactory.getInstance_0()
        self.gameGlobalsFactory_pGD@NODE_ID@GDNode = GameGlobalsFactory.getInstance_0()
        self.gdStrings_pGD@NODE_ID@GDNode = GDStrings.getInstance_0()
        self.gdBehaviorUtil_pGD@NODE_ID@GDNode = GDBehaviorUtil.getInstance_0()
        self.abeClientInformation_pGD@NODE_ID@GDNode = GDGameSoftwareInfo.jget_TEMP_HACK_CLIENT_INFORMATION()
        self.gdUtil_pGD@NODE_ID@GDNode = GDUtil.getInstance_0()
        self.gameGlobals_pGD@NODE_ID@GDNode = GDGameGlobals.getInstance_0()
        self.gdExtensionGDNodes_pGD@NODE_ID@GDNode = GDExtensionGDNodes.getInstance_0()
        self.globalResources_pGD@NODE_ID@GDNode = GDGlobalsGDResources.getInstance_0()
        self.gdGlobalsObjectsFactory_pGD@NODE_ID@GDNode = GDGlobalsGDObjectsFactory.getInstance_0()
        self.globals_pGD@NODE_ID@GDNode = GD0SpecialAnimationGlobals.getInstance_0()
        self.gdObjectsFactory_pGD@NODE_ID@GDNode = GD0GDObjectsFactory.getInstance_0()
        self.imageResources_pGD@NODE_ID@GDNode = GD0SpecialAnimationImageResources.getInstance_0()
        self.resources_pGD@NODE_ID@GDNode = GD0SpecialAnimationGDResources.getInstance_0()
        self.scale_pGD@NODE_ID@GDNode = GD0LayoutUtil.getInstance_0().scale
        return self
    
    func jinit_GD@NODE_ID@GDNode_0():
        super.jinit_GDNode_1(@NODE_ID@)
        self.jfields_GD@NODE_ID@GDNode()
        if JThrowable.any_pending and JThrowable.pending != null: return self
        return self
    
    func process_0():
        super.processStats_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        while true:
            self.globals_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text> = (((int(self.globals_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text> - 1) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000)
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            self.logUtil.put_4((J.jstrs(self.commonStrings.EXCEPTION_LABEL) + J.jstrs(self.ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode)), self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    
    func processMotion_2(motionGestureEvent, lastMotionGestureInput):
        super.processMotionStats_1(motionGestureEvent)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return process_0()
    
    func processGD_1(gameLayerArray):
        super.processGDStats_1(gameLayerArray)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        while true:
            var BombGDGameLayer = gameLayerArray[16]
            var Bomb = BombGDGameLayer.gdObject
            var BaseGDGameLayer = gameLayerArray[44]
            var Base = BaseGDGameLayer.gdObject
            self.globals_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text> = (((int(self.globals_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text> - 1) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000)
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            self.logUtil.put_4((J.jstrs(self.commonStrings.EXCEPTION_LABEL) + J.jstrs(self.ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode)), self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    
    func processGDGameLayer_3(gameLayer, x, y):
        var gdObject = gameLayer.gdObject
        processGDObject_3(gdObject, x, y)
        if JThrowable.any_pending and JThrowable.pending != null: return
    
    func processGDObject_3(gdObject, x, y):
        JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
        return
</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="actions92">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:variable name="arg0" select="translate(normalize-space(parameters[2]),'&quot;','')"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>class GD@NODE_ID@GDNode extends GDNode:
    const jinterfaces_GD@NODE_ID@GDNode = " "
    const jclassname_GD@NODE_ID@GDNode = "org.allbinary.game.canvas.node.action.GD@NODE_ID@GDNode"
    var jouter = null
    static func jnew(o):
        var r = GD@NODE_ID@GDNode.new()
        r.jouter = o
        return r
    var nullUtil_pGD@NODE_ID@GDNode = null
    var arrayUtil_pGD@NODE_ID@GDNode = null
    var stringUtil_pGD@NODE_ID@GDNode = null
    var tsUtil_pGD@NODE_ID@GDNode = null
    var basicColorUtil_pGD@NODE_ID@GDNode = null
    var virtualKeyboardEventHandler_pGD@NODE_ID@GDNode = null
    var smallBasicColorCacheFactory_pGD@NODE_ID@GDNode = null
    var gameTickTimeDelayHelper_pGD@NODE_ID@GDNode = null
    var gameGlobalsFactory_pGD@NODE_ID@GDNode = null
    var gdStrings_pGD@NODE_ID@GDNode = null
    var gdBehaviorUtil_pGD@NODE_ID@GDNode = null
    var abeClientInformation_pGD@NODE_ID@GDNode = null
    var gdUtil_pGD@NODE_ID@GDNode = null
    var gameGlobals_pGD@NODE_ID@GDNode = null
    var gdExtensionGDNodes_pGD@NODE_ID@GDNode = null
    var globalResources_pGD@NODE_ID@GDNode = null
    var gdGlobalsObjectsFactory_pGD@NODE_ID@GDNode = null
    var globals_pGD@NODE_ID@GDNode = null
    var gdObjectsFactory_pGD@NODE_ID@GDNode = null
    var imageResources_pGD@NODE_ID@GDNode = null
    var resources_pGD@NODE_ID@GDNode = null
    var scale_pGD@NODE_ID@GDNode = 0.0
    var ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode = "B: Action nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ type=Create parameters=,</xsl:text><xsl:value-of select="$arg0"/><xsl:text>,0,30,,"
    var createdGameLayer_pGD@NODE_ID@GDNode = null
    
    func jfields_GD@NODE_ID@GDNode():
        self.nullUtil_pGD@NODE_ID@GDNode = NullUtil.getInstance_0()
        self.arrayUtil_pGD@NODE_ID@GDNode = ArrayUtil.getInstance_0()
        self.stringUtil_pGD@NODE_ID@GDNode = StringUtil.getInstance_0()
        self.tsUtil_pGD@NODE_ID@GDNode = TsUtil.getInstance_0()
        self.basicColorUtil_pGD@NODE_ID@GDNode = BasicColorUtil.getInstance_0()
        self.virtualKeyboardEventHandler_pGD@NODE_ID@GDNode = VirtualKeyboardEventHandler.getInstance_0()
        self.smallBasicColorCacheFactory_pGD@NODE_ID@GDNode = SmallBasicColorCacheFactory.getInstance_0()
        self.gameTickTimeDelayHelper_pGD@NODE_ID@GDNode = GameTickTimeDelayHelperFactory.getInstance_0()
        self.gameGlobalsFactory_pGD@NODE_ID@GDNode = GameGlobalsFactory.getInstance_0()
        self.gdStrings_pGD@NODE_ID@GDNode = GDStrings.getInstance_0()
        self.gdBehaviorUtil_pGD@NODE_ID@GDNode = GDBehaviorUtil.getInstance_0()
        self.abeClientInformation_pGD@NODE_ID@GDNode = GDGameSoftwareInfo.jget_TEMP_HACK_CLIENT_INFORMATION()
        self.gdUtil_pGD@NODE_ID@GDNode = GDUtil.getInstance_0()
        self.gameGlobals_pGD@NODE_ID@GDNode = GDGameGlobals.getInstance_0()
        self.gdExtensionGDNodes_pGD@NODE_ID@GDNode = GDExtensionGDNodes.getInstance_0()
        self.globalResources_pGD@NODE_ID@GDNode = GDGlobalsGDResources.getInstance_0()
        self.gdGlobalsObjectsFactory_pGD@NODE_ID@GDNode = GDGlobalsGDObjectsFactory.getInstance_0()
        self.globals_pGD@NODE_ID@GDNode = GD0SpecialAnimationGlobals.getInstance_0()
        self.gdObjectsFactory_pGD@NODE_ID@GDNode = GD0GDObjectsFactory.getInstance_0()
        self.imageResources_pGD@NODE_ID@GDNode = GD0SpecialAnimationImageResources.getInstance_0()
        self.resources_pGD@NODE_ID@GDNode = GD0SpecialAnimationGDResources.getInstance_0()
        self.scale_pGD@NODE_ID@GDNode = GD0LayoutUtil.getInstance_0().scale
        self.createdGameLayer_pGD@NODE_ID@GDNode = CollidableDestroyableDamageableLayer.getNullInstance_0()
        return self
    
    func jinit_GD@NODE_ID@GDNode_0():
        super.jinit_GDNode_1(@NODE_ID@)
        self.jfields_GD@NODE_ID@GDNode()
        if JThrowable.any_pending and JThrowable.pending != null: return self
        return self
    
    func process_0():
        super.processStats_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        var gameLayerArray = self.gameGlobals_pGD@NODE_ID@GDNode.tempGameLayerArray
        var </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayerList = self.globals_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayerList
        var </xsl:text><xsl:value-of select="$arg0"/><xsl:text> = self.gdObjectsFactory_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDObjectFactory.get_3(((self.imageResources_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text>Height_1(0))), ((self.imageResources_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text>Height_1(0))), self.globals_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text>_OBJECT_NAME)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        </xsl:text><xsl:value-of select="$arg0"/><xsl:text>.set_4(self.stringUtil_pGD@NODE_ID@GDNode.EMPTY_STRING, 0, 30, 6)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        processCreateWithGDObject_1(</xsl:text><xsl:value-of select="$arg0"/><xsl:text>)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        processEnd_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    
    func processCreate_0():
        super.processStats_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        var gameLayerArray = self.gameGlobals_pGD@NODE_ID@GDNode.tempGameLayerArray
        var </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayerList = self.globals_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayerList
        var </xsl:text><xsl:value-of select="$arg0"/><xsl:text> = self.gdObjectsFactory_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDObjectFactory.get_3(((self.imageResources_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text>Height_1(0))), ((self.imageResources_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text>Height_1(0))), self.globals_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text>_OBJECT_NAME)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        </xsl:text><xsl:value-of select="$arg0"/><xsl:text>.set_4(self.stringUtil_pGD@NODE_ID@GDNode.EMPTY_STRING, 0, 30, 6)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        processCreateWithGDObject_1(</xsl:text><xsl:value-of select="$arg0"/><xsl:text>)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    
    func processCreateWithGDObject_1(gdObject):
        super.processCreateStats_1(gdObject)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        var stringBuilder = StringMaker.new().jinit_StringMaker_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        var </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer = null
        if (self.globals_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text>CacheGDGameLayerList.size_0() &lt; 1):
            if (self.gameGlobals_pGD@NODE_ID@GDNode.creationIndex[15] == Integer.MAX_VALUE):
                self.gameGlobals_pGD@NODE_ID@GDNode.creationIndex[15] = 0
            </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer = self.resources_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayerFactory.create_6(0, J.d_toString_0(stringBuilder.append_1(self.globals_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text>_OBJECT_NAME).append_1(CommonSeps.getInstance_0().UNDERSCORE).appendint_1(self.gameGlobals_pGD@NODE_ID@GDNode.creationIndex[15])), gdObject, self.scale_pGD@NODE_ID@GDNode, self.scale_pGD@NODE_ID@GDNode, GDConditionWithGroupActions.jget_NULL_GD_CONDITION_WITH_GROUP_ACTIONS())
            if JThrowable.any_pending and JThrowable.pending != null: return false
            self.gameGlobals_pGD@NODE_ID@GDNode.creationIndex[15] = (self.gameGlobals_pGD@NODE_ID@GDNode.creationIndex[15] + 1)
        else:
            </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer = self.globals_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text>CacheGDGameLayerList.removeAt_1(0)
            if JThrowable.any_pending and JThrowable.pending != null: return false
            </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer.setGDObject_1(gdObject)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        var abToGBUtil = ABToGBUtil.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        var allBinaryGameLayerManager = abToGBUtil.allBinaryGameLayerManager
        self.gameGlobals_pGD@NODE_ID@GDNode.tempGameLayerArray[15] = </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer
        </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer.setAllBinaryGameLayerManager_1(allBinaryGameLayerManager)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        self.globals_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayerList.add_1(</xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        self.createdGameLayer_pGD@NODE_ID@GDNode = </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer
        return false
    
    func processMotion_2(motionGestureEvent, lastMotionGestureInput):
        super.processMotionStats_1(motionGestureEvent)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return process_0()
    
    func processCreateGD_1(gameLayerArray):
        var </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayerList = self.globals_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayerList
        var </xsl:text><xsl:value-of select="$arg0"/><xsl:text> = self.gdObjectsFactory_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDObjectFactory.get_3(((self.imageResources_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text>Height_1(0))), ((self.imageResources_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text>Height_1(0))), self.globals_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text>_OBJECT_NAME)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        </xsl:text><xsl:value-of select="$arg0"/><xsl:text>.set_4(self.stringUtil_pGD@NODE_ID@GDNode.EMPTY_STRING, 0, 30, 6)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        processCreateWithGDObject_1(</xsl:text><xsl:value-of select="$arg0"/><xsl:text>)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return false
    
    func processGD_1(gameLayerArray):
        super.processGDStats_1(gameLayerArray)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        while true:
            var </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayerList = self.globals_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayerList
            var </xsl:text><xsl:value-of select="$arg0"/><xsl:text> = self.gdObjectsFactory_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDObjectFactory.get_3(((self.imageResources_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text>Height_1(0))), ((self.imageResources_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text>Height_1(0))), self.globals_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text>_OBJECT_NAME)
            if JThrowable.any_pending and JThrowable.pending != null: break
            </xsl:text><xsl:value-of select="$arg0"/><xsl:text>.set_4(self.stringUtil_pGD@NODE_ID@GDNode.EMPTY_STRING, 0, 30, 6)
            if JThrowable.any_pending and JThrowable.pending != null: break
            processCreateWithGDObject_1(</xsl:text><xsl:value-of select="$arg0"/><xsl:text>)
            if JThrowable.any_pending and JThrowable.pending != null: break
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            self.logUtil.put_4((J.jstrs(self.commonStrings.EXCEPTION_LABEL) + J.jstrs(self.ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode)), self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    
    func processGDGameLayer_3(gameLayer, x, y):
        var gdObject = gameLayer.gdObject
        processGDObject_3(gdObject, x, y)
        if JThrowable.any_pending and JThrowable.pending != null: return
    
    func processGDObject_3(gdObject, x, y):
        JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
        return
    
    func processEnd_0():
        super.processEndStats_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        if not J.jsame(self.createdGameLayer_pGD@NODE_ID@GDNode, CollidableDestroyableDamageableLayer.getNullInstance_0()):
            var </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer = self.createdGameLayer_pGD@NODE_ID@GDNode
            </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer.updateGDObject_1(self.gdUtil_pGD@NODE_ID@GDNode.globalsGameTickTimeDelayHelper.timeDelta)
            if JThrowable.any_pending and JThrowable.pending != null: return
            var abToGBUtil = ABToGBUtil.getInstance_0()
            if JThrowable.any_pending and JThrowable.pending != null: return
            var allBinaryGameLayerManager = abToGBUtil.allBinaryGameLayerManager
            allBinaryGameLayerManager.insert_1(</xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer)
            if JThrowable.any_pending and JThrowable.pending != null: return
        else:
            pass
        if JThrowable.any_pending and JThrowable.pending != null: return
</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="actions93">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:variable name="arg0" select="translate(normalize-space(parameters[2]),'&quot;','')"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>class GD@NODE_ID@GDNode extends GDNode:
    const jinterfaces_GD@NODE_ID@GDNode = " "
    const jclassname_GD@NODE_ID@GDNode = "org.allbinary.game.canvas.node.action.GD@NODE_ID@GDNode"
    var jouter = null
    static func jnew(o):
        var r = GD@NODE_ID@GDNode.new()
        r.jouter = o
        return r
    var nullUtil_pGD@NODE_ID@GDNode = null
    var arrayUtil_pGD@NODE_ID@GDNode = null
    var stringUtil_pGD@NODE_ID@GDNode = null
    var tsUtil_pGD@NODE_ID@GDNode = null
    var basicColorUtil_pGD@NODE_ID@GDNode = null
    var virtualKeyboardEventHandler_pGD@NODE_ID@GDNode = null
    var smallBasicColorCacheFactory_pGD@NODE_ID@GDNode = null
    var gameTickTimeDelayHelper_pGD@NODE_ID@GDNode = null
    var gameGlobalsFactory_pGD@NODE_ID@GDNode = null
    var gdStrings_pGD@NODE_ID@GDNode = null
    var gdBehaviorUtil_pGD@NODE_ID@GDNode = null
    var abeClientInformation_pGD@NODE_ID@GDNode = null
    var gdUtil_pGD@NODE_ID@GDNode = null
    var gameGlobals_pGD@NODE_ID@GDNode = null
    var gdExtensionGDNodes_pGD@NODE_ID@GDNode = null
    var globalResources_pGD@NODE_ID@GDNode = null
    var gdGlobalsObjectsFactory_pGD@NODE_ID@GDNode = null
    var globals_pGD@NODE_ID@GDNode = null
    var gdObjectsFactory_pGD@NODE_ID@GDNode = null
    var imageResources_pGD@NODE_ID@GDNode = null
    var resources_pGD@NODE_ID@GDNode = null
    var scale_pGD@NODE_ID@GDNode = 0.0
    var ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode = "B: Action nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ type=ResetTimer parameters=,</xsl:text><xsl:value-of select="$arg0"/><xsl:text>,"
    
    func jfields_GD@NODE_ID@GDNode():
        self.nullUtil_pGD@NODE_ID@GDNode = NullUtil.getInstance_0()
        self.arrayUtil_pGD@NODE_ID@GDNode = ArrayUtil.getInstance_0()
        self.stringUtil_pGD@NODE_ID@GDNode = StringUtil.getInstance_0()
        self.tsUtil_pGD@NODE_ID@GDNode = TsUtil.getInstance_0()
        self.basicColorUtil_pGD@NODE_ID@GDNode = BasicColorUtil.getInstance_0()
        self.virtualKeyboardEventHandler_pGD@NODE_ID@GDNode = VirtualKeyboardEventHandler.getInstance_0()
        self.smallBasicColorCacheFactory_pGD@NODE_ID@GDNode = SmallBasicColorCacheFactory.getInstance_0()
        self.gameTickTimeDelayHelper_pGD@NODE_ID@GDNode = GameTickTimeDelayHelperFactory.getInstance_0()
        self.gameGlobalsFactory_pGD@NODE_ID@GDNode = GameGlobalsFactory.getInstance_0()
        self.gdStrings_pGD@NODE_ID@GDNode = GDStrings.getInstance_0()
        self.gdBehaviorUtil_pGD@NODE_ID@GDNode = GDBehaviorUtil.getInstance_0()
        self.abeClientInformation_pGD@NODE_ID@GDNode = GDGameSoftwareInfo.jget_TEMP_HACK_CLIENT_INFORMATION()
        self.gdUtil_pGD@NODE_ID@GDNode = GDUtil.getInstance_0()
        self.gameGlobals_pGD@NODE_ID@GDNode = GDGameGlobals.getInstance_0()
        self.gdExtensionGDNodes_pGD@NODE_ID@GDNode = GDExtensionGDNodes.getInstance_0()
        self.globalResources_pGD@NODE_ID@GDNode = GDGlobalsGDResources.getInstance_0()
        self.gdGlobalsObjectsFactory_pGD@NODE_ID@GDNode = GDGlobalsGDObjectsFactory.getInstance_0()
        self.globals_pGD@NODE_ID@GDNode = GD0SpecialAnimationGlobals.getInstance_0()
        self.gdObjectsFactory_pGD@NODE_ID@GDNode = GD0GDObjectsFactory.getInstance_0()
        self.imageResources_pGD@NODE_ID@GDNode = GD0SpecialAnimationImageResources.getInstance_0()
        self.resources_pGD@NODE_ID@GDNode = GD0SpecialAnimationGDResources.getInstance_0()
        self.scale_pGD@NODE_ID@GDNode = GD0LayoutUtil.getInstance_0().scale
        return self
    
    func jinit_GD@NODE_ID@GDNode_0():
        super.jinit_GDNode_1(@NODE_ID@)
        self.jfields_GD@NODE_ID@GDNode()
        if JThrowable.any_pending and JThrowable.pending != null: return self
        return self
    
    func process_0():
        super.processStats_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        self.globals_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text>TimeDelayHelper.setStartTime_1(self.gdUtil_pGD@NODE_ID@GDNode.globalsGameTickTimeDelayHelper.lastStartTime)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    
    func processIndex_1(index):
        return process_0()
    
    func processMotion_2(motionGestureEvent, lastMotionGestureInput):
        super.processMotionStats_1(motionGestureEvent)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return process_0()
    
    func processGD_1(gameLayerArray):
        super.processGDStats_1(gameLayerArray)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        while true:
            var jreturnN328525 = process_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            return jreturnN328525
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            self.logUtil.put_4((J.jstrs(self.commonStrings.EXCEPTION_LABEL) + J.jstrs(self.ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode)), self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    
    func processGDGameLayer_3(gameLayer, x, y):
        var gdObject = gameLayer.gdObject
        processGDObject_3(gdObject, x, y)
        if JThrowable.any_pending and JThrowable.pending != null: return
    
    func processGDObject_3(gdObject, x, y):
        JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
        return
</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="actions94">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>class GD@NODE_ID@GDNode extends GDNode:
    const jinterfaces_GD@NODE_ID@GDNode = " "
    const jclassname_GD@NODE_ID@GDNode = "org.allbinary.game.canvas.node.action.GD@NODE_ID@GDNode"
    var jouter = null
    static func jnew(o):
        var r = GD@NODE_ID@GDNode.new()
        r.jouter = o
        return r
    var nullUtil_pGD@NODE_ID@GDNode = null
    var arrayUtil_pGD@NODE_ID@GDNode = null
    var stringUtil_pGD@NODE_ID@GDNode = null
    var tsUtil_pGD@NODE_ID@GDNode = null
    var basicColorUtil_pGD@NODE_ID@GDNode = null
    var virtualKeyboardEventHandler_pGD@NODE_ID@GDNode = null
    var smallBasicColorCacheFactory_pGD@NODE_ID@GDNode = null
    var gameTickTimeDelayHelper_pGD@NODE_ID@GDNode = null
    var gameGlobalsFactory_pGD@NODE_ID@GDNode = null
    var gdStrings_pGD@NODE_ID@GDNode = null
    var gdBehaviorUtil_pGD@NODE_ID@GDNode = null
    var abeClientInformation_pGD@NODE_ID@GDNode = null
    var gdUtil_pGD@NODE_ID@GDNode = null
    var gameGlobals_pGD@NODE_ID@GDNode = null
    var gdExtensionGDNodes_pGD@NODE_ID@GDNode = null
    var globalResources_pGD@NODE_ID@GDNode = null
    var gdGlobalsObjectsFactory_pGD@NODE_ID@GDNode = null
    var globals_pGD@NODE_ID@GDNode = null
    var gdObjectsFactory_pGD@NODE_ID@GDNode = null
    var imageResources_pGD@NODE_ID@GDNode = null
    var resources_pGD@NODE_ID@GDNode = null
    var scale_pGD@NODE_ID@GDNode = 0.0
    var ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode = "B: Action nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ type=PlaySoundOnChannel parameters=,twotone2.ogg,5,5,100,,"
    
    func jfields_GD@NODE_ID@GDNode():
        self.nullUtil_pGD@NODE_ID@GDNode = NullUtil.getInstance_0()
        self.arrayUtil_pGD@NODE_ID@GDNode = ArrayUtil.getInstance_0()
        self.stringUtil_pGD@NODE_ID@GDNode = StringUtil.getInstance_0()
        self.tsUtil_pGD@NODE_ID@GDNode = TsUtil.getInstance_0()
        self.basicColorUtil_pGD@NODE_ID@GDNode = BasicColorUtil.getInstance_0()
        self.virtualKeyboardEventHandler_pGD@NODE_ID@GDNode = VirtualKeyboardEventHandler.getInstance_0()
        self.smallBasicColorCacheFactory_pGD@NODE_ID@GDNode = SmallBasicColorCacheFactory.getInstance_0()
        self.gameTickTimeDelayHelper_pGD@NODE_ID@GDNode = GameTickTimeDelayHelperFactory.getInstance_0()
        self.gameGlobalsFactory_pGD@NODE_ID@GDNode = GameGlobalsFactory.getInstance_0()
        self.gdStrings_pGD@NODE_ID@GDNode = GDStrings.getInstance_0()
        self.gdBehaviorUtil_pGD@NODE_ID@GDNode = GDBehaviorUtil.getInstance_0()
        self.abeClientInformation_pGD@NODE_ID@GDNode = GDGameSoftwareInfo.jget_TEMP_HACK_CLIENT_INFORMATION()
        self.gdUtil_pGD@NODE_ID@GDNode = GDUtil.getInstance_0()
        self.gameGlobals_pGD@NODE_ID@GDNode = GDGameGlobals.getInstance_0()
        self.gdExtensionGDNodes_pGD@NODE_ID@GDNode = GDExtensionGDNodes.getInstance_0()
        self.globalResources_pGD@NODE_ID@GDNode = GDGlobalsGDResources.getInstance_0()
        self.gdGlobalsObjectsFactory_pGD@NODE_ID@GDNode = GDGlobalsGDObjectsFactory.getInstance_0()
        self.globals_pGD@NODE_ID@GDNode = GD0SpecialAnimationGlobals.getInstance_0()
        self.gdObjectsFactory_pGD@NODE_ID@GDNode = GD0GDObjectsFactory.getInstance_0()
        self.imageResources_pGD@NODE_ID@GDNode = GD0SpecialAnimationImageResources.getInstance_0()
        self.resources_pGD@NODE_ID@GDNode = GD0SpecialAnimationGDResources.getInstance_0()
        self.scale_pGD@NODE_ID@GDNode = GD0LayoutUtil.getInstance_0().scale
        return self
    
    func jinit_GD@NODE_ID@GDNode_0():
        super.jinit_GDNode_1(@NODE_ID@)
        self.jfields_GD@NODE_ID@GDNode()
        if JThrowable.any_pending and JThrowable.pending != null: return self
        return self
    
    func process_0():
        super.processStats_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        while true:
            var sound = GDTwotone2Sound.getInstance_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            var player = sound.getPlayerP_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            var leftVolume = 100
            var rightVolume = 100
            var volume = 100
            leftVolume = volume
            rightVolume = volume
            player.setVolume_2(leftVolume, rightVolume)
            if JThrowable.any_pending and JThrowable.pending != null: break
            if (not self.gameGlobals_pGD@NODE_ID@GDNode.channelSoundArray[5].contains_1(sound)):
                self.gameGlobals_pGD@NODE_ID@GDNode.channelSoundArray[5].add_1(sound)
                if JThrowable.any_pending and JThrowable.pending != null: break
            if JThrowable.any_pending and JThrowable.pending != null: break
            player.start_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            self.logUtil.put_4(self.ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode, self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    
    func processIndex_1(index):
        return process_0()
    
    func processMotion_2(motionGestureEvent, lastMotionGestureInput):
        super.processMotionStats_1(motionGestureEvent)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return process_0()
    
    func processGD_1(gameLayerArray):
        super.processGDStats_1(gameLayerArray)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        while true:
            var jreturnN331224 = process_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            return jreturnN331224
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            self.logUtil.put_4((J.jstrs(self.commonStrings.EXCEPTION_LABEL) + J.jstrs(self.ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode)), self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    
    func processGDGameLayer_3(gameLayer, x, y):
        var gdObject = gameLayer.gdObject
        processGDObject_3(gdObject, x, y)
        if JThrowable.any_pending and JThrowable.pending != null: return
    
    func processGDObject_3(gdObject, x, y):
        JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
        return
</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="actions95">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:variable name="arg0" select="translate(normalize-space(parameters[1]),'&quot;','')"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>class GD@NODE_ID@GDNode extends GDNode:
    const jinterfaces_GD@NODE_ID@GDNode = " "
    const jclassname_GD@NODE_ID@GDNode = "org.allbinary.game.canvas.node.action.GD@NODE_ID@GDNode"
    var jouter = null
    static func jnew(o):
        var r = GD@NODE_ID@GDNode.new()
        r.jouter = o
        return r
    var nullUtil_pGD@NODE_ID@GDNode = null
    var arrayUtil_pGD@NODE_ID@GDNode = null
    var stringUtil_pGD@NODE_ID@GDNode = null
    var tsUtil_pGD@NODE_ID@GDNode = null
    var basicColorUtil_pGD@NODE_ID@GDNode = null
    var virtualKeyboardEventHandler_pGD@NODE_ID@GDNode = null
    var smallBasicColorCacheFactory_pGD@NODE_ID@GDNode = null
    var gameTickTimeDelayHelper_pGD@NODE_ID@GDNode = null
    var gameGlobalsFactory_pGD@NODE_ID@GDNode = null
    var gdStrings_pGD@NODE_ID@GDNode = null
    var gdBehaviorUtil_pGD@NODE_ID@GDNode = null
    var abeClientInformation_pGD@NODE_ID@GDNode = null
    var gdUtil_pGD@NODE_ID@GDNode = null
    var gameGlobals_pGD@NODE_ID@GDNode = null
    var gdExtensionGDNodes_pGD@NODE_ID@GDNode = null
    var globalResources_pGD@NODE_ID@GDNode = null
    var gdGlobalsObjectsFactory_pGD@NODE_ID@GDNode = null
    var globals_pGD@NODE_ID@GDNode = null
    var gdObjectsFactory_pGD@NODE_ID@GDNode = null
    var imageResources_pGD@NODE_ID@GDNode = null
    var resources_pGD@NODE_ID@GDNode = null
    var scale_pGD@NODE_ID@GDNode = 0.0
    var ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode = "B: Action nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ type=Delete parameters=</xsl:text><xsl:value-of select="$arg0"/><xsl:text>,,"
    
    func jfields_GD@NODE_ID@GDNode():
        self.nullUtil_pGD@NODE_ID@GDNode = NullUtil.getInstance_0()
        self.arrayUtil_pGD@NODE_ID@GDNode = ArrayUtil.getInstance_0()
        self.stringUtil_pGD@NODE_ID@GDNode = StringUtil.getInstance_0()
        self.tsUtil_pGD@NODE_ID@GDNode = TsUtil.getInstance_0()
        self.basicColorUtil_pGD@NODE_ID@GDNode = BasicColorUtil.getInstance_0()
        self.virtualKeyboardEventHandler_pGD@NODE_ID@GDNode = VirtualKeyboardEventHandler.getInstance_0()
        self.smallBasicColorCacheFactory_pGD@NODE_ID@GDNode = SmallBasicColorCacheFactory.getInstance_0()
        self.gameTickTimeDelayHelper_pGD@NODE_ID@GDNode = GameTickTimeDelayHelperFactory.getInstance_0()
        self.gameGlobalsFactory_pGD@NODE_ID@GDNode = GameGlobalsFactory.getInstance_0()
        self.gdStrings_pGD@NODE_ID@GDNode = GDStrings.getInstance_0()
        self.gdBehaviorUtil_pGD@NODE_ID@GDNode = GDBehaviorUtil.getInstance_0()
        self.abeClientInformation_pGD@NODE_ID@GDNode = GDGameSoftwareInfo.jget_TEMP_HACK_CLIENT_INFORMATION()
        self.gdUtil_pGD@NODE_ID@GDNode = GDUtil.getInstance_0()
        self.gameGlobals_pGD@NODE_ID@GDNode = GDGameGlobals.getInstance_0()
        self.gdExtensionGDNodes_pGD@NODE_ID@GDNode = GDExtensionGDNodes.getInstance_0()
        self.globalResources_pGD@NODE_ID@GDNode = GDGlobalsGDResources.getInstance_0()
        self.gdGlobalsObjectsFactory_pGD@NODE_ID@GDNode = GDGlobalsGDObjectsFactory.getInstance_0()
        self.globals_pGD@NODE_ID@GDNode = GD0SpecialAnimationGlobals.getInstance_0()
        self.gdObjectsFactory_pGD@NODE_ID@GDNode = GD0GDObjectsFactory.getInstance_0()
        self.imageResources_pGD@NODE_ID@GDNode = GD0SpecialAnimationImageResources.getInstance_0()
        self.resources_pGD@NODE_ID@GDNode = GD0SpecialAnimationGDResources.getInstance_0()
        self.scale_pGD@NODE_ID@GDNode = GD0LayoutUtil.getInstance_0().scale
        return self
    
    func jinit_GD@NODE_ID@GDNode_0():
        super.jinit_GDNode_1(@NODE_ID@)
        self.jfields_GD@NODE_ID@GDNode()
        if JThrowable.any_pending and JThrowable.pending != null: return self
        return self
    
    func process_0():
        var gdGameLayerRemoveList = self.globals_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text>RemoveList
        var size = gdGameLayerRemoveList.size_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        var </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer = null
        if true:
            var index = 0
            while (index &lt; size):
                </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer = gdGameLayerRemoveList.get_1(index)
                if JThrowable.any_pending and JThrowable.pending != null: return false
                self.gameGlobals_pGD@NODE_ID@GDNode.tempGameLayerArray[15] = </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer
                processGD2_1(self.gameGlobals_pGD@NODE_ID@GDNode.tempGameLayerArray)
                if JThrowable.any_pending and JThrowable.pending != null: return false
                index = J.jint(index + 1)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        gdGameLayerRemoveList.clear_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    
    func processMotion_2(motionGestureEvent, lastMotionGestureInput):
        super.processMotionStats_1(motionGestureEvent)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return process_0()
    
    func processGD_1(gameLayerArray):
        super.processGDStats_1(gameLayerArray)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        while true:
            var </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer = gameLayerArray[15]
            var </xsl:text><xsl:value-of select="$arg0"/><xsl:text> = </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer.gdObject
            var BulletGDGameLayer = gameLayerArray[34]
            var Bullet = BulletGDGameLayer.gdObject
            </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer.setDestroyed_1(true)
            if JThrowable.any_pending and JThrowable.pending != null: break
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            self.logUtil.put_4((J.jstrs(self.commonStrings.EXCEPTION_LABEL) + J.jstrs(self.ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode)), self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    
    func processGD2_1(gameLayerArray):
        while true:
            var </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer = gameLayerArray[15]
            var </xsl:text><xsl:value-of select="$arg0"/><xsl:text> = </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer.gdObject
            var BulletGDGameLayer = gameLayerArray[34]
            var Bullet = BulletGDGameLayer.gdObject
            </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer.setDestroyed_1(true)
            if JThrowable.any_pending and JThrowable.pending != null: break
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            self.logUtil.put_4((J.jstrs(self.commonStrings.EXCEPTION_LABEL) + J.jstrs(self.ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode)), self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    
    func processGDGameLayer_3(gameLayer, x, y):
        var gdObject = gameLayer.gdObject
        processGDObject_3(gdObject, x, y)
        if JThrowable.any_pending and JThrowable.pending != null: return
    
    func processGDObject_3(gdObject, x, y):
        JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
        return
</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="actions96">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:variable name="arg0" select="translate(normalize-space(parameters[1]),'&quot;','')"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>class GD@NODE_ID@GDNode extends GDNode:
    const jinterfaces_GD@NODE_ID@GDNode = " "
    const jclassname_GD@NODE_ID@GDNode = "org.allbinary.game.canvas.node.action.GD@NODE_ID@GDNode"
    var jouter = null
    static func jnew(o):
        var r = GD@NODE_ID@GDNode.new()
        r.jouter = o
        return r
    var nullUtil_pGD@NODE_ID@GDNode = null
    var arrayUtil_pGD@NODE_ID@GDNode = null
    var stringUtil_pGD@NODE_ID@GDNode = null
    var tsUtil_pGD@NODE_ID@GDNode = null
    var basicColorUtil_pGD@NODE_ID@GDNode = null
    var virtualKeyboardEventHandler_pGD@NODE_ID@GDNode = null
    var smallBasicColorCacheFactory_pGD@NODE_ID@GDNode = null
    var gameTickTimeDelayHelper_pGD@NODE_ID@GDNode = null
    var gameGlobalsFactory_pGD@NODE_ID@GDNode = null
    var gdStrings_pGD@NODE_ID@GDNode = null
    var gdBehaviorUtil_pGD@NODE_ID@GDNode = null
    var abeClientInformation_pGD@NODE_ID@GDNode = null
    var gdUtil_pGD@NODE_ID@GDNode = null
    var gameGlobals_pGD@NODE_ID@GDNode = null
    var gdExtensionGDNodes_pGD@NODE_ID@GDNode = null
    var globalResources_pGD@NODE_ID@GDNode = null
    var gdGlobalsObjectsFactory_pGD@NODE_ID@GDNode = null
    var globals_pGD@NODE_ID@GDNode = null
    var gdObjectsFactory_pGD@NODE_ID@GDNode = null
    var imageResources_pGD@NODE_ID@GDNode = null
    var resources_pGD@NODE_ID@GDNode = null
    var scale_pGD@NODE_ID@GDNode = 0.0
    var ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode = "B: Action nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ type=ModVarGlobal parameters=</xsl:text><xsl:value-of select="$arg0"/><xsl:text>,+,200000,"
    
    func jfields_GD@NODE_ID@GDNode():
        self.nullUtil_pGD@NODE_ID@GDNode = NullUtil.getInstance_0()
        self.arrayUtil_pGD@NODE_ID@GDNode = ArrayUtil.getInstance_0()
        self.stringUtil_pGD@NODE_ID@GDNode = StringUtil.getInstance_0()
        self.tsUtil_pGD@NODE_ID@GDNode = TsUtil.getInstance_0()
        self.basicColorUtil_pGD@NODE_ID@GDNode = BasicColorUtil.getInstance_0()
        self.virtualKeyboardEventHandler_pGD@NODE_ID@GDNode = VirtualKeyboardEventHandler.getInstance_0()
        self.smallBasicColorCacheFactory_pGD@NODE_ID@GDNode = SmallBasicColorCacheFactory.getInstance_0()
        self.gameTickTimeDelayHelper_pGD@NODE_ID@GDNode = GameTickTimeDelayHelperFactory.getInstance_0()
        self.gameGlobalsFactory_pGD@NODE_ID@GDNode = GameGlobalsFactory.getInstance_0()
        self.gdStrings_pGD@NODE_ID@GDNode = GDStrings.getInstance_0()
        self.gdBehaviorUtil_pGD@NODE_ID@GDNode = GDBehaviorUtil.getInstance_0()
        self.abeClientInformation_pGD@NODE_ID@GDNode = GDGameSoftwareInfo.jget_TEMP_HACK_CLIENT_INFORMATION()
        self.gdUtil_pGD@NODE_ID@GDNode = GDUtil.getInstance_0()
        self.gameGlobals_pGD@NODE_ID@GDNode = GDGameGlobals.getInstance_0()
        self.gdExtensionGDNodes_pGD@NODE_ID@GDNode = GDExtensionGDNodes.getInstance_0()
        self.globalResources_pGD@NODE_ID@GDNode = GDGlobalsGDResources.getInstance_0()
        self.gdGlobalsObjectsFactory_pGD@NODE_ID@GDNode = GDGlobalsGDObjectsFactory.getInstance_0()
        self.globals_pGD@NODE_ID@GDNode = GD0SpecialAnimationGlobals.getInstance_0()
        self.gdObjectsFactory_pGD@NODE_ID@GDNode = GD0GDObjectsFactory.getInstance_0()
        self.imageResources_pGD@NODE_ID@GDNode = GD0SpecialAnimationImageResources.getInstance_0()
        self.resources_pGD@NODE_ID@GDNode = GD0SpecialAnimationGDResources.getInstance_0()
        self.scale_pGD@NODE_ID@GDNode = GD0LayoutUtil.getInstance_0().scale
        return self
    
    func jinit_GD@NODE_ID@GDNode_0():
        super.jinit_GDNode_1(@NODE_ID@)
        self.jfields_GD@NODE_ID@GDNode()
        if JThrowable.any_pending and JThrowable.pending != null: return self
        return self
    
    func process_0():
        super.processStats_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        var gameLayerArray = self.gameGlobals_pGD@NODE_ID@GDNode.tempGameLayerArray
        var UFOGDGameLayer = gameLayerArray[15]
        var UFO = UFOGDGameLayer.gdObject
        var BulletGDGameLayer = gameLayerArray[34]
        var Bullet = BulletGDGameLayer.gdObject
        self.gameGlobals_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text> = (self.gameGlobals_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text> + 200000)
        return true
    
    func processMotion_2(motionGestureEvent, lastMotionGestureInput):
        super.processMotionStats_1(motionGestureEvent)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return process_0()
    
    func processGD_1(gameLayerArray):
        while true:
            var UFOGDGameLayer = gameLayerArray[15]
            var UFO = UFOGDGameLayer.gdObject
            var BulletGDGameLayer = gameLayerArray[34]
            var Bullet = BulletGDGameLayer.gdObject
            self.gameGlobals_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text> = (self.gameGlobals_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text> + 200000)
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            self.logUtil.put_4((J.jstrs(self.commonStrings.EXCEPTION_LABEL) + J.jstrs(self.ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode)), self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    
    func processGDGameLayer_3(gameLayer, x, y):
        var gdObject = gameLayer.gdObject
        processGDObject_3(gdObject, x, y)
        if JThrowable.any_pending and JThrowable.pending != null: return
    
    func processGDObject_3(gdObject, x, y):
        JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
        return
</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="actions97">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:variable name="amount" select="normalize-space(parameters[3])"/><xsl:if test="string-length($amount)=0 or translate($amount,'0123456789','')!=''"><xsl:message terminate="yes">Expected an integer assignment</xsl:message></xsl:if><xsl:variable name="arg0" select="translate(normalize-space(parameters[1]),'&quot;','')"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>class GD@NODE_ID@GDNode extends GDNode:
    const jinterfaces_GD@NODE_ID@GDNode = " "
    const jclassname_GD@NODE_ID@GDNode = "org.allbinary.game.canvas.node.action.GD@NODE_ID@GDNode"
    var jouter = null
    static func jnew(o):
        var r = GD@NODE_ID@GDNode.new()
        r.jouter = o
        return r
    var nullUtil_pGD@NODE_ID@GDNode = null
    var arrayUtil_pGD@NODE_ID@GDNode = null
    var stringUtil_pGD@NODE_ID@GDNode = null
    var tsUtil_pGD@NODE_ID@GDNode = null
    var basicColorUtil_pGD@NODE_ID@GDNode = null
    var virtualKeyboardEventHandler_pGD@NODE_ID@GDNode = null
    var smallBasicColorCacheFactory_pGD@NODE_ID@GDNode = null
    var gameTickTimeDelayHelper_pGD@NODE_ID@GDNode = null
    var gameGlobalsFactory_pGD@NODE_ID@GDNode = null
    var gdStrings_pGD@NODE_ID@GDNode = null
    var gdBehaviorUtil_pGD@NODE_ID@GDNode = null
    var abeClientInformation_pGD@NODE_ID@GDNode = null
    var gdUtil_pGD@NODE_ID@GDNode = null
    var gameGlobals_pGD@NODE_ID@GDNode = null
    var gdExtensionGDNodes_pGD@NODE_ID@GDNode = null
    var globalResources_pGD@NODE_ID@GDNode = null
    var gdGlobalsObjectsFactory_pGD@NODE_ID@GDNode = null
    var globals_pGD@NODE_ID@GDNode = null
    var gdObjectsFactory_pGD@NODE_ID@GDNode = null
    var imageResources_pGD@NODE_ID@GDNode = null
    var resources_pGD@NODE_ID@GDNode = null
    var scale_pGD@NODE_ID@GDNode = 0.0
    var ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode = "B: Action nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ type=ModVarScene parameters=</xsl:text><xsl:value-of select="$arg0"/><xsl:text>,=,</xsl:text><xsl:value-of select="$amount"/><xsl:text>,"
    
    func jfields_GD@NODE_ID@GDNode():
        self.nullUtil_pGD@NODE_ID@GDNode = NullUtil.getInstance_0()
        self.arrayUtil_pGD@NODE_ID@GDNode = ArrayUtil.getInstance_0()
        self.stringUtil_pGD@NODE_ID@GDNode = StringUtil.getInstance_0()
        self.tsUtil_pGD@NODE_ID@GDNode = TsUtil.getInstance_0()
        self.basicColorUtil_pGD@NODE_ID@GDNode = BasicColorUtil.getInstance_0()
        self.virtualKeyboardEventHandler_pGD@NODE_ID@GDNode = VirtualKeyboardEventHandler.getInstance_0()
        self.smallBasicColorCacheFactory_pGD@NODE_ID@GDNode = SmallBasicColorCacheFactory.getInstance_0()
        self.gameTickTimeDelayHelper_pGD@NODE_ID@GDNode = GameTickTimeDelayHelperFactory.getInstance_0()
        self.gameGlobalsFactory_pGD@NODE_ID@GDNode = GameGlobalsFactory.getInstance_0()
        self.gdStrings_pGD@NODE_ID@GDNode = GDStrings.getInstance_0()
        self.gdBehaviorUtil_pGD@NODE_ID@GDNode = GDBehaviorUtil.getInstance_0()
        self.abeClientInformation_pGD@NODE_ID@GDNode = GDGameSoftwareInfo.jget_TEMP_HACK_CLIENT_INFORMATION()
        self.gdUtil_pGD@NODE_ID@GDNode = GDUtil.getInstance_0()
        self.gameGlobals_pGD@NODE_ID@GDNode = GDGameGlobals.getInstance_0()
        self.gdExtensionGDNodes_pGD@NODE_ID@GDNode = GDExtensionGDNodes.getInstance_0()
        self.globalResources_pGD@NODE_ID@GDNode = GDGlobalsGDResources.getInstance_0()
        self.gdGlobalsObjectsFactory_pGD@NODE_ID@GDNode = GDGlobalsGDObjectsFactory.getInstance_0()
        self.globals_pGD@NODE_ID@GDNode = GD0SpecialAnimationGlobals.getInstance_0()
        self.gdObjectsFactory_pGD@NODE_ID@GDNode = GD0GDObjectsFactory.getInstance_0()
        self.imageResources_pGD@NODE_ID@GDNode = GD0SpecialAnimationImageResources.getInstance_0()
        self.resources_pGD@NODE_ID@GDNode = GD0SpecialAnimationGDResources.getInstance_0()
        self.scale_pGD@NODE_ID@GDNode = GD0LayoutUtil.getInstance_0().scale
        return self
    
    func jinit_GD@NODE_ID@GDNode_0():
        super.jinit_GDNode_1(@NODE_ID@)
        self.jfields_GD@NODE_ID@GDNode()
        if JThrowable.any_pending and JThrowable.pending != null: return self
        return self
    
    func process_0():
        super.processStats_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        while true:
            self.globals_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text> = </xsl:text><xsl:value-of select="$amount"/><xsl:text>
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            self.logUtil.put_4((J.jstrs(self.commonStrings.EXCEPTION_LABEL) + J.jstrs(self.ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode)), self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    
    func processMotion_2(motionGestureEvent, lastMotionGestureInput):
        super.processMotionStats_1(motionGestureEvent)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return process_0()
    
    func processGD_1(gameLayerArray):
        super.processGDStats_1(gameLayerArray)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        while true:
            var UFOGDGameLayer = gameLayerArray[15]
            var UFO = UFOGDGameLayer.gdObject
            var BulletGDGameLayer = gameLayerArray[34]
            var Bullet = BulletGDGameLayer.gdObject
            self.globals_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text> = </xsl:text><xsl:value-of select="$amount"/><xsl:text>
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            self.logUtil.put_4((J.jstrs(self.commonStrings.EXCEPTION_LABEL) + J.jstrs(self.ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode)), self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    
    func processGDGameLayer_3(gameLayer, x, y):
        var gdObject = gameLayer.gdObject
        processGDObject_3(gdObject, x, y)
        if JThrowable.any_pending and JThrowable.pending != null: return
    
    func processGDObject_3(gdObject, x, y):
        JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
        return
</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="actions98">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>class GD@NODE_ID@GDNode extends GDNode:
    const jinterfaces_GD@NODE_ID@GDNode = " "
    const jclassname_GD@NODE_ID@GDNode = "org.allbinary.game.canvas.node.action.GD@NODE_ID@GDNode"
    var jouter = null
    static func jnew(o):
        var r = GD@NODE_ID@GDNode.new()
        r.jouter = o
        return r
    var nullUtil_pGD@NODE_ID@GDNode = null
    var arrayUtil_pGD@NODE_ID@GDNode = null
    var stringUtil_pGD@NODE_ID@GDNode = null
    var tsUtil_pGD@NODE_ID@GDNode = null
    var basicColorUtil_pGD@NODE_ID@GDNode = null
    var virtualKeyboardEventHandler_pGD@NODE_ID@GDNode = null
    var smallBasicColorCacheFactory_pGD@NODE_ID@GDNode = null
    var gameTickTimeDelayHelper_pGD@NODE_ID@GDNode = null
    var gameGlobalsFactory_pGD@NODE_ID@GDNode = null
    var gdStrings_pGD@NODE_ID@GDNode = null
    var gdBehaviorUtil_pGD@NODE_ID@GDNode = null
    var abeClientInformation_pGD@NODE_ID@GDNode = null
    var gdUtil_pGD@NODE_ID@GDNode = null
    var gameGlobals_pGD@NODE_ID@GDNode = null
    var gdExtensionGDNodes_pGD@NODE_ID@GDNode = null
    var globalResources_pGD@NODE_ID@GDNode = null
    var gdGlobalsObjectsFactory_pGD@NODE_ID@GDNode = null
    var globals_pGD@NODE_ID@GDNode = null
    var gdObjectsFactory_pGD@NODE_ID@GDNode = null
    var imageResources_pGD@NODE_ID@GDNode = null
    var resources_pGD@NODE_ID@GDNode = null
    var scale_pGD@NODE_ID@GDNode = 0.0
    var ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode = "B: Action nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ type=PlaySoundOnChannel parameters=,retro_explosion_short_08.ogg,2,30,100,,"
    
    func jfields_GD@NODE_ID@GDNode():
        self.nullUtil_pGD@NODE_ID@GDNode = NullUtil.getInstance_0()
        self.arrayUtil_pGD@NODE_ID@GDNode = ArrayUtil.getInstance_0()
        self.stringUtil_pGD@NODE_ID@GDNode = StringUtil.getInstance_0()
        self.tsUtil_pGD@NODE_ID@GDNode = TsUtil.getInstance_0()
        self.basicColorUtil_pGD@NODE_ID@GDNode = BasicColorUtil.getInstance_0()
        self.virtualKeyboardEventHandler_pGD@NODE_ID@GDNode = VirtualKeyboardEventHandler.getInstance_0()
        self.smallBasicColorCacheFactory_pGD@NODE_ID@GDNode = SmallBasicColorCacheFactory.getInstance_0()
        self.gameTickTimeDelayHelper_pGD@NODE_ID@GDNode = GameTickTimeDelayHelperFactory.getInstance_0()
        self.gameGlobalsFactory_pGD@NODE_ID@GDNode = GameGlobalsFactory.getInstance_0()
        self.gdStrings_pGD@NODE_ID@GDNode = GDStrings.getInstance_0()
        self.gdBehaviorUtil_pGD@NODE_ID@GDNode = GDBehaviorUtil.getInstance_0()
        self.abeClientInformation_pGD@NODE_ID@GDNode = GDGameSoftwareInfo.jget_TEMP_HACK_CLIENT_INFORMATION()
        self.gdUtil_pGD@NODE_ID@GDNode = GDUtil.getInstance_0()
        self.gameGlobals_pGD@NODE_ID@GDNode = GDGameGlobals.getInstance_0()
        self.gdExtensionGDNodes_pGD@NODE_ID@GDNode = GDExtensionGDNodes.getInstance_0()
        self.globalResources_pGD@NODE_ID@GDNode = GDGlobalsGDResources.getInstance_0()
        self.gdGlobalsObjectsFactory_pGD@NODE_ID@GDNode = GDGlobalsGDObjectsFactory.getInstance_0()
        self.globals_pGD@NODE_ID@GDNode = GD0SpecialAnimationGlobals.getInstance_0()
        self.gdObjectsFactory_pGD@NODE_ID@GDNode = GD0GDObjectsFactory.getInstance_0()
        self.imageResources_pGD@NODE_ID@GDNode = GD0SpecialAnimationImageResources.getInstance_0()
        self.resources_pGD@NODE_ID@GDNode = GD0SpecialAnimationGDResources.getInstance_0()
        self.scale_pGD@NODE_ID@GDNode = GD0LayoutUtil.getInstance_0().scale
        return self
    
    func jinit_GD@NODE_ID@GDNode_0():
        super.jinit_GDNode_1(@NODE_ID@)
        self.jfields_GD@NODE_ID@GDNode()
        if JThrowable.any_pending and JThrowable.pending != null: return self
        return self
    
    func process_0():
        super.processStats_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        while true:
            var sound = GDRetroExplosionShort08Sound.getInstance_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            var player = sound.getPlayerP_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            var leftVolume = 100
            var rightVolume = 100
            var volume = 100
            leftVolume = volume
            rightVolume = volume
            player.setVolume_2(leftVolume, rightVolume)
            if JThrowable.any_pending and JThrowable.pending != null: break
            if (not self.gameGlobals_pGD@NODE_ID@GDNode.channelSoundArray[2].contains_1(sound)):
                self.gameGlobals_pGD@NODE_ID@GDNode.channelSoundArray[2].add_1(sound)
                if JThrowable.any_pending and JThrowable.pending != null: break
            if JThrowable.any_pending and JThrowable.pending != null: break
            player.start_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            self.logUtil.put_4(self.ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode, self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    
    func processIndex_1(index):
        return process_0()
    
    func processMotion_2(motionGestureEvent, lastMotionGestureInput):
        super.processMotionStats_1(motionGestureEvent)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return process_0()
    
    func processGD_1(gameLayerArray):
        super.processGDStats_1(gameLayerArray)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        while true:
            var jreturnN342326 = process_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            return jreturnN342326
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            self.logUtil.put_4((J.jstrs(self.commonStrings.EXCEPTION_LABEL) + J.jstrs(self.ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode)), self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    
    func processGDGameLayer_3(gameLayer, x, y):
        var gdObject = gameLayer.gdObject
        processGDObject_3(gdObject, x, y)
        if JThrowable.any_pending and JThrowable.pending != null: return
    
    func processGDObject_3(gdObject, x, y):
        JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
        return
</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="actions99">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:variable name="arg0" select="translate(normalize-space(parameters[2]),'&quot;','')"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>class GD@NODE_ID@GDNode extends GDNode:
    const jinterfaces_GD@NODE_ID@GDNode = " "
    const jclassname_GD@NODE_ID@GDNode = "org.allbinary.game.canvas.node.action.GD@NODE_ID@GDNode"
    var jouter = null
    static func jnew(o):
        var r = GD@NODE_ID@GDNode.new()
        r.jouter = o
        return r
    var nullUtil_pGD@NODE_ID@GDNode = null
    var arrayUtil_pGD@NODE_ID@GDNode = null
    var stringUtil_pGD@NODE_ID@GDNode = null
    var tsUtil_pGD@NODE_ID@GDNode = null
    var basicColorUtil_pGD@NODE_ID@GDNode = null
    var virtualKeyboardEventHandler_pGD@NODE_ID@GDNode = null
    var smallBasicColorCacheFactory_pGD@NODE_ID@GDNode = null
    var gameTickTimeDelayHelper_pGD@NODE_ID@GDNode = null
    var gameGlobalsFactory_pGD@NODE_ID@GDNode = null
    var gdStrings_pGD@NODE_ID@GDNode = null
    var gdBehaviorUtil_pGD@NODE_ID@GDNode = null
    var abeClientInformation_pGD@NODE_ID@GDNode = null
    var gdUtil_pGD@NODE_ID@GDNode = null
    var gameGlobals_pGD@NODE_ID@GDNode = null
    var gdExtensionGDNodes_pGD@NODE_ID@GDNode = null
    var globalResources_pGD@NODE_ID@GDNode = null
    var gdGlobalsObjectsFactory_pGD@NODE_ID@GDNode = null
    var globals_pGD@NODE_ID@GDNode = null
    var gdObjectsFactory_pGD@NODE_ID@GDNode = null
    var imageResources_pGD@NODE_ID@GDNode = null
    var resources_pGD@NODE_ID@GDNode = null
    var scale_pGD@NODE_ID@GDNode = 0.0
    var ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode = "B: Action nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ type=Scene parameters=,</xsl:text><xsl:value-of select="$arg0"/><xsl:text>,,"
    
    func jfields_GD@NODE_ID@GDNode():
        self.nullUtil_pGD@NODE_ID@GDNode = NullUtil.getInstance_0()
        self.arrayUtil_pGD@NODE_ID@GDNode = ArrayUtil.getInstance_0()
        self.stringUtil_pGD@NODE_ID@GDNode = StringUtil.getInstance_0()
        self.tsUtil_pGD@NODE_ID@GDNode = TsUtil.getInstance_0()
        self.basicColorUtil_pGD@NODE_ID@GDNode = BasicColorUtil.getInstance_0()
        self.virtualKeyboardEventHandler_pGD@NODE_ID@GDNode = VirtualKeyboardEventHandler.getInstance_0()
        self.smallBasicColorCacheFactory_pGD@NODE_ID@GDNode = SmallBasicColorCacheFactory.getInstance_0()
        self.gameTickTimeDelayHelper_pGD@NODE_ID@GDNode = GameTickTimeDelayHelperFactory.getInstance_0()
        self.gameGlobalsFactory_pGD@NODE_ID@GDNode = GameGlobalsFactory.getInstance_0()
        self.gdStrings_pGD@NODE_ID@GDNode = GDStrings.getInstance_0()
        self.gdBehaviorUtil_pGD@NODE_ID@GDNode = GDBehaviorUtil.getInstance_0()
        self.abeClientInformation_pGD@NODE_ID@GDNode = GDGameSoftwareInfo.jget_TEMP_HACK_CLIENT_INFORMATION()
        self.gdUtil_pGD@NODE_ID@GDNode = GDUtil.getInstance_0()
        self.gameGlobals_pGD@NODE_ID@GDNode = GDGameGlobals.getInstance_0()
        self.gdExtensionGDNodes_pGD@NODE_ID@GDNode = GDExtensionGDNodes.getInstance_0()
        self.globalResources_pGD@NODE_ID@GDNode = GDGlobalsGDResources.getInstance_0()
        self.gdGlobalsObjectsFactory_pGD@NODE_ID@GDNode = GDGlobalsGDObjectsFactory.getInstance_0()
        self.globals_pGD@NODE_ID@GDNode = GD0SpecialAnimationGlobals.getInstance_0()
        self.gdObjectsFactory_pGD@NODE_ID@GDNode = GD0GDObjectsFactory.getInstance_0()
        self.imageResources_pGD@NODE_ID@GDNode = GD0SpecialAnimationImageResources.getInstance_0()
        self.resources_pGD@NODE_ID@GDNode = GD0SpecialAnimationGDResources.getInstance_0()
        self.scale_pGD@NODE_ID@GDNode = GD0LayoutUtil.getInstance_0().scale
        return self
    
    func jinit_GD@NODE_ID@GDNode_0():
        super.jinit_GDNode_1(@NODE_ID@)
        self.jfields_GD@NODE_ID@GDNode()
        if JThrowable.any_pending and JThrowable.pending != null: return self
        return self
    
    func process_0():
        super.processStats_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        while true:
            var inputOnNewScene = (self.gameGlobalsFactory_pGD@NODE_ID@GDNode.newDisplaybleTime &gt; (self.gameTickTimeDelayHelper_pGD@NODE_ID@GDNode.startTime - 250))
            if self.gameGlobalsFactory_pGD@NODE_ID@GDNode.newCanvas:
                self.logUtil.putF_3((J.jstrs(self.gdStrings_pGD@NODE_ID@GDNode.CANVAS_NEW) + J.jstrs(self.ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode)), self, self.commonStrings.PROCESS)
                if JThrowable.any_pending and JThrowable.pending != null: break
            elif inputOnNewScene:
                self.logUtil.putF_3((J.jstrs(self.gdStrings_pGD@NODE_ID@GDNode.SCENE_NEW) + J.jstrs(self.ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode)), self, self.commonStrings.PROCESS)
                if JThrowable.any_pending and JThrowable.pending != null: break
            else:
                self.logUtil.putF_3(self.ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode, self, self.commonStrings.PROCESS)
                if JThrowable.any_pending and JThrowable.pending != null: break
                PathFindingThreadPool.getInstance_0().clear_0()
                if JThrowable.any_pending and JThrowable.pending != null: break
                var abToGBUtil = ABToGBUtil.getInstance_0()
                if JThrowable.any_pending and JThrowable.pending != null: break
                var abCanvas = abToGBUtil.abCanvas
                abCanvas.getCustomCommandListener_0().commandAction_2(GDGameCommandFactory.getInstance_0().PHASE1_GD_LAYOUT, ProgressCanvasFactory.getInstance_0())
                if JThrowable.any_pending and JThrowable.pending != null: break
            if JThrowable.any_pending and JThrowable.pending != null: break
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            self.logUtil.put_4((J.jstrs(self.commonStrings.EXCEPTION_LABEL) + J.jstrs(self.ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode)), self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    
    func processMotion_2(motionGestureEvent, lastMotionGestureInput):
        super.processMotionStats_1(motionGestureEvent)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return process_0()
    
    func processGD_1(gameLayerArray):
        super.processGDStats_1(gameLayerArray)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        while true:
            var jreturnN345116 = process_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            return jreturnN345116
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            self.logUtil.put_4((J.jstrs(self.commonStrings.EXCEPTION_LABEL) + J.jstrs(self.ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode)), self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    
    func processGDGameLayer_3(gameLayer, x, y):
        var gdObject = gameLayer.gdObject
        processGDObject_3(gdObject, x, y)
        if JThrowable.any_pending and JThrowable.pending != null: return
    
    func processGDObject_3(gdObject, x, y):
        JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
        return

</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="actions100">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:variable name="arg0" select="translate(normalize-space(parameters[1]),'&quot;','')"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>class GD@NODE_ID@GDNode extends GDNode:
    const jinterfaces_GD@NODE_ID@GDNode = " "
    const jclassname_GD@NODE_ID@GDNode = "org.allbinary.game.canvas.node.action.GD@NODE_ID@GDNode"
    var jouter = null
    static func jnew(o):
        var r = GD@NODE_ID@GDNode.new()
        r.jouter = o
        return r
    var nullUtil_pGD@NODE_ID@GDNode = null
    var arrayUtil_pGD@NODE_ID@GDNode = null
    var stringUtil_pGD@NODE_ID@GDNode = null
    var tsUtil_pGD@NODE_ID@GDNode = null
    var basicColorUtil_pGD@NODE_ID@GDNode = null
    var virtualKeyboardEventHandler_pGD@NODE_ID@GDNode = null
    var smallBasicColorCacheFactory_pGD@NODE_ID@GDNode = null
    var gameTickTimeDelayHelper_pGD@NODE_ID@GDNode = null
    var gameGlobalsFactory_pGD@NODE_ID@GDNode = null
    var gdStrings_pGD@NODE_ID@GDNode = null
    var gdBehaviorUtil_pGD@NODE_ID@GDNode = null
    var abeClientInformation_pGD@NODE_ID@GDNode = null
    var gdUtil_pGD@NODE_ID@GDNode = null
    var gameGlobals_pGD@NODE_ID@GDNode = null
    var gdExtensionGDNodes_pGD@NODE_ID@GDNode = null
    var globalResources_pGD@NODE_ID@GDNode = null
    var gdGlobalsObjectsFactory_pGD@NODE_ID@GDNode = null
    var globals_pGD@NODE_ID@GDNode = null
    var gdObjectsFactory_pGD@NODE_ID@GDNode = null
    var imageResources_pGD@NODE_ID@GDNode = null
    var resources_pGD@NODE_ID@GDNode = null
    var scale_pGD@NODE_ID@GDNode = 0.0
    var ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode = "B: Action nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ type=SetX parameters=</xsl:text><xsl:value-of select="$arg0"/><xsl:text>,=,(this.gdUtil.SceneWindowWidth() / 2) - (</xsl:text><xsl:value-of select="$arg0"/><xsl:text>.Width(null) / 2),"
    
    func jfields_GD@NODE_ID@GDNode():
        self.nullUtil_pGD@NODE_ID@GDNode = NullUtil.getInstance_0()
        self.arrayUtil_pGD@NODE_ID@GDNode = ArrayUtil.getInstance_0()
        self.stringUtil_pGD@NODE_ID@GDNode = StringUtil.getInstance_0()
        self.tsUtil_pGD@NODE_ID@GDNode = TsUtil.getInstance_0()
        self.basicColorUtil_pGD@NODE_ID@GDNode = BasicColorUtil.getInstance_0()
        self.virtualKeyboardEventHandler_pGD@NODE_ID@GDNode = VirtualKeyboardEventHandler.getInstance_0()
        self.smallBasicColorCacheFactory_pGD@NODE_ID@GDNode = SmallBasicColorCacheFactory.getInstance_0()
        self.gameTickTimeDelayHelper_pGD@NODE_ID@GDNode = GameTickTimeDelayHelperFactory.getInstance_0()
        self.gameGlobalsFactory_pGD@NODE_ID@GDNode = GameGlobalsFactory.getInstance_0()
        self.gdStrings_pGD@NODE_ID@GDNode = GDStrings.getInstance_0()
        self.gdBehaviorUtil_pGD@NODE_ID@GDNode = GDBehaviorUtil.getInstance_0()
        self.abeClientInformation_pGD@NODE_ID@GDNode = GDGameSoftwareInfo.jget_TEMP_HACK_CLIENT_INFORMATION()
        self.gdUtil_pGD@NODE_ID@GDNode = GDUtil.getInstance_0()
        self.gameGlobals_pGD@NODE_ID@GDNode = GDGameGlobals.getInstance_0()
        self.gdExtensionGDNodes_pGD@NODE_ID@GDNode = GDExtensionGDNodes.getInstance_0()
        self.globalResources_pGD@NODE_ID@GDNode = GDGlobalsGDResources.getInstance_0()
        self.gdGlobalsObjectsFactory_pGD@NODE_ID@GDNode = GDGlobalsGDObjectsFactory.getInstance_0()
        self.globals_pGD@NODE_ID@GDNode = GD1SpecialAnimationGlobals.getInstance_0()
        self.gdObjectsFactory_pGD@NODE_ID@GDNode = GD1GDObjectsFactory.getInstance_0()
        self.imageResources_pGD@NODE_ID@GDNode = GD1SpecialAnimationImageResources.getInstance_0()
        self.resources_pGD@NODE_ID@GDNode = GD1SpecialAnimationGDResources.getInstance_0()
        self.scale_pGD@NODE_ID@GDNode = GD1LayoutUtil.getInstance_0().scale
        return self
    
    func jinit_GD@NODE_ID@GDNode_0():
        super.jinit_GDNode_1(@NODE_ID@)
        self.jfields_GD@NODE_ID@GDNode()
        if JThrowable.any_pending and JThrowable.pending != null: return self
        return self
    
    func process_0():
        var result = true
        while true:
            var gameLayerArray = self.gameGlobals_pGD@NODE_ID@GDNode.tempGameLayerArray
            var </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayerList = self.globals_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayerList
            var size2 = </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayerList.size_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            var </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer = null
            var </xsl:text><xsl:value-of select="$arg0"/><xsl:text> = null
            if true:
                var index2 = 0
                while (index2 &lt; size2):
                    </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer = </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayerList.get_1(index2)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    </xsl:text><xsl:value-of select="$arg0"/><xsl:text> = </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer.gdObject
                    </xsl:text><xsl:value-of select="$arg0"/><xsl:text>.setX_1_int((((int((J.jdiv(self.gdUtil_pGD@NODE_ID@GDNode.SceneWindowWidth_0(), 2)) - (J.jdiv(</xsl:text><xsl:value-of select="$arg0"/><xsl:text>.Width_1(null), 2))) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000))
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer.updatePosition_0()
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    index2 = J.jint(index2 + 1)
            if JThrowable.any_pending and JThrowable.pending != null: break
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            self.logUtil.put_4((J.jstrs(self.commonStrings.EXCEPTION_LABEL) + J.jstrs(self.ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode)), self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return result
    
    func processMotion_2(motionGestureEvent, lastMotionGestureInput):
        super.processMotionStats_1(motionGestureEvent)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return process_0()
    
    func processGD_1(gameLayerArray):
        while true:
            var </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayerList = self.globals_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayerList
            if (</xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayerList.size_0() == 0):
                return false
            if JThrowable.any_pending and JThrowable.pending != null: break
            var </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer = </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayerList.get_1(0)
            if JThrowable.any_pending and JThrowable.pending != null: break
            var </xsl:text><xsl:value-of select="$arg0"/><xsl:text> = </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer.gdObject
            </xsl:text><xsl:value-of select="$arg0"/><xsl:text>.setX_1_int((((int((J.jdiv(self.gdUtil_pGD@NODE_ID@GDNode.SceneWindowWidth_0(), 2)) - (J.jdiv(</xsl:text><xsl:value-of select="$arg0"/><xsl:text>.Width_1(null), 2))) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000))
            if JThrowable.any_pending and JThrowable.pending != null: break
            </xsl:text><xsl:value-of select="$arg0"/><xsl:text>GDGameLayer.updatePosition_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            self.logUtil.put_4((J.jstrs(self.commonStrings.EXCEPTION_LABEL) + J.jstrs(self.ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode)), self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    
    func processGDGameLayer_3(gameLayer, x, y):
        var gdObject = gameLayer.gdObject
        processGDObject_3(gdObject, x, y)
        if JThrowable.any_pending and JThrowable.pending != null: return
    
    func processGDObject_3(gdObject, x, y):
        gdObject.setX_1_int(x)
        if JThrowable.any_pending and JThrowable.pending != null: return
</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="actions101">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:variable name="arg0" select="translate(normalize-space(parameters[2]),'&quot;','')"/><xsl:variable name="arg1" select="translate(normalize-space(parameters[3]),'&quot;','')"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>class GD@NODE_ID@GDNode extends GDNode:
    const jinterfaces_GD@NODE_ID@GDNode = " "
    const jclassname_GD@NODE_ID@GDNode = "org.allbinary.game.canvas.node.action.GD@NODE_ID@GDNode"
    var jouter = null
    static func jnew(o):
        var r = GD@NODE_ID@GDNode.new()
        r.jouter = o
        return r
    var nullUtil_pGD@NODE_ID@GDNode = null
    var arrayUtil_pGD@NODE_ID@GDNode = null
    var stringUtil_pGD@NODE_ID@GDNode = null
    var tsUtil_pGD@NODE_ID@GDNode = null
    var basicColorUtil_pGD@NODE_ID@GDNode = null
    var virtualKeyboardEventHandler_pGD@NODE_ID@GDNode = null
    var smallBasicColorCacheFactory_pGD@NODE_ID@GDNode = null
    var gameTickTimeDelayHelper_pGD@NODE_ID@GDNode = null
    var gameGlobalsFactory_pGD@NODE_ID@GDNode = null
    var gdStrings_pGD@NODE_ID@GDNode = null
    var gdBehaviorUtil_pGD@NODE_ID@GDNode = null
    var abeClientInformation_pGD@NODE_ID@GDNode = null
    var gdUtil_pGD@NODE_ID@GDNode = null
    var gameGlobals_pGD@NODE_ID@GDNode = null
    var gdExtensionGDNodes_pGD@NODE_ID@GDNode = null
    var globalResources_pGD@NODE_ID@GDNode = null
    var gdGlobalsObjectsFactory_pGD@NODE_ID@GDNode = null
    var globals_pGD@NODE_ID@GDNode = null
    var gdObjectsFactory_pGD@NODE_ID@GDNode = null
    var imageResources_pGD@NODE_ID@GDNode = null
    var resources_pGD@NODE_ID@GDNode = null
    var scale_pGD@NODE_ID@GDNode = 0.0
    var ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode = "B: Action nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ type=Scene parameters=,</xsl:text><xsl:value-of select="$arg0"/><xsl:text>,</xsl:text><xsl:value-of select="$arg1"/><xsl:text>,"
    
    func jfields_GD@NODE_ID@GDNode():
        self.nullUtil_pGD@NODE_ID@GDNode = NullUtil.getInstance_0()
        self.arrayUtil_pGD@NODE_ID@GDNode = ArrayUtil.getInstance_0()
        self.stringUtil_pGD@NODE_ID@GDNode = StringUtil.getInstance_0()
        self.tsUtil_pGD@NODE_ID@GDNode = TsUtil.getInstance_0()
        self.basicColorUtil_pGD@NODE_ID@GDNode = BasicColorUtil.getInstance_0()
        self.virtualKeyboardEventHandler_pGD@NODE_ID@GDNode = VirtualKeyboardEventHandler.getInstance_0()
        self.smallBasicColorCacheFactory_pGD@NODE_ID@GDNode = SmallBasicColorCacheFactory.getInstance_0()
        self.gameTickTimeDelayHelper_pGD@NODE_ID@GDNode = GameTickTimeDelayHelperFactory.getInstance_0()
        self.gameGlobalsFactory_pGD@NODE_ID@GDNode = GameGlobalsFactory.getInstance_0()
        self.gdStrings_pGD@NODE_ID@GDNode = GDStrings.getInstance_0()
        self.gdBehaviorUtil_pGD@NODE_ID@GDNode = GDBehaviorUtil.getInstance_0()
        self.abeClientInformation_pGD@NODE_ID@GDNode = GDGameSoftwareInfo.jget_TEMP_HACK_CLIENT_INFORMATION()
        self.gdUtil_pGD@NODE_ID@GDNode = GDUtil.getInstance_0()
        self.gameGlobals_pGD@NODE_ID@GDNode = GDGameGlobals.getInstance_0()
        self.gdExtensionGDNodes_pGD@NODE_ID@GDNode = GDExtensionGDNodes.getInstance_0()
        self.globalResources_pGD@NODE_ID@GDNode = GDGlobalsGDResources.getInstance_0()
        self.gdGlobalsObjectsFactory_pGD@NODE_ID@GDNode = GDGlobalsGDObjectsFactory.getInstance_0()
        self.globals_pGD@NODE_ID@GDNode = GD1SpecialAnimationGlobals.getInstance_0()
        self.gdObjectsFactory_pGD@NODE_ID@GDNode = GD1GDObjectsFactory.getInstance_0()
        self.imageResources_pGD@NODE_ID@GDNode = GD1SpecialAnimationImageResources.getInstance_0()
        self.resources_pGD@NODE_ID@GDNode = GD1SpecialAnimationGDResources.getInstance_0()
        self.scale_pGD@NODE_ID@GDNode = GD1LayoutUtil.getInstance_0().scale
        return self
    
    func jinit_GD@NODE_ID@GDNode_0():
        super.jinit_GDNode_1(@NODE_ID@)
        self.jfields_GD@NODE_ID@GDNode()
        if JThrowable.any_pending and JThrowable.pending != null: return self
        return self
    
    func process_0():
        super.processStats_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        while true:
            var inputOnNewScene = (self.gameGlobalsFactory_pGD@NODE_ID@GDNode.newDisplaybleTime &gt; (self.gameTickTimeDelayHelper_pGD@NODE_ID@GDNode.startTime - 250))
            if self.gameGlobalsFactory_pGD@NODE_ID@GDNode.newCanvas:
                self.logUtil.putF_3((J.jstrs(self.gdStrings_pGD@NODE_ID@GDNode.CANVAS_NEW) + J.jstrs(self.ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode)), self, self.commonStrings.PROCESS)
                if JThrowable.any_pending and JThrowable.pending != null: break
            elif inputOnNewScene:
                self.logUtil.putF_3((J.jstrs(self.gdStrings_pGD@NODE_ID@GDNode.SCENE_NEW) + J.jstrs(self.ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode)), self, self.commonStrings.PROCESS)
                if JThrowable.any_pending and JThrowable.pending != null: break
            else:
                self.logUtil.putF_3(self.ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode, self, self.commonStrings.PROCESS)
                if JThrowable.any_pending and JThrowable.pending != null: break
                PathFindingThreadPool.getInstance_0().clear_0()
                if JThrowable.any_pending and JThrowable.pending != null: break
                var abToGBUtil = ABToGBUtil.getInstance_0()
                if JThrowable.any_pending and JThrowable.pending != null: break
                var abCanvas = abToGBUtil.abCanvas
                abCanvas.getCustomCommandListener_0().commandAction_2(GDGameCommandFactory.getInstance_0().PHASE1_GD_LAYOUT, ProgressCanvasFactory.getInstance_0())
                if JThrowable.any_pending and JThrowable.pending != null: break
            if JThrowable.any_pending and JThrowable.pending != null: break
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            self.logUtil.put_4((J.jstrs(self.commonStrings.EXCEPTION_LABEL) + J.jstrs(self.ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode)), self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    
    func processMotion_2(motionGestureEvent, lastMotionGestureInput):
        super.processMotionStats_1(motionGestureEvent)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return process_0()
    
    func processGD_1(gameLayerArray):
        super.processGDStats_1(gameLayerArray)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        while true:
            var jreturnN147251 = process_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            return jreturnN147251
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            self.logUtil.put_4((J.jstrs(self.commonStrings.EXCEPTION_LABEL) + J.jstrs(self.ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode)), self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    
    func processGDGameLayer_3(gameLayer, x, y):
        var gdObject = gameLayer.gdObject
        processGDObject_3(gdObject, x, y)
        if JThrowable.any_pending and JThrowable.pending != null: return
    
    func processGDObject_3(gdObject, x, y):
        JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
        return

</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="actions102">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:variable name="arg0" select="translate(normalize-space(parameters[1]),'&quot;','')"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>class GD@NODE_ID@GDNode extends GDNode:
    const jinterfaces_GD@NODE_ID@GDNode = " "
    const jclassname_GD@NODE_ID@GDNode = "org.allbinary.game.canvas.node.action.GD@NODE_ID@GDNode"
    var jouter = null
    static func jnew(o):
        var r = GD@NODE_ID@GDNode.new()
        r.jouter = o
        return r
    var nullUtil_pGD@NODE_ID@GDNode = null
    var arrayUtil_pGD@NODE_ID@GDNode = null
    var stringUtil_pGD@NODE_ID@GDNode = null
    var tsUtil_pGD@NODE_ID@GDNode = null
    var basicColorUtil_pGD@NODE_ID@GDNode = null
    var virtualKeyboardEventHandler_pGD@NODE_ID@GDNode = null
    var smallBasicColorCacheFactory_pGD@NODE_ID@GDNode = null
    var gameTickTimeDelayHelper_pGD@NODE_ID@GDNode = null
    var gameGlobalsFactory_pGD@NODE_ID@GDNode = null
    var gdStrings_pGD@NODE_ID@GDNode = null
    var gdBehaviorUtil_pGD@NODE_ID@GDNode = null
    var abeClientInformation_pGD@NODE_ID@GDNode = null
    var gdUtil_pGD@NODE_ID@GDNode = null
    var gameGlobals_pGD@NODE_ID@GDNode = null
    var gdExtensionGDNodes_pGD@NODE_ID@GDNode = null
    var globalResources_pGD@NODE_ID@GDNode = null
    var gdGlobalsObjectsFactory_pGD@NODE_ID@GDNode = null
    var globals_pGD@NODE_ID@GDNode = null
    var gdObjectsFactory_pGD@NODE_ID@GDNode = null
    var imageResources_pGD@NODE_ID@GDNode = null
    var resources_pGD@NODE_ID@GDNode = null
    var scale_pGD@NODE_ID@GDNode = 0.0
    var ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode = "B: Action nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ type=ModVarGlobal parameters=</xsl:text><xsl:value-of select="$arg0"/><xsl:text>,=,0,"
    
    func jfields_GD@NODE_ID@GDNode():
        self.nullUtil_pGD@NODE_ID@GDNode = NullUtil.getInstance_0()
        self.arrayUtil_pGD@NODE_ID@GDNode = ArrayUtil.getInstance_0()
        self.stringUtil_pGD@NODE_ID@GDNode = StringUtil.getInstance_0()
        self.tsUtil_pGD@NODE_ID@GDNode = TsUtil.getInstance_0()
        self.basicColorUtil_pGD@NODE_ID@GDNode = BasicColorUtil.getInstance_0()
        self.virtualKeyboardEventHandler_pGD@NODE_ID@GDNode = VirtualKeyboardEventHandler.getInstance_0()
        self.smallBasicColorCacheFactory_pGD@NODE_ID@GDNode = SmallBasicColorCacheFactory.getInstance_0()
        self.gameTickTimeDelayHelper_pGD@NODE_ID@GDNode = GameTickTimeDelayHelperFactory.getInstance_0()
        self.gameGlobalsFactory_pGD@NODE_ID@GDNode = GameGlobalsFactory.getInstance_0()
        self.gdStrings_pGD@NODE_ID@GDNode = GDStrings.getInstance_0()
        self.gdBehaviorUtil_pGD@NODE_ID@GDNode = GDBehaviorUtil.getInstance_0()
        self.abeClientInformation_pGD@NODE_ID@GDNode = GDGameSoftwareInfo.jget_TEMP_HACK_CLIENT_INFORMATION()
        self.gdUtil_pGD@NODE_ID@GDNode = GDUtil.getInstance_0()
        self.gameGlobals_pGD@NODE_ID@GDNode = GDGameGlobals.getInstance_0()
        self.gdExtensionGDNodes_pGD@NODE_ID@GDNode = GDExtensionGDNodes.getInstance_0()
        self.globalResources_pGD@NODE_ID@GDNode = GDGlobalsGDResources.getInstance_0()
        self.gdGlobalsObjectsFactory_pGD@NODE_ID@GDNode = GDGlobalsGDObjectsFactory.getInstance_0()
        self.globals_pGD@NODE_ID@GDNode = GD1SpecialAnimationGlobals.getInstance_0()
        self.gdObjectsFactory_pGD@NODE_ID@GDNode = GD1GDObjectsFactory.getInstance_0()
        self.imageResources_pGD@NODE_ID@GDNode = GD1SpecialAnimationImageResources.getInstance_0()
        self.resources_pGD@NODE_ID@GDNode = GD1SpecialAnimationGDResources.getInstance_0()
        self.scale_pGD@NODE_ID@GDNode = GD1LayoutUtil.getInstance_0().scale
        return self
    
    func jinit_GD@NODE_ID@GDNode_0():
        super.jinit_GDNode_1(@NODE_ID@)
        self.jfields_GD@NODE_ID@GDNode()
        if JThrowable.any_pending and JThrowable.pending != null: return self
        return self
    
    func process_0():
        super.processStats_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        var gameLayerArray = self.gameGlobals_pGD@NODE_ID@GDNode.tempGameLayerArray
        self.gameGlobals_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text> = 0
        return true
    
    func processMotion_2(motionGestureEvent, lastMotionGestureInput):
        super.processMotionStats_1(motionGestureEvent)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return process_0()
    
    func processGD_1(gameLayerArray):
        while true:
            self.gameGlobals_pGD@NODE_ID@GDNode.</xsl:text><xsl:value-of select="$arg0"/><xsl:text> = 0
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            self.logUtil.put_4((J.jstrs(self.commonStrings.EXCEPTION_LABEL) + J.jstrs(self.ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode)), self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    
    func processGDGameLayer_3(gameLayer, x, y):
        var gdObject = gameLayer.gdObject
        processGDObject_3(gdObject, x, y)
        if JThrowable.any_pending and JThrowable.pending != null: return
    
    func processGDObject_3(gdObject, x, y):
        JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
        return
</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>

<xsl:template name="actions103">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:variable name="arg0" select="translate(normalize-space(parameters[2]),'&quot;','')"/><xsl:variable name="arg1" select="translate(normalize-space(parameters[3]),'&quot;','')"/><xsl:call-template name="emit-module"><xsl:with-param name="src"><xsl:text>class GD@NODE_ID@GDNode extends GDNode:
    const jinterfaces_GD@NODE_ID@GDNode = " "
    const jclassname_GD@NODE_ID@GDNode = "org.allbinary.game.canvas.node.action.GD@NODE_ID@GDNode"
    var jouter = null
    static func jnew(o):
        var r = GD@NODE_ID@GDNode.new()
        r.jouter = o
        return r
    var nullUtil_pGD@NODE_ID@GDNode = null
    var arrayUtil_pGD@NODE_ID@GDNode = null
    var stringUtil_pGD@NODE_ID@GDNode = null
    var tsUtil_pGD@NODE_ID@GDNode = null
    var basicColorUtil_pGD@NODE_ID@GDNode = null
    var virtualKeyboardEventHandler_pGD@NODE_ID@GDNode = null
    var smallBasicColorCacheFactory_pGD@NODE_ID@GDNode = null
    var gameTickTimeDelayHelper_pGD@NODE_ID@GDNode = null
    var gameGlobalsFactory_pGD@NODE_ID@GDNode = null
    var gdStrings_pGD@NODE_ID@GDNode = null
    var gdBehaviorUtil_pGD@NODE_ID@GDNode = null
    var abeClientInformation_pGD@NODE_ID@GDNode = null
    var gdUtil_pGD@NODE_ID@GDNode = null
    var gameGlobals_pGD@NODE_ID@GDNode = null
    var gdExtensionGDNodes_pGD@NODE_ID@GDNode = null
    var globalResources_pGD@NODE_ID@GDNode = null
    var gdGlobalsObjectsFactory_pGD@NODE_ID@GDNode = null
    var globals_pGD@NODE_ID@GDNode = null
    var gdObjectsFactory_pGD@NODE_ID@GDNode = null
    var imageResources_pGD@NODE_ID@GDNode = null
    var resources_pGD@NODE_ID@GDNode = null
    var scale_pGD@NODE_ID@GDNode = 0.0
    var ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode = "B: Action nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - @NODE_ID@ type=Scene parameters=,</xsl:text><xsl:value-of select="$arg0"/><xsl:text>,</xsl:text><xsl:value-of select="$arg1"/><xsl:text>,"
    
    func jfields_GD@NODE_ID@GDNode():
        self.nullUtil_pGD@NODE_ID@GDNode = NullUtil.getInstance_0()
        self.arrayUtil_pGD@NODE_ID@GDNode = ArrayUtil.getInstance_0()
        self.stringUtil_pGD@NODE_ID@GDNode = StringUtil.getInstance_0()
        self.tsUtil_pGD@NODE_ID@GDNode = TsUtil.getInstance_0()
        self.basicColorUtil_pGD@NODE_ID@GDNode = BasicColorUtil.getInstance_0()
        self.virtualKeyboardEventHandler_pGD@NODE_ID@GDNode = VirtualKeyboardEventHandler.getInstance_0()
        self.smallBasicColorCacheFactory_pGD@NODE_ID@GDNode = SmallBasicColorCacheFactory.getInstance_0()
        self.gameTickTimeDelayHelper_pGD@NODE_ID@GDNode = GameTickTimeDelayHelperFactory.getInstance_0()
        self.gameGlobalsFactory_pGD@NODE_ID@GDNode = GameGlobalsFactory.getInstance_0()
        self.gdStrings_pGD@NODE_ID@GDNode = GDStrings.getInstance_0()
        self.gdBehaviorUtil_pGD@NODE_ID@GDNode = GDBehaviorUtil.getInstance_0()
        self.abeClientInformation_pGD@NODE_ID@GDNode = GDGameSoftwareInfo.jget_TEMP_HACK_CLIENT_INFORMATION()
        self.gdUtil_pGD@NODE_ID@GDNode = GDUtil.getInstance_0()
        self.gameGlobals_pGD@NODE_ID@GDNode = GDGameGlobals.getInstance_0()
        self.gdExtensionGDNodes_pGD@NODE_ID@GDNode = GDExtensionGDNodes.getInstance_0()
        self.globalResources_pGD@NODE_ID@GDNode = GDGlobalsGDResources.getInstance_0()
        self.gdGlobalsObjectsFactory_pGD@NODE_ID@GDNode = GDGlobalsGDObjectsFactory.getInstance_0()
        self.globals_pGD@NODE_ID@GDNode = GD1SpecialAnimationGlobals.getInstance_0()
        self.gdObjectsFactory_pGD@NODE_ID@GDNode = GD1GDObjectsFactory.getInstance_0()
        self.imageResources_pGD@NODE_ID@GDNode = GD1SpecialAnimationImageResources.getInstance_0()
        self.resources_pGD@NODE_ID@GDNode = GD1SpecialAnimationGDResources.getInstance_0()
        self.scale_pGD@NODE_ID@GDNode = GD1LayoutUtil.getInstance_0().scale
        return self
    
    func jinit_GD@NODE_ID@GDNode_0():
        super.jinit_GDNode_1(@NODE_ID@)
        self.jfields_GD@NODE_ID@GDNode()
        if JThrowable.any_pending and JThrowable.pending != null: return self
        return self
    
    func process_0():
        super.processStats_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        while true:
            var inputOnNewScene = (self.gameGlobalsFactory_pGD@NODE_ID@GDNode.newDisplaybleTime &gt; (self.gameTickTimeDelayHelper_pGD@NODE_ID@GDNode.startTime - 250))
            if self.gameGlobalsFactory_pGD@NODE_ID@GDNode.newCanvas:
                self.logUtil.putF_3((J.jstrs(self.gdStrings_pGD@NODE_ID@GDNode.CANVAS_NEW) + J.jstrs(self.ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode)), self, self.commonStrings.PROCESS)
                if JThrowable.any_pending and JThrowable.pending != null: break
            elif inputOnNewScene:
                self.logUtil.putF_3((J.jstrs(self.gdStrings_pGD@NODE_ID@GDNode.SCENE_NEW) + J.jstrs(self.ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode)), self, self.commonStrings.PROCESS)
                if JThrowable.any_pending and JThrowable.pending != null: break
            else:
                self.logUtil.putF_3(self.ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode, self, self.commonStrings.PROCESS)
                if JThrowable.any_pending and JThrowable.pending != null: break
                PathFindingThreadPool.getInstance_0().clear_0()
                if JThrowable.any_pending and JThrowable.pending != null: break
                var abToGBUtil = ABToGBUtil.getInstance_0()
                if JThrowable.any_pending and JThrowable.pending != null: break
                var abCanvas = abToGBUtil.abCanvas
                abCanvas.getCustomCommandListener_0().commandAction_2(GDGameCommandFactory.getInstance_0().PHASE1_GD_LAYOUT, ProgressCanvasFactory.getInstance_0())
                if JThrowable.any_pending and JThrowable.pending != null: break
            if JThrowable.any_pending and JThrowable.pending != null: break
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            self.logUtil.put_4((J.jstrs(self.commonStrings.EXCEPTION_LABEL) + J.jstrs(self.ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode)), self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    
    func processMotion_2(motionGestureEvent, lastMotionGestureInput):
        super.processMotionStats_1(motionGestureEvent)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return process_0()
    
    func processGD_1(gameLayerArray):
        super.processGDStats_1(gameLayerArray)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        while true:
            var jreturnN143012 = process_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            return jreturnN143012
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            self.logUtil.put_4((J.jstrs(self.commonStrings.EXCEPTION_LABEL) + J.jstrs(self.ACTION_AS_STRING_@NODE_ID@_pGD@NODE_ID@GDNode)), self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    
    func processGDGameLayer_3(gameLayer, x, y):
        var gdObject = gameLayer.gdObject
        processGDObject_3(gdObject, x, y)
        if JThrowable.any_pending and JThrowable.pending != null: return
    
    func processGDObject_3(gdObject, x, y):
        JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
        return

</xsl:text></xsl:with-param></xsl:call-template>
</xsl:template>
<xsl:template name="emit-module">
  <xsl:param name="src"/>
  <xsl:choose>
    <xsl:when test="contains($src,'@NODE_ID@')">
      <xsl:value-of select="substring-before($src,'@NODE_ID@')"/>
      <xsl:value-of select="number(substring(generate-id(),2)) - 65536"/>
      <xsl:call-template name="emit-module">
        <xsl:with-param name="src" select="substring-after($src,'@NODE_ID@')"/>
      </xsl:call-template>
    </xsl:when>
    <xsl:otherwise><xsl:value-of select="$src"/></xsl:otherwise>
  </xsl:choose>
</xsl:template>
</xsl:stylesheet>
