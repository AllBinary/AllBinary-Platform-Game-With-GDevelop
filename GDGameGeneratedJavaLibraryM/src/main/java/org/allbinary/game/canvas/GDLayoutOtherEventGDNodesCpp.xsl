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
<xsl:variable name="node17091" select="number(substring(generate-id($events[1]),2)) - 65536"/>
<xsl:variable name="node17114" select="number(substring(generate-id($events[2]),2)) - 65536"/>
<xsl:variable name="node17416" select="number(substring(generate-id($events[5]),2)) - 65536"/>
<xsl:variable name="node17461" select="number(substring(generate-id($events[6]),2)) - 65536"/>
<xsl:variable name="node17506" select="number(substring(generate-id($events[7]),2)) - 65536"/>
<xsl:variable name="node17551" select="number(substring(generate-id($events[8]),2)) - 65536"/>
<xsl:variable name="node17626" select="number(substring(generate-id($events[10]),2)) - 65536"/>
<xsl:variable name="node17688" select="number(substring(generate-id($events[12]),2)) - 65536"/>
<xsl:variable name="node17722" select="number(substring(generate-id($events[13]),2)) - 65536"/>
<xsl:variable name="node17773" select="number(substring(generate-id($events[14]),2)) - 65536"/>
<xsl:variable name="node17831" select="number(substring(generate-id($events[16]),2)) - 65536"/>
<xsl:variable name="node17859" select="number(substring(generate-id($events[17]),2)) - 65536"/>
<xsl:variable name="node17910" select="number(substring(generate-id($events[18]),2)) - 65536"/>
<xsl:variable name="node17956" select="number(substring(generate-id($events[19]),2)) - 65536"/>
<xsl:variable name="node17979" select="number(substring(generate-id($events[20]),2)) - 65536"/>
<xsl:variable name="node18127" select="number(substring(generate-id($events[21]),2)) - 65536"/>
<xsl:variable name="node18188" select="number(substring(generate-id($events[22]),2)) - 65536"/>
<xsl:variable name="node18241" select="number(substring(generate-id($events[24]),2)) - 65536"/>
<xsl:variable name="node18301" select="number(substring(generate-id($events[25]),2)) - 65536"/>
<xsl:variable name="node18375" select="number(substring(generate-id($events[26]),2)) - 65536"/>
<xsl:variable name="node18397" select="number(substring(generate-id($events[27]),2)) - 65536"/>
<xsl:variable name="node18456" select="number(substring(generate-id($events[28]),2)) - 65536"/>
<xsl:variable name="node18551" select="number(substring(generate-id($events[29]),2)) - 65536"/>
<xsl:variable name="node18610" select="number(substring(generate-id($events[30]),2)) - 65536"/>
<xsl:variable name="node18701" select="number(substring(generate-id($events[31]),2)) - 65536"/>
<xsl:variable name="node18711" select="number(substring(generate-id($events[32]),2)) - 65536"/>
<xsl:variable name="node18770" select="number(substring(generate-id($events[33]),2)) - 65536"/>
<xsl:variable name="node18890" select="number(substring(generate-id($events[34]),2)) - 65536"/>
<xsl:variable name="node18965" select="number(substring(generate-id($events[36]),2)) - 65536"/>
<xsl:variable name="node18970" select="number(substring(generate-id($events[37]),2)) - 65536"/>
<xsl:variable name="node19029" select="number(substring(generate-id($events[38]),2)) - 65536"/>
<xsl:variable name="node19072" select="number(substring(generate-id($events[39]),2)) - 65536"/>
<xsl:variable name="node19166" select="number(substring(generate-id($events[41]),2)) - 65536"/>
<xsl:variable name="node19236" select="number(substring(generate-id($events[43]),2)) - 65536"/>
<xsl:variable name="node19296" select="number(substring(generate-id($events[44]),2)) - 65536"/>
<xsl:variable name="node19356" select="number(substring(generate-id($events[45]),2)) - 65536"/>
<xsl:variable name="node19416" select="number(substring(generate-id($events[46]),2)) - 65536"/>
<xsl:variable name="node19476" select="number(substring(generate-id($events[47]),2)) - 65536"/>
<xsl:variable name="node19536" select="number(substring(generate-id($events[48]),2)) - 65536"/>
<xsl:variable name="node19559" select="number(substring(generate-id($events[49]),2)) - 65536"/>
<xsl:variable name="node19652" select="number(substring(generate-id($events[50]),2)) - 65536"/>
<xsl:variable name="node19676" select="number(substring(generate-id($events[51]),2)) - 65536"/>
<xsl:variable name="node19719" select="number(substring(generate-id($events[52]),2)) - 65536"/>
<xsl:variable name="node19743" select="number(substring(generate-id($events[53]),2)) - 65536"/>
<xsl:variable name="node19786" select="number(substring(generate-id($events[54]),2)) - 65536"/>
<xsl:variable name="node19810" select="number(substring(generate-id($events[55]),2)) - 65536"/>
<xsl:variable name="node19883" select="number(substring(generate-id($events[56]),2)) - 65536"/>
<xsl:variable name="node19906" select="number(substring(generate-id($events[57]),2)) - 65536"/>
<xsl:variable name="node19925" select="number(substring(generate-id($events[58]),2)) - 65536"/>
<xsl:variable name="node19968" select="number(substring(generate-id($events[59]),2)) - 65536"/>
<xsl:variable name="node19987" select="number(substring(generate-id($events[60]),2)) - 65536"/>
<xsl:variable name="node20030" select="number(substring(generate-id($events[61]),2)) - 65536"/>
<xsl:variable name="node20049" select="number(substring(generate-id($events[62]),2)) - 65536"/>
<xsl:variable name="node20121" select="number(substring(generate-id($events[63]),2)) - 65536"/>
<xsl:variable name="node20144" select="number(substring(generate-id($events[64]),2)) - 65536"/>
<xsl:variable name="node20258" select="number(substring(generate-id($events[65]),2)) - 65536"/>
<xsl:variable name="node20354" select="number(substring(generate-id($events[66]),2)) - 65536"/>
<xsl:variable name="node20432" select="number(substring(generate-id($events[67]),2)) - 65536"/>
<xsl:variable name="node20455" select="number(substring(generate-id($events[68]),2)) - 65536"/>
<xsl:variable name="node20497" select="number(substring(generate-id($events[69]),2)) - 65536"/>
<xsl:variable name="node20520" select="number(substring(generate-id($events[70]),2)) - 65536"/>
<xsl:variable name="node20543" select="number(substring(generate-id($events[71]),2)) - 65536"/>
<xsl:variable name="node20603" select="number(substring(generate-id($events[72]),2)) - 65536"/>
<xsl:variable name="node20699" select="number(substring(generate-id($events[73]),2)) - 65536"/>
<xsl:variable name="node20722" select="number(substring(generate-id($events[74]),2)) - 65536"/>
<xsl:variable name="node20744" select="number(substring(generate-id($events[75]),2)) - 65536"/>
<xsl:variable name="node20805" select="number(substring(generate-id($events[76]),2)) - 65536"/>
<xsl:variable name="node20828" select="number(substring(generate-id($events[77]),2)) - 65536"/>
<xsl:variable name="node20877" select="number(substring(generate-id($events[78]),2)) - 65536"/>
<xsl:variable name="node20991" select="number(substring(generate-id($events[79]),2)) - 65536"/>
<xsl:variable name="node21014" select="number(substring(generate-id($events[80]),2)) - 65536"/>
<xsl:variable name="node21072" select="number(substring(generate-id($events[81]),2)) - 65536"/>
<xsl:variable name="node21095" select="number(substring(generate-id($events[82]),2)) - 65536"/>
<xsl:variable name="node21119" select="number(substring(generate-id($events[83]),2)) - 65536"/>
<xsl:variable name="node21172" select="number(substring(generate-id($events[85]),2)) - 65536"/>
<xsl:variable name="node21241" select="number(substring(generate-id($events[86]),2)) - 65536"/>
<xsl:variable name="node21267" select="number(substring(generate-id($events[87]),2)) - 65536"/>
<xsl:variable name="node22250" select="number(substring(generate-id($events[1]),2)) - 65536"/>
<xsl:variable name="node22387" select="number(substring(generate-id($events[3]),2)) - 65536"/>
<xsl:variable name="node22424" select="number(substring(generate-id($events[4]),2)) - 65536"/>
<xsl:template match="/">
<xsl:choose>
<xsl:when test="$index=0">
<xsl:call-template name="part0"/>
<xsl:call-template name="part12112"/>
<xsl:call-template name="part24207"/>
<xsl:call-template name="part36287"/>
<xsl:call-template name="part48415"/>
<xsl:call-template name="part60488"/>
<xsl:call-template name="part72587"/>
<xsl:call-template name="part84818"/>
</xsl:when>
<xsl:when test="$index=1">
<xsl:call-template name="part95292"/>
<xsl:call-template name="part107412"/>
</xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene or node partition</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="part0">
<xsl:text>/*objectsGroupsAsString=,Enemy,
        */
        
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_GD0SPECIALANIMATIONOTHEREVENTGDNODES_H
        #define ORG_ALLBINARY_GAME_CANVAS_GD0SPECIALANIMATIONOTHEREVENTGDNODES_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include &lt;cstdint&gt;
            #include &lt;memory&gt;
            #include &lt;string&gt;
            #include "java/lang/String.h"
        
            #include "java/lang/Object.h"
        
            #include "java/lang/Exception.h"
        
            #include "java/lang/RuntimeException.h"
        







class AnimationBehavior;
#include &lt;org/allbinary/animation/special/SpecialAnimation.h&gt;

class GDExtensionGDNodes;




class GameTickDisplayInfoSingleton;

class GDObjectStrings;








class StringUtil;





class NullUtil;
class ArrayUtil;
class SmallIntegerSingletonFactory;
class GDUtil;
class GD0BuiltIn0GDNodes;
class GD0BuiltIn0GDNodes;
class GD0BuiltIn1GDNodes;
class GD0BuiltIn0GDNodes;
class GD0BuiltIn1GDNodes;
class GD0BuiltIn0GDNodes;
class GD0BuiltIn1GDNodes;
class GD0BuiltIn1GDNodes;
class GD0BuiltIn0GDNodes;
class GD0BuiltIn0GDNodes;
class GD0BuiltIn0GDNodes;
class GD0BuiltIn1GDNodes;
class GD0BuiltIn0GDNodes;
class GD0BuiltIn1GDNodes;
class GD0BuiltIn1GDNodes;
class GD0BuiltIn1GDNodes;
class GD0BuiltIn1GDNodes;
class GD0BuiltIn0GDNodes;
class GD0BuiltIn0GDNodes;
class GD0BuiltIn1GDNodes;
class GD0BuiltIn1GDNodes;
class GD0BuiltIn1GDNodes;
class GD0BuiltIn0GDNodes;
class GD0BuiltIn0GDNodes;
class GD0BuiltIn0GDNodes;
class GD0BuiltIn0GDNodes;
class GD0BuiltIn0GDNodes;
class GD0BuiltIn0GDNodes;
class GD0BuiltIn1GDNodes;
class GD0BuiltIn0GDNodes;
class GD0BuiltIn1GDNodes;
class GD0BuiltIn0GDNodes;
class GD0BuiltIn1GDNodes;
class GD0BuiltIn1GDNodes;
class GD0BuiltIn1GDNodes;
class GD0BuiltIn1GDNodes;
class GD0BuiltIn1GDNodes;
class GD0BuiltIn1GDNodes;
class GD0BuiltIn1GDNodes;
class GD0BuiltIn1GDNodes;
class GD0BuiltIn0GDNodes;
class GD0BuiltIn1GDNodes;
class GD0BuiltIn1GDNodes;
class GD0BuiltIn0GDNodes;
class GD0BuiltIn1GDNodes;
class GD0BuiltIn0GDNodes;
class GD0BuiltIn0GDNodes;
class GD0BuiltIn1GDNodes;
class GD0BuiltIn1GDNodes;
class GD0BuiltIn1GDNodes;
class GD0BuiltIn1GDNodes;
class GD0BuiltIn0GDNodes;
class GD0BuiltIn1GDNodes;
class GD0BuiltIn0GDNodes;
class GD0BuiltIn0GDNodes;
class GD0BuiltIn1GDNodes;
class GD0BuiltIn0GDNodes;
class GD0BuiltIn0GDNodes;
class GD0BuiltIn1GDNodes;
class GD0BuiltIn1GDNodes;
class GD0BuiltIn0GDNodes;
class GD0BuiltIn0GDNodes;
class GD0BuiltIn0GDNodes;
class GD0BuiltIn1GDNodes;
class GD0BuiltIn0GDNodes;
class GD0BuiltIn0GDNodes;
class GD0BuiltIn1GDNodes;
class GD0BuiltIn1GDNodes;
class GD0BuiltIn1GDNodes;
class GD0BuiltIn0GDNodes;
class GD0BuiltIn0GDNodes;
class GD0BuiltIn0GDNodes;
class GD0BuiltIn1GDNodes;
class GD0BuiltIn1GDNodes;
class GD0BuiltIn0GDNodes;
class GD0BuiltIn0GDNodes;
class GD0BuiltIn1GDNodes;
















                                        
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
#if !__has_include("org/allbinary/game/canvas/GD0GDObjectsFactory.h") &amp;&amp; __has_include("GD0GDObjectsFactory.h")
#include "GD0GDObjectsFactory.h"
#else
class GD0GDObjectsFactory;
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
#if !__has_include("org/allbinary/game/canvas/GD0LayoutUtil.h") &amp;&amp; __has_include("GD0LayoutUtil.h")
#include "GD0LayoutUtil.h"
#else
class GD0LayoutUtil;
#endif

                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        //LayoutOtherEvent name=</xsl:text><xsl:value-of select="translate(/game/layouts[1]/name,' ','')"/><xsl:text>
class GD0SpecialAnimationOtherEventGDNodes: public SpecialAnimation {

    private: static Object* instance;

    public: static GD0SpecialAnimationOtherEventGDNodes* getInstance();

    private: StringUtil* stringUtil;

    private: NullUtil* nullUtil;

    private: ArrayUtil* arrayUtil;

    private: GameTickDisplayInfoSingleton* gameTickDisplayInfoSingleton;

    private: SmallIntegerSingletonFactory* smallIntegerSingletonFactory;

    private: GDObjectStrings* objectStrings;

    private: GDUtil* gdUtil;

    private: GDGameGlobals* gameGlobals;

    private: GDExtensionGDNodes* gdExtensionGDNodes;

    private: GD0SpecialAnimationGlobals* globals;

    private: GD0GDObjectsFactory* gdObjectsFactory;

    private: GD0SpecialAnimationImageResources* imageResources;

    private: GD0SpecialAnimationGDResources* resources;

private: GD0SpecialAnimationOtherEventGDNodes();


};

            


        #endif //ORG_ALLBINARY_GAME_CANVAS_GD0SPECIALANIMATIONOTHEREVENTGDNODES_H

        
        #if defined(JAVA_COMPLETE_TYPES) &amp;&amp; !defined(ORG_ALLBINARY_GAME_CANVAS_GD0SPECIALANIMATIONOTHEREVENTGDNODES_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_CANVAS_GD0SPECIALANIMATIONOTHEREVENTGDNODES_H_COMPLETE
        






#if __has_include(&lt;org/allbinary/animation/AnimationBehavior.h&gt;)
#include &lt;org/allbinary/animation/AnimationBehavior.h&gt;
#endif
#if __has_include(&lt;org/allbinary/animation/special/SpecialAnimation.h&gt;)
#include &lt;org/allbinary/animation/special/SpecialAnimation.h&gt;
#endif

#if __has_include(&lt;org/allbinary/game/canvas/GDExtensionGDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/GDExtensionGDNodes.h&gt;
#endif




#if __has_include(&lt;org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton.h&gt;)
#include &lt;org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton.h&gt;
#endif

#if __has_include(&lt;org/allbinary/game/layout/GDObjectStrings.h&gt;)
#include &lt;org/allbinary/game/layout/GDObjectStrings.h&gt;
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
#if __has_include(&lt;org/allbinary/logic/math/SmallIntegerSingletonFactory.h&gt;)
#include &lt;org/allbinary/logic/math/SmallIntegerSingletonFactory.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/layout/GDUtil.h&gt;)
#include &lt;org/allbinary/game/layout/GDUtil.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/node/builtin/GD0BuiltIn0GDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/node/builtin/GD0BuiltIn0GDNodes.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/node/builtin/GD0BuiltIn0GDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/node/builtin/GD0BuiltIn0GDNodes.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/node/builtin/GD0BuiltIn0GDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/node/builtin/GD0BuiltIn0GDNodes.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/node/builtin/GD0BuiltIn0GDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/node/builtin/GD0BuiltIn0GDNodes.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/node/builtin/GD0BuiltIn0GDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/node/builtin/GD0BuiltIn0GDNodes.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/node/builtin/GD0BuiltIn0GDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/node/builtin/GD0BuiltIn0GDNodes.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/node/builtin/GD0BuiltIn0GDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/node/builtin/GD0BuiltIn0GDNodes.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/node/builtin/GD0BuiltIn0GDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/node/builtin/GD0BuiltIn0GDNodes.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/node/builtin/GD0BuiltIn0GDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/node/builtin/GD0BuiltIn0GDNodes.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/node/builtin/GD0BuiltIn0GDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/node/builtin/GD0BuiltIn0GDNodes.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/node/builtin/GD0BuiltIn0GDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/node/builtin/GD0BuiltIn0GDNodes.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/node/builtin/GD0BuiltIn0GDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/node/builtin/GD0BuiltIn0GDNodes.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/node/builtin/GD0BuiltIn0GDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/node/builtin/GD0BuiltIn0GDNodes.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/node/builtin/GD0BuiltIn0GDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/node/builtin/GD0BuiltIn0GDNodes.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/node/builtin/GD0BuiltIn0GDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/node/builtin/GD0BuiltIn0GDNodes.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/node/builtin/GD0BuiltIn0GDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/node/builtin/GD0BuiltIn0GDNodes.h&gt;
</xsl:text>
</xsl:template>

<xsl:template name="part12112">
<xsl:text>#endif
#if __has_include(&lt;org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/node/builtin/GD0BuiltIn0GDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/node/builtin/GD0BuiltIn0GDNodes.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/node/builtin/GD0BuiltIn0GDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/node/builtin/GD0BuiltIn0GDNodes.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/node/builtin/GD0BuiltIn0GDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/node/builtin/GD0BuiltIn0GDNodes.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/node/builtin/GD0BuiltIn0GDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/node/builtin/GD0BuiltIn0GDNodes.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/node/builtin/GD0BuiltIn0GDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/node/builtin/GD0BuiltIn0GDNodes.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/node/builtin/GD0BuiltIn0GDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/node/builtin/GD0BuiltIn0GDNodes.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/node/builtin/GD0BuiltIn0GDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/node/builtin/GD0BuiltIn0GDNodes.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/node/builtin/GD0BuiltIn0GDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/node/builtin/GD0BuiltIn0GDNodes.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/node/builtin/GD0BuiltIn0GDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/node/builtin/GD0BuiltIn0GDNodes.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/node/builtin/GD0BuiltIn0GDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/node/builtin/GD0BuiltIn0GDNodes.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/node/builtin/GD0BuiltIn0GDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/node/builtin/GD0BuiltIn0GDNodes.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/node/builtin/GD0BuiltIn0GDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/node/builtin/GD0BuiltIn0GDNodes.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/node/builtin/GD0BuiltIn0GDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/node/builtin/GD0BuiltIn0GDNodes.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/node/builtin/GD0BuiltIn0GDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/node/builtin/GD0BuiltIn0GDNodes.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/node/builtin/GD0BuiltIn0GDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/node/builtin/GD0BuiltIn0GDNodes.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/node/builtin/GD0BuiltIn0GDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/node/builtin/GD0BuiltIn0GDNodes.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/node/builtin/GD0BuiltIn0GDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/node/builtin/GD0BuiltIn0GDNodes.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/node/builtin/GD0BuiltIn0GDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/node/builtin/GD0BuiltIn0GDNodes.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/node/builtin/GD0BuiltIn0GDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/node/builtin/GD0BuiltIn0GDNodes.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/node/builtin/GD0BuiltIn0GDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/node/builtin/GD0BuiltIn0GDNodes.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/node/builtin/GD0BuiltIn0GDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/node/builtin/GD0BuiltIn0GDNodes.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes.h&gt;
#endif
#if __has_include("org/allbinary/game/canvas/GDGameGlobals.h")
#include "org/allbinary/game/canvas/GDGameGlobals.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0SpecialAnimationGlobals.h")
#include "org/allbinary/game/canvas/GD0SpecialAnimationGlobals.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GDObjectsFactory.h")
#include "org/allbinary/game/canvas/GD0GDObjectsFactory.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0SpecialAnimationImageResources.h")
#include "org/allbinary/game/canvas/GD0SpecialAnimationImageResources.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0SpecialAnimationGDResources.h")
#include "org/allbinary/game/canvas/GD0SpecialAnimationGDResources.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0LayoutUtil.h")
#include "org/allbinary/game/canvas/GD0LayoutUtil.h"
#endif

        #endif
//@@ABSOURCE@@
/*objectsGroupsAsString=,Enemy,
        */
        
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_GD0SPECIALANIMATIONOTHEREVENTGDNODES_CPP
        #define ORG_ALLBINARY_GAME_CANVAS_GD0SPECIALANIMATIONOTHEREVENTGDNODES_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/canvas/GD0SpecialAnimationOtherEventGDNodes.h"
        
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
        
            #include "java/lang/RuntimeException.h"
        
#include &lt;javax/microedition/lcdui/Graphics.h&gt;

      
#include &lt;javax/microedition/lcdui/Image.h&gt;

      
#include &lt;org/json/me/JSONArray.h&gt;

      
#include &lt;org/json/me/JSONObject.h&gt;

      
#include &lt;org/allbinary/AndroidUtil.h&gt;

      
#include &lt;org/allbinary/J2MEUtil.h&gt;

      
#include &lt;org/allbinary/game/layout/GDConfig.h&gt;

      
#include &lt;org/allbinary/animation/AnimationBehavior.h&gt;

      
#include &lt;org/allbinary/animation/special/SpecialAnimation.h&gt;

      
#include &lt;org/allbinary/game/configuration/persistance/JSONPersistance.h&gt;

      
#include &lt;org/allbinary/game/canvas/GDExtensionGDNodes.h&gt;

      
#include &lt;org/allbinary/game/layer/GDGameLayer.h&gt;

      
#include &lt;org/allbinary/game/layer/GDGameLayerFactory.h&gt;

      
#include &lt;org/allbinary/game/layout/GDNode.h&gt;

      
#include &lt;org/allbinary/game/layer/special/TempGameLayerUtil.h&gt;

      
#include &lt;org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton.h&gt;

      
#include &lt;org/allbinary/game/layout/GDObject.h&gt;

      
#include &lt;org/allbinary/game/layout/GDObjectStrings.h&gt;

      
#include &lt;org/allbinary/game/layer/AllBinaryGameLayerManager.h&gt;

      
#include &lt;org/allbinary/game/layer/CollidableCompositeLayer.h&gt;
</xsl:text>
</xsl:template>

<xsl:template name="part24207">
<xsl:text>
      
#include &lt;org/allbinary/game/layer/identification/GroupLayerManagerListener.h&gt;

      
#include &lt;org/allbinary/game/rand/MyRandomFactory.h&gt;

      
#include &lt;org/allbinary/input/motion/gesture/MotionGestureInput.h&gt;

      
#include &lt;org/allbinary/input/motion/gesture/observer/MotionGestureEvent.h&gt;

      
#include &lt;org/allbinary/string/CommonStrings.h&gt;

      
#include &lt;org/allbinary/string/CommonSeps.h&gt;

      
#include &lt;org/allbinary/logic/string/StringUtil.h&gt;

      
#include &lt;org/allbinary/logic/string/StringMaker.h&gt;

      
#include &lt;org/allbinary/logic/io/file/FileSystem.h&gt;

      
#include &lt;org/allbinary/logic/communication/log/LogUtil.h&gt;

      
#include &lt;org/allbinary/util/BasicArrayList.h&gt;

      
#include &lt;org/allbinary/util/BasicArrayListD.h&gt;

      
#include &lt;org/allbinary/logic/NullUtil.h&gt;

      
#include &lt;org/allbinary/util/ArrayUtil.h&gt;

      
#include &lt;org/allbinary/logic/math/SmallIntegerSingletonFactory.h&gt;

      
#include &lt;org/allbinary/game/layout/GDUtil.h&gt;

      
#include &lt;org/allbinary/game/canvas/node/builtin/GD0BuiltIn0GDNodes.h&gt;

      
#include &lt;org/allbinary/game/canvas/node/builtin/GD0BuiltIn0GDNodes.h&gt;

      
#include &lt;org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes.h&gt;

      
#include &lt;org/allbinary/game/canvas/node/builtin/GD0BuiltIn0GDNodes.h&gt;

      
#include &lt;org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes.h&gt;

      
#include &lt;org/allbinary/game/canvas/node/builtin/GD0BuiltIn0GDNodes.h&gt;

      
#include &lt;org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes.h&gt;

      
#include &lt;org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes.h&gt;

      
#include &lt;org/allbinary/game/canvas/node/builtin/GD0BuiltIn0GDNodes.h&gt;

      
#include &lt;org/allbinary/game/canvas/node/builtin/GD0BuiltIn0GDNodes.h&gt;

      
#include &lt;org/allbinary/game/canvas/node/builtin/GD0BuiltIn0GDNodes.h&gt;

      
#include &lt;org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes.h&gt;

      
#include &lt;org/allbinary/game/canvas/node/builtin/GD0BuiltIn0GDNodes.h&gt;

      
#include &lt;org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes.h&gt;

      
#include &lt;org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes.h&gt;

      
#include &lt;org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes.h&gt;

      
#include &lt;org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes.h&gt;

      
#include &lt;org/allbinary/game/canvas/node/builtin/GD0BuiltIn0GDNodes.h&gt;

      
#include &lt;org/allbinary/game/canvas/node/builtin/GD0BuiltIn0GDNodes.h&gt;

      
#include &lt;org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes.h&gt;

      
#include &lt;org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes.h&gt;

      
#include &lt;org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes.h&gt;

      
#include &lt;org/allbinary/game/canvas/node/builtin/GD0BuiltIn0GDNodes.h&gt;

      
#include &lt;org/allbinary/game/canvas/node/builtin/GD0BuiltIn0GDNodes.h&gt;

      
#include &lt;org/allbinary/game/canvas/node/builtin/GD0BuiltIn0GDNodes.h&gt;

      
#include &lt;org/allbinary/game/canvas/node/builtin/GD0BuiltIn0GDNodes.h&gt;

      
#include &lt;org/allbinary/game/canvas/node/builtin/GD0BuiltIn0GDNodes.h&gt;

      
#include &lt;org/allbinary/game/canvas/node/builtin/GD0BuiltIn0GDNodes.h&gt;

      
#include &lt;org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes.h&gt;

      
#include &lt;org/allbinary/game/canvas/node/builtin/GD0BuiltIn0GDNodes.h&gt;

      
#include &lt;org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes.h&gt;

      
#include &lt;org/allbinary/game/canvas/node/builtin/GD0BuiltIn0GDNodes.h&gt;

      
#include &lt;org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes.h&gt;

      
#include &lt;org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes.h&gt;

      
#include &lt;org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes.h&gt;

      
#include &lt;org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes.h&gt;

      
#include &lt;org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes.h&gt;

      
#include &lt;org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes.h&gt;

      
#include &lt;org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes.h&gt;

      
#include &lt;org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes.h&gt;

      
#include &lt;org/allbinary/game/canvas/node/builtin/GD0BuiltIn0GDNodes.h&gt;

      
#include &lt;org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes.h&gt;

      
#include &lt;org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes.h&gt;

      
#include &lt;org/allbinary/game/canvas/node/builtin/GD0BuiltIn0GDNodes.h&gt;

      
#include &lt;org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes.h&gt;

      
#include &lt;org/allbinary/game/canvas/node/builtin/GD0BuiltIn0GDNodes.h&gt;

      
#include &lt;org/allbinary/game/canvas/node/builtin/GD0BuiltIn0GDNodes.h&gt;

      
#include &lt;org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes.h&gt;

      
#include &lt;org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes.h&gt;

      
#include &lt;org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes.h&gt;

      
#include &lt;org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes.h&gt;

      
#include &lt;org/allbinary/game/canvas/node/builtin/GD0BuiltIn0GDNodes.h&gt;

      
#include &lt;org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes.h&gt;

      
#include &lt;org/allbinary/game/canvas/node/builtin/GD0BuiltIn0GDNodes.h&gt;

      
#include &lt;org/allbinary/game/canvas/node/builtin/GD0BuiltIn0GDNodes.h&gt;

      
#include &lt;org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes.h&gt;

      
#include &lt;org/allbinary/game/canvas/node/builtin/GD0BuiltIn0GDNodes.h&gt;

      
#include &lt;org/allbinary/game/canvas/node/builtin/GD0BuiltIn0GDNodes.h&gt;

      
#include &lt;org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes.h&gt;

      
#include &lt;org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes.h&gt;

      
#include &lt;org/allbinary/game/canvas/node/builtin/GD0BuiltIn0GDNodes.h&gt;

      
#include &lt;org/allbinary/game/canvas/node/builtin/GD0BuiltIn0GDNodes.h&gt;

      
#include &lt;org/allbinary/game/canvas/node/builtin/GD0BuiltIn0GDNodes.h&gt;

      
#include &lt;org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes.h&gt;

      
#include &lt;org/allbinary/game/canvas/node/builtin/GD0BuiltIn0GDNodes.h&gt;

      
#include &lt;org/allbinary/game/canvas/node/builtin/GD0BuiltIn0GDNodes.h&gt;

      
#include &lt;org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes.h&gt;

      
#include &lt;org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes.h&gt;

      
#include &lt;org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes.h&gt;

      
#include &lt;org/allbinary/game/canvas/node/builtin/GD0BuiltIn0GDNodes.h&gt;

      
#include &lt;org/allbinary/game/canvas/node/builtin/GD0BuiltIn0GDNodes.h&gt;

      
#include &lt;org/allbinary/game/canvas/node/builtin/GD0BuiltIn0GDNodes.h&gt;

      
#include &lt;org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes.h&gt;

      
#include &lt;org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes.h&gt;

      
#include &lt;org/allbinary/game/canvas/node/builtin/GD0BuiltIn0GDNodes.h&gt;

      
#include &lt;org/allbinary/game/canvas/node/builtin/GD0BuiltIn0GDNodes.h&gt;

      
#include &lt;org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes.h&gt;

      
















                                        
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
#if __has_include("org/allbinary/game/canvas/GD0GDObjectsFactory.h")
#include "org/allbinary/game/canvas/GD0GDObjectsFactory.h"
#elif __has_include("GD0GDObjectsFactory.h")
#include "GD0GDObjectsFactory.h"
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
#if __has_include("org/allbinary/game/canvas/GD0LayoutUtil.h")
#include "org/allbinary/game/canvas/GD0LayoutUtil.h"
#elif __has_include("GD0LayoutUtil.h")
#include "GD0LayoutUtil.h"
#endif
//LayoutOtherEvent name=</xsl:text><xsl:value-of select="translate(/game/layouts[1]/name,' ','')"/><xsl:text>
decltype(GD0SpecialAnimationOtherEventGDNodes::instance) GD0SpecialAnimationOtherEventGDNodes::instance = NullUtil::getInstance()-&gt;NULL_OBJECT;

    auto GD0SpecialAnimationOtherEventGDNodes::getInstance() -&gt; GD0SpecialAnimationOtherEventGDNodes* { static std::unique_ptr&lt;GD0SpecialAnimationOtherEventGDNodes&gt; value(new GD0SpecialAnimationOtherEventGDNodes()); return value.get(); }


GD0SpecialAnimationOtherEventGDNodes::GD0SpecialAnimationOtherEventGDNodes() : SpecialAnimation(AnimationBehavior::getInstance()), stringUtil(StringUtil::getInstance()), nullUtil(NullUtil::getInstance()), arrayUtil(ArrayUtil::getInstance()), gameTickDisplayInfoSingleton(GameTickDisplayInfoSingleton::getInstance()), smallIntegerSingletonFactory(SmallIntegerSingletonFactory::getInstance()), objectStrings(GDObjectStrings::getInstance()), gdUtil(GDUtil::getInstance()), gameGlobals(GDGameGlobals::getInstance()), gdExtensionGDNodes(GDExtensionGDNodes::getInstance()), globals(GD0SpecialAnimationGlobals::getInstance()), gdObjectsFactory(GD0GDObjectsFactory::getInstance()), imageResources(GD0SpecialAnimationImageResources::getInstance()), resources(GD0SpecialAnimationGDResources::getInstance()){

                        //super/this constructor call is in the constructor initializer list.
                        

                            //For kotlin this is before the body of the constructor.
                    

        try {
            this-&gt;logUtil-&gt;putF(this-&gt;commonStrings-&gt;START, this, this-&gt;commonStrings-&gt;CONSTRUCTOR);
    

    float scale = GD0LayoutUtil::getInstance()-&gt;scale;;
    

    int32_t scaleLayout = 1;;
    

    float scaleTouchButtons = 1.0;;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17091"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node17091"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17091"/><xsl:text>]= GD0BuiltIn0GDNodes::getInstance()-&gt;NODE_</xsl:text><xsl:value-of select="$node17091"/><xsl:text>;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17114"/><xsl:text>] != 
                                    nullptr
                                )
                        
</xsl:text>
</xsl:template>

<xsl:template name="part36287">
<xsl:text>                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node17114"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17114"/><xsl:text>]= GD0BuiltIn0GDNodes::getInstance()-&gt;NODE_</xsl:text><xsl:value-of select="$node17114"/><xsl:text>;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17416"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node17416"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17416"/><xsl:text>]= GD0BuiltIn1GDNodes::getInstance()-&gt;NODE_</xsl:text><xsl:value-of select="$node17416"/><xsl:text>;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17461"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node17461"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17461"/><xsl:text>]= GD0BuiltIn0GDNodes::getInstance()-&gt;NODE_</xsl:text><xsl:value-of select="$node17461"/><xsl:text>;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17506"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node17506"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17506"/><xsl:text>]= GD0BuiltIn1GDNodes::getInstance()-&gt;NODE_</xsl:text><xsl:value-of select="$node17506"/><xsl:text>;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17551"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node17551"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17551"/><xsl:text>]= GD0BuiltIn0GDNodes::getInstance()-&gt;NODE_</xsl:text><xsl:value-of select="$node17551"/><xsl:text>;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17626"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node17626"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17626"/><xsl:text>]= GD0BuiltIn1GDNodes::getInstance()-&gt;NODE_</xsl:text><xsl:value-of select="$node17626"/><xsl:text>;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17688"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node17688"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17688"/><xsl:text>]= GD0BuiltIn1GDNodes::getInstance()-&gt;NODE_</xsl:text><xsl:value-of select="$node17688"/><xsl:text>;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17722"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node17722"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17722"/><xsl:text>]= GD0BuiltIn0GDNodes::getInstance()-&gt;NODE_</xsl:text><xsl:value-of select="$node17722"/><xsl:text>;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17773"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node17773"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17773"/><xsl:text>]= GD0BuiltIn0GDNodes::getInstance()-&gt;NODE_</xsl:text><xsl:value-of select="$node17773"/><xsl:text>;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17831"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node17831"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17831"/><xsl:text>]= GD0BuiltIn0GDNodes::getInstance()-&gt;NODE_</xsl:text><xsl:value-of select="$node17831"/><xsl:text>;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17859"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node17859"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17859"/><xsl:text>]= GD0BuiltIn1GDNodes::getInstance()-&gt;NODE_</xsl:text><xsl:value-of select="$node17859"/><xsl:text>;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17910"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node17910"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17910"/><xsl:text>]= GD0BuiltIn0GDNodes::getInstance()-&gt;NODE_</xsl:text><xsl:value-of select="$node17910"/><xsl:text>;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17956"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node17956"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17956"/><xsl:text>]= GD0BuiltIn1GDNodes::getInstance()-&gt;NODE_</xsl:text><xsl:value-of select="$node17956"/><xsl:text>;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17979"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node17979"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17979"/><xsl:text>]= GD0BuiltIn1GDNodes::getInstance()-&gt;NODE_</xsl:text><xsl:value-of select="$node17979"/><xsl:text>;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18127"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node18127"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18127"/><xsl:text>]= GD0BuiltIn1GDNodes::getInstance()-&gt;NODE_</xsl:text><xsl:value-of select="$node18127"/><xsl:text>;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18188"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node18188"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18188"/><xsl:text>]= GD0BuiltIn1GDNodes::getInstance()-&gt;NODE_</xsl:text><xsl:value-of select="$node18188"/><xsl:text>;
</xsl:text>
</xsl:template>

<xsl:template name="part48415">
<xsl:text>    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18241"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node18241"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18241"/><xsl:text>]= GD0BuiltIn0GDNodes::getInstance()-&gt;NODE_</xsl:text><xsl:value-of select="$node18241"/><xsl:text>;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18301"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node18301"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18301"/><xsl:text>]= GD0BuiltIn0GDNodes::getInstance()-&gt;NODE_</xsl:text><xsl:value-of select="$node18301"/><xsl:text>;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18375"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node18375"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18375"/><xsl:text>]= GD0BuiltIn1GDNodes::getInstance()-&gt;NODE_</xsl:text><xsl:value-of select="$node18375"/><xsl:text>;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18397"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node18397"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18397"/><xsl:text>]= GD0BuiltIn1GDNodes::getInstance()-&gt;NODE_</xsl:text><xsl:value-of select="$node18397"/><xsl:text>;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18456"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node18456"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18456"/><xsl:text>]= GD0BuiltIn1GDNodes::getInstance()-&gt;NODE_</xsl:text><xsl:value-of select="$node18456"/><xsl:text>;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18551"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node18551"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18551"/><xsl:text>]= GD0BuiltIn0GDNodes::getInstance()-&gt;NODE_</xsl:text><xsl:value-of select="$node18551"/><xsl:text>;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18610"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node18610"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18610"/><xsl:text>]= GD0BuiltIn0GDNodes::getInstance()-&gt;NODE_</xsl:text><xsl:value-of select="$node18610"/><xsl:text>;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18701"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node18701"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18701"/><xsl:text>]= GD0BuiltIn0GDNodes::getInstance()-&gt;NODE_</xsl:text><xsl:value-of select="$node18701"/><xsl:text>;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18711"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node18711"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18711"/><xsl:text>]= GD0BuiltIn0GDNodes::getInstance()-&gt;NODE_</xsl:text><xsl:value-of select="$node18711"/><xsl:text>;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18770"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node18770"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18770"/><xsl:text>]= GD0BuiltIn0GDNodes::getInstance()-&gt;NODE_</xsl:text><xsl:value-of select="$node18770"/><xsl:text>;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18890"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node18890"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18890"/><xsl:text>]= GD0BuiltIn0GDNodes::getInstance()-&gt;NODE_</xsl:text><xsl:value-of select="$node18890"/><xsl:text>;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18965"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node18965"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18965"/><xsl:text>]= GD0BuiltIn1GDNodes::getInstance()-&gt;NODE_</xsl:text><xsl:value-of select="$node18965"/><xsl:text>;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18970"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node18970"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18970"/><xsl:text>]= GD0BuiltIn0GDNodes::getInstance()-&gt;NODE_</xsl:text><xsl:value-of select="$node18970"/><xsl:text>;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19029"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node19029"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19029"/><xsl:text>]= GD0BuiltIn1GDNodes::getInstance()-&gt;NODE_</xsl:text><xsl:value-of select="$node19029"/><xsl:text>;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19072"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node19072"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19072"/><xsl:text>]= GD0BuiltIn0GDNodes::getInstance()-&gt;NODE_</xsl:text><xsl:value-of select="$node19072"/><xsl:text>;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19166"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node19166"/><xsl:text>");
</xsl:text>
</xsl:template>

<xsl:template name="part60488">
<xsl:text>                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19166"/><xsl:text>]= GD0BuiltIn1GDNodes::getInstance()-&gt;NODE_</xsl:text><xsl:value-of select="$node19166"/><xsl:text>;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19236"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node19236"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19236"/><xsl:text>]= GD0BuiltIn1GDNodes::getInstance()-&gt;NODE_</xsl:text><xsl:value-of select="$node19236"/><xsl:text>;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19296"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node19296"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19296"/><xsl:text>]= GD0BuiltIn1GDNodes::getInstance()-&gt;NODE_</xsl:text><xsl:value-of select="$node19296"/><xsl:text>;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19356"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node19356"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19356"/><xsl:text>]= GD0BuiltIn1GDNodes::getInstance()-&gt;NODE_</xsl:text><xsl:value-of select="$node19356"/><xsl:text>;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19416"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node19416"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19416"/><xsl:text>]= GD0BuiltIn1GDNodes::getInstance()-&gt;NODE_</xsl:text><xsl:value-of select="$node19416"/><xsl:text>;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19476"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node19476"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19476"/><xsl:text>]= GD0BuiltIn1GDNodes::getInstance()-&gt;NODE_</xsl:text><xsl:value-of select="$node19476"/><xsl:text>;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19536"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node19536"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19536"/><xsl:text>]= GD0BuiltIn1GDNodes::getInstance()-&gt;NODE_</xsl:text><xsl:value-of select="$node19536"/><xsl:text>;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19559"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node19559"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19559"/><xsl:text>]= GD0BuiltIn1GDNodes::getInstance()-&gt;NODE_</xsl:text><xsl:value-of select="$node19559"/><xsl:text>;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19652"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node19652"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19652"/><xsl:text>]= GD0BuiltIn0GDNodes::getInstance()-&gt;NODE_</xsl:text><xsl:value-of select="$node19652"/><xsl:text>;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19676"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node19676"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19676"/><xsl:text>]= GD0BuiltIn1GDNodes::getInstance()-&gt;NODE_</xsl:text><xsl:value-of select="$node19676"/><xsl:text>;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19719"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node19719"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19719"/><xsl:text>]= GD0BuiltIn1GDNodes::getInstance()-&gt;NODE_</xsl:text><xsl:value-of select="$node19719"/><xsl:text>;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19743"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node19743"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19743"/><xsl:text>]= GD0BuiltIn0GDNodes::getInstance()-&gt;NODE_</xsl:text><xsl:value-of select="$node19743"/><xsl:text>;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19786"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node19786"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19786"/><xsl:text>]= GD0BuiltIn1GDNodes::getInstance()-&gt;NODE_</xsl:text><xsl:value-of select="$node19786"/><xsl:text>;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19810"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node19810"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19810"/><xsl:text>]= GD0BuiltIn0GDNodes::getInstance()-&gt;NODE_</xsl:text><xsl:value-of select="$node19810"/><xsl:text>;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19883"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node19883"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19883"/><xsl:text>]= GD0BuiltIn0GDNodes::getInstance()-&gt;NODE_</xsl:text><xsl:value-of select="$node19883"/><xsl:text>;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19906"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node19906"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19906"/><xsl:text>]= GD0BuiltIn1GDNodes::getInstance()-&gt;NODE_</xsl:text><xsl:value-of select="$node19906"/><xsl:text>;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19925"/><xsl:text>] != 
</xsl:text>
</xsl:template>

<xsl:template name="part72587">
<xsl:text>                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node19925"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19925"/><xsl:text>]= GD0BuiltIn1GDNodes::getInstance()-&gt;NODE_</xsl:text><xsl:value-of select="$node19925"/><xsl:text>;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19968"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node19968"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19968"/><xsl:text>]= GD0BuiltIn1GDNodes::getInstance()-&gt;NODE_</xsl:text><xsl:value-of select="$node19968"/><xsl:text>;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19987"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node19987"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19987"/><xsl:text>]= GD0BuiltIn1GDNodes::getInstance()-&gt;NODE_</xsl:text><xsl:value-of select="$node19987"/><xsl:text>;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20030"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node20030"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20030"/><xsl:text>]= GD0BuiltIn0GDNodes::getInstance()-&gt;NODE_</xsl:text><xsl:value-of select="$node20030"/><xsl:text>;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20049"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node20049"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20049"/><xsl:text>]= GD0BuiltIn1GDNodes::getInstance()-&gt;NODE_</xsl:text><xsl:value-of select="$node20049"/><xsl:text>;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20121"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node20121"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20121"/><xsl:text>]= GD0BuiltIn0GDNodes::getInstance()-&gt;NODE_</xsl:text><xsl:value-of select="$node20121"/><xsl:text>;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20144"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node20144"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20144"/><xsl:text>]= GD0BuiltIn0GDNodes::getInstance()-&gt;NODE_</xsl:text><xsl:value-of select="$node20144"/><xsl:text>;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20258"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node20258"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20258"/><xsl:text>]= GD0BuiltIn1GDNodes::getInstance()-&gt;NODE_</xsl:text><xsl:value-of select="$node20258"/><xsl:text>;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20354"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node20354"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20354"/><xsl:text>]= GD0BuiltIn0GDNodes::getInstance()-&gt;NODE_</xsl:text><xsl:value-of select="$node20354"/><xsl:text>;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20432"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node20432"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20432"/><xsl:text>]= GD0BuiltIn0GDNodes::getInstance()-&gt;NODE_</xsl:text><xsl:value-of select="$node20432"/><xsl:text>;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20455"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node20455"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20455"/><xsl:text>]= GD0BuiltIn1GDNodes::getInstance()-&gt;NODE_</xsl:text><xsl:value-of select="$node20455"/><xsl:text>;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20497"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node20497"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20497"/><xsl:text>]= GD0BuiltIn1GDNodes::getInstance()-&gt;NODE_</xsl:text><xsl:value-of select="$node20497"/><xsl:text>;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20520"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node20520"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20520"/><xsl:text>]= GD0BuiltIn0GDNodes::getInstance()-&gt;NODE_</xsl:text><xsl:value-of select="$node20520"/><xsl:text>;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20543"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node20543"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20543"/><xsl:text>]= GD0BuiltIn0GDNodes::getInstance()-&gt;NODE_</xsl:text><xsl:value-of select="$node20543"/><xsl:text>;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20603"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node20603"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20603"/><xsl:text>]= GD0BuiltIn0GDNodes::getInstance()-&gt;NODE_</xsl:text><xsl:value-of select="$node20603"/><xsl:text>;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20699"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node20699"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20699"/><xsl:text>]= GD0BuiltIn1GDNodes::getInstance()-&gt;NODE_</xsl:text><xsl:value-of select="$node20699"/><xsl:text>;
</xsl:text>
</xsl:template>

<xsl:template name="part84818">
<xsl:text>    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20722"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node20722"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20722"/><xsl:text>]= GD0BuiltIn0GDNodes::getInstance()-&gt;NODE_</xsl:text><xsl:value-of select="$node20722"/><xsl:text>;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20744"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node20744"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20744"/><xsl:text>]= GD0BuiltIn0GDNodes::getInstance()-&gt;NODE_</xsl:text><xsl:value-of select="$node20744"/><xsl:text>;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20805"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node20805"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20805"/><xsl:text>]= GD0BuiltIn1GDNodes::getInstance()-&gt;NODE_</xsl:text><xsl:value-of select="$node20805"/><xsl:text>;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20828"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node20828"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20828"/><xsl:text>]= GD0BuiltIn1GDNodes::getInstance()-&gt;NODE_</xsl:text><xsl:value-of select="$node20828"/><xsl:text>;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20877"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node20877"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20877"/><xsl:text>]= GD0BuiltIn1GDNodes::getInstance()-&gt;NODE_</xsl:text><xsl:value-of select="$node20877"/><xsl:text>;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20991"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node20991"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20991"/><xsl:text>]= GD0BuiltIn0GDNodes::getInstance()-&gt;NODE_</xsl:text><xsl:value-of select="$node20991"/><xsl:text>;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node21014"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node21014"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node21014"/><xsl:text>]= GD0BuiltIn0GDNodes::getInstance()-&gt;NODE_</xsl:text><xsl:value-of select="$node21014"/><xsl:text>;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node21072"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node21072"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node21072"/><xsl:text>]= GD0BuiltIn0GDNodes::getInstance()-&gt;NODE_</xsl:text><xsl:value-of select="$node21072"/><xsl:text>;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node21095"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node21095"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node21095"/><xsl:text>]= GD0BuiltIn1GDNodes::getInstance()-&gt;NODE_</xsl:text><xsl:value-of select="$node21095"/><xsl:text>;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node21119"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node21119"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node21119"/><xsl:text>]= GD0BuiltIn1GDNodes::getInstance()-&gt;NODE_</xsl:text><xsl:value-of select="$node21119"/><xsl:text>;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node21172"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node21172"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node21172"/><xsl:text>]= GD0BuiltIn0GDNodes::getInstance()-&gt;NODE_</xsl:text><xsl:value-of select="$node21172"/><xsl:text>;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node21241"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node21241"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node21241"/><xsl:text>]= GD0BuiltIn0GDNodes::getInstance()-&gt;NODE_</xsl:text><xsl:value-of select="$node21241"/><xsl:text>;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node21267"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node21267"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node21267"/><xsl:text>]= GD0BuiltIn1GDNodes::getInstance()-&gt;NODE_</xsl:text><xsl:value-of select="$node21267"/><xsl:text>;
    
this-&gt;logUtil-&gt;putF(this-&gt;commonStrings-&gt;END, this, this-&gt;commonStrings-&gt;CONSTRUCTOR);
    

                //: 
} catch(Exception&amp; e) 
            {
this-&gt;logUtil-&gt;put(this-&gt;commonStrings-&gt;EXCEPTION, this, this-&gt;commonStrings-&gt;CONSTRUCTOR, &amp;e);
    
}

}




        #endif //ORG_ALLBINARY_GAME_CANVAS_GD0SPECIALANIMATIONOTHEREVENTGDNODES_CPP</xsl:text>
</xsl:template>

<xsl:template name="part95292">
<xsl:text>/*objectsGroupsAsString=,
        */
        
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_GD1SPECIALANIMATIONOTHEREVENTGDNODES_H
        #define ORG_ALLBINARY_GAME_CANVAS_GD1SPECIALANIMATIONOTHEREVENTGDNODES_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include &lt;cstdint&gt;
            #include &lt;memory&gt;
            #include &lt;string&gt;
            #include "java/lang/String.h"
        
            #include "java/lang/Object.h"
        
            #include "java/lang/Exception.h"
        
            #include "java/lang/RuntimeException.h"
        






class GDConfig;
class AnimationBehavior;
#include &lt;org/allbinary/animation/special/SpecialAnimation.h&gt;

class GDExtensionGDNodes;




class GameTickDisplayInfoSingleton;

class GDObjectStrings;








class StringUtil;





class NullUtil;
class ArrayUtil;
class SmallIntegerSingletonFactory;
class GDUtil;
class GD1BuiltIn0GDNodes;
class GD1BuiltIn1GDNodes;
class GD1BuiltIn0GDNodes;
















                                        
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
#if !__has_include("org/allbinary/game/canvas/GD1GDObjectsFactory.h") &amp;&amp; __has_include("GD1GDObjectsFactory.h")
#include "GD1GDObjectsFactory.h"
#else
class GD1GDObjectsFactory;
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
#if !__has_include("org/allbinary/game/canvas/GD1LayoutUtil.h") &amp;&amp; __has_include("GD1LayoutUtil.h")
#include "GD1LayoutUtil.h"
#else
class GD1LayoutUtil;
#endif

                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        //LayoutOtherEvent name=Title
class GD1SpecialAnimationOtherEventGDNodes: public SpecialAnimation {

    private: static Object* instance;

    public: static GD1SpecialAnimationOtherEventGDNodes* getInstance();

    private: StringUtil* stringUtil;

    private: NullUtil* nullUtil;

    private: ArrayUtil* arrayUtil;

    private: GameTickDisplayInfoSingleton* gameTickDisplayInfoSingleton;

    private: SmallIntegerSingletonFactory* smallIntegerSingletonFactory;

    private: GDObjectStrings* objectStrings;

    private: GDUtil* gdUtil;

    private: GDGameGlobals* gameGlobals;

    private: GDExtensionGDNodes* gdExtensionGDNodes;

    private: GD1SpecialAnimationGlobals* globals;

    private: GD1GDObjectsFactory* gdObjectsFactory;

    private: GD1SpecialAnimationImageResources* imageResources;

    private: GD1SpecialAnimationGDResources* resources;

private: GD1SpecialAnimationOtherEventGDNodes();


};

            


        #endif //ORG_ALLBINARY_GAME_CANVAS_GD1SPECIALANIMATIONOTHEREVENTGDNODES_H

        
        #if defined(JAVA_COMPLETE_TYPES) &amp;&amp; !defined(ORG_ALLBINARY_GAME_CANVAS_GD1SPECIALANIMATIONOTHEREVENTGDNODES_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_CANVAS_GD1SPECIALANIMATIONOTHEREVENTGDNODES_H_COMPLETE
        





#if __has_include(&lt;org/allbinary/game/layout/GDConfig.h&gt;)
#include &lt;org/allbinary/game/layout/GDConfig.h&gt;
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




#if __has_include(&lt;org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton.h&gt;)
#include &lt;org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton.h&gt;
#endif

#if __has_include(&lt;org/allbinary/game/layout/GDObjectStrings.h&gt;)
#include &lt;org/allbinary/game/layout/GDObjectStrings.h&gt;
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
#if __has_include(&lt;org/allbinary/logic/math/SmallIntegerSingletonFactory.h&gt;)
#include &lt;org/allbinary/logic/math/SmallIntegerSingletonFactory.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/layout/GDUtil.h&gt;)
#include &lt;org/allbinary/game/layout/GDUtil.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/node/builtin/GD1BuiltIn0GDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/node/builtin/GD1BuiltIn0GDNodes.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/node/builtin/GD1BuiltIn1GDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/node/builtin/GD1BuiltIn1GDNodes.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/node/builtin/GD1BuiltIn0GDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/node/builtin/GD1BuiltIn0GDNodes.h&gt;
#endif
#if __has_include("org/allbinary/game/canvas/GDGameGlobals.h")
#include "org/allbinary/game/canvas/GDGameGlobals.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD1SpecialAnimationGlobals.h")
#include "org/allbinary/game/canvas/GD1SpecialAnimationGlobals.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD1GDObjectsFactory.h")
#include "org/allbinary/game/canvas/GD1GDObjectsFactory.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD1SpecialAnimationImageResources.h")
#include "org/allbinary/game/canvas/GD1SpecialAnimationImageResources.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD1SpecialAnimationGDResources.h")
#include "org/allbinary/game/canvas/GD1SpecialAnimationGDResources.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD1LayoutUtil.h")
#include "org/allbinary/game/canvas/GD1LayoutUtil.h"
#endif

        #endif
//@@ABSOURCE@@
/*objectsGroupsAsString=,
        */
        
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_GD1SPECIALANIMATIONOTHEREVENTGDNODES_CPP
        #define ORG_ALLBINARY_GAME_CANVAS_GD1SPECIALANIMATIONOTHEREVENTGDNODES_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/canvas/GD1SpecialAnimationOtherEventGDNodes.h"
        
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
        
            #include "java/lang/RuntimeException.h"
        
#include &lt;javax/microedition/lcdui/Graphics.h&gt;

      
#include &lt;javax/microedition/lcdui/Image.h&gt;

      
#include &lt;org/json/me/JSONArray.h&gt;

      
#include &lt;org/json/me/JSONObject.h&gt;

      
#include &lt;org/allbinary/AndroidUtil.h&gt;

      
#include &lt;org/allbinary/J2MEUtil.h&gt;

      
#include &lt;org/allbinary/game/layout/GDConfig.h&gt;

      
#include &lt;org/allbinary/animation/AnimationBehavior.h&gt;

      
#include &lt;org/allbinary/animation/special/SpecialAnimation.h&gt;

      
#include &lt;org/allbinary/game/configuration/persistance/JSONPersistance.h&gt;

      
#include &lt;org/allbinary/game/canvas/GDExtensionGDNodes.h&gt;

      
#include &lt;org/allbinary/game/layer/GDGameLayer.h&gt;

      
#include &lt;org/allbinary/game/layer/GDGameLayerFactory.h&gt;

      
#include &lt;org/allbinary/game/layout/GDNode.h&gt;

      
#include &lt;org/allbinary/game/layer/special/TempGameLayerUtil.h&gt;

      
#include &lt;org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton.h&gt;

      
#include &lt;org/allbinary/game/layout/GDObject.h&gt;

      
#include &lt;org/allbinary/game/layout/GDObjectStrings.h&gt;

      
#include &lt;org/allbinary/game/layer/AllBinaryGameLayerManager.h&gt;

      
#include &lt;org/allbinary/game/layer/CollidableCompositeLayer.h&gt;

      
#include &lt;org/allbinary/game/layer/identification/GroupLayerManagerListener.h&gt;

      
#include &lt;org/allbinary/game/rand/MyRandomFactory.h&gt;

      
#include &lt;org/allbinary/input/motion/gesture/MotionGestureInput.h&gt;

      
#include &lt;org/allbinary/input/motion/gesture/observer/MotionGestureEvent.h&gt;

      
#include &lt;org/allbinary/string/CommonStrings.h&gt;

      
#include &lt;org/allbinary/string/CommonSeps.h&gt;

      
#include &lt;org/allbinary/logic/string/StringUtil.h&gt;

      
#include &lt;org/allbinary/logic/string/StringMaker.h&gt;

      
#include &lt;org/allbinary/logic/io/file/FileSystem.h&gt;

      
#include &lt;org/allbinary/logic/communication/log/LogUtil.h&gt;

      
#include &lt;org/allbinary/util/BasicArrayList.h&gt;

      
#include &lt;org/allbinary/util/BasicArrayListD.h&gt;

      
#include &lt;org/allbinary/logic/NullUtil.h&gt;

      
#include &lt;org/allbinary/util/ArrayUtil.h&gt;

      
#include &lt;org/allbinary/logic/math/SmallIntegerSingletonFactory.h&gt;

      
#include &lt;org/allbinary/game/layout/GDUtil.h&gt;

      
#include &lt;org/allbinary/game/canvas/node/builtin/GD1BuiltIn0GDNodes.h&gt;

      
#include &lt;org/allbinary/game/canvas/node/builtin/GD1BuiltIn1GDNodes.h&gt;

      
#include &lt;org/allbinary/game/canvas/node/builtin/GD1BuiltIn0GDNodes.h&gt;

      
















                                        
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
#if __has_include("org/allbinary/game/canvas/GD1GDObjectsFactory.h")
#include "org/allbinary/game/canvas/GD1GDObjectsFactory.h"
#elif __has_include("GD1GDObjectsFactory.h")
#include "GD1GDObjectsFactory.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD1SpecialAnimationImageResources.h")
#include "org/allbinary/game/canvas/GD1SpecialAnimationImageResources.h"
#elif __has_include("GD1SpecialAnimationImageResources.h")
#include "GD1SpecialAnimationImageResources.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD1SpecialAnimationGDResources.h")
</xsl:text>
</xsl:template>

<xsl:template name="part107412">
<xsl:text>#include "org/allbinary/game/canvas/GD1SpecialAnimationGDResources.h"
#elif __has_include("GD1SpecialAnimationGDResources.h")
#include "GD1SpecialAnimationGDResources.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD1LayoutUtil.h")
#include "org/allbinary/game/canvas/GD1LayoutUtil.h"
#elif __has_include("GD1LayoutUtil.h")
#include "GD1LayoutUtil.h"
#endif
//LayoutOtherEvent name=Title
decltype(GD1SpecialAnimationOtherEventGDNodes::instance) GD1SpecialAnimationOtherEventGDNodes::instance = NullUtil::getInstance()-&gt;NULL_OBJECT;

    auto GD1SpecialAnimationOtherEventGDNodes::getInstance() -&gt; GD1SpecialAnimationOtherEventGDNodes* { static std::unique_ptr&lt;GD1SpecialAnimationOtherEventGDNodes&gt; value(new GD1SpecialAnimationOtherEventGDNodes()); return value.get(); }


GD1SpecialAnimationOtherEventGDNodes::GD1SpecialAnimationOtherEventGDNodes() : SpecialAnimation(AnimationBehavior::getInstance()), stringUtil(StringUtil::getInstance()), nullUtil(NullUtil::getInstance()), arrayUtil(ArrayUtil::getInstance()), gameTickDisplayInfoSingleton(GameTickDisplayInfoSingleton::getInstance()), smallIntegerSingletonFactory(SmallIntegerSingletonFactory::getInstance()), objectStrings(GDObjectStrings::getInstance()), gdUtil(GDUtil::getInstance()), gameGlobals(GDGameGlobals::getInstance()), gdExtensionGDNodes(GDExtensionGDNodes::getInstance()), globals(GD1SpecialAnimationGlobals::getInstance()), gdObjectsFactory(GD1GDObjectsFactory::getInstance()), imageResources(GD1SpecialAnimationImageResources::getInstance()), resources(GD1SpecialAnimationGDResources::getInstance()){

                        //super/this constructor call is in the constructor initializer list.
                        

                            //For kotlin this is before the body of the constructor.
                    

        try {
            this-&gt;logUtil-&gt;putF(this-&gt;commonStrings-&gt;START, this, this-&gt;commonStrings-&gt;CONSTRUCTOR);
    

    float scale = GD1LayoutUtil::getInstance()-&gt;scale;;
    

    int32_t scaleLayout = 1;;
    

    float scaleTouchButtons = GDConfig::getInstance()-&gt;getGameScale(1.0, 1.0, 1.0);;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node22250"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node22250"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node22250"/><xsl:text>]= GD1BuiltIn0GDNodes::getInstance()-&gt;NODE_</xsl:text><xsl:value-of select="$node22250"/><xsl:text>;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node22387"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node22387"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node22387"/><xsl:text>]= GD1BuiltIn1GDNodes::getInstance()-&gt;NODE_</xsl:text><xsl:value-of select="$node22387"/><xsl:text>;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node22424"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node22424"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node22424"/><xsl:text>]= GD1BuiltIn0GDNodes::getInstance()-&gt;NODE_</xsl:text><xsl:value-of select="$node22424"/><xsl:text>;
    
this-&gt;logUtil-&gt;putF(this-&gt;commonStrings-&gt;END, this, this-&gt;commonStrings-&gt;CONSTRUCTOR);
    

                //: 
} catch(Exception&amp; e) 
            {
this-&gt;logUtil-&gt;put(this-&gt;commonStrings-&gt;EXCEPTION, this, this-&gt;commonStrings-&gt;CONSTRUCTOR, &amp;e);
    
}

}




        #endif //ORG_ALLBINARY_GAME_CANVAS_GD1SPECIALANIMATIONOTHEREVENTGDNODES_CPP</xsl:text>
</xsl:template>
</xsl:stylesheet>
