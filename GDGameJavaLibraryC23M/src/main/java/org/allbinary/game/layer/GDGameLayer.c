// Generated Code Do Not Modify
#include "org/allbinary/game/layer/GDGameLayer.h"
#include "javax/microedition/khronos/opengles/GL.h"
#include "javax/microedition/lcdui/Graphics.h"
#include "javax/microedition/lcdui/NullGraphics.h"
#include "org/allbinary/animation/Animation.h"
#include "org/allbinary/animation/AnimationInterfaceFactoryInterface.h"
#include "org/allbinary/animation/BasicAnimationInterfaceFactoryInterface.h"
#include "org/allbinary/animation/IndexedAnimation.h"
#include "org/allbinary/animation/NullIndexedAnimationFactory.h"
#include "org/allbinary/animation/RotationAnimation.h"
#include "org/allbinary/animation/text/TextChangeListener.h"
#include "org/allbinary/canvas/Processor.h"
#include "org/allbinary/game/combat/CombatBaseBehavior.h"
#include "org/allbinary/game/combat/damage/DamageableBaseBehavior.h"
#include "org/allbinary/game/combat/destroy/GDDestroyableSimpleBehavior.h"
#include "org/allbinary/game/layout/GDObject.h"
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
#if __has_include("org/allbinary/game/layer/ScalableProcessor.h")
#include "org/allbinary/game/layer/ScalableProcessor.h"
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
#if __has_include("org/allbinary/game/layer/CollidableBaseBehavior.h")
#include "org/allbinary/game/layer/CollidableBaseBehavior.h"
#endif
#if __has_include("javax/microedition/khronos/opengles/CollidableBaseBehavior.h")
#include "javax/microedition/khronos/opengles/CollidableBaseBehavior.h"
#endif
#if __has_include("javax/microedition/lcdui/CollidableBaseBehavior.h")
#include "javax/microedition/lcdui/CollidableBaseBehavior.h"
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

















































void GDGameLayer_staticInit(void) {
    static bool initialized = false;
    if (initialized) {
        return;
    }
    initialized = true;
}

void GDGameLayer_register(void) {
    static bool registered = false;
    if (registered) {
        return;
    }
    registered = true;
    java_register_class("GDGameLayer", "MultiPlayerGameLayer");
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
    java_register_method("GDGameLayer", "AddForceUsingPolarCoordinates", (void*) GDGameLayer_AddForceUsingPolarCoordinates);
    java_register_method("GDGameLayer", "AddForceUsingPolarCoordinates(float|float|float|)", (void*) GDGameLayer_AddForceUsingPolarCoordinates);
    java_register_method("GDGameLayer", "AddForceUsingPolarCoordinates@4", (void*) GDGameLayer_AddForceUsingPolarCoordinates);
    java_register_method("GDGameLayer", "StopForce", (void*) GDGameLayer_StopForce);
    java_register_method("GDGameLayer", "StopForce()", (void*) GDGameLayer_StopForce);
    java_register_method("GDGameLayer", "StopForce@1", (void*) GDGameLayer_StopForce);
    java_register_method("GDGameLayer", "AddForce", (void*) GDGameLayer_AddForce);
    java_register_method("GDGameLayer", "AddForce(int|int|)", (void*) GDGameLayer_AddForce);
    java_register_method("GDGameLayer", "AddForce@3", (void*) GDGameLayer_AddForce);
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
    java_register_method("GDGameLayer", "resetAnimation", (void*) GDGameLayer_resetAnimation);
    java_register_method("GDGameLayer", "resetAnimation()", (void*) GDGameLayer_resetAnimation);
    java_register_method("GDGameLayer", "resetAnimation@1", (void*) GDGameLayer_resetAnimation);
    java_register_method("GDGameLayer", "animate", (void*) GDGameLayer_animate);
    java_register_method("GDGameLayer", "animate(long|)", (void*) GDGameLayer_animate);
    java_register_method("GDGameLayer", "animate@2", (void*) GDGameLayer_animate);
    java_register_method("GDGameLayer", "updateRotation", (void*) GDGameLayer_updateRotation);
    java_register_method("GDGameLayer", "updateRotation(long|)", (void*) GDGameLayer_updateRotation);
    java_register_method("GDGameLayer", "updateRotation@2", (void*) GDGameLayer_updateRotation);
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
}

static void GDGameLayer_initFields(GDGameLayer* this) {
    this->stringUtil = StringUtil_getInstance();
    this->frameUtil = FrameUtil_getInstance();
    this->scaleFactorFactory = ScaleFactorFactory_getInstance();
    this->SCALE_FACTOR = this->scaleFactorFactory->DEFAULT_SCALE_FACTOR;
    this->SCALE_FACTOR2 = this->SCALE_FACTOR * 2;
    this->quarterWidth = (((typeof(&AllBinaryLayer_getHalfWidth)) java_virtual_method(this, "getHalfWidth", "getHalfWidth()", (void*) &AllBinaryLayer_getHalfWidth))((void*) this) >> 1) - 1;
    this->quarterHeight = (((typeof(&AllBinaryLayer_getHalfHeight)) java_virtual_method(this, "getHalfHeight", "getHalfHeight()", (void*) &AllBinaryLayer_getHalfHeight))((void*) this) >> 1) - 1;
    
    
    this->indexedAnimationInterfaceArrayP = (NullIndexedAnimationFactory_staticInit(), NullIndexedAnimationFactory_NULL_INDEXED_ANIMATION_ARRAY);
    
    
    
    
    
    
    
    
    
    this->linkedGDGameLayerList = BasicArrayListD_new();
    
    
    this->scalableProcessor = ScalableBaseProcessor_getInstance();
    this->moveProcessor = JAVA_WITH_OUTER(this, MoveProcessor_new, this);
    this->processor = this->moveProcessor;
    this->velocityBehavior = (DragVelocityBehavior_staticInit(), DragVelocityBehavior_instance);
    this->textChangeListener = JAVA_WITH_OUTER(this, GDTextChangeListener_new, this);
}


void GDGameLayer_init(GDGameLayer* this, Animation* primitiveDrawing, BasicArrayList* gameLayerList, BasicArrayList* gameLayerDestroyedList, BasicArrayList* behaviorList, VelocityProperties* velocityInterface, RemoteInfo* remoteInfo, Group** groupInterface, const char* gdName, AnimationInterfaceFactoryInterface** animationInterfaceFactoryInterfaceArray, BasicAnimationInterfaceFactoryInterface** proceduralAnimationInterfaceFactoryInterfaceArray, Rectangle* layerInfo, Rectangle*** rectangleArrayOfArrays, ViewPosition* viewPosition, GDObject* gdObject, GDAnimationBehaviorBase* animationBehavior, bool rotationAdjustment) {
    GDGameLayer_register();
    GDGameLayer_staticInit();
        MultiPlayerGameLayer_init(&this->base, remoteInfo, groupInterface, gdName, layerInfo, viewPosition);
        GDGameLayer_initFields(this);
        this->primitiveDrawing = primitiveDrawing;
        this->gameLayerList = gameLayerList;
        this->gameLayerDestroyedList = gameLayerDestroyedList;
        this->behaviorList = behaviorList;
        this->gdObject = gdObject;
        this->velocityInterface = velocityInterface;
        ((typeof(&CollidableDestroyableDamageableLayer_initPositionXYZ)) java_virtual_method(this, "initPositionXYZ", "initPositionXYZ(int|int|int|)", (void*) &CollidableDestroyableDamageableLayer_initPositionXYZ))((void*) this, this->gdObject->xP, this->gdObject->yP, this->gdObject->zOrder);
        ((typeof(&CollidableDestroyableDamageableLayer_initPosition)) java_virtual_method(this, "initPosition", "initPosition()", (void*) &CollidableDestroyableDamageableLayer_initPosition))((void*) this);
        int32_t size = java_array_length(animationInterfaceFactoryInterfaceArray);
        for (int32_t index = 0; index < size; index++) {
            const char* animationName = ({ void* c23_receiver = (void*) (this->gdObject); ((typeof(&GDObject_getAnimationFromIndex)) java_virtual_method(c23_receiver, "getAnimationFromIndex", "getAnimationFromIndex(int|)", (void*) &GDObject_getAnimationFromIndex))(c23_receiver, index); });
            ScaleProperties* scaleProperties = ScaleProperties_new();
            scaleProperties->scaleX = this->gdObject->initScaleX * this->gdObject->customScale;
            scaleProperties->scaleY = this->gdObject->initScaleY * this->gdObject->customScale;
            scaleProperties->scaleWidth = ({ void* c23_receiver = (void*) (this->gdObject); ((typeof(&GDObject_Width)) java_virtual_method(c23_receiver, "Width", "Width(Graphics|)", (void*) &GDObject_Width))(c23_receiver, (NullGraphics_staticInit(), NullGraphics_NULL_GRAPHICS)); });
            scaleProperties->scaleHeight = ({ void* c23_receiver = (void*) (this->gdObject); ((typeof(&GDObject_Height)) java_virtual_method(c23_receiver, "Height", "Height(Graphics|)", (void*) &GDObject_Height))(c23_receiver, (NullGraphics_staticInit(), NullGraphics_NULL_GRAPHICS)); });
            if (animationName != StringUtil_getInstance()->EMPTY_STRING && java_string_indexOf(animationName, GDGameLayer_HACK_ANIMATION_NAME) >= 0) {
                scaleProperties->shouldScale = true;
            }
            AnimationInterfaceFactoryInterface_setInitialScale(animationInterfaceFactoryInterfaceArray[index], scaleProperties);
        }
        this->initIndexedAnimationInterfaceArrayP = ({ void* c23_receiver = (void*) (animationBehavior); ((typeof(&GDAnimationBehaviorBase_initMethod)) java_virtual_method(c23_receiver, "init", "init(GDObject|AnimationInterfaceFactoryInterface[]|)", (void*) &GDAnimationBehaviorBase_initMethod))(c23_receiver, this->gdObject, animationInterfaceFactoryInterfaceArray); });
        ((typeof(&GDGameLayer_setIndexedAnimationInterfaceArray)) java_virtual_method(this, "setIndexedAnimationInterfaceArray", "setIndexedAnimationInterfaceArray(IndexedAnimation[]|)", (void*) &GDGameLayer_setIndexedAnimationInterfaceArray))(this, this->initIndexedAnimationInterfaceArrayP);
        if (({ void* c23_receiver = (void*) (this->initIndexedAnimationInterfaceArrayP[0]); ((typeof(&IndexedAnimation_getSize)) java_virtual_method(c23_receiver, "getSize", "getSize()", (void*) &IndexedAnimation_getSize))(c23_receiver); }) >= 90 && rotationAdjustment) {
            this->resetAnimationBehavior = ResetRotationAnimationBehavior_getInstance();
        } else {
            this->resetAnimationBehavior = ResetAnimationBehavior_getInstance();
        }
        ({ void* c23_receiver = (void*) (animationBehavior); ((typeof(&GDAnimationBehaviorBase_add)) java_virtual_method(c23_receiver, "add", "add(GDGameLayer|)", (void*) &GDAnimationBehaviorBase_add))(c23_receiver, this); });
        GDTwodBehavior* dimensionalBehavior = nullptr;
        if (java_array_length(this->initIndexedAnimationInterfaceArrayP) > 0 && ({ void* c23_receiver = (void*) (this->initIndexedAnimationInterfaceArrayP[0]); ((typeof(&Animation_isThreed)) java_virtual_method(c23_receiver, "isThreed", "isThreed()", (void*) &Animation_isThreed))(c23_receiver); })) {
            dimensionalBehavior = GDThreedBehavior_new(animationBehavior, ((RotationAnimation**) this->initIndexedAnimationInterfaceArrayP));
        } else {
            dimensionalBehavior = GDTwodBehavior_new(animationBehavior);
        }
        this->dimensionalBehavior = dimensionalBehavior;
        this->combatBaseBehaviorP = CombatBaseBehavior_new(DamageableBaseBehavior_getInstance(), GDDestroyableSimpleBehavior_new(this));
        ({ void* c23_receiver = (void*) (this->dimensionalBehavior); ((typeof(&GDTwodBehavior_reset)) java_virtual_method(c23_receiver, "reset", "reset(GDGameLayer|GDObject|)", (void*) &GDTwodBehavior_reset))(c23_receiver, this, gdObject); });
        this->rectangleArrayOfArrays = rectangleArrayOfArrays;
}

GDGameLayer* GDGameLayer_new(Animation* primitiveDrawing, BasicArrayList* gameLayerList, BasicArrayList* gameLayerDestroyedList, BasicArrayList* behaviorList, VelocityProperties* velocityInterface, RemoteInfo* remoteInfo, Group** groupInterface, const char* gdName, AnimationInterfaceFactoryInterface** animationInterfaceFactoryInterfaceArray, BasicAnimationInterfaceFactoryInterface** proceduralAnimationInterfaceFactoryInterfaceArray, Rectangle* layerInfo, Rectangle*** rectangleArrayOfArrays, ViewPosition* viewPosition, GDObject* gdObject, GDAnimationBehaviorBase* animationBehavior, bool rotationAdjustment) {
    GDGameLayer* this = java_object_alloc(sizeof(GDGameLayer), "GDGameLayer");
    GDGameLayer_init(this, primitiveDrawing, gameLayerList, gameLayerDestroyedList, behaviorList, velocityInterface, remoteInfo, groupInterface, gdName, animationInterfaceFactoryInterfaceArray, proceduralAnimationInterfaceFactoryInterfaceArray, layerInfo, rectangleArrayOfArrays, viewPosition, gdObject, animationBehavior, rotationAdjustment);
    return this;
}


bool GDGameLayer_hasCollisionMask(GDGameLayer* this) {
        if (this->rectangleArrayOfArrays != nullptr && java_array_length(this->rectangleArrayOfArrays) > 0 && java_array_length(this->rectangleArrayOfArrays[0]) > 0) {
            return true;
        } else {
            return false;
        }
}


// throws Exception
void GDGameLayer_setGDObject(GDGameLayer* this, GDObject* gdObject) {
        int32_t size = java_array_length(this->initIndexedAnimationInterfaceArrayP);
        for (int32_t index = 0; index < size; index++) {
            ({ void* c23_receiver = (void*) (this->initIndexedAnimationInterfaceArrayP[index]); ((typeof(&IndexedAnimation_setFrame)) java_virtual_method(c23_receiver, "setFrame", "setFrame(int|)", (void*) &IndexedAnimation_setFrame))(c23_receiver, ({ void* c23_receiver = (void*) (this->frameUtil); ((typeof(&FrameUtil_getFrameForAngle)) java_virtual_method(c23_receiver, "getFrameForAngle", "getFrameForAngle(short|int|)", (void*) &FrameUtil_getFrameForAngle))(c23_receiver, ((int16_t) 0), 1); })); });
        }
        gdObject->angleP = this->gdObject->angleP;
        ({ void* c23_receiver = (void*) (({ void* c23_receiver = (void*) (this->dimensionalBehavior); ((typeof(&GDTwodBehavior_getAnimationBehavior)) java_virtual_method(c23_receiver, "getAnimationBehavior", "getAnimationBehavior()", (void*) &GDTwodBehavior_getAnimationBehavior))(c23_receiver); })); ((typeof(&GDAnimationBehaviorBase_setAnimationArray)) java_virtual_method(c23_receiver, "setAnimationArray", "setAnimationArray(IndexedAnimation[]|)", (void*) &GDAnimationBehaviorBase_setAnimationArray))(c23_receiver, this->initIndexedAnimationInterfaceArrayP); });
        ((typeof(&GDGameLayer_setIndexedAnimationInterfaceArray)) java_virtual_method(this, "setIndexedAnimationInterfaceArray", "setIndexedAnimationInterfaceArray(IndexedAnimation[]|)", (void*) &GDGameLayer_setIndexedAnimationInterfaceArray))(this, this->initIndexedAnimationInterfaceArrayP);
        ({ void* c23_receiver = (void*) (this->dimensionalBehavior); ((typeof(&GDTwodBehavior_reset)) java_virtual_method(c23_receiver, "reset", "reset(GDGameLayer|GDObject|)", (void*) &GDTwodBehavior_reset))(c23_receiver, this, gdObject); });
        this->gdObject = gdObject;
        ((typeof(&CollidableDestroyableDamageableLayer_initPositionXYZ)) java_virtual_method(this, "initPositionXYZ", "initPositionXYZ(int|int|int|)", (void*) &CollidableDestroyableDamageableLayer_initPositionXYZ))((void*) this, this->gdObject->xP, this->gdObject->yP, this->gdObject->zOrder);
        ((typeof(&CollidableDestroyableDamageableLayer_initPosition)) java_virtual_method(this, "initPosition", "initPosition()", (void*) &CollidableDestroyableDamageableLayer_initPosition))((void*) this);
        ((typeof(&GDGameLayer_setDestroyed)) java_virtual_method(this, "setDestroyed", "setDestroyed(boolean|)", (void*) &GDGameLayer_setDestroyed))(this, false);
}


// throws Exception
void GDGameLayer_set(GDGameLayer* this, GL* gl) {
        int32_t size = java_array_length(this->initIndexedAnimationInterfaceArrayP);
        OpenGLSurfaceChangedInterface* openGLSurfaceChangedInterface = nullptr;
        for (int32_t index = 0; index < size; index++) {
            openGLSurfaceChangedInterface = ((OpenGLSurfaceChangedInterface*) this->initIndexedAnimationInterfaceArrayP[index]);
            OpenGLSurfaceChangedInterface_set(openGLSurfaceChangedInterface, gl);
        }
}


VelocityProperties* GDGameLayer_getVelocityProperties(GDGameLayer* this) {
        return this->velocityInterface;
}


void GDGameLayer_setRotation(GDGameLayer* this, int16_t angleAdjustment) {
        ({ void* c23_receiver = (void*) (({ void* c23_receiver = (void*) (this->dimensionalBehavior); ((typeof(&GDTwodBehavior_getAnimationBehavior)) java_virtual_method(c23_receiver, "getAnimationBehavior", "getAnimationBehavior()", (void*) &GDTwodBehavior_getAnimationBehavior))(c23_receiver); })); ((typeof(&GDAnimationBehaviorBase_setRotation)) java_virtual_method(c23_receiver, "setRotation", "setRotation(GDGameLayer|short|)", (void*) &GDAnimationBehaviorBase_setRotation))(c23_receiver, this, angleAdjustment); });
}


IndexedAnimation** GDGameLayer_getInitIndexedAnimationInterfaceArray(GDGameLayer* this) {
        return this->initIndexedAnimationInterfaceArrayP;
}


void GDGameLayer_setIndexedAnimationInterfaceArray(GDGameLayer* this, IndexedAnimation** animationInterface) {
        this->indexedAnimationInterfaceArrayP = animationInterface;
}


IndexedAnimation** GDGameLayer_getIndexedAnimationInterfaceArray(GDGameLayer* this) {
        return this->indexedAnimationInterfaceArrayP;
}


IndexedAnimation* GDGameLayer_getIndexedAnimationInterface(GDGameLayer* this) {
        return this->indexedAnimationInterfaceArrayP[this->gdObject->animation];
}


CombatBaseBehavior* GDGameLayer_getCombatBaseBehavior(GDGameLayer* this) {
        return this->combatBaseBehaviorP;
}


// throws Exception
void GDGameLayer_damage(GDGameLayer* this, int32_t damage, int32_t damageType) {
        ({ void* c23_receiver = (void*) (({ void* c23_receiver = (void*) (this->combatBaseBehaviorP); ((typeof(&CombatBaseBehavior_getDamageableBaseBehavior)) java_virtual_method(c23_receiver, "getDamageableBaseBehavior", "getDamageableBaseBehavior()", (void*) &CombatBaseBehavior_getDamageableBaseBehavior))(c23_receiver); })); ((typeof(&DamageableBaseBehavior_damage)) java_virtual_method(c23_receiver, "damage", "damage(int|int|)", (void*) &DamageableBaseBehavior_damage))(c23_receiver, damage, damageType); });
}


// throws Exception
int32_t GDGameLayer_getDamage(GDGameLayer* this, int32_t damageType) {
        return ({ void* c23_receiver = (void*) (({ void* c23_receiver = (void*) (this->combatBaseBehaviorP); ((typeof(&CombatBaseBehavior_getDamageableBaseBehavior)) java_virtual_method(c23_receiver, "getDamageableBaseBehavior", "getDamageableBaseBehavior()", (void*) &CombatBaseBehavior_getDamageableBaseBehavior))(c23_receiver); })); ((typeof(&DamageableBaseBehavior_getDamage)) java_virtual_method(c23_receiver, "getDamage", "getDamage(int|)", (void*) &DamageableBaseBehavior_getDamage))(c23_receiver, damageType); });
}


// throws Exception
bool GDGameLayer_isDestroyed(GDGameLayer* this) {
        return ({ void* c23_receiver = (void*) (({ void* c23_receiver = (void*) (this->combatBaseBehaviorP); ((typeof(&CombatBaseBehavior_getDestroyableBaseBehavior)) java_virtual_method(c23_receiver, "getDestroyableBaseBehavior", "getDestroyableBaseBehavior()", (void*) &CombatBaseBehavior_getDestroyableBaseBehavior))(c23_receiver); })); ((typeof(&DestroyableBaseBehavior_isDestroyed)) java_virtual_method(c23_receiver, "isDestroyed", "isDestroyed()", (void*) &DestroyableBaseBehavior_isDestroyed))(c23_receiver); });
}


// throws Exception
void GDGameLayer_setDestroyed(GDGameLayer* this, bool destroyed) {
        ({ void* c23_receiver = (void*) (this->gameLayerList); ((typeof(&BasicArrayList_remove)) java_virtual_method(c23_receiver, "remove", "remove(Any|)", (void*) &BasicArrayList_remove))(c23_receiver, this); });
        ({ void* c23_receiver = (void*) (this->gameLayerDestroyedList); ((typeof(&BasicArrayList_add)) java_virtual_method(c23_receiver, "add", "add(Any|)", (void*) &BasicArrayList_add))(c23_receiver, this); });
        ({ void* c23_receiver = (void*) (({ void* c23_receiver = (void*) (this->combatBaseBehaviorP); ((typeof(&CombatBaseBehavior_getDestroyableBaseBehavior)) java_virtual_method(c23_receiver, "getDestroyableBaseBehavior", "getDestroyableBaseBehavior()", (void*) &CombatBaseBehavior_getDestroyableBaseBehavior))(c23_receiver); })); ((typeof(&DestroyableBaseBehavior_setDestroyed)) java_virtual_method(c23_receiver, "setDestroyed", "setDestroyed(boolean|)", (void*) &DestroyableBaseBehavior_setDestroyed))(c23_receiver, destroyed); });
}


void GDGameLayer_move(GDGameLayer* this) {
        int64_t velocityX = ({ void* c23_receiver = (void*) (({ void* c23_receiver = (void*) (this->velocityInterface); ((typeof(&BasicVelocityProperties_getVelocityXBasicDecimalP)) java_virtual_method(c23_receiver, "getVelocityXBasicDecimalP", "getVelocityXBasicDecimalP()", (void*) &BasicVelocityProperties_getVelocityXBasicDecimalP))(c23_receiver); })); ((typeof(&BasicDecimal_getUnscaled)) java_virtual_method(c23_receiver, "getUnscaled", "getUnscaled()", (void*) &BasicDecimal_getUnscaled))(c23_receiver); });
        int64_t velocityY = ({ void* c23_receiver = (void*) (({ void* c23_receiver = (void*) (this->velocityInterface); ((typeof(&BasicVelocityProperties_getVelocityYBasicDecimalP)) java_virtual_method(c23_receiver, "getVelocityYBasicDecimalP", "getVelocityYBasicDecimalP()", (void*) &BasicVelocityProperties_getVelocityYBasicDecimalP))(c23_receiver); })); ((typeof(&BasicDecimal_getUnscaled)) java_virtual_method(c23_receiver, "getUnscaled", "getUnscaled()", (void*) &BasicDecimal_getUnscaled))(c23_receiver); });
        this->realX = this->realX + velocityX;
        this->realY = this->realY + velocityY;
        int32_t scaleFactorValue = this->scaleFactorFactory->DEFAULT_SCALE_VALUE;
        int32_t x = ((int32_t) (this->realX / ((int64_t) scaleFactorValue)));
        int32_t y = ((int32_t) (this->realY / ((int64_t) scaleFactorValue)));
        AllBinaryLayer_setPosition((void*) (&this->base), x, y, this->base.base.base.base.base.base.z);
}


int32_t GDGameLayer_isMovingX(GDGameLayer* this) {
        return (({ void* c23_receiver = (void*) (({ void* c23_receiver = (void*) (this->velocityInterface); ((typeof(&BasicVelocityProperties_getVelocityXBasicDecimalP)) java_virtual_method(c23_receiver, "getVelocityXBasicDecimalP", "getVelocityXBasicDecimalP()", (void*) &BasicVelocityProperties_getVelocityXBasicDecimalP))(c23_receiver); })); ((typeof(&BasicDecimal_getScaled)) java_virtual_method(c23_receiver, "getScaled", "getScaled()", (void*) &BasicDecimal_getScaled))(c23_receiver); }) / this->SCALE_FACTOR);
}


int32_t GDGameLayer_isMovingY(GDGameLayer* this) {
        return (({ void* c23_receiver = (void*) (({ void* c23_receiver = (void*) (this->velocityInterface); ((typeof(&BasicVelocityProperties_getVelocityYBasicDecimalP)) java_virtual_method(c23_receiver, "getVelocityYBasicDecimalP", "getVelocityYBasicDecimalP()", (void*) &BasicVelocityProperties_getVelocityYBasicDecimalP))(c23_receiver); })); ((typeof(&BasicDecimal_getScaled)) java_virtual_method(c23_receiver, "getScaled", "getScaled()", (void*) &BasicDecimal_getScaled))(c23_receiver); }) / this->SCALE_FACTOR);
}


void GDGameLayer_setPosition(GDGameLayer* this, int32_t x, int32_t y, int32_t z) {
        AllBinaryLayer_setPosition((void*) (&this->base), x, y, z);
        int32_t scaleFactorValue = ScaleFactorFactory_getInstance()->DEFAULT_SCALE_VALUE;
        this->realX = ((int64_t) (x * scaleFactorValue));
        this->realY = ((int64_t) (y * scaleFactorValue));
}


void GDGameLayer_AddForceUsingPolarCoordinates(GDGameLayer* this, float angle, float length, float clearing) {
        int16_t adjustedAngle = ((int16_t) angle);
        while (((int32_t) adjustedAngle) > 359) {
            adjustedAngle = ((int16_t) (adjustedAngle - 360));
        }
        while (((int32_t) adjustedAngle) < 0) {
            adjustedAngle = ((int16_t) (adjustedAngle + 360));
        }
        this->gdObject->forceAngle = ((int32_t) adjustedAngle);
        ({ void* c23_receiver = (void*) (this->velocityInterface); ((typeof(&VelocityProperties_setVelocityi)) java_virtual_method(c23_receiver, "setVelocityi", "setVelocityi(long|int|int|)", (void*) &VelocityProperties_setVelocityi))(c23_receiver, ((int64_t) length) * ((int64_t) this->SCALE_FACTOR2), ((int32_t) adjustedAngle), 0); });
        if (clearing == 1.0f) {
            if (this->processor == this->moveProcessor) {
                this->processor = JAVA_WITH_OUTER(this, MoveAndUpdateProcessor_new, this);
            }
        }
}


void GDGameLayer_StopForce(GDGameLayer* this) {
        ({ void* c23_receiver = (void*) (this->velocityInterface); ((typeof(&VelocityProperties_setVelocityi)) java_virtual_method(c23_receiver, "setVelocityi", "setVelocityi(long|int|int|)", (void*) &VelocityProperties_setVelocityi))(c23_receiver, 0, 0, 0); });
}


void GDGameLayer_AddForce(GDGameLayer* this, int32_t x, int32_t y) {
        ({ void* c23_receiver = (void*) (({ void* c23_receiver = (void*) (this->velocityInterface); ((typeof(&BasicVelocityProperties_getVelocityXBasicDecimalP)) java_virtual_method(c23_receiver, "getVelocityXBasicDecimalP", "getVelocityXBasicDecimalP()", (void*) &BasicVelocityProperties_getVelocityXBasicDecimalP))(c23_receiver); })); ((typeof(&BasicDecimal_setint)) java_virtual_method(c23_receiver, "setint", "setint(int|)", (void*) &BasicDecimal_setint))(c23_receiver, x * this->SCALE_FACTOR2); });
        ({ void* c23_receiver = (void*) (({ void* c23_receiver = (void*) (this->velocityInterface); ((typeof(&BasicVelocityProperties_getVelocityYBasicDecimalP)) java_virtual_method(c23_receiver, "getVelocityYBasicDecimalP", "getVelocityYBasicDecimalP()", (void*) &BasicVelocityProperties_getVelocityYBasicDecimalP))(c23_receiver); })); ((typeof(&BasicDecimal_setint)) java_virtual_method(c23_receiver, "setint", "setint(int|)", (void*) &BasicDecimal_setint))(c23_receiver, y * this->SCALE_FACTOR2); });
}


void GDGameLayer_updatePosition(GDGameLayer* this) {
        ((typeof(&GDGameLayer_setPosition)) java_virtual_method(this, "setPosition", "setPosition(int|int|int|)", (void*) &GDGameLayer_setPosition))(this, this->gdObject->xP, this->gdObject->yP, this->gdObject->zOrder);
}


void GDGameLayer_updateSize(GDGameLayer* this) {
        ((typeof(&AllBinaryGameLayer_setWidth)) java_virtual_method(this, "setWidth", "setWidth(int|)", (void*) &AllBinaryGameLayer_setWidth))((void*) this, this->gdObject->width);
        ((typeof(&AllBinaryGameLayer_setHeight)) java_virtual_method(this, "setHeight", "setHeight(int|)", (void*) &AllBinaryGameLayer_setHeight))((void*) this, this->gdObject->height);
}


// throws Exception
void GDGameLayer_process(GDGameLayer* this, int64_t timeDelta) {
        ({ void* c23_receiver = (void*) (this->processor); ((typeof(&Processor_processt)) java_virtual_method(c23_receiver, "processt", "processt(long|)", (void*) &Processor_processt))(c23_receiver, timeDelta); });
}


void GDGameLayer_updateGDObject(GDGameLayer* this, int64_t timeDelta) {
        GDObject_setX(this->gdObject, this->base.base.base.base.base.base.x);
        GDObject_setY(this->gdObject, this->base.base.base.base.base.base.y);
        ((typeof(&GDGameLayer_updateRotation)) java_virtual_method(this, "updateRotation", "updateRotation(long|)", (void*) &GDGameLayer_updateRotation))(this, timeDelta);
        int32_t opacity = ((int32_t) this->gdObject->opacity);
        if (opacity < 0) {
            opacity = 0;
        }
        int32_t size = java_array_length(this->initIndexedAnimationInterfaceArrayP);
        for (int32_t index = 0; index < size; index++) {
            ({ void* c23_receiver = (void*) (this->initIndexedAnimationInterfaceArrayP[index]); ((typeof(&Animation_setAlpha)) java_virtual_method(c23_receiver, "setAlpha", "setAlpha(int|)", (void*) &Animation_setAlpha))(c23_receiver, opacity); });
            ({ void* c23_receiver = (void*) (this->scalableProcessor); ((typeof(&ScalableBaseProcessor_process)) java_virtual_method(c23_receiver, "process", "process(GDGameLayer|IndexedAnimation|)", (void*) &ScalableBaseProcessor_process))(c23_receiver, this, this->initIndexedAnimationInterfaceArrayP[index]); });
            if (this->gdObject->basicColor != BasicColorFactory_getInstance()->NULL_COLOR) {
                ({ void* c23_receiver = (void*) (this->initIndexedAnimationInterfaceArrayP[index]); ((typeof(&Animation_changeBasicColor)) java_virtual_method(c23_receiver, "changeBasicColor", "changeBasicColor(BasicColor|)", (void*) &Animation_changeBasicColor))(c23_receiver, this->gdObject->basicColor); });
            }
        }
}


void GDGameLayer_resetAnimation(GDGameLayer* this) {
        ({ void* c23_receiver = (void*) (this->resetAnimationBehavior); ((typeof(&ResetAnimationBehavior_resetAnimation)) java_virtual_method(c23_receiver, "resetAnimation", "resetAnimation(IndexedAnimation[]|int|)", (void*) &ResetAnimationBehavior_resetAnimation))(c23_receiver, this->indexedAnimationInterfaceArrayP, this->gdObject->animation); });
}


// throws Exception
void GDGameLayer_animate(GDGameLayer* this, int64_t timeDelta) {
        ({ void* c23_receiver = (void*) (this->velocityBehavior); ((typeof(&VelocityBehaviorBase_reduce)) java_virtual_method(c23_receiver, "reduce", "reduce(BasicVelocityProperties|int|int|)", (void*) &VelocityBehaviorBase_reduce))(c23_receiver, this->velocityInterface, 30, 100); });
        ({ void* c23_receiver = (void*) (({ void* c23_receiver = (void*) (this->dimensionalBehavior); ((typeof(&GDTwodBehavior_getAnimationBehavior)) java_virtual_method(c23_receiver, "getAnimationBehavior", "getAnimationBehavior()", (void*) &GDTwodBehavior_getAnimationBehavior))(c23_receiver); })); ((typeof(&GDAnimationBehaviorBase_animate)) java_virtual_method(c23_receiver, "animate", "animate(GDObject|IndexedAnimation[]|long|)", (void*) &GDAnimationBehaviorBase_animate))(c23_receiver, this->gdObject, this->initIndexedAnimationInterfaceArrayP, timeDelta); });
        ({ void* c23_receiver = (void*) (this->primitiveDrawing); ((typeof(&Animation_nextFrame)) java_virtual_method(c23_receiver, "nextFrame", "nextFrame()", (void*) &Animation_nextFrame))(c23_receiver); });
}


void GDGameLayer_updateRotation(GDGameLayer* this, int64_t timeDelta) {
        ({ void* c23_receiver = (void*) (this->dimensionalBehavior); ((typeof(&GDTwodBehavior_updateRotation)) java_virtual_method(c23_receiver, "updateRotation", "updateRotation(GDGameLayer|long|)", (void*) &GDTwodBehavior_updateRotation))(c23_receiver, this, timeDelta); });
}


void GDGameLayer_setScalable(GDGameLayer* this) {
        if (this->scalableProcessor == ScalableBaseProcessor_getInstance()) {
            int32_t size = java_array_length(this->initIndexedAnimationInterfaceArrayP);
            for (int32_t index = 0; index < size; index++) {
                ({ void* c23_receiver = (void*) (this->initIndexedAnimationInterfaceArrayP[index]); ((typeof(&Animation_setMaxScale)) java_virtual_method(c23_receiver, "setMaxScale", "setMaxScale(float|float|)", (void*) &Animation_setMaxScale))(c23_receiver, 5.0f, 5.0f); });
            }
        }
        this->scalableProcessor = ScalableProcessor_getInstance();
}


// throws Exception
bool GDGameLayer_isDestination(GDGameLayer* this, GDGameLayer* gdGameLayer) {
        java_throw(java_exception_new("RuntimeException", ""));
}


// throws Exception
int32_t GDGameLayer_AnimationFrameCount(GDGameLayer* this) {
        return ({ void* c23_receiver = (void*) (((typeof(&GDGameLayer_getIndexedAnimationInterface)) java_virtual_method(this, "getIndexedAnimationInterface", "getIndexedAnimationInterface()", (void*) &GDGameLayer_getIndexedAnimationInterface))(this)); ((typeof(&IndexedAnimation_getSize)) java_virtual_method(c23_receiver, "getSize", "getSize()", (void*) &IndexedAnimation_getSize))(c23_receiver); });
}


void GDGameLayer_paint(GDGameLayer* this, Graphics* graphics) {
        JAVA_TRY_NAMED(c23_frame_N96391) {
            AllBinaryGameLayer_paintFirst((void*) (&this->base), graphics);
            ViewPositionBase* viewPosition = ((typeof(&AllBinaryLayer_getViewPosition)) java_virtual_method(this, "getViewPosition", "getViewPosition()", (void*) &AllBinaryLayer_getViewPosition))((void*) this);
            int32_t x = ({ void* c23_receiver = (void*) (viewPosition); ((typeof(&GPoint_getX)) java_virtual_method(c23_receiver, "getX", "getX()", (void*) &GPoint_getX))(c23_receiver); });
            int32_t y = ({ void* c23_receiver = (void*) (viewPosition); ((typeof(&GPoint_getY)) java_virtual_method(c23_receiver, "getY", "getY()", (void*) &GPoint_getY))(c23_receiver); });
            ({ void* c23_receiver = (void*) (this->indexedAnimationInterfaceArrayP[this->gdObject->animation]); ((typeof(&Animation_paintXY)) java_virtual_method(c23_receiver, "paintXY", "paintXY(Graphics|int|int|)", (void*) &Animation_paintXY))(c23_receiver, graphics, x, y); });
            ({ void* c23_receiver = (void*) (this->primitiveDrawing); ((typeof(&Animation_paintXY)) java_virtual_method(c23_receiver, "paintXY", "paintXY(Graphics|int|int|)", (void*) &Animation_paintXY))(c23_receiver, graphics, x, y); });
            ((typeof(&GDGameLayer_paintDebug)) java_virtual_method(this, "paintDebug", "paintDebug(Graphics|)", (void*) &GDGameLayer_paintDebug))(this, graphics);
        } JAVA_CATCH(Exception, e) {
            ({ void* c23_receiver = (void*) (this->base.base.base.base.base.base.logUtil); ((typeof(&LogUtil_put)) java_virtual_method(c23_receiver, "put", "put(String|Any|String|Any|)", (void*) &LogUtil_put))(c23_receiver, this->base.base.base.base.commonStrings->EXCEPTION, this, "paint", e); });
        } JAVA_END_TRY;
}


void GDGameLayer_paintThreed(GDGameLayer* this, Graphics* graphics) {
        JAVA_TRY_NAMED(c23_frame_N96892) {
            ViewPositionBase* viewPosition = ((typeof(&AllBinaryLayer_getViewPosition)) java_virtual_method(this, "getViewPosition", "getViewPosition()", (void*) &AllBinaryLayer_getViewPosition))((void*) this);
            int32_t x = ({ void* c23_receiver = (void*) (viewPosition); ((typeof(&GPoint_getX)) java_virtual_method(c23_receiver, "getX", "getX()", (void*) &GPoint_getX))(c23_receiver); });
            int32_t y = ({ void* c23_receiver = (void*) (viewPosition); ((typeof(&GPoint_getY)) java_virtual_method(c23_receiver, "getY", "getY()", (void*) &GPoint_getY))(c23_receiver); });
            int32_t z = ({ void* c23_receiver = (void*) (viewPosition); ((typeof(&GPoint_getZ)) java_virtual_method(c23_receiver, "getZ", "getZ()", (void*) &GPoint_getZ))(c23_receiver); });
            ({ void* c23_receiver = (void*) (this->indexedAnimationInterfaceArrayP[this->gdObject->animation]); ((typeof(&Animation_paintThreedXYZ)) java_virtual_method(c23_receiver, "paintThreedXYZ", "paintThreedXYZ(Graphics|int|int|int|)", (void*) &Animation_paintThreedXYZ))(c23_receiver, graphics, x, y, z); });
            ({ void* c23_receiver = (void*) (this->primitiveDrawing); ((typeof(&Animation_paintThreedXYZ)) java_virtual_method(c23_receiver, "paintThreedXYZ", "paintThreedXYZ(Graphics|int|int|int|)", (void*) &Animation_paintThreedXYZ))(c23_receiver, graphics, x, y, z); });
        } JAVA_CATCH(Exception, e) {
            ({ void* c23_receiver = (void*) (this->base.base.base.base.base.base.logUtil); ((typeof(&LogUtil_put)) java_virtual_method(c23_receiver, "put", "put(String|Any|String|Any|)", (void*) &LogUtil_put))(c23_receiver, this->base.base.base.base.commonStrings->EXCEPTION, this, "paintThreed", e); });
        } JAVA_END_TRY;
}


void GDGameLayer_paintPoints(GDGameLayer* this, Graphics* graphics) {
}


void GDGameLayer_paintAngle(GDGameLayer* this, int16_t angle, Graphics* graphics) {
        int32_t adjustedAngle = ((int32_t) angle);
}


void GDGameLayer_paintDebug(GDGameLayer* this, Graphics* graphics) {
        AllBinaryGameLayer_paintDebug((void*) (&this->base), graphics);
        ({ void* c23_receiver = (void*) (((typeof(&CollidableCompositeLayer_getCollidableInferface)) java_virtual_method(this, "getCollidableInferface", "getCollidableInferface()", (void*) &CollidableCompositeLayer_getCollidableInferface))((void*) this)); ((typeof(&CollidableBaseBehavior_paint)) java_virtual_method(c23_receiver, "paint", "paint(CollidableCompositeLayer|Graphics|)", (void*) &CollidableBaseBehavior_paint))(c23_receiver, this, graphics); });
}


void GDGameLayer_setBasicColor(GDGameLayer* this, BasicColor* basicColor) {
        ({ void* c23_receiver = (void*) (this->initIndexedAnimationInterfaceArrayP[0]); ((typeof(&Animation_setBasicColorP)) java_virtual_method(c23_receiver, "setBasicColorP", "setBasicColorP(BasicColor|)", (void*) &Animation_setBasicColorP))(c23_receiver, basicColor); });
}


void GDGameLayer_setBackgroundBasicColor(GDGameLayer* this, BasicColor* basicColor) {
        ({ void* c23_receiver = (void*) (this->initIndexedAnimationInterfaceArrayP[0]); ((typeof(&Animation_setBackgroundBasicColorP)) java_virtual_method(c23_receiver, "setBackgroundBasicColorP", "setBackgroundBasicColorP(BasicColor|)", (void*) &Animation_setBackgroundBasicColorP))(c23_receiver, basicColor); });
}


void GDGameLayer_setText2_1(GDGameLayer* this, int32_t value) {
        GDGameLayer_setText(this, java_string_of(value));
}


// Java overloaded method: C needs a different name
void GDGameLayer_setText2_2(GDGameLayer* this, const char* text) {
        TextInterface* textInterface = (((TextInterface*) this->initIndexedAnimationInterfaceArrayP[0]));
        if (text == nullptr) {
            TextInterface_setTextWithOnMeasure(textInterface, this->stringUtil->EMPTY_STRING, this->textChangeListener);
        } else {
            TextInterface_setTextWithOnMeasure(textInterface, text, this->textChangeListener);
        }
}


void GDGameLayer_onMeasure(GDGameLayer* this) {
        java_throw(java_exception_new("RuntimeException", ""));
}


const char* GDGameLayer_Text(GDGameLayer* this) {
        TextInterface* textInterface = (((TextInterface*) this->initIndexedAnimationInterfaceArrayP[0]));
        return TextInterface_getText(textInterface);
}


GDTwodBehavior* GDGameLayer_getDimensionalBehavior(GDGameLayer* this) {
        return this->dimensionalBehavior;
}


void GDGameLayer_setValue(GDGameLayer* this, int32_t value) {
        java_throw(java_exception_new("RuntimeException", ""));
}


int32_t GDGameLayer_Value(GDGameLayer* this) {
        java_throw(java_exception_new("RuntimeException", ""));
}


void GDGameLayer_toStringAppend(GDGameLayer* this, StringMaker* stringBuffer) {
        CollidableDestroyableDamageableLayer_toStringAppend((void*) (&this->base), stringBuffer);
        if (this->dimensionalBehavior != nullptr) {
            ({ void* c23_receiver = (void*) (({ void* c23_receiver = (void*) (this->dimensionalBehavior); ((typeof(&GDTwodBehavior_getAnimationBehavior)) java_virtual_method(c23_receiver, "getAnimationBehavior", "getAnimationBehavior()", (void*) &GDTwodBehavior_getAnimationBehavior))(c23_receiver); })); ((typeof(&GDAnimationBehaviorBase_toString)) java_virtual_method(c23_receiver, "toString", "toString(GDObject|StringMaker|)", (void*) &GDAnimationBehaviorBase_toString))(c23_receiver, this->gdObject, stringBuffer); });
        }
        ({ void* c23_receiver = (void*) (stringBuffer); ((typeof(&StringMaker_append)) java_virtual_method(c23_receiver, "append", "append(String|)", (void*) &StringMaker_append))(c23_receiver, java_string_of(this->gdObject)); });
}


const char* GDGameLayer_toString(GDGameLayer* this) {
        StringMaker* stringBuffer = StringMaker_new();
        ((typeof(&GDGameLayer_toStringAppend)) java_virtual_method(this, "toStringAppend", "toStringAppend(StringMaker|)", (void*) &GDGameLayer_toStringAppend))(this, stringBuffer);
        return java_string_of(stringBuffer);
}


    
    

void MoveProcessor_staticInit(void) {
    static bool initialized = false;
    if (initialized) {
        return;
    }
    initialized = true;
}

void MoveProcessor_register(void) {
    static bool registered = false;
    if (registered) {
        return;
    }
    registered = true;
    java_register_class("MoveProcessor", "Processor");
    java_register_method("MoveProcessor", "processt", (void*) MoveProcessor_processt);
    java_register_method("MoveProcessor", "processt(long|)", (void*) MoveProcessor_processt);
    java_register_method("MoveProcessor", "processt@2", (void*) MoveProcessor_processt);
}

static void MoveProcessor_initFields(MoveProcessor* this) {
        
}
    

    void MoveProcessor_init(MoveProcessor* this, GDGameLayer* gameLayer) {
    MoveProcessor_register();
    MoveProcessor_staticInit();
    this->outer_this = java_outer_take();
    Processor_init(&this->base);
        MoveProcessor_initFields(this);
            this->gameLayer = gameLayer;
    }

    MoveProcessor* MoveProcessor_new(GDGameLayer* gameLayer) {
        MoveProcessor* this = java_object_alloc(sizeof(MoveProcessor), "MoveProcessor");
        MoveProcessor_init(this, gameLayer);
        return this;
    }
    

    // throws Exception
    void MoveProcessor_processt(MoveProcessor* this, int64_t timeDelta) {
            ({ void* c23_receiver = (void*) (this->gameLayer); ((typeof(&GDGameLayer_move)) java_virtual_method(c23_receiver, "move", "move()", (void*) &GDGameLayer_move))(c23_receiver); });
    }


    
    

void MoveAndUpdateProcessor_staticInit(void) {
    static bool initialized = false;
    if (initialized) {
        return;
    }
    initialized = true;
}

void MoveAndUpdateProcessor_register(void) {
    static bool registered = false;
    if (registered) {
        return;
    }
    registered = true;
    java_register_class("MoveAndUpdateProcessor", "Processor");
    java_register_method("MoveAndUpdateProcessor", "processt", (void*) MoveAndUpdateProcessor_processt);
    java_register_method("MoveAndUpdateProcessor", "processt(long|)", (void*) MoveAndUpdateProcessor_processt);
    java_register_method("MoveAndUpdateProcessor", "processt@2", (void*) MoveAndUpdateProcessor_processt);
}

static void MoveAndUpdateProcessor_initFields(MoveAndUpdateProcessor* this) {
        
}
    

    void MoveAndUpdateProcessor_init(MoveAndUpdateProcessor* this, GDGameLayer* gameLayer) {
    MoveAndUpdateProcessor_register();
    MoveAndUpdateProcessor_staticInit();
    this->outer_this = java_outer_take();
    Processor_init(&this->base);
        MoveAndUpdateProcessor_initFields(this);
            this->gameLayer = gameLayer;
    }

    MoveAndUpdateProcessor* MoveAndUpdateProcessor_new(GDGameLayer* gameLayer) {
        MoveAndUpdateProcessor* this = java_object_alloc(sizeof(MoveAndUpdateProcessor), "MoveAndUpdateProcessor");
        MoveAndUpdateProcessor_init(this, gameLayer);
        return this;
    }
    

    // throws Exception
    void MoveAndUpdateProcessor_processt(MoveAndUpdateProcessor* this, int64_t timeDelta) {
            ({ void* c23_receiver = (void*) (this->gameLayer); ((typeof(&GDGameLayer_move)) java_virtual_method(c23_receiver, "move", "move()", (void*) &GDGameLayer_move))(c23_receiver); });
            ({ void* c23_receiver = (void*) (this->gameLayer); ((typeof(&GDGameLayer_updateGDObject)) java_virtual_method(c23_receiver, "updateGDObject", "updateGDObject(long|)", (void*) &GDGameLayer_updateGDObject))(c23_receiver, timeDelta); });
    }


    
    

void GDTextChangeListener_staticInit(void) {
    static bool initialized = false;
    if (initialized) {
        return;
    }
    initialized = true;
}

void GDTextChangeListener_register(void) {
    static bool registered = false;
    if (registered) {
        return;
    }
    registered = true;
    java_register_class("GDTextChangeListener", "TextChangeListener");
    java_register_method("GDTextChangeListener", "onMeasure", (void*) GDTextChangeListener_onMeasure);
    java_register_method("GDTextChangeListener", "onMeasure()", (void*) GDTextChangeListener_onMeasure);
    java_register_method("GDTextChangeListener", "onMeasure@1", (void*) GDTextChangeListener_onMeasure);
}

static void GDTextChangeListener_initFields(GDTextChangeListener* this) {
        
}
    

    void GDTextChangeListener_init(GDTextChangeListener* this, GDGameLayer* gameLayer) {
    GDTextChangeListener_register();
    GDTextChangeListener_staticInit();
    this->outer_this = java_outer_take();
    TextChangeListener_init(&this->base);
        GDTextChangeListener_initFields(this);
            this->gameLayer = gameLayer;
    }

    GDTextChangeListener* GDTextChangeListener_new(GDGameLayer* gameLayer) {
        GDTextChangeListener* this = java_object_alloc(sizeof(GDTextChangeListener), "GDTextChangeListener");
        GDTextChangeListener_init(this, gameLayer);
        return this;
    }
    

    void GDTextChangeListener_onMeasure(GDTextChangeListener* this) {
            ({ void* c23_receiver = (void*) (this->gameLayer); ((typeof(&GDGameLayer_onMeasure)) java_virtual_method(c23_receiver, "onMeasure", "onMeasure()", (void*) &GDGameLayer_onMeasure))(c23_receiver); });
    }

