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
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDCustomGameLayerFactory</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>// Generated Code Do Not Modify
// package org.allbinary.game.layer

::GDCustomGameLayerFactory &lt;- class(::GDGameLayerFactory) {
    static jclassname = "GDCustomGameLayerFactory";
    static jpackage = "org.allbinary.game.layer";
    static jinterfaces = " ";
    primitiveDrawingAnimationFactory = null;
    width = 0;
    height = 0;

    function initFields_GDCustomGameLayerFactory() {
        ;
        ;
        ;
    }
    

    function jinit_GDCustomGameLayerFactory_10(primitiveDrawingAnimationFactory, gameLayerList, gameLayerDestroyedList, groupInterface, behaviorList, animationInterfaceFactoryInterfaceArray, proceduralAnimationInterfaceFactoryInterfaceArray, layerInfo, rectangleArrayOfArrays, animationBehaviorFactory) {
        ::GDGameLayerFactory.jinit_GDGameLayerFactory_10.call(this, gameLayerList, gameLayerDestroyedList, groupInterface, behaviorList, animationInterfaceFactoryInterfaceArray, proceduralAnimationInterfaceFactoryInterfaceArray, layerInfo, rectangleArrayOfArrays, animationBehaviorFactory, true);
        this.initFields_GDCustomGameLayerFactory();
        this.primitiveDrawingAnimationFactory = primitiveDrawingAnimationFactory;
        this.width = layerInfo.getWidth_0();
        this.height = layerInfo.getHeight_0();
        return this;
    }
    

    function create_6(layoutIndex, name, gdObject, scaleX, scaleY, collidableBehavior) {
        if (!::jcall(name, "startsWith_1", gdObject.name)) {
            local stringUtil = ::StringUtil.getInstance_0();
            this.logUtil.put_4(::jcall(::StringMaker().jinit_StringMaker_0().append_1(name).append_1(" 0GDObject name: ").append_1(gdObject.name).append_1(" animationInterfaceFactoryInterfaceArray size: ").appendint_1(this.animationInterfaceFactoryInterfaceArray.len()).append_1(" animationInterfaceFactoryInterfaceArray[0]: ").append_1(::jcall(stringUtil, "toString_1", this.animationInterfaceFactoryInterfaceArray[0])), "toString_0"), this, "create", ::Exception().jinit_Exception_0());
        }
        local gdObjectWidth = gdObject.Width_1(null);
        local gdObjectHeight = gdObject.Height_1(null);
        if ((((gdObjectWidth != 0) &amp;&amp; (gdObjectHeight != 0)) &amp;&amp; (((this.width != gdObjectWidth) || (this.height != gdObjectHeight))))) {
            this.layerInfo.setWidth_1(gdObjectWidth);
            this.layerInfo.setHeight_1(gdObjectHeight);
        } else {
            this.layerInfo.setWidth_1(this.width);
            this.layerInfo.setHeight_1(this.height);
        }
        local rectangle = this.init_3(gdObject, scaleX, scaleY);
        local gameLayer = ::GDCustomGameLayer().jinit_GDCustomGameLayer_15(layoutIndex, this.primitiveDrawingAnimationFactory.getInstance_1(0), this.gameLayerList, this.gameLayerDestroyedList, this.behaviorList, ::RemoteInfo.staticGet_REMOTE_INFO(), this.groupInterface, name, this.animationInterfaceFactoryInterfaceArray, this.proceduralAnimationInterfaceFactoryInterfaceArray, rectangle, this.rectangleArrayOfArrays, gdObject, this.animationBehaviorFactory.create_0(), this.resetAnimationBehavior);
        if (gameLayer.hasCollisionMask_0()) {
            gameLayer.setCollidableInferface_1(::GDCustomMaskCollidableBehavior().jinit_GDCustomMaskCollidableBehavior_2(collidableBehavior, true));
        } else {
            gameLayer.setCollidableInferface_1(::GDCustomCollidableBehavior().jinit_GDCustomCollidableBehavior_2(collidableBehavior, true));
        }
        return gameLayer;
    }
    

    function init_3(gdObject, scaleX, scaleY) {
        gdObject.updateScale_2(scaleX, scaleY);
        local rectangle = ::Rectangle().jinit_Rectangle_3(::PointFactory.getInstance_0().ZERO_ZERO, ::jd2i((::jtofloat(::jtofloat(this.layerInfo.getWidth_0()) * scaleX))), ::jd2i((::jtofloat(::jtofloat(this.layerInfo.getHeight_0()) * scaleY))));
        return rectangle;
    }
}


</xsl:text>
</xsl:template>
</xsl:stylesheet>
