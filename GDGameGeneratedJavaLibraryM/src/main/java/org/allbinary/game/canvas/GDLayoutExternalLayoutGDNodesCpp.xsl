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
<xsl:call-template name="part12313"/>
</xsl:when>
<xsl:when test="$index=1">
<xsl:call-template name="part13868"/>
</xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene or node partition</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="part0">
<xsl:text>/* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_GD0SPECIALANIMATIONEXTERNALLAYOUTGDNODES_H
        #define ORG_ALLBINARY_GAME_CANVAS_GD0SPECIALANIMATIONEXTERNALLAYOUTGDNODES_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include &lt;cstdint&gt;
            #include &lt;memory&gt;
            #include &lt;string&gt;
            #include "java/lang/String.h"
        
            #include "java/lang/Object.h"
        
            #include "java/lang/Exception.h"
        
class AnimationBehavior;
#include &lt;org/allbinary/animation/special/SpecialAnimation.h&gt;



class NullUtil;
class BasicArrayList;
class BasicArrayListD;

















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if !__has_include("org/allbinary/game/canvas/GD0SpecialAnimationGlobals.h") &amp;&amp; __has_include("GD0SpecialAnimationGlobals.h")
#include "GD0SpecialAnimationGlobals.h"
#else
class GD0SpecialAnimationGlobals;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0SpecialAnimationImageResources.h") &amp;&amp; __has_include("GD0SpecialAnimationImageResources.h")
#include "GD0SpecialAnimationImageResources.h"
#else
class GD0SpecialAnimationImageResources;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0SpecialAnimationGDResources.h") &amp;&amp; __has_include("GD0SpecialAnimationGDResources.h")
#include "GD0SpecialAnimationGDResources.h"
#else
class GD0SpecialAnimationGDResources;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0Game0ExternalLinkLayoutGDNode.h") &amp;&amp; __has_include("GD0Game0ExternalLinkLayoutGDNode.h")
#include "GD0Game0ExternalLinkLayoutGDNode.h"
#else
class GD0Game0ExternalLinkLayoutGDNode;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0Game1ExternalLinkLayoutGDNode.h") &amp;&amp; __has_include("GD0Game1ExternalLinkLayoutGDNode.h")
#include "GD0Game1ExternalLinkLayoutGDNode.h"
#else
class GD0Game1ExternalLinkLayoutGDNode;
#endif

                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        //LayoutExternalEvent name=</xsl:text><xsl:value-of select="translate(/game/layouts[1]/name,' ','')"/><xsl:text>
class GD0SpecialAnimationExternalLayoutGDNodes: public SpecialAnimation {

    private: static Object* instance;

    public: static GD0SpecialAnimationExternalLayoutGDNodes* getInstance();

    private: GD0SpecialAnimationGlobals* globals;

    public: BasicArrayList* layoutNameList;

    public: BasicArrayList* layoutGDNodeList;

    private: GD0SpecialAnimationImageResources* createSpecialAnimationImageResources();

    private: GD0SpecialAnimationGDResources* createSpecialAnimationGDResources();

private: GD0SpecialAnimationExternalLayoutGDNodes();


};

            


        #endif //ORG_ALLBINARY_GAME_CANVAS_GD0SPECIALANIMATIONEXTERNALLAYOUTGDNODES_H

        
        #if defined(JAVA_COMPLETE_TYPES) &amp;&amp; !defined(ORG_ALLBINARY_GAME_CANVAS_GD0SPECIALANIMATIONEXTERNALLAYOUTGDNODES_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_CANVAS_GD0SPECIALANIMATIONEXTERNALLAYOUTGDNODES_H_COMPLETE
        #if __has_include(&lt;org/allbinary/animation/AnimationBehavior.h&gt;)
#include &lt;org/allbinary/animation/AnimationBehavior.h&gt;
#endif
#if __has_include(&lt;org/allbinary/animation/special/SpecialAnimation.h&gt;)
#include &lt;org/allbinary/animation/special/SpecialAnimation.h&gt;
#endif



#if __has_include(&lt;org/allbinary/logic/NullUtil.h&gt;)
#include &lt;org/allbinary/logic/NullUtil.h&gt;
#endif
#if __has_include(&lt;org/allbinary/util/BasicArrayList.h&gt;)
#include &lt;org/allbinary/util/BasicArrayList.h&gt;
#endif
#if __has_include(&lt;org/allbinary/util/BasicArrayListD.h&gt;)
#include &lt;org/allbinary/util/BasicArrayListD.h&gt;
#endif

#if __has_include("org/allbinary/game/canvas/GD0SpecialAnimationGlobals.h")
#include "org/allbinary/game/canvas/GD0SpecialAnimationGlobals.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0SpecialAnimationImageResources.h")
#include "org/allbinary/game/canvas/GD0SpecialAnimationImageResources.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0SpecialAnimationGDResources.h")
#include "org/allbinary/game/canvas/GD0SpecialAnimationGDResources.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0Game0ExternalLinkLayoutGDNode.h")
#include "org/allbinary/game/canvas/GD0Game0ExternalLinkLayoutGDNode.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0Game1ExternalLinkLayoutGDNode.h")
#include "org/allbinary/game/canvas/GD0Game1ExternalLinkLayoutGDNode.h"
#endif

        #endif
//@@ABSOURCE@@
/* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_GD0SPECIALANIMATIONEXTERNALLAYOUTGDNODES_CPP
        #define ORG_ALLBINARY_GAME_CANVAS_GD0SPECIALANIMATIONEXTERNALLAYOUTGDNODES_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/canvas/GD0SpecialAnimationExternalLayoutGDNodes.h"
        
#include &lt;org/allbinary/graphics/form/MultipleScrollSelectionHorizontalForm.h&gt;
#include &lt;org/allbinary/graphics/form/ScrollCurrentSelectionForm.h&gt;
#include &lt;org/allbinary/graphics/form/ScrollSelectionForm.h&gt;
#include &lt;org/allbinary/canvas/GameStatisticsFactory.h&gt;
#include &lt;org/allbinary/game/combat/damage/AnimationDamageFloaters.h&gt;
#include &lt;org/allbinary/game/combat/damage/PtsDamageFloaters.h&gt;
#include &lt;org/allbinary/util/ImmutableBasicArrayList.h&gt;
#include &lt;org/allbinary/game/init/GDGameStaticInitializerFactory.h&gt;
#include &lt;org/allbinary/game/layer/GDRotationBehavior.h&gt;
#include &lt;org/allbinary/game/layer/GDSoftJoystickAnimationBehavior.h&gt;
#include &lt;org/allbinary/input/motion/button/CurrentlyPressedTouchButtonSingletonDebug.h&gt;
#include &lt;org/allbinary/logic/system/security/licensing/GDGameClientInformationInterfaceFactory.h&gt;
#include &lt;string&gt;
#include &lt;type_traits&gt;
#include &lt;vector&gt;
template&lt;class T, class A&gt; static bool cppDesktopNull(const std::vector&lt;T,A&gt;&amp; value) { return value.empty(); }
template&lt;class T&gt; static bool cppDesktopNull(const T&amp; value) {
    if constexpr (std::is_same_v&lt;T, std::string&gt;) return value.empty();
    else if constexpr (std::is_pointer_v&lt;T&gt;) return value == nullptr;
    else return false;
}


            #include &lt;cstdint&gt;
            #include &lt;memory&gt;
            #include &lt;string&gt;
            #include "java/lang/String.h"

        
            #include "java/lang/Object.h"
        
            #include "java/lang/Exception.h"
        
#include &lt;org/allbinary/animation/AnimationBehavior.h&gt;

      
#include &lt;org/allbinary/animation/special/SpecialAnimation.h&gt;

      
#include &lt;org/allbinary/logic/communication/log/LogUtil.h&gt;

      
#include &lt;org/allbinary/logic/string/StringMaker.h&gt;

      
#include &lt;org/allbinary/string/CommonStrings.h&gt;

      
#include &lt;org/allbinary/logic/NullUtil.h&gt;

      
#include &lt;org/allbinary/util/BasicArrayList.h&gt;

      
#include &lt;org/allbinary/util/BasicArrayListD.h&gt;

      
#include &lt;org/allbinary/TsUtil.h&gt;

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if __has_include("org/allbinary/game/canvas/GD0SpecialAnimationGlobals.h")
#include "org/allbinary/game/canvas/GD0SpecialAnimationGlobals.h"
#elif __has_include("GD0SpecialAnimationGlobals.h")
#include "GD0SpecialAnimationGlobals.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0SpecialAnimationImageResources.h")
#include "org/allbinary/game/canvas/GD0SpecialAnimationImageResources.h"
#elif __has_include("GD0SpecialAnimationImageResources.h")
#include "GD0SpecialAnimationImageResources.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0SpecialAnimationGDResources.h")
#include "org/allbinary/game/canvas/GD0SpecialAnimationGDResources.h"
#elif __has_include("GD0SpecialAnimationGDResources.h")
#include "GD0SpecialAnimationGDResources.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0Game0ExternalLinkLayoutGDNode.h")
#include "org/allbinary/game/canvas/GD0Game0ExternalLinkLayoutGDNode.h"
#elif __has_include("GD0Game0ExternalLinkLayoutGDNode.h")
#include "GD0Game0ExternalLinkLayoutGDNode.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0Game1ExternalLinkLayoutGDNode.h")
#include "org/allbinary/game/canvas/GD0Game1ExternalLinkLayoutGDNode.h"
#elif __has_include("GD0Game1ExternalLinkLayoutGDNode.h")
#include "GD0Game1ExternalLinkLayoutGDNode.h"
#endif
//LayoutExternalEvent name=</xsl:text><xsl:value-of select="translate(/game/layouts[1]/name,' ','')"/><xsl:text>
decltype(GD0SpecialAnimationExternalLayoutGDNodes::instance) GD0SpecialAnimationExternalLayoutGDNodes::instance = NullUtil::getInstance()-&gt;NULL_OBJECT;

    auto GD0SpecialAnimationExternalLayoutGDNodes::getInstance() -&gt; GD0SpecialAnimationExternalLayoutGDNodes* { static std::unique_ptr&lt;GD0SpecialAnimationExternalLayoutGDNodes&gt; value(new GD0SpecialAnimationExternalLayoutGDNodes()); return value.get(); }


    auto GD0SpecialAnimationExternalLayoutGDNodes::createSpecialAnimationImageResources() -&gt; GD0SpecialAnimationImageResources*{

        try {
            


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return GD0SpecialAnimationImageResources::getInstanceOrCreate();;

                //: 
} catch(Exception&amp; e) 
            {
this-&gt;logUtil-&gt;put(JavaString::valueOf(this-&gt;commonStrings-&gt;EXCEPTION_LABEL) +JavaString::valueOf("GD0SpecialAnimationImageResources"), this, this-&gt;commonStrings-&gt;CONSTRUCTOR, &amp;e);
    
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return nullptr;
}


    auto GD0SpecialAnimationExternalLayoutGDNodes::createSpecialAnimationGDResources() -&gt; GD0SpecialAnimationGDResources*{

        try {
            


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return GD0SpecialAnimationGDResources::getInstanceOrCreate();;

                //: 
} catch(Exception&amp; e) 
            {
this-&gt;logUtil-&gt;put(this-&gt;commonStrings-&gt;EXCEPTION, this, this-&gt;commonStrings-&gt;CONSTRUCTOR, &amp;e);
    
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return nullptr;
}


GD0SpecialAnimationExternalLayoutGDNodes::GD0SpecialAnimationExternalLayoutGDNodes() : SpecialAnimation(AnimationBehavior::getInstance()), globals(GD0SpecialAnimationGlobals::getInstance()), layoutNameList(new BasicArrayListD()), layoutGDNodeList(new BasicArrayListD()){

                        //super/this constructor call is in the constructor initializer list.
                        

                            //For kotlin this is before the body of the constructor.
                    

        try {
            this-&gt;logUtil-&gt;putF(this-&gt;commonStrings-&gt;START, this, this-&gt;commonStrings-&gt;CONSTRUCTOR);
    

    GD0SpecialAnimationImageResources* imageResources = this-&gt;createSpecialAnimationImageResources();;
    

    GD0SpecialAnimationGDResources* resources = this-&gt;createSpecialAnimationGDResources();;
    
GD0Game0ExternalLinkLayoutGDNode::getInstance()-&gt;init(imageResources, resources);
    
([](auto* receiver, auto&amp;&amp;... values) -&gt; decltype(receiver-&gt;add(values...)) { if (auto* widget = dynamic_cast&lt;ImmutableBasicArrayList*&gt;(receiver)) return widget-&gt;ImmutableBasicArrayList::add(values...); return receiver-&gt;add(values...); }(this-&gt;layoutNameList, "LandscapeBases"));;
</xsl:text>
</xsl:template>

<xsl:template name="part12313">
<xsl:text>    
([](auto* receiver, auto&amp;&amp;... values) -&gt; decltype(receiver-&gt;add(values...)) { if (auto* widget = dynamic_cast&lt;ImmutableBasicArrayList*&gt;(receiver)) return widget-&gt;ImmutableBasicArrayList::add(values...); return receiver-&gt;add(values...); }(this-&gt;layoutGDNodeList, this-&gt;globals-&gt;LandscapeBasesGDNode));;
    
GD0Game1ExternalLinkLayoutGDNode::getInstance()-&gt;init(imageResources, resources);
    
([](auto* receiver, auto&amp;&amp;... values) -&gt; decltype(receiver-&gt;add(values...)) { if (auto* widget = dynamic_cast&lt;ImmutableBasicArrayList*&gt;(receiver)) return widget-&gt;ImmutableBasicArrayList::add(values...); return receiver-&gt;add(values...); }(this-&gt;layoutNameList, "PortraitBases"));;
    
([](auto* receiver, auto&amp;&amp;... values) -&gt; decltype(receiver-&gt;add(values...)) { if (auto* widget = dynamic_cast&lt;ImmutableBasicArrayList*&gt;(receiver)) return widget-&gt;ImmutableBasicArrayList::add(values...); return receiver-&gt;add(values...); }(this-&gt;layoutGDNodeList, this-&gt;globals-&gt;PortraitBasesGDNode));;
    
this-&gt;logUtil-&gt;putF(this-&gt;commonStrings-&gt;END, this, this-&gt;commonStrings-&gt;CONSTRUCTOR);
    

                //: 
} catch(Exception&amp; e) 
            {
this-&gt;logUtil-&gt;put(this-&gt;commonStrings-&gt;EXCEPTION, this, this-&gt;commonStrings-&gt;CONSTRUCTOR, &amp;e);
    
}

}




        #endif //ORG_ALLBINARY_GAME_CANVAS_GD0SPECIALANIMATIONEXTERNALLAYOUTGDNODES_CPP</xsl:text>
</xsl:template>

<xsl:template name="part13868">
<xsl:text>/* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_GD1SPECIALANIMATIONEXTERNALLAYOUTGDNODES_H
        #define ORG_ALLBINARY_GAME_CANVAS_GD1SPECIALANIMATIONEXTERNALLAYOUTGDNODES_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include &lt;cstdint&gt;
            #include &lt;memory&gt;
            #include &lt;string&gt;
            #include "java/lang/String.h"
        
            #include "java/lang/Object.h"
        
            #include "java/lang/Exception.h"
        
class AnimationBehavior;
#include &lt;org/allbinary/animation/special/SpecialAnimation.h&gt;



class NullUtil;
class BasicArrayList;
class BasicArrayListD;

















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if !__has_include("org/allbinary/game/canvas/GD1SpecialAnimationGlobals.h") &amp;&amp; __has_include("GD1SpecialAnimationGlobals.h")
#include "GD1SpecialAnimationGlobals.h"
#else
class GD1SpecialAnimationGlobals;
#endif
#if !__has_include("org/allbinary/game/canvas/GD1SpecialAnimationImageResources.h") &amp;&amp; __has_include("GD1SpecialAnimationImageResources.h")
#include "GD1SpecialAnimationImageResources.h"
#else
class GD1SpecialAnimationImageResources;
#endif
#if !__has_include("org/allbinary/game/canvas/GD1SpecialAnimationGDResources.h") &amp;&amp; __has_include("GD1SpecialAnimationGDResources.h")
#include "GD1SpecialAnimationGDResources.h"
#else
class GD1SpecialAnimationGDResources;
#endif

                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        //LayoutExternalEvent name=Title
class GD1SpecialAnimationExternalLayoutGDNodes: public SpecialAnimation {

    private: static Object* instance;

    public: static GD1SpecialAnimationExternalLayoutGDNodes* getInstance();

    private: GD1SpecialAnimationGlobals* globals;

    public: BasicArrayList* layoutNameList;

    public: BasicArrayList* layoutGDNodeList;

    private: GD1SpecialAnimationImageResources* createSpecialAnimationImageResources();

    private: GD1SpecialAnimationGDResources* createSpecialAnimationGDResources();

private: GD1SpecialAnimationExternalLayoutGDNodes();


};

            


        #endif //ORG_ALLBINARY_GAME_CANVAS_GD1SPECIALANIMATIONEXTERNALLAYOUTGDNODES_H

        
        #if defined(JAVA_COMPLETE_TYPES) &amp;&amp; !defined(ORG_ALLBINARY_GAME_CANVAS_GD1SPECIALANIMATIONEXTERNALLAYOUTGDNODES_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_CANVAS_GD1SPECIALANIMATIONEXTERNALLAYOUTGDNODES_H_COMPLETE
        #if __has_include(&lt;org/allbinary/animation/AnimationBehavior.h&gt;)
#include &lt;org/allbinary/animation/AnimationBehavior.h&gt;
#endif
#if __has_include(&lt;org/allbinary/animation/special/SpecialAnimation.h&gt;)
#include &lt;org/allbinary/animation/special/SpecialAnimation.h&gt;
#endif



#if __has_include(&lt;org/allbinary/logic/NullUtil.h&gt;)
#include &lt;org/allbinary/logic/NullUtil.h&gt;
#endif
#if __has_include(&lt;org/allbinary/util/BasicArrayList.h&gt;)
#include &lt;org/allbinary/util/BasicArrayList.h&gt;
#endif
#if __has_include(&lt;org/allbinary/util/BasicArrayListD.h&gt;)
#include &lt;org/allbinary/util/BasicArrayListD.h&gt;
#endif

#if __has_include("org/allbinary/game/canvas/GD1SpecialAnimationGlobals.h")
#include "org/allbinary/game/canvas/GD1SpecialAnimationGlobals.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD1SpecialAnimationImageResources.h")
#include "org/allbinary/game/canvas/GD1SpecialAnimationImageResources.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD1SpecialAnimationGDResources.h")
#include "org/allbinary/game/canvas/GD1SpecialAnimationGDResources.h"
#endif

        #endif
//@@ABSOURCE@@
/* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_GD1SPECIALANIMATIONEXTERNALLAYOUTGDNODES_CPP
        #define ORG_ALLBINARY_GAME_CANVAS_GD1SPECIALANIMATIONEXTERNALLAYOUTGDNODES_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/canvas/GD1SpecialAnimationExternalLayoutGDNodes.h"
        
#include &lt;org/allbinary/game/init/GDGameStaticInitializerFactory.h&gt;
#include &lt;org/allbinary/logic/system/security/licensing/GDGameClientInformationInterfaceFactory.h&gt;
#include &lt;string&gt;
#include &lt;type_traits&gt;
#include &lt;vector&gt;
template&lt;class T, class A&gt; static bool cppDesktopNull(const std::vector&lt;T,A&gt;&amp; value) { return value.empty(); }
template&lt;class T&gt; static bool cppDesktopNull(const T&amp; value) {
    if constexpr (std::is_same_v&lt;T, std::string&gt;) return value.empty();
    else if constexpr (std::is_pointer_v&lt;T&gt;) return value == nullptr;
    else return false;
}


            #include &lt;cstdint&gt;
            #include &lt;memory&gt;
            #include &lt;string&gt;
            #include "java/lang/String.h"

        
            #include "java/lang/Object.h"
        
            #include "java/lang/Exception.h"
        
#include &lt;org/allbinary/animation/AnimationBehavior.h&gt;

      
#include &lt;org/allbinary/animation/special/SpecialAnimation.h&gt;

      
#include &lt;org/allbinary/logic/communication/log/LogUtil.h&gt;

      
#include &lt;org/allbinary/logic/string/StringMaker.h&gt;

      
#include &lt;org/allbinary/string/CommonStrings.h&gt;

      
#include &lt;org/allbinary/logic/NullUtil.h&gt;

      
#include &lt;org/allbinary/util/BasicArrayList.h&gt;

      
#include &lt;org/allbinary/util/BasicArrayListD.h&gt;

      
#include &lt;org/allbinary/TsUtil.h&gt;

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if __has_include("org/allbinary/game/canvas/GD1SpecialAnimationGlobals.h")
#include "org/allbinary/game/canvas/GD1SpecialAnimationGlobals.h"
#elif __has_include("GD1SpecialAnimationGlobals.h")
#include "GD1SpecialAnimationGlobals.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD1SpecialAnimationImageResources.h")
#include "org/allbinary/game/canvas/GD1SpecialAnimationImageResources.h"
#elif __has_include("GD1SpecialAnimationImageResources.h")
#include "GD1SpecialAnimationImageResources.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD1SpecialAnimationGDResources.h")
#include "org/allbinary/game/canvas/GD1SpecialAnimationGDResources.h"
#elif __has_include("GD1SpecialAnimationGDResources.h")
#include "GD1SpecialAnimationGDResources.h"
#endif
//LayoutExternalEvent name=Title
decltype(GD1SpecialAnimationExternalLayoutGDNodes::instance) GD1SpecialAnimationExternalLayoutGDNodes::instance = NullUtil::getInstance()-&gt;NULL_OBJECT;

    auto GD1SpecialAnimationExternalLayoutGDNodes::getInstance() -&gt; GD1SpecialAnimationExternalLayoutGDNodes* { static std::unique_ptr&lt;GD1SpecialAnimationExternalLayoutGDNodes&gt; value(new GD1SpecialAnimationExternalLayoutGDNodes()); return value.get(); }


    auto GD1SpecialAnimationExternalLayoutGDNodes::createSpecialAnimationImageResources() -&gt; GD1SpecialAnimationImageResources*{

        try {
            


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return GD1SpecialAnimationImageResources::getInstanceOrCreate();;

                //: 
} catch(Exception&amp; e) 
            {
this-&gt;logUtil-&gt;put(JavaString::valueOf(this-&gt;commonStrings-&gt;EXCEPTION_LABEL) +JavaString::valueOf("GD1SpecialAnimationImageResources"), this, this-&gt;commonStrings-&gt;CONSTRUCTOR, &amp;e);
    
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return nullptr;
}


    auto GD1SpecialAnimationExternalLayoutGDNodes::createSpecialAnimationGDResources() -&gt; GD1SpecialAnimationGDResources*{

        try {
            


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return GD1SpecialAnimationGDResources::getInstanceOrCreate();;

                //: 
} catch(Exception&amp; e) 
            {
this-&gt;logUtil-&gt;put(this-&gt;commonStrings-&gt;EXCEPTION, this, this-&gt;commonStrings-&gt;CONSTRUCTOR, &amp;e);
    
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return nullptr;
}


GD1SpecialAnimationExternalLayoutGDNodes::GD1SpecialAnimationExternalLayoutGDNodes() : SpecialAnimation(AnimationBehavior::getInstance()), globals(GD1SpecialAnimationGlobals::getInstance()), layoutNameList(new BasicArrayListD()), layoutGDNodeList(new BasicArrayListD()){

                        //super/this constructor call is in the constructor initializer list.
                        

                            //For kotlin this is before the body of the constructor.
                    

        try {
            this-&gt;logUtil-&gt;putF(this-&gt;commonStrings-&gt;START, this, this-&gt;commonStrings-&gt;CONSTRUCTOR);
    

    GD1SpecialAnimationImageResources* imageResources = this-&gt;createSpecialAnimationImageResources();;
    

    GD1SpecialAnimationGDResources* resources = this-&gt;createSpecialAnimationGDResources();;
    
this-&gt;logUtil-&gt;putF(this-&gt;commonStrings-&gt;END, this, this-&gt;commonStrings-&gt;CONSTRUCTOR);
    

                //: 
} catch(Exception&amp; e) 
            {
this-&gt;logUtil-&gt;put(this-&gt;commonStrings-&gt;EXCEPTION, this, this-&gt;commonStrings-&gt;CONSTRUCTOR, &amp;e);
    
}

}




        #endif //ORG_ALLBINARY_GAME_CANVAS_GD1SPECIALANIMATIONEXTERNALLAYOUTGDNODES_CPP</xsl:text>
</xsl:template>
</xsl:stylesheet>
