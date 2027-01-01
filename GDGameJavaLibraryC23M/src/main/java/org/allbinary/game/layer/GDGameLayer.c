// Generated Code Do Not Modify
#include "org/allbinary/game/layer/GDGameLayer.h"
#include "javax/microedition/khronos/opengles/GL.h"
#include "javax/microedition/lcdui/Graphics.h"
#include "org/allbinary/AndroidUtil.h"
#include "org/allbinary/game/canvas/GDPathMotion.h"
#include "org/allbinary/game/canvas/GDTitleMenu.h"
#include "org/allbinary/game/canvas/GDUpgradePicker.h"
#include "org/allbinary/game/canvas/GDGamepadTester.h"
#include "org/allbinary/game/canvas/GDWeaponHud.h"
#include "org/allbinary/game/canvas/GDCharacterSelector.h"
#include "org/allbinary/game/canvas/GDQuestUI.h"
#include "org/allbinary/game/canvas/GDGameOverDialog.h"
#include "org/allbinary/game/canvas/GDDialogueBox.h"
#include "org/allbinary/game/canvas/GDFlashTransition.h"
#include "org/allbinary/game/canvas/GDRecolorizer.h"
#include "org/allbinary/game/canvas/GDSettingsDialog.h"
#include "org/allbinary/game/canvas/GDShopDialog.h"
#include "javax/microedition/lcdui/NullGraphics.h"
#include "org/allbinary/animation/Animation.h"
#include "org/allbinary/animation/AnimationInterfaceFactoryInterface.h"
#include "org/allbinary/animation/BasicAnimationInterfaceFactoryInterface.h"
#include "org/allbinary/animation/IndexedAnimation.h"
#include "org/allbinary/animation/IndexedAnimationBehavior.h"
#include "org/allbinary/animation/NullIndexedAnimationFactory.h"
#include "org/allbinary/animation/NullRotationAnimationFactory.h"
#include "org/allbinary/animation/RotationAnimation.h"
#include "org/allbinary/animation/text/CustomTextBoxIndexedAnimationFactory.h"
#include "org/allbinary/animation/text/TextChangeListener.h"
#include "org/allbinary/canvas/Processor.h"
#include "org/allbinary/game/combat/CombatBaseBehavior.h"
#include "org/allbinary/game/combat/damage/DamageableBaseBehavior.h"
#include "org/allbinary/game/combat/destroy/GDDestroyableSimpleBehavior.h"
#include "org/allbinary/game/layout/GDObject.h"
#include "org/allbinary/game/layout/GDVideoTimeline.h"
#include "org/allbinary/game/identification/Group.h"
#include "org/allbinary/game/multiplayer/layer/RemoteInfo.h"
#include "org/allbinary/game/physics/velocity/VelocityProperties.h"
#include "org/allbinary/game/physics/velocity/DragVelocityBehavior.h"
#include "org/allbinary/game/physics/velocity/VelocityBehaviorBase.h"
#include "org/allbinary/graphics/Rectangle.h"
#include "org/allbinary/graphics/color/BasicColor.h"
#include "org/allbinary/image/opengles/OpenGLSurfaceChangedInterface.h"
#include "org/allbinary/logic/string/StringMaker.h"
#include "org/allbinary/logic/math/ScaleFactorFactory.h"
#include "org/allbinary/logic/string/StringUtil.h"
#include "org/allbinary/math/FrameUtil.h"
#include "org/allbinary/media/ScaleProperties.h"
#include "org/allbinary/util/BasicArrayList.h"
#include "org/allbinary/util/BasicArrayListD.h"
#include "org/allbinary/view/ViewPosition.h"
#include "org/allbinary/view/ViewPositionBase.h"
#include "org/allbinary/animation/text/TextInterface.h"
#include "org/allbinary/graphics/color/BasicColorFactory.h"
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
#if __has_include("org/allbinary/game/layer/GDQuestUI_Panel.h")
#include "org/allbinary/game/layer/GDQuestUI_Panel.h"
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
#if __has_include("org/allbinary/animation/IndexedAnimation.h")
#include "org/allbinary/animation/IndexedAnimation.h"
#endif
#if __has_include("org/allbinary/logic/string/StringUtil.h")
#include "org/allbinary/logic/string/StringUtil.h"
#endif
#if __has_include("org/allbinary/animation/AnimationInterfaceFactoryInterface.h")
#include "org/allbinary/animation/AnimationInterfaceFactoryInterface.h"
#endif
#if __has_include("org/allbinary/animation/IndexedAnimation.h")
#include "org/allbinary/animation/IndexedAnimation.h"
#endif
#if __has_include("org/allbinary/animation/IndexedAnimation.h")
#include "org/allbinary/animation/IndexedAnimation.h"
#endif
#if __has_include("org/allbinary/animation/IndexedAnimation.h")
#include "org/allbinary/animation/IndexedAnimation.h"
#endif
#if __has_include("org/allbinary/game/combat/damage/DamageableBaseBehavior.h")
#include "org/allbinary/game/combat/damage/DamageableBaseBehavior.h"
#endif
#if __has_include("org/allbinary/game/combat/damage/DamageableBaseBehavior.h")
#include "org/allbinary/game/combat/damage/DamageableBaseBehavior.h"
#endif
#if __has_include("org/allbinary/game/layer/DestroyableBaseBehavior.h")
#include "org/allbinary/game/layer/DestroyableBaseBehavior.h"
#endif
#if __has_include("javax/microedition/khronos/opengles/DestroyableBaseBehavior.h")
#include "javax/microedition/khronos/opengles/DestroyableBaseBehavior.h"
#endif
#if __has_include("javax/microedition/lcdui/DestroyableBaseBehavior.h")
#include "javax/microedition/lcdui/DestroyableBaseBehavior.h"
#endif
#if __has_include("org/allbinary/DestroyableBaseBehavior.h")
#include "org/allbinary/DestroyableBaseBehavior.h"
#endif
#if __has_include("org/allbinary/game/canvas/DestroyableBaseBehavior.h")
#include "org/allbinary/game/canvas/DestroyableBaseBehavior.h"
#endif
#if __has_include("org/allbinary/game/canvas/DestroyableBaseBehavior.h")
#include "org/allbinary/game/canvas/DestroyableBaseBehavior.h"
#endif
#if __has_include("org/allbinary/game/canvas/DestroyableBaseBehavior.h")
#include "org/allbinary/game/canvas/DestroyableBaseBehavior.h"
#endif
#if __has_include("org/allbinary/game/canvas/DestroyableBaseBehavior.h")
#include "org/allbinary/game/canvas/DestroyableBaseBehavior.h"
#endif
#if __has_include("org/allbinary/game/canvas/DestroyableBaseBehavior.h")
#include "org/allbinary/game/canvas/DestroyableBaseBehavior.h"
#endif
#if __has_include("org/allbinary/game/canvas/DestroyableBaseBehavior.h")
#include "org/allbinary/game/canvas/DestroyableBaseBehavior.h"
#endif
#if __has_include("org/allbinary/game/canvas/DestroyableBaseBehavior.h")
#include "org/allbinary/game/canvas/DestroyableBaseBehavior.h"
#endif
#if __has_include("org/allbinary/game/canvas/DestroyableBaseBehavior.h")
#include "org/allbinary/game/canvas/DestroyableBaseBehavior.h"
#endif
#if __has_include("org/allbinary/game/canvas/DestroyableBaseBehavior.h")
#include "org/allbinary/game/canvas/DestroyableBaseBehavior.h"
#endif
#if __has_include("org/allbinary/game/canvas/DestroyableBaseBehavior.h")
#include "org/allbinary/game/canvas/DestroyableBaseBehavior.h"
#endif
#if __has_include("org/allbinary/game/canvas/DestroyableBaseBehavior.h")
#include "org/allbinary/game/canvas/DestroyableBaseBehavior.h"
#endif
#if __has_include("org/allbinary/game/canvas/DestroyableBaseBehavior.h")
#include "org/allbinary/game/canvas/DestroyableBaseBehavior.h"
#endif
#if __has_include("org/allbinary/game/canvas/DestroyableBaseBehavior.h")
#include "org/allbinary/game/canvas/DestroyableBaseBehavior.h"
#endif
#if __has_include("javax/microedition/lcdui/DestroyableBaseBehavior.h")
#include "javax/microedition/lcdui/DestroyableBaseBehavior.h"
#endif
#if __has_include("org/allbinary/animation/DestroyableBaseBehavior.h")
#include "org/allbinary/animation/DestroyableBaseBehavior.h"
#endif
#if __has_include("org/allbinary/animation/DestroyableBaseBehavior.h")
#include "org/allbinary/animation/DestroyableBaseBehavior.h"
#endif
#if __has_include("org/allbinary/animation/DestroyableBaseBehavior.h")
#include "org/allbinary/animation/DestroyableBaseBehavior.h"
#endif
#if __has_include("org/allbinary/animation/DestroyableBaseBehavior.h")
#include "org/allbinary/animation/DestroyableBaseBehavior.h"
#endif
#if __has_include("org/allbinary/animation/DestroyableBaseBehavior.h")
#include "org/allbinary/animation/DestroyableBaseBehavior.h"
#endif
#if __has_include("org/allbinary/animation/DestroyableBaseBehavior.h")
#include "org/allbinary/animation/DestroyableBaseBehavior.h"
#endif
#if __has_include("org/allbinary/animation/DestroyableBaseBehavior.h")
#include "org/allbinary/animation/DestroyableBaseBehavior.h"
#endif
#if __has_include("org/allbinary/animation/DestroyableBaseBehavior.h")
#include "org/allbinary/animation/DestroyableBaseBehavior.h"
#endif
#if __has_include("org/allbinary/animation/text/DestroyableBaseBehavior.h")
#include "org/allbinary/animation/text/DestroyableBaseBehavior.h"
#endif
#if __has_include("org/allbinary/animation/text/DestroyableBaseBehavior.h")
#include "org/allbinary/animation/text/DestroyableBaseBehavior.h"
#endif
#if __has_include("org/allbinary/canvas/DestroyableBaseBehavior.h")
#include "org/allbinary/canvas/DestroyableBaseBehavior.h"
#endif
#if __has_include("org/allbinary/game/combat/DestroyableBaseBehavior.h")
#include "org/allbinary/game/combat/DestroyableBaseBehavior.h"
#endif
#if __has_include("org/allbinary/game/combat/damage/DestroyableBaseBehavior.h")
#include "org/allbinary/game/combat/damage/DestroyableBaseBehavior.h"
#endif
#if __has_include("org/allbinary/game/combat/destroy/DestroyableBaseBehavior.h")
#include "org/allbinary/game/combat/destroy/DestroyableBaseBehavior.h"
#endif
#if __has_include("org/allbinary/game/layout/DestroyableBaseBehavior.h")
#include "org/allbinary/game/layout/DestroyableBaseBehavior.h"
#endif
#if __has_include("org/allbinary/game/layout/DestroyableBaseBehavior.h")
#include "org/allbinary/game/layout/DestroyableBaseBehavior.h"
#endif
#if __has_include("org/allbinary/game/identification/DestroyableBaseBehavior.h")
#include "org/allbinary/game/identification/DestroyableBaseBehavior.h"
#endif
#if __has_include("org/allbinary/game/multiplayer/layer/DestroyableBaseBehavior.h")
#include "org/allbinary/game/multiplayer/layer/DestroyableBaseBehavior.h"
#endif
#if __has_include("org/allbinary/game/multiplayer/layer/DestroyableBaseBehavior.h")
#include "org/allbinary/game/multiplayer/layer/DestroyableBaseBehavior.h"
#endif
#if __has_include("org/allbinary/game/physics/velocity/DestroyableBaseBehavior.h")
#include "org/allbinary/game/physics/velocity/DestroyableBaseBehavior.h"
#endif
#if __has_include("org/allbinary/game/physics/velocity/DestroyableBaseBehavior.h")
#include "org/allbinary/game/physics/velocity/DestroyableBaseBehavior.h"
#endif
#if __has_include("org/allbinary/game/physics/velocity/DestroyableBaseBehavior.h")
#include "org/allbinary/game/physics/velocity/DestroyableBaseBehavior.h"
#endif
#if __has_include("org/allbinary/graphics/DestroyableBaseBehavior.h")
#include "org/allbinary/graphics/DestroyableBaseBehavior.h"
#endif
#if __has_include("org/allbinary/graphics/color/DestroyableBaseBehavior.h")
#include "org/allbinary/graphics/color/DestroyableBaseBehavior.h"
#endif
#if __has_include("org/allbinary/image/opengles/DestroyableBaseBehavior.h")
#include "org/allbinary/image/opengles/DestroyableBaseBehavior.h"
#endif
#if __has_include("org/allbinary/logic/string/DestroyableBaseBehavior.h")
#include "org/allbinary/logic/string/DestroyableBaseBehavior.h"
#endif
#if __has_include("org/allbinary/logic/math/DestroyableBaseBehavior.h")
#include "org/allbinary/logic/math/DestroyableBaseBehavior.h"
#endif
#if __has_include("org/allbinary/logic/string/DestroyableBaseBehavior.h")
#include "org/allbinary/logic/string/DestroyableBaseBehavior.h"
#endif
#if __has_include("org/allbinary/math/DestroyableBaseBehavior.h")
#include "org/allbinary/math/DestroyableBaseBehavior.h"
#endif
#if __has_include("org/allbinary/media/DestroyableBaseBehavior.h")
#include "org/allbinary/media/DestroyableBaseBehavior.h"
#endif
#if __has_include("org/allbinary/util/DestroyableBaseBehavior.h")
#include "org/allbinary/util/DestroyableBaseBehavior.h"
#endif
#if __has_include("org/allbinary/util/DestroyableBaseBehavior.h")
#include "org/allbinary/util/DestroyableBaseBehavior.h"
#endif
#if __has_include("org/allbinary/view/DestroyableBaseBehavior.h")
#include "org/allbinary/view/DestroyableBaseBehavior.h"
#endif
#if __has_include("org/allbinary/view/DestroyableBaseBehavior.h")
#include "org/allbinary/view/DestroyableBaseBehavior.h"
#endif
#if __has_include("org/allbinary/animation/text/DestroyableBaseBehavior.h")
#include "org/allbinary/animation/text/DestroyableBaseBehavior.h"
#endif
#if __has_include("org/allbinary/graphics/color/DestroyableBaseBehavior.h")
#include "org/allbinary/graphics/color/DestroyableBaseBehavior.h"
#endif
#if __has_include("GDQuestUI/DestroyableBaseBehavior.h")
#include "GDQuestUI/DestroyableBaseBehavior.h"
#endif
#if __has_include("org/allbinary/game/combat/destroy/DestroyableBaseBehavior.h")
#include "org/allbinary/game/combat/destroy/DestroyableBaseBehavior.h"
#endif
#if __has_include("org/allbinary/game/layer/DestroyableBaseBehavior.h")
#include "org/allbinary/game/layer/DestroyableBaseBehavior.h"
#endif
#if __has_include("javax/microedition/khronos/opengles/DestroyableBaseBehavior.h")
#include "javax/microedition/khronos/opengles/DestroyableBaseBehavior.h"
#endif
#if __has_include("javax/microedition/lcdui/DestroyableBaseBehavior.h")
#include "javax/microedition/lcdui/DestroyableBaseBehavior.h"
#endif
#if __has_include("org/allbinary/DestroyableBaseBehavior.h")
#include "org/allbinary/DestroyableBaseBehavior.h"
#endif
#if __has_include("org/allbinary/game/canvas/DestroyableBaseBehavior.h")
#include "org/allbinary/game/canvas/DestroyableBaseBehavior.h"
#endif
#if __has_include("org/allbinary/game/canvas/DestroyableBaseBehavior.h")
#include "org/allbinary/game/canvas/DestroyableBaseBehavior.h"
#endif
#if __has_include("org/allbinary/game/canvas/DestroyableBaseBehavior.h")
#include "org/allbinary/game/canvas/DestroyableBaseBehavior.h"
#endif
#if __has_include("org/allbinary/game/canvas/DestroyableBaseBehavior.h")
#include "org/allbinary/game/canvas/DestroyableBaseBehavior.h"
#endif
#if __has_include("org/allbinary/game/canvas/DestroyableBaseBehavior.h")
#include "org/allbinary/game/canvas/DestroyableBaseBehavior.h"
#endif
#if __has_include("org/allbinary/game/canvas/DestroyableBaseBehavior.h")
#include "org/allbinary/game/canvas/DestroyableBaseBehavior.h"
#endif
#if __has_include("org/allbinary/game/canvas/DestroyableBaseBehavior.h")
#include "org/allbinary/game/canvas/DestroyableBaseBehavior.h"
#endif
#if __has_include("org/allbinary/game/canvas/DestroyableBaseBehavior.h")
#include "org/allbinary/game/canvas/DestroyableBaseBehavior.h"
#endif
#if __has_include("org/allbinary/game/canvas/DestroyableBaseBehavior.h")
#include "org/allbinary/game/canvas/DestroyableBaseBehavior.h"
#endif
#if __has_include("org/allbinary/game/canvas/DestroyableBaseBehavior.h")
#include "org/allbinary/game/canvas/DestroyableBaseBehavior.h"
#endif
#if __has_include("org/allbinary/game/canvas/DestroyableBaseBehavior.h")
#include "org/allbinary/game/canvas/DestroyableBaseBehavior.h"
#endif
#if __has_include("org/allbinary/game/canvas/DestroyableBaseBehavior.h")
#include "org/allbinary/game/canvas/DestroyableBaseBehavior.h"
#endif
#if __has_include("org/allbinary/game/canvas/DestroyableBaseBehavior.h")
#include "org/allbinary/game/canvas/DestroyableBaseBehavior.h"
#endif
#if __has_include("javax/microedition/lcdui/DestroyableBaseBehavior.h")
#include "javax/microedition/lcdui/DestroyableBaseBehavior.h"
#endif
#if __has_include("org/allbinary/animation/DestroyableBaseBehavior.h")
#include "org/allbinary/animation/DestroyableBaseBehavior.h"
#endif
#if __has_include("org/allbinary/animation/DestroyableBaseBehavior.h")
#include "org/allbinary/animation/DestroyableBaseBehavior.h"
#endif
#if __has_include("org/allbinary/animation/DestroyableBaseBehavior.h")
#include "org/allbinary/animation/DestroyableBaseBehavior.h"
#endif
#if __has_include("org/allbinary/animation/DestroyableBaseBehavior.h")
#include "org/allbinary/animation/DestroyableBaseBehavior.h"
#endif
#if __has_include("org/allbinary/animation/DestroyableBaseBehavior.h")
#include "org/allbinary/animation/DestroyableBaseBehavior.h"
#endif
#if __has_include("org/allbinary/animation/DestroyableBaseBehavior.h")
#include "org/allbinary/animation/DestroyableBaseBehavior.h"
#endif
#if __has_include("org/allbinary/animation/DestroyableBaseBehavior.h")
#include "org/allbinary/animation/DestroyableBaseBehavior.h"
#endif
#if __has_include("org/allbinary/animation/DestroyableBaseBehavior.h")
#include "org/allbinary/animation/DestroyableBaseBehavior.h"
#endif
#if __has_include("org/allbinary/animation/text/DestroyableBaseBehavior.h")
#include "org/allbinary/animation/text/DestroyableBaseBehavior.h"
#endif
#if __has_include("org/allbinary/animation/text/DestroyableBaseBehavior.h")
#include "org/allbinary/animation/text/DestroyableBaseBehavior.h"
#endif
#if __has_include("org/allbinary/canvas/DestroyableBaseBehavior.h")
#include "org/allbinary/canvas/DestroyableBaseBehavior.h"
#endif
#if __has_include("org/allbinary/game/combat/DestroyableBaseBehavior.h")
#include "org/allbinary/game/combat/DestroyableBaseBehavior.h"
#endif
#if __has_include("org/allbinary/game/combat/damage/DestroyableBaseBehavior.h")
#include "org/allbinary/game/combat/damage/DestroyableBaseBehavior.h"
#endif
#if __has_include("org/allbinary/game/combat/destroy/DestroyableBaseBehavior.h")
#include "org/allbinary/game/combat/destroy/DestroyableBaseBehavior.h"
#endif
#if __has_include("org/allbinary/game/layout/DestroyableBaseBehavior.h")
#include "org/allbinary/game/layout/DestroyableBaseBehavior.h"
#endif
#if __has_include("org/allbinary/game/layout/DestroyableBaseBehavior.h")
#include "org/allbinary/game/layout/DestroyableBaseBehavior.h"
#endif
#if __has_include("org/allbinary/game/identification/DestroyableBaseBehavior.h")
#include "org/allbinary/game/identification/DestroyableBaseBehavior.h"
#endif
#if __has_include("org/allbinary/game/multiplayer/layer/DestroyableBaseBehavior.h")
#include "org/allbinary/game/multiplayer/layer/DestroyableBaseBehavior.h"
#endif
#if __has_include("org/allbinary/game/multiplayer/layer/DestroyableBaseBehavior.h")
#include "org/allbinary/game/multiplayer/layer/DestroyableBaseBehavior.h"
#endif
#if __has_include("org/allbinary/game/physics/velocity/DestroyableBaseBehavior.h")
#include "org/allbinary/game/physics/velocity/DestroyableBaseBehavior.h"
#endif
#if __has_include("org/allbinary/game/physics/velocity/DestroyableBaseBehavior.h")
#include "org/allbinary/game/physics/velocity/DestroyableBaseBehavior.h"
#endif
#if __has_include("org/allbinary/game/physics/velocity/DestroyableBaseBehavior.h")
#include "org/allbinary/game/physics/velocity/DestroyableBaseBehavior.h"
#endif
#if __has_include("org/allbinary/graphics/DestroyableBaseBehavior.h")
#include "org/allbinary/graphics/DestroyableBaseBehavior.h"
#endif
#if __has_include("org/allbinary/graphics/color/DestroyableBaseBehavior.h")
#include "org/allbinary/graphics/color/DestroyableBaseBehavior.h"
#endif
#if __has_include("org/allbinary/image/opengles/DestroyableBaseBehavior.h")
#include "org/allbinary/image/opengles/DestroyableBaseBehavior.h"
#endif
#if __has_include("org/allbinary/logic/string/DestroyableBaseBehavior.h")
#include "org/allbinary/logic/string/DestroyableBaseBehavior.h"
#endif
#if __has_include("org/allbinary/logic/math/DestroyableBaseBehavior.h")
#include "org/allbinary/logic/math/DestroyableBaseBehavior.h"
#endif
#if __has_include("org/allbinary/logic/string/DestroyableBaseBehavior.h")
#include "org/allbinary/logic/string/DestroyableBaseBehavior.h"
#endif
#if __has_include("org/allbinary/math/DestroyableBaseBehavior.h")
#include "org/allbinary/math/DestroyableBaseBehavior.h"
#endif
#if __has_include("org/allbinary/media/DestroyableBaseBehavior.h")
#include "org/allbinary/media/DestroyableBaseBehavior.h"
#endif
#if __has_include("org/allbinary/util/DestroyableBaseBehavior.h")
#include "org/allbinary/util/DestroyableBaseBehavior.h"
#endif
#if __has_include("org/allbinary/util/DestroyableBaseBehavior.h")
#include "org/allbinary/util/DestroyableBaseBehavior.h"
#endif
#if __has_include("org/allbinary/view/DestroyableBaseBehavior.h")
#include "org/allbinary/view/DestroyableBaseBehavior.h"
#endif
#if __has_include("org/allbinary/view/DestroyableBaseBehavior.h")
#include "org/allbinary/view/DestroyableBaseBehavior.h"
#endif
#if __has_include("org/allbinary/animation/text/DestroyableBaseBehavior.h")
#include "org/allbinary/animation/text/DestroyableBaseBehavior.h"
#endif
#if __has_include("org/allbinary/graphics/color/DestroyableBaseBehavior.h")
#include "org/allbinary/graphics/color/DestroyableBaseBehavior.h"
#endif
#if __has_include("GDQuestUI/DestroyableBaseBehavior.h")
#include "GDQuestUI/DestroyableBaseBehavior.h"
#endif
#if __has_include("org/allbinary/game/combat/destroy/DestroyableBaseBehavior.h")
#include "org/allbinary/game/combat/destroy/DestroyableBaseBehavior.h"
#endif
#if __has_include("org/allbinary/game/layer/BasicDecimal.h")
#include "org/allbinary/game/layer/BasicDecimal.h"
#endif
#if __has_include("javax/microedition/khronos/opengles/BasicDecimal.h")
#include "javax/microedition/khronos/opengles/BasicDecimal.h"
#endif
#if __has_include("javax/microedition/lcdui/BasicDecimal.h")
#include "javax/microedition/lcdui/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/BasicDecimal.h")
#include "org/allbinary/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/game/canvas/BasicDecimal.h")
#include "org/allbinary/game/canvas/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/game/canvas/BasicDecimal.h")
#include "org/allbinary/game/canvas/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/game/canvas/BasicDecimal.h")
#include "org/allbinary/game/canvas/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/game/canvas/BasicDecimal.h")
#include "org/allbinary/game/canvas/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/game/canvas/BasicDecimal.h")
#include "org/allbinary/game/canvas/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/game/canvas/BasicDecimal.h")
#include "org/allbinary/game/canvas/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/game/canvas/BasicDecimal.h")
#include "org/allbinary/game/canvas/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/game/canvas/BasicDecimal.h")
#include "org/allbinary/game/canvas/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/game/canvas/BasicDecimal.h")
#include "org/allbinary/game/canvas/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/game/canvas/BasicDecimal.h")
#include "org/allbinary/game/canvas/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/game/canvas/BasicDecimal.h")
#include "org/allbinary/game/canvas/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/game/canvas/BasicDecimal.h")
#include "org/allbinary/game/canvas/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/game/canvas/BasicDecimal.h")
#include "org/allbinary/game/canvas/BasicDecimal.h"
#endif
#if __has_include("javax/microedition/lcdui/BasicDecimal.h")
#include "javax/microedition/lcdui/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/animation/BasicDecimal.h")
#include "org/allbinary/animation/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/animation/BasicDecimal.h")
#include "org/allbinary/animation/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/animation/BasicDecimal.h")
#include "org/allbinary/animation/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/animation/BasicDecimal.h")
#include "org/allbinary/animation/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/animation/BasicDecimal.h")
#include "org/allbinary/animation/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/animation/BasicDecimal.h")
#include "org/allbinary/animation/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/animation/BasicDecimal.h")
#include "org/allbinary/animation/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/animation/BasicDecimal.h")
#include "org/allbinary/animation/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/animation/text/BasicDecimal.h")
#include "org/allbinary/animation/text/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/animation/text/BasicDecimal.h")
#include "org/allbinary/animation/text/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/canvas/BasicDecimal.h")
#include "org/allbinary/canvas/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/game/combat/BasicDecimal.h")
#include "org/allbinary/game/combat/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/game/combat/damage/BasicDecimal.h")
#include "org/allbinary/game/combat/damage/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/game/combat/destroy/BasicDecimal.h")
#include "org/allbinary/game/combat/destroy/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/game/layout/BasicDecimal.h")
#include "org/allbinary/game/layout/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/game/layout/BasicDecimal.h")
#include "org/allbinary/game/layout/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/game/identification/BasicDecimal.h")
#include "org/allbinary/game/identification/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/game/multiplayer/layer/BasicDecimal.h")
#include "org/allbinary/game/multiplayer/layer/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/game/multiplayer/layer/BasicDecimal.h")
#include "org/allbinary/game/multiplayer/layer/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/game/physics/velocity/BasicDecimal.h")
#include "org/allbinary/game/physics/velocity/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/game/physics/velocity/BasicDecimal.h")
#include "org/allbinary/game/physics/velocity/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/game/physics/velocity/BasicDecimal.h")
#include "org/allbinary/game/physics/velocity/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/graphics/BasicDecimal.h")
#include "org/allbinary/graphics/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/graphics/color/BasicDecimal.h")
#include "org/allbinary/graphics/color/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/image/opengles/BasicDecimal.h")
#include "org/allbinary/image/opengles/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/logic/string/BasicDecimal.h")
#include "org/allbinary/logic/string/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/logic/math/BasicDecimal.h")
#include "org/allbinary/logic/math/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/logic/string/BasicDecimal.h")
#include "org/allbinary/logic/string/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/math/BasicDecimal.h")
#include "org/allbinary/math/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/media/BasicDecimal.h")
#include "org/allbinary/media/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/util/BasicDecimal.h")
#include "org/allbinary/util/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/util/BasicDecimal.h")
#include "org/allbinary/util/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/view/BasicDecimal.h")
#include "org/allbinary/view/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/view/BasicDecimal.h")
#include "org/allbinary/view/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/animation/text/BasicDecimal.h")
#include "org/allbinary/animation/text/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/graphics/color/BasicDecimal.h")
#include "org/allbinary/graphics/color/BasicDecimal.h"
#endif
#if __has_include("GDQuestUI/BasicDecimal.h")
#include "GDQuestUI/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/logic/math/BasicDecimal.h")
#include "org/allbinary/logic/math/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/game/layer/BasicDecimal.h")
#include "org/allbinary/game/layer/BasicDecimal.h"
#endif
#if __has_include("javax/microedition/khronos/opengles/BasicDecimal.h")
#include "javax/microedition/khronos/opengles/BasicDecimal.h"
#endif
#if __has_include("javax/microedition/lcdui/BasicDecimal.h")
#include "javax/microedition/lcdui/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/BasicDecimal.h")
#include "org/allbinary/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/game/canvas/BasicDecimal.h")
#include "org/allbinary/game/canvas/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/game/canvas/BasicDecimal.h")
#include "org/allbinary/game/canvas/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/game/canvas/BasicDecimal.h")
#include "org/allbinary/game/canvas/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/game/canvas/BasicDecimal.h")
#include "org/allbinary/game/canvas/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/game/canvas/BasicDecimal.h")
#include "org/allbinary/game/canvas/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/game/canvas/BasicDecimal.h")
#include "org/allbinary/game/canvas/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/game/canvas/BasicDecimal.h")
#include "org/allbinary/game/canvas/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/game/canvas/BasicDecimal.h")
#include "org/allbinary/game/canvas/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/game/canvas/BasicDecimal.h")
#include "org/allbinary/game/canvas/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/game/canvas/BasicDecimal.h")
#include "org/allbinary/game/canvas/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/game/canvas/BasicDecimal.h")
#include "org/allbinary/game/canvas/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/game/canvas/BasicDecimal.h")
#include "org/allbinary/game/canvas/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/game/canvas/BasicDecimal.h")
#include "org/allbinary/game/canvas/BasicDecimal.h"
#endif
#if __has_include("javax/microedition/lcdui/BasicDecimal.h")
#include "javax/microedition/lcdui/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/animation/BasicDecimal.h")
#include "org/allbinary/animation/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/animation/BasicDecimal.h")
#include "org/allbinary/animation/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/animation/BasicDecimal.h")
#include "org/allbinary/animation/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/animation/BasicDecimal.h")
#include "org/allbinary/animation/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/animation/BasicDecimal.h")
#include "org/allbinary/animation/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/animation/BasicDecimal.h")
#include "org/allbinary/animation/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/animation/BasicDecimal.h")
#include "org/allbinary/animation/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/animation/BasicDecimal.h")
#include "org/allbinary/animation/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/animation/text/BasicDecimal.h")
#include "org/allbinary/animation/text/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/animation/text/BasicDecimal.h")
#include "org/allbinary/animation/text/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/canvas/BasicDecimal.h")
#include "org/allbinary/canvas/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/game/combat/BasicDecimal.h")
#include "org/allbinary/game/combat/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/game/combat/damage/BasicDecimal.h")
#include "org/allbinary/game/combat/damage/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/game/combat/destroy/BasicDecimal.h")
#include "org/allbinary/game/combat/destroy/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/game/layout/BasicDecimal.h")
#include "org/allbinary/game/layout/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/game/layout/BasicDecimal.h")
#include "org/allbinary/game/layout/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/game/identification/BasicDecimal.h")
#include "org/allbinary/game/identification/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/game/multiplayer/layer/BasicDecimal.h")
#include "org/allbinary/game/multiplayer/layer/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/game/multiplayer/layer/BasicDecimal.h")
#include "org/allbinary/game/multiplayer/layer/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/game/physics/velocity/BasicDecimal.h")
#include "org/allbinary/game/physics/velocity/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/game/physics/velocity/BasicDecimal.h")
#include "org/allbinary/game/physics/velocity/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/game/physics/velocity/BasicDecimal.h")
#include "org/allbinary/game/physics/velocity/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/graphics/BasicDecimal.h")
#include "org/allbinary/graphics/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/graphics/color/BasicDecimal.h")
#include "org/allbinary/graphics/color/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/image/opengles/BasicDecimal.h")
#include "org/allbinary/image/opengles/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/logic/string/BasicDecimal.h")
#include "org/allbinary/logic/string/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/logic/math/BasicDecimal.h")
#include "org/allbinary/logic/math/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/logic/string/BasicDecimal.h")
#include "org/allbinary/logic/string/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/math/BasicDecimal.h")
#include "org/allbinary/math/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/media/BasicDecimal.h")
#include "org/allbinary/media/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/util/BasicDecimal.h")
#include "org/allbinary/util/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/util/BasicDecimal.h")
#include "org/allbinary/util/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/view/BasicDecimal.h")
#include "org/allbinary/view/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/view/BasicDecimal.h")
#include "org/allbinary/view/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/animation/text/BasicDecimal.h")
#include "org/allbinary/animation/text/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/graphics/color/BasicDecimal.h")
#include "org/allbinary/graphics/color/BasicDecimal.h"
#endif
#if __has_include("GDQuestUI/BasicDecimal.h")
#include "GDQuestUI/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/logic/math/BasicDecimal.h")
#include "org/allbinary/logic/math/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/game/layer/BasicDecimal.h")
#include "org/allbinary/game/layer/BasicDecimal.h"
#endif
#if __has_include("javax/microedition/khronos/opengles/BasicDecimal.h")
#include "javax/microedition/khronos/opengles/BasicDecimal.h"
#endif
#if __has_include("javax/microedition/lcdui/BasicDecimal.h")
#include "javax/microedition/lcdui/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/BasicDecimal.h")
#include "org/allbinary/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/game/canvas/BasicDecimal.h")
#include "org/allbinary/game/canvas/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/game/canvas/BasicDecimal.h")
#include "org/allbinary/game/canvas/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/game/canvas/BasicDecimal.h")
#include "org/allbinary/game/canvas/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/game/canvas/BasicDecimal.h")
#include "org/allbinary/game/canvas/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/game/canvas/BasicDecimal.h")
#include "org/allbinary/game/canvas/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/game/canvas/BasicDecimal.h")
#include "org/allbinary/game/canvas/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/game/canvas/BasicDecimal.h")
#include "org/allbinary/game/canvas/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/game/canvas/BasicDecimal.h")
#include "org/allbinary/game/canvas/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/game/canvas/BasicDecimal.h")
#include "org/allbinary/game/canvas/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/game/canvas/BasicDecimal.h")
#include "org/allbinary/game/canvas/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/game/canvas/BasicDecimal.h")
#include "org/allbinary/game/canvas/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/game/canvas/BasicDecimal.h")
#include "org/allbinary/game/canvas/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/game/canvas/BasicDecimal.h")
#include "org/allbinary/game/canvas/BasicDecimal.h"
#endif
#if __has_include("javax/microedition/lcdui/BasicDecimal.h")
#include "javax/microedition/lcdui/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/animation/BasicDecimal.h")
#include "org/allbinary/animation/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/animation/BasicDecimal.h")
#include "org/allbinary/animation/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/animation/BasicDecimal.h")
#include "org/allbinary/animation/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/animation/BasicDecimal.h")
#include "org/allbinary/animation/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/animation/BasicDecimal.h")
#include "org/allbinary/animation/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/animation/BasicDecimal.h")
#include "org/allbinary/animation/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/animation/BasicDecimal.h")
#include "org/allbinary/animation/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/animation/BasicDecimal.h")
#include "org/allbinary/animation/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/animation/text/BasicDecimal.h")
#include "org/allbinary/animation/text/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/animation/text/BasicDecimal.h")
#include "org/allbinary/animation/text/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/canvas/BasicDecimal.h")
#include "org/allbinary/canvas/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/game/combat/BasicDecimal.h")
#include "org/allbinary/game/combat/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/game/combat/damage/BasicDecimal.h")
#include "org/allbinary/game/combat/damage/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/game/combat/destroy/BasicDecimal.h")
#include "org/allbinary/game/combat/destroy/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/game/layout/BasicDecimal.h")
#include "org/allbinary/game/layout/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/game/layout/BasicDecimal.h")
#include "org/allbinary/game/layout/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/game/identification/BasicDecimal.h")
#include "org/allbinary/game/identification/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/game/multiplayer/layer/BasicDecimal.h")
#include "org/allbinary/game/multiplayer/layer/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/game/multiplayer/layer/BasicDecimal.h")
#include "org/allbinary/game/multiplayer/layer/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/game/physics/velocity/BasicDecimal.h")
#include "org/allbinary/game/physics/velocity/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/game/physics/velocity/BasicDecimal.h")
#include "org/allbinary/game/physics/velocity/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/game/physics/velocity/BasicDecimal.h")
#include "org/allbinary/game/physics/velocity/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/graphics/BasicDecimal.h")
#include "org/allbinary/graphics/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/graphics/color/BasicDecimal.h")
#include "org/allbinary/graphics/color/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/image/opengles/BasicDecimal.h")
#include "org/allbinary/image/opengles/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/logic/string/BasicDecimal.h")
#include "org/allbinary/logic/string/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/logic/math/BasicDecimal.h")
#include "org/allbinary/logic/math/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/logic/string/BasicDecimal.h")
#include "org/allbinary/logic/string/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/math/BasicDecimal.h")
#include "org/allbinary/math/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/media/BasicDecimal.h")
#include "org/allbinary/media/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/util/BasicDecimal.h")
#include "org/allbinary/util/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/util/BasicDecimal.h")
#include "org/allbinary/util/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/view/BasicDecimal.h")
#include "org/allbinary/view/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/view/BasicDecimal.h")
#include "org/allbinary/view/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/animation/text/BasicDecimal.h")
#include "org/allbinary/animation/text/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/graphics/color/BasicDecimal.h")
#include "org/allbinary/graphics/color/BasicDecimal.h"
#endif
#if __has_include("GDQuestUI/BasicDecimal.h")
#include "GDQuestUI/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/logic/math/BasicDecimal.h")
#include "org/allbinary/logic/math/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/game/layer/BasicDecimal.h")
#include "org/allbinary/game/layer/BasicDecimal.h"
#endif
#if __has_include("javax/microedition/khronos/opengles/BasicDecimal.h")
#include "javax/microedition/khronos/opengles/BasicDecimal.h"
#endif
#if __has_include("javax/microedition/lcdui/BasicDecimal.h")
#include "javax/microedition/lcdui/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/BasicDecimal.h")
#include "org/allbinary/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/game/canvas/BasicDecimal.h")
#include "org/allbinary/game/canvas/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/game/canvas/BasicDecimal.h")
#include "org/allbinary/game/canvas/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/game/canvas/BasicDecimal.h")
#include "org/allbinary/game/canvas/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/game/canvas/BasicDecimal.h")
#include "org/allbinary/game/canvas/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/game/canvas/BasicDecimal.h")
#include "org/allbinary/game/canvas/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/game/canvas/BasicDecimal.h")
#include "org/allbinary/game/canvas/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/game/canvas/BasicDecimal.h")
#include "org/allbinary/game/canvas/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/game/canvas/BasicDecimal.h")
#include "org/allbinary/game/canvas/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/game/canvas/BasicDecimal.h")
#include "org/allbinary/game/canvas/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/game/canvas/BasicDecimal.h")
#include "org/allbinary/game/canvas/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/game/canvas/BasicDecimal.h")
#include "org/allbinary/game/canvas/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/game/canvas/BasicDecimal.h")
#include "org/allbinary/game/canvas/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/game/canvas/BasicDecimal.h")
#include "org/allbinary/game/canvas/BasicDecimal.h"
#endif
#if __has_include("javax/microedition/lcdui/BasicDecimal.h")
#include "javax/microedition/lcdui/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/animation/BasicDecimal.h")
#include "org/allbinary/animation/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/animation/BasicDecimal.h")
#include "org/allbinary/animation/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/animation/BasicDecimal.h")
#include "org/allbinary/animation/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/animation/BasicDecimal.h")
#include "org/allbinary/animation/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/animation/BasicDecimal.h")
#include "org/allbinary/animation/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/animation/BasicDecimal.h")
#include "org/allbinary/animation/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/animation/BasicDecimal.h")
#include "org/allbinary/animation/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/animation/BasicDecimal.h")
#include "org/allbinary/animation/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/animation/text/BasicDecimal.h")
#include "org/allbinary/animation/text/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/animation/text/BasicDecimal.h")
#include "org/allbinary/animation/text/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/canvas/BasicDecimal.h")
#include "org/allbinary/canvas/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/game/combat/BasicDecimal.h")
#include "org/allbinary/game/combat/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/game/combat/damage/BasicDecimal.h")
#include "org/allbinary/game/combat/damage/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/game/combat/destroy/BasicDecimal.h")
#include "org/allbinary/game/combat/destroy/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/game/layout/BasicDecimal.h")
#include "org/allbinary/game/layout/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/game/layout/BasicDecimal.h")
#include "org/allbinary/game/layout/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/game/identification/BasicDecimal.h")
#include "org/allbinary/game/identification/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/game/multiplayer/layer/BasicDecimal.h")
#include "org/allbinary/game/multiplayer/layer/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/game/multiplayer/layer/BasicDecimal.h")
#include "org/allbinary/game/multiplayer/layer/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/game/physics/velocity/BasicDecimal.h")
#include "org/allbinary/game/physics/velocity/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/game/physics/velocity/BasicDecimal.h")
#include "org/allbinary/game/physics/velocity/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/game/physics/velocity/BasicDecimal.h")
#include "org/allbinary/game/physics/velocity/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/graphics/BasicDecimal.h")
#include "org/allbinary/graphics/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/graphics/color/BasicDecimal.h")
#include "org/allbinary/graphics/color/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/image/opengles/BasicDecimal.h")
#include "org/allbinary/image/opengles/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/logic/string/BasicDecimal.h")
#include "org/allbinary/logic/string/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/logic/math/BasicDecimal.h")
#include "org/allbinary/logic/math/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/logic/string/BasicDecimal.h")
#include "org/allbinary/logic/string/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/math/BasicDecimal.h")
#include "org/allbinary/math/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/media/BasicDecimal.h")
#include "org/allbinary/media/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/util/BasicDecimal.h")
#include "org/allbinary/util/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/util/BasicDecimal.h")
#include "org/allbinary/util/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/view/BasicDecimal.h")
#include "org/allbinary/view/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/view/BasicDecimal.h")
#include "org/allbinary/view/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/animation/text/BasicDecimal.h")
#include "org/allbinary/animation/text/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/graphics/color/BasicDecimal.h")
#include "org/allbinary/graphics/color/BasicDecimal.h"
#endif
#if __has_include("GDQuestUI/BasicDecimal.h")
#include "GDQuestUI/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/logic/math/BasicDecimal.h")
#include "org/allbinary/logic/math/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/logic/math/ScaleFactorFactory.h")
#include "org/allbinary/logic/math/ScaleFactorFactory.h"
#endif
#if __has_include("org/allbinary/game/layer/BasicDecimal.h")
#include "org/allbinary/game/layer/BasicDecimal.h"
#endif
#if __has_include("javax/microedition/khronos/opengles/BasicDecimal.h")
#include "javax/microedition/khronos/opengles/BasicDecimal.h"
#endif
#if __has_include("javax/microedition/lcdui/BasicDecimal.h")
#include "javax/microedition/lcdui/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/BasicDecimal.h")
#include "org/allbinary/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/game/canvas/BasicDecimal.h")
#include "org/allbinary/game/canvas/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/game/canvas/BasicDecimal.h")
#include "org/allbinary/game/canvas/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/game/canvas/BasicDecimal.h")
#include "org/allbinary/game/canvas/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/game/canvas/BasicDecimal.h")
#include "org/allbinary/game/canvas/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/game/canvas/BasicDecimal.h")
#include "org/allbinary/game/canvas/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/game/canvas/BasicDecimal.h")
#include "org/allbinary/game/canvas/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/game/canvas/BasicDecimal.h")
#include "org/allbinary/game/canvas/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/game/canvas/BasicDecimal.h")
#include "org/allbinary/game/canvas/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/game/canvas/BasicDecimal.h")
#include "org/allbinary/game/canvas/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/game/canvas/BasicDecimal.h")
#include "org/allbinary/game/canvas/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/game/canvas/BasicDecimal.h")
#include "org/allbinary/game/canvas/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/game/canvas/BasicDecimal.h")
#include "org/allbinary/game/canvas/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/game/canvas/BasicDecimal.h")
#include "org/allbinary/game/canvas/BasicDecimal.h"
#endif
#if __has_include("javax/microedition/lcdui/BasicDecimal.h")
#include "javax/microedition/lcdui/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/animation/BasicDecimal.h")
#include "org/allbinary/animation/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/animation/BasicDecimal.h")
#include "org/allbinary/animation/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/animation/BasicDecimal.h")
#include "org/allbinary/animation/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/animation/BasicDecimal.h")
#include "org/allbinary/animation/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/animation/BasicDecimal.h")
#include "org/allbinary/animation/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/animation/BasicDecimal.h")
#include "org/allbinary/animation/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/animation/BasicDecimal.h")
#include "org/allbinary/animation/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/animation/BasicDecimal.h")
#include "org/allbinary/animation/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/animation/text/BasicDecimal.h")
#include "org/allbinary/animation/text/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/animation/text/BasicDecimal.h")
#include "org/allbinary/animation/text/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/canvas/BasicDecimal.h")
#include "org/allbinary/canvas/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/game/combat/BasicDecimal.h")
#include "org/allbinary/game/combat/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/game/combat/damage/BasicDecimal.h")
#include "org/allbinary/game/combat/damage/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/game/combat/destroy/BasicDecimal.h")
#include "org/allbinary/game/combat/destroy/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/game/layout/BasicDecimal.h")
#include "org/allbinary/game/layout/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/game/layout/BasicDecimal.h")
#include "org/allbinary/game/layout/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/game/identification/BasicDecimal.h")
#include "org/allbinary/game/identification/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/game/multiplayer/layer/BasicDecimal.h")
#include "org/allbinary/game/multiplayer/layer/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/game/multiplayer/layer/BasicDecimal.h")
#include "org/allbinary/game/multiplayer/layer/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/game/physics/velocity/BasicDecimal.h")
#include "org/allbinary/game/physics/velocity/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/game/physics/velocity/BasicDecimal.h")
#include "org/allbinary/game/physics/velocity/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/game/physics/velocity/BasicDecimal.h")
#include "org/allbinary/game/physics/velocity/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/graphics/BasicDecimal.h")
#include "org/allbinary/graphics/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/graphics/color/BasicDecimal.h")
#include "org/allbinary/graphics/color/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/image/opengles/BasicDecimal.h")
#include "org/allbinary/image/opengles/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/logic/string/BasicDecimal.h")
#include "org/allbinary/logic/string/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/logic/math/BasicDecimal.h")
#include "org/allbinary/logic/math/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/logic/string/BasicDecimal.h")
#include "org/allbinary/logic/string/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/math/BasicDecimal.h")
#include "org/allbinary/math/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/media/BasicDecimal.h")
#include "org/allbinary/media/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/util/BasicDecimal.h")
#include "org/allbinary/util/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/util/BasicDecimal.h")
#include "org/allbinary/util/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/view/BasicDecimal.h")
#include "org/allbinary/view/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/view/BasicDecimal.h")
#include "org/allbinary/view/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/animation/text/BasicDecimal.h")
#include "org/allbinary/animation/text/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/graphics/color/BasicDecimal.h")
#include "org/allbinary/graphics/color/BasicDecimal.h"
#endif
#if __has_include("GDQuestUI/BasicDecimal.h")
#include "GDQuestUI/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/logic/math/BasicDecimal.h")
#include "org/allbinary/logic/math/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/game/physics/velocity/VelocityProperties.h")
#include "org/allbinary/game/physics/velocity/VelocityProperties.h"
#endif
#if __has_include("org/allbinary/game/layer/BasicDecimal.h")
#include "org/allbinary/game/layer/BasicDecimal.h"
#endif
#if __has_include("javax/microedition/khronos/opengles/BasicDecimal.h")
#include "javax/microedition/khronos/opengles/BasicDecimal.h"
#endif
#if __has_include("javax/microedition/lcdui/BasicDecimal.h")
#include "javax/microedition/lcdui/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/BasicDecimal.h")
#include "org/allbinary/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/game/canvas/BasicDecimal.h")
#include "org/allbinary/game/canvas/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/game/canvas/BasicDecimal.h")
#include "org/allbinary/game/canvas/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/game/canvas/BasicDecimal.h")
#include "org/allbinary/game/canvas/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/game/canvas/BasicDecimal.h")
#include "org/allbinary/game/canvas/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/game/canvas/BasicDecimal.h")
#include "org/allbinary/game/canvas/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/game/canvas/BasicDecimal.h")
#include "org/allbinary/game/canvas/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/game/canvas/BasicDecimal.h")
#include "org/allbinary/game/canvas/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/game/canvas/BasicDecimal.h")
#include "org/allbinary/game/canvas/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/game/canvas/BasicDecimal.h")
#include "org/allbinary/game/canvas/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/game/canvas/BasicDecimal.h")
#include "org/allbinary/game/canvas/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/game/canvas/BasicDecimal.h")
#include "org/allbinary/game/canvas/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/game/canvas/BasicDecimal.h")
#include "org/allbinary/game/canvas/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/game/canvas/BasicDecimal.h")
#include "org/allbinary/game/canvas/BasicDecimal.h"
#endif
#if __has_include("javax/microedition/lcdui/BasicDecimal.h")
#include "javax/microedition/lcdui/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/animation/BasicDecimal.h")
#include "org/allbinary/animation/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/animation/BasicDecimal.h")
#include "org/allbinary/animation/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/animation/BasicDecimal.h")
#include "org/allbinary/animation/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/animation/BasicDecimal.h")
#include "org/allbinary/animation/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/animation/BasicDecimal.h")
#include "org/allbinary/animation/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/animation/BasicDecimal.h")
#include "org/allbinary/animation/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/animation/BasicDecimal.h")
#include "org/allbinary/animation/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/animation/BasicDecimal.h")
#include "org/allbinary/animation/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/animation/text/BasicDecimal.h")
#include "org/allbinary/animation/text/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/animation/text/BasicDecimal.h")
#include "org/allbinary/animation/text/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/canvas/BasicDecimal.h")
#include "org/allbinary/canvas/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/game/combat/BasicDecimal.h")
#include "org/allbinary/game/combat/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/game/combat/damage/BasicDecimal.h")
#include "org/allbinary/game/combat/damage/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/game/combat/destroy/BasicDecimal.h")
#include "org/allbinary/game/combat/destroy/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/game/layout/BasicDecimal.h")
#include "org/allbinary/game/layout/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/game/layout/BasicDecimal.h")
#include "org/allbinary/game/layout/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/game/identification/BasicDecimal.h")
#include "org/allbinary/game/identification/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/game/multiplayer/layer/BasicDecimal.h")
#include "org/allbinary/game/multiplayer/layer/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/game/multiplayer/layer/BasicDecimal.h")
#include "org/allbinary/game/multiplayer/layer/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/game/physics/velocity/BasicDecimal.h")
#include "org/allbinary/game/physics/velocity/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/game/physics/velocity/BasicDecimal.h")
#include "org/allbinary/game/physics/velocity/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/game/physics/velocity/BasicDecimal.h")
#include "org/allbinary/game/physics/velocity/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/graphics/BasicDecimal.h")
#include "org/allbinary/graphics/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/graphics/color/BasicDecimal.h")
#include "org/allbinary/graphics/color/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/image/opengles/BasicDecimal.h")
#include "org/allbinary/image/opengles/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/logic/string/BasicDecimal.h")
#include "org/allbinary/logic/string/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/logic/math/BasicDecimal.h")
#include "org/allbinary/logic/math/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/logic/string/BasicDecimal.h")
#include "org/allbinary/logic/string/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/math/BasicDecimal.h")
#include "org/allbinary/math/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/media/BasicDecimal.h")
#include "org/allbinary/media/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/util/BasicDecimal.h")
#include "org/allbinary/util/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/util/BasicDecimal.h")
#include "org/allbinary/util/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/view/BasicDecimal.h")
#include "org/allbinary/view/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/view/BasicDecimal.h")
#include "org/allbinary/view/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/animation/text/BasicDecimal.h")
#include "org/allbinary/animation/text/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/graphics/color/BasicDecimal.h")
#include "org/allbinary/graphics/color/BasicDecimal.h"
#endif
#if __has_include("GDQuestUI/BasicDecimal.h")
#include "GDQuestUI/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/logic/math/BasicDecimal.h")
#include "org/allbinary/logic/math/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/game/physics/velocity/VelocityProperties.h")
#include "org/allbinary/game/physics/velocity/VelocityProperties.h"
#endif
#if __has_include("org/allbinary/game/layer/BasicDecimal.h")
#include "org/allbinary/game/layer/BasicDecimal.h"
#endif
#if __has_include("javax/microedition/khronos/opengles/BasicDecimal.h")
#include "javax/microedition/khronos/opengles/BasicDecimal.h"
#endif
#if __has_include("javax/microedition/lcdui/BasicDecimal.h")
#include "javax/microedition/lcdui/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/BasicDecimal.h")
#include "org/allbinary/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/game/canvas/BasicDecimal.h")
#include "org/allbinary/game/canvas/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/game/canvas/BasicDecimal.h")
#include "org/allbinary/game/canvas/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/game/canvas/BasicDecimal.h")
#include "org/allbinary/game/canvas/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/game/canvas/BasicDecimal.h")
#include "org/allbinary/game/canvas/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/game/canvas/BasicDecimal.h")
#include "org/allbinary/game/canvas/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/game/canvas/BasicDecimal.h")
#include "org/allbinary/game/canvas/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/game/canvas/BasicDecimal.h")
#include "org/allbinary/game/canvas/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/game/canvas/BasicDecimal.h")
#include "org/allbinary/game/canvas/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/game/canvas/BasicDecimal.h")
#include "org/allbinary/game/canvas/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/game/canvas/BasicDecimal.h")
#include "org/allbinary/game/canvas/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/game/canvas/BasicDecimal.h")
#include "org/allbinary/game/canvas/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/game/canvas/BasicDecimal.h")
#include "org/allbinary/game/canvas/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/game/canvas/BasicDecimal.h")
#include "org/allbinary/game/canvas/BasicDecimal.h"
#endif
#if __has_include("javax/microedition/lcdui/BasicDecimal.h")
#include "javax/microedition/lcdui/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/animation/BasicDecimal.h")
#include "org/allbinary/animation/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/animation/BasicDecimal.h")
#include "org/allbinary/animation/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/animation/BasicDecimal.h")
#include "org/allbinary/animation/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/animation/BasicDecimal.h")
#include "org/allbinary/animation/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/animation/BasicDecimal.h")
#include "org/allbinary/animation/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/animation/BasicDecimal.h")
#include "org/allbinary/animation/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/animation/BasicDecimal.h")
#include "org/allbinary/animation/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/animation/BasicDecimal.h")
#include "org/allbinary/animation/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/animation/text/BasicDecimal.h")
#include "org/allbinary/animation/text/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/animation/text/BasicDecimal.h")
#include "org/allbinary/animation/text/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/canvas/BasicDecimal.h")
#include "org/allbinary/canvas/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/game/combat/BasicDecimal.h")
#include "org/allbinary/game/combat/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/game/combat/damage/BasicDecimal.h")
#include "org/allbinary/game/combat/damage/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/game/combat/destroy/BasicDecimal.h")
#include "org/allbinary/game/combat/destroy/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/game/layout/BasicDecimal.h")
#include "org/allbinary/game/layout/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/game/layout/BasicDecimal.h")
#include "org/allbinary/game/layout/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/game/identification/BasicDecimal.h")
#include "org/allbinary/game/identification/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/game/multiplayer/layer/BasicDecimal.h")
#include "org/allbinary/game/multiplayer/layer/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/game/multiplayer/layer/BasicDecimal.h")
#include "org/allbinary/game/multiplayer/layer/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/game/physics/velocity/BasicDecimal.h")
#include "org/allbinary/game/physics/velocity/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/game/physics/velocity/BasicDecimal.h")
#include "org/allbinary/game/physics/velocity/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/game/physics/velocity/BasicDecimal.h")
#include "org/allbinary/game/physics/velocity/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/graphics/BasicDecimal.h")
#include "org/allbinary/graphics/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/graphics/color/BasicDecimal.h")
#include "org/allbinary/graphics/color/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/image/opengles/BasicDecimal.h")
#include "org/allbinary/image/opengles/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/logic/string/BasicDecimal.h")
#include "org/allbinary/logic/string/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/logic/math/BasicDecimal.h")
#include "org/allbinary/logic/math/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/logic/string/BasicDecimal.h")
#include "org/allbinary/logic/string/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/math/BasicDecimal.h")
#include "org/allbinary/math/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/media/BasicDecimal.h")
#include "org/allbinary/media/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/util/BasicDecimal.h")
#include "org/allbinary/util/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/util/BasicDecimal.h")
#include "org/allbinary/util/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/view/BasicDecimal.h")
#include "org/allbinary/view/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/view/BasicDecimal.h")
#include "org/allbinary/view/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/animation/text/BasicDecimal.h")
#include "org/allbinary/animation/text/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/graphics/color/BasicDecimal.h")
#include "org/allbinary/graphics/color/BasicDecimal.h"
#endif
#if __has_include("GDQuestUI/BasicDecimal.h")
#include "GDQuestUI/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/logic/math/BasicDecimal.h")
#include "org/allbinary/logic/math/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/game/layer/BasicDecimal.h")
#include "org/allbinary/game/layer/BasicDecimal.h"
#endif
#if __has_include("javax/microedition/khronos/opengles/BasicDecimal.h")
#include "javax/microedition/khronos/opengles/BasicDecimal.h"
#endif
#if __has_include("javax/microedition/lcdui/BasicDecimal.h")
#include "javax/microedition/lcdui/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/BasicDecimal.h")
#include "org/allbinary/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/game/canvas/BasicDecimal.h")
#include "org/allbinary/game/canvas/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/game/canvas/BasicDecimal.h")
#include "org/allbinary/game/canvas/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/game/canvas/BasicDecimal.h")
#include "org/allbinary/game/canvas/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/game/canvas/BasicDecimal.h")
#include "org/allbinary/game/canvas/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/game/canvas/BasicDecimal.h")
#include "org/allbinary/game/canvas/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/game/canvas/BasicDecimal.h")
#include "org/allbinary/game/canvas/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/game/canvas/BasicDecimal.h")
#include "org/allbinary/game/canvas/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/game/canvas/BasicDecimal.h")
#include "org/allbinary/game/canvas/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/game/canvas/BasicDecimal.h")
#include "org/allbinary/game/canvas/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/game/canvas/BasicDecimal.h")
#include "org/allbinary/game/canvas/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/game/canvas/BasicDecimal.h")
#include "org/allbinary/game/canvas/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/game/canvas/BasicDecimal.h")
#include "org/allbinary/game/canvas/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/game/canvas/BasicDecimal.h")
#include "org/allbinary/game/canvas/BasicDecimal.h"
#endif
#if __has_include("javax/microedition/lcdui/BasicDecimal.h")
#include "javax/microedition/lcdui/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/animation/BasicDecimal.h")
#include "org/allbinary/animation/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/animation/BasicDecimal.h")
#include "org/allbinary/animation/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/animation/BasicDecimal.h")
#include "org/allbinary/animation/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/animation/BasicDecimal.h")
#include "org/allbinary/animation/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/animation/BasicDecimal.h")
#include "org/allbinary/animation/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/animation/BasicDecimal.h")
#include "org/allbinary/animation/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/animation/BasicDecimal.h")
#include "org/allbinary/animation/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/animation/BasicDecimal.h")
#include "org/allbinary/animation/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/animation/text/BasicDecimal.h")
#include "org/allbinary/animation/text/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/animation/text/BasicDecimal.h")
#include "org/allbinary/animation/text/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/canvas/BasicDecimal.h")
#include "org/allbinary/canvas/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/game/combat/BasicDecimal.h")
#include "org/allbinary/game/combat/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/game/combat/damage/BasicDecimal.h")
#include "org/allbinary/game/combat/damage/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/game/combat/destroy/BasicDecimal.h")
#include "org/allbinary/game/combat/destroy/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/game/layout/BasicDecimal.h")
#include "org/allbinary/game/layout/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/game/layout/BasicDecimal.h")
#include "org/allbinary/game/layout/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/game/identification/BasicDecimal.h")
#include "org/allbinary/game/identification/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/game/multiplayer/layer/BasicDecimal.h")
#include "org/allbinary/game/multiplayer/layer/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/game/multiplayer/layer/BasicDecimal.h")
#include "org/allbinary/game/multiplayer/layer/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/game/physics/velocity/BasicDecimal.h")
#include "org/allbinary/game/physics/velocity/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/game/physics/velocity/BasicDecimal.h")
#include "org/allbinary/game/physics/velocity/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/game/physics/velocity/BasicDecimal.h")
#include "org/allbinary/game/physics/velocity/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/graphics/BasicDecimal.h")
#include "org/allbinary/graphics/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/graphics/color/BasicDecimal.h")
#include "org/allbinary/graphics/color/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/image/opengles/BasicDecimal.h")
#include "org/allbinary/image/opengles/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/logic/string/BasicDecimal.h")
#include "org/allbinary/logic/string/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/logic/math/BasicDecimal.h")
#include "org/allbinary/logic/math/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/logic/string/BasicDecimal.h")
#include "org/allbinary/logic/string/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/math/BasicDecimal.h")
#include "org/allbinary/math/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/media/BasicDecimal.h")
#include "org/allbinary/media/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/util/BasicDecimal.h")
#include "org/allbinary/util/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/util/BasicDecimal.h")
#include "org/allbinary/util/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/view/BasicDecimal.h")
#include "org/allbinary/view/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/view/BasicDecimal.h")
#include "org/allbinary/view/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/animation/text/BasicDecimal.h")
#include "org/allbinary/animation/text/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/graphics/color/BasicDecimal.h")
#include "org/allbinary/graphics/color/BasicDecimal.h"
#endif
#if __has_include("GDQuestUI/BasicDecimal.h")
#include "GDQuestUI/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/logic/math/BasicDecimal.h")
#include "org/allbinary/logic/math/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/animation/IndexedAnimation.h")
#include "org/allbinary/animation/IndexedAnimation.h"
#endif
#if __has_include("org/allbinary/graphics/color/BasicColorFactory.h")
#include "org/allbinary/graphics/color/BasicColorFactory.h"
#endif
#if __has_include("org/allbinary/animation/IndexedAnimation.h")
#include "org/allbinary/animation/IndexedAnimation.h"
#endif
#if __has_include("org/allbinary/animation/IndexedAnimation.h")
#include "org/allbinary/animation/IndexedAnimation.h"
#endif
#if __has_include("org/allbinary/animation/IndexedAnimation.h")
#include "org/allbinary/animation/IndexedAnimation.h"
#endif
#if __has_include("org/allbinary/animation/IndexedAnimation.h")
#include "org/allbinary/animation/IndexedAnimation.h"
#endif
#if __has_include("org/allbinary/animation/IndexedAnimation.h")
#include "org/allbinary/animation/IndexedAnimation.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDFlashTransition.h")
#include "org/allbinary/game/canvas/GDFlashTransition.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDGamepadTester.h")
#include "org/allbinary/game/canvas/GDGamepadTester.h"
#endif
#if __has_include("org/allbinary/animation/IndexedAnimation.h")
#include "org/allbinary/animation/IndexedAnimation.h"
#endif
#if __has_include("org/allbinary/animation/IndexedAnimation.h")
#include "org/allbinary/animation/IndexedAnimation.h"
#endif
#if __has_include("org/allbinary/animation/IndexedAnimation.h")
#include "org/allbinary/animation/IndexedAnimation.h"
#endif
#if __has_include("org/allbinary/animation/IndexedAnimation.h")
#include "org/allbinary/animation/IndexedAnimation.h"
#endif
#if __has_include("org/allbinary/graphics/color/BasicColorFactory.h")
#include "org/allbinary/graphics/color/BasicColorFactory.h"
#endif
#if __has_include("org/allbinary/game/layer/Image.h")
#include "org/allbinary/game/layer/Image.h"
#endif
#if __has_include("javax/microedition/khronos/opengles/Image.h")
#include "javax/microedition/khronos/opengles/Image.h"
#endif
#if __has_include("javax/microedition/lcdui/Image.h")
#include "javax/microedition/lcdui/Image.h"
#endif
#if __has_include("org/allbinary/Image.h")
#include "org/allbinary/Image.h"
#endif
#if __has_include("org/allbinary/game/canvas/Image.h")
#include "org/allbinary/game/canvas/Image.h"
#endif
#if __has_include("org/allbinary/game/canvas/Image.h")
#include "org/allbinary/game/canvas/Image.h"
#endif
#if __has_include("org/allbinary/game/canvas/Image.h")
#include "org/allbinary/game/canvas/Image.h"
#endif
#if __has_include("org/allbinary/game/canvas/Image.h")
#include "org/allbinary/game/canvas/Image.h"
#endif
#if __has_include("org/allbinary/game/canvas/Image.h")
#include "org/allbinary/game/canvas/Image.h"
#endif
#if __has_include("org/allbinary/game/canvas/Image.h")
#include "org/allbinary/game/canvas/Image.h"
#endif
#if __has_include("org/allbinary/game/canvas/Image.h")
#include "org/allbinary/game/canvas/Image.h"
#endif
#if __has_include("org/allbinary/game/canvas/Image.h")
#include "org/allbinary/game/canvas/Image.h"
#endif
#if __has_include("org/allbinary/game/canvas/Image.h")
#include "org/allbinary/game/canvas/Image.h"
#endif
#if __has_include("org/allbinary/game/canvas/Image.h")
#include "org/allbinary/game/canvas/Image.h"
#endif
#if __has_include("org/allbinary/game/canvas/Image.h")
#include "org/allbinary/game/canvas/Image.h"
#endif
#if __has_include("org/allbinary/game/canvas/Image.h")
#include "org/allbinary/game/canvas/Image.h"
#endif
#if __has_include("org/allbinary/game/canvas/Image.h")
#include "org/allbinary/game/canvas/Image.h"
#endif
#if __has_include("javax/microedition/lcdui/Image.h")
#include "javax/microedition/lcdui/Image.h"
#endif
#if __has_include("org/allbinary/animation/Image.h")
#include "org/allbinary/animation/Image.h"
#endif
#if __has_include("org/allbinary/animation/Image.h")
#include "org/allbinary/animation/Image.h"
#endif
#if __has_include("org/allbinary/animation/Image.h")
#include "org/allbinary/animation/Image.h"
#endif
#if __has_include("org/allbinary/animation/Image.h")
#include "org/allbinary/animation/Image.h"
#endif
#if __has_include("org/allbinary/animation/Image.h")
#include "org/allbinary/animation/Image.h"
#endif
#if __has_include("org/allbinary/animation/Image.h")
#include "org/allbinary/animation/Image.h"
#endif
#if __has_include("org/allbinary/animation/Image.h")
#include "org/allbinary/animation/Image.h"
#endif
#if __has_include("org/allbinary/animation/Image.h")
#include "org/allbinary/animation/Image.h"
#endif
#if __has_include("org/allbinary/animation/text/Image.h")
#include "org/allbinary/animation/text/Image.h"
#endif
#if __has_include("org/allbinary/animation/text/Image.h")
#include "org/allbinary/animation/text/Image.h"
#endif
#if __has_include("org/allbinary/canvas/Image.h")
#include "org/allbinary/canvas/Image.h"
#endif
#if __has_include("org/allbinary/game/combat/Image.h")
#include "org/allbinary/game/combat/Image.h"
#endif
#if __has_include("org/allbinary/game/combat/damage/Image.h")
#include "org/allbinary/game/combat/damage/Image.h"
#endif
#if __has_include("org/allbinary/game/combat/destroy/Image.h")
#include "org/allbinary/game/combat/destroy/Image.h"
#endif
#if __has_include("org/allbinary/game/layout/Image.h")
#include "org/allbinary/game/layout/Image.h"
#endif
#if __has_include("org/allbinary/game/layout/Image.h")
#include "org/allbinary/game/layout/Image.h"
#endif
#if __has_include("org/allbinary/game/identification/Image.h")
#include "org/allbinary/game/identification/Image.h"
#endif
#if __has_include("org/allbinary/game/multiplayer/layer/Image.h")
#include "org/allbinary/game/multiplayer/layer/Image.h"
#endif
#if __has_include("org/allbinary/game/multiplayer/layer/Image.h")
#include "org/allbinary/game/multiplayer/layer/Image.h"
#endif
#if __has_include("org/allbinary/game/physics/velocity/Image.h")
#include "org/allbinary/game/physics/velocity/Image.h"
#endif
#if __has_include("org/allbinary/game/physics/velocity/Image.h")
#include "org/allbinary/game/physics/velocity/Image.h"
#endif
#if __has_include("org/allbinary/game/physics/velocity/Image.h")
#include "org/allbinary/game/physics/velocity/Image.h"
#endif
#if __has_include("org/allbinary/graphics/Image.h")
#include "org/allbinary/graphics/Image.h"
#endif
#if __has_include("org/allbinary/graphics/color/Image.h")
#include "org/allbinary/graphics/color/Image.h"
#endif
#if __has_include("org/allbinary/image/opengles/Image.h")
#include "org/allbinary/image/opengles/Image.h"
#endif
#if __has_include("org/allbinary/logic/string/Image.h")
#include "org/allbinary/logic/string/Image.h"
#endif
#if __has_include("org/allbinary/logic/math/Image.h")
#include "org/allbinary/logic/math/Image.h"
#endif
#if __has_include("org/allbinary/logic/string/Image.h")
#include "org/allbinary/logic/string/Image.h"
#endif
#if __has_include("org/allbinary/math/Image.h")
#include "org/allbinary/math/Image.h"
#endif
#if __has_include("org/allbinary/media/Image.h")
#include "org/allbinary/media/Image.h"
#endif
#if __has_include("org/allbinary/util/Image.h")
#include "org/allbinary/util/Image.h"
#endif
#if __has_include("org/allbinary/util/Image.h")
#include "org/allbinary/util/Image.h"
#endif
#if __has_include("org/allbinary/view/Image.h")
#include "org/allbinary/view/Image.h"
#endif
#if __has_include("org/allbinary/view/Image.h")
#include "org/allbinary/view/Image.h"
#endif
#if __has_include("org/allbinary/animation/text/Image.h")
#include "org/allbinary/animation/text/Image.h"
#endif
#if __has_include("org/allbinary/graphics/color/Image.h")
#include "org/allbinary/graphics/color/Image.h"
#endif
#if __has_include("GDQuestUI/Image.h")
#include "GDQuestUI/Image.h"
#endif
#if __has_include("org/allbinary/game/layer/Image.h")
#include "org/allbinary/game/layer/Image.h"
#endif
#if __has_include("javax/microedition/khronos/opengles/Image.h")
#include "javax/microedition/khronos/opengles/Image.h"
#endif
#if __has_include("javax/microedition/lcdui/Image.h")
#include "javax/microedition/lcdui/Image.h"
#endif
#if __has_include("org/allbinary/Image.h")
#include "org/allbinary/Image.h"
#endif
#if __has_include("org/allbinary/game/canvas/Image.h")
#include "org/allbinary/game/canvas/Image.h"
#endif
#if __has_include("org/allbinary/game/canvas/Image.h")
#include "org/allbinary/game/canvas/Image.h"
#endif
#if __has_include("org/allbinary/game/canvas/Image.h")
#include "org/allbinary/game/canvas/Image.h"
#endif
#if __has_include("org/allbinary/game/canvas/Image.h")
#include "org/allbinary/game/canvas/Image.h"
#endif
#if __has_include("org/allbinary/game/canvas/Image.h")
#include "org/allbinary/game/canvas/Image.h"
#endif
#if __has_include("org/allbinary/game/canvas/Image.h")
#include "org/allbinary/game/canvas/Image.h"
#endif
#if __has_include("org/allbinary/game/canvas/Image.h")
#include "org/allbinary/game/canvas/Image.h"
#endif
#if __has_include("org/allbinary/game/canvas/Image.h")
#include "org/allbinary/game/canvas/Image.h"
#endif
#if __has_include("org/allbinary/game/canvas/Image.h")
#include "org/allbinary/game/canvas/Image.h"
#endif
#if __has_include("org/allbinary/game/canvas/Image.h")
#include "org/allbinary/game/canvas/Image.h"
#endif
#if __has_include("org/allbinary/game/canvas/Image.h")
#include "org/allbinary/game/canvas/Image.h"
#endif
#if __has_include("org/allbinary/game/canvas/Image.h")
#include "org/allbinary/game/canvas/Image.h"
#endif
#if __has_include("org/allbinary/game/canvas/Image.h")
#include "org/allbinary/game/canvas/Image.h"
#endif
#if __has_include("javax/microedition/lcdui/Image.h")
#include "javax/microedition/lcdui/Image.h"
#endif
#if __has_include("org/allbinary/animation/Image.h")
#include "org/allbinary/animation/Image.h"
#endif
#if __has_include("org/allbinary/animation/Image.h")
#include "org/allbinary/animation/Image.h"
#endif
#if __has_include("org/allbinary/animation/Image.h")
#include "org/allbinary/animation/Image.h"
#endif
#if __has_include("org/allbinary/animation/Image.h")
#include "org/allbinary/animation/Image.h"
#endif
#if __has_include("org/allbinary/animation/Image.h")
#include "org/allbinary/animation/Image.h"
#endif
#if __has_include("org/allbinary/animation/Image.h")
#include "org/allbinary/animation/Image.h"
#endif
#if __has_include("org/allbinary/animation/Image.h")
#include "org/allbinary/animation/Image.h"
#endif
#if __has_include("org/allbinary/animation/Image.h")
#include "org/allbinary/animation/Image.h"
#endif
#if __has_include("org/allbinary/animation/text/Image.h")
#include "org/allbinary/animation/text/Image.h"
#endif
#if __has_include("org/allbinary/animation/text/Image.h")
#include "org/allbinary/animation/text/Image.h"
#endif
#if __has_include("org/allbinary/canvas/Image.h")
#include "org/allbinary/canvas/Image.h"
#endif
#if __has_include("org/allbinary/game/combat/Image.h")
#include "org/allbinary/game/combat/Image.h"
#endif
#if __has_include("org/allbinary/game/combat/damage/Image.h")
#include "org/allbinary/game/combat/damage/Image.h"
#endif
#if __has_include("org/allbinary/game/combat/destroy/Image.h")
#include "org/allbinary/game/combat/destroy/Image.h"
#endif
#if __has_include("org/allbinary/game/layout/Image.h")
#include "org/allbinary/game/layout/Image.h"
#endif
#if __has_include("org/allbinary/game/layout/Image.h")
#include "org/allbinary/game/layout/Image.h"
#endif
#if __has_include("org/allbinary/game/identification/Image.h")
#include "org/allbinary/game/identification/Image.h"
#endif
#if __has_include("org/allbinary/game/multiplayer/layer/Image.h")
#include "org/allbinary/game/multiplayer/layer/Image.h"
#endif
#if __has_include("org/allbinary/game/multiplayer/layer/Image.h")
#include "org/allbinary/game/multiplayer/layer/Image.h"
#endif
#if __has_include("org/allbinary/game/physics/velocity/Image.h")
#include "org/allbinary/game/physics/velocity/Image.h"
#endif
#if __has_include("org/allbinary/game/physics/velocity/Image.h")
#include "org/allbinary/game/physics/velocity/Image.h"
#endif
#if __has_include("org/allbinary/game/physics/velocity/Image.h")
#include "org/allbinary/game/physics/velocity/Image.h"
#endif
#if __has_include("org/allbinary/graphics/Image.h")
#include "org/allbinary/graphics/Image.h"
#endif
#if __has_include("org/allbinary/graphics/color/Image.h")
#include "org/allbinary/graphics/color/Image.h"
#endif
#if __has_include("org/allbinary/image/opengles/Image.h")
#include "org/allbinary/image/opengles/Image.h"
#endif
#if __has_include("org/allbinary/logic/string/Image.h")
#include "org/allbinary/logic/string/Image.h"
#endif
#if __has_include("org/allbinary/logic/math/Image.h")
#include "org/allbinary/logic/math/Image.h"
#endif
#if __has_include("org/allbinary/logic/string/Image.h")
#include "org/allbinary/logic/string/Image.h"
#endif
#if __has_include("org/allbinary/math/Image.h")
#include "org/allbinary/math/Image.h"
#endif
#if __has_include("org/allbinary/media/Image.h")
#include "org/allbinary/media/Image.h"
#endif
#if __has_include("org/allbinary/util/Image.h")
#include "org/allbinary/util/Image.h"
#endif
#if __has_include("org/allbinary/util/Image.h")
#include "org/allbinary/util/Image.h"
#endif
#if __has_include("org/allbinary/view/Image.h")
#include "org/allbinary/view/Image.h"
#endif
#if __has_include("org/allbinary/view/Image.h")
#include "org/allbinary/view/Image.h"
#endif
#if __has_include("org/allbinary/animation/text/Image.h")
#include "org/allbinary/animation/text/Image.h"
#endif
#if __has_include("org/allbinary/graphics/color/Image.h")
#include "org/allbinary/graphics/color/Image.h"
#endif
#if __has_include("GDQuestUI/Image.h")
#include "GDQuestUI/Image.h"
#endif
#if __has_include("org/allbinary/animation/IndexedAnimation.h")
#include "org/allbinary/animation/IndexedAnimation.h"
#endif
#if __has_include("org/allbinary/game/layer/CollidableBaseBehavior.h")
#include "org/allbinary/game/layer/CollidableBaseBehavior.h"
#endif
#if __has_include("javax/microedition/khronos/opengles/CollidableBaseBehavior.h")
#include "javax/microedition/khronos/opengles/CollidableBaseBehavior.h"
#endif
#if __has_include("javax/microedition/lcdui/CollidableBaseBehavior.h")
#include "javax/microedition/lcdui/CollidableBaseBehavior.h"
#endif
#if __has_include("org/allbinary/CollidableBaseBehavior.h")
#include "org/allbinary/CollidableBaseBehavior.h"
#endif
#if __has_include("org/allbinary/game/canvas/CollidableBaseBehavior.h")
#include "org/allbinary/game/canvas/CollidableBaseBehavior.h"
#endif
#if __has_include("org/allbinary/game/canvas/CollidableBaseBehavior.h")
#include "org/allbinary/game/canvas/CollidableBaseBehavior.h"
#endif
#if __has_include("org/allbinary/game/canvas/CollidableBaseBehavior.h")
#include "org/allbinary/game/canvas/CollidableBaseBehavior.h"
#endif
#if __has_include("org/allbinary/game/canvas/CollidableBaseBehavior.h")
#include "org/allbinary/game/canvas/CollidableBaseBehavior.h"
#endif
#if __has_include("org/allbinary/game/canvas/CollidableBaseBehavior.h")
#include "org/allbinary/game/canvas/CollidableBaseBehavior.h"
#endif
#if __has_include("org/allbinary/game/canvas/CollidableBaseBehavior.h")
#include "org/allbinary/game/canvas/CollidableBaseBehavior.h"
#endif
#if __has_include("org/allbinary/game/canvas/CollidableBaseBehavior.h")
#include "org/allbinary/game/canvas/CollidableBaseBehavior.h"
#endif
#if __has_include("org/allbinary/game/canvas/CollidableBaseBehavior.h")
#include "org/allbinary/game/canvas/CollidableBaseBehavior.h"
#endif
#if __has_include("org/allbinary/game/canvas/CollidableBaseBehavior.h")
#include "org/allbinary/game/canvas/CollidableBaseBehavior.h"
#endif
#if __has_include("org/allbinary/game/canvas/CollidableBaseBehavior.h")
#include "org/allbinary/game/canvas/CollidableBaseBehavior.h"
#endif
#if __has_include("org/allbinary/game/canvas/CollidableBaseBehavior.h")
#include "org/allbinary/game/canvas/CollidableBaseBehavior.h"
#endif
#if __has_include("org/allbinary/game/canvas/CollidableBaseBehavior.h")
#include "org/allbinary/game/canvas/CollidableBaseBehavior.h"
#endif
#if __has_include("org/allbinary/game/canvas/CollidableBaseBehavior.h")
#include "org/allbinary/game/canvas/CollidableBaseBehavior.h"
#endif
#if __has_include("javax/microedition/lcdui/CollidableBaseBehavior.h")
#include "javax/microedition/lcdui/CollidableBaseBehavior.h"
#endif
#if __has_include("org/allbinary/animation/CollidableBaseBehavior.h")
#include "org/allbinary/animation/CollidableBaseBehavior.h"
#endif
#if __has_include("org/allbinary/animation/CollidableBaseBehavior.h")
#include "org/allbinary/animation/CollidableBaseBehavior.h"
#endif
#if __has_include("org/allbinary/animation/CollidableBaseBehavior.h")
#include "org/allbinary/animation/CollidableBaseBehavior.h"
#endif
#if __has_include("org/allbinary/animation/CollidableBaseBehavior.h")
#include "org/allbinary/animation/CollidableBaseBehavior.h"
#endif
#if __has_include("org/allbinary/animation/CollidableBaseBehavior.h")
#include "org/allbinary/animation/CollidableBaseBehavior.h"
#endif
#if __has_include("org/allbinary/animation/CollidableBaseBehavior.h")
#include "org/allbinary/animation/CollidableBaseBehavior.h"
#endif
#if __has_include("org/allbinary/animation/CollidableBaseBehavior.h")
#include "org/allbinary/animation/CollidableBaseBehavior.h"
#endif
#if __has_include("org/allbinary/animation/CollidableBaseBehavior.h")
#include "org/allbinary/animation/CollidableBaseBehavior.h"
#endif
#if __has_include("org/allbinary/animation/text/CollidableBaseBehavior.h")
#include "org/allbinary/animation/text/CollidableBaseBehavior.h"
#endif
#if __has_include("org/allbinary/animation/text/CollidableBaseBehavior.h")
#include "org/allbinary/animation/text/CollidableBaseBehavior.h"
#endif
#if __has_include("org/allbinary/canvas/CollidableBaseBehavior.h")
#include "org/allbinary/canvas/CollidableBaseBehavior.h"
#endif
#if __has_include("org/allbinary/game/combat/CollidableBaseBehavior.h")
#include "org/allbinary/game/combat/CollidableBaseBehavior.h"
#endif
#if __has_include("org/allbinary/game/combat/damage/CollidableBaseBehavior.h")
#include "org/allbinary/game/combat/damage/CollidableBaseBehavior.h"
#endif
#if __has_include("org/allbinary/game/combat/destroy/CollidableBaseBehavior.h")
#include "org/allbinary/game/combat/destroy/CollidableBaseBehavior.h"
#endif
#if __has_include("org/allbinary/game/layout/CollidableBaseBehavior.h")
#include "org/allbinary/game/layout/CollidableBaseBehavior.h"
#endif
#if __has_include("org/allbinary/game/layout/CollidableBaseBehavior.h")
#include "org/allbinary/game/layout/CollidableBaseBehavior.h"
#endif
#if __has_include("org/allbinary/game/identification/CollidableBaseBehavior.h")
#include "org/allbinary/game/identification/CollidableBaseBehavior.h"
#endif
#if __has_include("org/allbinary/game/multiplayer/layer/CollidableBaseBehavior.h")
#include "org/allbinary/game/multiplayer/layer/CollidableBaseBehavior.h"
#endif
#if __has_include("org/allbinary/game/multiplayer/layer/CollidableBaseBehavior.h")
#include "org/allbinary/game/multiplayer/layer/CollidableBaseBehavior.h"
#endif
#if __has_include("org/allbinary/game/physics/velocity/CollidableBaseBehavior.h")
#include "org/allbinary/game/physics/velocity/CollidableBaseBehavior.h"
#endif
#if __has_include("org/allbinary/game/physics/velocity/CollidableBaseBehavior.h")
#include "org/allbinary/game/physics/velocity/CollidableBaseBehavior.h"
#endif
#if __has_include("org/allbinary/game/physics/velocity/CollidableBaseBehavior.h")
#include "org/allbinary/game/physics/velocity/CollidableBaseBehavior.h"
#endif
#if __has_include("org/allbinary/graphics/CollidableBaseBehavior.h")
#include "org/allbinary/graphics/CollidableBaseBehavior.h"
#endif
#if __has_include("org/allbinary/graphics/color/CollidableBaseBehavior.h")
#include "org/allbinary/graphics/color/CollidableBaseBehavior.h"
#endif
#if __has_include("org/allbinary/image/opengles/CollidableBaseBehavior.h")
#include "org/allbinary/image/opengles/CollidableBaseBehavior.h"
#endif
#if __has_include("org/allbinary/logic/string/CollidableBaseBehavior.h")
#include "org/allbinary/logic/string/CollidableBaseBehavior.h"
#endif
#if __has_include("org/allbinary/logic/math/CollidableBaseBehavior.h")
#include "org/allbinary/logic/math/CollidableBaseBehavior.h"
#endif
#if __has_include("org/allbinary/logic/string/CollidableBaseBehavior.h")
#include "org/allbinary/logic/string/CollidableBaseBehavior.h"
#endif
#if __has_include("org/allbinary/math/CollidableBaseBehavior.h")
#include "org/allbinary/math/CollidableBaseBehavior.h"
#endif
#if __has_include("org/allbinary/media/CollidableBaseBehavior.h")
#include "org/allbinary/media/CollidableBaseBehavior.h"
#endif
#if __has_include("org/allbinary/util/CollidableBaseBehavior.h")
#include "org/allbinary/util/CollidableBaseBehavior.h"
#endif
#if __has_include("org/allbinary/util/CollidableBaseBehavior.h")
#include "org/allbinary/util/CollidableBaseBehavior.h"
#endif
#if __has_include("org/allbinary/view/CollidableBaseBehavior.h")
#include "org/allbinary/view/CollidableBaseBehavior.h"
#endif
#if __has_include("org/allbinary/view/CollidableBaseBehavior.h")
#include "org/allbinary/view/CollidableBaseBehavior.h"
#endif
#if __has_include("org/allbinary/animation/text/CollidableBaseBehavior.h")
#include "org/allbinary/animation/text/CollidableBaseBehavior.h"
#endif
#if __has_include("org/allbinary/graphics/color/CollidableBaseBehavior.h")
#include "org/allbinary/graphics/color/CollidableBaseBehavior.h"
#endif
#if __has_include("GDQuestUI/CollidableBaseBehavior.h")
#include "GDQuestUI/CollidableBaseBehavior.h"
#endif
#if __has_include("org/allbinary/game/collision/CollidableBaseBehavior.h")
#include "org/allbinary/game/collision/CollidableBaseBehavior.h"
#endif
#if __has_include("org/allbinary/animation/IndexedAnimation.h")
#include "org/allbinary/animation/IndexedAnimation.h"
#endif
#if __has_include("org/allbinary/animation/IndexedAnimation.h")
#include "org/allbinary/animation/IndexedAnimation.h"
#endif


    
    
    
    
    
    
static const char* GDGameLayer_HACK_ANIMATION_NAME = "ttack";
int32_t* GDGameLayer_NO_TILE_SURFACES;
static GDWorldImage** GDGameLayer_NO_WORLD_IMAGE;
static AnimationInterfaceFactoryInterface** GDGameLayer_SHARED_FRAME_FACTORY;
static GDParticleEmitter** GDGameLayer_NO_EMITTERS;
static constexpr int32_t GDGameLayer_MAX_ANDROID_SPRITE_EDGE = 2048;
JAVA_REFS_OF(GDGameLayer, &MultiPlayerGameLayer_refs, JAVA_FIELD_OFFSET(GDGameLayer, stringUtil), JAVA_FIELD_OFFSET(GDGameLayer, frameUtil), JAVA_FIELD_OFFSET(GDGameLayer, scaleFactorFactory), JAVA_FIELD_OFFSET(GDGameLayer, SCALE_FACTOR), JAVA_FIELD_OFFSET(GDGameLayer, SCALE_FACTOR2), JAVA_FIELD_OFFSET(GDGameLayer, quarterWidth), JAVA_FIELD_OFFSET(GDGameLayer, quarterHeight), JAVA_FIELD_OFFSET(GDGameLayer, combatBaseBehaviorP), JAVA_FIELD_OFFSET(GDGameLayer, initIndexedAnimationInterfaceArrayP), JAVA_FIELD_OFFSET(GDGameLayer, indexedAnimationInterfaceArrayP), JAVA_FIELD_OFFSET(GDGameLayer, resetAnimationBehavior), JAVA_FIELD_OFFSET(GDGameLayer, velocityInterface), JAVA_FIELD_OFFSET(GDGameLayer, realX), JAVA_FIELD_OFFSET(GDGameLayer, realY), JAVA_FIELD_OFFSET(GDGameLayer, dimensionalBehavior), JAVA_FIELD_OFFSET(GDGameLayer, gameLayerList), JAVA_FIELD_OFFSET(GDGameLayer, gameLayerDestroyedList), JAVA_FIELD_OFFSET(GDGameLayer, behaviorList), JAVA_FIELD_OFFSET(GDGameLayer, rectangleArrayOfArrays), JAVA_FIELD_OFFSET(GDGameLayer, linkedGDGameLayerList), JAVA_FIELD_OFFSET(GDGameLayer, tileSurfaces), JAVA_FIELD_OFFSET(GDGameLayer, spriteMask), JAVA_FIELD_OFFSET(GDGameLayer, maskSource), JAVA_FIELD_OFFSET(GDGameLayer, assignment), JAVA_FIELD_OFFSET(GDGameLayer, maskAssignment), JAVA_FIELD_OFFSET(GDGameLayer, bitmapText), JAVA_FIELD_OFFSET(GDGameLayer, rectanglePath), JAVA_FIELD_OFFSET(GDGameLayer, strokeSurface), JAVA_FIELD_OFFSET(GDGameLayer, abilities), JAVA_FIELD_OFFSET(GDGameLayer, score), JAVA_FIELD_OFFSET(GDGameLayer, viewControl), JAVA_FIELD_OFFSET(GDGameLayer, field), JAVA_FIELD_OFFSET(GDGameLayer, fieldMask), JAVA_FIELD_OFFSET(GDGameLayer, barMaximum), JAVA_FIELD_OFFSET(GDGameLayer, barValue), JAVA_FIELD_OFFSET(GDGameLayer, scrollView), JAVA_FIELD_OFFSET(GDGameLayer, buttonEffect), JAVA_FIELD_OFFSET(GDGameLayer, styledText), JAVA_FIELD_OFFSET(GDGameLayer, pathOverlay), JAVA_FIELD_OFFSET(GDGameLayer, emitters), JAVA_FIELD_OFFSET(GDGameLayer, tiledImage), JAVA_FIELD_OFFSET(GDGameLayer, mirrored), JAVA_FIELD_OFFSET(GDGameLayer, unitWidth), JAVA_FIELD_OFFSET(GDGameLayer, fullWidth), JAVA_FIELD_OFFSET(GDGameLayer, panelMargins), JAVA_FIELD_OFFSET(GDGameLayer, panelTiled), JAVA_FIELD_OFFSET(GDGameLayer, textureOffsetX), JAVA_FIELD_OFFSET(GDGameLayer, textureOffsetY), JAVA_FIELD_OFFSET(GDGameLayer, worldImage), JAVA_FIELD_OFFSET(GDGameLayer, recolorizer), JAVA_FIELD_OFFSET(GDGameLayer, skeleton), JAVA_FIELD_OFFSET(GDGameLayer, tiledScene), JAVA_FIELD_OFFSET(GDGameLayer, grid), JAVA_FIELD_OFFSET(GDGameLayer, pathFrame), JAVA_FIELD_OFFSET(GDGameLayer, pathOriginX), JAVA_FIELD_OFFSET(GDGameLayer, pathOriginY), JAVA_FIELD_OFFSET(GDGameLayer, hasPathBox), JAVA_FIELD_OFFSET(GDGameLayer, pathLeft), JAVA_FIELD_OFFSET(GDGameLayer, pathTop), JAVA_FIELD_OFFSET(GDGameLayer, pathRight), JAVA_FIELD_OFFSET(GDGameLayer, pathBottom), JAVA_FIELD_OFFSET(GDGameLayer, sliderAngle), JAVA_FIELD_OFFSET(GDGameLayer, viewOriginX), JAVA_FIELD_OFFSET(GDGameLayer, renderView), JAVA_FIELD_OFFSET(GDGameLayer, lightMap), JAVA_FIELD_OFFSET(GDGameLayer, selector), JAVA_FIELD_OFFSET(GDGameLayer, minimap), JAVA_FIELD_OFFSET(GDGameLayer, chatBubble), JAVA_FIELD_OFFSET(GDGameLayer, viewOriginY), JAVA_FIELD_OFFSET(GDGameLayer, viewZoom), JAVA_FIELD_OFFSET(GDGameLayer, spriteRasterWidth), JAVA_FIELD_OFFSET(GDGameLayer, spriteRasterHeight), JAVA_FIELD_OFFSET(GDGameLayer, projectWidth), JAVA_FIELD_OFFSET(GDGameLayer, titleMenu), JAVA_FIELD_OFFSET(GDGameLayer, upgradePicker), JAVA_FIELD_OFFSET(GDGameLayer, gamepadTester), JAVA_FIELD_OFFSET(GDGameLayer, weaponHud), JAVA_FIELD_OFFSET(GDGameLayer, characterSelector), JAVA_FIELD_OFFSET(GDGameLayer, questPanel), JAVA_FIELD_OFFSET(GDGameLayer, gameOverDialog), JAVA_FIELD_OFFSET(GDGameLayer, dialogueBox), JAVA_FIELD_OFFSET(GDGameLayer, transition), JAVA_FIELD_OFFSET(GDGameLayer, dialog), JAVA_FIELD_OFFSET(GDGameLayer, shop), JAVA_FIELD_OFFSET(GDGameLayer, floatingLabel), JAVA_FIELD_OFFSET(GDGameLayer, sceneLayerVisible), JAVA_FIELD_OFFSET(GDGameLayer, gdObject), JAVA_FIELD_OFFSET(GDGameLayer, primitiveDrawing), JAVA_FIELD_OFFSET(GDGameLayer, scalableProcessor), JAVA_FIELD_OFFSET(GDGameLayer, moveProcessor), JAVA_FIELD_OFFSET(GDGameLayer, processor), JAVA_FIELD_OFFSET(GDGameLayer, velocityBehavior), JAVA_FIELD_OFFSET(GDGameLayer, centeredTextBox), JAVA_FIELD_OFFSET(GDGameLayer, textChangeListener), JAVA_FIELD_OFFSET(GDGameLayer, placementX), JAVA_FIELD_OFFSET(GDGameLayer, placementY), JAVA_FIELD_OFFSET(GDGameLayer, hasPlacement), JAVA_FIELD_OFFSET(GDGameLayer, timedAnimation), JAVA_FIELD_OFFSET(GDGameLayer, animationPaused), JAVA_FIELD_OFFSET(GDGameLayer, pausedFrame), JAVA_FIELD_OFFSET(GDGameLayer, singleFrameElapsed), JAVA_FIELD_OFFSET(GDGameLayer, singleFrameDuration), JAVA_FIELD_OFFSET(GDGameLayer, textEntryActive), JAVA_FIELD_OFFSET(GDGameLayer, textEntryValue), -1);













































































static void GDGameLayer_resetFrameTime(GDGameLayer* this, IndexedAnimation* animation);














static void GDGameLayer_paintContents(GDGameLayer* this, Graphics* graphics, int32_t originX, int32_t originY, bool captured);
















static void GDGameLayer_staticInitBody(void) {
    MultiPlayerGameLayer_staticInit();
    J_S(J_SET(GDGameLayer_NO_TILE_SURFACES, J_X(JAVA_ARRAY_NEW(int32_t, 0))));
    J_S(J_SET(GDGameLayer_NO_WORLD_IMAGE, J_X(JAVA_ARRAY_NEW(GDWorldImage*, 0))));
    J_S(J_SET(GDGameLayer_SHARED_FRAME_FACTORY, J_X(((AnimationInterfaceFactoryInterface**) JAVA_ARRAY_FROM(AnimationInterfaceFactoryInterface*, 1, (AnimationInterfaceFactoryInterface*[]){ J_X(NullRotationAnimationFactory_getFactoryInstance()) })))));
    J_S(J_SET(GDGameLayer_NO_EMITTERS, J_X(JAVA_ARRAY_NEW(GDParticleEmitter*, 0))));
}

void GDGameLayer_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.layer.GDGameLayer", GDGameLayer_staticInitBody);
}

void GDGameLayer_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDGameLayer", "MultiPlayerGameLayer");
    java_register_class_name("GDGameLayer", "org.allbinary.game.layer.GDGameLayer");
    java_register_method("GDGameLayer", "clipToSprite", (void*) GDGameLayer_clipToSprite);
    java_register_method("GDGameLayer", "clipToSprite(GDGameLayer|double|double|)", (void*) GDGameLayer_clipToSprite);
    java_register_method("GDGameLayer", "clipToSprite@4", (void*) GDGameLayer_clipToSprite);
    java_register_method("GDGameLayer", "initPathDrawing", (void*) GDGameLayer_initPathDrawing5);
    java_register_method("GDGameLayer", "initPathDrawing(boolean|int|int|int|)", (void*) GDGameLayer_initPathDrawing5);
    java_register_method("GDGameLayer", "initPathDrawing@5", (void*) GDGameLayer_initPathDrawing5);
    java_register_method("GDGameLayer", "initPathDrawing(boolean|int|int|int|boolean|)", (void*) GDGameLayer_initPathDrawing6);
    java_register_method("GDGameLayer", "initPathDrawing@6", (void*) GDGameLayer_initPathDrawing6);
    java_register_method("GDGameLayer", "initRectanglePath", (void*) GDGameLayer_initRectanglePath);
    java_register_method("GDGameLayer", "initRectanglePath(double|double|double|double|boolean|String|String|)", (void*) GDGameLayer_initRectanglePath);
    java_register_method("GDGameLayer", "initRectanglePath@8", (void*) GDGameLayer_initRectanglePath);
    java_register_method("GDGameLayer", "initAbilityBar", (void*) GDGameLayer_initAbilityBar);
    java_register_method("GDGameLayer", "initAbilityBar(String|String|int|int|int|int|int|int|boolean|boolean|)", (void*) GDGameLayer_initAbilityBar);
    java_register_method("GDGameLayer", "initAbilityBar@11", (void*) GDGameLayer_initAbilityBar);
    java_register_method("GDGameLayer", "control", (void*) GDGameLayer_control);
    java_register_method("GDGameLayer", "control()", (void*) GDGameLayer_control);
    java_register_method("GDGameLayer", "control@1", (void*) GDGameLayer_control);
    java_register_method("GDGameLayer", "initField", (void*) GDGameLayer_initField);
    java_register_method("GDGameLayer", "initField(int|int|int|int|)", (void*) GDGameLayer_initField);
    java_register_method("GDGameLayer", "initField@5", (void*) GDGameLayer_initField);
    java_register_method("GDGameLayer", "initResourceBar", (void*) GDGameLayer_initResourceBar);
    java_register_method("GDGameLayer", "initResourceBar(int|double|)", (void*) GDGameLayer_initResourceBar);
    java_register_method("GDGameLayer", "initResourceBar@3", (void*) GDGameLayer_initResourceBar);
    java_register_method("GDGameLayer", "barValue", (void*) GDGameLayer_barValue);
    java_register_method("GDGameLayer", "barValue()", (void*) GDGameLayer_barValue);
    java_register_method("GDGameLayer", "barValue@1", (void*) GDGameLayer_barValue);
    java_register_method("GDGameLayer", "setBarValue", (void*) GDGameLayer_setBarValue);
    java_register_method("GDGameLayer", "setBarValue(double|)", (void*) GDGameLayer_setBarValue);
    java_register_method("GDGameLayer", "setBarValue@2", (void*) GDGameLayer_setBarValue);
    java_register_method("GDGameLayer", "score", (void*) GDGameLayer_score);
    java_register_method("GDGameLayer", "score()", (void*) GDGameLayer_score);
    java_register_method("GDGameLayer", "score@1", (void*) GDGameLayer_score);
    java_register_method("GDGameLayer", "setScore", (void*) GDGameLayer_setScore);
    java_register_method("GDGameLayer", "setScore(double|)", (void*) GDGameLayer_setScore);
    java_register_method("GDGameLayer", "setScore@2", (void*) GDGameLayer_setScore);
    java_register_method("GDGameLayer", "initScore", (void*) GDGameLayer_initScore);
    java_register_method("GDGameLayer", "initScore(String|String|int|int|int|double|)", (void*) GDGameLayer_initScore);
    java_register_method("GDGameLayer", "initScore@7", (void*) GDGameLayer_initScore);
    java_register_method("GDGameLayer", "initScrollView", (void*) GDGameLayer_initScrollView);
    java_register_method("GDGameLayer", "initScrollView(String|int|int|int|int|)", (void*) GDGameLayer_initScrollView);
    java_register_method("GDGameLayer", "initScrollView@6", (void*) GDGameLayer_initScrollView);
    java_register_method("GDGameLayer", "textStyle", (void*) GDGameLayer_textStyle);
    java_register_method("GDGameLayer", "textStyle()", (void*) GDGameLayer_textStyle);
    java_register_method("GDGameLayer", "textStyle@1", (void*) GDGameLayer_textStyle);
    java_register_method("GDGameLayer", "setTextGeometry", (void*) GDGameLayer_setTextGeometry);
    java_register_method("GDGameLayer", "setTextGeometry(int|int|)", (void*) GDGameLayer_setTextGeometry);
    java_register_method("GDGameLayer", "setTextGeometry@3", (void*) GDGameLayer_setTextGeometry);
    java_register_method("GDGameLayer", "initBitmapText", (void*) GDGameLayer_initBitmapText);
    java_register_method("GDGameLayer", "initBitmapText(String|String|double|int|int|String|)", (void*) GDGameLayer_initBitmapText);
    java_register_method("GDGameLayer", "initBitmapText@7", (void*) GDGameLayer_initBitmapText);
    java_register_method("GDGameLayer", "reflect", (void*) GDGameLayer_reflect);
    java_register_method("GDGameLayer", "reflect(GDGameLayer|int|int|int|)", (void*) GDGameLayer_reflect);
    java_register_method("GDGameLayer", "reflect@5", (void*) GDGameLayer_reflect);
    java_register_method("GDGameLayer", "configureUnits", (void*) GDGameLayer_configureUnits);
    java_register_method("GDGameLayer", "configureUnits(int|int|int|)", (void*) GDGameLayer_configureUnits);
    java_register_method("GDGameLayer", "configureUnits@4", (void*) GDGameLayer_configureUnits);
    java_register_method("GDGameLayer", "setUnits", (void*) GDGameLayer_setUnits);
    java_register_method("GDGameLayer", "setUnits(double|)", (void*) GDGameLayer_setUnits);
    java_register_method("GDGameLayer", "setUnits@2", (void*) GDGameLayer_setUnits);
    java_register_method("GDGameLayer", "configurePanel", (void*) GDGameLayer_configurePanel);
    java_register_method("GDGameLayer", "configurePanel(int|int|int|int|boolean|)", (void*) GDGameLayer_configurePanel);
    java_register_method("GDGameLayer", "configurePanel@6", (void*) GDGameLayer_configurePanel);
    java_register_method("GDGameLayer", "initGrid", (void*) GDGameLayer_initGrid);
    java_register_method("GDGameLayer", "initGrid(String|String|int|int|int|String|String|)", (void*) GDGameLayer_initGrid);
    java_register_method("GDGameLayer", "initGrid@8", (void*) GDGameLayer_initGrid);
    java_register_method("GDGameLayer", "initTiledScene", (void*) GDGameLayer_initTiledScene);
    java_register_method("GDGameLayer", "initTiledScene(String|String|String|int|double|double|)", (void*) GDGameLayer_initTiledScene);
    java_register_method("GDGameLayer", "initTiledScene@7", (void*) GDGameLayer_initTiledScene);
    java_register_method("GDGameLayer", "pathBox", (void*) GDGameLayer_pathBox);
    java_register_method("GDGameLayer", "pathBox(int|int|int|int|)", (void*) GDGameLayer_pathBox);
    java_register_method("GDGameLayer", "pathBox@5", (void*) GDGameLayer_pathBox);
    java_register_method("GDGameLayer", "hasPathBox", (void*) GDGameLayer_hasPathBox);
    java_register_method("GDGameLayer", "hasPathBox()", (void*) GDGameLayer_hasPathBox);
    java_register_method("GDGameLayer", "hasPathBox@1", (void*) GDGameLayer_hasPathBox);
    java_register_method("GDGameLayer", "pathContact", (void*) GDGameLayer_pathContact);
    java_register_method("GDGameLayer", "pathContact(GDGameLayer|)", (void*) GDGameLayer_pathContact);
    java_register_method("GDGameLayer", "pathContact@2", (void*) GDGameLayer_pathContact);
    java_register_method("GDGameLayer", "hasPathOrigin", (void*) GDGameLayer_hasPathOrigin);
    java_register_method("GDGameLayer", "hasPathOrigin()", (void*) GDGameLayer_hasPathOrigin);
    java_register_method("GDGameLayer", "hasPathOrigin@1", (void*) GDGameLayer_hasPathOrigin);
    java_register_method("GDGameLayer", "spriteOriginX", (void*) GDGameLayer_spriteOriginX);
    java_register_method("GDGameLayer", "spriteOriginX()", (void*) GDGameLayer_spriteOriginX);
    java_register_method("GDGameLayer", "spriteOriginX@1", (void*) GDGameLayer_spriteOriginX);
    java_register_method("GDGameLayer", "spriteOriginY", (void*) GDGameLayer_spriteOriginY);
    java_register_method("GDGameLayer", "spriteOriginY()", (void*) GDGameLayer_spriteOriginY);
    java_register_method("GDGameLayer", "spriteOriginY@1", (void*) GDGameLayer_spriteOriginY);
    java_register_method("GDGameLayer", "pathContains", (void*) GDGameLayer_pathContains);
    java_register_method("GDGameLayer", "pathContains(int|int|)", (void*) GDGameLayer_pathContains);
    java_register_method("GDGameLayer", "pathContains@3", (void*) GDGameLayer_pathContains);
    java_register_method("GDGameLayer", "pathFrame", (void*) GDGameLayer_pathFrame);
    java_register_method("GDGameLayer", "pathFrame(GDWorldImage[]|double|double|)", (void*) GDGameLayer_pathFrame);
    java_register_method("GDGameLayer", "pathFrame@4", (void*) GDGameLayer_pathFrame);
    java_register_method("GDGameLayer", "setSliderAngle", (void*) GDGameLayer_setSliderAngle);
    java_register_method("GDGameLayer", "setSliderAngle(int|)", (void*) GDGameLayer_setSliderAngle);
    java_register_method("GDGameLayer", "setSliderAngle@2", (void*) GDGameLayer_setSliderAngle);
    java_register_method("GDGameLayer", "sliderCoordinate", (void*) GDGameLayer_sliderCoordinate);
    java_register_method("GDGameLayer", "sliderCoordinate(int|int|boolean|)", (void*) GDGameLayer_sliderCoordinate);
    java_register_method("GDGameLayer", "sliderCoordinate@4", (void*) GDGameLayer_sliderCoordinate);
    java_register_method("GDGameLayer", "initSelector", (void*) GDGameLayer_initSelector);
    java_register_method("GDGameLayer", "initSelector(String|int|int|boolean|int[]|)", (void*) GDGameLayer_initSelector);
    java_register_method("GDGameLayer", "initSelector@6", (void*) GDGameLayer_initSelector);
    java_register_method("GDGameLayer", "beginMap", (void*) GDGameLayer_beginMap);
    java_register_method("GDGameLayer", "beginMap(boolean|boolean|boolean|double|double|double|double|double|double|double|int|int|long|)", (void*) GDGameLayer_beginMap);
    java_register_method("GDGameLayer", "beginMap@14", (void*) GDGameLayer_beginMap);
    java_register_method("GDGameLayer", "configureCharacterSelector", (void*) GDGameLayer_configureCharacterSelector);
    java_register_method("GDGameLayer", "configureCharacterSelector(String[]|int[]|String[][]|)", (void*) GDGameLayer_configureCharacterSelector);
    java_register_method("GDGameLayer", "configureCharacterSelector@4", (void*) GDGameLayer_configureCharacterSelector);
    java_register_method("GDGameLayer", "configureWeaponHud", (void*) GDGameLayer_configureWeaponHud);
    java_register_method("GDGameLayer", "configureWeaponHud(int|int|boolean|)", (void*) GDGameLayer_configureWeaponHud);
    java_register_method("GDGameLayer", "configureWeaponHud@4", (void*) GDGameLayer_configureWeaponHud);
    java_register_method("GDGameLayer", "configureUpgradePicker", (void*) GDGameLayer_configureUpgradePicker);
    java_register_method("GDGameLayer", "configureUpgradePicker(String|String|String|int|int|boolean|boolean|boolean|)", (void*) GDGameLayer_configureUpgradePicker);
    java_register_method("GDGameLayer", "configureUpgradePicker@9", (void*) GDGameLayer_configureUpgradePicker);
    java_register_method("GDGameLayer", "configureCenteredText", (void*) GDGameLayer_configureCenteredText);
    java_register_method("GDGameLayer", "configureCenteredText(int|int|)", (void*) GDGameLayer_configureCenteredText);
    java_register_method("GDGameLayer", "configureCenteredText@3", (void*) GDGameLayer_configureCenteredText);
    java_register_method("GDGameLayer", "hitTop", (void*) GDGameLayer_hitTop);
    java_register_method("GDGameLayer", "hitTop()", (void*) GDGameLayer_hitTop);
    java_register_method("GDGameLayer", "hitTop@1", (void*) GDGameLayer_hitTop);
    java_register_method("GDGameLayer", "hitBottom", (void*) GDGameLayer_hitBottom);
    java_register_method("GDGameLayer", "hitBottom()", (void*) GDGameLayer_hitBottom);
    java_register_method("GDGameLayer", "hitBottom@1", (void*) GDGameLayer_hitBottom);
    java_register_method("GDGameLayer", "configureTextBackdrop", (void*) GDGameLayer_configureTextBackdrop);
    java_register_method("GDGameLayer", "configureTextBackdrop(String|)", (void*) GDGameLayer_configureTextBackdrop);
    java_register_method("GDGameLayer", "configureTextBackdrop@2", (void*) GDGameLayer_configureTextBackdrop);
    java_register_method("GDGameLayer", "hasCollisionMask", (void*) GDGameLayer_hasCollisionMask);
    java_register_method("GDGameLayer", "hasCollisionMask()", (void*) GDGameLayer_hasCollisionMask);
    java_register_method("GDGameLayer", "hasCollisionMask@1", (void*) GDGameLayer_hasCollisionMask);
    java_register_method("GDGameLayer", "setGDObject", (void*) GDGameLayer_setGDObject);
    java_register_method("GDGameLayer", "setGDObject(GDObject|)", (void*) GDGameLayer_setGDObject);
    java_register_method("GDGameLayer", "setGDObject@2", (void*) GDGameLayer_setGDObject);
    java_register_method("GDGameLayer", "set", (void*) GDGameLayer_set);
    java_register_method("GDGameLayer", "set(GL|)", (void*) GDGameLayer_set);
    java_register_method("GDGameLayer", "set@2", (void*) GDGameLayer_set);
    java_register_method("GDGameLayer", "getVelocityProperties", (void*) GDGameLayer_getVelocityProperties);
    java_register_method("GDGameLayer", "getVelocityProperties()", (void*) GDGameLayer_getVelocityProperties);
    java_register_method("GDGameLayer", "getVelocityProperties@1", (void*) GDGameLayer_getVelocityProperties);
    java_register_method("GDGameLayer", "setRotation", (void*) GDGameLayer_setRotation);
    java_register_method("GDGameLayer", "setRotation(short|)", (void*) GDGameLayer_setRotation);
    java_register_method("GDGameLayer", "setRotation@2", (void*) GDGameLayer_setRotation);
    java_register_method("GDGameLayer", "getInitIndexedAnimationInterfaceArray", (void*) GDGameLayer_getInitIndexedAnimationInterfaceArray);
    java_register_method("GDGameLayer", "getInitIndexedAnimationInterfaceArray()", (void*) GDGameLayer_getInitIndexedAnimationInterfaceArray);
    java_register_method("GDGameLayer", "getInitIndexedAnimationInterfaceArray@1", (void*) GDGameLayer_getInitIndexedAnimationInterfaceArray);
    java_register_method("GDGameLayer", "setIndexedAnimationInterfaceArray", (void*) GDGameLayer_setIndexedAnimationInterfaceArray);
    java_register_method("GDGameLayer", "setIndexedAnimationInterfaceArray(IndexedAnimation[]|)", (void*) GDGameLayer_setIndexedAnimationInterfaceArray);
    java_register_method("GDGameLayer", "setIndexedAnimationInterfaceArray@2", (void*) GDGameLayer_setIndexedAnimationInterfaceArray);
    java_register_method("GDGameLayer", "getIndexedAnimationInterfaceArray", (void*) GDGameLayer_getIndexedAnimationInterfaceArray);
    java_register_method("GDGameLayer", "getIndexedAnimationInterfaceArray()", (void*) GDGameLayer_getIndexedAnimationInterfaceArray);
    java_register_method("GDGameLayer", "getIndexedAnimationInterfaceArray@1", (void*) GDGameLayer_getIndexedAnimationInterfaceArray);
    java_register_method("GDGameLayer", "getIndexedAnimationInterface", (void*) GDGameLayer_getIndexedAnimationInterface);
    java_register_method("GDGameLayer", "getIndexedAnimationInterface()", (void*) GDGameLayer_getIndexedAnimationInterface);
    java_register_method("GDGameLayer", "getIndexedAnimationInterface@1", (void*) GDGameLayer_getIndexedAnimationInterface);
    java_register_method("GDGameLayer", "getCombatBaseBehavior", (void*) GDGameLayer_getCombatBaseBehavior);
    java_register_method("GDGameLayer", "getCombatBaseBehavior()", (void*) GDGameLayer_getCombatBaseBehavior);
    java_register_method("GDGameLayer", "getCombatBaseBehavior@1", (void*) GDGameLayer_getCombatBaseBehavior);
    java_register_method("GDGameLayer", "damage", (void*) GDGameLayer_damage);
    java_register_method("GDGameLayer", "damage(int|int|)", (void*) GDGameLayer_damage);
    java_register_method("GDGameLayer", "damage@3", (void*) GDGameLayer_damage);
    java_register_method("GDGameLayer", "getDamage", (void*) GDGameLayer_getDamage);
    java_register_method("GDGameLayer", "getDamage(int|)", (void*) GDGameLayer_getDamage);
    java_register_method("GDGameLayer", "getDamage@2", (void*) GDGameLayer_getDamage);
    java_register_method("GDGameLayer", "isDestroyed", (void*) GDGameLayer_isDestroyed);
    java_register_method("GDGameLayer", "isDestroyed()", (void*) GDGameLayer_isDestroyed);
    java_register_method("GDGameLayer", "isDestroyed@1", (void*) GDGameLayer_isDestroyed);
    java_register_method("GDGameLayer", "setDestroyed", (void*) GDGameLayer_setDestroyed);
    java_register_method("GDGameLayer", "setDestroyed(boolean|)", (void*) GDGameLayer_setDestroyed);
    java_register_method("GDGameLayer", "setDestroyed@2", (void*) GDGameLayer_setDestroyed);
    java_register_method("GDGameLayer", "move", (void*) GDGameLayer_move);
    java_register_method("GDGameLayer", "move()", (void*) GDGameLayer_move);
    java_register_method("GDGameLayer", "move@1", (void*) GDGameLayer_move);
    java_register_method("GDGameLayer", "isMovingX", (void*) GDGameLayer_isMovingX);
    java_register_method("GDGameLayer", "isMovingX()", (void*) GDGameLayer_isMovingX);
    java_register_method("GDGameLayer", "isMovingX@1", (void*) GDGameLayer_isMovingX);
    java_register_method("GDGameLayer", "isMovingY", (void*) GDGameLayer_isMovingY);
    java_register_method("GDGameLayer", "isMovingY()", (void*) GDGameLayer_isMovingY);
    java_register_method("GDGameLayer", "isMovingY@1", (void*) GDGameLayer_isMovingY);
    java_register_method("GDGameLayer", "setPosition", (void*) GDGameLayer_setPosition);
    java_register_method("GDGameLayer", "setPosition(int|int|int|)", (void*) GDGameLayer_setPosition);
    java_register_method("GDGameLayer", "setPosition@4", (void*) GDGameLayer_setPosition);
    java_register_method("GDGameLayer", "AddForceUsingPolarCoordinates", (void*) GDGameLayer_AddForceUsingPolarCoordinates4_1);
    java_register_method("GDGameLayer", "AddForceUsingPolarCoordinates(double|double|double|)", (void*) GDGameLayer_AddForceUsingPolarCoordinates4_1);
    java_register_method("GDGameLayer", "AddForceUsingPolarCoordinates@4_1", (void*) GDGameLayer_AddForceUsingPolarCoordinates4_1);
    java_register_method("GDGameLayer", "AddForceUsingPolarCoordinates(float|float|float|)", (void*) GDGameLayer_AddForceUsingPolarCoordinates4_2);
    java_register_method("GDGameLayer", "AddForceUsingPolarCoordinates@4_2", (void*) GDGameLayer_AddForceUsingPolarCoordinates4_2);
    java_register_method("GDGameLayer", "linearVelocityAngle", (void*) GDGameLayer_linearVelocityAngle);
    java_register_method("GDGameLayer", "linearVelocityAngle()", (void*) GDGameLayer_linearVelocityAngle);
    java_register_method("GDGameLayer", "linearVelocityAngle@1", (void*) GDGameLayer_linearVelocityAngle);
    java_register_method("GDGameLayer", "StopForce", (void*) GDGameLayer_StopForce);
    java_register_method("GDGameLayer", "StopForce()", (void*) GDGameLayer_StopForce);
    java_register_method("GDGameLayer", "StopForce@1", (void*) GDGameLayer_StopForce);
    java_register_method("GDGameLayer", "AddForce", (void*) GDGameLayer_AddForce3_1);
    java_register_method("GDGameLayer", "AddForce(double|double|)", (void*) GDGameLayer_AddForce3_1);
    java_register_method("GDGameLayer", "AddForce@3_1", (void*) GDGameLayer_AddForce3_1);
    java_register_method("GDGameLayer", "AddForce(int|int|)", (void*) GDGameLayer_AddForce3_2);
    java_register_method("GDGameLayer", "AddForce@3_2", (void*) GDGameLayer_AddForce3_2);
    java_register_method("GDGameLayer", "rememberPlacement", (void*) GDGameLayer_rememberPlacement);
    java_register_method("GDGameLayer", "rememberPlacement()", (void*) GDGameLayer_rememberPlacement);
    java_register_method("GDGameLayer", "rememberPlacement@1", (void*) GDGameLayer_rememberPlacement);
    java_register_method("GDGameLayer", "restorePlacement", (void*) GDGameLayer_restorePlacement);
    java_register_method("GDGameLayer", "restorePlacement()", (void*) GDGameLayer_restorePlacement);
    java_register_method("GDGameLayer", "restorePlacement@1", (void*) GDGameLayer_restorePlacement);
    java_register_method("GDGameLayer", "updatePosition", (void*) GDGameLayer_updatePosition);
    java_register_method("GDGameLayer", "updatePosition()", (void*) GDGameLayer_updatePosition);
    java_register_method("GDGameLayer", "updatePosition@1", (void*) GDGameLayer_updatePosition);
    java_register_method("GDGameLayer", "updateSize", (void*) GDGameLayer_updateSize);
    java_register_method("GDGameLayer", "updateSize()", (void*) GDGameLayer_updateSize);
    java_register_method("GDGameLayer", "updateSize@1", (void*) GDGameLayer_updateSize);
    java_register_method("GDGameLayer", "process", (void*) GDGameLayer_process);
    java_register_method("GDGameLayer", "process(long|)", (void*) GDGameLayer_process);
    java_register_method("GDGameLayer", "process@2", (void*) GDGameLayer_process);
    java_register_method("GDGameLayer", "updateGDObject", (void*) GDGameLayer_updateGDObject);
    java_register_method("GDGameLayer", "updateGDObject(long|)", (void*) GDGameLayer_updateGDObject);
    java_register_method("GDGameLayer", "updateGDObject@2", (void*) GDGameLayer_updateGDObject);
    java_register_method("GDGameLayer", "hasAnimationEnded", (void*) GDGameLayer_hasAnimationEnded);
    java_register_method("GDGameLayer", "hasAnimationEnded()", (void*) GDGameLayer_hasAnimationEnded);
    java_register_method("GDGameLayer", "hasAnimationEnded@1", (void*) GDGameLayer_hasAnimationEnded);
    java_register_method("GDGameLayer", "resetFrameTime", (void*) GDGameLayer_resetFrameTime);
    java_register_method("GDGameLayer", "resetFrameTime(IndexedAnimation|)", (void*) GDGameLayer_resetFrameTime);
    java_register_method("GDGameLayer", "resetFrameTime@2", (void*) GDGameLayer_resetFrameTime);
    java_register_method("GDGameLayer", "pauseAnimation", (void*) GDGameLayer_pauseAnimation);
    java_register_method("GDGameLayer", "pauseAnimation()", (void*) GDGameLayer_pauseAnimation);
    java_register_method("GDGameLayer", "pauseAnimation@1", (void*) GDGameLayer_pauseAnimation);
    java_register_method("GDGameLayer", "changeFrame", (void*) GDGameLayer_changeFrame);
    java_register_method("GDGameLayer", "changeFrame(int|)", (void*) GDGameLayer_changeFrame);
    java_register_method("GDGameLayer", "changeFrame@2", (void*) GDGameLayer_changeFrame);
    java_register_method("GDGameLayer", "advanceSingleFrame", (void*) GDGameLayer_advanceSingleFrame);
    java_register_method("GDGameLayer", "advanceSingleFrame(long|int|)", (void*) GDGameLayer_advanceSingleFrame);
    java_register_method("GDGameLayer", "advanceSingleFrame@3", (void*) GDGameLayer_advanceSingleFrame);
    java_register_method("GDGameLayer", "singleFrameEnded", (void*) GDGameLayer_singleFrameEnded);
    java_register_method("GDGameLayer", "singleFrameEnded()", (void*) GDGameLayer_singleFrameEnded);
    java_register_method("GDGameLayer", "singleFrameEnded@1", (void*) GDGameLayer_singleFrameEnded);
    java_register_method("GDGameLayer", "resetAnimation", (void*) GDGameLayer_resetAnimation);
    java_register_method("GDGameLayer", "resetAnimation()", (void*) GDGameLayer_resetAnimation);
    java_register_method("GDGameLayer", "resetAnimation@1", (void*) GDGameLayer_resetAnimation);
    java_register_method("GDGameLayer", "animate", (void*) GDGameLayer_animate);
    java_register_method("GDGameLayer", "animate(long|)", (void*) GDGameLayer_animate);
    java_register_method("GDGameLayer", "animate@2", (void*) GDGameLayer_animate);
    java_register_method("GDGameLayer", "updateRotation", (void*) GDGameLayer_updateRotation);
    java_register_method("GDGameLayer", "updateRotation(long|)", (void*) GDGameLayer_updateRotation);
    java_register_method("GDGameLayer", "updateRotation@2", (void*) GDGameLayer_updateRotation);
    java_register_method("GDGameLayer", "setScaleWidth", (void*) GDGameLayer_setScaleWidth);
    java_register_method("GDGameLayer", "setScaleWidth(float|)", (void*) GDGameLayer_setScaleWidth);
    java_register_method("GDGameLayer", "setScaleWidth@2", (void*) GDGameLayer_setScaleWidth);
    java_register_method("GDGameLayer", "setScalable", (void*) GDGameLayer_setScalable);
    java_register_method("GDGameLayer", "setScalable()", (void*) GDGameLayer_setScalable);
    java_register_method("GDGameLayer", "setScalable@1", (void*) GDGameLayer_setScalable);
    java_register_method("GDGameLayer", "isDestination", (void*) GDGameLayer_isDestination);
    java_register_method("GDGameLayer", "isDestination(GDGameLayer|)", (void*) GDGameLayer_isDestination);
    java_register_method("GDGameLayer", "isDestination@2", (void*) GDGameLayer_isDestination);
    java_register_method("GDGameLayer", "AnimationFrameCount", (void*) GDGameLayer_AnimationFrameCount);
    java_register_method("GDGameLayer", "AnimationFrameCount()", (void*) GDGameLayer_AnimationFrameCount);
    java_register_method("GDGameLayer", "AnimationFrameCount@1", (void*) GDGameLayer_AnimationFrameCount);
    java_register_method("GDGameLayer", "paint", (void*) GDGameLayer_paint);
    java_register_method("GDGameLayer", "paint(Graphics|)", (void*) GDGameLayer_paint);
    java_register_method("GDGameLayer", "paint@2", (void*) GDGameLayer_paint);
    java_register_method("GDGameLayer", "paintView", (void*) GDGameLayer_paintView);
    java_register_method("GDGameLayer", "paintView(Graphics|int|int|boolean|)", (void*) GDGameLayer_paintView);
    java_register_method("GDGameLayer", "paintView@5", (void*) GDGameLayer_paintView);
    java_register_method("GDGameLayer", "paintContents", (void*) GDGameLayer_paintContents);
    java_register_method("GDGameLayer", "paintContents(Graphics|int|int|boolean|)", (void*) GDGameLayer_paintContents);
    java_register_method("GDGameLayer", "paintContents@5", (void*) GDGameLayer_paintContents);
    java_register_method("GDGameLayer", "paintThreed", (void*) GDGameLayer_paintThreed);
    java_register_method("GDGameLayer", "paintThreed(Graphics|)", (void*) GDGameLayer_paintThreed);
    java_register_method("GDGameLayer", "paintThreed@2", (void*) GDGameLayer_paintThreed);
    java_register_method("GDGameLayer", "paintPoints", (void*) GDGameLayer_paintPoints);
    java_register_method("GDGameLayer", "paintPoints(Graphics|)", (void*) GDGameLayer_paintPoints);
    java_register_method("GDGameLayer", "paintPoints@2", (void*) GDGameLayer_paintPoints);
    java_register_method("GDGameLayer", "paintAngle", (void*) GDGameLayer_paintAngle);
    java_register_method("GDGameLayer", "paintAngle(short|Graphics|)", (void*) GDGameLayer_paintAngle);
    java_register_method("GDGameLayer", "paintAngle@3", (void*) GDGameLayer_paintAngle);
    java_register_method("GDGameLayer", "paintDebug", (void*) GDGameLayer_paintDebug);
    java_register_method("GDGameLayer", "paintDebug(Graphics|)", (void*) GDGameLayer_paintDebug);
    java_register_method("GDGameLayer", "paintDebug@2", (void*) GDGameLayer_paintDebug);
    java_register_method("GDGameLayer", "setBasicColor", (void*) GDGameLayer_setBasicColor);
    java_register_method("GDGameLayer", "setBasicColor(BasicColor|)", (void*) GDGameLayer_setBasicColor);
    java_register_method("GDGameLayer", "setBasicColor@2", (void*) GDGameLayer_setBasicColor);
    java_register_method("GDGameLayer", "setBackgroundBasicColor", (void*) GDGameLayer_setBackgroundBasicColor);
    java_register_method("GDGameLayer", "setBackgroundBasicColor(BasicColor|)", (void*) GDGameLayer_setBackgroundBasicColor);
    java_register_method("GDGameLayer", "setBackgroundBasicColor@2", (void*) GDGameLayer_setBackgroundBasicColor);
    java_register_method("GDGameLayer", "setText", (void*) GDGameLayer_setText2_1);
    java_register_method("GDGameLayer", "setText(int|)", (void*) GDGameLayer_setText2_1);
    java_register_method("GDGameLayer", "setText@2_1", (void*) GDGameLayer_setText2_1);
    java_register_method("GDGameLayer", "setText(String|)", (void*) GDGameLayer_setText2_2);
    java_register_method("GDGameLayer", "setText@2_2", (void*) GDGameLayer_setText2_2);
    java_register_method("GDGameLayer", "onMeasure", (void*) GDGameLayer_onMeasure);
    java_register_method("GDGameLayer", "onMeasure()", (void*) GDGameLayer_onMeasure);
    java_register_method("GDGameLayer", "onMeasure@1", (void*) GDGameLayer_onMeasure);
    java_register_method("GDGameLayer", "Text", (void*) GDGameLayer_Text);
    java_register_method("GDGameLayer", "Text()", (void*) GDGameLayer_Text);
    java_register_method("GDGameLayer", "Text@1", (void*) GDGameLayer_Text);
    java_register_method("GDGameLayer", "getDimensionalBehavior", (void*) GDGameLayer_getDimensionalBehavior);
    java_register_method("GDGameLayer", "getDimensionalBehavior()", (void*) GDGameLayer_getDimensionalBehavior);
    java_register_method("GDGameLayer", "getDimensionalBehavior@1", (void*) GDGameLayer_getDimensionalBehavior);
    java_register_method("GDGameLayer", "setValue", (void*) GDGameLayer_setValue);
    java_register_method("GDGameLayer", "setValue(int|)", (void*) GDGameLayer_setValue);
    java_register_method("GDGameLayer", "setValue@2", (void*) GDGameLayer_setValue);
    java_register_method("GDGameLayer", "Value", (void*) GDGameLayer_Value);
    java_register_method("GDGameLayer", "Value()", (void*) GDGameLayer_Value);
    java_register_method("GDGameLayer", "Value@1", (void*) GDGameLayer_Value);
    java_register_method("GDGameLayer", "toStringAppend", (void*) GDGameLayer_toStringAppend);
    java_register_method("GDGameLayer", "toStringAppend(StringMaker|)", (void*) GDGameLayer_toStringAppend);
    java_register_method("GDGameLayer", "toStringAppend@2", (void*) GDGameLayer_toStringAppend);
    java_register_method("GDGameLayer", "toString", (void*) GDGameLayer_toString);
    java_register_method("GDGameLayer", "toString()", (void*) GDGameLayer_toString);
    java_register_method("GDGameLayer", "toString@1", (void*) GDGameLayer_toString);
    registered = true;
}

static void GDGameLayer_initFields(GDGameLayer* this) {
    J_S(J_SET(this->stringUtil, J_X(StringUtil_getInstance())));
    J_S(J_SET(this->frameUtil, J_X(FrameUtil_getInstance())));
    J_S(J_SET(this->scaleFactorFactory, J_X(ScaleFactorFactory_getInstance())));
    J_S(J_SET(this->SCALE_FACTOR, J_L(J_F(this->scaleFactorFactory)->DEFAULT_SCALE_FACTOR)));
    J_S(J_SET(this->SCALE_FACTOR2, J_X(J_F(this->SCALE_FACTOR) * 2)));
    J_S(J_SET(this->quarterWidth, J_X((J_X(J_X(((typeof(&AllBinaryLayer_getHalfWidth)) java_virtual_method(this, "getHalfWidth", "getHalfWidth()", (void*) &AllBinaryLayer_getHalfWidth))((void*) this)) >> 1)) - 1)));
    J_S(J_SET(this->quarterHeight, J_X((J_X(J_X(((typeof(&AllBinaryLayer_getHalfHeight)) java_virtual_method(this, "getHalfHeight", "getHalfHeight()", (void*) &AllBinaryLayer_getHalfHeight))((void*) this)) >> 1)) - 1)));
    
    
    J_S(J_SET(this->indexedAnimationInterfaceArrayP, J_LS(NullIndexedAnimationFactory_staticInit(), NullIndexedAnimationFactory_NULL_INDEXED_ANIMATION_ARRAY)));
    
    
    
    
    
    
    
    
    
    J_S(J_SET(this->linkedGDGameLayerList, J_X(BasicArrayListD_new())));
    J_S(J_SET(this->tileSurfaces, J_LS(GDGameLayer_staticInit(), GDGameLayer_NO_TILE_SURFACES)));
    J_S(J_SET(this->spriteMask, this));
    
    
    
    J_S(J_SET(this->bitmapText, J_LS(GDBitmapText_staticInit(), GDBitmapText_EMPTY)));
    J_S(J_SET(this->rectanglePath, J_LS(GDRectanglePath_staticInit(), GDRectanglePath_EMPTY)));
    J_S(J_SET(this->strokeSurface, J_LS(GDStrokeSurface_staticInit(), GDStrokeSurface_EMPTY)));
    J_S(J_SET(this->abilities, J_LS(GDAbilityBar_staticInit(), GDAbilityBar_EMPTY)));
    
    J_S(J_SET(this->viewControl, J_LS(GDViewControl_staticInit(), GDViewControl_EMPTY)));
    J_S(J_SET(this->field, J_LS(GDMarchingField_staticInit(), GDMarchingField_EMPTY)));
    J_S(J_SET(this->fieldMask, J_LS(GDMarchingField_staticInit(), GDMarchingField_EMPTY)));
    
    
    J_S(J_SET(this->scrollView, J_LS(GDScrollView_staticInit(), GDScrollView_EMPTY)));
    J_S(J_SET(this->buttonEffect, J_LS(GDButtonEffect_staticInit(), GDButtonEffect_EMPTY)));
    J_S(J_SET(this->styledText, J_LS(GDRichText_staticInit(), GDRichText_NONE)));
    J_S(J_SET(this->pathOverlay, J_LS(GDPathMotion_staticInit(), GDPathMotion_EMPTY)));
    J_S(J_SET(this->emitters, J_LS(GDGameLayer_staticInit(), GDGameLayer_NO_EMITTERS)));
    
    
    
    
    J_S(J_SET(this->panelMargins, J_X(JAVA_ARRAY_NEW(int32_t, 0))));
    
    
    
    J_S(J_SET(this->worldImage, J_LS(GDGameLayer_staticInit(), GDGameLayer_NO_WORLD_IMAGE)));
    J_S(J_SET(this->recolorizer, J_LS(GDRecolorizer_staticInit(), GDRecolorizer_EMPTY)));
    J_S(J_SET(this->skeleton, J_LS(GDSkeletalSprite_staticInit(), GDSkeletalSprite_EMPTY)));
    J_S(J_SET(this->tiledScene, J_LS(GDTiledScene_staticInit(), GDTiledScene_EMPTY)));
    J_S(J_SET(this->grid, J_LS(GDMutableGrid_staticInit(), GDMutableGrid_EMPTY)));
    
    
    
    
    
    
    
    
    
    
    J_S(J_SET(this->renderView, J_LS(GDRenderView_staticInit(), GDRenderView_EMPTY)));
    J_S(J_SET(this->lightMap, J_LS(GDLightMap_staticInit(), GDLightMap_NONE)));
    J_S(J_SET(this->selector, J_LS(GDLevelSelector_staticInit(), GDLevelSelector_NONE)));
    J_S(J_SET(this->minimap, J_LS(GDMinimap_staticInit(), GDMinimap_NONE)));
    J_S(J_SET(this->chatBubble, J_LS(GDChatBubble_staticInit(), GDChatBubble_NONE)));
    
    J_S(J_SET(this->viewZoom, 1.0));
    
    
    
    J_S(J_SET(this->titleMenu, J_LS(GDTitleMenu_staticInit(), GDTitleMenu_EMPTY)));
    J_S(J_SET(this->upgradePicker, J_LS(GDUpgradePicker_staticInit(), GDUpgradePicker_EMPTY)));
    J_S(J_SET(this->gamepadTester, J_LS(GDGamepadTester_staticInit(), GDGamepadTester_NONE)));
    J_S(J_SET(this->weaponHud, J_LS(GDWeaponHud_staticInit(), GDWeaponHud_EMPTY)));
    J_S(J_SET(this->characterSelector, J_LS(GDCharacterSelector_staticInit(), GDCharacterSelector_EMPTY)));
    J_S(J_SET(this->questPanel, J_LS(GDQuestUI_Panel_staticInit(), GDQuestUI_Panel_EMPTY)));
    J_S(J_SET(this->gameOverDialog, J_LS(GDGameOverDialog_staticInit(), GDGameOverDialog_EMPTY)));
    J_S(J_SET(this->dialogueBox, J_LS(GDDialogueBox_staticInit(), GDDialogueBox_EMPTY)));
    J_S(J_SET(this->transition, J_LS(GDFlashTransition_staticInit(), GDFlashTransition_NONE)));
    J_S(J_SET(this->dialog, J_LS(GDSettingsDialog_staticInit(), GDSettingsDialog_EMPTY)));
    J_S(J_SET(this->shop, J_LS(GDShopDialog_staticInit(), GDShopDialog_EMPTY)));
    J_S(J_SET(this->floatingLabel, ""));
    J_S(J_SET(this->sceneLayerVisible, true));
    
    
    J_S(J_SET(this->scalableProcessor, J_X(ScalableBaseProcessor_getInstance())));
    J_S(J_SET(this->moveProcessor, J_X(JAVA_WITH_OUTER(this, GDGameLayer_MoveProcessor_new, this))));
    J_S(J_SET(this->processor, J_F(this->moveProcessor)));
    J_S(J_SET(this->velocityBehavior, J_LS(DragVelocityBehavior_staticInit(), DragVelocityBehavior_instance)));
    
    J_S(J_SET(this->textChangeListener, J_X(JAVA_WITH_OUTER(this, GDTextChangeListener_new, this))));
    
    
    
    J_S(J_SET(this->timedAnimation, -1));
    
    
    
    
    
    J_S(J_SET(this->textEntryValue, ""));
}


void GDGameLayer_clipToSprite(GDGameLayer* this, GDGameLayer* source, double anchorX, double anchorY) {
        if (source == this) {
            return;
        }
        J_S(J_SET(this->spriteMask, source));
        J_S(J_SET(this->maskAssignment, J_F(source->assignment)));
        J_S(J_SET(source->maskSource, true));
        J_S(J_SET(J_F(source->gdObject)->maskAnchorX, anchorX));
        J_S(J_SET(J_F(source->gdObject)->maskAnchorY, anchorY));
}


void GDGameLayer_initPathDrawing5(GDGameLayer* this, bool absolute, int32_t fill, int32_t outline, int32_t thickness) {
        J_S(((typeof(&GDGameLayer_initPathDrawing6)) java_virtual_method(this, "initPathDrawing@6", "initPathDrawing(boolean|int|int|int|boolean|)", (void*) &GDGameLayer_initPathDrawing6))(this, absolute, fill, outline, thickness, true));
}


// Java overloaded method: C needs a different name
void GDGameLayer_initPathDrawing6(GDGameLayer* this, bool absolute, int32_t fill, int32_t outline, int32_t thickness, bool clearBetweenFrames) {
        J_VAR(GDPrimitiveDrawing*, drawing, J_X(GDPrimitiveDrawing_new()));
        J_S(J_SET(drawing->clearBetweenFrames, clearBetweenFrames));
        J_S(J_SET(drawing->absolute, absolute));
        J_S(({ void* c23_receiver = (void*) (drawing); ((typeof(&GDPrimitiveDrawing_color)) java_virtual_method(c23_receiver, "color", "color(boolean|int|)", (void*) &GDPrimitiveDrawing_color))(c23_receiver, true, fill); }));
        J_S(({ void* c23_receiver = (void*) (drawing); ((typeof(&GDPrimitiveDrawing_color)) java_virtual_method(c23_receiver, "color", "color(boolean|int|)", (void*) &GDPrimitiveDrawing_color))(c23_receiver, false, outline); }));
        J_S(J_SET(drawing->outlineSize, thickness));
        J_S(J_SET(this->primitiveDrawing, drawing));
}


void GDGameLayer_initRectanglePath(GDGameLayer* this, double width, double height, double horizontal, double vertical, bool clockwise, const char* corner, const char* easing) {
        J_S(J_SET(this->rectanglePath, J_X(GDRectanglePath_new8(this, width, height, horizontal, vertical, clockwise, corner, easing))));
}


// throws Exception
int32_t GDGameLayer_rectangleCoordinate(BasicArrayList* owners, const char* property) {
    GDGameLayer_staticInit();
        if (J_X(J_X(({ void* c23_receiver = (void*) (owners); ((typeof(&BasicArrayList_size)) java_virtual_method(c23_receiver, "size", "size()", (void*) &BasicArrayList_size))(c23_receiver); })) == 0)) {
            return 0;
        }
        J_VAR(GDGameLayer*, owner, J_X(((GDGameLayer*) J_X(({ void* c23_receiver = (void*) (owners); ((typeof(&BasicArrayList_get)) java_virtual_method(c23_receiver, "get", "get(int|)", (void*) &BasicArrayList_get))(c23_receiver, 0); })))));
        return J_X(J_X(JAVA_TO_INT32(J_X(JAVA_ROUND(J_X(({ void* c23_receiver = (void*) (J_F(owner->rectanglePath)); ((typeof(&GDRectanglePath_value)) java_virtual_method(c23_receiver, "value", "value(String|)", (void*) &GDRectanglePath_value))(c23_receiver, property); })))))));
}


// throws Exception
void GDGameLayer_initAbilityBar(GDGameLayer* this, const char* atlas, const char* names, int32_t width, int32_t height, int32_t x, int32_t y, int32_t size, int32_t spacing, bool vertical, bool keys) {
        J_S(J_SET(this->abilities, J_X(GDAbilityBar_new10(atlas, names, width, height, x, y, size, spacing, vertical, keys))));
        J_S(({ void* c23_receiver = (void*) (J_F(this->gdObject)); ((typeof(&GDObject_updateSize)) java_virtual_method(c23_receiver, "updateSize", "updateSize(int|int|)", (void*) &GDObject_updateSize))(c23_receiver, width, height); }));
        J_S(((typeof(&AllBinaryGameLayer_setWidth)) java_virtual_method(this, "setWidth", "setWidth(int|)", (void*) &AllBinaryGameLayer_setWidth))((void*) this, width));
        J_S(((typeof(&AllBinaryGameLayer_setHeight)) java_virtual_method(this, "setHeight", "setHeight(int|)", (void*) &AllBinaryGameLayer_setHeight))((void*) this, height));
}


GDViewControl* GDGameLayer_control(GDGameLayer* this) {
        if (J_X(J_F(this->viewControl) == J_LS(GDViewControl_staticInit(), GDViewControl_EMPTY))) {
            J_S(J_SET(this->viewControl, J_X(GDViewControl_new())));
        }
        return J_X(J_F(this->viewControl));
}


void GDGameLayer_initField(GDGameLayer* this, int32_t width, int32_t height, int32_t cellWidth, int32_t cellHeight) {
        J_S(J_SET(this->field, J_X(GDMarchingField_new(width, height, cellWidth, cellHeight))));
}


// throws Exception
void GDGameLayer_initResourceBar(GDGameLayer* this, int32_t maximum, double value) {
        J_S(J_SET(this->barMaximum, maximum));
        J_S(((typeof(&GDGameLayer_setBarValue)) java_virtual_method(this, "setBarValue", "setBarValue(double|)", (void*) &GDGameLayer_setBarValue))(this, value));
}


double GDGameLayer_barValue(GDGameLayer* this) {
        return J_X(J_F(this->barValue));
}


// throws Exception
void GDGameLayer_setBarValue(GDGameLayer* this, double value) {
        J_S(J_SET(this->barValue, J_X(JAVA_MAX(0, J_X(JAVA_MIN(value, J_F(this->barMaximum)))))));
        int32_t frame = J_X(J_X(JAVA_TO_INT32(J_X(JAVA_ROUND(J_F(this->barValue))))));
        if (J_X(({ void* c23_receiver = (void*) (J_F(this->gdObject)); ((typeof(&GDObject_setAnimationByIndex)) java_virtual_method(c23_receiver, "setAnimationByIndex", "setAnimationByIndex(int|)", (void*) &GDObject_setAnimationByIndex))(c23_receiver, frame); }))) {
            J_S(((typeof(&GDGameLayer_resetAnimation)) java_virtual_method(this, "resetAnimation", "resetAnimation()", (void*) &GDGameLayer_resetAnimation))(this));
        }
}


double GDGameLayer_score(GDGameLayer* this) {
        return J_X(J_F(this->score));
}


void GDGameLayer_setScore(GDGameLayer* this, double value) {
        J_S(J_SET(this->score, value));
        J_S(({ void* c23_receiver = (void*) (J_F(this->bitmapText)); ((typeof(&GDBitmapText_setText)) java_virtual_method(c23_receiver, "setText", "setText(String|)", (void*) &GDBitmapText_setText))(c23_receiver, J_X(java_concat("@", (J_X((J_X(value == ((double) (J_X(java_double_to_int64(value))))) ? J_X(java_string_of(J_X(java_double_to_int64(value)))) : J_X(java_string_of(value)))))))); }));
}


// throws Exception
void GDGameLayer_initScore(GDGameLayer* this, const char* asset, const char* metrics, int32_t width, int32_t height, int32_t rgb, double value) {
        J_S(((typeof(&GDGameLayer_initBitmapText)) java_virtual_method(this, "initBitmapText", "initBitmapText(String|String|double|int|int|String|)", (void*) &GDGameLayer_initBitmapText))(this, asset, metrics, 1.0, 0, 0xffffff, ""));
        J_S(({ void* c23_receiver = (void*) (J_F(this->bitmapText)); ((typeof(&GDBitmapText_colorGlyphs)) java_virtual_method(c23_receiver, "colorGlyphs", "colorGlyphs(String|int|)", (void*) &GDBitmapText_colorGlyphs))(c23_receiver, "0123456789-.", rgb); }));
        J_S(({ void* c23_receiver = (void*) (J_F(this->gdObject)); ((typeof(&GDObject_updateSize)) java_virtual_method(c23_receiver, "updateSize", "updateSize(int|int|)", (void*) &GDObject_updateSize))(c23_receiver, width, height); }));
        J_S(((typeof(&AllBinaryGameLayer_setWidth)) java_virtual_method(this, "setWidth", "setWidth(int|)", (void*) &AllBinaryGameLayer_setWidth))((void*) this, width));
        J_S(((typeof(&AllBinaryGameLayer_setHeight)) java_virtual_method(this, "setHeight", "setHeight(int|)", (void*) &AllBinaryGameLayer_setHeight))((void*) this, height));
        J_S(((typeof(&GDGameLayer_setScore)) java_virtual_method(this, "setScore", "setScore(double|)", (void*) &GDGameLayer_setScore))(this, value));
}


// throws Exception
void GDGameLayer_initScrollView(GDGameLayer* this, const char* asset, int32_t width, int32_t height, int32_t track, int32_t thumb) {
        J_S(J_SET(this->scrollView, J_X(GDScrollView_new5(asset, width, height, track, thumb))));
        J_S(({ void* c23_receiver = (void*) (J_F(this->gdObject)); ((typeof(&GDObject_updateSize)) java_virtual_method(c23_receiver, "updateSize", "updateSize(int|int|)", (void*) &GDObject_updateSize))(c23_receiver, width, height); }));
        J_S(((typeof(&AllBinaryGameLayer_setWidth)) java_virtual_method(this, "setWidth", "setWidth(int|)", (void*) &AllBinaryGameLayer_setWidth))((void*) this, width));
        J_S(((typeof(&AllBinaryGameLayer_setHeight)) java_virtual_method(this, "setHeight", "setHeight(int|)", (void*) &AllBinaryGameLayer_setHeight))((void*) this, height));
}


GDRichText* GDGameLayer_textStyle(GDGameLayer* this) {
        if (J_X(J_F(this->styledText) == J_LS(GDRichText_staticInit(), GDRichText_NONE))) {
            J_S(J_SET(this->styledText, J_X(GDRichText_new())));
        }
        return J_X(J_F(this->styledText));
}


void GDGameLayer_setTextGeometry(GDGameLayer* this, int32_t width, int32_t height) {
        J_S(({ void* c23_receiver = (void*) (J_F(this->gdObject)); ((typeof(&GDObject_updateSize)) java_virtual_method(c23_receiver, "updateSize", "updateSize(int|int|)", (void*) &GDObject_updateSize))(c23_receiver, width, height); }));
        J_S(((typeof(&AllBinaryGameLayer_setWidth)) java_virtual_method(this, "setWidth", "setWidth(int|)", (void*) &AllBinaryGameLayer_setWidth))((void*) this, width));
        J_S(((typeof(&AllBinaryGameLayer_setHeight)) java_virtual_method(this, "setHeight", "setHeight(int|)", (void*) &AllBinaryGameLayer_setHeight))((void*) this, height));
}


// throws Exception
void GDGameLayer_initBitmapText(GDGameLayer* this, const char* image, const char* metrics, double scale, int32_t wrap, int32_t tint, const char* initial) {
        if (J_X(J_F(this->bitmapText) == J_LS(GDBitmapText_staticInit(), GDBitmapText_EMPTY))) {
            J_S(J_SET(this->bitmapText, J_X(GDBitmapText_new6(image, metrics, scale, wrap, tint, initial))));
        }
}


// throws Exception
void GDGameLayer_reflect(GDGameLayer* this, GDGameLayer* source, int32_t x, int32_t y, int32_t opacity) {
        J_S(J_SET(this->mirrored, true));
        J_VAR(GDObject*, original, J_F(source->gdObject));
        J_S(J_SET(J_F(this->gdObject)->zOrder, J_X(J_F(original->zOrder) - 1)));
        J_S(((typeof(&GDGameLayer_setPosition)) java_virtual_method(this, "setPosition", "setPosition(int|int|int|)", (void*) &GDGameLayer_setPosition))(this, x, y, J_L(J_F(this->gdObject)->zOrder)));
        J_S(J_SET(J_F(this->gdObject)->opacity, J_X(JAVA_MAX(0, J_X(JAVA_MIN(255, opacity))))));
        J_S(J_SET(J_F(this->gdObject)->scaleX, J_F(original->scaleX)));
        if (J_X(J_F(original->animation) < J_X(java_array_length(J_F(this->initIndexedAnimationInterfaceArrayP))))) {
            J_S(J_SET(J_F(this->gdObject)->animation, J_F(original->animation)));
            J_S(({ auto jo1 = J_X(J_L((*JAVA_AT(J_F(this->initIndexedAnimationInterfaceArrayP), J_F(original->animation))))); ({ void* c23_receiver = (void*) (jo1); ((typeof(&IndexedAnimation_setFrame)) java_virtual_method(c23_receiver, "setFrame", "setFrame(int|)", (void*) &IndexedAnimation_setFrame))(c23_receiver, J_X(JAVA_CALL_AS(int32_t, J_L((*JAVA_AT(J_F(source->initIndexedAnimationInterfaceArrayP), J_F(original->animation)))), "getFrame"))); }); }));
        }
        J_S(({ void* c23_receiver = (void*) (J_F(this->gdObject)); ((typeof(&GDObject_setAngle3)) java_virtual_method(c23_receiver, "setAngle@3", "setAngle(short|GDGameLayer|)", (void*) &GDObject_setAngle3))(c23_receiver, J_X(((int16_t) (J_X(-J_X(({ void* c23_receiver = (void*) (original); ((typeof(&GDObject_Angle1)) java_virtual_method(c23_receiver, "Angle@1", "Angle()", (void*) &GDObject_Angle1))(c23_receiver); })))))), this); }));
        J_S(((typeof(&GDGameLayer_updateGDObject)) java_virtual_method(this, "updateGDObject", "updateGDObject(long|)", (void*) &GDGameLayer_updateGDObject))(this, 0));
}


void GDGameLayer_configureUnits(GDGameLayer* this, int32_t unitWidth, int32_t width, int32_t height) {
        if (J_X(J_F(this->unitWidth) == 0)) {
            J_S(J_SET(this->unitWidth, unitWidth));
            J_S(J_SET(this->fullWidth, width));
            J_S(({ void* c23_receiver = (void*) (J_F(this->gdObject)); ((typeof(&GDObject_updateSize)) java_virtual_method(c23_receiver, "updateSize", "updateSize(int|int|)", (void*) &GDObject_updateSize))(c23_receiver, width, height); }));
        }
}


void GDGameLayer_setUnits(GDGameLayer* this, double value) {
        if (J_X(J_F(this->unitWidth) > 0)) {
            J_S(({ void* c23_receiver = (void*) (J_F(this->gdObject)); ((typeof(&GDObject_updateSize)) java_virtual_method(c23_receiver, "updateSize", "updateSize(int|int|)", (void*) &GDObject_updateSize))(c23_receiver, J_X(JAVA_TO_INT32(J_X(JAVA_MAX(0, J_X(JAVA_MIN(J_F(this->fullWidth), J_X(value * ((double) J_F(this->unitWidth))))))))), J_L(J_F(this->gdObject)->height)); }));
        }
}


void GDGameLayer_configurePanel(GDGameLayer* this, int32_t left, int32_t top, int32_t right, int32_t bottom, bool tiled) {
        if (J_X(J_X(java_array_length(J_F(this->panelMargins))) == 0)) {
            J_S(J_SET(this->panelMargins, J_X(((int32_t*) JAVA_ARRAY_FROM(int32_t, 4, (int32_t[]){ left, top, right, bottom })))));
            J_S(J_SET(this->panelTiled, tiled));
        }
}


// throws Exception
void GDGameLayer_initGrid(GDGameLayer* this, const char* image, const char* atlas, int32_t columns, int32_t rows, int32_t size, const char* cells, const char* solid) {
        J_S(J_SET(this->worldImage, J_X(((GDWorldImage**) JAVA_ARRAY_FROM(GDWorldImage*, 1, (GDWorldImage*[]){ J_X(GDWorldImage_new(image)) })))));
        J_S(J_SET(this->grid, J_X(GDMutableGrid_new7(this, atlas, columns, rows, size, cells, solid))));
}


// throws Exception
void GDGameLayer_initTiledScene(GDGameLayer* this, const char* image, const char* map, const char* mode, int32_t index, double fps, double speed) {
        J_S(J_SET(this->worldImage, J_X(((GDWorldImage**) JAVA_ARRAY_FROM(GDWorldImage*, 1, (GDWorldImage*[]){ J_X(GDWorldImage_new(image)) })))));
        J_S(J_SET(this->tiledScene, J_X(GDTiledScene_new5(map, mode, index, fps, speed))));
}


void GDGameLayer_pathBox(GDGameLayer* this, int32_t x1, int32_t y1, int32_t x2, int32_t y2) {
        double sx = J_X(J_X(JAVA_ABS(J_L(J_F(this->gdObject)->scaleX))));
        double sy = J_X(J_X(JAVA_ABS(J_L(J_F(this->gdObject)->scaleY))));
        J_S(J_SET(this->pathLeft, J_X((J_X(J_X(JAVA_MIN(x1, x2)) - J_F(this->pathOriginX))) * sx)));
        J_S(J_SET(this->pathTop, J_X((J_X(J_X(JAVA_MIN(y1, y2)) - J_F(this->pathOriginY))) * sy)));
        J_S(J_SET(this->pathRight, J_X((J_X(J_X(JAVA_MAX(x1, x2)) - J_F(this->pathOriginX))) * sx)));
        J_S(J_SET(this->pathBottom, J_X((J_X(J_X(JAVA_MAX(y1, y2)) - J_F(this->pathOriginY))) * sy)));
        J_S(J_SET(this->hasPathBox, true));
}


bool GDGameLayer_hasPathBox(GDGameLayer* this) {
        return J_X(J_X(J_F(this->hasPathBox) && J_X(((int32_t) J_X(({ void* c23_receiver = (void*) (J_F(this->gdObject)); ((typeof(&GDObject_Angle1)) java_virtual_method(c23_receiver, "Angle@1", "Angle()", (void*) &GDObject_Angle1))(c23_receiver); }))) == 0)));
}


bool GDGameLayer_pathContact(GDGameLayer* this, GDGameLayer* other) {
        return J_X(J_X(J_X(J_X(J_X(({ auto jo1 = J_X(J_X(({ auto jo2 = J_X(J_X(((typeof(&AllBinaryLayer_getXP)) java_virtual_method(this, "getXP", "getXP()", (void*) &AllBinaryLayer_getXP))((void*) this))); ((double) jo2) + J_F(this->pathRight); }))); (bool) (jo1 >= J_X(({ auto jo3 = J_X(J_X(({ void* c23_receiver = (void*) (other); ((typeof(&AllBinaryLayer_getXP)) java_virtual_method(c23_receiver, "getXP", "getXP()", (void*) &AllBinaryLayer_getXP))(c23_receiver); }))); jo3 + J_F(other->pathLeft); }))); })) && J_X(({ auto jo4 = J_X(J_X(({ auto jo5 = J_X(J_X(({ void* c23_receiver = (void*) (other); ((typeof(&AllBinaryLayer_getXP)) java_virtual_method(c23_receiver, "getXP", "getXP()", (void*) &AllBinaryLayer_getXP))(c23_receiver); }))); jo5 + J_F(other->pathRight); }))); (bool) (jo4 >= J_X(({ auto jo6 = J_X(J_X(((typeof(&AllBinaryLayer_getXP)) java_virtual_method(this, "getXP", "getXP()", (void*) &AllBinaryLayer_getXP))((void*) this))); ((double) jo6) + J_F(this->pathLeft); }))); }))) && J_X(({ auto jo7 = J_X(J_X(({ auto jo8 = J_X(J_X(((typeof(&AllBinaryLayer_getYP)) java_virtual_method(this, "getYP", "getYP()", (void*) &AllBinaryLayer_getYP))((void*) this))); ((double) jo8) + J_F(this->pathBottom); }))); (bool) (jo7 >= J_X(({ auto jo9 = J_X(J_X(({ void* c23_receiver = (void*) (other); ((typeof(&AllBinaryLayer_getYP)) java_virtual_method(c23_receiver, "getYP", "getYP()", (void*) &AllBinaryLayer_getYP))(c23_receiver); }))); jo9 + J_F(other->pathTop); }))); }))) && J_X(({ auto jo10 = J_X(J_X(({ auto jo11 = J_X(J_X(({ void* c23_receiver = (void*) (other); ((typeof(&AllBinaryLayer_getYP)) java_virtual_method(c23_receiver, "getYP", "getYP()", (void*) &AllBinaryLayer_getYP))(c23_receiver); }))); jo11 + J_F(other->pathBottom); }))); (bool) (jo10 >= J_X(({ auto jo12 = J_X(J_X(((typeof(&AllBinaryLayer_getYP)) java_virtual_method(this, "getYP", "getYP()", (void*) &AllBinaryLayer_getYP))((void*) this))); ((double) jo12) + J_F(this->pathTop); }))); }))));
}


bool GDGameLayer_hasPathOrigin(GDGameLayer* this) {
        return J_X(J_X(J_F(this->pathFrame) && (J_X(J_X(J_F(this->pathOriginX) != 0.0) || J_X(J_F(this->pathOriginY) != 0.0)))));
}


int32_t GDGameLayer_spriteOriginX(GDGameLayer* this) {
        return J_X(J_X(JAVA_TO_INT32(J_X(JAVA_ROUND(J_X(J_F(this->pathOriginX) * J_X(JAVA_ABS(J_L(J_F(this->gdObject)->scaleX)))))))));
}


int32_t GDGameLayer_spriteOriginY(GDGameLayer* this) {
        return J_X(J_X(JAVA_TO_INT32(J_X(JAVA_ROUND(J_X(J_F(this->pathOriginY) * J_X(JAVA_ABS(J_L(J_F(this->gdObject)->scaleY)))))))));
}


bool GDGameLayer_pathContains(GDGameLayer* this, int32_t x, int32_t y) {
        double sx = J_X(J_X(JAVA_ABS(J_L(J_F(this->gdObject)->scaleX))));
        double sy = J_X(J_X(JAVA_ABS(J_L(J_F(this->gdObject)->scaleY))));
        double dx = J_X(J_X(({ auto jo1 = J_X(J_X(x - J_X(((typeof(&AllBinaryLayer_getXP)) java_virtual_method(this, "getXP", "getXP()", (void*) &AllBinaryLayer_getXP))((void*) this)))); ((double) (jo1)) + J_X(J_F(this->pathOriginX) * sx); })));
        double dy = J_X(J_X(({ auto jo2 = J_X(J_X(y - J_X(((typeof(&AllBinaryLayer_getYP)) java_virtual_method(this, "getYP", "getYP()", (void*) &AllBinaryLayer_getYP))((void*) this)))); ((double) (jo2)) + J_X(J_F(this->pathOriginY) * sy); })));
        return J_X(J_X(J_X(J_X(dx >= 0.0 && J_X(dx < J_X(J_L(J_F(this->gdObject)->width) * sx))) && dy >= 0.0) && J_X(dy < J_X(J_L(J_F(this->gdObject)->height) * sy))));
}


void GDGameLayer_pathFrame(GDGameLayer* this, GDWorldImage** frame, double originX, double originY) {
        J_S(J_SET(this->hasPathBox, false));
        J_S(J_SET(this->worldImage, frame));
        J_S(J_SET(this->pathFrame, true));
        J_S(J_SET(this->pathOriginX, originX));
        J_S(J_SET(this->pathOriginY, originY));
}


void GDGameLayer_setSliderAngle(GDGameLayer* this, int32_t angle) {
        J_S(J_SET(this->sliderAngle, J_X((J_X(({ void* c23_receiver = (void*) (J_X(GDCameraProjection_getInstance())); ((typeof(&GDCameraProjection_supportsSliderRotation)) java_virtual_method(c23_receiver, "supportsSliderRotation", "supportsSliderRotation()", (void*) &GDCameraProjection_supportsSliderRotation))(c23_receiver); })) ? angle : 0))));
}


int32_t GDGameLayer_sliderCoordinate(GDGameLayer* this, int32_t x, int32_t y, bool horizontal) {
        if (J_X(J_F(this->sliderAngle) == 0)) {
            return (horizontal ? x : y);
        }
        double centerX = J_X(J_X(((double) (J_X(({ auto jo1 = J_X(J_X(((typeof(&AllBinaryLayer_getXP)) java_virtual_method(this, "getXP", "getXP()", (void*) &AllBinaryLayer_getXP))((void*) this))); jo1 + J_X(((typeof(&AllBinaryLayer_getX2)) java_virtual_method(this, "getX2", "getX2()", (void*) &AllBinaryLayer_getX2))((void*) this)); })))) * 0.5));
        double centerY = J_X(J_X(((double) (J_X(({ auto jo2 = J_X(J_X(((typeof(&AllBinaryLayer_getYP)) java_virtual_method(this, "getYP", "getYP()", (void*) &AllBinaryLayer_getYP))((void*) this))); jo2 + J_X(((typeof(&AllBinaryLayer_getY2)) java_virtual_method(this, "getY2", "getY2()", (void*) &AllBinaryLayer_getY2))((void*) this)); })))) * 0.5));
        double angle = J_X(J_X(((J_F(this->sliderAngle)) * 3.14159265358979323846 / 180.0)));
        double dx = ((double) x) - centerX;
        double dy = ((double) y) - centerY;
        return J_X(J_X(JAVA_TO_INT32(J_X(JAVA_ROUND(J_X((horizontal ? J_X(J_X(centerX + J_X(dx * J_X(cos(angle)))) + J_X(dy * J_X(sin(angle)))) : J_X(J_X(centerY - J_X(dx * J_X(sin(angle)))) + J_X(dy * J_X(cos(angle)))))))))));
}


// throws Exception
void GDGameLayer_initSelector(GDGameLayer* this, const char* resource, int32_t total, int32_t unlocked, bool showStars, int32_t* positions) {
        if (J_X(J_F(this->selector) == J_LS(GDLevelSelector_staticInit(), GDLevelSelector_NONE))) {
            J_S(J_SET(this->selector, J_X(GDLevelSelector_new5(resource, total, unlocked, showStars, positions))));
        }
}


void GDGameLayer_beginMap(GDGameLayer* this, bool follow, bool round, bool rotate, double padding, double range, double speed, double left, double top, double areaWidth, double areaHeight, int32_t shiftX, int32_t shiftY, int64_t elapsed) {
        if (J_X(J_F(this->minimap) == J_LS(GDMinimap_staticInit(), GDMinimap_NONE))) {
            J_S(J_SET(this->minimap, J_X(GDMinimap_new())));
        }
        J_S(({ void* c23_receiver = (void*) (J_F(this->minimap)); ((typeof(&GDMinimap_begin)) java_virtual_method(c23_receiver, "begin", "begin(GDGameLayer|boolean|boolean|boolean|double|double|double|double|double|double|double|int|int|long|)", (void*) &GDMinimap_begin))(c23_receiver, this, follow, round, rotate, padding, range, speed, left, top, areaWidth, areaHeight, shiftX, shiftY, elapsed); }));
}


void GDGameLayer_configureCharacterSelector(GDGameLayer* this, const char** labels, int32_t* bounds, const char*** animations) {
        J_S(({ void* c23_receiver = (void*) (J_F(this->gdObject)); ((typeof(&GDObject_updateSize)) java_virtual_method(c23_receiver, "updateSize", "updateSize(int|int|)", (void*) &GDObject_updateSize))(c23_receiver, J_F((*JAVA_AT(bounds, 0))), J_F((*JAVA_AT(bounds, 1)))); }));
        J_S(((typeof(&GDGameLayer_updateSize)) java_virtual_method(this, "updateSize", "updateSize()", (void*) &GDGameLayer_updateSize))(this));
        J_S(J_SET(this->characterSelector, J_X(GDCharacterSelector_new(labels, bounds, animations))));
}


void GDGameLayer_configureWeaponHud(GDGameLayer* this, int32_t width, int32_t height, bool hotkeys) {
        J_S(J_SET(J_F(this->gdObject)->width, width));
        J_S(J_SET(J_F(this->gdObject)->height, height));
        J_S(J_SET(this->weaponHud, J_X(GDWeaponHud_new(width, height, hotkeys))));
}


void GDGameLayer_configureUpgradePicker(GDGameLayer* this, const char* title, const char* subtitle, const char* rerollText, int32_t rerolls, int32_t spacing, bool pause, bool darken, bool escape) {
        J_S(J_SET(this->upgradePicker, J_X(GDUpgradePicker_new(title, subtitle, rerollText, rerolls, spacing, pause, darken, escape))));
}


void GDGameLayer_configureCenteredText(GDGameLayer* this, int32_t width, int32_t height) {
        J_S(J_SET(this->centeredTextBox, true));
        J_S(J_SET(J_F(this->gdObject)->width, width));
        J_S(J_SET(J_F(this->gdObject)->height, height));
        J_S(((typeof(&GDGameLayer_updateSize)) java_virtual_method(this, "updateSize", "updateSize()", (void*) &GDGameLayer_updateSize))(this));
}


int32_t GDGameLayer_hitTop(GDGameLayer* this) {
        return J_X(J_X(({ auto jo1 = J_X(J_X(((typeof(&AllBinaryLayer_getYP)) java_virtual_method(this, "getYP", "getYP()", (void*) &AllBinaryLayer_getYP))((void*) this))); jo1 - (J_X((J_F(this->centeredTextBox) ? J_X(J_L(J_F(this->gdObject)->height) / 2) : 0))); })));
}


int32_t GDGameLayer_hitBottom(GDGameLayer* this) {
        return J_X(J_X(({ auto jo1 = J_X(J_X(((typeof(&AllBinaryLayer_getY2)) java_virtual_method(this, "getY2", "getY2()", (void*) &AllBinaryLayer_getY2))((void*) this))); jo1 - (J_X((J_F(this->centeredTextBox) ? J_X(J_L(J_F(this->gdObject)->height) / 2) : 0))); })));
}


// throws Exception
void GDGameLayer_configureTextBackdrop(GDGameLayer* this, const char* resource) {
        J_S(({ void* c23_receiver = (void*) (J_X(GDCameraProjection_getInstance())); ((typeof(&GDCameraProjection_textBackdrop)) java_virtual_method(c23_receiver, "textBackdrop", "textBackdrop(GDGameLayer|String|)", (void*) &GDCameraProjection_textBackdrop))(c23_receiver, this, resource); }));
}


void GDGameLayer_init(GDGameLayer* this, Animation* primitiveDrawing, BasicArrayList* gameLayerList, BasicArrayList* gameLayerDestroyedList, BasicArrayList* behaviorList, VelocityProperties* velocityInterface, RemoteInfo* remoteInfo, Group** groupInterface, const char* gdName, AnimationInterfaceFactoryInterface** animationInterfaceFactoryInterfaceArray, BasicAnimationInterfaceFactoryInterface** proceduralAnimationInterfaceFactoryInterfaceArray, Rectangle* layerInfo, Rectangle*** rectangleArrayOfArrays, ViewPosition* viewPosition, GDObject* gdObject, GDAnimationBehaviorBase* animationBehavior, bool rotationAdjustment) {
    GDGameLayer_register();
    GDGameLayer_staticInit();
        J_S(MultiPlayerGameLayer_init(&this->base, remoteInfo, groupInterface, gdName, layerInfo, ((ViewPositionBase*) viewPosition)));
        GDGameLayer_initFields(this);
        J_S(J_SET(this->primitiveDrawing, primitiveDrawing));
        J_S(J_SET(this->gameLayerList, gameLayerList));
        J_S(J_SET(this->gameLayerDestroyedList, gameLayerDestroyedList));
        J_S(J_SET(this->behaviorList, behaviorList));
        J_S(J_SET(this->gdObject, gdObject));
        J_S(J_SET(this->animationPaused, false));
        J_S(J_SET(this->projectWidth, false));
        J_S(J_SET(this->velocityInterface, velocityInterface));
        J_S(((typeof(&CollidableDestroyableDamageableLayer_initPositionXYZ)) java_virtual_method(this, "initPositionXYZ", "initPositionXYZ(int|int|int|)", (void*) &CollidableDestroyableDamageableLayer_initPositionXYZ))((void*) this, J_L(J_F(this->gdObject)->xP), J_L(J_F(this->gdObject)->yP), J_L(J_F(this->gdObject)->zOrder)));
        J_S(((typeof(&CollidableDestroyableDamageableLayer_initPosition)) java_virtual_method(this, "initPosition", "initPosition()", (void*) &CollidableDestroyableDamageableLayer_initPosition))((void*) this));
        J_S(J_SET(this->worldImage, J_F(gdObject->sharedFrame)));
        J_VAR(AnimationInterfaceFactoryInterface**, factories, J_X((J_X(J_X(java_array_length(J_F(this->worldImage))) == 0) ? animationInterfaceFactoryInterfaceArray : J_LS(GDGameLayer_staticInit(), GDGameLayer_SHARED_FRAME_FACTORY))));
        int32_t size = J_X(J_X(java_array_length(factories)));
        J_VAR(GDCameraProjection*, spriteProjection, J_X(GDCameraProjection_getInstance()));
        int32_t rasterLimit = J_X(J_X((J_X(AndroidUtil_isAndroid()) ? J_F(GDGameLayer_MAX_ANDROID_SPRITE_EDGE) : J_X((Integer_staticInit(), Integer_MAX_VALUE)))));
        int32_t targetWidth = J_X(J_X(({ void* c23_receiver = (void*) (J_F(this->gdObject)); ((typeof(&GDObject_Width)) java_virtual_method(c23_receiver, "Width", "Width(Graphics|)", (void*) &GDObject_Width))(c23_receiver, J_LS(NullGraphics_staticInit(), NullGraphics_NULL_GRAPHICS)); })));
        int32_t targetHeight = J_X(J_X(({ void* c23_receiver = (void*) (J_F(this->gdObject)); ((typeof(&GDObject_Height)) java_virtual_method(c23_receiver, "Height", "Height(Graphics|)", (void*) &GDObject_Height))(c23_receiver, J_LS(NullGraphics_staticInit(), NullGraphics_NULL_GRAPHICS)); })));
        int32_t longestSide = J_X(J_X(JAVA_MAX(targetWidth, targetHeight)));
        if (longestSide > rasterLimit && targetWidth > 0 && targetHeight > 0) {
            J_S(J_SET(this->spriteRasterWidth, J_X(JAVA_MAX(1, J_X(((int32_t) (J_X(java_int64_divide(((int64_t) targetWidth) * ((int64_t) rasterLimit), ((int64_t) longestSide))))))))));
            J_S(J_SET(this->spriteRasterHeight, J_X(JAVA_MAX(1, J_X(((int32_t) (J_X(java_int64_divide(((int64_t) targetHeight) * ((int64_t) rasterLimit), ((int64_t) longestSide))))))))));
        } else {
            J_S(J_SET(this->spriteRasterWidth, 0));
            J_S(J_SET(this->spriteRasterHeight, 0));
        }
        for (int32_t index = 0; index < size; index++) {
            J_VAR(const char*, animationName, J_X(({ void* c23_receiver = (void*) (J_F(this->gdObject)); ((typeof(&GDObject_getAnimationFromIndex)) java_virtual_method(c23_receiver, "getAnimationFromIndex", "getAnimationFromIndex(int|)", (void*) &GDObject_getAnimationFromIndex))(c23_receiver, index); })));
            J_VAR(ScaleProperties*, scaleProperties, J_X(ScaleProperties_new()));
            J_S(J_SET(scaleProperties->scaleX, J_X(J_L(J_F(this->gdObject)->initScaleX) * J_L(J_F(this->gdObject)->customScale))));
            J_S(J_SET(scaleProperties->scaleY, J_X(J_L(J_F(this->gdObject)->initScaleY) * J_L(J_F(this->gdObject)->customScale))));
            J_S(J_SET(scaleProperties->scaleWidth, J_X((J_X(J_F(this->spriteRasterWidth) > 0) ? J_F(this->spriteRasterWidth) : targetWidth))));
            J_S(J_SET(scaleProperties->scaleHeight, J_X((J_X(J_F(this->spriteRasterHeight) > 0) ? J_F(this->spriteRasterHeight) : targetHeight))));
            if (J_X(J_X(J_X(J_F(this->spriteRasterWidth) == 0) && J_X(animationName != J_L(J_X(StringUtil_getInstance())->EMPTY_STRING))) && J_X(J_X(java_string_indexOf(animationName, J_F(GDGameLayer_HACK_ANIMATION_NAME))) >= 0))) {
                J_S(J_SET(scaleProperties->shouldScale, true));
            }
            if (J_X(!(J_X(java_instanceof(J_F((*JAVA_AT(factories, index))), "CustomTextBoxIndexedAnimationFactory"))))) {
                J_S(AnimationInterfaceFactoryInterface_setInitialScale(J_F((*JAVA_AT(factories, index))), scaleProperties));
            }
        }
        J_S(J_SET(this->initIndexedAnimationInterfaceArrayP, J_X(({ void* c23_receiver = (void*) (animationBehavior); ((typeof(&GDAnimationBehaviorBase_initMethod)) java_virtual_method(c23_receiver, "init", "init(GDObject|AnimationInterfaceFactoryInterface[]|)", (void*) &GDAnimationBehaviorBase_initMethod))(c23_receiver, J_F(this->gdObject), factories); }))));
        {
            J_VAR(void*, java_iterable_7, (void*) (J_F(this->initIndexedAnimationInterfaceArrayP)));
            J_VAR(void*, java_iterator_7, java_is_array(java_iterable_7) ? nullptr : java_iterator_of(java_iterable_7));
            const int32_t java_length_7 = java_iterator_7 == nullptr ? java_array_length(java_iterable_7) : 0;
            for (int32_t java_index_7 = 0; java_iterator_7 == nullptr ? java_index_7 < java_length_7 : java_iterator_hasNext(java_iterator_7); java_index_7++) {
                J_VAR(IndexedAnimation*, animation, java_iterator_7 == nullptr ? J_F(((IndexedAnimation**) java_iterable_7)[java_index_7]) : (IndexedAnimation*) java_iterator_next(java_iterator_7));
            J_S(({ void* c23_receiver = (void*) (spriteProjection); ((typeof(&GDCameraProjection_prepareSprite)) java_virtual_method(c23_receiver, "prepareSprite", "prepareSprite(IndexedAnimation|)", (void*) &GDCameraProjection_prepareSprite))(c23_receiver, animation); }));
            }
        }
        J_S(((typeof(&GDGameLayer_setIndexedAnimationInterfaceArray)) java_virtual_method(this, "setIndexedAnimationInterfaceArray", "setIndexedAnimationInterfaceArray(IndexedAnimation[]|)", (void*) &GDGameLayer_setIndexedAnimationInterfaceArray))(this, J_F(this->initIndexedAnimationInterfaceArrayP)));
        if (J_X(J_X(J_X(({ void* c23_receiver = (void*) (J_L((*JAVA_AT(J_F(this->initIndexedAnimationInterfaceArrayP), 0)))); ((typeof(&IndexedAnimation_getSize)) java_virtual_method(c23_receiver, "getSize", "getSize()", (void*) &IndexedAnimation_getSize))(c23_receiver); })) >= 90) && rotationAdjustment)) {
            J_S(J_SET(this->resetAnimationBehavior, J_X(ResetRotationAnimationBehavior_getInstance())));
        } else {
            J_S(J_SET(this->resetAnimationBehavior, J_X(ResetAnimationBehavior_getInstance())));
        }
        J_S(({ void* c23_receiver = (void*) (animationBehavior); ((typeof(&GDAnimationBehaviorBase_add)) java_virtual_method(c23_receiver, "add", "add(GDGameLayer|)", (void*) &GDAnimationBehaviorBase_add))(c23_receiver, this); }));
        J_VAR0(GDTwodBehavior*, dimensionalBehavior);
        if (J_X(J_X(J_X(java_array_length(J_F(this->initIndexedAnimationInterfaceArrayP))) > 0) && J_X(({ void* c23_receiver = (void*) (J_L((*JAVA_AT(J_F(this->initIndexedAnimationInterfaceArrayP), 0)))); ((typeof(&Animation_isThreed)) java_virtual_method(c23_receiver, "isThreed", "isThreed()", (void*) &Animation_isThreed))(c23_receiver); })))) {
            J_S(J_SETV(dimensionalBehavior, J_X(GDThreedBehavior_new(animationBehavior, J_X(((RotationAnimation**) J_F(this->initIndexedAnimationInterfaceArrayP)))))));
        } else {
            J_S(J_SETV(dimensionalBehavior, J_X(GDTwodBehavior_new(animationBehavior))));
        }
        J_S(J_SET(this->dimensionalBehavior, dimensionalBehavior));
        J_S(J_SET(this->combatBaseBehaviorP, J_X(({ CombatBaseBehavior_staticInit(); auto jo1 = J_X(J_X(DamageableBaseBehavior_getInstance())); CombatBaseBehavior_new(jo1, J_X(GDDestroyableSimpleBehavior_new(this))); }))));
        J_S(({ void* c23_receiver = (void*) (J_F(this->dimensionalBehavior)); ((typeof(&GDTwodBehavior_reset)) java_virtual_method(c23_receiver, "reset", "reset(GDGameLayer|GDObject|)", (void*) &GDTwodBehavior_reset))(c23_receiver, this, gdObject); }));
        J_S(J_SET(this->rectangleArrayOfArrays, rectangleArrayOfArrays));
}

GDGameLayer* GDGameLayer_new(Animation* primitiveDrawing, BasicArrayList* gameLayerList, BasicArrayList* gameLayerDestroyedList, BasicArrayList* behaviorList, VelocityProperties* velocityInterface, RemoteInfo* remoteInfo, Group** groupInterface, const char* gdName, AnimationInterfaceFactoryInterface** animationInterfaceFactoryInterfaceArray, BasicAnimationInterfaceFactoryInterface** proceduralAnimationInterfaceFactoryInterfaceArray, Rectangle* layerInfo, Rectangle*** rectangleArrayOfArrays, ViewPosition* viewPosition, GDObject* gdObject, GDAnimationBehaviorBase* animationBehavior, bool rotationAdjustment) {
    GDGameLayer* this = JAVA_NEW(GDGameLayer);
    GDGameLayer_init(this, primitiveDrawing, gameLayerList, gameLayerDestroyedList, behaviorList, velocityInterface, remoteInfo, groupInterface, gdName, animationInterfaceFactoryInterfaceArray, proceduralAnimationInterfaceFactoryInterfaceArray, layerInfo, rectangleArrayOfArrays, viewPosition, gdObject, animationBehavior, rotationAdjustment);
    return this;
}


bool GDGameLayer_hasCollisionMask(GDGameLayer* this) {
        if (J_X(J_X(J_X(J_F(this->rectangleArrayOfArrays) != nullptr) && J_X(J_X(java_array_length(J_F(this->rectangleArrayOfArrays))) > 0)) && J_X(J_X(java_array_length(J_L((*JAVA_AT(J_F(this->rectangleArrayOfArrays), 0))))) > 0))) {
            return true;
        } else {
            return false;
        }
}


// throws Exception
void GDGameLayer_setGDObject(GDGameLayer* this, GDObject* gdObject) {
        this->assignment++;
        J_S(J_SET(this->gamepadTester, J_LS(GDGamepadTester_staticInit(), GDGamepadTester_NONE)));
        J_S(J_SET(this->strokeSurface, J_LS(GDStrokeSurface_staticInit(), GDStrokeSurface_EMPTY)));
        if (J_X(J_F(this->skeleton) != J_LS(GDSkeletalSprite_staticInit(), GDSkeletalSprite_EMPTY))) {
            J_S(J_SET(this->skeleton, J_LS(GDSkeletalSprite_staticInit(), GDSkeletalSprite_EMPTY)));
            J_S(J_SET(this->worldImage, J_LS(GDGameLayer_staticInit(), GDGameLayer_NO_WORLD_IMAGE)));
        }
        J_S(J_SET(this->spriteMask, this));
        J_S(J_SET(this->maskSource, false));
        int32_t size = J_X(J_X(java_array_length(J_F(this->initIndexedAnimationInterfaceArrayP))));
        for (int32_t index = 0; index < size; index++) {
            J_S(GDGameLayer_resetFrameTime(this, J_L((*JAVA_AT(J_F(this->initIndexedAnimationInterfaceArrayP), index)))));
            J_S(({ auto jo1 = J_X(J_L((*JAVA_AT(J_F(this->initIndexedAnimationInterfaceArrayP), index)))); ({ void* c23_receiver = (void*) (jo1); ((typeof(&IndexedAnimation_setFrame)) java_virtual_method(c23_receiver, "setFrame", "setFrame(int|)", (void*) &IndexedAnimation_setFrame))(c23_receiver, J_X(({ void* c23_receiver = (void*) (J_F(this->frameUtil)); ((typeof(&FrameUtil_getFrameForAngle)) java_virtual_method(c23_receiver, "getFrameForAngle", "getFrameForAngle(short|int|)", (void*) &FrameUtil_getFrameForAngle))(c23_receiver, ((int16_t) 0), 1); }))); }); }));
        }
        J_S(J_SET(gdObject->angleP, J_L(J_F(this->gdObject)->angleP)));
        J_S(({ void* c23_receiver = (void*) (J_X(({ void* c23_receiver = (void*) (J_F(this->dimensionalBehavior)); ((typeof(&GDTwodBehavior_getAnimationBehavior)) java_virtual_method(c23_receiver, "getAnimationBehavior", "getAnimationBehavior()", (void*) &GDTwodBehavior_getAnimationBehavior))(c23_receiver); }))); ((typeof(&GDAnimationBehaviorBase_setAnimationArray)) java_virtual_method(c23_receiver, "setAnimationArray", "setAnimationArray(IndexedAnimation[]|)", (void*) &GDAnimationBehaviorBase_setAnimationArray))(c23_receiver, J_F(this->initIndexedAnimationInterfaceArrayP)); }));
        J_S(((typeof(&GDGameLayer_setIndexedAnimationInterfaceArray)) java_virtual_method(this, "setIndexedAnimationInterfaceArray", "setIndexedAnimationInterfaceArray(IndexedAnimation[]|)", (void*) &GDGameLayer_setIndexedAnimationInterfaceArray))(this, J_F(this->initIndexedAnimationInterfaceArrayP)));
        J_S(({ void* c23_receiver = (void*) (J_F(this->dimensionalBehavior)); ((typeof(&GDTwodBehavior_reset)) java_virtual_method(c23_receiver, "reset", "reset(GDGameLayer|GDObject|)", (void*) &GDTwodBehavior_reset))(c23_receiver, this, gdObject); }));
        J_S(J_SET(this->gdObject, gdObject));
        J_S(J_SET(this->animationPaused, false));
        J_S(J_SET(this->projectWidth, false));
        J_S(J_SET(this->recolorizer, J_LS(GDRecolorizer_staticInit(), GDRecolorizer_EMPTY)));
        J_S(J_SET(this->mirrored, false));
        J_S(J_SET(this->emitters, J_LS(GDGameLayer_staticInit(), GDGameLayer_NO_EMITTERS)));
        J_S(((typeof(&CollidableDestroyableDamageableLayer_initPositionXYZ)) java_virtual_method(this, "initPositionXYZ", "initPositionXYZ(int|int|int|)", (void*) &CollidableDestroyableDamageableLayer_initPositionXYZ))((void*) this, J_L(J_F(this->gdObject)->xP), J_L(J_F(this->gdObject)->yP), J_L(J_F(this->gdObject)->zOrder)));
        J_S(((typeof(&CollidableDestroyableDamageableLayer_initPosition)) java_virtual_method(this, "initPosition", "initPosition()", (void*) &CollidableDestroyableDamageableLayer_initPosition))((void*) this));
        J_S(((typeof(&GDGameLayer_setDestroyed)) java_virtual_method(this, "setDestroyed", "setDestroyed(boolean|)", (void*) &GDGameLayer_setDestroyed))(this, false));
}


// throws Exception
void GDGameLayer_set(GDGameLayer* this, GL* gl) {
        int32_t size = J_X(J_X(java_array_length(J_F(this->initIndexedAnimationInterfaceArrayP))));
        J_VAR0(OpenGLSurfaceChangedInterface*, openGLSurfaceChangedInterface);
        for (int32_t index = 0; index < size; index++) {
            J_S(J_SETV(openGLSurfaceChangedInterface, J_X(((OpenGLSurfaceChangedInterface*) J_L((*JAVA_AT(J_F(this->initIndexedAnimationInterfaceArrayP), index)))))));
            J_S(OpenGLSurfaceChangedInterface_set(openGLSurfaceChangedInterface, gl));
        }
}


VelocityProperties* GDGameLayer_getVelocityProperties(GDGameLayer* this) {
        return J_X(J_F(this->velocityInterface));
}


void GDGameLayer_setRotation(GDGameLayer* this, int16_t angleAdjustment) {
        J_S(({ void* c23_receiver = (void*) (J_X(({ void* c23_receiver = (void*) (J_F(this->dimensionalBehavior)); ((typeof(&GDTwodBehavior_getAnimationBehavior)) java_virtual_method(c23_receiver, "getAnimationBehavior", "getAnimationBehavior()", (void*) &GDTwodBehavior_getAnimationBehavior))(c23_receiver); }))); ((typeof(&GDAnimationBehaviorBase_setRotation)) java_virtual_method(c23_receiver, "setRotation", "setRotation(GDGameLayer|short|)", (void*) &GDAnimationBehaviorBase_setRotation))(c23_receiver, this, angleAdjustment); }));
}


IndexedAnimation** GDGameLayer_getInitIndexedAnimationInterfaceArray(GDGameLayer* this) {
        return J_X(J_F(this->initIndexedAnimationInterfaceArrayP));
}


void GDGameLayer_setIndexedAnimationInterfaceArray(GDGameLayer* this, IndexedAnimation** animationInterface) {
        J_S(J_SET(this->indexedAnimationInterfaceArrayP, animationInterface));
}


IndexedAnimation** GDGameLayer_getIndexedAnimationInterfaceArray(GDGameLayer* this) {
        return J_X(J_F(this->indexedAnimationInterfaceArrayP));
}


IndexedAnimation* GDGameLayer_getIndexedAnimationInterface(GDGameLayer* this) {
        return J_X(J_L((*JAVA_AT(J_F(this->indexedAnimationInterfaceArrayP), J_L(J_F(this->gdObject)->animation)))));
}


CombatBaseBehavior* GDGameLayer_getCombatBaseBehavior(GDGameLayer* this) {
        return J_X(J_F(this->combatBaseBehaviorP));
}


// throws Exception
void GDGameLayer_damage(GDGameLayer* this, int32_t damage, int32_t damageType) {
        J_S(({ void* c23_receiver = (void*) (J_X(({ void* c23_receiver = (void*) (J_F(this->combatBaseBehaviorP)); ((typeof(&CombatBaseBehavior_getDamageableBaseBehavior)) java_virtual_method(c23_receiver, "getDamageableBaseBehavior", "getDamageableBaseBehavior()", (void*) &CombatBaseBehavior_getDamageableBaseBehavior))(c23_receiver); }))); ((typeof(&DamageableBaseBehavior_damage)) java_virtual_method(c23_receiver, "damage", "damage(int|int|)", (void*) &DamageableBaseBehavior_damage))(c23_receiver, damage, damageType); }));
}


// throws Exception
int32_t GDGameLayer_getDamage(GDGameLayer* this, int32_t damageType) {
        return J_X(J_X(({ void* c23_receiver = (void*) (J_X(({ void* c23_receiver = (void*) (J_F(this->combatBaseBehaviorP)); ((typeof(&CombatBaseBehavior_getDamageableBaseBehavior)) java_virtual_method(c23_receiver, "getDamageableBaseBehavior", "getDamageableBaseBehavior()", (void*) &CombatBaseBehavior_getDamageableBaseBehavior))(c23_receiver); }))); ((typeof(&DamageableBaseBehavior_getDamage)) java_virtual_method(c23_receiver, "getDamage", "getDamage(int|)", (void*) &DamageableBaseBehavior_getDamage))(c23_receiver, damageType); })));
}


// throws Exception
bool GDGameLayer_isDestroyed(GDGameLayer* this) {
        return J_X(J_X(({ void* c23_receiver = (void*) (J_X(({ void* c23_receiver = (void*) (J_F(this->combatBaseBehaviorP)); ((typeof(&CombatBaseBehavior_getDestroyableBaseBehavior)) java_virtual_method(c23_receiver, "getDestroyableBaseBehavior", "getDestroyableBaseBehavior()", (void*) &CombatBaseBehavior_getDestroyableBaseBehavior))(c23_receiver); }))); ((typeof(&DestroyableBaseBehavior_isDestroyed)) java_virtual_method(c23_receiver, "isDestroyed", "isDestroyed()", (void*) &DestroyableBaseBehavior_isDestroyed))(c23_receiver); })));
}


// throws Exception
void GDGameLayer_setDestroyed(GDGameLayer* this, bool destroyed) {
        J_S(({ void* c23_receiver = (void*) (J_F(this->gameLayerList)); ((typeof(&BasicArrayList_remove)) java_virtual_method(c23_receiver, "remove", "remove(Any|)", (void*) &BasicArrayList_remove))(c23_receiver, this); }));
        J_S(({ void* c23_receiver = (void*) (J_F(this->gameLayerDestroyedList)); ((typeof(&BasicArrayList_add)) java_virtual_method(c23_receiver, "add", "add(Any|)", (void*) &BasicArrayList_add))(c23_receiver, this); }));
        J_S(({ void* c23_receiver = (void*) (J_X(({ void* c23_receiver = (void*) (J_F(this->combatBaseBehaviorP)); ((typeof(&CombatBaseBehavior_getDestroyableBaseBehavior)) java_virtual_method(c23_receiver, "getDestroyableBaseBehavior", "getDestroyableBaseBehavior()", (void*) &CombatBaseBehavior_getDestroyableBaseBehavior))(c23_receiver); }))); ((typeof(&DestroyableBaseBehavior_setDestroyed)) java_virtual_method(c23_receiver, "setDestroyed", "setDestroyed(boolean|)", (void*) &DestroyableBaseBehavior_setDestroyed))(c23_receiver, destroyed); }));
}


void GDGameLayer_move(GDGameLayer* this) {
        int64_t velocityX = J_X(J_X(({ void* c23_receiver = (void*) (J_X(({ void* c23_receiver = (void*) (J_F(this->velocityInterface)); ((typeof(&BasicVelocityProperties_getVelocityXBasicDecimalP)) java_virtual_method(c23_receiver, "getVelocityXBasicDecimalP", "getVelocityXBasicDecimalP()", (void*) &BasicVelocityProperties_getVelocityXBasicDecimalP))(c23_receiver); }))); ((typeof(&BasicDecimal_getUnscaled)) java_virtual_method(c23_receiver, "getUnscaled", "getUnscaled()", (void*) &BasicDecimal_getUnscaled))(c23_receiver); })));
        int64_t velocityY = J_X(J_X(({ void* c23_receiver = (void*) (J_X(({ void* c23_receiver = (void*) (J_F(this->velocityInterface)); ((typeof(&BasicVelocityProperties_getVelocityYBasicDecimalP)) java_virtual_method(c23_receiver, "getVelocityYBasicDecimalP", "getVelocityYBasicDecimalP()", (void*) &BasicVelocityProperties_getVelocityYBasicDecimalP))(c23_receiver); }))); ((typeof(&BasicDecimal_getUnscaled)) java_virtual_method(c23_receiver, "getUnscaled", "getUnscaled()", (void*) &BasicDecimal_getUnscaled))(c23_receiver); })));
        J_S(J_SET(this->realX, J_X(J_F(this->realX) + velocityX)));
        J_S(J_SET(this->realY, J_X(J_F(this->realY) + velocityY)));
        int32_t scaleFactorValue = J_X(J_L(J_F(this->scaleFactorFactory)->DEFAULT_SCALE_VALUE));
        int32_t x = J_X(J_X(((int32_t) (J_X(java_int64_divide(J_F(this->realX), ((int64_t) scaleFactorValue)))))));
        int32_t y = J_X(J_X(((int32_t) (J_X(java_int64_divide(J_F(this->realY), ((int64_t) scaleFactorValue)))))));
        J_S(AllBinaryLayer_setPosition((void*) (&this->base), x, y, J_F(this->base.base.base.base.base.base.z)));
}


int32_t GDGameLayer_isMovingX(GDGameLayer* this) {
        return J_X(J_X((J_X(java_int32_divide(J_X(({ void* c23_receiver = (void*) (J_X(({ void* c23_receiver = (void*) (J_F(this->velocityInterface)); ((typeof(&BasicVelocityProperties_getVelocityXBasicDecimalP)) java_virtual_method(c23_receiver, "getVelocityXBasicDecimalP", "getVelocityXBasicDecimalP()", (void*) &BasicVelocityProperties_getVelocityXBasicDecimalP))(c23_receiver); }))); ((typeof(&BasicDecimal_getScaled)) java_virtual_method(c23_receiver, "getScaled", "getScaled()", (void*) &BasicDecimal_getScaled))(c23_receiver); })), J_F(this->SCALE_FACTOR))))));
}


int32_t GDGameLayer_isMovingY(GDGameLayer* this) {
        return J_X(J_X((J_X(java_int32_divide(J_X(({ void* c23_receiver = (void*) (J_X(({ void* c23_receiver = (void*) (J_F(this->velocityInterface)); ((typeof(&BasicVelocityProperties_getVelocityYBasicDecimalP)) java_virtual_method(c23_receiver, "getVelocityYBasicDecimalP", "getVelocityYBasicDecimalP()", (void*) &BasicVelocityProperties_getVelocityYBasicDecimalP))(c23_receiver); }))); ((typeof(&BasicDecimal_getScaled)) java_virtual_method(c23_receiver, "getScaled", "getScaled()", (void*) &BasicDecimal_getScaled))(c23_receiver); })), J_F(this->SCALE_FACTOR))))));
}


void GDGameLayer_setPosition(GDGameLayer* this, int32_t x, int32_t y, int32_t z) {
        J_S(AllBinaryLayer_setPosition((void*) (&this->base), x, y, z));
        int32_t scaleFactorValue = J_X(J_L(J_X(ScaleFactorFactory_getInstance())->DEFAULT_SCALE_VALUE));
        J_S(J_SET(this->realX, ((int64_t) (x * scaleFactorValue))));
        J_S(J_SET(this->realY, ((int64_t) (y * scaleFactorValue))));
}


void GDGameLayer_AddForceUsingPolarCoordinates4_1(GDGameLayer* this, double angle, double length, double clearing) {
        J_S(GDGameLayer_AddForceUsingPolarCoordinates(this, ((float) angle), ((float) length), ((float) clearing)));
}


// Java overloaded method: C needs a different name
void GDGameLayer_AddForceUsingPolarCoordinates4_2(GDGameLayer* this, float angle, float length, float clearing) {
        int16_t adjustedAngle = J_X(J_X((int16_t) java_double_to_int32(angle)));
        while (((int32_t) adjustedAngle) > 359) {
            adjustedAngle -= 360;
        }
        while (((int32_t) adjustedAngle) < 0) {
            adjustedAngle += 360;
        }
        J_S(J_SET(J_F(this->gdObject)->forceAngle, ((int32_t) adjustedAngle)));
        J_S(({ void* c23_receiver = (void*) (J_F(this->velocityInterface)); ((typeof(&VelocityProperties_setVelocityi)) java_virtual_method(c23_receiver, "setVelocityi", "setVelocityi(long|int|int|)", (void*) &VelocityProperties_setVelocityi))(c23_receiver, J_X(J_X(java_double_to_int64(length)) * ((int64_t) J_F(this->SCALE_FACTOR2))), ((int32_t) adjustedAngle), 0); }));
        if (clearing == 1.0f) {
            if (J_X(J_F(this->processor) == J_F(this->moveProcessor))) {
                J_S(J_SET(this->processor, J_X(JAVA_WITH_OUTER(this, GDGameLayer_MoveAndUpdateProcessor_new, this))));
            }
        }
}


int32_t GDGameLayer_linearVelocityAngle(GDGameLayer* this) {
        int64_t vx = J_X(J_X(({ void* c23_receiver = (void*) (J_X(({ void* c23_receiver = (void*) (J_X(((typeof(&GDGameLayer_getVelocityProperties)) java_virtual_method(this, "getVelocityProperties", "getVelocityProperties()", (void*) &GDGameLayer_getVelocityProperties))(this))); ((typeof(&BasicVelocityProperties_getVelocityXBasicDecimalP)) java_virtual_method(c23_receiver, "getVelocityXBasicDecimalP", "getVelocityXBasicDecimalP()", (void*) &BasicVelocityProperties_getVelocityXBasicDecimalP))(c23_receiver); }))); ((typeof(&BasicDecimal_getUnscaled)) java_virtual_method(c23_receiver, "getUnscaled", "getUnscaled()", (void*) &BasicDecimal_getUnscaled))(c23_receiver); })));
        int64_t vy = J_X(J_X(({ void* c23_receiver = (void*) (J_X(({ void* c23_receiver = (void*) (J_X(((typeof(&GDGameLayer_getVelocityProperties)) java_virtual_method(this, "getVelocityProperties", "getVelocityProperties()", (void*) &GDGameLayer_getVelocityProperties))(this))); ((typeof(&BasicVelocityProperties_getVelocityYBasicDecimalP)) java_virtual_method(c23_receiver, "getVelocityYBasicDecimalP", "getVelocityYBasicDecimalP()", (void*) &BasicVelocityProperties_getVelocityYBasicDecimalP))(c23_receiver); }))); ((typeof(&BasicDecimal_getUnscaled)) java_virtual_method(c23_receiver, "getUnscaled", "getUnscaled()", (void*) &BasicDecimal_getUnscaled))(c23_receiver); })));
        return J_X(J_X(JAVA_TO_INT32(J_X(JAVA_ROUND(J_X(((J_X(atan2(vy, vx))) * 180.0 / 3.14159265358979323846)))))));
}


void GDGameLayer_StopForce(GDGameLayer* this) {
        J_S(({ void* c23_receiver = (void*) (J_F(this->velocityInterface)); ((typeof(&VelocityProperties_setVelocityi)) java_virtual_method(c23_receiver, "setVelocityi", "setVelocityi(long|int|int|)", (void*) &VelocityProperties_setVelocityi))(c23_receiver, 0, 0, 0); }));
}


void GDGameLayer_AddForce3_1(GDGameLayer* this, double x, double y) {
        J_S(GDGameLayer_AddForce(this, J_X(JAVA_TO_INT32(J_X(JAVA_ROUND(x)))), J_X(JAVA_TO_INT32(J_X(JAVA_ROUND(y))))));
}


// Java overloaded method: C needs a different name
void GDGameLayer_AddForce3_2(GDGameLayer* this, int32_t x, int32_t y) {
        J_S(({ void* c23_receiver = (void*) (J_X(({ void* c23_receiver = (void*) (J_F(this->velocityInterface)); ((typeof(&BasicVelocityProperties_getVelocityXBasicDecimalP)) java_virtual_method(c23_receiver, "getVelocityXBasicDecimalP", "getVelocityXBasicDecimalP()", (void*) &BasicVelocityProperties_getVelocityXBasicDecimalP))(c23_receiver); }))); ((typeof(&BasicDecimal_setint)) java_virtual_method(c23_receiver, "setint", "setint(int|)", (void*) &BasicDecimal_setint))(c23_receiver, J_X(x * J_F(this->SCALE_FACTOR2))); }));
        J_S(({ void* c23_receiver = (void*) (J_X(({ void* c23_receiver = (void*) (J_F(this->velocityInterface)); ((typeof(&BasicVelocityProperties_getVelocityYBasicDecimalP)) java_virtual_method(c23_receiver, "getVelocityYBasicDecimalP", "getVelocityYBasicDecimalP()", (void*) &BasicVelocityProperties_getVelocityYBasicDecimalP))(c23_receiver); }))); ((typeof(&BasicDecimal_setint)) java_virtual_method(c23_receiver, "setint", "setint(int|)", (void*) &BasicDecimal_setint))(c23_receiver, J_X(y * J_F(this->SCALE_FACTOR2))); }));
}


void GDGameLayer_rememberPlacement(GDGameLayer* this) {
        J_S(J_SET(this->placementX, J_L(J_F(this->gdObject)->xP)));
        J_S(J_SET(this->placementY, J_L(J_F(this->gdObject)->yP)));
        J_S(J_SET(this->hasPlacement, true));
}


void GDGameLayer_restorePlacement(GDGameLayer* this) {
        if (J_X(J_F(this->titleMenu) != J_LS(GDTitleMenu_staticInit(), GDTitleMenu_EMPTY))) {
            J_S(({ void* c23_receiver = (void*) (J_F(this->titleMenu)); ((typeof(&GDTitleMenu_reset)) java_virtual_method(c23_receiver, "reset", "reset(GDGameLayer|)", (void*) &GDTitleMenu_reset))(c23_receiver, this); }));
        }
        if (J_X(J_F(this->upgradePicker) != J_LS(GDUpgradePicker_staticInit(), GDUpgradePicker_EMPTY))) {
            J_S(({ void* c23_receiver = (void*) (J_F(this->upgradePicker)); ((typeof(&GDUpgradePicker_reset)) java_virtual_method(c23_receiver, "reset", "reset()", (void*) &GDUpgradePicker_reset))(c23_receiver); }));
        }
        if (J_X(J_F(this->characterSelector) != J_LS(GDCharacterSelector_staticInit(), GDCharacterSelector_EMPTY))) {
            J_S(({ void* c23_receiver = (void*) (J_F(this->characterSelector)); ((typeof(&GDCharacterSelector_reset)) java_virtual_method(c23_receiver, "reset", "reset()", (void*) &GDCharacterSelector_reset))(c23_receiver); }));
        }
        if (J_X(J_F(this->gameOverDialog) != J_LS(GDGameOverDialog_staticInit(), GDGameOverDialog_EMPTY))) {
            J_S(({ void* c23_receiver = (void*) (J_F(this->gameOverDialog)); ((typeof(&GDGameOverDialog_reset)) java_virtual_method(c23_receiver, "reset", "reset()", (void*) &GDGameOverDialog_reset))(c23_receiver); }));
        }
        if (J_X(J_F(this->dialogueBox) != J_LS(GDDialogueBox_staticInit(), GDDialogueBox_EMPTY))) {
            J_S(({ void* c23_receiver = (void*) (J_F(this->dialogueBox)); ((typeof(&GDDialogueBox_reset)) java_virtual_method(c23_receiver, "reset", "reset()", (void*) &GDDialogueBox_reset))(c23_receiver); }));
        }
        J_S(J_SET(this->transition, J_LS(GDFlashTransition_staticInit(), GDFlashTransition_NONE)));
        J_S(J_SET(this->textEntryActive, false));
        J_S(J_SET(this->textEntryValue, ""));
        if (J_X(J_F(this->dialog) != J_LS(GDSettingsDialog_staticInit(), GDSettingsDialog_EMPTY))) {
            J_S(({ void* c23_receiver = (void*) (J_F(this->dialog)); ((typeof(&GDSettingsDialog_reset)) java_virtual_method(c23_receiver, "reset", "reset(GDGameLayer|)", (void*) &GDSettingsDialog_reset))(c23_receiver, this); }));
        }
        if (J_X(J_F(this->shop) != J_LS(GDShopDialog_staticInit(), GDShopDialog_EMPTY))) {
            J_S(({ void* c23_receiver = (void*) (J_F(this->shop)); ((typeof(&GDShopDialog_reset)) java_virtual_method(c23_receiver, "reset", "reset(GDGameLayer|)", (void*) &GDShopDialog_reset))(c23_receiver, this); }));
        }
        J_S(J_SET(this->floatingLabel, ""));
        if (J_F(this->hasPlacement)) {
            J_S(GDObject_setX(J_F(this->gdObject), J_F(this->placementX)));
            J_S(GDObject_setY(J_F(this->gdObject), J_F(this->placementY)));
            J_S(((typeof(&GDGameLayer_updatePosition)) java_virtual_method(this, "updatePosition", "updatePosition()", (void*) &GDGameLayer_updatePosition))(this));
        }
}


void GDGameLayer_updatePosition(GDGameLayer* this) {
        J_S(((typeof(&GDGameLayer_setPosition)) java_virtual_method(this, "setPosition", "setPosition(int|int|int|)", (void*) &GDGameLayer_setPosition))(this, J_L(J_F(this->gdObject)->xP), J_L(J_F(this->gdObject)->yP), J_L(J_F(this->gdObject)->zOrder)));
}


void GDGameLayer_updateSize(GDGameLayer* this) {
        J_S(((typeof(&AllBinaryGameLayer_setWidth)) java_virtual_method(this, "setWidth", "setWidth(int|)", (void*) &AllBinaryGameLayer_setWidth))((void*) this, J_L(J_F(this->gdObject)->width)));
        J_S(((typeof(&AllBinaryGameLayer_setHeight)) java_virtual_method(this, "setHeight", "setHeight(int|)", (void*) &AllBinaryGameLayer_setHeight))((void*) this, J_L(J_F(this->gdObject)->height)));
}


// throws Exception
void GDGameLayer_process(GDGameLayer* this, int64_t timeDelta) {
        J_S(({ void* c23_receiver = (void*) (J_F(this->processor)); ((typeof(&Processor_processt)) java_virtual_method(c23_receiver, "processt", "processt(long|)", (void*) &Processor_processt))(c23_receiver, timeDelta); }));
}


void GDGameLayer_updateGDObject(GDGameLayer* this, int64_t timeDelta) {
        J_S(GDObject_setX(J_F(this->gdObject), J_F(this->base.base.base.base.base.base.x)));
        J_S(GDObject_setY(J_F(this->gdObject), J_F(this->base.base.base.base.base.base.y)));
        J_S(((typeof(&GDGameLayer_updateRotation)) java_virtual_method(this, "updateRotation", "updateRotation(long|)", (void*) &GDGameLayer_updateRotation))(this, timeDelta));
        int32_t opacity = J_X(J_X(JAVA_TO_INT32(J_L(J_F(this->gdObject)->opacity))));
        if (opacity < 0) {
            opacity = 0;
        }
        int32_t size = J_X(J_X(java_array_length(J_F(this->initIndexedAnimationInterfaceArrayP))));
        for (int32_t index = 0; index < size; index++) {
            J_S(({ void* c23_receiver = (void*) (J_L((*JAVA_AT(J_F(this->initIndexedAnimationInterfaceArrayP), index)))); ((typeof(&Animation_setAlpha)) java_virtual_method(c23_receiver, "setAlpha", "setAlpha(int|)", (void*) &Animation_setAlpha))(c23_receiver, opacity); }));
            J_S(({ void* c23_receiver = (void*) (J_F(this->scalableProcessor)); ((typeof(&ScalableBaseProcessor_process)) java_virtual_method(c23_receiver, "process", "process(GDGameLayer|IndexedAnimation|)", (void*) &ScalableBaseProcessor_process))(c23_receiver, this, J_L((*JAVA_AT(J_F(this->initIndexedAnimationInterfaceArrayP), index)))); }));
            if (J_X(J_L(J_F(this->gdObject)->basicColor) != J_L(J_X(BasicColorFactory_getInstance())->NULL_COLOR))) {
                J_S(({ void* c23_receiver = (void*) (J_L((*JAVA_AT(J_F(this->initIndexedAnimationInterfaceArrayP), index)))); ((typeof(&Animation_changeBasicColor)) java_virtual_method(c23_receiver, "changeBasicColor", "changeBasicColor(BasicColor|)", (void*) &Animation_changeBasicColor))(c23_receiver, J_L(J_F(this->gdObject)->basicColor)); }));
            }
        }
}


// throws Exception
bool GDGameLayer_hasAnimationEnded(GDGameLayer* this) {
        J_VAR(IndexedAnimation*, current, J_L((*JAVA_AT(J_F(this->initIndexedAnimationInterfaceArrayP), J_L(J_F(this->gdObject)->animation)))));
        return J_X(J_X(GDIndividualAnimationBehavior_hasAnimationEnded(current)));
}


static void GDGameLayer_resetFrameTime(GDGameLayer* this, IndexedAnimation* animation) {
        if (J_X(java_instanceof(J_X(({ void* c23_receiver = (void*) (animation); ((typeof(&IndexedAnimation_getAnimationBehavior)) java_virtual_method(c23_receiver, "getAnimationBehavior", "getAnimationBehavior()", (void*) &IndexedAnimation_getAnimationBehavior))(c23_receiver); })), "IndexedAnimationBehavior"))) {
            J_VAR(IndexedAnimationBehavior*, behavior, J_X(((IndexedAnimationBehavior*) J_X(({ void* c23_receiver = (void*) (animation); ((typeof(&IndexedAnimation_getAnimationBehavior)) java_virtual_method(c23_receiver, "getAnimationBehavior", "getAnimationBehavior()", (void*) &IndexedAnimation_getAnimationBehavior))(c23_receiver); })))));
            J_S(J_SET(behavior->elapsedTime, 0LL));
        }
}


void GDGameLayer_pauseAnimation(GDGameLayer* this) {
        J_S(J_SET(this->pausedFrame, J_X(({ void* c23_receiver = (void*) (J_X(((typeof(&GDGameLayer_getIndexedAnimationInterface)) java_virtual_method(this, "getIndexedAnimationInterface", "getIndexedAnimationInterface()", (void*) &GDGameLayer_getIndexedAnimationInterface))(this))); ((typeof(&IndexedAnimation_getFrame)) java_virtual_method(c23_receiver, "getFrame", "getFrame()", (void*) &IndexedAnimation_getFrame))(c23_receiver); }))));
        J_S(J_SET(this->animationPaused, true));
}


void GDGameLayer_changeFrame(GDGameLayer* this, int32_t frame) {
        J_S(({ void* c23_receiver = (void*) (J_X(((typeof(&GDGameLayer_getIndexedAnimationInterface)) java_virtual_method(this, "getIndexedAnimationInterface", "getIndexedAnimationInterface()", (void*) &GDGameLayer_getIndexedAnimationInterface))(this))); ((typeof(&IndexedAnimation_setFrame)) java_virtual_method(c23_receiver, "setFrame", "setFrame(int|)", (void*) &IndexedAnimation_setFrame))(c23_receiver, frame); }));
        J_S(J_SET(this->pausedFrame, frame));
}


void GDGameLayer_advanceSingleFrame(GDGameLayer* this, int64_t delta, int32_t duration) {
        if (J_X(J_F(this->timedAnimation) != J_L(J_F(this->gdObject)->animation))) {
            J_S(J_SET(this->timedAnimation, J_L(J_F(this->gdObject)->animation)));
            J_S(J_SET(this->singleFrameElapsed, 0LL));
        }
        J_S(J_SET(this->singleFrameDuration, duration));
        if (J_X(J_X(J_X(!J_F(this->animationPaused)) && duration >= 0) && J_X(J_F(this->singleFrameElapsed) < ((int64_t) duration)))) {
            J_S(this->singleFrameElapsed = JAVA_NARROW(this->singleFrameElapsed, this->singleFrameElapsed + (J_X(JAVA_ROUND(J_X(delta * J_X(JAVA_ABS(J_X(((double) J_L(J_F(this->gdObject)->timeScale)))))))))));
        }
}


// throws Exception
bool GDGameLayer_singleFrameEnded(GDGameLayer* this) {
        if (J_X(J_F(this->timedAnimation) != J_L(J_F(this->gdObject)->animation))) {
            return false;
        }
        return J_X(J_X(J_X(J_F(this->singleFrameDuration) >= 0) && J_X(J_F(this->singleFrameElapsed) >= ((int64_t) J_F(this->singleFrameDuration)))));
}


void GDGameLayer_resetAnimation(GDGameLayer* this) {
        J_S(J_SET(this->pausedFrame, 0));
        J_S(J_SET(this->timedAnimation, -1));
        J_S(GDGameLayer_resetFrameTime(this, J_L((*JAVA_AT(J_F(this->initIndexedAnimationInterfaceArrayP), J_L(J_F(this->gdObject)->animation))))));
        J_S(({ void* c23_receiver = (void*) (J_F(this->resetAnimationBehavior)); ((typeof(&ResetAnimationBehavior_resetAnimation)) java_virtual_method(c23_receiver, "resetAnimation", "resetAnimation(IndexedAnimation[]|int|)", (void*) &ResetAnimationBehavior_resetAnimation))(c23_receiver, J_F(this->indexedAnimationInterfaceArrayP), J_L(J_F(this->gdObject)->animation)); }));
}


// throws Exception
void GDGameLayer_animate(GDGameLayer* this, int64_t timeDelta) {
        J_S(({ void* c23_receiver = (void*) (J_F(this->velocityBehavior)); ((typeof(&VelocityBehaviorBase_reduce)) java_virtual_method(c23_receiver, "reduce", "reduce(BasicVelocityProperties|int|int|)", (void*) &VelocityBehaviorBase_reduce))(c23_receiver, J_F(this->velocityInterface), 30, 100); }));
        if (J_X(J_L(J_F(this->gdObject)->video) != J_LS(GDVideoTimeline_staticInit(), GDVideoTimeline_EMPTY))) {
            J_VAR(GDVideoTimeline*, clip, J_L(J_F(this->gdObject)->video));
            J_S(({ void* c23_receiver = (void*) (clip); ((typeof(&GDVideoTimeline_advance)) java_virtual_method(c23_receiver, "advance", "advance(long|)", (void*) &GDVideoTimeline_advance))(c23_receiver, timeDelta); }));
            J_S(({ auto jo3 = J_X(J_F(this->gdObject)); J_SET(jo3->animation, J_X(({ void* c23_receiver = (void*) (clip); ((typeof(&GDVideoTimeline_strip)) java_virtual_method(c23_receiver, "strip", "strip()", (void*) &GDVideoTimeline_strip))(c23_receiver); }))); }));
            J_S(((typeof(&GDGameLayer_changeFrame)) java_virtual_method(this, "changeFrame", "changeFrame(int|)", (void*) &GDGameLayer_changeFrame))(this, J_X(({ void* c23_receiver = (void*) (clip); ((typeof(&GDVideoTimeline_offset)) java_virtual_method(c23_receiver, "offset", "offset()", (void*) &GDVideoTimeline_offset))(c23_receiver); }))));
        } else if (J_F(this->animationPaused)) {
            J_VAR(IndexedAnimation*, current, J_X(((typeof(&GDGameLayer_getIndexedAnimationInterface)) java_virtual_method(this, "getIndexedAnimationInterface", "getIndexedAnimationInterface()", (void*) &GDGameLayer_getIndexedAnimationInterface))(this)));
            if (J_X(J_X(J_X(({ auto jo1 = J_X(J_X(({ void* c23_receiver = (void*) (current); ((typeof(&IndexedAnimation_getFrame)) java_virtual_method(c23_receiver, "getFrame", "getFrame()", (void*) &IndexedAnimation_getFrame))(c23_receiver); }))); (bool) (jo1 != J_F(this->pausedFrame)); })) && J_X(J_F(this->pausedFrame) >= 0)) && J_X(({ auto jo2 = J_X(J_F(this->pausedFrame)); (bool) (jo2 < J_X(({ void* c23_receiver = (void*) (current); ((typeof(&IndexedAnimation_getSize)) java_virtual_method(c23_receiver, "getSize", "getSize()", (void*) &IndexedAnimation_getSize))(c23_receiver); }))); })))) {
                J_S(({ void* c23_receiver = (void*) (current); ((typeof(&IndexedAnimation_setFrame)) java_virtual_method(c23_receiver, "setFrame", "setFrame(int|)", (void*) &IndexedAnimation_setFrame))(c23_receiver, J_F(this->pausedFrame)); }));
            }
        } else {
            J_S(({ void* c23_receiver = (void*) (J_X(({ void* c23_receiver = (void*) (J_F(this->dimensionalBehavior)); ((typeof(&GDTwodBehavior_getAnimationBehavior)) java_virtual_method(c23_receiver, "getAnimationBehavior", "getAnimationBehavior()", (void*) &GDTwodBehavior_getAnimationBehavior))(c23_receiver); }))); ((typeof(&GDAnimationBehaviorBase_animate)) java_virtual_method(c23_receiver, "animate", "animate(GDObject|IndexedAnimation[]|long|)", (void*) &GDAnimationBehaviorBase_animate))(c23_receiver, J_F(this->gdObject), J_F(this->initIndexedAnimationInterfaceArrayP), timeDelta); }));
        }
        J_S(({ void* c23_receiver = (void*) (J_F(this->primitiveDrawing)); ((typeof(&Animation_nextFrame)) java_virtual_method(c23_receiver, "nextFrame", "nextFrame()", (void*) &Animation_nextFrame))(c23_receiver); }));
}


void GDGameLayer_updateRotation(GDGameLayer* this, int64_t timeDelta) {
        J_S(({ void* c23_receiver = (void*) (J_F(this->dimensionalBehavior)); ((typeof(&GDTwodBehavior_updateRotation)) java_virtual_method(c23_receiver, "updateRotation", "updateRotation(GDGameLayer|long|)", (void*) &GDTwodBehavior_updateRotation))(c23_receiver, this, timeDelta); }));
}


void GDGameLayer_setScaleWidth(GDGameLayer* this, float value) {
        J_S(J_SET(J_F(this->gdObject)->scaleX, value));
        J_S(J_SET(this->projectWidth, J_X(J_X(({ void* c23_receiver = (void*) (J_X(GDCameraProjection_getInstance())); ((typeof(&GDCameraProjection_supportsWidthScale)) java_virtual_method(c23_receiver, "supportsWidthScale", "supportsWidthScale()", (void*) &GDCameraProjection_supportsWidthScale))(c23_receiver); })) && J_X(J_F(this->scalableProcessor) == J_X(ScalableBaseProcessor_getInstance())))));
        if (J_X(!J_F(this->projectWidth))) {
            J_S(((typeof(&GDGameLayer_setScalable)) java_virtual_method(this, "setScalable", "setScalable()", (void*) &GDGameLayer_setScalable))(this));
            J_S(((typeof(&GDGameLayer_updateGDObject)) java_virtual_method(this, "updateGDObject", "updateGDObject(long|)", (void*) &GDGameLayer_updateGDObject))(this, 0));
        }
        J_S(((typeof(&GDGameLayer_updateSize)) java_virtual_method(this, "updateSize", "updateSize()", (void*) &GDGameLayer_updateSize))(this));
}


void GDGameLayer_setScalable(GDGameLayer* this) {
        J_S(J_SET(this->projectWidth, false));
        if (J_X(J_F(this->scalableProcessor) == J_X(ScalableBaseProcessor_getInstance()))) {
            int32_t size = J_X(J_X(java_array_length(J_F(this->initIndexedAnimationInterfaceArrayP))));
            for (int32_t index = 0; index < size; index++) {
                J_S(({ void* c23_receiver = (void*) (J_L((*JAVA_AT(J_F(this->initIndexedAnimationInterfaceArrayP), index)))); ((typeof(&Animation_setMaxScale)) java_virtual_method(c23_receiver, "setMaxScale", "setMaxScale(float|float|)", (void*) &Animation_setMaxScale))(c23_receiver, 5.0f, 5.0f); }));
            }
        }
        J_S(J_SET(this->scalableProcessor, J_X(ScalableProcessor_getInstance())));
}


// throws Exception
bool GDGameLayer_isDestination(GDGameLayer* this, GDGameLayer* gdGameLayer) {
        java_throw(J_X(java_exception_new("RuntimeException")));
}


// throws Exception
int32_t GDGameLayer_AnimationFrameCount(GDGameLayer* this) {
        return J_X(J_X(({ void* c23_receiver = (void*) (J_X(((typeof(&GDGameLayer_getIndexedAnimationInterface)) java_virtual_method(this, "getIndexedAnimationInterface", "getIndexedAnimationInterface()", (void*) &GDGameLayer_getIndexedAnimationInterface))(this))); ((typeof(&IndexedAnimation_getSize)) java_virtual_method(c23_receiver, "getSize", "getSize()", (void*) &IndexedAnimation_getSize))(c23_receiver); })));
}


void GDGameLayer_paint(GDGameLayer* this, Graphics* graphics) {
        J_S(((typeof(&GDGameLayer_paintView)) java_virtual_method(this, "paintView", "paintView(Graphics|int|int|boolean|)", (void*) &GDGameLayer_paintView))(this, graphics, J_F(this->viewOriginX), J_F(this->viewOriginY), false));
}


void GDGameLayer_paintView(GDGameLayer* this, Graphics* graphics, int32_t originX, int32_t originY, bool captured) {
        if (J_F(this->maskSource)) {
            return;
        }
        J_VAR(GDGameLayer*, source, J_F(this->spriteMask));
        if (J_X(J_X(source == this || J_X(!J_F(source->maskSource))) || J_X(J_F(source->assignment) != J_F(this->maskAssignment)))) {
            J_S(GDGameLayer_paintContents(this, graphics, originX, originY, captured));
            return;
        }
        J_VAR(GDObject*, mask, J_F(source->gdObject));
        int32_t width = J_X(J_X(JAVA_ROUND(J_X(J_F(mask->width) * J_X(JAVA_ABS(J_F(mask->scaleX)))))));
        int32_t height = J_X(J_X(JAVA_ROUND(J_X(J_F(mask->height) * J_X(JAVA_ABS(J_F(mask->scaleY)))))));
        if (width <= 0 || height <= 0) {
            return;
        }
        int32_t x = J_X(J_X(({ auto jo1 = J_X(J_X(({ auto jo2 = J_X(J_X(({ void* c23_receiver = (void*) (source); ((typeof(&AllBinaryLayer_getXP)) java_virtual_method(c23_receiver, "getXP", "getXP()", (void*) &AllBinaryLayer_getXP))(c23_receiver); }))); jo2 - (J_X((captured ? originX : J_F(source->viewOriginX)))); }))); jo1 - J_X(JAVA_TO_INT32(J_X(JAVA_ROUND(J_X(((double) width) * J_F(mask->maskAnchorX)))))); })));
        int32_t y = J_X(J_X(({ auto jo3 = J_X(J_X(({ auto jo4 = J_X(J_X(({ void* c23_receiver = (void*) (source); ((typeof(&AllBinaryLayer_getYP)) java_virtual_method(c23_receiver, "getYP", "getYP()", (void*) &AllBinaryLayer_getYP))(c23_receiver); }))); jo4 - (J_X((captured ? originY : J_F(source->viewOriginY)))); }))); jo3 - J_X(JAVA_TO_INT32(J_X(JAVA_ROUND(J_X(((double) height) * J_F(mask->maskAnchorY)))))); })));
        int32_t clipX = J_X(J_X(({ void* c23_receiver = (void*) (graphics); ((typeof(&Graphics_getClipX)) java_virtual_method(c23_receiver, "getClipX", "getClipX()", (void*) &Graphics_getClipX))(c23_receiver); })));
        int32_t clipY = J_X(J_X(({ void* c23_receiver = (void*) (graphics); ((typeof(&Graphics_getClipY)) java_virtual_method(c23_receiver, "getClipY", "getClipY()", (void*) &Graphics_getClipY))(c23_receiver); })));
        int32_t clipWidth = J_X(J_X(({ void* c23_receiver = (void*) (graphics); ((typeof(&Graphics_getClipWidth)) java_virtual_method(c23_receiver, "getClipWidth", "getClipWidth()", (void*) &Graphics_getClipWidth))(c23_receiver); })));
        int32_t clipHeight = J_X(J_X(({ void* c23_receiver = (void*) (graphics); ((typeof(&Graphics_getClipHeight)) java_virtual_method(c23_receiver, "getClipHeight", "getClipHeight()", (void*) &Graphics_getClipHeight))(c23_receiver); })));
        J_VAR(GDCameraProjection*, projection, J_X(GDCameraProjection_getInstance()));
        int32_t saved = J_X(J_X(({ void* c23_receiver = (void*) (projection); ((typeof(&GDCameraProjection_clipViewport)) java_virtual_method(c23_receiver, "clipViewport", "clipViewport(Graphics|int|int|int|int|)", (void*) &GDCameraProjection_clipViewport))(c23_receiver, graphics, x, y, width, height); })));
        {
        JAVA_TRY_BEGIN(jtry1);
        if (setjmp(jtry1.jumpBuffer) == 0) {
            J_S(GDGameLayer_paintContents(this, graphics, originX, originY, captured));
        }
        java_try_leave(&jtry1);
        {
            J_S(({ void* c23_receiver = (void*) (projection); ((typeof(&GDCameraProjection_restoreViewport)) java_virtual_method(c23_receiver, "restoreViewport", "restoreViewport(Graphics|int|int|int|int|int|)", (void*) &GDCameraProjection_restoreViewport))(c23_receiver, graphics, saved, clipX, clipY, clipWidth, clipHeight); }));
        }
        java_try_rethrow(&jtry1);
        }
}


static void GDGameLayer_paintContents(GDGameLayer* this, Graphics* graphics, int32_t originX, int32_t originY, bool captured) {
        if (J_X(!J_F(this->sceneLayerVisible))) {
            return;
        }
        if (J_X(J_X(java_array_length(J_F(this->transition))) != 0)) {
            J_S(({ void* c23_receiver = (void*) (J_L((*JAVA_AT(J_F(this->transition), 0)))); ((typeof(&GDFlashTransition_paint)) java_virtual_method(c23_receiver, "paint", "paint(Graphics|)", (void*) &GDFlashTransition_paint))(c23_receiver, graphics); }));
            return;
        }
        if (J_X(J_F(this->lightMap) != J_LS(GDLightMap_staticInit(), GDLightMap_NONE))) {
            J_S(({ void* c23_receiver = (void*) (J_F(this->lightMap)); ((typeof(&GDLightMap_paint)) java_virtual_method(c23_receiver, "paint", "paint(Graphics|)", (void*) &GDLightMap_paint))(c23_receiver, graphics); }));
            return;
        }
        if (J_X(J_F(this->chatBubble) != J_LS(GDChatBubble_staticInit(), GDChatBubble_NONE))) {
            J_S(({ void* c23_receiver = (void*) (J_F(this->chatBubble)); ((typeof(&GDChatBubble_paint)) java_virtual_method(c23_receiver, "paint", "paint(Graphics|GDGameLayer|)", (void*) &GDChatBubble_paint))(c23_receiver, graphics, this); }));
            return;
        }
        { JAVA_TRY_BEGIN(jtry2); if (setjmp(jtry2.jumpBuffer) == 0) {
            J_S(AllBinaryGameLayer_paintFirst((void*) (&this->base), graphics));
            J_VAR(ViewPositionBase*, viewPosition, J_X(((typeof(&AllBinaryLayer_getViewPosition)) java_virtual_method(this, "getViewPosition", "getViewPosition()", (void*) &AllBinaryLayer_getViewPosition))((void*) this)));
            int32_t x = J_X(J_X(J_X(({ void* c23_receiver = (void*) (viewPosition); ((typeof(&GPoint_getX)) java_virtual_method(c23_receiver, "getX", "getX()", (void*) &GPoint_getX))(c23_receiver); })) - originX));
            int32_t y = J_X(J_X(J_X(({ void* c23_receiver = (void*) (viewPosition); ((typeof(&GPoint_getY)) java_virtual_method(c23_receiver, "getY", "getY()", (void*) &GPoint_getY))(c23_receiver); })) - originY));
            if (J_X(J_F(this->strokeSurface) != J_LS(GDStrokeSurface_staticInit(), GDStrokeSurface_EMPTY))) {
                J_S(({ void* c23_receiver = (void*) (J_F(this->strokeSurface)); ((typeof(&GDStrokeSurface_paint)) java_virtual_method(c23_receiver, "paint", "paint(Graphics|int|int|)", (void*) &GDStrokeSurface_paint))(c23_receiver, graphics, x, y); }));
                return;
            }
            if (J_X(J_X(!captured && J_X(J_F(this->renderView) != J_LS(GDRenderView_staticInit(), GDRenderView_EMPTY))) && J_X(({ void* c23_receiver = (void*) (J_F(this->renderView)); ((typeof(&GDRenderView_paint)) java_virtual_method(c23_receiver, "paint", "paint(Graphics|int|int|int|int|)", (void*) &GDRenderView_paint))(c23_receiver, graphics, x, y, J_L(J_F(this->gdObject)->width), J_L(J_F(this->gdObject)->height)); })))) {
                return;
            }
            double zoom = J_X(J_X((captured ? 1.0 : J_F(this->viewZoom))));
            J_VAR(GDCameraProjection*, projection, J_X(GDCameraProjection_getInstance()));
            float widthScale = J_X(J_X((J_F(this->projectWidth) ? J_X(JAVA_ABS(J_L(J_F(this->gdObject)->scaleX))) : 1.0f)));
            if (widthScale == 0.0f) {
                return;
            }
            J_VAR(Graphics*, spriteGraphics, J_X((widthScale == 1.0f ? graphics : J_X(({ void* c23_receiver = (void*) (projection); ((typeof(&GDCameraProjection_scaleWidth)) java_virtual_method(c23_receiver, "scaleWidth", "scaleWidth(Graphics|float|int|)", (void*) &GDCameraProjection_scaleWidth))(c23_receiver, graphics, widthScale, x); })))));
            if (J_F(this->mirrored)) {
                J_S(({ void* c23_receiver = (void*) (projection); ((typeof(&GDCameraProjection_reflect)) java_virtual_method(c23_receiver, "reflect", "reflect(Graphics|double|int|int|)", (void*) &GDCameraProjection_reflect))(c23_receiver, graphics, zoom, y, J_L(J_F(this->gdObject)->height)); }));
            } else if (zoom != 1.0) {
                J_S(({ void* c23_receiver = (void*) (projection); ((typeof(&GDCameraProjection_transform)) java_virtual_method(c23_receiver, "transform", "transform(Graphics|double|)", (void*) &GDCameraProjection_transform))(c23_receiver, graphics, zoom); }));
            }
            if (J_X(J_F(this->sliderAngle) != 0)) {
                J_S(({ auto jo1 = J_X(J_F(this->sliderAngle)); auto jo2 = J_X(J_X(x + J_X((J_X(({ auto jo3 = J_X(J_X(((typeof(&AllBinaryLayer_getX2)) java_virtual_method(this, "getX2", "getX2()", (void*) &AllBinaryLayer_getX2))((void*) this))); jo3 - J_X(((typeof(&AllBinaryLayer_getXP)) java_virtual_method(this, "getXP", "getXP()", (void*) &AllBinaryLayer_getXP))((void*) this)); }))) / 2))); ({ void* c23_receiver = (void*) (projection); ((typeof(&GDCameraProjection_rotateSlider)) java_virtual_method(c23_receiver, "rotateSlider", "rotateSlider(Graphics|double|int|int|int|)", (void*) &GDCameraProjection_rotateSlider))(c23_receiver, graphics, zoom, jo1, jo2, J_X(y + J_X((J_X(({ auto jo4 = J_X(J_X(((typeof(&AllBinaryLayer_getY2)) java_virtual_method(this, "getY2", "getY2()", (void*) &AllBinaryLayer_getY2))((void*) this))); jo4 - J_X(((typeof(&AllBinaryLayer_getYP)) java_virtual_method(this, "getYP", "getYP()", (void*) &AllBinaryLayer_getYP))((void*) this)); }))) / 2))); }); }));
            }
            J_VAR(GDRecolorizer*, palette, J_F(this->recolorizer));
            bool fade = J_X(J_X(J_X(J_L(J_F(this->gdObject)->opacity) < 255) && (J_X(((bool) (J_X(palette == J_LS(GDRecolorizer_staticInit(), GDRecolorizer_EMPTY)) ? J_X(J_X(java_array_length(J_F(this->worldImage))) == 0) : J_X(J_F(this->tiledImage) || J_X(J_X(java_array_length(J_F(this->panelMargins))) > 0))))))));
            float previousAlpha = J_X(J_X((fade ? J_X(({ void* c23_receiver = (void*) (projection); ((typeof(&GDCameraProjection_beginOpacity)) java_virtual_method(c23_receiver, "beginOpacity", "beginOpacity(Graphics|float|)", (void*) &GDCameraProjection_beginOpacity))(c23_receiver, graphics, J_X(JAVA_MAX(0.0f, J_X(J_L(J_F(this->gdObject)->opacity) / 255.0f)))); })) : 1.0f)));
            {
            JAVA_TRY_BEGIN(jtry3);
            volatile int32_t jexit3 = 0;
            if (setjmp(jtry3.jumpBuffer) == 0) {
                if (J_X(J_F(this->field) != J_LS(GDMarchingField_staticInit(), GDMarchingField_EMPTY))) {
                    J_S(({ void* c23_receiver = (void*) (J_F(this->field)); ((typeof(&GDMarchingField_paintFill)) java_virtual_method(c23_receiver, "paintFill", "paintFill(Graphics|)", (void*) &GDMarchingField_paintFill))(c23_receiver, graphics); }));
                }
                if (J_X(J_X(J_F(this->fieldMask) != J_LS(GDMarchingField_staticInit(), GDMarchingField_EMPTY)) && J_X(J_X(java_array_length(J_F(this->worldImage))) > 0))) {
                    J_S(({ void* c23_receiver = (void*) (J_F(this->fieldMask)); ((typeof(&GDMarchingField_paint)) java_virtual_method(c23_receiver, "paint", "paint(Graphics|GDWorldImage|int|int|)", (void*) &GDMarchingField_paint))(c23_receiver, spriteGraphics, J_L((*JAVA_AT(J_F(this->worldImage), 0))), x, y); }));
                    { jexit3 = 1; goto jfinally3; }
                }
                if (J_X(J_X(java_array_length(J_F(this->emitters))) != 0)) {
                    J_S(({ void* c23_receiver = (void*) (J_L((*JAVA_AT(J_F(this->emitters), 0)))); ((typeof(&GDParticleEmitter_paint)) java_virtual_method(c23_receiver, "paint", "paint(Graphics|int|int|)", (void*) &GDParticleEmitter_paint))(c23_receiver, graphics, x, y); }));
                    { jexit3 = 1; goto jfinally3; }
                }
                if (J_X(J_F(this->pathOverlay) != J_LS(GDPathMotion_staticInit(), GDPathMotion_EMPTY))) {
                    J_S(({ void* c23_receiver = (void*) (J_F(this->pathOverlay)); ((typeof(&GDPathMotion_paint)) java_virtual_method(c23_receiver, "paint", "paint(GDGameLayer|Graphics|int|int|)", (void*) &GDPathMotion_paint))(c23_receiver, this, graphics, x, y); }));
                }
                if (J_X(J_F(this->viewControl) != J_LS(GDViewControl_staticInit(), GDViewControl_EMPTY))) {
                    J_S(({ void* c23_receiver = (void*) (J_F(this->viewControl)); ((typeof(&GDViewControl_paint)) java_virtual_method(c23_receiver, "paint", "paint(Graphics|int|int|)", (void*) &GDViewControl_paint))(c23_receiver, graphics, x, y); }));
                    { jexit3 = 1; goto jfinally3; }
                }
                if (J_X(J_F(this->dialogueBox) != J_LS(GDDialogueBox_staticInit(), GDDialogueBox_EMPTY))) {
                    J_S(({ void* c23_receiver = (void*) (J_F(this->dialogueBox)); ((typeof(&GDDialogueBox_paint)) java_virtual_method(c23_receiver, "paint", "paint(Graphics|int|int|int|int|)", (void*) &GDDialogueBox_paint))(c23_receiver, graphics, x, y, J_L(J_F(this->gdObject)->width), J_L(J_F(this->gdObject)->height)); }));
                    { jexit3 = 1; goto jfinally3; }
                }
                if (J_X(J_F(this->gameOverDialog) != J_LS(GDGameOverDialog_staticInit(), GDGameOverDialog_EMPTY))) {
                    J_S(({ void* c23_receiver = (void*) (J_F(this->gameOverDialog)); ((typeof(&GDGameOverDialog_paint)) java_virtual_method(c23_receiver, "paint", "paint(Graphics|int|int|int|int|)", (void*) &GDGameOverDialog_paint))(c23_receiver, graphics, x, y, J_L(J_F(this->gdObject)->width), J_L(J_F(this->gdObject)->height)); }));
                    { jexit3 = 1; goto jfinally3; }
                }
                if (J_X(J_F(this->questPanel) != J_LS(GDQuestUI_Panel_staticInit(), GDQuestUI_Panel_EMPTY))) {
                    J_S(({ void* c23_receiver = (void*) (J_F(this->questPanel)); ((typeof(&GDQuestUI_Panel_paint)) java_virtual_method(c23_receiver, "paint", "paint(Graphics|int|int|)", (void*) &GDQuestUI_Panel_paint))(c23_receiver, graphics, x, y); }));
                    { jexit3 = 1; goto jfinally3; }
                }
                if (J_X(J_F(this->characterSelector) != J_LS(GDCharacterSelector_staticInit(), GDCharacterSelector_EMPTY))) {
                    J_S(({ void* c23_receiver = (void*) (J_F(this->characterSelector)); ((typeof(&GDCharacterSelector_paint)) java_virtual_method(c23_receiver, "paint", "paint(Graphics|int|int|)", (void*) &GDCharacterSelector_paint))(c23_receiver, graphics, x, y); }));
                    { jexit3 = 1; goto jfinally3; }
                }
                if (J_X(J_F(this->weaponHud) != J_LS(GDWeaponHud_staticInit(), GDWeaponHud_EMPTY))) {
                    J_S(({ auto jo5 = J_X(J_F(this->weaponHud)); ({ void* c23_receiver = (void*) (jo5); ((typeof(&GDWeaponHud_paint)) java_virtual_method(c23_receiver, "paint", "paint(Graphics|int|int|long|)", (void*) &GDWeaponHud_paint))(c23_receiver, graphics, x, y, J_X(java_current_time_millis())); }); }));
                    { jexit3 = 1; goto jfinally3; }
                }
                if (J_X(J_X(java_array_length(J_F(this->gamepadTester))) > 0)) {
                    J_S(({ void* c23_receiver = (void*) (J_L((*JAVA_AT(J_F(this->gamepadTester), 0)))); ((typeof(&GDGamepadTester_paint)) java_virtual_method(c23_receiver, "paint", "paint(Graphics|GDGameLayer|int|int|)", (void*) &GDGamepadTester_paint))(c23_receiver, graphics, this, x, y); }));
                    { jexit3 = 1; goto jfinally3; }
                }
                if (J_X(J_F(this->upgradePicker) != J_LS(GDUpgradePicker_staticInit(), GDUpgradePicker_EMPTY))) {
                    J_S(({ void* c23_receiver = (void*) (J_F(this->upgradePicker)); ((typeof(&GDUpgradePicker_paint)) java_virtual_method(c23_receiver, "paint", "paint(Graphics|int|int|int|int|)", (void*) &GDUpgradePicker_paint))(c23_receiver, graphics, x, y, J_L(J_F(this->gdObject)->width), J_L(J_F(this->gdObject)->height)); }));
                    { jexit3 = 1; goto jfinally3; }
                }
                if (J_X(J_F(this->abilities) != J_LS(GDAbilityBar_staticInit(), GDAbilityBar_EMPTY))) {
                    J_S(({ void* c23_receiver = (void*) (J_F(this->abilities)); ((typeof(&GDAbilityBar_paint)) java_virtual_method(c23_receiver, "paint", "paint(Graphics|int|int|)", (void*) &GDAbilityBar_paint))(c23_receiver, graphics, x, y); }));
                    { jexit3 = 1; goto jfinally3; }
                }
                if (J_X(J_X(J_F(this->buttonEffect) != J_LS(GDButtonEffect_staticInit(), GDButtonEffect_EMPTY)) && J_X(({ void* c23_receiver = (void*) (J_F(this->buttonEffect)); ((typeof(&GDButtonEffect_paint)) java_virtual_method(c23_receiver, "paint", "paint(Graphics|int|int|)", (void*) &GDButtonEffect_paint))(c23_receiver, graphics, x, y); })))) {
                    { jexit3 = 1; goto jfinally3; }
                }
                if (J_X(J_F(this->scrollView) != J_LS(GDScrollView_staticInit(), GDScrollView_EMPTY))) {
                    J_S(({ void* c23_receiver = (void*) (J_F(this->scrollView)); ((typeof(&GDScrollView_paint)) java_virtual_method(c23_receiver, "paint", "paint(Graphics|int|int|)", (void*) &GDScrollView_paint))(c23_receiver, graphics, x, y); }));
                    { jexit3 = 1; goto jfinally3; }
                }
                if (J_X(J_X(J_F(this->styledText) != J_LS(GDRichText_staticInit(), GDRichText_NONE)) && J_X(({ void* c23_receiver = (void*) (J_F(this->styledText)); ((typeof(&GDRichText_paint)) java_virtual_method(c23_receiver, "paint", "paint(Graphics|GDGameLayer|int|int|)", (void*) &GDRichText_paint))(c23_receiver, graphics, this, x, y); })))) {
                    J_S(({ void* c23_receiver = (void*) (J_F(this->primitiveDrawing)); ((typeof(&Animation_paintXY)) java_virtual_method(c23_receiver, "paintXY", "paintXY(Graphics|int|int|)", (void*) &Animation_paintXY))(c23_receiver, graphics, x, y); }));
                } else if (J_X(J_X(J_X(java_array_length(J_F(this->worldImage))) > 0) || J_X(palette != J_LS(GDRecolorizer_staticInit(), GDRecolorizer_EMPTY)))) {
                    J_VAR(GDWorldImage*, image, J_X((J_X(palette == J_LS(GDRecolorizer_staticInit(), GDRecolorizer_EMPTY)) ? J_L((*JAVA_AT(J_F(this->worldImage), 0))) : J_X(({ auto jo7 = J_X(J_L(J_F(this->gdObject)->animation)); ({ void* c23_receiver = (void*) (palette); ((typeof(&GDRecolorizer_frame)) java_virtual_method(c23_receiver, "frame", "frame(int|int|)", (void*) &GDRecolorizer_frame))(c23_receiver, jo7, J_X(({ void* c23_receiver = (void*) (J_X(((typeof(&GDGameLayer_getIndexedAnimationInterface)) java_virtual_method(this, "getIndexedAnimationInterface", "getIndexedAnimationInterface()", (void*) &GDGameLayer_getIndexedAnimationInterface))(this))); ((typeof(&IndexedAnimation_getFrame)) java_virtual_method(c23_receiver, "getFrame", "getFrame()", (void*) &IndexedAnimation_getFrame))(c23_receiver); }))); }); })))));
                    if (J_F(this->pathFrame)) {
                        float sx = J_X(J_X(JAVA_ABS(J_L(J_F(this->gdObject)->scaleX))));
                        float sy = J_X(J_X(JAVA_ABS(J_L(J_F(this->gdObject)->scaleY))));
                        J_S(({ void* c23_receiver = (void*) (image); ((typeof(&GDWorldImage_draw7)) java_virtual_method(c23_receiver, "draw@7", "draw(Graphics|int|int|int|int|int|)", (void*) &GDWorldImage_draw7))(c23_receiver, graphics, J_X(x - J_X(JAVA_TO_INT32(J_X(JAVA_ROUND(J_X(J_F(this->pathOriginX) * ((double) sx))))))), J_X(y - J_X(JAVA_TO_INT32(J_X(JAVA_ROUND(J_X(J_F(this->pathOriginY) * ((double) sy))))))), J_X(({ void* c23_receiver = (void*) (J_F(this->gdObject)); ((typeof(&GDObject_Angle1)) java_virtual_method(c23_receiver, "Angle@1", "Angle()", (void*) &GDObject_Angle1))(c23_receiver); })), J_X(JAVA_ROUND(J_X(J_L(J_F(this->gdObject)->width) * sx))), J_X(JAVA_ROUND(J_X(J_L(J_F(this->gdObject)->height) * sy)))); }));
                    } else if (J_X(J_X(java_array_length(J_F(this->panelMargins))) > 0)) {
                        J_S(({ void* c23_receiver = (void*) (image); ((typeof(&GDWorldImage_panel)) java_virtual_method(c23_receiver, "panel", "panel(Graphics|int|int|int|int|int[]|boolean|)", (void*) &GDWorldImage_panel))(c23_receiver, graphics, x, y, J_L(J_F(this->gdObject)->width), J_L(J_F(this->gdObject)->height), J_F(this->panelMargins), J_F(this->panelTiled)); }));
                    } else if (J_F(this->tiledImage)) {
                        J_S(({ void* c23_receiver = (void*) (image); ((typeof(&GDWorldImage_tile)) java_virtual_method(c23_receiver, "tile", "tile(Graphics|int|int|int|int|int|int|int|)", (void*) &GDWorldImage_tile))(c23_receiver, graphics, x, y, J_L(J_F(this->gdObject)->width), J_L(J_F(this->gdObject)->height), J_X(java_double_to_int32(J_X(floor(J_F(this->textureOffsetX))))), J_X(java_double_to_int32(J_X(floor(J_F(this->textureOffsetY))))), J_X(JAVA_TO_INT32(J_L(J_F(this->gdObject)->opacity)))); }));
                    } else {
                        int32_t rgb = J_X(J_X((J_X(J_L(J_F(this->gdObject)->basicColor) == J_L(J_X(BasicColorFactory_getInstance())->NULL_COLOR)) ? 0xffffff : J_X(J_X(({ void* c23_receiver = (void*) (J_L(J_F(this->gdObject)->basicColor)); ((typeof(&BasicColor_intValue)) java_virtual_method(c23_receiver, "intValue", "intValue()", (void*) &BasicColor_intValue))(c23_receiver); })) & 0xffffff))));
                        int32_t opacity = J_X(J_X(JAVA_MAX(0, J_X(JAVA_MIN(255, J_X(JAVA_TO_INT32(J_L(J_F(this->gdObject)->opacity))))))));
                        if (J_X(J_X(J_X(J_X(J_X(J_X(J_X(J_X(J_F(this->worldImage) == J_L(J_F(this->gdObject)->sharedFrame)) && J_X(J_X(java_array_length(J_F(this->worldImage))) > 0)) && J_X(palette == J_LS(GDRecolorizer_staticInit(), GDRecolorizer_EMPTY))) && rgb == 0xffffff) && opacity == 255) && J_X(((int32_t) J_X(({ void* c23_receiver = (void*) (J_F(this->gdObject)); ((typeof(&GDObject_Angle1)) java_virtual_method(c23_receiver, "Angle@1", "Angle()", (void*) &GDObject_Angle1))(c23_receiver); }))) == 0)) && J_X(({ auto jo8 = J_X(J_L(J_F(this->gdObject)->width)); (bool) (jo8 == J_X(({ void* c23_receiver = (void*) (J_X(({ void* c23_receiver = (void*) (image); ((typeof(&GDWorldImage_getSource)) java_virtual_method(c23_receiver, "getSource", "getSource()", (void*) &GDWorldImage_getSource))(c23_receiver); }))); ((typeof(&Image_getWidth)) java_virtual_method(c23_receiver, "getWidth", "getWidth()", (void*) &Image_getWidth))(c23_receiver); }))); }))) && J_X(({ auto jo9 = J_X(J_L(J_F(this->gdObject)->height)); (bool) (jo9 == J_X(({ void* c23_receiver = (void*) (J_X(({ void* c23_receiver = (void*) (image); ((typeof(&GDWorldImage_getSource)) java_virtual_method(c23_receiver, "getSource", "getSource()", (void*) &GDWorldImage_getSource))(c23_receiver); }))); ((typeof(&Image_getHeight)) java_virtual_method(c23_receiver, "getHeight", "getHeight()", (void*) &Image_getHeight))(c23_receiver); }))); })))) {
                            J_S(({ void* c23_receiver = (void*) (graphics); ((typeof(&Graphics_drawImage)) java_virtual_method(c23_receiver, "drawImage", "drawImage(Image|int|int|int|)", (void*) &Graphics_drawImage))(c23_receiver, J_X(({ void* c23_receiver = (void*) (image); ((typeof(&GDWorldImage_getSource)) java_virtual_method(c23_receiver, "getSource", "getSource()", (void*) &GDWorldImage_getSource))(c23_receiver); })), x, y, J_X(J_LS(Graphics_staticInit(), Graphics_LEFT) | J_LS(Graphics_staticInit(), Graphics_TOP))); }));
                        } else {
                            J_S(({ void* c23_receiver = (void*) (image); ((typeof(&GDWorldImage_draw8)) java_virtual_method(c23_receiver, "draw@8", "draw(Graphics|int|int|int|int|int|int|)", (void*) &GDWorldImage_draw8))(c23_receiver, graphics, J_X(x - J_X(({ void* c23_receiver = (void*) (J_F(this->skeleton)); ((typeof(&GDSkeletalSprite_offsetX)) java_virtual_method(c23_receiver, "offsetX", "offsetX(int|)", (void*) &GDSkeletalSprite_offsetX))(c23_receiver, J_L(J_F(this->gdObject)->width)); }))), J_X(y - J_X(({ void* c23_receiver = (void*) (J_F(this->skeleton)); ((typeof(&GDSkeletalSprite_offsetY)) java_virtual_method(c23_receiver, "offsetY", "offsetY(int|)", (void*) &GDSkeletalSprite_offsetY))(c23_receiver, J_L(J_F(this->gdObject)->height)); }))), J_X(({ void* c23_receiver = (void*) (J_F(this->gdObject)); ((typeof(&GDObject_Angle1)) java_virtual_method(c23_receiver, "Angle@1", "Angle()", (void*) &GDObject_Angle1))(c23_receiver); })), J_L(J_F(this->gdObject)->width), J_L(J_F(this->gdObject)->height), opacity << 24 | rgb); }));
                        }
                    }
                } else if (J_X(J_F(this->bitmapText) == J_LS(GDBitmapText_staticInit(), GDBitmapText_EMPTY))) {
                    if (J_F(this->centeredTextBox)) {
                        J_VAR(TextInterface*, text, J_X(((TextInterface*) J_L((*JAVA_AT(J_F(this->initIndexedAnimationInterfaceArrayP), 0))))));
                        int32_t textX = J_X(J_X(x + J_X((J_X(({ auto jo6 = J_X(J_L(J_F(this->gdObject)->width)); jo6 - J_X(TextInterface_getWidth(text)); }))) / 2)));
                        int32_t textY = J_X(J_X(y - J_X(J_X(TextInterface_getFontHeight(text)) / 2)));
                        J_S(({ void* c23_receiver = (void*) (J_L((*JAVA_AT(J_F(this->indexedAnimationInterfaceArrayP), J_L(J_F(this->gdObject)->animation))))); ((typeof(&Animation_paintXY)) java_virtual_method(c23_receiver, "paintXY", "paintXY(Graphics|int|int|)", (void*) &Animation_paintXY))(c23_receiver, spriteGraphics, textX, textY); }));
                    } else if (J_X(J_F(this->spriteRasterWidth) > 0)) {
                        int32_t width = J_X(J_L(J_F(this->gdObject)->width));
                        int32_t height = J_X(J_L(J_F(this->gdObject)->height));
                        int32_t left = J_X(J_X(({ void* c23_receiver = (void*) (spriteGraphics); ((typeof(&Graphics_getClipX)) java_virtual_method(c23_receiver, "getClipX", "getClipX()", (void*) &Graphics_getClipX))(c23_receiver); })));
                        int32_t top = J_X(J_X(({ void* c23_receiver = (void*) (spriteGraphics); ((typeof(&Graphics_getClipY)) java_virtual_method(c23_receiver, "getClipY", "getClipY()", (void*) &Graphics_getClipY))(c23_receiver); })));
                        int32_t clipWidth = J_X(J_X(({ void* c23_receiver = (void*) (spriteGraphics); ((typeof(&Graphics_getClipWidth)) java_virtual_method(c23_receiver, "getClipWidth", "getClipWidth()", (void*) &Graphics_getClipWidth))(c23_receiver); })));
                        int32_t clipHeight = J_X(J_X(({ void* c23_receiver = (void*) (spriteGraphics); ((typeof(&Graphics_getClipHeight)) java_virtual_method(c23_receiver, "getClipHeight", "getClipHeight()", (void*) &Graphics_getClipHeight))(c23_receiver); })));
                        int32_t saved = J_X(J_X(({ void* c23_receiver = (void*) (projection); ((typeof(&GDCameraProjection_clipViewport)) java_virtual_method(c23_receiver, "clipViewport", "clipViewport(Graphics|int|int|int|int|)", (void*) &GDCameraProjection_clipViewport))(c23_receiver, spriteGraphics, x, y, width, height); })));
                        {
                        JAVA_TRY_BEGIN(jtry4);
                        if (setjmp(jtry4.jumpBuffer) == 0) {
                            bool transformed = J_X(J_X(({ void* c23_receiver = (void*) (projection); ((typeof(&GDCameraProjection_viewport)) java_virtual_method(c23_receiver, "viewport", "viewport(Graphics|int|int|float|float|)", (void*) &GDCameraProjection_viewport))(c23_receiver, spriteGraphics, x, y, J_X(((float) width) / ((float) J_F(this->spriteRasterWidth))), J_X(((float) height) / ((float) J_F(this->spriteRasterHeight)))); })));
                            J_S(({ void* c23_receiver = (void*) (J_L((*JAVA_AT(J_F(this->indexedAnimationInterfaceArrayP), J_L(J_F(this->gdObject)->animation))))); ((typeof(&Animation_paintXY)) java_virtual_method(c23_receiver, "paintXY", "paintXY(Graphics|int|int|)", (void*) &Animation_paintXY))(c23_receiver, spriteGraphics, (transformed ? 0 : x), (transformed ? 0 : y)); }));
                        }
                        java_try_leave(&jtry4);
                        {
                            J_S(({ void* c23_receiver = (void*) (projection); ((typeof(&GDCameraProjection_restoreViewport)) java_virtual_method(c23_receiver, "restoreViewport", "restoreViewport(Graphics|int|int|int|int|int|)", (void*) &GDCameraProjection_restoreViewport))(c23_receiver, spriteGraphics, saved, left, top, clipWidth, clipHeight); }));
                        }
                        java_try_rethrow(&jtry4);
                        }
                    } else {
                        J_S(({ void* c23_receiver = (void*) (J_L((*JAVA_AT(J_F(this->indexedAnimationInterfaceArrayP), J_L(J_F(this->gdObject)->animation))))); ((typeof(&Animation_paintXY)) java_virtual_method(c23_receiver, "paintXY", "paintXY(Graphics|int|int|)", (void*) &Animation_paintXY))(c23_receiver, spriteGraphics, x, y); }));
                    }
                    J_S(({ void* c23_receiver = (void*) (J_F(this->primitiveDrawing)); ((typeof(&Animation_paintXY)) java_virtual_method(c23_receiver, "paintXY", "paintXY(Graphics|int|int|)", (void*) &Animation_paintXY))(c23_receiver, graphics, x, y); }));
                } else if (J_X(J_L(J_F(this->gdObject)->opacity) > 0)) {
                    J_S(({ void* c23_receiver = (void*) (J_F(this->bitmapText)); ((typeof(&GDBitmapText_paint)) java_virtual_method(c23_receiver, "paint", "paint(Graphics|int|int|)", (void*) &GDBitmapText_paint))(c23_receiver, graphics, x, y); }));
                }
            }
            jfinally3:
            java_try_leave(&jtry3);
            {
                if (fade) {
                    J_S(({ void* c23_receiver = (void*) (projection); ((typeof(&GDCameraProjection_endOpacity)) java_virtual_method(c23_receiver, "endOpacity", "endOpacity(Graphics|float|)", (void*) &GDCameraProjection_endOpacity))(c23_receiver, graphics, previousAlpha); }));
                }
                if (J_X(J_X(J_X(J_F(this->sliderAngle) != 0) || J_F(this->mirrored)) || zoom != 1.0)) {
                    J_S(({ void* c23_receiver = (void*) (projection); ((typeof(&GDCameraProjection_transform)) java_virtual_method(c23_receiver, "transform", "transform(Graphics|double|)", (void*) &GDCameraProjection_transform))(c23_receiver, graphics, 1.0); }));
                }
            }
            java_try_rethrow(&jtry3);
            if (jexit3 == 1) { return; }
            }
            if (J_X(J_F(this->titleMenu) != J_LS(GDTitleMenu_staticInit(), GDTitleMenu_EMPTY))) {
                J_S(({ void* c23_receiver = (void*) (J_F(this->titleMenu)); ((typeof(&GDTitleMenu_paint)) java_virtual_method(c23_receiver, "paint", "paint(Graphics|int|int|)", (void*) &GDTitleMenu_paint))(c23_receiver, graphics, x, y); }));
            }
            if (J_X(J_F(this->dialog) != J_LS(GDSettingsDialog_staticInit(), GDSettingsDialog_EMPTY))) {
                J_S(({ void* c23_receiver = (void*) (J_F(this->dialog)); ((typeof(&GDSettingsDialog_paint)) java_virtual_method(c23_receiver, "paint", "paint(Graphics|int|int|)", (void*) &GDSettingsDialog_paint))(c23_receiver, graphics, x, y); }));
            }
            if (J_X(J_F(this->shop) != J_LS(GDShopDialog_staticInit(), GDShopDialog_EMPTY))) {
                J_S(({ void* c23_receiver = (void*) (J_F(this->shop)); ((typeof(&GDShopDialog_paint)) java_virtual_method(c23_receiver, "paint", "paint(Graphics|int|int|)", (void*) &GDShopDialog_paint))(c23_receiver, graphics, x, y); }));
            }
            if (J_X(!J_X((J_F(this->floatingLabel)[0] == '\0')))) {
                J_S(GDShopDialog_paintNotice(graphics, x, y, J_F(this->floatingLabel)));
            }
            if (J_X(J_F(this->selector) != J_LS(GDLevelSelector_staticInit(), GDLevelSelector_NONE))) {
                J_S(({ void* c23_receiver = (void*) (J_F(this->selector)); ((typeof(&GDLevelSelector_paint)) java_virtual_method(c23_receiver, "paint", "paint(Graphics|int|int|)", (void*) &GDLevelSelector_paint))(c23_receiver, graphics, x, y); }));
            }
            if (J_X(J_F(this->minimap) != J_LS(GDMinimap_staticInit(), GDMinimap_NONE))) {
                J_S(({ void* c23_receiver = (void*) (J_F(this->minimap)); ((typeof(&GDMinimap_paint)) java_virtual_method(c23_receiver, "paint", "paint(Graphics|int|int|)", (void*) &GDMinimap_paint))(c23_receiver, graphics, x, y); }));
            }
            if (J_X(J_X(J_X(!captured && J_X(!J_X(AndroidUtil_isAndroid()))) && J_X(J_F(this->bitmapText) == J_LS(GDBitmapText_staticInit(), GDBitmapText_EMPTY))) && J_X(J_X(java_array_length(J_F(this->worldImage))) == 0))) {
                J_S(((typeof(&GDGameLayer_paintDebug)) java_virtual_method(this, "paintDebug", "paintDebug(Graphics|)", (void*) &GDGameLayer_paintDebug))(this, graphics));
            }
        } else if (java_catches(&jtry2, "Exception")) { JAVA_CATCH_BEGIN(e, jtry2);
            J_S(({ void* c23_receiver = (void*) (J_F(this->base.base.base.base.base.base.logUtil)); ((typeof(&LogUtil_put)) java_virtual_method(c23_receiver, "put", "put(String|Any|String|Any|)", (void*) &LogUtil_put))(c23_receiver, J_L(J_F(this->base.base.base.base.commonStrings)->EXCEPTION), this, "paint", e); }));
        } else { java_throw_exception(jtry2.exception); } }
}


void GDGameLayer_paintThreed(GDGameLayer* this, Graphics* graphics) {
        if (J_X(!J_F(this->sceneLayerVisible))) {
            return;
        }
        { JAVA_TRY_BEGIN(jtry5); if (setjmp(jtry5.jumpBuffer) == 0) {
            J_VAR(ViewPositionBase*, viewPosition, J_X(((typeof(&AllBinaryLayer_getViewPosition)) java_virtual_method(this, "getViewPosition", "getViewPosition()", (void*) &AllBinaryLayer_getViewPosition))((void*) this)));
            int32_t x = J_X(J_X(({ auto jo1 = J_X(J_X(({ void* c23_receiver = (void*) (viewPosition); ((typeof(&GPoint_getX)) java_virtual_method(c23_receiver, "getX", "getX()", (void*) &GPoint_getX))(c23_receiver); }))); jo1 - J_F(this->viewOriginX); })));
            int32_t y = J_X(J_X(({ auto jo2 = J_X(J_X(({ void* c23_receiver = (void*) (viewPosition); ((typeof(&GPoint_getY)) java_virtual_method(c23_receiver, "getY", "getY()", (void*) &GPoint_getY))(c23_receiver); }))); jo2 - J_F(this->viewOriginY); })));
            int32_t z = J_X(J_X(({ void* c23_receiver = (void*) (viewPosition); ((typeof(&GPoint_getZ)) java_virtual_method(c23_receiver, "getZ", "getZ()", (void*) &GPoint_getZ))(c23_receiver); })));
            J_S(({ void* c23_receiver = (void*) (J_L((*JAVA_AT(J_F(this->indexedAnimationInterfaceArrayP), J_L(J_F(this->gdObject)->animation))))); ((typeof(&Animation_paintThreedXYZ)) java_virtual_method(c23_receiver, "paintThreedXYZ", "paintThreedXYZ(Graphics|int|int|int|)", (void*) &Animation_paintThreedXYZ))(c23_receiver, graphics, x, y, z); }));
            J_S(({ void* c23_receiver = (void*) (J_F(this->primitiveDrawing)); ((typeof(&Animation_paintThreedXYZ)) java_virtual_method(c23_receiver, "paintThreedXYZ", "paintThreedXYZ(Graphics|int|int|int|)", (void*) &Animation_paintThreedXYZ))(c23_receiver, graphics, x, y, z); }));
        } else if (java_catches(&jtry5, "Exception")) { JAVA_CATCH_BEGIN(e, jtry5);
            J_S(({ void* c23_receiver = (void*) (J_F(this->base.base.base.base.base.base.logUtil)); ((typeof(&LogUtil_put)) java_virtual_method(c23_receiver, "put", "put(String|Any|String|Any|)", (void*) &LogUtil_put))(c23_receiver, J_L(J_F(this->base.base.base.base.commonStrings)->EXCEPTION), this, "paintThreed", e); }));
        } else { java_throw_exception(jtry5.exception); } }
}


void GDGameLayer_paintPoints(GDGameLayer* this, Graphics* graphics) {
}


void GDGameLayer_paintAngle(GDGameLayer* this, int16_t angle, Graphics* graphics) {
        int32_t adjustedAngle = ((int32_t) angle);
}


void GDGameLayer_paintDebug(GDGameLayer* this, Graphics* graphics) {
        if (J_X(!J_F(this->sceneLayerVisible))) {
            return;
        }
        J_S(MultiPlayerGameLayer_paintDebug((&this->base), graphics));
        J_S(({ void* c23_receiver = (void*) (J_X(((typeof(&CollidableCompositeLayer_getCollidableInferface)) java_virtual_method(this, "getCollidableInferface", "getCollidableInferface()", (void*) &CollidableCompositeLayer_getCollidableInferface))((void*) this))); ((typeof(&CollidableBaseBehavior_paint)) java_virtual_method(c23_receiver, "paint", "paint(CollidableCompositeLayer|Graphics|)", (void*) &CollidableBaseBehavior_paint))(c23_receiver, this, graphics); }));
}


void GDGameLayer_setBasicColor(GDGameLayer* this, BasicColor* basicColor) {
        J_S(({ void* c23_receiver = (void*) (J_L((*JAVA_AT(J_F(this->initIndexedAnimationInterfaceArrayP), 0)))); ((typeof(&Animation_setBasicColorP)) java_virtual_method(c23_receiver, "setBasicColorP", "setBasicColorP(BasicColor|)", (void*) &Animation_setBasicColorP))(c23_receiver, basicColor); }));
}


void GDGameLayer_setBackgroundBasicColor(GDGameLayer* this, BasicColor* basicColor) {
        J_S(({ void* c23_receiver = (void*) (J_L((*JAVA_AT(J_F(this->initIndexedAnimationInterfaceArrayP), 0)))); ((typeof(&Animation_setBackgroundBasicColorP)) java_virtual_method(c23_receiver, "setBackgroundBasicColorP", "setBackgroundBasicColorP(BasicColor|)", (void*) &Animation_setBackgroundBasicColorP))(c23_receiver, basicColor); }));
}


void GDGameLayer_setText2_1(GDGameLayer* this, int32_t value) {
        J_S(GDGameLayer_setText(this, J_X(java_string_of(value))));
}


// Java overloaded method: C needs a different name
void GDGameLayer_setText2_2(GDGameLayer* this, const char* text) {
        J_VAR(TextInterface*, textInterface, (J_X(((TextInterface*) J_L((*JAVA_AT(J_F(this->initIndexedAnimationInterfaceArrayP), 0)))))));
        if (text == nullptr) {
            J_S(TextInterface_setTextWithOnMeasure(textInterface, J_L(J_F(this->stringUtil)->EMPTY_STRING), J_F(this->textChangeListener)));
        } else {
            J_S(TextInterface_setTextWithOnMeasure(textInterface, text, J_F(this->textChangeListener)));
        }
}


void GDGameLayer_onMeasure(GDGameLayer* this) {
        java_throw(J_X(java_exception_new("RuntimeException")));
}


const char* GDGameLayer_Text(GDGameLayer* this) {
        if (J_F(this->textEntryActive)) {
            return J_X(J_F(this->textEntryValue));
        }
        J_VAR(TextInterface*, textInterface, (J_X(((TextInterface*) J_L((*JAVA_AT(J_F(this->initIndexedAnimationInterfaceArrayP), 0)))))));
        return J_X(J_X(TextInterface_getText(textInterface)));
}


GDTwodBehavior* GDGameLayer_getDimensionalBehavior(GDGameLayer* this) {
        return J_X(J_F(this->dimensionalBehavior));
}


void GDGameLayer_setValue(GDGameLayer* this, int32_t value) {
        java_throw(J_X(java_exception_new("RuntimeException")));
}


int32_t GDGameLayer_Value(GDGameLayer* this) {
        java_throw(J_X(java_exception_new("RuntimeException")));
}


void GDGameLayer_toStringAppend(GDGameLayer* this, StringMaker* stringBuffer) {
        J_S(CollidableDestroyableDamageableLayer_toStringAppend((void*) (&this->base), stringBuffer));
        if (J_X(J_F(this->dimensionalBehavior) != nullptr)) {
            J_S(({ void* c23_receiver = (void*) (J_X(({ void* c23_receiver = (void*) (J_F(this->dimensionalBehavior)); ((typeof(&GDTwodBehavior_getAnimationBehavior)) java_virtual_method(c23_receiver, "getAnimationBehavior", "getAnimationBehavior()", (void*) &GDTwodBehavior_getAnimationBehavior))(c23_receiver); }))); ((typeof(&GDAnimationBehaviorBase_toString)) java_virtual_method(c23_receiver, "toString", "toString(GDObject|StringMaker|)", (void*) &GDAnimationBehaviorBase_toString))(c23_receiver, J_F(this->gdObject), stringBuffer); }));
        }
        J_S(({ void* c23_receiver = (void*) (stringBuffer); ((typeof(&StringMaker_append)) java_virtual_method(c23_receiver, "append", "append(String|)", (void*) &StringMaker_append))(c23_receiver, J_X(java_to_string(J_F(this->gdObject)))); }));
}


const char* GDGameLayer_toString(GDGameLayer* this) {
        J_VAR(StringMaker*, stringBuffer, J_X(StringMaker_new()));
        J_S(((typeof(&GDGameLayer_toStringAppend)) java_virtual_method(this, "toStringAppend", "toStringAppend(StringMaker|)", (void*) &GDGameLayer_toStringAppend))(this, stringBuffer));
        return J_X(J_X(java_to_string(stringBuffer)));
}


JAVA_REFS_OF(GDGameLayer_MoveProcessor, &Processor_refs, JAVA_FIELD_OFFSET(GDGameLayer_MoveProcessor, gameLayer), JAVA_FIELD_OFFSET(GDGameLayer_MoveProcessor, outer_this), -1);

    
    

static void GDGameLayer_MoveProcessor_staticInitBody(void) {
    Processor_staticInit();
}

void GDGameLayer_MoveProcessor_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.layer.GDGameLayer$MoveProcessor", GDGameLayer_MoveProcessor_staticInitBody);
}

void GDGameLayer_MoveProcessor_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDGameLayer_MoveProcessor", "Processor");
    java_register_class_name("GDGameLayer_MoveProcessor", "org.allbinary.game.layer.GDGameLayer$MoveProcessor");
    java_register_method("GDGameLayer_MoveProcessor", "processt", (void*) GDGameLayer_MoveProcessor_processt);
    java_register_method("GDGameLayer_MoveProcessor", "processt(long|)", (void*) GDGameLayer_MoveProcessor_processt);
    java_register_method("GDGameLayer_MoveProcessor", "processt@2", (void*) GDGameLayer_MoveProcessor_processt);
    registered = true;
}

static void GDGameLayer_MoveProcessor_initFields(GDGameLayer_MoveProcessor* this) {
        
}
    

    void GDGameLayer_MoveProcessor_init(GDGameLayer_MoveProcessor* this, GDGameLayer* gameLayer) {
    GDGameLayer_MoveProcessor_register();
    GDGameLayer_MoveProcessor_staticInit();
    J_PUT(this->outer_this, java_outer_take());
    Processor_init(&this->base);
        GDGameLayer_MoveProcessor_initFields(this);
            J_S(J_SET(this->gameLayer, gameLayer));
    }

    GDGameLayer_MoveProcessor* GDGameLayer_MoveProcessor_new(GDGameLayer* gameLayer) {
        GDGameLayer_MoveProcessor* this = JAVA_NEW(GDGameLayer_MoveProcessor);
        GDGameLayer_MoveProcessor_init(this, gameLayer);
        return this;
    }
    

    // throws Exception
    void GDGameLayer_MoveProcessor_processt(GDGameLayer_MoveProcessor* this, int64_t timeDelta) {
            J_S(({ void* c23_receiver = (void*) (J_F(this->gameLayer)); ((typeof(&GDGameLayer_move)) java_virtual_method(c23_receiver, "move", "move()", (void*) &GDGameLayer_move))(c23_receiver); }));
    }


JAVA_REFS_OF(GDGameLayer_MoveAndUpdateProcessor, &Processor_refs, JAVA_FIELD_OFFSET(GDGameLayer_MoveAndUpdateProcessor, gameLayer), JAVA_FIELD_OFFSET(GDGameLayer_MoveAndUpdateProcessor, outer_this), -1);

    
    

static void GDGameLayer_MoveAndUpdateProcessor_staticInitBody(void) {
    Processor_staticInit();
}

void GDGameLayer_MoveAndUpdateProcessor_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.layer.GDGameLayer$MoveAndUpdateProcessor", GDGameLayer_MoveAndUpdateProcessor_staticInitBody);
}

void GDGameLayer_MoveAndUpdateProcessor_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDGameLayer_MoveAndUpdateProcessor", "Processor");
    java_register_class_name("GDGameLayer_MoveAndUpdateProcessor", "org.allbinary.game.layer.GDGameLayer$MoveAndUpdateProcessor");
    java_register_method("GDGameLayer_MoveAndUpdateProcessor", "processt", (void*) GDGameLayer_MoveAndUpdateProcessor_processt);
    java_register_method("GDGameLayer_MoveAndUpdateProcessor", "processt(long|)", (void*) GDGameLayer_MoveAndUpdateProcessor_processt);
    java_register_method("GDGameLayer_MoveAndUpdateProcessor", "processt@2", (void*) GDGameLayer_MoveAndUpdateProcessor_processt);
    registered = true;
}

static void GDGameLayer_MoveAndUpdateProcessor_initFields(GDGameLayer_MoveAndUpdateProcessor* this) {
        
}
    

    void GDGameLayer_MoveAndUpdateProcessor_init(GDGameLayer_MoveAndUpdateProcessor* this, GDGameLayer* gameLayer) {
    GDGameLayer_MoveAndUpdateProcessor_register();
    GDGameLayer_MoveAndUpdateProcessor_staticInit();
    J_PUT(this->outer_this, java_outer_take());
    Processor_init(&this->base);
        GDGameLayer_MoveAndUpdateProcessor_initFields(this);
            J_S(J_SET(this->gameLayer, gameLayer));
    }

    GDGameLayer_MoveAndUpdateProcessor* GDGameLayer_MoveAndUpdateProcessor_new(GDGameLayer* gameLayer) {
        GDGameLayer_MoveAndUpdateProcessor* this = JAVA_NEW(GDGameLayer_MoveAndUpdateProcessor);
        GDGameLayer_MoveAndUpdateProcessor_init(this, gameLayer);
        return this;
    }
    

    // throws Exception
    void GDGameLayer_MoveAndUpdateProcessor_processt(GDGameLayer_MoveAndUpdateProcessor* this, int64_t timeDelta) {
            J_S(({ void* c23_receiver = (void*) (J_F(this->gameLayer)); ((typeof(&GDGameLayer_move)) java_virtual_method(c23_receiver, "move", "move()", (void*) &GDGameLayer_move))(c23_receiver); }));
            J_S(({ void* c23_receiver = (void*) (J_F(this->gameLayer)); ((typeof(&GDGameLayer_updateGDObject)) java_virtual_method(c23_receiver, "updateGDObject", "updateGDObject(long|)", (void*) &GDGameLayer_updateGDObject))(c23_receiver, timeDelta); }));
    }


JAVA_REFS_OF(GDTextChangeListener, &TextChangeListener_refs, JAVA_FIELD_OFFSET(GDTextChangeListener, gameLayer), JAVA_FIELD_OFFSET(GDTextChangeListener, outer_this), -1);

    
    

static void GDTextChangeListener_staticInitBody(void) {
    TextChangeListener_staticInit();
}

void GDTextChangeListener_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.layer.GDGameLayer$GDTextChangeListener", GDTextChangeListener_staticInitBody);
}

void GDTextChangeListener_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDTextChangeListener", "TextChangeListener");
    java_register_class_name("GDTextChangeListener", "org.allbinary.game.layer.GDGameLayer$GDTextChangeListener");
    java_register_method("GDTextChangeListener", "onMeasure", (void*) GDTextChangeListener_onMeasure);
    java_register_method("GDTextChangeListener", "onMeasure()", (void*) GDTextChangeListener_onMeasure);
    java_register_method("GDTextChangeListener", "onMeasure@1", (void*) GDTextChangeListener_onMeasure);
    registered = true;
}

static void GDTextChangeListener_initFields(GDTextChangeListener* this) {
        
}
    

    void GDTextChangeListener_init(GDTextChangeListener* this, GDGameLayer* gameLayer) {
    GDTextChangeListener_register();
    GDTextChangeListener_staticInit();
    J_PUT(this->outer_this, java_outer_take());
    TextChangeListener_init(&this->base);
        GDTextChangeListener_initFields(this);
            J_S(J_SET(this->gameLayer, gameLayer));
    }

    GDTextChangeListener* GDTextChangeListener_new(GDGameLayer* gameLayer) {
        GDTextChangeListener* this = JAVA_NEW(GDTextChangeListener);
        GDTextChangeListener_init(this, gameLayer);
        return this;
    }
    

    void GDTextChangeListener_onMeasure(GDTextChangeListener* this) {
            if (J_X(!J_L(J_F(this->gameLayer)->centeredTextBox))) {
                J_S(({ void* c23_receiver = (void*) (J_F(this->gameLayer)); ((typeof(&GDGameLayer_onMeasure)) java_virtual_method(c23_receiver, "onMeasure", "onMeasure()", (void*) &GDGameLayer_onMeasure))(c23_receiver); }));
            }
    }

