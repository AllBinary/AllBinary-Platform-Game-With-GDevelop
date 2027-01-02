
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
        



        #ifndef ORG_ALLBINARY_GAME_LAYER_GDGAMELAYER_H
        #define ORG_ALLBINARY_GAME_LAYER_GDGAMELAYER_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include <vector>
        
            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"
        
#include <java/lang/JavaInnerConstruction.h>

            #include "java/lang/Object.h"
        
            #include "java/lang/Exception.h"
        
            #include "java/lang/RuntimeException.h"
        
            #include "java/lang/System.h"
        
            #include "java/lang/Math.h"
        
            #include "java/lang/Integer.h"
        
            #include "java/lang/Long.h"
        
            #include "java/lang/Double.h"
        
class GL;
class Graphics;
class AndroidUtil;
class GDPathMotion;
class GDTitleMenu;
class GDUpgradePicker;
class GDGamepadTester;
class GDWeaponHud;
class GDCharacterSelector;
#include <org/allbinary/game/canvas/GDQuestUI.h>
class GDGameOverDialog;
class GDDialogueBox;
class GDFlashTransition;
class GDRecolorizer;
class GDSettingsDialog;
class GDShopDialog;
class NullGraphics;
class Animation;
class AnimationInterfaceFactoryInterface;
class BasicAnimationInterfaceFactoryInterface;
class IndexedAnimation;
class IndexedAnimationBehavior;
class NullIndexedAnimationFactory;
class NullRotationAnimationFactory;
class RotationAnimation;
class CustomTextBoxIndexedAnimationFactory;
#include <org/allbinary/animation/text/TextChangeListener.h>
#include <org/allbinary/canvas/Processor.h>
class CombatBaseBehavior;
class DamageableBaseBehavior;
class GDDestroyableSimpleBehavior;
class GDObject;
class GDVideoTimeline;
class Group;
#include <org/allbinary/game/multiplayer/layer/MultiPlayerGameLayer.h>
class RemoteInfo;
class VelocityProperties;
class DragVelocityBehavior;
class VelocityBehaviorBase;
class Rectangle;
class BasicColor;
class OpenGLSurfaceChangedInterface;
class StringMaker;
class ScaleFactorFactory;
class StringUtil;
class FrameUtil;
class ScaleProperties;
class BasicArrayList;
class BasicArrayListD;
class ViewPosition;
class ViewPositionBase;
class TextInterface;
class BasicColorFactory;
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if !__has_include("org/allbinary/game/layer/ResetAnimationBehavior.h") && __has_include("ResetAnimationBehavior.h")
#include "ResetAnimationBehavior.h"
#else
class ResetAnimationBehavior;
#endif
#if !__has_include("org/allbinary/game/layer/GDTwodBehavior.h") && __has_include("GDTwodBehavior.h")
#include "GDTwodBehavior.h"
#else
class GDTwodBehavior;
#endif
#if !__has_include("org/allbinary/game/layer/GDBitmapText.h") && __has_include("GDBitmapText.h")
#include "GDBitmapText.h"
#else
class GDBitmapText;
#endif
#if !__has_include("org/allbinary/game/layer/GDRectanglePath.h") && __has_include("GDRectanglePath.h")
#include "GDRectanglePath.h"
#else
class GDRectanglePath;
#endif
#if !__has_include("org/allbinary/game/layer/GDStrokeSurface.h") && __has_include("GDStrokeSurface.h")
#include "GDStrokeSurface.h"
#else
class GDStrokeSurface;
#endif
#if !__has_include("org/allbinary/game/layer/GDPrimitiveDrawing.h") && __has_include("GDPrimitiveDrawing.h")
#include "GDPrimitiveDrawing.h"
#else
class GDPrimitiveDrawing;
#endif
#if !__has_include("org/allbinary/game/layer/GDAbilityBar.h") && __has_include("GDAbilityBar.h")
#include "GDAbilityBar.h"
#else
class GDAbilityBar;
#endif
#if !__has_include("org/allbinary/game/layer/GDViewControl.h") && __has_include("GDViewControl.h")
#include "GDViewControl.h"
#else
class GDViewControl;
#endif
#if !__has_include("org/allbinary/game/layer/GDMarchingField.h") && __has_include("GDMarchingField.h")
#include "GDMarchingField.h"
#else
class GDMarchingField;
#endif
#if !__has_include("org/allbinary/game/layer/GDScrollView.h") && __has_include("GDScrollView.h")
#include "GDScrollView.h"
#else
class GDScrollView;
#endif
#if !__has_include("org/allbinary/game/layer/GDButtonEffect.h") && __has_include("GDButtonEffect.h")
#include "GDButtonEffect.h"
#else
class GDButtonEffect;
#endif
#if !__has_include("org/allbinary/game/layer/GDRichText.h") && __has_include("GDRichText.h")
#include "GDRichText.h"
#else
class GDRichText;
#endif
#if !__has_include("org/allbinary/game/layer/GDWorldImage.h") && __has_include("GDWorldImage.h")
#include "GDWorldImage.h"
#else
class GDWorldImage;
#endif
#if !__has_include("org/allbinary/game/layer/GDParticleEmitter.h") && __has_include("GDParticleEmitter.h")
#include "GDParticleEmitter.h"
#else
class GDParticleEmitter;
#endif
#if !__has_include("org/allbinary/game/layer/GDSkeletalSprite.h") && __has_include("GDSkeletalSprite.h")
#include "GDSkeletalSprite.h"
#else
class GDSkeletalSprite;
#endif
#if !__has_include("org/allbinary/game/layer/GDTiledScene.h") && __has_include("GDTiledScene.h")
#include "GDTiledScene.h"
#else
class GDTiledScene;
#endif
#if !__has_include("org/allbinary/game/layer/GDMutableGrid.h") && __has_include("GDMutableGrid.h")
#include "GDMutableGrid.h"
#else
class GDMutableGrid;
#endif
#if !__has_include("org/allbinary/game/layer/GDCameraProjection.h") && __has_include("GDCameraProjection.h")
#include "GDCameraProjection.h"
#else
class GDCameraProjection;
#endif
#if !__has_include("org/allbinary/game/layer/GDRenderView.h") && __has_include("GDRenderView.h")
#include "GDRenderView.h"
#else
class GDRenderView;
#endif
#if !__has_include("org/allbinary/game/layer/GDLightMap.h") && __has_include("GDLightMap.h")
#include "GDLightMap.h"
#else
class GDLightMap;
#endif
#if !__has_include("org/allbinary/game/layer/GDLevelSelector.h") && __has_include("GDLevelSelector.h")
#include "GDLevelSelector.h"
#else
class GDLevelSelector;
#endif
#if !__has_include("org/allbinary/game/layer/GDMinimap.h") && __has_include("GDMinimap.h")
#include "GDMinimap.h"
#else
class GDMinimap;
#endif
#if !__has_include("org/allbinary/game/layer/GDChatBubble.h") && __has_include("GDChatBubble.h")
#include "GDChatBubble.h"
#else
class GDChatBubble;
#endif
#if !__has_include("org/allbinary/game/layer/ScalableBaseProcessor.h") && __has_include("ScalableBaseProcessor.h")
#include "ScalableBaseProcessor.h"
#else
class ScalableBaseProcessor;
#endif
#if !__has_include("org/allbinary/game/layer/ResetRotationAnimationBehavior.h") && __has_include("ResetRotationAnimationBehavior.h")
#include "ResetRotationAnimationBehavior.h"
#else
class ResetRotationAnimationBehavior;
#endif
#if !__has_include("org/allbinary/game/layer/GDThreedBehavior.h") && __has_include("GDThreedBehavior.h")
#include "GDThreedBehavior.h"
#else
class GDThreedBehavior;
#endif
#if !__has_include("org/allbinary/game/layer/GDAnimationBehaviorBase.h") && __has_include("GDAnimationBehaviorBase.h")
#include "GDAnimationBehaviorBase.h"
#else
class GDAnimationBehaviorBase;
#endif
//class MoveAndUpdateProcessor;
#if !__has_include("org/allbinary/game/layer/GDIndividualAnimationBehavior.h") && __has_include("GDIndividualAnimationBehavior.h")
#include "GDIndividualAnimationBehavior.h"
#else
class GDIndividualAnimationBehavior;
#endif
#if !__has_include("org/allbinary/game/layer/ScalableProcessor.h") && __has_include("ScalableProcessor.h")
#include "ScalableProcessor.h"
#else
class ScalableProcessor;
#endif
//class MoveProcessor;
//class GDTextChangeListener;
#if !__has_include("org/allbinary/game/layer/Object.h") && __has_include("Object.h")
#include "Object.h"
#else
class Object;
#endif

                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        
class GDGameLayer: public MultiPlayerGameLayer {
public: class MoveProcessor;
public: class MoveAndUpdateProcessor;
public: class GDTextChangeListener;

    private: static inline const /*final*/std::string HACK_ANIMATION_NAME = "ttack";

    public: static /*final*/JavaFin<JavaArray<int32_t>> NO_TILE_SURFACES;

                //@Throws(Exception.constructor)
            
    public: static int32_t rectangleCoordinate(BasicArrayList* owners, std::string property);

    private: static /*final*/JavaFin<JavaArray<GDWorldImage*>> NO_WORLD_IMAGE;

    private: static /*final*/JavaFin<JavaArray<AnimationInterfaceFactoryInterface*>> SHARED_FRAME_FACTORY;

    private: static /*final*/JavaFin<JavaArray<GDParticleEmitter*>> NO_EMITTERS;

    private: static inline const /*final*/int32_t MAX_ANDROID_SPRITE_EDGE = 2048;

    public: using JavaTwoStep = void;
    public: explicit GDGameLayer(JavaBlank javaBlank);
        
    /*protected*/ public: /*final*/JavaFin<StringUtil*> stringUtil = {};

    /*protected*/ public: /*final*/JavaFin<FrameUtil*> frameUtil = {};

    private: /*final*/JavaFin<ScaleFactorFactory*> scaleFactorFactory = {};

    /*protected*/ public: /*final*/int32_t SCALE_FACTOR = {};

    /*protected*/ public: /*final*/int32_t SCALE_FACTOR2 = {};

    /*protected*/ public: /*final*/int32_t quarterWidth = {};

    /*protected*/ public: /*final*/int32_t quarterHeight = {};

    /*protected*/ public: /*final*/JavaFin<CombatBaseBehavior*> combatBaseBehaviorP = {};

    /*protected*/ public: /*final*/JavaFin<JavaArray<IndexedAnimation*>> initIndexedAnimationInterfaceArrayP = {};

    /*protected*/ public: JavaArray<IndexedAnimation*> indexedAnimationInterfaceArrayP = {};

    private: /*final*/JavaFin<ResetAnimationBehavior*> resetAnimationBehavior = {};

    /*protected*/ public: /*final*/JavaFin<VelocityProperties*> velocityInterface = {};

    /*protected*/ public: int64_t realX = {};

    /*protected*/ public: int64_t realY = {};

    private: /*final*/JavaFin<GDTwodBehavior*> dimensionalBehavior = {};

    /*protected*/ public: /*final*/JavaFin<BasicArrayList*> gameLayerList = {};

    /*protected*/ public: /*final*/JavaFin<BasicArrayList*> gameLayerDestroyedList = {};

    /*protected*/ public: /*final*/JavaFin<BasicArrayList*> behaviorList = {};

    public: /*final*/JavaFin<JavaArray<JavaArray<Rectangle*>>> rectangleArrayOfArrays = {};

    public: /*final*/JavaFin<BasicArrayList*> linkedGDGameLayerList = {};

    public: JavaArray<int32_t> tileSurfaces = {};

    private: JavaVar<GDGameLayer*> spriteMask = {};

    private: bool maskSource = {};

    private: int32_t assignment = {};

    private: int32_t maskAssignment = {};

    public: virtual void clipToSprite(GDGameLayer* source, double anchorX, double anchorY);

    public: JavaVar<GDBitmapText*> bitmapText = {};

    public: JavaVar<GDRectanglePath*> rectanglePath = {};

    public: JavaVar<GDStrokeSurface*> strokeSurface = {};

    public: virtual void initPathDrawing(bool absolute, int32_t fill, int32_t outline, int32_t thickness);

    public: virtual void initPathDrawing(bool absolute, int32_t fill, int32_t outline, int32_t thickness, bool clearBetweenFrames);

    public: virtual void initRectanglePath(double width, double height, double horizontal, double vertical, bool clockwise, std::string corner, std::string easing);

    public: JavaVar<GDAbilityBar*> abilities = {};

                //@Throws(Exception.constructor)
            
    public: virtual void initAbilityBar(std::string atlas, std::string names, int32_t width, int32_t height, int32_t x, int32_t y, int32_t size, int32_t spacing, bool vertical, bool keys);

    private: double score_ = {};

    public: JavaVar<GDViewControl*> viewControl = {};

    public: virtual GDViewControl* control();

    public: JavaVar<GDMarchingField*> field = {};

    public: JavaVar<GDMarchingField*> fieldMask = {};

    public: virtual void initField(int32_t width, int32_t height, int32_t cellWidth, int32_t cellHeight);

    private: int32_t barMaximum = {};

    private: double barValue_ = {};

                //@Throws(Exception.constructor)
            
    public: virtual void initResourceBar(int32_t maximum, double value);

    public: virtual double barValue();

                //@Throws(Exception.constructor)
            
    public: virtual void setBarValue(double value);

    public: virtual double score();

    public: virtual void setScore(double value);

                //@Throws(Exception.constructor)
            
    public: virtual void initScore(std::string asset, std::string metrics, int32_t width, int32_t height, int32_t rgb, double value);

    public: JavaVar<GDScrollView*> scrollView = {};

    public: JavaVar<GDButtonEffect*> buttonEffect = {};

                //@Throws(Exception.constructor)
            
    public: virtual void initScrollView(std::string asset, int32_t width, int32_t height, int32_t track, int32_t thumb);

    private: JavaVar<GDRichText*> styledText = {};

    public: virtual GDRichText* textStyle();

    public: virtual void setTextGeometry(int32_t width, int32_t height);

                //@Throws(Exception.constructor)
            
    public: virtual void initBitmapText(std::string image, std::string metrics, double scale, int32_t wrap, int32_t tint, std::string initial);

    public: JavaVar<GDPathMotion*> pathOverlay = {};

    public: JavaArray<GDParticleEmitter*> emitters = {};

    public: bool tiledImage = {};

    private: bool mirrored = {};

                //@Throws(Exception.constructor)
            
    public: virtual void reflect(GDGameLayer* source, int32_t x, int32_t y, int32_t opacity);

    private: int32_t unitWidth = {};

    private: int32_t fullWidth = {};

    public: virtual void configureUnits(int32_t unitWidth, int32_t width, int32_t height);

    public: virtual void setUnits(double value);

    private: JavaArray<int32_t> panelMargins = {};

    private: bool panelTiled = {};

    public: virtual void configurePanel(int32_t left, int32_t top, int32_t right, int32_t bottom, bool tiled);

    public: double textureOffsetX = {};

    public: double textureOffsetY = {};

    public: JavaArray<GDWorldImage*> worldImage = {};

    public: JavaVar<GDRecolorizer*> recolorizer = {};

    public: JavaVar<GDSkeletalSprite*> skeleton = {};

    public: JavaVar<GDTiledScene*> tiledScene = {};

    public: JavaVar<GDMutableGrid*> grid = {};

                //@Throws(Exception.constructor)
            
    public: virtual void initGrid(std::string image, std::string atlas, int32_t columns, int32_t rows, int32_t size, std::string cells, std::string solid);

                //@Throws(Exception.constructor)
            
    public: virtual void initTiledScene(std::string image, std::string map, std::string mode, int32_t index, double fps, double speed);

    private: bool pathFrame_ = {};

    private: double pathOriginX = {};

    private: double pathOriginY = {};

    private: bool hasPathBox_ = {};

    private: double pathLeft = {};

    private: double pathTop = {};

    private: double pathRight = {};

    private: double pathBottom = {};

    public: virtual void pathBox(int32_t x1, int32_t y1, int32_t x2, int32_t y2);

    public: virtual bool hasPathBox();

    public: virtual bool pathContact(GDGameLayer* other);

    public: virtual bool hasPathOrigin();

    public: virtual int32_t spriteOriginX();

    public: virtual int32_t spriteOriginY();

    public: virtual bool pathContains(int32_t x, int32_t y);

    public: virtual void pathFrame(JavaArray<GDWorldImage*> frame, double originX, double originY);
    public: //array parameters by reference: temporaries

    private: int32_t sliderAngle = {};

    public: virtual void setSliderAngle(int32_t angle);

    public: virtual int32_t sliderCoordinate(int32_t x, int32_t y, bool horizontal);

    public: int32_t viewOriginX = {};

    public: JavaVar<GDRenderView*> renderView = {};

    public: JavaVar<GDLightMap*> lightMap = {};

    public: JavaVar<GDLevelSelector*> selector = {};

                //@Throws(Exception.constructor)
            
    public: virtual void initSelector(std::string resource, int32_t total, int32_t unlocked, bool showStars, JavaArray<int32_t> positions);
    public: //array parameters by reference: temporaries

    public: JavaVar<GDMinimap*> minimap = {};

    public: JavaVar<GDChatBubble*> chatBubble = {};

    public: virtual void beginMap(bool follow, bool round, bool rotate, double padding, double range, double speed, double left, double top, double areaWidth, double areaHeight, int32_t shiftX, int32_t shiftY, int64_t elapsed);

    public: int32_t viewOriginY = {};

    public: double viewZoom = {};

    private: /*final*/int32_t spriteRasterWidth = {};

    private: /*final*/int32_t spriteRasterHeight = {};

    private: bool projectWidth = {};

    public: JavaVar<GDTitleMenu*> titleMenu = {};

    public: JavaVar<GDUpgradePicker*> upgradePicker = {};

    public: JavaArray<GDGamepadTester*> gamepadTester = {};

    public: JavaVar<GDWeaponHud*> weaponHud = {};

    public: JavaVar<GDCharacterSelector*> characterSelector = {};

    public: JavaVar<GDQuestUI::Panel*> questPanel = {};

    public: virtual void configureCharacterSelector(JavaArray<std::string> labels, JavaArray<int32_t> bounds, JavaArray<JavaArray<std::string>> animations);
    public: //array parameters by reference: temporaries

    public: virtual void configureWeaponHud(int32_t width, int32_t height, bool hotkeys);

    public: JavaVar<GDGameOverDialog*> gameOverDialog = {};

    public: JavaVar<GDDialogueBox*> dialogueBox = {};

    public: JavaArray<GDFlashTransition*> transition = {};

    public: virtual void configureUpgradePicker(std::string title, std::string subtitle, std::string rerollText, int32_t rerolls, int32_t spacing, bool pause, bool darken, bool escape);

    public: JavaVar<GDSettingsDialog*> dialog = {};

    public: JavaVar<GDShopDialog*> shop = {};

    public: std::string floatingLabel = {};

    public: bool sceneLayerVisible = {};

    public: JavaVar<GDObject*> gdObject = {};

    public: JavaVar<Animation*> primitiveDrawing = {};

    /*protected*/ public: JavaVar<ScalableBaseProcessor*> scalableProcessor = {};

//inner= member=true isStatic=
public: class MoveProcessor: public Processor {

    public: JavaFin<GDGameLayer*> outer = javaConstructingOuter<decltype(javaRaw(outer))>;
/*Static stuff is not allowed for CPP inner classes*//**/


    public: using JavaTwoStep = void;
    public: explicit MoveProcessor(JavaBlank javaBlank);
        
    public: /*final*/JavaFin<GDGameLayer*> gameLayer = {};

public: MoveProcessor(GDGameLayer* gameLayer);
public: void javaConstruct(GDGameLayer* gameLayer);

                //@Throws(Exception.constructor)
            
    public: virtual void processt(int64_t timeDelta);


};

            
//inner= member=true isStatic=
public: class MoveAndUpdateProcessor: public Processor {

    public: JavaFin<GDGameLayer*> outer = javaConstructingOuter<decltype(javaRaw(outer))>;
/*Static stuff is not allowed for CPP inner classes*//**/


    public: using JavaTwoStep = void;
    public: explicit MoveAndUpdateProcessor(JavaBlank javaBlank);
        
    public: /*final*/JavaFin<GDGameLayer*> gameLayer = {};

public: MoveAndUpdateProcessor(GDGameLayer* gameLayer);
public: void javaConstruct(GDGameLayer* gameLayer);

                //@Throws(Exception.constructor)
            
    public: virtual void processt(int64_t timeDelta);


};

            
    /*protected*/ public: JavaVar<Processor*> moveProcessor = {};

    /*protected*/ public: JavaVar<Processor*> processor = {};

    public: JavaVar<VelocityBehaviorBase*> velocityBehavior = {};

    private: bool centeredTextBox = {};

    public: virtual void configureCenteredText(int32_t width, int32_t height);

    public: virtual int32_t hitTop();

    public: virtual int32_t hitBottom();

                //@Throws(Exception.constructor)
            
    public: virtual void configureTextBackdrop(std::string resource);

//inner= member=true isStatic=
public: class GDTextChangeListener: public TextChangeListener {

    public: JavaFin<GDGameLayer*> outer = javaConstructingOuter<decltype(javaRaw(outer))>;
/*Static stuff is not allowed for CPP inner classes*//**/


    public: using JavaTwoStep = void;
    public: explicit GDTextChangeListener(JavaBlank javaBlank);
        
    public: /*final*/JavaFin<GDGameLayer*> gameLayer = {};

public: GDTextChangeListener(GDGameLayer* gameLayer);
public: void javaConstruct(GDGameLayer* gameLayer);

    public: virtual void onMeasure();


};

            
    private: JavaVar<TextChangeListener*> textChangeListener = {};

public: GDGameLayer(Animation* primitiveDrawing, BasicArrayList* gameLayerList, BasicArrayList* gameLayerDestroyedList, BasicArrayList* behaviorList, VelocityProperties* velocityInterface, RemoteInfo* remoteInfo, JavaArray<Group*> groupInterface, std::string gdName, JavaArray<AnimationInterfaceFactoryInterface*> animationInterfaceFactoryInterfaceArray, JavaArray<BasicAnimationInterfaceFactoryInterface*> proceduralAnimationInterfaceFactoryInterfaceArray, Rectangle* layerInfo, JavaArray<JavaArray<Rectangle*>> rectangleArrayOfArrays, ViewPosition* viewPosition, GDObject* gdObject, GDAnimationBehaviorBase* animationBehavior, bool rotationAdjustment);
public: void javaConstruct(Animation* primitiveDrawing, BasicArrayList* gameLayerList, BasicArrayList* gameLayerDestroyedList, BasicArrayList* behaviorList, VelocityProperties* velocityInterface, RemoteInfo* remoteInfo, JavaArray<Group*> groupInterface, std::string gdName, JavaArray<AnimationInterfaceFactoryInterface*> animationInterfaceFactoryInterfaceArray, JavaArray<BasicAnimationInterfaceFactoryInterface*> proceduralAnimationInterfaceFactoryInterfaceArray, Rectangle* layerInfo, JavaArray<JavaArray<Rectangle*>> rectangleArrayOfArrays, ViewPosition* viewPosition, GDObject* gdObject, GDAnimationBehaviorBase* animationBehavior, bool rotationAdjustment);
    public: //array parameters by reference: temporaries

    public: virtual bool hasCollisionMask();

                //@Throws(Exception.constructor)
            
    public: virtual void setGDObject(GDObject* gdObject);

                //@Throws(Exception.constructor)
            
    public: virtual void set(GL* gl);

    public: virtual VelocityProperties* getVelocityProperties();

    public: virtual void setRotation(int16_t angleAdjustment);

    /*protected*/ public: virtual JavaArray<IndexedAnimation*> getInitIndexedAnimationInterfaceArray();

    /*protected*/ public: virtual void setIndexedAnimationInterfaceArray(JavaArray<IndexedAnimation*> animationInterface);
    /*protected*/ public: //array parameters by reference: temporaries

    public: virtual JavaArray<IndexedAnimation*> getIndexedAnimationInterfaceArray();

    public: virtual IndexedAnimation* getIndexedAnimationInterface();

    public: virtual CombatBaseBehavior* getCombatBaseBehavior();

                //@Throws(Exception.constructor)
            
    public: virtual void damage(int32_t damage, int32_t damageType);

                //@Throws(Exception.constructor)
            
    public: virtual int32_t getDamage(int32_t damageType);

                //@Throws(Exception.constructor)
            
    public: virtual bool isDestroyed();

                //@Throws(Exception.constructor)
            
    public: virtual void setDestroyed(bool destroyed);

    public: virtual void move();

    public: virtual int32_t isMovingX();

    public: virtual int32_t isMovingY();

    public: virtual void setPosition(int32_t x, int32_t y, int32_t z);

    public: virtual void AddForceUsingPolarCoordinates(double angle, double length, double clearing);

    public: virtual void AddForceUsingPolarCoordinates(float angle, float length, float clearing);

    public: virtual int32_t linearVelocityAngle();

    public: virtual void StopForce();

    public: virtual void AddForce(double x, double y);

    public: virtual void AddForce(int32_t x, int32_t y);

    private: int32_t placementX = {};

    private: int32_t placementY = {};

    private: bool hasPlacement = {};

    public: virtual void rememberPlacement();

    public: virtual void restorePlacement();

    public: virtual void updatePosition();

    public: virtual void updateSize();

                //@Throws(Exception.constructor)
            
    public: virtual void process(int64_t timeDelta);

    public: virtual void updateGDObject(int64_t timeDelta);

                //@Throws(Exception.constructor)
            
    public: virtual bool hasAnimationEnded();

    private: void resetFrameTime(IndexedAnimation* animation);

    private: int32_t timedAnimation = {};

    public: bool animationPaused = {};

    private: int32_t pausedFrame = {};

    public: virtual void pauseAnimation();

    public: virtual void changeFrame(int32_t frame);

    private: int64_t singleFrameElapsed = {};

    private: int32_t singleFrameDuration = {};

    public: virtual void advanceSingleFrame(int64_t delta, int32_t duration);

                //@Throws(Exception.constructor)
            
    public: virtual bool singleFrameEnded();

    public: virtual void resetAnimation();

                //@Throws(Exception.constructor)
            
    public: virtual void animate(int64_t timeDelta);

    public: virtual void updateRotation(int64_t timeDelta);

    public: virtual void setScaleWidth(float value);

    public: virtual void setScalable();

                //@Throws(Exception.constructor)
            
    public: virtual bool isDestination(GDGameLayer* gdGameLayer);

                //@Throws(Exception.constructor)
            
    public: virtual int32_t AnimationFrameCount();

    public: virtual void paint(Graphics* graphics);

    public: virtual void paintView(Graphics* graphics, int32_t originX, int32_t originY, bool captured);

    private: void paintContents(Graphics* graphics, int32_t originX, int32_t originY, bool captured);

    public: virtual void paintThreed(Graphics* graphics);

    public: virtual void paintPoints(Graphics* graphics);

    public: virtual void paintAngle(int16_t angle, Graphics* graphics);

    public: virtual void paintDebug(Graphics* graphics);

    public: virtual void setBasicColor(BasicColor* basicColor);

    public: virtual void setBackgroundBasicColor(BasicColor* basicColor);

    public: virtual void setText(int32_t value);

    public: virtual void setText(std::string text);

    public: virtual void onMeasure();

    public: bool textEntryActive = {};

    public: std::string textEntryValue = {};

    public: virtual std::string Text();

    public: virtual GDTwodBehavior* getDimensionalBehavior();

    public: virtual void setValue(int32_t value);

    public: virtual int32_t Value();

    public: virtual void toStringAppend(StringMaker* stringBuffer);

    public: virtual std::string toString();

    private: void javaFields();


};

            


        #endif //ORG_ALLBINARY_GAME_LAYER_GDGAMELAYER_H

        
        #if defined(JAVA_COMPLETE_TYPES) && !defined(ORG_ALLBINARY_GAME_LAYER_GDGAMELAYER_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_LAYER_GDGAMELAYER_H_COMPLETE
        #if __has_include(<javax/microedition/khronos/opengles/GL.h>)
#include <javax/microedition/khronos/opengles/GL.h>
#endif
#if __has_include(<javax/microedition/lcdui/Graphics.h>)
#include <javax/microedition/lcdui/Graphics.h>
#endif
#if __has_include(<org/allbinary/AndroidUtil.h>)
#include <org/allbinary/AndroidUtil.h>
#endif
#if __has_include(<org/allbinary/game/canvas/GDPathMotion.h>)
#include <org/allbinary/game/canvas/GDPathMotion.h>
#endif
#if __has_include(<org/allbinary/game/canvas/GDTitleMenu.h>)
#include <org/allbinary/game/canvas/GDTitleMenu.h>
#endif
#if __has_include(<org/allbinary/game/canvas/GDUpgradePicker.h>)
#include <org/allbinary/game/canvas/GDUpgradePicker.h>
#endif
#if __has_include(<org/allbinary/game/canvas/GDGamepadTester.h>)
#include <org/allbinary/game/canvas/GDGamepadTester.h>
#endif
#if __has_include(<org/allbinary/game/canvas/GDWeaponHud.h>)
#include <org/allbinary/game/canvas/GDWeaponHud.h>
#endif
#if __has_include(<org/allbinary/game/canvas/GDCharacterSelector.h>)
#include <org/allbinary/game/canvas/GDCharacterSelector.h>
#endif
#if __has_include(<org/allbinary/game/canvas/GDQuestUI.h>)
#include <org/allbinary/game/canvas/GDQuestUI.h>
#endif
#if __has_include(<org/allbinary/game/canvas/GDGameOverDialog.h>)
#include <org/allbinary/game/canvas/GDGameOverDialog.h>
#endif
#if __has_include(<org/allbinary/game/canvas/GDDialogueBox.h>)
#include <org/allbinary/game/canvas/GDDialogueBox.h>
#endif
#if __has_include(<org/allbinary/game/canvas/GDFlashTransition.h>)
#include <org/allbinary/game/canvas/GDFlashTransition.h>
#endif
#if __has_include(<org/allbinary/game/canvas/GDRecolorizer.h>)
#include <org/allbinary/game/canvas/GDRecolorizer.h>
#endif
#if __has_include(<org/allbinary/game/canvas/GDSettingsDialog.h>)
#include <org/allbinary/game/canvas/GDSettingsDialog.h>
#endif
#if __has_include(<org/allbinary/game/canvas/GDShopDialog.h>)
#include <org/allbinary/game/canvas/GDShopDialog.h>
#endif
#if __has_include(<javax/microedition/lcdui/NullGraphics.h>)
#include <javax/microedition/lcdui/NullGraphics.h>
#endif
#if __has_include(<org/allbinary/animation/Animation.h>)
#include <org/allbinary/animation/Animation.h>
#endif
#if __has_include(<org/allbinary/animation/AnimationInterfaceFactoryInterface.h>)
#include <org/allbinary/animation/AnimationInterfaceFactoryInterface.h>
#endif
#if __has_include(<org/allbinary/animation/BasicAnimationInterfaceFactoryInterface.h>)
#include <org/allbinary/animation/BasicAnimationInterfaceFactoryInterface.h>
#endif
#if __has_include(<org/allbinary/animation/IndexedAnimation.h>)
#include <org/allbinary/animation/IndexedAnimation.h>
#endif
#if __has_include(<org/allbinary/animation/IndexedAnimationBehavior.h>)
#include <org/allbinary/animation/IndexedAnimationBehavior.h>
#endif
#if __has_include(<org/allbinary/animation/NullIndexedAnimationFactory.h>)
#include <org/allbinary/animation/NullIndexedAnimationFactory.h>
#endif
#if __has_include(<org/allbinary/animation/NullRotationAnimationFactory.h>)
#include <org/allbinary/animation/NullRotationAnimationFactory.h>
#endif
#if __has_include(<org/allbinary/animation/RotationAnimation.h>)
#include <org/allbinary/animation/RotationAnimation.h>
#endif
#if __has_include(<org/allbinary/animation/text/CustomTextBoxIndexedAnimationFactory.h>)
#include <org/allbinary/animation/text/CustomTextBoxIndexedAnimationFactory.h>
#endif
#if __has_include(<org/allbinary/animation/text/TextChangeListener.h>)
#include <org/allbinary/animation/text/TextChangeListener.h>
#endif
#if __has_include(<org/allbinary/canvas/Processor.h>)
#include <org/allbinary/canvas/Processor.h>
#endif
#if __has_include(<org/allbinary/game/combat/CombatBaseBehavior.h>)
#include <org/allbinary/game/combat/CombatBaseBehavior.h>
#endif
#if __has_include(<org/allbinary/game/combat/damage/DamageableBaseBehavior.h>)
#include <org/allbinary/game/combat/damage/DamageableBaseBehavior.h>
#endif
#if __has_include(<org/allbinary/game/combat/destroy/GDDestroyableSimpleBehavior.h>)
#include <org/allbinary/game/combat/destroy/GDDestroyableSimpleBehavior.h>
#endif
#if __has_include(<org/allbinary/game/layout/GDObject.h>)
#include <org/allbinary/game/layout/GDObject.h>
#endif
#if __has_include(<org/allbinary/game/layout/GDVideoTimeline.h>)
#include <org/allbinary/game/layout/GDVideoTimeline.h>
#endif
#if __has_include(<org/allbinary/game/identification/Group.h>)
#include <org/allbinary/game/identification/Group.h>
#endif
#if __has_include(<org/allbinary/game/multiplayer/layer/MultiPlayerGameLayer.h>)
#include <org/allbinary/game/multiplayer/layer/MultiPlayerGameLayer.h>
#endif
#if __has_include(<org/allbinary/game/multiplayer/layer/RemoteInfo.h>)
#include <org/allbinary/game/multiplayer/layer/RemoteInfo.h>
#endif
#if __has_include(<org/allbinary/game/physics/velocity/VelocityProperties.h>)
#include <org/allbinary/game/physics/velocity/VelocityProperties.h>
#endif
#if __has_include(<org/allbinary/game/physics/velocity/DragVelocityBehavior.h>)
#include <org/allbinary/game/physics/velocity/DragVelocityBehavior.h>
#endif
#if __has_include(<org/allbinary/game/physics/velocity/VelocityBehaviorBase.h>)
#include <org/allbinary/game/physics/velocity/VelocityBehaviorBase.h>
#endif
#if __has_include(<org/allbinary/graphics/Rectangle.h>)
#include <org/allbinary/graphics/Rectangle.h>
#endif
#if __has_include(<org/allbinary/graphics/color/BasicColor.h>)
#include <org/allbinary/graphics/color/BasicColor.h>
#endif
#if __has_include(<org/allbinary/image/opengles/OpenGLSurfaceChangedInterface.h>)
#include <org/allbinary/image/opengles/OpenGLSurfaceChangedInterface.h>
#endif
#if __has_include(<org/allbinary/logic/string/StringMaker.h>)
#include <org/allbinary/logic/string/StringMaker.h>
#endif
#if __has_include(<org/allbinary/logic/math/ScaleFactorFactory.h>)
#include <org/allbinary/logic/math/ScaleFactorFactory.h>
#endif
#if __has_include(<org/allbinary/logic/string/StringUtil.h>)
#include <org/allbinary/logic/string/StringUtil.h>
#endif
#if __has_include(<org/allbinary/math/FrameUtil.h>)
#include <org/allbinary/math/FrameUtil.h>
#endif
#if __has_include(<org/allbinary/media/ScaleProperties.h>)
#include <org/allbinary/media/ScaleProperties.h>
#endif
#if __has_include(<org/allbinary/util/BasicArrayList.h>)
#include <org/allbinary/util/BasicArrayList.h>
#endif
#if __has_include(<org/allbinary/util/BasicArrayListD.h>)
#include <org/allbinary/util/BasicArrayListD.h>
#endif
#if __has_include(<org/allbinary/view/ViewPosition.h>)
#include <org/allbinary/view/ViewPosition.h>
#endif
#if __has_include(<org/allbinary/view/ViewPositionBase.h>)
#include <org/allbinary/view/ViewPositionBase.h>
#endif
#if __has_include(<org/allbinary/animation/text/TextInterface.h>)
#include <org/allbinary/animation/text/TextInterface.h>
#endif
#if __has_include(<org/allbinary/graphics/color/BasicColorFactory.h>)
#include <org/allbinary/graphics/color/BasicColorFactory.h>
#endif
#if __has_include("org/allbinary/game/layer/ResetAnimationBehavior.h")
#include "org/allbinary/game/layer/ResetAnimationBehavior.h"
#endif
#if __has_include("org/allbinary/game/layer/GDTwodBehavior.h")
#include "org/allbinary/game/layer/GDTwodBehavior.h"
#endif
#if __has_include("org/allbinary/game/layer/GDBitmapText.h")
#include "org/allbinary/game/layer/GDBitmapText.h"
#endif
#if __has_include("org/allbinary/game/layer/GDRectanglePath.h")
#include "org/allbinary/game/layer/GDRectanglePath.h"
#endif
#if __has_include("org/allbinary/game/layer/GDStrokeSurface.h")
#include "org/allbinary/game/layer/GDStrokeSurface.h"
#endif
#if __has_include("org/allbinary/game/layer/GDPrimitiveDrawing.h")
#include "org/allbinary/game/layer/GDPrimitiveDrawing.h"
#endif
#if __has_include("org/allbinary/game/layer/GDAbilityBar.h")
#include "org/allbinary/game/layer/GDAbilityBar.h"
#endif
#if __has_include("org/allbinary/game/layer/GDViewControl.h")
#include "org/allbinary/game/layer/GDViewControl.h"
#endif
#if __has_include("org/allbinary/game/layer/GDMarchingField.h")
#include "org/allbinary/game/layer/GDMarchingField.h"
#endif
#if __has_include("org/allbinary/game/layer/GDScrollView.h")
#include "org/allbinary/game/layer/GDScrollView.h"
#endif
#if __has_include("org/allbinary/game/layer/GDButtonEffect.h")
#include "org/allbinary/game/layer/GDButtonEffect.h"
#endif
#if __has_include("org/allbinary/game/layer/GDRichText.h")
#include "org/allbinary/game/layer/GDRichText.h"
#endif
#if __has_include("org/allbinary/game/layer/GDWorldImage.h")
#include "org/allbinary/game/layer/GDWorldImage.h"
#endif
#if __has_include("org/allbinary/game/layer/GDParticleEmitter.h")
#include "org/allbinary/game/layer/GDParticleEmitter.h"
#endif
#if __has_include("org/allbinary/game/layer/GDSkeletalSprite.h")
#include "org/allbinary/game/layer/GDSkeletalSprite.h"
#endif
#if __has_include("org/allbinary/game/layer/GDTiledScene.h")
#include "org/allbinary/game/layer/GDTiledScene.h"
#endif
#if __has_include("org/allbinary/game/layer/GDMutableGrid.h")
#include "org/allbinary/game/layer/GDMutableGrid.h"
#endif
#if __has_include("org/allbinary/game/layer/GDCameraProjection.h")
#include "org/allbinary/game/layer/GDCameraProjection.h"
#endif
#if __has_include("org/allbinary/game/layer/GDRenderView.h")
#include "org/allbinary/game/layer/GDRenderView.h"
#endif
#if __has_include("org/allbinary/game/layer/GDLightMap.h")
#include "org/allbinary/game/layer/GDLightMap.h"
#endif
#if __has_include("org/allbinary/game/layer/GDLevelSelector.h")
#include "org/allbinary/game/layer/GDLevelSelector.h"
#endif
#if __has_include("org/allbinary/game/layer/GDMinimap.h")
#include "org/allbinary/game/layer/GDMinimap.h"
#endif
#if __has_include("org/allbinary/game/layer/GDChatBubble.h")
#include "org/allbinary/game/layer/GDChatBubble.h"
#endif
#if __has_include("org/allbinary/game/layer/ScalableBaseProcessor.h")
#include "org/allbinary/game/layer/ScalableBaseProcessor.h"
#endif
#if __has_include("org/allbinary/game/layer/ResetRotationAnimationBehavior.h")
#include "org/allbinary/game/layer/ResetRotationAnimationBehavior.h"
#endif
#if __has_include("org/allbinary/game/layer/GDThreedBehavior.h")
#include "org/allbinary/game/layer/GDThreedBehavior.h"
#endif
#if __has_include("org/allbinary/game/layer/GDAnimationBehaviorBase.h")
#include "org/allbinary/game/layer/GDAnimationBehaviorBase.h"
#endif
#if __has_include("org/allbinary/game/layer/GDIndividualAnimationBehavior.h")
#include "org/allbinary/game/layer/GDIndividualAnimationBehavior.h"
#endif
#if __has_include("org/allbinary/game/layer/ScalableProcessor.h")
#include "org/allbinary/game/layer/ScalableProcessor.h"
#endif
#if __has_include("org/allbinary/game/layer/Object.h")
#include "org/allbinary/game/layer/Object.h"
#endif

        #endif
    
