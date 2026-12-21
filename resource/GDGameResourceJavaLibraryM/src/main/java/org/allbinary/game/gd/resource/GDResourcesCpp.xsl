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
        



        #ifndef ORG_ALLBINARY_GAME_GD_RESOURCE_GDRESOURCES_H
        #define ORG_ALLBINARY_GAME_GD_RESOURCE_GDRESOURCES_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include &lt;vector&gt;
        
            #include &lt;cstdint&gt;
            #include &lt;memory&gt;
            #include &lt;string&gt;
            #include "java/lang/String.h"
        
            #include "java/lang/Object.h"
        
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        
                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        
class GDResources
            : public virtual Object
             {

    private: static GDResources* instance_owner();
    private: static GDResources* instance;

    public: static GDResources* getInstance();


            
    public: GDResources();
        
    public: int32_t currentLayoutRequiredTotal= 0;

    public: const std::string BLANK = "blank.png";

</xsl:text><xsl:for-each select="/template/resource[not(@icon='true') and not(starts-with(@prefix,'//'))]"><xsl:text>    public: const std::string </xsl:text><xsl:value-of select="@name"/><xsl:text> = "</xsl:text><xsl:value-of select="@value"/><xsl:text>";

</xsl:text></xsl:for-each><xsl:text>    public: std::vector&lt;std::string&gt; resourceStringArray;

};

            


        #endif //ORG_ALLBINARY_GAME_GD_RESOURCE_GDRESOURCES_H

        
        #if defined(JAVA_COMPLETE_TYPES) &amp;&amp; !defined(ORG_ALLBINARY_GAME_GD_RESOURCE_GDRESOURCES_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_GD_RESOURCE_GDRESOURCES_H_COMPLETE
        
        #endif
//@@ABSOURCE@@
/* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_GD_RESOURCE_GDRESOURCES_CPP
        #define ORG_ALLBINARY_GAME_GD_RESOURCE_GDRESOURCES_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/gd/resource/GDResources.h"
        

            #include &lt;vector&gt;
        
            #include &lt;cstdint&gt;
            #include &lt;memory&gt;
            #include &lt;string&gt;
            #include "java/lang/String.h"

        
            #include "java/lang/Object.h"
        
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        

GDResources::GDResources() : resourceStringArray(
                                                        {
                                                            this-&gt;BLANK</xsl:text><xsl:for-each select="/template/arrayResource[not(starts-with(@prefix,'//'))]"><xsl:text>,this-&gt;</xsl:text><xsl:value-of select="@name"/><xsl:text></xsl:text></xsl:for-each><xsl:text>
                                                        }) {
        }
        auto GDResources::instance_owner() -&gt; GDResources* { static std::unique_ptr&lt;GDResources&gt; value(new GDResources()); return value.get(); }
GDResources* GDResources::instance = nullptr;

    auto GDResources::getInstance() -&gt; GDResources* { return instance_owner(); }




        #endif //ORG_ALLBINARY_GAME_GD_RESOURCE_GDRESOURCES_CPP</xsl:text>
</xsl:template>
</xsl:stylesheet>
