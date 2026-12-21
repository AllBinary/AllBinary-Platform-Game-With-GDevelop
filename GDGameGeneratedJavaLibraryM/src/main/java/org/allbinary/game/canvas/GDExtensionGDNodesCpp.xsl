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
<xsl:text>/* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_GDEXTENSIONGDNODES_H
        #define ORG_ALLBINARY_GAME_CANVAS_GDEXTENSIONGDNODES_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include &lt;cstdint&gt;
            #include &lt;memory&gt;
            #include &lt;string&gt;
            #include "java/lang/String.h"
        
            #include "java/lang/Exception.h"
        
            #include "java/lang/Math.h"
        






class GDUtil;
class AnimationBehavior;
#include &lt;org/allbinary/animation/special/SpecialAnimation.h&gt;






class BaseGDNodeStats;
class GDNodeStatsFactory;






class StringUtil;

class NullUtil;
class ArrayUtil;
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if !__has_include("org/allbinary/game/canvas/GDGameGlobals.h") &amp;&amp; __has_include("GDGameGlobals.h")
#include "GDGameGlobals.h"
#else
class GDGameGlobals;
#endif

                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        //Current exclusion list (Used by RPG) - TextInputVirtualKeyboard, TouchScreen, PanelSpriteSlider, MirrorFillBarExtension, SpriteMultitouchJoystick'
class GDExtensionGDNodes: public SpecialAnimation {

    private: static GDExtensionGDNodes* instance_owner();
    private: static GDExtensionGDNodes* instance;

    public: static GDExtensionGDNodes* getInstance();

    private: StringUtil* stringUtil;

    private: NullUtil* nullUtil;

    private: ArrayUtil* arrayUtil;

    private: GDUtil* gdUtil;

    private: GDGameGlobals* gameGlobals;

    private: BaseGDNodeStats* gdNodeStatsFactory;

private: GDExtensionGDNodes();

    public: int32_t mod(int32_t value, int32_t mod);

    public: int32_t round(int32_t value);

    public: int64_t round(int64_t value);

    public: float round(float value);

    public: int32_t GetArgumentAsNumber(int32_t value);


};

            


        #endif //ORG_ALLBINARY_GAME_CANVAS_GDEXTENSIONGDNODES_H

        
        #if defined(JAVA_COMPLETE_TYPES) &amp;&amp; !defined(ORG_ALLBINARY_GAME_CANVAS_GDEXTENSIONGDNODES_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_CANVAS_GDEXTENSIONGDNODES_H_COMPLETE
        





#if __has_include(&lt;org/allbinary/game/layout/GDUtil.h&gt;)
#include &lt;org/allbinary/game/layout/GDUtil.h&gt;
#endif
#if __has_include(&lt;org/allbinary/animation/AnimationBehavior.h&gt;)
#include &lt;org/allbinary/animation/AnimationBehavior.h&gt;
#endif
#if __has_include(&lt;org/allbinary/animation/special/SpecialAnimation.h&gt;)
#include &lt;org/allbinary/animation/special/SpecialAnimation.h&gt;
#endif






#if __has_include(&lt;org/allbinary/game/layout/BaseGDNodeStats.h&gt;)
#include &lt;org/allbinary/game/layout/BaseGDNodeStats.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/layout/GDNodeStatsFactory.h&gt;)
#include &lt;org/allbinary/game/layout/GDNodeStatsFactory.h&gt;
#endif






#if __has_include(&lt;org/allbinary/logic/string/StringUtil.h&gt;)
#include &lt;org/allbinary/logic/string/StringUtil.h&gt;
#endif

#if __has_include(&lt;org/allbinary/logic/NullUtil.h&gt;)
#include &lt;org/allbinary/logic/NullUtil.h&gt;
#endif
#if __has_include(&lt;org/allbinary/util/ArrayUtil.h&gt;)
#include &lt;org/allbinary/util/ArrayUtil.h&gt;
#endif
#if __has_include("org/allbinary/game/canvas/GDGameGlobals.h")
#include "org/allbinary/game/canvas/GDGameGlobals.h"
#endif

        #endif
//@@ABSOURCE@@
/* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_GDEXTENSIONGDNODES_CPP
        #define ORG_ALLBINARY_GAME_CANVAS_GDEXTENSIONGDNODES_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/canvas/GDExtensionGDNodes.h"
        
#include &lt;org/allbinary/game/init/GDGameStaticInitializerFactory.h&gt;
#include &lt;org/allbinary/logic/system/security/licensing/GDGameClientInformationInterfaceFactory.h&gt;

            #include &lt;cstdint&gt;
            #include &lt;memory&gt;
            #include &lt;string&gt;
            #include "java/lang/String.h"

        
            #include "java/lang/Exception.h"
        
            #include "java/lang/Math.h"
        
#include &lt;javax/microedition/lcdui/Graphics.h&gt;

      
#include &lt;org/json/me/JSONArray.h&gt;

      
#include &lt;org/json/me/JSONObject.h&gt;

      
#include &lt;org/allbinary/AndroidUtil.h&gt;

      
#include &lt;org/allbinary/J2MEUtil.h&gt;

      
#include &lt;org/allbinary/game/layout/GDConfig.h&gt;

      
#include &lt;org/allbinary/game/layout/GDUtil.h&gt;

      
#include &lt;org/allbinary/animation/AnimationBehavior.h&gt;

      
#include &lt;org/allbinary/animation/special/SpecialAnimation.h&gt;

      
#include &lt;org/allbinary/game/configuration/persistance/JSONPersistance.h&gt;

      
#include &lt;org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton.h&gt;

      
#include &lt;org/allbinary/game/layer/AllBinaryGameLayerManager.h&gt;

      
#include &lt;org/allbinary/game/layer/GDGameLayer.h&gt;

      
#include &lt;org/allbinary/game/layout/GDNode.h&gt;

      
#include &lt;org/allbinary/game/layout/GDObject.h&gt;

      
#include &lt;org/allbinary/game/layout/BaseGDNodeStats.h&gt;

      
#include &lt;org/allbinary/game/layout/GDNodeStatsFactory.h&gt;

      
#include &lt;org/allbinary/game/layer/special/TempGameLayerUtil.h&gt;

      
#include &lt;org/allbinary/game/rand/MyRandomFactory.h&gt;

      
#include &lt;org/allbinary/input/motion/gesture/MotionGestureInput.h&gt;

      
#include &lt;org/allbinary/input/motion/gesture/observer/MotionGestureEvent.h&gt;

      
#include &lt;org/allbinary/string/CommonStrings.h&gt;

      
#include &lt;org/allbinary/string/CommonSeps.h&gt;

      
#include &lt;org/allbinary/logic/string/StringUtil.h&gt;

      
#include &lt;org/allbinary/logic/communication/log/LogUtil.h&gt;

      
#include &lt;org/allbinary/logic/NullUtil.h&gt;

      
#include &lt;org/allbinary/util/ArrayUtil.h&gt;

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if __has_include("org/allbinary/game/canvas/GDGameGlobals.h")
#include "org/allbinary/game/canvas/GDGameGlobals.h"
#elif __has_include("GDGameGlobals.h")
#include "GDGameGlobals.h"
#endif
//Current exclusion list (Used by RPG) - TextInputVirtualKeyboard, TouchScreen, PanelSpriteSlider, MirrorFillBarExtension, SpriteMultitouchJoystick'
auto GDExtensionGDNodes::instance_owner() -&gt; GDExtensionGDNodes* { static std::unique_ptr&lt;GDExtensionGDNodes&gt; value(new GDExtensionGDNodes()); return value.get(); }
GDExtensionGDNodes* GDExtensionGDNodes::instance = nullptr;

    auto GDExtensionGDNodes::getInstance() -&gt; GDExtensionGDNodes* { return instance_owner(); }


GDExtensionGDNodes::GDExtensionGDNodes() : SpecialAnimation(AnimationBehavior::getInstance()), stringUtil(StringUtil::getInstance()), nullUtil(NullUtil::getInstance()), arrayUtil(ArrayUtil::getInstance()), gdUtil(GDUtil::getInstance()), gameGlobals(GDGameGlobals::getInstance()), gdNodeStatsFactory(GDNodeStatsFactory::getInstance()){

                        //super/this constructor call is in the constructor initializer list.
                        

                            //For kotlin this is before the body of the constructor.
                    

        try {
            this-&gt;logUtil-&gt;putF(this-&gt;commonStrings-&gt;START, this, this-&gt;commonStrings-&gt;CONSTRUCTOR);
    
this-&gt;logUtil-&gt;putF(this-&gt;commonStrings-&gt;END, this, this-&gt;commonStrings-&gt;CONSTRUCTOR);
    

                //: 
} catch(Exception&amp; e) 
            {
this-&gt;logUtil-&gt;put(this-&gt;commonStrings-&gt;EXCEPTION, this, this-&gt;commonStrings-&gt;CONSTRUCTOR, &amp;e);
    
}

}


    auto GDExtensionGDNodes::mod(int32_t value, int32_t mod) -&gt; int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return value % mod;
}


    auto GDExtensionGDNodes::round(int32_t value) -&gt; int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return value;
}


    auto GDExtensionGDNodes::round(int64_t value) -&gt; int64_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return value;
}


    auto GDExtensionGDNodes::round(float value) -&gt; float{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return static_cast&lt;float&gt;(Math::round(value));
}


    auto GDExtensionGDNodes::GetArgumentAsNumber(int32_t value) -&gt; int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return value;
}




        #endif //ORG_ALLBINARY_GAME_CANVAS_GDEXTENSIONGDNODES_CPP</xsl:text>
</xsl:template>
</xsl:stylesheet>
