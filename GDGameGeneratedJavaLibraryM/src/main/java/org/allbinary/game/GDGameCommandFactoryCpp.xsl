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
<xsl:text>/*
                * 
                *  AllBinary Open License Version 1
                *  Copyright (c) 2011 AllBinary
                * 
                *  By agreeing to this license you and any business entity you represent are
                *  legally bound to the AllBinary Open License Version 1 legal agreement.
                * 
                *  You may obtain the AllBinary Open License Version 1 legal agreement from
                *  AllBinary or the root directory of AllBinary's AllBinary Platform repository.
                * 
                *  Created By: Travis Berthelot 
        */
        
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_GDGAMECOMMANDFACTORY_H
        #define ORG_ALLBINARY_GAME_GDGAMECOMMANDFACTORY_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include &lt;cstdint&gt;
            #include &lt;memory&gt;
            #include &lt;string&gt;
            #include "java/lang/String.h"
        
            #include "java/lang/Object.h"
        
class Command;
class StringUtil;
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        
                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        
class GDGameCommandFactory
            : public virtual Object
             {

    private: static GDGameCommandFactory* instance_owner();
    private: static GDGameCommandFactory* instance;

    public: static GDGameCommandFactory* getInstance();


            
    public: GDGameCommandFactory();
        
    public: Command* PHASE1_GD_LAYOUT;

    public: Command* TITLE_GD_LAYOUT;

};

            


        #endif //ORG_ALLBINARY_GAME_GDGAMECOMMANDFACTORY_H

        
        #if defined(JAVA_COMPLETE_TYPES) &amp;&amp; !defined(ORG_ALLBINARY_GAME_GDGAMECOMMANDFACTORY_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_GDGAMECOMMANDFACTORY_H_COMPLETE
        #if __has_include(&lt;javax/microedition/lcdui/Command.h&gt;)
#include &lt;javax/microedition/lcdui/Command.h&gt;
#endif
#if __has_include(&lt;org/allbinary/logic/string/StringUtil.h&gt;)
#include &lt;org/allbinary/logic/string/StringUtil.h&gt;
#endif

        #endif
//@@ABSOURCE@@
/*
                * 
                *  AllBinary Open License Version 1
                *  Copyright (c) 2011 AllBinary
                * 
                *  By agreeing to this license you and any business entity you represent are
                *  legally bound to the AllBinary Open License Version 1 legal agreement.
                * 
                *  You may obtain the AllBinary Open License Version 1 legal agreement from
                *  AllBinary or the root directory of AllBinary's AllBinary Platform repository.
                * 
                *  Created By: Travis Berthelot 
        */
        
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_GDGAMECOMMANDFACTORY_CPP
        #define ORG_ALLBINARY_GAME_GDGAMECOMMANDFACTORY_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/GDGameCommandFactory.h"
        
#include &lt;org/allbinary/game/init/GDGameStaticInitializerFactory.h&gt;
#include &lt;org/allbinary/logic/system/security/licensing/GDGameClientInformationInterfaceFactory.h&gt;

            #include &lt;cstdint&gt;
            #include &lt;memory&gt;
            #include &lt;string&gt;
            #include "java/lang/String.h"

        
            #include "java/lang/Object.h"
        
#include &lt;javax/microedition/lcdui/Command.h&gt;

      
#include &lt;org/allbinary/logic/string/StringUtil.h&gt;

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        

GDGameCommandFactory::GDGameCommandFactory() : PHASE1_GD_LAYOUT(new Command("</xsl:text><xsl:value-of select="translate(/game/layouts[1]/name,' ','')"/><xsl:text>", StringUtil::getInstance()-&gt;EMPTY_STRING, Command::SCREEN, 1)), TITLE_GD_LAYOUT(new Command("Title", StringUtil::getInstance()-&gt;EMPTY_STRING, Command::SCREEN, 1)) {
        }
        auto GDGameCommandFactory::instance_owner() -&gt; GDGameCommandFactory* { static std::unique_ptr&lt;GDGameCommandFactory&gt; value(new GDGameCommandFactory()); return value.get(); }
GDGameCommandFactory* GDGameCommandFactory::instance = nullptr;

    auto GDGameCommandFactory::getInstance() -&gt; GDGameCommandFactory* { return instance_owner(); }




        #endif //ORG_ALLBINARY_GAME_GDGAMECOMMANDFACTORY_CPP</xsl:text>
</xsl:template>
</xsl:stylesheet>
