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
        



        #ifndef ORG_ALLBINARY_GAME_GD_RESOURCE_GDLAZYRESOURCES_H
        #define ORG_ALLBINARY_GAME_GD_RESOURCE_GDLAZYRESOURCES_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include &lt;vector&gt;
        
            #include &lt;cstdint&gt;
            #include &lt;memory&gt;
            #include &lt;string&gt;
            #include "java/lang/String.h"
        
            #include "java/lang/Object.h"
        
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if !__has_include("org/allbinary/game/gd/resource/GDResources.h") &amp;&amp; __has_include("GDResources.h")
#include "GDResources.h"
#else
class GDResources;
#endif

                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        
class GDLazyResources
            : public virtual Object
             {

    private: static GDLazyResources* instance_owner();
    private: static GDLazyResources* instance;

    public: static GDLazyResources* getInstance();


            
    public: GDLazyResources();
        
    public: GDResources* gdResources;

    public: std::vector&lt;int32_t&gt; imageResourceWidthArray;

    public: std::vector&lt;int32_t&gt; imageResourceHeightArray;

    public: std::vector&lt;std::string&gt; requiredResourcesBeforeLoadingArray;

};

            


        #endif //ORG_ALLBINARY_GAME_GD_RESOURCE_GDLAZYRESOURCES_H

        
        #if defined(JAVA_COMPLETE_TYPES) &amp;&amp; !defined(ORG_ALLBINARY_GAME_GD_RESOURCE_GDLAZYRESOURCES_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_GD_RESOURCE_GDLAZYRESOURCES_H_COMPLETE
        #if __has_include("org/allbinary/game/gd/resource/GDResources.h")
#include "org/allbinary/game/gd/resource/GDResources.h"
#endif

        #endif
//@@ABSOURCE@@
/* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_GD_RESOURCE_GDLAZYRESOURCES_CPP
        #define ORG_ALLBINARY_GAME_GD_RESOURCE_GDLAZYRESOURCES_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/gd/resource/GDLazyResources.h"
        
#include &lt;org/allbinary/game/init/GDGameStaticInitializerFactory.h&gt;
#include &lt;org/allbinary/logic/system/security/licensing/GDGameClientInformationInterfaceFactory.h&gt;

            #include &lt;vector&gt;
        
            #include &lt;cstdint&gt;
            #include &lt;memory&gt;
            #include &lt;string&gt;
            #include "java/lang/String.h"

        
            #include "java/lang/Object.h"
        
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if __has_include("org/allbinary/game/gd/resource/GDResources.h")
#include "org/allbinary/game/gd/resource/GDResources.h"
#elif __has_include("GDResources.h")
#include "GDResources.h"
#endif


GDLazyResources::GDLazyResources() : gdResources(GDResources::getInstance()), imageResourceWidthArray({32</xsl:text><xsl:for-each select="/template/width"><xsl:text>,</xsl:text><xsl:value-of select="@value"/><xsl:text></xsl:text></xsl:for-each><xsl:text>}), imageResourceHeightArray({32</xsl:text><xsl:for-each select="/template/height"><xsl:text>,</xsl:text><xsl:value-of select="@value"/><xsl:text></xsl:text></xsl:for-each><xsl:text>}), requiredResourcesBeforeLoadingArray(
                                                        {
</xsl:text><xsl:for-each select="/template/required"><xsl:text></xsl:text><xsl:if test="position() &gt; 1">,</xsl:if><xsl:text>this-&gt;gdResources-&gt;</xsl:text><xsl:value-of select="@name"/><xsl:text></xsl:text></xsl:for-each><xsl:text>                                                            
                                                        }) {
        }
        auto GDLazyResources::instance_owner() -&gt; GDLazyResources* { static std::unique_ptr&lt;GDLazyResources&gt; value(new GDLazyResources()); return value.get(); }
GDLazyResources* GDLazyResources::instance = nullptr;

    auto GDLazyResources::getInstance() -&gt; GDLazyResources* { return instance_owner(); }




        #endif //ORG_ALLBINARY_GAME_GD_RESOURCE_GDLAZYRESOURCES_CPP</xsl:text>
</xsl:template>
</xsl:stylesheet>
