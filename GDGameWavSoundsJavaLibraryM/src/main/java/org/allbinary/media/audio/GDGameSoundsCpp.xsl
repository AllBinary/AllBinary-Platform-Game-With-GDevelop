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
<xsl:text>/*game
        */
        
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_MEDIA_AUDIO_GDGAMESOUNDS_H
        #define ORG_ALLBINARY_MEDIA_AUDIO_GDGAMESOUNDS_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include &lt;vector&gt;
        
            #include &lt;cstdint&gt;
            #include &lt;memory&gt;
            #include &lt;string&gt;
            #include "java/lang/String.h"
        
            #include "java/lang/Exception.h"
        
class BasicArrayList;
class BasicArrayListD;
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #include "org/allbinary/media/audio/BaseSoundsFactory.h"
#if !__has_include("org/allbinary/media/audio/Sound.h") &amp;&amp; __has_include("Sound.h")
#include "Sound.h"
#else
class Sound;
#endif
#if !__has_include("org/allbinary/media/audio/SelectSound.h") &amp;&amp; __has_include("SelectSound.h")
#include "SelectSound.h"
#else
class SelectSound;
#endif
#if !__has_include("org/allbinary/media/audio/ErrorSound.h") &amp;&amp; __has_include("ErrorSound.h")
#include "ErrorSound.h"
#else
class ErrorSound;
#endif
#if !__has_include("org/allbinary/media/audio/GD0GameMusicFactory.h") &amp;&amp; __has_include("GD0GameMusicFactory.h")
#include "GD0GameMusicFactory.h"
#else
class GD0GameMusicFactory;
#endif
#if !__has_include("org/allbinary/media/audio/GD0GameSoundsFactory.h") &amp;&amp; __has_include("GD0GameSoundsFactory.h")
#include "GD0GameSoundsFactory.h"
#else
class GD0GameSoundsFactory;
#endif
#if !__has_include("org/allbinary/media/audio/GD1GameMusicFactory.h") &amp;&amp; __has_include("GD1GameMusicFactory.h")
#include "GD1GameMusicFactory.h"
#else
class GD1GameMusicFactory;
#endif
#if !__has_include("org/allbinary/media/audio/GD1GameSoundsFactory.h") &amp;&amp; __has_include("GD1GameSoundsFactory.h")
#include "GD1GameSoundsFactory.h"
#else
class GD1GameSoundsFactory;
#endif

                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        
class GDGameSounds: public BaseSoundsFactory {


            
    public: GDGameSounds();
        
    private: std::vector&lt;Sound*&gt; soundInterfaceArray;

    public: void init();

                //@Throws(Exception.constructor)
            
    public: std::vector&lt;Sound*&gt; getSoundInterfaceArray();


};

            


        #endif //ORG_ALLBINARY_MEDIA_AUDIO_GDGAMESOUNDS_H

        
        #if defined(JAVA_COMPLETE_TYPES) &amp;&amp; !defined(ORG_ALLBINARY_MEDIA_AUDIO_GDGAMESOUNDS_H_COMPLETE)
        #define ORG_ALLBINARY_MEDIA_AUDIO_GDGAMESOUNDS_H_COMPLETE
        #if __has_include(&lt;org/allbinary/util/BasicArrayList.h&gt;)
#include &lt;org/allbinary/util/BasicArrayList.h&gt;
#endif
#if __has_include(&lt;org/allbinary/util/BasicArrayListD.h&gt;)
#include &lt;org/allbinary/util/BasicArrayListD.h&gt;
#endif
#if __has_include("org/allbinary/media/audio/BaseSoundsFactory.h")
#include "org/allbinary/media/audio/BaseSoundsFactory.h"
#endif
#if __has_include("org/allbinary/media/audio/Sound.h")
#include "org/allbinary/media/audio/Sound.h"
#endif
#if __has_include("org/allbinary/media/audio/SelectSound.h")
#include "org/allbinary/media/audio/SelectSound.h"
#endif
#if __has_include("org/allbinary/media/audio/ErrorSound.h")
#include "org/allbinary/media/audio/ErrorSound.h"
#endif
#if __has_include("org/allbinary/media/audio/GD0GameMusicFactory.h")
#include "org/allbinary/media/audio/GD0GameMusicFactory.h"
#endif
#if __has_include("org/allbinary/media/audio/GD0GameSoundsFactory.h")
#include "org/allbinary/media/audio/GD0GameSoundsFactory.h"
#endif
#if __has_include("org/allbinary/media/audio/GD1GameMusicFactory.h")
#include "org/allbinary/media/audio/GD1GameMusicFactory.h"
#endif
#if __has_include("org/allbinary/media/audio/GD1GameSoundsFactory.h")
#include "org/allbinary/media/audio/GD1GameSoundsFactory.h"
#endif

        #endif
//@@ABSOURCE@@
/*game
        */
        
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_MEDIA_AUDIO_GDGAMESOUNDS_CPP
        #define ORG_ALLBINARY_MEDIA_AUDIO_GDGAMESOUNDS_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/media/audio/GDGameSounds.h"
        
#include &lt;org/allbinary/canvas/GameStatisticsFactory.h&gt;
#include &lt;org/allbinary/game/combat/damage/AnimationDamageFloaters.h&gt;
#include &lt;org/allbinary/game/combat/damage/PtsDamageFloaters.h&gt;
#include &lt;org/allbinary/util/ImmutableBasicArrayList.h&gt;
#include &lt;org/allbinary/game/init/GDGameStaticInitializerFactory.h&gt;
#include &lt;org/allbinary/input/motion/button/CurrentlyPressedTouchButtonSingletonDebug.h&gt;
#include &lt;org/allbinary/logic/system/security/licensing/GDGameClientInformationInterfaceFactory.h&gt;

            #include &lt;vector&gt;
        
            #include &lt;cstdint&gt;
            #include &lt;memory&gt;
            #include &lt;string&gt;
            #include "java/lang/String.h"

        
            #include "java/lang/Exception.h"
        
#include &lt;org/allbinary/util/BasicArrayList.h&gt;

      
#include &lt;org/allbinary/util/BasicArrayListD.h&gt;

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if __has_include("org/allbinary/media/audio/BaseSoundsFactory.h")
#include "org/allbinary/media/audio/BaseSoundsFactory.h"
#elif __has_include("BaseSoundsFactory.h")
#include "BaseSoundsFactory.h"
#endif
#if __has_include("org/allbinary/media/audio/Sound.h")
#include "org/allbinary/media/audio/Sound.h"
#elif __has_include("Sound.h")
#include "Sound.h"
#endif
#if __has_include("org/allbinary/media/audio/SelectSound.h")
#include "org/allbinary/media/audio/SelectSound.h"
#elif __has_include("SelectSound.h")
#include "SelectSound.h"
#endif
#if __has_include("org/allbinary/media/audio/ErrorSound.h")
#include "org/allbinary/media/audio/ErrorSound.h"
#elif __has_include("ErrorSound.h")
#include "ErrorSound.h"
#endif
#if __has_include("org/allbinary/media/audio/GD0GameMusicFactory.h")
#include "org/allbinary/media/audio/GD0GameMusicFactory.h"
#elif __has_include("GD0GameMusicFactory.h")
#include "GD0GameMusicFactory.h"
#endif
#if __has_include("org/allbinary/media/audio/GD0GameSoundsFactory.h")
#include "org/allbinary/media/audio/GD0GameSoundsFactory.h"
#elif __has_include("GD0GameSoundsFactory.h")
#include "GD0GameSoundsFactory.h"
#endif
#if __has_include("org/allbinary/media/audio/GD1GameMusicFactory.h")
#include "org/allbinary/media/audio/GD1GameMusicFactory.h"
#elif __has_include("GD1GameMusicFactory.h")
#include "GD1GameMusicFactory.h"
#endif
#if __has_include("org/allbinary/media/audio/GD1GameSoundsFactory.h")
#include "org/allbinary/media/audio/GD1GameSoundsFactory.h"
#elif __has_include("GD1GameSoundsFactory.h")
#include "GD1GameSoundsFactory.h"
#endif


GDGameSounds::GDGameSounds() : soundInterfaceArray({}) {
        }
        
    auto GDGameSounds::init() -&gt; void{

    int32_t index = 0;;
    

    BasicArrayList* list = new BasicArrayListD();;
    
([](auto* receiver, auto&amp;&amp;... values) -&gt; decltype(receiver-&gt;add(values...)) { if (auto* widget = dynamic_cast&lt;ImmutableBasicArrayList*&gt;(receiver)) return widget-&gt;ImmutableBasicArrayList::add(values...); return receiver-&gt;add(values...); }(list, SelectSound::getInstance()));;
    
([](auto* receiver, auto&amp;&amp;... values) -&gt; decltype(receiver-&gt;add(values...)) { if (auto* widget = dynamic_cast&lt;ImmutableBasicArrayList*&gt;(receiver)) return widget-&gt;ImmutableBasicArrayList::add(values...); return receiver-&gt;add(values...); }(list, ErrorSound::getInstance()));;
    

    GD0GameMusicFactory* gd0GameMusicFactory = GD0GameMusicFactory::getInstance();;
    
list-&gt;addAllList(gd0GameMusicFactory-&gt;soundList);
    

    GD0GameSoundsFactory* gd0GameSoundsFactory = GD0GameSoundsFactory::getInstance();;
    
list-&gt;addAllList(gd0GameSoundsFactory-&gt;soundList);
    

    GD1GameMusicFactory* gd1GameMusicFactory = GD1GameMusicFactory::getInstance();;
    
list-&gt;addAllList(gd1GameMusicFactory-&gt;soundList);
    

    GD1GameSoundsFactory* gd1GameSoundsFactory = GD1GameSoundsFactory::getInstance();;
    
list-&gt;addAllList(gd1GameSoundsFactory-&gt;soundList);
    

    int32_t size = list-&gt;size();;
    
this-&gt;soundInterfaceArray= std::vector&lt;Sound*&gt;(size);
    



        
                        for (
    int32_t index2 = 0;index2 &lt; size; index2++)
        {
this-&gt;soundInterfaceArray[index2]= dynamic_cast&lt;Sound*&gt;(list-&gt;get(index2));
    
}

}


                //@Throws(Exception.constructor)
            
    auto GDGameSounds::getSoundInterfaceArray() -&gt; std::vector&lt;Sound*&gt;{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this-&gt;soundInterfaceArray;
}




        #endif //ORG_ALLBINARY_MEDIA_AUDIO_GDGAMESOUNDS_CPP</xsl:text>
</xsl:template>
</xsl:stylesheet>
