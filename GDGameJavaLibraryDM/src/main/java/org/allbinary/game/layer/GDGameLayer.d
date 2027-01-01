/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2011 AllBinary
 *
 * By agreeing to this license you and any business entity you represent are
 * legally bound to the AllBinary Open License Version 1 legal agreement.
 *
 * You may obtain the AllBinary Open License Version 1 legal agreement from
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository.
 *
 * Created By: Travis Berthelot
 *  
 */
// Generated Code Do Not Modify
module org_allbinary_game_layer_GDGameLayer;

import jall;
static import javax_microedition_khronos_opengles_GL;
static import javax_microedition_lcdui_Graphics;
static import org_allbinary_AndroidUtil;
static import org_allbinary_game_canvas_GDPathMotion;
static import org_allbinary_game_canvas_GDTitleMenu;
static import org_allbinary_game_canvas_GDUpgradePicker;
static import org_allbinary_game_canvas_GDGamepadTester;
static import org_allbinary_game_canvas_GDWeaponHud;
static import org_allbinary_game_canvas_GDCharacterSelector;
static import org_allbinary_game_canvas_GDQuestUI;
static import org_allbinary_game_canvas_GDGameOverDialog;
static import org_allbinary_game_canvas_GDDialogueBox;
static import org_allbinary_game_canvas_GDFlashTransition;
static import org_allbinary_game_canvas_GDRecolorizer;
static import org_allbinary_game_canvas_GDSettingsDialog;
static import org_allbinary_game_canvas_GDShopDialog;
static import javax_microedition_lcdui_NullGraphics;
static import org_allbinary_animation_Animation;
static import org_allbinary_animation_AnimationInterfaceFactoryInterface;
static import org_allbinary_animation_BasicAnimationInterfaceFactoryInterface;
static import org_allbinary_animation_IndexedAnimation;
static import org_allbinary_animation_IndexedAnimationBehavior;
static import org_allbinary_animation_NullIndexedAnimationFactory;
static import org_allbinary_animation_NullRotationAnimationFactory;
static import org_allbinary_animation_RotationAnimation;
static import org_allbinary_animation_text_CustomTextBoxIndexedAnimationFactory;
static import org_allbinary_animation_text_TextChangeListener;
static import org_allbinary_canvas_Processor;
static import org_allbinary_game_combat_CombatBaseBehavior;
static import org_allbinary_game_combat_damage_DamageableBaseBehavior;
static import org_allbinary_game_combat_destroy_GDDestroyableSimpleBehavior;
static import org_allbinary_game_layout_GDObject;
static import org_allbinary_game_layout_GDVideoTimeline;
static import org_allbinary_game_identification_Group;
static import org_allbinary_game_multiplayer_layer_MultiPlayerGameLayer;
static import org_allbinary_game_multiplayer_layer_RemoteInfo;
static import org_allbinary_game_physics_velocity_VelocityProperties;
static import org_allbinary_game_physics_velocity_DragVelocityBehavior;
static import org_allbinary_game_physics_velocity_VelocityBehaviorBase;
static import org_allbinary_graphics_Rectangle;
static import org_allbinary_graphics_color_BasicColor;
static import org_allbinary_image_opengles_OpenGLSurfaceChangedInterface;
static import org_allbinary_logic_string_StringMaker;
static import org_allbinary_logic_math_ScaleFactorFactory;
static import org_allbinary_logic_string_StringUtil;
static import org_allbinary_math_FrameUtil;
static import org_allbinary_media_ScaleProperties;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_util_BasicArrayListD;
static import org_allbinary_view_ViewPosition;
static import org_allbinary_view_ViewPositionBase;
static import org_allbinary_animation_text_TextInterface;
static import org_allbinary_graphics_color_BasicColorFactory;
static import org_allbinary_game_layer_ResetAnimationBehavior;
static import org_allbinary_game_layer_GDTwodBehavior;
static import org_allbinary_game_layer_GDBitmapText;
static import org_allbinary_game_layer_GDRectanglePath;
static import org_allbinary_game_layer_GDStrokeSurface;
static import org_allbinary_game_layer_GDPrimitiveDrawing;
static import org_allbinary_game_layer_GDAbilityBar;
static import org_allbinary_game_layer_GDViewControl;
static import org_allbinary_game_layer_GDMarchingField;
static import org_allbinary_game_layer_GDScrollView;
static import org_allbinary_game_layer_GDButtonEffect;
static import org_allbinary_game_layer_GDRichText;
static import org_allbinary_game_layer_GDWorldImage;
static import org_allbinary_game_layer_GDParticleEmitter;
static import org_allbinary_game_layer_GDSkeletalSprite;
static import org_allbinary_game_layer_GDTiledScene;
static import org_allbinary_game_layer_GDMutableGrid;
static import org_allbinary_game_layer_GDCameraProjection;
static import org_allbinary_game_layer_GDRenderView;
static import org_allbinary_game_layer_GDLightMap;
static import org_allbinary_game_layer_GDLevelSelector;
static import org_allbinary_game_layer_GDMinimap;
static import org_allbinary_game_layer_GDChatBubble;
static import org_allbinary_game_layer_ScalableBaseProcessor;
static import org_allbinary_game_layer_ResetRotationAnimationBehavior;
static import org_allbinary_game_layer_GDThreedBehavior;
static import org_allbinary_game_layer_GDAnimationBehaviorBase;
static import org_allbinary_game_layer_GDIndividualAnimationBehavior;
static import org_allbinary_game_layer_ScalableProcessor;

class GDGameLayer : org_allbinary_game_multiplayer_layer_MultiPlayerGameLayer.MultiPlayerGameLayer
{
    alias GL = javax_microedition_khronos_opengles_GL.GL;
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    alias AndroidUtil = org_allbinary_AndroidUtil.AndroidUtil;
    alias GDPathMotion = org_allbinary_game_canvas_GDPathMotion.GDPathMotion;
    alias GDTitleMenu = org_allbinary_game_canvas_GDTitleMenu.GDTitleMenu;
    alias GDUpgradePicker = org_allbinary_game_canvas_GDUpgradePicker.GDUpgradePicker;
    alias GDGamepadTester = org_allbinary_game_canvas_GDGamepadTester.GDGamepadTester;
    alias GDWeaponHud = org_allbinary_game_canvas_GDWeaponHud.GDWeaponHud;
    alias GDCharacterSelector = org_allbinary_game_canvas_GDCharacterSelector.GDCharacterSelector;
    alias GDQuestUI = org_allbinary_game_canvas_GDQuestUI.GDQuestUI;
    alias GDGameOverDialog = org_allbinary_game_canvas_GDGameOverDialog.GDGameOverDialog;
    alias GDDialogueBox = org_allbinary_game_canvas_GDDialogueBox.GDDialogueBox;
    alias GDFlashTransition = org_allbinary_game_canvas_GDFlashTransition.GDFlashTransition;
    alias GDRecolorizer = org_allbinary_game_canvas_GDRecolorizer.GDRecolorizer;
    alias GDSettingsDialog = org_allbinary_game_canvas_GDSettingsDialog.GDSettingsDialog;
    alias GDShopDialog = org_allbinary_game_canvas_GDShopDialog.GDShopDialog;
    alias NullGraphics = javax_microedition_lcdui_NullGraphics.NullGraphics;
    alias Animation = org_allbinary_animation_Animation.Animation;
    alias AnimationInterfaceFactoryInterface = org_allbinary_animation_AnimationInterfaceFactoryInterface.AnimationInterfaceFactoryInterface;
    alias BasicAnimationInterfaceFactoryInterface = org_allbinary_animation_BasicAnimationInterfaceFactoryInterface.BasicAnimationInterfaceFactoryInterface;
    alias IndexedAnimation = org_allbinary_animation_IndexedAnimation.IndexedAnimation;
    alias IndexedAnimationBehavior = org_allbinary_animation_IndexedAnimationBehavior.IndexedAnimationBehavior;
    alias NullIndexedAnimationFactory = org_allbinary_animation_NullIndexedAnimationFactory.NullIndexedAnimationFactory;
    alias NullRotationAnimationFactory = org_allbinary_animation_NullRotationAnimationFactory.NullRotationAnimationFactory;
    alias RotationAnimation = org_allbinary_animation_RotationAnimation.RotationAnimation;
    alias CustomTextBoxIndexedAnimationFactory = org_allbinary_animation_text_CustomTextBoxIndexedAnimationFactory.CustomTextBoxIndexedAnimationFactory;
    alias TextChangeListener = org_allbinary_animation_text_TextChangeListener.TextChangeListener;
    alias Processor = org_allbinary_canvas_Processor.Processor;
    alias CombatBaseBehavior = org_allbinary_game_combat_CombatBaseBehavior.CombatBaseBehavior;
    alias DamageableBaseBehavior = org_allbinary_game_combat_damage_DamageableBaseBehavior.DamageableBaseBehavior;
    alias GDDestroyableSimpleBehavior = org_allbinary_game_combat_destroy_GDDestroyableSimpleBehavior.GDDestroyableSimpleBehavior;
    alias GDObject = org_allbinary_game_layout_GDObject.GDObject;
    alias GDVideoTimeline = org_allbinary_game_layout_GDVideoTimeline.GDVideoTimeline;
    alias Group = org_allbinary_game_identification_Group.Group;
    alias MultiPlayerGameLayer = org_allbinary_game_multiplayer_layer_MultiPlayerGameLayer.MultiPlayerGameLayer;
    alias RemoteInfo = org_allbinary_game_multiplayer_layer_RemoteInfo.RemoteInfo;
    alias VelocityProperties = org_allbinary_game_physics_velocity_VelocityProperties.VelocityProperties;
    alias DragVelocityBehavior = org_allbinary_game_physics_velocity_DragVelocityBehavior.DragVelocityBehavior;
    alias VelocityBehaviorBase = org_allbinary_game_physics_velocity_VelocityBehaviorBase.VelocityBehaviorBase;
    alias Rectangle = org_allbinary_graphics_Rectangle.Rectangle;
    alias BasicColor = org_allbinary_graphics_color_BasicColor.BasicColor;
    alias OpenGLSurfaceChangedInterface = org_allbinary_image_opengles_OpenGLSurfaceChangedInterface.OpenGLSurfaceChangedInterface;
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    alias ScaleFactorFactory = org_allbinary_logic_math_ScaleFactorFactory.ScaleFactorFactory;
    alias StringUtil = org_allbinary_logic_string_StringUtil.StringUtil;
    alias FrameUtil = org_allbinary_math_FrameUtil.FrameUtil;
    alias ScaleProperties = org_allbinary_media_ScaleProperties.ScaleProperties;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias BasicArrayListD = org_allbinary_util_BasicArrayListD.BasicArrayListD;
    alias ViewPosition = org_allbinary_view_ViewPosition.ViewPosition;
    alias ViewPositionBase = org_allbinary_view_ViewPositionBase.ViewPositionBase;
    alias TextInterface = org_allbinary_animation_text_TextInterface.TextInterface;
    alias BasicColorFactory = org_allbinary_graphics_color_BasicColorFactory.BasicColorFactory;
    alias ResetAnimationBehavior = org_allbinary_game_layer_ResetAnimationBehavior.ResetAnimationBehavior;
    alias GDTwodBehavior = org_allbinary_game_layer_GDTwodBehavior.GDTwodBehavior;
    alias GDBitmapText = org_allbinary_game_layer_GDBitmapText.GDBitmapText;
    alias GDRectanglePath = org_allbinary_game_layer_GDRectanglePath.GDRectanglePath;
    alias GDStrokeSurface = org_allbinary_game_layer_GDStrokeSurface.GDStrokeSurface;
    alias GDPrimitiveDrawing = org_allbinary_game_layer_GDPrimitiveDrawing.GDPrimitiveDrawing;
    alias GDAbilityBar = org_allbinary_game_layer_GDAbilityBar.GDAbilityBar;
    alias GDViewControl = org_allbinary_game_layer_GDViewControl.GDViewControl;
    alias GDMarchingField = org_allbinary_game_layer_GDMarchingField.GDMarchingField;
    alias GDScrollView = org_allbinary_game_layer_GDScrollView.GDScrollView;
    alias GDButtonEffect = org_allbinary_game_layer_GDButtonEffect.GDButtonEffect;
    alias GDRichText = org_allbinary_game_layer_GDRichText.GDRichText;
    alias GDWorldImage = org_allbinary_game_layer_GDWorldImage.GDWorldImage;
    alias GDParticleEmitter = org_allbinary_game_layer_GDParticleEmitter.GDParticleEmitter;
    alias GDSkeletalSprite = org_allbinary_game_layer_GDSkeletalSprite.GDSkeletalSprite;
    alias GDTiledScene = org_allbinary_game_layer_GDTiledScene.GDTiledScene;
    alias GDMutableGrid = org_allbinary_game_layer_GDMutableGrid.GDMutableGrid;
    alias GDCameraProjection = org_allbinary_game_layer_GDCameraProjection.GDCameraProjection;
    alias GDRenderView = org_allbinary_game_layer_GDRenderView.GDRenderView;
    alias GDLightMap = org_allbinary_game_layer_GDLightMap.GDLightMap;
    alias GDLevelSelector = org_allbinary_game_layer_GDLevelSelector.GDLevelSelector;
    alias GDMinimap = org_allbinary_game_layer_GDMinimap.GDMinimap;
    alias GDChatBubble = org_allbinary_game_layer_GDChatBubble.GDChatBubble;
    alias ScalableBaseProcessor = org_allbinary_game_layer_ScalableBaseProcessor.ScalableBaseProcessor;
    alias ResetRotationAnimationBehavior = org_allbinary_game_layer_ResetRotationAnimationBehavior.ResetRotationAnimationBehavior;
    alias GDThreedBehavior = org_allbinary_game_layer_GDThreedBehavior.GDThreedBehavior;
    alias GDAnimationBehaviorBase = org_allbinary_game_layer_GDAnimationBehaviorBase.GDAnimationBehaviorBase;
    alias GDIndividualAnimationBehavior = org_allbinary_game_layer_GDIndividualAnimationBehavior.GDIndividualAnimationBehavior;
    alias ScalableProcessor = org_allbinary_game_layer_ScalableProcessor.ScalableProcessor;
    StringUtil stringUtil; alias stringUtil_jfield = stringUtil;
    FrameUtil frameUtil; alias frameUtil_jfield = frameUtil;
    private ScaleFactorFactory scaleFactorFactory; alias scaleFactorFactory_jfield = scaleFactorFactory;
    int SCALE_FACTOR; alias SCALE_FACTOR_jfield = SCALE_FACTOR;
    int SCALE_FACTOR2; alias SCALE_FACTOR2_jfield = SCALE_FACTOR2;
    int quarterWidth; alias quarterWidth_jfield = quarterWidth;
    int quarterHeight; alias quarterHeight_jfield = quarterHeight;
    CombatBaseBehavior combatBaseBehaviorP; alias combatBaseBehaviorP_jfield = combatBaseBehaviorP;
    IndexedAnimation[] initIndexedAnimationInterfaceArrayP; alias initIndexedAnimationInterfaceArrayP_jfield = initIndexedAnimationInterfaceArrayP;
    IndexedAnimation[] indexedAnimationInterfaceArrayP; alias indexedAnimationInterfaceArrayP_jfield = indexedAnimationInterfaceArrayP;
    private ResetAnimationBehavior resetAnimationBehavior; alias resetAnimationBehavior_jfield = resetAnimationBehavior;
    VelocityProperties velocityInterface; alias velocityInterface_jfield = velocityInterface;
    long realX; alias realX_jfield = realX;
    long realY; alias realY_jfield = realY;
    private GDTwodBehavior dimensionalBehavior; alias dimensionalBehavior_jfield = dimensionalBehavior;
    BasicArrayList gameLayerList; alias gameLayerList_jfield = gameLayerList;
    BasicArrayList gameLayerDestroyedList; alias gameLayerDestroyedList_jfield = gameLayerDestroyedList;
    BasicArrayList behaviorList; alias behaviorList_jfield = behaviorList;
    Rectangle[][] rectangleArrayOfArrays; alias rectangleArrayOfArrays_jfield = rectangleArrayOfArrays;
    BasicArrayList linkedGDGameLayerList; alias linkedGDGameLayerList_jfield = linkedGDGameLayerList;
    int[] tileSurfaces; alias tileSurfaces_jfield = tileSurfaces;
    private GDGameLayer spriteMask; alias spriteMask_jfield = spriteMask;
    private bool maskSource; alias maskSource_jfield = maskSource;
    private int assignment; alias assignment_jfield = assignment;
    private int maskAssignment; alias maskAssignment_jfield = maskAssignment;
    GDBitmapText bitmapText; alias bitmapText_jfield = bitmapText;
    GDRectanglePath rectanglePath; alias rectanglePath_jfield = rectanglePath;
    GDStrokeSurface strokeSurface; alias strokeSurface_jfield = strokeSurface;
    GDAbilityBar abilities; alias abilities_jfield = abilities;
    private double score_jfield = 0;
    GDViewControl viewControl; alias viewControl_jfield = viewControl;
    GDMarchingField field; alias field_jfield = field;
    GDMarchingField fieldMask; alias fieldMask_jfield = fieldMask;
    private int barMaximum; alias barMaximum_jfield = barMaximum;
    private double barValue_jfield = 0;
    GDScrollView scrollView; alias scrollView_jfield = scrollView;
    GDButtonEffect buttonEffect; alias buttonEffect_jfield = buttonEffect;
    private GDRichText styledText; alias styledText_jfield = styledText;
    GDPathMotion pathOverlay; alias pathOverlay_jfield = pathOverlay;
    GDParticleEmitter[] emitters; alias emitters_jfield = emitters;
    bool tiledImage; alias tiledImage_jfield = tiledImage;
    private bool mirrored; alias mirrored_jfield = mirrored;
    private int unitWidth; alias unitWidth_jfield = unitWidth;
    private int fullWidth; alias fullWidth_jfield = fullWidth;
    private int[] panelMargins; alias panelMargins_jfield = panelMargins;
    private bool panelTiled; alias panelTiled_jfield = panelTiled;
    double textureOffsetX = 0; alias textureOffsetX_jfield = textureOffsetX;
    double textureOffsetY = 0; alias textureOffsetY_jfield = textureOffsetY;
    GDWorldImage[] worldImage; alias worldImage_jfield = worldImage;
    GDRecolorizer recolorizer; alias recolorizer_jfield = recolorizer;
    GDSkeletalSprite skeleton; alias skeleton_jfield = skeleton;
    GDTiledScene tiledScene; alias tiledScene_jfield = tiledScene;
    GDMutableGrid grid; alias grid_jfield = grid;
    private bool pathFrame_jfield;
    private double pathOriginX = 0; alias pathOriginX_jfield = pathOriginX;
    private double pathOriginY = 0; alias pathOriginY_jfield = pathOriginY;
    private bool hasPathBox_jfield;
    private double pathLeft = 0; alias pathLeft_jfield = pathLeft;
    private double pathTop = 0; alias pathTop_jfield = pathTop;
    private double pathRight = 0; alias pathRight_jfield = pathRight;
    private double pathBottom = 0; alias pathBottom_jfield = pathBottom;
    private int sliderAngle; alias sliderAngle_jfield = sliderAngle;
    int viewOriginX; alias viewOriginX_jfield = viewOriginX;
    GDRenderView renderView; alias renderView_jfield = renderView;
    GDLightMap lightMap; alias lightMap_jfield = lightMap;
    GDLevelSelector selector; alias selector_jfield = selector;
    GDMinimap minimap; alias minimap_jfield = minimap;
    GDChatBubble chatBubble; alias chatBubble_jfield = chatBubble;
    int viewOriginY; alias viewOriginY_jfield = viewOriginY;
    double viewZoom = 1.0; alias viewZoom_jfield = viewZoom;
    private int spriteRasterWidth; alias spriteRasterWidth_jfield = spriteRasterWidth;
    private int spriteRasterHeight; alias spriteRasterHeight_jfield = spriteRasterHeight;
    private bool projectWidth; alias projectWidth_jfield = projectWidth;
    GDTitleMenu titleMenu; alias titleMenu_jfield = titleMenu;
    GDUpgradePicker upgradePicker; alias upgradePicker_jfield = upgradePicker;
    GDGamepadTester[] gamepadTester; alias gamepadTester_jfield = gamepadTester;
    GDWeaponHud weaponHud; alias weaponHud_jfield = weaponHud;
    GDCharacterSelector characterSelector; alias characterSelector_jfield = characterSelector;
    GDQuestUI.Panel questPanel; alias questPanel_jfield = questPanel;
    GDGameOverDialog gameOverDialog; alias gameOverDialog_jfield = gameOverDialog;
    GDDialogueBox dialogueBox; alias dialogueBox_jfield = dialogueBox;
    GDFlashTransition[] transition; alias transition_jfield = transition;
    GDSettingsDialog dialog; alias dialog_jfield = dialog;
    GDShopDialog shop; alias shop_jfield = shop;
    string floatingLabel = ""; alias floatingLabel_jfield = floatingLabel;
    bool sceneLayerVisible = true; alias sceneLayerVisible_jfield = sceneLayerVisible;
    GDObject gdObject; alias gdObject_jfield = gdObject;
    Animation primitiveDrawing; alias primitiveDrawing_jfield = primitiveDrawing;
    ScalableBaseProcessor scalableProcessor; alias scalableProcessor_jfield = scalableProcessor;
    Processor moveProcessor; alias moveProcessor_jfield = moveProcessor;
    Processor processor; alias processor_jfield = processor;
    VelocityBehaviorBase velocityBehavior; alias velocityBehavior_jfield = velocityBehavior;
    private bool centeredTextBox; alias centeredTextBox_jfield = centeredTextBox;
    private TextChangeListener textChangeListener; alias textChangeListener_jfield = textChangeListener;
    private int placementX; alias placementX_jfield = placementX;
    private int placementY; alias placementY_jfield = placementY;
    private bool hasPlacement; alias hasPlacement_jfield = hasPlacement;
    private int timedAnimation = -1; alias timedAnimation_jfield = timedAnimation;
    bool animationPaused; alias animationPaused_jfield = animationPaused;
    private int pausedFrame; alias pausedFrame_jfield = pausedFrame;
    private long singleFrameElapsed; alias singleFrameElapsed_jfield = singleFrameElapsed;
    private int singleFrameDuration; alias singleFrameDuration_jfield = singleFrameDuration;
    bool textEntryActive; alias textEntryActive_jfield = textEntryActive;
    string textEntryValue = ""; alias textEntryValue_jfield = textEntryValue;
    enum string HACK_ANIMATION_NAME = "ttack";
    private static __gshared int[] jcell_NO_TILE_SURFACES;
    static ref int[] NO_TILE_SURFACES() { jclinit(); return jcell_NO_TILE_SURFACES; }
    private static __gshared GDWorldImage[] jcell_NO_WORLD_IMAGE;
    private static ref GDWorldImage[] NO_WORLD_IMAGE() { jclinit(); return jcell_NO_WORLD_IMAGE; }
    private static __gshared AnimationInterfaceFactoryInterface[] jcell_SHARED_FRAME_FACTORY;
    private static ref AnimationInterfaceFactoryInterface[] SHARED_FRAME_FACTORY() { jclinit(); return jcell_SHARED_FRAME_FACTORY; }
    private static __gshared GDParticleEmitter[] jcell_NO_EMITTERS;
    private static ref GDParticleEmitter[] NO_EMITTERS() { jclinit(); return jcell_NO_EMITTERS; }
    enum int MAX_ANDROID_SPRITE_EDGE = 2048;
private static __gshared bool jclinitDone;
static synchronized void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_NO_TILE_SURFACES = jnewArray!(int[])(0);
    jcell_NO_WORLD_IMAGE = jnewArray!(GDWorldImage[])(0);
    jcell_SHARED_FRAME_FACTORY = jtyped(cast(AnimationInterfaceFactoryInterface[])[NullRotationAnimationFactory.getFactoryInstance()]);
    jcell_NO_EMITTERS = jnewArray!(GDParticleEmitter[])(0);
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_GDGameLayer()
{
    this.stringUtil = StringUtil.getInstance();
    this.frameUtil = FrameUtil.getInstance();
    this.scaleFactorFactory = ScaleFactorFactory.getInstance();
    this.SCALE_FACTOR = this.scaleFactorFactory.DEFAULT_SCALE_FACTOR;
    this.SCALE_FACTOR2 = this.SCALE_FACTOR * 2;
    this.quarterWidth = (this.getHalfWidth() >> 1) - 1;
    this.quarterHeight = (this.getHalfHeight() >> 1) - 1;
    this.indexedAnimationInterfaceArrayP = NullIndexedAnimationFactory.NULL_INDEXED_ANIMATION_ARRAY;
    this.linkedGDGameLayerList = new BasicArrayListD();
    this.tileSurfaces = GDGameLayer.NO_TILE_SURFACES;
    this.spriteMask = this;
    this.bitmapText = GDBitmapText.EMPTY;
    this.rectanglePath = GDRectanglePath.EMPTY;
    this.strokeSurface = GDStrokeSurface.EMPTY;
    this.abilities = GDAbilityBar.EMPTY;
    this.viewControl = GDViewControl.EMPTY;
    this.field = GDMarchingField.EMPTY;
    this.fieldMask = GDMarchingField.EMPTY;
    this.scrollView = GDScrollView.EMPTY;
    this.buttonEffect = GDButtonEffect.EMPTY;
    this.styledText = GDRichText.NONE;
    this.pathOverlay = GDPathMotion.EMPTY;
    this.emitters = GDGameLayer.NO_EMITTERS;
    this.panelMargins = jnewArray!(int[])(0);
    this.worldImage = GDGameLayer.NO_WORLD_IMAGE;
    this.recolorizer = GDRecolorizer.EMPTY;
    this.skeleton = GDSkeletalSprite.EMPTY;
    this.tiledScene = GDTiledScene.EMPTY;
    this.grid = GDMutableGrid.EMPTY;
    this.renderView = GDRenderView.EMPTY;
    this.lightMap = GDLightMap.NONE;
    this.selector = GDLevelSelector.NONE;
    this.minimap = GDMinimap.NONE;
    this.chatBubble = GDChatBubble.NONE;
    this.titleMenu = GDTitleMenu.EMPTY;
    this.upgradePicker = GDUpgradePicker.EMPTY;
    this.gamepadTester = GDGamepadTester.NONE;
    this.weaponHud = GDWeaponHud.EMPTY;
    this.characterSelector = GDCharacterSelector.EMPTY;
    this.questPanel = GDQuestUI.Panel.EMPTY;
    this.gameOverDialog = GDGameOverDialog.EMPTY;
    this.dialogueBox = GDDialogueBox.EMPTY;
    this.transition = GDFlashTransition.NONE;
    this.dialog = GDSettingsDialog.EMPTY;
    this.shop = GDShopDialog.EMPTY;
    this.scalableProcessor = ScalableBaseProcessor.getInstance();
    this.moveProcessor = new GDGameLayer.MoveProcessor(this);
    this.processor = this.moveProcessor;
    this.velocityBehavior = DragVelocityBehavior.instance;
    this.textChangeListener = new GDGameLayer.GDTextChangeListener(this);
}
    static if (__traits(hasMember, org_allbinary_game_multiplayer_layer_MultiPlayerGameLayer.MultiPlayerGameLayer, "set") && __traits(getOverloads, org_allbinary_game_multiplayer_layer_MultiPlayerGameLayer.MultiPlayerGameLayer, "set").length > 0) alias set = org_allbinary_game_multiplayer_layer_MultiPlayerGameLayer.MultiPlayerGameLayer.set;
    static if (__traits(hasMember, org_allbinary_game_multiplayer_layer_MultiPlayerGameLayer.MultiPlayerGameLayer, "damage") && __traits(getOverloads, org_allbinary_game_multiplayer_layer_MultiPlayerGameLayer.MultiPlayerGameLayer, "damage").length > 0) alias damage = org_allbinary_game_multiplayer_layer_MultiPlayerGameLayer.MultiPlayerGameLayer.damage;
    static if (__traits(hasMember, org_allbinary_game_multiplayer_layer_MultiPlayerGameLayer.MultiPlayerGameLayer, "getDamage") && __traits(getOverloads, org_allbinary_game_multiplayer_layer_MultiPlayerGameLayer.MultiPlayerGameLayer, "getDamage").length > 0) alias getDamage = org_allbinary_game_multiplayer_layer_MultiPlayerGameLayer.MultiPlayerGameLayer.getDamage;
    static if (__traits(hasMember, org_allbinary_game_multiplayer_layer_MultiPlayerGameLayer.MultiPlayerGameLayer, "isDestroyed") && __traits(getOverloads, org_allbinary_game_multiplayer_layer_MultiPlayerGameLayer.MultiPlayerGameLayer, "isDestroyed").length > 0) alias isDestroyed = org_allbinary_game_multiplayer_layer_MultiPlayerGameLayer.MultiPlayerGameLayer.isDestroyed;
    static if (__traits(hasMember, org_allbinary_game_multiplayer_layer_MultiPlayerGameLayer.MultiPlayerGameLayer, "move") && __traits(getOverloads, org_allbinary_game_multiplayer_layer_MultiPlayerGameLayer.MultiPlayerGameLayer, "move").length > 0) alias move = org_allbinary_game_multiplayer_layer_MultiPlayerGameLayer.MultiPlayerGameLayer.move;
    static if (__traits(hasMember, org_allbinary_game_multiplayer_layer_MultiPlayerGameLayer.MultiPlayerGameLayer, "setPosition") && __traits(getOverloads, org_allbinary_game_multiplayer_layer_MultiPlayerGameLayer.MultiPlayerGameLayer, "setPosition").length > 0) alias setPosition = org_allbinary_game_multiplayer_layer_MultiPlayerGameLayer.MultiPlayerGameLayer.setPosition;
    static if (__traits(hasMember, org_allbinary_game_multiplayer_layer_MultiPlayerGameLayer.MultiPlayerGameLayer, "paint") && __traits(getOverloads, org_allbinary_game_multiplayer_layer_MultiPlayerGameLayer.MultiPlayerGameLayer, "paint").length > 0) alias paint = org_allbinary_game_multiplayer_layer_MultiPlayerGameLayer.MultiPlayerGameLayer.paint;
    static if (__traits(hasMember, org_allbinary_game_multiplayer_layer_MultiPlayerGameLayer.MultiPlayerGameLayer, "paintThreed") && __traits(getOverloads, org_allbinary_game_multiplayer_layer_MultiPlayerGameLayer.MultiPlayerGameLayer, "paintThreed").length > 0) alias paintThreed = org_allbinary_game_multiplayer_layer_MultiPlayerGameLayer.MultiPlayerGameLayer.paintThreed;
    static if (__traits(hasMember, org_allbinary_game_multiplayer_layer_MultiPlayerGameLayer.MultiPlayerGameLayer, "paintDebug") && __traits(getOverloads, org_allbinary_game_multiplayer_layer_MultiPlayerGameLayer.MultiPlayerGameLayer, "paintDebug").length > 0) alias paintDebug = org_allbinary_game_multiplayer_layer_MultiPlayerGameLayer.MultiPlayerGameLayer.paintDebug;
    static if (__traits(hasMember, org_allbinary_game_multiplayer_layer_MultiPlayerGameLayer.MultiPlayerGameLayer, "toStringAppend") && __traits(getOverloads, org_allbinary_game_multiplayer_layer_MultiPlayerGameLayer.MultiPlayerGameLayer, "toStringAppend").length > 0) alias toStringAppend = org_allbinary_game_multiplayer_layer_MultiPlayerGameLayer.MultiPlayerGameLayer.toStringAppend;
    static if (__traits(hasMember, org_allbinary_game_multiplayer_layer_MultiPlayerGameLayer.MultiPlayerGameLayer, "toString") && __traits(getOverloads, org_allbinary_game_multiplayer_layer_MultiPlayerGameLayer.MultiPlayerGameLayer, "toString").length > 0) alias toString = org_allbinary_game_multiplayer_layer_MultiPlayerGameLayer.MultiPlayerGameLayer.toString;
    

    void clipToSprite(GDGameLayer source, double anchorX, double anchorY)
    {
        if (source is this) {
            return;
        }
        this.spriteMask = source;
        this.maskAssignment = source.assignment;
        source.maskSource = true;
        source.gdObject.maskAnchorX = anchorX;
        source.gdObject.maskAnchorY = anchorY;
    }
    

    void initPathDrawing(bool absolute, int fill, int outline, int thickness)
    {
        this.initPathDrawing(absolute, fill, outline, thickness, true);
    }
    

    void initPathDrawing(bool absolute, int fill, int outline, int thickness, bool clearBetweenFrames)
    {
        GDPrimitiveDrawing drawing = new GDPrimitiveDrawing();
        drawing.clearBetweenFrames = clearBetweenFrames;
        drawing.absolute = absolute;
        drawing.color(true, fill);
        drawing.color(false, outline);
        drawing.outlineSize = thickness;
        this.primitiveDrawing = drawing;
    }
    

    void initRectanglePath(double width, double height, double horizontal, double vertical, bool clockwise, string corner, string easing)
    {
        this.rectanglePath = new GDRectanglePath(this, width, height, horizontal, vertical, clockwise, corner, easing);
    }
    

    static int rectangleCoordinate(BasicArrayList owners, string property)
    {
        if (owners.size() == 0) {
            return 0;
        }
        GDGameLayer owner = jcast!(GDGameLayer)(owners.get(0));
        return jprim!(int)(Math.round(owner.rectanglePath.value(property)));
    }
    

    void initAbilityBar(string atlas, string names, int width, int height, int x, int y, int size, int spacing, bool vertical, bool keys)
    {
        this.abilities = new GDAbilityBar(atlas, names, width, height, x, y, size, spacing, vertical, keys);
        this.gdObject.updateSize(width, height);
        this.setWidth(width);
        this.setHeight(height);
    }
    

    GDViewControl control()
    {
        if (this.viewControl is GDViewControl.EMPTY) {
            this.viewControl = new GDViewControl();
        }
        return this.viewControl;
    }
    

    void initField(int width, int height, int cellWidth, int cellHeight)
    {
        this.field = new GDMarchingField(width, height, cellWidth, cellHeight);
    }
    

    void initResourceBar(int maximum, double value)
    {
        this.barMaximum = maximum;
        this.setBarValue(value);
    }
    

    double barValue()
    {
        return this.barValue_jfield;
    }
    

    void setBarValue(double value)
    {
        this.barValue_jfield = Math.max(0, Math.min(value, this.barMaximum));
        int frame = jprim!(int)(Math.round(this.barValue_jfield));
        if (this.gdObject.setAnimationByIndex(frame)) {
            this.resetAnimation();
        }
    }
    

    double score()
    {
        return this.score_jfield;
    }
    

    void setScore(double value)
    {
        this.score_jfield = value;
        this.bitmapText.setText("@" ~ jstr(((value == cast(double) (jdoubleToLong(value)) ? Long.toString(jdoubleToLong(value)) : Double.toString(value)))));
    }
    

    void initScore(string asset, string metrics, int width, int height, int rgb, double value)
    {
        this.initBitmapText(asset, metrics, 1.0, 0, 0xffffff, "");
        this.bitmapText.colorGlyphs("0123456789-.", rgb);
        this.gdObject.updateSize(width, height);
        this.setWidth(width);
        this.setHeight(height);
        this.setScore(value);
    }
    

    void initScrollView(string asset, int width, int height, int track, int thumb)
    {
        this.scrollView = new GDScrollView(asset, width, height, track, thumb);
        this.gdObject.updateSize(width, height);
        this.setWidth(width);
        this.setHeight(height);
    }
    

    GDRichText textStyle()
    {
        if (this.styledText is GDRichText.NONE) {
            this.styledText = new GDRichText();
        }
        return this.styledText;
    }
    

    void setTextGeometry(int width, int height)
    {
        this.gdObject.updateSize(width, height);
        this.setWidth(width);
        this.setHeight(height);
    }
    

    void initBitmapText(string image, string metrics, double scale, int wrap, int tint, string initial)
    {
        if (this.bitmapText is GDBitmapText.EMPTY) {
            this.bitmapText = new GDBitmapText(image, metrics, scale, wrap, tint, initial);
        }
    }
    

    void reflect(GDGameLayer source, int x, int y, int opacity)
    {
        this.mirrored = true;
        GDObject original = source.gdObject;
        this.gdObject.zOrder = original.zOrder - 1;
        this.setPosition(x, y, this.gdObject.zOrder);
        this.gdObject.opacity = Math.max(0, Math.min(255, opacity));
        this.gdObject.scaleX = original.scaleX;
        if (original.animation < cast(int) this.initIndexedAnimationInterfaceArrayP.length) {
            this.gdObject.animation = original.animation;
            this.initIndexedAnimationInterfaceArrayP[original.animation].setFrame(source.initIndexedAnimationInterfaceArrayP[original.animation].getFrame());
        }
        this.gdObject.setAngle(cast(short) (-original.Angle()), this);
        this.updateGDObject(0);
    }
    

    void configureUnits(int unitWidth, int width, int height)
    {
        if (this.unitWidth == 0) {
            this.unitWidth = unitWidth;
            this.fullWidth = width;
            this.gdObject.updateSize(width, height);
        }
    }
    

    void setUnits(double value)
    {
        if (this.unitWidth > 0) {
            this.gdObject.updateSize(jprim!(int)(Math.max(0, Math.min(this.fullWidth, value * cast(double) (this.unitWidth)))), this.gdObject.height_jfield);
        }
    }
    

    void configurePanel(int left, int top, int right, int bottom, bool tiled)
    {
        if (cast(int) this.panelMargins.length == 0) {
            this.panelMargins = jtyped(cast(int[])[left, top, right, bottom]);
            this.panelTiled = tiled;
        }
    }
    

    void initGrid(string image, string atlas, int columns, int rows, int size, string cells, string solid)
    {
        this.worldImage = jtyped(cast(GDWorldImage[])[new GDWorldImage(image)]);
        this.grid = new GDMutableGrid(this, atlas, columns, rows, size, cells, solid);
    }
    

    void initTiledScene(string image, string map, string mode, int index, double fps, double speed)
    {
        this.worldImage = jtyped(cast(GDWorldImage[])[new GDWorldImage(image)]);
        this.tiledScene = new GDTiledScene(map, mode, index, fps, speed);
    }
    

    void pathBox(int x1, int y1, int x2, int y2)
    {
        double sx = Math.abs(this.gdObject.scaleX);
        double sy = Math.abs(this.gdObject.scaleY);
        this.pathLeft = (cast(double) (Math.min(x1, x2)) - this.pathOriginX) * sx;
        this.pathTop = (cast(double) (Math.min(y1, y2)) - this.pathOriginY) * sy;
        this.pathRight = (Math.max(x1, x2) - this.pathOriginX) * sx;
        this.pathBottom = (Math.max(y1, y2) - this.pathOriginY) * sy;
        this.hasPathBox_jfield = true;
    }
    

    bool hasPathBox()
    {
        return this.hasPathBox_jfield && cast(int) (this.gdObject.Angle()) == 0;
    }
    

    bool pathContact(GDGameLayer other)
    {
        return cast(double) (this.getXP()) + this.pathRight >= other.getXP() + other.pathLeft && other.getXP() + other.pathRight >= cast(double) (this.getXP()) + this.pathLeft && cast(double) (this.getYP()) + this.pathBottom >= other.getYP() + other.pathTop && other.getYP() + other.pathBottom >= cast(double) (this.getYP()) + this.pathTop;
    }
    

    bool hasPathOrigin()
    {
        return this.pathFrame_jfield && (this.pathOriginX != 0.0 || this.pathOriginY != 0.0);
    }
    

    int spriteOriginX()
    {
        return jprim!(int)(Math.round(this.pathOriginX * Math.abs(this.gdObject.scaleX)));
    }
    

    int spriteOriginY()
    {
        return jprim!(int)(Math.round(this.pathOriginY * Math.abs(this.gdObject.scaleY)));
    }
    

    bool pathContains(int x, int y)
    {
        double sx = Math.abs(this.gdObject.scaleX);
        double sy = Math.abs(this.gdObject.scaleY);
        double dx = cast(double) (x - this.getXP()) + this.pathOriginX * sx;
        double dy = cast(double) (y - this.getYP()) + this.pathOriginY * sy;
        return dx >= 0.0 && dx < this.gdObject.width_jfield * sx && dy >= 0.0 && dy < this.gdObject.height_jfield * sy;
    }
    

    void pathFrame(GDWorldImage[] frame, double originX, double originY)
    {
        this.hasPathBox_jfield = false;
        this.worldImage = frame;
        this.pathFrame_jfield = true;
        this.pathOriginX = originX;
        this.pathOriginY = originY;
    }
    

    void setSliderAngle(int angle)
    {
        this.sliderAngle = (GDCameraProjection.getInstance().supportsSliderRotation() ? angle : 0);
    }
    

    int sliderCoordinate(int x, int y, bool horizontal)
    {
        if (this.sliderAngle == 0) {
            return (horizontal ? x : y);
        }
        double centerX = cast(double) ((this.getXP() + this.getX2())) * 0.5;
        double centerY = cast(double) ((this.getYP() + this.getY2())) * 0.5;
        double angle = Math.toRadians(this.sliderAngle);
        double dx = cast(double) (x) - centerX;
        double dy = cast(double) (y) - centerY;
        return jprim!(int)(Math.round((horizontal ? centerX + dx * Math.cos(angle) + dy * Math.sin(angle) : centerY - dx * Math.sin(angle) + dy * Math.cos(angle))));
    }
    

    void initSelector(string resource, int total, int unlocked, bool showStars, int[] positions)
    {
        if (this.selector is GDLevelSelector.NONE) {
            this.selector = new GDLevelSelector(resource, total, unlocked, showStars, positions);
        }
    }
    

    void beginMap(bool follow, bool round, bool rotate, double padding, double range, double speed, double left, double top, double areaWidth, double areaHeight, int shiftX, int shiftY, long elapsed)
    {
        if (this.minimap is GDMinimap.NONE) {
            this.minimap = new GDMinimap();
        }
        this.minimap.begin(this, follow, round, rotate, padding, range, speed, left, top, areaWidth, areaHeight, shiftX, shiftY, elapsed);
    }
    

    void configureCharacterSelector(string[] labels, int[] bounds, string[][] animations)
    {
        this.gdObject.updateSize(bounds[0], bounds[1]);
        this.updateSize();
        this.characterSelector = new GDCharacterSelector(labels, bounds, animations);
    }
    

    void configureWeaponHud(int width, int height, bool hotkeys)
    {
        this.gdObject.width_jfield = width;
        this.gdObject.height_jfield = height;
        this.weaponHud = new GDWeaponHud(width, height, hotkeys);
    }
    

    void configureUpgradePicker(string title, string subtitle, string rerollText, int rerolls, int spacing, bool pause, bool darken, bool escape)
    {
        this.upgradePicker = new GDUpgradePicker(title, subtitle, rerollText, rerolls, spacing, pause, darken, escape);
    }
    

    void configureCenteredText(int width, int height)
    {
        this.centeredTextBox = true;
        this.gdObject.width_jfield = width;
        this.gdObject.height_jfield = height;
        this.updateSize();
    }
    

    int hitTop()
    {
        return this.getYP() - ((this.centeredTextBox ? this.gdObject.height_jfield / 2 : 0));
    }
    

    int hitBottom()
    {
        return this.getY2() - ((this.centeredTextBox ? this.gdObject.height_jfield / 2 : 0));
    }
    

    void configureTextBackdrop(string resource)
    {
        GDCameraProjection.getInstance().textBackdrop(this, resource);
    }
    

    this(Animation primitiveDrawing, BasicArrayList gameLayerList, BasicArrayList gameLayerDestroyedList, BasicArrayList behaviorList, VelocityProperties velocityInterface, RemoteInfo remoteInfo, Group[] groupInterface, string gdName, AnimationInterfaceFactoryInterface[] animationInterfaceFactoryInterfaceArray, BasicAnimationInterfaceFactoryInterface[] proceduralAnimationInterfaceFactoryInterfaceArray, Rectangle layerInfo, Rectangle[][] rectangleArrayOfArrays, ViewPosition viewPosition, GDObject gdObject, GDAnimationBehaviorBase animationBehavior, bool rotationAdjustment)
    {
        super(remoteInfo, groupInterface, gdName, layerInfo, viewPosition);
        this.jfields_GDGameLayer();
        this.primitiveDrawing = primitiveDrawing;
        this.gameLayerList = gameLayerList;
        this.gameLayerDestroyedList = gameLayerDestroyedList;
        this.behaviorList = behaviorList;
        this.gdObject = gdObject;
        this.animationPaused = false;
        this.projectWidth = false;
        this.velocityInterface = velocityInterface;
        this.initPositionXYZ(this.gdObject.xP, this.gdObject.yP, this.gdObject.zOrder);
        this.initPosition();
        this.worldImage = gdObject.sharedFrame;
        AnimationInterfaceFactoryInterface[] factories = (cast(int) this.worldImage.length == 0 ? animationInterfaceFactoryInterfaceArray : GDGameLayer.SHARED_FRAME_FACTORY);
        int size = cast(int) factories.length;
        GDCameraProjection spriteProjection = GDCameraProjection.getInstance();
        int rasterLimit = (AndroidUtil.isAndroid() ? GDGameLayer.MAX_ANDROID_SPRITE_EDGE : Integer.MAX_VALUE);
        int targetWidth = this.gdObject.Width(NullGraphics.NULL_GRAPHICS);
        int targetHeight = this.gdObject.Height(NullGraphics.NULL_GRAPHICS);
        int longestSide = Math.max(targetWidth, targetHeight);
        if (longestSide > rasterLimit && targetWidth > 0 && targetHeight > 0) {
            this.spriteRasterWidth = Math.max(1, cast(int) ((jdiv(cast(long) (targetWidth) * cast(long) (rasterLimit), cast(long) (longestSide)))));
            this.spriteRasterHeight = Math.max(1, cast(int) ((jdiv(cast(long) (targetHeight) * cast(long) (rasterLimit), cast(long) (longestSide)))));
        } else {
            this.spriteRasterWidth = 0;
            this.spriteRasterHeight = 0;
        }
        for (int index = 0; index < size; index++) {
            string animationName = this.gdObject.getAnimationFromIndex(index);
            ScaleProperties scaleProperties = new ScaleProperties();
            scaleProperties.scaleX = this.gdObject.initScaleX * this.gdObject.customScale;
            scaleProperties.scaleY = this.gdObject.initScaleY * this.gdObject.customScale;
            scaleProperties.scaleWidth = (this.spriteRasterWidth > 0 ? this.spriteRasterWidth : targetWidth);
            scaleProperties.scaleHeight = (this.spriteRasterHeight > 0 ? this.spriteRasterHeight : targetHeight);
            if (this.spriteRasterWidth == 0 && animationName != StringUtil.getInstance().EMPTY_STRING && jstring_indexOf(animationName, GDGameLayer.HACK_ANIMATION_NAME) >= 0) {
                scaleProperties.shouldScale = true;
            }
            if (!((jcast!(CustomTextBoxIndexedAnimationFactory)(factories[index]) !is null))) {
                factories[index].setInitialScale(scaleProperties);
            }
        }
        this.initIndexedAnimationInterfaceArrayP = animationBehavior.init_(this.gdObject, factories);
        foreach (IndexedAnimation animation; this.initIndexedAnimationInterfaceArrayP) {
            spriteProjection.prepareSprite(animation);
        }
        this.setIndexedAnimationInterfaceArray(this.initIndexedAnimationInterfaceArrayP);
        if (this.initIndexedAnimationInterfaceArrayP[0].getSize() >= 90 && rotationAdjustment) {
            this.resetAnimationBehavior = ResetRotationAnimationBehavior.getInstance();
        } else {
            this.resetAnimationBehavior = ResetAnimationBehavior.getInstance();
        }
        animationBehavior.add(this);
        GDTwodBehavior dimensionalBehavior;
        if (cast(int) this.initIndexedAnimationInterfaceArrayP.length > 0 && this.initIndexedAnimationInterfaceArrayP[0].isThreed()) {
            dimensionalBehavior = new GDThreedBehavior(animationBehavior, jarrayOf!(RotationAnimation[])(this.initIndexedAnimationInterfaceArrayP));
        } else {
            dimensionalBehavior = new GDTwodBehavior(animationBehavior);
        }
        this.dimensionalBehavior = dimensionalBehavior;
        this.combatBaseBehaviorP = new CombatBaseBehavior(DamageableBaseBehavior.getInstance(), new GDDestroyableSimpleBehavior(this));
        this.dimensionalBehavior.reset(this, gdObject);
        this.rectangleArrayOfArrays = rectangleArrayOfArrays;
    }
    

    bool hasCollisionMask()
    {
        if (this.rectangleArrayOfArrays !is null && cast(int) this.rectangleArrayOfArrays.length > 0 && cast(int) this.rectangleArrayOfArrays[0].length > 0) {
            return true;
        } else {
            return false;
        }
        return false;
    }
    

    void setGDObject(GDObject gdObject)
    {
        this.assignment++;
        this.gamepadTester = GDGamepadTester.NONE;
        this.strokeSurface = GDStrokeSurface.EMPTY;
        if (this.skeleton !is GDSkeletalSprite.EMPTY) {
            this.skeleton = GDSkeletalSprite.EMPTY;
            this.worldImage = GDGameLayer.NO_WORLD_IMAGE;
        }
        this.spriteMask = this;
        this.maskSource = false;
        int size = cast(int) this.initIndexedAnimationInterfaceArrayP.length;
        for (int index = 0; index < size; index++) {
            this.resetFrameTime(this.initIndexedAnimationInterfaceArrayP[index]);
            this.initIndexedAnimationInterfaceArrayP[index].setFrame(this.frameUtil.getFrameForAngle(cast(short) (0), 1));
        }
        gdObject.angleP = this.gdObject.angleP;
        this.dimensionalBehavior.getAnimationBehavior().setAnimationArray(this.initIndexedAnimationInterfaceArrayP);
        this.setIndexedAnimationInterfaceArray(this.initIndexedAnimationInterfaceArrayP);
        this.dimensionalBehavior.reset(this, gdObject);
        this.gdObject = gdObject;
        this.animationPaused = false;
        this.projectWidth = false;
        this.recolorizer = GDRecolorizer.EMPTY;
        this.mirrored = false;
        this.emitters = GDGameLayer.NO_EMITTERS;
        this.initPositionXYZ(this.gdObject.xP, this.gdObject.yP, this.gdObject.zOrder);
        this.initPosition();
        this.setDestroyed(false);
    }
    

    mixin(joverrideOf!(org_allbinary_game_multiplayer_layer_MultiPlayerGameLayer.MultiPlayerGameLayer, "set", GL) ~ q{void set(GL gl)
    {
        int size = cast(int) this.initIndexedAnimationInterfaceArrayP.length;
        OpenGLSurfaceChangedInterface openGLSurfaceChangedInterface;
        for (int index = 0; index < size; index++) {
            openGLSurfaceChangedInterface = jcast!(OpenGLSurfaceChangedInterface)(this.initIndexedAnimationInterfaceArrayP[index]);
            openGLSurfaceChangedInterface.set(gl);
        }
    }});
    

    VelocityProperties getVelocityProperties()
    {
        return this.velocityInterface;
    }
    

    void setRotation(short angleAdjustment)
    {
        this.dimensionalBehavior.getAnimationBehavior().setRotation(this, angleAdjustment);
    }
    

    IndexedAnimation[] getInitIndexedAnimationInterfaceArray()
    {
        return this.initIndexedAnimationInterfaceArrayP;
    }
    

    void setIndexedAnimationInterfaceArray(IndexedAnimation[] animationInterface)
    {
        this.indexedAnimationInterfaceArrayP = animationInterface;
    }
    

    IndexedAnimation[] getIndexedAnimationInterfaceArray()
    {
        return this.indexedAnimationInterfaceArrayP;
    }
    

    IndexedAnimation getIndexedAnimationInterface()
    {
        return this.indexedAnimationInterfaceArrayP[this.gdObject.animation];
    }
    

    CombatBaseBehavior getCombatBaseBehavior()
    {
        return this.combatBaseBehaviorP;
    }
    

    override void damage(int damage, int damageType)
    {
        this.combatBaseBehaviorP.getDamageableBaseBehavior().damage(damage, damageType);
    }
    

    override int getDamage(int damageType)
    {
        return this.combatBaseBehaviorP.getDamageableBaseBehavior().getDamage(damageType);
    }
    

    override bool isDestroyed()
    {
        return this.combatBaseBehaviorP.getDestroyableBaseBehavior().isDestroyed();
    }
    

    void setDestroyed(bool destroyed)
    {
        this.gameLayerList.remove(this);
        this.gameLayerDestroyedList.add(this);
        this.combatBaseBehaviorP.getDestroyableBaseBehavior().setDestroyed(destroyed);
    }
    

    override void move()
    {
        long velocityX = this.velocityInterface.getVelocityXBasicDecimalP().getUnscaled();
        long velocityY = this.velocityInterface.getVelocityYBasicDecimalP().getUnscaled();
        this.realX = this.realX + velocityX;
        this.realY = this.realY + velocityY;
        int scaleFactorValue = this.scaleFactorFactory.DEFAULT_SCALE_VALUE;
        int x = cast(int) ((jdiv(this.realX, cast(long) (scaleFactorValue))));
        int y = cast(int) ((jdiv(this.realY, cast(long) (scaleFactorValue))));
        super.setPosition(x, y, this.z);
    }
    

    int isMovingX()
    {
        return (jdiv(this.velocityInterface.getVelocityXBasicDecimalP().getScaled(), this.SCALE_FACTOR));
    }
    

    int isMovingY()
    {
        return (jdiv(this.velocityInterface.getVelocityYBasicDecimalP().getScaled(), this.SCALE_FACTOR));
    }
    

    override void setPosition(int x, int y, int z)
    {
        super.setPosition(x, y, z);
        int scaleFactorValue = ScaleFactorFactory.getInstance().DEFAULT_SCALE_VALUE;
        this.realX = cast(long) (x * scaleFactorValue);
        this.realY = cast(long) (y * scaleFactorValue);
    }
    

    void AddForceUsingPolarCoordinates(double angle, double length, double clearing)
    {
        this.AddForceUsingPolarCoordinates(cast(float) (angle), cast(float) (length), cast(float) (clearing));
    }
    

    void AddForceUsingPolarCoordinates(float angle, float length, float clearing)
    {
        short adjustedAngle = cast(short) jdoubleToInt(angle);
        while (cast(int) (adjustedAngle) > 359) {
            adjustedAngle -= 360;
        }
        while (cast(int) (adjustedAngle) < 0) {
            adjustedAngle += 360;
        }
        this.gdObject.forceAngle = cast(int) (adjustedAngle);
        this.velocityInterface.setVelocityi(jdoubleToLong(length) * cast(long) (this.SCALE_FACTOR2), cast(int) (adjustedAngle), 0);
        if (clearing == 1.0f) {
            if (this.processor is this.moveProcessor) {
                this.processor = new GDGameLayer.MoveAndUpdateProcessor(this);
            }
        }
    }
    

    int linearVelocityAngle()
    {
        long vx = this.getVelocityProperties().getVelocityXBasicDecimalP().getUnscaled();
        long vy = this.getVelocityProperties().getVelocityYBasicDecimalP().getUnscaled();
        return jprim!(int)(Math.round(Math.toDegrees(Math.atan2(vy, vx))));
    }
    

    void StopForce()
    {
        this.velocityInterface.setVelocityi(0, 0, 0);
    }
    

    void AddForce(double x, double y)
    {
        this.AddForce(jprim!(int)(Math.round(x)), jprim!(int)(Math.round(y)));
    }
    

    void AddForce(int x, int y)
    {
        this.velocityInterface.getVelocityXBasicDecimalP().setint(x * this.SCALE_FACTOR2);
        this.velocityInterface.getVelocityYBasicDecimalP().setint(y * this.SCALE_FACTOR2);
    }
    

    void rememberPlacement()
    {
        this.placementX = this.gdObject.xP;
        this.placementY = this.gdObject.yP;
        this.hasPlacement = true;
    }
    

    void restorePlacement()
    {
        if (this.titleMenu !is GDTitleMenu.EMPTY) {
            this.titleMenu.reset(this);
        }
        if (this.upgradePicker !is GDUpgradePicker.EMPTY) {
            this.upgradePicker.reset();
        }
        if (this.characterSelector !is GDCharacterSelector.EMPTY) {
            this.characterSelector.reset();
        }
        if (this.gameOverDialog !is GDGameOverDialog.EMPTY) {
            this.gameOverDialog.reset();
        }
        if (this.dialogueBox !is GDDialogueBox.EMPTY) {
            this.dialogueBox.reset();
        }
        this.transition = GDFlashTransition.NONE;
        this.textEntryActive = false;
        this.textEntryValue = "";
        if (this.dialog !is GDSettingsDialog.EMPTY) {
            this.dialog.reset(this);
        }
        if (this.shop !is GDShopDialog.EMPTY) {
            this.shop.reset(this);
        }
        this.floatingLabel = "";
        if (this.hasPlacement) {
            this.gdObject.setX(this.placementX);
            this.gdObject.setY(this.placementY);
            this.updatePosition();
        }
    }
    

    void updatePosition()
    {
        this.setPosition(this.gdObject.xP, this.gdObject.yP, this.gdObject.zOrder);
    }
    

    void updateSize()
    {
        this.setWidth(this.gdObject.width_jfield);
        this.setHeight(this.gdObject.height_jfield);
    }
    

    void process(long timeDelta)
    {
        this.processor.processt(timeDelta);
    }
    

    void updateGDObject(long timeDelta)
    {
        this.gdObject.setX(this.x);
        this.gdObject.setY(this.y);
        this.updateRotation(timeDelta);
        int opacity = jprim!(int)(this.gdObject.opacity);
        if (opacity < 0) {
            opacity = 0;
        }
        int size = cast(int) this.initIndexedAnimationInterfaceArrayP.length;
        for (int index = 0; index < size; index++) {
            this.initIndexedAnimationInterfaceArrayP[index].setAlpha(opacity);
            this.scalableProcessor.process(this, this.initIndexedAnimationInterfaceArrayP[index]);
            if (this.gdObject.basicColor !is BasicColorFactory.getInstance().NULL_COLOR) {
                this.initIndexedAnimationInterfaceArrayP[index].changeBasicColor(this.gdObject.basicColor);
            }
        }
    }
    

    bool hasAnimationEnded()
    {
        IndexedAnimation current = this.initIndexedAnimationInterfaceArrayP[this.gdObject.animation];
        return GDIndividualAnimationBehavior.hasAnimationEnded(current);
    }
    

    private void resetFrameTime(IndexedAnimation animation)
    {
        if ((jcast!(IndexedAnimationBehavior)(animation.getAnimationBehavior()) !is null)) {
            IndexedAnimationBehavior behavior = jcast!(IndexedAnimationBehavior)(animation.getAnimationBehavior());
            behavior.elapsedTime = 0L;
        }
    }
    

    void pauseAnimation()
    {
        this.pausedFrame = this.getIndexedAnimationInterface().getFrame();
        this.animationPaused = true;
    }
    

    void changeFrame(int frame)
    {
        this.getIndexedAnimationInterface().setFrame(frame);
        this.pausedFrame = frame;
    }
    

    void advanceSingleFrame(long delta, int duration)
    {
        if (this.timedAnimation != this.gdObject.animation) {
            this.timedAnimation = this.gdObject.animation;
            this.singleFrameElapsed = 0L;
        }
        this.singleFrameDuration = duration;
        if (!this.animationPaused && duration >= 0 && this.singleFrameElapsed < cast(long) (duration)) {
            jop!"+"(this.singleFrameElapsed, Math.round(delta * Math.abs(cast(double) (this.gdObject.timeScale))));
        }
    }
    

    bool singleFrameEnded()
    {
        if (this.timedAnimation != this.gdObject.animation) {
            return false;
        }
        return this.singleFrameDuration >= 0 && this.singleFrameElapsed >= cast(long) (this.singleFrameDuration);
    }
    

    void resetAnimation()
    {
        this.pausedFrame = 0;
        this.timedAnimation = -1;
        this.resetFrameTime(this.initIndexedAnimationInterfaceArrayP[this.gdObject.animation]);
        this.resetAnimationBehavior.resetAnimation(this.indexedAnimationInterfaceArrayP, this.gdObject.animation);
    }
    

    void animate(long timeDelta)
    {
        this.velocityBehavior.reduce(this.velocityInterface, 30, 100);
        if (this.gdObject.video !is GDVideoTimeline.EMPTY) {
            GDVideoTimeline clip = this.gdObject.video;
            clip.advance(timeDelta);
            this.gdObject.animation = clip.strip();
            this.changeFrame(clip.offset());
        } else if (this.animationPaused) {
            IndexedAnimation current = this.getIndexedAnimationInterface();
            if (current.getFrame() != this.pausedFrame && this.pausedFrame >= 0 && this.pausedFrame < current.getSize()) {
                current.setFrame(this.pausedFrame);
            }
        } else {
            this.dimensionalBehavior.getAnimationBehavior().animate(this.gdObject, this.initIndexedAnimationInterfaceArrayP, timeDelta);
        }
        this.primitiveDrawing.nextFrame();
    }
    

    void updateRotation(long timeDelta)
    {
        this.dimensionalBehavior.updateRotation(this, timeDelta);
    }
    

    void setScaleWidth(float value)
    {
        this.gdObject.scaleX = value;
        this.projectWidth = GDCameraProjection.getInstance().supportsWidthScale() && this.scalableProcessor is ScalableBaseProcessor.getInstance();
        if (!this.projectWidth) {
            this.setScalable();
            this.updateGDObject(0);
        }
        this.updateSize();
    }
    

    void setScalable()
    {
        this.projectWidth = false;
        if (this.scalableProcessor is ScalableBaseProcessor.getInstance()) {
            int size = cast(int) this.initIndexedAnimationInterfaceArrayP.length;
            for (int index = 0; index < size; index++) {
                this.initIndexedAnimationInterfaceArrayP[index].setMaxScale(5.0f, 5.0f);
            }
        }
        this.scalableProcessor = ScalableProcessor.getInstance();
    }
    

    bool isDestination(GDGameLayer gdGameLayer)
    {
        throw jthrowable(new JRuntimeException());
    }
    

    int AnimationFrameCount()
    {
        return this.getIndexedAnimationInterface().getSize();
    }
    

    override void paint(Graphics graphics)
    {
        this.paintView(graphics, this.viewOriginX, this.viewOriginY, false);
    }
    

    void paintView(Graphics graphics, int originX, int originY, bool captured)
    {
        if (this.maskSource) {
            return;
        }
        GDGameLayer source = this.spriteMask;
        if (source is this || !source.maskSource || source.assignment != this.maskAssignment) {
            this.paintContents(graphics, originX, originY, captured);
            return;
        }
        GDObject mask = source.gdObject;
        int width = Math.round(mask.width_jfield * Math.abs(mask.scaleX));
        int height = Math.round(mask.height_jfield * Math.abs(mask.scaleY));
        if (width <= 0 || height <= 0) {
            return;
        }
        int x = source.getXP() - ((captured ? originX : source.viewOriginX)) - jprim!(int)(Math.round(cast(double) (width) * mask.maskAnchorX));
        int y = source.getYP() - ((captured ? originY : source.viewOriginY)) - jprim!(int)(Math.round(cast(double) (height) * mask.maskAnchorY));
        int clipX = graphics.getClipX();
        int clipY = graphics.getClipY();
        int clipWidth = graphics.getClipWidth();
        int clipHeight = graphics.getClipHeight();
        GDCameraProjection projection = GDCameraProjection.getInstance();
        int saved = projection.clipViewport(graphics, x, y, width, height);
        { bool jthrown0; void jfinally0() {
            projection.restoreViewport(graphics, saved, clipX, clipY, clipWidth, clipHeight);
        }
        try {
            this.paintContents(graphics, originX, originY, captured);
        } catch (Throwable jthrowable0) { jthrown0 = true; jfinally0(); throw jthrowable0; } finally { if (!jthrown0) { jfinally0(); } } }
    }
    

    private void paintContents(Graphics graphics, int originX, int originY, bool captured)
    {
        if (!this.sceneLayerVisible) {
            return;
        }
        if (cast(int) this.transition.length != 0) {
            this.transition[0].paint(graphics);
            return;
        }
        if (this.lightMap !is GDLightMap.NONE) {
            this.lightMap.paint(graphics);
            return;
        }
        if (this.chatBubble !is GDChatBubble.NONE) {
            this.chatBubble.paint(graphics, this);
            return;
        }
        try { try {
            super.paintFirst(graphics);
            ViewPositionBase viewPosition = this.getViewPosition();
            int x = viewPosition.getX() - originX;
            int y = viewPosition.getY() - originY;
            if (this.strokeSurface !is GDStrokeSurface.EMPTY) {
                this.strokeSurface.paint(graphics, x, y);
                return;
            }
            if (!captured && this.renderView !is GDRenderView.EMPTY && this.renderView.paint(graphics, x, y, this.gdObject.width_jfield, this.gdObject.height_jfield)) {
                return;
            }
            double zoom = (captured ? 1.0 : this.viewZoom);
            GDCameraProjection projection = GDCameraProjection.getInstance();
            float widthScale = (this.projectWidth ? Math.abs(this.gdObject.scaleX) : 1.0f);
            if (widthScale == 0.0f) {
                return;
            }
            Graphics spriteGraphics = (widthScale == 1.0f ? graphics : projection.scaleWidth(graphics, widthScale, x));
            if (this.mirrored) {
                projection.reflect(graphics, zoom, y, this.gdObject.height_jfield);
            } else if (zoom != 1.0) {
                projection.transform(graphics, zoom);
            }
            if (this.sliderAngle != 0) {
                projection.rotateSlider(graphics, zoom, this.sliderAngle, x + (this.getX2() - this.getXP()) / 2, y + (this.getY2() - this.getYP()) / 2);
            }
            GDRecolorizer palette = this.recolorizer;
            bool fade = this.gdObject.opacity < 255 && ((palette is GDRecolorizer.EMPTY ? cast(int) this.worldImage.length == 0 : this.tiledImage || cast(int) this.panelMargins.length > 0));
            float previousAlpha = (fade ? projection.beginOpacity(graphics, Math.max(0.0f, this.gdObject.opacity / 255.0f)) : 1.0f);
            { bool jthrown1; void jfinally1() {
                if (fade) {
                    projection.endOpacity(graphics, previousAlpha);
                }
                if (this.sliderAngle != 0 || this.mirrored || zoom != 1.0) {
                    projection.transform(graphics, 1.0);
                }
            }
            try {
                if (this.field !is GDMarchingField.EMPTY) {
                    this.field.paintFill(graphics);
                }
                if (this.fieldMask !is GDMarchingField.EMPTY && cast(int) this.worldImage.length > 0) {
                    this.fieldMask.paint(spriteGraphics, this.worldImage[0], x, y);
                    return;
                }
                if (cast(int) this.emitters.length != 0) {
                    this.emitters[0].paint(graphics, x, y);
                    return;
                }
                if (this.pathOverlay !is GDPathMotion.EMPTY) {
                    this.pathOverlay.paint(this, graphics, x, y);
                }
                if (this.viewControl !is GDViewControl.EMPTY) {
                    this.viewControl.paint(graphics, x, y);
                    return;
                }
                if (this.dialogueBox !is GDDialogueBox.EMPTY) {
                    this.dialogueBox.paint(graphics, x, y, this.gdObject.width_jfield, this.gdObject.height_jfield);
                    return;
                }
                if (this.gameOverDialog !is GDGameOverDialog.EMPTY) {
                    this.gameOverDialog.paint(graphics, x, y, this.gdObject.width_jfield, this.gdObject.height_jfield);
                    return;
                }
                if (this.questPanel !is GDQuestUI.Panel.EMPTY) {
                    this.questPanel.paint(graphics, x, y);
                    return;
                }
                if (this.characterSelector !is GDCharacterSelector.EMPTY) {
                    this.characterSelector.paint(graphics, x, y);
                    return;
                }
                if (this.weaponHud !is GDWeaponHud.EMPTY) {
                    this.weaponHud.paint(graphics, x, y, System.currentTimeMillis());
                    return;
                }
                if (cast(int) this.gamepadTester.length > 0) {
                    this.gamepadTester[0].paint(graphics, this, x, y);
                    return;
                }
                if (this.upgradePicker !is GDUpgradePicker.EMPTY) {
                    this.upgradePicker.paint(graphics, x, y, this.gdObject.width_jfield, this.gdObject.height_jfield);
                    return;
                }
                if (this.abilities !is GDAbilityBar.EMPTY) {
                    this.abilities.paint(graphics, x, y);
                    return;
                }
                if (this.buttonEffect !is GDButtonEffect.EMPTY && this.buttonEffect.paint(graphics, x, y)) {
                    return;
                }
                if (this.scrollView !is GDScrollView.EMPTY) {
                    this.scrollView.paint(graphics, x, y);
                    return;
                }
                if (this.styledText !is GDRichText.NONE && this.styledText.paint(graphics, this, x, y)) {
                    this.primitiveDrawing.paintXY(graphics, x, y);
                } else if (cast(int) this.worldImage.length > 0 || palette !is GDRecolorizer.EMPTY) {
                    GDWorldImage image = (palette is GDRecolorizer.EMPTY ? this.worldImage[0] : palette.frame(this.gdObject.animation, this.getIndexedAnimationInterface().getFrame()));
                    if (this.pathFrame_jfield) {
                        float sx = Math.abs(this.gdObject.scaleX);
                        float sy = Math.abs(this.gdObject.scaleY);
                        image.draw(graphics, x - jprim!(int)(Math.round(this.pathOriginX * cast(double) (sx))), y - jprim!(int)(Math.round(this.pathOriginY * cast(double) (sy))), this.gdObject.Angle(), Math.round(this.gdObject.width_jfield * sx), Math.round(this.gdObject.height_jfield * sy));
                    } else if (cast(int) this.panelMargins.length > 0) {
                        image.panel(graphics, x, y, this.gdObject.width_jfield, this.gdObject.height_jfield, this.panelMargins, this.panelTiled);
                    } else if (this.tiledImage) {
                        image.tile(graphics, x, y, this.gdObject.width_jfield, this.gdObject.height_jfield, jdoubleToInt(Math.floor(this.textureOffsetX)), jdoubleToInt(Math.floor(this.textureOffsetY)), jprim!(int)(this.gdObject.opacity));
                    } else {
                        int rgb = (this.gdObject.basicColor is BasicColorFactory.getInstance().NULL_COLOR ? 0xffffff : this.gdObject.basicColor.intValue() & 0xffffff);
                        int opacity = Math.max(0, Math.min(255, jprim!(int)(this.gdObject.opacity)));
                        if (this.worldImage is this.gdObject.sharedFrame && cast(int) this.worldImage.length > 0 && palette is GDRecolorizer.EMPTY && rgb == 0xffffff && opacity == 255 && cast(int) (this.gdObject.Angle()) == 0 && this.gdObject.width_jfield == image.getSource().getWidth() && this.gdObject.height_jfield == image.getSource().getHeight()) {
                            graphics.drawImage(image.getSource(), x, y, Graphics.LEFT | Graphics.TOP);
                        } else {
                            image.draw(graphics, x - this.skeleton.offsetX(this.gdObject.width_jfield), y - this.skeleton.offsetY(this.gdObject.height_jfield), this.gdObject.Angle(), this.gdObject.width_jfield, this.gdObject.height_jfield, opacity << 24 | rgb);
                        }
                    }
                } else if (this.bitmapText is GDBitmapText.EMPTY) {
                    if (this.centeredTextBox) {
                        TextInterface text = jcast!(TextInterface)(this.initIndexedAnimationInterfaceArrayP[0]);
                        int textX = x + (this.gdObject.width_jfield - text.getWidth()) / 2;
                        int textY = y - text.getFontHeight() / 2;
                        this.indexedAnimationInterfaceArrayP[this.gdObject.animation].paintXY(spriteGraphics, textX, textY);
                    } else if (this.spriteRasterWidth > 0) {
                        int width = this.gdObject.width_jfield;
                        int height = this.gdObject.height_jfield;
                        int left = spriteGraphics.getClipX();
                        int top = spriteGraphics.getClipY();
                        int clipWidth = spriteGraphics.getClipWidth();
                        int clipHeight = spriteGraphics.getClipHeight();
                        int saved = projection.clipViewport(spriteGraphics, x, y, width, height);
                        { bool jthrown2; void jfinally2() {
                            projection.restoreViewport(spriteGraphics, saved, left, top, clipWidth, clipHeight);
                        }
                        try {
                            bool transformed = projection.viewport(spriteGraphics, x, y, cast(float) (width) / cast(float) (this.spriteRasterWidth), cast(float) (height) / cast(float) (this.spriteRasterHeight));
                            this.indexedAnimationInterfaceArrayP[this.gdObject.animation].paintXY(spriteGraphics, (transformed ? 0 : x), (transformed ? 0 : y));
                        } catch (Throwable jthrowable2) { jthrown2 = true; jfinally2(); throw jthrowable2; } finally { if (!jthrown2) { jfinally2(); } } }
                    } else {
                        this.indexedAnimationInterfaceArrayP[this.gdObject.animation].paintXY(spriteGraphics, x, y);
                    }
                    this.primitiveDrawing.paintXY(graphics, x, y);
                } else if (this.gdObject.opacity > 0) {
                    this.bitmapText.paint(graphics, x, y);
                }
            } catch (Throwable jthrowable1) { jthrown1 = true; jfinally1(); throw jthrowable1; } finally { if (!jthrown1) { jfinally1(); } } }
            if (this.titleMenu !is GDTitleMenu.EMPTY) {
                this.titleMenu.paint(graphics, x, y);
            }
            if (this.dialog !is GDSettingsDialog.EMPTY) {
                this.dialog.paint(graphics, x, y);
            }
            if (this.shop !is GDShopDialog.EMPTY) {
                this.shop.paint(graphics, x, y);
            }
            if (!jstring_isEmpty(this.floatingLabel)) {
                GDShopDialog.paintNotice(graphics, x, y, this.floatingLabel);
            }
            if (this.selector !is GDLevelSelector.NONE) {
                this.selector.paint(graphics, x, y);
            }
            if (this.minimap !is GDMinimap.NONE) {
                this.minimap.paint(graphics, x, y);
            }
            if (!captured && !AndroidUtil.isAndroid() && this.bitmapText is GDBitmapText.EMPTY && cast(int) this.worldImage.length == 0) {
                this.paintDebug(graphics);
            }
        } catch (JRangeError jrange) { throw jindexException(jrange); } } catch (JException e) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "paint", e);
        }
    }
    

    override void paintThreed(Graphics graphics)
    {
        if (!this.sceneLayerVisible) {
            return;
        }
        try { try {
            ViewPositionBase viewPosition = this.getViewPosition();
            int x = viewPosition.getX() - this.viewOriginX;
            int y = viewPosition.getY() - this.viewOriginY;
            int z = viewPosition.getZ();
            this.indexedAnimationInterfaceArrayP[this.gdObject.animation].paintThreedXYZ(graphics, x, y, z);
            this.primitiveDrawing.paintThreedXYZ(graphics, x, y, z);
        } catch (JRangeError jrange) { throw jindexException(jrange); } } catch (JException e) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "paintThreed", e);
        }
    }
    

    void paintPoints(Graphics graphics)
    {
    }
    

    void paintAngle(short angle, Graphics graphics)
    {
        int adjustedAngle = cast(int) (angle);
    }
    

    override void paintDebug(Graphics graphics)
    {
        if (!this.sceneLayerVisible) {
            return;
        }
        super.paintDebug(graphics);
        this.getCollidableInferface().paint(this, graphics);
    }
    

    void setBasicColor(BasicColor basicColor)
    {
        this.initIndexedAnimationInterfaceArrayP[0].setBasicColorP(basicColor);
    }
    

    void setBackgroundBasicColor(BasicColor basicColor)
    {
        this.initIndexedAnimationInterfaceArrayP[0].setBackgroundBasicColorP(basicColor);
    }
    

    void setText(int value)
    {
        this.setText(Integer.toString(value));
    }
    

    void setText(string text)
    {
        TextInterface textInterface = (jcast!(TextInterface)(this.initIndexedAnimationInterfaceArrayP[0]));
        if (text is null) {
            textInterface.setTextWithOnMeasure(this.stringUtil.EMPTY_STRING, this.textChangeListener);
        } else {
            textInterface.setTextWithOnMeasure(text, this.textChangeListener);
        }
    }
    

    void onMeasure()
    {
        throw jthrowable(new JRuntimeException());
    }
    

    string Text()
    {
        if (this.textEntryActive) {
            return this.textEntryValue;
        }
        TextInterface textInterface = (jcast!(TextInterface)(this.initIndexedAnimationInterfaceArrayP[0]));
        return textInterface.getText();
    }
    

    GDTwodBehavior getDimensionalBehavior()
    {
        return this.dimensionalBehavior;
    }
    

    void setValue(int value)
    {
        throw jthrowable(new JRuntimeException());
    }
    

    int Value()
    {
        throw jthrowable(new JRuntimeException());
    }
    

    override void toStringAppend(StringMaker stringBuffer)
    {
        super.toStringAppend(stringBuffer);
        if (this.dimensionalBehavior !is null) {
            this.dimensionalBehavior.getAnimationBehavior().toString(this.gdObject, stringBuffer);
        }
        stringBuffer.append(jstr(this.gdObject));
    }
    

    override string toString()
    {
        StringMaker stringBuffer = new StringMaker();
        this.toStringAppend(stringBuffer);
        return jstr(stringBuffer);
    }

    class MoveProcessor : org_allbinary_canvas_Processor.Processor
    {
        private GDGameLayer gameLayer; alias gameLayer_jfield = gameLayer;
        static if (__traits(hasMember, org_allbinary_canvas_Processor.Processor, "processt") && __traits(getOverloads, org_allbinary_canvas_Processor.Processor, "processt").length > 0) alias processt = org_allbinary_canvas_Processor.Processor.processt;
        

        this(GDGameLayer gameLayer)
        {
            this.gameLayer = gameLayer;
        }
        

        override void processt(long timeDelta)
        {
            this.gameLayer.move();
        }
    }

    class MoveAndUpdateProcessor : org_allbinary_canvas_Processor.Processor
    {
        private GDGameLayer gameLayer; alias gameLayer_jfield = gameLayer;
        static if (__traits(hasMember, org_allbinary_canvas_Processor.Processor, "processt") && __traits(getOverloads, org_allbinary_canvas_Processor.Processor, "processt").length > 0) alias processt = org_allbinary_canvas_Processor.Processor.processt;
        

        this(GDGameLayer gameLayer)
        {
            this.gameLayer = gameLayer;
        }
        

        override void processt(long timeDelta)
        {
            this.gameLayer.move();
            this.gameLayer.updateGDObject(timeDelta);
        }
    }

    class GDTextChangeListener : org_allbinary_animation_text_TextChangeListener.TextChangeListener
    {
        private GDGameLayer gameLayer; alias gameLayer_jfield = gameLayer;
        static if (__traits(hasMember, org_allbinary_animation_text_TextChangeListener.TextChangeListener, "onMeasure") && __traits(getOverloads, org_allbinary_animation_text_TextChangeListener.TextChangeListener, "onMeasure").length > 0) alias onMeasure = org_allbinary_animation_text_TextChangeListener.TextChangeListener.onMeasure;
        

        this(GDGameLayer gameLayer)
        {
            this.gameLayer = gameLayer;
        }
        

        override void onMeasure()
        {
            if (!this.gameLayer.centeredTextBox) {
                this.gameLayer.onMeasure();
            }
        }
    }
}

