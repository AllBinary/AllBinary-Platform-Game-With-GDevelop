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
<xsl:call-template name="part0"/>
</xsl:template>

<xsl:template name="part0">
<xsl:text>/*objectsGroupsAsString=,
        */
        
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_GDGLOBALSGDOBJECTSFACTORY_H
        #define ORG_ALLBINARY_GAME_CANVAS_GDGLOBALSGDOBJECTSFACTORY_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include &lt;cstdint&gt;
            #include &lt;memory&gt;
            #include &lt;string&gt;
            #include "java/lang/String.h"
        
#include &lt;java/lang/JavaInnerConstruction.h&gt;

            #include "java/lang/Object.h"
        



class GDUtil;
class GDExtensionGDNodes;


class GDBehaviorUtil;
#include &lt;org/allbinary/game/layout/GDObject.h&gt;



class LogUtil;
class StringUtil;


class TsUtil;
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if !__has_include("org/allbinary/game/canvas/GDGameGlobals.h") &amp;&amp; __has_include("GDGameGlobals.h")
#include "GDGameGlobals.h"
#else
class GDGameGlobals;
#endif

                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        
class GDGlobalsGDObjectsFactory
            : public virtual Object
             {
public: class Enemy;

    private: static GDGlobalsGDObjectsFactory* instance_owner();
    private: static GDGlobalsGDObjectsFactory* instance;

    public: static GDGlobalsGDObjectsFactory* getInstanceOrCreate();

    public: static GDGlobalsGDObjectsFactory* getInstance();

    /*protected*/ public: LogUtil* logUtil;

    private: StringUtil* stringUtil;

    private: GDBehaviorUtil* gdBehaviorUtil;

    private: GDUtil* gdUtil;

    private: GDGameGlobals* gameGlobals;

    private: GDExtensionGDNodes* gdExtensionGDNodes;
//ObjectsGroups - GDObject
//inner= member=true isStatic=
public: class Enemy: public GDObject {

    public: GDGlobalsGDObjectsFactory* outer = javaConstructingOuter&lt;decltype(outer)&gt;;
/*Static stuff is not allowed for CPP inner classes*//**/


    public: StringUtil* stringUtil;

    public: TsUtil* tsUtil;

public: Enemy(int32_t width, int32_t height, std::string name, std::string type);

    public: void reset();


};

            
private: GDGlobalsGDObjectsFactory();

};

            


        #endif //ORG_ALLBINARY_GAME_CANVAS_GDGLOBALSGDOBJECTSFACTORY_H

        
        #if defined(JAVA_COMPLETE_TYPES) &amp;&amp; !defined(ORG_ALLBINARY_GAME_CANVAS_GDGLOBALSGDOBJECTSFACTORY_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_CANVAS_GDGLOBALSGDOBJECTSFACTORY_H_COMPLETE
        


#if __has_include(&lt;org/allbinary/game/layout/GDUtil.h&gt;)
#include &lt;org/allbinary/game/layout/GDUtil.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/GDExtensionGDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/GDExtensionGDNodes.h&gt;
#endif


#if __has_include(&lt;org/allbinary/game/layer/behavior/GDBehaviorUtil.h&gt;)
#include &lt;org/allbinary/game/layer/behavior/GDBehaviorUtil.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/layout/GDObject.h&gt;)
#include &lt;org/allbinary/game/layout/GDObject.h&gt;
#endif



#if __has_include(&lt;org/allbinary/logic/communication/log/LogUtil.h&gt;)
#include &lt;org/allbinary/logic/communication/log/LogUtil.h&gt;
#endif
#if __has_include(&lt;org/allbinary/logic/string/StringUtil.h&gt;)
#include &lt;org/allbinary/logic/string/StringUtil.h&gt;
#endif


#if __has_include(&lt;org/allbinary/TsUtil.h&gt;)
#include &lt;org/allbinary/TsUtil.h&gt;
#endif
#if __has_include("org/allbinary/game/canvas/GDGameGlobals.h")
#include "org/allbinary/game/canvas/GDGameGlobals.h"
#endif

        #endif
//@@ABSOURCE@@
/*objectsGroupsAsString=,
        */
        
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_GDGLOBALSGDOBJECTSFACTORY_CPP
        #define ORG_ALLBINARY_GAME_CANVAS_GDGLOBALSGDOBJECTSFACTORY_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/canvas/GDGlobalsGDObjectsFactory.h"
        
#include &lt;org/allbinary/game/canvas/GD0SpecialAnimation.h&gt;
#include &lt;org/allbinary/game/canvas/GD1SpecialAnimation.h&gt;
#include &lt;org/allbinary/game/map/GDGeographicMap.h&gt;
#include &lt;org/allbinary/animation/image/ImageArraySpecialAnimation.h&gt;
#include &lt;org/allbinary/animation/special/TitleAnimation.h&gt;
#include &lt;org/allbinary/animation/IndexedAnimationBehavior.h&gt;
#include &lt;org/allbinary/game/init/GDGameStaticInitializerFactory.h&gt;
#include &lt;org/allbinary/game/layout/GDNodeStatsFactory.h&gt;
#include &lt;org/allbinary/logic/io/AbFileInputStream.h&gt;
#include &lt;org/allbinary/logic/system/security/licensing/GDGameClientInformationInterfaceFactory.h&gt;
#include &lt;org/allbinary/media/graphics/geography/map/BasicGeographicMap.h&gt;

            #include &lt;cstdint&gt;
            #include &lt;memory&gt;
            #include &lt;string&gt;
            #include "java/lang/String.h"

        
            #include "java/lang/Object.h"
        
#include &lt;javax/microedition/lcdui/Graphics.h&gt;

      
#include &lt;org/allbinary/AndroidUtil.h&gt;

      
#include &lt;org/allbinary/game/layout/GDConfig.h&gt;

      
#include &lt;org/allbinary/game/layout/GDUtil.h&gt;

      
#include &lt;org/allbinary/game/canvas/GDExtensionGDNodes.h&gt;

      
#include &lt;org/allbinary/game/layer/SWTUtil.h&gt;

      
#include &lt;org/allbinary/game/layer/GDGameLayer.h&gt;

      
#include &lt;org/allbinary/game/layer/behavior/GDBehaviorUtil.h&gt;

      
#include &lt;org/allbinary/game/layout/GDObject.h&gt;

      
#include &lt;org/allbinary/game/layout/GDObjectFactory.h&gt;

      
#include &lt;org/allbinary/logic/string/StringMaker.h&gt;

      
#include &lt;org/allbinary/logic/io/file/FileSystem.h&gt;

      
#include &lt;org/allbinary/logic/communication/log/LogUtil.h&gt;

      
#include &lt;org/allbinary/logic/string/StringUtil.h&gt;

      
#include &lt;org/allbinary/util/BasicArrayList.h&gt;

      
#include &lt;org/allbinary/util/BasicArrayListD.h&gt;

      
#include &lt;org/allbinary/TsUtil.h&gt;

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if __has_include("org/allbinary/game/canvas/GDGameGlobals.h")
#include "org/allbinary/game/canvas/GDGameGlobals.h"
#elif __has_include("GDGameGlobals.h")
#include "GDGameGlobals.h"
#endif

auto GDGlobalsGDObjectsFactory::instance_owner() -&gt; GDGlobalsGDObjectsFactory* { static std::unique_ptr&lt;GDGlobalsGDObjectsFactory&gt; value(new GDGlobalsGDObjectsFactory()); return value.get(); }
GDGlobalsGDObjectsFactory* GDGlobalsGDObjectsFactory::instance = nullptr;

    auto GDGlobalsGDObjectsFactory::getInstanceOrCreate() -&gt; GDGlobalsGDObjectsFactory* { return instance_owner(); }


    auto GDGlobalsGDObjectsFactory::getInstance() -&gt; GDGlobalsGDObjectsFactory* { return instance_owner(); }


GDGlobalsGDObjectsFactory::Enemy::Enemy(int32_t width, int32_t height, std::string name, std::string type) : GDObject(width, height, name, type), stringUtil(StringUtil::getInstance()), tsUtil(TsUtil::getInstance()){

                        //super/this constructor call is in the constructor initializer list.
                        

                            //For kotlin this is before the body of the constructor.
                    
}


    auto GDGlobalsGDObjectsFactory::Enemy::reset() -&gt; void{
this-&gt;initialVariables-&gt;reset();
    
}


GDGlobalsGDObjectsFactory::GDGlobalsGDObjectsFactory() : logUtil(LogUtil::getInstance()), stringUtil(StringUtil::getInstance()), gdBehaviorUtil(GDBehaviorUtil::getInstance()), gdUtil(GDUtil::getInstance()), gameGlobals(GDGameGlobals::getInstance()), gdExtensionGDNodes(GDExtensionGDNodes::getInstance()){
}




        #endif //ORG_ALLBINARY_GAME_CANVAS_GDGLOBALSGDOBJECTSFACTORY_CPP</xsl:text>
</xsl:template>
</xsl:stylesheet>
