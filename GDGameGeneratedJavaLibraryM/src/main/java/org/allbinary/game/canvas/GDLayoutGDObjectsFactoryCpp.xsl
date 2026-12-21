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
<xsl:call-template name="part12103"/>
<xsl:call-template name="part24175"/>
<xsl:call-template name="part36283"/>
<xsl:call-template name="part48451"/>
<xsl:call-template name="part60541"/>
<xsl:call-template name="part72627"/>
<xsl:call-template name="part84725"/>
<xsl:call-template name="part96837"/>
<xsl:call-template name="part108969"/>
</xsl:when>
<xsl:when test="$index=1">
<xsl:call-template name="part109451"/>
<xsl:call-template name="part121538"/>
<xsl:call-template name="part133647"/>
</xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene or node partition</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="part0">
<xsl:text>/*objectsGroupsAsString=,Enemy,
        */
        
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_GD0GDOBJECTSFACTORY_H
        #define ORG_ALLBINARY_GAME_CANVAS_GD0GDOBJECTSFACTORY_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include &lt;vector&gt;
        
            #include &lt;cstdint&gt;
            #include &lt;memory&gt;
            #include &lt;string&gt;
            #include "java/lang/String.h"
        
#include &lt;java/lang/JavaInnerConstruction.h&gt;

            #include "java/lang/Object.h"
        
            #include "java/lang/RuntimeException.h"
        



class GDUtil;
class GDExtensionGDNodes;



#include &lt;org/allbinary/game/layout/GDObject.h&gt;
#include &lt;org/allbinary/game/layout/GDObjectFactory.h&gt;
class BasicColorUtil;

class LogUtil;
class CommonStrings;
class StringUtil;
class BasicArrayList;
class BasicArrayListD;
class TsUtil;
class GDBehaviorUtil;

class PointFactory;
class NullUtil;
















                                        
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
//#include "org/allbinary/game/canvas/Enemy.h"
//class Invader1;
//class Invader1GDObjectClassGDObjectFactory;
//class Invader2;
//class Invader2GDObjectClassGDObjectFactory;
//class Invader3;
//class Invader3GDObjectClassGDObjectFactory;
//class Ship;
//class ShipGDObjectClassGDObjectFactory;
//class Background;
//class BackgroundGDObjectClassGDObjectFactory;
//class Bullet;
//class BulletGDObjectClassGDObjectFactory;
//class Left;
//class LeftGDObjectClassGDObjectFactory;
//class Right;
//class RightGDObjectClassGDObjectFactory;
//class Fire;
//class FireGDObjectClassGDObjectFactory;
//class ScoreTEXT;
//class ScoreTEXTGDObjectClassGDObjectFactory;
//class ScoreNUM;
//class ScoreNUMGDObjectClassGDObjectFactory;
//class UFOGDObjectClassGDObjectFactory;
//class Bomb;
//class BombGDObjectClassGDObjectFactory;
//class Count;
//class CountGDObjectClassGDObjectFactory;
//class BombTextNUM;
//class BombTextNUMGDObjectClassGDObjectFactory;
//class Base;
//class BaseGDObjectClassGDObjectFactory;
#if !__has_include("org/allbinary/game/canvas/EnemyGDObjectFactoryList.h") &amp;&amp; __has_include("EnemyGDObjectFactoryList.h")
#include "EnemyGDObjectFactoryList.h"
#else
class EnemyGDObjectFactoryList;
#endif

                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        //LayoutGDObjects name=</xsl:text><xsl:value-of select="translate(/game/layouts[1]/name,' ','')"/><xsl:text>
class GD0GDObjectsFactory
            : public virtual Object
             {
public: class Enemy;
public: class Invader1;
public: class Invader1GDObjectClassGDObjectFactory;
public: class Invader2;
public: class Invader2GDObjectClassGDObjectFactory;
public: class Invader3;
public: class Invader3GDObjectClassGDObjectFactory;
public: class Ship;
public: class ShipGDObjectClassGDObjectFactory;
public: class Background;
public: class BackgroundGDObjectClassGDObjectFactory;
public: class Bullet;
public: class BulletGDObjectClassGDObjectFactory;
public: class Left;
public: class LeftGDObjectClassGDObjectFactory;
public: class Right;
public: class RightGDObjectClassGDObjectFactory;
public: class Fire;
public: class FireGDObjectClassGDObjectFactory;
public: class ScoreTEXT;
public: class ScoreTEXTGDObjectClassGDObjectFactory;
public: class ScoreNUM;
public: class ScoreNUMGDObjectClassGDObjectFactory;
public: class UFO;
public: class UFOGDObjectClassGDObjectFactory;
public: class Bomb;
public: class BombGDObjectClassGDObjectFactory;
public: class Count;
public: class CountGDObjectClassGDObjectFactory;
public: class BombTextNUM;
public: class BombTextNUMGDObjectClassGDObjectFactory;
public: class Base;
public: class BaseGDObjectClassGDObjectFactory;

    private: static Object* instance;

    public: static GD0GDObjectsFactory* getInstanceOrCreate();

    public: static GD0GDObjectsFactory* getInstance();

    /*protected*/ public: LogUtil* logUtil;

    private: CommonStrings* commonStrings;

    private: StringUtil* stringUtil;

    private: PointFactory* pointFactory;

    private: BasicColorUtil* basicColorUtil;

    private: GDBehaviorUtil* gdBehaviorUtil;

    private: GDUtil* gdUtil;

    private: GDGameGlobals* gameGlobals;

    private: GDExtensionGDNodes* gdExtensionGDNodes;

    private: GD0SpecialAnimationGlobals* globals;
//ObjectsGroups - GDObject
//inner= member=true isStatic=
public: class Enemy: public GDObject {

    public: GD0GDObjectsFactory* outer = javaConstructingOuter&lt;decltype(outer)&gt;;
/*Static stuff is not allowed for CPP inner classes*//**/


    public: StringUtil* stringUtil;

    public: TsUtil* tsUtil;

public: Enemy(int32_t width, int32_t height, std::string name, std::string type);

    public: void reset();


};

            //Generic GDObject
//inner= member=true isStatic=
public: class Invader1: public Enemy {

    public: GD0GDObjectsFactory* outer = javaConstructingOuter&lt;decltype(outer)&gt;;
/*Static stuff is not allowed for CPP inner classes*//**/


    public: GD0SpecialAnimationGlobals* globals;

    public: StringUtil* stringUtil;

    public: TsUtil* tsUtil;

    public: std::vector&lt;std::string&gt; ANIMATION_NAMES;

public: Invader1(int32_t width, int32_t height, std::string name);

    public: std::string getAnimationFromIndex(int32_t index);

    public: std::string getAnimation(std::string animationName);

    public: bool setAnimation(std::string animationName);


};

            
//inner= member=true isStatic=
public: class Invader1GDObjectClassGDObjectFactory: public GDObjectFactory {

    public: GD0GDObjectsFactory* outer = javaConstructingOuter&lt;decltype(outer)&gt;;
/*Static stuff is not allowed for CPP inner classes*//**/



            
    public: Invader1GDObjectClassGDObjectFactory();
        
    public: GDObject* get(int32_t width, int32_t height, std::string name);


};

            
    public: GDObjectFactory* Invader1GDObjectFactory;
//Generic GDObject
//inner= member=true isStatic=
public: class Invader2: public Enemy {

    public: GD0GDObjectsFactory* outer = javaConstructingOuter&lt;decltype(outer)&gt;;
/*Static stuff is not allowed for CPP inner classes*//**/


    public: GD0SpecialAnimationGlobals* globals;

    public: StringUtil* stringUtil;

    public: TsUtil* tsUtil;

    public: std::vector&lt;std::string&gt; ANIMATION_NAMES;

public: Invader2(int32_t width, int32_t height, std::string name);

    public: std::string getAnimationFromIndex(int32_t index);

    public: std::string getAnimation(std::string animationName);

    public: bool setAnimation(std::string animationName);


};

            
//inner= member=true isStatic=
public: class Invader2GDObjectClassGDObjectFactory: public GDObjectFactory {

    public: GD0GDObjectsFactory* outer = javaConstructingOuter&lt;decltype(outer)&gt;;
/*Static stuff is not allowed for CPP inner classes*//**/



            
    public: Invader2GDObjectClassGDObjectFactory();
        
    public: GDObject* get(int32_t width, int32_t height, std::string name);


};

            
    public: GDObjectFactory* Invader2GDObjectFactory;
//Generic GDObject
//inner= member=true isStatic=
public: class Invader3: public Enemy {

    public: GD0GDObjectsFactory* outer = javaConstructingOuter&lt;decltype(outer)&gt;;
/*Static stuff is not allowed for CPP inner classes*//**/


    public: GD0SpecialAnimationGlobals* globals;

    public: StringUtil* stringUtil;

    public: TsUtil* tsUtil;

    public: std::vector&lt;std::string&gt; ANIMATION_NAMES;

public: Invader3(int32_t width, int32_t height, std::string name);

    public: std::string getAnimationFromIndex(int32_t index);

    public: std::string getAnimation(std::string animationName);

    public: bool setAnimation(std::string animationName);


};

            
//inner= member=true isStatic=
public: class Invader3GDObjectClassGDObjectFactory: public GDObjectFactory {

    public: GD0GDObjectsFactory* outer = javaConstructingOuter&lt;decltype(outer)&gt;;
/*Static stuff is not allowed for CPP inner classes*//**/



            
    public: Invader3GDObjectClassGDObjectFactory();
        
    public: GDObject* get(int32_t width, int32_t height, std::string name);


};

            
    public: GDObjectFactory* Invader3GDObjectFactory;
//Generic GDObject
//inner= member=true isStatic=
public: class Ship: public GDObject {

    public: GD0GDObjectsFactory* outer = javaConstructingOuter&lt;decltype(outer)&gt;;
/*Static stuff is not allowed for CPP inner classes*//**/


    public: GD0SpecialAnimationGlobals* globals;

    public: StringUtil* stringUtil;

    public: TsUtil* tsUtil;

    public: void reset();

    public: std::vector&lt;std::string&gt; ANIMATION_NAMES;

public: Ship(int32_t width, int32_t height, std::string name);

    public: std::string getAnimationFromIndex(int32_t index);

    public: std::string getAnimation(std::string animationName);

    public: bool setAnimation(std::string animationName);


};

            
//inner= member=true isStatic=
public: class ShipGDObjectClassGDObjectFactory: public GDObjectFactory {

    public: GD0GDObjectsFactory* outer = javaConstructingOuter&lt;decltype(outer)&gt;;
/*Static stuff is not allowed for CPP inner classes*//**/



            
    public: ShipGDObjectClassGDObjectFactory();
        
    public: GDObject* get(int32_t width, int32_t height, std::string name);


};

            
    public: GDObjectFactory* ShipGDObjectFactory;
//Generic GDObject
//inner= member=true isStatic=
public: class Background: public GDObject {

    public: GD0GDObjectsFactory* outer = javaConstructingOuter&lt;decltype(outer)&gt;;
/*Static stuff is not allowed for CPP inner classes*//**/


    public: GD0SpecialAnimationGlobals* globals;

    public: StringUtil* stringUtil;

    public: TsUtil* tsUtil;

    public: void reset();

    public: std::vector&lt;std::string&gt; ANIMATION_NAMES;

public: Background(int32_t width, int32_t height, std::string name);

    public: std::string getAnimationFromIndex(int32_t index);

    public: std::string getAnimation(std::string animationName);

    public: bool setAnimation(std::string animationName);


};

            
//inner= member=true isStatic=
public: class BackgroundGDObjectClassGDObjectFactory: public GDObjectFactory {

    public: GD0GDObjectsFactory* outer = javaConstructingOuter&lt;decltype(outer)&gt;;
/*Static stuff is not allowed for CPP inner classes*//**/



            
    public: BackgroundGDObjectClassGDObjectFactory();
        
    public: GDObject* get(int32_t width, int32_t height, std::string name);


};

            
    public: GDObjectFactory* BackgroundGDObjectFactory;
//Generic GDObject
//inner= member=true isStatic=
public: class Bullet: public GDObject {

    public: GD0GDObjectsFactory* outer = javaConstructingOuter&lt;decltype(outer)&gt;;
/*Static stuff is not allowed for CPP inner classes*//**/


    public: GD0SpecialAnimationGlobals* globals;

    public: StringUtil* stringUtil;

    public: TsUtil* tsUtil;

    public: void reset();

    public: std::vector&lt;std::string&gt; ANIMATION_NAMES;

public: Bullet(int32_t width, int32_t height, std::string name);

    public: std::string getAnimationFromIndex(int32_t index);

    public: std::string getAnimation(std::string animationName);

    public: bool setAnimation(std::string animationName);


};

            
//inner= member=true isStatic=
public: class BulletGDObjectClassGDObjectFactory: public GDObjectFactory {
</xsl:text>
</xsl:template>

<xsl:template name="part12103">
<xsl:text>
    public: GD0GDObjectsFactory* outer = javaConstructingOuter&lt;decltype(outer)&gt;;
/*Static stuff is not allowed for CPP inner classes*//**/



            
    public: BulletGDObjectClassGDObjectFactory();
        
    public: GDObject* get(int32_t width, int32_t height, std::string name);


};

            
    public: GDObjectFactory* BulletGDObjectFactory;
//Generic GDObject
//inner= member=true isStatic=
public: class Left: public GDObject {

    public: GD0GDObjectsFactory* outer = javaConstructingOuter&lt;decltype(outer)&gt;;
/*Static stuff is not allowed for CPP inner classes*//**/


    public: GD0SpecialAnimationGlobals* globals;

    public: StringUtil* stringUtil;

    public: TsUtil* tsUtil;

    public: void reset();

    public: std::vector&lt;std::string&gt; ANIMATION_NAMES;

public: Left(int32_t width, int32_t height, std::string name);

    public: std::string getAnimationFromIndex(int32_t index);

    public: std::string getAnimation(std::string animationName);

    public: bool setAnimation(std::string animationName);


};

            
//inner= member=true isStatic=
public: class LeftGDObjectClassGDObjectFactory: public GDObjectFactory {

    public: GD0GDObjectsFactory* outer = javaConstructingOuter&lt;decltype(outer)&gt;;
/*Static stuff is not allowed for CPP inner classes*//**/



            
    public: LeftGDObjectClassGDObjectFactory();
        
    public: GDObject* get(int32_t width, int32_t height, std::string name);


};

            
    public: GDObjectFactory* LeftGDObjectFactory;
//Generic GDObject
//inner= member=true isStatic=
public: class Right: public GDObject {

    public: GD0GDObjectsFactory* outer = javaConstructingOuter&lt;decltype(outer)&gt;;
/*Static stuff is not allowed for CPP inner classes*//**/


    public: GD0SpecialAnimationGlobals* globals;

    public: StringUtil* stringUtil;

    public: TsUtil* tsUtil;

    public: void reset();

    public: std::vector&lt;std::string&gt; ANIMATION_NAMES;

public: Right(int32_t width, int32_t height, std::string name);

    public: std::string getAnimationFromIndex(int32_t index);

    public: std::string getAnimation(std::string animationName);

    public: bool setAnimation(std::string animationName);


};

            
//inner= member=true isStatic=
public: class RightGDObjectClassGDObjectFactory: public GDObjectFactory {

    public: GD0GDObjectsFactory* outer = javaConstructingOuter&lt;decltype(outer)&gt;;
/*Static stuff is not allowed for CPP inner classes*//**/



            
    public: RightGDObjectClassGDObjectFactory();
        
    public: GDObject* get(int32_t width, int32_t height, std::string name);


};

            
    public: GDObjectFactory* RightGDObjectFactory;
//Generic GDObject
//inner= member=true isStatic=
public: class Fire: public GDObject {

    public: GD0GDObjectsFactory* outer = javaConstructingOuter&lt;decltype(outer)&gt;;
/*Static stuff is not allowed for CPP inner classes*//**/


    public: GD0SpecialAnimationGlobals* globals;

    public: StringUtil* stringUtil;

    public: TsUtil* tsUtil;

    public: void reset();

    public: std::vector&lt;std::string&gt; ANIMATION_NAMES;

public: Fire(int32_t width, int32_t height, std::string name);

    public: std::string getAnimationFromIndex(int32_t index);

    public: std::string getAnimation(std::string animationName);

    public: bool setAnimation(std::string animationName);


};

            
//inner= member=true isStatic=
public: class FireGDObjectClassGDObjectFactory: public GDObjectFactory {

    public: GD0GDObjectsFactory* outer = javaConstructingOuter&lt;decltype(outer)&gt;;
/*Static stuff is not allowed for CPP inner classes*//**/



            
    public: FireGDObjectClassGDObjectFactory();
        
    public: GDObject* get(int32_t width, int32_t height, std::string name);


};

            
    public: GDObjectFactory* FireGDObjectFactory;
//Generic GDObject
//inner= member=true isStatic=
public: class ScoreTEXT: public GDObject {

    public: GD0GDObjectsFactory* outer = javaConstructingOuter&lt;decltype(outer)&gt;;
/*Static stuff is not allowed for CPP inner classes*//**/


    public: GD0SpecialAnimationGlobals* globals;

    public: StringUtil* stringUtil;

    public: TsUtil* tsUtil;

    public: void reset();

public: ScoreTEXT(int32_t width, int32_t height, std::string name);


};

            
//inner= member=true isStatic=
public: class ScoreTEXTGDObjectClassGDObjectFactory: public GDObjectFactory {

    public: GD0GDObjectsFactory* outer = javaConstructingOuter&lt;decltype(outer)&gt;;
/*Static stuff is not allowed for CPP inner classes*//**/



            
    public: ScoreTEXTGDObjectClassGDObjectFactory();
        
    public: GDObject* get(int32_t width, int32_t height, std::string name);


};

            
    public: GDObjectFactory* ScoreTEXTGDObjectFactory;
//Generic GDObject
//inner= member=true isStatic=
public: class ScoreNUM: public GDObject {

    public: GD0GDObjectsFactory* outer = javaConstructingOuter&lt;decltype(outer)&gt;;
/*Static stuff is not allowed for CPP inner classes*//**/


    public: GD0SpecialAnimationGlobals* globals;

    public: StringUtil* stringUtil;

    public: TsUtil* tsUtil;

    public: void reset();

public: ScoreNUM(int32_t width, int32_t height, std::string name);


};

            
//inner= member=true isStatic=
public: class ScoreNUMGDObjectClassGDObjectFactory: public GDObjectFactory {

    public: GD0GDObjectsFactory* outer = javaConstructingOuter&lt;decltype(outer)&gt;;
/*Static stuff is not allowed for CPP inner classes*//**/



            
    public: ScoreNUMGDObjectClassGDObjectFactory();
        
    public: GDObject* get(int32_t width, int32_t height, std::string name);


};

            
    public: GDObjectFactory* ScoreNUMGDObjectFactory;
//Generic GDObject
//inner= member=true isStatic=
public: class UFO: public GDObject {

    public: GD0GDObjectsFactory* outer = javaConstructingOuter&lt;decltype(outer)&gt;;
/*Static stuff is not allowed for CPP inner classes*//**/


    public: GD0SpecialAnimationGlobals* globals;

    public: StringUtil* stringUtil;

    public: TsUtil* tsUtil;

    public: void reset();

    public: std::vector&lt;std::string&gt; ANIMATION_NAMES;

public: UFO(int32_t width, int32_t height, std::string name);

    public: std::string getAnimationFromIndex(int32_t index);

    public: std::string getAnimation(std::string animationName);

    public: bool setAnimation(std::string animationName);


};

            
//inner= member=true isStatic=
public: class UFOGDObjectClassGDObjectFactory: public GDObjectFactory {

    public: GD0GDObjectsFactory* outer = javaConstructingOuter&lt;decltype(outer)&gt;;
/*Static stuff is not allowed for CPP inner classes*//**/



            
    public: UFOGDObjectClassGDObjectFactory();
        
    public: GDObject* get(int32_t width, int32_t height, std::string name);


};

            
    public: GDObjectFactory* UFOGDObjectFactory;
//Generic GDObject
//inner= member=true isStatic=
public: class Bomb: public GDObject {

    public: GD0GDObjectsFactory* outer = javaConstructingOuter&lt;decltype(outer)&gt;;
/*Static stuff is not allowed for CPP inner classes*//**/


    public: GD0SpecialAnimationGlobals* globals;

    public: StringUtil* stringUtil;

    public: TsUtil* tsUtil;

    public: void reset();

    public: std::vector&lt;std::string&gt; ANIMATION_NAMES;

public: Bomb(int32_t width, int32_t height, std::string name);

    public: std::string getAnimationFromIndex(int32_t index);

    public: std::string getAnimation(std::string animationName);

    public: bool setAnimation(std::string animationName);


};

            
//inner= member=true isStatic=
public: class BombGDObjectClassGDObjectFactory: public GDObjectFactory {

    public: GD0GDObjectsFactory* outer = javaConstructingOuter&lt;decltype(outer)&gt;;
/*Static stuff is not allowed for CPP inner classes*//**/



            
    public: BombGDObjectClassGDObjectFactory();
        
    public: GDObject* get(int32_t width, int32_t height, std::string name);


};

            
    public: GDObjectFactory* BombGDObjectFactory;
//Generic GDObject
//inner= member=true isStatic=
public: class Count: public GDObject {

    public: GD0GDObjectsFactory* outer = javaConstructingOuter&lt;decltype(outer)&gt;;
/*Static stuff is not allowed for CPP inner classes*//**/


    public: GD0SpecialAnimationGlobals* globals;

    public: StringUtil* stringUtil;

    public: TsUtil* tsUtil;

    public: void reset();

public: Count(int32_t width, int32_t height, std::string name);


};

            
//inner= member=true isStatic=
public: class CountGDObjectClassGDObjectFactory: public GDObjectFactory {

    public: GD0GDObjectsFactory* outer = javaConstructingOuter&lt;decltype(outer)&gt;;
/*Static stuff is not allowed for CPP inner classes*//**/



            
    public: CountGDObjectClassGDObjectFactory();
        
    public: GDObject* get(int32_t width, int32_t height, std::string name);


};

            
    public: GDObjectFactory* CountGDObjectFactory;
//Generic GDObject
//inner= member=true isStatic=
public: class BombTextNUM: public GDObject {

    public: GD0GDObjectsFactory* outer = javaConstructingOuter&lt;decltype(outer)&gt;;
/*Static stuff is not allowed for CPP inner classes*//**/


    public: GD0SpecialAnimationGlobals* globals;

    public: StringUtil* stringUtil;

    public: TsUtil* tsUtil;

    public: void reset();

public: BombTextNUM(int32_t width, int32_t height, std::string name);


};

            
//inner= member=true isStatic=
public: class BombTextNUMGDObjectClassGDObjectFactory: public GDObjectFactory {

    public: GD0GDObjectsFactory* outer = javaConstructingOuter&lt;decltype(outer)&gt;;
/*Static stuff is not allowed for CPP inner classes*//**/



            
    public: BombTextNUMGDObjectClassGDObjectFactory();
        
    public: GDObject* get(int32_t width, int32_t height, std::string name);


};

            
    public: GDObjectFactory* BombTextNUMGDObjectFactory;
//Generic GDObject
//inner= member=true isStatic=
public: class Base: public GDObject {

    public: GD0GDObjectsFactory* outer = javaConstructingOuter&lt;decltype(outer)&gt;;
/*Static stuff is not allowed for CPP inner classes*//**/


    public: GD0SpecialAnimationGlobals* globals;

    public: StringUtil* stringUtil;

    public: TsUtil* tsUtil;

    public: void reset();

    public: std::vector&lt;std::string&gt; ANIMATION_NAMES;

public: Base(int32_t width, int32_t height, std::string name);

    public: std::string getAnimationFromIndex(int32_t index);

    public: std::string getAnimation(std::string animationName);

    public: bool setAnimation(std::string animationName);


};

            
//inner= member=true isStatic=
public: class BaseGDObjectClassGDObjectFactory: public GDObjectFactory {

    public: GD0GDObjectsFactory* outer = javaConstructingOuter&lt;decltype(outer)&gt;;
/*Static stuff is not allowed for CPP inner classes*//**/



            
    public: BaseGDObjectClassGDObjectFactory();
        
    public: GDObject* get(int32_t width, int32_t height, std::string name);


};

            
    public: GDObjectFactory* BaseGDObjectFactory;

    public: BasicArrayList* EnemyGDObjectFactoryList;

private: GD0GDObjectsFactory();

    public: int32_t getEnemyIndex(std::string name);

    public: std::string getEnemyName(std::string name);

};

            


        #endif //ORG_ALLBINARY_GAME_CANVAS_GD0GDOBJECTSFACTORY_H

        
        #if defined(JAVA_COMPLETE_TYPES) &amp;&amp; !defined(ORG_ALLBINARY_GAME_CANVAS_GD0GDOBJECTSFACTORY_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_CANVAS_GD0GDOBJECTSFACTORY_H_COMPLETE
        


#if __has_include(&lt;org/allbinary/game/layout/GDUtil.h&gt;)
#include &lt;org/allbinary/game/layout/GDUtil.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/GDExtensionGDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/GDExtensionGDNodes.h&gt;
#endif

</xsl:text>
</xsl:template>

<xsl:template name="part24175">
<xsl:text>

#if __has_include(&lt;org/allbinary/game/layout/GDObject.h&gt;)
#include &lt;org/allbinary/game/layout/GDObject.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/layout/GDObjectFactory.h&gt;)
#include &lt;org/allbinary/game/layout/GDObjectFactory.h&gt;
#endif
#if __has_include(&lt;org/allbinary/graphics/color/BasicColorUtil.h&gt;)
#include &lt;org/allbinary/graphics/color/BasicColorUtil.h&gt;
#endif

#if __has_include(&lt;org/allbinary/logic/communication/log/LogUtil.h&gt;)
#include &lt;org/allbinary/logic/communication/log/LogUtil.h&gt;
#endif
#if __has_include(&lt;org/allbinary/string/CommonStrings.h&gt;)
#include &lt;org/allbinary/string/CommonStrings.h&gt;
#endif
#if __has_include(&lt;org/allbinary/logic/string/StringUtil.h&gt;)
#include &lt;org/allbinary/logic/string/StringUtil.h&gt;
#endif
#if __has_include(&lt;org/allbinary/util/BasicArrayList.h&gt;)
#include &lt;org/allbinary/util/BasicArrayList.h&gt;
#endif
#if __has_include(&lt;org/allbinary/util/BasicArrayListD.h&gt;)
#include &lt;org/allbinary/util/BasicArrayListD.h&gt;
#endif
#if __has_include(&lt;org/allbinary/TsUtil.h&gt;)
#include &lt;org/allbinary/TsUtil.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/layer/behavior/GDBehaviorUtil.h&gt;)
#include &lt;org/allbinary/game/layer/behavior/GDBehaviorUtil.h&gt;
#endif

#if __has_include(&lt;org/allbinary/graphics/PointFactory.h&gt;)
#include &lt;org/allbinary/graphics/PointFactory.h&gt;
#endif
#if __has_include(&lt;org/allbinary/logic/NullUtil.h&gt;)
#include &lt;org/allbinary/logic/NullUtil.h&gt;
#endif
#if __has_include("org/allbinary/game/canvas/GDGameGlobals.h")
#include "org/allbinary/game/canvas/GDGameGlobals.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0SpecialAnimationGlobals.h")
#include "org/allbinary/game/canvas/GD0SpecialAnimationGlobals.h"
#endif
#if __has_include("org/allbinary/game/canvas/EnemyGDObjectFactoryList.h")
#include "org/allbinary/game/canvas/EnemyGDObjectFactoryList.h"
#endif

        #endif
//@@ABSOURCE@@
/*objectsGroupsAsString=,Enemy,
        */
        
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_GD0GDOBJECTSFACTORY_CPP
        #define ORG_ALLBINARY_GAME_CANVAS_GD0GDOBJECTSFACTORY_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/canvas/GD0GDObjectsFactory.h"
        
#include &lt;org/allbinary/game/canvas/GD0SpecialAnimation.h&gt;
#include &lt;org/allbinary/game/canvas/GD1SpecialAnimation.h&gt;
#include &lt;org/allbinary/game/map/GDGeographicMap.h&gt;
#include &lt;org/allbinary/animation/image/ImageArraySpecialAnimation.h&gt;
#include &lt;org/allbinary/animation/special/TitleAnimation.h&gt;
#include &lt;org/allbinary/canvas/GameStatisticsFactory.h&gt;
#include &lt;org/allbinary/game/combat/damage/AnimationDamageFloaters.h&gt;
#include &lt;org/allbinary/game/combat/damage/PtsDamageFloaters.h&gt;
#include &lt;org/allbinary/util/ImmutableBasicArrayList.h&gt;
#include &lt;org/allbinary/animation/IndexedAnimationBehavior.h&gt;
#include &lt;org/allbinary/game/init/GDGameStaticInitializerFactory.h&gt;
#include &lt;org/allbinary/game/layout/GDNodeStatsFactory.h&gt;
#include &lt;org/allbinary/input/motion/button/CurrentlyPressedTouchButtonSingletonDebug.h&gt;
#include &lt;org/allbinary/logic/io/AbFileInputStream.h&gt;
#include &lt;org/allbinary/logic/system/security/licensing/GDGameClientInformationInterfaceFactory.h&gt;
#include &lt;org/allbinary/media/graphics/geography/map/BasicGeographicMap.h&gt;

            #include &lt;vector&gt;
        
            #include &lt;cstdint&gt;
            #include &lt;memory&gt;
            #include &lt;string&gt;
            #include "java/lang/String.h"

        
            #include "java/lang/Object.h"
        
            #include "java/lang/RuntimeException.h"
        
#include &lt;javax/microedition/lcdui/Graphics.h&gt;

      
#include &lt;org/allbinary/AndroidUtil.h&gt;

      
#include &lt;org/allbinary/game/layout/GDConfig.h&gt;

      
#include &lt;org/allbinary/game/layout/GDUtil.h&gt;

      
#include &lt;org/allbinary/game/canvas/GDExtensionGDNodes.h&gt;

      
#include &lt;org/allbinary/game/layer/SoftJoystickInterface.h&gt;

      
#include &lt;org/allbinary/game/layer/SWTUtil.h&gt;

      
#include &lt;org/allbinary/game/layer/GDGameLayer.h&gt;

      
#include &lt;org/allbinary/game/layout/GDObject.h&gt;

      
#include &lt;org/allbinary/game/layout/GDObjectFactory.h&gt;

      
#include &lt;org/allbinary/graphics/color/BasicColorUtil.h&gt;

      
#include &lt;org/allbinary/logic/string/StringMaker.h&gt;

      
#include &lt;org/allbinary/logic/communication/log/LogUtil.h&gt;

      
#include &lt;org/allbinary/string/CommonStrings.h&gt;

      
#include &lt;org/allbinary/logic/string/StringUtil.h&gt;

      
#include &lt;org/allbinary/util/BasicArrayList.h&gt;

      
#include &lt;org/allbinary/util/BasicArrayListD.h&gt;

      
#include &lt;org/allbinary/TsUtil.h&gt;

      
#include &lt;org/allbinary/game/layer/behavior/GDBehaviorUtil.h&gt;

      
#include &lt;org/allbinary/graphics/GPoint.h&gt;

      
#include &lt;org/allbinary/graphics/PointFactory.h&gt;

      
#include &lt;org/allbinary/logic/NullUtil.h&gt;

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if __has_include("org/allbinary/game/canvas/GDGameGlobals.h")
#include "org/allbinary/game/canvas/GDGameGlobals.h"
#elif __has_include("GDGameGlobals.h")
#include "GDGameGlobals.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0SpecialAnimationGlobals.h")
#include "org/allbinary/game/canvas/GD0SpecialAnimationGlobals.h"
#elif __has_include("GD0SpecialAnimationGlobals.h")
#include "GD0SpecialAnimationGlobals.h"
#endif
//#include "org/allbinary/game/canvas/Enemy.h"
//#include "org/allbinary/game/canvas/Invader1.h"
//#include "org/allbinary/game/canvas/Invader1GDObjectClassGDObjectFactory.h"
//#include "org/allbinary/game/canvas/Invader2.h"
//#include "org/allbinary/game/canvas/Invader2GDObjectClassGDObjectFactory.h"
//#include "org/allbinary/game/canvas/Invader3.h"
//#include "org/allbinary/game/canvas/Invader3GDObjectClassGDObjectFactory.h"
//#include "org/allbinary/game/canvas/Ship.h"
//#include "org/allbinary/game/canvas/ShipGDObjectClassGDObjectFactory.h"
//#include "org/allbinary/game/canvas/Background.h"
//#include "org/allbinary/game/canvas/BackgroundGDObjectClassGDObjectFactory.h"
//#include "org/allbinary/game/canvas/Bullet.h"
//#include "org/allbinary/game/canvas/BulletGDObjectClassGDObjectFactory.h"
//#include "org/allbinary/game/canvas/Left.h"
//#include "org/allbinary/game/canvas/LeftGDObjectClassGDObjectFactory.h"
//#include "org/allbinary/game/canvas/Right.h"
//#include "org/allbinary/game/canvas/RightGDObjectClassGDObjectFactory.h"
//#include "org/allbinary/game/canvas/Fire.h"
//#include "org/allbinary/game/canvas/FireGDObjectClassGDObjectFactory.h"
//#include "org/allbinary/game/canvas/ScoreTEXT.h"
//#include "org/allbinary/game/canvas/ScoreTEXTGDObjectClassGDObjectFactory.h"
//#include "org/allbinary/game/canvas/ScoreNUM.h"
//#include "org/allbinary/game/canvas/ScoreNUMGDObjectClassGDObjectFactory.h"
//#include "org/allbinary/game/canvas/UFOGDObjectClassGDObjectFactory.h"
//#include "org/allbinary/game/canvas/Bomb.h"
//#include "org/allbinary/game/canvas/BombGDObjectClassGDObjectFactory.h"
//#include "org/allbinary/game/canvas/Count.h"
//#include "org/allbinary/game/canvas/CountGDObjectClassGDObjectFactory.h"
//#include "org/allbinary/game/canvas/BombTextNUM.h"
//#include "org/allbinary/game/canvas/BombTextNUMGDObjectClassGDObjectFactory.h"
//#include "org/allbinary/game/canvas/Base.h"
//#include "org/allbinary/game/canvas/BaseGDObjectClassGDObjectFactory.h"
#if __has_include("org/allbinary/game/canvas/EnemyGDObjectFactoryList.h")
#include "org/allbinary/game/canvas/EnemyGDObjectFactoryList.h"
#elif __has_include("EnemyGDObjectFactoryList.h")
#include "EnemyGDObjectFactoryList.h"
#endif
//LayoutGDObjects name=</xsl:text><xsl:value-of select="translate(/game/layouts[1]/name,' ','')"/><xsl:text>
decltype(GD0GDObjectsFactory::instance) GD0GDObjectsFactory::instance = NullUtil::getInstance()-&gt;NULL_OBJECT;

    auto GD0GDObjectsFactory::getInstanceOrCreate() -&gt; GD0GDObjectsFactory*{

                        if(GD0GDObjectsFactory::instance == NullUtil::getInstance()-&gt;NULL_OBJECT)
                        
                                    {
                                    GD0GDObjectsFactory::instance= new GD0GDObjectsFactory();
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return dynamic_cast&lt;GD0GDObjectsFactory*&gt;(GD0GDObjectsFactory::instance);
}


    auto GD0GDObjectsFactory::getInstance() -&gt; GD0GDObjectsFactory*{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return dynamic_cast&lt;GD0GDObjectsFactory*&gt;(GD0GDObjectsFactory::instance);
}


GD0GDObjectsFactory::Enemy::Enemy(int32_t width, int32_t height, std::string name, std::string type) : GDObject(width, height, name, type), stringUtil(StringUtil::getInstance()), tsUtil(TsUtil::getInstance()){

                        //super/this constructor call is in the constructor initializer list.
                        

                            //For kotlin this is before the body of the constructor.
                    
}


    auto GD0GDObjectsFactory::Enemy::reset() -&gt; void{
this-&gt;initialVariables-&gt;reset();
    
}


GD0GDObjectsFactory::Invader1::Invader1(int32_t width, int32_t height, std::string name) : Enemy(width, height, name, GD0SpecialAnimationGlobals::getInstance()-&gt;SPRITE), globals(GD0SpecialAnimationGlobals::getInstance()), stringUtil(StringUtil::getInstance()), tsUtil(TsUtil::getInstance()), ANIMATION_NAMES(
                                                        {
                                                            this-&gt;globals-&gt;INVADER
                                                        }){

                        //super/this constructor call is in the constructor initializer list.
                        

                            //For kotlin this is before the body of the constructor.
                    
}


    auto GD0GDObjectsFactory::Invader1::getAnimationFromIndex(int32_t index) -&gt; std::string{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this-&gt;ANIMATION_NAMES[index];
}


    auto GD0GDObjectsFactory::Invader1::getAnimation(std::string animationName) -&gt; std::string{

    int32_t size = static_cast&lt;int32_t&gt;(this-&gt;ANIMATION_NAMES.size());;
    



        
                        for (
    int32_t index = 0;index &lt; size; index++)
        {

                        if(this-&gt;ANIMATION_NAMES[index] == animationName)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this-&gt;ANIMATION_NAMES[index];

                                    }
                                
}




        
                        for (
    int32_t index = 0;index &lt; size; index++)
        {

                        if(this-&gt;tsUtil-&gt;compareTo(this-&gt;ANIMATION_NAMES[index], animationName) == 0)
                        
                                    {
                                    
</xsl:text>
</xsl:template>

<xsl:template name="part36283">
<xsl:text>

                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this-&gt;ANIMATION_NAMES[index];

                                    }
                                
}




                            throw RuntimeException(animationName);
                    
}


    auto GD0GDObjectsFactory::Invader1::setAnimation(std::string animationName) -&gt; bool{

    int32_t size = static_cast&lt;int32_t&gt;(this-&gt;ANIMATION_NAMES.size());;
    



        
                        for (
    int32_t index = 0;index &lt; size; index++)
        {

                        if(this-&gt;ANIMATION_NAMES[index] == animationName)
                        
                                    {
                                    
                        if(this-&gt;animation != index)
                        
                                    {
                                    this-&gt;animation= index;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                                    }
                                
                             else 
                        if(static_cast&lt;int32_t&gt;(this-&gt;ANIMATION_NAMES.size()) == 1)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                                    }
                                
                        else {
                            


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;

                        }
                            

                                    }
                                
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;
}


GD0GDObjectsFactory::Invader1GDObjectClassGDObjectFactory::Invader1GDObjectClassGDObjectFactory() {
        }
        
    auto GD0GDObjectsFactory::Invader1GDObjectClassGDObjectFactory::get(int32_t width, int32_t height, std::string name) -&gt; GDObject*{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return javaConstructInner([&amp;]() { return new Invader1(width, height, name); }, outer);
}


GD0GDObjectsFactory::Invader2::Invader2(int32_t width, int32_t height, std::string name) : Enemy(width, height, name, GD0SpecialAnimationGlobals::getInstance()-&gt;SPRITE), globals(GD0SpecialAnimationGlobals::getInstance()), stringUtil(StringUtil::getInstance()), tsUtil(TsUtil::getInstance()), ANIMATION_NAMES(
                                                        {
                                                            
                                                        }){

                        //super/this constructor call is in the constructor initializer list.
                        

                            //For kotlin this is before the body of the constructor.
                    
}


    auto GD0GDObjectsFactory::Invader2::getAnimationFromIndex(int32_t index) -&gt; std::string{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this-&gt;stringUtil-&gt;EMPTY_STRING;
}


    auto GD0GDObjectsFactory::Invader2::getAnimation(std::string animationName) -&gt; std::string{

    int32_t size = static_cast&lt;int32_t&gt;(this-&gt;ANIMATION_NAMES.size());;
    



        
                        for (
    int32_t index = 0;index &lt; size; index++)
        {

                        if(this-&gt;ANIMATION_NAMES[index] == animationName)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this-&gt;ANIMATION_NAMES[index];

                                    }
                                
}




        
                        for (
    int32_t index = 0;index &lt; size; index++)
        {

                        if(this-&gt;tsUtil-&gt;compareTo(this-&gt;ANIMATION_NAMES[index], animationName) == 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this-&gt;ANIMATION_NAMES[index];

                                    }
                                
}




                            throw RuntimeException(animationName);
                    
}


    auto GD0GDObjectsFactory::Invader2::setAnimation(std::string animationName) -&gt; bool{

    int32_t size = static_cast&lt;int32_t&gt;(this-&gt;ANIMATION_NAMES.size());;
    



        
                        for (
    int32_t index = 0;index &lt; size; index++)
        {

                        if(this-&gt;ANIMATION_NAMES[index] == animationName)
                        
                                    {
                                    
                        if(this-&gt;animation != index)
                        
                                    {
                                    this-&gt;animation= index;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                                    }
                                
                             else 
                        if(static_cast&lt;int32_t&gt;(this-&gt;ANIMATION_NAMES.size()) == 1)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                                    }
                                
                        else {
                            


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;

                        }
                            

                                    }
                                
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;
}


GD0GDObjectsFactory::Invader2GDObjectClassGDObjectFactory::Invader2GDObjectClassGDObjectFactory() {
        }
        
    auto GD0GDObjectsFactory::Invader2GDObjectClassGDObjectFactory::get(int32_t width, int32_t height, std::string name) -&gt; GDObject*{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return javaConstructInner([&amp;]() { return new Invader2(width, height, name); }, outer);
}


GD0GDObjectsFactory::Invader3::Invader3(int32_t width, int32_t height, std::string name) : Enemy(width, height, name, GD0SpecialAnimationGlobals::getInstance()-&gt;SPRITE), globals(GD0SpecialAnimationGlobals::getInstance()), stringUtil(StringUtil::getInstance()), tsUtil(TsUtil::getInstance()), ANIMATION_NAMES(
                                                        {
                                                            
                                                        }){

                        //super/this constructor call is in the constructor initializer list.
                        

                            //For kotlin this is before the body of the constructor.
                    
}


    auto GD0GDObjectsFactory::Invader3::getAnimationFromIndex(int32_t index) -&gt; std::string{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this-&gt;stringUtil-&gt;EMPTY_STRING;
}


    auto GD0GDObjectsFactory::Invader3::getAnimation(std::string animationName) -&gt; std::string{

    int32_t size = static_cast&lt;int32_t&gt;(this-&gt;ANIMATION_NAMES.size());;
    



        
                        for (
    int32_t index = 0;index &lt; size; index++)
        {

                        if(this-&gt;ANIMATION_NAMES[index] == animationName)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this-&gt;ANIMATION_NAMES[index];

                                    }
                                
}




        
                        for (
    int32_t index = 0;index &lt; size; index++)
        {

                        if(this-&gt;tsUtil-&gt;compareTo(this-&gt;ANIMATION_NAMES[index], animationName) == 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this-&gt;ANIMATION_NAMES[index];

                                    }
                                
}




                            throw RuntimeException(animationName);
                    
}


    auto GD0GDObjectsFactory::Invader3::setAnimation(std::string animationName) -&gt; bool{

    int32_t size = static_cast&lt;int32_t&gt;(this-&gt;ANIMATION_NAMES.size());;
    



        
                        for (
    int32_t index = 0;index &lt; size; index++)
        {

                        if(this-&gt;ANIMATION_NAMES[index] == animationName)
                        
                                    {
                                    
                        if(this-&gt;animation != index)
                        
                                    {
                                    this-&gt;animation= index;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                                    }
                                
                             else 
                        if(static_cast&lt;int32_t&gt;(this-&gt;ANIMATION_NAMES.size()) == 1)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                                    }
                                
                        else {
                            


                        //if statement needs to be on the same line and ternary does not work the same way.
</xsl:text>
</xsl:template>

<xsl:template name="part48451">
<xsl:text>                        
                        
                        return false;

                        }
                            

                                    }
                                
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;
}


GD0GDObjectsFactory::Invader3GDObjectClassGDObjectFactory::Invader3GDObjectClassGDObjectFactory() {
        }
        
    auto GD0GDObjectsFactory::Invader3GDObjectClassGDObjectFactory::get(int32_t width, int32_t height, std::string name) -&gt; GDObject*{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return javaConstructInner([&amp;]() { return new Invader3(width, height, name); }, outer);
}


    auto GD0GDObjectsFactory::Ship::reset() -&gt; void{
this-&gt;initialVariables-&gt;reset();
    
}


GD0GDObjectsFactory::Ship::Ship(int32_t width, int32_t height, std::string name) : GDObject(width, height, name, GD0SpecialAnimationGlobals::getInstance()-&gt;SPRITE), globals(GD0SpecialAnimationGlobals::getInstance()), stringUtil(StringUtil::getInstance()), tsUtil(TsUtil::getInstance()), ANIMATION_NAMES(
                                                        {
                                                            this-&gt;globals-&gt;SHIP
                                                        }){

                        //super/this constructor call is in the constructor initializer list.
                        

                            //For kotlin this is before the body of the constructor.
                    
}


    auto GD0GDObjectsFactory::Ship::getAnimationFromIndex(int32_t index) -&gt; std::string{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this-&gt;ANIMATION_NAMES[index];
}


    auto GD0GDObjectsFactory::Ship::getAnimation(std::string animationName) -&gt; std::string{

    int32_t size = static_cast&lt;int32_t&gt;(this-&gt;ANIMATION_NAMES.size());;
    



        
                        for (
    int32_t index = 0;index &lt; size; index++)
        {

                        if(this-&gt;ANIMATION_NAMES[index] == animationName)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this-&gt;ANIMATION_NAMES[index];

                                    }
                                
}




        
                        for (
    int32_t index = 0;index &lt; size; index++)
        {

                        if(this-&gt;tsUtil-&gt;compareTo(this-&gt;ANIMATION_NAMES[index], animationName) == 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this-&gt;ANIMATION_NAMES[index];

                                    }
                                
}




                            throw RuntimeException(animationName);
                    
}


    auto GD0GDObjectsFactory::Ship::setAnimation(std::string animationName) -&gt; bool{

    int32_t size = static_cast&lt;int32_t&gt;(this-&gt;ANIMATION_NAMES.size());;
    



        
                        for (
    int32_t index = 0;index &lt; size; index++)
        {

                        if(this-&gt;ANIMATION_NAMES[index] == animationName)
                        
                                    {
                                    
                        if(this-&gt;animation != index)
                        
                                    {
                                    this-&gt;animation= index;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                                    }
                                
                             else 
                        if(static_cast&lt;int32_t&gt;(this-&gt;ANIMATION_NAMES.size()) == 1)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                                    }
                                
                        else {
                            


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;

                        }
                            

                                    }
                                
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;
}


GD0GDObjectsFactory::ShipGDObjectClassGDObjectFactory::ShipGDObjectClassGDObjectFactory() {
        }
        
    auto GD0GDObjectsFactory::ShipGDObjectClassGDObjectFactory::get(int32_t width, int32_t height, std::string name) -&gt; GDObject*{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return javaConstructInner([&amp;]() { return new Ship(width, height, name); }, outer);
}


    auto GD0GDObjectsFactory::Background::reset() -&gt; void{
this-&gt;initialVariables-&gt;reset();
    
}


GD0GDObjectsFactory::Background::Background(int32_t width, int32_t height, std::string name) : GDObject(width, height, name, GD0SpecialAnimationGlobals::getInstance()-&gt;SPRITE), globals(GD0SpecialAnimationGlobals::getInstance()), stringUtil(StringUtil::getInstance()), tsUtil(TsUtil::getInstance()), ANIMATION_NAMES(
                                                        {
                                                            
                                                        }){

                        //super/this constructor call is in the constructor initializer list.
                        

                            //For kotlin this is before the body of the constructor.
                    
}


    auto GD0GDObjectsFactory::Background::getAnimationFromIndex(int32_t index) -&gt; std::string{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this-&gt;stringUtil-&gt;EMPTY_STRING;
}


    auto GD0GDObjectsFactory::Background::getAnimation(std::string animationName) -&gt; std::string{

    int32_t size = static_cast&lt;int32_t&gt;(this-&gt;ANIMATION_NAMES.size());;
    



        
                        for (
    int32_t index = 0;index &lt; size; index++)
        {

                        if(this-&gt;ANIMATION_NAMES[index] == animationName)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this-&gt;ANIMATION_NAMES[index];

                                    }
                                
}




        
                        for (
    int32_t index = 0;index &lt; size; index++)
        {

                        if(this-&gt;tsUtil-&gt;compareTo(this-&gt;ANIMATION_NAMES[index], animationName) == 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this-&gt;ANIMATION_NAMES[index];

                                    }
                                
}




                            throw RuntimeException(animationName);
                    
}


    auto GD0GDObjectsFactory::Background::setAnimation(std::string animationName) -&gt; bool{

    int32_t size = static_cast&lt;int32_t&gt;(this-&gt;ANIMATION_NAMES.size());;
    



        
                        for (
    int32_t index = 0;index &lt; size; index++)
        {

                        if(this-&gt;ANIMATION_NAMES[index] == animationName)
                        
                                    {
                                    
                        if(this-&gt;animation != index)
                        
                                    {
                                    this-&gt;animation= index;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                                    }
                                
                             else 
                        if(static_cast&lt;int32_t&gt;(this-&gt;ANIMATION_NAMES.size()) == 1)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                                    }
                                
                        else {
                            


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;

                        }
                            

                                    }
                                
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;
}


GD0GDObjectsFactory::BackgroundGDObjectClassGDObjectFactory::BackgroundGDObjectClassGDObjectFactory() {
        }
        
    auto GD0GDObjectsFactory::BackgroundGDObjectClassGDObjectFactory::get(int32_t width, int32_t height, std::string name) -&gt; GDObject*{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return javaConstructInner([&amp;]() { return new Background(width, height, name); }, outer);
}


    auto GD0GDObjectsFactory::Bullet::reset() -&gt; void{
this-&gt;initialVariables-&gt;reset();
    
}


GD0GDObjectsFactory::Bullet::Bullet(int32_t width, int32_t height, std::string name) : GDObject(width, height, name, GD0SpecialAnimationGlobals::getInstance()-&gt;SPRITE), globals(GD0SpecialAnimationGlobals::getInstance()), stringUtil(StringUtil::getInstance()), tsUtil(TsUtil::getInstance()), ANIMATION_NAMES(
                                                        {
                                                            
                                                        }){

                        //super/this constructor call is in the constructor initializer list.
                        
</xsl:text>
</xsl:template>

<xsl:template name="part60541">
<xsl:text>
                            //For kotlin this is before the body of the constructor.
                    
}


    auto GD0GDObjectsFactory::Bullet::getAnimationFromIndex(int32_t index) -&gt; std::string{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this-&gt;stringUtil-&gt;EMPTY_STRING;
}


    auto GD0GDObjectsFactory::Bullet::getAnimation(std::string animationName) -&gt; std::string{

    int32_t size = static_cast&lt;int32_t&gt;(this-&gt;ANIMATION_NAMES.size());;
    



        
                        for (
    int32_t index = 0;index &lt; size; index++)
        {

                        if(this-&gt;ANIMATION_NAMES[index] == animationName)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this-&gt;ANIMATION_NAMES[index];

                                    }
                                
}




        
                        for (
    int32_t index = 0;index &lt; size; index++)
        {

                        if(this-&gt;tsUtil-&gt;compareTo(this-&gt;ANIMATION_NAMES[index], animationName) == 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this-&gt;ANIMATION_NAMES[index];

                                    }
                                
}




                            throw RuntimeException(animationName);
                    
}


    auto GD0GDObjectsFactory::Bullet::setAnimation(std::string animationName) -&gt; bool{

    int32_t size = static_cast&lt;int32_t&gt;(this-&gt;ANIMATION_NAMES.size());;
    



        
                        for (
    int32_t index = 0;index &lt; size; index++)
        {

                        if(this-&gt;ANIMATION_NAMES[index] == animationName)
                        
                                    {
                                    
                        if(this-&gt;animation != index)
                        
                                    {
                                    this-&gt;animation= index;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                                    }
                                
                             else 
                        if(static_cast&lt;int32_t&gt;(this-&gt;ANIMATION_NAMES.size()) == 1)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                                    }
                                
                        else {
                            


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;

                        }
                            

                                    }
                                
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;
}


GD0GDObjectsFactory::BulletGDObjectClassGDObjectFactory::BulletGDObjectClassGDObjectFactory() {
        }
        
    auto GD0GDObjectsFactory::BulletGDObjectClassGDObjectFactory::get(int32_t width, int32_t height, std::string name) -&gt; GDObject*{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return javaConstructInner([&amp;]() { return new Bullet(width, height, name); }, outer);
}


    auto GD0GDObjectsFactory::Left::reset() -&gt; void{
this-&gt;initialVariables-&gt;reset();
    
}


GD0GDObjectsFactory::Left::Left(int32_t width, int32_t height, std::string name) : GDObject(width, height, name, GD0SpecialAnimationGlobals::getInstance()-&gt;SPRITE), globals(GD0SpecialAnimationGlobals::getInstance()), stringUtil(StringUtil::getInstance()), tsUtil(TsUtil::getInstance()), ANIMATION_NAMES(
                                                        {
                                                            
                                                        }){

                        //super/this constructor call is in the constructor initializer list.
                        

                            //For kotlin this is before the body of the constructor.
                    
}


    auto GD0GDObjectsFactory::Left::getAnimationFromIndex(int32_t index) -&gt; std::string{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this-&gt;stringUtil-&gt;EMPTY_STRING;
}


    auto GD0GDObjectsFactory::Left::getAnimation(std::string animationName) -&gt; std::string{

    int32_t size = static_cast&lt;int32_t&gt;(this-&gt;ANIMATION_NAMES.size());;
    



        
                        for (
    int32_t index = 0;index &lt; size; index++)
        {

                        if(this-&gt;ANIMATION_NAMES[index] == animationName)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this-&gt;ANIMATION_NAMES[index];

                                    }
                                
}




        
                        for (
    int32_t index = 0;index &lt; size; index++)
        {

                        if(this-&gt;tsUtil-&gt;compareTo(this-&gt;ANIMATION_NAMES[index], animationName) == 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this-&gt;ANIMATION_NAMES[index];

                                    }
                                
}




                            throw RuntimeException(animationName);
                    
}


    auto GD0GDObjectsFactory::Left::setAnimation(std::string animationName) -&gt; bool{

    int32_t size = static_cast&lt;int32_t&gt;(this-&gt;ANIMATION_NAMES.size());;
    



        
                        for (
    int32_t index = 0;index &lt; size; index++)
        {

                        if(this-&gt;ANIMATION_NAMES[index] == animationName)
                        
                                    {
                                    
                        if(this-&gt;animation != index)
                        
                                    {
                                    this-&gt;animation= index;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                                    }
                                
                             else 
                        if(static_cast&lt;int32_t&gt;(this-&gt;ANIMATION_NAMES.size()) == 1)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                                    }
                                
                        else {
                            


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;

                        }
                            

                                    }
                                
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;
}


GD0GDObjectsFactory::LeftGDObjectClassGDObjectFactory::LeftGDObjectClassGDObjectFactory() {
        }
        
    auto GD0GDObjectsFactory::LeftGDObjectClassGDObjectFactory::get(int32_t width, int32_t height, std::string name) -&gt; GDObject*{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return javaConstructInner([&amp;]() { return new Left(width, height, name); }, outer);
}


    auto GD0GDObjectsFactory::Right::reset() -&gt; void{
this-&gt;initialVariables-&gt;reset();
    
}


GD0GDObjectsFactory::Right::Right(int32_t width, int32_t height, std::string name) : GDObject(width, height, name, GD0SpecialAnimationGlobals::getInstance()-&gt;SPRITE), globals(GD0SpecialAnimationGlobals::getInstance()), stringUtil(StringUtil::getInstance()), tsUtil(TsUtil::getInstance()), ANIMATION_NAMES(
                                                        {
                                                            
                                                        }){

                        //super/this constructor call is in the constructor initializer list.
                        

                            //For kotlin this is before the body of the constructor.
                    
}


    auto GD0GDObjectsFactory::Right::getAnimationFromIndex(int32_t index) -&gt; std::string{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this-&gt;stringUtil-&gt;EMPTY_STRING;
}


    auto GD0GDObjectsFactory::Right::getAnimation(std::string animationName) -&gt; std::string{

    int32_t size = static_cast&lt;int32_t&gt;(this-&gt;ANIMATION_NAMES.size());;
    



        
                        for (
    int32_t index = 0;index &lt; size; index++)
        {

                        if(this-&gt;ANIMATION_NAMES[index] == animationName)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this-&gt;ANIMATION_NAMES[index];

                                    }
                                
}




        
                        for (
    int32_t index = 0;index &lt; size; index++)
        {

                        if(this-&gt;tsUtil-&gt;compareTo(this-&gt;ANIMATION_NAMES[index], animationName) == 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this-&gt;ANIMATION_NAMES[index];
</xsl:text>
</xsl:template>

<xsl:template name="part72627">
<xsl:text>
                                    }
                                
}




                            throw RuntimeException(animationName);
                    
}


    auto GD0GDObjectsFactory::Right::setAnimation(std::string animationName) -&gt; bool{

    int32_t size = static_cast&lt;int32_t&gt;(this-&gt;ANIMATION_NAMES.size());;
    



        
                        for (
    int32_t index = 0;index &lt; size; index++)
        {

                        if(this-&gt;ANIMATION_NAMES[index] == animationName)
                        
                                    {
                                    
                        if(this-&gt;animation != index)
                        
                                    {
                                    this-&gt;animation= index;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                                    }
                                
                             else 
                        if(static_cast&lt;int32_t&gt;(this-&gt;ANIMATION_NAMES.size()) == 1)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                                    }
                                
                        else {
                            


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;

                        }
                            

                                    }
                                
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;
}


GD0GDObjectsFactory::RightGDObjectClassGDObjectFactory::RightGDObjectClassGDObjectFactory() {
        }
        
    auto GD0GDObjectsFactory::RightGDObjectClassGDObjectFactory::get(int32_t width, int32_t height, std::string name) -&gt; GDObject*{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return javaConstructInner([&amp;]() { return new Right(width, height, name); }, outer);
}


    auto GD0GDObjectsFactory::Fire::reset() -&gt; void{
this-&gt;initialVariables-&gt;reset();
    
}


GD0GDObjectsFactory::Fire::Fire(int32_t width, int32_t height, std::string name) : GDObject(width, height, name, GD0SpecialAnimationGlobals::getInstance()-&gt;SPRITE), globals(GD0SpecialAnimationGlobals::getInstance()), stringUtil(StringUtil::getInstance()), tsUtil(TsUtil::getInstance()), ANIMATION_NAMES(
                                                        {
                                                            
                                                        }){

                        //super/this constructor call is in the constructor initializer list.
                        

                            //For kotlin this is before the body of the constructor.
                    
}


    auto GD0GDObjectsFactory::Fire::getAnimationFromIndex(int32_t index) -&gt; std::string{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this-&gt;stringUtil-&gt;EMPTY_STRING;
}


    auto GD0GDObjectsFactory::Fire::getAnimation(std::string animationName) -&gt; std::string{

    int32_t size = static_cast&lt;int32_t&gt;(this-&gt;ANIMATION_NAMES.size());;
    



        
                        for (
    int32_t index = 0;index &lt; size; index++)
        {

                        if(this-&gt;ANIMATION_NAMES[index] == animationName)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this-&gt;ANIMATION_NAMES[index];

                                    }
                                
}




        
                        for (
    int32_t index = 0;index &lt; size; index++)
        {

                        if(this-&gt;tsUtil-&gt;compareTo(this-&gt;ANIMATION_NAMES[index], animationName) == 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this-&gt;ANIMATION_NAMES[index];

                                    }
                                
}




                            throw RuntimeException(animationName);
                    
}


    auto GD0GDObjectsFactory::Fire::setAnimation(std::string animationName) -&gt; bool{

    int32_t size = static_cast&lt;int32_t&gt;(this-&gt;ANIMATION_NAMES.size());;
    



        
                        for (
    int32_t index = 0;index &lt; size; index++)
        {

                        if(this-&gt;ANIMATION_NAMES[index] == animationName)
                        
                                    {
                                    
                        if(this-&gt;animation != index)
                        
                                    {
                                    this-&gt;animation= index;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                                    }
                                
                             else 
                        if(static_cast&lt;int32_t&gt;(this-&gt;ANIMATION_NAMES.size()) == 1)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                                    }
                                
                        else {
                            


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;

                        }
                            

                                    }
                                
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;
}


GD0GDObjectsFactory::FireGDObjectClassGDObjectFactory::FireGDObjectClassGDObjectFactory() {
        }
        
    auto GD0GDObjectsFactory::FireGDObjectClassGDObjectFactory::get(int32_t width, int32_t height, std::string name) -&gt; GDObject*{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return javaConstructInner([&amp;]() { return new Fire(width, height, name); }, outer);
}


    auto GD0GDObjectsFactory::ScoreTEXT::reset() -&gt; void{
this-&gt;initialVariables-&gt;reset();
    
}


GD0GDObjectsFactory::ScoreTEXT::ScoreTEXT(int32_t width, int32_t height, std::string name) : GDObject(width, height, name, StringUtil::getInstance()-&gt;EMPTY_STRING), globals(GD0SpecialAnimationGlobals::getInstance()), stringUtil(StringUtil::getInstance()), tsUtil(TsUtil::getInstance()){

                        //super/this constructor call is in the constructor initializer list.
                        

                            //For kotlin this is before the body of the constructor.
                    
}


GD0GDObjectsFactory::ScoreTEXTGDObjectClassGDObjectFactory::ScoreTEXTGDObjectClassGDObjectFactory() {
        }
        
    auto GD0GDObjectsFactory::ScoreTEXTGDObjectClassGDObjectFactory::get(int32_t width, int32_t height, std::string name) -&gt; GDObject*{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return javaConstructInner([&amp;]() { return new ScoreTEXT(width, height, name); }, outer);
}


    auto GD0GDObjectsFactory::ScoreNUM::reset() -&gt; void{
this-&gt;initialVariables-&gt;reset();
    
}


GD0GDObjectsFactory::ScoreNUM::ScoreNUM(int32_t width, int32_t height, std::string name) : GDObject(width, height, name, StringUtil::getInstance()-&gt;EMPTY_STRING), globals(GD0SpecialAnimationGlobals::getInstance()), stringUtil(StringUtil::getInstance()), tsUtil(TsUtil::getInstance()){

                        //super/this constructor call is in the constructor initializer list.
                        

                            //For kotlin this is before the body of the constructor.
                    
}


GD0GDObjectsFactory::ScoreNUMGDObjectClassGDObjectFactory::ScoreNUMGDObjectClassGDObjectFactory() {
        }
        
    auto GD0GDObjectsFactory::ScoreNUMGDObjectClassGDObjectFactory::get(int32_t width, int32_t height, std::string name) -&gt; GDObject*{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return javaConstructInner([&amp;]() { return new ScoreNUM(width, height, name); }, outer);
}


    auto GD0GDObjectsFactory::UFO::reset() -&gt; void{
this-&gt;initialVariables-&gt;reset();
    
}


GD0GDObjectsFactory::UFO::UFO(int32_t width, int32_t height, std::string name) : GDObject(width, height, name, GD0SpecialAnimationGlobals::getInstance()-&gt;SPRITE), globals(GD0SpecialAnimationGlobals::getInstance()), stringUtil(StringUtil::getInstance()), tsUtil(TsUtil::getInstance()), ANIMATION_NAMES(
                                                        {
                                                            
                                                        }){

                        //super/this constructor call is in the constructor initializer list.
                        

                            //For kotlin this is before the body of the constructor.
                    
}


    auto GD0GDObjectsFactory::UFO::getAnimationFromIndex(int32_t index) -&gt; std::string{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this-&gt;stringUtil-&gt;EMPTY_STRING;
}


    auto GD0GDObjectsFactory::UFO::getAnimation(std::string animationName) -&gt; std::string{

    int32_t size = static_cast&lt;int32_t&gt;(this-&gt;ANIMATION_NAMES.size());;
    



        
                        for (
    int32_t index = 0;index &lt; size; index++)
        {

                        if(this-&gt;ANIMATION_NAMES[index] == animationName)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this-&gt;ANIMATION_NAMES[index];

                                    }
</xsl:text>
</xsl:template>

<xsl:template name="part84725">
<xsl:text>                                
}




        
                        for (
    int32_t index = 0;index &lt; size; index++)
        {

                        if(this-&gt;tsUtil-&gt;compareTo(this-&gt;ANIMATION_NAMES[index], animationName) == 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this-&gt;ANIMATION_NAMES[index];

                                    }
                                
}




                            throw RuntimeException(animationName);
                    
}


    auto GD0GDObjectsFactory::UFO::setAnimation(std::string animationName) -&gt; bool{

    int32_t size = static_cast&lt;int32_t&gt;(this-&gt;ANIMATION_NAMES.size());;
    



        
                        for (
    int32_t index = 0;index &lt; size; index++)
        {

                        if(this-&gt;ANIMATION_NAMES[index] == animationName)
                        
                                    {
                                    
                        if(this-&gt;animation != index)
                        
                                    {
                                    this-&gt;animation= index;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                                    }
                                
                             else 
                        if(static_cast&lt;int32_t&gt;(this-&gt;ANIMATION_NAMES.size()) == 1)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                                    }
                                
                        else {
                            


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;

                        }
                            

                                    }
                                
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;
}


GD0GDObjectsFactory::UFOGDObjectClassGDObjectFactory::UFOGDObjectClassGDObjectFactory() {
        }
        
    auto GD0GDObjectsFactory::UFOGDObjectClassGDObjectFactory::get(int32_t width, int32_t height, std::string name) -&gt; GDObject*{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return javaConstructInner([&amp;]() { return new UFO(width, height, name); }, outer);
}


    auto GD0GDObjectsFactory::Bomb::reset() -&gt; void{
this-&gt;initialVariables-&gt;reset();
    
}


GD0GDObjectsFactory::Bomb::Bomb(int32_t width, int32_t height, std::string name) : GDObject(width, height, name, GD0SpecialAnimationGlobals::getInstance()-&gt;SPRITE), globals(GD0SpecialAnimationGlobals::getInstance()), stringUtil(StringUtil::getInstance()), tsUtil(TsUtil::getInstance()), ANIMATION_NAMES(
                                                        {
                                                            
                                                        }){

                        //super/this constructor call is in the constructor initializer list.
                        

                            //For kotlin this is before the body of the constructor.
                    
}


    auto GD0GDObjectsFactory::Bomb::getAnimationFromIndex(int32_t index) -&gt; std::string{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this-&gt;stringUtil-&gt;EMPTY_STRING;
}


    auto GD0GDObjectsFactory::Bomb::getAnimation(std::string animationName) -&gt; std::string{

    int32_t size = static_cast&lt;int32_t&gt;(this-&gt;ANIMATION_NAMES.size());;
    



        
                        for (
    int32_t index = 0;index &lt; size; index++)
        {

                        if(this-&gt;ANIMATION_NAMES[index] == animationName)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this-&gt;ANIMATION_NAMES[index];

                                    }
                                
}




        
                        for (
    int32_t index = 0;index &lt; size; index++)
        {

                        if(this-&gt;tsUtil-&gt;compareTo(this-&gt;ANIMATION_NAMES[index], animationName) == 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this-&gt;ANIMATION_NAMES[index];

                                    }
                                
}




                            throw RuntimeException(animationName);
                    
}


    auto GD0GDObjectsFactory::Bomb::setAnimation(std::string animationName) -&gt; bool{

    int32_t size = static_cast&lt;int32_t&gt;(this-&gt;ANIMATION_NAMES.size());;
    



        
                        for (
    int32_t index = 0;index &lt; size; index++)
        {

                        if(this-&gt;ANIMATION_NAMES[index] == animationName)
                        
                                    {
                                    
                        if(this-&gt;animation != index)
                        
                                    {
                                    this-&gt;animation= index;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                                    }
                                
                             else 
                        if(static_cast&lt;int32_t&gt;(this-&gt;ANIMATION_NAMES.size()) == 1)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                                    }
                                
                        else {
                            


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;

                        }
                            

                                    }
                                
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;
}


GD0GDObjectsFactory::BombGDObjectClassGDObjectFactory::BombGDObjectClassGDObjectFactory() {
        }
        
    auto GD0GDObjectsFactory::BombGDObjectClassGDObjectFactory::get(int32_t width, int32_t height, std::string name) -&gt; GDObject*{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return javaConstructInner([&amp;]() { return new Bomb(width, height, name); }, outer);
}


    auto GD0GDObjectsFactory::Count::reset() -&gt; void{
this-&gt;initialVariables-&gt;reset();
    
}


GD0GDObjectsFactory::Count::Count(int32_t width, int32_t height, std::string name) : GDObject(width, height, name, StringUtil::getInstance()-&gt;EMPTY_STRING), globals(GD0SpecialAnimationGlobals::getInstance()), stringUtil(StringUtil::getInstance()), tsUtil(TsUtil::getInstance()){

                        //super/this constructor call is in the constructor initializer list.
                        

                            //For kotlin this is before the body of the constructor.
                    
}


GD0GDObjectsFactory::CountGDObjectClassGDObjectFactory::CountGDObjectClassGDObjectFactory() {
        }
        
    auto GD0GDObjectsFactory::CountGDObjectClassGDObjectFactory::get(int32_t width, int32_t height, std::string name) -&gt; GDObject*{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return javaConstructInner([&amp;]() { return new Count(width, height, name); }, outer);
}


    auto GD0GDObjectsFactory::BombTextNUM::reset() -&gt; void{
this-&gt;initialVariables-&gt;reset();
    
}


GD0GDObjectsFactory::BombTextNUM::BombTextNUM(int32_t width, int32_t height, std::string name) : GDObject(width, height, name, StringUtil::getInstance()-&gt;EMPTY_STRING), globals(GD0SpecialAnimationGlobals::getInstance()), stringUtil(StringUtil::getInstance()), tsUtil(TsUtil::getInstance()){

                        //super/this constructor call is in the constructor initializer list.
                        

                            //For kotlin this is before the body of the constructor.
                    
}


GD0GDObjectsFactory::BombTextNUMGDObjectClassGDObjectFactory::BombTextNUMGDObjectClassGDObjectFactory() {
        }
        
    auto GD0GDObjectsFactory::BombTextNUMGDObjectClassGDObjectFactory::get(int32_t width, int32_t height, std::string name) -&gt; GDObject*{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return javaConstructInner([&amp;]() { return new BombTextNUM(width, height, name); }, outer);
}


    auto GD0GDObjectsFactory::Base::reset() -&gt; void{
this-&gt;initialVariables-&gt;reset();
    
}


GD0GDObjectsFactory::Base::Base(int32_t width, int32_t height, std::string name) : GDObject(width, height, name, GD0SpecialAnimationGlobals::getInstance()-&gt;SPRITE), globals(GD0SpecialAnimationGlobals::getInstance()), stringUtil(StringUtil::getInstance()), tsUtil(TsUtil::getInstance()), ANIMATION_NAMES(
                                                        {
                                                            
                                                        }){

                        //super/this constructor call is in the constructor initializer list.
                        

                            //For kotlin this is before the body of the constructor.
                    
}


    auto GD0GDObjectsFactory::Base::getAnimationFromIndex(int32_t index) -&gt; std::string{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this-&gt;stringUtil-&gt;EMPTY_STRING;
}


    auto GD0GDObjectsFactory::Base::getAnimation(std::string animationName) -&gt; std::string{

    int32_t size = static_cast&lt;int32_t&gt;(this-&gt;ANIMATION_NAMES.size());;
</xsl:text>
</xsl:template>

<xsl:template name="part96837">
<xsl:text>    



        
                        for (
    int32_t index = 0;index &lt; size; index++)
        {

                        if(this-&gt;ANIMATION_NAMES[index] == animationName)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this-&gt;ANIMATION_NAMES[index];

                                    }
                                
}




        
                        for (
    int32_t index = 0;index &lt; size; index++)
        {

                        if(this-&gt;tsUtil-&gt;compareTo(this-&gt;ANIMATION_NAMES[index], animationName) == 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this-&gt;ANIMATION_NAMES[index];

                                    }
                                
}




                            throw RuntimeException(animationName);
                    
}


    auto GD0GDObjectsFactory::Base::setAnimation(std::string animationName) -&gt; bool{

    int32_t size = static_cast&lt;int32_t&gt;(this-&gt;ANIMATION_NAMES.size());;
    



        
                        for (
    int32_t index = 0;index &lt; size; index++)
        {

                        if(this-&gt;ANIMATION_NAMES[index] == animationName)
                        
                                    {
                                    
                        if(this-&gt;animation != index)
                        
                                    {
                                    this-&gt;animation= index;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                                    }
                                
                             else 
                        if(static_cast&lt;int32_t&gt;(this-&gt;ANIMATION_NAMES.size()) == 1)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                                    }
                                
                        else {
                            


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;

                        }
                            

                                    }
                                
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;
}


GD0GDObjectsFactory::BaseGDObjectClassGDObjectFactory::BaseGDObjectClassGDObjectFactory() {
        }
        
    auto GD0GDObjectsFactory::BaseGDObjectClassGDObjectFactory::get(int32_t width, int32_t height, std::string name) -&gt; GDObject*{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return javaConstructInner([&amp;]() { return new Base(width, height, name); }, outer);
}


GD0GDObjectsFactory::GD0GDObjectsFactory() : logUtil(LogUtil::getInstance()), commonStrings(CommonStrings::getInstance()), stringUtil(StringUtil::getInstance()), pointFactory(PointFactory::getInstance()), basicColorUtil(BasicColorUtil::getInstance()), gdBehaviorUtil(GDBehaviorUtil::getInstance()), gdUtil(GDUtil::getInstance()), gameGlobals(GDGameGlobals::getInstance()), gdExtensionGDNodes(GDExtensionGDNodes::getInstance()), globals(GD0SpecialAnimationGlobals::getInstance()), Invader1GDObjectFactory(javaConstructInner([&amp;]() { return new Invader1GDObjectClassGDObjectFactory(); }, this)), Invader2GDObjectFactory(javaConstructInner([&amp;]() { return new Invader2GDObjectClassGDObjectFactory(); }, this)), Invader3GDObjectFactory(javaConstructInner([&amp;]() { return new Invader3GDObjectClassGDObjectFactory(); }, this)), ShipGDObjectFactory(javaConstructInner([&amp;]() { return new ShipGDObjectClassGDObjectFactory(); }, this)), BackgroundGDObjectFactory(javaConstructInner([&amp;]() { return new BackgroundGDObjectClassGDObjectFactory(); }, this)), BulletGDObjectFactory(javaConstructInner([&amp;]() { return new BulletGDObjectClassGDObjectFactory(); }, this)), LeftGDObjectFactory(javaConstructInner([&amp;]() { return new LeftGDObjectClassGDObjectFactory(); }, this)), RightGDObjectFactory(javaConstructInner([&amp;]() { return new RightGDObjectClassGDObjectFactory(); }, this)), FireGDObjectFactory(javaConstructInner([&amp;]() { return new FireGDObjectClassGDObjectFactory(); }, this)), ScoreTEXTGDObjectFactory(javaConstructInner([&amp;]() { return new ScoreTEXTGDObjectClassGDObjectFactory(); }, this)), ScoreNUMGDObjectFactory(javaConstructInner([&amp;]() { return new ScoreNUMGDObjectClassGDObjectFactory(); }, this)), UFOGDObjectFactory(javaConstructInner([&amp;]() { return new UFOGDObjectClassGDObjectFactory(); }, this)), BombGDObjectFactory(javaConstructInner([&amp;]() { return new BombGDObjectClassGDObjectFactory(); }, this)), CountGDObjectFactory(javaConstructInner([&amp;]() { return new CountGDObjectClassGDObjectFactory(); }, this)), BombTextNUMGDObjectFactory(javaConstructInner([&amp;]() { return new BombTextNUMGDObjectClassGDObjectFactory(); }, this)), BaseGDObjectFactory(javaConstructInner([&amp;]() { return new BaseGDObjectClassGDObjectFactory(); }, this)), EnemyGDObjectFactoryList(new BasicArrayListD()){
this-&gt;logUtil-&gt;putF(this-&gt;commonStrings-&gt;START, this, this-&gt;commonStrings-&gt;CONSTRUCTOR);
    
([](auto* receiver, auto&amp;&amp;... values) -&gt; decltype(receiver-&gt;add(values...)) { if (auto* widget = dynamic_cast&lt;ImmutableBasicArrayList*&gt;(receiver)) return widget-&gt;ImmutableBasicArrayList::add(values...); return receiver-&gt;add(values...); }(this-&gt;EnemyGDObjectFactoryList, this-&gt;Invader1GDObjectFactory));;
    
([](auto* receiver, auto&amp;&amp;... values) -&gt; decltype(receiver-&gt;add(values...)) { if (auto* widget = dynamic_cast&lt;ImmutableBasicArrayList*&gt;(receiver)) return widget-&gt;ImmutableBasicArrayList::add(values...); return receiver-&gt;add(values...); }(this-&gt;EnemyGDObjectFactoryList, this-&gt;Invader2GDObjectFactory));;
    
([](auto* receiver, auto&amp;&amp;... values) -&gt; decltype(receiver-&gt;add(values...)) { if (auto* widget = dynamic_cast&lt;ImmutableBasicArrayList*&gt;(receiver)) return widget-&gt;ImmutableBasicArrayList::add(values...); return receiver-&gt;add(values...); }(this-&gt;EnemyGDObjectFactoryList, this-&gt;Invader3GDObjectFactory));;
    
this-&gt;logUtil-&gt;putF(this-&gt;commonStrings-&gt;END, this, this-&gt;commonStrings-&gt;CONSTRUCTOR);
    
}


    auto GD0GDObjectsFactory::getEnemyIndex(std::string name) -&gt; int32_t{

                        if(name == this-&gt;globals-&gt;INVADER1_OBJECT_NAME)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return 0;

                                    }
                                
                             else 
                        if(name == this-&gt;globals-&gt;INVADER2_OBJECT_NAME)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return 1;

                                    }
                                
                             else 
                        if(name == this-&gt;globals-&gt;INVADER3_OBJECT_NAME)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return 2;

                                    }
                                



                            throw RuntimeException(JavaString::valueOf("Missing index for Name: ") +JavaString::valueOf(name));
                    
}


    auto GD0GDObjectsFactory::getEnemyName(std::string name) -&gt; std::string{

                        if(name == this-&gt;globals-&gt;INVADER1_OBJECT_NAME)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this-&gt;globals-&gt;INVADER1_OBJECT_NAME;

                                    }
                                
                             else 
                        if(name == this-&gt;globals-&gt;INVADER2_OBJECT_NAME)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this-&gt;globals-&gt;INVADER2_OBJECT_NAME;

                                    }
                                
                             else 
                        if(name == this-&gt;globals-&gt;INVADER3_OBJECT_NAME)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this-&gt;globals-&gt;INVADER3_OBJECT_NAME;

                                    }
                                
                             else 
                        if(JavaObjects::equals(name, this-&gt;globals-&gt;INVADER1_OBJECT_NAME))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this-&gt;globals-&gt;INVADER1_OBJECT_NAME;

                                    }
                                
                             else 
                        if(JavaObjects::equals(name, this-&gt;globals-&gt;INVADER2_OBJECT_NAME))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this-&gt;globals-&gt;INVADER2_OBJECT_NAME;

                                    }
                                
                             else 
                        if(JavaObjects::equals(name, this-&gt;globals-&gt;INVADER3_OBJECT_NAME))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
</xsl:text>
</xsl:template>

<xsl:template name="part108969">
<xsl:text>                        
                        
                        return this-&gt;globals-&gt;INVADER3_OBJECT_NAME;

                                    }
                                



                            throw RuntimeException(JavaString::valueOf("Missing Name: ") +JavaString::valueOf(name));
                    
}




        #endif //ORG_ALLBINARY_GAME_CANVAS_GD0GDOBJECTSFACTORY_CPP</xsl:text>
</xsl:template>

<xsl:template name="part109451">
<xsl:text>/*objectsGroupsAsString=,
        */
        
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_GD1GDOBJECTSFACTORY_H
        #define ORG_ALLBINARY_GAME_CANVAS_GD1GDOBJECTSFACTORY_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include &lt;vector&gt;
        
            #include &lt;cstdint&gt;
            #include &lt;memory&gt;
            #include &lt;string&gt;
            #include "java/lang/String.h"
        
#include &lt;java/lang/JavaInnerConstruction.h&gt;

            #include "java/lang/Object.h"
        
            #include "java/lang/RuntimeException.h"
        



class GDUtil;
class GDExtensionGDNodes;



#include &lt;org/allbinary/game/layout/GDObject.h&gt;
#include &lt;org/allbinary/game/layout/GDObjectFactory.h&gt;
class BasicColorUtil;

class LogUtil;
class CommonStrings;
class StringUtil;


class TsUtil;
class GDBehaviorUtil;

class PointFactory;
class NullUtil;
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if !__has_include("org/allbinary/game/canvas/GDGameGlobals.h") &amp;&amp; __has_include("GDGameGlobals.h")
#include "GDGameGlobals.h"
#else
class GDGameGlobals;
#endif
#if !__has_include("org/allbinary/game/canvas/GD1SpecialAnimationGlobals.h") &amp;&amp; __has_include("GD1SpecialAnimationGlobals.h")
#include "GD1SpecialAnimationGlobals.h"
#else
class GD1SpecialAnimationGlobals;
#endif
//class Background;
//class BackgroundGDObjectClassGDObjectFactory;
//class Title;
//class TitleGDObjectClassGDObjectFactory;
//class Instruction1;
//class Instruction1GDObjectClassGDObjectFactory;
//class Instruction2;
//class Instruction2GDObjectClassGDObjectFactory;
//class Instruction1b;
//class Instruction1bGDObjectClassGDObjectFactory;

                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        //LayoutGDObjects name=Title
class GD1GDObjectsFactory
            : public virtual Object
             {
public: class Enemy;
public: class Background;
public: class BackgroundGDObjectClassGDObjectFactory;
public: class Title;
public: class TitleGDObjectClassGDObjectFactory;
public: class Instruction1;
public: class Instruction1GDObjectClassGDObjectFactory;
public: class Instruction2;
public: class Instruction2GDObjectClassGDObjectFactory;
public: class Instruction1b;
public: class Instruction1bGDObjectClassGDObjectFactory;

    private: static Object* instance;

    public: static GD1GDObjectsFactory* getInstanceOrCreate();

    public: static GD1GDObjectsFactory* getInstance();

    /*protected*/ public: LogUtil* logUtil;

    private: CommonStrings* commonStrings;

    private: StringUtil* stringUtil;

    private: PointFactory* pointFactory;

    private: BasicColorUtil* basicColorUtil;

    private: GDBehaviorUtil* gdBehaviorUtil;

    private: GDUtil* gdUtil;

    private: GDGameGlobals* gameGlobals;

    private: GDExtensionGDNodes* gdExtensionGDNodes;

    private: GD1SpecialAnimationGlobals* globals;
//ObjectsGroups - GDObject
//inner= member=true isStatic=
public: class Enemy: public GDObject {

    public: GD1GDObjectsFactory* outer = javaConstructingOuter&lt;decltype(outer)&gt;;
/*Static stuff is not allowed for CPP inner classes*//**/


    public: StringUtil* stringUtil;

    public: TsUtil* tsUtil;

public: Enemy(int32_t width, int32_t height, std::string name, std::string type);

    public: void reset();


};

            //Generic GDObject
//inner= member=true isStatic=
public: class Background: public GDObject {

    public: GD1GDObjectsFactory* outer = javaConstructingOuter&lt;decltype(outer)&gt;;
/*Static stuff is not allowed for CPP inner classes*//**/


    public: GD1SpecialAnimationGlobals* globals;

    public: StringUtil* stringUtil;

    public: TsUtil* tsUtil;

    public: void reset();

    public: std::vector&lt;std::string&gt; ANIMATION_NAMES;

public: Background(int32_t width, int32_t height, std::string name);

    public: std::string getAnimationFromIndex(int32_t index);

    public: std::string getAnimation(std::string animationName);

    public: bool setAnimation(std::string animationName);


};

            
//inner= member=true isStatic=
public: class BackgroundGDObjectClassGDObjectFactory: public GDObjectFactory {

    public: GD1GDObjectsFactory* outer = javaConstructingOuter&lt;decltype(outer)&gt;;
/*Static stuff is not allowed for CPP inner classes*//**/



            
    public: BackgroundGDObjectClassGDObjectFactory();
        
    public: GDObject* get(int32_t width, int32_t height, std::string name);


};

            
    public: GDObjectFactory* BackgroundGDObjectFactory;
//Generic GDObject
//inner= member=true isStatic=
public: class Title: public GDObject {

    public: GD1GDObjectsFactory* outer = javaConstructingOuter&lt;decltype(outer)&gt;;
/*Static stuff is not allowed for CPP inner classes*//**/


    public: GD1SpecialAnimationGlobals* globals;

    public: StringUtil* stringUtil;

    public: TsUtil* tsUtil;

    public: void reset();

public: Title(int32_t width, int32_t height, std::string name);


};

            
//inner= member=true isStatic=
public: class TitleGDObjectClassGDObjectFactory: public GDObjectFactory {

    public: GD1GDObjectsFactory* outer = javaConstructingOuter&lt;decltype(outer)&gt;;
/*Static stuff is not allowed for CPP inner classes*//**/



            
    public: TitleGDObjectClassGDObjectFactory();
        
    public: GDObject* get(int32_t width, int32_t height, std::string name);


};

            
    public: GDObjectFactory* TitleGDObjectFactory;
//Generic GDObject
//inner= member=true isStatic=
public: class Instruction1: public GDObject {

    public: GD1GDObjectsFactory* outer = javaConstructingOuter&lt;decltype(outer)&gt;;
/*Static stuff is not allowed for CPP inner classes*//**/


    public: GD1SpecialAnimationGlobals* globals;

    public: StringUtil* stringUtil;

    public: TsUtil* tsUtil;

    public: void reset();

public: Instruction1(int32_t width, int32_t height, std::string name);


};

            
//inner= member=true isStatic=
public: class Instruction1GDObjectClassGDObjectFactory: public GDObjectFactory {

    public: GD1GDObjectsFactory* outer = javaConstructingOuter&lt;decltype(outer)&gt;;
/*Static stuff is not allowed for CPP inner classes*//**/



            
    public: Instruction1GDObjectClassGDObjectFactory();
        
    public: GDObject* get(int32_t width, int32_t height, std::string name);


};

            
    public: GDObjectFactory* Instruction1GDObjectFactory;
//Generic GDObject
//inner= member=true isStatic=
public: class Instruction2: public GDObject {

    public: GD1GDObjectsFactory* outer = javaConstructingOuter&lt;decltype(outer)&gt;;
/*Static stuff is not allowed for CPP inner classes*//**/


    public: GD1SpecialAnimationGlobals* globals;

    public: StringUtil* stringUtil;

    public: TsUtil* tsUtil;

    public: void reset();

public: Instruction2(int32_t width, int32_t height, std::string name);


};

            
//inner= member=true isStatic=
public: class Instruction2GDObjectClassGDObjectFactory: public GDObjectFactory {

    public: GD1GDObjectsFactory* outer = javaConstructingOuter&lt;decltype(outer)&gt;;
/*Static stuff is not allowed for CPP inner classes*//**/



            
    public: Instruction2GDObjectClassGDObjectFactory();
        
    public: GDObject* get(int32_t width, int32_t height, std::string name);


};

            
    public: GDObjectFactory* Instruction2GDObjectFactory;
//Generic GDObject
//inner= member=true isStatic=
public: class Instruction1b: public GDObject {

    public: GD1GDObjectsFactory* outer = javaConstructingOuter&lt;decltype(outer)&gt;;
/*Static stuff is not allowed for CPP inner classes*//**/


    public: GD1SpecialAnimationGlobals* globals;

    public: StringUtil* stringUtil;

    public: TsUtil* tsUtil;

    public: void reset();

public: Instruction1b(int32_t width, int32_t height, std::string name);


};

            
//inner= member=true isStatic=
public: class Instruction1bGDObjectClassGDObjectFactory: public GDObjectFactory {

    public: GD1GDObjectsFactory* outer = javaConstructingOuter&lt;decltype(outer)&gt;;
/*Static stuff is not allowed for CPP inner classes*//**/



            
    public: Instruction1bGDObjectClassGDObjectFactory();
        
    public: GDObject* get(int32_t width, int32_t height, std::string name);


};

            
    public: GDObjectFactory* Instruction1bGDObjectFactory;

private: GD1GDObjectsFactory();

};

            


        #endif //ORG_ALLBINARY_GAME_CANVAS_GD1GDOBJECTSFACTORY_H

        
        #if defined(JAVA_COMPLETE_TYPES) &amp;&amp; !defined(ORG_ALLBINARY_GAME_CANVAS_GD1GDOBJECTSFACTORY_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_CANVAS_GD1GDOBJECTSFACTORY_H_COMPLETE
        


#if __has_include(&lt;org/allbinary/game/layout/GDUtil.h&gt;)
#include &lt;org/allbinary/game/layout/GDUtil.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/GDExtensionGDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/GDExtensionGDNodes.h&gt;
#endif



#if __has_include(&lt;org/allbinary/game/layout/GDObject.h&gt;)
#include &lt;org/allbinary/game/layout/GDObject.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/layout/GDObjectFactory.h&gt;)
#include &lt;org/allbinary/game/layout/GDObjectFactory.h&gt;
#endif
#if __has_include(&lt;org/allbinary/graphics/color/BasicColorUtil.h&gt;)
#include &lt;org/allbinary/graphics/color/BasicColorUtil.h&gt;
#endif

#if __has_include(&lt;org/allbinary/logic/communication/log/LogUtil.h&gt;)
#include &lt;org/allbinary/logic/communication/log/LogUtil.h&gt;
#endif
#if __has_include(&lt;org/allbinary/string/CommonStrings.h&gt;)
#include &lt;org/allbinary/string/CommonStrings.h&gt;
#endif
#if __has_include(&lt;org/allbinary/logic/string/StringUtil.h&gt;)
#include &lt;org/allbinary/logic/string/StringUtil.h&gt;
#endif


#if __has_include(&lt;org/allbinary/TsUtil.h&gt;)
#include &lt;org/allbinary/TsUtil.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/layer/behavior/GDBehaviorUtil.h&gt;)
#include &lt;org/allbinary/game/layer/behavior/GDBehaviorUtil.h&gt;
#endif

#if __has_include(&lt;org/allbinary/graphics/PointFactory.h&gt;)
#include &lt;org/allbinary/graphics/PointFactory.h&gt;
#endif
#if __has_include(&lt;org/allbinary/logic/NullUtil.h&gt;)
#include &lt;org/allbinary/logic/NullUtil.h&gt;
#endif
#if __has_include("org/allbinary/game/canvas/GDGameGlobals.h")
#include "org/allbinary/game/canvas/GDGameGlobals.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD1SpecialAnimationGlobals.h")
#include "org/allbinary/game/canvas/GD1SpecialAnimationGlobals.h"
#endif

        #endif
//@@ABSOURCE@@
/*objectsGroupsAsString=,
        */
        
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_GD1GDOBJECTSFACTORY_CPP
        #define ORG_ALLBINARY_GAME_CANVAS_GD1GDOBJECTSFACTORY_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/canvas/GD1GDObjectsFactory.h"
        
#include &lt;org/allbinary/game/canvas/GD0SpecialAnimation.h&gt;
#include &lt;org/allbinary/game/canvas/GD1SpecialAnimation.h&gt;
#include &lt;org/allbinary/game/map/GDGeographicMap.h&gt;
#include &lt;org/allbinary/animation/image/ImageArraySpecialAnimation.h&gt;
#include &lt;org/allbinary/animation/special/TitleAnimation.h&gt;
#include &lt;org/allbinary/animation/IndexedAnimationBehavior.h&gt;
#include &lt;org/allbinary/game/init/GDGameStaticInitializerFactory.h&gt;
#include &lt;org/allbinary/game/layout/GDNodeStatsFactory.h&gt;
#include &lt;org/allbinary/logic/io/AbFileInputStream.h&gt;
#include &lt;org/allbinary/logic/system/security/licensing/GDGameClientInformationInterfaceFactory.h&gt;
#include &lt;org/allbinary/media/graphics/geography/map/BasicGeographicMap.h&gt;
</xsl:text>
</xsl:template>

<xsl:template name="part121538">
<xsl:text>
            #include &lt;vector&gt;
        
            #include &lt;cstdint&gt;
            #include &lt;memory&gt;
            #include &lt;string&gt;
            #include "java/lang/String.h"

        
            #include "java/lang/Object.h"
        
            #include "java/lang/RuntimeException.h"
        
#include &lt;javax/microedition/lcdui/Graphics.h&gt;

      
#include &lt;org/allbinary/AndroidUtil.h&gt;

      
#include &lt;org/allbinary/game/layout/GDConfig.h&gt;

      
#include &lt;org/allbinary/game/layout/GDUtil.h&gt;

      
#include &lt;org/allbinary/game/canvas/GDExtensionGDNodes.h&gt;

      
#include &lt;org/allbinary/game/layer/SoftJoystickInterface.h&gt;

      
#include &lt;org/allbinary/game/layer/SWTUtil.h&gt;

      
#include &lt;org/allbinary/game/layer/GDGameLayer.h&gt;

      
#include &lt;org/allbinary/game/layout/GDObject.h&gt;

      
#include &lt;org/allbinary/game/layout/GDObjectFactory.h&gt;

      
#include &lt;org/allbinary/graphics/color/BasicColorUtil.h&gt;

      
#include &lt;org/allbinary/logic/string/StringMaker.h&gt;

      
#include &lt;org/allbinary/logic/communication/log/LogUtil.h&gt;

      
#include &lt;org/allbinary/string/CommonStrings.h&gt;

      
#include &lt;org/allbinary/logic/string/StringUtil.h&gt;

      
#include &lt;org/allbinary/util/BasicArrayList.h&gt;

      
#include &lt;org/allbinary/util/BasicArrayListD.h&gt;

      
#include &lt;org/allbinary/TsUtil.h&gt;

      
#include &lt;org/allbinary/game/layer/behavior/GDBehaviorUtil.h&gt;

      
#include &lt;org/allbinary/graphics/GPoint.h&gt;

      
#include &lt;org/allbinary/graphics/PointFactory.h&gt;

      
#include &lt;org/allbinary/logic/NullUtil.h&gt;

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if __has_include("org/allbinary/game/canvas/GDGameGlobals.h")
#include "org/allbinary/game/canvas/GDGameGlobals.h"
#elif __has_include("GDGameGlobals.h")
#include "GDGameGlobals.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD1SpecialAnimationGlobals.h")
#include "org/allbinary/game/canvas/GD1SpecialAnimationGlobals.h"
#elif __has_include("GD1SpecialAnimationGlobals.h")
#include "GD1SpecialAnimationGlobals.h"
#endif
//#include "org/allbinary/game/canvas/Background.h"
//#include "org/allbinary/game/canvas/BackgroundGDObjectClassGDObjectFactory.h"
//#include "org/allbinary/game/canvas/Title.h"
//#include "org/allbinary/game/canvas/TitleGDObjectClassGDObjectFactory.h"
//#include "org/allbinary/game/canvas/Instruction1.h"
//#include "org/allbinary/game/canvas/Instruction1GDObjectClassGDObjectFactory.h"
//#include "org/allbinary/game/canvas/Instruction2.h"
//#include "org/allbinary/game/canvas/Instruction2GDObjectClassGDObjectFactory.h"
//#include "org/allbinary/game/canvas/Instruction1b.h"
//#include "org/allbinary/game/canvas/Instruction1bGDObjectClassGDObjectFactory.h"
//LayoutGDObjects name=Title
decltype(GD1GDObjectsFactory::instance) GD1GDObjectsFactory::instance = NullUtil::getInstance()-&gt;NULL_OBJECT;

    auto GD1GDObjectsFactory::getInstanceOrCreate() -&gt; GD1GDObjectsFactory*{

                        if(GD1GDObjectsFactory::instance == NullUtil::getInstance()-&gt;NULL_OBJECT)
                        
                                    {
                                    GD1GDObjectsFactory::instance= new GD1GDObjectsFactory();
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return dynamic_cast&lt;GD1GDObjectsFactory*&gt;(GD1GDObjectsFactory::instance);
}


    auto GD1GDObjectsFactory::getInstance() -&gt; GD1GDObjectsFactory*{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return dynamic_cast&lt;GD1GDObjectsFactory*&gt;(GD1GDObjectsFactory::instance);
}


GD1GDObjectsFactory::Enemy::Enemy(int32_t width, int32_t height, std::string name, std::string type) : GDObject(width, height, name, type), stringUtil(StringUtil::getInstance()), tsUtil(TsUtil::getInstance()){

                        //super/this constructor call is in the constructor initializer list.
                        

                            //For kotlin this is before the body of the constructor.
                    
}


    auto GD1GDObjectsFactory::Enemy::reset() -&gt; void{
this-&gt;initialVariables-&gt;reset();
    
}


    auto GD1GDObjectsFactory::Background::reset() -&gt; void{
this-&gt;initialVariables-&gt;reset();
    
}


GD1GDObjectsFactory::Background::Background(int32_t width, int32_t height, std::string name) : GDObject(width, height, name, GD1SpecialAnimationGlobals::getInstance()-&gt;SPRITE), globals(GD1SpecialAnimationGlobals::getInstance()), stringUtil(StringUtil::getInstance()), tsUtil(TsUtil::getInstance()), ANIMATION_NAMES(
                                                        {
                                                            
                                                        }){

                        //super/this constructor call is in the constructor initializer list.
                        

                            //For kotlin this is before the body of the constructor.
                    
}


    auto GD1GDObjectsFactory::Background::getAnimationFromIndex(int32_t index) -&gt; std::string{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this-&gt;stringUtil-&gt;EMPTY_STRING;
}


    auto GD1GDObjectsFactory::Background::getAnimation(std::string animationName) -&gt; std::string{

    int32_t size = static_cast&lt;int32_t&gt;(this-&gt;ANIMATION_NAMES.size());;
    



        
                        for (
    int32_t index = 0;index &lt; size; index++)
        {

                        if(this-&gt;ANIMATION_NAMES[index] == animationName)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this-&gt;ANIMATION_NAMES[index];

                                    }
                                
}




        
                        for (
    int32_t index = 0;index &lt; size; index++)
        {

                        if(this-&gt;tsUtil-&gt;compareTo(this-&gt;ANIMATION_NAMES[index], animationName) == 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this-&gt;ANIMATION_NAMES[index];

                                    }
                                
}




                            throw RuntimeException(animationName);
                    
}


    auto GD1GDObjectsFactory::Background::setAnimation(std::string animationName) -&gt; bool{

    int32_t size = static_cast&lt;int32_t&gt;(this-&gt;ANIMATION_NAMES.size());;
    



        
                        for (
    int32_t index = 0;index &lt; size; index++)
        {

                        if(this-&gt;ANIMATION_NAMES[index] == animationName)
                        
                                    {
                                    
                        if(this-&gt;animation != index)
                        
                                    {
                                    this-&gt;animation= index;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                                    }
                                
                             else 
                        if(static_cast&lt;int32_t&gt;(this-&gt;ANIMATION_NAMES.size()) == 1)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                                    }
                                
                        else {
                            


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;

                        }
                            

                                    }
                                
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;
}


GD1GDObjectsFactory::BackgroundGDObjectClassGDObjectFactory::BackgroundGDObjectClassGDObjectFactory() {
        }
        
    auto GD1GDObjectsFactory::BackgroundGDObjectClassGDObjectFactory::get(int32_t width, int32_t height, std::string name) -&gt; GDObject*{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return javaConstructInner([&amp;]() { return new Background(width, height, name); }, outer);
}


    auto GD1GDObjectsFactory::Title::reset() -&gt; void{
this-&gt;initialVariables-&gt;reset();
    
}


GD1GDObjectsFactory::Title::Title(int32_t width, int32_t height, std::string name) : GDObject(width, height, name, StringUtil::getInstance()-&gt;EMPTY_STRING), globals(GD1SpecialAnimationGlobals::getInstance()), stringUtil(StringUtil::getInstance()), tsUtil(TsUtil::getInstance()){

                        //super/this constructor call is in the constructor initializer list.
                        

                            //For kotlin this is before the body of the constructor.
                    
}


GD1GDObjectsFactory::TitleGDObjectClassGDObjectFactory::TitleGDObjectClassGDObjectFactory() {
        }
        
    auto GD1GDObjectsFactory::TitleGDObjectClassGDObjectFactory::get(int32_t width, int32_t height, std::string name) -&gt; GDObject*{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return javaConstructInner([&amp;]() { return new Title(width, height, name); }, outer);
}


    auto GD1GDObjectsFactory::Instruction1::reset() -&gt; void{
this-&gt;initialVariables-&gt;reset();
    
}


GD1GDObjectsFactory::Instruction1::Instruction1(int32_t width, int32_t height, std::string name) : GDObject(width, height, name, StringUtil::getInstance()-&gt;EMPTY_STRING), globals(GD1SpecialAnimationGlobals::getInstance()), stringUtil(StringUtil::getInstance()), tsUtil(TsUtil::getInstance()){

                        //super/this constructor call is in the constructor initializer list.
                        

                            //For kotlin this is before the body of the constructor.
                    
}


GD1GDObjectsFactory::Instruction1GDObjectClassGDObjectFactory::Instruction1GDObjectClassGDObjectFactory() {
        }
        
    auto GD1GDObjectsFactory::Instruction1GDObjectClassGDObjectFactory::get(int32_t width, int32_t height, std::string name) -&gt; GDObject*{



                        //if statement needs to be on the same line and ternary does not work the same way.
</xsl:text>
</xsl:template>

<xsl:template name="part133647">
<xsl:text>                        
                        
                        return javaConstructInner([&amp;]() { return new Instruction1(width, height, name); }, outer);
}


    auto GD1GDObjectsFactory::Instruction2::reset() -&gt; void{
this-&gt;initialVariables-&gt;reset();
    
}


GD1GDObjectsFactory::Instruction2::Instruction2(int32_t width, int32_t height, std::string name) : GDObject(width, height, name, StringUtil::getInstance()-&gt;EMPTY_STRING), globals(GD1SpecialAnimationGlobals::getInstance()), stringUtil(StringUtil::getInstance()), tsUtil(TsUtil::getInstance()){

                        //super/this constructor call is in the constructor initializer list.
                        

                            //For kotlin this is before the body of the constructor.
                    
}


GD1GDObjectsFactory::Instruction2GDObjectClassGDObjectFactory::Instruction2GDObjectClassGDObjectFactory() {
        }
        
    auto GD1GDObjectsFactory::Instruction2GDObjectClassGDObjectFactory::get(int32_t width, int32_t height, std::string name) -&gt; GDObject*{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return javaConstructInner([&amp;]() { return new Instruction2(width, height, name); }, outer);
}


    auto GD1GDObjectsFactory::Instruction1b::reset() -&gt; void{
this-&gt;initialVariables-&gt;reset();
    
}


GD1GDObjectsFactory::Instruction1b::Instruction1b(int32_t width, int32_t height, std::string name) : GDObject(width, height, name, StringUtil::getInstance()-&gt;EMPTY_STRING), globals(GD1SpecialAnimationGlobals::getInstance()), stringUtil(StringUtil::getInstance()), tsUtil(TsUtil::getInstance()){

                        //super/this constructor call is in the constructor initializer list.
                        

                            //For kotlin this is before the body of the constructor.
                    
}


GD1GDObjectsFactory::Instruction1bGDObjectClassGDObjectFactory::Instruction1bGDObjectClassGDObjectFactory() {
        }
        
    auto GD1GDObjectsFactory::Instruction1bGDObjectClassGDObjectFactory::get(int32_t width, int32_t height, std::string name) -&gt; GDObject*{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return javaConstructInner([&amp;]() { return new Instruction1b(width, height, name); }, outer);
}


GD1GDObjectsFactory::GD1GDObjectsFactory() : logUtil(LogUtil::getInstance()), commonStrings(CommonStrings::getInstance()), stringUtil(StringUtil::getInstance()), pointFactory(PointFactory::getInstance()), basicColorUtil(BasicColorUtil::getInstance()), gdBehaviorUtil(GDBehaviorUtil::getInstance()), gdUtil(GDUtil::getInstance()), gameGlobals(GDGameGlobals::getInstance()), gdExtensionGDNodes(GDExtensionGDNodes::getInstance()), globals(GD1SpecialAnimationGlobals::getInstance()), BackgroundGDObjectFactory(javaConstructInner([&amp;]() { return new BackgroundGDObjectClassGDObjectFactory(); }, this)), TitleGDObjectFactory(javaConstructInner([&amp;]() { return new TitleGDObjectClassGDObjectFactory(); }, this)), Instruction1GDObjectFactory(javaConstructInner([&amp;]() { return new Instruction1GDObjectClassGDObjectFactory(); }, this)), Instruction2GDObjectFactory(javaConstructInner([&amp;]() { return new Instruction2GDObjectClassGDObjectFactory(); }, this)), Instruction1bGDObjectFactory(javaConstructInner([&amp;]() { return new Instruction1bGDObjectClassGDObjectFactory(); }, this)){
this-&gt;logUtil-&gt;putF(this-&gt;commonStrings-&gt;START, this, this-&gt;commonStrings-&gt;CONSTRUCTOR);
    
this-&gt;logUtil-&gt;putF(this-&gt;commonStrings-&gt;END, this, this-&gt;commonStrings-&gt;CONSTRUCTOR);
    
}




        #endif //ORG_ALLBINARY_GAME_CANVAS_GD1GDOBJECTSFACTORY_CPP</xsl:text>
</xsl:template>
</xsl:stylesheet>
