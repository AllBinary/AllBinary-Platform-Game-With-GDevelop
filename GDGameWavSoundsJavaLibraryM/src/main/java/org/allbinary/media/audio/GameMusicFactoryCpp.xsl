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
<xsl:call-template name="part4835"/>
</xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene or node partition</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="part0">
<xsl:text>/*game
        */
        
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_MEDIA_AUDIO_GD0GAMEMUSICFACTORY_H
        #define ORG_ALLBINARY_MEDIA_AUDIO_GD0GAMEMUSICFACTORY_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include &lt;cstdint&gt;
            #include &lt;memory&gt;
            #include &lt;string&gt;
            #include "java/lang/String.h"
        
            #include "java/lang/Object.h"
        
            #include "java/lang/Exception.h"
        
class CommonStrings;



class LogUtil;

class BasicArrayList;
class BasicArrayListD;
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        
                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        //Layout name=</xsl:text><xsl:value-of select="translate(/game/layouts[1]/name,' ','')"/><xsl:text>
class GD0GameMusicFactory
            : public virtual Object
             {

    private: static GD0GameMusicFactory* instance_owner();
    private: static GD0GameMusicFactory* instance;

    public: static GD0GameMusicFactory* getInstance();

    private: LogUtil* logUtil;

    private: CommonStrings* commonStrings;

    public: BasicArrayList* soundList;

public: GD0GameMusicFactory();

};

            


        #endif //ORG_ALLBINARY_MEDIA_AUDIO_GD0GAMEMUSICFACTORY_H

        
        #if defined(JAVA_COMPLETE_TYPES) &amp;&amp; !defined(ORG_ALLBINARY_MEDIA_AUDIO_GD0GAMEMUSICFACTORY_H_COMPLETE)
        #define ORG_ALLBINARY_MEDIA_AUDIO_GD0GAMEMUSICFACTORY_H_COMPLETE
        #if __has_include(&lt;org/allbinary/string/CommonStrings.h&gt;)
#include &lt;org/allbinary/string/CommonStrings.h&gt;
#endif



#if __has_include(&lt;org/allbinary/logic/communication/log/LogUtil.h&gt;)
#include &lt;org/allbinary/logic/communication/log/LogUtil.h&gt;
#endif

#if __has_include(&lt;org/allbinary/util/BasicArrayList.h&gt;)
#include &lt;org/allbinary/util/BasicArrayList.h&gt;
#endif
#if __has_include(&lt;org/allbinary/util/BasicArrayListD.h&gt;)
#include &lt;org/allbinary/util/BasicArrayListD.h&gt;
#endif

        #endif
//@@ABSOURCE@@
/*game
        */
        
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_MEDIA_AUDIO_GD0GAMEMUSICFACTORY_CPP
        #define ORG_ALLBINARY_MEDIA_AUDIO_GD0GAMEMUSICFACTORY_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/media/audio/GD0GameMusicFactory.h"
        
#include &lt;org/allbinary/game/init/GDGameStaticInitializerFactory.h&gt;
#include &lt;org/allbinary/logic/system/security/licensing/GDGameClientInformationInterfaceFactory.h&gt;

            #include &lt;cstdint&gt;
            #include &lt;memory&gt;
            #include &lt;string&gt;
            #include "java/lang/String.h"

        
            #include "java/lang/Object.h"
        
            #include "java/lang/Exception.h"
        
#include &lt;org/allbinary/string/CommonStrings.h&gt;

      
#include &lt;org/allbinary/string/CommonSeps.h&gt;

      
#include &lt;org/allbinary/logic/string/StringUtil.h&gt;

      
#include &lt;org/allbinary/logic/communication/log/LogFactory.h&gt;

      
#include &lt;org/allbinary/logic/communication/log/LogUtil.h&gt;

      
#include &lt;org/allbinary/util/ArrayUtil.h&gt;

      
#include &lt;org/allbinary/util/BasicArrayList.h&gt;

      
#include &lt;org/allbinary/util/BasicArrayListD.h&gt;

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        //Layout name=</xsl:text><xsl:value-of select="translate(/game/layouts[1]/name,' ','')"/><xsl:text>
auto GD0GameMusicFactory::instance_owner() -&gt; GD0GameMusicFactory* { static std::unique_ptr&lt;GD0GameMusicFactory&gt; value(new GD0GameMusicFactory()); return value.get(); }
GD0GameMusicFactory* GD0GameMusicFactory::instance = nullptr;

    auto GD0GameMusicFactory::getInstance() -&gt; GD0GameMusicFactory* { return instance_owner(); }


GD0GameMusicFactory::GD0GameMusicFactory() : logUtil(LogUtil::getInstance()), commonStrings(CommonStrings::getInstance()), soundList(new BasicArrayListD()){

        try {
            this-&gt;logUtil-&gt;putF(this-&gt;commonStrings-&gt;CONSTRUCTOR, this, this-&gt;commonStrings-&gt;CONSTRUCTOR);
    

                //: 
} catch(Exception&amp; e) 
            {
this-&gt;logUtil-&gt;put(this-&gt;commonStrings-&gt;EXCEPTION, this, this-&gt;commonStrings-&gt;CONSTRUCTOR, &amp;e);
    
}

}




        #endif //ORG_ALLBINARY_MEDIA_AUDIO_GD0GAMEMUSICFACTORY_CPP</xsl:text>
</xsl:template>

<xsl:template name="part4835">
<xsl:text>/*game
        */
        
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_MEDIA_AUDIO_GD1GAMEMUSICFACTORY_H
        #define ORG_ALLBINARY_MEDIA_AUDIO_GD1GAMEMUSICFACTORY_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include &lt;cstdint&gt;
            #include &lt;memory&gt;
            #include &lt;string&gt;
            #include "java/lang/String.h"
        
            #include "java/lang/Object.h"
        
            #include "java/lang/Exception.h"
        
class CommonStrings;



class LogUtil;

class BasicArrayList;
class BasicArrayListD;
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        
                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        //Layout name=Title
class GD1GameMusicFactory
            : public virtual Object
             {

    private: static GD1GameMusicFactory* instance_owner();
    private: static GD1GameMusicFactory* instance;

    public: static GD1GameMusicFactory* getInstance();

    private: LogUtil* logUtil;

    private: CommonStrings* commonStrings;

    public: BasicArrayList* soundList;

public: GD1GameMusicFactory();

};

            


        #endif //ORG_ALLBINARY_MEDIA_AUDIO_GD1GAMEMUSICFACTORY_H

        
        #if defined(JAVA_COMPLETE_TYPES) &amp;&amp; !defined(ORG_ALLBINARY_MEDIA_AUDIO_GD1GAMEMUSICFACTORY_H_COMPLETE)
        #define ORG_ALLBINARY_MEDIA_AUDIO_GD1GAMEMUSICFACTORY_H_COMPLETE
        #if __has_include(&lt;org/allbinary/string/CommonStrings.h&gt;)
#include &lt;org/allbinary/string/CommonStrings.h&gt;
#endif



#if __has_include(&lt;org/allbinary/logic/communication/log/LogUtil.h&gt;)
#include &lt;org/allbinary/logic/communication/log/LogUtil.h&gt;
#endif

#if __has_include(&lt;org/allbinary/util/BasicArrayList.h&gt;)
#include &lt;org/allbinary/util/BasicArrayList.h&gt;
#endif
#if __has_include(&lt;org/allbinary/util/BasicArrayListD.h&gt;)
#include &lt;org/allbinary/util/BasicArrayListD.h&gt;
#endif

        #endif
//@@ABSOURCE@@
/*game
        */
        
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_MEDIA_AUDIO_GD1GAMEMUSICFACTORY_CPP
        #define ORG_ALLBINARY_MEDIA_AUDIO_GD1GAMEMUSICFACTORY_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/media/audio/GD1GameMusicFactory.h"
        
#include &lt;org/allbinary/game/init/GDGameStaticInitializerFactory.h&gt;
#include &lt;org/allbinary/logic/system/security/licensing/GDGameClientInformationInterfaceFactory.h&gt;

            #include &lt;cstdint&gt;
            #include &lt;memory&gt;
            #include &lt;string&gt;
            #include "java/lang/String.h"

        
            #include "java/lang/Object.h"
        
            #include "java/lang/Exception.h"
        
#include &lt;org/allbinary/string/CommonStrings.h&gt;

      
#include &lt;org/allbinary/string/CommonSeps.h&gt;

      
#include &lt;org/allbinary/logic/string/StringUtil.h&gt;

      
#include &lt;org/allbinary/logic/communication/log/LogFactory.h&gt;

      
#include &lt;org/allbinary/logic/communication/log/LogUtil.h&gt;

      
#include &lt;org/allbinary/util/ArrayUtil.h&gt;

      
#include &lt;org/allbinary/util/BasicArrayList.h&gt;

      
#include &lt;org/allbinary/util/BasicArrayListD.h&gt;

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        //Layout name=Title
auto GD1GameMusicFactory::instance_owner() -&gt; GD1GameMusicFactory* { static std::unique_ptr&lt;GD1GameMusicFactory&gt; value(new GD1GameMusicFactory()); return value.get(); }
GD1GameMusicFactory* GD1GameMusicFactory::instance = nullptr;

    auto GD1GameMusicFactory::getInstance() -&gt; GD1GameMusicFactory* { return instance_owner(); }


GD1GameMusicFactory::GD1GameMusicFactory() : logUtil(LogUtil::getInstance()), commonStrings(CommonStrings::getInstance()), soundList(new BasicArrayListD()){

        try {
            this-&gt;logUtil-&gt;putF(this-&gt;commonStrings-&gt;CONSTRUCTOR, this, this-&gt;commonStrings-&gt;CONSTRUCTOR);
    

                //: 
} catch(Exception&amp; e) 
            {
this-&gt;logUtil-&gt;put(this-&gt;commonStrings-&gt;EXCEPTION, this, this-&gt;commonStrings-&gt;CONSTRUCTOR, &amp;e);
    
}

}




        #endif //ORG_ALLBINARY_MEDIA_AUDIO_GD1GAMEMUSICFACTORY_CPP</xsl:text>
</xsl:template>
</xsl:stylesheet>
