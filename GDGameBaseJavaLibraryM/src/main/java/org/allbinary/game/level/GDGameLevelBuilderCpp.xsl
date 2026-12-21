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
<xsl:param name="GD_FILE_NAME"/>
<xsl:param name="GD_DURATION"/>
<xsl:variable name="instance" select="number($GD_CREATE_INSTANCE_INDEX)"/>
<xsl:variable name="external" select="number($GD_EXTERNAL_LAYOUT_INDEX)"/>
<xsl:template match="/">
<xsl:choose>
<xsl:when test="$index=0">
<xsl:call-template name="part0"/>
<xsl:call-template name="part12087"/>
</xsl:when>
<xsl:when test="$index=1">
<xsl:call-template name="part16285"/>
<xsl:call-template name="part28396"/>
</xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene or node partition</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="part0">
<xsl:text>/*
                * 
                *  AllBinary Open License Version 1
                *  Copyright (c) 2011 AllBinary
                *  
                *  By agreeing to this license you and any business entity you represent are
                *  legally bound to the AllBinary Open License Version 1 legal agreement.
                *  
                *  You may obtain the AllBinary Open License Version 1 legal agreement from
                *  AllBinary or the root directory of AllBinary's AllBinary Platform repository.
                *  
                *  Created By: Travis Berthelot  
        */
        
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_LEVEL_GDGAMEPHASE1LEVELBUILDER_H
        #define ORG_ALLBINARY_GAME_LEVEL_GDGAMEPHASE1LEVELBUILDER_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include &lt;vector&gt;
        
            #include &lt;cstdint&gt;
            #include &lt;memory&gt;
            #include &lt;string&gt;
            #include "java/lang/String.h"
        
            #include "java/lang/Object.h"
        
            #include "java/lang/Exception.h"
        
#include &lt;java/io/ByteArrayInputStream.h&gt;
#include &lt;java/io/InputStream.h&gt;
#include &lt;java/util/Arrays.h&gt;



class ArtificialIntelligenceInterfaceFactoryInterfaceFactory;
class GD0LayoutUtil;





class AllBinaryGameLayerManager;





class TempNoMapMovementBehavior;
class TempMovementBehaviorFactory;



class GDResources;


class BasicColor;
class BasicColorFactory;







class AllBinaryLayer;
class LayerInterfaceFactory;
#include &lt;org/allbinary/layer/LayerInterfaceVisitor.h&gt;
class CommonSeps;
class CommonStrings;


class LogUtil;




































                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        
                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        
class GDGame</xsl:text><xsl:value-of select="translate(/game/layouts[1]/name,' ','')"/><xsl:text>LevelBuilder
            : public virtual Object
            , public virtual LayerInterfaceVisitor {

    /*protected*/ public: LogUtil* logUtil;

    private: CommonStrings* commonStrings;

    private: CommonSeps* commonSeps;

    private: std::vector&lt;BasicColor*&gt; COLORS;

    private: GDResources* gdResources;

    private: AllBinaryGameLayerManager* layerManager = {};

    private: int32_t generatedWidth= 0;

    private: int32_t generatedHeight= 0;

public: GDGame</xsl:text><xsl:value-of select="translate(/game/layouts[1]/name,' ','')"/><xsl:text>LevelBuilder(AllBinaryGameLayerManager* layerManager);

                //@Throws(Exception.constructor)
            
    public: void init();

                //@Throws(Exception.constructor)
            
    public: void build();

                //@Throws(Exception.constructor)
            
    public: void visit(AllBinaryLayer* layerInterface);

};

            


        #endif //ORG_ALLBINARY_GAME_LEVEL_GDGAMEPHASE1LEVELBUILDER_H

        
        #if defined(JAVA_COMPLETE_TYPES) &amp;&amp; !defined(ORG_ALLBINARY_GAME_LEVEL_GDGAMEPHASE1LEVELBUILDER_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_LEVEL_GDGAMEPHASE1LEVELBUILDER_H_COMPLETE
        #if __has_include(&lt;java/io/ByteArrayInputStream.h&gt;)
#include &lt;java/io/ByteArrayInputStream.h&gt;
#endif
#if __has_include(&lt;java/io/InputStream.h&gt;)
#include &lt;java/io/InputStream.h&gt;
#endif
#if __has_include(&lt;java/util/Arrays.h&gt;)
#include &lt;java/util/Arrays.h&gt;
#endif



#if __has_include(&lt;org/allbinary/game/ai/ArtificialIntelligenceInterfaceFactoryInterfaceFactory.h&gt;)
#include &lt;org/allbinary/game/ai/ArtificialIntelligenceInterfaceFactoryInterfaceFactory.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/GD0LayoutUtil.h&gt;)
#include &lt;org/allbinary/game/canvas/GD0LayoutUtil.h&gt;
#endif





#if __has_include(&lt;org/allbinary/game/layer/AllBinaryGameLayerManager.h&gt;)
#include &lt;org/allbinary/game/layer/AllBinaryGameLayerManager.h&gt;
#endif





#if __has_include(&lt;org/allbinary/game/layer/special/TempNoMapMovementBehavior.h&gt;)
#include &lt;org/allbinary/game/layer/special/TempNoMapMovementBehavior.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/layer/special/TempMovementBehaviorFactory.h&gt;)
#include &lt;org/allbinary/game/layer/special/TempMovementBehaviorFactory.h&gt;
#endif



#if __has_include(&lt;org/allbinary/game/gd/resource/GDResources.h&gt;)
#include &lt;org/allbinary/game/gd/resource/GDResources.h&gt;
#endif


#if __has_include(&lt;org/allbinary/graphics/color/BasicColor.h&gt;)
#include &lt;org/allbinary/graphics/color/BasicColor.h&gt;
#endif
#if __has_include(&lt;org/allbinary/graphics/color/BasicColorFactory.h&gt;)
#include &lt;org/allbinary/graphics/color/BasicColorFactory.h&gt;
#endif







#if __has_include(&lt;org/allbinary/layer/AllBinaryLayer.h&gt;)
#include &lt;org/allbinary/layer/AllBinaryLayer.h&gt;
#endif
#if __has_include(&lt;org/allbinary/layer/LayerInterfaceFactory.h&gt;)
#include &lt;org/allbinary/layer/LayerInterfaceFactory.h&gt;
#endif
#if __has_include(&lt;org/allbinary/layer/LayerInterfaceVisitor.h&gt;)
#include &lt;org/allbinary/layer/LayerInterfaceVisitor.h&gt;
#endif
#if __has_include(&lt;org/allbinary/string/CommonSeps.h&gt;)
#include &lt;org/allbinary/string/CommonSeps.h&gt;
#endif
#if __has_include(&lt;org/allbinary/string/CommonStrings.h&gt;)
#include &lt;org/allbinary/string/CommonStrings.h&gt;
#endif


#if __has_include(&lt;org/allbinary/logic/communication/log/LogUtil.h&gt;)
#include &lt;org/allbinary/logic/communication/log/LogUtil.h&gt;
#endif





















        #endif
//@@ABSOURCE@@
/*
                * 
                *  AllBinary Open License Version 1
                *  Copyright (c) 2011 AllBinary
                *  
                *  By agreeing to this license you and any business entity you represent are
                *  legally bound to the AllBinary Open License Version 1 legal agreement.
                *  
                *  You may obtain the AllBinary Open License Version 1 legal agreement from
                *  AllBinary or the root directory of AllBinary's AllBinary Platform repository.
                *  
                *  Created By: Travis Berthelot  
        */
        
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_LEVEL_GDGAMEPHASE1LEVELBUILDER_CPP
        #define ORG_ALLBINARY_GAME_LEVEL_GDGAMEPHASE1LEVELBUILDER_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/level/GDGame</xsl:text><xsl:value-of select="translate(/game/layouts[1]/name,' ','')"/><xsl:text>LevelBuilder.h"
        
#include &lt;org/allbinary/graphics/form/CommandCurrentSelectionForm.h&gt;
#include &lt;org/allbinary/graphics/form/ScrollSelectionForm.h&gt;
#include &lt;org/allbinary/game/layer/geographic/map/ImageMiniMapLayer.h&gt;
#include &lt;org/allbinary/game/resource/GDGameJ2MEResourceInitialization.h&gt;
#include &lt;org/allbinary/game/ag/layer/hud/basic/PlayerGameNotificationHud.h&gt;
#include &lt;org/allbinary/game/displayable/canvas/GamePerformanceInitUpdatePaintable.h&gt;
#include &lt;org/allbinary/game/init/GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization.h&gt;
#include &lt;org/allbinary/game/init/GDGameJ2MEAnimationInterfaceFactoryResourceInitialization.h&gt;
#include &lt;org/allbinary/game/init/GDGameResourceInitialization.h&gt;
#include &lt;org/allbinary/game/input/PlayerInput.h&gt;
#include &lt;org/allbinary/game/resource/GDGameJ2MEEarlyResourceInitialization.h&gt;
#include &lt;org/allbinary/logic/util/cache/KeylessBasicArrayListCache.h&gt;
#include &lt;org/allbinary/android/input/motion/button/TouchButtonAndroidResources.h&gt;
#include &lt;org/allbinary/game/configuration/InGameFeatures.h&gt;
#include &lt;org/allbinary/game/displayable/canvas/BaseGameBehavior.h&gt;
#include &lt;org/allbinary/game/init/GDGameStaticInitializerFactory.h&gt;
#include &lt;org/allbinary/game/input/KeyFactoryInitializer.h&gt;
#include &lt;org/allbinary/layer/AllBinaryLayer.h&gt;
#include &lt;org/allbinary/layer/AllBinaryLayerManager.h&gt;
#include &lt;org/allbinary/layer/LayerManagerLogging.h&gt;
#include &lt;org/allbinary/logic/system/security/licensing/AbeClientInformation.h&gt;
#include &lt;org/allbinary/logic/system/security/licensing/GDGameClientInformationInterfaceFactory.h&gt;
#include &lt;org/allbinary/media/audio/CompositeSound.h&gt;
#include &lt;org/allbinary/media/audio/GDGameSounds.h&gt;
#include &lt;org/allbinary/media/graphics/geography/map/GeographicMapCellHistoryProgress.h&gt;

            #include &lt;vector&gt;
        
            #include &lt;cstdint&gt;
            #include &lt;memory&gt;
            #include &lt;string&gt;
            #include "java/lang/String.h"

        
            #include "java/lang/Object.h"
        
            #include "java/lang/Exception.h"
        
#include &lt;java/io/ByteArrayInputStream.h&gt;

      
#include &lt;java/io/InputStream.h&gt;

      
#include &lt;java/util/Arrays.h&gt;

      
#include &lt;javax/microedition/lcdui/Image.h&gt;

      
#include &lt;javax/microedition/lcdui/game/TiledLayer.h&gt;

      
#include &lt;org/allbinary/J2MEUtil.h&gt;

      
#include &lt;org/allbinary/game/ai/ArtificialIntelligenceInterfaceFactoryInterfaceFactory.h&gt;

      
#include &lt;org/allbinary/game/canvas/GD0LayoutUtil.h&gt;

      
#include &lt;org/allbinary/game/canvas/GD0GDObjectsFactory.h&gt;

      
#include &lt;org/allbinary/game/canvas/GD0SpecialAnimationResources.h&gt;

      
#include &lt;org/allbinary/game/canvas/GD0SpecialAnimationGlobals.h&gt;

      
#include &lt;org/allbinary/game/canvas/GDGameGlobals.h&gt;

      
#include &lt;org/allbinary/game/configuration/feature/Features.h&gt;

      
#include &lt;org/allbinary/game/layer/AllBinaryGameLayerManager.h&gt;

      
#include &lt;org/allbinary/game/layer/AllBinaryJ2METiledLayer.h&gt;

      
#include &lt;org/allbinary/game/layer/AllBinaryTiledLayer.h&gt;

      
#include &lt;org/allbinary/game/layer/GDCustomGameLayer.h&gt;

      
#include &lt;org/allbinary/game/layer/GDGameLayer.h&gt;

      
#include &lt;org/allbinary/game/layer/special/TempMapMovementBehavior.h&gt;

      
#include &lt;org/allbinary/game/layer/special/TempNoMapMovementBehavior.h&gt;

      
#include &lt;org/allbinary/game/layer/special/TempMovementBehaviorFactory.h&gt;

      
#include &lt;org/allbinary/game/layout/GDObject.h&gt;

      
#include &lt;org/allbinary/game/map/GDGeographicMap.h&gt;

      
#include &lt;org/allbinary/game/rand/MyRandomFactory.h&gt;

      
#include &lt;org/allbinary/game/gd/resource/GDResources.h&gt;

      
#include &lt;org/allbinary/game/gd/resource/GDLazyResources.h&gt;

      
#include &lt;org/allbinary/game/view/StaticTileLayerIntoPositionViewPosition.h&gt;

      
#include &lt;org/allbinary/graphics/color/BasicColor.h&gt;

      
#include &lt;org/allbinary/graphics/color/BasicColorFactory.h&gt;

      
#include &lt;org/allbinary/graphics/displayable/DisplayInfoSingleton.h&gt;

      
#include &lt;org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton.h&gt;

      
#include &lt;org/allbinary/graphics/displayable/event/DisplayChangeEvent.h&gt;

      
#include &lt;org/allbinary/graphics/displayable/event/DisplayChangeEventHandler.h&gt;

      
#include &lt;org/allbinary/graphics/displayable/event/DisplayChangeEventListener.h&gt;

      
#include &lt;org/allbinary/image/ImageCache.h&gt;

      
#include &lt;org/allbinary/image/ImageCacheFactory.h&gt;

      
#include &lt;org/allbinary/layer/AllBinaryLayer.h&gt;

      
#include &lt;org/allbinary/layer/LayerInterfaceFactory.h&gt;

      
#include &lt;org/allbinary/layer/LayerInterfaceVisitor.h&gt;

      
#include &lt;org/allbinary/string/CommonSeps.h&gt;
</xsl:text>
</xsl:template>

<xsl:template name="part12087">
<xsl:text>
      
#include &lt;org/allbinary/string/CommonStrings.h&gt;

      
#include &lt;org/allbinary/logic/string/StringMaker.h&gt;

      
#include &lt;org/allbinary/logic/util/event/AllBinaryEventObject.h&gt;

      
#include &lt;org/allbinary/logic/communication/log/LogUtil.h&gt;

      
#include &lt;org/allbinary/logic/system/PlatformAssetManager.h&gt;

      
#include &lt;org/allbinary/media/graphics/geography/map/BasicGeographicMap.h&gt;

      
#include &lt;org/allbinary/media/graphics/geography/map/BasicGeographicMapUtil.h&gt;

      
#include &lt;org/allbinary/media/graphics/geography/map/BasicGeographicMapCellPositionFactory.h&gt;

      
#include &lt;org/allbinary/media/graphics/geography/map/GeographicMapCellPosition.h&gt;

      
#include &lt;org/allbinary/media/graphics/geography/map/GeographicMapCompositeInterface.h&gt;

      
#include &lt;org/allbinary/media/graphics/geography/map/GeographicMapInterface.h&gt;

      
#include &lt;org/allbinary/media/graphics/geography/map/platform/TileSetToGeographicMapUtil.h&gt;

      
#include &lt;org/allbinary/util/ArrayUtil.h&gt;

      
#include &lt;org/allbinary/util/BasicArrayList.h&gt;

      
#include &lt;org/allbinary/util/BasicArrayListD.h&gt;

      
#include &lt;org/mapeditor/loader/TiledMapLoaderFromJSONFactory.h&gt;

      
#include &lt;org/mapeditor/core/TileLayer.h&gt;

      
#include &lt;org/mapeditor/core/TileSet.h&gt;

      
#include &lt;org/mapeditor/core/TiledMap.h&gt;

      
#include &lt;org/mapeditor/io/GDJSONMapReader.h&gt;

      
#include &lt;org/mapeditor/io/TiledJSONUtil.h&gt;

      
#include &lt;org/allbinary/util/ABHashtable.h&gt;

      
#include &lt;org/allbinary/AndroidUtil.h&gt;

      
#include &lt;org/allbinary/game/layout/GDConfig.h&gt;

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        

GDGame</xsl:text><xsl:value-of select="translate(/game/layouts[1]/name,' ','')"/><xsl:text>LevelBuilder::GDGame</xsl:text><xsl:value-of select="translate(/game/layouts[1]/name,' ','')"/><xsl:text>LevelBuilder(AllBinaryGameLayerManager* layerManager) : logUtil(LogUtil::getInstance()), commonStrings(CommonStrings::getInstance()), commonSeps(CommonSeps::getInstance()), COLORS(
                                                        {
                                                            BasicColorFactory::getInstance()-&gt;RED,BasicColorFactory::getInstance()-&gt;GREEN
                                                        }), gdResources(GDResources::getInstance()){
this-&gt;layerManager= layerManager;
    
}


                //@Throws(Exception.constructor)
            
    auto GDGame</xsl:text><xsl:value-of select="translate(/game/layouts[1]/name,' ','')"/><xsl:text>LevelBuilder::init() -&gt; void{

    float scale = GD0LayoutUtil::getInstance()-&gt;scale;;
    

    int32_t scaleLayout = 1;;
    

    float scaleTouchButtons = 1.0;;
    

    LayerInterfaceFactory* layerInterfaceFactory = LayerInterfaceFactory::getInstance();;
    
layerInterfaceFactory-&gt;init();
    
TempMovementBehaviorFactory::getInstance()-&gt;movementBehavior= TempNoMapMovementBehavior::getInstance();
    

    ArtificialIntelligenceInterfaceFactoryInterfaceFactory* artificialIntelligenceInterfaceFactoryInterfaceFactory = ArtificialIntelligenceInterfaceFactoryInterfaceFactory::getInstance();;
    
artificialIntelligenceInterfaceFactoryInterfaceFactory-&gt;clear();
    
}


                //@Throws(Exception.constructor)
            
    auto GDGame</xsl:text><xsl:value-of select="translate(/game/layouts[1]/name,' ','')"/><xsl:text>LevelBuilder::build() -&gt; void{
this-&gt;init();
    
}


                //@Throws(Exception.constructor)
            
    auto GDGame</xsl:text><xsl:value-of select="translate(/game/layouts[1]/name,' ','')"/><xsl:text>LevelBuilder::visit(AllBinaryLayer* layerInterface) -&gt; void{
layerInterface-&gt;setVisible(true);
    
this-&gt;layerManager-&gt;append(layerInterface);
    
}




        #endif //ORG_ALLBINARY_GAME_LEVEL_GDGAMEPHASE1LEVELBUILDER_CPP</xsl:text>
</xsl:template>

<xsl:template name="part16285">
<xsl:text>/*
                * 
                *  AllBinary Open License Version 1
                *  Copyright (c) 2011 AllBinary
                *  
                *  By agreeing to this license you and any business entity you represent are
                *  legally bound to the AllBinary Open License Version 1 legal agreement.
                *  
                *  You may obtain the AllBinary Open License Version 1 legal agreement from
                *  AllBinary or the root directory of AllBinary's AllBinary Platform repository.
                *  
                *  Created By: Travis Berthelot  
        */
        
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_LEVEL_GDGAMETITLELEVELBUILDER_H
        #define ORG_ALLBINARY_GAME_LEVEL_GDGAMETITLELEVELBUILDER_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include &lt;vector&gt;
        
            #include &lt;cstdint&gt;
            #include &lt;memory&gt;
            #include &lt;string&gt;
            #include "java/lang/String.h"
        
            #include "java/lang/Object.h"
        
            #include "java/lang/Exception.h"
        
#include &lt;java/io/ByteArrayInputStream.h&gt;
#include &lt;java/io/InputStream.h&gt;
#include &lt;java/util/Arrays.h&gt;



class ArtificialIntelligenceInterfaceFactoryInterfaceFactory;
class GD1LayoutUtil;





class AllBinaryGameLayerManager;





class TempNoMapMovementBehavior;
class TempMovementBehaviorFactory;



class GDResources;


class BasicColor;
class BasicColorFactory;







class AllBinaryLayer;
class LayerInterfaceFactory;
#include &lt;org/allbinary/layer/LayerInterfaceVisitor.h&gt;
class CommonSeps;
class CommonStrings;


class LogUtil;



















class GDConfig;
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        
                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        
class GDGameTitleLevelBuilder
            : public virtual Object
            , public virtual LayerInterfaceVisitor {

    /*protected*/ public: LogUtil* logUtil;

    private: CommonStrings* commonStrings;

    private: CommonSeps* commonSeps;

    private: std::vector&lt;BasicColor*&gt; COLORS;

    private: GDResources* gdResources;

    private: AllBinaryGameLayerManager* layerManager = {};

    private: int32_t generatedWidth= 0;

    private: int32_t generatedHeight= 0;

public: GDGameTitleLevelBuilder(AllBinaryGameLayerManager* layerManager);

                //@Throws(Exception.constructor)
            
    public: void init();

                //@Throws(Exception.constructor)
            
    public: void build();

                //@Throws(Exception.constructor)
            
    public: void visit(AllBinaryLayer* layerInterface);

};

            


        #endif //ORG_ALLBINARY_GAME_LEVEL_GDGAMETITLELEVELBUILDER_H

        
        #if defined(JAVA_COMPLETE_TYPES) &amp;&amp; !defined(ORG_ALLBINARY_GAME_LEVEL_GDGAMETITLELEVELBUILDER_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_LEVEL_GDGAMETITLELEVELBUILDER_H_COMPLETE
        #if __has_include(&lt;java/io/ByteArrayInputStream.h&gt;)
#include &lt;java/io/ByteArrayInputStream.h&gt;
#endif
#if __has_include(&lt;java/io/InputStream.h&gt;)
#include &lt;java/io/InputStream.h&gt;
#endif
#if __has_include(&lt;java/util/Arrays.h&gt;)
#include &lt;java/util/Arrays.h&gt;
#endif



#if __has_include(&lt;org/allbinary/game/ai/ArtificialIntelligenceInterfaceFactoryInterfaceFactory.h&gt;)
#include &lt;org/allbinary/game/ai/ArtificialIntelligenceInterfaceFactoryInterfaceFactory.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/GD1LayoutUtil.h&gt;)
#include &lt;org/allbinary/game/canvas/GD1LayoutUtil.h&gt;
#endif





#if __has_include(&lt;org/allbinary/game/layer/AllBinaryGameLayerManager.h&gt;)
#include &lt;org/allbinary/game/layer/AllBinaryGameLayerManager.h&gt;
#endif





#if __has_include(&lt;org/allbinary/game/layer/special/TempNoMapMovementBehavior.h&gt;)
#include &lt;org/allbinary/game/layer/special/TempNoMapMovementBehavior.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/layer/special/TempMovementBehaviorFactory.h&gt;)
#include &lt;org/allbinary/game/layer/special/TempMovementBehaviorFactory.h&gt;
#endif



#if __has_include(&lt;org/allbinary/game/gd/resource/GDResources.h&gt;)
#include &lt;org/allbinary/game/gd/resource/GDResources.h&gt;
#endif


#if __has_include(&lt;org/allbinary/graphics/color/BasicColor.h&gt;)
#include &lt;org/allbinary/graphics/color/BasicColor.h&gt;
#endif
#if __has_include(&lt;org/allbinary/graphics/color/BasicColorFactory.h&gt;)
#include &lt;org/allbinary/graphics/color/BasicColorFactory.h&gt;
#endif







#if __has_include(&lt;org/allbinary/layer/AllBinaryLayer.h&gt;)
#include &lt;org/allbinary/layer/AllBinaryLayer.h&gt;
#endif
#if __has_include(&lt;org/allbinary/layer/LayerInterfaceFactory.h&gt;)
#include &lt;org/allbinary/layer/LayerInterfaceFactory.h&gt;
#endif
#if __has_include(&lt;org/allbinary/layer/LayerInterfaceVisitor.h&gt;)
#include &lt;org/allbinary/layer/LayerInterfaceVisitor.h&gt;
#endif
#if __has_include(&lt;org/allbinary/string/CommonSeps.h&gt;)
#include &lt;org/allbinary/string/CommonSeps.h&gt;
#endif
#if __has_include(&lt;org/allbinary/string/CommonStrings.h&gt;)
#include &lt;org/allbinary/string/CommonStrings.h&gt;
#endif


#if __has_include(&lt;org/allbinary/logic/communication/log/LogUtil.h&gt;)
#include &lt;org/allbinary/logic/communication/log/LogUtil.h&gt;
#endif



















#if __has_include(&lt;org/allbinary/game/layout/GDConfig.h&gt;)
#include &lt;org/allbinary/game/layout/GDConfig.h&gt;
#endif

        #endif
//@@ABSOURCE@@
/*
                * 
                *  AllBinary Open License Version 1
                *  Copyright (c) 2011 AllBinary
                *  
                *  By agreeing to this license you and any business entity you represent are
                *  legally bound to the AllBinary Open License Version 1 legal agreement.
                *  
                *  You may obtain the AllBinary Open License Version 1 legal agreement from
                *  AllBinary or the root directory of AllBinary's AllBinary Platform repository.
                *  
                *  Created By: Travis Berthelot  
        */
        
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_LEVEL_GDGAMETITLELEVELBUILDER_CPP
        #define ORG_ALLBINARY_GAME_LEVEL_GDGAMETITLELEVELBUILDER_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/level/GDGameTitleLevelBuilder.h"
        
#include &lt;org/allbinary/graphics/form/CommandCurrentSelectionForm.h&gt;
#include &lt;org/allbinary/graphics/form/ScrollSelectionForm.h&gt;
#include &lt;org/allbinary/game/layer/geographic/map/ImageMiniMapLayer.h&gt;
#include &lt;org/allbinary/game/resource/GDGameJ2MEResourceInitialization.h&gt;
#include &lt;org/allbinary/game/ag/layer/hud/basic/PlayerGameNotificationHud.h&gt;
#include &lt;org/allbinary/game/displayable/canvas/GamePerformanceInitUpdatePaintable.h&gt;
#include &lt;org/allbinary/game/init/GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization.h&gt;
#include &lt;org/allbinary/game/init/GDGameJ2MEAnimationInterfaceFactoryResourceInitialization.h&gt;
#include &lt;org/allbinary/game/init/GDGameResourceInitialization.h&gt;
#include &lt;org/allbinary/game/input/PlayerInput.h&gt;
#include &lt;org/allbinary/game/resource/GDGameJ2MEEarlyResourceInitialization.h&gt;
#include &lt;org/allbinary/logic/util/cache/KeylessBasicArrayListCache.h&gt;
#include &lt;org/allbinary/android/input/motion/button/TouchButtonAndroidResources.h&gt;
#include &lt;org/allbinary/game/configuration/InGameFeatures.h&gt;
#include &lt;org/allbinary/game/displayable/canvas/BaseGameBehavior.h&gt;
#include &lt;org/allbinary/game/init/GDGameStaticInitializerFactory.h&gt;
#include &lt;org/allbinary/game/input/KeyFactoryInitializer.h&gt;
#include &lt;org/allbinary/layer/AllBinaryLayer.h&gt;
#include &lt;org/allbinary/layer/AllBinaryLayerManager.h&gt;
#include &lt;org/allbinary/layer/LayerManagerLogging.h&gt;
#include &lt;org/allbinary/logic/system/security/licensing/AbeClientInformation.h&gt;
#include &lt;org/allbinary/logic/system/security/licensing/GDGameClientInformationInterfaceFactory.h&gt;
#include &lt;org/allbinary/media/audio/CompositeSound.h&gt;
#include &lt;org/allbinary/media/audio/GDGameSounds.h&gt;
#include &lt;org/allbinary/media/graphics/geography/map/GeographicMapCellHistoryProgress.h&gt;

            #include &lt;vector&gt;
        
            #include &lt;cstdint&gt;
            #include &lt;memory&gt;
            #include &lt;string&gt;
            #include "java/lang/String.h"

        
            #include "java/lang/Object.h"
        
            #include "java/lang/Exception.h"
        
#include &lt;java/io/ByteArrayInputStream.h&gt;

      
#include &lt;java/io/InputStream.h&gt;

      
#include &lt;java/util/Arrays.h&gt;

      
#include &lt;javax/microedition/lcdui/Image.h&gt;

      
#include &lt;javax/microedition/lcdui/game/TiledLayer.h&gt;

      
#include &lt;org/allbinary/J2MEUtil.h&gt;

      
#include &lt;org/allbinary/game/ai/ArtificialIntelligenceInterfaceFactoryInterfaceFactory.h&gt;

      
#include &lt;org/allbinary/game/canvas/GD1LayoutUtil.h&gt;

      
#include &lt;org/allbinary/game/canvas/GD1GDObjectsFactory.h&gt;

      
#include &lt;org/allbinary/game/canvas/GD1SpecialAnimationResources.h&gt;

      
#include &lt;org/allbinary/game/canvas/GD1SpecialAnimationGlobals.h&gt;

      
#include &lt;org/allbinary/game/canvas/GDGameGlobals.h&gt;

      
#include &lt;org/allbinary/game/configuration/feature/Features.h&gt;

      
#include &lt;org/allbinary/game/layer/AllBinaryGameLayerManager.h&gt;

      
#include &lt;org/allbinary/game/layer/AllBinaryJ2METiledLayer.h&gt;

      
#include &lt;org/allbinary/game/layer/AllBinaryTiledLayer.h&gt;

      
#include &lt;org/allbinary/game/layer/GDCustomGameLayer.h&gt;

      
#include &lt;org/allbinary/game/layer/GDGameLayer.h&gt;

      
#include &lt;org/allbinary/game/layer/special/TempMapMovementBehavior.h&gt;

      
#include &lt;org/allbinary/game/layer/special/TempNoMapMovementBehavior.h&gt;

      
#include &lt;org/allbinary/game/layer/special/TempMovementBehaviorFactory.h&gt;

      
#include &lt;org/allbinary/game/layout/GDObject.h&gt;

      
#include &lt;org/allbinary/game/map/GDGeographicMap.h&gt;

      
#include &lt;org/allbinary/game/rand/MyRandomFactory.h&gt;

      
#include &lt;org/allbinary/game/gd/resource/GDResources.h&gt;

      
#include &lt;org/allbinary/game/gd/resource/GDLazyResources.h&gt;

      
#include &lt;org/allbinary/game/view/StaticTileLayerIntoPositionViewPosition.h&gt;

      
#include &lt;org/allbinary/graphics/color/BasicColor.h&gt;

      
#include &lt;org/allbinary/graphics/color/BasicColorFactory.h&gt;

      
#include &lt;org/allbinary/graphics/displayable/DisplayInfoSingleton.h&gt;

      
#include &lt;org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton.h&gt;

      
#include &lt;org/allbinary/graphics/displayable/event/DisplayChangeEvent.h&gt;

      
#include &lt;org/allbinary/graphics/displayable/event/DisplayChangeEventHandler.h&gt;

      
#include &lt;org/allbinary/graphics/displayable/event/DisplayChangeEventListener.h&gt;

      
#include &lt;org/allbinary/image/ImageCache.h&gt;

      
#include &lt;org/allbinary/image/ImageCacheFactory.h&gt;

      
#include &lt;org/allbinary/layer/AllBinaryLayer.h&gt;

      
#include &lt;org/allbinary/layer/LayerInterfaceFactory.h&gt;

      
#include &lt;org/allbinary/layer/LayerInterfaceVisitor.h&gt;

      
#include &lt;org/allbinary/string/CommonSeps.h&gt;

      
#include &lt;org/allbinary/string/CommonStrings.h&gt;

      
#include &lt;org/allbinary/logic/string/StringMaker.h&gt;
</xsl:text>
</xsl:template>

<xsl:template name="part28396">
<xsl:text>
      
#include &lt;org/allbinary/logic/util/event/AllBinaryEventObject.h&gt;

      
#include &lt;org/allbinary/logic/communication/log/LogUtil.h&gt;

      
#include &lt;org/allbinary/logic/system/PlatformAssetManager.h&gt;

      
#include &lt;org/allbinary/media/graphics/geography/map/BasicGeographicMap.h&gt;

      
#include &lt;org/allbinary/media/graphics/geography/map/BasicGeographicMapUtil.h&gt;

      
#include &lt;org/allbinary/media/graphics/geography/map/BasicGeographicMapCellPositionFactory.h&gt;

      
#include &lt;org/allbinary/media/graphics/geography/map/GeographicMapCellPosition.h&gt;

      
#include &lt;org/allbinary/media/graphics/geography/map/GeographicMapCompositeInterface.h&gt;

      
#include &lt;org/allbinary/media/graphics/geography/map/GeographicMapInterface.h&gt;

      
#include &lt;org/allbinary/media/graphics/geography/map/platform/TileSetToGeographicMapUtil.h&gt;

      
#include &lt;org/allbinary/util/ArrayUtil.h&gt;

      
#include &lt;org/allbinary/util/BasicArrayList.h&gt;

      
#include &lt;org/allbinary/util/BasicArrayListD.h&gt;

      
#include &lt;org/mapeditor/loader/TiledMapLoaderFromJSONFactory.h&gt;

      
#include &lt;org/mapeditor/core/TileLayer.h&gt;

      
#include &lt;org/mapeditor/core/TileSet.h&gt;

      
#include &lt;org/mapeditor/core/TiledMap.h&gt;

      
#include &lt;org/mapeditor/io/GDJSONMapReader.h&gt;

      
#include &lt;org/mapeditor/io/TiledJSONUtil.h&gt;

      
#include &lt;org/allbinary/util/ABHashtable.h&gt;

      
#include &lt;org/allbinary/AndroidUtil.h&gt;

      
#include &lt;org/allbinary/game/layout/GDConfig.h&gt;

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        

GDGameTitleLevelBuilder::GDGameTitleLevelBuilder(AllBinaryGameLayerManager* layerManager) : logUtil(LogUtil::getInstance()), commonStrings(CommonStrings::getInstance()), commonSeps(CommonSeps::getInstance()), COLORS(
                                                        {
                                                            BasicColorFactory::getInstance()-&gt;RED,BasicColorFactory::getInstance()-&gt;GREEN
                                                        }), gdResources(GDResources::getInstance()){
this-&gt;layerManager= layerManager;
    
}


                //@Throws(Exception.constructor)
            
    auto GDGameTitleLevelBuilder::init() -&gt; void{

    float scale = GD1LayoutUtil::getInstance()-&gt;scale;;
    

    int32_t scaleLayout = 1;;
    

    float scaleTouchButtons = GDConfig::getInstance()-&gt;getGameScale(1.0, 1.0, 1.0);;
    

    LayerInterfaceFactory* layerInterfaceFactory = LayerInterfaceFactory::getInstance();;
    
layerInterfaceFactory-&gt;init();
    
TempMovementBehaviorFactory::getInstance()-&gt;movementBehavior= TempNoMapMovementBehavior::getInstance();
    

    ArtificialIntelligenceInterfaceFactoryInterfaceFactory* artificialIntelligenceInterfaceFactoryInterfaceFactory = ArtificialIntelligenceInterfaceFactoryInterfaceFactory::getInstance();;
    
artificialIntelligenceInterfaceFactoryInterfaceFactory-&gt;clear();
    
}


                //@Throws(Exception.constructor)
            
    auto GDGameTitleLevelBuilder::build() -&gt; void{
this-&gt;init();
    
}


                //@Throws(Exception.constructor)
            
    auto GDGameTitleLevelBuilder::visit(AllBinaryLayer* layerInterface) -&gt; void{
layerInterface-&gt;setVisible(true);
    
this-&gt;layerManager-&gt;append(layerInterface);
    
}




        #endif //ORG_ALLBINARY_GAME_LEVEL_GDGAMETITLELEVELBUILDER_CPP</xsl:text>
</xsl:template>
</xsl:stylesheet>
