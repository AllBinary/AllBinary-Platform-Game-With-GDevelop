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
<xsl:call-template name="part9437"/>
</xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene or node partition</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="part0">
<xsl:text>/*instancesAsString=,:Ship,Overlay:Left,Overlay:Right,Overlay:Fire,:Count,:ScoreNUM,:ScoreTEXT,:BombTextNUM,Below:Background,
        */
        
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_GD0SPECIALANIMATIONRESOURCES_H
        #define ORG_ALLBINARY_GAME_CANVAS_GD0SPECIALANIMATIONRESOURCES_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include &lt;cstdint&gt;
            #include &lt;memory&gt;
            #include &lt;string&gt;
            #include "java/lang/String.h"
        
class AnimationBehavior;
#include &lt;org/allbinary/animation/special/SpecialAnimation.h&gt;
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        
                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        //Layout name=</xsl:text><xsl:value-of select="translate(/game/layouts[1]/name,' ','')"/><xsl:text>
class GD0SpecialAnimationResources: public SpecialAnimation {

    private: static GD0SpecialAnimationResources* instance_owner();
    private: static GD0SpecialAnimationResources* instance;

    public: static GD0SpecialAnimationResources* getInstance();

private: GD0SpecialAnimationResources();

    public: const std::string INVADER1_IMAGE_ARRAY_NAME = "Invader1_image_array";

    public: const std::string INVADER1_ANIMATION_NAME = "Invader1_animation";

    public: const std::string INVADER1_PROCEDURAL_ANIMATION_NAME = "Invader1_procedural_animation";

    public: const std::string INVADER1_RECTANGLE_NAME = "Invader1_rectangle";

    public: const std::string INVADER2_IMAGE_ARRAY_NAME = "Invader2_image_array";

    public: const std::string INVADER2_ANIMATION_NAME = "Invader2_animation";

    public: const std::string INVADER2_PROCEDURAL_ANIMATION_NAME = "Invader2_procedural_animation";

    public: const std::string INVADER2_RECTANGLE_NAME = "Invader2_rectangle";

    public: const std::string INVADER3_IMAGE_ARRAY_NAME = "Invader3_image_array";

    public: const std::string INVADER3_ANIMATION_NAME = "Invader3_animation";

    public: const std::string INVADER3_PROCEDURAL_ANIMATION_NAME = "Invader3_procedural_animation";

    public: const std::string INVADER3_RECTANGLE_NAME = "Invader3_rectangle";

    public: const std::string SHIP_IMAGE_ARRAY_NAME = "Ship_image_array";

    public: const std::string SHIP_ANIMATION_NAME = "Ship_animation";

    public: const std::string SHIP_PROCEDURAL_ANIMATION_NAME = "Ship_procedural_animation";

    public: const std::string SHIP_RECTANGLE_NAME = "Ship_rectangle";

    public: const std::string BACKGROUND_IMAGE_ARRAY_NAME = "Background_image_array";

    public: const std::string BACKGROUND_ANIMATION_NAME = "Background_animation";

    public: const std::string BACKGROUND_PROCEDURAL_ANIMATION_NAME = "Background_procedural_animation";

    public: const std::string BACKGROUND_RECTANGLE_NAME = "Background_rectangle";

    public: const std::string BULLET_IMAGE_ARRAY_NAME = "Bullet_image_array";

    public: const std::string BULLET_ANIMATION_NAME = "Bullet_animation";

    public: const std::string BULLET_PROCEDURAL_ANIMATION_NAME = "Bullet_procedural_animation";

    public: const std::string BULLET_RECTANGLE_NAME = "Bullet_rectangle";

    public: const std::string LEFT_IMAGE_ARRAY_NAME = "Left_image_array";

    public: const std::string LEFT_ANIMATION_NAME = "Left_animation";

    public: const std::string LEFT_PROCEDURAL_ANIMATION_NAME = "Left_procedural_animation";

    public: const std::string LEFT_RECTANGLE_NAME = "Left_rectangle";

    public: const std::string RIGHT_IMAGE_ARRAY_NAME = "Right_image_array";

    public: const std::string RIGHT_ANIMATION_NAME = "Right_animation";

    public: const std::string RIGHT_PROCEDURAL_ANIMATION_NAME = "Right_procedural_animation";

    public: const std::string RIGHT_RECTANGLE_NAME = "Right_rectangle";

    public: const std::string FIRE_IMAGE_ARRAY_NAME = "Fire_image_array";

    public: const std::string FIRE_ANIMATION_NAME = "Fire_animation";

    public: const std::string FIRE_PROCEDURAL_ANIMATION_NAME = "Fire_procedural_animation";

    public: const std::string FIRE_RECTANGLE_NAME = "Fire_rectangle";

    public: const std::string SCORETEXT_IMAGE_ARRAY_NAME = "ScoreTEXT_image_array";

    public: const std::string SCORETEXT_ANIMATION_NAME = "ScoreTEXT_animation";

    public: const std::string SCORETEXT_PROCEDURAL_ANIMATION_NAME = "ScoreTEXT_procedural_animation";

    public: const std::string SCORETEXT_RECTANGLE_NAME = "ScoreTEXT_rectangle";

    public: const std::string SCORENUM_IMAGE_ARRAY_NAME = "ScoreNUM_image_array";

    public: const std::string SCORENUM_ANIMATION_NAME = "ScoreNUM_animation";

    public: const std::string SCORENUM_PROCEDURAL_ANIMATION_NAME = "ScoreNUM_procedural_animation";

    public: const std::string SCORENUM_RECTANGLE_NAME = "ScoreNUM_rectangle";

    public: const std::string UFO_IMAGE_ARRAY_NAME = "UFO_image_array";

    public: const std::string UFO_ANIMATION_NAME = "UFO_animation";

    public: const std::string UFO_PROCEDURAL_ANIMATION_NAME = "UFO_procedural_animation";

    public: const std::string UFO_RECTANGLE_NAME = "UFO_rectangle";

    public: const std::string BOMB_IMAGE_ARRAY_NAME = "Bomb_image_array";

    public: const std::string BOMB_ANIMATION_NAME = "Bomb_animation";

    public: const std::string BOMB_PROCEDURAL_ANIMATION_NAME = "Bomb_procedural_animation";

    public: const std::string BOMB_RECTANGLE_NAME = "Bomb_rectangle";

    public: const std::string COUNT_IMAGE_ARRAY_NAME = "Count_image_array";

    public: const std::string COUNT_ANIMATION_NAME = "Count_animation";

    public: const std::string COUNT_PROCEDURAL_ANIMATION_NAME = "Count_procedural_animation";

    public: const std::string COUNT_RECTANGLE_NAME = "Count_rectangle";

    public: const std::string BOMBTEXTNUM_IMAGE_ARRAY_NAME = "BombTextNUM_image_array";

    public: const std::string BOMBTEXTNUM_ANIMATION_NAME = "BombTextNUM_animation";

    public: const std::string BOMBTEXTNUM_PROCEDURAL_ANIMATION_NAME = "BombTextNUM_procedural_animation";

    public: const std::string BOMBTEXTNUM_RECTANGLE_NAME = "BombTextNUM_rectangle";

    public: const std::string BASE_IMAGE_ARRAY_NAME = "Base_image_array";

    public: const std::string BASE_ANIMATION_NAME = "Base_animation";

    public: const std::string BASE_PROCEDURAL_ANIMATION_NAME = "Base_procedural_animation";

    public: const std::string BASE_RECTANGLE_NAME = "Base_rectangle";


};

            


        #endif //ORG_ALLBINARY_GAME_CANVAS_GD0SPECIALANIMATIONRESOURCES_H

        
        #if defined(JAVA_COMPLETE_TYPES) &amp;&amp; !defined(ORG_ALLBINARY_GAME_CANVAS_GD0SPECIALANIMATIONRESOURCES_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_CANVAS_GD0SPECIALANIMATIONRESOURCES_H_COMPLETE
        #if __has_include(&lt;org/allbinary/animation/AnimationBehavior.h&gt;)
#include &lt;org/allbinary/animation/AnimationBehavior.h&gt;
#endif
#if __has_include(&lt;org/allbinary/animation/special/SpecialAnimation.h&gt;)
#include &lt;org/allbinary/animation/special/SpecialAnimation.h&gt;
#endif

        #endif
//@@ABSOURCE@@
/*instancesAsString=,:Ship,Overlay:Left,Overlay:Right,Overlay:Fire,:Count,:ScoreNUM,:ScoreTEXT,:BombTextNUM,Below:Background,
        */
        
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_GD0SPECIALANIMATIONRESOURCES_CPP
        #define ORG_ALLBINARY_GAME_CANVAS_GD0SPECIALANIMATIONRESOURCES_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/canvas/GD0SpecialAnimationResources.h"
        
#include &lt;org/allbinary/game/init/GDGameStaticInitializerFactory.h&gt;
#include &lt;org/allbinary/logic/system/security/licensing/GDGameClientInformationInterfaceFactory.h&gt;

            #include &lt;cstdint&gt;
            #include &lt;memory&gt;
            #include &lt;string&gt;
            #include "java/lang/String.h"

        
#include &lt;org/allbinary/animation/AnimationBehavior.h&gt;

      
#include &lt;org/allbinary/animation/special/SpecialAnimation.h&gt;

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        //Layout name=</xsl:text><xsl:value-of select="translate(/game/layouts[1]/name,' ','')"/><xsl:text>
auto GD0SpecialAnimationResources::instance_owner() -&gt; GD0SpecialAnimationResources* { static std::unique_ptr&lt;GD0SpecialAnimationResources&gt; value(new GD0SpecialAnimationResources()); return value.get(); }
GD0SpecialAnimationResources* GD0SpecialAnimationResources::instance = nullptr;

    auto GD0SpecialAnimationResources::getInstance() -&gt; GD0SpecialAnimationResources* { return instance_owner(); }


GD0SpecialAnimationResources::GD0SpecialAnimationResources() : SpecialAnimation(AnimationBehavior::getInstance()){

                        //super/this constructor call is in the constructor initializer list.
                        

                            //For kotlin this is before the body of the constructor.
                    
}




        #endif //ORG_ALLBINARY_GAME_CANVAS_GD0SPECIALANIMATIONRESOURCES_CPP</xsl:text>
</xsl:template>

<xsl:template name="part9437">
<xsl:text>/*instancesAsString=,:Title,:Instruction2,:Background,:Instruction1,:Instruction1b,
        */
        
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_GD1SPECIALANIMATIONRESOURCES_H
        #define ORG_ALLBINARY_GAME_CANVAS_GD1SPECIALANIMATIONRESOURCES_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include &lt;cstdint&gt;
            #include &lt;memory&gt;
            #include &lt;string&gt;
            #include "java/lang/String.h"
        
class AnimationBehavior;
#include &lt;org/allbinary/animation/special/SpecialAnimation.h&gt;
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        
                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        //Layout name=Title
class GD1SpecialAnimationResources: public SpecialAnimation {

    private: static GD1SpecialAnimationResources* instance_owner();
    private: static GD1SpecialAnimationResources* instance;

    public: static GD1SpecialAnimationResources* getInstance();

private: GD1SpecialAnimationResources();

    public: const std::string BACKGROUND_IMAGE_ARRAY_NAME = "Background_image_array";

    public: const std::string BACKGROUND_ANIMATION_NAME = "Background_animation";

    public: const std::string BACKGROUND_PROCEDURAL_ANIMATION_NAME = "Background_procedural_animation";

    public: const std::string BACKGROUND_RECTANGLE_NAME = "Background_rectangle";

    public: const std::string TITLE_IMAGE_ARRAY_NAME = "Title_image_array";

    public: const std::string TITLE_ANIMATION_NAME = "Title_animation";

    public: const std::string TITLE_PROCEDURAL_ANIMATION_NAME = "Title_procedural_animation";

    public: const std::string TITLE_RECTANGLE_NAME = "Title_rectangle";

    public: const std::string INSTRUCTION1_IMAGE_ARRAY_NAME = "Instruction1_image_array";

    public: const std::string INSTRUCTION1_ANIMATION_NAME = "Instruction1_animation";

    public: const std::string INSTRUCTION1_PROCEDURAL_ANIMATION_NAME = "Instruction1_procedural_animation";

    public: const std::string INSTRUCTION1_RECTANGLE_NAME = "Instruction1_rectangle";

    public: const std::string INSTRUCTION2_IMAGE_ARRAY_NAME = "Instruction2_image_array";

    public: const std::string INSTRUCTION2_ANIMATION_NAME = "Instruction2_animation";

    public: const std::string INSTRUCTION2_PROCEDURAL_ANIMATION_NAME = "Instruction2_procedural_animation";

    public: const std::string INSTRUCTION2_RECTANGLE_NAME = "Instruction2_rectangle";

    public: const std::string INSTRUCTION1B_IMAGE_ARRAY_NAME = "Instruction1b_image_array";

    public: const std::string INSTRUCTION1B_ANIMATION_NAME = "Instruction1b_animation";

    public: const std::string INSTRUCTION1B_PROCEDURAL_ANIMATION_NAME = "Instruction1b_procedural_animation";

    public: const std::string INSTRUCTION1B_RECTANGLE_NAME = "Instruction1b_rectangle";


};

            


        #endif //ORG_ALLBINARY_GAME_CANVAS_GD1SPECIALANIMATIONRESOURCES_H

        
        #if defined(JAVA_COMPLETE_TYPES) &amp;&amp; !defined(ORG_ALLBINARY_GAME_CANVAS_GD1SPECIALANIMATIONRESOURCES_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_CANVAS_GD1SPECIALANIMATIONRESOURCES_H_COMPLETE
        #if __has_include(&lt;org/allbinary/animation/AnimationBehavior.h&gt;)
#include &lt;org/allbinary/animation/AnimationBehavior.h&gt;
#endif
#if __has_include(&lt;org/allbinary/animation/special/SpecialAnimation.h&gt;)
#include &lt;org/allbinary/animation/special/SpecialAnimation.h&gt;
#endif

        #endif
//@@ABSOURCE@@
/*instancesAsString=,:Title,:Instruction2,:Background,:Instruction1,:Instruction1b,
        */
        
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_GD1SPECIALANIMATIONRESOURCES_CPP
        #define ORG_ALLBINARY_GAME_CANVAS_GD1SPECIALANIMATIONRESOURCES_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/canvas/GD1SpecialAnimationResources.h"
        
#include &lt;org/allbinary/game/init/GDGameStaticInitializerFactory.h&gt;
#include &lt;org/allbinary/logic/system/security/licensing/GDGameClientInformationInterfaceFactory.h&gt;

            #include &lt;cstdint&gt;
            #include &lt;memory&gt;
            #include &lt;string&gt;
            #include "java/lang/String.h"

        
#include &lt;org/allbinary/animation/AnimationBehavior.h&gt;

      
#include &lt;org/allbinary/animation/special/SpecialAnimation.h&gt;

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        //Layout name=Title
auto GD1SpecialAnimationResources::instance_owner() -&gt; GD1SpecialAnimationResources* { static std::unique_ptr&lt;GD1SpecialAnimationResources&gt; value(new GD1SpecialAnimationResources()); return value.get(); }
GD1SpecialAnimationResources* GD1SpecialAnimationResources::instance = nullptr;

    auto GD1SpecialAnimationResources::getInstance() -&gt; GD1SpecialAnimationResources* { return instance_owner(); }


GD1SpecialAnimationResources::GD1SpecialAnimationResources() : SpecialAnimation(AnimationBehavior::getInstance()){

                        //super/this constructor call is in the constructor initializer list.
                        

                            //For kotlin this is before the body of the constructor.
                    
}




        #endif //ORG_ALLBINARY_GAME_CANVAS_GD1SPECIALANIMATIONRESOURCES_CPP</xsl:text>
</xsl:template>
</xsl:stylesheet>
