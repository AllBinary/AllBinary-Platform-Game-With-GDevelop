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
</xsl:when>
<xsl:when test="$index=1">
<xsl:call-template name="part8609"/>
</xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene or node partition</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="part0">
<xsl:text>/*objectsGroupsAsString=,Enemy,
        */
        
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_GD0SPECIALANIMATIONEXTERNALEVENTGDNODES_H
        #define ORG_ALLBINARY_GAME_CANVAS_GD0SPECIALANIMATIONEXTERNALEVENTGDNODES_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include &lt;cstdint&gt;
            #include &lt;memory&gt;
            #include &lt;string&gt;
            #include "java/lang/String.h"
        
            #include "java/lang/Object.h"
        
            #include "java/lang/Exception.h"
        






class GDUtil;
class AnimationBehavior;
#include &lt;org/allbinary/animation/special/SpecialAnimation.h&gt;
class GDExtensionGDNodes;










class StringUtil;

class NullUtil;
class ArrayUtil;
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if !__has_include("org/allbinary/game/canvas/GDGameGlobals.h") &amp;&amp; __has_include("GDGameGlobals.h")
#include "GDGameGlobals.h"
#else
class GDGameGlobals;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0SpecialAnimationGlobals.h") &amp;&amp; __has_include("GD0SpecialAnimationGlobals.h")
#include "GD0SpecialAnimationGlobals.h"
#else
class GD0SpecialAnimationGlobals;
#endif

                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        //LayoutExternalEvent name=</xsl:text><xsl:value-of select="translate(/game/layouts[1]/name,' ','')"/><xsl:text>
class GD0SpecialAnimationExternalEventGDNodes: public SpecialAnimation {

    private: static Object* instance;

    public: static GD0SpecialAnimationExternalEventGDNodes* getInstance();

    private: StringUtil* stringUtil;

    private: NullUtil* nullUtil;

    private: ArrayUtil* arrayUtil;

    private: GDUtil* gdUtil;

    private: GDGameGlobals* gameGlobals;

    private: GDExtensionGDNodes* gdExtensionGDNodes;

    private: GD0SpecialAnimationGlobals* globals;

private: GD0SpecialAnimationExternalEventGDNodes();


};

            


        #endif //ORG_ALLBINARY_GAME_CANVAS_GD0SPECIALANIMATIONEXTERNALEVENTGDNODES_H

        
        #if defined(JAVA_COMPLETE_TYPES) &amp;&amp; !defined(ORG_ALLBINARY_GAME_CANVAS_GD0SPECIALANIMATIONEXTERNALEVENTGDNODES_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_CANVAS_GD0SPECIALANIMATIONEXTERNALEVENTGDNODES_H_COMPLETE
        





#if __has_include(&lt;org/allbinary/game/layout/GDUtil.h&gt;)
#include &lt;org/allbinary/game/layout/GDUtil.h&gt;
#endif
#if __has_include(&lt;org/allbinary/animation/AnimationBehavior.h&gt;)
#include &lt;org/allbinary/animation/AnimationBehavior.h&gt;
#endif
#if __has_include(&lt;org/allbinary/animation/special/SpecialAnimation.h&gt;)
#include &lt;org/allbinary/animation/special/SpecialAnimation.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/GDExtensionGDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/GDExtensionGDNodes.h&gt;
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
#if __has_include("org/allbinary/game/canvas/GD0SpecialAnimationGlobals.h")
#include "org/allbinary/game/canvas/GD0SpecialAnimationGlobals.h"
#endif

        #endif
//@@ABSOURCE@@
/*objectsGroupsAsString=,Enemy,
        */
        
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_GD0SPECIALANIMATIONEXTERNALEVENTGDNODES_CPP
        #define ORG_ALLBINARY_GAME_CANVAS_GD0SPECIALANIMATIONEXTERNALEVENTGDNODES_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/canvas/GD0SpecialAnimationExternalEventGDNodes.h"
        
#include &lt;org/allbinary/game/init/GDGameStaticInitializerFactory.h&gt;
#include &lt;org/allbinary/logic/system/security/licensing/GDGameClientInformationInterfaceFactory.h&gt;

            #include &lt;cstdint&gt;
            #include &lt;memory&gt;
            #include &lt;string&gt;
            #include "java/lang/String.h"

        
            #include "java/lang/Object.h"
        
            #include "java/lang/Exception.h"
        
#include &lt;javax/microedition/lcdui/Graphics.h&gt;

      
#include &lt;org/json/me/JSONArray.h&gt;

      
#include &lt;org/json/me/JSONObject.h&gt;

      
#include &lt;org/allbinary/AndroidUtil.h&gt;

      
#include &lt;org/allbinary/J2MEUtil.h&gt;

      
#include &lt;org/allbinary/game/layout/GDConfig.h&gt;

      
#include &lt;org/allbinary/game/layout/GDUtil.h&gt;

      
#include &lt;org/allbinary/animation/AnimationBehavior.h&gt;

      
#include &lt;org/allbinary/animation/special/SpecialAnimation.h&gt;

      
#include &lt;org/allbinary/game/canvas/GDExtensionGDNodes.h&gt;

      
#include &lt;org/allbinary/game/configuration/persistance/JSONPersistance.h&gt;

      
#include &lt;org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton.h&gt;

      
#include &lt;org/allbinary/game/layer/AllBinaryGameLayerManager.h&gt;

      
#include &lt;org/allbinary/game/layout/GDNode.h&gt;

      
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
#if __has_include("org/allbinary/game/canvas/GD0SpecialAnimationGlobals.h")
#include "org/allbinary/game/canvas/GD0SpecialAnimationGlobals.h"
#elif __has_include("GD0SpecialAnimationGlobals.h")
#include "GD0SpecialAnimationGlobals.h"
#endif
//LayoutExternalEvent name=</xsl:text><xsl:value-of select="translate(/game/layouts[1]/name,' ','')"/><xsl:text>
decltype(GD0SpecialAnimationExternalEventGDNodes::instance) GD0SpecialAnimationExternalEventGDNodes::instance = NullUtil::getInstance()-&gt;NULL_OBJECT;

    auto GD0SpecialAnimationExternalEventGDNodes::getInstance() -&gt; GD0SpecialAnimationExternalEventGDNodes* { static std::unique_ptr&lt;GD0SpecialAnimationExternalEventGDNodes&gt; value(new GD0SpecialAnimationExternalEventGDNodes()); return value.get(); }


GD0SpecialAnimationExternalEventGDNodes::GD0SpecialAnimationExternalEventGDNodes() : SpecialAnimation(AnimationBehavior::getInstance()), stringUtil(StringUtil::getInstance()), nullUtil(NullUtil::getInstance()), arrayUtil(ArrayUtil::getInstance()), gdUtil(GDUtil::getInstance()), gameGlobals(GDGameGlobals::getInstance()), gdExtensionGDNodes(GDExtensionGDNodes::getInstance()), globals(GD0SpecialAnimationGlobals::getInstance()){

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




        #endif //ORG_ALLBINARY_GAME_CANVAS_GD0SPECIALANIMATIONEXTERNALEVENTGDNODES_CPP</xsl:text>
</xsl:template>

<xsl:template name="part8609">
<xsl:text>/*objectsGroupsAsString=,
        */
        
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_GD1SPECIALANIMATIONEXTERNALEVENTGDNODES_H
        #define ORG_ALLBINARY_GAME_CANVAS_GD1SPECIALANIMATIONEXTERNALEVENTGDNODES_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include &lt;cstdint&gt;
            #include &lt;memory&gt;
            #include &lt;string&gt;
            #include "java/lang/String.h"
        
            #include "java/lang/Object.h"
        
            #include "java/lang/Exception.h"
        






class GDUtil;
class AnimationBehavior;
#include &lt;org/allbinary/animation/special/SpecialAnimation.h&gt;
class GDExtensionGDNodes;










class StringUtil;

class NullUtil;
class ArrayUtil;
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if !__has_include("org/allbinary/game/canvas/GDGameGlobals.h") &amp;&amp; __has_include("GDGameGlobals.h")
#include "GDGameGlobals.h"
#else
class GDGameGlobals;
#endif
#if !__has_include("org/allbinary/game/canvas/GD1SpecialAnimationGlobals.h") &amp;&amp; __has_include("GD1SpecialAnimationGlobals.h")
#include "GD1SpecialAnimationGlobals.h"
#else
class GD1SpecialAnimationGlobals;
#endif

                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        //LayoutExternalEvent name=Title
class GD1SpecialAnimationExternalEventGDNodes: public SpecialAnimation {

    private: static Object* instance;

    public: static GD1SpecialAnimationExternalEventGDNodes* getInstance();

    private: StringUtil* stringUtil;

    private: NullUtil* nullUtil;

    private: ArrayUtil* arrayUtil;

    private: GDUtil* gdUtil;

    private: GDGameGlobals* gameGlobals;

    private: GDExtensionGDNodes* gdExtensionGDNodes;

    private: GD1SpecialAnimationGlobals* globals;

private: GD1SpecialAnimationExternalEventGDNodes();


};

            


        #endif //ORG_ALLBINARY_GAME_CANVAS_GD1SPECIALANIMATIONEXTERNALEVENTGDNODES_H

        
        #if defined(JAVA_COMPLETE_TYPES) &amp;&amp; !defined(ORG_ALLBINARY_GAME_CANVAS_GD1SPECIALANIMATIONEXTERNALEVENTGDNODES_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_CANVAS_GD1SPECIALANIMATIONEXTERNALEVENTGDNODES_H_COMPLETE
        





#if __has_include(&lt;org/allbinary/game/layout/GDUtil.h&gt;)
#include &lt;org/allbinary/game/layout/GDUtil.h&gt;
#endif
#if __has_include(&lt;org/allbinary/animation/AnimationBehavior.h&gt;)
#include &lt;org/allbinary/animation/AnimationBehavior.h&gt;
#endif
#if __has_include(&lt;org/allbinary/animation/special/SpecialAnimation.h&gt;)
#include &lt;org/allbinary/animation/special/SpecialAnimation.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/GDExtensionGDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/GDExtensionGDNodes.h&gt;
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
#if __has_include("org/allbinary/game/canvas/GD1SpecialAnimationGlobals.h")
#include "org/allbinary/game/canvas/GD1SpecialAnimationGlobals.h"
#endif

        #endif
//@@ABSOURCE@@
/*objectsGroupsAsString=,
        */
        
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_GD1SPECIALANIMATIONEXTERNALEVENTGDNODES_CPP
        #define ORG_ALLBINARY_GAME_CANVAS_GD1SPECIALANIMATIONEXTERNALEVENTGDNODES_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/canvas/GD1SpecialAnimationExternalEventGDNodes.h"
        
#include &lt;org/allbinary/game/init/GDGameStaticInitializerFactory.h&gt;
#include &lt;org/allbinary/logic/system/security/licensing/GDGameClientInformationInterfaceFactory.h&gt;

            #include &lt;cstdint&gt;
            #include &lt;memory&gt;
            #include &lt;string&gt;
            #include "java/lang/String.h"

        
            #include "java/lang/Object.h"
        
            #include "java/lang/Exception.h"
        
#include &lt;javax/microedition/lcdui/Graphics.h&gt;

      
#include &lt;org/json/me/JSONArray.h&gt;

      
#include &lt;org/json/me/JSONObject.h&gt;

      
#include &lt;org/allbinary/AndroidUtil.h&gt;

      
#include &lt;org/allbinary/J2MEUtil.h&gt;

      
#include &lt;org/allbinary/game/layout/GDConfig.h&gt;

      
#include &lt;org/allbinary/game/layout/GDUtil.h&gt;

      
#include &lt;org/allbinary/animation/AnimationBehavior.h&gt;

      
#include &lt;org/allbinary/animation/special/SpecialAnimation.h&gt;

      
#include &lt;org/allbinary/game/canvas/GDExtensionGDNodes.h&gt;

      
#include &lt;org/allbinary/game/configuration/persistance/JSONPersistance.h&gt;

      
#include &lt;org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton.h&gt;

      
#include &lt;org/allbinary/game/layer/AllBinaryGameLayerManager.h&gt;

      
#include &lt;org/allbinary/game/layout/GDNode.h&gt;

      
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
#if __has_include("org/allbinary/game/canvas/GD1SpecialAnimationGlobals.h")
#include "org/allbinary/game/canvas/GD1SpecialAnimationGlobals.h"
#elif __has_include("GD1SpecialAnimationGlobals.h")
#include "GD1SpecialAnimationGlobals.h"
#endif
//LayoutExternalEvent name=Title
decltype(GD1SpecialAnimationExternalEventGDNodes::instance) GD1SpecialAnimationExternalEventGDNodes::instance = NullUtil::getInstance()-&gt;NULL_OBJECT;

    auto GD1SpecialAnimationExternalEventGDNodes::getInstance() -&gt; GD1SpecialAnimationExternalEventGDNodes* { static std::unique_ptr&lt;GD1SpecialAnimationExternalEventGDNodes&gt; value(new GD1SpecialAnimationExternalEventGDNodes()); return value.get(); }


GD1SpecialAnimationExternalEventGDNodes::GD1SpecialAnimationExternalEventGDNodes() : SpecialAnimation(AnimationBehavior::getInstance()), stringUtil(StringUtil::getInstance()), nullUtil(NullUtil::getInstance()), arrayUtil(ArrayUtil::getInstance()), gdUtil(GDUtil::getInstance()), gameGlobals(GDGameGlobals::getInstance()), gdExtensionGDNodes(GDExtensionGDNodes::getInstance()), globals(GD1SpecialAnimationGlobals::getInstance()){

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




        #endif //ORG_ALLBINARY_GAME_CANVAS_GD1SPECIALANIMATIONEXTERNALEVENTGDNODES_CPP</xsl:text>
</xsl:template>
</xsl:stylesheet>
