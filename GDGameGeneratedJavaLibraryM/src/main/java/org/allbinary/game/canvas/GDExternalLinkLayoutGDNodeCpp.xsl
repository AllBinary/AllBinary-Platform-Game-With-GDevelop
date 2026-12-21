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
<xsl:when test="$index=0 and $external=0">
<xsl:call-template name="part0"/>
<xsl:call-template name="part12092"/>
<xsl:call-template name="part24168"/>
<xsl:call-template name="part36252"/>
<xsl:call-template name="part48328"/>
<xsl:call-template name="part60442"/>
<xsl:call-template name="part72526"/>
<xsl:call-template name="part84653"/>
<xsl:call-template name="part96773"/>
<xsl:call-template name="part108881"/>
<xsl:call-template name="part120959"/>
<xsl:call-template name="part133035"/>
<xsl:call-template name="part145167"/>
<xsl:call-template name="part157253"/>
<xsl:call-template name="part169405"/>
<xsl:call-template name="part181494"/>
</xsl:when>
<xsl:when test="$index=0 and $external=1">
<xsl:call-template name="part182105"/>
<xsl:call-template name="part194202"/>
<xsl:call-template name="part206279"/>
<xsl:call-template name="part218364"/>
<xsl:call-template name="part230441"/>
<xsl:call-template name="part242556"/>
<xsl:call-template name="part254641"/>
<xsl:call-template name="part266769"/>
<xsl:call-template name="part278890"/>
<xsl:call-template name="part290999"/>
<xsl:call-template name="part303077"/>
<xsl:call-template name="part315153"/>
<xsl:call-template name="part327285"/>
<xsl:call-template name="part339374"/>
<xsl:call-template name="part351528"/>
<xsl:call-template name="part363618"/>
</xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene or node partition</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="part0">
<xsl:text>/*externalLayouts - externalLayoutsGDNodes
        */
        
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_GD0GAME0EXTERNALLINKLAYOUTGDNODE_H
        #define ORG_ALLBINARY_GAME_CANVAS_GD0GAME0EXTERNALLINKLAYOUTGDNODE_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include &lt;cstdint&gt;
            #include &lt;memory&gt;
            #include &lt;string&gt;
            #include "java/lang/String.h"
        
            #include "java/lang/Object.h"
        
            #include "java/lang/Exception.h"
        
            #include "java/lang/RuntimeException.h"
        






class GDUtil;









class GDNode;


class CommonStrings;

class StringUtil;
class LogUtil;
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
#if !__has_include("org/allbinary/game/canvas/GD0GDObjectsFactory.h") &amp;&amp; __has_include("GD0GDObjectsFactory.h")
#include "GD0GDObjectsFactory.h"
#else
class GD0GDObjectsFactory;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0LayoutUtil.h") &amp;&amp; __has_include("GD0LayoutUtil.h")
#include "GD0LayoutUtil.h"
#else
class GD0LayoutUtil;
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
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal0CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal0CreateInstance.h")
#include "GD0GameExternal0CreateInstance.h"
#else
class GD0GameExternal0CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal1CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal1CreateInstance.h")
#include "GD0GameExternal1CreateInstance.h"
#else
class GD0GameExternal1CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal2CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal2CreateInstance.h")
#include "GD0GameExternal2CreateInstance.h"
#else
class GD0GameExternal2CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal3CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal3CreateInstance.h")
#include "GD0GameExternal3CreateInstance.h"
#else
class GD0GameExternal3CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal4CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal4CreateInstance.h")
#include "GD0GameExternal4CreateInstance.h"
#else
class GD0GameExternal4CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal5CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal5CreateInstance.h")
#include "GD0GameExternal5CreateInstance.h"
#else
class GD0GameExternal5CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal6CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal6CreateInstance.h")
#include "GD0GameExternal6CreateInstance.h"
#else
class GD0GameExternal6CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal7CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal7CreateInstance.h")
#include "GD0GameExternal7CreateInstance.h"
#else
class GD0GameExternal7CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal8CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal8CreateInstance.h")
#include "GD0GameExternal8CreateInstance.h"
#else
class GD0GameExternal8CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal9CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal9CreateInstance.h")
#include "GD0GameExternal9CreateInstance.h"
#else
class GD0GameExternal9CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal10CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal10CreateInstance.h")
#include "GD0GameExternal10CreateInstance.h"
#else
class GD0GameExternal10CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal11CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal11CreateInstance.h")
#include "GD0GameExternal11CreateInstance.h"
#else
class GD0GameExternal11CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal12CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal12CreateInstance.h")
#include "GD0GameExternal12CreateInstance.h"
#else
class GD0GameExternal12CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal13CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal13CreateInstance.h")
#include "GD0GameExternal13CreateInstance.h"
#else
class GD0GameExternal13CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal14CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal14CreateInstance.h")
#include "GD0GameExternal14CreateInstance.h"
#else
class GD0GameExternal14CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal15CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal15CreateInstance.h")
#include "GD0GameExternal15CreateInstance.h"
#else
class GD0GameExternal15CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal16CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal16CreateInstance.h")
#include "GD0GameExternal16CreateInstance.h"
#else
class GD0GameExternal16CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal17CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal17CreateInstance.h")
#include "GD0GameExternal17CreateInstance.h"
#else
class GD0GameExternal17CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal18CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal18CreateInstance.h")
#include "GD0GameExternal18CreateInstance.h"
#else
class GD0GameExternal18CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal19CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal19CreateInstance.h")
#include "GD0GameExternal19CreateInstance.h"
#else
class GD0GameExternal19CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal20CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal20CreateInstance.h")
#include "GD0GameExternal20CreateInstance.h"
#else
class GD0GameExternal20CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal21CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal21CreateInstance.h")
#include "GD0GameExternal21CreateInstance.h"
#else
class GD0GameExternal21CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal22CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal22CreateInstance.h")
#include "GD0GameExternal22CreateInstance.h"
#else
class GD0GameExternal22CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal23CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal23CreateInstance.h")
#include "GD0GameExternal23CreateInstance.h"
#else
class GD0GameExternal23CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal24CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal24CreateInstance.h")
#include "GD0GameExternal24CreateInstance.h"
#else
class GD0GameExternal24CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal25CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal25CreateInstance.h")
#include "GD0GameExternal25CreateInstance.h"
#else
class GD0GameExternal25CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal26CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal26CreateInstance.h")
#include "GD0GameExternal26CreateInstance.h"
#else
class GD0GameExternal26CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal27CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal27CreateInstance.h")
#include "GD0GameExternal27CreateInstance.h"
#else
class GD0GameExternal27CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal28CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal28CreateInstance.h")
#include "GD0GameExternal28CreateInstance.h"
#else
class GD0GameExternal28CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal29CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal29CreateInstance.h")
#include "GD0GameExternal29CreateInstance.h"
#else
class GD0GameExternal29CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal30CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal30CreateInstance.h")
#include "GD0GameExternal30CreateInstance.h"
#else
class GD0GameExternal30CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal31CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal31CreateInstance.h")
#include "GD0GameExternal31CreateInstance.h"
#else
class GD0GameExternal31CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal32CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal32CreateInstance.h")
#include "GD0GameExternal32CreateInstance.h"
#else
class GD0GameExternal32CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal33CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal33CreateInstance.h")
#include "GD0GameExternal33CreateInstance.h"
#else
class GD0GameExternal33CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal34CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal34CreateInstance.h")
#include "GD0GameExternal34CreateInstance.h"
#else
class GD0GameExternal34CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal35CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal35CreateInstance.h")
#include "GD0GameExternal35CreateInstance.h"
#else
class GD0GameExternal35CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal36CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal36CreateInstance.h")
#include "GD0GameExternal36CreateInstance.h"
#else
class GD0GameExternal36CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal37CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal37CreateInstance.h")
#include "GD0GameExternal37CreateInstance.h"
#else
class GD0GameExternal37CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal38CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal38CreateInstance.h")
#include "GD0GameExternal38CreateInstance.h"
#else
class GD0GameExternal38CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal39CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal39CreateInstance.h")
#include "GD0GameExternal39CreateInstance.h"
#else
class GD0GameExternal39CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal40CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal40CreateInstance.h")
#include "GD0GameExternal40CreateInstance.h"
</xsl:text>
</xsl:template>

<xsl:template name="part12092">
<xsl:text>#else
class GD0GameExternal40CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal41CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal41CreateInstance.h")
#include "GD0GameExternal41CreateInstance.h"
#else
class GD0GameExternal41CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal42CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal42CreateInstance.h")
#include "GD0GameExternal42CreateInstance.h"
#else
class GD0GameExternal42CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal43CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal43CreateInstance.h")
#include "GD0GameExternal43CreateInstance.h"
#else
class GD0GameExternal43CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal44CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal44CreateInstance.h")
#include "GD0GameExternal44CreateInstance.h"
#else
class GD0GameExternal44CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal45CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal45CreateInstance.h")
#include "GD0GameExternal45CreateInstance.h"
#else
class GD0GameExternal45CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal46CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal46CreateInstance.h")
#include "GD0GameExternal46CreateInstance.h"
#else
class GD0GameExternal46CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal47CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal47CreateInstance.h")
#include "GD0GameExternal47CreateInstance.h"
#else
class GD0GameExternal47CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal48CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal48CreateInstance.h")
#include "GD0GameExternal48CreateInstance.h"
#else
class GD0GameExternal48CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal49CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal49CreateInstance.h")
#include "GD0GameExternal49CreateInstance.h"
#else
class GD0GameExternal49CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal50CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal50CreateInstance.h")
#include "GD0GameExternal50CreateInstance.h"
#else
class GD0GameExternal50CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal51CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal51CreateInstance.h")
#include "GD0GameExternal51CreateInstance.h"
#else
class GD0GameExternal51CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal52CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal52CreateInstance.h")
#include "GD0GameExternal52CreateInstance.h"
#else
class GD0GameExternal52CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal53CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal53CreateInstance.h")
#include "GD0GameExternal53CreateInstance.h"
#else
class GD0GameExternal53CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal54CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal54CreateInstance.h")
#include "GD0GameExternal54CreateInstance.h"
#else
class GD0GameExternal54CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal55CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal55CreateInstance.h")
#include "GD0GameExternal55CreateInstance.h"
#else
class GD0GameExternal55CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal56CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal56CreateInstance.h")
#include "GD0GameExternal56CreateInstance.h"
#else
class GD0GameExternal56CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal57CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal57CreateInstance.h")
#include "GD0GameExternal57CreateInstance.h"
#else
class GD0GameExternal57CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal58CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal58CreateInstance.h")
#include "GD0GameExternal58CreateInstance.h"
#else
class GD0GameExternal58CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal59CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal59CreateInstance.h")
#include "GD0GameExternal59CreateInstance.h"
#else
class GD0GameExternal59CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal60CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal60CreateInstance.h")
#include "GD0GameExternal60CreateInstance.h"
#else
class GD0GameExternal60CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal61CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal61CreateInstance.h")
#include "GD0GameExternal61CreateInstance.h"
#else
class GD0GameExternal61CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal62CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal62CreateInstance.h")
#include "GD0GameExternal62CreateInstance.h"
#else
class GD0GameExternal62CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal63CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal63CreateInstance.h")
#include "GD0GameExternal63CreateInstance.h"
#else
class GD0GameExternal63CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal64CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal64CreateInstance.h")
#include "GD0GameExternal64CreateInstance.h"
#else
class GD0GameExternal64CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal65CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal65CreateInstance.h")
#include "GD0GameExternal65CreateInstance.h"
#else
class GD0GameExternal65CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal66CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal66CreateInstance.h")
#include "GD0GameExternal66CreateInstance.h"
#else
class GD0GameExternal66CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal67CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal67CreateInstance.h")
#include "GD0GameExternal67CreateInstance.h"
#else
class GD0GameExternal67CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal68CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal68CreateInstance.h")
#include "GD0GameExternal68CreateInstance.h"
#else
class GD0GameExternal68CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal69CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal69CreateInstance.h")
#include "GD0GameExternal69CreateInstance.h"
#else
class GD0GameExternal69CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal70CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal70CreateInstance.h")
#include "GD0GameExternal70CreateInstance.h"
#else
class GD0GameExternal70CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal71CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal71CreateInstance.h")
#include "GD0GameExternal71CreateInstance.h"
#else
class GD0GameExternal71CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal72CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal72CreateInstance.h")
#include "GD0GameExternal72CreateInstance.h"
#else
class GD0GameExternal72CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal73CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal73CreateInstance.h")
#include "GD0GameExternal73CreateInstance.h"
#else
class GD0GameExternal73CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal74CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal74CreateInstance.h")
#include "GD0GameExternal74CreateInstance.h"
#else
class GD0GameExternal74CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal75CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal75CreateInstance.h")
#include "GD0GameExternal75CreateInstance.h"
#else
class GD0GameExternal75CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal76CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal76CreateInstance.h")
#include "GD0GameExternal76CreateInstance.h"
#else
class GD0GameExternal76CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal77CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal77CreateInstance.h")
#include "GD0GameExternal77CreateInstance.h"
#else
class GD0GameExternal77CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal78CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal78CreateInstance.h")
#include "GD0GameExternal78CreateInstance.h"
#else
class GD0GameExternal78CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal79CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal79CreateInstance.h")
#include "GD0GameExternal79CreateInstance.h"
#else
class GD0GameExternal79CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal80CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal80CreateInstance.h")
#include "GD0GameExternal80CreateInstance.h"
#else
class GD0GameExternal80CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal81CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal81CreateInstance.h")
#include "GD0GameExternal81CreateInstance.h"
#else
class GD0GameExternal81CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal82CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal82CreateInstance.h")
#include "GD0GameExternal82CreateInstance.h"
#else
class GD0GameExternal82CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal83CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal83CreateInstance.h")
#include "GD0GameExternal83CreateInstance.h"
#else
class GD0GameExternal83CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal84CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal84CreateInstance.h")
#include "GD0GameExternal84CreateInstance.h"
#else
class GD0GameExternal84CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal85CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal85CreateInstance.h")
#include "GD0GameExternal85CreateInstance.h"
#else
class GD0GameExternal85CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal86CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal86CreateInstance.h")
#include "GD0GameExternal86CreateInstance.h"
#else
class GD0GameExternal86CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal87CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal87CreateInstance.h")
#include "GD0GameExternal87CreateInstance.h"
#else
class GD0GameExternal87CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal88CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal88CreateInstance.h")
#include "GD0GameExternal88CreateInstance.h"
#else
class GD0GameExternal88CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal89CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal89CreateInstance.h")
#include "GD0GameExternal89CreateInstance.h"
#else
class GD0GameExternal89CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal90CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal90CreateInstance.h")
</xsl:text>
</xsl:template>

<xsl:template name="part24168">
<xsl:text>#include "GD0GameExternal90CreateInstance.h"
#else
class GD0GameExternal90CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal91CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal91CreateInstance.h")
#include "GD0GameExternal91CreateInstance.h"
#else
class GD0GameExternal91CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal92CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal92CreateInstance.h")
#include "GD0GameExternal92CreateInstance.h"
#else
class GD0GameExternal92CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal93CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal93CreateInstance.h")
#include "GD0GameExternal93CreateInstance.h"
#else
class GD0GameExternal93CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal94CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal94CreateInstance.h")
#include "GD0GameExternal94CreateInstance.h"
#else
class GD0GameExternal94CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal95CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal95CreateInstance.h")
#include "GD0GameExternal95CreateInstance.h"
#else
class GD0GameExternal95CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal96CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal96CreateInstance.h")
#include "GD0GameExternal96CreateInstance.h"
#else
class GD0GameExternal96CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal97CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal97CreateInstance.h")
#include "GD0GameExternal97CreateInstance.h"
#else
class GD0GameExternal97CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal98CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal98CreateInstance.h")
#include "GD0GameExternal98CreateInstance.h"
#else
class GD0GameExternal98CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal99CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal99CreateInstance.h")
#include "GD0GameExternal99CreateInstance.h"
#else
class GD0GameExternal99CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal100CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal100CreateInstance.h")
#include "GD0GameExternal100CreateInstance.h"
#else
class GD0GameExternal100CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal101CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal101CreateInstance.h")
#include "GD0GameExternal101CreateInstance.h"
#else
class GD0GameExternal101CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal102CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal102CreateInstance.h")
#include "GD0GameExternal102CreateInstance.h"
#else
class GD0GameExternal102CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal103CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal103CreateInstance.h")
#include "GD0GameExternal103CreateInstance.h"
#else
class GD0GameExternal103CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal104CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal104CreateInstance.h")
#include "GD0GameExternal104CreateInstance.h"
#else
class GD0GameExternal104CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal105CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal105CreateInstance.h")
#include "GD0GameExternal105CreateInstance.h"
#else
class GD0GameExternal105CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal106CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal106CreateInstance.h")
#include "GD0GameExternal106CreateInstance.h"
#else
class GD0GameExternal106CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal107CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal107CreateInstance.h")
#include "GD0GameExternal107CreateInstance.h"
#else
class GD0GameExternal107CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal108CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal108CreateInstance.h")
#include "GD0GameExternal108CreateInstance.h"
#else
class GD0GameExternal108CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal109CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal109CreateInstance.h")
#include "GD0GameExternal109CreateInstance.h"
#else
class GD0GameExternal109CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal110CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal110CreateInstance.h")
#include "GD0GameExternal110CreateInstance.h"
#else
class GD0GameExternal110CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal111CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal111CreateInstance.h")
#include "GD0GameExternal111CreateInstance.h"
#else
class GD0GameExternal111CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal112CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal112CreateInstance.h")
#include "GD0GameExternal112CreateInstance.h"
#else
class GD0GameExternal112CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal113CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal113CreateInstance.h")
#include "GD0GameExternal113CreateInstance.h"
#else
class GD0GameExternal113CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal114CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal114CreateInstance.h")
#include "GD0GameExternal114CreateInstance.h"
#else
class GD0GameExternal114CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal115CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal115CreateInstance.h")
#include "GD0GameExternal115CreateInstance.h"
#else
class GD0GameExternal115CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal116CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal116CreateInstance.h")
#include "GD0GameExternal116CreateInstance.h"
#else
class GD0GameExternal116CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal117CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal117CreateInstance.h")
#include "GD0GameExternal117CreateInstance.h"
#else
class GD0GameExternal117CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal118CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal118CreateInstance.h")
#include "GD0GameExternal118CreateInstance.h"
#else
class GD0GameExternal118CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal119CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal119CreateInstance.h")
#include "GD0GameExternal119CreateInstance.h"
#else
class GD0GameExternal119CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal120CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal120CreateInstance.h")
#include "GD0GameExternal120CreateInstance.h"
#else
class GD0GameExternal120CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal121CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal121CreateInstance.h")
#include "GD0GameExternal121CreateInstance.h"
#else
class GD0GameExternal121CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal122CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal122CreateInstance.h")
#include "GD0GameExternal122CreateInstance.h"
#else
class GD0GameExternal122CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal123CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal123CreateInstance.h")
#include "GD0GameExternal123CreateInstance.h"
#else
class GD0GameExternal123CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal124CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal124CreateInstance.h")
#include "GD0GameExternal124CreateInstance.h"
#else
class GD0GameExternal124CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal125CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal125CreateInstance.h")
#include "GD0GameExternal125CreateInstance.h"
#else
class GD0GameExternal125CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal126CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal126CreateInstance.h")
#include "GD0GameExternal126CreateInstance.h"
#else
class GD0GameExternal126CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal127CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal127CreateInstance.h")
#include "GD0GameExternal127CreateInstance.h"
#else
class GD0GameExternal127CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal128CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal128CreateInstance.h")
#include "GD0GameExternal128CreateInstance.h"
#else
class GD0GameExternal128CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal129CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal129CreateInstance.h")
#include "GD0GameExternal129CreateInstance.h"
#else
class GD0GameExternal129CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal130CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal130CreateInstance.h")
#include "GD0GameExternal130CreateInstance.h"
#else
class GD0GameExternal130CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal131CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal131CreateInstance.h")
#include "GD0GameExternal131CreateInstance.h"
#else
class GD0GameExternal131CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal132CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal132CreateInstance.h")
#include "GD0GameExternal132CreateInstance.h"
#else
class GD0GameExternal132CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal133CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal133CreateInstance.h")
#include "GD0GameExternal133CreateInstance.h"
#else
class GD0GameExternal133CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal134CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal134CreateInstance.h")
#include "GD0GameExternal134CreateInstance.h"
#else
class GD0GameExternal134CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal135CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal135CreateInstance.h")
#include "GD0GameExternal135CreateInstance.h"
#else
class GD0GameExternal135CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal136CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal136CreateInstance.h")
#include "GD0GameExternal136CreateInstance.h"
#else
class GD0GameExternal136CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal137CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal137CreateInstance.h")
#include "GD0GameExternal137CreateInstance.h"
#else
class GD0GameExternal137CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal138CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal138CreateInstance.h")
#include "GD0GameExternal138CreateInstance.h"
#else
class GD0GameExternal138CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal139CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal139CreateInstance.h")
#include "GD0GameExternal139CreateInstance.h"
</xsl:text>
</xsl:template>

<xsl:template name="part36252">
<xsl:text>#else
class GD0GameExternal139CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal140CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal140CreateInstance.h")
#include "GD0GameExternal140CreateInstance.h"
#else
class GD0GameExternal140CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal141CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal141CreateInstance.h")
#include "GD0GameExternal141CreateInstance.h"
#else
class GD0GameExternal141CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal142CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal142CreateInstance.h")
#include "GD0GameExternal142CreateInstance.h"
#else
class GD0GameExternal142CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal143CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal143CreateInstance.h")
#include "GD0GameExternal143CreateInstance.h"
#else
class GD0GameExternal143CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal144CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal144CreateInstance.h")
#include "GD0GameExternal144CreateInstance.h"
#else
class GD0GameExternal144CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal145CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal145CreateInstance.h")
#include "GD0GameExternal145CreateInstance.h"
#else
class GD0GameExternal145CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal146CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal146CreateInstance.h")
#include "GD0GameExternal146CreateInstance.h"
#else
class GD0GameExternal146CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal147CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal147CreateInstance.h")
#include "GD0GameExternal147CreateInstance.h"
#else
class GD0GameExternal147CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal148CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal148CreateInstance.h")
#include "GD0GameExternal148CreateInstance.h"
#else
class GD0GameExternal148CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal149CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal149CreateInstance.h")
#include "GD0GameExternal149CreateInstance.h"
#else
class GD0GameExternal149CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal150CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal150CreateInstance.h")
#include "GD0GameExternal150CreateInstance.h"
#else
class GD0GameExternal150CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal151CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal151CreateInstance.h")
#include "GD0GameExternal151CreateInstance.h"
#else
class GD0GameExternal151CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal152CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal152CreateInstance.h")
#include "GD0GameExternal152CreateInstance.h"
#else
class GD0GameExternal152CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal153CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal153CreateInstance.h")
#include "GD0GameExternal153CreateInstance.h"
#else
class GD0GameExternal153CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal154CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal154CreateInstance.h")
#include "GD0GameExternal154CreateInstance.h"
#else
class GD0GameExternal154CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal155CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal155CreateInstance.h")
#include "GD0GameExternal155CreateInstance.h"
#else
class GD0GameExternal155CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal156CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal156CreateInstance.h")
#include "GD0GameExternal156CreateInstance.h"
#else
class GD0GameExternal156CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal157CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal157CreateInstance.h")
#include "GD0GameExternal157CreateInstance.h"
#else
class GD0GameExternal157CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal158CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal158CreateInstance.h")
#include "GD0GameExternal158CreateInstance.h"
#else
class GD0GameExternal158CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal159CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal159CreateInstance.h")
#include "GD0GameExternal159CreateInstance.h"
#else
class GD0GameExternal159CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal160CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal160CreateInstance.h")
#include "GD0GameExternal160CreateInstance.h"
#else
class GD0GameExternal160CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal161CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal161CreateInstance.h")
#include "GD0GameExternal161CreateInstance.h"
#else
class GD0GameExternal161CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal162CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal162CreateInstance.h")
#include "GD0GameExternal162CreateInstance.h"
#else
class GD0GameExternal162CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal163CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal163CreateInstance.h")
#include "GD0GameExternal163CreateInstance.h"
#else
class GD0GameExternal163CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal164CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal164CreateInstance.h")
#include "GD0GameExternal164CreateInstance.h"
#else
class GD0GameExternal164CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal165CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal165CreateInstance.h")
#include "GD0GameExternal165CreateInstance.h"
#else
class GD0GameExternal165CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal166CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal166CreateInstance.h")
#include "GD0GameExternal166CreateInstance.h"
#else
class GD0GameExternal166CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal167CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal167CreateInstance.h")
#include "GD0GameExternal167CreateInstance.h"
#else
class GD0GameExternal167CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal168CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal168CreateInstance.h")
#include "GD0GameExternal168CreateInstance.h"
#else
class GD0GameExternal168CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal169CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal169CreateInstance.h")
#include "GD0GameExternal169CreateInstance.h"
#else
class GD0GameExternal169CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal170CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal170CreateInstance.h")
#include "GD0GameExternal170CreateInstance.h"
#else
class GD0GameExternal170CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal171CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal171CreateInstance.h")
#include "GD0GameExternal171CreateInstance.h"
#else
class GD0GameExternal171CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal172CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal172CreateInstance.h")
#include "GD0GameExternal172CreateInstance.h"
#else
class GD0GameExternal172CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal173CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal173CreateInstance.h")
#include "GD0GameExternal173CreateInstance.h"
#else
class GD0GameExternal173CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal174CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal174CreateInstance.h")
#include "GD0GameExternal174CreateInstance.h"
#else
class GD0GameExternal174CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal175CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal175CreateInstance.h")
#include "GD0GameExternal175CreateInstance.h"
#else
class GD0GameExternal175CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal176CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal176CreateInstance.h")
#include "GD0GameExternal176CreateInstance.h"
#else
class GD0GameExternal176CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal177CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal177CreateInstance.h")
#include "GD0GameExternal177CreateInstance.h"
#else
class GD0GameExternal177CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal178CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal178CreateInstance.h")
#include "GD0GameExternal178CreateInstance.h"
#else
class GD0GameExternal178CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal179CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal179CreateInstance.h")
#include "GD0GameExternal179CreateInstance.h"
#else
class GD0GameExternal179CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal180CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal180CreateInstance.h")
#include "GD0GameExternal180CreateInstance.h"
#else
class GD0GameExternal180CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal181CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal181CreateInstance.h")
#include "GD0GameExternal181CreateInstance.h"
#else
class GD0GameExternal181CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal182CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal182CreateInstance.h")
#include "GD0GameExternal182CreateInstance.h"
#else
class GD0GameExternal182CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal183CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal183CreateInstance.h")
#include "GD0GameExternal183CreateInstance.h"
#else
class GD0GameExternal183CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal184CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal184CreateInstance.h")
#include "GD0GameExternal184CreateInstance.h"
#else
class GD0GameExternal184CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal185CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal185CreateInstance.h")
#include "GD0GameExternal185CreateInstance.h"
#else
class GD0GameExternal185CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal186CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal186CreateInstance.h")
#include "GD0GameExternal186CreateInstance.h"
#else
class GD0GameExternal186CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal187CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal187CreateInstance.h")
#include "GD0GameExternal187CreateInstance.h"
#else
class GD0GameExternal187CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal188CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal188CreateInstance.h")
#include "GD0GameExternal188CreateInstance.h"
</xsl:text>
</xsl:template>

<xsl:template name="part48328">
<xsl:text>#else
class GD0GameExternal188CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal189CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal189CreateInstance.h")
#include "GD0GameExternal189CreateInstance.h"
#else
class GD0GameExternal189CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal190CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal190CreateInstance.h")
#include "GD0GameExternal190CreateInstance.h"
#else
class GD0GameExternal190CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal191CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal191CreateInstance.h")
#include "GD0GameExternal191CreateInstance.h"
#else
class GD0GameExternal191CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal192CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal192CreateInstance.h")
#include "GD0GameExternal192CreateInstance.h"
#else
class GD0GameExternal192CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal193CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal193CreateInstance.h")
#include "GD0GameExternal193CreateInstance.h"
#else
class GD0GameExternal193CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal194CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal194CreateInstance.h")
#include "GD0GameExternal194CreateInstance.h"
#else
class GD0GameExternal194CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal195CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal195CreateInstance.h")
#include "GD0GameExternal195CreateInstance.h"
#else
class GD0GameExternal195CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal196CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal196CreateInstance.h")
#include "GD0GameExternal196CreateInstance.h"
#else
class GD0GameExternal196CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal197CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal197CreateInstance.h")
#include "GD0GameExternal197CreateInstance.h"
#else
class GD0GameExternal197CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal198CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal198CreateInstance.h")
#include "GD0GameExternal198CreateInstance.h"
#else
class GD0GameExternal198CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal199CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal199CreateInstance.h")
#include "GD0GameExternal199CreateInstance.h"
#else
class GD0GameExternal199CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal200CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal200CreateInstance.h")
#include "GD0GameExternal200CreateInstance.h"
#else
class GD0GameExternal200CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal201CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal201CreateInstance.h")
#include "GD0GameExternal201CreateInstance.h"
#else
class GD0GameExternal201CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal202CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal202CreateInstance.h")
#include "GD0GameExternal202CreateInstance.h"
#else
class GD0GameExternal202CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal203CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal203CreateInstance.h")
#include "GD0GameExternal203CreateInstance.h"
#else
class GD0GameExternal203CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal204CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal204CreateInstance.h")
#include "GD0GameExternal204CreateInstance.h"
#else
class GD0GameExternal204CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal205CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal205CreateInstance.h")
#include "GD0GameExternal205CreateInstance.h"
#else
class GD0GameExternal205CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal206CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal206CreateInstance.h")
#include "GD0GameExternal206CreateInstance.h"
#else
class GD0GameExternal206CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal207CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal207CreateInstance.h")
#include "GD0GameExternal207CreateInstance.h"
#else
class GD0GameExternal207CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal208CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal208CreateInstance.h")
#include "GD0GameExternal208CreateInstance.h"
#else
class GD0GameExternal208CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal209CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal209CreateInstance.h")
#include "GD0GameExternal209CreateInstance.h"
#else
class GD0GameExternal209CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal210CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal210CreateInstance.h")
#include "GD0GameExternal210CreateInstance.h"
#else
class GD0GameExternal210CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal211CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal211CreateInstance.h")
#include "GD0GameExternal211CreateInstance.h"
#else
class GD0GameExternal211CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal212CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal212CreateInstance.h")
#include "GD0GameExternal212CreateInstance.h"
#else
class GD0GameExternal212CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal213CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal213CreateInstance.h")
#include "GD0GameExternal213CreateInstance.h"
#else
class GD0GameExternal213CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal214CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal214CreateInstance.h")
#include "GD0GameExternal214CreateInstance.h"
#else
class GD0GameExternal214CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal215CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal215CreateInstance.h")
#include "GD0GameExternal215CreateInstance.h"
#else
class GD0GameExternal215CreateInstance;
#endif

                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        //LayoutExternalEvent name=</xsl:text><xsl:value-of select="translate(/game/layouts[1]/name,' ','')"/><xsl:text>
class GD0Game0ExternalLinkLayoutGDNode
            : public virtual Object
             {

    private: static Object* instance;

    public: static GD0Game0ExternalLinkLayoutGDNode* getInstance();

    /*protected*/ public: LogUtil* logUtil;

    private: CommonStrings* commonStrings;

    private: StringUtil* stringUtil;

    private: NullUtil* nullUtil;

    private: ArrayUtil* arrayUtil;

    private: GDUtil* gdUtil;

    private: GDGameGlobals* gameGlobals;

    private: GD0SpecialAnimationGlobals* globals;

    private: GD0GDObjectsFactory* gdObjectsFactory;

private: GD0Game0ExternalLinkLayoutGDNode();

    public: void init(GD0SpecialAnimationImageResources* imageResources, GD0SpecialAnimationGDResources* resources);

};

            


        #endif //ORG_ALLBINARY_GAME_CANVAS_GD0GAME0EXTERNALLINKLAYOUTGDNODE_H

        
        #if defined(JAVA_COMPLETE_TYPES) &amp;&amp; !defined(ORG_ALLBINARY_GAME_CANVAS_GD0GAME0EXTERNALLINKLAYOUTGDNODE_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_CANVAS_GD0GAME0EXTERNALLINKLAYOUTGDNODE_H_COMPLETE
        





#if __has_include(&lt;org/allbinary/game/layout/GDUtil.h&gt;)
#include &lt;org/allbinary/game/layout/GDUtil.h&gt;
#endif









#if __has_include(&lt;org/allbinary/game/layout/GDNode.h&gt;)
#include &lt;org/allbinary/game/layout/GDNode.h&gt;
#endif


#if __has_include(&lt;org/allbinary/string/CommonStrings.h&gt;)
#include &lt;org/allbinary/string/CommonStrings.h&gt;
#endif

#if __has_include(&lt;org/allbinary/logic/string/StringUtil.h&gt;)
#include &lt;org/allbinary/logic/string/StringUtil.h&gt;
#endif
#if __has_include(&lt;org/allbinary/logic/communication/log/LogUtil.h&gt;)
#include &lt;org/allbinary/logic/communication/log/LogUtil.h&gt;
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
#if __has_include("org/allbinary/game/canvas/GD0GDObjectsFactory.h")
#include "org/allbinary/game/canvas/GD0GDObjectsFactory.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0LayoutUtil.h")
#include "org/allbinary/game/canvas/GD0LayoutUtil.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0SpecialAnimationImageResources.h")
#include "org/allbinary/game/canvas/GD0SpecialAnimationImageResources.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0SpecialAnimationGDResources.h")
#include "org/allbinary/game/canvas/GD0SpecialAnimationGDResources.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal0CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal0CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal1CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal1CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal2CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal2CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal3CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal3CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal4CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal4CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal5CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal5CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal6CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal6CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal7CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal7CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal8CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal8CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal9CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal9CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal10CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal10CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal11CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal11CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal12CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal12CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal13CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal13CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal14CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal14CreateInstance.h"
</xsl:text>
</xsl:template>

<xsl:template name="part60442">
<xsl:text>#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal15CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal15CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal16CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal16CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal17CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal17CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal18CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal18CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal19CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal19CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal20CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal20CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal21CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal21CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal22CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal22CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal23CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal23CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal24CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal24CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal25CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal25CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal26CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal26CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal27CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal27CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal28CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal28CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal29CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal29CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal30CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal30CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal31CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal31CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal32CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal32CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal33CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal33CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal34CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal34CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal35CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal35CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal36CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal36CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal37CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal37CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal38CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal38CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal39CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal39CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal40CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal40CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal41CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal41CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal42CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal42CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal43CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal43CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal44CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal44CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal45CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal45CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal46CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal46CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal47CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal47CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal48CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal48CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal49CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal49CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal50CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal50CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal51CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal51CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal52CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal52CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal53CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal53CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal54CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal54CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal55CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal55CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal56CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal56CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal57CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal57CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal58CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal58CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal59CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal59CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal60CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal60CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal61CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal61CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal62CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal62CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal63CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal63CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal64CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal64CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal65CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal65CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal66CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal66CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal67CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal67CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal68CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal68CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal69CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal69CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal70CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal70CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal71CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal71CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal72CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal72CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal73CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal73CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal74CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal74CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal75CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal75CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal76CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal76CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal77CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal77CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal78CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal78CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal79CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal79CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal80CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal80CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal81CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal81CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal82CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal82CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal83CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal83CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal84CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal84CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal85CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal85CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal86CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal86CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal87CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal87CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal88CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal88CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal89CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal89CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal90CreateInstance.h")
</xsl:text>
</xsl:template>

<xsl:template name="part72526">
<xsl:text>#include "org/allbinary/game/canvas/GD0GameExternal90CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal91CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal91CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal92CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal92CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal93CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal93CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal94CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal94CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal95CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal95CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal96CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal96CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal97CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal97CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal98CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal98CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal99CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal99CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal100CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal100CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal101CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal101CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal102CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal102CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal103CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal103CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal104CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal104CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal105CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal105CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal106CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal106CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal107CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal107CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal108CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal108CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal109CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal109CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal110CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal110CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal111CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal111CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal112CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal112CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal113CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal113CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal114CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal114CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal115CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal115CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal116CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal116CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal117CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal117CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal118CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal118CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal119CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal119CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal120CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal120CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal121CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal121CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal122CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal122CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal123CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal123CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal124CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal124CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal125CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal125CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal126CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal126CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal127CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal127CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal128CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal128CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal129CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal129CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal130CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal130CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal131CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal131CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal132CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal132CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal133CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal133CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal134CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal134CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal135CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal135CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal136CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal136CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal137CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal137CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal138CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal138CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal139CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal139CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal140CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal140CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal141CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal141CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal142CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal142CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal143CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal143CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal144CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal144CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal145CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal145CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal146CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal146CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal147CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal147CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal148CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal148CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal149CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal149CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal150CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal150CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal151CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal151CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal152CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal152CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal153CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal153CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal154CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal154CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal155CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal155CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal156CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal156CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal157CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal157CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal158CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal158CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal159CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal159CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal160CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal160CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal161CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal161CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal162CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal162CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal163CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal163CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal164CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal164CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal165CreateInstance.h")
</xsl:text>
</xsl:template>

<xsl:template name="part84653">
<xsl:text>#include "org/allbinary/game/canvas/GD0GameExternal165CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal166CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal166CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal167CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal167CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal168CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal168CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal169CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal169CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal170CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal170CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal171CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal171CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal172CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal172CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal173CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal173CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal174CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal174CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal175CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal175CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal176CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal176CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal177CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal177CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal178CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal178CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal179CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal179CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal180CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal180CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal181CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal181CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal182CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal182CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal183CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal183CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal184CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal184CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal185CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal185CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal186CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal186CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal187CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal187CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal188CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal188CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal189CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal189CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal190CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal190CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal191CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal191CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal192CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal192CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal193CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal193CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal194CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal194CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal195CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal195CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal196CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal196CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal197CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal197CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal198CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal198CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal199CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal199CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal200CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal200CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal201CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal201CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal202CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal202CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal203CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal203CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal204CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal204CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal205CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal205CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal206CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal206CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal207CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal207CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal208CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal208CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal209CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal209CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal210CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal210CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal211CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal211CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal212CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal212CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal213CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal213CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal214CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal214CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal215CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal215CreateInstance.h"
#endif

        #endif
//@@ABSOURCE@@
/*externalLayouts - externalLayoutsGDNodes
        */
        
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_GD0GAME0EXTERNALLINKLAYOUTGDNODE_CPP
        #define ORG_ALLBINARY_GAME_CANVAS_GD0GAME0EXTERNALLINKLAYOUTGDNODE_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/canvas/GD0Game0ExternalLinkLayoutGDNode.h"
        
#include &lt;org/allbinary/graphics/form/MultipleScrollSelectionHorizontalForm.h&gt;
#include &lt;org/allbinary/graphics/form/ScrollCurrentSelectionForm.h&gt;
#include &lt;org/allbinary/graphics/form/ScrollSelectionForm.h&gt;
#include &lt;org/allbinary/game/init/GDGameStaticInitializerFactory.h&gt;
#include &lt;org/allbinary/game/layer/GDRotationBehavior.h&gt;
#include &lt;org/allbinary/game/layer/GDSoftJoystickAnimationBehavior.h&gt;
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

      
#include &lt;org/allbinary/game/layer/GDGameLayer.h&gt;

      
#include &lt;org/allbinary/game/layout/BaseGDNodeStats.h&gt;

      
#include &lt;org/allbinary/game/layout/GDNodeStatsFactory.h&gt;

      
#include &lt;org/allbinary/game/layout/GDNode.h&gt;

      
#include &lt;org/allbinary/game/layer/special/TempGameLayerUtil.h&gt;

      
#include &lt;org/allbinary/game/rand/MyRandomFactory.h&gt;

      
#include &lt;org/allbinary/string/CommonStrings.h&gt;

      
#include &lt;org/allbinary/string/CommonSeps.h&gt;

      
#include &lt;org/allbinary/logic/string/StringUtil.h&gt;

      
#include &lt;org/allbinary/logic/communication/log/LogUtil.h&gt;

      
#include &lt;org/allbinary/logic/NullUtil.h&gt;

      
#include &lt;org/allbinary/logic/string/StringMaker.h&gt;

      
#include &lt;org/allbinary/util/ArrayUtil.h&gt;

      
#include &lt;org/allbinary/util/BasicArrayList.h&gt;

      
#include &lt;org/allbinary/util/BasicArrayListD.h&gt;

      
#include &lt;org/allbinary/TsUtil.h&gt;

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if __has_include("org/allbinary/game/canvas/GDGameGlobals.h")
</xsl:text>
</xsl:template>

<xsl:template name="part96773">
<xsl:text>#include "org/allbinary/game/canvas/GDGameGlobals.h"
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
#if __has_include("org/allbinary/game/canvas/GD0LayoutUtil.h")
#include "org/allbinary/game/canvas/GD0LayoutUtil.h"
#elif __has_include("GD0LayoutUtil.h")
#include "GD0LayoutUtil.h"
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
#if __has_include("org/allbinary/game/canvas/GD0GameExternal0CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal0CreateInstance.h"
#elif __has_include("GD0GameExternal0CreateInstance.h")
#include "GD0GameExternal0CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal1CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal1CreateInstance.h"
#elif __has_include("GD0GameExternal1CreateInstance.h")
#include "GD0GameExternal1CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal2CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal2CreateInstance.h"
#elif __has_include("GD0GameExternal2CreateInstance.h")
#include "GD0GameExternal2CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal3CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal3CreateInstance.h"
#elif __has_include("GD0GameExternal3CreateInstance.h")
#include "GD0GameExternal3CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal4CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal4CreateInstance.h"
#elif __has_include("GD0GameExternal4CreateInstance.h")
#include "GD0GameExternal4CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal5CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal5CreateInstance.h"
#elif __has_include("GD0GameExternal5CreateInstance.h")
#include "GD0GameExternal5CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal6CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal6CreateInstance.h"
#elif __has_include("GD0GameExternal6CreateInstance.h")
#include "GD0GameExternal6CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal7CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal7CreateInstance.h"
#elif __has_include("GD0GameExternal7CreateInstance.h")
#include "GD0GameExternal7CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal8CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal8CreateInstance.h"
#elif __has_include("GD0GameExternal8CreateInstance.h")
#include "GD0GameExternal8CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal9CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal9CreateInstance.h"
#elif __has_include("GD0GameExternal9CreateInstance.h")
#include "GD0GameExternal9CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal10CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal10CreateInstance.h"
#elif __has_include("GD0GameExternal10CreateInstance.h")
#include "GD0GameExternal10CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal11CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal11CreateInstance.h"
#elif __has_include("GD0GameExternal11CreateInstance.h")
#include "GD0GameExternal11CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal12CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal12CreateInstance.h"
#elif __has_include("GD0GameExternal12CreateInstance.h")
#include "GD0GameExternal12CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal13CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal13CreateInstance.h"
#elif __has_include("GD0GameExternal13CreateInstance.h")
#include "GD0GameExternal13CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal14CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal14CreateInstance.h"
#elif __has_include("GD0GameExternal14CreateInstance.h")
#include "GD0GameExternal14CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal15CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal15CreateInstance.h"
#elif __has_include("GD0GameExternal15CreateInstance.h")
#include "GD0GameExternal15CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal16CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal16CreateInstance.h"
#elif __has_include("GD0GameExternal16CreateInstance.h")
#include "GD0GameExternal16CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal17CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal17CreateInstance.h"
#elif __has_include("GD0GameExternal17CreateInstance.h")
#include "GD0GameExternal17CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal18CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal18CreateInstance.h"
#elif __has_include("GD0GameExternal18CreateInstance.h")
#include "GD0GameExternal18CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal19CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal19CreateInstance.h"
#elif __has_include("GD0GameExternal19CreateInstance.h")
#include "GD0GameExternal19CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal20CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal20CreateInstance.h"
#elif __has_include("GD0GameExternal20CreateInstance.h")
#include "GD0GameExternal20CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal21CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal21CreateInstance.h"
#elif __has_include("GD0GameExternal21CreateInstance.h")
#include "GD0GameExternal21CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal22CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal22CreateInstance.h"
#elif __has_include("GD0GameExternal22CreateInstance.h")
#include "GD0GameExternal22CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal23CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal23CreateInstance.h"
#elif __has_include("GD0GameExternal23CreateInstance.h")
#include "GD0GameExternal23CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal24CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal24CreateInstance.h"
#elif __has_include("GD0GameExternal24CreateInstance.h")
#include "GD0GameExternal24CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal25CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal25CreateInstance.h"
#elif __has_include("GD0GameExternal25CreateInstance.h")
#include "GD0GameExternal25CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal26CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal26CreateInstance.h"
#elif __has_include("GD0GameExternal26CreateInstance.h")
#include "GD0GameExternal26CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal27CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal27CreateInstance.h"
#elif __has_include("GD0GameExternal27CreateInstance.h")
#include "GD0GameExternal27CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal28CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal28CreateInstance.h"
#elif __has_include("GD0GameExternal28CreateInstance.h")
#include "GD0GameExternal28CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal29CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal29CreateInstance.h"
#elif __has_include("GD0GameExternal29CreateInstance.h")
#include "GD0GameExternal29CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal30CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal30CreateInstance.h"
#elif __has_include("GD0GameExternal30CreateInstance.h")
#include "GD0GameExternal30CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal31CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal31CreateInstance.h"
#elif __has_include("GD0GameExternal31CreateInstance.h")
#include "GD0GameExternal31CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal32CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal32CreateInstance.h"
#elif __has_include("GD0GameExternal32CreateInstance.h")
#include "GD0GameExternal32CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal33CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal33CreateInstance.h"
#elif __has_include("GD0GameExternal33CreateInstance.h")
#include "GD0GameExternal33CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal34CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal34CreateInstance.h"
#elif __has_include("GD0GameExternal34CreateInstance.h")
#include "GD0GameExternal34CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal35CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal35CreateInstance.h"
#elif __has_include("GD0GameExternal35CreateInstance.h")
#include "GD0GameExternal35CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal36CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal36CreateInstance.h"
#elif __has_include("GD0GameExternal36CreateInstance.h")
#include "GD0GameExternal36CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal37CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal37CreateInstance.h"
#elif __has_include("GD0GameExternal37CreateInstance.h")
#include "GD0GameExternal37CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal38CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal38CreateInstance.h"
#elif __has_include("GD0GameExternal38CreateInstance.h")
#include "GD0GameExternal38CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal39CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal39CreateInstance.h"
#elif __has_include("GD0GameExternal39CreateInstance.h")
#include "GD0GameExternal39CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal40CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal40CreateInstance.h"
#elif __has_include("GD0GameExternal40CreateInstance.h")
#include "GD0GameExternal40CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal41CreateInstance.h")
</xsl:text>
</xsl:template>

<xsl:template name="part108881">
<xsl:text>#include "org/allbinary/game/canvas/GD0GameExternal41CreateInstance.h"
#elif __has_include("GD0GameExternal41CreateInstance.h")
#include "GD0GameExternal41CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal42CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal42CreateInstance.h"
#elif __has_include("GD0GameExternal42CreateInstance.h")
#include "GD0GameExternal42CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal43CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal43CreateInstance.h"
#elif __has_include("GD0GameExternal43CreateInstance.h")
#include "GD0GameExternal43CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal44CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal44CreateInstance.h"
#elif __has_include("GD0GameExternal44CreateInstance.h")
#include "GD0GameExternal44CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal45CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal45CreateInstance.h"
#elif __has_include("GD0GameExternal45CreateInstance.h")
#include "GD0GameExternal45CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal46CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal46CreateInstance.h"
#elif __has_include("GD0GameExternal46CreateInstance.h")
#include "GD0GameExternal46CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal47CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal47CreateInstance.h"
#elif __has_include("GD0GameExternal47CreateInstance.h")
#include "GD0GameExternal47CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal48CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal48CreateInstance.h"
#elif __has_include("GD0GameExternal48CreateInstance.h")
#include "GD0GameExternal48CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal49CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal49CreateInstance.h"
#elif __has_include("GD0GameExternal49CreateInstance.h")
#include "GD0GameExternal49CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal50CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal50CreateInstance.h"
#elif __has_include("GD0GameExternal50CreateInstance.h")
#include "GD0GameExternal50CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal51CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal51CreateInstance.h"
#elif __has_include("GD0GameExternal51CreateInstance.h")
#include "GD0GameExternal51CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal52CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal52CreateInstance.h"
#elif __has_include("GD0GameExternal52CreateInstance.h")
#include "GD0GameExternal52CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal53CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal53CreateInstance.h"
#elif __has_include("GD0GameExternal53CreateInstance.h")
#include "GD0GameExternal53CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal54CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal54CreateInstance.h"
#elif __has_include("GD0GameExternal54CreateInstance.h")
#include "GD0GameExternal54CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal55CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal55CreateInstance.h"
#elif __has_include("GD0GameExternal55CreateInstance.h")
#include "GD0GameExternal55CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal56CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal56CreateInstance.h"
#elif __has_include("GD0GameExternal56CreateInstance.h")
#include "GD0GameExternal56CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal57CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal57CreateInstance.h"
#elif __has_include("GD0GameExternal57CreateInstance.h")
#include "GD0GameExternal57CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal58CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal58CreateInstance.h"
#elif __has_include("GD0GameExternal58CreateInstance.h")
#include "GD0GameExternal58CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal59CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal59CreateInstance.h"
#elif __has_include("GD0GameExternal59CreateInstance.h")
#include "GD0GameExternal59CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal60CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal60CreateInstance.h"
#elif __has_include("GD0GameExternal60CreateInstance.h")
#include "GD0GameExternal60CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal61CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal61CreateInstance.h"
#elif __has_include("GD0GameExternal61CreateInstance.h")
#include "GD0GameExternal61CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal62CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal62CreateInstance.h"
#elif __has_include("GD0GameExternal62CreateInstance.h")
#include "GD0GameExternal62CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal63CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal63CreateInstance.h"
#elif __has_include("GD0GameExternal63CreateInstance.h")
#include "GD0GameExternal63CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal64CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal64CreateInstance.h"
#elif __has_include("GD0GameExternal64CreateInstance.h")
#include "GD0GameExternal64CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal65CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal65CreateInstance.h"
#elif __has_include("GD0GameExternal65CreateInstance.h")
#include "GD0GameExternal65CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal66CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal66CreateInstance.h"
#elif __has_include("GD0GameExternal66CreateInstance.h")
#include "GD0GameExternal66CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal67CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal67CreateInstance.h"
#elif __has_include("GD0GameExternal67CreateInstance.h")
#include "GD0GameExternal67CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal68CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal68CreateInstance.h"
#elif __has_include("GD0GameExternal68CreateInstance.h")
#include "GD0GameExternal68CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal69CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal69CreateInstance.h"
#elif __has_include("GD0GameExternal69CreateInstance.h")
#include "GD0GameExternal69CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal70CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal70CreateInstance.h"
#elif __has_include("GD0GameExternal70CreateInstance.h")
#include "GD0GameExternal70CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal71CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal71CreateInstance.h"
#elif __has_include("GD0GameExternal71CreateInstance.h")
#include "GD0GameExternal71CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal72CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal72CreateInstance.h"
#elif __has_include("GD0GameExternal72CreateInstance.h")
#include "GD0GameExternal72CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal73CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal73CreateInstance.h"
#elif __has_include("GD0GameExternal73CreateInstance.h")
#include "GD0GameExternal73CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal74CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal74CreateInstance.h"
#elif __has_include("GD0GameExternal74CreateInstance.h")
#include "GD0GameExternal74CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal75CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal75CreateInstance.h"
#elif __has_include("GD0GameExternal75CreateInstance.h")
#include "GD0GameExternal75CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal76CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal76CreateInstance.h"
#elif __has_include("GD0GameExternal76CreateInstance.h")
#include "GD0GameExternal76CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal77CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal77CreateInstance.h"
#elif __has_include("GD0GameExternal77CreateInstance.h")
#include "GD0GameExternal77CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal78CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal78CreateInstance.h"
#elif __has_include("GD0GameExternal78CreateInstance.h")
#include "GD0GameExternal78CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal79CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal79CreateInstance.h"
#elif __has_include("GD0GameExternal79CreateInstance.h")
#include "GD0GameExternal79CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal80CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal80CreateInstance.h"
#elif __has_include("GD0GameExternal80CreateInstance.h")
#include "GD0GameExternal80CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal81CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal81CreateInstance.h"
#elif __has_include("GD0GameExternal81CreateInstance.h")
#include "GD0GameExternal81CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal82CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal82CreateInstance.h"
#elif __has_include("GD0GameExternal82CreateInstance.h")
#include "GD0GameExternal82CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal83CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal83CreateInstance.h"
#elif __has_include("GD0GameExternal83CreateInstance.h")
#include "GD0GameExternal83CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal84CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal84CreateInstance.h"
#elif __has_include("GD0GameExternal84CreateInstance.h")
#include "GD0GameExternal84CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal85CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal85CreateInstance.h"
#elif __has_include("GD0GameExternal85CreateInstance.h")
#include "GD0GameExternal85CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal86CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal86CreateInstance.h"
#elif __has_include("GD0GameExternal86CreateInstance.h")
#include "GD0GameExternal86CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal87CreateInstance.h")
</xsl:text>
</xsl:template>

<xsl:template name="part120959">
<xsl:text>#include "org/allbinary/game/canvas/GD0GameExternal87CreateInstance.h"
#elif __has_include("GD0GameExternal87CreateInstance.h")
#include "GD0GameExternal87CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal88CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal88CreateInstance.h"
#elif __has_include("GD0GameExternal88CreateInstance.h")
#include "GD0GameExternal88CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal89CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal89CreateInstance.h"
#elif __has_include("GD0GameExternal89CreateInstance.h")
#include "GD0GameExternal89CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal90CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal90CreateInstance.h"
#elif __has_include("GD0GameExternal90CreateInstance.h")
#include "GD0GameExternal90CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal91CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal91CreateInstance.h"
#elif __has_include("GD0GameExternal91CreateInstance.h")
#include "GD0GameExternal91CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal92CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal92CreateInstance.h"
#elif __has_include("GD0GameExternal92CreateInstance.h")
#include "GD0GameExternal92CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal93CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal93CreateInstance.h"
#elif __has_include("GD0GameExternal93CreateInstance.h")
#include "GD0GameExternal93CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal94CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal94CreateInstance.h"
#elif __has_include("GD0GameExternal94CreateInstance.h")
#include "GD0GameExternal94CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal95CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal95CreateInstance.h"
#elif __has_include("GD0GameExternal95CreateInstance.h")
#include "GD0GameExternal95CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal96CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal96CreateInstance.h"
#elif __has_include("GD0GameExternal96CreateInstance.h")
#include "GD0GameExternal96CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal97CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal97CreateInstance.h"
#elif __has_include("GD0GameExternal97CreateInstance.h")
#include "GD0GameExternal97CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal98CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal98CreateInstance.h"
#elif __has_include("GD0GameExternal98CreateInstance.h")
#include "GD0GameExternal98CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal99CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal99CreateInstance.h"
#elif __has_include("GD0GameExternal99CreateInstance.h")
#include "GD0GameExternal99CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal100CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal100CreateInstance.h"
#elif __has_include("GD0GameExternal100CreateInstance.h")
#include "GD0GameExternal100CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal101CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal101CreateInstance.h"
#elif __has_include("GD0GameExternal101CreateInstance.h")
#include "GD0GameExternal101CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal102CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal102CreateInstance.h"
#elif __has_include("GD0GameExternal102CreateInstance.h")
#include "GD0GameExternal102CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal103CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal103CreateInstance.h"
#elif __has_include("GD0GameExternal103CreateInstance.h")
#include "GD0GameExternal103CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal104CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal104CreateInstance.h"
#elif __has_include("GD0GameExternal104CreateInstance.h")
#include "GD0GameExternal104CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal105CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal105CreateInstance.h"
#elif __has_include("GD0GameExternal105CreateInstance.h")
#include "GD0GameExternal105CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal106CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal106CreateInstance.h"
#elif __has_include("GD0GameExternal106CreateInstance.h")
#include "GD0GameExternal106CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal107CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal107CreateInstance.h"
#elif __has_include("GD0GameExternal107CreateInstance.h")
#include "GD0GameExternal107CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal108CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal108CreateInstance.h"
#elif __has_include("GD0GameExternal108CreateInstance.h")
#include "GD0GameExternal108CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal109CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal109CreateInstance.h"
#elif __has_include("GD0GameExternal109CreateInstance.h")
#include "GD0GameExternal109CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal110CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal110CreateInstance.h"
#elif __has_include("GD0GameExternal110CreateInstance.h")
#include "GD0GameExternal110CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal111CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal111CreateInstance.h"
#elif __has_include("GD0GameExternal111CreateInstance.h")
#include "GD0GameExternal111CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal112CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal112CreateInstance.h"
#elif __has_include("GD0GameExternal112CreateInstance.h")
#include "GD0GameExternal112CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal113CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal113CreateInstance.h"
#elif __has_include("GD0GameExternal113CreateInstance.h")
#include "GD0GameExternal113CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal114CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal114CreateInstance.h"
#elif __has_include("GD0GameExternal114CreateInstance.h")
#include "GD0GameExternal114CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal115CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal115CreateInstance.h"
#elif __has_include("GD0GameExternal115CreateInstance.h")
#include "GD0GameExternal115CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal116CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal116CreateInstance.h"
#elif __has_include("GD0GameExternal116CreateInstance.h")
#include "GD0GameExternal116CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal117CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal117CreateInstance.h"
#elif __has_include("GD0GameExternal117CreateInstance.h")
#include "GD0GameExternal117CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal118CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal118CreateInstance.h"
#elif __has_include("GD0GameExternal118CreateInstance.h")
#include "GD0GameExternal118CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal119CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal119CreateInstance.h"
#elif __has_include("GD0GameExternal119CreateInstance.h")
#include "GD0GameExternal119CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal120CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal120CreateInstance.h"
#elif __has_include("GD0GameExternal120CreateInstance.h")
#include "GD0GameExternal120CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal121CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal121CreateInstance.h"
#elif __has_include("GD0GameExternal121CreateInstance.h")
#include "GD0GameExternal121CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal122CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal122CreateInstance.h"
#elif __has_include("GD0GameExternal122CreateInstance.h")
#include "GD0GameExternal122CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal123CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal123CreateInstance.h"
#elif __has_include("GD0GameExternal123CreateInstance.h")
#include "GD0GameExternal123CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal124CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal124CreateInstance.h"
#elif __has_include("GD0GameExternal124CreateInstance.h")
#include "GD0GameExternal124CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal125CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal125CreateInstance.h"
#elif __has_include("GD0GameExternal125CreateInstance.h")
#include "GD0GameExternal125CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal126CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal126CreateInstance.h"
#elif __has_include("GD0GameExternal126CreateInstance.h")
#include "GD0GameExternal126CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal127CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal127CreateInstance.h"
#elif __has_include("GD0GameExternal127CreateInstance.h")
#include "GD0GameExternal127CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal128CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal128CreateInstance.h"
#elif __has_include("GD0GameExternal128CreateInstance.h")
#include "GD0GameExternal128CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal129CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal129CreateInstance.h"
#elif __has_include("GD0GameExternal129CreateInstance.h")
#include "GD0GameExternal129CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal130CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal130CreateInstance.h"
#elif __has_include("GD0GameExternal130CreateInstance.h")
#include "GD0GameExternal130CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal131CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal131CreateInstance.h"
#elif __has_include("GD0GameExternal131CreateInstance.h")
#include "GD0GameExternal131CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal132CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal132CreateInstance.h"
#elif __has_include("GD0GameExternal132CreateInstance.h")
</xsl:text>
</xsl:template>

<xsl:template name="part133035">
<xsl:text>#include "GD0GameExternal132CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal133CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal133CreateInstance.h"
#elif __has_include("GD0GameExternal133CreateInstance.h")
#include "GD0GameExternal133CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal134CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal134CreateInstance.h"
#elif __has_include("GD0GameExternal134CreateInstance.h")
#include "GD0GameExternal134CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal135CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal135CreateInstance.h"
#elif __has_include("GD0GameExternal135CreateInstance.h")
#include "GD0GameExternal135CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal136CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal136CreateInstance.h"
#elif __has_include("GD0GameExternal136CreateInstance.h")
#include "GD0GameExternal136CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal137CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal137CreateInstance.h"
#elif __has_include("GD0GameExternal137CreateInstance.h")
#include "GD0GameExternal137CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal138CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal138CreateInstance.h"
#elif __has_include("GD0GameExternal138CreateInstance.h")
#include "GD0GameExternal138CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal139CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal139CreateInstance.h"
#elif __has_include("GD0GameExternal139CreateInstance.h")
#include "GD0GameExternal139CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal140CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal140CreateInstance.h"
#elif __has_include("GD0GameExternal140CreateInstance.h")
#include "GD0GameExternal140CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal141CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal141CreateInstance.h"
#elif __has_include("GD0GameExternal141CreateInstance.h")
#include "GD0GameExternal141CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal142CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal142CreateInstance.h"
#elif __has_include("GD0GameExternal142CreateInstance.h")
#include "GD0GameExternal142CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal143CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal143CreateInstance.h"
#elif __has_include("GD0GameExternal143CreateInstance.h")
#include "GD0GameExternal143CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal144CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal144CreateInstance.h"
#elif __has_include("GD0GameExternal144CreateInstance.h")
#include "GD0GameExternal144CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal145CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal145CreateInstance.h"
#elif __has_include("GD0GameExternal145CreateInstance.h")
#include "GD0GameExternal145CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal146CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal146CreateInstance.h"
#elif __has_include("GD0GameExternal146CreateInstance.h")
#include "GD0GameExternal146CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal147CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal147CreateInstance.h"
#elif __has_include("GD0GameExternal147CreateInstance.h")
#include "GD0GameExternal147CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal148CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal148CreateInstance.h"
#elif __has_include("GD0GameExternal148CreateInstance.h")
#include "GD0GameExternal148CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal149CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal149CreateInstance.h"
#elif __has_include("GD0GameExternal149CreateInstance.h")
#include "GD0GameExternal149CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal150CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal150CreateInstance.h"
#elif __has_include("GD0GameExternal150CreateInstance.h")
#include "GD0GameExternal150CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal151CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal151CreateInstance.h"
#elif __has_include("GD0GameExternal151CreateInstance.h")
#include "GD0GameExternal151CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal152CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal152CreateInstance.h"
#elif __has_include("GD0GameExternal152CreateInstance.h")
#include "GD0GameExternal152CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal153CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal153CreateInstance.h"
#elif __has_include("GD0GameExternal153CreateInstance.h")
#include "GD0GameExternal153CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal154CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal154CreateInstance.h"
#elif __has_include("GD0GameExternal154CreateInstance.h")
#include "GD0GameExternal154CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal155CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal155CreateInstance.h"
#elif __has_include("GD0GameExternal155CreateInstance.h")
#include "GD0GameExternal155CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal156CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal156CreateInstance.h"
#elif __has_include("GD0GameExternal156CreateInstance.h")
#include "GD0GameExternal156CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal157CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal157CreateInstance.h"
#elif __has_include("GD0GameExternal157CreateInstance.h")
#include "GD0GameExternal157CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal158CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal158CreateInstance.h"
#elif __has_include("GD0GameExternal158CreateInstance.h")
#include "GD0GameExternal158CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal159CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal159CreateInstance.h"
#elif __has_include("GD0GameExternal159CreateInstance.h")
#include "GD0GameExternal159CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal160CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal160CreateInstance.h"
#elif __has_include("GD0GameExternal160CreateInstance.h")
#include "GD0GameExternal160CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal161CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal161CreateInstance.h"
#elif __has_include("GD0GameExternal161CreateInstance.h")
#include "GD0GameExternal161CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal162CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal162CreateInstance.h"
#elif __has_include("GD0GameExternal162CreateInstance.h")
#include "GD0GameExternal162CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal163CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal163CreateInstance.h"
#elif __has_include("GD0GameExternal163CreateInstance.h")
#include "GD0GameExternal163CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal164CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal164CreateInstance.h"
#elif __has_include("GD0GameExternal164CreateInstance.h")
#include "GD0GameExternal164CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal165CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal165CreateInstance.h"
#elif __has_include("GD0GameExternal165CreateInstance.h")
#include "GD0GameExternal165CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal166CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal166CreateInstance.h"
#elif __has_include("GD0GameExternal166CreateInstance.h")
#include "GD0GameExternal166CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal167CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal167CreateInstance.h"
#elif __has_include("GD0GameExternal167CreateInstance.h")
#include "GD0GameExternal167CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal168CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal168CreateInstance.h"
#elif __has_include("GD0GameExternal168CreateInstance.h")
#include "GD0GameExternal168CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal169CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal169CreateInstance.h"
#elif __has_include("GD0GameExternal169CreateInstance.h")
#include "GD0GameExternal169CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal170CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal170CreateInstance.h"
#elif __has_include("GD0GameExternal170CreateInstance.h")
#include "GD0GameExternal170CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal171CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal171CreateInstance.h"
#elif __has_include("GD0GameExternal171CreateInstance.h")
#include "GD0GameExternal171CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal172CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal172CreateInstance.h"
#elif __has_include("GD0GameExternal172CreateInstance.h")
#include "GD0GameExternal172CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal173CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal173CreateInstance.h"
#elif __has_include("GD0GameExternal173CreateInstance.h")
#include "GD0GameExternal173CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal174CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal174CreateInstance.h"
#elif __has_include("GD0GameExternal174CreateInstance.h")
#include "GD0GameExternal174CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal175CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal175CreateInstance.h"
#elif __has_include("GD0GameExternal175CreateInstance.h")
#include "GD0GameExternal175CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal176CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal176CreateInstance.h"
#elif __has_include("GD0GameExternal176CreateInstance.h")
#include "GD0GameExternal176CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal177CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal177CreateInstance.h"
#elif __has_include("GD0GameExternal177CreateInstance.h")
#include "GD0GameExternal177CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal178CreateInstance.h")
</xsl:text>
</xsl:template>

<xsl:template name="part145167">
<xsl:text>#include "org/allbinary/game/canvas/GD0GameExternal178CreateInstance.h"
#elif __has_include("GD0GameExternal178CreateInstance.h")
#include "GD0GameExternal178CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal179CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal179CreateInstance.h"
#elif __has_include("GD0GameExternal179CreateInstance.h")
#include "GD0GameExternal179CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal180CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal180CreateInstance.h"
#elif __has_include("GD0GameExternal180CreateInstance.h")
#include "GD0GameExternal180CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal181CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal181CreateInstance.h"
#elif __has_include("GD0GameExternal181CreateInstance.h")
#include "GD0GameExternal181CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal182CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal182CreateInstance.h"
#elif __has_include("GD0GameExternal182CreateInstance.h")
#include "GD0GameExternal182CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal183CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal183CreateInstance.h"
#elif __has_include("GD0GameExternal183CreateInstance.h")
#include "GD0GameExternal183CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal184CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal184CreateInstance.h"
#elif __has_include("GD0GameExternal184CreateInstance.h")
#include "GD0GameExternal184CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal185CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal185CreateInstance.h"
#elif __has_include("GD0GameExternal185CreateInstance.h")
#include "GD0GameExternal185CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal186CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal186CreateInstance.h"
#elif __has_include("GD0GameExternal186CreateInstance.h")
#include "GD0GameExternal186CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal187CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal187CreateInstance.h"
#elif __has_include("GD0GameExternal187CreateInstance.h")
#include "GD0GameExternal187CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal188CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal188CreateInstance.h"
#elif __has_include("GD0GameExternal188CreateInstance.h")
#include "GD0GameExternal188CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal189CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal189CreateInstance.h"
#elif __has_include("GD0GameExternal189CreateInstance.h")
#include "GD0GameExternal189CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal190CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal190CreateInstance.h"
#elif __has_include("GD0GameExternal190CreateInstance.h")
#include "GD0GameExternal190CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal191CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal191CreateInstance.h"
#elif __has_include("GD0GameExternal191CreateInstance.h")
#include "GD0GameExternal191CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal192CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal192CreateInstance.h"
#elif __has_include("GD0GameExternal192CreateInstance.h")
#include "GD0GameExternal192CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal193CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal193CreateInstance.h"
#elif __has_include("GD0GameExternal193CreateInstance.h")
#include "GD0GameExternal193CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal194CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal194CreateInstance.h"
#elif __has_include("GD0GameExternal194CreateInstance.h")
#include "GD0GameExternal194CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal195CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal195CreateInstance.h"
#elif __has_include("GD0GameExternal195CreateInstance.h")
#include "GD0GameExternal195CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal196CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal196CreateInstance.h"
#elif __has_include("GD0GameExternal196CreateInstance.h")
#include "GD0GameExternal196CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal197CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal197CreateInstance.h"
#elif __has_include("GD0GameExternal197CreateInstance.h")
#include "GD0GameExternal197CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal198CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal198CreateInstance.h"
#elif __has_include("GD0GameExternal198CreateInstance.h")
#include "GD0GameExternal198CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal199CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal199CreateInstance.h"
#elif __has_include("GD0GameExternal199CreateInstance.h")
#include "GD0GameExternal199CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal200CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal200CreateInstance.h"
#elif __has_include("GD0GameExternal200CreateInstance.h")
#include "GD0GameExternal200CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal201CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal201CreateInstance.h"
#elif __has_include("GD0GameExternal201CreateInstance.h")
#include "GD0GameExternal201CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal202CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal202CreateInstance.h"
#elif __has_include("GD0GameExternal202CreateInstance.h")
#include "GD0GameExternal202CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal203CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal203CreateInstance.h"
#elif __has_include("GD0GameExternal203CreateInstance.h")
#include "GD0GameExternal203CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal204CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal204CreateInstance.h"
#elif __has_include("GD0GameExternal204CreateInstance.h")
#include "GD0GameExternal204CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal205CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal205CreateInstance.h"
#elif __has_include("GD0GameExternal205CreateInstance.h")
#include "GD0GameExternal205CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal206CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal206CreateInstance.h"
#elif __has_include("GD0GameExternal206CreateInstance.h")
#include "GD0GameExternal206CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal207CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal207CreateInstance.h"
#elif __has_include("GD0GameExternal207CreateInstance.h")
#include "GD0GameExternal207CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal208CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal208CreateInstance.h"
#elif __has_include("GD0GameExternal208CreateInstance.h")
#include "GD0GameExternal208CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal209CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal209CreateInstance.h"
#elif __has_include("GD0GameExternal209CreateInstance.h")
#include "GD0GameExternal209CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal210CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal210CreateInstance.h"
#elif __has_include("GD0GameExternal210CreateInstance.h")
#include "GD0GameExternal210CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal211CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal211CreateInstance.h"
#elif __has_include("GD0GameExternal211CreateInstance.h")
#include "GD0GameExternal211CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal212CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal212CreateInstance.h"
#elif __has_include("GD0GameExternal212CreateInstance.h")
#include "GD0GameExternal212CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal213CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal213CreateInstance.h"
#elif __has_include("GD0GameExternal213CreateInstance.h")
#include "GD0GameExternal213CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal214CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal214CreateInstance.h"
#elif __has_include("GD0GameExternal214CreateInstance.h")
#include "GD0GameExternal214CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal215CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal215CreateInstance.h"
#elif __has_include("GD0GameExternal215CreateInstance.h")
#include "GD0GameExternal215CreateInstance.h"
#endif
//LayoutExternalEvent name=</xsl:text><xsl:value-of select="translate(/game/layouts[1]/name,' ','')"/><xsl:text>
decltype(GD0Game0ExternalLinkLayoutGDNode::instance) GD0Game0ExternalLinkLayoutGDNode::instance = NullUtil::getInstance()-&gt;NULL_OBJECT;

    auto GD0Game0ExternalLinkLayoutGDNode::getInstance() -&gt; GD0Game0ExternalLinkLayoutGDNode* { static std::unique_ptr&lt;GD0Game0ExternalLinkLayoutGDNode&gt; value(new GD0Game0ExternalLinkLayoutGDNode()); return value.get(); }


GD0Game0ExternalLinkLayoutGDNode::GD0Game0ExternalLinkLayoutGDNode() : logUtil(LogUtil::getInstance()), commonStrings(CommonStrings::getInstance()), stringUtil(StringUtil::getInstance()), nullUtil(NullUtil::getInstance()), arrayUtil(ArrayUtil::getInstance()), gdUtil(GDUtil::getInstance()), gameGlobals(GDGameGlobals::getInstance()), globals(GD0SpecialAnimationGlobals::getInstance()), gdObjectsFactory(GD0GDObjectsFactory::getInstance()){
}


    auto GD0Game0ExternalLinkLayoutGDNode::init(GD0SpecialAnimationImageResources* imageResources, GD0SpecialAnimationGDResources* resources) -&gt; void{

        try {
            this-&gt;logUtil-&gt;putF(this-&gt;commonStrings-&gt;START, this, this-&gt;commonStrings-&gt;CONSTRUCTOR);
    

    float scale = GD0LayoutUtil::getInstance()-&gt;scale;;
    

    int32_t scaleLayout = 1;;
    

    float scaleTouchButtons = 1.0;;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_106] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("106");
                    

                                    }
                                

    GDNode* NODE_106 = [&amp;]() {
    static thread_local GD0Game0ExternalLinkLayoutGDNode* anonymousOuter0 = nullptr;
    anonymousOuter0 = this;
    class Anonymous0 : public GDNode {
    public:
    using GDNode::GDNode;
</xsl:text>
</xsl:template>

<xsl:template name="part157253">
<xsl:text>    GD0Game0ExternalLinkLayoutGDNode* outer = anonymousOuter0;

    GD0SpecialAnimationImageResources* imageResources = GD0SpecialAnimationImageResources::getInstance();
    GD0SpecialAnimationGDResources* resources = GD0SpecialAnimationGDResources::getInstance();
    const std::string EVENT_AS_STRING_106 = "Event - nodeId=N65642 - 106 position=1 totalRecursions=-1 type= disable=";
                //@Throws(Exception.constructor)
            
    public: bool process(){
this-&gt;logUtil-&gt;putF(JavaString::valueOf(this-&gt;EVENT_AS_STRING_106) +JavaString::valueOf("LandscapeBases"), this, this-&gt;commonStrings-&gt;PROCESS);
    
GD0GameExternal0CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal1CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal2CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal3CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal4CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal5CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal6CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal7CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal8CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal9CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal10CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal11CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal12CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal13CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal14CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal15CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal16CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal17CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal18CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal19CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal20CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal21CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal22CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal23CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal24CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal25CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal26CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal27CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal28CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal29CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal30CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal31CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal32CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal33CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal34CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal35CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal36CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal37CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal38CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal39CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal40CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal41CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal42CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal43CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal44CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal45CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal46CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal47CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal48CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal49CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal50CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal51CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal52CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal53CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal54CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal55CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal56CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal57CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal58CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal59CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal60CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal61CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal62CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal63CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal64CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal65CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal66CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal67CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal68CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal69CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal70CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal71CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal72CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal73CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal74CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal75CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal76CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal77CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal78CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal79CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal80CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal81CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal82CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal83CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal84CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal85CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal86CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal87CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal88CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal89CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal90CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal91CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal92CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal93CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal94CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal95CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal96CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal97CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal98CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal99CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal100CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal101CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal102CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal103CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal104CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal105CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal106CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
</xsl:text>
</xsl:template>

<xsl:template name="part169405">
<xsl:text>    
GD0GameExternal107CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal108CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal109CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal110CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal111CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal112CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal113CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal114CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal115CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal116CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal117CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal118CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal119CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal120CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal121CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal122CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal123CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal124CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal125CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal126CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal127CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal128CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal129CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal130CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal131CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal132CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal133CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal134CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal135CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal136CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal137CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal138CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal139CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal140CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal141CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal142CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal143CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal144CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal145CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal146CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal147CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal148CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal149CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal150CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal151CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal152CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal153CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal154CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal155CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal156CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal157CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal158CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal159CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal160CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal161CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal162CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal163CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal164CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal165CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal166CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal167CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal168CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal169CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal170CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal171CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal172CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal173CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal174CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal175CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal176CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal177CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal178CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal179CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal180CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal181CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal182CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal183CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal184CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal185CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal186CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal187CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal188CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal189CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal190CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal191CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal192CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal193CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal194CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal195CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal196CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal197CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal198CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal199CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal200CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal201CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal202CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal203CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal204CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal205CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal206CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal207CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal208CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal209CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal210CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal211CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal212CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal213CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal214CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal215CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}

    };
    return new Anonymous0(106);
</xsl:text>
</xsl:template>

<xsl:template name="part181494">
<xsl:text>}();;
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_106]= NODE_106;
    
this-&gt;globals-&gt;LandscapeBasesGDNode= NODE_106;
    
this-&gt;logUtil-&gt;putF(this-&gt;commonStrings-&gt;END, this, this-&gt;commonStrings-&gt;CONSTRUCTOR);
    

                //: 
} catch(Exception&amp; e) 
            {
this-&gt;logUtil-&gt;put(this-&gt;commonStrings-&gt;EXCEPTION, this, this-&gt;commonStrings-&gt;CONSTRUCTOR, &amp;e);
    
}

}




        #endif //ORG_ALLBINARY_GAME_CANVAS_GD0GAME0EXTERNALLINKLAYOUTGDNODE_CPP</xsl:text>
</xsl:template>

<xsl:template name="part182105">
<xsl:text>/*externalLayouts - externalLayoutsGDNodes
        */
        
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_GD0GAME1EXTERNALLINKLAYOUTGDNODE_H
        #define ORG_ALLBINARY_GAME_CANVAS_GD0GAME1EXTERNALLINKLAYOUTGDNODE_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include &lt;cstdint&gt;
            #include &lt;memory&gt;
            #include &lt;string&gt;
            #include "java/lang/String.h"
        
            #include "java/lang/Object.h"
        
            #include "java/lang/Exception.h"
        
            #include "java/lang/RuntimeException.h"
        






class GDUtil;









class GDNode;


class CommonStrings;

class StringUtil;
class LogUtil;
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
#if !__has_include("org/allbinary/game/canvas/GD0GDObjectsFactory.h") &amp;&amp; __has_include("GD0GDObjectsFactory.h")
#include "GD0GDObjectsFactory.h"
#else
class GD0GDObjectsFactory;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0LayoutUtil.h") &amp;&amp; __has_include("GD0LayoutUtil.h")
#include "GD0LayoutUtil.h"
#else
class GD0LayoutUtil;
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
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal0CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal0CreateInstance.h")
#include "GD0GameExternal0CreateInstance.h"
#else
class GD0GameExternal0CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal1CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal1CreateInstance.h")
#include "GD0GameExternal1CreateInstance.h"
#else
class GD0GameExternal1CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal2CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal2CreateInstance.h")
#include "GD0GameExternal2CreateInstance.h"
#else
class GD0GameExternal2CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal3CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal3CreateInstance.h")
#include "GD0GameExternal3CreateInstance.h"
#else
class GD0GameExternal3CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal4CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal4CreateInstance.h")
#include "GD0GameExternal4CreateInstance.h"
#else
class GD0GameExternal4CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal5CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal5CreateInstance.h")
#include "GD0GameExternal5CreateInstance.h"
#else
class GD0GameExternal5CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal6CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal6CreateInstance.h")
#include "GD0GameExternal6CreateInstance.h"
#else
class GD0GameExternal6CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal7CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal7CreateInstance.h")
#include "GD0GameExternal7CreateInstance.h"
#else
class GD0GameExternal7CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal8CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal8CreateInstance.h")
#include "GD0GameExternal8CreateInstance.h"
#else
class GD0GameExternal8CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal9CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal9CreateInstance.h")
#include "GD0GameExternal9CreateInstance.h"
#else
class GD0GameExternal9CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal10CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal10CreateInstance.h")
#include "GD0GameExternal10CreateInstance.h"
#else
class GD0GameExternal10CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal11CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal11CreateInstance.h")
#include "GD0GameExternal11CreateInstance.h"
#else
class GD0GameExternal11CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal12CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal12CreateInstance.h")
#include "GD0GameExternal12CreateInstance.h"
#else
class GD0GameExternal12CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal13CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal13CreateInstance.h")
#include "GD0GameExternal13CreateInstance.h"
#else
class GD0GameExternal13CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal14CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal14CreateInstance.h")
#include "GD0GameExternal14CreateInstance.h"
#else
class GD0GameExternal14CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal15CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal15CreateInstance.h")
#include "GD0GameExternal15CreateInstance.h"
#else
class GD0GameExternal15CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal16CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal16CreateInstance.h")
#include "GD0GameExternal16CreateInstance.h"
#else
class GD0GameExternal16CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal17CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal17CreateInstance.h")
#include "GD0GameExternal17CreateInstance.h"
#else
class GD0GameExternal17CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal18CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal18CreateInstance.h")
#include "GD0GameExternal18CreateInstance.h"
#else
class GD0GameExternal18CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal19CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal19CreateInstance.h")
#include "GD0GameExternal19CreateInstance.h"
#else
class GD0GameExternal19CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal20CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal20CreateInstance.h")
#include "GD0GameExternal20CreateInstance.h"
#else
class GD0GameExternal20CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal21CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal21CreateInstance.h")
#include "GD0GameExternal21CreateInstance.h"
#else
class GD0GameExternal21CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal22CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal22CreateInstance.h")
#include "GD0GameExternal22CreateInstance.h"
#else
class GD0GameExternal22CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal23CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal23CreateInstance.h")
#include "GD0GameExternal23CreateInstance.h"
#else
class GD0GameExternal23CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal24CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal24CreateInstance.h")
#include "GD0GameExternal24CreateInstance.h"
#else
class GD0GameExternal24CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal25CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal25CreateInstance.h")
#include "GD0GameExternal25CreateInstance.h"
#else
class GD0GameExternal25CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal26CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal26CreateInstance.h")
#include "GD0GameExternal26CreateInstance.h"
#else
class GD0GameExternal26CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal27CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal27CreateInstance.h")
#include "GD0GameExternal27CreateInstance.h"
#else
class GD0GameExternal27CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal28CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal28CreateInstance.h")
#include "GD0GameExternal28CreateInstance.h"
#else
class GD0GameExternal28CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal29CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal29CreateInstance.h")
#include "GD0GameExternal29CreateInstance.h"
#else
class GD0GameExternal29CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal30CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal30CreateInstance.h")
#include "GD0GameExternal30CreateInstance.h"
#else
class GD0GameExternal30CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal31CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal31CreateInstance.h")
#include "GD0GameExternal31CreateInstance.h"
#else
class GD0GameExternal31CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal32CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal32CreateInstance.h")
#include "GD0GameExternal32CreateInstance.h"
#else
class GD0GameExternal32CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal33CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal33CreateInstance.h")
#include "GD0GameExternal33CreateInstance.h"
#else
class GD0GameExternal33CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal34CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal34CreateInstance.h")
#include "GD0GameExternal34CreateInstance.h"
#else
class GD0GameExternal34CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal35CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal35CreateInstance.h")
#include "GD0GameExternal35CreateInstance.h"
#else
class GD0GameExternal35CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal36CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal36CreateInstance.h")
#include "GD0GameExternal36CreateInstance.h"
#else
class GD0GameExternal36CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal37CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal37CreateInstance.h")
#include "GD0GameExternal37CreateInstance.h"
#else
class GD0GameExternal37CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal38CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal38CreateInstance.h")
#include "GD0GameExternal38CreateInstance.h"
#else
class GD0GameExternal38CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal39CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal39CreateInstance.h")
#include "GD0GameExternal39CreateInstance.h"
#else
class GD0GameExternal39CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal40CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal40CreateInstance.h")
#include "GD0GameExternal40CreateInstance.h"
</xsl:text>
</xsl:template>

<xsl:template name="part194202">
<xsl:text>#else
class GD0GameExternal40CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal41CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal41CreateInstance.h")
#include "GD0GameExternal41CreateInstance.h"
#else
class GD0GameExternal41CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal42CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal42CreateInstance.h")
#include "GD0GameExternal42CreateInstance.h"
#else
class GD0GameExternal42CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal43CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal43CreateInstance.h")
#include "GD0GameExternal43CreateInstance.h"
#else
class GD0GameExternal43CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal44CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal44CreateInstance.h")
#include "GD0GameExternal44CreateInstance.h"
#else
class GD0GameExternal44CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal45CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal45CreateInstance.h")
#include "GD0GameExternal45CreateInstance.h"
#else
class GD0GameExternal45CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal46CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal46CreateInstance.h")
#include "GD0GameExternal46CreateInstance.h"
#else
class GD0GameExternal46CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal47CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal47CreateInstance.h")
#include "GD0GameExternal47CreateInstance.h"
#else
class GD0GameExternal47CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal48CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal48CreateInstance.h")
#include "GD0GameExternal48CreateInstance.h"
#else
class GD0GameExternal48CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal49CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal49CreateInstance.h")
#include "GD0GameExternal49CreateInstance.h"
#else
class GD0GameExternal49CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal50CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal50CreateInstance.h")
#include "GD0GameExternal50CreateInstance.h"
#else
class GD0GameExternal50CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal51CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal51CreateInstance.h")
#include "GD0GameExternal51CreateInstance.h"
#else
class GD0GameExternal51CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal52CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal52CreateInstance.h")
#include "GD0GameExternal52CreateInstance.h"
#else
class GD0GameExternal52CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal53CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal53CreateInstance.h")
#include "GD0GameExternal53CreateInstance.h"
#else
class GD0GameExternal53CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal54CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal54CreateInstance.h")
#include "GD0GameExternal54CreateInstance.h"
#else
class GD0GameExternal54CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal55CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal55CreateInstance.h")
#include "GD0GameExternal55CreateInstance.h"
#else
class GD0GameExternal55CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal56CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal56CreateInstance.h")
#include "GD0GameExternal56CreateInstance.h"
#else
class GD0GameExternal56CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal57CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal57CreateInstance.h")
#include "GD0GameExternal57CreateInstance.h"
#else
class GD0GameExternal57CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal58CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal58CreateInstance.h")
#include "GD0GameExternal58CreateInstance.h"
#else
class GD0GameExternal58CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal59CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal59CreateInstance.h")
#include "GD0GameExternal59CreateInstance.h"
#else
class GD0GameExternal59CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal60CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal60CreateInstance.h")
#include "GD0GameExternal60CreateInstance.h"
#else
class GD0GameExternal60CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal61CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal61CreateInstance.h")
#include "GD0GameExternal61CreateInstance.h"
#else
class GD0GameExternal61CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal62CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal62CreateInstance.h")
#include "GD0GameExternal62CreateInstance.h"
#else
class GD0GameExternal62CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal63CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal63CreateInstance.h")
#include "GD0GameExternal63CreateInstance.h"
#else
class GD0GameExternal63CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal64CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal64CreateInstance.h")
#include "GD0GameExternal64CreateInstance.h"
#else
class GD0GameExternal64CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal65CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal65CreateInstance.h")
#include "GD0GameExternal65CreateInstance.h"
#else
class GD0GameExternal65CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal66CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal66CreateInstance.h")
#include "GD0GameExternal66CreateInstance.h"
#else
class GD0GameExternal66CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal67CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal67CreateInstance.h")
#include "GD0GameExternal67CreateInstance.h"
#else
class GD0GameExternal67CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal68CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal68CreateInstance.h")
#include "GD0GameExternal68CreateInstance.h"
#else
class GD0GameExternal68CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal69CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal69CreateInstance.h")
#include "GD0GameExternal69CreateInstance.h"
#else
class GD0GameExternal69CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal70CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal70CreateInstance.h")
#include "GD0GameExternal70CreateInstance.h"
#else
class GD0GameExternal70CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal71CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal71CreateInstance.h")
#include "GD0GameExternal71CreateInstance.h"
#else
class GD0GameExternal71CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal72CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal72CreateInstance.h")
#include "GD0GameExternal72CreateInstance.h"
#else
class GD0GameExternal72CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal73CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal73CreateInstance.h")
#include "GD0GameExternal73CreateInstance.h"
#else
class GD0GameExternal73CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal74CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal74CreateInstance.h")
#include "GD0GameExternal74CreateInstance.h"
#else
class GD0GameExternal74CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal75CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal75CreateInstance.h")
#include "GD0GameExternal75CreateInstance.h"
#else
class GD0GameExternal75CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal76CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal76CreateInstance.h")
#include "GD0GameExternal76CreateInstance.h"
#else
class GD0GameExternal76CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal77CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal77CreateInstance.h")
#include "GD0GameExternal77CreateInstance.h"
#else
class GD0GameExternal77CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal78CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal78CreateInstance.h")
#include "GD0GameExternal78CreateInstance.h"
#else
class GD0GameExternal78CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal79CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal79CreateInstance.h")
#include "GD0GameExternal79CreateInstance.h"
#else
class GD0GameExternal79CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal80CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal80CreateInstance.h")
#include "GD0GameExternal80CreateInstance.h"
#else
class GD0GameExternal80CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal81CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal81CreateInstance.h")
#include "GD0GameExternal81CreateInstance.h"
#else
class GD0GameExternal81CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal82CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal82CreateInstance.h")
#include "GD0GameExternal82CreateInstance.h"
#else
class GD0GameExternal82CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal83CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal83CreateInstance.h")
#include "GD0GameExternal83CreateInstance.h"
#else
class GD0GameExternal83CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal84CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal84CreateInstance.h")
#include "GD0GameExternal84CreateInstance.h"
#else
class GD0GameExternal84CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal85CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal85CreateInstance.h")
#include "GD0GameExternal85CreateInstance.h"
#else
class GD0GameExternal85CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal86CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal86CreateInstance.h")
#include "GD0GameExternal86CreateInstance.h"
#else
class GD0GameExternal86CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal87CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal87CreateInstance.h")
#include "GD0GameExternal87CreateInstance.h"
#else
class GD0GameExternal87CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal88CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal88CreateInstance.h")
#include "GD0GameExternal88CreateInstance.h"
#else
class GD0GameExternal88CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal89CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal89CreateInstance.h")
#include "GD0GameExternal89CreateInstance.h"
#else
class GD0GameExternal89CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal90CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal90CreateInstance.h")
</xsl:text>
</xsl:template>

<xsl:template name="part206279">
<xsl:text>#include "GD0GameExternal90CreateInstance.h"
#else
class GD0GameExternal90CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal91CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal91CreateInstance.h")
#include "GD0GameExternal91CreateInstance.h"
#else
class GD0GameExternal91CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal92CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal92CreateInstance.h")
#include "GD0GameExternal92CreateInstance.h"
#else
class GD0GameExternal92CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal93CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal93CreateInstance.h")
#include "GD0GameExternal93CreateInstance.h"
#else
class GD0GameExternal93CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal94CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal94CreateInstance.h")
#include "GD0GameExternal94CreateInstance.h"
#else
class GD0GameExternal94CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal95CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal95CreateInstance.h")
#include "GD0GameExternal95CreateInstance.h"
#else
class GD0GameExternal95CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal96CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal96CreateInstance.h")
#include "GD0GameExternal96CreateInstance.h"
#else
class GD0GameExternal96CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal97CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal97CreateInstance.h")
#include "GD0GameExternal97CreateInstance.h"
#else
class GD0GameExternal97CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal98CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal98CreateInstance.h")
#include "GD0GameExternal98CreateInstance.h"
#else
class GD0GameExternal98CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal99CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal99CreateInstance.h")
#include "GD0GameExternal99CreateInstance.h"
#else
class GD0GameExternal99CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal100CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal100CreateInstance.h")
#include "GD0GameExternal100CreateInstance.h"
#else
class GD0GameExternal100CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal101CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal101CreateInstance.h")
#include "GD0GameExternal101CreateInstance.h"
#else
class GD0GameExternal101CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal102CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal102CreateInstance.h")
#include "GD0GameExternal102CreateInstance.h"
#else
class GD0GameExternal102CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal103CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal103CreateInstance.h")
#include "GD0GameExternal103CreateInstance.h"
#else
class GD0GameExternal103CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal104CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal104CreateInstance.h")
#include "GD0GameExternal104CreateInstance.h"
#else
class GD0GameExternal104CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal105CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal105CreateInstance.h")
#include "GD0GameExternal105CreateInstance.h"
#else
class GD0GameExternal105CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal106CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal106CreateInstance.h")
#include "GD0GameExternal106CreateInstance.h"
#else
class GD0GameExternal106CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal107CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal107CreateInstance.h")
#include "GD0GameExternal107CreateInstance.h"
#else
class GD0GameExternal107CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal108CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal108CreateInstance.h")
#include "GD0GameExternal108CreateInstance.h"
#else
class GD0GameExternal108CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal109CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal109CreateInstance.h")
#include "GD0GameExternal109CreateInstance.h"
#else
class GD0GameExternal109CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal110CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal110CreateInstance.h")
#include "GD0GameExternal110CreateInstance.h"
#else
class GD0GameExternal110CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal111CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal111CreateInstance.h")
#include "GD0GameExternal111CreateInstance.h"
#else
class GD0GameExternal111CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal112CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal112CreateInstance.h")
#include "GD0GameExternal112CreateInstance.h"
#else
class GD0GameExternal112CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal113CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal113CreateInstance.h")
#include "GD0GameExternal113CreateInstance.h"
#else
class GD0GameExternal113CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal114CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal114CreateInstance.h")
#include "GD0GameExternal114CreateInstance.h"
#else
class GD0GameExternal114CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal115CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal115CreateInstance.h")
#include "GD0GameExternal115CreateInstance.h"
#else
class GD0GameExternal115CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal116CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal116CreateInstance.h")
#include "GD0GameExternal116CreateInstance.h"
#else
class GD0GameExternal116CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal117CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal117CreateInstance.h")
#include "GD0GameExternal117CreateInstance.h"
#else
class GD0GameExternal117CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal118CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal118CreateInstance.h")
#include "GD0GameExternal118CreateInstance.h"
#else
class GD0GameExternal118CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal119CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal119CreateInstance.h")
#include "GD0GameExternal119CreateInstance.h"
#else
class GD0GameExternal119CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal120CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal120CreateInstance.h")
#include "GD0GameExternal120CreateInstance.h"
#else
class GD0GameExternal120CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal121CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal121CreateInstance.h")
#include "GD0GameExternal121CreateInstance.h"
#else
class GD0GameExternal121CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal122CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal122CreateInstance.h")
#include "GD0GameExternal122CreateInstance.h"
#else
class GD0GameExternal122CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal123CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal123CreateInstance.h")
#include "GD0GameExternal123CreateInstance.h"
#else
class GD0GameExternal123CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal124CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal124CreateInstance.h")
#include "GD0GameExternal124CreateInstance.h"
#else
class GD0GameExternal124CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal125CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal125CreateInstance.h")
#include "GD0GameExternal125CreateInstance.h"
#else
class GD0GameExternal125CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal126CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal126CreateInstance.h")
#include "GD0GameExternal126CreateInstance.h"
#else
class GD0GameExternal126CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal127CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal127CreateInstance.h")
#include "GD0GameExternal127CreateInstance.h"
#else
class GD0GameExternal127CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal128CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal128CreateInstance.h")
#include "GD0GameExternal128CreateInstance.h"
#else
class GD0GameExternal128CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal129CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal129CreateInstance.h")
#include "GD0GameExternal129CreateInstance.h"
#else
class GD0GameExternal129CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal130CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal130CreateInstance.h")
#include "GD0GameExternal130CreateInstance.h"
#else
class GD0GameExternal130CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal131CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal131CreateInstance.h")
#include "GD0GameExternal131CreateInstance.h"
#else
class GD0GameExternal131CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal132CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal132CreateInstance.h")
#include "GD0GameExternal132CreateInstance.h"
#else
class GD0GameExternal132CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal133CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal133CreateInstance.h")
#include "GD0GameExternal133CreateInstance.h"
#else
class GD0GameExternal133CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal134CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal134CreateInstance.h")
#include "GD0GameExternal134CreateInstance.h"
#else
class GD0GameExternal134CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal135CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal135CreateInstance.h")
#include "GD0GameExternal135CreateInstance.h"
#else
class GD0GameExternal135CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal136CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal136CreateInstance.h")
#include "GD0GameExternal136CreateInstance.h"
#else
class GD0GameExternal136CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal137CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal137CreateInstance.h")
#include "GD0GameExternal137CreateInstance.h"
#else
class GD0GameExternal137CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal138CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal138CreateInstance.h")
#include "GD0GameExternal138CreateInstance.h"
#else
class GD0GameExternal138CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal139CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal139CreateInstance.h")
#include "GD0GameExternal139CreateInstance.h"
</xsl:text>
</xsl:template>

<xsl:template name="part218364">
<xsl:text>#else
class GD0GameExternal139CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal140CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal140CreateInstance.h")
#include "GD0GameExternal140CreateInstance.h"
#else
class GD0GameExternal140CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal141CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal141CreateInstance.h")
#include "GD0GameExternal141CreateInstance.h"
#else
class GD0GameExternal141CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal142CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal142CreateInstance.h")
#include "GD0GameExternal142CreateInstance.h"
#else
class GD0GameExternal142CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal143CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal143CreateInstance.h")
#include "GD0GameExternal143CreateInstance.h"
#else
class GD0GameExternal143CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal144CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal144CreateInstance.h")
#include "GD0GameExternal144CreateInstance.h"
#else
class GD0GameExternal144CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal145CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal145CreateInstance.h")
#include "GD0GameExternal145CreateInstance.h"
#else
class GD0GameExternal145CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal146CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal146CreateInstance.h")
#include "GD0GameExternal146CreateInstance.h"
#else
class GD0GameExternal146CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal147CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal147CreateInstance.h")
#include "GD0GameExternal147CreateInstance.h"
#else
class GD0GameExternal147CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal148CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal148CreateInstance.h")
#include "GD0GameExternal148CreateInstance.h"
#else
class GD0GameExternal148CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal149CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal149CreateInstance.h")
#include "GD0GameExternal149CreateInstance.h"
#else
class GD0GameExternal149CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal150CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal150CreateInstance.h")
#include "GD0GameExternal150CreateInstance.h"
#else
class GD0GameExternal150CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal151CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal151CreateInstance.h")
#include "GD0GameExternal151CreateInstance.h"
#else
class GD0GameExternal151CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal152CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal152CreateInstance.h")
#include "GD0GameExternal152CreateInstance.h"
#else
class GD0GameExternal152CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal153CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal153CreateInstance.h")
#include "GD0GameExternal153CreateInstance.h"
#else
class GD0GameExternal153CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal154CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal154CreateInstance.h")
#include "GD0GameExternal154CreateInstance.h"
#else
class GD0GameExternal154CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal155CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal155CreateInstance.h")
#include "GD0GameExternal155CreateInstance.h"
#else
class GD0GameExternal155CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal156CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal156CreateInstance.h")
#include "GD0GameExternal156CreateInstance.h"
#else
class GD0GameExternal156CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal157CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal157CreateInstance.h")
#include "GD0GameExternal157CreateInstance.h"
#else
class GD0GameExternal157CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal158CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal158CreateInstance.h")
#include "GD0GameExternal158CreateInstance.h"
#else
class GD0GameExternal158CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal159CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal159CreateInstance.h")
#include "GD0GameExternal159CreateInstance.h"
#else
class GD0GameExternal159CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal160CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal160CreateInstance.h")
#include "GD0GameExternal160CreateInstance.h"
#else
class GD0GameExternal160CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal161CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal161CreateInstance.h")
#include "GD0GameExternal161CreateInstance.h"
#else
class GD0GameExternal161CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal162CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal162CreateInstance.h")
#include "GD0GameExternal162CreateInstance.h"
#else
class GD0GameExternal162CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal163CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal163CreateInstance.h")
#include "GD0GameExternal163CreateInstance.h"
#else
class GD0GameExternal163CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal164CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal164CreateInstance.h")
#include "GD0GameExternal164CreateInstance.h"
#else
class GD0GameExternal164CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal165CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal165CreateInstance.h")
#include "GD0GameExternal165CreateInstance.h"
#else
class GD0GameExternal165CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal166CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal166CreateInstance.h")
#include "GD0GameExternal166CreateInstance.h"
#else
class GD0GameExternal166CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal167CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal167CreateInstance.h")
#include "GD0GameExternal167CreateInstance.h"
#else
class GD0GameExternal167CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal168CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal168CreateInstance.h")
#include "GD0GameExternal168CreateInstance.h"
#else
class GD0GameExternal168CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal169CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal169CreateInstance.h")
#include "GD0GameExternal169CreateInstance.h"
#else
class GD0GameExternal169CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal170CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal170CreateInstance.h")
#include "GD0GameExternal170CreateInstance.h"
#else
class GD0GameExternal170CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal171CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal171CreateInstance.h")
#include "GD0GameExternal171CreateInstance.h"
#else
class GD0GameExternal171CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal172CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal172CreateInstance.h")
#include "GD0GameExternal172CreateInstance.h"
#else
class GD0GameExternal172CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal173CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal173CreateInstance.h")
#include "GD0GameExternal173CreateInstance.h"
#else
class GD0GameExternal173CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal174CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal174CreateInstance.h")
#include "GD0GameExternal174CreateInstance.h"
#else
class GD0GameExternal174CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal175CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal175CreateInstance.h")
#include "GD0GameExternal175CreateInstance.h"
#else
class GD0GameExternal175CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal176CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal176CreateInstance.h")
#include "GD0GameExternal176CreateInstance.h"
#else
class GD0GameExternal176CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal177CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal177CreateInstance.h")
#include "GD0GameExternal177CreateInstance.h"
#else
class GD0GameExternal177CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal178CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal178CreateInstance.h")
#include "GD0GameExternal178CreateInstance.h"
#else
class GD0GameExternal178CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal179CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal179CreateInstance.h")
#include "GD0GameExternal179CreateInstance.h"
#else
class GD0GameExternal179CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal180CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal180CreateInstance.h")
#include "GD0GameExternal180CreateInstance.h"
#else
class GD0GameExternal180CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal181CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal181CreateInstance.h")
#include "GD0GameExternal181CreateInstance.h"
#else
class GD0GameExternal181CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal182CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal182CreateInstance.h")
#include "GD0GameExternal182CreateInstance.h"
#else
class GD0GameExternal182CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal183CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal183CreateInstance.h")
#include "GD0GameExternal183CreateInstance.h"
#else
class GD0GameExternal183CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal184CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal184CreateInstance.h")
#include "GD0GameExternal184CreateInstance.h"
#else
class GD0GameExternal184CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal185CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal185CreateInstance.h")
#include "GD0GameExternal185CreateInstance.h"
#else
class GD0GameExternal185CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal186CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal186CreateInstance.h")
#include "GD0GameExternal186CreateInstance.h"
#else
class GD0GameExternal186CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal187CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal187CreateInstance.h")
#include "GD0GameExternal187CreateInstance.h"
#else
class GD0GameExternal187CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal188CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal188CreateInstance.h")
#include "GD0GameExternal188CreateInstance.h"
</xsl:text>
</xsl:template>

<xsl:template name="part230441">
<xsl:text>#else
class GD0GameExternal188CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal189CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal189CreateInstance.h")
#include "GD0GameExternal189CreateInstance.h"
#else
class GD0GameExternal189CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal190CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal190CreateInstance.h")
#include "GD0GameExternal190CreateInstance.h"
#else
class GD0GameExternal190CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal191CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal191CreateInstance.h")
#include "GD0GameExternal191CreateInstance.h"
#else
class GD0GameExternal191CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal192CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal192CreateInstance.h")
#include "GD0GameExternal192CreateInstance.h"
#else
class GD0GameExternal192CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal193CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal193CreateInstance.h")
#include "GD0GameExternal193CreateInstance.h"
#else
class GD0GameExternal193CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal194CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal194CreateInstance.h")
#include "GD0GameExternal194CreateInstance.h"
#else
class GD0GameExternal194CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal195CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal195CreateInstance.h")
#include "GD0GameExternal195CreateInstance.h"
#else
class GD0GameExternal195CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal196CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal196CreateInstance.h")
#include "GD0GameExternal196CreateInstance.h"
#else
class GD0GameExternal196CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal197CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal197CreateInstance.h")
#include "GD0GameExternal197CreateInstance.h"
#else
class GD0GameExternal197CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal198CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal198CreateInstance.h")
#include "GD0GameExternal198CreateInstance.h"
#else
class GD0GameExternal198CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal199CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal199CreateInstance.h")
#include "GD0GameExternal199CreateInstance.h"
#else
class GD0GameExternal199CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal200CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal200CreateInstance.h")
#include "GD0GameExternal200CreateInstance.h"
#else
class GD0GameExternal200CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal201CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal201CreateInstance.h")
#include "GD0GameExternal201CreateInstance.h"
#else
class GD0GameExternal201CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal202CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal202CreateInstance.h")
#include "GD0GameExternal202CreateInstance.h"
#else
class GD0GameExternal202CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal203CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal203CreateInstance.h")
#include "GD0GameExternal203CreateInstance.h"
#else
class GD0GameExternal203CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal204CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal204CreateInstance.h")
#include "GD0GameExternal204CreateInstance.h"
#else
class GD0GameExternal204CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal205CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal205CreateInstance.h")
#include "GD0GameExternal205CreateInstance.h"
#else
class GD0GameExternal205CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal206CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal206CreateInstance.h")
#include "GD0GameExternal206CreateInstance.h"
#else
class GD0GameExternal206CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal207CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal207CreateInstance.h")
#include "GD0GameExternal207CreateInstance.h"
#else
class GD0GameExternal207CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal208CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal208CreateInstance.h")
#include "GD0GameExternal208CreateInstance.h"
#else
class GD0GameExternal208CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal209CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal209CreateInstance.h")
#include "GD0GameExternal209CreateInstance.h"
#else
class GD0GameExternal209CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal210CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal210CreateInstance.h")
#include "GD0GameExternal210CreateInstance.h"
#else
class GD0GameExternal210CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal211CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal211CreateInstance.h")
#include "GD0GameExternal211CreateInstance.h"
#else
class GD0GameExternal211CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal212CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal212CreateInstance.h")
#include "GD0GameExternal212CreateInstance.h"
#else
class GD0GameExternal212CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal213CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal213CreateInstance.h")
#include "GD0GameExternal213CreateInstance.h"
#else
class GD0GameExternal213CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal214CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal214CreateInstance.h")
#include "GD0GameExternal214CreateInstance.h"
#else
class GD0GameExternal214CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GameExternal215CreateInstance.h") &amp;&amp; __has_include("GD0GameExternal215CreateInstance.h")
#include "GD0GameExternal215CreateInstance.h"
#else
class GD0GameExternal215CreateInstance;
#endif

                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        //LayoutExternalEvent name=</xsl:text><xsl:value-of select="translate(/game/layouts[1]/name,' ','')"/><xsl:text>
class GD0Game1ExternalLinkLayoutGDNode
            : public virtual Object
             {

    private: static Object* instance;

    public: static GD0Game1ExternalLinkLayoutGDNode* getInstance();

    /*protected*/ public: LogUtil* logUtil;

    private: CommonStrings* commonStrings;

    private: StringUtil* stringUtil;

    private: NullUtil* nullUtil;

    private: ArrayUtil* arrayUtil;

    private: GDUtil* gdUtil;

    private: GDGameGlobals* gameGlobals;

    private: GD0SpecialAnimationGlobals* globals;

    private: GD0GDObjectsFactory* gdObjectsFactory;

private: GD0Game1ExternalLinkLayoutGDNode();

    public: void init(GD0SpecialAnimationImageResources* imageResources, GD0SpecialAnimationGDResources* resources);

};

            


        #endif //ORG_ALLBINARY_GAME_CANVAS_GD0GAME1EXTERNALLINKLAYOUTGDNODE_H

        
        #if defined(JAVA_COMPLETE_TYPES) &amp;&amp; !defined(ORG_ALLBINARY_GAME_CANVAS_GD0GAME1EXTERNALLINKLAYOUTGDNODE_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_CANVAS_GD0GAME1EXTERNALLINKLAYOUTGDNODE_H_COMPLETE
        





#if __has_include(&lt;org/allbinary/game/layout/GDUtil.h&gt;)
#include &lt;org/allbinary/game/layout/GDUtil.h&gt;
#endif









#if __has_include(&lt;org/allbinary/game/layout/GDNode.h&gt;)
#include &lt;org/allbinary/game/layout/GDNode.h&gt;
#endif


#if __has_include(&lt;org/allbinary/string/CommonStrings.h&gt;)
#include &lt;org/allbinary/string/CommonStrings.h&gt;
#endif

#if __has_include(&lt;org/allbinary/logic/string/StringUtil.h&gt;)
#include &lt;org/allbinary/logic/string/StringUtil.h&gt;
#endif
#if __has_include(&lt;org/allbinary/logic/communication/log/LogUtil.h&gt;)
#include &lt;org/allbinary/logic/communication/log/LogUtil.h&gt;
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
#if __has_include("org/allbinary/game/canvas/GD0GDObjectsFactory.h")
#include "org/allbinary/game/canvas/GD0GDObjectsFactory.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0LayoutUtil.h")
#include "org/allbinary/game/canvas/GD0LayoutUtil.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0SpecialAnimationImageResources.h")
#include "org/allbinary/game/canvas/GD0SpecialAnimationImageResources.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0SpecialAnimationGDResources.h")
#include "org/allbinary/game/canvas/GD0SpecialAnimationGDResources.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal0CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal0CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal1CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal1CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal2CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal2CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal3CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal3CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal4CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal4CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal5CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal5CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal6CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal6CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal7CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal7CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal8CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal8CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal9CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal9CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal10CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal10CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal11CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal11CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal12CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal12CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal13CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal13CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal14CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal14CreateInstance.h"
</xsl:text>
</xsl:template>

<xsl:template name="part242556">
<xsl:text>#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal15CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal15CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal16CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal16CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal17CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal17CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal18CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal18CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal19CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal19CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal20CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal20CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal21CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal21CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal22CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal22CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal23CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal23CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal24CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal24CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal25CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal25CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal26CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal26CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal27CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal27CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal28CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal28CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal29CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal29CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal30CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal30CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal31CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal31CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal32CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal32CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal33CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal33CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal34CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal34CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal35CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal35CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal36CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal36CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal37CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal37CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal38CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal38CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal39CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal39CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal40CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal40CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal41CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal41CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal42CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal42CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal43CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal43CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal44CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal44CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal45CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal45CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal46CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal46CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal47CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal47CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal48CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal48CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal49CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal49CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal50CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal50CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal51CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal51CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal52CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal52CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal53CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal53CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal54CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal54CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal55CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal55CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal56CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal56CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal57CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal57CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal58CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal58CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal59CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal59CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal60CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal60CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal61CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal61CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal62CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal62CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal63CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal63CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal64CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal64CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal65CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal65CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal66CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal66CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal67CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal67CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal68CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal68CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal69CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal69CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal70CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal70CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal71CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal71CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal72CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal72CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal73CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal73CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal74CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal74CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal75CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal75CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal76CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal76CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal77CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal77CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal78CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal78CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal79CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal79CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal80CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal80CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal81CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal81CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal82CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal82CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal83CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal83CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal84CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal84CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal85CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal85CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal86CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal86CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal87CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal87CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal88CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal88CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal89CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal89CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal90CreateInstance.h")
</xsl:text>
</xsl:template>

<xsl:template name="part254641">
<xsl:text>#include "org/allbinary/game/canvas/GD0GameExternal90CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal91CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal91CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal92CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal92CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal93CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal93CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal94CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal94CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal95CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal95CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal96CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal96CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal97CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal97CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal98CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal98CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal99CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal99CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal100CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal100CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal101CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal101CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal102CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal102CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal103CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal103CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal104CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal104CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal105CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal105CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal106CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal106CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal107CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal107CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal108CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal108CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal109CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal109CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal110CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal110CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal111CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal111CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal112CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal112CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal113CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal113CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal114CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal114CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal115CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal115CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal116CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal116CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal117CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal117CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal118CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal118CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal119CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal119CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal120CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal120CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal121CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal121CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal122CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal122CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal123CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal123CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal124CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal124CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal125CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal125CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal126CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal126CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal127CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal127CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal128CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal128CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal129CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal129CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal130CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal130CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal131CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal131CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal132CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal132CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal133CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal133CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal134CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal134CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal135CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal135CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal136CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal136CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal137CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal137CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal138CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal138CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal139CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal139CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal140CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal140CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal141CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal141CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal142CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal142CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal143CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal143CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal144CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal144CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal145CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal145CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal146CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal146CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal147CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal147CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal148CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal148CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal149CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal149CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal150CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal150CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal151CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal151CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal152CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal152CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal153CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal153CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal154CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal154CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal155CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal155CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal156CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal156CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal157CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal157CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal158CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal158CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal159CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal159CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal160CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal160CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal161CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal161CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal162CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal162CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal163CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal163CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal164CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal164CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal165CreateInstance.h")
</xsl:text>
</xsl:template>

<xsl:template name="part266769">
<xsl:text>#include "org/allbinary/game/canvas/GD0GameExternal165CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal166CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal166CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal167CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal167CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal168CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal168CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal169CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal169CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal170CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal170CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal171CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal171CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal172CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal172CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal173CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal173CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal174CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal174CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal175CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal175CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal176CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal176CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal177CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal177CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal178CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal178CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal179CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal179CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal180CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal180CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal181CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal181CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal182CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal182CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal183CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal183CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal184CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal184CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal185CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal185CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal186CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal186CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal187CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal187CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal188CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal188CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal189CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal189CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal190CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal190CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal191CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal191CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal192CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal192CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal193CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal193CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal194CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal194CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal195CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal195CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal196CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal196CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal197CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal197CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal198CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal198CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal199CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal199CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal200CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal200CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal201CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal201CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal202CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal202CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal203CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal203CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal204CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal204CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal205CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal205CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal206CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal206CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal207CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal207CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal208CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal208CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal209CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal209CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal210CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal210CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal211CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal211CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal212CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal212CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal213CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal213CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal214CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal214CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal215CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal215CreateInstance.h"
#endif

        #endif
//@@ABSOURCE@@
/*externalLayouts - externalLayoutsGDNodes
        */
        
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_GD0GAME1EXTERNALLINKLAYOUTGDNODE_CPP
        #define ORG_ALLBINARY_GAME_CANVAS_GD0GAME1EXTERNALLINKLAYOUTGDNODE_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/canvas/GD0Game1ExternalLinkLayoutGDNode.h"
        
#include &lt;org/allbinary/graphics/form/MultipleScrollSelectionHorizontalForm.h&gt;
#include &lt;org/allbinary/graphics/form/ScrollCurrentSelectionForm.h&gt;
#include &lt;org/allbinary/graphics/form/ScrollSelectionForm.h&gt;
#include &lt;org/allbinary/game/init/GDGameStaticInitializerFactory.h&gt;
#include &lt;org/allbinary/game/layer/GDRotationBehavior.h&gt;
#include &lt;org/allbinary/game/layer/GDSoftJoystickAnimationBehavior.h&gt;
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

      
#include &lt;org/allbinary/game/layer/GDGameLayer.h&gt;

      
#include &lt;org/allbinary/game/layout/BaseGDNodeStats.h&gt;

      
#include &lt;org/allbinary/game/layout/GDNodeStatsFactory.h&gt;

      
#include &lt;org/allbinary/game/layout/GDNode.h&gt;

      
#include &lt;org/allbinary/game/layer/special/TempGameLayerUtil.h&gt;

      
#include &lt;org/allbinary/game/rand/MyRandomFactory.h&gt;

      
#include &lt;org/allbinary/string/CommonStrings.h&gt;

      
#include &lt;org/allbinary/string/CommonSeps.h&gt;

      
#include &lt;org/allbinary/logic/string/StringUtil.h&gt;

      
#include &lt;org/allbinary/logic/communication/log/LogUtil.h&gt;

      
#include &lt;org/allbinary/logic/NullUtil.h&gt;

      
#include &lt;org/allbinary/logic/string/StringMaker.h&gt;

      
#include &lt;org/allbinary/util/ArrayUtil.h&gt;

      
#include &lt;org/allbinary/util/BasicArrayList.h&gt;

      
#include &lt;org/allbinary/util/BasicArrayListD.h&gt;

      
#include &lt;org/allbinary/TsUtil.h&gt;

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if __has_include("org/allbinary/game/canvas/GDGameGlobals.h")
</xsl:text>
</xsl:template>

<xsl:template name="part278890">
<xsl:text>#include "org/allbinary/game/canvas/GDGameGlobals.h"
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
#if __has_include("org/allbinary/game/canvas/GD0LayoutUtil.h")
#include "org/allbinary/game/canvas/GD0LayoutUtil.h"
#elif __has_include("GD0LayoutUtil.h")
#include "GD0LayoutUtil.h"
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
#if __has_include("org/allbinary/game/canvas/GD0GameExternal0CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal0CreateInstance.h"
#elif __has_include("GD0GameExternal0CreateInstance.h")
#include "GD0GameExternal0CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal1CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal1CreateInstance.h"
#elif __has_include("GD0GameExternal1CreateInstance.h")
#include "GD0GameExternal1CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal2CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal2CreateInstance.h"
#elif __has_include("GD0GameExternal2CreateInstance.h")
#include "GD0GameExternal2CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal3CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal3CreateInstance.h"
#elif __has_include("GD0GameExternal3CreateInstance.h")
#include "GD0GameExternal3CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal4CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal4CreateInstance.h"
#elif __has_include("GD0GameExternal4CreateInstance.h")
#include "GD0GameExternal4CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal5CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal5CreateInstance.h"
#elif __has_include("GD0GameExternal5CreateInstance.h")
#include "GD0GameExternal5CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal6CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal6CreateInstance.h"
#elif __has_include("GD0GameExternal6CreateInstance.h")
#include "GD0GameExternal6CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal7CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal7CreateInstance.h"
#elif __has_include("GD0GameExternal7CreateInstance.h")
#include "GD0GameExternal7CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal8CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal8CreateInstance.h"
#elif __has_include("GD0GameExternal8CreateInstance.h")
#include "GD0GameExternal8CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal9CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal9CreateInstance.h"
#elif __has_include("GD0GameExternal9CreateInstance.h")
#include "GD0GameExternal9CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal10CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal10CreateInstance.h"
#elif __has_include("GD0GameExternal10CreateInstance.h")
#include "GD0GameExternal10CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal11CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal11CreateInstance.h"
#elif __has_include("GD0GameExternal11CreateInstance.h")
#include "GD0GameExternal11CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal12CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal12CreateInstance.h"
#elif __has_include("GD0GameExternal12CreateInstance.h")
#include "GD0GameExternal12CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal13CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal13CreateInstance.h"
#elif __has_include("GD0GameExternal13CreateInstance.h")
#include "GD0GameExternal13CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal14CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal14CreateInstance.h"
#elif __has_include("GD0GameExternal14CreateInstance.h")
#include "GD0GameExternal14CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal15CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal15CreateInstance.h"
#elif __has_include("GD0GameExternal15CreateInstance.h")
#include "GD0GameExternal15CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal16CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal16CreateInstance.h"
#elif __has_include("GD0GameExternal16CreateInstance.h")
#include "GD0GameExternal16CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal17CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal17CreateInstance.h"
#elif __has_include("GD0GameExternal17CreateInstance.h")
#include "GD0GameExternal17CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal18CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal18CreateInstance.h"
#elif __has_include("GD0GameExternal18CreateInstance.h")
#include "GD0GameExternal18CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal19CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal19CreateInstance.h"
#elif __has_include("GD0GameExternal19CreateInstance.h")
#include "GD0GameExternal19CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal20CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal20CreateInstance.h"
#elif __has_include("GD0GameExternal20CreateInstance.h")
#include "GD0GameExternal20CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal21CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal21CreateInstance.h"
#elif __has_include("GD0GameExternal21CreateInstance.h")
#include "GD0GameExternal21CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal22CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal22CreateInstance.h"
#elif __has_include("GD0GameExternal22CreateInstance.h")
#include "GD0GameExternal22CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal23CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal23CreateInstance.h"
#elif __has_include("GD0GameExternal23CreateInstance.h")
#include "GD0GameExternal23CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal24CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal24CreateInstance.h"
#elif __has_include("GD0GameExternal24CreateInstance.h")
#include "GD0GameExternal24CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal25CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal25CreateInstance.h"
#elif __has_include("GD0GameExternal25CreateInstance.h")
#include "GD0GameExternal25CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal26CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal26CreateInstance.h"
#elif __has_include("GD0GameExternal26CreateInstance.h")
#include "GD0GameExternal26CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal27CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal27CreateInstance.h"
#elif __has_include("GD0GameExternal27CreateInstance.h")
#include "GD0GameExternal27CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal28CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal28CreateInstance.h"
#elif __has_include("GD0GameExternal28CreateInstance.h")
#include "GD0GameExternal28CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal29CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal29CreateInstance.h"
#elif __has_include("GD0GameExternal29CreateInstance.h")
#include "GD0GameExternal29CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal30CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal30CreateInstance.h"
#elif __has_include("GD0GameExternal30CreateInstance.h")
#include "GD0GameExternal30CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal31CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal31CreateInstance.h"
#elif __has_include("GD0GameExternal31CreateInstance.h")
#include "GD0GameExternal31CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal32CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal32CreateInstance.h"
#elif __has_include("GD0GameExternal32CreateInstance.h")
#include "GD0GameExternal32CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal33CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal33CreateInstance.h"
#elif __has_include("GD0GameExternal33CreateInstance.h")
#include "GD0GameExternal33CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal34CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal34CreateInstance.h"
#elif __has_include("GD0GameExternal34CreateInstance.h")
#include "GD0GameExternal34CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal35CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal35CreateInstance.h"
#elif __has_include("GD0GameExternal35CreateInstance.h")
#include "GD0GameExternal35CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal36CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal36CreateInstance.h"
#elif __has_include("GD0GameExternal36CreateInstance.h")
#include "GD0GameExternal36CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal37CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal37CreateInstance.h"
#elif __has_include("GD0GameExternal37CreateInstance.h")
#include "GD0GameExternal37CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal38CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal38CreateInstance.h"
#elif __has_include("GD0GameExternal38CreateInstance.h")
#include "GD0GameExternal38CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal39CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal39CreateInstance.h"
#elif __has_include("GD0GameExternal39CreateInstance.h")
#include "GD0GameExternal39CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal40CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal40CreateInstance.h"
#elif __has_include("GD0GameExternal40CreateInstance.h")
#include "GD0GameExternal40CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal41CreateInstance.h")
</xsl:text>
</xsl:template>

<xsl:template name="part290999">
<xsl:text>#include "org/allbinary/game/canvas/GD0GameExternal41CreateInstance.h"
#elif __has_include("GD0GameExternal41CreateInstance.h")
#include "GD0GameExternal41CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal42CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal42CreateInstance.h"
#elif __has_include("GD0GameExternal42CreateInstance.h")
#include "GD0GameExternal42CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal43CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal43CreateInstance.h"
#elif __has_include("GD0GameExternal43CreateInstance.h")
#include "GD0GameExternal43CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal44CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal44CreateInstance.h"
#elif __has_include("GD0GameExternal44CreateInstance.h")
#include "GD0GameExternal44CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal45CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal45CreateInstance.h"
#elif __has_include("GD0GameExternal45CreateInstance.h")
#include "GD0GameExternal45CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal46CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal46CreateInstance.h"
#elif __has_include("GD0GameExternal46CreateInstance.h")
#include "GD0GameExternal46CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal47CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal47CreateInstance.h"
#elif __has_include("GD0GameExternal47CreateInstance.h")
#include "GD0GameExternal47CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal48CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal48CreateInstance.h"
#elif __has_include("GD0GameExternal48CreateInstance.h")
#include "GD0GameExternal48CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal49CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal49CreateInstance.h"
#elif __has_include("GD0GameExternal49CreateInstance.h")
#include "GD0GameExternal49CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal50CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal50CreateInstance.h"
#elif __has_include("GD0GameExternal50CreateInstance.h")
#include "GD0GameExternal50CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal51CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal51CreateInstance.h"
#elif __has_include("GD0GameExternal51CreateInstance.h")
#include "GD0GameExternal51CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal52CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal52CreateInstance.h"
#elif __has_include("GD0GameExternal52CreateInstance.h")
#include "GD0GameExternal52CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal53CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal53CreateInstance.h"
#elif __has_include("GD0GameExternal53CreateInstance.h")
#include "GD0GameExternal53CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal54CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal54CreateInstance.h"
#elif __has_include("GD0GameExternal54CreateInstance.h")
#include "GD0GameExternal54CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal55CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal55CreateInstance.h"
#elif __has_include("GD0GameExternal55CreateInstance.h")
#include "GD0GameExternal55CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal56CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal56CreateInstance.h"
#elif __has_include("GD0GameExternal56CreateInstance.h")
#include "GD0GameExternal56CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal57CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal57CreateInstance.h"
#elif __has_include("GD0GameExternal57CreateInstance.h")
#include "GD0GameExternal57CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal58CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal58CreateInstance.h"
#elif __has_include("GD0GameExternal58CreateInstance.h")
#include "GD0GameExternal58CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal59CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal59CreateInstance.h"
#elif __has_include("GD0GameExternal59CreateInstance.h")
#include "GD0GameExternal59CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal60CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal60CreateInstance.h"
#elif __has_include("GD0GameExternal60CreateInstance.h")
#include "GD0GameExternal60CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal61CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal61CreateInstance.h"
#elif __has_include("GD0GameExternal61CreateInstance.h")
#include "GD0GameExternal61CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal62CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal62CreateInstance.h"
#elif __has_include("GD0GameExternal62CreateInstance.h")
#include "GD0GameExternal62CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal63CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal63CreateInstance.h"
#elif __has_include("GD0GameExternal63CreateInstance.h")
#include "GD0GameExternal63CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal64CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal64CreateInstance.h"
#elif __has_include("GD0GameExternal64CreateInstance.h")
#include "GD0GameExternal64CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal65CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal65CreateInstance.h"
#elif __has_include("GD0GameExternal65CreateInstance.h")
#include "GD0GameExternal65CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal66CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal66CreateInstance.h"
#elif __has_include("GD0GameExternal66CreateInstance.h")
#include "GD0GameExternal66CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal67CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal67CreateInstance.h"
#elif __has_include("GD0GameExternal67CreateInstance.h")
#include "GD0GameExternal67CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal68CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal68CreateInstance.h"
#elif __has_include("GD0GameExternal68CreateInstance.h")
#include "GD0GameExternal68CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal69CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal69CreateInstance.h"
#elif __has_include("GD0GameExternal69CreateInstance.h")
#include "GD0GameExternal69CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal70CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal70CreateInstance.h"
#elif __has_include("GD0GameExternal70CreateInstance.h")
#include "GD0GameExternal70CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal71CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal71CreateInstance.h"
#elif __has_include("GD0GameExternal71CreateInstance.h")
#include "GD0GameExternal71CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal72CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal72CreateInstance.h"
#elif __has_include("GD0GameExternal72CreateInstance.h")
#include "GD0GameExternal72CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal73CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal73CreateInstance.h"
#elif __has_include("GD0GameExternal73CreateInstance.h")
#include "GD0GameExternal73CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal74CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal74CreateInstance.h"
#elif __has_include("GD0GameExternal74CreateInstance.h")
#include "GD0GameExternal74CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal75CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal75CreateInstance.h"
#elif __has_include("GD0GameExternal75CreateInstance.h")
#include "GD0GameExternal75CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal76CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal76CreateInstance.h"
#elif __has_include("GD0GameExternal76CreateInstance.h")
#include "GD0GameExternal76CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal77CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal77CreateInstance.h"
#elif __has_include("GD0GameExternal77CreateInstance.h")
#include "GD0GameExternal77CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal78CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal78CreateInstance.h"
#elif __has_include("GD0GameExternal78CreateInstance.h")
#include "GD0GameExternal78CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal79CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal79CreateInstance.h"
#elif __has_include("GD0GameExternal79CreateInstance.h")
#include "GD0GameExternal79CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal80CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal80CreateInstance.h"
#elif __has_include("GD0GameExternal80CreateInstance.h")
#include "GD0GameExternal80CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal81CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal81CreateInstance.h"
#elif __has_include("GD0GameExternal81CreateInstance.h")
#include "GD0GameExternal81CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal82CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal82CreateInstance.h"
#elif __has_include("GD0GameExternal82CreateInstance.h")
#include "GD0GameExternal82CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal83CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal83CreateInstance.h"
#elif __has_include("GD0GameExternal83CreateInstance.h")
#include "GD0GameExternal83CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal84CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal84CreateInstance.h"
#elif __has_include("GD0GameExternal84CreateInstance.h")
#include "GD0GameExternal84CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal85CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal85CreateInstance.h"
#elif __has_include("GD0GameExternal85CreateInstance.h")
#include "GD0GameExternal85CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal86CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal86CreateInstance.h"
#elif __has_include("GD0GameExternal86CreateInstance.h")
#include "GD0GameExternal86CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal87CreateInstance.h")
</xsl:text>
</xsl:template>

<xsl:template name="part303077">
<xsl:text>#include "org/allbinary/game/canvas/GD0GameExternal87CreateInstance.h"
#elif __has_include("GD0GameExternal87CreateInstance.h")
#include "GD0GameExternal87CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal88CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal88CreateInstance.h"
#elif __has_include("GD0GameExternal88CreateInstance.h")
#include "GD0GameExternal88CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal89CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal89CreateInstance.h"
#elif __has_include("GD0GameExternal89CreateInstance.h")
#include "GD0GameExternal89CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal90CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal90CreateInstance.h"
#elif __has_include("GD0GameExternal90CreateInstance.h")
#include "GD0GameExternal90CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal91CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal91CreateInstance.h"
#elif __has_include("GD0GameExternal91CreateInstance.h")
#include "GD0GameExternal91CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal92CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal92CreateInstance.h"
#elif __has_include("GD0GameExternal92CreateInstance.h")
#include "GD0GameExternal92CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal93CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal93CreateInstance.h"
#elif __has_include("GD0GameExternal93CreateInstance.h")
#include "GD0GameExternal93CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal94CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal94CreateInstance.h"
#elif __has_include("GD0GameExternal94CreateInstance.h")
#include "GD0GameExternal94CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal95CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal95CreateInstance.h"
#elif __has_include("GD0GameExternal95CreateInstance.h")
#include "GD0GameExternal95CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal96CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal96CreateInstance.h"
#elif __has_include("GD0GameExternal96CreateInstance.h")
#include "GD0GameExternal96CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal97CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal97CreateInstance.h"
#elif __has_include("GD0GameExternal97CreateInstance.h")
#include "GD0GameExternal97CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal98CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal98CreateInstance.h"
#elif __has_include("GD0GameExternal98CreateInstance.h")
#include "GD0GameExternal98CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal99CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal99CreateInstance.h"
#elif __has_include("GD0GameExternal99CreateInstance.h")
#include "GD0GameExternal99CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal100CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal100CreateInstance.h"
#elif __has_include("GD0GameExternal100CreateInstance.h")
#include "GD0GameExternal100CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal101CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal101CreateInstance.h"
#elif __has_include("GD0GameExternal101CreateInstance.h")
#include "GD0GameExternal101CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal102CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal102CreateInstance.h"
#elif __has_include("GD0GameExternal102CreateInstance.h")
#include "GD0GameExternal102CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal103CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal103CreateInstance.h"
#elif __has_include("GD0GameExternal103CreateInstance.h")
#include "GD0GameExternal103CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal104CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal104CreateInstance.h"
#elif __has_include("GD0GameExternal104CreateInstance.h")
#include "GD0GameExternal104CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal105CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal105CreateInstance.h"
#elif __has_include("GD0GameExternal105CreateInstance.h")
#include "GD0GameExternal105CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal106CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal106CreateInstance.h"
#elif __has_include("GD0GameExternal106CreateInstance.h")
#include "GD0GameExternal106CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal107CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal107CreateInstance.h"
#elif __has_include("GD0GameExternal107CreateInstance.h")
#include "GD0GameExternal107CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal108CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal108CreateInstance.h"
#elif __has_include("GD0GameExternal108CreateInstance.h")
#include "GD0GameExternal108CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal109CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal109CreateInstance.h"
#elif __has_include("GD0GameExternal109CreateInstance.h")
#include "GD0GameExternal109CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal110CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal110CreateInstance.h"
#elif __has_include("GD0GameExternal110CreateInstance.h")
#include "GD0GameExternal110CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal111CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal111CreateInstance.h"
#elif __has_include("GD0GameExternal111CreateInstance.h")
#include "GD0GameExternal111CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal112CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal112CreateInstance.h"
#elif __has_include("GD0GameExternal112CreateInstance.h")
#include "GD0GameExternal112CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal113CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal113CreateInstance.h"
#elif __has_include("GD0GameExternal113CreateInstance.h")
#include "GD0GameExternal113CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal114CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal114CreateInstance.h"
#elif __has_include("GD0GameExternal114CreateInstance.h")
#include "GD0GameExternal114CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal115CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal115CreateInstance.h"
#elif __has_include("GD0GameExternal115CreateInstance.h")
#include "GD0GameExternal115CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal116CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal116CreateInstance.h"
#elif __has_include("GD0GameExternal116CreateInstance.h")
#include "GD0GameExternal116CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal117CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal117CreateInstance.h"
#elif __has_include("GD0GameExternal117CreateInstance.h")
#include "GD0GameExternal117CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal118CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal118CreateInstance.h"
#elif __has_include("GD0GameExternal118CreateInstance.h")
#include "GD0GameExternal118CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal119CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal119CreateInstance.h"
#elif __has_include("GD0GameExternal119CreateInstance.h")
#include "GD0GameExternal119CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal120CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal120CreateInstance.h"
#elif __has_include("GD0GameExternal120CreateInstance.h")
#include "GD0GameExternal120CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal121CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal121CreateInstance.h"
#elif __has_include("GD0GameExternal121CreateInstance.h")
#include "GD0GameExternal121CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal122CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal122CreateInstance.h"
#elif __has_include("GD0GameExternal122CreateInstance.h")
#include "GD0GameExternal122CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal123CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal123CreateInstance.h"
#elif __has_include("GD0GameExternal123CreateInstance.h")
#include "GD0GameExternal123CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal124CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal124CreateInstance.h"
#elif __has_include("GD0GameExternal124CreateInstance.h")
#include "GD0GameExternal124CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal125CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal125CreateInstance.h"
#elif __has_include("GD0GameExternal125CreateInstance.h")
#include "GD0GameExternal125CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal126CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal126CreateInstance.h"
#elif __has_include("GD0GameExternal126CreateInstance.h")
#include "GD0GameExternal126CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal127CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal127CreateInstance.h"
#elif __has_include("GD0GameExternal127CreateInstance.h")
#include "GD0GameExternal127CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal128CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal128CreateInstance.h"
#elif __has_include("GD0GameExternal128CreateInstance.h")
#include "GD0GameExternal128CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal129CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal129CreateInstance.h"
#elif __has_include("GD0GameExternal129CreateInstance.h")
#include "GD0GameExternal129CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal130CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal130CreateInstance.h"
#elif __has_include("GD0GameExternal130CreateInstance.h")
#include "GD0GameExternal130CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal131CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal131CreateInstance.h"
#elif __has_include("GD0GameExternal131CreateInstance.h")
#include "GD0GameExternal131CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal132CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal132CreateInstance.h"
#elif __has_include("GD0GameExternal132CreateInstance.h")
</xsl:text>
</xsl:template>

<xsl:template name="part315153">
<xsl:text>#include "GD0GameExternal132CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal133CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal133CreateInstance.h"
#elif __has_include("GD0GameExternal133CreateInstance.h")
#include "GD0GameExternal133CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal134CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal134CreateInstance.h"
#elif __has_include("GD0GameExternal134CreateInstance.h")
#include "GD0GameExternal134CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal135CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal135CreateInstance.h"
#elif __has_include("GD0GameExternal135CreateInstance.h")
#include "GD0GameExternal135CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal136CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal136CreateInstance.h"
#elif __has_include("GD0GameExternal136CreateInstance.h")
#include "GD0GameExternal136CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal137CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal137CreateInstance.h"
#elif __has_include("GD0GameExternal137CreateInstance.h")
#include "GD0GameExternal137CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal138CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal138CreateInstance.h"
#elif __has_include("GD0GameExternal138CreateInstance.h")
#include "GD0GameExternal138CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal139CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal139CreateInstance.h"
#elif __has_include("GD0GameExternal139CreateInstance.h")
#include "GD0GameExternal139CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal140CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal140CreateInstance.h"
#elif __has_include("GD0GameExternal140CreateInstance.h")
#include "GD0GameExternal140CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal141CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal141CreateInstance.h"
#elif __has_include("GD0GameExternal141CreateInstance.h")
#include "GD0GameExternal141CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal142CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal142CreateInstance.h"
#elif __has_include("GD0GameExternal142CreateInstance.h")
#include "GD0GameExternal142CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal143CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal143CreateInstance.h"
#elif __has_include("GD0GameExternal143CreateInstance.h")
#include "GD0GameExternal143CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal144CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal144CreateInstance.h"
#elif __has_include("GD0GameExternal144CreateInstance.h")
#include "GD0GameExternal144CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal145CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal145CreateInstance.h"
#elif __has_include("GD0GameExternal145CreateInstance.h")
#include "GD0GameExternal145CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal146CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal146CreateInstance.h"
#elif __has_include("GD0GameExternal146CreateInstance.h")
#include "GD0GameExternal146CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal147CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal147CreateInstance.h"
#elif __has_include("GD0GameExternal147CreateInstance.h")
#include "GD0GameExternal147CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal148CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal148CreateInstance.h"
#elif __has_include("GD0GameExternal148CreateInstance.h")
#include "GD0GameExternal148CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal149CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal149CreateInstance.h"
#elif __has_include("GD0GameExternal149CreateInstance.h")
#include "GD0GameExternal149CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal150CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal150CreateInstance.h"
#elif __has_include("GD0GameExternal150CreateInstance.h")
#include "GD0GameExternal150CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal151CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal151CreateInstance.h"
#elif __has_include("GD0GameExternal151CreateInstance.h")
#include "GD0GameExternal151CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal152CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal152CreateInstance.h"
#elif __has_include("GD0GameExternal152CreateInstance.h")
#include "GD0GameExternal152CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal153CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal153CreateInstance.h"
#elif __has_include("GD0GameExternal153CreateInstance.h")
#include "GD0GameExternal153CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal154CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal154CreateInstance.h"
#elif __has_include("GD0GameExternal154CreateInstance.h")
#include "GD0GameExternal154CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal155CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal155CreateInstance.h"
#elif __has_include("GD0GameExternal155CreateInstance.h")
#include "GD0GameExternal155CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal156CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal156CreateInstance.h"
#elif __has_include("GD0GameExternal156CreateInstance.h")
#include "GD0GameExternal156CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal157CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal157CreateInstance.h"
#elif __has_include("GD0GameExternal157CreateInstance.h")
#include "GD0GameExternal157CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal158CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal158CreateInstance.h"
#elif __has_include("GD0GameExternal158CreateInstance.h")
#include "GD0GameExternal158CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal159CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal159CreateInstance.h"
#elif __has_include("GD0GameExternal159CreateInstance.h")
#include "GD0GameExternal159CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal160CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal160CreateInstance.h"
#elif __has_include("GD0GameExternal160CreateInstance.h")
#include "GD0GameExternal160CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal161CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal161CreateInstance.h"
#elif __has_include("GD0GameExternal161CreateInstance.h")
#include "GD0GameExternal161CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal162CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal162CreateInstance.h"
#elif __has_include("GD0GameExternal162CreateInstance.h")
#include "GD0GameExternal162CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal163CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal163CreateInstance.h"
#elif __has_include("GD0GameExternal163CreateInstance.h")
#include "GD0GameExternal163CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal164CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal164CreateInstance.h"
#elif __has_include("GD0GameExternal164CreateInstance.h")
#include "GD0GameExternal164CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal165CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal165CreateInstance.h"
#elif __has_include("GD0GameExternal165CreateInstance.h")
#include "GD0GameExternal165CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal166CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal166CreateInstance.h"
#elif __has_include("GD0GameExternal166CreateInstance.h")
#include "GD0GameExternal166CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal167CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal167CreateInstance.h"
#elif __has_include("GD0GameExternal167CreateInstance.h")
#include "GD0GameExternal167CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal168CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal168CreateInstance.h"
#elif __has_include("GD0GameExternal168CreateInstance.h")
#include "GD0GameExternal168CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal169CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal169CreateInstance.h"
#elif __has_include("GD0GameExternal169CreateInstance.h")
#include "GD0GameExternal169CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal170CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal170CreateInstance.h"
#elif __has_include("GD0GameExternal170CreateInstance.h")
#include "GD0GameExternal170CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal171CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal171CreateInstance.h"
#elif __has_include("GD0GameExternal171CreateInstance.h")
#include "GD0GameExternal171CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal172CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal172CreateInstance.h"
#elif __has_include("GD0GameExternal172CreateInstance.h")
#include "GD0GameExternal172CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal173CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal173CreateInstance.h"
#elif __has_include("GD0GameExternal173CreateInstance.h")
#include "GD0GameExternal173CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal174CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal174CreateInstance.h"
#elif __has_include("GD0GameExternal174CreateInstance.h")
#include "GD0GameExternal174CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal175CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal175CreateInstance.h"
#elif __has_include("GD0GameExternal175CreateInstance.h")
#include "GD0GameExternal175CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal176CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal176CreateInstance.h"
#elif __has_include("GD0GameExternal176CreateInstance.h")
#include "GD0GameExternal176CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal177CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal177CreateInstance.h"
#elif __has_include("GD0GameExternal177CreateInstance.h")
#include "GD0GameExternal177CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal178CreateInstance.h")
</xsl:text>
</xsl:template>

<xsl:template name="part327285">
<xsl:text>#include "org/allbinary/game/canvas/GD0GameExternal178CreateInstance.h"
#elif __has_include("GD0GameExternal178CreateInstance.h")
#include "GD0GameExternal178CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal179CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal179CreateInstance.h"
#elif __has_include("GD0GameExternal179CreateInstance.h")
#include "GD0GameExternal179CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal180CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal180CreateInstance.h"
#elif __has_include("GD0GameExternal180CreateInstance.h")
#include "GD0GameExternal180CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal181CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal181CreateInstance.h"
#elif __has_include("GD0GameExternal181CreateInstance.h")
#include "GD0GameExternal181CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal182CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal182CreateInstance.h"
#elif __has_include("GD0GameExternal182CreateInstance.h")
#include "GD0GameExternal182CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal183CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal183CreateInstance.h"
#elif __has_include("GD0GameExternal183CreateInstance.h")
#include "GD0GameExternal183CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal184CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal184CreateInstance.h"
#elif __has_include("GD0GameExternal184CreateInstance.h")
#include "GD0GameExternal184CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal185CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal185CreateInstance.h"
#elif __has_include("GD0GameExternal185CreateInstance.h")
#include "GD0GameExternal185CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal186CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal186CreateInstance.h"
#elif __has_include("GD0GameExternal186CreateInstance.h")
#include "GD0GameExternal186CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal187CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal187CreateInstance.h"
#elif __has_include("GD0GameExternal187CreateInstance.h")
#include "GD0GameExternal187CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal188CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal188CreateInstance.h"
#elif __has_include("GD0GameExternal188CreateInstance.h")
#include "GD0GameExternal188CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal189CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal189CreateInstance.h"
#elif __has_include("GD0GameExternal189CreateInstance.h")
#include "GD0GameExternal189CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal190CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal190CreateInstance.h"
#elif __has_include("GD0GameExternal190CreateInstance.h")
#include "GD0GameExternal190CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal191CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal191CreateInstance.h"
#elif __has_include("GD0GameExternal191CreateInstance.h")
#include "GD0GameExternal191CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal192CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal192CreateInstance.h"
#elif __has_include("GD0GameExternal192CreateInstance.h")
#include "GD0GameExternal192CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal193CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal193CreateInstance.h"
#elif __has_include("GD0GameExternal193CreateInstance.h")
#include "GD0GameExternal193CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal194CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal194CreateInstance.h"
#elif __has_include("GD0GameExternal194CreateInstance.h")
#include "GD0GameExternal194CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal195CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal195CreateInstance.h"
#elif __has_include("GD0GameExternal195CreateInstance.h")
#include "GD0GameExternal195CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal196CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal196CreateInstance.h"
#elif __has_include("GD0GameExternal196CreateInstance.h")
#include "GD0GameExternal196CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal197CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal197CreateInstance.h"
#elif __has_include("GD0GameExternal197CreateInstance.h")
#include "GD0GameExternal197CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal198CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal198CreateInstance.h"
#elif __has_include("GD0GameExternal198CreateInstance.h")
#include "GD0GameExternal198CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal199CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal199CreateInstance.h"
#elif __has_include("GD0GameExternal199CreateInstance.h")
#include "GD0GameExternal199CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal200CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal200CreateInstance.h"
#elif __has_include("GD0GameExternal200CreateInstance.h")
#include "GD0GameExternal200CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal201CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal201CreateInstance.h"
#elif __has_include("GD0GameExternal201CreateInstance.h")
#include "GD0GameExternal201CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal202CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal202CreateInstance.h"
#elif __has_include("GD0GameExternal202CreateInstance.h")
#include "GD0GameExternal202CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal203CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal203CreateInstance.h"
#elif __has_include("GD0GameExternal203CreateInstance.h")
#include "GD0GameExternal203CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal204CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal204CreateInstance.h"
#elif __has_include("GD0GameExternal204CreateInstance.h")
#include "GD0GameExternal204CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal205CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal205CreateInstance.h"
#elif __has_include("GD0GameExternal205CreateInstance.h")
#include "GD0GameExternal205CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal206CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal206CreateInstance.h"
#elif __has_include("GD0GameExternal206CreateInstance.h")
#include "GD0GameExternal206CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal207CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal207CreateInstance.h"
#elif __has_include("GD0GameExternal207CreateInstance.h")
#include "GD0GameExternal207CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal208CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal208CreateInstance.h"
#elif __has_include("GD0GameExternal208CreateInstance.h")
#include "GD0GameExternal208CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal209CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal209CreateInstance.h"
#elif __has_include("GD0GameExternal209CreateInstance.h")
#include "GD0GameExternal209CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal210CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal210CreateInstance.h"
#elif __has_include("GD0GameExternal210CreateInstance.h")
#include "GD0GameExternal210CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal211CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal211CreateInstance.h"
#elif __has_include("GD0GameExternal211CreateInstance.h")
#include "GD0GameExternal211CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal212CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal212CreateInstance.h"
#elif __has_include("GD0GameExternal212CreateInstance.h")
#include "GD0GameExternal212CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal213CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal213CreateInstance.h"
#elif __has_include("GD0GameExternal213CreateInstance.h")
#include "GD0GameExternal213CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal214CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal214CreateInstance.h"
#elif __has_include("GD0GameExternal214CreateInstance.h")
#include "GD0GameExternal214CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GameExternal215CreateInstance.h")
#include "org/allbinary/game/canvas/GD0GameExternal215CreateInstance.h"
#elif __has_include("GD0GameExternal215CreateInstance.h")
#include "GD0GameExternal215CreateInstance.h"
#endif
//LayoutExternalEvent name=</xsl:text><xsl:value-of select="translate(/game/layouts[1]/name,' ','')"/><xsl:text>
decltype(GD0Game1ExternalLinkLayoutGDNode::instance) GD0Game1ExternalLinkLayoutGDNode::instance = NullUtil::getInstance()-&gt;NULL_OBJECT;

    auto GD0Game1ExternalLinkLayoutGDNode::getInstance() -&gt; GD0Game1ExternalLinkLayoutGDNode* { static std::unique_ptr&lt;GD0Game1ExternalLinkLayoutGDNode&gt; value(new GD0Game1ExternalLinkLayoutGDNode()); return value.get(); }


GD0Game1ExternalLinkLayoutGDNode::GD0Game1ExternalLinkLayoutGDNode() : logUtil(LogUtil::getInstance()), commonStrings(CommonStrings::getInstance()), stringUtil(StringUtil::getInstance()), nullUtil(NullUtil::getInstance()), arrayUtil(ArrayUtil::getInstance()), gdUtil(GDUtil::getInstance()), gameGlobals(GDGameGlobals::getInstance()), globals(GD0SpecialAnimationGlobals::getInstance()), gdObjectsFactory(GD0GDObjectsFactory::getInstance()){
}


    auto GD0Game1ExternalLinkLayoutGDNode::init(GD0SpecialAnimationImageResources* imageResources, GD0SpecialAnimationGDResources* resources) -&gt; void{

        try {
            this-&gt;logUtil-&gt;putF(this-&gt;commonStrings-&gt;START, this, this-&gt;commonStrings-&gt;CONSTRUCTOR);
    

    float scale = GD0LayoutUtil::getInstance()-&gt;scale;;
    

    int32_t scaleLayout = 1;;
    

    float scaleTouchButtons = 1.0;;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_7074] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("7074");
                    

                                    }
                                

    GDNode* NODE_7074 = [&amp;]() {
    static thread_local GD0Game1ExternalLinkLayoutGDNode* anonymousOuter0 = nullptr;
    anonymousOuter0 = this;
    class Anonymous0 : public GDNode {
    public:
    using GDNode::GDNode;
</xsl:text>
</xsl:template>

<xsl:template name="part339374">
<xsl:text>    GD0Game1ExternalLinkLayoutGDNode* outer = anonymousOuter0;

    GD0SpecialAnimationImageResources* imageResources = GD0SpecialAnimationImageResources::getInstance();
    GD0SpecialAnimationGDResources* resources = GD0SpecialAnimationGDResources::getInstance();
    const std::string EVENT_AS_STRING_7074 = "Event - nodeId=N72610 - 7074 position=2 totalRecursions=-1 type= disable=";
                //@Throws(Exception.constructor)
            
    public: bool process(){
this-&gt;logUtil-&gt;putF(JavaString::valueOf(this-&gt;EVENT_AS_STRING_7074) +JavaString::valueOf("PortraitBases"), this, this-&gt;commonStrings-&gt;PROCESS);
    
GD0GameExternal0CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal1CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal2CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal3CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal4CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal5CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal6CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal7CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal8CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal9CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal10CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal11CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal12CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal13CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal14CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal15CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal16CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal17CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal18CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal19CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal20CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal21CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal22CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal23CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal24CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal25CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal26CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal27CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal28CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal29CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal30CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal31CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal32CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal33CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal34CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal35CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal36CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal37CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal38CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal39CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal40CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal41CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal42CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal43CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal44CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal45CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal46CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal47CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal48CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal49CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal50CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal51CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal52CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal53CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal54CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal55CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal56CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal57CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal58CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal59CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal60CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal61CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal62CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal63CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal64CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal65CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal66CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal67CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal68CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal69CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal70CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal71CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal72CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal73CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal74CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal75CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal76CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal77CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal78CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal79CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal80CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal81CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal82CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal83CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal84CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal85CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal86CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal87CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal88CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal89CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal90CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal91CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal92CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal93CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal94CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal95CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal96CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal97CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal98CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal99CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal100CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal101CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal102CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal103CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal104CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal105CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal106CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
</xsl:text>
</xsl:template>

<xsl:template name="part351528">
<xsl:text>    
GD0GameExternal107CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal108CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal109CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal110CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal111CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal112CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal113CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal114CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal115CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal116CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal117CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal118CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal119CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal120CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal121CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal122CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal123CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal124CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal125CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal126CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal127CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal128CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal129CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal130CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal131CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal132CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal133CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal134CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal135CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal136CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal137CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal138CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal139CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal140CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal141CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal142CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal143CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal144CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal145CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal146CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal147CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal148CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal149CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal150CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal151CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal152CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal153CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal154CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal155CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal156CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal157CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal158CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal159CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal160CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal161CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal162CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal163CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal164CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal165CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal166CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal167CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal168CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal169CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal170CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal171CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal172CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal173CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal174CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal175CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal176CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal177CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal178CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal179CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal180CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal181CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal182CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal183CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal184CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal185CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal186CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal187CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal188CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal189CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal190CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal191CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal192CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal193CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal194CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal195CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal196CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal197CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal198CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal199CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal200CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal201CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal202CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal203CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal204CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal205CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal206CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal207CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal208CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal209CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal210CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal211CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal212CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal213CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal214CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    
GD0GameExternal215CreateInstance::getInstance()-&gt;init(this-&gt;imageResources, this-&gt;resources);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}

    };
    return new Anonymous0(7074);
</xsl:text>
</xsl:template>

<xsl:template name="part363618">
<xsl:text>}();;
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_7074]= NODE_7074;
    
this-&gt;globals-&gt;PortraitBasesGDNode= NODE_7074;
    
this-&gt;logUtil-&gt;putF(this-&gt;commonStrings-&gt;END, this, this-&gt;commonStrings-&gt;CONSTRUCTOR);
    

                //: 
} catch(Exception&amp; e) 
            {
this-&gt;logUtil-&gt;put(this-&gt;commonStrings-&gt;EXCEPTION, this, this-&gt;commonStrings-&gt;CONSTRUCTOR, &amp;e);
    
}

}




        #endif //ORG_ALLBINARY_GAME_CANVAS_GD0GAME1EXTERNALLINKLAYOUTGDNODE_CPP</xsl:text>
</xsl:template>
</xsl:stylesheet>
