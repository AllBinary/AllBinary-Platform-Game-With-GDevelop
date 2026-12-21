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
<xsl:variable name="node17130" select="number(substring(generate-id($actions[1]),2)) - 65536"/>
<xsl:variable name="node17144" select="number(substring(generate-id($actions[2]),2)) - 65536"/>
<xsl:variable name="node17158" select="number(substring(generate-id($actions[3]),2)) - 65536"/>
<xsl:variable name="node17176" select="number(substring(generate-id($actions[4]),2)) - 65536"/>
<xsl:variable name="node17194" select="number(substring(generate-id($actions[5]),2)) - 65536"/>
<xsl:variable name="node17212" select="number(substring(generate-id($actions[6]),2)) - 65536"/>
<xsl:variable name="node17230" select="number(substring(generate-id($actions[7]),2)) - 65536"/>
<xsl:variable name="node17248" select="number(substring(generate-id($actions[8]),2)) - 65536"/>
<xsl:variable name="node17266" select="number(substring(generate-id($actions[9]),2)) - 65536"/>
<xsl:variable name="node17284" select="number(substring(generate-id($actions[10]),2)) - 65536"/>
<xsl:variable name="node17302" select="number(substring(generate-id($actions[11]),2)) - 65536"/>
<xsl:variable name="node17320" select="number(substring(generate-id($actions[12]),2)) - 65536"/>
<xsl:variable name="node17338" select="number(substring(generate-id($actions[13]),2)) - 65536"/>
<xsl:variable name="node17421" select="number(substring(generate-id($actions[14]),2)) - 65536"/>
<xsl:variable name="node17439" select="number(substring(generate-id($actions[15]),2)) - 65536"/>
<xsl:variable name="node17466" select="number(substring(generate-id($actions[16]),2)) - 65536"/>
<xsl:variable name="node17484" select="number(substring(generate-id($actions[17]),2)) - 65536"/>
<xsl:variable name="node17511" select="number(substring(generate-id($actions[18]),2)) - 65536"/>
<xsl:variable name="node17529" select="number(substring(generate-id($actions[19]),2)) - 65536"/>
<xsl:variable name="node17556" select="number(substring(generate-id($actions[20]),2)) - 65536"/>
<xsl:variable name="node17574" select="number(substring(generate-id($actions[21]),2)) - 65536"/>
<xsl:variable name="node17634" select="number(substring(generate-id($actions[22]),2)) - 65536"/>
<xsl:variable name="node17699" select="number(substring(generate-id($actions[23]),2)) - 65536"/>
<xsl:variable name="node17727" select="number(substring(generate-id($actions[24]),2)) - 65536"/>
<xsl:variable name="node17748" select="number(substring(generate-id($actions[25]),2)) - 65536"/>
<xsl:variable name="node17778" select="number(substring(generate-id($actions[26]),2)) - 65536"/>
<xsl:variable name="node17836" select="number(substring(generate-id($actions[27]),2)) - 65536"/>
<xsl:variable name="node17864" select="number(substring(generate-id($actions[28]),2)) - 65536"/>
<xsl:variable name="node17885" select="number(substring(generate-id($actions[29]),2)) - 65536"/>
<xsl:variable name="node17915" select="number(substring(generate-id($actions[30]),2)) - 65536"/>
<xsl:variable name="node17933" select="number(substring(generate-id($actions[31]),2)) - 65536"/>
<xsl:variable name="node18005" select="number(substring(generate-id($actions[32]),2)) - 65536"/>
<xsl:variable name="node18027" select="number(substring(generate-id($actions[33]),2)) - 65536"/>
<xsl:variable name="node18045" select="number(substring(generate-id($actions[34]),2)) - 65536"/>
<xsl:variable name="node18067" select="number(substring(generate-id($actions[35]),2)) - 65536"/>
<xsl:variable name="node18085" select="number(substring(generate-id($actions[36]),2)) - 65536"/>
<xsl:variable name="node18107" select="number(substring(generate-id($actions[37]),2)) - 65536"/>
<xsl:variable name="node18132" select="number(substring(generate-id($actions[38]),2)) - 65536"/>
<xsl:variable name="node18150" select="number(substring(generate-id($actions[39]),2)) - 65536"/>
<xsl:variable name="node18168" select="number(substring(generate-id($actions[40]),2)) - 65536"/>
<xsl:variable name="node18264" select="number(substring(generate-id($actions[41]),2)) - 65536"/>
<xsl:variable name="node18282" select="number(substring(generate-id($actions[42]),2)) - 65536"/>
<xsl:variable name="node18324" select="number(substring(generate-id($actions[43]),2)) - 65536"/>
<xsl:variable name="node18338" select="number(substring(generate-id($actions[44]),2)) - 65536"/>
<xsl:variable name="node18350" select="number(substring(generate-id($actions[45]),2)) - 65536"/>
<xsl:variable name="node18362" select="number(substring(generate-id($actions[46]),2)) - 65536"/>
<xsl:variable name="node18402" select="number(substring(generate-id($actions[47]),2)) - 65536"/>
<xsl:variable name="node18420" select="number(substring(generate-id($actions[48]),2)) - 65536"/>
<xsl:variable name="node18438" select="number(substring(generate-id($actions[49]),2)) - 65536"/>
<xsl:variable name="node18506" select="number(substring(generate-id($actions[50]),2)) - 65536"/>
<xsl:variable name="node18528" select="number(substring(generate-id($actions[51]),2)) - 65536"/>
<xsl:variable name="node18556" select="number(substring(generate-id($actions[52]),2)) - 65536"/>
<xsl:variable name="node18574" select="number(substring(generate-id($actions[53]),2)) - 65536"/>
<xsl:variable name="node18592" select="number(substring(generate-id($actions[54]),2)) - 65536"/>
<xsl:variable name="node18660" select="number(substring(generate-id($actions[55]),2)) - 65536"/>
<xsl:variable name="node18682" select="number(substring(generate-id($actions[56]),2)) - 65536"/>
<xsl:variable name="node18716" select="number(substring(generate-id($actions[57]),2)) - 65536"/>
<xsl:variable name="node18734" select="number(substring(generate-id($actions[58]),2)) - 65536"/>
<xsl:variable name="node18752" select="number(substring(generate-id($actions[59]),2)) - 65536"/>
<xsl:variable name="node18820" select="number(substring(generate-id($actions[60]),2)) - 65536"/>
<xsl:variable name="node18842" select="number(substring(generate-id($actions[61]),2)) - 65536"/>
<xsl:variable name="node18860" select="number(substring(generate-id($actions[62]),2)) - 65536"/>
<xsl:variable name="node18895" select="number(substring(generate-id($actions[63]),2)) - 65536"/>
<xsl:variable name="node18909" select="number(substring(generate-id($actions[64]),2)) - 65536"/>
<xsl:variable name="node18993" select="number(substring(generate-id($actions[65]),2)) - 65536"/>
<xsl:variable name="node19011" select="number(substring(generate-id($actions[66]),2)) - 65536"/>
<xsl:variable name="node19052" select="number(substring(generate-id($actions[67]),2)) - 65536"/>
<xsl:variable name="node19095" select="number(substring(generate-id($actions[68]),2)) - 65536"/>
<xsl:variable name="node19113" select="number(substring(generate-id($actions[69]),2)) - 65536"/>
<xsl:variable name="node19190" select="number(substring(generate-id($actions[70]),2)) - 65536"/>
<xsl:variable name="node19259" select="number(substring(generate-id($actions[71]),2)) - 65536"/>
<xsl:variable name="node19277" select="number(substring(generate-id($actions[72]),2)) - 65536"/>
<xsl:variable name="node19319" select="number(substring(generate-id($actions[73]),2)) - 65536"/>
<xsl:variable name="node19337" select="number(substring(generate-id($actions[74]),2)) - 65536"/>
<xsl:variable name="node19379" select="number(substring(generate-id($actions[75]),2)) - 65536"/>
<xsl:variable name="node19397" select="number(substring(generate-id($actions[76]),2)) - 65536"/>
<xsl:variable name="node19439" select="number(substring(generate-id($actions[77]),2)) - 65536"/>
<xsl:variable name="node19457" select="number(substring(generate-id($actions[78]),2)) - 65536"/>
<xsl:variable name="node19499" select="number(substring(generate-id($actions[79]),2)) - 65536"/>
<xsl:variable name="node19517" select="number(substring(generate-id($actions[80]),2)) - 65536"/>
<xsl:variable name="node19578" select="number(substring(generate-id($actions[81]),2)) - 65536"/>
<xsl:variable name="node19592" select="number(substring(generate-id($actions[82]),2)) - 65536"/>
<xsl:variable name="node19606" select="number(substring(generate-id($actions[83]),2)) - 65536"/>
<xsl:variable name="node19620" select="number(substring(generate-id($actions[84]),2)) - 65536"/>
<xsl:variable name="node19634" select="number(substring(generate-id($actions[85]),2)) - 65536"/>
<xsl:variable name="node19699" select="number(substring(generate-id($actions[86]),2)) - 65536"/>
<xsl:variable name="node19766" select="number(substring(generate-id($actions[87]),2)) - 65536"/>
<xsl:variable name="node19833" select="number(substring(generate-id($actions[88]),2)) - 65536"/>
<xsl:variable name="node19855" select="number(substring(generate-id($actions[89]),2)) - 65536"/>
<xsl:variable name="node19948" select="number(substring(generate-id($actions[90]),2)) - 65536"/>
<xsl:variable name="node20010" select="number(substring(generate-id($actions[91]),2)) - 65536"/>
<xsl:variable name="node20072" select="number(substring(generate-id($actions[92]),2)) - 65536"/>
<xsl:variable name="node20094" select="number(substring(generate-id($actions[93]),2)) - 65536"/>
<xsl:variable name="node20168" select="number(substring(generate-id($actions[94]),2)) - 65536"/>
<xsl:variable name="node20182" select="number(substring(generate-id($actions[95]),2)) - 65536"/>
<xsl:variable name="node20196" select="number(substring(generate-id($actions[96]),2)) - 65536"/>
<xsl:variable name="node20214" select="number(substring(generate-id($actions[97]),2)) - 65536"/>
<xsl:variable name="node20232" select="number(substring(generate-id($actions[98]),2)) - 65536"/>
<xsl:variable name="node20282" select="number(substring(generate-id($actions[99]),2)) - 65536"/>
<xsl:variable name="node20296" select="number(substring(generate-id($actions[100]),2)) - 65536"/>
<xsl:variable name="node20310" select="number(substring(generate-id($actions[101]),2)) - 65536"/>
<xsl:variable name="node20328" select="number(substring(generate-id($actions[102]),2)) - 65536"/>
<xsl:variable name="node20378" select="number(substring(generate-id($actions[103]),2)) - 65536"/>
<xsl:variable name="node20392" select="number(substring(generate-id($actions[104]),2)) - 65536"/>
<xsl:variable name="node20406" select="number(substring(generate-id($actions[105]),2)) - 65536"/>
<xsl:variable name="node20437" select="number(substring(generate-id($actions[106]),2)) - 65536"/>
<xsl:variable name="node20478" select="number(substring(generate-id($actions[107]),2)) - 65536"/>
<xsl:variable name="node20525" select="number(substring(generate-id($actions[108]),2)) - 65536"/>
<xsl:variable name="node20566" select="number(substring(generate-id($actions[109]),2)) - 65536"/>
<xsl:variable name="node20580" select="number(substring(generate-id($actions[110]),2)) - 65536"/>
<xsl:variable name="node20627" select="number(substring(generate-id($actions[111]),2)) - 65536"/>
<xsl:variable name="node20641" select="number(substring(generate-id($actions[112]),2)) - 65536"/>
<xsl:variable name="node20655" select="number(substring(generate-id($actions[113]),2)) - 65536"/>
<xsl:variable name="node20673" select="number(substring(generate-id($actions[114]),2)) - 65536"/>
<xsl:variable name="node20767" select="number(substring(generate-id($actions[115]),2)) - 65536"/>
<xsl:variable name="node20789" select="number(substring(generate-id($actions[116]),2)) - 65536"/>
<xsl:variable name="node20810" select="number(substring(generate-id($actions[117]),2)) - 65536"/>
<xsl:variable name="node20847" select="number(substring(generate-id($actions[118]),2)) - 65536"/>
<xsl:variable name="node20901" select="number(substring(generate-id($actions[119]),2)) - 65536"/>
<xsl:variable name="node20915" select="number(substring(generate-id($actions[120]),2)) - 65536"/>
<xsl:variable name="node20929" select="number(substring(generate-id($actions[121]),2)) - 65536"/>
<xsl:variable name="node20947" select="number(substring(generate-id($actions[122]),2)) - 65536"/>
<xsl:variable name="node20965" select="number(substring(generate-id($actions[123]),2)) - 65536"/>
<xsl:variable name="node21037" select="number(substring(generate-id($actions[124]),2)) - 65536"/>
<xsl:variable name="node21053" select="number(substring(generate-id($actions[125]),2)) - 65536"/>
<xsl:variable name="node21100" select="number(substring(generate-id($actions[126]),2)) - 65536"/>
<xsl:variable name="node21224" select="number(substring(generate-id($actions[127]),2)) - 65536"/>
<xsl:variable name="node21272" select="number(substring(generate-id($actions[128]),2)) - 65536"/>
<xsl:variable name="node21290" select="number(substring(generate-id($actions[129]),2)) - 65536"/>
<xsl:variable name="node22266" select="number(substring(generate-id($actions[1]),2)) - 65536"/>
<xsl:variable name="node22284" select="number(substring(generate-id($actions[2]),2)) - 65536"/>
<xsl:variable name="node22302" select="number(substring(generate-id($actions[3]),2)) - 65536"/>
<xsl:variable name="node22320" select="number(substring(generate-id($actions[4]),2)) - 65536"/>
<xsl:variable name="node22338" select="number(substring(generate-id($actions[5]),2)) - 65536"/>
<xsl:variable name="node22406" select="number(substring(generate-id($actions[6]),2)) - 65536"/>
<xsl:variable name="node22440" select="number(substring(generate-id($actions[7]),2)) - 65536"/>
<xsl:template match="/">
<xsl:choose>
<xsl:when test="$index=0">
<xsl:call-template name="part0"/>
<xsl:call-template name="part12107"/>
<xsl:call-template name="part24202"/>
<xsl:call-template name="part36321"/>
<xsl:call-template name="part48405"/>
<xsl:call-template name="part60508"/>
<xsl:call-template name="part72705"/>
<xsl:call-template name="part84920"/>
<xsl:call-template name="part96999"/>
<xsl:call-template name="part109105"/>
<xsl:call-template name="part121277"/>
<xsl:call-template name="part133357"/>
<xsl:call-template name="part145464"/>
</xsl:when>
<xsl:when test="$index=1">
<xsl:call-template name="part150335"/>
<xsl:call-template name="part162445"/>
</xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene or node partition</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="part0">
<xsl:text>/*objectsGroupsAsString=,Enemy,
        */
        
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_GD0SPECIALANIMATIONACTIONGDNODES_H
        #define ORG_ALLBINARY_GAME_CANVAS_GD0SPECIALANIMATIONACTIONGDNODES_H

        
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
















































class NullUtil;

class AbeClientInformationInterface;
















class GDUtil;
class GD0Action0GDNodes;
class GD0Action0GDNodes;
class GD0Action1GDNodes;
class GD0Action1GDNodes;
class GD0Action0GDNodes;
class GD0Action0GDNodes;
class GD0Action0GDNodes;
class GD0Action1GDNodes;
class GD0Action1GDNodes;
class GD0Action0GDNodes;
class GD0Action0GDNodes;
class GD0Action0GDNodes;
class GD0Action1GDNodes;
class GD0Action0GDNodes;
class GD0Action1GDNodes;
class GD0Action1GDNodes;
class GD0Action0GDNodes;
class GD0Action0GDNodes;
class GD0Action1GDNodes;
class GD0Action1GDNodes;
class GD0Action0GDNodes;
class GD0Action0GDNodes;
class GD0Action1GDNodes;
class GD0Action1GDNodes;
class GD0Action1GDNodes;
class GD0Action1GDNodes;
class GD0Action1GDNodes;
class GD0Action0GDNodes;
class GD0Action1GDNodes;
class GD0Action1GDNodes;
class GD0Action0GDNodes;
class GD0Action1GDNodes;
class GD0Action1GDNodes;
class GD0Action1GDNodes;
class GD0Action1GDNodes;
class GD0Action1GDNodes;
class GD0Action1GDNodes;
class GD0Action0GDNodes;
class GD0Action0GDNodes;
class GD0Action1GDNodes;
class GD0Action0GDNodes;
class GD0Action0GDNodes;
class GD0Action0GDNodes;
class GD0Action1GDNodes;
class GD0Action0GDNodes;
class GD0Action0GDNodes;
class GD0Action0GDNodes;
class GD0Action0GDNodes;
class GD0Action1GDNodes;
class GD0Action1GDNodes;
class GD0Action1GDNodes;
class GD0Action1GDNodes;
class GD0Action0GDNodes;
class GD0Action0GDNodes;
class GD0Action0GDNodes;
class GD0Action0GDNodes;
class GD0Action1GDNodes;
class GD0Action0GDNodes;
class GD0Action0GDNodes;
class GD0Action0GDNodes;
class GD0Action0GDNodes;
class GD0Action0GDNodes;
class GD0Action1GDNodes;
class GD0Action1GDNodes;
class GD0Action0GDNodes;
class GD0Action0GDNodes;
class GD0Action0GDNodes;
class GD0Action1GDNodes;
class GD0Action0GDNodes;
class GD0Action0GDNodes;
class GD0Action1GDNodes;
class GD0Action1GDNodes;
class GD0Action1GDNodes;
class GD0Action1GDNodes;
class GD0Action1GDNodes;
class GD0Action1GDNodes;
class GD0Action1GDNodes;
class GD0Action1GDNodes;
class GD0Action1GDNodes;
class GD0Action1GDNodes;
class GD0Action1GDNodes;
class GD0Action0GDNodes;
class GD0Action1GDNodes;
class GD0Action0GDNodes;
class GD0Action0GDNodes;
class GD0Action1GDNodes;
class GD0Action1GDNodes;
class GD0Action0GDNodes;
class GD0Action1GDNodes;
class GD0Action1GDNodes;
class GD0Action0GDNodes;
class GD0Action0GDNodes;
class GD0Action0GDNodes;
class GD0Action1GDNodes;
class GD0Action0GDNodes;
class GD0Action1GDNodes;
class GD0Action0GDNodes;
class GD0Action0GDNodes;
class GD0Action0GDNodes;
class GD0Action1GDNodes;
class GD0Action0GDNodes;
class GD0Action1GDNodes;
class GD0Action1GDNodes;
class GD0Action0GDNodes;
class GD0Action1GDNodes;
class GD0Action1GDNodes;
class GD0Action1GDNodes;
class GD0Action1GDNodes;
class GD0Action1GDNodes;
class GD0Action0GDNodes;
class GD0Action1GDNodes;
class GD0Action0GDNodes;
class GD0Action1GDNodes;
class GD0Action0GDNodes;
class GD0Action1GDNodes;
class GD0Action1GDNodes;
class GD0Action0GDNodes;
class GD0Action1GDNodes;
class GD0Action0GDNodes;
class GD0Action1GDNodes;
class GD0Action1GDNodes;
class GD0Action1GDNodes;
class GD0Action1GDNodes;
class GD0Action1GDNodes;
class GD0Action0GDNodes;
class GD0Action0GDNodes;
class GD0Action0GDNodes;
class GD0Action0GDNodes;
class GD0Action0GDNodes;
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if !__has_include("org/allbinary/game/canvas/GDGameGlobals.h") &amp;&amp; __has_include("GDGameGlobals.h")
#include "GDGameGlobals.h"
#else
class GDGameGlobals;
#endif
#if !__has_include("org/allbinary/game/canvas/GDGameSoftwareInfo.h") &amp;&amp; __has_include("GDGameSoftwareInfo.h")
#include "GDGameSoftwareInfo.h"
#else
class GDGameSoftwareInfo;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0LayoutUtil.h") &amp;&amp; __has_include("GD0LayoutUtil.h")
#include "GD0LayoutUtil.h"
#else
class GD0LayoutUtil;
#endif
#if !__has_include("org/allbinary/game/canvas/GDGlobalSpecialAnimationImageResources.h") &amp;&amp; __has_include("GDGlobalSpecialAnimationImageResources.h")
#include "GDGlobalSpecialAnimationImageResources.h"
#else
class GDGlobalSpecialAnimationImageResources;
#endif

                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        //LayoutAction name=</xsl:text><xsl:value-of select="translate(/game/layouts[1]/name,' ','')"/><xsl:text>
class GD0SpecialAnimationActionGDNodes: public SpecialAnimation {

    private: static Object* instance;

    public: static GD0SpecialAnimationActionGDNodes* getInstance();

    private: GDUtil* gdUtil;

    private: GDGameGlobals* gameGlobals;

    private: GDExtensionGDNodes* gdExtensionGDNodes;

    private: AbeClientInformationInterface* abeClientInformation;

private: GD0SpecialAnimationActionGDNodes();


};

            


        #endif //ORG_ALLBINARY_GAME_CANVAS_GD0SPECIALANIMATIONACTIONGDNODES_H

        
        #if defined(JAVA_COMPLETE_TYPES) &amp;&amp; !defined(ORG_ALLBINARY_GAME_CANVAS_GD0SPECIALANIMATIONACTIONGDNODES_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_CANVAS_GD0SPECIALANIMATIONACTIONGDNODES_H_COMPLETE
        








#if __has_include(&lt;org/allbinary/animation/AnimationBehavior.h&gt;)
#include &lt;org/allbinary/animation/AnimationBehavior.h&gt;
#endif
#if __has_include(&lt;org/allbinary/animation/special/SpecialAnimation.h&gt;)
#include &lt;org/allbinary/animation/special/SpecialAnimation.h&gt;
#endif




#if __has_include(&lt;org/allbinary/game/canvas/GDExtensionGDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/GDExtensionGDNodes.h&gt;
#endif
















































#if __has_include(&lt;org/allbinary/logic/NullUtil.h&gt;)
#include &lt;org/allbinary/logic/NullUtil.h&gt;
#endif

#if __has_include(&lt;org/allbinary/logic/system/security/licensing/AbeClientInformationInterface.h&gt;)
#include &lt;org/allbinary/logic/system/security/licensing/AbeClientInformationInterface.h&gt;
#endif
















#if __has_include(&lt;org/allbinary/game/layout/GDUtil.h&gt;)
#include &lt;org/allbinary/game/layout/GDUtil.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/node/action/GD0Action0GDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/node/action/GD0Action0GDNodes.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/node/action/GD0Action0GDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/node/action/GD0Action0GDNodes.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/node/action/GD0Action1GDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/node/action/GD0Action1GDNodes.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/node/action/GD0Action1GDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/node/action/GD0Action1GDNodes.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/node/action/GD0Action0GDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/node/action/GD0Action0GDNodes.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/node/action/GD0Action0GDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/node/action/GD0Action0GDNodes.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/node/action/GD0Action0GDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/node/action/GD0Action0GDNodes.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/node/action/GD0Action1GDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/node/action/GD0Action1GDNodes.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/node/action/GD0Action1GDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/node/action/GD0Action1GDNodes.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/node/action/GD0Action0GDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/node/action/GD0Action0GDNodes.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/node/action/GD0Action0GDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/node/action/GD0Action0GDNodes.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/node/action/GD0Action0GDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/node/action/GD0Action0GDNodes.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/node/action/GD0Action1GDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/node/action/GD0Action1GDNodes.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/node/action/GD0Action0GDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/node/action/GD0Action0GDNodes.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/node/action/GD0Action1GDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/node/action/GD0Action1GDNodes.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/node/action/GD0Action1GDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/node/action/GD0Action1GDNodes.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/node/action/GD0Action0GDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/node/action/GD0Action0GDNodes.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/node/action/GD0Action0GDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/node/action/GD0Action0GDNodes.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/node/action/GD0Action1GDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/node/action/GD0Action1GDNodes.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/node/action/GD0Action1GDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/node/action/GD0Action1GDNodes.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/node/action/GD0Action0GDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/node/action/GD0Action0GDNodes.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/node/action/GD0Action0GDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/node/action/GD0Action0GDNodes.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/node/action/GD0Action1GDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/node/action/GD0Action1GDNodes.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/node/action/GD0Action1GDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/node/action/GD0Action1GDNodes.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/node/action/GD0Action1GDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/node/action/GD0Action1GDNodes.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/node/action/GD0Action1GDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/node/action/GD0Action1GDNodes.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/node/action/GD0Action1GDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/node/action/GD0Action1GDNodes.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/node/action/GD0Action0GDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/node/action/GD0Action0GDNodes.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/node/action/GD0Action1GDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/node/action/GD0Action1GDNodes.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/node/action/GD0Action1GDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/node/action/GD0Action1GDNodes.h&gt;
</xsl:text>
</xsl:template>

<xsl:template name="part12107">
<xsl:text>#endif
#if __has_include(&lt;org/allbinary/game/canvas/node/action/GD0Action0GDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/node/action/GD0Action0GDNodes.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/node/action/GD0Action1GDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/node/action/GD0Action1GDNodes.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/node/action/GD0Action1GDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/node/action/GD0Action1GDNodes.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/node/action/GD0Action1GDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/node/action/GD0Action1GDNodes.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/node/action/GD0Action1GDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/node/action/GD0Action1GDNodes.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/node/action/GD0Action1GDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/node/action/GD0Action1GDNodes.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/node/action/GD0Action1GDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/node/action/GD0Action1GDNodes.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/node/action/GD0Action0GDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/node/action/GD0Action0GDNodes.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/node/action/GD0Action0GDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/node/action/GD0Action0GDNodes.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/node/action/GD0Action1GDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/node/action/GD0Action1GDNodes.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/node/action/GD0Action0GDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/node/action/GD0Action0GDNodes.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/node/action/GD0Action0GDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/node/action/GD0Action0GDNodes.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/node/action/GD0Action0GDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/node/action/GD0Action0GDNodes.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/node/action/GD0Action1GDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/node/action/GD0Action1GDNodes.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/node/action/GD0Action0GDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/node/action/GD0Action0GDNodes.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/node/action/GD0Action0GDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/node/action/GD0Action0GDNodes.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/node/action/GD0Action0GDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/node/action/GD0Action0GDNodes.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/node/action/GD0Action0GDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/node/action/GD0Action0GDNodes.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/node/action/GD0Action1GDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/node/action/GD0Action1GDNodes.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/node/action/GD0Action1GDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/node/action/GD0Action1GDNodes.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/node/action/GD0Action1GDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/node/action/GD0Action1GDNodes.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/node/action/GD0Action1GDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/node/action/GD0Action1GDNodes.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/node/action/GD0Action0GDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/node/action/GD0Action0GDNodes.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/node/action/GD0Action0GDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/node/action/GD0Action0GDNodes.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/node/action/GD0Action0GDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/node/action/GD0Action0GDNodes.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/node/action/GD0Action0GDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/node/action/GD0Action0GDNodes.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/node/action/GD0Action1GDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/node/action/GD0Action1GDNodes.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/node/action/GD0Action0GDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/node/action/GD0Action0GDNodes.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/node/action/GD0Action0GDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/node/action/GD0Action0GDNodes.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/node/action/GD0Action0GDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/node/action/GD0Action0GDNodes.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/node/action/GD0Action0GDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/node/action/GD0Action0GDNodes.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/node/action/GD0Action0GDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/node/action/GD0Action0GDNodes.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/node/action/GD0Action1GDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/node/action/GD0Action1GDNodes.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/node/action/GD0Action1GDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/node/action/GD0Action1GDNodes.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/node/action/GD0Action0GDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/node/action/GD0Action0GDNodes.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/node/action/GD0Action0GDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/node/action/GD0Action0GDNodes.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/node/action/GD0Action0GDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/node/action/GD0Action0GDNodes.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/node/action/GD0Action1GDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/node/action/GD0Action1GDNodes.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/node/action/GD0Action0GDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/node/action/GD0Action0GDNodes.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/node/action/GD0Action0GDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/node/action/GD0Action0GDNodes.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/node/action/GD0Action1GDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/node/action/GD0Action1GDNodes.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/node/action/GD0Action1GDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/node/action/GD0Action1GDNodes.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/node/action/GD0Action1GDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/node/action/GD0Action1GDNodes.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/node/action/GD0Action1GDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/node/action/GD0Action1GDNodes.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/node/action/GD0Action1GDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/node/action/GD0Action1GDNodes.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/node/action/GD0Action1GDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/node/action/GD0Action1GDNodes.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/node/action/GD0Action1GDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/node/action/GD0Action1GDNodes.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/node/action/GD0Action1GDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/node/action/GD0Action1GDNodes.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/node/action/GD0Action1GDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/node/action/GD0Action1GDNodes.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/node/action/GD0Action1GDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/node/action/GD0Action1GDNodes.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/node/action/GD0Action1GDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/node/action/GD0Action1GDNodes.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/node/action/GD0Action0GDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/node/action/GD0Action0GDNodes.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/node/action/GD0Action1GDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/node/action/GD0Action1GDNodes.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/node/action/GD0Action0GDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/node/action/GD0Action0GDNodes.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/node/action/GD0Action0GDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/node/action/GD0Action0GDNodes.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/node/action/GD0Action1GDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/node/action/GD0Action1GDNodes.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/node/action/GD0Action1GDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/node/action/GD0Action1GDNodes.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/node/action/GD0Action0GDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/node/action/GD0Action0GDNodes.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/node/action/GD0Action1GDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/node/action/GD0Action1GDNodes.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/node/action/GD0Action1GDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/node/action/GD0Action1GDNodes.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/node/action/GD0Action0GDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/node/action/GD0Action0GDNodes.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/node/action/GD0Action0GDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/node/action/GD0Action0GDNodes.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/node/action/GD0Action0GDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/node/action/GD0Action0GDNodes.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/node/action/GD0Action1GDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/node/action/GD0Action1GDNodes.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/node/action/GD0Action0GDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/node/action/GD0Action0GDNodes.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/node/action/GD0Action1GDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/node/action/GD0Action1GDNodes.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/node/action/GD0Action0GDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/node/action/GD0Action0GDNodes.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/node/action/GD0Action0GDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/node/action/GD0Action0GDNodes.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/node/action/GD0Action0GDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/node/action/GD0Action0GDNodes.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/node/action/GD0Action1GDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/node/action/GD0Action1GDNodes.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/node/action/GD0Action0GDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/node/action/GD0Action0GDNodes.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/node/action/GD0Action1GDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/node/action/GD0Action1GDNodes.h&gt;
</xsl:text>
</xsl:template>

<xsl:template name="part24202">
<xsl:text>#endif
#if __has_include(&lt;org/allbinary/game/canvas/node/action/GD0Action1GDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/node/action/GD0Action1GDNodes.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/node/action/GD0Action0GDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/node/action/GD0Action0GDNodes.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/node/action/GD0Action1GDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/node/action/GD0Action1GDNodes.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/node/action/GD0Action1GDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/node/action/GD0Action1GDNodes.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/node/action/GD0Action1GDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/node/action/GD0Action1GDNodes.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/node/action/GD0Action1GDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/node/action/GD0Action1GDNodes.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/node/action/GD0Action1GDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/node/action/GD0Action1GDNodes.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/node/action/GD0Action0GDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/node/action/GD0Action0GDNodes.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/node/action/GD0Action1GDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/node/action/GD0Action1GDNodes.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/node/action/GD0Action0GDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/node/action/GD0Action0GDNodes.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/node/action/GD0Action1GDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/node/action/GD0Action1GDNodes.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/node/action/GD0Action0GDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/node/action/GD0Action0GDNodes.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/node/action/GD0Action1GDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/node/action/GD0Action1GDNodes.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/node/action/GD0Action1GDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/node/action/GD0Action1GDNodes.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/node/action/GD0Action0GDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/node/action/GD0Action0GDNodes.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/node/action/GD0Action1GDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/node/action/GD0Action1GDNodes.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/node/action/GD0Action0GDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/node/action/GD0Action0GDNodes.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/node/action/GD0Action1GDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/node/action/GD0Action1GDNodes.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/node/action/GD0Action1GDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/node/action/GD0Action1GDNodes.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/node/action/GD0Action1GDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/node/action/GD0Action1GDNodes.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/node/action/GD0Action1GDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/node/action/GD0Action1GDNodes.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/node/action/GD0Action1GDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/node/action/GD0Action1GDNodes.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/node/action/GD0Action0GDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/node/action/GD0Action0GDNodes.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/node/action/GD0Action0GDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/node/action/GD0Action0GDNodes.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/node/action/GD0Action0GDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/node/action/GD0Action0GDNodes.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/node/action/GD0Action0GDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/node/action/GD0Action0GDNodes.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/node/action/GD0Action0GDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/node/action/GD0Action0GDNodes.h&gt;
#endif
#if __has_include("org/allbinary/game/canvas/GDGameGlobals.h")
#include "org/allbinary/game/canvas/GDGameGlobals.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDGameSoftwareInfo.h")
#include "org/allbinary/game/canvas/GDGameSoftwareInfo.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0LayoutUtil.h")
#include "org/allbinary/game/canvas/GD0LayoutUtil.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDGlobalSpecialAnimationImageResources.h")
#include "org/allbinary/game/canvas/GDGlobalSpecialAnimationImageResources.h"
#endif

        #endif
//@@ABSOURCE@@
/*objectsGroupsAsString=,Enemy,
        */
        
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_GD0SPECIALANIMATIONACTIONGDNODES_CPP
        #define ORG_ALLBINARY_GAME_CANVAS_GD0SPECIALANIMATIONACTIONGDNODES_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/canvas/GD0SpecialAnimationActionGDNodes.h"
        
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
        
#include &lt;javax/microedition/lcdui/Canvas.h&gt;

      
#include &lt;javax/microedition/lcdui/Graphics.h&gt;

      
#include &lt;javax/microedition/lcdui/Image.h&gt;

      
#include &lt;org/json/me/JSONArray.h&gt;

      
#include &lt;org/json/me/JSONObject.h&gt;

      
#include &lt;org/json/me/JSONTokener.h&gt;

      
#include &lt;org/allbinary/AndroidUtil.h&gt;

      
#include &lt;org/allbinary/J2MEUtil.h&gt;

      
#include &lt;org/allbinary/game/layout/GDConfig.h&gt;

      
#include &lt;org/allbinary/animation/AnimationBehavior.h&gt;

      
#include &lt;org/allbinary/animation/special/SpecialAnimation.h&gt;

      
#include &lt;org/allbinary/canvas/GameGlobalsFactory.h&gt;

      
#include &lt;org/allbinary/game/commands/GameCommandsFactory.h&gt;

      
#include &lt;org/allbinary/game/GDGameCommandFactory.h&gt;

      
#include &lt;org/allbinary/game/GameInfo.h&gt;

      
#include &lt;org/allbinary/game/canvas/GDExtensionGDNodes.h&gt;

      
#include &lt;org/allbinary/game/configuration/persistance/GDStructure.h&gt;

      
#include &lt;org/allbinary/game/configuration/persistance/JSONPersistance.h&gt;

      
#include &lt;org/allbinary/game/displayable/canvas/AllBinaryGameCanvas.h&gt;

      
#include &lt;org/allbinary/game/input/GameInputProcessor.h&gt;

      
#include &lt;org/allbinary/game/input/InputFactory.h&gt;

      
#include &lt;org/allbinary/game/input/event/GameKeyEvent.h&gt;

      
#include &lt;org/allbinary/game/layer/GDGameLayer.h&gt;

      
#include &lt;org/allbinary/game/layout/GDNode.h&gt;

      
#include &lt;org/allbinary/game/layer/special/TempGameLayerUtil.h&gt;

      
#include &lt;org/allbinary/game/layout/GDObject.h&gt;

      
#include &lt;org/allbinary/game/layer/AllBinaryGameLayerManager.h&gt;

      
#include &lt;org/allbinary/game/layout/GDObjectFactory.h&gt;

      
#include &lt;org/allbinary/game/layer/GDGameLayerFactory.h&gt;

      
#include &lt;org/allbinary/game/layer/identification/GroupLayerManagerListener.h&gt;

      
#include &lt;org/allbinary/game/layer/special/GDConditionWithGroupActions.h&gt;

      
#include &lt;org/allbinary/game/layer/GDPrimitiveDrawing.h&gt;

      
#include &lt;org/allbinary/game/layer/GDRectOnlyPrimitiveDrawing.h&gt;

      
#include &lt;org/allbinary/game/layer/GDPrimitiveDrawingLinesOnly.h&gt;

      
#include &lt;org/allbinary/game/layer/GDPrimitiveDrawingLinesOnlyAnimationFactory.h&gt;

      
#include &lt;org/allbinary/game/layer/GDPrimitiveDrawingAnimationFactory.h&gt;

      
#include &lt;org/allbinary/game/layer/GDRectOnlyPrimitiveDrawingAnimationFactory.h&gt;

      
#include &lt;org/allbinary/game/physics/velocity/DragVelocityBehavior.h&gt;

      
#include &lt;org/allbinary/game/physics/velocity/NoDragVelocityBehavior.h&gt;

      
#include &lt;org/allbinary/game/rand/MyRandomFactory.h&gt;

      
#include &lt;org/allbinary/game/score/BasicHighScoresFactory.h&gt;

      
#include &lt;org/allbinary/game/score/HighScore.h&gt;

      
#include &lt;org/allbinary/game/score/HighScoreNamePersistanceSingleton.h&gt;

      
#include &lt;org/allbinary/game/score/HighScores.h&gt;

      
#include &lt;org/allbinary/game/score/HighScoresHelperBase.h&gt;

      
#include &lt;org/allbinary/game/score/HighScoresResultsListener.h&gt;

      
#include &lt;org/allbinary/game/score/displayable/HighScoreUtil.h&gt;

      
#include &lt;org/allbinary/graphics/PointFactory.h&gt;

      
#include &lt;org/allbinary/graphics/Rectangle.h&gt;

      
#include &lt;org/allbinary/graphics/canvas/transition/progress/ProgressCanvasFactory.h&gt;

      
#include &lt;org/allbinary/graphics/color/BasicColor.h&gt;

      
#include &lt;org/allbinary/graphics/color/SmallBasicColorCacheFactory.h&gt;

      
#include &lt;org/allbinary/graphics/color/BasicColorUtil.h&gt;

      
#include &lt;org/allbinary/graphics/displayable/MyCanvas.h&gt;

      
#include &lt;org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton.h&gt;

      
#include &lt;org/allbinary/graphics/displayable/command/MyCommandsFactory.h&gt;

      
#include &lt;org/allbinary/input/event/VirtualKeyboardEventHandler.h&gt;

      
#include &lt;org/allbinary/input/motion/gesture/observer/MotionGestureEvent.h&gt;

      
#include &lt;org/allbinary/layer/AllBinaryLayerManager.h&gt;

      
#include &lt;org/allbinary/string/CommonStrings.h&gt;

      
#include &lt;org/allbinary/logic/string/StringMaker.h&gt;

      
#include &lt;org/allbinary/string/CommonSeps.h&gt;

      
#include &lt;org/allbinary/logic/string/StringUtil.h&gt;

      
#include &lt;org/allbinary/logic/communication/log/LogUtil.h&gt;

      
#include &lt;org/allbinary/logic/NullUtil.h&gt;

      
#include &lt;org/allbinary/logic/io/file/FileSystem.h&gt;

      
#include &lt;org/allbinary/logic/system/security/licensing/AbeClientInformationInterface.h&gt;

      
#include &lt;org/allbinary/media/audio/Sound.h&gt;

      
#include &lt;org/allbinary/math/NoDecimalTrigTable.h&gt;

      
#include &lt;org/allbinary/time/GameTickTimeDelayHelper.h&gt;

      
#include &lt;org/allbinary/time/GameTickTimeDelayHelperFactory.h&gt;

      
#include &lt;org/allbinary/time/TimeDelayHelper.h&gt;

      
#include &lt;org/allbinary/util/ArrayUtil.h&gt;

      
#include &lt;org/allbinary/util/BasicArrayList.h&gt;

      
#include &lt;org/allbinary/util/BasicArrayListD.h&gt;

      
#include &lt;org/allbinary/TsUtil.h&gt;

      
#include &lt;org/allbinary/media/audio/PlayerComposite.h&gt;

      
#include &lt;org/allbinary/thread/SecondaryThreadPool.h&gt;
</xsl:text>
</xsl:template>

<xsl:template name="part36321">
<xsl:text>
      
#include &lt;org/allbinary/game/layer/behavior/GDBehaviorUtil.h&gt;

      
#include &lt;org/allbinary/game/layer/behavior/PathFindingBehavior.h&gt;

      
#include &lt;org/allbinary/game/layer/special/CollidableDestroyableDamageableLayer.h&gt;

      
#include &lt;org/allbinary/thread/PathFindingThreadPool.h&gt;

      
#include &lt;org/allbinary/logic/math/SmallIntegerSingletonFactory.h&gt;

      
#include &lt;org/allbinary/game/layout/GDUtil.h&gt;

      
#include &lt;org/allbinary/game/canvas/node/action/GD0Action0GDNodes.h&gt;

      
#include &lt;org/allbinary/game/canvas/node/action/GD0Action0GDNodes.h&gt;

      
#include &lt;org/allbinary/game/canvas/node/action/GD0Action1GDNodes.h&gt;

      
#include &lt;org/allbinary/game/canvas/node/action/GD0Action1GDNodes.h&gt;

      
#include &lt;org/allbinary/game/canvas/node/action/GD0Action0GDNodes.h&gt;

      
#include &lt;org/allbinary/game/canvas/node/action/GD0Action0GDNodes.h&gt;

      
#include &lt;org/allbinary/game/canvas/node/action/GD0Action0GDNodes.h&gt;

      
#include &lt;org/allbinary/game/canvas/node/action/GD0Action1GDNodes.h&gt;

      
#include &lt;org/allbinary/game/canvas/node/action/GD0Action1GDNodes.h&gt;

      
#include &lt;org/allbinary/game/canvas/node/action/GD0Action0GDNodes.h&gt;

      
#include &lt;org/allbinary/game/canvas/node/action/GD0Action0GDNodes.h&gt;

      
#include &lt;org/allbinary/game/canvas/node/action/GD0Action0GDNodes.h&gt;

      
#include &lt;org/allbinary/game/canvas/node/action/GD0Action1GDNodes.h&gt;

      
#include &lt;org/allbinary/game/canvas/node/action/GD0Action0GDNodes.h&gt;

      
#include &lt;org/allbinary/game/canvas/node/action/GD0Action1GDNodes.h&gt;

      
#include &lt;org/allbinary/game/canvas/node/action/GD0Action1GDNodes.h&gt;

      
#include &lt;org/allbinary/game/canvas/node/action/GD0Action0GDNodes.h&gt;

      
#include &lt;org/allbinary/game/canvas/node/action/GD0Action0GDNodes.h&gt;

      
#include &lt;org/allbinary/game/canvas/node/action/GD0Action1GDNodes.h&gt;

      
#include &lt;org/allbinary/game/canvas/node/action/GD0Action1GDNodes.h&gt;

      
#include &lt;org/allbinary/game/canvas/node/action/GD0Action0GDNodes.h&gt;

      
#include &lt;org/allbinary/game/canvas/node/action/GD0Action0GDNodes.h&gt;

      
#include &lt;org/allbinary/game/canvas/node/action/GD0Action1GDNodes.h&gt;

      
#include &lt;org/allbinary/game/canvas/node/action/GD0Action1GDNodes.h&gt;

      
#include &lt;org/allbinary/game/canvas/node/action/GD0Action1GDNodes.h&gt;

      
#include &lt;org/allbinary/game/canvas/node/action/GD0Action1GDNodes.h&gt;

      
#include &lt;org/allbinary/game/canvas/node/action/GD0Action1GDNodes.h&gt;

      
#include &lt;org/allbinary/game/canvas/node/action/GD0Action0GDNodes.h&gt;

      
#include &lt;org/allbinary/game/canvas/node/action/GD0Action1GDNodes.h&gt;

      
#include &lt;org/allbinary/game/canvas/node/action/GD0Action1GDNodes.h&gt;

      
#include &lt;org/allbinary/game/canvas/node/action/GD0Action0GDNodes.h&gt;

      
#include &lt;org/allbinary/game/canvas/node/action/GD0Action1GDNodes.h&gt;

      
#include &lt;org/allbinary/game/canvas/node/action/GD0Action1GDNodes.h&gt;

      
#include &lt;org/allbinary/game/canvas/node/action/GD0Action1GDNodes.h&gt;

      
#include &lt;org/allbinary/game/canvas/node/action/GD0Action1GDNodes.h&gt;

      
#include &lt;org/allbinary/game/canvas/node/action/GD0Action1GDNodes.h&gt;

      
#include &lt;org/allbinary/game/canvas/node/action/GD0Action1GDNodes.h&gt;

      
#include &lt;org/allbinary/game/canvas/node/action/GD0Action0GDNodes.h&gt;

      
#include &lt;org/allbinary/game/canvas/node/action/GD0Action0GDNodes.h&gt;

      
#include &lt;org/allbinary/game/canvas/node/action/GD0Action1GDNodes.h&gt;

      
#include &lt;org/allbinary/game/canvas/node/action/GD0Action0GDNodes.h&gt;

      
#include &lt;org/allbinary/game/canvas/node/action/GD0Action0GDNodes.h&gt;

      
#include &lt;org/allbinary/game/canvas/node/action/GD0Action0GDNodes.h&gt;

      
#include &lt;org/allbinary/game/canvas/node/action/GD0Action1GDNodes.h&gt;

      
#include &lt;org/allbinary/game/canvas/node/action/GD0Action0GDNodes.h&gt;

      
#include &lt;org/allbinary/game/canvas/node/action/GD0Action0GDNodes.h&gt;

      
#include &lt;org/allbinary/game/canvas/node/action/GD0Action0GDNodes.h&gt;

      
#include &lt;org/allbinary/game/canvas/node/action/GD0Action0GDNodes.h&gt;

      
#include &lt;org/allbinary/game/canvas/node/action/GD0Action1GDNodes.h&gt;

      
#include &lt;org/allbinary/game/canvas/node/action/GD0Action1GDNodes.h&gt;

      
#include &lt;org/allbinary/game/canvas/node/action/GD0Action1GDNodes.h&gt;

      
#include &lt;org/allbinary/game/canvas/node/action/GD0Action1GDNodes.h&gt;

      
#include &lt;org/allbinary/game/canvas/node/action/GD0Action0GDNodes.h&gt;

      
#include &lt;org/allbinary/game/canvas/node/action/GD0Action0GDNodes.h&gt;

      
#include &lt;org/allbinary/game/canvas/node/action/GD0Action0GDNodes.h&gt;

      
#include &lt;org/allbinary/game/canvas/node/action/GD0Action0GDNodes.h&gt;

      
#include &lt;org/allbinary/game/canvas/node/action/GD0Action1GDNodes.h&gt;

      
#include &lt;org/allbinary/game/canvas/node/action/GD0Action0GDNodes.h&gt;

      
#include &lt;org/allbinary/game/canvas/node/action/GD0Action0GDNodes.h&gt;

      
#include &lt;org/allbinary/game/canvas/node/action/GD0Action0GDNodes.h&gt;

      
#include &lt;org/allbinary/game/canvas/node/action/GD0Action0GDNodes.h&gt;

      
#include &lt;org/allbinary/game/canvas/node/action/GD0Action0GDNodes.h&gt;

      
#include &lt;org/allbinary/game/canvas/node/action/GD0Action1GDNodes.h&gt;

      
#include &lt;org/allbinary/game/canvas/node/action/GD0Action1GDNodes.h&gt;

      
#include &lt;org/allbinary/game/canvas/node/action/GD0Action0GDNodes.h&gt;

      
#include &lt;org/allbinary/game/canvas/node/action/GD0Action0GDNodes.h&gt;

      
#include &lt;org/allbinary/game/canvas/node/action/GD0Action0GDNodes.h&gt;

      
#include &lt;org/allbinary/game/canvas/node/action/GD0Action1GDNodes.h&gt;

      
#include &lt;org/allbinary/game/canvas/node/action/GD0Action0GDNodes.h&gt;

      
#include &lt;org/allbinary/game/canvas/node/action/GD0Action0GDNodes.h&gt;

      
#include &lt;org/allbinary/game/canvas/node/action/GD0Action1GDNodes.h&gt;

      
#include &lt;org/allbinary/game/canvas/node/action/GD0Action1GDNodes.h&gt;

      
#include &lt;org/allbinary/game/canvas/node/action/GD0Action1GDNodes.h&gt;

      
#include &lt;org/allbinary/game/canvas/node/action/GD0Action1GDNodes.h&gt;

      
#include &lt;org/allbinary/game/canvas/node/action/GD0Action1GDNodes.h&gt;

      
#include &lt;org/allbinary/game/canvas/node/action/GD0Action1GDNodes.h&gt;

      
#include &lt;org/allbinary/game/canvas/node/action/GD0Action1GDNodes.h&gt;

      
#include &lt;org/allbinary/game/canvas/node/action/GD0Action1GDNodes.h&gt;

      
#include &lt;org/allbinary/game/canvas/node/action/GD0Action1GDNodes.h&gt;

      
#include &lt;org/allbinary/game/canvas/node/action/GD0Action1GDNodes.h&gt;

      
#include &lt;org/allbinary/game/canvas/node/action/GD0Action1GDNodes.h&gt;

      
#include &lt;org/allbinary/game/canvas/node/action/GD0Action0GDNodes.h&gt;

      
#include &lt;org/allbinary/game/canvas/node/action/GD0Action1GDNodes.h&gt;

      
#include &lt;org/allbinary/game/canvas/node/action/GD0Action0GDNodes.h&gt;

      
#include &lt;org/allbinary/game/canvas/node/action/GD0Action0GDNodes.h&gt;

      
#include &lt;org/allbinary/game/canvas/node/action/GD0Action1GDNodes.h&gt;

      
#include &lt;org/allbinary/game/canvas/node/action/GD0Action1GDNodes.h&gt;

      
#include &lt;org/allbinary/game/canvas/node/action/GD0Action0GDNodes.h&gt;

      
#include &lt;org/allbinary/game/canvas/node/action/GD0Action1GDNodes.h&gt;

      
#include &lt;org/allbinary/game/canvas/node/action/GD0Action1GDNodes.h&gt;

      
#include &lt;org/allbinary/game/canvas/node/action/GD0Action0GDNodes.h&gt;

      
#include &lt;org/allbinary/game/canvas/node/action/GD0Action0GDNodes.h&gt;

      
#include &lt;org/allbinary/game/canvas/node/action/GD0Action0GDNodes.h&gt;

      
#include &lt;org/allbinary/game/canvas/node/action/GD0Action1GDNodes.h&gt;

      
#include &lt;org/allbinary/game/canvas/node/action/GD0Action0GDNodes.h&gt;

      
#include &lt;org/allbinary/game/canvas/node/action/GD0Action1GDNodes.h&gt;

      
#include &lt;org/allbinary/game/canvas/node/action/GD0Action0GDNodes.h&gt;

      
#include &lt;org/allbinary/game/canvas/node/action/GD0Action0GDNodes.h&gt;

      
#include &lt;org/allbinary/game/canvas/node/action/GD0Action0GDNodes.h&gt;

      
#include &lt;org/allbinary/game/canvas/node/action/GD0Action1GDNodes.h&gt;

      
#include &lt;org/allbinary/game/canvas/node/action/GD0Action0GDNodes.h&gt;

      
#include &lt;org/allbinary/game/canvas/node/action/GD0Action1GDNodes.h&gt;

      
#include &lt;org/allbinary/game/canvas/node/action/GD0Action1GDNodes.h&gt;

      
#include &lt;org/allbinary/game/canvas/node/action/GD0Action0GDNodes.h&gt;

      
#include &lt;org/allbinary/game/canvas/node/action/GD0Action1GDNodes.h&gt;

      
#include &lt;org/allbinary/game/canvas/node/action/GD0Action1GDNodes.h&gt;

      
#include &lt;org/allbinary/game/canvas/node/action/GD0Action1GDNodes.h&gt;

      
#include &lt;org/allbinary/game/canvas/node/action/GD0Action1GDNodes.h&gt;

      
#include &lt;org/allbinary/game/canvas/node/action/GD0Action1GDNodes.h&gt;

      
#include &lt;org/allbinary/game/canvas/node/action/GD0Action0GDNodes.h&gt;

      
#include &lt;org/allbinary/game/canvas/node/action/GD0Action1GDNodes.h&gt;

      
#include &lt;org/allbinary/game/canvas/node/action/GD0Action0GDNodes.h&gt;

      
#include &lt;org/allbinary/game/canvas/node/action/GD0Action1GDNodes.h&gt;

      
#include &lt;org/allbinary/game/canvas/node/action/GD0Action0GDNodes.h&gt;

      
#include &lt;org/allbinary/game/canvas/node/action/GD0Action1GDNodes.h&gt;

      
#include &lt;org/allbinary/game/canvas/node/action/GD0Action1GDNodes.h&gt;

      
#include &lt;org/allbinary/game/canvas/node/action/GD0Action0GDNodes.h&gt;

      
#include &lt;org/allbinary/game/canvas/node/action/GD0Action1GDNodes.h&gt;

      
#include &lt;org/allbinary/game/canvas/node/action/GD0Action0GDNodes.h&gt;

      
#include &lt;org/allbinary/game/canvas/node/action/GD0Action1GDNodes.h&gt;

      
#include &lt;org/allbinary/game/canvas/node/action/GD0Action1GDNodes.h&gt;

      
#include &lt;org/allbinary/game/canvas/node/action/GD0Action1GDNodes.h&gt;

      
#include &lt;org/allbinary/game/canvas/node/action/GD0Action1GDNodes.h&gt;

      
#include &lt;org/allbinary/game/canvas/node/action/GD0Action1GDNodes.h&gt;

      
#include &lt;org/allbinary/game/canvas/node/action/GD0Action0GDNodes.h&gt;

      
#include &lt;org/allbinary/game/canvas/node/action/GD0Action0GDNodes.h&gt;

      
#include &lt;org/allbinary/game/canvas/node/action/GD0Action0GDNodes.h&gt;

      
#include &lt;org/allbinary/game/canvas/node/action/GD0Action0GDNodes.h&gt;

      
#include &lt;org/allbinary/game/canvas/node/action/GD0Action0GDNodes.h&gt;

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if __has_include("org/allbinary/game/canvas/GDGameGlobals.h")
#include "org/allbinary/game/canvas/GDGameGlobals.h"
#elif __has_include("GDGameGlobals.h")
#include "GDGameGlobals.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDGameSoftwareInfo.h")
#include "org/allbinary/game/canvas/GDGameSoftwareInfo.h"
#elif __has_include("GDGameSoftwareInfo.h")
#include "GDGameSoftwareInfo.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0LayoutUtil.h")
#include "org/allbinary/game/canvas/GD0LayoutUtil.h"
#elif __has_include("GD0LayoutUtil.h")
#include "GD0LayoutUtil.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDGlobalSpecialAnimationImageResources.h")
</xsl:text>
</xsl:template>

<xsl:template name="part48405">
<xsl:text>#include "org/allbinary/game/canvas/GDGlobalSpecialAnimationImageResources.h"
#elif __has_include("GDGlobalSpecialAnimationImageResources.h")
#include "GDGlobalSpecialAnimationImageResources.h"
#endif
//LayoutAction name=</xsl:text><xsl:value-of select="translate(/game/layouts[1]/name,' ','')"/><xsl:text>
decltype(GD0SpecialAnimationActionGDNodes::instance) GD0SpecialAnimationActionGDNodes::instance = NullUtil::getInstance()-&gt;NULL_OBJECT;

    auto GD0SpecialAnimationActionGDNodes::getInstance() -&gt; GD0SpecialAnimationActionGDNodes* { static std::unique_ptr&lt;GD0SpecialAnimationActionGDNodes&gt; value(new GD0SpecialAnimationActionGDNodes()); return value.get(); }


GD0SpecialAnimationActionGDNodes::GD0SpecialAnimationActionGDNodes() : SpecialAnimation(AnimationBehavior::getInstance()), gdUtil(GDUtil::getInstance()), gameGlobals(GDGameGlobals::getInstance()), gdExtensionGDNodes(GDExtensionGDNodes::getInstance()), abeClientInformation(dynamic_cast&lt;AbeClientInformationInterface*&gt;(GDGameSoftwareInfo::TEMP_HACK_CLIENT_INFORMATION)){

                        //super/this constructor call is in the constructor initializer list.
                        

                            //For kotlin this is before the body of the constructor.
                    

        try {
            this-&gt;logUtil-&gt;putF(this-&gt;commonStrings-&gt;START, this, this-&gt;commonStrings-&gt;CONSTRUCTOR);
    

    float scale = GD0LayoutUtil::getInstance()-&gt;scale;;
    

    int32_t scaleLayout = 1;;
    

    float scaleTouchButtons = 1.0;;
    

    GDGlobalSpecialAnimationImageResources* globalImageResources = GDGlobalSpecialAnimationImageResources::getInstanceOrCreate();;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17130"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node17130"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17130"/><xsl:text>]= GD0Action0GDNodes::getInstance()-&gt;NODE_</xsl:text><xsl:value-of select="$node17130"/><xsl:text>;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17144"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node17144"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17144"/><xsl:text>]= GD0Action0GDNodes::getInstance()-&gt;NODE_</xsl:text><xsl:value-of select="$node17144"/><xsl:text>;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17158"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node17158"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17158"/><xsl:text>]= GD0Action1GDNodes::getInstance()-&gt;NODE_</xsl:text><xsl:value-of select="$node17158"/><xsl:text>;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17176"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node17176"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17176"/><xsl:text>]= GD0Action1GDNodes::getInstance()-&gt;NODE_</xsl:text><xsl:value-of select="$node17176"/><xsl:text>;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17194"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node17194"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17194"/><xsl:text>]= GD0Action0GDNodes::getInstance()-&gt;NODE_</xsl:text><xsl:value-of select="$node17194"/><xsl:text>;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17212"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node17212"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17212"/><xsl:text>]= GD0Action0GDNodes::getInstance()-&gt;NODE_</xsl:text><xsl:value-of select="$node17212"/><xsl:text>;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17230"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node17230"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17230"/><xsl:text>]= GD0Action0GDNodes::getInstance()-&gt;NODE_</xsl:text><xsl:value-of select="$node17230"/><xsl:text>;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17248"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node17248"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17248"/><xsl:text>]= GD0Action1GDNodes::getInstance()-&gt;NODE_</xsl:text><xsl:value-of select="$node17248"/><xsl:text>;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17266"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node17266"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17266"/><xsl:text>]= GD0Action1GDNodes::getInstance()-&gt;NODE_</xsl:text><xsl:value-of select="$node17266"/><xsl:text>;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17284"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node17284"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17284"/><xsl:text>]= GD0Action0GDNodes::getInstance()-&gt;NODE_</xsl:text><xsl:value-of select="$node17284"/><xsl:text>;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17302"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node17302"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17302"/><xsl:text>]= GD0Action0GDNodes::getInstance()-&gt;NODE_</xsl:text><xsl:value-of select="$node17302"/><xsl:text>;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17320"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node17320"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17320"/><xsl:text>]= GD0Action0GDNodes::getInstance()-&gt;NODE_</xsl:text><xsl:value-of select="$node17320"/><xsl:text>;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17338"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node17338"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17338"/><xsl:text>]= GD0Action1GDNodes::getInstance()-&gt;NODE_</xsl:text><xsl:value-of select="$node17338"/><xsl:text>;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17421"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    
</xsl:text>
</xsl:template>

<xsl:template name="part60508">
<xsl:text>

                            throw RuntimeException("</xsl:text><xsl:value-of select="$node17421"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17421"/><xsl:text>]= GD0Action0GDNodes::getInstance()-&gt;NODE_</xsl:text><xsl:value-of select="$node17421"/><xsl:text>;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17439"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node17439"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17439"/><xsl:text>]= GD0Action1GDNodes::getInstance()-&gt;NODE_</xsl:text><xsl:value-of select="$node17439"/><xsl:text>;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17466"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node17466"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17466"/><xsl:text>]= GD0Action1GDNodes::getInstance()-&gt;NODE_</xsl:text><xsl:value-of select="$node17466"/><xsl:text>;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17484"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node17484"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17484"/><xsl:text>]= GD0Action0GDNodes::getInstance()-&gt;NODE_</xsl:text><xsl:value-of select="$node17484"/><xsl:text>;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17511"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node17511"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17511"/><xsl:text>]= GD0Action0GDNodes::getInstance()-&gt;NODE_</xsl:text><xsl:value-of select="$node17511"/><xsl:text>;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17529"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node17529"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17529"/><xsl:text>]= GD0Action1GDNodes::getInstance()-&gt;NODE_</xsl:text><xsl:value-of select="$node17529"/><xsl:text>;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17556"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node17556"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17556"/><xsl:text>]= GD0Action1GDNodes::getInstance()-&gt;NODE_</xsl:text><xsl:value-of select="$node17556"/><xsl:text>;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17574"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node17574"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17574"/><xsl:text>]= GD0Action0GDNodes::getInstance()-&gt;NODE_</xsl:text><xsl:value-of select="$node17574"/><xsl:text>;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17634"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node17634"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17634"/><xsl:text>]= GD0Action0GDNodes::getInstance()-&gt;NODE_</xsl:text><xsl:value-of select="$node17634"/><xsl:text>;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17699"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node17699"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17699"/><xsl:text>]= GD0Action1GDNodes::getInstance()-&gt;NODE_</xsl:text><xsl:value-of select="$node17699"/><xsl:text>;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17727"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node17727"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17727"/><xsl:text>]= GD0Action1GDNodes::getInstance()-&gt;NODE_</xsl:text><xsl:value-of select="$node17727"/><xsl:text>;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17748"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node17748"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17748"/><xsl:text>]= GD0Action1GDNodes::getInstance()-&gt;NODE_</xsl:text><xsl:value-of select="$node17748"/><xsl:text>;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17778"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node17778"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17778"/><xsl:text>]= GD0Action1GDNodes::getInstance()-&gt;NODE_</xsl:text><xsl:value-of select="$node17778"/><xsl:text>;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17836"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node17836"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17836"/><xsl:text>]= GD0Action1GDNodes::getInstance()-&gt;NODE_</xsl:text><xsl:value-of select="$node17836"/><xsl:text>;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17864"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node17864"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17864"/><xsl:text>]= GD0Action0GDNodes::getInstance()-&gt;NODE_</xsl:text><xsl:value-of select="$node17864"/><xsl:text>;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17885"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node17885"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17885"/><xsl:text>]= GD0Action1GDNodes::getInstance()-&gt;NODE_</xsl:text><xsl:value-of select="$node17885"/><xsl:text>;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17915"/><xsl:text>] != 
</xsl:text>
</xsl:template>

<xsl:template name="part72705">
<xsl:text>                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node17915"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17915"/><xsl:text>]= GD0Action1GDNodes::getInstance()-&gt;NODE_</xsl:text><xsl:value-of select="$node17915"/><xsl:text>;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17933"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node17933"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17933"/><xsl:text>]= GD0Action0GDNodes::getInstance()-&gt;NODE_</xsl:text><xsl:value-of select="$node17933"/><xsl:text>;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18005"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node18005"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18005"/><xsl:text>]= GD0Action1GDNodes::getInstance()-&gt;NODE_</xsl:text><xsl:value-of select="$node18005"/><xsl:text>;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18027"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node18027"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18027"/><xsl:text>]= GD0Action1GDNodes::getInstance()-&gt;NODE_</xsl:text><xsl:value-of select="$node18027"/><xsl:text>;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18045"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node18045"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18045"/><xsl:text>]= GD0Action1GDNodes::getInstance()-&gt;NODE_</xsl:text><xsl:value-of select="$node18045"/><xsl:text>;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18067"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node18067"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18067"/><xsl:text>]= GD0Action1GDNodes::getInstance()-&gt;NODE_</xsl:text><xsl:value-of select="$node18067"/><xsl:text>;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18085"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node18085"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18085"/><xsl:text>]= GD0Action1GDNodes::getInstance()-&gt;NODE_</xsl:text><xsl:value-of select="$node18085"/><xsl:text>;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18107"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node18107"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18107"/><xsl:text>]= GD0Action1GDNodes::getInstance()-&gt;NODE_</xsl:text><xsl:value-of select="$node18107"/><xsl:text>;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18132"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node18132"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18132"/><xsl:text>]= GD0Action0GDNodes::getInstance()-&gt;NODE_</xsl:text><xsl:value-of select="$node18132"/><xsl:text>;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18150"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node18150"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18150"/><xsl:text>]= GD0Action0GDNodes::getInstance()-&gt;NODE_</xsl:text><xsl:value-of select="$node18150"/><xsl:text>;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18168"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node18168"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18168"/><xsl:text>]= GD0Action1GDNodes::getInstance()-&gt;NODE_</xsl:text><xsl:value-of select="$node18168"/><xsl:text>;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18264"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node18264"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18264"/><xsl:text>]= GD0Action0GDNodes::getInstance()-&gt;NODE_</xsl:text><xsl:value-of select="$node18264"/><xsl:text>;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18282"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node18282"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18282"/><xsl:text>]= GD0Action0GDNodes::getInstance()-&gt;NODE_</xsl:text><xsl:value-of select="$node18282"/><xsl:text>;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18324"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node18324"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18324"/><xsl:text>]= GD0Action0GDNodes::getInstance()-&gt;NODE_</xsl:text><xsl:value-of select="$node18324"/><xsl:text>;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18338"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node18338"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18338"/><xsl:text>]= GD0Action1GDNodes::getInstance()-&gt;NODE_</xsl:text><xsl:value-of select="$node18338"/><xsl:text>;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18350"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node18350"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18350"/><xsl:text>]= GD0Action0GDNodes::getInstance()-&gt;NODE_</xsl:text><xsl:value-of select="$node18350"/><xsl:text>;
</xsl:text>
</xsl:template>

<xsl:template name="part84920">
<xsl:text>    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18362"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node18362"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18362"/><xsl:text>]= GD0Action0GDNodes::getInstance()-&gt;NODE_</xsl:text><xsl:value-of select="$node18362"/><xsl:text>;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18402"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node18402"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18402"/><xsl:text>]= GD0Action0GDNodes::getInstance()-&gt;NODE_</xsl:text><xsl:value-of select="$node18402"/><xsl:text>;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18420"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node18420"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18420"/><xsl:text>]= GD0Action0GDNodes::getInstance()-&gt;NODE_</xsl:text><xsl:value-of select="$node18420"/><xsl:text>;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18438"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node18438"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18438"/><xsl:text>]= GD0Action1GDNodes::getInstance()-&gt;NODE_</xsl:text><xsl:value-of select="$node18438"/><xsl:text>;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18506"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node18506"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18506"/><xsl:text>]= GD0Action1GDNodes::getInstance()-&gt;NODE_</xsl:text><xsl:value-of select="$node18506"/><xsl:text>;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18528"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node18528"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18528"/><xsl:text>]= GD0Action1GDNodes::getInstance()-&gt;NODE_</xsl:text><xsl:value-of select="$node18528"/><xsl:text>;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18556"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node18556"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18556"/><xsl:text>]= GD0Action1GDNodes::getInstance()-&gt;NODE_</xsl:text><xsl:value-of select="$node18556"/><xsl:text>;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18574"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node18574"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18574"/><xsl:text>]= GD0Action0GDNodes::getInstance()-&gt;NODE_</xsl:text><xsl:value-of select="$node18574"/><xsl:text>;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18592"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node18592"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18592"/><xsl:text>]= GD0Action0GDNodes::getInstance()-&gt;NODE_</xsl:text><xsl:value-of select="$node18592"/><xsl:text>;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18660"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node18660"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18660"/><xsl:text>]= GD0Action0GDNodes::getInstance()-&gt;NODE_</xsl:text><xsl:value-of select="$node18660"/><xsl:text>;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18682"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node18682"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18682"/><xsl:text>]= GD0Action0GDNodes::getInstance()-&gt;NODE_</xsl:text><xsl:value-of select="$node18682"/><xsl:text>;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18716"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node18716"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18716"/><xsl:text>]= GD0Action1GDNodes::getInstance()-&gt;NODE_</xsl:text><xsl:value-of select="$node18716"/><xsl:text>;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18734"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node18734"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18734"/><xsl:text>]= GD0Action0GDNodes::getInstance()-&gt;NODE_</xsl:text><xsl:value-of select="$node18734"/><xsl:text>;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18752"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node18752"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18752"/><xsl:text>]= GD0Action0GDNodes::getInstance()-&gt;NODE_</xsl:text><xsl:value-of select="$node18752"/><xsl:text>;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18820"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node18820"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18820"/><xsl:text>]= GD0Action0GDNodes::getInstance()-&gt;NODE_</xsl:text><xsl:value-of select="$node18820"/><xsl:text>;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18842"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node18842"/><xsl:text>");
                    
</xsl:text>
</xsl:template>

<xsl:template name="part96999">
<xsl:text>
                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18842"/><xsl:text>]= GD0Action0GDNodes::getInstance()-&gt;NODE_</xsl:text><xsl:value-of select="$node18842"/><xsl:text>;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18860"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node18860"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18860"/><xsl:text>]= GD0Action0GDNodes::getInstance()-&gt;NODE_</xsl:text><xsl:value-of select="$node18860"/><xsl:text>;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18895"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node18895"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18895"/><xsl:text>]= GD0Action1GDNodes::getInstance()-&gt;NODE_</xsl:text><xsl:value-of select="$node18895"/><xsl:text>;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18909"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node18909"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18909"/><xsl:text>]= GD0Action1GDNodes::getInstance()-&gt;NODE_</xsl:text><xsl:value-of select="$node18909"/><xsl:text>;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18993"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node18993"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18993"/><xsl:text>]= GD0Action0GDNodes::getInstance()-&gt;NODE_</xsl:text><xsl:value-of select="$node18993"/><xsl:text>;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19011"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node19011"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19011"/><xsl:text>]= GD0Action0GDNodes::getInstance()-&gt;NODE_</xsl:text><xsl:value-of select="$node19011"/><xsl:text>;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19052"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node19052"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19052"/><xsl:text>]= GD0Action0GDNodes::getInstance()-&gt;NODE_</xsl:text><xsl:value-of select="$node19052"/><xsl:text>;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19095"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node19095"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19095"/><xsl:text>]= GD0Action1GDNodes::getInstance()-&gt;NODE_</xsl:text><xsl:value-of select="$node19095"/><xsl:text>;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19113"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node19113"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19113"/><xsl:text>]= GD0Action0GDNodes::getInstance()-&gt;NODE_</xsl:text><xsl:value-of select="$node19113"/><xsl:text>;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19190"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node19190"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19190"/><xsl:text>]= GD0Action0GDNodes::getInstance()-&gt;NODE_</xsl:text><xsl:value-of select="$node19190"/><xsl:text>;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19259"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node19259"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19259"/><xsl:text>]= GD0Action1GDNodes::getInstance()-&gt;NODE_</xsl:text><xsl:value-of select="$node19259"/><xsl:text>;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19277"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node19277"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19277"/><xsl:text>]= GD0Action1GDNodes::getInstance()-&gt;NODE_</xsl:text><xsl:value-of select="$node19277"/><xsl:text>;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19319"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node19319"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19319"/><xsl:text>]= GD0Action1GDNodes::getInstance()-&gt;NODE_</xsl:text><xsl:value-of select="$node19319"/><xsl:text>;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19337"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node19337"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19337"/><xsl:text>]= GD0Action1GDNodes::getInstance()-&gt;NODE_</xsl:text><xsl:value-of select="$node19337"/><xsl:text>;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19379"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node19379"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19379"/><xsl:text>]= GD0Action1GDNodes::getInstance()-&gt;NODE_</xsl:text><xsl:value-of select="$node19379"/><xsl:text>;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19397"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node19397"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19397"/><xsl:text>]= GD0Action1GDNodes::getInstance()-&gt;NODE_</xsl:text><xsl:value-of select="$node19397"/><xsl:text>;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19439"/><xsl:text>] != 
                                    nullptr
</xsl:text>
</xsl:template>

<xsl:template name="part109105">
<xsl:text>                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node19439"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19439"/><xsl:text>]= GD0Action1GDNodes::getInstance()-&gt;NODE_</xsl:text><xsl:value-of select="$node19439"/><xsl:text>;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19457"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node19457"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19457"/><xsl:text>]= GD0Action1GDNodes::getInstance()-&gt;NODE_</xsl:text><xsl:value-of select="$node19457"/><xsl:text>;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19499"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node19499"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19499"/><xsl:text>]= GD0Action1GDNodes::getInstance()-&gt;NODE_</xsl:text><xsl:value-of select="$node19499"/><xsl:text>;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19517"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node19517"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19517"/><xsl:text>]= GD0Action1GDNodes::getInstance()-&gt;NODE_</xsl:text><xsl:value-of select="$node19517"/><xsl:text>;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19578"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node19578"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19578"/><xsl:text>]= GD0Action1GDNodes::getInstance()-&gt;NODE_</xsl:text><xsl:value-of select="$node19578"/><xsl:text>;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19592"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node19592"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19592"/><xsl:text>]= GD0Action0GDNodes::getInstance()-&gt;NODE_</xsl:text><xsl:value-of select="$node19592"/><xsl:text>;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19606"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node19606"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19606"/><xsl:text>]= GD0Action1GDNodes::getInstance()-&gt;NODE_</xsl:text><xsl:value-of select="$node19606"/><xsl:text>;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19620"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node19620"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19620"/><xsl:text>]= GD0Action0GDNodes::getInstance()-&gt;NODE_</xsl:text><xsl:value-of select="$node19620"/><xsl:text>;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19634"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node19634"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19634"/><xsl:text>]= GD0Action0GDNodes::getInstance()-&gt;NODE_</xsl:text><xsl:value-of select="$node19634"/><xsl:text>;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19699"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node19699"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19699"/><xsl:text>]= GD0Action1GDNodes::getInstance()-&gt;NODE_</xsl:text><xsl:value-of select="$node19699"/><xsl:text>;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19766"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node19766"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19766"/><xsl:text>]= GD0Action1GDNodes::getInstance()-&gt;NODE_</xsl:text><xsl:value-of select="$node19766"/><xsl:text>;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19833"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node19833"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19833"/><xsl:text>]= GD0Action0GDNodes::getInstance()-&gt;NODE_</xsl:text><xsl:value-of select="$node19833"/><xsl:text>;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19855"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node19855"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19855"/><xsl:text>]= GD0Action1GDNodes::getInstance()-&gt;NODE_</xsl:text><xsl:value-of select="$node19855"/><xsl:text>;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19948"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node19948"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19948"/><xsl:text>]= GD0Action1GDNodes::getInstance()-&gt;NODE_</xsl:text><xsl:value-of select="$node19948"/><xsl:text>;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20010"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node20010"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20010"/><xsl:text>]= GD0Action0GDNodes::getInstance()-&gt;NODE_</xsl:text><xsl:value-of select="$node20010"/><xsl:text>;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20072"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node20072"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20072"/><xsl:text>]= GD0Action0GDNodes::getInstance()-&gt;NODE_</xsl:text><xsl:value-of select="$node20072"/><xsl:text>;
</xsl:text>
</xsl:template>

<xsl:template name="part121277">
<xsl:text>    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20094"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node20094"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20094"/><xsl:text>]= GD0Action0GDNodes::getInstance()-&gt;NODE_</xsl:text><xsl:value-of select="$node20094"/><xsl:text>;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20168"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node20168"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20168"/><xsl:text>]= GD0Action1GDNodes::getInstance()-&gt;NODE_</xsl:text><xsl:value-of select="$node20168"/><xsl:text>;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20182"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node20182"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20182"/><xsl:text>]= GD0Action0GDNodes::getInstance()-&gt;NODE_</xsl:text><xsl:value-of select="$node20182"/><xsl:text>;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20196"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node20196"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20196"/><xsl:text>]= GD0Action1GDNodes::getInstance()-&gt;NODE_</xsl:text><xsl:value-of select="$node20196"/><xsl:text>;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20214"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node20214"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20214"/><xsl:text>]= GD0Action0GDNodes::getInstance()-&gt;NODE_</xsl:text><xsl:value-of select="$node20214"/><xsl:text>;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20232"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node20232"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20232"/><xsl:text>]= GD0Action0GDNodes::getInstance()-&gt;NODE_</xsl:text><xsl:value-of select="$node20232"/><xsl:text>;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20282"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node20282"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20282"/><xsl:text>]= GD0Action0GDNodes::getInstance()-&gt;NODE_</xsl:text><xsl:value-of select="$node20282"/><xsl:text>;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20296"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node20296"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20296"/><xsl:text>]= GD0Action1GDNodes::getInstance()-&gt;NODE_</xsl:text><xsl:value-of select="$node20296"/><xsl:text>;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20310"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node20310"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20310"/><xsl:text>]= GD0Action0GDNodes::getInstance()-&gt;NODE_</xsl:text><xsl:value-of select="$node20310"/><xsl:text>;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20328"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node20328"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20328"/><xsl:text>]= GD0Action1GDNodes::getInstance()-&gt;NODE_</xsl:text><xsl:value-of select="$node20328"/><xsl:text>;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20378"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node20378"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20378"/><xsl:text>]= GD0Action1GDNodes::getInstance()-&gt;NODE_</xsl:text><xsl:value-of select="$node20378"/><xsl:text>;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20392"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node20392"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20392"/><xsl:text>]= GD0Action0GDNodes::getInstance()-&gt;NODE_</xsl:text><xsl:value-of select="$node20392"/><xsl:text>;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20406"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node20406"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20406"/><xsl:text>]= GD0Action1GDNodes::getInstance()-&gt;NODE_</xsl:text><xsl:value-of select="$node20406"/><xsl:text>;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20437"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node20437"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20437"/><xsl:text>]= GD0Action1GDNodes::getInstance()-&gt;NODE_</xsl:text><xsl:value-of select="$node20437"/><xsl:text>;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20478"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node20478"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20478"/><xsl:text>]= GD0Action1GDNodes::getInstance()-&gt;NODE_</xsl:text><xsl:value-of select="$node20478"/><xsl:text>;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20525"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node20525"/><xsl:text>");
                    
</xsl:text>
</xsl:template>

<xsl:template name="part133357">
<xsl:text>
                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20525"/><xsl:text>]= GD0Action1GDNodes::getInstance()-&gt;NODE_</xsl:text><xsl:value-of select="$node20525"/><xsl:text>;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20566"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node20566"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20566"/><xsl:text>]= GD0Action1GDNodes::getInstance()-&gt;NODE_</xsl:text><xsl:value-of select="$node20566"/><xsl:text>;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20580"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node20580"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20580"/><xsl:text>]= GD0Action0GDNodes::getInstance()-&gt;NODE_</xsl:text><xsl:value-of select="$node20580"/><xsl:text>;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20627"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node20627"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20627"/><xsl:text>]= GD0Action1GDNodes::getInstance()-&gt;NODE_</xsl:text><xsl:value-of select="$node20627"/><xsl:text>;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20641"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node20641"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20641"/><xsl:text>]= GD0Action0GDNodes::getInstance()-&gt;NODE_</xsl:text><xsl:value-of select="$node20641"/><xsl:text>;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20655"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node20655"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20655"/><xsl:text>]= GD0Action1GDNodes::getInstance()-&gt;NODE_</xsl:text><xsl:value-of select="$node20655"/><xsl:text>;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20673"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node20673"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20673"/><xsl:text>]= GD0Action0GDNodes::getInstance()-&gt;NODE_</xsl:text><xsl:value-of select="$node20673"/><xsl:text>;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20767"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node20767"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20767"/><xsl:text>]= GD0Action1GDNodes::getInstance()-&gt;NODE_</xsl:text><xsl:value-of select="$node20767"/><xsl:text>;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20789"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node20789"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20789"/><xsl:text>]= GD0Action1GDNodes::getInstance()-&gt;NODE_</xsl:text><xsl:value-of select="$node20789"/><xsl:text>;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20810"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node20810"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20810"/><xsl:text>]= GD0Action0GDNodes::getInstance()-&gt;NODE_</xsl:text><xsl:value-of select="$node20810"/><xsl:text>;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20847"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node20847"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20847"/><xsl:text>]= GD0Action1GDNodes::getInstance()-&gt;NODE_</xsl:text><xsl:value-of select="$node20847"/><xsl:text>;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20901"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node20901"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20901"/><xsl:text>]= GD0Action0GDNodes::getInstance()-&gt;NODE_</xsl:text><xsl:value-of select="$node20901"/><xsl:text>;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20915"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node20915"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20915"/><xsl:text>]= GD0Action1GDNodes::getInstance()-&gt;NODE_</xsl:text><xsl:value-of select="$node20915"/><xsl:text>;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20929"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node20929"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20929"/><xsl:text>]= GD0Action1GDNodes::getInstance()-&gt;NODE_</xsl:text><xsl:value-of select="$node20929"/><xsl:text>;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20947"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node20947"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20947"/><xsl:text>]= GD0Action1GDNodes::getInstance()-&gt;NODE_</xsl:text><xsl:value-of select="$node20947"/><xsl:text>;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20965"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node20965"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20965"/><xsl:text>]= GD0Action1GDNodes::getInstance()-&gt;NODE_</xsl:text><xsl:value-of select="$node20965"/><xsl:text>;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node21037"/><xsl:text>] != 
                                    nullptr
</xsl:text>
</xsl:template>

<xsl:template name="part145464">
<xsl:text>                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node21037"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node21037"/><xsl:text>]= GD0Action1GDNodes::getInstance()-&gt;NODE_</xsl:text><xsl:value-of select="$node21037"/><xsl:text>;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node21053"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node21053"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node21053"/><xsl:text>]= GD0Action0GDNodes::getInstance()-&gt;NODE_</xsl:text><xsl:value-of select="$node21053"/><xsl:text>;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node21100"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node21100"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node21100"/><xsl:text>]= GD0Action0GDNodes::getInstance()-&gt;NODE_</xsl:text><xsl:value-of select="$node21100"/><xsl:text>;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node21224"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node21224"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node21224"/><xsl:text>]= GD0Action0GDNodes::getInstance()-&gt;NODE_</xsl:text><xsl:value-of select="$node21224"/><xsl:text>;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node21272"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node21272"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node21272"/><xsl:text>]= GD0Action0GDNodes::getInstance()-&gt;NODE_</xsl:text><xsl:value-of select="$node21272"/><xsl:text>;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node21290"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node21290"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node21290"/><xsl:text>]= GD0Action0GDNodes::getInstance()-&gt;NODE_</xsl:text><xsl:value-of select="$node21290"/><xsl:text>;
    
this-&gt;logUtil-&gt;putF(this-&gt;commonStrings-&gt;END, this, this-&gt;commonStrings-&gt;CONSTRUCTOR);
    

                //: 
} catch(Exception&amp; e) 
            {
this-&gt;logUtil-&gt;put(this-&gt;commonStrings-&gt;EXCEPTION, this, this-&gt;commonStrings-&gt;CONSTRUCTOR, &amp;e);
    
}

}




        #endif //ORG_ALLBINARY_GAME_CANVAS_GD0SPECIALANIMATIONACTIONGDNODES_CPP</xsl:text>
</xsl:template>

<xsl:template name="part150335">
<xsl:text>/*objectsGroupsAsString=,
        */
        
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_GD1SPECIALANIMATIONACTIONGDNODES_H
        #define ORG_ALLBINARY_GAME_CANVAS_GD1SPECIALANIMATIONACTIONGDNODES_H

        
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
















































class NullUtil;

class AbeClientInformationInterface;
















class GDUtil;
class GD1Action1GDNodes;
class GD1Action0GDNodes;
class GD1Action0GDNodes;
class GD1Action0GDNodes;
class GD1Action1GDNodes;
class GD1Action1GDNodes;
class GD1Action0GDNodes;
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if !__has_include("org/allbinary/game/canvas/GDGameGlobals.h") &amp;&amp; __has_include("GDGameGlobals.h")
#include "GDGameGlobals.h"
#else
class GDGameGlobals;
#endif
#if !__has_include("org/allbinary/game/canvas/GDGameSoftwareInfo.h") &amp;&amp; __has_include("GDGameSoftwareInfo.h")
#include "GDGameSoftwareInfo.h"
#else
class GDGameSoftwareInfo;
#endif
#if !__has_include("org/allbinary/game/canvas/GD1LayoutUtil.h") &amp;&amp; __has_include("GD1LayoutUtil.h")
#include "GD1LayoutUtil.h"
#else
class GD1LayoutUtil;
#endif
#if !__has_include("org/allbinary/game/canvas/GDGlobalSpecialAnimationImageResources.h") &amp;&amp; __has_include("GDGlobalSpecialAnimationImageResources.h")
#include "GDGlobalSpecialAnimationImageResources.h"
#else
class GDGlobalSpecialAnimationImageResources;
#endif

                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        //LayoutAction name=Title
class GD1SpecialAnimationActionGDNodes: public SpecialAnimation {

    private: static Object* instance;

    public: static GD1SpecialAnimationActionGDNodes* getInstance();

    private: GDUtil* gdUtil;

    private: GDGameGlobals* gameGlobals;

    private: GDExtensionGDNodes* gdExtensionGDNodes;

    private: AbeClientInformationInterface* abeClientInformation;

private: GD1SpecialAnimationActionGDNodes();


};

            


        #endif //ORG_ALLBINARY_GAME_CANVAS_GD1SPECIALANIMATIONACTIONGDNODES_H

        
        #if defined(JAVA_COMPLETE_TYPES) &amp;&amp; !defined(ORG_ALLBINARY_GAME_CANVAS_GD1SPECIALANIMATIONACTIONGDNODES_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_CANVAS_GD1SPECIALANIMATIONACTIONGDNODES_H_COMPLETE
        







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
















































#if __has_include(&lt;org/allbinary/logic/NullUtil.h&gt;)
#include &lt;org/allbinary/logic/NullUtil.h&gt;
#endif

#if __has_include(&lt;org/allbinary/logic/system/security/licensing/AbeClientInformationInterface.h&gt;)
#include &lt;org/allbinary/logic/system/security/licensing/AbeClientInformationInterface.h&gt;
#endif
















#if __has_include(&lt;org/allbinary/game/layout/GDUtil.h&gt;)
#include &lt;org/allbinary/game/layout/GDUtil.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/node/action/GD1Action1GDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/node/action/GD1Action1GDNodes.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/node/action/GD1Action0GDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/node/action/GD1Action0GDNodes.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/node/action/GD1Action0GDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/node/action/GD1Action0GDNodes.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/node/action/GD1Action0GDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/node/action/GD1Action0GDNodes.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/node/action/GD1Action1GDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/node/action/GD1Action1GDNodes.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/node/action/GD1Action1GDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/node/action/GD1Action1GDNodes.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/node/action/GD1Action0GDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/node/action/GD1Action0GDNodes.h&gt;
#endif
#if __has_include("org/allbinary/game/canvas/GDGameGlobals.h")
#include "org/allbinary/game/canvas/GDGameGlobals.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDGameSoftwareInfo.h")
#include "org/allbinary/game/canvas/GDGameSoftwareInfo.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD1LayoutUtil.h")
#include "org/allbinary/game/canvas/GD1LayoutUtil.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDGlobalSpecialAnimationImageResources.h")
#include "org/allbinary/game/canvas/GDGlobalSpecialAnimationImageResources.h"
#endif

        #endif
//@@ABSOURCE@@
/*objectsGroupsAsString=,
        */
        
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_GD1SPECIALANIMATIONACTIONGDNODES_CPP
        #define ORG_ALLBINARY_GAME_CANVAS_GD1SPECIALANIMATIONACTIONGDNODES_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/canvas/GD1SpecialAnimationActionGDNodes.h"
        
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
        
#include &lt;javax/microedition/lcdui/Canvas.h&gt;

      
#include &lt;javax/microedition/lcdui/Graphics.h&gt;

      
#include &lt;javax/microedition/lcdui/Image.h&gt;

      
#include &lt;org/json/me/JSONArray.h&gt;

      
#include &lt;org/json/me/JSONObject.h&gt;

      
#include &lt;org/json/me/JSONTokener.h&gt;

      
#include &lt;org/allbinary/AndroidUtil.h&gt;

      
#include &lt;org/allbinary/J2MEUtil.h&gt;

      
#include &lt;org/allbinary/game/layout/GDConfig.h&gt;

      
#include &lt;org/allbinary/animation/AnimationBehavior.h&gt;

      
#include &lt;org/allbinary/animation/special/SpecialAnimation.h&gt;

      
#include &lt;org/allbinary/canvas/GameGlobalsFactory.h&gt;

      
#include &lt;org/allbinary/game/commands/GameCommandsFactory.h&gt;

      
#include &lt;org/allbinary/game/GDGameCommandFactory.h&gt;

      
#include &lt;org/allbinary/game/GameInfo.h&gt;

      
#include &lt;org/allbinary/game/canvas/GDExtensionGDNodes.h&gt;

      
#include &lt;org/allbinary/game/configuration/persistance/GDStructure.h&gt;

      
#include &lt;org/allbinary/game/configuration/persistance/JSONPersistance.h&gt;

      
#include &lt;org/allbinary/game/displayable/canvas/AllBinaryGameCanvas.h&gt;

      
#include &lt;org/allbinary/game/input/GameInputProcessor.h&gt;

      
#include &lt;org/allbinary/game/input/InputFactory.h&gt;

      
#include &lt;org/allbinary/game/input/event/GameKeyEvent.h&gt;

      
#include &lt;org/allbinary/game/layer/GDGameLayer.h&gt;

      
#include &lt;org/allbinary/game/layout/GDNode.h&gt;

      
#include &lt;org/allbinary/game/layer/special/TempGameLayerUtil.h&gt;

      
#include &lt;org/allbinary/game/layout/GDObject.h&gt;

      
#include &lt;org/allbinary/game/layer/AllBinaryGameLayerManager.h&gt;

      
#include &lt;org/allbinary/game/layout/GDObjectFactory.h&gt;

      
#include &lt;org/allbinary/game/layer/GDGameLayerFactory.h&gt;

      
#include &lt;org/allbinary/game/layer/identification/GroupLayerManagerListener.h&gt;

      
#include &lt;org/allbinary/game/layer/special/GDConditionWithGroupActions.h&gt;

      
#include &lt;org/allbinary/game/layer/GDPrimitiveDrawing.h&gt;

      
#include &lt;org/allbinary/game/layer/GDRectOnlyPrimitiveDrawing.h&gt;

      
#include &lt;org/allbinary/game/layer/GDPrimitiveDrawingLinesOnly.h&gt;

      
#include &lt;org/allbinary/game/layer/GDPrimitiveDrawingLinesOnlyAnimationFactory.h&gt;

      
#include &lt;org/allbinary/game/layer/GDPrimitiveDrawingAnimationFactory.h&gt;

      
#include &lt;org/allbinary/game/layer/GDRectOnlyPrimitiveDrawingAnimationFactory.h&gt;

      
#include &lt;org/allbinary/game/physics/velocity/DragVelocityBehavior.h&gt;

      
#include &lt;org/allbinary/game/physics/velocity/NoDragVelocityBehavior.h&gt;

      
#include &lt;org/allbinary/game/rand/MyRandomFactory.h&gt;

      
#include &lt;org/allbinary/game/score/BasicHighScoresFactory.h&gt;

      
#include &lt;org/allbinary/game/score/HighScore.h&gt;

      
#include &lt;org/allbinary/game/score/HighScoreNamePersistanceSingleton.h&gt;

      
#include &lt;org/allbinary/game/score/HighScores.h&gt;

      
#include &lt;org/allbinary/game/score/HighScoresHelperBase.h&gt;

      
#include &lt;org/allbinary/game/score/HighScoresResultsListener.h&gt;

      
#include &lt;org/allbinary/game/score/displayable/HighScoreUtil.h&gt;

      
#include &lt;org/allbinary/graphics/PointFactory.h&gt;

      
#include &lt;org/allbinary/graphics/Rectangle.h&gt;

      
#include &lt;org/allbinary/graphics/canvas/transition/progress/ProgressCanvasFactory.h&gt;

      
#include &lt;org/allbinary/graphics/color/BasicColor.h&gt;

      
#include &lt;org/allbinary/graphics/color/SmallBasicColorCacheFactory.h&gt;

      
#include &lt;org/allbinary/graphics/color/BasicColorUtil.h&gt;

      
#include &lt;org/allbinary/graphics/displayable/MyCanvas.h&gt;

      
#include &lt;org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton.h&gt;

      
#include &lt;org/allbinary/graphics/displayable/command/MyCommandsFactory.h&gt;

      
#include &lt;org/allbinary/input/event/VirtualKeyboardEventHandler.h&gt;

      
#include &lt;org/allbinary/input/motion/gesture/observer/MotionGestureEvent.h&gt;

      
#include &lt;org/allbinary/layer/AllBinaryLayerManager.h&gt;

      
#include &lt;org/allbinary/string/CommonStrings.h&gt;

      
#include &lt;org/allbinary/logic/string/StringMaker.h&gt;

      
#include &lt;org/allbinary/string/CommonSeps.h&gt;

      
#include &lt;org/allbinary/logic/string/StringUtil.h&gt;

      
#include &lt;org/allbinary/logic/communication/log/LogUtil.h&gt;

      
#include &lt;org/allbinary/logic/NullUtil.h&gt;

      
#include &lt;org/allbinary/logic/io/file/FileSystem.h&gt;

      
#include &lt;org/allbinary/logic/system/security/licensing/AbeClientInformationInterface.h&gt;
</xsl:text>
</xsl:template>

<xsl:template name="part162445">
<xsl:text>
      
#include &lt;org/allbinary/media/audio/Sound.h&gt;

      
#include &lt;org/allbinary/math/NoDecimalTrigTable.h&gt;

      
#include &lt;org/allbinary/time/GameTickTimeDelayHelper.h&gt;

      
#include &lt;org/allbinary/time/GameTickTimeDelayHelperFactory.h&gt;

      
#include &lt;org/allbinary/time/TimeDelayHelper.h&gt;

      
#include &lt;org/allbinary/util/ArrayUtil.h&gt;

      
#include &lt;org/allbinary/util/BasicArrayList.h&gt;

      
#include &lt;org/allbinary/util/BasicArrayListD.h&gt;

      
#include &lt;org/allbinary/TsUtil.h&gt;

      
#include &lt;org/allbinary/media/audio/PlayerComposite.h&gt;

      
#include &lt;org/allbinary/thread/SecondaryThreadPool.h&gt;

      
#include &lt;org/allbinary/game/layer/behavior/GDBehaviorUtil.h&gt;

      
#include &lt;org/allbinary/game/layer/behavior/PathFindingBehavior.h&gt;

      
#include &lt;org/allbinary/game/layer/special/CollidableDestroyableDamageableLayer.h&gt;

      
#include &lt;org/allbinary/thread/PathFindingThreadPool.h&gt;

      
#include &lt;org/allbinary/logic/math/SmallIntegerSingletonFactory.h&gt;

      
#include &lt;org/allbinary/game/layout/GDUtil.h&gt;

      
#include &lt;org/allbinary/game/canvas/node/action/GD1Action1GDNodes.h&gt;

      
#include &lt;org/allbinary/game/canvas/node/action/GD1Action0GDNodes.h&gt;

      
#include &lt;org/allbinary/game/canvas/node/action/GD1Action0GDNodes.h&gt;

      
#include &lt;org/allbinary/game/canvas/node/action/GD1Action0GDNodes.h&gt;

      
#include &lt;org/allbinary/game/canvas/node/action/GD1Action1GDNodes.h&gt;

      
#include &lt;org/allbinary/game/canvas/node/action/GD1Action1GDNodes.h&gt;

      
#include &lt;org/allbinary/game/canvas/node/action/GD1Action0GDNodes.h&gt;

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if __has_include("org/allbinary/game/canvas/GDGameGlobals.h")
#include "org/allbinary/game/canvas/GDGameGlobals.h"
#elif __has_include("GDGameGlobals.h")
#include "GDGameGlobals.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDGameSoftwareInfo.h")
#include "org/allbinary/game/canvas/GDGameSoftwareInfo.h"
#elif __has_include("GDGameSoftwareInfo.h")
#include "GDGameSoftwareInfo.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD1LayoutUtil.h")
#include "org/allbinary/game/canvas/GD1LayoutUtil.h"
#elif __has_include("GD1LayoutUtil.h")
#include "GD1LayoutUtil.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDGlobalSpecialAnimationImageResources.h")
#include "org/allbinary/game/canvas/GDGlobalSpecialAnimationImageResources.h"
#elif __has_include("GDGlobalSpecialAnimationImageResources.h")
#include "GDGlobalSpecialAnimationImageResources.h"
#endif
//LayoutAction name=Title
decltype(GD1SpecialAnimationActionGDNodes::instance) GD1SpecialAnimationActionGDNodes::instance = NullUtil::getInstance()-&gt;NULL_OBJECT;

    auto GD1SpecialAnimationActionGDNodes::getInstance() -&gt; GD1SpecialAnimationActionGDNodes* { static std::unique_ptr&lt;GD1SpecialAnimationActionGDNodes&gt; value(new GD1SpecialAnimationActionGDNodes()); return value.get(); }


GD1SpecialAnimationActionGDNodes::GD1SpecialAnimationActionGDNodes() : SpecialAnimation(AnimationBehavior::getInstance()), gdUtil(GDUtil::getInstance()), gameGlobals(GDGameGlobals::getInstance()), gdExtensionGDNodes(GDExtensionGDNodes::getInstance()), abeClientInformation(dynamic_cast&lt;AbeClientInformationInterface*&gt;(GDGameSoftwareInfo::TEMP_HACK_CLIENT_INFORMATION)){

                        //super/this constructor call is in the constructor initializer list.
                        

                            //For kotlin this is before the body of the constructor.
                    

        try {
            this-&gt;logUtil-&gt;putF(this-&gt;commonStrings-&gt;START, this, this-&gt;commonStrings-&gt;CONSTRUCTOR);
    

    float scale = GD1LayoutUtil::getInstance()-&gt;scale;;
    

    int32_t scaleLayout = 1;;
    

    float scaleTouchButtons = GDConfig::getInstance()-&gt;getGameScale(1.0, 1.0, 1.0);;
    

    GDGlobalSpecialAnimationImageResources* globalImageResources = GDGlobalSpecialAnimationImageResources::getInstanceOrCreate();;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node22266"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node22266"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node22266"/><xsl:text>]= GD1Action1GDNodes::getInstance()-&gt;NODE_</xsl:text><xsl:value-of select="$node22266"/><xsl:text>;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node22284"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node22284"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node22284"/><xsl:text>]= GD1Action0GDNodes::getInstance()-&gt;NODE_</xsl:text><xsl:value-of select="$node22284"/><xsl:text>;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node22302"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node22302"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node22302"/><xsl:text>]= GD1Action0GDNodes::getInstance()-&gt;NODE_</xsl:text><xsl:value-of select="$node22302"/><xsl:text>;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node22320"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node22320"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node22320"/><xsl:text>]= GD1Action0GDNodes::getInstance()-&gt;NODE_</xsl:text><xsl:value-of select="$node22320"/><xsl:text>;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node22338"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node22338"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node22338"/><xsl:text>]= GD1Action1GDNodes::getInstance()-&gt;NODE_</xsl:text><xsl:value-of select="$node22338"/><xsl:text>;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node22406"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node22406"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node22406"/><xsl:text>]= GD1Action1GDNodes::getInstance()-&gt;NODE_</xsl:text><xsl:value-of select="$node22406"/><xsl:text>;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node22440"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node22440"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node22440"/><xsl:text>]= GD1Action0GDNodes::getInstance()-&gt;NODE_</xsl:text><xsl:value-of select="$node22440"/><xsl:text>;
    
this-&gt;logUtil-&gt;putF(this-&gt;commonStrings-&gt;END, this, this-&gt;commonStrings-&gt;CONSTRUCTOR);
    

                //: 
} catch(Exception&amp; e) 
            {
this-&gt;logUtil-&gt;put(this-&gt;commonStrings-&gt;EXCEPTION, this, this-&gt;commonStrings-&gt;CONSTRUCTOR, &amp;e);
    
}

}




        #endif //ORG_ALLBINARY_GAME_CANVAS_GD1SPECIALANIMATIONACTIONGDNODES_CPP</xsl:text>
</xsl:template>
</xsl:stylesheet>
