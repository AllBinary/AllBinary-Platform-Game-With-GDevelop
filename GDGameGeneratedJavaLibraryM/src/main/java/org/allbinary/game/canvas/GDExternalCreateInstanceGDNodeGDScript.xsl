<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:param name="GD_CURRENT_INDEX" select="0"/>
<xsl:param name="GD_CREATE_INSTANCE_INDEX" select="0"/>
<xsl:param name="GD_EXTERNAL_LAYOUT_INDEX" select="0"/>
<xsl:template match="/game">
<xsl:variable name="index" select="number($GD_CURRENT_INDEX)"/>
<xsl:variable name="instance" select="number($GD_CREATE_INSTANCE_INDEX)"/>
<xsl:variable name="external" select="number($GD_EXTERNAL_LAYOUT_INDEX)"/>
<xsl:variable name="scene" select="layouts[position()=$index+1]"/>
<xsl:variable name="externals" select="externalLayouts[associatedLayout=$scene/name]"/>
<xsl:for-each select="$externals[last()]/instances[position()=$instance+1]">
<xsl:variable name="z"><xsl:choose>
<xsl:when test="contains(layer,'Below') or contains(layer,'touch')"><xsl:value-of select="zOrder"/></xsl:when>
<xsl:when test="not(string(layer)) or contains(layer,'Base Layer')"><xsl:value-of select="zOrder+200"/></xsl:when>
<xsl:when test="contains(layer,'Above')"><xsl:value-of select="zOrder+400"/></xsl:when>
<xsl:when test="contains(layer,'Overlay') or contains(layer,'UI') or contains(layer,'gui')"><xsl:value-of select="zOrder+600"/></xsl:when>
<xsl:when test="contains(layer,'Top')"><xsl:value-of select="zOrder+800"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unknown instance layer</xsl:message></xsl:otherwise>
</xsl:choose></xsl:variable>
<xsl:text># Generated Code Do Not Modify
# package org.allbinary.game.canvas
class_name GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameExternal</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance
extends JObject

const jinterfaces_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameExternal</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance = " "
const jclassname_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameExternal</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance = "org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameExternal</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance"
var logUtil = null
var commonStrings_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameExternal</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance = null
var stringUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameExternal</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance = null
var nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameExternal</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance = null
var arrayUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameExternal</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance = null
var gdUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameExternal</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance = null
var gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameExternal</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance = null
var globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameExternal</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance = null
var gdObjectsFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameExternal</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance = null
static var instance = null
static func jget_instance():
    jclinit_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameExternal</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance()
    return instance
static func jset_instance(value):
    jclinit_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameExternal</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance()
    instance = value
    return value

static var jclinitstate_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameExternal</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance = false
static func jclinit_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameExternal</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance():
    if jclinitstate_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameExternal</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance:
        return
    jclinitstate_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameExternal</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance = true
    instance = NullUtil.getInstance_0().NULL_OBJECT

func jfields_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameExternal</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance():
    self.logUtil = LogUtil.getInstance_0()
    self.commonStrings_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameExternal</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance = CommonStrings.getInstance_0()
    self.stringUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameExternal</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance = StringUtil.getInstance_0()
    self.nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameExternal</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance = NullUtil.getInstance_0()
    self.arrayUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameExternal</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance = ArrayUtil.getInstance_0()
    self.gdUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameExternal</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance = GDUtil.getInstance_0()
    self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameExternal</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance = GDGameGlobals.getInstance_0()
    self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameExternal</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance_0()
    self.gdObjectsFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameExternal</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.getInstance_0()
    return self

static func getInstance_0():
    jclinit_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameExternal</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance()
    if J.jsame(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameExternal</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance.instance, NullUtil.getInstance_0().NULL_OBJECT):
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameExternal</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance.instance = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameExternal</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance.new().jinit_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameExternal</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameExternal</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance.instance

func jinit_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameExternal</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance_0():
    jclinit_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameExternal</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance()
    super.jinit_JObject_0()
    self.jfields_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameExternal</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance()
    pass
    return self

func init_2(imageResources, resources):
    while true:
        var scale = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutUtil.getInstance_0().scale
        if JThrowable.any_pending and JThrowable.pending != null: break
        var scaleLayout = 1
        var scaleTouchButtons = </xsl:text><xsl:choose><xsl:when test="$index=1"><xsl:text>GDConfig.getInstance_0().getGameScale_3(</xsl:text><xsl:value-of select="translate(/game/properties/scale/android,'fF','')"/><xsl:text>, </xsl:text><xsl:value-of select="translate(/game/properties/scale/html,'fF','')"/><xsl:text>, </xsl:text><xsl:value-of select="translate(/game/properties/scale/j2se,'fF','')"/><xsl:text>)
        if JThrowable.any_pending and JThrowable.pending != null: break</xsl:text></xsl:when><xsl:otherwise>1.0</xsl:otherwise></xsl:choose><xsl:text>
        var baseLayerScale = scale
        var abToGBUtil = ABToGBUtil.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var allBinaryGameLayerManager = abToGBUtil.allBinaryGameLayerManager
        if true:
</xsl:text><xsl:choose><xsl:when test="number(width)!=0 and number(height)!=0"><xsl:text>            var width = </xsl:text><xsl:value-of select="width"/><xsl:text>
            var height = </xsl:text><xsl:value-of select="height"/><xsl:text>
</xsl:text></xsl:when><xsl:otherwise><xsl:text>            var width = imageResources.</xsl:text><xsl:value-of select="name"/><xsl:text>Rectangle.getWidth_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            var height = imageResources.</xsl:text><xsl:value-of select="name"/><xsl:text>Rectangle.getHeight_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
</xsl:text></xsl:otherwise></xsl:choose><xsl:text>            var customScale = 1.0
            var tempX = J.jtofloat(</xsl:text><xsl:choose><xsl:when test="x &lt; 0 and floor(x)=x"><xsl:text>J.jtofloat(J.jint(</xsl:text><xsl:value-of select="x"/><xsl:text>))</xsl:text></xsl:when><xsl:otherwise><xsl:text></xsl:text><xsl:value-of select="format-number(x,'0.0######')"/><xsl:text></xsl:text></xsl:otherwise></xsl:choose><xsl:text> * baseLayerScale)
            var tempY = J.jtofloat(</xsl:text><xsl:choose><xsl:when test="y &lt; 0 and floor(y)=y"><xsl:text>J.jtofloat(J.jint(</xsl:text><xsl:value-of select="y"/><xsl:text>))</xsl:text></xsl:when><xsl:otherwise><xsl:text></xsl:text><xsl:value-of select="format-number(y,'0.0######')"/><xsl:text></xsl:text></xsl:otherwise></xsl:choose><xsl:text> * baseLayerScale)
            var </xsl:text><xsl:value-of select="name"/><xsl:text>X = J.jd2i(tempX)
            var </xsl:text><xsl:value-of select="name"/><xsl:text>Y = J.jd2i(tempY)
            if J.jsame(self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameExternal</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance.</xsl:text><xsl:value-of select="name"/><xsl:text>GDGameLayerList.objectArray, self.nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameExternal</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance.NULL_OBJECT_ARRAY):
                self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameExternal</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance.</xsl:text><xsl:value-of select="name"/><xsl:text>GDGameLayerList.ensureCapacity_1(1)
                if JThrowable.any_pending and JThrowable.pending != null: break
            if JThrowable.any_pending and JThrowable.pending != null: break
            var </xsl:text><xsl:value-of select="name"/><xsl:text> = self.gdObjectsFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameExternal</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance.</xsl:text><xsl:value-of select="name"/><xsl:text>GDObjectFactory.get_3(width, height, self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameExternal</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance.</xsl:text><xsl:value-of select="translate(name,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_OBJECT_NAME)
            if JThrowable.any_pending and JThrowable.pending != null: break
            </xsl:text><xsl:value-of select="name"/><xsl:text>.set_4(StringUtil.getInstance_0().EMPTY_STRING, </xsl:text><xsl:value-of select="name"/><xsl:text>X, </xsl:text><xsl:value-of select="name"/><xsl:text>Y, </xsl:text><xsl:value-of select="$z"/><xsl:text>)
            if JThrowable.any_pending and JThrowable.pending != null: break
            </xsl:text><xsl:value-of select="name"/><xsl:text>.customScale = customScale
            var index = self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameExternal</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance.</xsl:text><xsl:value-of select="name"/><xsl:text>GDGameLayerList.size_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            var stringBuilder = StringMaker.new().jinit_StringMaker_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            var </xsl:text><xsl:value-of select="name"/><xsl:text>GDGameLayer = resources.</xsl:text><xsl:value-of select="name"/><xsl:text>GDGameLayerFactory.create_6(</xsl:text><xsl:value-of select="$index"/><xsl:text>, J.d_toString_0(stringBuilder.append_1(self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameExternal</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance.</xsl:text><xsl:value-of select="translate(name,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_OBJECT_NAME).append_1(CommonSeps.getInstance_0().UNDERSCORE).appendint_1(index)), </xsl:text><xsl:value-of select="name"/><xsl:text>, scale, scale, GDConditionWithGroupActions.jget_NULL_GD_CONDITION_WITH_GROUP_ACTIONS())
            if JThrowable.any_pending and JThrowable.pending != null: break
            </xsl:text><xsl:value-of select="name"/><xsl:text>GDGameLayer.setAllBinaryGameLayerManager_1(allBinaryGameLayerManager)
            if JThrowable.any_pending and JThrowable.pending != null: break
            self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameExternal</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance.</xsl:text><xsl:value-of select="name"/><xsl:text>GDGameLayerList.add_1(</xsl:text><xsl:value-of select="name"/><xsl:text>GDGameLayer)
            if JThrowable.any_pending and JThrowable.pending != null: break
            self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameExternal</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance.</xsl:text><xsl:value-of select="name"/><xsl:text>GDInstanceGDGameLayerList.add_1(</xsl:text><xsl:value-of select="name"/><xsl:text>GDGameLayer)
            if JThrowable.any_pending and JThrowable.pending != null: break
            </xsl:text><xsl:value-of select="name"/><xsl:text>GDGameLayer.updateGDObject_1(self.gdUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameExternal</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance.globalsGameTickTimeDelayHelper.timeDelta)
            if JThrowable.any_pending and JThrowable.pending != null: break
            allBinaryGameLayerManager.insert_1(</xsl:text><xsl:value-of select="name"/><xsl:text>GDGameLayer)
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        self.logUtil.put_4(self.commonStrings_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameExternal</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance.EXCEPTION, self, self.commonStrings_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameExternal</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance.CONSTRUCTOR, e)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

</xsl:text></xsl:for-each>
</xsl:template>
</xsl:stylesheet>
