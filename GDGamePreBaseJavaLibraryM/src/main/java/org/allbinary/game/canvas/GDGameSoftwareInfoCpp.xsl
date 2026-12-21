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
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_GDGAMESOFTWAREINFO_H
        #define ORG_ALLBINARY_GAME_CANVAS_GDGAMESOFTWAREINFO_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include &lt;cstdint&gt;
            #include &lt;memory&gt;
            #include &lt;string&gt;
            #include "java/lang/String.h"
        
            #include "java/lang/Object.h"
        
class NullUtil;
class SoftwareInformation;
class ClientInformation;
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        
                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        
class GDGameSoftwareInfo
            : public virtual Object
             {

    public: static Object* TEMP_HACK_CLIENT_INFORMATION;

    public: static void setTempClientInformation(ClientInformation* clientInformation);

    private: static SoftwareInformation* SINGLETON_owner();
    private: static SoftwareInformation* SINGLETON;

    public: static SoftwareInformation* getInstance();


            
    public: GDGameSoftwareInfo();
        
};

            


        #endif //ORG_ALLBINARY_GAME_CANVAS_GDGAMESOFTWAREINFO_H

        
        #if defined(JAVA_COMPLETE_TYPES) &amp;&amp; !defined(ORG_ALLBINARY_GAME_CANVAS_GDGAMESOFTWAREINFO_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_CANVAS_GDGAMESOFTWAREINFO_H_COMPLETE
        #if __has_include(&lt;org/allbinary/logic/NullUtil.h&gt;)
#include &lt;org/allbinary/logic/NullUtil.h&gt;
#endif
#if __has_include(&lt;org/allbinary/logic/system/SoftwareInformation.h&gt;)
#include &lt;org/allbinary/logic/system/SoftwareInformation.h&gt;
#endif
#if __has_include(&lt;org/allbinary/logic/system/security/licensing/ClientInformation.h&gt;)
#include &lt;org/allbinary/logic/system/security/licensing/ClientInformation.h&gt;
#endif

        #endif
//@@ABSOURCE@@
/* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_GDGAMESOFTWAREINFO_CPP
        #define ORG_ALLBINARY_GAME_CANVAS_GDGAMESOFTWAREINFO_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/canvas/GDGameSoftwareInfo.h"
        
#include &lt;org/allbinary/game/init/GDGameStaticInitializerFactory.h&gt;
#include &lt;org/allbinary/logic/system/security/licensing/GDGameClientInformationInterfaceFactory.h&gt;

            #include &lt;cstdint&gt;
            #include &lt;memory&gt;
            #include &lt;string&gt;
            #include "java/lang/String.h"

        
            #include "java/lang/Object.h"
        
#include &lt;org/allbinary/logic/NullUtil.h&gt;

      
#include &lt;org/allbinary/logic/system/SoftwareInformation.h&gt;

      
#include &lt;org/allbinary/logic/system/security/licensing/ClientInformation.h&gt;

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        

GDGameSoftwareInfo::GDGameSoftwareInfo() {
        }
        decltype(GDGameSoftwareInfo::TEMP_HACK_CLIENT_INFORMATION) GDGameSoftwareInfo::TEMP_HACK_CLIENT_INFORMATION = NullUtil::getInstance()-&gt;NULL_OBJECT;

    auto GDGameSoftwareInfo::setTempClientInformation(ClientInformation* clientInformation) -&gt; void{
GDGameSoftwareInfo::TEMP_HACK_CLIENT_INFORMATION= clientInformation;
    
}

auto GDGameSoftwareInfo::SINGLETON_owner() -&gt; SoftwareInformation* { static std::unique_ptr&lt;SoftwareInformation&gt; value(new SoftwareInformation("</xsl:text><xsl:value-of select="/game/properties/packageName"/><xsl:text>.GDGame", "1.2.0", "invaders")); return value.get(); }
SoftwareInformation* GDGameSoftwareInfo::SINGLETON = nullptr;

    auto GDGameSoftwareInfo::getInstance() -&gt; SoftwareInformation* { return SINGLETON_owner(); }




        #endif //ORG_ALLBINARY_GAME_CANVAS_GDGAMESOFTWAREINFO_CPP</xsl:text>
</xsl:template>
</xsl:stylesheet>
