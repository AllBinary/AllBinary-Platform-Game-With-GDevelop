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
<xsl:call-template name="part3037"/>
</xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene or node partition</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="part0">
<xsl:text>/* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_GD0LAYOUTUTIL_H
        #define ORG_ALLBINARY_GAME_CANVAS_GD0LAYOUTUTIL_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include &lt;cstdint&gt;
            #include &lt;memory&gt;
            #include &lt;string&gt;
            #include "java/lang/String.h"
        
            #include "java/lang/Object.h"
        


class GDConfig;
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        
                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        
class GD0LayoutUtil
            : public virtual Object
             {

    private: static GD0LayoutUtil* instance_owner();
    private: static GD0LayoutUtil* instance;

    public: static GD0LayoutUtil* getInstance();

    public: const float scale;

private: GD0LayoutUtil();

};

            


        #endif //ORG_ALLBINARY_GAME_CANVAS_GD0LAYOUTUTIL_H

        
        #if defined(JAVA_COMPLETE_TYPES) &amp;&amp; !defined(ORG_ALLBINARY_GAME_CANVAS_GD0LAYOUTUTIL_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_CANVAS_GD0LAYOUTUTIL_H_COMPLETE
        

#if __has_include(&lt;org/allbinary/game/layout/GDConfig.h&gt;)
#include &lt;org/allbinary/game/layout/GDConfig.h&gt;
#endif

        #endif
//@@ABSOURCE@@
/* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_GD0LAYOUTUTIL_CPP
        #define ORG_ALLBINARY_GAME_CANVAS_GD0LAYOUTUTIL_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/canvas/GD0LayoutUtil.h"
        
#include &lt;org/allbinary/game/init/GDGameStaticInitializerFactory.h&gt;
#include &lt;org/allbinary/logic/system/security/licensing/GDGameClientInformationInterfaceFactory.h&gt;

            #include &lt;cstdint&gt;
            #include &lt;memory&gt;
            #include &lt;string&gt;
            #include "java/lang/String.h"

        
            #include "java/lang/Object.h"
        
#include &lt;org/allbinary/AndroidUtil.h&gt;

      
#include &lt;org/allbinary/J2MEUtil.h&gt;

      
#include &lt;org/allbinary/game/layout/GDConfig.h&gt;

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        
auto GD0LayoutUtil::instance_owner() -&gt; GD0LayoutUtil* { static std::unique_ptr&lt;GD0LayoutUtil&gt; value(new GD0LayoutUtil()); return value.get(); }
GD0LayoutUtil* GD0LayoutUtil::instance = nullptr;

    auto GD0LayoutUtil::getInstance() -&gt; GD0LayoutUtil* { return instance_owner(); }


GD0LayoutUtil::GD0LayoutUtil() : scale(GDConfig::getInstance()-&gt;getGameScale(1.0, 1.0, 1.0)){
}




        #endif //ORG_ALLBINARY_GAME_CANVAS_GD0LAYOUTUTIL_CPP</xsl:text>
</xsl:template>

<xsl:template name="part3037">
<xsl:text>/* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_GD1LAYOUTUTIL_H
        #define ORG_ALLBINARY_GAME_CANVAS_GD1LAYOUTUTIL_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include &lt;cstdint&gt;
            #include &lt;memory&gt;
            #include &lt;string&gt;
            #include "java/lang/String.h"
        
            #include "java/lang/Object.h"
        


class GDConfig;
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        
                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        
class GD1LayoutUtil
            : public virtual Object
             {

    private: static GD1LayoutUtil* instance_owner();
    private: static GD1LayoutUtil* instance;

    public: static GD1LayoutUtil* getInstance();

    public: const float scale;

private: GD1LayoutUtil();

};

            


        #endif //ORG_ALLBINARY_GAME_CANVAS_GD1LAYOUTUTIL_H

        
        #if defined(JAVA_COMPLETE_TYPES) &amp;&amp; !defined(ORG_ALLBINARY_GAME_CANVAS_GD1LAYOUTUTIL_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_CANVAS_GD1LAYOUTUTIL_H_COMPLETE
        

#if __has_include(&lt;org/allbinary/game/layout/GDConfig.h&gt;)
#include &lt;org/allbinary/game/layout/GDConfig.h&gt;
#endif

        #endif
//@@ABSOURCE@@
/* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_GD1LAYOUTUTIL_CPP
        #define ORG_ALLBINARY_GAME_CANVAS_GD1LAYOUTUTIL_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/canvas/GD1LayoutUtil.h"
        
#include &lt;org/allbinary/game/init/GDGameStaticInitializerFactory.h&gt;
#include &lt;org/allbinary/logic/system/security/licensing/GDGameClientInformationInterfaceFactory.h&gt;

            #include &lt;cstdint&gt;
            #include &lt;memory&gt;
            #include &lt;string&gt;
            #include "java/lang/String.h"

        
            #include "java/lang/Object.h"
        
#include &lt;org/allbinary/AndroidUtil.h&gt;

      
#include &lt;org/allbinary/J2MEUtil.h&gt;

      
#include &lt;org/allbinary/game/layout/GDConfig.h&gt;

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        
auto GD1LayoutUtil::instance_owner() -&gt; GD1LayoutUtil* { static std::unique_ptr&lt;GD1LayoutUtil&gt; value(new GD1LayoutUtil()); return value.get(); }
GD1LayoutUtil* GD1LayoutUtil::instance = nullptr;

    auto GD1LayoutUtil::getInstance() -&gt; GD1LayoutUtil* { return instance_owner(); }


GD1LayoutUtil::GD1LayoutUtil() : scale(GDConfig::getInstance()-&gt;getGameScale(1.0, 1.0, 1.0)){
}




        #endif //ORG_ALLBINARY_GAME_CANVAS_GD1LAYOUTUTIL_CPP</xsl:text>
</xsl:template>
</xsl:stylesheet>
