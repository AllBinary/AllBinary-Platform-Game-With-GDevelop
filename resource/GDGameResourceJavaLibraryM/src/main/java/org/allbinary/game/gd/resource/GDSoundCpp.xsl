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
        



        #ifndef ORG_ALLBINARY_GAME_GD_RESOURCE_GD</xsl:text><xsl:value-of select="translate($GDNAME,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>SOUND_H
        #define ORG_ALLBINARY_GAME_GD_RESOURCE_GD</xsl:text><xsl:value-of select="translate($GDNAME,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>SOUND_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include &lt;cstdint&gt;
            #include &lt;memory&gt;
            #include &lt;string&gt;
            #include "java/lang/String.h"
        
class Sound;
#include &lt;org/allbinary/media/audio/CompositeSound.h&gt;
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        
                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        
class GD</xsl:text><xsl:value-of select="$GDNAME"/><xsl:text>Sound: public CompositeSound {

    private: static Sound* soundInterface;

    public: static Sound* getInstance();

private: GD</xsl:text><xsl:value-of select="$GDNAME"/><xsl:text>Sound();

    public: int32_t getDuration();


};

            


        #endif //ORG_ALLBINARY_GAME_GD_RESOURCE_GD</xsl:text><xsl:value-of select="translate($GDNAME,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>SOUND_H

        
        #if defined(JAVA_COMPLETE_TYPES) &amp;&amp; !defined(ORG_ALLBINARY_GAME_GD_RESOURCE_GD</xsl:text><xsl:value-of select="translate($GDNAME,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>SOUND_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_GD_RESOURCE_GD</xsl:text><xsl:value-of select="translate($GDNAME,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>SOUND_H_COMPLETE
        #if __has_include(&lt;org/allbinary/media/audio/Sound.h&gt;)
#include &lt;org/allbinary/media/audio/Sound.h&gt;
#endif
#if __has_include(&lt;org/allbinary/media/audio/CompositeSound.h&gt;)
#include &lt;org/allbinary/media/audio/CompositeSound.h&gt;
#endif

        #endif
//@@ABSOURCE@@
/* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_GD_RESOURCE_GD</xsl:text><xsl:value-of select="translate($GDNAME,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>SOUND_CPP
        #define ORG_ALLBINARY_GAME_GD_RESOURCE_GD</xsl:text><xsl:value-of select="translate($GDNAME,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>SOUND_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/gd/resource/GD</xsl:text><xsl:value-of select="$GDNAME"/><xsl:text>Sound.h"
        

            #include &lt;cstdint&gt;
            #include &lt;memory&gt;
            #include &lt;string&gt;
            #include "java/lang/String.h"

        
#include &lt;org/allbinary/media/audio/Sound.h&gt;

      
#include &lt;org/allbinary/media/audio/CompositeSound.h&gt;

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        
decltype(GD</xsl:text><xsl:value-of select="$GDNAME"/><xsl:text>Sound::soundInterface) GD</xsl:text><xsl:value-of select="$GDNAME"/><xsl:text>Sound::soundInterface = new GD</xsl:text><xsl:value-of select="$GDNAME"/><xsl:text>Sound();

GD</xsl:text><xsl:value-of select="$GDNAME"/><xsl:text>Sound::GD</xsl:text><xsl:value-of select="$GDNAME"/><xsl:text>Sound() : CompositeSound("resource:/wav/</xsl:text><xsl:value-of select="$GD_FILE_NAME"/><xsl:text>.wav"){

                        //super/this constructor call is in the constructor initializer list.
                        

                            //For kotlin this is before the body of the constructor.
                    
}


    auto GD</xsl:text><xsl:value-of select="$GDNAME"/><xsl:text>Sound::getInstance() -&gt; Sound*{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return GD</xsl:text><xsl:value-of select="$GDNAME"/><xsl:text>Sound::soundInterface;
}


    auto GD</xsl:text><xsl:value-of select="$GDNAME"/><xsl:text>Sound::getDuration() -&gt; int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return </xsl:text><xsl:value-of select="$GD_DURATION"/><xsl:text>;
}




        #endif //ORG_ALLBINARY_GAME_GD_RESOURCE_GD</xsl:text><xsl:value-of select="translate($GDNAME,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>SOUND_CPP</xsl:text>
</xsl:template>
</xsl:stylesheet>
