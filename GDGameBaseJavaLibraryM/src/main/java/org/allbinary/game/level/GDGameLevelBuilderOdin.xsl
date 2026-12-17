<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
<xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/case.xsl"/>
<xsl:output method="text"/>
<xsl:template match="/game">
<xsl:for-each select="layouts">
  <xsl:if test="position() - 1 = <GD_CURRENT_INDEX>">
    <xsl:variable name="layoutIndex" select="position() - 1"/>
    <xsl:variable name="layoutName">
      <xsl:call-template name="camelcase"><xsl:with-param name="text" select="translate(name, '_', ' ')"/></xsl:call-template>
    </xsl:variable>
    <xsl:variable name="className" select="translate($layoutName, ' ', '')"/>
<xsl:text>/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2011 AllBinary
 * 
 * By agreeing to this license you and any business entity you represent are
 * legally bound to the AllBinary Open License Version 1 legal agreement.
 * 
 * You may obtain the AllBinary Open License Version 1 legal agreement from
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository.
 * 
 * Created By: Travis Berthelot
 *  
 */
// Generated Code Do Not Modify
package allbinary
// jpackage org.allbinary.game.level
// jimport java.io.ByteArrayInputStream
// jimport java.io.InputStream
// jimport java.util.Arrays
// jimport javax.microedition.lcdui.Image
// jimport javax.microedition.lcdui.game.TiledLayer
// jimport org.allbinary.J2MEUtil
// jimport org.allbinary.game.ai.ArtificialIntelligenceInterfaceFactoryInterfaceFactory
// jimport org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>LayoutUtil
// jimport org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>GDObjectsFactory
// jimport org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>SpecialAnimationResources
// jimport org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>SpecialAnimationGlobals
// jimport org.allbinary.game.canvas.GDGameGlobals
// jimport org.allbinary.game.configuration.feature.Features
// jimport org.allbinary.game.layer.AllBinaryGameLayerManager
// jimport org.allbinary.game.layer.AllBinaryJ2METiledLayer
// jimport org.allbinary.game.layer.AllBinaryTiledLayer
// jimport org.allbinary.game.layer.GDCustomGameLayer
// jimport org.allbinary.game.layer.GDGameLayer
// jimport org.allbinary.game.layer.special.TempMapMovementBehavior
// jimport org.allbinary.game.layer.special.TempNoMapMovementBehavior
// jimport org.allbinary.game.layer.special.TempMovementBehaviorFactory
// jimport org.allbinary.game.layout.GDObject
// jimport org.allbinary.game.map.GDGeographicMap
// jimport org.allbinary.game.rand.MyRandomFactory
// jimport org.allbinary.game.gd.resource.GDResources
// jimport org.allbinary.game.gd.resource.GDLazyResources
// jimport org.allbinary.game.view.StaticTileLayerIntoPositionViewPosition
// jimport org.allbinary.graphics.color.BasicColor
// jimport org.allbinary.graphics.color.BasicColorFactory
// jimport org.allbinary.graphics.displayable.DisplayInfoSingleton
// jimport org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
// jimport org.allbinary.graphics.displayable.event.DisplayChangeEvent
// jimport org.allbinary.graphics.displayable.event.DisplayChangeEventHandler
// jimport org.allbinary.graphics.displayable.event.DisplayChangeEventListener
// jimport org.allbinary.image.ImageCache
// jimport org.allbinary.image.ImageCacheFactory
// jimport org.allbinary.layer.AllBinaryLayer
// jimport org.allbinary.layer.LayerInterfaceFactory
// jimport org.allbinary.layer.LayerInterfaceVisitor
// jimport org.allbinary.string.CommonSeps
// jimport org.allbinary.string.CommonStrings
// jimport org.allbinary.logic.string.StringMaker
// jimport org.allbinary.logic.util.event.AllBinaryEventObject
// jimport org.allbinary.logic.communication.log.LogUtil
// jimport org.allbinary.logic.system.PlatformAssetManager
// jimport org.allbinary.media.graphics.geography.map.BasicGeographicMap
// jimport org.allbinary.media.graphics.geography.map.BasicGeographicMapUtil
// jimport org.allbinary.media.graphics.geography.map.BasicGeographicMapCellPositionFactory
// jimport org.allbinary.media.graphics.geography.map.GeographicMapCellPosition
// jimport org.allbinary.media.graphics.geography.map.GeographicMapCompositeInterface
// jimport org.allbinary.media.graphics.geography.map.GeographicMapInterface
// jimport org.allbinary.media.graphics.geography.map.platform.TileSetToGeographicMapUtil
// jimport org.allbinary.util.ArrayUtil
// jimport org.allbinary.util.BasicArrayList
// jimport org.allbinary.util.BasicArrayListD
// jimport org.mapeditor.loader.TiledMapLoaderFromJSONFactory
// jimport org.mapeditor.core.TileLayer
// jimport org.mapeditor.core.TileSet
// jimport org.mapeditor.core.TiledMap
// jimport org.mapeditor.io.GDJSONMapReader
// jimport org.mapeditor.io.TiledJSONUtil
// jimport org.allbinary.util.ABHashtable
// jimport org.allbinary.AndroidUtil
// jimport org.allbinary.game.layout.GDConfig

// jclass GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder extends Object implements LayerInterfaceVisitor
// jfield GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder logUtil commonStrings commonSeps COLORS gdResources layerManager generatedWidth generatedHeight
GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder__sinit: i64 = 0;
GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder__clinit :: proc() -&gt; i64 {
    if GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder__sinit != 0 { return 0; }
    GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder__sinit = 1;
    Object__clinit();
    return 0;
}
GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder__initFields :: proc(this: i64) -&gt; i64 {
    GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder__uset_logUtil(this, LogUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder__uset_commonStrings(this, CommonStrings__s_getInstance_0());
    if jexc != 0 { return 0; }
    GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder__uset_commonSeps(this, CommonSeps__s_getInstance_0());
    if jexc != 0 { return 0; }
    GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder__uset_COLORS(this, jr_arrayOf([]i64{jgetf_RED(BasicColorFactory__s_getInstance_0()), jgetf_GREEN(BasicColorFactory__s_getInstance_0())}));
    if jexc != 0 { return 0; }
    GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder__uset_gdResources(this, GDResources__s_getInstance_0());
    if jexc != 0 { return 0; }
    return 0;
}
GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder__init_1 :: proc(this: i64, p_layerManager: i64) -&gt; i64 {
    l_layerManager: i64 = p_layerManager;
    Object__init_0(this);
    if jexc != 0 { return 0; }
    GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder__initFields(this);
        GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder__uset_layerManager(this, l_layerManager);
    return 0;
}
GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder__new_1 :: proc(p_layerManager: i64) -&gt; i64 {
    GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder__clinit();
    this := jnew(jcid_GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder, jsize_GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder);
    GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder__init_1(this, p_layerManager);
    if jexc != 0 { return 0; }
    return this;
}
GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder__m_init_0 :: proc(this: i64) -&gt; i64 {
        l_scale: i64 = jgetf_scale(GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>LayoutUtil__s_getInstance_0());
        if jexc != 0 { return 0; }
        l_scaleLayout: i64 = </xsl:text><xsl:value-of select="1 + number(contains(name,'Scaled'))"/><xsl:text>;
</xsl:text>
<xsl:choose><xsl:when test="$layoutIndex = 0"><xsl:text>        l_scaleTouchButtons: i64 = jd(1.0);
</xsl:text></xsl:when><xsl:otherwise><xsl:text>        l_scaleTouchButtons: i64 = jm_getGameScale_3(GDConfig__s_getInstance_0(), jd(</xsl:text><xsl:value-of select="translate(/game/properties/scale/android,'fF','')"/><xsl:text>), jd(</xsl:text><xsl:value-of select="translate(/game/properties/scale/html,'fF','')"/><xsl:text>), jd(</xsl:text><xsl:value-of select="translate(/game/properties/scale/j2se,'fF','')"/><xsl:text>));
        if jexc != 0 { return 0; }
</xsl:text></xsl:otherwise></xsl:choose>
<xsl:text>        l_layerInterfaceFactory: i64 = LayerInterfaceFactory__s_getInstance_0();
        if jexc != 0 { return 0; }
        jm_init_0(l_layerInterfaceFactory);
        if jexc != 0 { return 0; }
        jsetf_movementBehavior(TempMovementBehaviorFactory__s_getInstance_0(), TempNoMapMovementBehavior__s_getInstance_0());
        if jexc != 0 { return 0; }
        l_artificialIntelligenceInterfaceFactoryInterfaceFactory: i64 = ArtificialIntelligenceInterfaceFactoryInterfaceFactory__s_getInstance_0();
        if jexc != 0 { return 0; }
        jm_clear_0(l_artificialIntelligenceInterfaceFactoryInterfaceFactory);
        if jexc != 0 { return 0; }
    return 0;
}
GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder__m_build_0 :: proc(this: i64) -&gt; i64 {
        jm_init_0(this);
        if jexc != 0 { return 0; }
    return 0;
}
GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder__m_visit_1 :: proc(this: i64, p_layerInterface: i64) -&gt; i64 {
    l_layerInterface: i64 = p_layerInterface;
        jm_setVisible_1(l_layerInterface, 1);
        if jexc != 0 { return 0; }
        jm_append_1(GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder__uget_layerManager(this), l_layerInterface);
        if jexc != 0 { return 0; }
    return 0;
}

</xsl:text>
</xsl:if></xsl:for-each>
</xsl:template>
</xsl:stylesheet>
