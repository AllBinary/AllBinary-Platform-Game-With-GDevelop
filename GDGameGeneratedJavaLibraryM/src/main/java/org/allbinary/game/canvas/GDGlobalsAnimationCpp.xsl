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
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_GDGLOBALSSPECIALANIMATION_H
        #define ORG_ALLBINARY_GAME_CANVAS_GDGLOBALSSPECIALANIMATION_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include &lt;cstdint&gt;
            #include &lt;memory&gt;
            #include &lt;string&gt;
            #include "java/lang/String.h"
        
            #include "java/lang/Exception.h"
        
class Graphics;


class GDExtensionGDNodes;

class GDUtil;
class PointFactory;
class BasicColorFactory;
class BasicColorSetUtil;



class NullUtil;
class ArrayUtil;



















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #include "org/allbinary/game/canvas/GDSpecialAnimation.h"
#if !__has_include("org/allbinary/game/canvas/GDGameGlobals.h") &amp;&amp; __has_include("GDGameGlobals.h")
#include "GDGameGlobals.h"
#else
class GDGameGlobals;
#endif

                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        //Game name=</xsl:text><xsl:value-of select="/game/properties/name"/><xsl:text>
class GDGlobalsSpecialAnimation: public GDSpecialAnimation {

    private: static GDGlobalsSpecialAnimation* instance_owner();
    private: static GDGlobalsSpecialAnimation* instance;

    public: static GDGlobalsSpecialAnimation* getInstance();

    private: NullUtil* nullUtil;

    private: ArrayUtil* arrayUtil;

    private: PointFactory* pointFactory;

    private: GDUtil* gdUtil;

    private: GDGameGlobals* gameGlobals;

    private: GDExtensionGDNodes* gdExtensionGDNodes;

public: GDGlobalsSpecialAnimation();

    public: void process(int64_t timeDelta);

    public: void paint(Graphics* graphics, int32_t x, int32_t y);


    public: using GDSpecialAnimation::process;
};

            


        #endif //ORG_ALLBINARY_GAME_CANVAS_GDGLOBALSSPECIALANIMATION_H

        
        #if defined(JAVA_COMPLETE_TYPES) &amp;&amp; !defined(ORG_ALLBINARY_GAME_CANVAS_GDGLOBALSSPECIALANIMATION_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_CANVAS_GDGLOBALSSPECIALANIMATION_H_COMPLETE
        #if __has_include(&lt;javax/microedition/lcdui/Graphics.h&gt;)
#include &lt;javax/microedition/lcdui/Graphics.h&gt;
#endif


#if __has_include(&lt;org/allbinary/game/canvas/GDExtensionGDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/GDExtensionGDNodes.h&gt;
#endif

#if __has_include(&lt;org/allbinary/game/layout/GDUtil.h&gt;)
#include &lt;org/allbinary/game/layout/GDUtil.h&gt;
#endif
#if __has_include(&lt;org/allbinary/graphics/PointFactory.h&gt;)
#include &lt;org/allbinary/graphics/PointFactory.h&gt;
#endif
#if __has_include(&lt;org/allbinary/graphics/color/BasicColorFactory.h&gt;)
#include &lt;org/allbinary/graphics/color/BasicColorFactory.h&gt;
#endif
#if __has_include(&lt;org/allbinary/graphics/color/BasicColorSetUtil.h&gt;)
#include &lt;org/allbinary/graphics/color/BasicColorSetUtil.h&gt;
#endif



#if __has_include(&lt;org/allbinary/logic/NullUtil.h&gt;)
#include &lt;org/allbinary/logic/NullUtil.h&gt;
#endif
#if __has_include(&lt;org/allbinary/util/ArrayUtil.h&gt;)
#include &lt;org/allbinary/util/ArrayUtil.h&gt;
#endif



#if __has_include("org/allbinary/game/canvas/GDSpecialAnimation.h")
#include "org/allbinary/game/canvas/GDSpecialAnimation.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDGameGlobals.h")
#include "org/allbinary/game/canvas/GDGameGlobals.h"
#endif

        #endif
//@@ABSOURCE@@
/*objectsGroupsAsString=,
        */
        
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_GDGLOBALSSPECIALANIMATION_CPP
        #define ORG_ALLBINARY_GAME_CANVAS_GDGLOBALSSPECIALANIMATION_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/canvas/GDGlobalsSpecialAnimation.h"
        
#include &lt;org/allbinary/game/init/GDGameStaticInitializerFactory.h&gt;
#include &lt;org/allbinary/logic/system/security/licensing/GDGameClientInformationInterfaceFactory.h&gt;

            #include &lt;cstdint&gt;
            #include &lt;memory&gt;
            #include &lt;string&gt;
            #include "java/lang/String.h"

        
            #include "java/lang/Exception.h"
        
#include &lt;javax/microedition/lcdui/Graphics.h&gt;

      
#include &lt;org/json/me/JSONArray.h&gt;

      
#include &lt;org/json/me/JSONObject.h&gt;

      
#include &lt;org/allbinary/game/canvas/GDExtensionGDNodes.h&gt;

      
#include &lt;org/allbinary/game/layer/GDGameLayer.h&gt;

      
#include &lt;org/allbinary/game/layout/GDUtil.h&gt;

      
#include &lt;org/allbinary/graphics/PointFactory.h&gt;

      
#include &lt;org/allbinary/graphics/color/BasicColorFactory.h&gt;

      
#include &lt;org/allbinary/graphics/color/BasicColorSetUtil.h&gt;

      
#include &lt;org/allbinary/logic/communication/log/LogUtil.h&gt;

      
#include &lt;org/allbinary/logic/io/file/FileSystem.h&gt;

      
#include &lt;org/allbinary/string/CommonStrings.h&gt;

      
#include &lt;org/allbinary/logic/NullUtil.h&gt;

      
#include &lt;org/allbinary/util/ArrayUtil.h&gt;

      
#include &lt;org/allbinary/util/BasicArrayList.h&gt;

      
#include &lt;org/allbinary/util/BasicArrayListD.h&gt;

      
#include &lt;org/allbinary/TsUtil.h&gt;

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if __has_include("org/allbinary/game/canvas/GDSpecialAnimation.h")
#include "org/allbinary/game/canvas/GDSpecialAnimation.h"
#elif __has_include("GDSpecialAnimation.h")
#include "GDSpecialAnimation.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDGameGlobals.h")
#include "org/allbinary/game/canvas/GDGameGlobals.h"
#elif __has_include("GDGameGlobals.h")
#include "GDGameGlobals.h"
#endif
//Game name=</xsl:text><xsl:value-of select="/game/properties/name"/><xsl:text>
auto GDGlobalsSpecialAnimation::instance_owner() -&gt; GDGlobalsSpecialAnimation* { static std::unique_ptr&lt;GDGlobalsSpecialAnimation&gt; value(new GDGlobalsSpecialAnimation()); return value.get(); }
GDGlobalsSpecialAnimation* GDGlobalsSpecialAnimation::instance = nullptr;

    auto GDGlobalsSpecialAnimation::getInstance() -&gt; GDGlobalsSpecialAnimation* { return instance_owner(); }


GDGlobalsSpecialAnimation::GDGlobalsSpecialAnimation() : nullUtil(NullUtil::getInstance()), arrayUtil(ArrayUtil::getInstance()), pointFactory(PointFactory::getInstance()), gdUtil(GDUtil::getInstance()), gameGlobals(GDGameGlobals::getInstance()), gdExtensionGDNodes(GDExtensionGDNodes::getInstance()){
this-&gt;logUtil-&gt;putF(this-&gt;commonStrings-&gt;CONSTRUCTOR, this, this-&gt;commonStrings-&gt;CONSTRUCTOR);
    
}


    auto GDGlobalsSpecialAnimation::process(int64_t timeDelta) -&gt; void{

        try {
            
    int32_t size= 0;;
    

                //: 
} catch(Exception&amp; e) 
            {
this-&gt;logUtil-&gt;put(this-&gt;commonStrings-&gt;EXCEPTION, this, this-&gt;commonStrings-&gt;PROCESS, &amp;e);
    
}

}


    auto GDGlobalsSpecialAnimation::paint(Graphics* graphics, int32_t x, int32_t y) -&gt; void{

    BasicColorSetUtil* basicColorUtil = BasicColorSetUtil::getInstance();;
    
basicColorUtil-&gt;setBasicColorP3(graphics, BasicColorFactory::getInstance()-&gt;RED, BasicColorFactory::getInstance()-&gt;RED-&gt;intValue());
    
}




        #endif //ORG_ALLBINARY_GAME_CANVAS_GDGLOBALSSPECIALANIMATION_CPP</xsl:text>
</xsl:template>
</xsl:stylesheet>
