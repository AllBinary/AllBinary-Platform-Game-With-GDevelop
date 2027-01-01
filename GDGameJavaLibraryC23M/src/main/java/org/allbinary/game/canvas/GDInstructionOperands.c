// Generated Code Do Not Modify
#include "org/allbinary/game/canvas/GDInstructionOperands.h"
#include "org/allbinary/logic/io/file/FileSystem.h"
#include "org/allbinary/game/layer/GDGameLayer.h"
#include "org/allbinary/game/layer/GDRichText.h"
#include "org/allbinary/game/layer/SoftJoystickInterface.h"
#include "org/allbinary/game/layout/GDObject.h"
#include "org/allbinary/game/layout/GDUtil.h"
#if __has_include("org/allbinary/game/canvas/GDSceneGlobals.h")
#include "org/allbinary/game/canvas/GDSceneGlobals.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDGlobals.h")
#include "org/allbinary/game/canvas/GDGlobals.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDInstructionState.h")
#include "org/allbinary/game/canvas/GDInstructionState.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDInstructionVariables.h")
#include "org/allbinary/game/canvas/GDInstructionVariables.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDDialogueBox.h")
#include "org/allbinary/game/canvas/GDDialogueBox.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDCharacterSelector.h")
#include "org/allbinary/game/canvas/GDCharacterSelector.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDShopDialog.h")
#include "org/allbinary/game/canvas/GDShopDialog.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDDirectories.h")
#include "org/allbinary/game/canvas/GDDirectories.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDFieldPath.h")
#include "org/allbinary/game/canvas/GDFieldPath.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDRecolorizer.h")
#include "org/allbinary/game/canvas/GDRecolorizer.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDInstruction.h")
#include "org/allbinary/game/canvas/GDInstruction.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDLinkedGrid.h")
#include "org/allbinary/game/canvas/GDLinkedGrid.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDWeaponHud.h")
#include "org/allbinary/game/canvas/GDWeaponHud.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDUpgradePicker.h")
#include "org/allbinary/game/canvas/GDUpgradePicker.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDInstanceSelection.h")
#include "org/allbinary/game/canvas/GDInstanceSelection.h"
#endif
#if __has_include("org/allbinary/logic/io/file/GDInstanceSelection.h")
#include "org/allbinary/logic/io/file/GDInstanceSelection.h"
#endif
#if __has_include("org/allbinary/game/layer/GDInstanceSelection.h")
#include "org/allbinary/game/layer/GDInstanceSelection.h"
#endif
#if __has_include("org/allbinary/game/layer/GDInstanceSelection.h")
#include "org/allbinary/game/layer/GDInstanceSelection.h"
#endif
#if __has_include("org/allbinary/game/layer/GDInstanceSelection.h")
#include "org/allbinary/game/layer/GDInstanceSelection.h"
#endif
#if __has_include("org/allbinary/game/layout/GDInstanceSelection.h")
#include "org/allbinary/game/layout/GDInstanceSelection.h"
#endif
#if __has_include("org/allbinary/game/layout/GDInstanceSelection.h")
#include "org/allbinary/game/layout/GDInstanceSelection.h"
#endif
#if __has_include("GDRecolorizer/GDInstanceSelection.h")
#include "GDRecolorizer/GDInstanceSelection.h"
#endif
#if __has_include("GDRecolorizer/GDInstanceSelection.h")
#include "GDRecolorizer/GDInstanceSelection.h"
#endif
#if __has_include("GDRecolorizer/GDInstanceSelection.h")
#include "GDRecolorizer/GDInstanceSelection.h"
#endif
#if __has_include("GDGlobals/GDInstanceSelection.h")
#include "GDGlobals/GDInstanceSelection.h"
#endif
#if __has_include("GDGlobals/GDInstanceSelection.h")
#include "GDGlobals/GDInstanceSelection.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDInstanceSelection.h")
#include "org/allbinary/game/canvas/GDInstanceSelection.h"
#endif
#if __has_include("org/allbinary/game/canvas/Class.h")
#include "org/allbinary/game/canvas/Class.h"
#endif
#if __has_include("org/allbinary/logic/io/file/Class.h")
#include "org/allbinary/logic/io/file/Class.h"
#endif
#if __has_include("org/allbinary/game/layer/Class.h")
#include "org/allbinary/game/layer/Class.h"
#endif
#if __has_include("org/allbinary/game/layer/Class.h")
#include "org/allbinary/game/layer/Class.h"
#endif
#if __has_include("org/allbinary/game/layer/Class.h")
#include "org/allbinary/game/layer/Class.h"
#endif
#if __has_include("org/allbinary/game/layout/Class.h")
#include "org/allbinary/game/layout/Class.h"
#endif
#if __has_include("org/allbinary/game/layout/Class.h")
#include "org/allbinary/game/layout/Class.h"
#endif
#if __has_include("GDRecolorizer/Class.h")
#include "GDRecolorizer/Class.h"
#endif
#if __has_include("GDRecolorizer/Class.h")
#include "GDRecolorizer/Class.h"
#endif
#if __has_include("GDRecolorizer/Class.h")
#include "GDRecolorizer/Class.h"
#endif
#if __has_include("GDGlobals/Class.h")
#include "GDGlobals/Class.h"
#endif
#if __has_include("GDGlobals/Class.h")
#include "GDGlobals/Class.h"
#endif
#if __has_include("java/lang/Class.h")
#include "java/lang/Class.h"
#endif
#if __has_include("org/allbinary/game/canvas/Class.h")
#include "org/allbinary/game/canvas/Class.h"
#endif
#if __has_include("org/allbinary/logic/io/file/Class.h")
#include "org/allbinary/logic/io/file/Class.h"
#endif
#if __has_include("org/allbinary/game/layer/Class.h")
#include "org/allbinary/game/layer/Class.h"
#endif
#if __has_include("org/allbinary/game/layer/Class.h")
#include "org/allbinary/game/layer/Class.h"
#endif
#if __has_include("org/allbinary/game/layer/Class.h")
#include "org/allbinary/game/layer/Class.h"
#endif
#if __has_include("org/allbinary/game/layout/Class.h")
#include "org/allbinary/game/layout/Class.h"
#endif
#if __has_include("org/allbinary/game/layout/Class.h")
#include "org/allbinary/game/layout/Class.h"
#endif
#if __has_include("GDRecolorizer/Class.h")
#include "GDRecolorizer/Class.h"
#endif
#if __has_include("GDRecolorizer/Class.h")
#include "GDRecolorizer/Class.h"
#endif
#if __has_include("GDRecolorizer/Class.h")
#include "GDRecolorizer/Class.h"
#endif
#if __has_include("GDGlobals/Class.h")
#include "GDGlobals/Class.h"
#endif
#if __has_include("GDGlobals/Class.h")
#include "GDGlobals/Class.h"
#endif
#if __has_include("java/lang/Class.h")
#include "java/lang/Class.h"
#endif
#if __has_include("org/allbinary/game/canvas/Any.h")
#include "org/allbinary/game/canvas/Any.h"
#endif
#if __has_include("org/allbinary/logic/io/file/Any.h")
#include "org/allbinary/logic/io/file/Any.h"
#endif
#if __has_include("org/allbinary/game/layer/Any.h")
#include "org/allbinary/game/layer/Any.h"
#endif
#if __has_include("org/allbinary/game/layer/Any.h")
#include "org/allbinary/game/layer/Any.h"
#endif
#if __has_include("org/allbinary/game/layer/Any.h")
#include "org/allbinary/game/layer/Any.h"
#endif
#if __has_include("org/allbinary/game/layout/Any.h")
#include "org/allbinary/game/layout/Any.h"
#endif
#if __has_include("org/allbinary/game/layout/Any.h")
#include "org/allbinary/game/layout/Any.h"
#endif
#if __has_include("GDRecolorizer/Any.h")
#include "GDRecolorizer/Any.h"
#endif
#if __has_include("GDRecolorizer/Any.h")
#include "GDRecolorizer/Any.h"
#endif
#if __has_include("GDRecolorizer/Any.h")
#include "GDRecolorizer/Any.h"
#endif
#if __has_include("GDGlobals/Any.h")
#include "GDGlobals/Any.h"
#endif
#if __has_include("GDGlobals/Any.h")
#include "GDGlobals/Any.h"
#endif
#if __has_include("org/allbinary/game/layer/GDGameLayer.h")
#include "org/allbinary/game/layer/GDGameLayer.h"
#endif
#if __has_include("org/allbinary/game/layer/GDGameLayer.h")
#include "org/allbinary/game/layer/GDGameLayer.h"
#endif
#if __has_include("org/allbinary/game/layer/GDGameLayer.h")
#include "org/allbinary/game/layer/GDGameLayer.h"
#endif
#if __has_include("org/allbinary/game/layer/GDGameLayer.h")
#include "org/allbinary/game/layer/GDGameLayer.h"
#endif
#if __has_include("org/allbinary/game/layer/GDGameLayer.h")
#include "org/allbinary/game/layer/GDGameLayer.h"
#endif
#if __has_include("org/allbinary/game/layer/GDGameLayer.h")
#include "org/allbinary/game/layer/GDGameLayer.h"
#endif
#if __has_include("org/allbinary/game/layer/GDGameLayer.h")
#include "org/allbinary/game/layer/GDGameLayer.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDTurret.h")
#include "org/allbinary/game/canvas/GDTurret.h"
#endif
#if __has_include("org/allbinary/logic/io/file/GDTurret.h")
#include "org/allbinary/logic/io/file/GDTurret.h"
#endif
#if __has_include("org/allbinary/game/layer/GDTurret.h")
#include "org/allbinary/game/layer/GDTurret.h"
#endif
#if __has_include("org/allbinary/game/layer/GDTurret.h")
#include "org/allbinary/game/layer/GDTurret.h"
#endif
#if __has_include("org/allbinary/game/layer/GDTurret.h")
#include "org/allbinary/game/layer/GDTurret.h"
#endif
#if __has_include("org/allbinary/game/layout/GDTurret.h")
#include "org/allbinary/game/layout/GDTurret.h"
#endif
#if __has_include("org/allbinary/game/layout/GDTurret.h")
#include "org/allbinary/game/layout/GDTurret.h"
#endif
#if __has_include("GDRecolorizer/GDTurret.h")
#include "GDRecolorizer/GDTurret.h"
#endif
#if __has_include("GDRecolorizer/GDTurret.h")
#include "GDRecolorizer/GDTurret.h"
#endif
#if __has_include("GDRecolorizer/GDTurret.h")
#include "GDRecolorizer/GDTurret.h"
#endif
#if __has_include("GDGlobals/GDTurret.h")
#include "GDGlobals/GDTurret.h"
#endif
#if __has_include("GDGlobals/GDTurret.h")
#include "GDGlobals/GDTurret.h"
#endif
#if __has_include("org/allbinary/game/layout/GDTurret.h")
#include "org/allbinary/game/layout/GDTurret.h"
#endif
#if __has_include("org/allbinary/game/layer/GDGameLayer.h")
#include "org/allbinary/game/layer/GDGameLayer.h"
#endif
#if __has_include("org/allbinary/game/layer/GDGameLayer.h")
#include "org/allbinary/game/layer/GDGameLayer.h"
#endif
#if __has_include("org/allbinary/game/layer/GDGameLayer.h")
#include "org/allbinary/game/layer/GDGameLayer.h"
#endif
#if __has_include("org/allbinary/game/canvas/Class.h")
#include "org/allbinary/game/canvas/Class.h"
#endif
#if __has_include("org/allbinary/logic/io/file/Class.h")
#include "org/allbinary/logic/io/file/Class.h"
#endif
#if __has_include("org/allbinary/game/layer/Class.h")
#include "org/allbinary/game/layer/Class.h"
#endif
#if __has_include("org/allbinary/game/layer/Class.h")
#include "org/allbinary/game/layer/Class.h"
#endif
#if __has_include("org/allbinary/game/layer/Class.h")
#include "org/allbinary/game/layer/Class.h"
#endif
#if __has_include("org/allbinary/game/layout/Class.h")
#include "org/allbinary/game/layout/Class.h"
#endif
#if __has_include("org/allbinary/game/layout/Class.h")
#include "org/allbinary/game/layout/Class.h"
#endif
#if __has_include("GDRecolorizer/Class.h")
#include "GDRecolorizer/Class.h"
#endif
#if __has_include("GDRecolorizer/Class.h")
#include "GDRecolorizer/Class.h"
#endif
#if __has_include("GDRecolorizer/Class.h")
#include "GDRecolorizer/Class.h"
#endif
#if __has_include("GDGlobals/Class.h")
#include "GDGlobals/Class.h"
#endif
#if __has_include("GDGlobals/Class.h")
#include "GDGlobals/Class.h"
#endif
#if __has_include("java/lang/Class.h")
#include "java/lang/Class.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDPhysicsWorld.h")
#include "org/allbinary/game/canvas/GDPhysicsWorld.h"
#endif
#if __has_include("org/allbinary/logic/io/file/GDPhysicsWorld.h")
#include "org/allbinary/logic/io/file/GDPhysicsWorld.h"
#endif
#if __has_include("org/allbinary/game/layer/GDPhysicsWorld.h")
#include "org/allbinary/game/layer/GDPhysicsWorld.h"
#endif
#if __has_include("org/allbinary/game/layer/GDPhysicsWorld.h")
#include "org/allbinary/game/layer/GDPhysicsWorld.h"
#endif
#if __has_include("org/allbinary/game/layer/GDPhysicsWorld.h")
#include "org/allbinary/game/layer/GDPhysicsWorld.h"
#endif
#if __has_include("org/allbinary/game/layout/GDPhysicsWorld.h")
#include "org/allbinary/game/layout/GDPhysicsWorld.h"
#endif
#if __has_include("org/allbinary/game/layout/GDPhysicsWorld.h")
#include "org/allbinary/game/layout/GDPhysicsWorld.h"
#endif
#if __has_include("GDRecolorizer/GDPhysicsWorld.h")
#include "GDRecolorizer/GDPhysicsWorld.h"
#endif
#if __has_include("GDRecolorizer/GDPhysicsWorld.h")
#include "GDRecolorizer/GDPhysicsWorld.h"
#endif
#if __has_include("GDRecolorizer/GDPhysicsWorld.h")
#include "GDRecolorizer/GDPhysicsWorld.h"
#endif
#if __has_include("GDGlobals/GDPhysicsWorld.h")
#include "GDGlobals/GDPhysicsWorld.h"
#endif
#if __has_include("GDGlobals/GDPhysicsWorld.h")
#include "GDGlobals/GDPhysicsWorld.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDPhysicsWorld.h")
#include "org/allbinary/game/canvas/GDPhysicsWorld.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDPhysicsWorld.h")
#include "org/allbinary/game/canvas/GDPhysicsWorld.h"
#endif
#if __has_include("org/allbinary/logic/io/file/GDPhysicsWorld.h")
#include "org/allbinary/logic/io/file/GDPhysicsWorld.h"
#endif
#if __has_include("org/allbinary/game/layer/GDPhysicsWorld.h")
#include "org/allbinary/game/layer/GDPhysicsWorld.h"
#endif
#if __has_include("org/allbinary/game/layer/GDPhysicsWorld.h")
#include "org/allbinary/game/layer/GDPhysicsWorld.h"
#endif
#if __has_include("org/allbinary/game/layer/GDPhysicsWorld.h")
#include "org/allbinary/game/layer/GDPhysicsWorld.h"
#endif
#if __has_include("org/allbinary/game/layout/GDPhysicsWorld.h")
#include "org/allbinary/game/layout/GDPhysicsWorld.h"
#endif
#if __has_include("org/allbinary/game/layout/GDPhysicsWorld.h")
#include "org/allbinary/game/layout/GDPhysicsWorld.h"
#endif
#if __has_include("GDRecolorizer/GDPhysicsWorld.h")
#include "GDRecolorizer/GDPhysicsWorld.h"
#endif
#if __has_include("GDRecolorizer/GDPhysicsWorld.h")
#include "GDRecolorizer/GDPhysicsWorld.h"
#endif
#if __has_include("GDRecolorizer/GDPhysicsWorld.h")
#include "GDRecolorizer/GDPhysicsWorld.h"
#endif
#if __has_include("GDGlobals/GDPhysicsWorld.h")
#include "GDGlobals/GDPhysicsWorld.h"
#endif
#if __has_include("GDGlobals/GDPhysicsWorld.h")
#include "GDGlobals/GDPhysicsWorld.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDPhysicsWorld.h")
#include "org/allbinary/game/canvas/GDPhysicsWorld.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDPhysicsWorld.h")
#include "org/allbinary/game/canvas/GDPhysicsWorld.h"
#endif
#if __has_include("org/allbinary/logic/io/file/GDPhysicsWorld.h")
#include "org/allbinary/logic/io/file/GDPhysicsWorld.h"
#endif
#if __has_include("org/allbinary/game/layer/GDPhysicsWorld.h")
#include "org/allbinary/game/layer/GDPhysicsWorld.h"
#endif
#if __has_include("org/allbinary/game/layer/GDPhysicsWorld.h")
#include "org/allbinary/game/layer/GDPhysicsWorld.h"
#endif
#if __has_include("org/allbinary/game/layer/GDPhysicsWorld.h")
#include "org/allbinary/game/layer/GDPhysicsWorld.h"
#endif
#if __has_include("org/allbinary/game/layout/GDPhysicsWorld.h")
#include "org/allbinary/game/layout/GDPhysicsWorld.h"
#endif
#if __has_include("org/allbinary/game/layout/GDPhysicsWorld.h")
#include "org/allbinary/game/layout/GDPhysicsWorld.h"
#endif
#if __has_include("GDRecolorizer/GDPhysicsWorld.h")
#include "GDRecolorizer/GDPhysicsWorld.h"
#endif
#if __has_include("GDRecolorizer/GDPhysicsWorld.h")
#include "GDRecolorizer/GDPhysicsWorld.h"
#endif
#if __has_include("GDRecolorizer/GDPhysicsWorld.h")
#include "GDRecolorizer/GDPhysicsWorld.h"
#endif
#if __has_include("GDGlobals/GDPhysicsWorld.h")
#include "GDGlobals/GDPhysicsWorld.h"
#endif
#if __has_include("GDGlobals/GDPhysicsWorld.h")
#include "GDGlobals/GDPhysicsWorld.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDPhysicsWorld.h")
#include "org/allbinary/game/canvas/GDPhysicsWorld.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDPhysicsWorld.h")
#include "org/allbinary/game/canvas/GDPhysicsWorld.h"
#endif
#if __has_include("org/allbinary/logic/io/file/GDPhysicsWorld.h")
#include "org/allbinary/logic/io/file/GDPhysicsWorld.h"
#endif
#if __has_include("org/allbinary/game/layer/GDPhysicsWorld.h")
#include "org/allbinary/game/layer/GDPhysicsWorld.h"
#endif
#if __has_include("org/allbinary/game/layer/GDPhysicsWorld.h")
#include "org/allbinary/game/layer/GDPhysicsWorld.h"
#endif
#if __has_include("org/allbinary/game/layer/GDPhysicsWorld.h")
#include "org/allbinary/game/layer/GDPhysicsWorld.h"
#endif
#if __has_include("org/allbinary/game/layout/GDPhysicsWorld.h")
#include "org/allbinary/game/layout/GDPhysicsWorld.h"
#endif
#if __has_include("org/allbinary/game/layout/GDPhysicsWorld.h")
#include "org/allbinary/game/layout/GDPhysicsWorld.h"
#endif
#if __has_include("GDRecolorizer/GDPhysicsWorld.h")
#include "GDRecolorizer/GDPhysicsWorld.h"
#endif
#if __has_include("GDRecolorizer/GDPhysicsWorld.h")
#include "GDRecolorizer/GDPhysicsWorld.h"
#endif
#if __has_include("GDRecolorizer/GDPhysicsWorld.h")
#include "GDRecolorizer/GDPhysicsWorld.h"
#endif
#if __has_include("GDGlobals/GDPhysicsWorld.h")
#include "GDGlobals/GDPhysicsWorld.h"
#endif
#if __has_include("GDGlobals/GDPhysicsWorld.h")
#include "GDGlobals/GDPhysicsWorld.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDPhysicsWorld.h")
#include "org/allbinary/game/canvas/GDPhysicsWorld.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDPhysicsWorld.h")
#include "org/allbinary/game/canvas/GDPhysicsWorld.h"
#endif
#if __has_include("org/allbinary/logic/io/file/GDPhysicsWorld.h")
#include "org/allbinary/logic/io/file/GDPhysicsWorld.h"
#endif
#if __has_include("org/allbinary/game/layer/GDPhysicsWorld.h")
#include "org/allbinary/game/layer/GDPhysicsWorld.h"
#endif
#if __has_include("org/allbinary/game/layer/GDPhysicsWorld.h")
#include "org/allbinary/game/layer/GDPhysicsWorld.h"
#endif
#if __has_include("org/allbinary/game/layer/GDPhysicsWorld.h")
#include "org/allbinary/game/layer/GDPhysicsWorld.h"
#endif
#if __has_include("org/allbinary/game/layout/GDPhysicsWorld.h")
#include "org/allbinary/game/layout/GDPhysicsWorld.h"
#endif
#if __has_include("org/allbinary/game/layout/GDPhysicsWorld.h")
#include "org/allbinary/game/layout/GDPhysicsWorld.h"
#endif
#if __has_include("GDRecolorizer/GDPhysicsWorld.h")
#include "GDRecolorizer/GDPhysicsWorld.h"
#endif
#if __has_include("GDRecolorizer/GDPhysicsWorld.h")
#include "GDRecolorizer/GDPhysicsWorld.h"
#endif
#if __has_include("GDRecolorizer/GDPhysicsWorld.h")
#include "GDRecolorizer/GDPhysicsWorld.h"
#endif
#if __has_include("GDGlobals/GDPhysicsWorld.h")
#include "GDGlobals/GDPhysicsWorld.h"
#endif
#if __has_include("GDGlobals/GDPhysicsWorld.h")
#include "GDGlobals/GDPhysicsWorld.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDPhysicsWorld.h")
#include "org/allbinary/game/canvas/GDPhysicsWorld.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDPhysicsWorld.h")
#include "org/allbinary/game/canvas/GDPhysicsWorld.h"
#endif
#if __has_include("org/allbinary/logic/io/file/GDPhysicsWorld.h")
#include "org/allbinary/logic/io/file/GDPhysicsWorld.h"
#endif
#if __has_include("org/allbinary/game/layer/GDPhysicsWorld.h")
#include "org/allbinary/game/layer/GDPhysicsWorld.h"
#endif
#if __has_include("org/allbinary/game/layer/GDPhysicsWorld.h")
#include "org/allbinary/game/layer/GDPhysicsWorld.h"
#endif
#if __has_include("org/allbinary/game/layer/GDPhysicsWorld.h")
#include "org/allbinary/game/layer/GDPhysicsWorld.h"
#endif
#if __has_include("org/allbinary/game/layout/GDPhysicsWorld.h")
#include "org/allbinary/game/layout/GDPhysicsWorld.h"
#endif
#if __has_include("org/allbinary/game/layout/GDPhysicsWorld.h")
#include "org/allbinary/game/layout/GDPhysicsWorld.h"
#endif
#if __has_include("GDRecolorizer/GDPhysicsWorld.h")
#include "GDRecolorizer/GDPhysicsWorld.h"
#endif
#if __has_include("GDRecolorizer/GDPhysicsWorld.h")
#include "GDRecolorizer/GDPhysicsWorld.h"
#endif
#if __has_include("GDRecolorizer/GDPhysicsWorld.h")
#include "GDRecolorizer/GDPhysicsWorld.h"
#endif
#if __has_include("GDGlobals/GDPhysicsWorld.h")
#include "GDGlobals/GDPhysicsWorld.h"
#endif
#if __has_include("GDGlobals/GDPhysicsWorld.h")
#include "GDGlobals/GDPhysicsWorld.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDPhysicsWorld.h")
#include "org/allbinary/game/canvas/GDPhysicsWorld.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDPhysicsWorld.h")
#include "org/allbinary/game/canvas/GDPhysicsWorld.h"
#endif
#if __has_include("org/allbinary/logic/io/file/GDPhysicsWorld.h")
#include "org/allbinary/logic/io/file/GDPhysicsWorld.h"
#endif
#if __has_include("org/allbinary/game/layer/GDPhysicsWorld.h")
#include "org/allbinary/game/layer/GDPhysicsWorld.h"
#endif
#if __has_include("org/allbinary/game/layer/GDPhysicsWorld.h")
#include "org/allbinary/game/layer/GDPhysicsWorld.h"
#endif
#if __has_include("org/allbinary/game/layer/GDPhysicsWorld.h")
#include "org/allbinary/game/layer/GDPhysicsWorld.h"
#endif
#if __has_include("org/allbinary/game/layout/GDPhysicsWorld.h")
#include "org/allbinary/game/layout/GDPhysicsWorld.h"
#endif
#if __has_include("org/allbinary/game/layout/GDPhysicsWorld.h")
#include "org/allbinary/game/layout/GDPhysicsWorld.h"
#endif
#if __has_include("GDRecolorizer/GDPhysicsWorld.h")
#include "GDRecolorizer/GDPhysicsWorld.h"
#endif
#if __has_include("GDRecolorizer/GDPhysicsWorld.h")
#include "GDRecolorizer/GDPhysicsWorld.h"
#endif
#if __has_include("GDRecolorizer/GDPhysicsWorld.h")
#include "GDRecolorizer/GDPhysicsWorld.h"
#endif
#if __has_include("GDGlobals/GDPhysicsWorld.h")
#include "GDGlobals/GDPhysicsWorld.h"
#endif
#if __has_include("GDGlobals/GDPhysicsWorld.h")
#include "GDGlobals/GDPhysicsWorld.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDPhysicsWorld.h")
#include "org/allbinary/game/canvas/GDPhysicsWorld.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDPhysicsWorld.h")
#include "org/allbinary/game/canvas/GDPhysicsWorld.h"
#endif
#if __has_include("org/allbinary/logic/io/file/GDPhysicsWorld.h")
#include "org/allbinary/logic/io/file/GDPhysicsWorld.h"
#endif
#if __has_include("org/allbinary/game/layer/GDPhysicsWorld.h")
#include "org/allbinary/game/layer/GDPhysicsWorld.h"
#endif
#if __has_include("org/allbinary/game/layer/GDPhysicsWorld.h")
#include "org/allbinary/game/layer/GDPhysicsWorld.h"
#endif
#if __has_include("org/allbinary/game/layer/GDPhysicsWorld.h")
#include "org/allbinary/game/layer/GDPhysicsWorld.h"
#endif
#if __has_include("org/allbinary/game/layout/GDPhysicsWorld.h")
#include "org/allbinary/game/layout/GDPhysicsWorld.h"
#endif
#if __has_include("org/allbinary/game/layout/GDPhysicsWorld.h")
#include "org/allbinary/game/layout/GDPhysicsWorld.h"
#endif
#if __has_include("GDRecolorizer/GDPhysicsWorld.h")
#include "GDRecolorizer/GDPhysicsWorld.h"
#endif
#if __has_include("GDRecolorizer/GDPhysicsWorld.h")
#include "GDRecolorizer/GDPhysicsWorld.h"
#endif
#if __has_include("GDRecolorizer/GDPhysicsWorld.h")
#include "GDRecolorizer/GDPhysicsWorld.h"
#endif
#if __has_include("GDGlobals/GDPhysicsWorld.h")
#include "GDGlobals/GDPhysicsWorld.h"
#endif
#if __has_include("GDGlobals/GDPhysicsWorld.h")
#include "GDGlobals/GDPhysicsWorld.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDPhysicsWorld.h")
#include "org/allbinary/game/canvas/GDPhysicsWorld.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDPhysicsWorld.h")
#include "org/allbinary/game/canvas/GDPhysicsWorld.h"
#endif
#if __has_include("org/allbinary/logic/io/file/GDPhysicsWorld.h")
#include "org/allbinary/logic/io/file/GDPhysicsWorld.h"
#endif
#if __has_include("org/allbinary/game/layer/GDPhysicsWorld.h")
#include "org/allbinary/game/layer/GDPhysicsWorld.h"
#endif
#if __has_include("org/allbinary/game/layer/GDPhysicsWorld.h")
#include "org/allbinary/game/layer/GDPhysicsWorld.h"
#endif
#if __has_include("org/allbinary/game/layer/GDPhysicsWorld.h")
#include "org/allbinary/game/layer/GDPhysicsWorld.h"
#endif
#if __has_include("org/allbinary/game/layout/GDPhysicsWorld.h")
#include "org/allbinary/game/layout/GDPhysicsWorld.h"
#endif
#if __has_include("org/allbinary/game/layout/GDPhysicsWorld.h")
#include "org/allbinary/game/layout/GDPhysicsWorld.h"
#endif
#if __has_include("GDRecolorizer/GDPhysicsWorld.h")
#include "GDRecolorizer/GDPhysicsWorld.h"
#endif
#if __has_include("GDRecolorizer/GDPhysicsWorld.h")
#include "GDRecolorizer/GDPhysicsWorld.h"
#endif
#if __has_include("GDRecolorizer/GDPhysicsWorld.h")
#include "GDRecolorizer/GDPhysicsWorld.h"
#endif
#if __has_include("GDGlobals/GDPhysicsWorld.h")
#include "GDGlobals/GDPhysicsWorld.h"
#endif
#if __has_include("GDGlobals/GDPhysicsWorld.h")
#include "GDGlobals/GDPhysicsWorld.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDPhysicsWorld.h")
#include "org/allbinary/game/canvas/GDPhysicsWorld.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDPhysicsWorld.h")
#include "org/allbinary/game/canvas/GDPhysicsWorld.h"
#endif
#if __has_include("org/allbinary/logic/io/file/GDPhysicsWorld.h")
#include "org/allbinary/logic/io/file/GDPhysicsWorld.h"
#endif
#if __has_include("org/allbinary/game/layer/GDPhysicsWorld.h")
#include "org/allbinary/game/layer/GDPhysicsWorld.h"
#endif
#if __has_include("org/allbinary/game/layer/GDPhysicsWorld.h")
#include "org/allbinary/game/layer/GDPhysicsWorld.h"
#endif
#if __has_include("org/allbinary/game/layer/GDPhysicsWorld.h")
#include "org/allbinary/game/layer/GDPhysicsWorld.h"
#endif
#if __has_include("org/allbinary/game/layout/GDPhysicsWorld.h")
#include "org/allbinary/game/layout/GDPhysicsWorld.h"
#endif
#if __has_include("org/allbinary/game/layout/GDPhysicsWorld.h")
#include "org/allbinary/game/layout/GDPhysicsWorld.h"
#endif
#if __has_include("GDRecolorizer/GDPhysicsWorld.h")
#include "GDRecolorizer/GDPhysicsWorld.h"
#endif
#if __has_include("GDRecolorizer/GDPhysicsWorld.h")
#include "GDRecolorizer/GDPhysicsWorld.h"
#endif
#if __has_include("GDRecolorizer/GDPhysicsWorld.h")
#include "GDRecolorizer/GDPhysicsWorld.h"
#endif
#if __has_include("GDGlobals/GDPhysicsWorld.h")
#include "GDGlobals/GDPhysicsWorld.h"
#endif
#if __has_include("GDGlobals/GDPhysicsWorld.h")
#include "GDGlobals/GDPhysicsWorld.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDPhysicsWorld.h")
#include "org/allbinary/game/canvas/GDPhysicsWorld.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDPhysicsWorld.h")
#include "org/allbinary/game/canvas/GDPhysicsWorld.h"
#endif
#if __has_include("org/allbinary/logic/io/file/GDPhysicsWorld.h")
#include "org/allbinary/logic/io/file/GDPhysicsWorld.h"
#endif
#if __has_include("org/allbinary/game/layer/GDPhysicsWorld.h")
#include "org/allbinary/game/layer/GDPhysicsWorld.h"
#endif
#if __has_include("org/allbinary/game/layer/GDPhysicsWorld.h")
#include "org/allbinary/game/layer/GDPhysicsWorld.h"
#endif
#if __has_include("org/allbinary/game/layer/GDPhysicsWorld.h")
#include "org/allbinary/game/layer/GDPhysicsWorld.h"
#endif
#if __has_include("org/allbinary/game/layout/GDPhysicsWorld.h")
#include "org/allbinary/game/layout/GDPhysicsWorld.h"
#endif
#if __has_include("org/allbinary/game/layout/GDPhysicsWorld.h")
#include "org/allbinary/game/layout/GDPhysicsWorld.h"
#endif
#if __has_include("GDRecolorizer/GDPhysicsWorld.h")
#include "GDRecolorizer/GDPhysicsWorld.h"
#endif
#if __has_include("GDRecolorizer/GDPhysicsWorld.h")
#include "GDRecolorizer/GDPhysicsWorld.h"
#endif
#if __has_include("GDRecolorizer/GDPhysicsWorld.h")
#include "GDRecolorizer/GDPhysicsWorld.h"
#endif
#if __has_include("GDGlobals/GDPhysicsWorld.h")
#include "GDGlobals/GDPhysicsWorld.h"
#endif
#if __has_include("GDGlobals/GDPhysicsWorld.h")
#include "GDGlobals/GDPhysicsWorld.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDPhysicsWorld.h")
#include "org/allbinary/game/canvas/GDPhysicsWorld.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDPhysicsWorld.h")
#include "org/allbinary/game/canvas/GDPhysicsWorld.h"
#endif
#if __has_include("org/allbinary/logic/io/file/GDPhysicsWorld.h")
#include "org/allbinary/logic/io/file/GDPhysicsWorld.h"
#endif
#if __has_include("org/allbinary/game/layer/GDPhysicsWorld.h")
#include "org/allbinary/game/layer/GDPhysicsWorld.h"
#endif
#if __has_include("org/allbinary/game/layer/GDPhysicsWorld.h")
#include "org/allbinary/game/layer/GDPhysicsWorld.h"
#endif
#if __has_include("org/allbinary/game/layer/GDPhysicsWorld.h")
#include "org/allbinary/game/layer/GDPhysicsWorld.h"
#endif
#if __has_include("org/allbinary/game/layout/GDPhysicsWorld.h")
#include "org/allbinary/game/layout/GDPhysicsWorld.h"
#endif
#if __has_include("org/allbinary/game/layout/GDPhysicsWorld.h")
#include "org/allbinary/game/layout/GDPhysicsWorld.h"
#endif
#if __has_include("GDRecolorizer/GDPhysicsWorld.h")
#include "GDRecolorizer/GDPhysicsWorld.h"
#endif
#if __has_include("GDRecolorizer/GDPhysicsWorld.h")
#include "GDRecolorizer/GDPhysicsWorld.h"
#endif
#if __has_include("GDRecolorizer/GDPhysicsWorld.h")
#include "GDRecolorizer/GDPhysicsWorld.h"
#endif
#if __has_include("GDGlobals/GDPhysicsWorld.h")
#include "GDGlobals/GDPhysicsWorld.h"
#endif
#if __has_include("GDGlobals/GDPhysicsWorld.h")
#include "GDGlobals/GDPhysicsWorld.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDPhysicsWorld.h")
#include "org/allbinary/game/canvas/GDPhysicsWorld.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDPhysicsWorld.h")
#include "org/allbinary/game/canvas/GDPhysicsWorld.h"
#endif
#if __has_include("org/allbinary/logic/io/file/GDPhysicsWorld.h")
#include "org/allbinary/logic/io/file/GDPhysicsWorld.h"
#endif
#if __has_include("org/allbinary/game/layer/GDPhysicsWorld.h")
#include "org/allbinary/game/layer/GDPhysicsWorld.h"
#endif
#if __has_include("org/allbinary/game/layer/GDPhysicsWorld.h")
#include "org/allbinary/game/layer/GDPhysicsWorld.h"
#endif
#if __has_include("org/allbinary/game/layer/GDPhysicsWorld.h")
#include "org/allbinary/game/layer/GDPhysicsWorld.h"
#endif
#if __has_include("org/allbinary/game/layout/GDPhysicsWorld.h")
#include "org/allbinary/game/layout/GDPhysicsWorld.h"
#endif
#if __has_include("org/allbinary/game/layout/GDPhysicsWorld.h")
#include "org/allbinary/game/layout/GDPhysicsWorld.h"
#endif
#if __has_include("GDRecolorizer/GDPhysicsWorld.h")
#include "GDRecolorizer/GDPhysicsWorld.h"
#endif
#if __has_include("GDRecolorizer/GDPhysicsWorld.h")
#include "GDRecolorizer/GDPhysicsWorld.h"
#endif
#if __has_include("GDRecolorizer/GDPhysicsWorld.h")
#include "GDRecolorizer/GDPhysicsWorld.h"
#endif
#if __has_include("GDGlobals/GDPhysicsWorld.h")
#include "GDGlobals/GDPhysicsWorld.h"
#endif
#if __has_include("GDGlobals/GDPhysicsWorld.h")
#include "GDGlobals/GDPhysicsWorld.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDPhysicsWorld.h")
#include "org/allbinary/game/canvas/GDPhysicsWorld.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDPhysicsWorld.h")
#include "org/allbinary/game/canvas/GDPhysicsWorld.h"
#endif
#if __has_include("org/allbinary/logic/io/file/GDPhysicsWorld.h")
#include "org/allbinary/logic/io/file/GDPhysicsWorld.h"
#endif
#if __has_include("org/allbinary/game/layer/GDPhysicsWorld.h")
#include "org/allbinary/game/layer/GDPhysicsWorld.h"
#endif
#if __has_include("org/allbinary/game/layer/GDPhysicsWorld.h")
#include "org/allbinary/game/layer/GDPhysicsWorld.h"
#endif
#if __has_include("org/allbinary/game/layer/GDPhysicsWorld.h")
#include "org/allbinary/game/layer/GDPhysicsWorld.h"
#endif
#if __has_include("org/allbinary/game/layout/GDPhysicsWorld.h")
#include "org/allbinary/game/layout/GDPhysicsWorld.h"
#endif
#if __has_include("org/allbinary/game/layout/GDPhysicsWorld.h")
#include "org/allbinary/game/layout/GDPhysicsWorld.h"
#endif
#if __has_include("GDRecolorizer/GDPhysicsWorld.h")
#include "GDRecolorizer/GDPhysicsWorld.h"
#endif
#if __has_include("GDRecolorizer/GDPhysicsWorld.h")
#include "GDRecolorizer/GDPhysicsWorld.h"
#endif
#if __has_include("GDRecolorizer/GDPhysicsWorld.h")
#include "GDRecolorizer/GDPhysicsWorld.h"
#endif
#if __has_include("GDGlobals/GDPhysicsWorld.h")
#include "GDGlobals/GDPhysicsWorld.h"
#endif
#if __has_include("GDGlobals/GDPhysicsWorld.h")
#include "GDGlobals/GDPhysicsWorld.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDPhysicsWorld.h")
#include "org/allbinary/game/canvas/GDPhysicsWorld.h"
#endif
#if __has_include("org/allbinary/game/layer/GDGameLayer.h")
#include "org/allbinary/game/layer/GDGameLayer.h"
#endif
#if __has_include("org/allbinary/game/canvas/IndexedAnimation.h")
#include "org/allbinary/game/canvas/IndexedAnimation.h"
#endif
#if __has_include("org/allbinary/logic/io/file/IndexedAnimation.h")
#include "org/allbinary/logic/io/file/IndexedAnimation.h"
#endif
#if __has_include("org/allbinary/game/layer/IndexedAnimation.h")
#include "org/allbinary/game/layer/IndexedAnimation.h"
#endif
#if __has_include("org/allbinary/game/layer/IndexedAnimation.h")
#include "org/allbinary/game/layer/IndexedAnimation.h"
#endif
#if __has_include("org/allbinary/game/layer/IndexedAnimation.h")
#include "org/allbinary/game/layer/IndexedAnimation.h"
#endif
#if __has_include("org/allbinary/game/layout/IndexedAnimation.h")
#include "org/allbinary/game/layout/IndexedAnimation.h"
#endif
#if __has_include("org/allbinary/game/layout/IndexedAnimation.h")
#include "org/allbinary/game/layout/IndexedAnimation.h"
#endif
#if __has_include("GDRecolorizer/IndexedAnimation.h")
#include "GDRecolorizer/IndexedAnimation.h"
#endif
#if __has_include("GDRecolorizer/IndexedAnimation.h")
#include "GDRecolorizer/IndexedAnimation.h"
#endif
#if __has_include("GDRecolorizer/IndexedAnimation.h")
#include "GDRecolorizer/IndexedAnimation.h"
#endif
#if __has_include("GDGlobals/IndexedAnimation.h")
#include "GDGlobals/IndexedAnimation.h"
#endif
#if __has_include("GDGlobals/IndexedAnimation.h")
#include "GDGlobals/IndexedAnimation.h"
#endif
#if __has_include("org/allbinary/animation/IndexedAnimation.h")
#include "org/allbinary/animation/IndexedAnimation.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDPhysicsWorld.h")
#include "org/allbinary/game/canvas/GDPhysicsWorld.h"
#endif
#if __has_include("org/allbinary/logic/io/file/GDPhysicsWorld.h")
#include "org/allbinary/logic/io/file/GDPhysicsWorld.h"
#endif
#if __has_include("org/allbinary/game/layer/GDPhysicsWorld.h")
#include "org/allbinary/game/layer/GDPhysicsWorld.h"
#endif
#if __has_include("org/allbinary/game/layer/GDPhysicsWorld.h")
#include "org/allbinary/game/layer/GDPhysicsWorld.h"
#endif
#if __has_include("org/allbinary/game/layer/GDPhysicsWorld.h")
#include "org/allbinary/game/layer/GDPhysicsWorld.h"
#endif
#if __has_include("org/allbinary/game/layout/GDPhysicsWorld.h")
#include "org/allbinary/game/layout/GDPhysicsWorld.h"
#endif
#if __has_include("org/allbinary/game/layout/GDPhysicsWorld.h")
#include "org/allbinary/game/layout/GDPhysicsWorld.h"
#endif
#if __has_include("GDRecolorizer/GDPhysicsWorld.h")
#include "GDRecolorizer/GDPhysicsWorld.h"
#endif
#if __has_include("GDRecolorizer/GDPhysicsWorld.h")
#include "GDRecolorizer/GDPhysicsWorld.h"
#endif
#if __has_include("GDRecolorizer/GDPhysicsWorld.h")
#include "GDRecolorizer/GDPhysicsWorld.h"
#endif
#if __has_include("GDGlobals/GDPhysicsWorld.h")
#include "GDGlobals/GDPhysicsWorld.h"
#endif
#if __has_include("GDGlobals/GDPhysicsWorld.h")
#include "GDGlobals/GDPhysicsWorld.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDPhysicsWorld.h")
#include "org/allbinary/game/canvas/GDPhysicsWorld.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDPhysicsWorld.h")
#include "org/allbinary/game/canvas/GDPhysicsWorld.h"
#endif
#if __has_include("org/allbinary/logic/io/file/GDPhysicsWorld.h")
#include "org/allbinary/logic/io/file/GDPhysicsWorld.h"
#endif
#if __has_include("org/allbinary/game/layer/GDPhysicsWorld.h")
#include "org/allbinary/game/layer/GDPhysicsWorld.h"
#endif
#if __has_include("org/allbinary/game/layer/GDPhysicsWorld.h")
#include "org/allbinary/game/layer/GDPhysicsWorld.h"
#endif
#if __has_include("org/allbinary/game/layer/GDPhysicsWorld.h")
#include "org/allbinary/game/layer/GDPhysicsWorld.h"
#endif
#if __has_include("org/allbinary/game/layout/GDPhysicsWorld.h")
#include "org/allbinary/game/layout/GDPhysicsWorld.h"
#endif
#if __has_include("org/allbinary/game/layout/GDPhysicsWorld.h")
#include "org/allbinary/game/layout/GDPhysicsWorld.h"
#endif
#if __has_include("GDRecolorizer/GDPhysicsWorld.h")
#include "GDRecolorizer/GDPhysicsWorld.h"
#endif
#if __has_include("GDRecolorizer/GDPhysicsWorld.h")
#include "GDRecolorizer/GDPhysicsWorld.h"
#endif
#if __has_include("GDRecolorizer/GDPhysicsWorld.h")
#include "GDRecolorizer/GDPhysicsWorld.h"
#endif
#if __has_include("GDGlobals/GDPhysicsWorld.h")
#include "GDGlobals/GDPhysicsWorld.h"
#endif
#if __has_include("GDGlobals/GDPhysicsWorld.h")
#include "GDGlobals/GDPhysicsWorld.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDPhysicsWorld.h")
#include "org/allbinary/game/canvas/GDPhysicsWorld.h"
#endif
#if __has_include("org/allbinary/game/layer/GDGameLayer.h")
#include "org/allbinary/game/layer/GDGameLayer.h"
#endif
#if __has_include("org/allbinary/game/canvas/Class.h")
#include "org/allbinary/game/canvas/Class.h"
#endif
#if __has_include("org/allbinary/logic/io/file/Class.h")
#include "org/allbinary/logic/io/file/Class.h"
#endif
#if __has_include("org/allbinary/game/layer/Class.h")
#include "org/allbinary/game/layer/Class.h"
#endif
#if __has_include("org/allbinary/game/layer/Class.h")
#include "org/allbinary/game/layer/Class.h"
#endif
#if __has_include("org/allbinary/game/layer/Class.h")
#include "org/allbinary/game/layer/Class.h"
#endif
#if __has_include("org/allbinary/game/layout/Class.h")
#include "org/allbinary/game/layout/Class.h"
#endif
#if __has_include("org/allbinary/game/layout/Class.h")
#include "org/allbinary/game/layout/Class.h"
#endif
#if __has_include("GDRecolorizer/Class.h")
#include "GDRecolorizer/Class.h"
#endif
#if __has_include("GDRecolorizer/Class.h")
#include "GDRecolorizer/Class.h"
#endif
#if __has_include("GDRecolorizer/Class.h")
#include "GDRecolorizer/Class.h"
#endif
#if __has_include("GDGlobals/Class.h")
#include "GDGlobals/Class.h"
#endif
#if __has_include("GDGlobals/Class.h")
#include "GDGlobals/Class.h"
#endif
#if __has_include("java/lang/Class.h")
#include "java/lang/Class.h"
#endif
#if __has_include("org/allbinary/game/canvas/Class.h")
#include "org/allbinary/game/canvas/Class.h"
#endif
#if __has_include("org/allbinary/logic/io/file/Class.h")
#include "org/allbinary/logic/io/file/Class.h"
#endif
#if __has_include("org/allbinary/game/layer/Class.h")
#include "org/allbinary/game/layer/Class.h"
#endif
#if __has_include("org/allbinary/game/layer/Class.h")
#include "org/allbinary/game/layer/Class.h"
#endif
#if __has_include("org/allbinary/game/layer/Class.h")
#include "org/allbinary/game/layer/Class.h"
#endif
#if __has_include("org/allbinary/game/layout/Class.h")
#include "org/allbinary/game/layout/Class.h"
#endif
#if __has_include("org/allbinary/game/layout/Class.h")
#include "org/allbinary/game/layout/Class.h"
#endif
#if __has_include("GDRecolorizer/Class.h")
#include "GDRecolorizer/Class.h"
#endif
#if __has_include("GDRecolorizer/Class.h")
#include "GDRecolorizer/Class.h"
#endif
#if __has_include("GDRecolorizer/Class.h")
#include "GDRecolorizer/Class.h"
#endif
#if __has_include("GDGlobals/Class.h")
#include "GDGlobals/Class.h"
#endif
#if __has_include("GDGlobals/Class.h")
#include "GDGlobals/Class.h"
#endif
#if __has_include("java/lang/Class.h")
#include "java/lang/Class.h"
#endif
#if __has_include("org/allbinary/game/canvas/Class.h")
#include "org/allbinary/game/canvas/Class.h"
#endif
#if __has_include("org/allbinary/logic/io/file/Class.h")
#include "org/allbinary/logic/io/file/Class.h"
#endif
#if __has_include("org/allbinary/game/layer/Class.h")
#include "org/allbinary/game/layer/Class.h"
#endif
#if __has_include("org/allbinary/game/layer/Class.h")
#include "org/allbinary/game/layer/Class.h"
#endif
#if __has_include("org/allbinary/game/layer/Class.h")
#include "org/allbinary/game/layer/Class.h"
#endif
#if __has_include("org/allbinary/game/layout/Class.h")
#include "org/allbinary/game/layout/Class.h"
#endif
#if __has_include("org/allbinary/game/layout/Class.h")
#include "org/allbinary/game/layout/Class.h"
#endif
#if __has_include("GDRecolorizer/Class.h")
#include "GDRecolorizer/Class.h"
#endif
#if __has_include("GDRecolorizer/Class.h")
#include "GDRecolorizer/Class.h"
#endif
#if __has_include("GDRecolorizer/Class.h")
#include "GDRecolorizer/Class.h"
#endif
#if __has_include("GDGlobals/Class.h")
#include "GDGlobals/Class.h"
#endif
#if __has_include("GDGlobals/Class.h")
#include "GDGlobals/Class.h"
#endif
#if __has_include("java/lang/Class.h")
#include "java/lang/Class.h"
#endif


typedef struct GDInstructionOperands_PositionFilter GDInstructionOperands_PositionFilter;
struct GDInstructionOperands_PositionFilter {
    const char* target;
    bool horizontal;
    const char* op;
    const char* threshold;
    bool inverted;
};
extern const JavaRefs GDInstructionOperands_PositionFilter_refs;


GDInstructionOperands_PositionFilter* GDInstructionOperands_PositionFilter_new(const char* target, bool horizontal, const char* op, const char* threshold, bool inverted);
    
void GDInstructionOperands_PositionFilter_init(GDInstructionOperands_PositionFilter* this, const char* target, bool horizontal, const char* op, const char* threshold, bool inverted);
#define GDInstructionOperands_PositionFilter_new5 GDInstructionOperands_PositionFilter_new
#define GDInstructionOperands_PositionFilter_init5 GDInstructionOperands_PositionFilter_init
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDInstructionOperands_PositionFilter_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDInstructionOperands_PositionFilter_register(void);

    
static constexpr int32_t GDInstructionOperands_RANKS_PER_SUIT = 13;
static constexpr int32_t GDInstructionOperands_SUITS = 4;
const char* GDInstructionOperands_GRID_NEIGHBORS = "__Minesweeper.Neighbors";
static int32_t* GDInstructionOperands_NO_FILTERS;
JAVA_REFS_OF(GDInstructionOperands, nullptr, JAVA_FIELD_OFFSET(GDInstructionOperands, scene), JAVA_FIELD_OFFSET(GDInstructionOperands, game), JAVA_FIELD_OFFSET(GDInstructionOperands, state), JAVA_FIELD_OFFSET(GDInstructionOperands, variables), JAVA_FIELD_OFFSET(GDInstructionOperands, util), JAVA_FIELD_OFFSET(GDInstructionOperands, arguments), JAVA_FIELD_OFFSET(GDInstructionOperands, selection), JAVA_FIELD_OFFSET(GDInstructionOperands, other), JAVA_FIELD_OFFSET(GDInstructionOperands, context), JAVA_FIELD_OFFSET(GDInstructionOperands, selected), JAVA_FIELD_OFFSET(GDInstructionOperands, nearestNode), JAVA_FIELD_OFFSET(GDInstructionOperands, instanceFilters), JAVA_FIELD_OFFSET(GDInstructionOperands, pointerSource), JAVA_FIELD_OFFSET(GDInstructionOperands, pointerSelection), JAVA_FIELD_OFFSET(GDInstructionOperands, countLayers), JAVA_FIELD_OFFSET(GDInstructionOperands, positionFilters), JAVA_FIELD_OFFSET(GDInstructionOperands, pointOffsetX), JAVA_FIELD_OFFSET(GDInstructionOperands, pointOffsetY), -1);



















static double GDInstructionOperands_halfExtent(GDObject* anyType, bool horizontal);




static void GDInstructionOperands_rectangleObjects(GDInstructionOperands* this, const char* name);



static const char* GDInstructionOperands_term(const char* value);

static const char* GDInstructionOperands_path(const char* value);

static void* GDInstructionOperands_scope(GDInstructionOperands* this, const char* expression);


static const char* GDInstructionOperands_variableText(GDInstructionOperands* this, void* owner, const char* path);


static const char* GDInstructionOperands_rgbMean(GDInstructionOperands* this, const char* arguments);

static const char* GDInstructionOperands_hslToRgb(GDInstructionOperands* this, const char* arguments);

static const char* GDInstructionOperands_cameraLayer(GDInstructionOperands* this, const char* arguments);


static const char* GDInstructionOperands_objectText(GDInstructionOperands* this, const char* name, const char* field);

static const char* GDInstructionOperands_choose(GDInstructionOperands* this, const char* argument);

static double GDInstructionOperands_parseChoice(const char* raw);

static const char* GDInstructionOperands_digits(GDInstructionOperands* this, int64_t value, int32_t size);




static double GDInstructionOperands_groupCenter(GDInstructionOperands* this, const char* group, bool horizontal);

static double GDInstructionOperands_betweenPositions(GDInstructionOperands* this, const char* coordinates, bool distance);


static void GDInstructionOperands_staticInitBody(void) {
    J_S(J_SET(GDInstructionOperands_NO_FILTERS, J_X(JAVA_ARRAY_NEW(int32_t, 0))));
}

void GDInstructionOperands_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.canvas.GDInstructionOperands", GDInstructionOperands_staticInitBody);
}

void GDInstructionOperands_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDInstructionOperands", nullptr);
    java_register_class_name("GDInstructionOperands", "org.allbinary.game.canvas.GDInstructionOperands");
    java_register_method("GDInstructionOperands", "cardId", (void*) GDInstructionOperands_cardId);
    java_register_method("GDInstructionOperands", "cardId(GDGameLayer|String|)", (void*) GDInstructionOperands_cardId);
    java_register_method("GDInstructionOperands", "cardId@3", (void*) GDInstructionOperands_cardId);
    java_register_method("GDInstructionOperands", "setCardId", (void*) GDInstructionOperands_setCardId);
    java_register_method("GDInstructionOperands", "setCardId(GDGameLayer|String|double|)", (void*) GDInstructionOperands_setCardId);
    java_register_method("GDInstructionOperands", "setCardId@4", (void*) GDInstructionOperands_setCardId);
    java_register_method("GDInstructionOperands", "checkCard", (void*) GDInstructionOperands_checkCard);
    java_register_method("GDInstructionOperands", "checkCard(GDGameLayer|String|String|String|)", (void*) GDInstructionOperands_checkCard);
    java_register_method("GDInstructionOperands", "checkCard@5", (void*) GDInstructionOperands_checkCard);
    java_register_method("GDInstructionOperands", "sourceLayer", (void*) GDInstructionOperands_sourceLayer);
    java_register_method("GDInstructionOperands", "sourceLayer(ArrayList|)", (void*) GDInstructionOperands_sourceLayer);
    java_register_method("GDInstructionOperands", "sourceLayer@2", (void*) GDInstructionOperands_sourceLayer);
    java_register_method("GDInstructionOperands", "addPositionFilter", (void*) GDInstructionOperands_addPositionFilter);
    java_register_method("GDInstructionOperands", "addPositionFilter(String|boolean|String|String|boolean|)", (void*) GDInstructionOperands_addPositionFilter);
    java_register_method("GDInstructionOperands", "addPositionFilter@6", (void*) GDInstructionOperands_addPositionFilter);
    java_register_method("GDInstructionOperands", "pickedCount", (void*) GDInstructionOperands_pickedCount);
    java_register_method("GDInstructionOperands", "pickedCount(String|ArrayList|)", (void*) GDInstructionOperands_pickedCount);
    java_register_method("GDInstructionOperands", "pickedCount@3", (void*) GDInstructionOperands_pickedCount);
    java_register_method("GDInstructionOperands", "countInstances", (void*) GDInstructionOperands_countInstances);
    java_register_method("GDInstructionOperands", "countInstances(String|boolean|)", (void*) GDInstructionOperands_countInstances);
    java_register_method("GDInstructionOperands", "countInstances@3", (void*) GDInstructionOperands_countInstances);
    java_register_method("GDInstructionOperands", "collect", (void*) GDInstructionOperands_collect);
    java_register_method("GDInstructionOperands", "collect(String|ArrayList|)", (void*) GDInstructionOperands_collect);
    java_register_method("GDInstructionOperands", "collect@3", (void*) GDInstructionOperands_collect);
    java_register_method("GDInstructionOperands", "copyGridFields", (void*) GDInstructionOperands_copyGridFields);
    java_register_method("GDInstructionOperands", "copyGridFields(GDGameLayer|GDGameLayer|String[][]|)", (void*) GDInstructionOperands_copyGridFields);
    java_register_method("GDInstructionOperands", "copyGridFields@4", (void*) GDInstructionOperands_copyGridFields);
    java_register_method("GDInstructionOperands", "collectScene", (void*) GDInstructionOperands_collectScene);
    java_register_method("GDInstructionOperands", "collectScene(String|ArrayList|)", (void*) GDInstructionOperands_collectScene);
    java_register_method("GDInstructionOperands", "collectScene@3", (void*) GDInstructionOperands_collectScene);
    java_register_method("GDInstructionOperands", "owner", (void*) GDInstructionOperands_owner);
    java_register_method("GDInstructionOperands", "owner(String|)", (void*) GDInstructionOperands_owner);
    java_register_method("GDInstructionOperands", "owner@2", (void*) GDInstructionOperands_owner);
    java_register_method("GDInstructionOperands", "expressionProperty", (void*) GDInstructionOperands_expressionProperty);
    java_register_method("GDInstructionOperands", "expressionProperty(GDObject|String|)", (void*) GDInstructionOperands_expressionProperty);
    java_register_method("GDInstructionOperands", "expressionProperty@3", (void*) GDInstructionOperands_expressionProperty);
    java_register_method("GDInstructionOperands", "rectangleObjects", (void*) GDInstructionOperands_rectangleObjects);
    java_register_method("GDInstructionOperands", "rectangleObjects(String|)", (void*) GDInstructionOperands_rectangleObjects);
    java_register_method("GDInstructionOperands", "rectangleObjects@2", (void*) GDInstructionOperands_rectangleObjects);
    java_register_method("GDInstructionOperands", "scope", (void*) GDInstructionOperands_scope);
    java_register_method("GDInstructionOperands", "scope(String|)", (void*) GDInstructionOperands_scope);
    java_register_method("GDInstructionOperands", "scope@2", (void*) GDInstructionOperands_scope);
    java_register_method("GDInstructionOperands", "variableText", (void*) GDInstructionOperands_variableText);
    java_register_method("GDInstructionOperands", "variableText(Any|String|)", (void*) GDInstructionOperands_variableText);
    java_register_method("GDInstructionOperands", "variableText@3", (void*) GDInstructionOperands_variableText);
    java_register_method("GDInstructionOperands", "rgbMean", (void*) GDInstructionOperands_rgbMean);
    java_register_method("GDInstructionOperands", "rgbMean(String|)", (void*) GDInstructionOperands_rgbMean);
    java_register_method("GDInstructionOperands", "rgbMean@2", (void*) GDInstructionOperands_rgbMean);
    java_register_method("GDInstructionOperands", "hslToRgb", (void*) GDInstructionOperands_hslToRgb);
    java_register_method("GDInstructionOperands", "hslToRgb(String|)", (void*) GDInstructionOperands_hslToRgb);
    java_register_method("GDInstructionOperands", "hslToRgb@2", (void*) GDInstructionOperands_hslToRgb);
    java_register_method("GDInstructionOperands", "cameraLayer", (void*) GDInstructionOperands_cameraLayer);
    java_register_method("GDInstructionOperands", "cameraLayer(String|)", (void*) GDInstructionOperands_cameraLayer);
    java_register_method("GDInstructionOperands", "cameraLayer@2", (void*) GDInstructionOperands_cameraLayer);
    java_register_method("GDInstructionOperands", "structurePath", (void*) GDInstructionOperands_structurePath);
    java_register_method("GDInstructionOperands", "structurePath(String|)", (void*) GDInstructionOperands_structurePath);
    java_register_method("GDInstructionOperands", "structurePath@2", (void*) GDInstructionOperands_structurePath);
    java_register_method("GDInstructionOperands", "objectText", (void*) GDInstructionOperands_objectText);
    java_register_method("GDInstructionOperands", "objectText(String|String|)", (void*) GDInstructionOperands_objectText);
    java_register_method("GDInstructionOperands", "objectText@3", (void*) GDInstructionOperands_objectText);
    java_register_method("GDInstructionOperands", "choose", (void*) GDInstructionOperands_choose);
    java_register_method("GDInstructionOperands", "choose(String|)", (void*) GDInstructionOperands_choose);
    java_register_method("GDInstructionOperands", "choose@2", (void*) GDInstructionOperands_choose);
    java_register_method("GDInstructionOperands", "digits", (void*) GDInstructionOperands_digits);
    java_register_method("GDInstructionOperands", "digits(long|int|)", (void*) GDInstructionOperands_digits);
    java_register_method("GDInstructionOperands", "digits@3", (void*) GDInstructionOperands_digits);
    java_register_method("GDInstructionOperands", "text", (void*) GDInstructionOperands_text);
    java_register_method("GDInstructionOperands", "text(String|)", (void*) GDInstructionOperands_text);
    java_register_method("GDInstructionOperands", "text@2", (void*) GDInstructionOperands_text);
    java_register_method("GDInstructionOperands", "numericVariable", (void*) GDInstructionOperands_numericVariable);
    java_register_method("GDInstructionOperands", "numericVariable(Any|String|)", (void*) GDInstructionOperands_numericVariable);
    java_register_method("GDInstructionOperands", "numericVariable@3", (void*) GDInstructionOperands_numericVariable);
    java_register_method("GDInstructionOperands", "behaviorValue", (void*) GDInstructionOperands_behaviorValue);
    java_register_method("GDInstructionOperands", "behaviorValue(GDGameLayer|String|String|)", (void*) GDInstructionOperands_behaviorValue);
    java_register_method("GDInstructionOperands", "behaviorValue@4", (void*) GDInstructionOperands_behaviorValue);
    java_register_method("GDInstructionOperands", "groupCenter", (void*) GDInstructionOperands_groupCenter);
    java_register_method("GDInstructionOperands", "groupCenter(String|boolean|)", (void*) GDInstructionOperands_groupCenter);
    java_register_method("GDInstructionOperands", "groupCenter@3", (void*) GDInstructionOperands_groupCenter);
    java_register_method("GDInstructionOperands", "betweenPositions", (void*) GDInstructionOperands_betweenPositions);
    java_register_method("GDInstructionOperands", "betweenPositions(String|boolean|)", (void*) GDInstructionOperands_betweenPositions);
    java_register_method("GDInstructionOperands", "betweenPositions@3", (void*) GDInstructionOperands_betweenPositions);
    java_register_method("GDInstructionOperands", "number", (void*) GDInstructionOperands_number);
    java_register_method("GDInstructionOperands", "number(String|)", (void*) GDInstructionOperands_number);
    java_register_method("GDInstructionOperands", "number@2", (void*) GDInstructionOperands_number);
    registered = true;
}

static void GDInstructionOperands_initFields(GDInstructionOperands* this) {
    
    
    
    
    J_S(J_SET(this->util, J_X(GDUtil_getInstance())));
    J_S(J_SET(this->arguments, J_X(HashMap_new())));
    J_S(J_SET(this->selection, J_X(ArrayList_new())));
    J_S(J_SET(this->other, J_X(ArrayList_new())));
    J_S(J_SET(this->context, J_X(JAVA_ARRAY_NEW(GDGameLayer*, 0))));
    
    J_S(J_SET(this->nearestNode, -1));
    J_S(J_SET(this->instanceFilters, J_LS(GDInstructionOperands_staticInit(), GDInstructionOperands_NO_FILTERS)));
    
    J_S(J_SET(this->pointerSelection, ""));
    J_S(J_SET(this->countLayers, J_X(ArrayList_new())));
    J_S(J_SET(this->positionFilters, J_X(ArrayList_new())));
    
    
}


const char* GDInstructionOperands_cardColor(double id) {
    GDInstructionOperands_staticInit();
        return J_X(J_X((J_X(id <= ((double) (J_X(J_X(2 * J_F(GDInstructionOperands_RANKS_PER_SUIT)) - 1)))) ? "Red" : "Black")));
}


// throws Exception
double GDInstructionOperands_cardId(GDInstructionOperands* this, GDGameLayer* layer, const char* behavior) {
        J_VAR(const char*, path, J_X(java_concat(J_X(java_concat("__behavior.", behavior)), ".CardId")));
        if (J_X(!J_X(({ void* c23_receiver = (void*) (J_F(this->variables)); ((typeof(&GDInstructionVariables_has)) java_virtual_method(c23_receiver, "has", "has(Any|String|)", (void*) &GDInstructionVariables_has))(c23_receiver, J_F(layer->gdObject), path); })))) {
            return 0.0;
        }
        return J_X(J_X(((typeof(&GDInstructionOperands_numericVariable)) java_virtual_method(this, "numericVariable", "numericVariable(Any|String|)", (void*) &GDInstructionOperands_numericVariable))(this, J_F(layer->gdObject), path)));
}


// throws Exception
void GDInstructionOperands_setCardId(GDInstructionOperands* this, GDGameLayer* layer, const char* behavior, double id) {
        J_S(({ void* c23_receiver = (void*) (J_F(this->variables)); ((typeof(&GDInstructionVariables_set)) java_virtual_method(c23_receiver, "set", "set(Any|String|Any|)", (void*) &GDInstructionVariables_set))(c23_receiver, J_F(layer->gdObject), J_X(java_concat(J_X(java_concat("__behavior.", behavior)), ".CardId")), J_X(JAVA_BOX(id))); }));
}


double GDInstructionOperands_cardNumber(double id, const char* member) {
    GDInstructionOperands_staticInit();
        if (J_X(java_string_equals("Value", member))) {
            return J_X(J_X(__builtin_fmod(id, ((double) J_F(GDInstructionOperands_RANKS_PER_SUIT)))));
        }
        if (J_X(java_string_equals("SuiteId", member))) {
            return J_X(J_X(floor(J_X(id / ((double) J_F(GDInstructionOperands_RANKS_PER_SUIT))))));
        }
        if (J_X(java_string_equals("Id", member))) {
            return id;
        }
        java_throw(J_X(java_exception_new("IllegalArgumentException", J_X(java_concat("Unknown card property ", member)))));
}


// throws Exception
bool GDInstructionOperands_checkCard(GDInstructionOperands* this, GDGameLayer* layer, const char* type, const char* behavior, const char* expression) {
        double id = J_X(J_X(((typeof(&GDInstructionOperands_cardId)) java_virtual_method(this, "cardId", "cardId(GDGameLayer|String|)", (void*) &GDInstructionOperands_cardId))(this, layer, behavior)));
        if (J_X(java_string_endsWith(type, "::CheckColor"))) {
            return J_X(J_X(({ auto jo1 = J_X(J_X(GDInstructionOperands_cardColor(id))); java_object_equals(jo1, JAVA_BOX(J_X(((typeof(&GDInstructionOperands_text)) java_virtual_method(this, "text", "text(String|)", (void*) &GDInstructionOperands_text))(this, expression)))); })));
        }
        return J_X(J_X(({ auto jo2 = J_X(J_X(GDInstructionOperands_cardNumber(id, J_X(java_substring_from(type, J_X(J_X(java_string_lastIndexOf(type, "::Check")) + 7)))))); (bool) (jo2 == J_X(((typeof(&GDInstructionOperands_number)) java_virtual_method(this, "number", "number(String|)", (void*) &GDInstructionOperands_number))(this, expression))); })));
}


GDGameLayer* GDInstructionOperands_sourceLayer(GDInstructionOperands* this, ArrayList* candidates) {
        if (J_F(this->pointerSource)) {
            {
                J_VAR(void*, java_iterable_10, (void*) (candidates));
                J_VAR(void*, java_iterator_10, java_is_array(java_iterable_10) ? nullptr : java_iterator_of(java_iterable_10));
                const int32_t java_length_10 = java_iterator_10 == nullptr ? java_array_length(java_iterable_10) : 0;
                for (int32_t java_index_10 = 0; java_iterator_10 == nullptr ? java_index_10 < java_length_10 : java_iterator_hasNext(java_iterator_10); java_index_10++) {
                    J_VAR(GDGameLayer*, candidate, java_iterator_10 == nullptr ? J_F(((GDGameLayer**) java_iterable_10)[java_index_10]) : (GDGameLayer*) java_iterator_next(java_iterator_10));
                if (J_X(({ auto jo1 = J_X(J_X(({ void* c23_receiver = (void*) (J_F(this->util)); ((typeof(&GDUtil_MouseX1)) java_virtual_method(c23_receiver, "MouseX@1", "MouseX()", (void*) &GDUtil_MouseX1))(c23_receiver); }))); ({ void* c23_receiver = (void*) (J_F(this->state)); ((typeof(&GDInstructionState_overPointer)) java_virtual_method(c23_receiver, "overPointer", "overPointer(GDGameLayer|int|int|)", (void*) &GDInstructionState_overPointer))(c23_receiver, candidate, jo1, J_X(({ void* c23_receiver = (void*) (J_F(this->util)); ((typeof(&GDUtil_MouseY1)) java_virtual_method(c23_receiver, "MouseY@1", "MouseY()", (void*) &GDUtil_MouseY1))(c23_receiver); }))); }); }))) {
                    return J_X(candidate);
                }
                }
            }
        }
        if (J_X(J_X(J_F(this->nearestNode) >= 0) && J_X(HashMap_containsKey(J_L(J_F(this->state)->nearestByNode), JAVA_BOX(J_F(this->nearestNode)))))) {
            J_VAR(GDGameLayer*, nearest, J_X(HashMap_get(J_L(J_F(this->state)->nearestByNode), JAVA_BOX(J_F(this->nearestNode)))));
            if (J_X(ArrayList_contains(candidates, nearest))) {
                return J_X(nearest);
            }
        }
        if (J_X(J_X(({ auto jo2 = J_X(J_F(this->selected)); (bool) (jo2 < J_X(ArrayList_size(J_F(this->selection)))); })) && J_X(ArrayList_contains(candidates, J_X(ArrayList_get(J_F(this->selection), J_F(this->selected))))))) {
            return J_X(J_X(ArrayList_get(J_F(this->selection), J_F(this->selected))));
        }
        {
            J_VAR(void*, java_iterable_7, (void*) (J_F(this->context)));
            J_VAR(void*, java_iterator_7, java_is_array(java_iterable_7) ? nullptr : java_iterator_of(java_iterable_7));
            const int32_t java_length_7 = java_iterator_7 == nullptr ? java_array_length(java_iterable_7) : 0;
            for (int32_t java_index_7 = 0; java_iterator_7 == nullptr ? java_index_7 < java_length_7 : java_iterator_hasNext(java_iterator_7); java_index_7++) {
                J_VAR(GDGameLayer*, candidate, java_iterator_7 == nullptr ? J_F(((GDGameLayer**) java_iterable_7)[java_index_7]) : (GDGameLayer*) java_iterator_next(java_iterator_7));
            if (J_X(candidate != nullptr && J_X(ArrayList_contains(candidates, candidate)))) {
                return J_X(candidate);
            }
            }
        }
        return J_X(J_X(ArrayList_get(candidates, 0)));
}


void GDInstructionOperands_addPositionFilter(GDInstructionOperands* this, const char* target, bool horizontal, const char* op, const char* threshold, bool inverted) {
        J_S(ArrayList_add(J_F(this->positionFilters), J_X(GDInstructionOperands_PositionFilter_new(target, horizontal, op, threshold, inverted))));
}


// throws Exception
int32_t GDInstructionOperands_pickedCount(GDInstructionOperands* this, const char* target, ArrayList* candidates) {
        if (J_X(ArrayList_isEmpty(J_F(this->positionFilters)))) {
            return J_X(J_X(ArrayList_size(candidates)));
        }
        int32_t count = 0;
        {
            J_VAR(void*, java_iterable_7, (void*) (candidates));
            J_VAR(void*, java_iterator_7, java_is_array(java_iterable_7) ? nullptr : java_iterator_of(java_iterable_7));
            const int32_t java_length_7 = java_iterator_7 == nullptr ? java_array_length(java_iterable_7) : 0;
            for (int32_t java_index_7 = 0; java_iterator_7 == nullptr ? java_index_7 < java_length_7 : java_iterator_hasNext(java_iterator_7); java_index_7++) {
                J_VAR(GDGameLayer*, candidate, java_iterator_7 == nullptr ? J_F(((GDGameLayer**) java_iterable_7)[java_index_7]) : (GDGameLayer*) java_iterator_next(java_iterator_7));
            bool picked = true;
            {
                J_VAR(void*, java_iterable_10, (void*) (J_F(this->positionFilters)));
                J_VAR(void*, java_iterator_10, java_is_array(java_iterable_10) ? nullptr : java_iterator_of(java_iterable_10));
                const int32_t java_length_10 = java_iterator_10 == nullptr ? java_array_length(java_iterable_10) : 0;
                for (int32_t java_index_10 = 0; java_iterator_10 == nullptr ? java_index_10 < java_length_10 : java_iterator_hasNext(java_iterator_10); java_index_10++) {
                    J_VAR(GDInstructionOperands_PositionFilter*, filter, java_iterator_10 == nullptr ? J_F(((GDInstructionOperands_PositionFilter**) java_iterable_10)[java_index_10]) : (GDInstructionOperands_PositionFilter*) java_iterator_next(java_iterator_10));
                if (J_X(java_object_equals(J_F(filter->target), JAVA_BOX(target)))) {
                    double position = J_X(((double) (J_X((J_F(filter->horizontal) ? J_X(({ void* c23_receiver = (void*) (J_F(candidate->gdObject)); ((typeof(&GDObject_X)) java_virtual_method(c23_receiver, "X", "X()", (void*) &GDObject_X))(c23_receiver); })) : J_X(({ void* c23_receiver = (void*) (J_F(candidate->gdObject)); ((typeof(&GDObject_Y)) java_virtual_method(c23_receiver, "Y", "Y()", (void*) &GDObject_Y))(c23_receiver); })))))));
                    if (J_X(({ auto jo1 = J_X(J_F(filter->inverted)); (bool) (jo1 == J_X(({ auto jo2 = J_X(J_F(filter->op)); GDInstructionOperands_compare(position, jo2, J_X(((typeof(&GDInstructionOperands_number)) java_virtual_method(this, "number", "number(String|)", (void*) &GDInstructionOperands_number))(this, J_F(filter->threshold)))); }))); }))) {
                        picked = false;
                        break;
                    }
                }
                }
            }
            if (picked) {
                count++;
            }
            }
        }
        return count;
}


// throws Exception
int32_t GDInstructionOperands_countInstances(GDInstructionOperands* this, const char* target, bool picked) {
        if (picked) {
            J_S(((typeof(&GDInstructionOperands_collect)) java_virtual_method(this, "collect", "collect(String|ArrayList|)", (void*) &GDInstructionOperands_collect))(this, target, J_F(this->countLayers)));
        } else {
            J_S(((typeof(&GDInstructionOperands_collectScene)) java_virtual_method(this, "collectScene", "collectScene(String|ArrayList|)", (void*) &GDInstructionOperands_collectScene))(this, target, J_F(this->countLayers)));
        }
        return J_X(J_X((picked ? J_X(((typeof(&GDInstructionOperands_pickedCount)) java_virtual_method(this, "pickedCount", "pickedCount(String|ArrayList|)", (void*) &GDInstructionOperands_pickedCount))(this, target, J_F(this->countLayers))) : J_X(ArrayList_size(J_F(this->countLayers))))));
}


void GDInstructionOperands_init(GDInstructionOperands* this, GDSceneGlobals* scene, GDGlobals* game) {
    GDInstructionOperands_register();
    GDInstructionOperands_staticInit();
    GDInstructionOperands_initFields(this);
        J_S(J_SET(this->scene, scene));
        J_S(J_SET(this->game, game));
        J_S(J_SET(this->state, J_F(scene->instructions)));
        J_S(J_SET(this->variables, J_L(J_F(this->state)->variables)));
}

GDInstructionOperands* GDInstructionOperands_new(GDSceneGlobals* scene, GDGlobals* game) {
    GDInstructionOperands* this = JAVA_NEW(GDInstructionOperands);
    GDInstructionOperands_init(this, scene, game);
    return this;
}


// throws Exception
void GDInstructionOperands_collect(GDInstructionOperands* this, const char* name, ArrayList* list) {
        J_S(((typeof(&GDInstructionOperands_collectScene)) java_virtual_method(this, "collectScene", "collectScene(String|ArrayList|)", (void*) &GDInstructionOperands_collectScene))(this, name, list));
        if (J_X(J_X(!J_X((J_F(this->pointerSelection)[0] == '\0'))) && J_X(java_string_equals(J_F(this->pointerSelection), name)))) {
            for (int32_t n = J_X(J_X(J_X(ArrayList_size(list)) - 1)); n >= 0; n--) {
                if (J_X(!J_X(({ auto jo1 = J_X(J_X(ArrayList_get(list, n))); auto jo2 = J_X(J_X(({ void* c23_receiver = (void*) (J_F(this->util)); ((typeof(&GDUtil_MouseX1)) java_virtual_method(c23_receiver, "MouseX@1", "MouseX()", (void*) &GDUtil_MouseX1))(c23_receiver); }))); ({ void* c23_receiver = (void*) (J_F(this->state)); ((typeof(&GDInstructionState_overPointer)) java_virtual_method(c23_receiver, "overPointer", "overPointer(GDGameLayer|int|int|)", (void*) &GDInstructionState_overPointer))(c23_receiver, jo1, jo2, J_X(({ void* c23_receiver = (void*) (J_F(this->util)); ((typeof(&GDUtil_MouseY1)) java_virtual_method(c23_receiver, "MouseY@1", "MouseY()", (void*) &GDUtil_MouseY1))(c23_receiver); }))); }); })))) {
                    J_S(ArrayList_remove(list, n));
                }
            }
        }
        {
            J_VAR(void*, java_iterable_7, (void*) (J_F(this->instanceFilters)));
            const int32_t java_length_7 = java_array_length(java_iterable_7);
            for (int32_t java_index_7 = 0; java_index_7 < java_length_7; java_index_7++) {
                int32_t node = ((int32_t*) java_iterable_7)[java_index_7];
            J_S(({ void* c23_receiver = (void*) (J_X(({ void* c23_receiver = (void*) (J_F(this->state)); ((typeof(&GDInstructionState_picks)) java_virtual_method(c23_receiver, "picks", "picks(int|)", (void*) &GDInstructionState_picks))(c23_receiver, node); }))); ((typeof(&GDInstanceSelection_restrict)) java_virtual_method(c23_receiver, "restrict", "restrict(ArrayList|)", (void*) &GDInstanceSelection_restrict))(c23_receiver, list); }));
            }
        }
}


// throws Exception
bool GDInstructionOperands_copyGridFields(GDInstructionOperands* this, GDGameLayer* source, GDGameLayer* target, const char*** fields) {
        if (J_X(J_X(source == nullptr || target == nullptr || J_X(({ void* c23_receiver = (void*) (source); ((typeof(&GDGameLayer_isDestroyed)) java_virtual_method(c23_receiver, "isDestroyed", "isDestroyed()", (void*) &GDGameLayer_isDestroyed))(c23_receiver); }))) || J_X(({ void* c23_receiver = (void*) (target); ((typeof(&GDGameLayer_isDestroyed)) java_virtual_method(c23_receiver, "isDestroyed", "isDestroyed()", (void*) &GDGameLayer_isDestroyed))(c23_receiver); })))) {
            return false;
        }
        {
            J_VAR(void*, java_iterable_7, (void*) (fields));
            J_VAR(void*, java_iterator_7, java_is_array(java_iterable_7) ? nullptr : java_iterator_of(java_iterable_7));
            const int32_t java_length_7 = java_iterator_7 == nullptr ? java_array_length(java_iterable_7) : 0;
            for (int32_t java_index_7 = 0; java_iterator_7 == nullptr ? java_index_7 < java_length_7 : java_iterator_hasNext(java_iterator_7); java_index_7++) {
                J_VAR(const char**, field, java_iterator_7 == nullptr ? J_F(((const char***) java_iterable_7)[java_index_7]) : (const char**) java_iterator_next(java_iterator_7));
            if (J_X(!J_X(java_object_equals(J_L(J_F(source->gdObject)->name), JAVA_BOX(J_F((*JAVA_AT(field, 0)))))))) {
                continue;
            }
            J_VAR(const char*, path, J_F((*JAVA_AT(field, 1))));
            J_VAR(void*, value, J_X((J_X(({ void* c23_receiver = (void*) (J_F(this->variables)); ((typeof(&GDInstructionVariables_has)) java_virtual_method(c23_receiver, "has", "has(Any|String|)", (void*) &GDInstructionVariables_has))(c23_receiver, J_F(source->gdObject), path); })) ? J_X(({ void* c23_receiver = (void*) (J_F(this->variables)); ((typeof(&GDInstructionVariables_get)) java_virtual_method(c23_receiver, "get", "get(Any|String|)", (void*) &GDInstructionVariables_get))(c23_receiver, J_F(source->gdObject), path); })) : J_F((*JAVA_AT(field, 2))))));
            J_S(({ void* c23_receiver = (void*) (J_F(this->variables)); ((typeof(&GDInstructionVariables_set)) java_virtual_method(c23_receiver, "set", "set(Any|String|Any|)", (void*) &GDInstructionVariables_set))(c23_receiver, J_F(target->gdObject), path, value); }));
            }
        }
        return true;
}


// throws Exception
void GDInstructionOperands_collectScene(GDInstructionOperands* this, const char* name, ArrayList* list) {
        J_S(ArrayList_clear(list));
        if (J_X(HashMap_containsKey(J_L(J_F(this->state)->releasedGroups), name))) {
            J_VAR(GDGameLayer*, picked, J_X(HashMap_get(J_L(J_F(this->state)->releasedGroups), name)));
            if (J_X(!J_X(({ void* c23_receiver = (void*) (picked); ((typeof(&GDGameLayer_isDestroyed)) java_virtual_method(c23_receiver, "isDestroyed", "isDestroyed()", (void*) &GDGameLayer_isDestroyed))(c23_receiver); })))) {
                J_S(ArrayList_add(list, picked));
            }
            return;
        }
        J_S(({ void* c23_receiver = (void*) (J_F(this->variables)); ((typeof(&GDInstructionVariables_collect)) java_virtual_method(c23_receiver, "collect", "collect(Any|String|ArrayList|)", (void*) &GDInstructionVariables_collect))(c23_receiver, J_F(this->scene), name, list); }));
        if (J_X(ArrayList_isEmpty(list))) {
            J_S(({ void* c23_receiver = (void*) (J_F(this->variables)); ((typeof(&GDInstructionVariables_collect)) java_virtual_method(c23_receiver, "collect", "collect(Any|String|ArrayList|)", (void*) &GDInstructionVariables_collect))(c23_receiver, J_F(this->game), name, list); }));
        }
}


// throws Exception
void* GDInstructionOperands_owner(GDInstructionOperands* this, const char* path) {
        int32_t dot = J_X(J_X(java_string_indexOf(path, u'.')));
        int32_t bracket = J_X(J_X(java_string_indexOf(path, u'[')));
        int32_t end = J_X(J_X((bracket < 0 ? dot : J_X((dot < 0 ? bracket : J_X(JAVA_MIN(dot, bracket)))))));
        J_VAR(const char*, root, J_X((end < 0 ? path : J_X(java_substring(path, 0, end)))));
        if (J_X(J_X(!J_X(({ void* c23_receiver = (void*) (J_F(this->variables)); ((typeof(&GDInstructionVariables_has)) java_virtual_method(c23_receiver, "has", "has(Any|String|)", (void*) &GDInstructionVariables_has))(c23_receiver, J_F(this->scene), root); }))) && J_X(({ void* c23_receiver = (void*) (J_F(this->variables)); ((typeof(&GDInstructionVariables_has)) java_virtual_method(c23_receiver, "has", "has(Any|String|)", (void*) &GDInstructionVariables_has))(c23_receiver, J_F(this->game), root); })))) {
            return J_X(JAVA_BOX(J_F(this->game)));
        }
        return J_X(JAVA_BOX(J_F(this->scene)));
}


const char* GDInstructionOperands_unquote(const char* value) {
    GDInstructionOperands_staticInit();
        if (J_X(J_X(J_X(J_X(((int32_t) strlen(value))) >= 2) && J_X(java_string_startsWith(value, "\""))) && J_X(java_string_endsWith(value, "\"")))) {
            J_VAR(const char*, literal, J_X(java_substring(value, 1, J_X(J_X(((int32_t) strlen(value))) - 1))));
            if (J_X(J_X(java_string_indexOf(literal, u'\\')) < 0)) {
                return J_X(literal);
            }
            J_VAR(StringBuilder*, text, J_X(StringBuilder_new()));
            for (int32_t i = 0; J_X(i < J_X(((int32_t) strlen(literal)))); i++) {
                uint16_t ch = J_X(J_X(java_string_charAt(literal, i)));
                if (J_X(ch == u'\\' && J_X(i + 1 < J_X(((int32_t) strlen(literal)))))) {
                    uint16_t escaped = J_X(J_X(java_string_charAt(literal, ++i)));
                    if (escaped != u'\\' && escaped != u'"') {
                        J_S(StringBuilder_append(text, u'\\'));
                    }
                    J_S(StringBuilder_append(text, escaped));
                } else {
                    J_S(StringBuilder_append(text, ch));
                }
            }
            return J_X(J_X(java_to_string(text)));
        }
        return J_X(value);
}


bool GDInstructionOperands_compare(double left, const char* op, double right) {
    GDInstructionOperands_staticInit();
        {
            J_VAR(const char*, c23Text5, op);
            switch (J_X((J_X(java_string_equals(c23Text5, "=")) ? 0 : J_X((J_X(java_string_equals(c23Text5, "==")) ? 1 : J_X((J_X(java_string_equals(c23Text5, "!=")) ? 2 : J_X((J_X(java_string_equals(c23Text5, "<>")) ? 3 : J_X((J_X(java_string_equals(c23Text5, "<")) ? 4 : J_X((J_X(java_string_equals(c23Text5, "<=")) ? 5 : J_X((J_X(java_string_equals(c23Text5, ">")) ? 6 : J_X((J_X(java_string_equals(c23Text5, ">=")) ? 7 : -1))))))))))))))))) {
                case 0:
                case 1:
                    return left == right;
                case 2:
                case 3:
                    return left != right;
                case 4:
                    return left < right;
                case 5:
                    return left <= right;
                case 6:
                    return left > right;
                case 7:
                    return left >= right;
                default:
                    java_throw(J_X(java_exception_new("IllegalArgumentException", J_X(java_concat("Comparison ", op)))));
            }
        }
}


double GDInstructionOperands_expressionProperty(GDInstructionOperands* this, GDObject* anyType, const char* name) {
        return J_X(J_X(GDInstructionOperands_property(anyType, name)));
}


static double GDInstructionOperands_halfExtent(GDObject* anyType, bool horizontal) {
    GDInstructionOperands_staticInit();
        double width = J_X(((double) (J_X((horizontal ? J_F(anyType->width) : J_F(anyType->height))))));
        double height = J_X(((double) (J_X((horizontal ? J_F(anyType->height) : J_F(anyType->width))))));
        int32_t angle = J_X(J_X(((int32_t) J_X(({ void* c23_receiver = (void*) (anyType); ((typeof(&GDObject_Angle1)) java_virtual_method(c23_receiver, "Angle@1", "Angle()", (void*) &GDObject_Angle1))(c23_receiver); }))) % 180));
        if (angle == 0) {
            return width * 0.5;
        }
        if (J_X(J_X(JAVA_ABS(angle)) == 90)) {
            return height * 0.5;
        }
        double radians = J_X(J_X(((angle) * 3.14159265358979323846 / 180.0)));
        return J_X(J_X((J_X(J_X(J_X(JAVA_ABS(J_X(cos(radians)))) * width) + J_X(J_X(JAVA_ABS(J_X(sin(radians)))) * height))) * 0.5));
}


double GDInstructionOperands_edgeCoordinate(GDGameLayer* layer, const char* side) {
    GDInstructionOperands_staticInit();
        bool horizontal = J_X(J_X(J_X(java_string_equals("BoundingBoxLeft", side)) || J_X(java_string_equals("BoundingBoxRight", side))));
        return J_X(J_X(({ auto jo1 = J_X(J_X(GDInstructionOperands_property(J_F(layer->gdObject), side))); jo1 - (J_X((horizontal ? J_X(({ void* c23_receiver = (void*) (layer); ((typeof(&GDGameLayer_spriteOriginX)) java_virtual_method(c23_receiver, "spriteOriginX", "spriteOriginX()", (void*) &GDGameLayer_spriteOriginX))(c23_receiver); })) : J_X(({ void* c23_receiver = (void*) (layer); ((typeof(&GDGameLayer_spriteOriginY)) java_virtual_method(c23_receiver, "spriteOriginY", "spriteOriginY()", (void*) &GDGameLayer_spriteOriginY))(c23_receiver); }))))); })));
}


double GDInstructionOperands_movingCenter(GDGameLayer* layer, bool horizontal) {
    GDInstructionOperands_staticInit();
        int32_t origin = J_X(J_X((horizontal ? J_X(({ void* c23_receiver = (void*) (layer); ((typeof(&GDGameLayer_spriteOriginX)) java_virtual_method(c23_receiver, "spriteOriginX", "spriteOriginX()", (void*) &GDGameLayer_spriteOriginX))(c23_receiver); })) : J_X(({ void* c23_receiver = (void*) (layer); ((typeof(&GDGameLayer_spriteOriginY)) java_virtual_method(c23_receiver, "spriteOriginY", "spriteOriginY()", (void*) &GDGameLayer_spriteOriginY))(c23_receiver); })))));
        if (origin == 0) {
            return J_X(J_X(GDInstructionOperands_property(J_F(layer->gdObject), (horizontal ? "BoundingBoxCenterX" : "BoundingBoxCenterY"))));
        }
        return J_X(J_X((J_X((horizontal ? J_X(J_X(({ void* c23_receiver = (void*) (J_F(layer->gdObject)); ((typeof(&GDObject_X)) java_virtual_method(c23_receiver, "X", "X()", (void*) &GDObject_X))(c23_receiver); })) + J_X(J_L(J_F(layer->gdObject)->width) * 0.5)) : J_X(J_X(({ void* c23_receiver = (void*) (J_F(layer->gdObject)); ((typeof(&GDObject_Y)) java_virtual_method(c23_receiver, "Y", "Y()", (void*) &GDObject_Y))(c23_receiver); })) + J_X(J_L(J_F(layer->gdObject)->height) * 0.5))))) - origin));
}


double GDInstructionOperands_distanceToClosestEdge(GDGameLayer* center, GDGameLayer* moving) {
    GDInstructionOperands_staticInit();
        double x = J_X(J_X(GDInstructionOperands_movingCenter(moving, true)));
        double y = J_X(J_X(GDInstructionOperands_movingCenter(moving, false)));
        double left = J_X(J_X(GDInstructionOperands_edgeCoordinate(center, "BoundingBoxLeft")));
        double right = J_X(J_X(GDInstructionOperands_edgeCoordinate(center, "BoundingBoxRight")));
        double top = J_X(J_X(GDInstructionOperands_edgeCoordinate(center, "BoundingBoxTop")));
        double bottom = J_X(J_X(GDInstructionOperands_edgeCoordinate(center, "BoundingBoxBottom")));
        if (x >= left && x <= right && y >= top && y <= bottom) {
            return J_X(J_X(JAVA_MIN(J_X(JAVA_MIN(x - left, right - x)), J_X(JAVA_MIN(y - top, bottom - y)))));
        }
        return J_X(J_X(hypot(J_X(x - J_X(JAVA_MAX(left, J_X(JAVA_MIN(right, x))))), J_X(y - J_X(JAVA_MAX(top, J_X(JAVA_MIN(bottom, y))))))));
}


// throws Exception
static void GDInstructionOperands_rectangleObjects(GDInstructionOperands* this, const char* name) {
        if (J_X(java_instanceof(J_X(HashMap_get(J_F(this->arguments), name)), "GDGameLayer"))) {
            J_S(ArrayList_clear(J_F(this->other)));
            J_S(ArrayList_add(J_F(this->other), J_X(((GDGameLayer*) J_X(HashMap_get(J_F(this->arguments), name))))));
        } else {
            J_S(((typeof(&GDInstructionOperands_collect)) java_virtual_method(this, "collect", "collect(String|ArrayList|)", (void*) &GDInstructionOperands_collect))(this, name, J_F(this->other)));
        }
}


double GDInstructionOperands_property(GDObject* anyType, const char* name) {
    GDInstructionOperands_staticInit();
        {
            J_VAR(const char*, c23Text4, name);
            switch (J_X((J_X(java_string_equals(c23Text4, "Opacity")) ? 0 : J_X((J_X(java_string_equals(c23Text4, "CurrentTime")) ? 1 : J_X((J_X(java_string_equals(c23Text4, "Duration")) ? 2 : J_X((J_X(java_string_equals(c23Text4, "Volume")) ? 3 : J_X((J_X(java_string_equals(c23Text4, "PlaybackSpeed")) ? 4 : J_X((J_X(java_string_equals(c23Text4, "Width")) ? 5 : J_X((J_X(java_string_equals(c23Text4, "Height")) ? 6 : J_X((J_X(java_string_equals(c23Text4, "X")) ? 7 : J_X((J_X(java_string_equals(c23Text4, "Y")) ? 8 : J_X((J_X(java_string_equals(c23Text4, "BoundingBoxLeft")) ? 9 : J_X((J_X(java_string_equals(c23Text4, "BoundingBoxTop")) ? 10 : J_X((J_X(java_string_equals(c23Text4, "CenterX")) ? 11 : J_X((J_X(java_string_equals(c23Text4, "BoundingBoxCenterX")) ? 12 : J_X((J_X(java_string_equals(c23Text4, "CenterY")) ? 13 : J_X((J_X(java_string_equals(c23Text4, "BoundingBoxCenterY")) ? 14 : J_X((J_X(java_string_equals(c23Text4, "BoundingBoxRight")) ? 15 : J_X((J_X(java_string_equals(c23Text4, "BoundingBoxBottom")) ? 16 : J_X((J_X(java_string_equals(c23Text4, "Animation")) ? 17 : J_X((J_X(java_string_equals(c23Text4, "AnimationSpeedScale")) ? 18 : J_X((J_X(java_string_equals(c23Text4, "SpineObject::Animation")) ? 19 : J_X((J_X(java_string_equals(c23Text4, "SpineObject::SpineObject::Animation")) ? 20 : J_X((J_X(java_string_equals(c23Text4, "ZOrder")) ? 21 : J_X((J_X(java_string_equals(c23Text4, "Direction")) ? 22 : J_X((J_X(java_string_equals(c23Text4, "ScaleX")) ? 23 : J_X((J_X(java_string_equals(c23Text4, "ScaleY")) ? 24 : J_X((J_X(java_string_equals(c23Text4, "Angle")) ? 25 : -1))))))))))))))))))))))))))))))))))))))))))))))))))))) {
                case 0:
                    return J_X(((double) J_F(anyType->opacity)));
                case 1:
                    return J_X(J_X(({ void* c23_receiver = (void*) (J_F(anyType->video)); ((typeof(&GDVideoTimeline_time)) java_virtual_method(c23_receiver, "time", "time()", (void*) &GDVideoTimeline_time))(c23_receiver); })));
                case 2:
                    return J_X(J_X(({ void* c23_receiver = (void*) (J_F(anyType->video)); ((typeof(&GDVideoTimeline_duration)) java_virtual_method(c23_receiver, "duration", "duration()", (void*) &GDVideoTimeline_duration))(c23_receiver); })));
                case 3:
                    return J_X(J_X(({ void* c23_receiver = (void*) (J_F(anyType->video)); ((typeof(&GDVideoTimeline_volume1)) java_virtual_method(c23_receiver, "volume@1", "volume()", (void*) &GDVideoTimeline_volume1))(c23_receiver); })));
                case 4:
                    return 1.0;
                case 5:
                    return J_X(((double) J_F(anyType->width)));
                case 6:
                    return J_X(((double) J_F(anyType->height)));
                case 7:
                    return J_X(((double) J_X(({ void* c23_receiver = (void*) (anyType); ((typeof(&GDObject_X)) java_virtual_method(c23_receiver, "X", "X()", (void*) &GDObject_X))(c23_receiver); }))));
                case 8:
                    return J_X(((double) J_X(({ void* c23_receiver = (void*) (anyType); ((typeof(&GDObject_Y)) java_virtual_method(c23_receiver, "Y", "Y()", (void*) &GDObject_Y))(c23_receiver); }))));
                case 9:
                    return J_X(J_X(({ auto jo1 = J_X(J_X(((double) J_X(({ void* c23_receiver = (void*) (anyType); ((typeof(&GDObject_X)) java_virtual_method(c23_receiver, "X", "X()", (void*) &GDObject_X))(c23_receiver); }))) + J_X(((double) J_F(anyType->width)) * 0.5))); jo1 - J_X(GDInstructionOperands_halfExtent(anyType, true)); })));
                case 10:
                    return J_X(J_X(({ auto jo2 = J_X(J_X(((double) J_X(({ void* c23_receiver = (void*) (anyType); ((typeof(&GDObject_Y)) java_virtual_method(c23_receiver, "Y", "Y()", (void*) &GDObject_Y))(c23_receiver); }))) + J_X(((double) J_F(anyType->height)) * 0.5))); jo2 - J_X(GDInstructionOperands_halfExtent(anyType, false)); })));
                case 11:
                case 12:
                    return J_X(J_X(((double) J_X(({ void* c23_receiver = (void*) (anyType); ((typeof(&GDObject_X)) java_virtual_method(c23_receiver, "X", "X()", (void*) &GDObject_X))(c23_receiver); }))) + J_X(((double) J_F(anyType->width)) * (J_X(0.5 - J_F(anyType->maskAnchorX))))));
                case 13:
                case 14:
                    return J_X(J_X(((double) J_X(({ void* c23_receiver = (void*) (anyType); ((typeof(&GDObject_Y)) java_virtual_method(c23_receiver, "Y", "Y()", (void*) &GDObject_Y))(c23_receiver); }))) + J_X(((double) J_F(anyType->height)) * (J_X(0.5 - J_F(anyType->maskAnchorY))))));
                case 15:
                    return J_X(J_X(({ auto jo3 = J_X(J_X(((double) J_X(({ void* c23_receiver = (void*) (anyType); ((typeof(&GDObject_X)) java_virtual_method(c23_receiver, "X", "X()", (void*) &GDObject_X))(c23_receiver); }))) + J_X(((double) J_F(anyType->width)) * 0.5))); jo3 + J_X(GDInstructionOperands_halfExtent(anyType, true)); })));
                case 16:
                    return J_X(J_X(({ auto jo4 = J_X(J_X(((double) J_X(({ void* c23_receiver = (void*) (anyType); ((typeof(&GDObject_Y)) java_virtual_method(c23_receiver, "Y", "Y()", (void*) &GDObject_Y))(c23_receiver); }))) + J_X(((double) J_F(anyType->height)) * 0.5))); jo4 + J_X(GDInstructionOperands_halfExtent(anyType, false)); })));
                case 17:
                    return J_X(((double) J_F(anyType->animation)));
                case 18:
                    return J_X(((double) J_F(anyType->timeScale)));
                case 19:
                case 20:
                    return J_X(((double) J_F(anyType->animationMixingDuration)));
                case 21:
                    return J_X(((double) (J_X(J_F(anyType->zOrder) - J_F(anyType->placementDepthBase)))));
                case 22:
                    return J_X(((double) J_X(({ void* c23_receiver = (void*) (anyType); ((typeof(&GDObject_directionOrAngle)) java_virtual_method(c23_receiver, "directionOrAngle", "directionOrAngle()", (void*) &GDObject_directionOrAngle))(c23_receiver); }))));
                case 23:
                    return J_X(((double) J_F(anyType->scaleX)));
                case 24:
                    return J_X(((double) J_F(anyType->scaleY)));
                case 25:
                    return J_X(((double) J_X(({ void* c23_receiver = (void*) (anyType); ((typeof(&GDObject_Angle1)) java_virtual_method(c23_receiver, "Angle@1", "Angle()", (void*) &GDObject_Angle1))(c23_receiver); }))));
                default:
                    java_throw(J_X(java_exception_new("IllegalArgumentException", J_X(java_concat("Object property ", name)))));
            }
        }
}


int32_t GDInstructionOperands_operator(const char* expression, const char* operators) {
    GDInstructionOperands_staticInit();
        int32_t depth = 0;
        int32_t last = -1;
        bool quoted = false;
        for (int32_t i = 0; J_X(i < J_X(((int32_t) strlen(expression)))); i++) {
            uint16_t ch = J_X(J_X(java_string_charAt(expression, i)));
            if (quoted && ch == u'\\') {
                i++;
                continue;
            }
            if (ch == u'"') {
                quoted = !quoted;
            }
            if (quoted) {
                continue;
            }
            if (ch == u'(' || ch == u'[') {
                depth++;
            }
            if (ch == u')' || ch == u']') {
                depth--;
            }
            if (depth < 0) {
                java_throw(J_X(java_exception_new("IllegalArgumentException", J_X(java_concat("Unbalanced expression ", expression)))));
            }
            if (J_X(depth == 0 && J_X(J_X(java_string_indexOf(operators, ch)) >= 0))) {
                int32_t previous = i - 1;
                while (J_X(previous >= 0 && J_X(isspace(J_X(java_string_charAt(expression, previous)))))) {
                    previous--;
                }
                if (J_X(previous < 0 || J_X(J_X(java_string_indexOf("+-*/(", J_X(java_string_charAt(expression, previous)))) >= 0))) {
                    continue;
                }
                if (J_X(J_X(J_X(previous > 0 && J_X(J_X(java_string_indexOf("eE", J_X(java_string_charAt(expression, previous)))) >= 0)) && J_X(isdigit(J_X(java_string_charAt(expression, previous - 1))))) && (ch == u'+' || ch == u'-'))) {
                    continue;
                }
                last = i;
            }
        }
        if (depth != 0 || quoted) {
            java_throw(J_X(java_exception_new("IllegalArgumentException", J_X(java_concat("Unbalanced expression ", expression)))));
        }
        return last;
}


static const char* GDInstructionOperands_term(const char* value) {
    GDInstructionOperands_staticInit();
        J_VAR(const char*, term, J_X(java_string_trim(value)));
        if (J_X(java_string_startsWith(term, "this.gdUtil."))) {
            return J_X(J_X(java_substring_from(term, J_X(((int32_t) strlen("this.gdUtil."))))));
        }
        if (J_X(java_string_startsWith(term, "gdUtil."))) {
            return J_X(J_X(java_substring_from(term, J_X(((int32_t) strlen("gdUtil."))))));
        }
        return J_X(term);
}


static const char* GDInstructionOperands_path(const char* value) {
    GDInstructionOperands_staticInit();
        J_VAR(const char*, name, J_X(java_string_trim(value)));
        if (J_X(java_string_startsWith(name, "this.globals."))) {
            return J_X(J_X(java_substring_from(name, J_X(((int32_t) strlen("this.globals."))))));
        }
        if (J_X(java_string_startsWith(name, "this.gameGlobals."))) {
            return J_X(J_X(java_substring_from(name, J_X(((int32_t) strlen("this.gameGlobals."))))));
        }
        if (J_X(java_string_startsWith(name, "globals."))) {
            return J_X(J_X(java_substring_from(name, J_X(((int32_t) strlen("globals."))))));
        }
        if (J_X(java_string_startsWith(name, "gameGlobals."))) {
            return J_X(J_X(java_substring_from(name, J_X(((int32_t) strlen("gameGlobals."))))));
        }
        if (J_X(java_string_startsWith(name, "this."))) {
            return J_X(J_X(java_substring_from(name, J_X(((int32_t) strlen("this."))))));
        }
        return J_X(name);
}


// throws Exception
static void* GDInstructionOperands_scope(GDInstructionOperands* this, const char* expression) {
        if (J_X(J_X(java_string_startsWith(expression, "this.gameGlobals.")) || J_X(java_string_startsWith(expression, "gameGlobals.")))) {
            return J_X(JAVA_BOX(J_F(this->game)));
        }
        if (J_X(J_X(java_string_startsWith(expression, "this.")) || J_X(java_string_startsWith(expression, "globals.")))) {
            return J_X(JAVA_BOX(J_F(this->scene)));
        }
        return J_X(JAVA_BOX(J_X(((typeof(&GDInstructionOperands_owner)) java_virtual_method(this, "owner", "owner(String|)", (void*) &GDInstructionOperands_owner))(this, expression))));
}


const char* GDInstructionOperands_stringValue(void* value) {
    GDInstructionOperands_staticInit();
        if (J_X(java_instanceof(value, "Number"))) {
            J_VAR(Number*, number, ((Number*) value));
            if (J_X(({ auto jo1 = J_X(J_X(Number_doubleValue(number))); (bool) (jo1 == ((double) J_X(Number_longValue(number)))); }))) {
                return J_X(J_X(java_string_of(J_X(Number_longValue(number)))));
            }
        }
        return J_X(J_X(java_string_of(value)));
}


// throws Exception
static const char* GDInstructionOperands_variableText(GDInstructionOperands* this, void* owner, const char* path) {
        int32_t open = J_X(J_X(java_string_indexOf(path, u'[')));
        if (J_X(J_X(open > 0 && J_X(java_string_endsWith(path, "]"))) && J_X(!J_X((strstr(path, "][") != nullptr))))) {
            J_VAR(const char*, base, J_X(java_substring(path, 0, open)));
            if (J_X(({ void* c23_receiver = (void*) (J_F(this->variables)); ((typeof(&GDInstructionVariables_has)) java_virtual_method(c23_receiver, "has", "has(Any|String|)", (void*) &GDInstructionVariables_has))(c23_receiver, owner, base); }))) {
                J_VAR(void*, array, J_X(({ void* c23_receiver = (void*) (J_F(this->variables)); ((typeof(&GDInstructionVariables_get)) java_virtual_method(c23_receiver, "get", "get(Any|String|)", (void*) &GDInstructionVariables_get))(c23_receiver, owner, base); })));
                if (J_X(Class_isArray(J_X(java_class_of(array))))) {
                    int32_t index = J_X(J_X(java_double_to_int32(J_X(((typeof(&GDInstructionOperands_number)) java_virtual_method(this, "number", "number(String|)", (void*) &GDInstructionOperands_number))(this, J_X(java_substring(path, open + 1, J_X(J_X(((int32_t) strlen(path))) - 1))))))));
                    if (J_X(index < 0 || J_X(index >= J_X(Array_getLength(array))))) {
                        return "";
                    }
                    return J_X(J_X(GDInstructionOperands_stringValue(J_X(Array_get(array, index)))));
                }
            }
        }
        if (J_X(!J_X(({ void* c23_receiver = (void*) (J_F(this->variables)); ((typeof(&GDInstructionVariables_has)) java_virtual_method(c23_receiver, "has", "has(Any|String|)", (void*) &GDInstructionVariables_has))(c23_receiver, owner, path); })))) {
            return "";
        }
        return J_X(J_X(GDInstructionOperands_stringValue(J_X(({ void* c23_receiver = (void*) (J_F(this->variables)); ((typeof(&GDInstructionVariables_get)) java_virtual_method(c23_receiver, "get", "get(Any|String|)", (void*) &GDInstructionVariables_get))(c23_receiver, owner, path); })))));
}


int32_t GDInstructionOperands_channel(double hue, double saturation, double lightness, int32_t offset) {
    GDInstructionOperands_staticInit();
        double k = __builtin_fmod((((double) offset) + hue / 30.0), 12.0);
        double amplitude = J_X(J_X(saturation * J_X(JAVA_MIN(lightness, 1.0 - lightness))));
        double factor = J_X(J_X(JAVA_MAX(-1, J_X(JAVA_MIN(1, J_X(JAVA_MIN(k - 3.0, 9.0 - k)))))));
        return J_X(J_X(JAVA_TO_INT32(J_X(JAVA_ROUND(255.0 * (lightness - amplitude * factor))))));
}


// throws Exception
static const char* GDInstructionOperands_rgbMean(GDInstructionOperands* this, const char* arguments) {
        int32_t last = J_X(J_X(GDInstructionOperands_operator(arguments, ",")));
        int32_t first = J_X(J_X(GDInstructionOperands_operator(J_X(java_substring(arguments, 0, last)), ",")));
        int32_t low = J_X(J_X(GDRichText_rgb(J_X(((typeof(&GDInstructionOperands_text)) java_virtual_method(this, "text", "text(String|)", (void*) &GDInstructionOperands_text))(this, J_X(java_substring(arguments, 0, first)))))));
        int32_t high = J_X(J_X(GDRichText_rgb(J_X(((typeof(&GDInstructionOperands_text)) java_virtual_method(this, "text", "text(String|)", (void*) &GDInstructionOperands_text))(this, J_X(java_substring(arguments, first + 1, last)))))));
        double ratio = J_X(J_X(((typeof(&GDInstructionOperands_number)) java_virtual_method(this, "number", "number(String|)", (void*) &GDInstructionOperands_number))(this, J_X(java_substring_from(arguments, last + 1)))));
        J_VAR(StringBuilder*, color, J_X(StringBuilder_new()));
        for (int32_t shift = 16; shift >= 0; shift -= 8) {
            if (shift < 16) {
                J_S(StringBuilder_append(color, u';'));
            }
            int32_t a = J_X(J_X((J_X(java_int32_unsigned_shift(low, (int32_t) (shift)))) & 255));
            int32_t b = J_X(J_X((J_X(java_int32_unsigned_shift(high, (int32_t) (shift)))) & 255));
            J_S(StringBuilder_append(color, J_X(JAVA_MAX(0, J_X(JAVA_MIN(255, J_X(JAVA_TO_INT32(J_X(JAVA_ROUND(((double) a) + ratio * ((double) (b - a))))))))))));
        }
        return J_X(J_X(java_to_string(color)));
}


// throws Exception
static const char* GDInstructionOperands_hslToRgb(GDInstructionOperands* this, const char* arguments) {
        int32_t last = J_X(J_X(GDInstructionOperands_operator(arguments, ",")));
        if (last <= 0) {
            java_throw(J_X(java_exception_new("IllegalArgumentException", "Expected HSL components")));
        }
        int32_t first = J_X(J_X(GDInstructionOperands_operator(J_X(java_substring(arguments, 0, last)), ",")));
        if (J_X(first <= 0 || J_X(J_X(GDInstructionOperands_operator(J_X(java_substring(arguments, 0, first)), ",")) >= 0))) {
            java_throw(J_X(java_exception_new("IllegalArgumentException", "Expected three HSL components")));
        }
        double hue = J_X(J_X(__builtin_fmod((J_X(J_X(__builtin_fmod(J_X(((typeof(&GDInstructionOperands_number)) java_virtual_method(this, "number", "number(String|)", (void*) &GDInstructionOperands_number))(this, J_X(java_substring(arguments, 0, first)))), 360.0)) + 360.0)), 360.0)));
        double saturation = J_X(J_X(J_X(JAVA_MAX(0, J_X(JAVA_MIN(100, J_X(((typeof(&GDInstructionOperands_number)) java_virtual_method(this, "number", "number(String|)", (void*) &GDInstructionOperands_number))(this, J_X(java_substring(arguments, first + 1, last)))))))) / 100));
        double lightness = J_X(J_X(J_X(JAVA_MAX(0, J_X(JAVA_MIN(100, J_X(((typeof(&GDInstructionOperands_number)) java_virtual_method(this, "number", "number(String|)", (void*) &GDInstructionOperands_number))(this, J_X(java_substring_from(arguments, last + 1)))))))) / 100));
        return J_X(J_X(({ auto jo1 = J_X(J_X(java_concat(J_X(({ auto jo2 = J_X(J_X(java_concat(java_string_of(J_X(GDInstructionOperands_channel(hue, saturation, lightness, 0))), ";"))); java_concat(jo2, java_string_of(J_X(GDInstructionOperands_channel(hue, saturation, lightness, 8)))); })), ";"))); java_concat(jo1, java_string_of(J_X(GDInstructionOperands_channel(hue, saturation, lightness, 4)))); })));
}


// throws Exception
static const char* GDInstructionOperands_cameraLayer(GDInstructionOperands* this, const char* arguments) {
        int32_t comma = J_X(J_X(GDInstructionOperands_operator(arguments, ",")));
        return J_X(J_X(((typeof(&GDInstructionOperands_text)) java_virtual_method(this, "text", "text(String|)", (void*) &GDInstructionOperands_text))(this, J_X((comma < 0 ? arguments : J_X(java_substring(arguments, 0, comma)))))));
}


// throws Exception
const char* GDInstructionOperands_structurePath(GDInstructionOperands* this, const char* raw) {
        J_VAR(const char*, path, J_X(GDInstructionOperands_path(raw)));
        J_VAR(StringBuilder*, result, J_X(StringBuilder_new()));
        int32_t start = 0;
        int32_t open = J_X(J_X(java_string_indexOf(path, u'[')));
        while (open >= 0) {
            int32_t end = J_X(J_X(java_string_indexOf(path, u']', open)));
            if (end == -1) {
                return J_X(path);
            }
            J_VAR(const char*, identifier, J_X(java_substring(path, open + 1, end)));
            J_VAR(const char*, base, J_X(java_substring(path, 0, open)));
            J_VAR(void*, arrayOwner, J_X(((typeof(&GDInstructionOperands_owner)) java_virtual_method(this, "owner", "owner(String|)", (void*) &GDInstructionOperands_owner))(this, base)));
            if (J_X(J_X(start == 0 && J_X(({ void* c23_receiver = (void*) (J_F(this->variables)); ((typeof(&GDInstructionVariables_has)) java_virtual_method(c23_receiver, "has", "has(Any|String|)", (void*) &GDInstructionVariables_has))(c23_receiver, arrayOwner, base); }))) && J_X(Class_isArray(J_X(java_class_of(J_X(({ void* c23_receiver = (void*) (J_F(this->variables)); ((typeof(&GDInstructionVariables_get)) java_virtual_method(c23_receiver, "get", "get(Any|String|)", (void*) &GDInstructionVariables_get))(c23_receiver, arrayOwner, base); })))))))) {
                J_S(({ auto jo4 = J_X(J_X(StringBuilder_append(J_X(StringBuilder_append(result, base)), u'.'))); StringBuilder_append(jo4, J_X(java_double_to_int32(J_X(((typeof(&GDInstructionOperands_number)) java_virtual_method(this, "number", "number(String|)", (void*) &GDInstructionOperands_number))(this, identifier))))); }));
            } else if (J_X(J_X(J_X(java_string_indexOf(identifier, u'.')) > 0) && J_X(!J_X(java_string_startsWith(identifier, "\""))))) {
                J_S(({ auto jo3 = J_X(J_X(StringBuilder_append(J_X(StringBuilder_append(result, path, start, open)), u'.'))); StringBuilder_append(jo3, J_X(((typeof(&GDInstructionOperands_text)) java_virtual_method(this, "text", "text(String|)", (void*) &GDInstructionOperands_text))(this, identifier))); }));
            } else if (J_X(HashMap_containsKey(J_F(this->arguments), identifier))) {
                J_S(({ auto jo2 = J_X(J_X(StringBuilder_append(J_X(StringBuilder_append(result, path, start, open)), u'.'))); StringBuilder_append(jo2, J_X(HashMap_get(J_F(this->arguments), identifier))); }));
            } else if (J_X(J_X(java_string_startsWith(identifier, "\"")) || J_X(java_string_endsWith(identifier, ")")))) {
                J_S(({ auto jo1 = J_X(J_X(StringBuilder_append(J_X(StringBuilder_append(result, path, start, open)), u'.'))); StringBuilder_append(jo1, J_X(((typeof(&GDInstructionOperands_text)) java_virtual_method(this, "text", "text(String|)", (void*) &GDInstructionOperands_text))(this, identifier))); }));
            } else {
                J_S(StringBuilder_append(J_X(StringBuilder_append(J_X(StringBuilder_append(result, path, start, open)), u'.')), identifier));
            }
            start = end + 1;
            J_S(open = J_X(java_string_indexOf(path, u'[', start)));
        }
        return J_X(J_X(java_to_string(J_X(StringBuilder_append(result, J_X(java_substring_from(path, start)))))));
}


// throws Exception
static const char* GDInstructionOperands_objectText(GDInstructionOperands* this, const char* name, const char* field) {
        J_S(((typeof(&GDInstructionOperands_collect)) java_virtual_method(this, "collect", "collect(String|ArrayList|)", (void*) &GDInstructionOperands_collect))(this, name, J_F(this->other)));
        if (J_X(ArrayList_isEmpty(J_F(this->other)))) {
            return "";
        }
        J_VAR(GDObject*, owner, J_L(J_X(((typeof(&GDInstructionOperands_sourceLayer)) java_virtual_method(this, "sourceLayer", "sourceLayer(ArrayList|)", (void*) &GDInstructionOperands_sourceLayer))(this, J_F(this->other)))->gdObject));
        return J_X(J_X((J_X(({ void* c23_receiver = (void*) (J_F(this->variables)); ((typeof(&GDInstructionVariables_has)) java_virtual_method(c23_receiver, "has", "has(Any|String|)", (void*) &GDInstructionVariables_has))(c23_receiver, owner, field); })) ? J_X(GDInstructionOperands_variableText(this, owner, field)) : "")));
}


// throws Exception
static const char* GDInstructionOperands_choose(GDInstructionOperands* this, const char* argument) {
        J_VAR(const char**, choices, J_X(java_string_split(J_X(((typeof(&GDInstructionOperands_text)) java_virtual_method(this, "text", "text(String|)", (void*) &GDInstructionOperands_text))(this, argument)), ",", -1)));
        return J_X(J_L((*JAVA_AT(choices, J_X(GDUtil_Random(J_F(this->util), J_X(J_X(java_array_length(choices)) - 1)))))));
}


static double GDInstructionOperands_parseChoice(const char* raw) {
    GDInstructionOperands_staticInit();
        J_VAR(const char*, value, J_X(java_string_trim(raw)));
        int32_t index = J_X(J_X((J_X(J_X(java_string_startsWith(value, "+")) || J_X(java_string_startsWith(value, "-"))) ? 1 : 0)));
        int32_t start = index;
        while (J_X(J_X(J_X(index < J_X(((int32_t) strlen(value)))) && J_X(J_X(java_string_charAt(value, index)) >= u'0')) && J_X(J_X(java_string_charAt(value, index)) <= u'9'))) {
            index++;
        }
        int32_t digits = index - start;
        if (J_X(J_X(index < J_X(((int32_t) strlen(value)))) && J_X(J_X(java_string_charAt(value, index)) == u'.'))) {
            index++;
            while (J_X(J_X(J_X(index < J_X(((int32_t) strlen(value)))) && J_X(J_X(java_string_charAt(value, index)) >= u'0')) && J_X(J_X(java_string_charAt(value, index)) <= u'9'))) {
                index++;
                digits++;
            }
        }
        if (digits == 0) {
            return J_X(J_X((Double_staticInit(), Double_NaN)));
        }
        if (J_X(J_X(index < J_X(((int32_t) strlen(value)))) && (J_X(J_X(J_X(java_string_charAt(value, index)) == u'E') || J_X(J_X(java_string_charAt(value, index)) == u'e'))))) {
            int32_t exp = index++;
            if (J_X(J_X(index < J_X(((int32_t) strlen(value)))) && (J_X(J_X(J_X(java_string_charAt(value, index)) == u'-') || J_X(J_X(java_string_charAt(value, index)) == u'+'))))) {
                index++;
            }
            int32_t after = index;
            while (J_X(J_X(J_X(index < J_X(((int32_t) strlen(value)))) && J_X(J_X(java_string_charAt(value, index)) >= u'0')) && J_X(J_X(java_string_charAt(value, index)) <= u'9'))) {
                index++;
            }
            if (index == after) {
                index = exp;
            }
        }
        return J_X(J_X(java_parse_double(J_X(java_substring(value, 0, index)))));
}


static const char* GDInstructionOperands_digits(GDInstructionOperands* this, int64_t value, int32_t size) {
        J_VAR(const char*, text, J_X(java_string_of(value)));
        return J_X(J_X((J_X(J_X(((int32_t) strlen(text))) < size) ? J_X(java_concat(J_X(java_substring("000", 0, J_X(size - J_X(((int32_t) strlen(text)))))), text)) : text)));
}


// throws Exception
const char* GDInstructionOperands_text(GDInstructionOperands* this, const char* value) {
        J_VAR(const char*, expression, J_X(GDInstructionOperands_term(value)));
        if (J_X(J_X((expression[0] == '\0')) || J_X(java_string_equals(expression, "EMPTY_STRING")))) {
            return "";
        }
        int32_t plus = J_X(J_X(GDInstructionOperands_operator(expression, "+")));
        if (plus > 0) {
            return J_X(J_X(({ auto jo1 = J_X(J_X(((typeof(&GDInstructionOperands_text)) java_virtual_method(this, "text", "text(String|)", (void*) &GDInstructionOperands_text))(this, J_X(java_substring(expression, 0, plus))))); java_concat(jo1, J_X(((typeof(&GDInstructionOperands_text)) java_virtual_method(this, "text", "text(String|)", (void*) &GDInstructionOperands_text))(this, J_X(java_substring_from(expression, plus + 1))))); })));
        }
        if (J_X(java_string_startsWith(expression, "\""))) {
            return J_X(J_X(GDInstructionOperands_unquote(expression)));
        }
        if (J_X(java_string_endsWith(expression, ".ClickedButtonId()"))) {
            J_VAR(const char*, objectName, J_X(GDInstructionOperands_path(J_X(java_substring(expression, 0, J_X(java_string_indexOf(expression, ".ClickedButtonId()")))))));
            return J_X(J_X(HashMap_getOrDefault(J_L(J_F(this->state)->titleClicks), objectName, "")));
        }
        int32_t open = J_X(J_X(java_string_indexOf(expression, u'(')));
        if (J_X(open >= 0 && J_X(java_string_endsWith(expression, ")")))) {
            J_VAR(const char*, function, J_X(java_substring(expression, 0, open)));
            J_VAR(const char*, arg, J_X(java_string_trim(J_X(java_substring(expression, open + 1, J_X(J_X(((int32_t) strlen(expression))) - 1))))));
            if (J_X(java_string_startsWith(function, "DialogueTree::"))) {
                J_VAR(const char*, operation, J_X(GDInstructionOperands_term(J_X(java_substring_from(function, J_X(((int32_t) strlen("DialogueTree::"))))))));
                if (J_X(java_string_equals("Option", operation))) {
                    return J_X(J_X(({ auto jo2 = J_X(J_L(J_F(this->state)->dialogue)); ({ void* c23_receiver = (void*) (jo2); ((typeof(&GDDialogueTree_option)) java_virtual_method(c23_receiver, "option", "option(int|)", (void*) &GDDialogueTree_option))(c23_receiver, J_X(java_double_to_int32(J_X(((typeof(&GDInstructionOperands_number)) java_virtual_method(this, "number", "number(String|)", (void*) &GDInstructionOperands_number))(this, arg))))); }); })));
                }
                if (J_X(java_string_equals("OptionsCount", operation))) {
                    return J_X(J_X(java_string_of(J_X(({ void* c23_receiver = (void*) (J_L(J_F(this->state)->dialogue)); ((typeof(&GDDialogueTree_optionCount)) java_virtual_method(c23_receiver, "optionCount", "optionCount()", (void*) &GDDialogueTree_optionCount))(c23_receiver); })))));
                }
                return J_X(J_X(({ auto jo3 = J_X(J_L(J_F(this->state)->dialogue)); ({ void* c23_receiver = (void*) (jo3); ((typeof(&GDDialogueTree_expression)) java_virtual_method(c23_receiver, "expression", "expression(String|String|)", (void*) &GDDialogueTree_expression))(c23_receiver, operation, J_X(GDInstructionOperands_unquote(arg))); }); })));
            }
            if (J_X(J_X(J_X(J_X(java_string_endsWith(function, ".PickedChoice")) || J_X(java_string_endsWith(function, ".FocusedChoice"))) || J_X(java_string_endsWith(function, ".Speaker"))) || J_X(java_string_endsWith(function, ".Portrait")))) {
                J_S(((typeof(&GDInstructionOperands_collect)) java_virtual_method(this, "collect", "collect(String|ArrayList|)", (void*) &GDInstructionOperands_collect))(this, J_X(java_substring(function, 0, J_X(java_string_indexOf(function, u'.')))), J_F(this->other)));
                if (J_X(!J_X(ArrayList_isEmpty(J_F(this->other))))) {
                    J_VAR(GDDialogueBox*, box, J_L(J_X(((typeof(&GDInstructionOperands_sourceLayer)) java_virtual_method(this, "sourceLayer", "sourceLayer(ArrayList|)", (void*) &GDInstructionOperands_sourceLayer))(this, J_F(this->other)))->dialogueBox));
                    if (J_X(box != J_LS(GDDialogueBox_staticInit(), GDDialogueBox_EMPTY))) {
                        if (J_X(java_string_endsWith(function, ".PickedChoice"))) {
                            return J_X(J_X(({ void* c23_receiver = (void*) (box); ((typeof(&GDDialogueBox_picked)) java_virtual_method(c23_receiver, "picked", "picked(long|)", (void*) &GDDialogueBox_picked))(c23_receiver, J_X(({ void* c23_receiver = (void*) (J_F(this->state)); ((typeof(&GDInstructionState_frameIndex)) java_virtual_method(c23_receiver, "frameIndex", "frameIndex()", (void*) &GDInstructionState_frameIndex))(c23_receiver); }))); })));
                        }
                        if (J_X(java_string_endsWith(function, ".FocusedChoice"))) {
                            return J_X(J_X(({ void* c23_receiver = (void*) (box); ((typeof(&GDDialogueBox_focusedChoice)) java_virtual_method(c23_receiver, "focusedChoice", "focusedChoice()", (void*) &GDDialogueBox_focusedChoice))(c23_receiver); })));
                        }
                        if (J_X(java_string_endsWith(function, ".Speaker"))) {
                            return J_X(J_X(({ void* c23_receiver = (void*) (box); ((typeof(&GDDialogueBox_speaker)) java_virtual_method(c23_receiver, "speaker", "speaker()", (void*) &GDDialogueBox_speaker))(c23_receiver); })));
                        }
                        return J_X(J_X(({ void* c23_receiver = (void*) (box); ((typeof(&GDDialogueBox_portrait)) java_virtual_method(c23_receiver, "portrait", "portrait()", (void*) &GDDialogueBox_portrait))(c23_receiver); })));
                    }
                }
            }
            if (J_X(J_X(J_X(java_string_endsWith(function, ".SelectedItem")) || J_X(java_string_endsWith(function, ".LockedItemChoice"))) || J_X(java_string_endsWith(function, ".FocusedItem")))) {
                J_S(((typeof(&GDInstructionOperands_collect)) java_virtual_method(this, "collect", "collect(String|ArrayList|)", (void*) &GDInstructionOperands_collect))(this, J_X(java_substring(function, 0, J_X(java_string_indexOf(function, u'.')))), J_F(this->other)));
                if (J_X(ArrayList_isEmpty(J_F(this->other)))) {
                    return "";
                }
                J_VAR(GDGameLayer*, owner, J_X(((typeof(&GDInstructionOperands_sourceLayer)) java_virtual_method(this, "sourceLayer", "sourceLayer(ArrayList|)", (void*) &GDInstructionOperands_sourceLayer))(this, J_F(this->other))));
                if (J_X(J_F(owner->characterSelector) != J_LS(GDCharacterSelector_staticInit(), GDCharacterSelector_EMPTY))) {
                    if (J_X(java_string_endsWith(function, ".LockedItemChoice"))) {
                        return J_X(J_X(({ void* c23_receiver = (void*) (J_F(owner->characterSelector)); ((typeof(&GDCharacterSelector_lockedChoice)) java_virtual_method(c23_receiver, "lockedChoice", "lockedChoice()", (void*) &GDCharacterSelector_lockedChoice))(c23_receiver); })));
                    }
                    if (J_X(java_string_endsWith(function, ".FocusedItem"))) {
                        return J_X(J_X(({ void* c23_receiver = (void*) (J_F(owner->characterSelector)); ((typeof(&GDCharacterSelector_focused)) java_virtual_method(c23_receiver, "focused", "focused()", (void*) &GDCharacterSelector_focused))(c23_receiver); })));
                    }
                    return J_X(J_X(({ void* c23_receiver = (void*) (J_F(owner->characterSelector)); ((typeof(&GDCharacterSelector_selected)) java_virtual_method(c23_receiver, "selected", "selected()", (void*) &GDCharacterSelector_selected))(c23_receiver); })));
                }
                return J_X(J_X(GDInstructionOperands_variableText(this, J_F(owner->gdObject), "SelectedItemId")));
            }
            if (J_X(J_X(J_X(java_string_endsWith(function, ".ItemIcon")) || J_X(java_string_endsWith(function, ".EquippedItem"))) || J_X(java_string_endsWith(function, ".FailureReason")))) {
                J_S(((typeof(&GDInstructionOperands_collect)) java_virtual_method(this, "collect", "collect(String|ArrayList|)", (void*) &GDInstructionOperands_collect))(this, J_X(java_substring(function, 0, J_X(java_string_indexOf(function, u'.')))), J_F(this->other)));
                if (J_X(ArrayList_isEmpty(J_F(this->other)))) {
                    return "";
                }
                J_VAR(GDShopDialog*, shop, J_L((J_X(((GDGameLayer*) J_X(ArrayList_get(J_F(this->other), 0)))))->shop));
                if (J_X(java_string_endsWith(function, ".FailureReason"))) {
                    return J_X(J_X(({ void* c23_receiver = (void*) (shop); ((typeof(&GDShopDialog_failure)) java_virtual_method(c23_receiver, "failure", "failure()", (void*) &GDShopDialog_failure))(c23_receiver); })));
                }
                return J_X(J_X((J_X(java_string_endsWith(function, ".ItemIcon")) ? J_X(({ void* c23_receiver = (void*) (shop); ((typeof(&GDShopDialog_image)) java_virtual_method(c23_receiver, "image", "image(String|)", (void*) &GDShopDialog_image))(c23_receiver, J_X(((typeof(&GDInstructionOperands_text)) java_virtual_method(this, "text", "text(String|)", (void*) &GDInstructionOperands_text))(this, arg))); })) : J_X(({ void* c23_receiver = (void*) (shop); ((typeof(&GDShopDialog_equipped)) java_virtual_method(c23_receiver, "equipped", "equipped(String|)", (void*) &GDShopDialog_equipped))(c23_receiver, J_X(((typeof(&GDInstructionOperands_text)) java_virtual_method(this, "text", "text(String|)", (void*) &GDInstructionOperands_text))(this, arg))); })))));
            }
            if (J_X(J_X(java_string_equals(function, "SettingsDialog::ChoiceValue")) || J_X(java_string_equals(function, "SettingsDialog::this.gdUtil.ChoiceValue")))) {
                return J_X(J_X(({ auto jo4 = J_X(J_L(J_F(this->state)->dialogs)); ({ void* c23_receiver = (void*) (jo4); ((typeof(&GDSettingsDialog_Values_label)) java_virtual_method(c23_receiver, "label", "label(String|)", (void*) &GDSettingsDialog_Values_label))(c23_receiver, J_X(((typeof(&GDInstructionOperands_text)) java_virtual_method(this, "text", "text(String|)", (void*) &GDInstructionOperands_text))(this, arg))); }); })));
            }
            if (J_X(J_X((strstr(function, ".Swipe::") != nullptr)) && J_X(java_string_endsWith(function, "Average4Direction")))) {
                return J_X(J_X(({ void* c23_receiver = (void*) (J_L(J_F(this->state)->objectSwipe)); ((typeof(&GDInstructionState_Swipe_average)) java_virtual_method(c23_receiver, "average", "average(boolean|)", (void*) &GDInstructionState_Swipe_average))(c23_receiver, false); })));
            }
            if (J_X(J_X((strstr(function, ".Swipe::") != nullptr)) && J_X(java_string_endsWith(function, "Average8Direction")))) {
                return J_X(J_X(({ void* c23_receiver = (void*) (J_L(J_F(this->state)->objectSwipe)); ((typeof(&GDInstructionState_Swipe_average)) java_virtual_method(c23_receiver, "average", "average(boolean|)", (void*) &GDInstructionState_Swipe_average))(c23_receiver, true); })));
            }
            {
                J_VAR(const char*, c23Text3, function);
                { J_VAR0(const char*, globalTextPath); J_VAR0(const char*, source); J_VAR0(void*, values); J_VAR0(const char*, whole); J_VAR0(const char*, find); J_VAR0(const char*, replacement); J_VAR0(const char*, original); J_VAR0(const char*, clock); switch (J_X((J_X(java_string_equals(c23Text3, "")) ? 0 : J_X((J_X(java_string_equals(c23Text3, "FileSystem.DesktopPath")) ? 1 : J_X((J_X(java_string_equals(c23Text3, "FileSystem::DesktopPath")) ? 2 : J_X((J_X(java_string_equals(c23Text3, "FileSystem::this.gdUtil.DesktopPath")) ? 3 : J_X((J_X(java_string_equals(c23Text3, "FileSystem.DocumentsPath")) ? 4 : J_X((J_X(java_string_equals(c23Text3, "FileSystem::DocumentsPath")) ? 5 : J_X((J_X(java_string_equals(c23Text3, "FileSystem::this.gdUtil.DocumentsPath")) ? 6 : J_X((J_X(java_string_equals(c23Text3, "FileSystem.PathDelimiter")) ? 7 : J_X((J_X(java_string_equals(c23Text3, "FileSystem::PathDelimiter")) ? 8 : J_X((J_X(java_string_equals(c23Text3, "FileSystem::this.gdUtil.PathDelimiter")) ? 9 : J_X((J_X(java_string_equals(c23Text3, "FileSystem.UserHomePath")) ? 10 : J_X((J_X(java_string_equals(c23Text3, "FileSystem::UserHomePath")) ? 11 : J_X((J_X(java_string_equals(c23Text3, "FileSystem::this.gdUtil.UserHomePath")) ? 12 : J_X((J_X(java_string_equals(c23Text3, "FileSystem.DirectoryName")) ? 13 : J_X((J_X(java_string_equals(c23Text3, "FileSystem::DirectoryName")) ? 14 : J_X((J_X(java_string_equals(c23Text3, "FileSystem::this.gdUtil.DirectoryName")) ? 15 : J_X((J_X(java_string_equals(c23Text3, "FileSystem.ExtensionName")) ? 16 : J_X((J_X(java_string_equals(c23Text3, "FileSystem::ExtensionName")) ? 17 : J_X((J_X(java_string_equals(c23Text3, "FileSystem::this.gdUtil.ExtensionName")) ? 18 : J_X((J_X(java_string_equals(c23Text3, "LastPressedKey")) ? 19 : J_X((J_X(java_string_equals(c23Text3, "Toolbar::SelectedTool")) ? 20 : J_X((J_X(java_string_equals(c23Text3, "Toolbar::this.gdUtil.SelectedTool")) ? 21 : J_X((J_X(java_string_equals(c23Text3, "NewLine")) ? 22 : J_X((J_X(java_string_equals(c23Text3, "GetArgumentAsString")) ? 23 : J_X((J_X(java_string_equals(c23Text3, "VariableString")) ? 24 : J_X((J_X(java_string_equals(c23Text3, "GlobalVariableString")) ? 25 : J_X((J_X(java_string_equals(c23Text3, "Choose::RandomString")) ? 26 : J_X((J_X(java_string_equals(c23Text3, "Choose::this.gdUtil.RandomString")) ? 27 : J_X((J_X(java_string_equals(c23Text3, "ArrayTools::Join")) ? 28 : J_X((J_X(java_string_equals(c23Text3, "ArrayTools::this.gdUtil.Join")) ? 29 : J_X((J_X(java_string_equals(c23Text3, "StrReplaceAll")) ? 30 : J_X((J_X(java_string_equals(c23Text3, "StrReplaceOne")) ? 31 : J_X((J_X(java_string_equals(c23Text3, "SubStr")) ? 32 : J_X((J_X(java_string_equals(c23Text3, "VoiceRecognition::RetrieveStatus")) ? 33 : J_X((J_X(java_string_equals(c23Text3, "VoiceRecognition::this.gdUtil.RetrieveStatus")) ? 34 : J_X((J_X(java_string_equals(c23Text3, "VoiceRecognition::RetrieveError")) ? 35 : J_X((J_X(java_string_equals(c23Text3, "VoiceRecognition::this.gdUtil.RetrieveError")) ? 36 : J_X((J_X(java_string_equals(c23Text3, "VoiceRecognition::RetrievetResultText")) ? 37 : J_X((J_X(java_string_equals(c23Text3, "VoiceRecognition::this.gdUtil.RetrievetResultText")) ? 38 : J_X((J_X(java_string_equals(c23Text3, "Gamepads::this.gdUtil.GamepadType")) ? 39 : J_X((J_X(java_string_equals(c23Text3, "Gamepads::this.gdUtil.LastButtonString")) ? 40 : J_X((J_X(java_string_equals(c23Text3, "CommonUtils::this.gdUtil.ToLocaleString")) ? 41 : J_X((J_X(java_string_equals(c23Text3, "TimeFormatter::ClipTime")) ? 42 : J_X((J_X(java_string_equals(c23Text3, "TimeFormatter::this.gdUtil.ClipTime")) ? 43 : J_X((J_X(java_string_equals(c23Text3, "TimeFormatter::this.gdUtil.SecondsToHHMMSS000")) ? 44 : J_X((J_X(java_string_equals(c23Text3, "PlayerAuthentication::this.gdUtil.Username")) ? 45 : J_X((J_X(java_string_equals(c23Text3, "SwipeGesture::Layer")) ? 46 : J_X((J_X(java_string_equals(c23Text3, "SwipeGesture::this.gdUtil.Layer")) ? 47 : J_X((J_X(java_string_equals(c23Text3, "LargeNumberToString")) ? 48 : J_X((J_X(java_string_equals(c23Text3, "ToString")) ? 49 : J_X((J_X(java_string_equals(c23Text3, "PlayingCard::Color")) ? 50 : J_X((J_X(java_string_equals(c23Text3, "PlayingCard::this.gdUtil.Color")) ? 51 : J_X((J_X(java_string_equals(c23Text3, "ColorConversion::HslToRgb")) ? 52 : J_X((J_X(java_string_equals(c23Text3, "ColorConversion::this.gdUtil.HslToRgb")) ? 53 : J_X((J_X(java_string_equals(c23Text3, "ColorConversion::RgbMean")) ? 54 : J_X((J_X(java_string_equals(c23Text3, "ColorConversion::this.gdUtil.RgbMean")) ? 55 : -1))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))) {
                    case 0:
                        return J_X(J_X(((typeof(&GDInstructionOperands_text)) java_virtual_method(this, "text", "text(String|)", (void*) &GDInstructionOperands_text))(this, arg)));
                    case 1:
                    case 2:
                    case 3:
                        return J_X(J_X(({ void* c23_receiver = (void*) (J_X(GDDirectories_getInstance())); ((typeof(&GDDirectories_desktopPath)) java_virtual_method(c23_receiver, "desktopPath", "desktopPath()", (void*) &GDDirectories_desktopPath))(c23_receiver); })));
                    case 4:
                    case 5:
                    case 6:
                        return J_X(J_X(({ void* c23_receiver = (void*) (J_X(GDDirectories_getInstance())); ((typeof(&GDDirectories_documentsPath)) java_virtual_method(c23_receiver, "documentsPath", "documentsPath()", (void*) &GDDirectories_documentsPath))(c23_receiver); })));
                    case 7:
                    case 8:
                    case 9:
                        return J_X(J_X(java_string_of(J_X(FileSystem_PathDelimiter()))));
                    case 10:
                    case 11:
                    case 12:
                        return J_X(J_X(FileSystem_UserHomePath()));
                    case 13:
                    case 14:
                    case 15:
                        return J_X(J_X(FileSystem_DirectoryName(J_X(((typeof(&GDInstructionOperands_text)) java_virtual_method(this, "text", "text(String|)", (void*) &GDInstructionOperands_text))(this, arg)))));
                    case 16:
                    case 17:
                    case 18:
                        return J_X(J_X(FileSystem_ExtensionName(J_X(((typeof(&GDInstructionOperands_text)) java_virtual_method(this, "text", "text(String|)", (void*) &GDInstructionOperands_text))(this, arg)))));
                    case 19:
                        return J_X(J_X(({ void* c23_receiver = (void*) (J_F(this->state)); ((typeof(&GDInstructionState_lastPressedKey)) java_virtual_method(c23_receiver, "lastPressedKey", "lastPressedKey()", (void*) &GDInstructionState_lastPressedKey))(c23_receiver); })));
                    case 20:
                    case 21:
                        return J_X(J_L(J_F(this->state)->selectedTool));
                    case 22:
                        return "\n";
                    case 23:
                        return J_X(J_X(GDInstructionOperands_stringValue(J_X(HashMap_getOrDefault(J_F(this->arguments), J_X(GDInstructionOperands_unquote(arg)), "")))));
                    case 24:
                        return J_X(J_X(({ auto jo5 = J_X(J_X(GDInstructionOperands_scope(this, arg))); GDInstructionOperands_variableText(this, jo5, J_X((J_X((strstr(arg, "[") != nullptr)) ? J_X(((typeof(&GDInstructionOperands_structurePath)) java_virtual_method(this, "structurePath", "structurePath(String|)", (void*) &GDInstructionOperands_structurePath))(this, arg)) : J_X(GDInstructionOperands_path(arg))))); })));
                    case 25:
                        J_S(J_SETV(globalTextPath, J_X((J_X(J_X((strstr(arg, "][") != nullptr)) || J_X((strstr(arg, ".") != nullptr))) ? J_X(((typeof(&GDInstructionOperands_structurePath)) java_virtual_method(this, "structurePath", "structurePath(String|)", (void*) &GDInstructionOperands_structurePath))(this, arg)) : J_X(GDInstructionOperands_path(arg))))));
                        if (J_X(HashMap_containsKey(J_L(J_F(this->game)->implicitStructureStrings), globalTextPath))) {
                            return J_X(J_X(HashMap_get(J_L(J_F(this->game)->implicitStructureStrings), globalTextPath)));
                        }
                        return J_X(J_X(GDInstructionOperands_variableText(this, J_F(this->game), globalTextPath)));
                    case 26:
                    case 27:
                        return J_X(J_X(GDInstructionOperands_choose(this, arg)));
                    case 28:
                    case 29:
                        int32_t comma = J_X(J_X(GDInstructionOperands_operator(arg, ",")));
                        J_S(J_SETV(source, J_X(java_string_trim(J_X(java_substring(arg, 0, comma))))));
                        J_S(J_SETV(values, J_X(({ auto jo6 = J_X(J_X(GDInstructionOperands_scope(this, source))); ({ void* c23_receiver = (void*) (J_F(this->variables)); ((typeof(&GDInstructionVariables_get)) java_virtual_method(c23_receiver, "get", "get(Any|String|)", (void*) &GDInstructionVariables_get))(c23_receiver, jo6, J_X(GDInstructionOperands_path(source))); }); }))));
                        if (J_X(!(J_X(java_is_array_of(values, sizeof(*((const char**) nullptr))))))) {
                            return "";
                        }
                        return J_X(J_X(String_join(J_X(((typeof(&GDInstructionOperands_text)) java_virtual_method(this, "text", "text(String|)", (void*) &GDInstructionOperands_text))(this, J_X(java_substring_from(arg, comma + 1)))), ((const char**) values))));
                    case 30:
                    case 31:
                        int32_t last = J_X(J_X(GDInstructionOperands_operator(arg, ",")));
                        int32_t first = J_X(J_X(GDInstructionOperands_operator(J_X(java_substring(arg, 0, last)), ",")));
                        J_S(J_SETV(whole, J_X(((typeof(&GDInstructionOperands_text)) java_virtual_method(this, "text", "text(String|)", (void*) &GDInstructionOperands_text))(this, J_X(java_substring(arg, 0, first))))));
                        J_S(J_SETV(find, J_X(((typeof(&GDInstructionOperands_text)) java_virtual_method(this, "text", "text(String|)", (void*) &GDInstructionOperands_text))(this, J_X(java_substring(arg, first + 1, last))))));
                        J_S(J_SETV(replacement, J_X(((typeof(&GDInstructionOperands_text)) java_virtual_method(this, "text", "text(String|)", (void*) &GDInstructionOperands_text))(this, J_X(java_substring_from(arg, last + 1))))));
                        if (J_X(java_string_equals(function, "StrReplaceAll"))) {
                            return J_X(J_X(java_string_replace(whole, find, replacement)));
                        }
                        int32_t found = J_X(J_X(java_string_indexOf(whole, find)));
                        return J_X(J_X((found < 0 ? whole : J_X(java_concat(J_X(java_concat(J_X(java_substring(whole, 0, found)), replacement)), J_X(java_substring_from(whole, J_X(found + J_X(((int32_t) strlen(find)))))))))));
                    case 32:
                        int32_t end = J_X(J_X(GDInstructionOperands_operator(arg, ",")));
                        int32_t split = J_X(J_X(GDInstructionOperands_operator(J_X(java_substring(arg, 0, end)), ",")));
                        J_S(J_SETV(original, J_X(((typeof(&GDInstructionOperands_text)) java_virtual_method(this, "text", "text(String|)", (void*) &GDInstructionOperands_text))(this, J_X(java_substring(arg, 0, split))))));
                        int32_t begin = J_X(J_X(JAVA_MIN(J_X(((int32_t) strlen(original))), J_X(JAVA_MAX(0, J_X(java_double_to_int32(J_X(((typeof(&GDInstructionOperands_number)) java_virtual_method(this, "number", "number(String|)", (void*) &GDInstructionOperands_number))(this, J_X(java_substring(arg, split + 1, end)))))))))));
                        int32_t length = J_X(J_X(JAVA_MAX(0, J_X(java_double_to_int32(J_X(((typeof(&GDInstructionOperands_number)) java_virtual_method(this, "number", "number(String|)", (void*) &GDInstructionOperands_number))(this, J_X(java_substring_from(arg, end + 1)))))))));
                        return J_X(J_X(java_substring(original, begin, J_X(begin + J_X(JAVA_MIN(length, J_X(J_X(((int32_t) strlen(original))) - begin)))))));
                    case 33:
                    case 34:
                        return J_X(J_X(({ void* c23_receiver = (void*) (J_L(J_F(this->state)->voiceRecognition)); ((typeof(&GDVoiceRecognition_status)) java_virtual_method(c23_receiver, "status", "status()", (void*) &GDVoiceRecognition_status))(c23_receiver); })));
                    case 35:
                    case 36:
                        return J_X(J_X(({ void* c23_receiver = (void*) (J_L(J_F(this->state)->voiceRecognition)); ((typeof(&GDVoiceRecognition_error)) java_virtual_method(c23_receiver, "error", "error()", (void*) &GDVoiceRecognition_error))(c23_receiver); })));
                    case 37:
                    case 38:
                        return J_X(J_X(({ void* c23_receiver = (void*) (J_L(J_F(this->state)->voiceRecognition)); ((typeof(&GDVoiceRecognition_result)) java_virtual_method(c23_receiver, "result", "result()", (void*) &GDVoiceRecognition_result))(c23_receiver); })));
                    case 39:
                        return J_X(J_X(({ void* c23_receiver = (void*) (J_F(this->state)); ((typeof(&GDInstructionState_gamepadType)) java_virtual_method(c23_receiver, "gamepadType", "gamepadType(int|)", (void*) &GDInstructionState_gamepadType))(c23_receiver, J_X(java_double_to_int32(J_X(((typeof(&GDInstructionOperands_number)) java_virtual_method(this, "number", "number(String|)", (void*) &GDInstructionOperands_number))(this, arg))))); })));
                    case 40:
                        int32_t layoutComma = J_X(J_X(GDInstructionOperands_operator(arg, ",")));
                        return J_X(J_X(({ auto jo7 = J_X(J_X(java_double_to_int32(J_X(((typeof(&GDInstructionOperands_number)) java_virtual_method(this, "number", "number(String|)", (void*) &GDInstructionOperands_number))(this, J_X(java_substring(arg, 0, layoutComma))))))); ({ void* c23_receiver = (void*) (J_F(this->state)); ((typeof(&GDInstructionState_lastGamepadButton)) java_virtual_method(c23_receiver, "lastGamepadButton", "lastGamepadButton(int|String|)", (void*) &GDInstructionState_lastGamepadButton))(c23_receiver, jo7, J_X(((typeof(&GDInstructionOperands_text)) java_virtual_method(this, "text", "text(String|)", (void*) &GDInstructionOperands_text))(this, J_X(java_substring_from(arg, layoutComma + 1))))); }); })));
                    case 41:
                        return J_X(J_X(({ auto jo8 = J_X(J_X(NumberFormat_getNumberInstance())); NumberFormat_format(jo8, J_X(((typeof(&GDInstructionOperands_number)) java_virtual_method(this, "number", "number(String|)", (void*) &GDInstructionOperands_number))(this, arg))); })));
                    case 42:
                    case 43:
                        {
                            int64_t seconds = J_X(J_X(JAVA_MAX(0LL, J_X(JAVA_ROUND(J_X(((typeof(&GDInstructionOperands_number)) java_virtual_method(this, "number", "number(String|)", (void*) &GDInstructionOperands_number))(this, arg)))))));
                            J_VAR(const char*, partial, J_X(({ auto jo9 = J_X(J_X(java_concat(J_X(GDInstructionOperands_digits(this, seconds / 60LL % 60LL, 2)), ":"))); java_concat(jo9, J_X(GDInstructionOperands_digits(this, seconds % 60LL, 2))); })));
                            return J_X(J_X((seconds < 3600LL ? partial : J_X(java_concat(J_X(java_concat(J_X(GDInstructionOperands_digits(this, seconds / 3600LL, 2)), ":")), partial)))));
                        }
                    case 44:
                        int64_t millis = J_X(J_X(java_math_floorMod(J_X(java_double_to_int64((J_X(J_X(((typeof(&GDInstructionOperands_number)) java_virtual_method(this, "number", "number(String|)", (void*) &GDInstructionOperands_number))(this, arg)) * 1000.0)))), 86400000LL)));
                        J_S(J_SETV(clock, J_X(({ auto jo10 = J_X(J_X(java_concat(J_X(({ auto jo11 = J_X(J_X(java_concat(J_X(({ auto jo12 = J_X(J_X(java_concat(J_X(GDInstructionOperands_digits(this, millis / 3600000LL, 2)), ":"))); java_concat(jo12, J_X(GDInstructionOperands_digits(this, millis / 60000LL % 60LL, 2))); })), ":"))); java_concat(jo11, J_X(GDInstructionOperands_digits(this, millis / 1000LL % 60LL, 2))); })), "."))); java_concat(jo10, J_X(GDInstructionOperands_digits(this, millis % 1000LL, 3))); }))));
                        return J_X(J_X((millis < 3600000LL ? J_X(java_substring_from(clock, 3)) : clock)));
                    case 45:
                        return "";
                    case 46:
                    case 47:
                        return J_X(J_L(J_L(J_F(this->state)->swipe)->layer));
                    case 48:
                    case 49:
                        return J_X(J_X(GDInstructionOperands_stringValue(J_X(JAVA_BOX(J_X(((typeof(&GDInstructionOperands_number)) java_virtual_method(this, "number", "number(String|)", (void*) &GDInstructionOperands_number))(this, arg)))))));
                    case 50:
                    case 51:
                        return J_X(J_X(GDInstructionOperands_cardColor(J_X(((typeof(&GDInstructionOperands_number)) java_virtual_method(this, "number", "number(String|)", (void*) &GDInstructionOperands_number))(this, arg)))));
                    case 52:
                    case 53:
                        return J_X(J_X(GDInstructionOperands_hslToRgb(this, arg)));
                    case 54:
                    case 55:
                        return J_X(J_X(GDInstructionOperands_rgbMean(this, arg)));
                    default:
                        if (J_X(J_X(java_string_endsWith(function, ".VariableString")) && J_X(({ auto jo13 = J_X(J_F(this->selected)); (bool) (jo13 < J_X(ArrayList_size(J_F(this->selection)))); })))) {
                            J_VAR(GDObject*, anyType, J_L((J_X(((GDGameLayer*) J_X(ArrayList_get(J_F(this->selection), J_F(this->selected))))))->gdObject));
                            if (J_X(java_string_equals(function, J_X(java_concat(J_F(anyType->name), ".VariableString"))))) {
                                return J_X(J_X(GDInstructionOperands_variableText(this, anyType, J_X(GDInstructionOperands_path(arg)))));
                            }
                        }
                        if (J_X(java_string_endsWith(function, ".AnimationName"))) {
                            J_S(((typeof(&GDInstructionOperands_collect)) java_virtual_method(this, "collect", "collect(String|ArrayList|)", (void*) &GDInstructionOperands_collect))(this, J_X(java_substring(function, 0, J_X(J_X(((int32_t) strlen(function))) - J_X(((int32_t) strlen(".AnimationName")))))), J_F(this->other)));
                            if (J_X(ArrayList_isEmpty(J_F(this->other)))) {
                                return "";
                            }
                            J_VAR(GDObject*, anyType, J_L(J_X(((typeof(&GDInstructionOperands_sourceLayer)) java_virtual_method(this, "sourceLayer", "sourceLayer(ArrayList|)", (void*) &GDInstructionOperands_sourceLayer))(this, J_F(this->other)))->gdObject));
                            return J_X(J_X(({ void* c23_receiver = (void*) (anyType); ((typeof(&GDObject_getAnimationFromIndex)) java_virtual_method(c23_receiver, "getAnimationFromIndex", "getAnimationFromIndex(int|)", (void*) &GDObject_getAnimationFromIndex))(c23_receiver, J_F(anyType->animation)); })));
                        }
                        if (J_X(java_string_endsWith(function, ".ObjectName"))) {
                            J_S(((typeof(&GDInstructionOperands_collect)) java_virtual_method(this, "collect", "collect(String|ArrayList|)", (void*) &GDInstructionOperands_collect))(this, J_X(java_substring(function, 0, J_X(J_X(((int32_t) strlen(function))) - J_X(((int32_t) strlen(".ObjectName")))))), J_F(this->other)));
                            return J_X(J_X((J_X(ArrayList_isEmpty(J_F(this->other))) ? "" : J_L(J_L((J_X(((GDGameLayer*) J_X(ArrayList_get(J_F(this->other), 0)))))->gdObject)->name))));
                        }
                        if (J_X(java_string_endsWith(function, ".String"))) {
                            J_S(((typeof(&GDInstructionOperands_collect)) java_virtual_method(this, "collect", "collect(String|ArrayList|)", (void*) &GDInstructionOperands_collect))(this, J_X(java_substring(function, 0, J_X(J_X(((int32_t) strlen(function))) - J_X(((int32_t) strlen(".String")))))), J_F(this->other)));
                            return J_X(J_X((J_X(ArrayList_isEmpty(J_F(this->other))) ? "" : J_X(JAVA_CALL(J_X(ArrayList_get(J_F(this->other), 0)), Text)))));
                        }
                        if (J_X(java_string_endsWith(function, "GDGameLayer.Text"))) {
                            J_S(((typeof(&GDInstructionOperands_collect)) java_virtual_method(this, "collect", "collect(String|ArrayList|)", (void*) &GDInstructionOperands_collect))(this, J_X(java_substring(function, 0, J_X(J_X(((int32_t) strlen(function))) - J_X(((int32_t) strlen("GDGameLayer.Text")))))), J_F(this->other)));
                            return J_X(J_X((J_X(ArrayList_isEmpty(J_F(this->other))) ? "" : J_X(({ void* c23_receiver = (void*) (J_X(((typeof(&GDInstructionOperands_sourceLayer)) java_virtual_method(this, "sourceLayer", "sourceLayer(ArrayList|)", (void*) &GDInstructionOperands_sourceLayer))(this, J_F(this->other)))); ((typeof(&GDGameLayer_Text)) java_virtual_method(c23_receiver, "Text", "Text()", (void*) &GDGameLayer_Text))(c23_receiver); })))));
                        }
                        if (J_X(java_string_endsWith(function, ".VariableString"))) {
                            return J_X(J_X(GDInstructionOperands_objectText(this, J_X(java_substring(function, 0, J_X(java_string_indexOf(function, u'.')))), arg)));
                        }
                        if (J_X(J_X(java_string_endsWith(function, ".Animation::Name")) || J_X(java_string_endsWith(function, ".Animation::this.gdUtil.Name")))) {
                            J_S(((typeof(&GDInstructionOperands_collect)) java_virtual_method(this, "collect", "collect(String|ArrayList|)", (void*) &GDInstructionOperands_collect))(this, J_X(java_substring(function, 0, J_X(java_string_indexOf(function, u'.')))), J_F(this->other)));
                            if (J_X(ArrayList_isEmpty(J_F(this->other)))) {
                                return "";
                            }
                            J_VAR(GDObject*, animated, J_L(J_X(((typeof(&GDInstructionOperands_sourceLayer)) java_virtual_method(this, "sourceLayer", "sourceLayer(ArrayList|)", (void*) &GDInstructionOperands_sourceLayer))(this, J_F(this->other)))->gdObject));
                            return J_X(J_X(({ void* c23_receiver = (void*) (animated); ((typeof(&GDObject_getAnimationFromIndex)) java_virtual_method(c23_receiver, "getAnimationFromIndex", "getAnimationFromIndex(int|)", (void*) &GDObject_getAnimationFromIndex))(c23_receiver, J_F(animated->animation)); })));
                        }
                        if (J_X(java_string_endsWith(function, ".AnimationName"))) {
                            J_S(((typeof(&GDInstructionOperands_collect)) java_virtual_method(this, "collect", "collect(String|ArrayList|)", (void*) &GDInstructionOperands_collect))(this, J_X(java_substring(function, 0, J_X(J_X(((int32_t) strlen(function))) - J_X(((int32_t) strlen(".AnimationName")))))), J_F(this->other)));
                            if (J_X(ArrayList_isEmpty(J_F(this->other)))) {
                                return "";
                            }
                            J_VAR(GDObject*, anyType, J_L(J_X(((typeof(&GDInstructionOperands_sourceLayer)) java_virtual_method(this, "sourceLayer", "sourceLayer(ArrayList|)", (void*) &GDInstructionOperands_sourceLayer))(this, J_F(this->other)))->gdObject));
                            return J_X(J_X(({ void* c23_receiver = (void*) (anyType); ((typeof(&GDObject_getAnimationFromIndex)) java_virtual_method(c23_receiver, "getAnimationFromIndex", "getAnimationFromIndex(int|)", (void*) &GDObject_getAnimationFromIndex))(c23_receiver, J_F(anyType->animation)); })));
                        }
                        if (J_X(java_string_endsWith(function, ".ObjectName"))) {
                            if (J_X(!J_X(((J_L(J_F(this->state)->clickedObject))[0] == '\0')))) {
                                return J_X(J_L(J_F(this->state)->clickedObject));
                            }
                            J_S(((typeof(&GDInstructionOperands_collect)) java_virtual_method(this, "collect", "collect(String|ArrayList|)", (void*) &GDInstructionOperands_collect))(this, J_X(java_substring(function, 0, J_X(J_X(((int32_t) strlen(function))) - 11))), J_F(this->other)));
                            return J_X(J_X((J_X(ArrayList_isEmpty(J_F(this->other))) ? "" : J_L(J_L((J_X(((GDGameLayer*) J_X(ArrayList_get(J_F(this->other), 0)))))->gdObject)->name))));
                        }
                        if (J_X(java_string_endsWith(function, ".Layer"))) {
                            J_VAR(const char*, name, J_X(java_substring(function, 0, J_X(J_X(((int32_t) strlen(function))) - 6))));
                            if (J_X(java_instanceof(J_X(HashMap_get(J_F(this->arguments), name)), "GDGameLayer"))) {
                                return J_X(J_L(J_L((J_X(((GDGameLayer*) J_X(HashMap_get(J_F(this->arguments), name)))))->gdObject)->gdLayerName));
                            }
                            if (J_X(J_X(({ auto jo14 = J_X(J_F(this->selected)); (bool) (jo14 < J_X(ArrayList_size(J_F(this->selection)))); })) && J_X(java_string_equals(name, J_L(J_L((J_X(((GDGameLayer*) J_X(ArrayList_get(J_F(this->selection), J_F(this->selected))))))->gdObject)->name))))) {
                                return J_X(J_L(J_L((J_X(((GDGameLayer*) J_X(ArrayList_get(J_F(this->selection), J_F(this->selected))))))->gdObject)->gdLayerName));
                            }
                            J_S(((typeof(&GDInstructionOperands_collect)) java_virtual_method(this, "collect", "collect(String|ArrayList|)", (void*) &GDInstructionOperands_collect))(this, name, J_F(this->other)));
                            return J_X(J_X((J_X(ArrayList_isEmpty(J_F(this->other))) ? "" : J_L(J_L((J_X(((GDGameLayer*) J_X(ArrayList_get(J_F(this->other), 0)))))->gdObject)->gdLayerName))));
                        }
                        return J_X(J_X(GDInstructionOperands_stringValue(J_X(JAVA_BOX(J_X(((typeof(&GDInstructionOperands_number)) java_virtual_method(this, "number", "number(String|)", (void*) &GDInstructionOperands_number))(this, expression)))))));
                } }
            }
        }
        if (J_X(HashMap_containsKey(J_L(J_F(this->state)->eventNumbers), expression))) {
            return J_X(J_X(GDInstructionOperands_stringValue(J_X(JAVA_BOX(J_X(HashMap_get(J_L(J_F(this->state)->eventNumbers), expression)))))));
        }
        if (J_X(HashMap_containsKey(J_F(this->arguments), expression))) {
            return J_X(J_X(GDInstructionOperands_stringValue(J_X(HashMap_get(J_F(this->arguments), expression)))));
        }
        J_VAR(const char*, name, J_X(GDInstructionOperands_path(expression)));
        int32_t separator = J_X(J_X(java_string_indexOf(expression, u'.')));
        if (J_X(J_X(J_X(separator > 0 && J_X(!J_X(java_string_startsWith(expression, "this.")))) && J_X(!J_X(java_string_startsWith(expression, "globals.")))) && J_X(!J_X(java_string_startsWith(expression, "gameGlobals."))))) {
            J_S(((typeof(&GDInstructionOperands_collect)) java_virtual_method(this, "collect", "collect(String|ArrayList|)", (void*) &GDInstructionOperands_collect))(this, J_X(java_substring(expression, 0, separator)), J_F(this->other)));
            if (J_X(!J_X(ArrayList_isEmpty(J_F(this->other))))) {
                J_VAR(GDObject*, data, J_L(J_X(((typeof(&GDInstructionOperands_sourceLayer)) java_virtual_method(this, "sourceLayer", "sourceLayer(ArrayList|)", (void*) &GDInstructionOperands_sourceLayer))(this, J_F(this->other)))->gdObject));
                J_VAR(const char*, property, J_X(java_substring_from(expression, separator + 1)));
                int32_t arrayStart = J_X(J_X(java_string_indexOf(property, u'[')));
                if (J_X(J_X(arrayStart > 0 && J_X(java_string_endsWith(property, "]"))) && J_X(({ void* c23_receiver = (void*) (J_F(this->variables)); ((typeof(&GDInstructionVariables_has)) java_virtual_method(c23_receiver, "has", "has(Any|String|)", (void*) &GDInstructionVariables_has))(c23_receiver, data, J_X(java_substring(property, 0, arrayStart))); })))) {
                    return J_X(J_X(GDInstructionOperands_variableText(this, data, property)));
                }
                if (J_X(({ void* c23_receiver = (void*) (J_F(this->variables)); ((typeof(&GDInstructionVariables_has)) java_virtual_method(c23_receiver, "has", "has(Any|String|)", (void*) &GDInstructionVariables_has))(c23_receiver, data, property); }))) {
                    return J_X(J_X(GDInstructionOperands_variableText(this, data, property)));
                }
            }
        }
        int32_t bracket = J_X(J_X(java_string_indexOf(name, u'[')));
        if (J_X(J_X(bracket > 0 && J_X(java_string_endsWith(name, "]"))) && J_X(({ void* c23_receiver = (void*) (J_F(this->variables)); ((typeof(&GDInstructionVariables_has)) java_virtual_method(c23_receiver, "has", "has(Any|String|)", (void*) &GDInstructionVariables_has))(c23_receiver, J_X(((typeof(&GDInstructionOperands_owner)) java_virtual_method(this, "owner", "owner(String|)", (void*) &GDInstructionOperands_owner))(this, name)), J_X(java_substring(name, 0, bracket))); })))) {
            return J_X(J_X(GDInstructionOperands_variableText(this, J_X(((typeof(&GDInstructionOperands_owner)) java_virtual_method(this, "owner", "owner(String|)", (void*) &GDInstructionOperands_owner))(this, name)), name)));
        }
        int32_t close = J_X(J_X(java_string_indexOf(name, "].", bracket + 1)));
        if (bracket > 0 && close > bracket) {
            int32_t index = J_X(J_X(java_double_to_int32(J_X(((typeof(&GDInstructionOperands_number)) java_virtual_method(this, "number", "number(String|)", (void*) &GDInstructionOperands_number))(this, J_X(java_substring(name, bracket + 1, close)))))));
            J_VAR(const char*, field, J_X(java_concat(J_X(java_concat(J_X(java_substring(name, 0, bracket + 1)), java_string_of(index))), J_X(java_substring_from(name, close)))));
            if (J_X(HashMap_containsKey(J_L(J_F(this->state)->structureStrings), field))) {
                return J_X(J_X(HashMap_get(J_L(J_F(this->state)->structureStrings), field)));
            }
            J_VAR(const char*, childPath, J_X(((typeof(&GDInstructionOperands_structurePath)) java_virtual_method(this, "structurePath", "structurePath(String|)", (void*) &GDInstructionOperands_structurePath))(this, field)));
            J_VAR(void*, childOwner, J_X(GDInstructionOperands_scope(this, expression)));
            if (J_X(({ void* c23_receiver = (void*) (J_F(this->variables)); ((typeof(&GDInstructionVariables_has)) java_virtual_method(c23_receiver, "has", "has(Any|String|)", (void*) &GDInstructionVariables_has))(c23_receiver, childOwner, childPath); }))) {
                return J_X(J_X(GDInstructionOperands_variableText(this, childOwner, childPath)));
            }
        }
        J_VAR(void*, scope, J_X(GDInstructionOperands_scope(this, expression)));
        if (J_X(({ void* c23_receiver = (void*) (J_F(this->variables)); ((typeof(&GDInstructionVariables_has)) java_virtual_method(c23_receiver, "has", "has(Any|String|)", (void*) &GDInstructionVariables_has))(c23_receiver, scope, name); }))) {
            return J_X(J_X(GDInstructionOperands_variableText(this, scope, name)));
        }
        int32_t field = J_X(J_X(java_string_indexOf(expression, u'.')));
        if (J_X(field > 0 && J_X(Character_isJavaIdentifierStart(J_X(java_string_charAt(expression, 0)))))) {
            return J_X(J_X(GDInstructionOperands_objectText(this, J_X(java_substring(expression, 0, field)), J_X(java_substring_from(expression, field + 1)))));
        }
        return J_X(expression);
}


// throws Exception
double GDInstructionOperands_numericVariable(GDInstructionOperands* this, void* scope, const char* path) {
        if (J_X(J_X(scope == J_F(this->scene)) && J_X(HashMap_containsKey(J_L(J_F(this->state)->sliderNumbers), path)))) {
            return J_X(J_X(((double) java_unbox_double_nullable(J_X(HashMap_get(J_L(J_F(this->state)->sliderNumbers), path))))));
        }
        if (J_X(!J_X(({ void* c23_receiver = (void*) (J_F(this->variables)); ((typeof(&GDInstructionVariables_has)) java_virtual_method(c23_receiver, "has", "has(Any|String|)", (void*) &GDInstructionVariables_has))(c23_receiver, scope, path); })))) {
            return 0.0;
        }
        J_VAR(void*, value, J_X(({ void* c23_receiver = (void*) (J_F(this->variables)); ((typeof(&GDInstructionVariables_get)) java_virtual_method(c23_receiver, "get", "get(Any|String|)", (void*) &GDInstructionVariables_get))(c23_receiver, scope, path); })));
        if (J_X(java_instanceof(value, "Number"))) {
            return J_X(J_X(Number_doubleValue((((Number*) value)))));
        }
        if (J_X(java_instanceof(value, "Boolean"))) {
            return J_X(((double) (J_X((J_X(Boolean_equals(true, value)) ? 1 : 0)))));
        }
        J_VAR(const char*, literal, J_X(java_string_trim(J_X(java_to_string(value)))));
        if (J_X((literal[0] == '\0'))) {
            return 0.0;
        }
        return J_X(J_X(java_parse_double(literal)));
}


// throws Exception
double GDInstructionOperands_behaviorValue(GDInstructionOperands* this, GDGameLayer* layer, const char* function, const char* argument) {
        J_VAR(const char*, method, J_X(java_string_replace(function, "::this.gdUtil.", "::")));
        if (J_X((strstr(method, ".PlayingCard::") != nullptr))) {
            return J_X(J_X(GDInstructionOperands_cardNumber(J_X(((typeof(&GDInstructionOperands_cardId)) java_virtual_method(this, "cardId", "cardId(GDGameLayer|String|)", (void*) &GDInstructionOperands_cardId))(this, layer, "PlayingCard")), J_X(java_substring_from(method, J_X(J_X(java_string_lastIndexOf(method, "::")) + 2))))));
        }
        if (J_X(java_string_endsWith(method, "::AimingAngle"))) {
            return J_X(J_X(({ void* c23_receiver = (void*) (J_X(({ void* c23_receiver = (void*) (J_F(layer->gdObject)); ((typeof(&GDObject_turret)) java_virtual_method(c23_receiver, "turret", "turret(String|)", (void*) &GDObject_turret))(c23_receiver, J_X(java_substring(method, J_X(J_X(java_string_indexOf(method, u'.')) + 1), J_X(java_string_indexOf(method, "::"))))); }))); ((typeof(&GDTurret_angle)) java_virtual_method(c23_receiver, "angle", "angle()", (void*) &GDTurret_angle))(c23_receiver); })));
        }
        if (J_X(J_X(java_string_endsWith(method, ".PathPainter::IntersectionX")) || J_X(java_string_endsWith(method, ".PathPainter::IntersectionY")))) {
            if (J_X(WeakHashMap_containsKey(J_L(J_F(this->state)->fieldPaths), layer))) {
                J_VAR(GDFieldPath*, path, J_X(WeakHashMap_get(J_L(J_F(this->state)->fieldPaths), layer)));
                return J_X(J_X((J_X(java_string_endsWith(method, "IntersectionX")) ? J_F(path->hitX) : J_F(path->hitY))));
            }
            J_VAR(const char*, field, J_X(java_concat("__behavior.PathPainter.MarchingSquare", J_X(java_substring_from(method, J_X(J_X(java_string_indexOf(method, "::")) + 2))))));
            if (J_X(({ void* c23_receiver = (void*) (J_F(this->variables)); ((typeof(&GDInstructionVariables_has)) java_virtual_method(c23_receiver, "has", "has(Any|String|)", (void*) &GDInstructionVariables_has))(c23_receiver, J_F(layer->gdObject), field); }))) {
                return J_X(J_X(((typeof(&GDInstructionOperands_numericVariable)) java_virtual_method(this, "numericVariable", "numericVariable(Any|String|)", (void*) &GDInstructionOperands_numericVariable))(this, J_F(layer->gdObject), field)));
            }
        }
        java_throw(J_X(java_exception_new("IllegalArgumentException", J_X(java_concat("Unknown behavior expression ", function)))));
}


// throws Exception
static double GDInstructionOperands_groupCenter(GDInstructionOperands* this, const char* group, bool horizontal) {
        J_VAR(ArrayList*, layers, J_X(ArrayList_new()));
        J_S(((typeof(&GDInstructionOperands_collect)) java_virtual_method(this, "collect", "collect(String|ArrayList|)", (void*) &GDInstructionOperands_collect))(this, J_X(java_string_trim(group)), layers));
        double min = J_X(J_X((Double_staticInit(), Double_POSITIVE_INFINITY)));
        double max = J_X(J_X((Double_staticInit(), Double_NEGATIVE_INFINITY)));
        {
            J_VAR(void*, java_iterable_7, (void*) (layers));
            J_VAR(void*, java_iterator_7, java_is_array(java_iterable_7) ? nullptr : java_iterator_of(java_iterable_7));
            const int32_t java_length_7 = java_iterator_7 == nullptr ? java_array_length(java_iterable_7) : 0;
            for (int32_t java_index_7 = 0; java_iterator_7 == nullptr ? java_index_7 < java_length_7 : java_iterator_hasNext(java_iterator_7); java_index_7++) {
                J_VAR(GDGameLayer*, layer, java_iterator_7 == nullptr ? J_F(((GDGameLayer**) java_iterable_7)[java_index_7]) : (GDGameLayer*) java_iterator_next(java_iterator_7));
            if (J_X(({ void* c23_receiver = (void*) (layer); ((typeof(&GDGameLayer_isDestroyed)) java_virtual_method(c23_receiver, "isDestroyed", "isDestroyed()", (void*) &GDGameLayer_isDestroyed))(c23_receiver); }))) {
                continue;
            }
            J_S(min = J_X(JAVA_MIN(min, J_X(GDInstructionOperands_property(J_F(layer->gdObject), (horizontal ? "BoundingBoxLeft" : "BoundingBoxTop"))))));
            J_S(max = J_X(JAVA_MAX(max, J_X(GDInstructionOperands_property(J_F(layer->gdObject), (horizontal ? "BoundingBoxRight" : "BoundingBoxBottom"))))));
            }
        }
        return (min <= max ? (min + max) * 0.5 : 0);
}


// throws Exception
static double GDInstructionOperands_betweenPositions(GDInstructionOperands* this, const char* coordinates, bool distance) {
        int32_t third = J_X(J_X(GDInstructionOperands_operator(coordinates, ",")));
        int32_t second = J_X(J_X(GDInstructionOperands_operator(J_X(java_substring(coordinates, 0, third)), ",")));
        int32_t first = J_X(J_X(GDInstructionOperands_operator(J_X(java_substring(coordinates, 0, second)), ",")));
        double x1 = J_X(J_X(((typeof(&GDInstructionOperands_number)) java_virtual_method(this, "number", "number(String|)", (void*) &GDInstructionOperands_number))(this, J_X(java_substring(coordinates, 0, first)))));
        double y1 = J_X(J_X(((typeof(&GDInstructionOperands_number)) java_virtual_method(this, "number", "number(String|)", (void*) &GDInstructionOperands_number))(this, J_X(java_substring(coordinates, first + 1, second)))));
        double x2 = J_X(J_X(((typeof(&GDInstructionOperands_number)) java_virtual_method(this, "number", "number(String|)", (void*) &GDInstructionOperands_number))(this, J_X(java_substring(coordinates, second + 1, third)))));
        double y2 = J_X(J_X(((typeof(&GDInstructionOperands_number)) java_virtual_method(this, "number", "number(String|)", (void*) &GDInstructionOperands_number))(this, J_X(java_substring_from(coordinates, third + 1)))));
        if (distance) {
            return J_X(J_X(hypot(x2 - x1, y2 - y1)));
        }
        return J_X(J_X(((J_X(atan2(y2 - y1, x2 - x1))) * 180.0 / 3.14159265358979323846)));
}


// throws Exception
double GDInstructionOperands_number(GDInstructionOperands* this, const char* value) {
        J_VAR(const char*, expression, J_X(GDInstructionOperands_term(value)));
        if (J_X((expression[0] == '\0'))) {
            return 0.0;
        }
        if (J_X(J_X(java_string_equals(expression, "gameTickTimeDelayHelper.startTime")) || J_X(java_string_equals(expression, "this.gameTickTimeDelayHelper.startTime")))) {
            return J_X(((double) J_L(J_L(J_F(this->util)->globalsGameTickTimeDelayHelper)->startTime)));
        }
        { JAVA_TRY_BEGIN(jtry1); if (setjmp(jtry1.jumpBuffer) == 0) {
            return J_X(J_X(java_parse_double(expression)));
        } else if (java_catches(&jtry1, "NumberFormatException")) { JAVA_CATCH_BEGIN(notLiteral, jtry1);
        } else { java_throw_exception(jtry1.exception); } }
        int32_t split = J_X(J_X(GDInstructionOperands_operator(expression, "+-")));
        if (split < 0) {
            J_S(split = J_X(GDInstructionOperands_operator(expression, "*/")));
        }
        if (split > 0) {
            double left = J_X(J_X(((typeof(&GDInstructionOperands_number)) java_virtual_method(this, "number", "number(String|)", (void*) &GDInstructionOperands_number))(this, J_X(java_substring(expression, 0, split)))));
            double right = J_X(J_X(((typeof(&GDInstructionOperands_number)) java_virtual_method(this, "number", "number(String|)", (void*) &GDInstructionOperands_number))(this, J_X(java_substring_from(expression, split + 1)))));
            switch (J_X(java_string_charAt(expression, split))) {
                case u'+':
                    return left + right;
                case u'-':
                    return left - right;
                case u'*':
                    return left * right;
                default:
                    return left / right;
            }
        }
        if (J_X(java_string_startsWith(expression, "-"))) {
            return J_X(J_X(-J_X(((typeof(&GDInstructionOperands_number)) java_virtual_method(this, "number", "number(String|)", (void*) &GDInstructionOperands_number))(this, J_X(java_substring_from(expression, 1))))));
        }
        int32_t open = J_X(J_X(java_string_indexOf(expression, u'(')));
        if (J_X(open >= 0 && J_X(java_string_endsWith(expression, ")")))) {
            J_VAR(const char*, function, J_X(java_substring(expression, 0, open)));
            J_VAR(const char*, arg, J_X(java_substring(expression, open + 1, J_X(J_X(((int32_t) strlen(expression))) - 1))));
            if (J_X((strstr(function, ".Swipe::") != nullptr))) {
                return J_X(J_X(({ void* c23_receiver = (void*) (J_L(J_F(this->state)->objectSwipe)); ((typeof(&GDInstructionState_Swipe_measure)) java_virtual_method(c23_receiver, "measure", "measure(String|)", (void*) &GDInstructionState_Swipe_measure))(c23_receiver, function); })));
            }
            if (J_X(java_string_startsWith(function, "SwipeGesture::"))) {
                return J_X(J_X(({ void* c23_receiver = (void*) (J_L(J_F(this->state)->swipe)); ((typeof(&GDInstructionState_Swipe_value)) java_virtual_method(c23_receiver, "value", "value(String|long|)", (void*) &GDInstructionState_Swipe_value))(c23_receiver, function, J_X(({ void* c23_receiver = (void*) (J_F(this->state)); ((typeof(&GDInstructionState_sceneTime)) java_virtual_method(c23_receiver, "sceneTime", "sceneTime()", (void*) &GDInstructionState_sceneTime))(c23_receiver); }))); })));
            }
            {
                J_VAR(const char*, c23Text2, function);
                { J_VAR0(const char*, mouseLayerX); J_VAR0(const char*, mouseLayerY); J_VAR0(const char*, idExpression); J_VAR0(const char*, axis); J_VAR0(GDGlobals_Channel*, music); J_VAR0(const char*, sourceName); J_VAR0(void*, items); J_VAR0(const char*, inventoryName); J_VAR0(const char*, itemName); switch (J_X((J_X(java_string_equals(c23Text2, "Gamepads::GamepadCount")) ? 0 : J_X((J_X(java_string_equals(c23Text2, "Gamepads::this.gdUtil.GamepadCount")) ? 1 : J_X((J_X(java_string_equals(c23Text2, "SpriteMultitouchJoystick::StickAngle")) ? 2 : J_X((J_X(java_string_equals(c23Text2, "SpriteMultitouchJoystick::this.gdUtil.StickAngle")) ? 3 : J_X((J_X(java_string_equals(c23Text2, "SpriteMultitouchJoystick::StickForce")) ? 4 : J_X((J_X(java_string_equals(c23Text2, "SpriteMultitouchJoystick::this.gdUtil.StickForce")) ? 5 : J_X((J_X(java_string_equals(c23Text2, "Gamepads::StickAngle")) ? 6 : J_X((J_X(java_string_equals(c23Text2, "Gamepads::this.gdUtil.StickAngle")) ? 7 : J_X((J_X(java_string_equals(c23Text2, "Gamepads::StickForce")) ? 8 : J_X((J_X(java_string_equals(c23Text2, "Gamepads::this.gdUtil.StickForce")) ? 9 : J_X((J_X(java_string_equals(c23Text2, "Gamepads::LastButtonID")) ? 10 : J_X((J_X(java_string_equals(c23Text2, "Gamepads::this.gdUtil.LastButtonID")) ? 11 : J_X((J_X(java_string_equals(c23Text2, "Gamepads::AxisValue")) ? 12 : J_X((J_X(java_string_equals(c23Text2, "Gamepads::this.gdUtil.AxisValue")) ? 13 : J_X((J_X(java_string_equals(c23Text2, "SettingsDialog::NumberValue")) ? 14 : J_X((J_X(java_string_equals(c23Text2, "SettingsDialog::this.gdUtil.NumberValue")) ? 15 : J_X((J_X(java_string_equals(c23Text2, "StrFind")) ? 16 : J_X((J_X(java_string_equals(c23Text2, "StrLength")) ? 17 : J_X((J_X(java_string_equals(c23Text2, "DistanceBetweenPositions")) ? 18 : J_X((J_X(java_string_equals(c23Text2, "DeviceSensors::OrientationAlpha")) ? 19 : J_X((J_X(java_string_equals(c23Text2, "DeviceSensors::this.gdUtil.OrientationAlpha")) ? 20 : J_X((J_X(java_string_equals(c23Text2, "DeviceSensors::OrientationBeta")) ? 21 : J_X((J_X(java_string_equals(c23Text2, "DeviceSensors::this.gdUtil.OrientationBeta")) ? 22 : J_X((J_X(java_string_equals(c23Text2, "DeviceSensors::OrientationGamma")) ? 23 : J_X((J_X(java_string_equals(c23Text2, "DeviceSensors::this.gdUtil.OrientationGamma")) ? 24 : J_X((J_X(java_string_equals(c23Text2, "SaveState::TimeSinceLastSave")) ? 25 : J_X((J_X(java_string_equals(c23Text2, "SaveState::this.gdUtil.TimeSinceLastSave")) ? 26 : J_X((J_X(java_string_equals(c23Text2, "SaveState::TimeSinceLastLoad")) ? 27 : J_X((J_X(java_string_equals(c23Text2, "SaveState::this.gdUtil.TimeSinceLastLoad")) ? 28 : J_X((J_X(java_string_equals(c23Text2, "ToRad")) ? 29 : J_X((J_X(java_string_equals(c23Text2, "ToDeg")) ? 30 : J_X((J_X(java_string_equals(c23Text2, "cos")) ? 31 : J_X((J_X(java_string_equals(c23Text2, "sign")) ? 32 : J_X((J_X(java_string_equals(c23Text2, "sin")) ? 33 : J_X((J_X(java_string_equals(c23Text2, "atan2")) ? 34 : J_X((J_X(java_string_equals(c23Text2, "AngleBetweenPositions")) ? 35 : J_X((J_X(java_string_equals(c23Text2, "FindCenterOfObjects::CenterOfObjectsX")) ? 36 : J_X((J_X(java_string_equals(c23Text2, "FindCenterOfObjects::this.gdUtil.CenterOfObjectsX")) ? 37 : J_X((J_X(java_string_equals(c23Text2, "FindCenterOfObjects::CenterOfObjectsY")) ? 38 : J_X((J_X(java_string_equals(c23Text2, "FindCenterOfObjects::this.gdUtil.CenterOfObjectsY")) ? 39 : J_X((J_X(java_string_equals(c23Text2, "DungeonGenerator::RoomID")) ? 40 : J_X((J_X(java_string_equals(c23Text2, "DungeonGenerator::this.gdUtil.RoomID")) ? 41 : J_X((J_X(java_string_equals(c23Text2, "DungeonGenerator::NeighborCount")) ? 42 : J_X((J_X(java_string_equals(c23Text2, "DungeonGenerator::this.gdUtil.NeighborCount")) ? 43 : J_X((J_X(java_string_equals(c23Text2, "MinesweeperFunctions::NeighborCount")) ? 44 : J_X((J_X(java_string_equals(c23Text2, "MinesweeperFunctions::this.gdUtil.NeighborCount")) ? 45 : J_X((J_X(java_string_equals(c23Text2, "Count")) ? 46 : J_X((J_X(java_string_equals(c23Text2, "")) ? 47 : J_X((J_X(java_string_equals(c23Text2, "Variable")) ? 48 : J_X((J_X(java_string_equals(c23Text2, "VariableNumber")) ? 49 : J_X((J_X(java_string_equals(c23Text2, "GlobalVariable")) ? 50 : J_X((J_X(java_string_equals(c23Text2, "GetArgumentAsNumber")) ? 51 : J_X((J_X(java_string_equals(c23Text2, "SceneWindowWidth")) ? 52 : J_X((J_X(java_string_equals(c23Text2, "CameraWidth")) ? 53 : J_X((J_X(java_string_equals(c23Text2, "ScreenHeight")) ? 54 : J_X((J_X(java_string_equals(c23Text2, "SceneWindowHeight")) ? 55 : J_X((J_X(java_string_equals(c23Text2, "CameraHeight")) ? 56 : J_X((J_X(java_string_equals(c23Text2, "MouseX")) ? 57 : J_X((J_X(java_string_equals(c23Text2, "CursorX")) ? 58 : J_X((J_X(java_string_equals(c23Text2, "MouseY")) ? 59 : J_X((J_X(java_string_equals(c23Text2, "CursorY")) ? 60 : J_X((J_X(java_string_equals(c23Text2, "min")) ? 61 : J_X((J_X(java_string_equals(c23Text2, "max")) ? 62 : J_X((J_X(java_string_equals(c23Text2, "lerp")) ? 63 : J_X((J_X(java_string_equals(c23Text2, "clamp")) ? 64 : J_X((J_X(java_string_equals(c23Text2, "PinchGesture::CurrentCenterX")) ? 65 : J_X((J_X(java_string_equals(c23Text2, "PinchGesture::this.gdUtil.CurrentCenterX")) ? 66 : J_X((J_X(java_string_equals(c23Text2, "PinchGesture::CurrentCenterY")) ? 67 : J_X((J_X(java_string_equals(c23Text2, "PinchGesture::this.gdUtil.CurrentCenterY")) ? 68 : J_X((J_X(java_string_equals(c23Text2, "StartedTouchOrMouseCount")) ? 69 : J_X((J_X(java_string_equals(c23Text2, "StartedTouchCount")) ? 70 : J_X((J_X(java_string_equals(c23Text2, "StartedTouchOrMouseId")) ? 71 : J_X((J_X(java_string_equals(c23Text2, "StartedTouchId")) ? 72 : J_X((J_X(java_string_equals(c23Text2, "TouchX")) ? 73 : J_X((J_X(java_string_equals(c23Text2, "TouchY")) ? 74 : J_X((J_X(java_string_equals(c23Text2, "ToNumber")) ? 75 : J_X((J_X(java_string_equals(c23Text2, "sqrt")) ? 76 : J_X((J_X(java_string_equals(c23Text2, "mod")) ? 77 : J_X((J_X(java_string_equals(c23Text2, "pow")) ? 78 : J_X((J_X(java_string_equals(c23Text2, "floor")) ? 79 : J_X((J_X(java_string_equals(c23Text2, "ReadPixels::this.gdUtil.ReadPixelRed")) ? 80 : J_X((J_X(java_string_equals(c23Text2, "ReadPixels::this.gdUtil.ReadPixelGreen")) ? 81 : J_X((J_X(java_string_equals(c23Text2, "ReadPixels::this.gdUtil.ReadPixelBlue")) ? 82 : J_X((J_X(java_string_equals(c23Text2, "ReadPixels::this.gdUtil.ReadPixelAlpha")) ? 83 : J_X((J_X(java_string_equals(c23Text2, "ReadPixels::ReadPixelRed")) ? 84 : J_X((J_X(java_string_equals(c23Text2, "ReadPixels::ReadPixelGreen")) ? 85 : J_X((J_X(java_string_equals(c23Text2, "ReadPixels::ReadPixelBlue")) ? 86 : J_X((J_X(java_string_equals(c23Text2, "ReadPixels::ReadPixelAlpha")) ? 87 : J_X((J_X(java_string_equals(c23Text2, "roundTo")) ? 88 : J_X((J_X(java_string_equals(c23Text2, "round")) ? 89 : J_X((J_X(java_string_equals(c23Text2, "ceil")) ? 90 : J_X((J_X(java_string_equals(c23Text2, "ValuesOfMultipleObjects::AbsoluteCenterOfObjectsX")) ? 91 : J_X((J_X(java_string_equals(c23Text2, "ValuesOfMultipleObjects::AbsoluteCenterOfObjectsY")) ? 92 : J_X((J_X(java_string_equals(c23Text2, "ValuesOfMultipleObjects::this.gdUtil.AbsoluteCenterOfObjectsX")) ? 93 : J_X((J_X(java_string_equals(c23Text2, "ValuesOfMultipleObjects::this.gdUtil.AbsoluteCenterOfObjectsY")) ? 94 : J_X((J_X(java_string_equals(c23Text2, "PlayingCard::Value")) ? 95 : J_X((J_X(java_string_equals(c23Text2, "PlayingCard::this.gdUtil.Value")) ? 96 : J_X((J_X(java_string_equals(c23Text2, "PlayingCard::SuiteId")) ? 97 : J_X((J_X(java_string_equals(c23Text2, "PlayingCard::this.gdUtil.SuiteId")) ? 98 : J_X((J_X(java_string_equals(c23Text2, "PlayingCard::Count")) ? 99 : J_X((J_X(java_string_equals(c23Text2, "PlayingCard::this.gdUtil.Count")) ? 100 : J_X((J_X(java_string_equals(c23Text2, "RectangleMovement::DistanceToClosestEdge")) ? 101 : J_X((J_X(java_string_equals(c23Text2, "RectangleMovement::this.gdUtil.DistanceToClosestEdge")) ? 102 : J_X((J_X(java_string_equals(c23Text2, "PlayingCard::MaxValue")) ? 103 : J_X((J_X(java_string_equals(c23Text2, "PlayingCard::this.gdUtil.MaxValue")) ? 104 : J_X((J_X(java_string_equals(c23Text2, "CurvedMovement::PathEndX")) ? 105 : J_X((J_X(java_string_equals(c23Text2, "CurvedMovement::PathEndY")) ? 106 : J_X((J_X(java_string_equals(c23Text2, "CurvedMovement::this.gdUtil.PathEndX")) ? 107 : J_X((J_X(java_string_equals(c23Text2, "CurvedMovement::this.gdUtil.PathEndY")) ? 108 : J_X((J_X(java_string_equals(c23Text2, "XFromAngleAndDistance")) ? 109 : J_X((J_X(java_string_equals(c23Text2, "YFromAngleAndDistance")) ? 110 : J_X((J_X(java_string_equals(c23Text2, "Choose::RandomNumber")) ? 111 : J_X((J_X(java_string_equals(c23Text2, "Choose::this.gdUtil.RandomNumber")) ? 112 : J_X((J_X(java_string_equals(c23Text2, "RandomWithStep")) ? 113 : J_X((J_X(java_string_equals(c23Text2, "Noise::Seed")) ? 114 : J_X((J_X(java_string_equals(c23Text2, "Noise::this.gdUtil.Seed")) ? 115 : J_X((J_X(java_string_equals(c23Text2, "Noise::Simplex2")) ? 116 : J_X((J_X(java_string_equals(c23Text2, "Noise::this.gdUtil.Simplex2")) ? 117 : J_X((J_X(java_string_equals(c23Text2, "Noise::Noise2d")) ? 118 : J_X((J_X(java_string_equals(c23Text2, "Noise::this.gdUtil.Noise2d")) ? 119 : J_X((J_X(java_string_equals(c23Text2, "ExtendedMath::Map")) ? 120 : J_X((J_X(java_string_equals(c23Text2, "ExtendedMath::this.gdUtil.Map")) ? 121 : J_X((J_X(java_string_equals(c23Text2, "RandomFloat")) ? 122 : J_X((J_X(java_string_equals(c23Text2, "RandomFloatInRange")) ? 123 : J_X((J_X(java_string_equals(c23Text2, "RandomInRange")) ? 124 : J_X((J_X(java_string_equals(c23Text2, "Random")) ? 125 : J_X((J_X(java_string_equals(c23Text2, "DialogueTree::OptionsCount")) ? 126 : J_X((J_X(java_string_equals(c23Text2, "DialogueTree::this.gdUtil.OptionsCount")) ? 127 : J_X((J_X(java_string_equals(c23Text2, "AngleDifference")) ? 128 : J_X((J_X(java_string_equals(c23Text2, "exp")) ? 129 : J_X((J_X(java_string_equals(c23Text2, "abs")) ? 130 : J_X((J_X(java_string_equals(c23Text2, "MousePointerLock::MovementX")) ? 131 : J_X((J_X(java_string_equals(c23Text2, "MousePointerLock::this.gdUtil.MovementX")) ? 132 : J_X((J_X(java_string_equals(c23Text2, "MousePointerLock::MovementY")) ? 133 : J_X((J_X(java_string_equals(c23Text2, "MousePointerLock::this.gdUtil.MovementY")) ? 134 : J_X((J_X(java_string_equals(c23Text2, "MousePointerLock::TouchSpeedFactor")) ? 135 : J_X((J_X(java_string_equals(c23Text2, "MousePointerLock::this.gdUtil.TouchSpeedFactor")) ? 136 : J_X((J_X(java_string_equals(c23Text2, "MousePointerLock::TouchX")) ? 137 : J_X((J_X(java_string_equals(c23Text2, "MousePointerLock::this.gdUtil.TouchX")) ? 138 : J_X((J_X(java_string_equals(c23Text2, "MousePointerLock::TouchY")) ? 139 : J_X((J_X(java_string_equals(c23Text2, "MousePointerLock::this.gdUtil.TouchY")) ? 140 : J_X((J_X(java_string_equals(c23Text2, "WithThreeJS::this.gdUtil.CameraAngle")) ? 141 : J_X((J_X(java_string_equals(c23Text2, "TimerElapsedTime")) ? 142 : J_X((J_X(java_string_equals(c23Text2, "Raycaster3D::IntersectionX")) ? 143 : J_X((J_X(java_string_equals(c23Text2, "Raycaster3D::this.gdUtil.IntersectionX")) ? 144 : J_X((J_X(java_string_equals(c23Text2, "Raycaster3D::IntersectionY")) ? 145 : J_X((J_X(java_string_equals(c23Text2, "Raycaster3D::this.gdUtil.IntersectionY")) ? 146 : J_X((J_X(java_string_equals(c23Text2, "ColorConversion::Hue")) ? 147 : J_X((J_X(java_string_equals(c23Text2, "ColorConversion::this.gdUtil.Hue")) ? 148 : J_X((J_X(java_string_equals(c23Text2, "ColorConversion::Saturation")) ? 149 : J_X((J_X(java_string_equals(c23Text2, "ColorConversion::this.gdUtil.Saturation")) ? 150 : J_X((J_X(java_string_equals(c23Text2, "ColorConversion::Lightness")) ? 151 : J_X((J_X(java_string_equals(c23Text2, "ColorConversion::this.gdUtil.Lightness")) ? 152 : J_X((J_X(java_string_equals(c23Text2, "LinkTools::CostSum")) ? 153 : J_X((J_X(java_string_equals(c23Text2, "LinkTools::this.gdUtil.CostSum")) ? 154 : J_X((J_X(java_string_equals(c23Text2, "FPS::FPS")) ? 155 : J_X((J_X(java_string_equals(c23Text2, "FPS::PreciseFPS")) ? 156 : J_X((J_X(java_string_equals(c23Text2, "TimeDelta")) ? 157 : J_X((J_X(java_string_equals(c23Text2, "SoundChannelVolume")) ? 158 : J_X((J_X(java_string_equals(c23Text2, "MusicChannelVolume")) ? 159 : J_X((J_X(java_string_equals(c23Text2, "MusicChannelPlayingOffset")) ? 160 : J_X((J_X(java_string_equals(c23Text2, "TimeFromStart")) ? 161 : J_X((J_X(java_string_equals(c23Text2, "TimeScale")) ? 162 : J_X((J_X(java_string_equals(c23Text2, "LayerTimeScale")) ? 163 : J_X((J_X(java_string_equals(c23Text2, "Time")) ? 164 : J_X((J_X(java_string_equals(c23Text2, "CameraZoom")) ? 165 : J_X((J_X(java_string_equals(c23Text2, "CameraX")) ? 166 : J_X((J_X(java_string_equals(c23Text2, "CameraCenterX")) ? 167 : J_X((J_X(java_string_equals(c23Text2, "CameraY")) ? 168 : J_X((J_X(java_string_equals(c23Text2, "CameraCenterY")) ? 169 : J_X((J_X(java_string_equals(c23Text2, "CameraRotation")) ? 170 : J_X((J_X(java_string_equals(c23Text2, "VueRotation")) ? 171 : J_X((J_X(java_string_equals(c23Text2, "CameraAngle")) ? 172 : J_X((J_X(java_string_equals(c23Text2, "CameraBorderLeft")) ? 173 : J_X((J_X(java_string_equals(c23Text2, "CameraBorderTop")) ? 174 : J_X((J_X(java_string_equals(c23Text2, "CameraBorderRight")) ? 175 : J_X((J_X(java_string_equals(c23Text2, "CameraBorderBottom")) ? 176 : J_X((J_X(java_string_equals(c23Text2, "ArrayTools::IndexOf")) ? 177 : J_X((J_X(java_string_equals(c23Text2, "ArrayTools::this.gdUtil.IndexOf")) ? 178 : J_X((J_X(java_string_equals(c23Text2, "Inventory::Count")) ? 179 : J_X((J_X(java_string_equals(c23Text2, "Inventories::ItemCount")) ? 180 : J_X((J_X(java_string_equals(c23Text2, "Inventories::this.gdUtil.ItemCount")) ? 181 : J_X((J_X(java_string_equals(c23Text2, "Inventories::ItemCapacity")) ? 182 : J_X((J_X(java_string_equals(c23Text2, "Inventories::this.gdUtil.ItemCapacity")) ? 183 : J_X((J_X(java_string_equals(c23Text2, "SceneInstancesCount")) ? 184 : J_X((J_X(java_string_equals(c23Text2, "PickedInstancesCount")) ? 185 : J_X((J_X(java_string_equals(c23Text2, "VariableChildCount")) ? 186 : J_X((J_X(java_string_equals(c23Text2, "GlobalVariableChildCount")) ? 187 : -1))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))) {
                    case 0:
                    case 1:
                        return J_X(((double) J_X(({ void* c23_receiver = (void*) (J_F(this->state)); ((typeof(&GDInstructionState_gamepadCount)) java_virtual_method(c23_receiver, "gamepadCount", "gamepadCount()", (void*) &GDInstructionState_gamepadCount))(c23_receiver); }))));
                    case 2:
                    case 3:
                    case 4:
                    case 5:
                        {
                            int32_t separator = J_X(J_X(GDInstructionOperands_operator(arg, ",")));
                            if (separator < 0) {
                                return 0.0;
                            }
                            return J_X(J_X(({ auto jo1 = J_X(J_X(java_double_to_int32(J_X(((typeof(&GDInstructionOperands_number)) java_virtual_method(this, "number", "number(String|)", (void*) &GDInstructionOperands_number))(this, J_X(java_substring(arg, 0, separator))))))); ({ void* c23_receiver = (void*) (J_F(this->state)); ((typeof(&GDInstructionState_touchStick)) java_virtual_method(c23_receiver, "touchStick", "touchStick(int|String|boolean|)", (void*) &GDInstructionState_touchStick))(c23_receiver, jo1, J_X(((typeof(&GDInstructionOperands_text)) java_virtual_method(this, "text", "text(String|)", (void*) &GDInstructionOperands_text))(this, J_X(java_substring_from(arg, separator + 1)))), J_X(((bool) (java_string_endsWith(function, "StickAngle"))))); }); })));
                        }
                    case 6:
                    case 7:
                    case 8:
                    case 9:
                        {
                            int32_t stickComma = J_X(J_X(GDInstructionOperands_operator(arg, ",")));
                            return J_X(J_X(({ auto jo2 = J_X(J_X(java_double_to_int32(J_X(((typeof(&GDInstructionOperands_number)) java_virtual_method(this, "number", "number(String|)", (void*) &GDInstructionOperands_number))(this, J_X(java_substring(arg, 0, stickComma))))))); ({ void* c23_receiver = (void*) (J_F(this->state)); ((typeof(&GDInstructionState_stick4)) java_virtual_method(c23_receiver, "stick@4", "stick(int|String|boolean|)", (void*) &GDInstructionState_stick4))(c23_receiver, jo2, J_X(((typeof(&GDInstructionOperands_text)) java_virtual_method(this, "text", "text(String|)", (void*) &GDInstructionOperands_text))(this, J_X(java_substring_from(arg, stickComma + 1)))), J_X(((bool) (java_string_endsWith(function, "StickAngle"))))); }); })));
                        }
                    case 10:
                    case 11:
                        return J_X(((double) J_X(({ void* c23_receiver = (void*) (J_F(this->state)); ((typeof(&GDInstructionState_lastButtonId)) java_virtual_method(c23_receiver, "lastButtonId", "lastButtonId(int|)", (void*) &GDInstructionState_lastButtonId))(c23_receiver, J_X(java_double_to_int32(J_X(((typeof(&GDInstructionOperands_number)) java_virtual_method(this, "number", "number(String|)", (void*) &GDInstructionOperands_number))(this, arg))))); }))));
                    case 12:
                    case 13:
                        {
                            int32_t lastComma = J_X(J_X(GDInstructionOperands_operator(arg, ",")));
                            int32_t firstComma = J_X(J_X(GDInstructionOperands_operator(J_X(java_substring(arg, 0, lastComma)), ",")));
                            return J_X(((double) J_X(({ auto jo3 = J_X(J_X(java_double_to_int32(J_X(((typeof(&GDInstructionOperands_number)) java_virtual_method(this, "number", "number(String|)", (void*) &GDInstructionOperands_number))(this, J_X(java_substring(arg, 0, firstComma))))))); auto jo4 = J_X(J_X(((typeof(&GDInstructionOperands_text)) java_virtual_method(this, "text", "text(String|)", (void*) &GDInstructionOperands_text))(this, J_X(java_substring(arg, firstComma + 1, lastComma))))); ({ void* c23_receiver = (void*) (J_F(this->state)); ((typeof(&GDInstructionState_axisValue)) java_virtual_method(c23_receiver, "axisValue", "axisValue(int|String|String|)", (void*) &GDInstructionState_axisValue))(c23_receiver, jo3, jo4, J_X(((typeof(&GDInstructionOperands_text)) java_virtual_method(this, "text", "text(String|)", (void*) &GDInstructionOperands_text))(this, J_X(java_substring_from(arg, lastComma + 1))))); }); }))));
                        }
                    case 14:
                    case 15:
                        return J_X(J_X(({ auto jo5 = J_X(J_L(J_F(this->state)->dialogs)); ({ void* c23_receiver = (void*) (jo5); ((typeof(&GDSettingsDialog_Values_number)) java_virtual_method(c23_receiver, "number", "number(String|)", (void*) &GDSettingsDialog_Values_number))(c23_receiver, J_X(((typeof(&GDInstructionOperands_text)) java_virtual_method(this, "text", "text(String|)", (void*) &GDInstructionOperands_text))(this, arg))); }); })));
                    case 16:
                        {
                            int32_t separator = J_X(J_X(GDInstructionOperands_operator(arg, ",")));
                            if (separator < 0) {
                                return ((double) (-1));
                            }
                            J_VAR(const char*, searched, J_X(((typeof(&GDInstructionOperands_text)) java_virtual_method(this, "text", "text(String|)", (void*) &GDInstructionOperands_text))(this, J_X(java_substring(arg, 0, separator)))));
                            return J_X(((double) J_X(java_string_indexOf(searched, J_X(((typeof(&GDInstructionOperands_text)) java_virtual_method(this, "text", "text(String|)", (void*) &GDInstructionOperands_text))(this, J_X(java_substring_from(arg, separator + 1))))))));
                        }
                    case 17:
                        return J_X(((double) J_X(((int32_t) strlen(J_X(((typeof(&GDInstructionOperands_text)) java_virtual_method(this, "text", "text(String|)", (void*) &GDInstructionOperands_text))(this, arg)))))));
                    case 18:
                        return J_X(J_X(GDInstructionOperands_betweenPositions(this, arg, true)));
                    case 19:
                    case 20:
                        return J_X(J_X(({ void* c23_receiver = (void*) (J_F(this->state)); ((typeof(&GDInstructionState_orientationAlpha)) java_virtual_method(c23_receiver, "orientationAlpha", "orientationAlpha()", (void*) &GDInstructionState_orientationAlpha))(c23_receiver); })));
                    case 21:
                    case 22:
                        return J_X(J_X(({ void* c23_receiver = (void*) (J_F(this->state)); ((typeof(&GDInstructionState_orientationBeta)) java_virtual_method(c23_receiver, "orientationBeta", "orientationBeta()", (void*) &GDInstructionState_orientationBeta))(c23_receiver); })));
                    case 23:
                    case 24:
                        return J_X(J_X(({ void* c23_receiver = (void*) (J_F(this->state)); ((typeof(&GDInstructionState_orientationGamma)) java_virtual_method(c23_receiver, "orientationGamma", "orientationGamma()", (void*) &GDInstructionState_orientationGamma))(c23_receiver); })));
                    case 25:
                    case 26:
                        return J_X(J_X(({ void* c23_receiver = (void*) (J_L(J_F(this->state)->saves)); ((typeof(&GDSceneSave_elapsed)) java_virtual_method(c23_receiver, "elapsed", "elapsed(boolean|long|)", (void*) &GDSceneSave_elapsed))(c23_receiver, true, J_X(({ void* c23_receiver = (void*) (J_F(this->state)); ((typeof(&GDInstructionState_sceneTime)) java_virtual_method(c23_receiver, "sceneTime", "sceneTime()", (void*) &GDInstructionState_sceneTime))(c23_receiver); }))); })));
                    case 27:
                    case 28:
                        return J_X(J_X(({ void* c23_receiver = (void*) (J_L(J_F(this->state)->saves)); ((typeof(&GDSceneSave_elapsed)) java_virtual_method(c23_receiver, "elapsed", "elapsed(boolean|long|)", (void*) &GDSceneSave_elapsed))(c23_receiver, false, J_X(({ void* c23_receiver = (void*) (J_F(this->state)); ((typeof(&GDInstructionState_sceneTime)) java_virtual_method(c23_receiver, "sceneTime", "sceneTime()", (void*) &GDInstructionState_sceneTime))(c23_receiver); }))); })));
                    case 29:
                        return J_X(J_X(((J_X(((typeof(&GDInstructionOperands_number)) java_virtual_method(this, "number", "number(String|)", (void*) &GDInstructionOperands_number))(this, arg))) * 3.14159265358979323846 / 180.0)));
                    case 30:
                        return J_X(J_X(((J_X(((typeof(&GDInstructionOperands_number)) java_virtual_method(this, "number", "number(String|)", (void*) &GDInstructionOperands_number))(this, arg))) * 180.0 / 3.14159265358979323846)));
                    case 31:
                        return J_X(J_X(cos(J_X(((typeof(&GDInstructionOperands_number)) java_virtual_method(this, "number", "number(String|)", (void*) &GDInstructionOperands_number))(this, arg)))));
                    case 32:
                        return J_X(J_X(java_math_signum(J_X(((typeof(&GDInstructionOperands_number)) java_virtual_method(this, "number", "number(String|)", (void*) &GDInstructionOperands_number))(this, arg)))));
                    case 33:
                        return J_X(J_X(sin(J_X(((typeof(&GDInstructionOperands_number)) java_virtual_method(this, "number", "number(String|)", (void*) &GDInstructionOperands_number))(this, arg)))));
                    case 34:
                        int32_t axes = J_X(J_X(GDInstructionOperands_operator(arg, ",")));
                        return J_X(J_X(({ auto jo6 = J_X(J_X(((typeof(&GDInstructionOperands_number)) java_virtual_method(this, "number", "number(String|)", (void*) &GDInstructionOperands_number))(this, J_X(java_substring(arg, 0, axes))))); atan2(jo6, J_X(((typeof(&GDInstructionOperands_number)) java_virtual_method(this, "number", "number(String|)", (void*) &GDInstructionOperands_number))(this, J_X(java_substring_from(arg, axes + 1))))); })));
                    case 35:
                        return J_X(J_X(GDInstructionOperands_betweenPositions(this, arg, false)));
                    case 36:
                    case 37:
                    case 38:
                    case 39:
                        {
                            J_S(((typeof(&GDInstructionOperands_collect)) java_virtual_method(this, "collect", "collect(String|ArrayList|)", (void*) &GDInstructionOperands_collect))(this, J_X(GDInstructionOperands_path(arg)), J_F(this->other)));
                            bool horizontal = J_X(J_X(java_string_endsWith(function, "X")));
                            int32_t min = J_X(J_X((Integer_staticInit(), Integer_MAX_VALUE)));
                            int32_t max = J_X(J_X((Integer_staticInit(), Integer_MIN_VALUE)));
                            {
                                J_VAR(void*, java_iterable_18, (void*) (J_F(this->other)));
                                J_VAR(void*, java_iterator_18, java_is_array(java_iterable_18) ? nullptr : java_iterator_of(java_iterable_18));
                                const int32_t java_length_18 = java_iterator_18 == nullptr ? java_array_length(java_iterable_18) : 0;
                                for (int32_t java_index_18 = 0; java_iterator_18 == nullptr ? java_index_18 < java_length_18 : java_iterator_hasNext(java_iterator_18); java_index_18++) {
                                    J_VAR(GDGameLayer*, item, java_iterator_18 == nullptr ? J_F(((GDGameLayer**) java_iterable_18)[java_index_18]) : (GDGameLayer*) java_iterator_next(java_iterator_18));
                                if (J_X(!J_X(({ void* c23_receiver = (void*) (item); ((typeof(&GDGameLayer_isDestroyed)) java_virtual_method(c23_receiver, "isDestroyed", "isDestroyed()", (void*) &GDGameLayer_isDestroyed))(c23_receiver); })))) {
                                    J_S(min = J_X(JAVA_MIN(min, J_X((horizontal ? J_X(({ void* c23_receiver = (void*) (item); ((typeof(&AllBinaryLayer_getXP)) java_virtual_method(c23_receiver, "getXP", "getXP()", (void*) &AllBinaryLayer_getXP))(c23_receiver); })) : J_X(({ void* c23_receiver = (void*) (item); ((typeof(&AllBinaryLayer_getYP)) java_virtual_method(c23_receiver, "getYP", "getYP()", (void*) &AllBinaryLayer_getYP))(c23_receiver); })))))));
                                    J_S(max = J_X(JAVA_MAX(max, J_X((horizontal ? J_X(({ void* c23_receiver = (void*) (item); ((typeof(&AllBinaryLayer_getX2)) java_virtual_method(c23_receiver, "getX2", "getX2()", (void*) &AllBinaryLayer_getX2))(c23_receiver); })) : J_X(({ void* c23_receiver = (void*) (item); ((typeof(&AllBinaryLayer_getY2)) java_virtual_method(c23_receiver, "getY2", "getY2()", (void*) &AllBinaryLayer_getY2))(c23_receiver); })))))));
                                }
                                }
                            }
                            if (max < min) {
                                return J_X(((double) (J_X((horizontal ? J_X(({ auto jo8 = J_X(J_X(({ void* c23_receiver = (void*) (J_F(this->state)); ((typeof(&GDInstructionState_cameraLeft)) java_virtual_method(c23_receiver, "cameraLeft", "cameraLeft(String|)", (void*) &GDInstructionState_cameraLeft))(c23_receiver, ""); }))); jo8 + J_X(J_X(({ void* c23_receiver = (void*) (J_F(this->util)); ((typeof(&GDUtil_SceneWindowWidth)) java_virtual_method(c23_receiver, "SceneWindowWidth", "SceneWindowWidth()", (void*) &GDUtil_SceneWindowWidth))(c23_receiver); })) / 2); })) : J_X(({ auto jo7 = J_X(J_X(({ void* c23_receiver = (void*) (J_F(this->state)); ((typeof(&GDInstructionState_cameraTop)) java_virtual_method(c23_receiver, "cameraTop", "cameraTop(String|)", (void*) &GDInstructionState_cameraTop))(c23_receiver, ""); }))); jo7 + J_X(J_X(({ void* c23_receiver = (void*) (J_F(this->util)); ((typeof(&GDUtil_SceneWindowHeight)) java_virtual_method(c23_receiver, "SceneWindowHeight", "SceneWindowHeight()", (void*) &GDUtil_SceneWindowHeight))(c23_receiver); })) / 2); })))))));
                            }
                            return (((double) max) + ((double) min)) / 2.0;
                        }
                    case 40:
                    case 41:
                    case 42:
                    case 43:
                        J_S(((typeof(&GDInstructionOperands_collect)) java_virtual_method(this, "collect", "collect(String|ArrayList|)", (void*) &GDInstructionOperands_collect))(this, J_X(GDInstructionOperands_path(arg)), J_F(this->other)));
                        return J_X(J_X((J_X(ArrayList_isEmpty(J_F(this->other))) ? 0 : J_X(((typeof(&GDInstructionOperands_numericVariable)) java_virtual_method(this, "numericVariable", "numericVariable(Any|String|)", (void*) &GDInstructionOperands_numericVariable))(this, J_L(J_X(((typeof(&GDInstructionOperands_sourceLayer)) java_virtual_method(this, "sourceLayer", "sourceLayer(ArrayList|)", (void*) &GDInstructionOperands_sourceLayer))(this, J_F(this->other)))->gdObject), J_X((J_X(java_string_endsWith(function, "RoomID")) ? "__DungeonGenerator.RoomID" : "__DungeonGenerator.Neighbors")))))));
                    case 44:
                    case 45:
                        J_S(((typeof(&GDInstructionOperands_collect)) java_virtual_method(this, "collect", "collect(String|ArrayList|)", (void*) &GDInstructionOperands_collect))(this, J_X(GDInstructionOperands_path(arg)), J_F(this->other)));
                        return J_X(J_X((J_X(ArrayList_isEmpty(J_F(this->other))) ? 0 : J_X(((typeof(&GDInstructionOperands_numericVariable)) java_virtual_method(this, "numericVariable", "numericVariable(Any|String|)", (void*) &GDInstructionOperands_numericVariable))(this, J_L(J_X(((typeof(&GDInstructionOperands_sourceLayer)) java_virtual_method(this, "sourceLayer", "sourceLayer(ArrayList|)", (void*) &GDInstructionOperands_sourceLayer))(this, J_F(this->other)))->gdObject), J_F(GDInstructionOperands_GRID_NEIGHBORS))))));
                    case 46:
                        return J_X(((double) J_X(((typeof(&GDInstructionOperands_countInstances)) java_virtual_method(this, "countInstances", "countInstances(String|boolean|)", (void*) &GDInstructionOperands_countInstances))(this, J_X(GDInstructionOperands_path(arg)), true))));
                    case 47:
                    case 48:
                    case 49:
                        if (J_X(J_X(J_X(J_X((strstr(arg, "][") != nullptr)) || J_X((strstr(arg, "].") != nullptr))) || J_X((strstr(arg, ".VariableString(") != nullptr))) || J_X((strstr(arg, "[\"") != nullptr)))) {
                            return J_X(J_X(({ auto jo9 = J_X(J_X(GDInstructionOperands_scope(this, arg))); ((typeof(&GDInstructionOperands_numericVariable)) java_virtual_method(this, "numericVariable", "numericVariable(Any|String|)", (void*) &GDInstructionOperands_numericVariable))(this, jo9, J_X(((typeof(&GDInstructionOperands_structurePath)) java_virtual_method(this, "structurePath", "structurePath(String|)", (void*) &GDInstructionOperands_structurePath))(this, arg))); })));
                        }
                        return J_X(J_X(((typeof(&GDInstructionOperands_number)) java_virtual_method(this, "number", "number(String|)", (void*) &GDInstructionOperands_number))(this, arg)));
                    case 50:
                        return J_X(J_X(((typeof(&GDInstructionOperands_numericVariable)) java_virtual_method(this, "numericVariable", "numericVariable(Any|String|)", (void*) &GDInstructionOperands_numericVariable))(this, J_F(this->game), J_X(GDInstructionOperands_path(arg)))));
                    case 51:
                        {
                            J_VAR(const char*, argument, J_X(java_string_trim(J_X(java_to_string(J_X(HashMap_getOrDefault(J_F(this->arguments), J_X(GDInstructionOperands_unquote(arg)), 0)))))));
                            return J_X(J_X((J_X((argument[0] == '\0')) ? 0.0 : J_X(java_parse_double(argument)))));
                        }
                    case 52:
                    case 53:
                        return J_X(((double) J_X(({ void* c23_receiver = (void*) (J_F(this->util)); ((typeof(&GDUtil_SceneWindowWidth)) java_virtual_method(c23_receiver, "SceneWindowWidth", "SceneWindowWidth()", (void*) &GDUtil_SceneWindowWidth))(c23_receiver); }))));
                    case 54:
                    case 55:
                    case 56:
                        return J_X(((double) J_X(({ void* c23_receiver = (void*) (J_F(this->util)); ((typeof(&GDUtil_SceneWindowHeight)) java_virtual_method(c23_receiver, "SceneWindowHeight", "SceneWindowHeight()", (void*) &GDUtil_SceneWindowHeight))(c23_receiver); }))));
                    case 57:
                    case 58:
                        double centerX = J_X(J_X(((double) J_X(({ void* c23_receiver = (void*) (J_F(this->util)); ((typeof(&GDUtil_SceneWindowWidth)) java_virtual_method(c23_receiver, "SceneWindowWidth", "SceneWindowWidth()", (void*) &GDUtil_SceneWindowWidth))(c23_receiver); }))) / 2.0));
                        J_S(J_SETV(mouseLayerX, J_X(GDInstructionOperands_cameraLayer(this, arg))));
                        return J_X(J_X(({ auto jo10 = J_X(J_X(((double) J_X(({ void* c23_receiver = (void*) (J_F(this->state)); ((typeof(&GDInstructionState_projectedOrigin)) java_virtual_method(c23_receiver, "projectedOrigin", "projectedOrigin(String|boolean|)", (void*) &GDInstructionState_projectedOrigin))(c23_receiver, mouseLayerX, true); }))) + centerX)); jo10 + J_X(({ auto jo11 = J_X((J_X(((double) J_X(({ void* c23_receiver = (void*) (J_F(this->util)); ((typeof(&GDUtil_MouseX1)) java_virtual_method(c23_receiver, "MouseX@1", "MouseX()", (void*) &GDUtil_MouseX1))(c23_receiver); }))) - centerX))); jo11 / J_X(({ void* c23_receiver = (void*) (J_F(this->state)); ((typeof(&GDInstructionState_cameraZoom)) java_virtual_method(c23_receiver, "cameraZoom", "cameraZoom(String|)", (void*) &GDInstructionState_cameraZoom))(c23_receiver, mouseLayerX); })); })); })));
                    case 59:
                    case 60:
                        double centerY = J_X(J_X(((double) J_X(({ void* c23_receiver = (void*) (J_F(this->util)); ((typeof(&GDUtil_SceneWindowHeight)) java_virtual_method(c23_receiver, "SceneWindowHeight", "SceneWindowHeight()", (void*) &GDUtil_SceneWindowHeight))(c23_receiver); }))) / 2.0));
                        J_S(J_SETV(mouseLayerY, J_X(GDInstructionOperands_cameraLayer(this, arg))));
                        return J_X(J_X(({ auto jo12 = J_X(J_X(((double) J_X(({ void* c23_receiver = (void*) (J_F(this->state)); ((typeof(&GDInstructionState_projectedOrigin)) java_virtual_method(c23_receiver, "projectedOrigin", "projectedOrigin(String|boolean|)", (void*) &GDInstructionState_projectedOrigin))(c23_receiver, mouseLayerY, false); }))) + centerY)); jo12 + J_X(({ auto jo13 = J_X((J_X(((double) J_X(({ void* c23_receiver = (void*) (J_F(this->util)); ((typeof(&GDUtil_MouseY1)) java_virtual_method(c23_receiver, "MouseY@1", "MouseY()", (void*) &GDUtil_MouseY1))(c23_receiver); }))) - centerY))); jo13 / J_X(({ void* c23_receiver = (void*) (J_F(this->state)); ((typeof(&GDInstructionState_cameraZoom)) java_virtual_method(c23_receiver, "cameraZoom", "cameraZoom(String|)", (void*) &GDInstructionState_cameraZoom))(c23_receiver, mouseLayerY); })); })); })));
                    case 61:
                    case 62:
                        int32_t divider = J_X(J_X(GDInstructionOperands_operator(arg, ",")));
                        double lhs = J_X(J_X(((typeof(&GDInstructionOperands_number)) java_virtual_method(this, "number", "number(String|)", (void*) &GDInstructionOperands_number))(this, J_X(java_substring(arg, 0, divider)))));
                        double rhs = J_X(J_X(((typeof(&GDInstructionOperands_number)) java_virtual_method(this, "number", "number(String|)", (void*) &GDInstructionOperands_number))(this, J_X(java_substring_from(arg, divider + 1)))));
                        return J_X(J_X((J_X(java_string_equals("min", function)) ? J_X(JAVA_MIN(lhs, rhs)) : J_X(JAVA_MAX(lhs, rhs)))));
                    case 63:
                        int32_t weight = J_X(J_X(GDInstructionOperands_operator(arg, ",")));
                        int32_t boundary = J_X(J_X(GDInstructionOperands_operator(J_X(java_substring(arg, 0, weight)), ",")));
                        double from = J_X(J_X(((typeof(&GDInstructionOperands_number)) java_virtual_method(this, "number", "number(String|)", (void*) &GDInstructionOperands_number))(this, J_X(java_substring(arg, 0, boundary)))));
                        return J_X(J_X(from + J_X(({ auto jo14 = J_X((J_X(J_X(((typeof(&GDInstructionOperands_number)) java_virtual_method(this, "number", "number(String|)", (void*) &GDInstructionOperands_number))(this, J_X(java_substring(arg, boundary + 1, weight)))) - from))); jo14 * J_X(((typeof(&GDInstructionOperands_number)) java_virtual_method(this, "number", "number(String|)", (void*) &GDInstructionOperands_number))(this, J_X(java_substring_from(arg, weight + 1)))); }))));
                    case 64:
                        int32_t last = J_X(J_X(GDInstructionOperands_operator(arg, ",")));
                        int32_t first = J_X(J_X(GDInstructionOperands_operator(J_X(java_substring(arg, 0, last)), ",")));
                        return J_X(J_X(({ auto jo15 = J_X(J_X(((typeof(&GDInstructionOperands_number)) java_virtual_method(this, "number", "number(String|)", (void*) &GDInstructionOperands_number))(this, J_X(java_substring(arg, first + 1, last))))); JAVA_MAX(jo15, J_X(({ auto jo16 = J_X(J_X(((typeof(&GDInstructionOperands_number)) java_virtual_method(this, "number", "number(String|)", (void*) &GDInstructionOperands_number))(this, J_X(java_substring_from(arg, last + 1))))); JAVA_MIN(jo16, J_X(((typeof(&GDInstructionOperands_number)) java_virtual_method(this, "number", "number(String|)", (void*) &GDInstructionOperands_number))(this, J_X(java_substring(arg, 0, first))))); }))); })));
                    case 65:
                    case 66:
                        return J_X(J_X(({ void* c23_receiver = (void*) (J_F(this->state)); ((typeof(&GDInstructionState_pinchCenter)) java_virtual_method(c23_receiver, "pinchCenter", "pinchCenter(boolean|String|)", (void*) &GDInstructionState_pinchCenter))(c23_receiver, true, J_X(((typeof(&GDInstructionOperands_text)) java_virtual_method(this, "text", "text(String|)", (void*) &GDInstructionOperands_text))(this, arg))); })));
                    case 67:
                    case 68:
                        return J_X(J_X(({ void* c23_receiver = (void*) (J_F(this->state)); ((typeof(&GDInstructionState_pinchCenter)) java_virtual_method(c23_receiver, "pinchCenter", "pinchCenter(boolean|String|)", (void*) &GDInstructionState_pinchCenter))(c23_receiver, false, J_X(((typeof(&GDInstructionOperands_text)) java_virtual_method(this, "text", "text(String|)", (void*) &GDInstructionOperands_text))(this, arg))); })));
                    case 69:
                    case 70:
                        return J_X(((double) J_X(({ void* c23_receiver = (void*) (J_F(this->state)); ((typeof(&GDInstructionState_startedTouches)) java_virtual_method(c23_receiver, "startedTouches", "startedTouches()", (void*) &GDInstructionState_startedTouches))(c23_receiver); }))));
                    case 71:
                    case 72:
                        return J_X(((double) J_X(({ void* c23_receiver = (void*) (J_F(this->state)); ((typeof(&GDInstructionState_startedId)) java_virtual_method(c23_receiver, "startedId", "startedId(int|)", (void*) &GDInstructionState_startedId))(c23_receiver, J_X(java_double_to_int32(J_X(((typeof(&GDInstructionOperands_number)) java_virtual_method(this, "number", "number(String|)", (void*) &GDInstructionOperands_number))(this, arg))))); }))));
                    case 73:
                    case 74:
                        J_S(J_SETV(idExpression, arg));
                        int32_t touchSeparator = J_X(J_X(GDInstructionOperands_operator(idExpression, ",")));
                        while (touchSeparator >= 0) {
                            J_S(J_SETV(idExpression, J_X(java_substring(idExpression, 0, touchSeparator))));
                            J_S(touchSeparator = J_X(GDInstructionOperands_operator(idExpression, ",")));
                        }
                        int32_t touchId = J_X(J_X(java_double_to_int32(J_X(((typeof(&GDInstructionOperands_number)) java_virtual_method(this, "number", "number(String|)", (void*) &GDInstructionOperands_number))(this, idExpression)))));
                        return J_X(((double) J_X(({ void* c23_receiver = (void*) (J_F(this->state)); ((typeof(&GDInstructionState_touchCoordinate)) java_virtual_method(c23_receiver, "touchCoordinate", "touchCoordinate(int|boolean|)", (void*) &GDInstructionState_touchCoordinate))(c23_receiver, touchId, J_X(((bool) (java_string_equals("TouchX", function))))); }))));
                    case 75:
                        { JAVA_TRY_BEGIN(jtry2); if (setjmp(jtry2.jumpBuffer) == 0) {
                            return J_X(J_X(java_parse_double(J_X(((typeof(&GDInstructionOperands_text)) java_virtual_method(this, "text", "text(String|)", (void*) &GDInstructionOperands_text))(this, arg)))));
                        } else if (java_catches(&jtry2, "NumberFormatException")) { JAVA_CATCH_BEGIN(invalid, jtry2);
                            return 0.0;
                        } else { java_throw_exception(jtry2.exception); } }
                    case 76:
                        return J_X(J_X(sqrt(J_X(((typeof(&GDInstructionOperands_number)) java_virtual_method(this, "number", "number(String|)", (void*) &GDInstructionOperands_number))(this, arg)))));
                    case 77:
                        int32_t moduloComma = J_X(J_X(GDInstructionOperands_operator(arg, ",")));
                        double divisor = J_X(J_X(((typeof(&GDInstructionOperands_number)) java_virtual_method(this, "number", "number(String|)", (void*) &GDInstructionOperands_number))(this, J_X(java_substring_from(arg, moduloComma + 1)))));
                        return J_X(J_X((divisor == 0.0 ? 0 : J_X(__builtin_fmod(J_X(((typeof(&GDInstructionOperands_number)) java_virtual_method(this, "number", "number(String|)", (void*) &GDInstructionOperands_number))(this, J_X(java_substring(arg, 0, moduloComma)))), divisor)))));
                    case 78:
                        int32_t powerComma = J_X(J_X(GDInstructionOperands_operator(arg, ",")));
                        return J_X(J_X(({ auto jo17 = J_X(J_X(((typeof(&GDInstructionOperands_number)) java_virtual_method(this, "number", "number(String|)", (void*) &GDInstructionOperands_number))(this, J_X(java_substring(arg, 0, powerComma))))); pow(jo17, J_X(((typeof(&GDInstructionOperands_number)) java_virtual_method(this, "number", "number(String|)", (void*) &GDInstructionOperands_number))(this, J_X(java_substring_from(arg, powerComma + 1))))); })));
                    case 79:
                        return J_X(J_X(floor(J_X(((typeof(&GDInstructionOperands_number)) java_virtual_method(this, "number", "number(String|)", (void*) &GDInstructionOperands_number))(this, arg)))));
                    case 80:
                    case 81:
                    case 82:
                    case 83:
                    case 84:
                    case 85:
                    case 86:
                    case 87:
                        int32_t pixelComma = J_X(J_X(GDInstructionOperands_operator(arg, ",")));
                        int32_t px = J_X(J_X(java_double_to_int32(J_X(((typeof(&GDInstructionOperands_number)) java_virtual_method(this, "number", "number(String|)", (void*) &GDInstructionOperands_number))(this, J_X(java_substring(arg, 0, pixelComma)))))));
                        int32_t py = J_X(J_X(java_double_to_int32(J_X(((typeof(&GDInstructionOperands_number)) java_virtual_method(this, "number", "number(String|)", (void*) &GDInstructionOperands_number))(this, J_X(java_substring_from(arg, pixelComma + 1)))))));
                        return J_X(J_X(({ void* c23_receiver = (void*) (J_F(this->state)); ((typeof(&GDInstructionState_channel4)) java_virtual_method(c23_receiver, "channel@4", "channel(String|int|int|)", (void*) &GDInstructionState_channel4))(c23_receiver, function, px, py); })));
                    case 88:
                        int32_t roundSeparator = J_X(J_X(GDInstructionOperands_operator(arg, ",")));
                        double precision = J_X(J_X(pow(10, J_X(((typeof(&GDInstructionOperands_number)) java_virtual_method(this, "number", "number(String|)", (void*) &GDInstructionOperands_number))(this, J_X(java_substring_from(arg, roundSeparator + 1)))))));
                        return J_X(J_X(J_X(floor(J_X(J_X(J_X(((typeof(&GDInstructionOperands_number)) java_virtual_method(this, "number", "number(String|)", (void*) &GDInstructionOperands_number))(this, J_X(java_substring(arg, 0, roundSeparator)))) * precision) + 0.5))) / precision));
                    case 89:
                        return J_X(J_X(floor(J_X(J_X(((typeof(&GDInstructionOperands_number)) java_virtual_method(this, "number", "number(String|)", (void*) &GDInstructionOperands_number))(this, arg)) + 0.5))));
                    case 90:
                        return J_X(J_X(ceil(J_X(((typeof(&GDInstructionOperands_number)) java_virtual_method(this, "number", "number(String|)", (void*) &GDInstructionOperands_number))(this, arg)))));
                    case 91:
                    case 92:
                    case 93:
                    case 94:
                        return J_X(J_X(GDInstructionOperands_groupCenter(this, arg, J_X(((bool) (java_string_endsWith(function, "X")))))));
                    case 95:
                    case 96:
                    case 97:
                    case 98:
                        return J_X(J_X(({ auto jo18 = J_X(J_X(((typeof(&GDInstructionOperands_number)) java_virtual_method(this, "number", "number(String|)", (void*) &GDInstructionOperands_number))(this, arg))); GDInstructionOperands_cardNumber(jo18, J_X(java_string_replace(J_X(java_substring_from(function, J_X(J_X(java_string_lastIndexOf(function, "::")) + 2))), "this.gdUtil.", ""))); })));
                    case 99:
                    case 100:
                        return J_X(((double) (J_X(J_F(GDInstructionOperands_RANKS_PER_SUIT) * J_F(GDInstructionOperands_SUITS)))));
                    case 101:
                    case 102:
                        {
                            int32_t edgeSeparator = J_X(J_X(GDInstructionOperands_operator(arg, ",")));
                            if (edgeSeparator < 0) {
                                return 0.0;
                            }
                            J_S(GDInstructionOperands_rectangleObjects(this, J_X(java_string_trim(J_X(java_substring(arg, 0, edgeSeparator))))));
                            if (J_X(ArrayList_isEmpty(J_F(this->other)))) {
                                return 0.0;
                            }
                            J_VAR(GDGameLayer*, center, J_X(((typeof(&GDInstructionOperands_sourceLayer)) java_virtual_method(this, "sourceLayer", "sourceLayer(ArrayList|)", (void*) &GDInstructionOperands_sourceLayer))(this, J_F(this->other))));
                            J_S(GDInstructionOperands_rectangleObjects(this, J_X(java_string_trim(J_X(java_substring_from(arg, edgeSeparator + 1))))));
                            if (J_X(ArrayList_isEmpty(J_F(this->other)))) {
                                return 0.0;
                            }
                            return J_X(J_X(GDInstructionOperands_distanceToClosestEdge(center, J_X(((typeof(&GDInstructionOperands_sourceLayer)) java_virtual_method(this, "sourceLayer", "sourceLayer(ArrayList|)", (void*) &GDInstructionOperands_sourceLayer))(this, J_F(this->other))))));
                        }
                    case 103:
                    case 104:
                        return J_X(((double) (J_X(J_F(GDInstructionOperands_RANKS_PER_SUIT) - 1))));
                    case 105:
                    case 106:
                    case 107:
                    case 108:
                        return J_X(J_X(({ auto jo19 = J_X(J_L(J_F(this->state)->curves)); ({ void* c23_receiver = (void*) (jo19); ((typeof(&GDCurvePath_endpoint)) java_virtual_method(c23_receiver, "endpoint", "endpoint(String|boolean|)", (void*) &GDCurvePath_endpoint))(c23_receiver, J_X(((typeof(&GDInstructionOperands_text)) java_virtual_method(this, "text", "text(String|)", (void*) &GDInstructionOperands_text))(this, arg)), J_X(((bool) (java_string_endsWith(function, "X"))))); }); })));
                    case 109:
                    case 110:
                        {
                            int32_t splitAt = J_X(J_X(GDInstructionOperands_operator(arg, ",")));
                            if (splitAt < 0) {
                                java_throw(J_X(java_exception_new("IllegalArgumentException", "Expected angle and distance")));
                            }
                            double radians = J_X(J_X(((J_X(((typeof(&GDInstructionOperands_number)) java_virtual_method(this, "number", "number(String|)", (void*) &GDInstructionOperands_number))(this, J_X(java_substring(arg, 0, splitAt))))) * 3.14159265358979323846 / 180.0)));
                            double distance = J_X(J_X(((typeof(&GDInstructionOperands_number)) java_virtual_method(this, "number", "number(String|)", (void*) &GDInstructionOperands_number))(this, J_X(java_substring_from(arg, splitAt + 1)))));
                            return J_X(J_X(distance * (J_X((J_X(java_string_startsWith(function, "X")) ? J_X(cos(radians)) : J_X(sin(radians)))))));
                        }
                    case 111:
                    case 112:
                        return J_X(J_X(GDInstructionOperands_parseChoice(J_X(GDInstructionOperands_choose(this, arg)))));
                    case 113:
                        int32_t stepSeparator = J_X(J_X(GDInstructionOperands_operator(arg, ",")));
                        int32_t limitSeparator = J_X(J_X(GDInstructionOperands_operator(J_X(java_substring(arg, 0, stepSeparator)), ",")));
                        return J_X(J_X(({ auto jo20 = J_X(J_X(java_double_to_int32(J_X(((typeof(&GDInstructionOperands_number)) java_virtual_method(this, "number", "number(String|)", (void*) &GDInstructionOperands_number))(this, J_X(java_substring(arg, 0, limitSeparator))))))); auto jo21 = J_X(J_X(java_double_to_int32(J_X(((typeof(&GDInstructionOperands_number)) java_virtual_method(this, "number", "number(String|)", (void*) &GDInstructionOperands_number))(this, J_X(java_substring(arg, limitSeparator + 1, stepSeparator))))))); GDUtil_RandomWithStep(J_F(this->util), jo20, jo21, J_X(java_double_to_int32(J_X(((typeof(&GDInstructionOperands_number)) java_virtual_method(this, "number", "number(String|)", (void*) &GDInstructionOperands_number))(this, J_X(java_substring_from(arg, stepSeparator + 1))))))); })));
                    case 114:
                    case 115:
                        return J_X(((double) J_X(({ void* c23_receiver = (void*) (J_L(J_F(this->state)->noise)); ((typeof(&GDNoise2D_seed)) java_virtual_method(c23_receiver, "seed", "seed()", (void*) &GDNoise2D_seed))(c23_receiver); }))));
                    case 116:
                    case 117:
                        {
                            int32_t noiseSeparator = J_X(J_X(GDInstructionOperands_operator(arg, ",")));
                            return J_X(J_X(({ auto jo22 = J_X(J_X(((typeof(&GDInstructionOperands_number)) java_virtual_method(this, "number", "number(String|)", (void*) &GDInstructionOperands_number))(this, J_X(java_substring(arg, 0, noiseSeparator))))); ({ void* c23_receiver = (void*) (J_F(this->state)); ((typeof(&GDInstructionState_noise2d)) java_virtual_method(c23_receiver, "noise2d", "noise2d(String|double|double|)", (void*) &GDInstructionState_noise2d))(c23_receiver, "", jo22, J_X(((typeof(&GDInstructionOperands_number)) java_virtual_method(this, "number", "number(String|)", (void*) &GDInstructionOperands_number))(this, J_X(java_substring_from(arg, noiseSeparator + 1))))); }); })));
                        }
                    case 118:
                    case 119:
                        {
                            int32_t noiseSecondComma = J_X(J_X(GDInstructionOperands_operator(arg, ",")));
                            int32_t noiseFirstComma = J_X(J_X(GDInstructionOperands_operator(J_X(java_substring(arg, 0, noiseSecondComma)), ",")));
                            J_VAR(const char*, generator, J_X(((typeof(&GDInstructionOperands_text)) java_virtual_method(this, "text", "text(String|)", (void*) &GDInstructionOperands_text))(this, J_X(java_substring(arg, 0, noiseFirstComma)))));
                            return J_X(J_X(({ auto jo23 = J_X(J_X(((typeof(&GDInstructionOperands_number)) java_virtual_method(this, "number", "number(String|)", (void*) &GDInstructionOperands_number))(this, J_X(java_substring(arg, noiseFirstComma + 1, noiseSecondComma))))); ({ void* c23_receiver = (void*) (J_F(this->state)); ((typeof(&GDInstructionState_noise2d)) java_virtual_method(c23_receiver, "noise2d", "noise2d(String|double|double|)", (void*) &GDInstructionState_noise2d))(c23_receiver, generator, jo23, J_X(((typeof(&GDInstructionOperands_number)) java_virtual_method(this, "number", "number(String|)", (void*) &GDInstructionOperands_number))(this, J_X(java_substring_from(arg, noiseSecondComma + 1))))); }); })));
                        }
                    case 120:
                    case 121:
                        {
                            J_VAR(double*, numbers, J_X(JAVA_ARRAY_NEW(double, 5)));
                            int32_t end = J_X(J_X(((int32_t) strlen(arg))));
                            for (int32_t index = 4; index >= 0; index--) {
                                int32_t start = J_X(J_X(GDInstructionOperands_operator(J_X(java_substring(arg, 0, end)), ",")));
                                J_S(J_SET((*JAVA_AT(numbers, index)), J_X(((typeof(&GDInstructionOperands_number)) java_virtual_method(this, "number", "number(String|)", (void*) &GDInstructionOperands_number))(this, J_X(java_substring(arg, start + 1, end))))));
                                end = start;
                            }
                            if (J_X(J_F((*JAVA_AT(numbers, 2))) == J_F((*JAVA_AT(numbers, 1))))) {
                                return J_X(J_F((*JAVA_AT(numbers, 3))));
                            }
                            return J_X(J_X(J_F((*JAVA_AT(numbers, 3))) + J_X(J_X((J_X(J_F((*JAVA_AT(numbers, 0))) - J_F((*JAVA_AT(numbers, 1))))) * (J_X(J_F((*JAVA_AT(numbers, 4))) - J_F((*JAVA_AT(numbers, 3)))))) / (J_X(J_F((*JAVA_AT(numbers, 2))) - J_F((*JAVA_AT(numbers, 1))))))));
                        }
                    case 122:
                        return J_X(((double) J_X(({ void* c23_receiver = (void*) (J_F(this->util)); ((typeof(&GDUtil_RandomFloat)) java_virtual_method(c23_receiver, "RandomFloat", "RandomFloat(double|)", (void*) &GDUtil_RandomFloat))(c23_receiver, J_X(((typeof(&GDInstructionOperands_number)) java_virtual_method(this, "number", "number(String|)", (void*) &GDInstructionOperands_number))(this, arg))); }))));
                    case 123:
                        int32_t floatComma = J_X(J_X(GDInstructionOperands_operator(arg, ",")));
                        return J_X(((double) J_X(({ auto jo24 = J_X(J_X(((typeof(&GDInstructionOperands_number)) java_virtual_method(this, "number", "number(String|)", (void*) &GDInstructionOperands_number))(this, J_X(java_substring(arg, 0, floatComma))))); GDUtil_RandomFloatInRange(J_F(this->util), jo24, J_X(((typeof(&GDInstructionOperands_number)) java_virtual_method(this, "number", "number(String|)", (void*) &GDInstructionOperands_number))(this, J_X(java_substring_from(arg, floatComma + 1))))); }))));
                    case 124:
                        int32_t comma = J_X(J_X(GDInstructionOperands_operator(arg, ",")));
                        return J_X(((double) J_X(({ auto jo25 = J_X(J_X(java_double_to_int32(J_X(((typeof(&GDInstructionOperands_number)) java_virtual_method(this, "number", "number(String|)", (void*) &GDInstructionOperands_number))(this, J_X(java_substring(arg, 0, comma))))))); ({ void* c23_receiver = (void*) (J_F(this->util)); ((typeof(&GDUtil_RandomInRange)) java_virtual_method(c23_receiver, "RandomInRange", "RandomInRange(int|int|)", (void*) &GDUtil_RandomInRange))(c23_receiver, jo25, J_X(java_double_to_int32(J_X(((typeof(&GDInstructionOperands_number)) java_virtual_method(this, "number", "number(String|)", (void*) &GDInstructionOperands_number))(this, J_X(java_substring_from(arg, comma + 1))))))); }); }))));
                    case 125:
                        return J_X(J_X(GDUtil_Random(J_F(this->util), J_X(java_double_to_int32(J_X(((typeof(&GDInstructionOperands_number)) java_virtual_method(this, "number", "number(String|)", (void*) &GDInstructionOperands_number))(this, arg)))))));
                    case 126:
                    case 127:
                        return J_X(((double) J_X(({ void* c23_receiver = (void*) (J_L(J_F(this->state)->dialogue)); ((typeof(&GDDialogueTree_optionCount)) java_virtual_method(c23_receiver, "optionCount", "optionCount()", (void*) &GDDialogueTree_optionCount))(c23_receiver); }))));
                    case 128:
                        int32_t angleSeparator = J_X(J_X(GDInstructionOperands_operator(arg, ",")));
                        return J_X(J_X(java_math_IEEEremainder(J_X(({ auto jo26 = J_X(J_X(((typeof(&GDInstructionOperands_number)) java_virtual_method(this, "number", "number(String|)", (void*) &GDInstructionOperands_number))(this, J_X(java_substring(arg, 0, angleSeparator))))); jo26 - J_X(((typeof(&GDInstructionOperands_number)) java_virtual_method(this, "number", "number(String|)", (void*) &GDInstructionOperands_number))(this, J_X(java_substring_from(arg, angleSeparator + 1)))); })), 360.0)));
                    case 129:
                        return J_X(J_X(exp(J_X(((typeof(&GDInstructionOperands_number)) java_virtual_method(this, "number", "number(String|)", (void*) &GDInstructionOperands_number))(this, arg)))));
                    case 130:
                        return J_X(J_X(JAVA_ABS(J_X(((typeof(&GDInstructionOperands_number)) java_virtual_method(this, "number", "number(String|)", (void*) &GDInstructionOperands_number))(this, arg)))));
                    case 131:
                    case 132:
                    case 133:
                    case 134:
                        J_S(({ auto jo27 = J_X(J_L(J_F(this->state)->relativePointer)); auto jo28 = J_X(J_X(({ void* c23_receiver = (void*) (J_F(this->util)); ((typeof(&GDUtil_MouseX1)) java_virtual_method(c23_receiver, "MouseX@1", "MouseX()", (void*) &GDUtil_MouseX1))(c23_receiver); }))); ({ void* c23_receiver = (void*) (jo27); ((typeof(&GDRelativePointer_hover)) java_virtual_method(c23_receiver, "hover", "hover(int|int|)", (void*) &GDRelativePointer_hover))(c23_receiver, jo28, J_X(({ void* c23_receiver = (void*) (J_F(this->util)); ((typeof(&GDUtil_MouseY1)) java_virtual_method(c23_receiver, "MouseY@1", "MouseY()", (void*) &GDUtil_MouseY1))(c23_receiver); }))); }); }));
                        return J_X(J_X((J_X(java_string_endsWith(function, "MovementX")) ? J_L(J_L(J_F(this->state)->relativePointer)->dx) : J_L(J_L(J_F(this->state)->relativePointer)->dy))));
                    case 135:
                    case 136:
                        return J_X(J_L(J_L(J_F(this->state)->relativePointer)->touchSpeed));
                    case 137:
                    case 138:
                    case 139:
                    case 140:
                        return J_X(((double) J_X(({ void* c23_receiver = (void*) (J_F(this->state)); ((typeof(&GDInstructionState_touchCoordinate)) java_virtual_method(c23_receiver, "touchCoordinate", "touchCoordinate(int|boolean|)", (void*) &GDInstructionState_touchCoordinate))(c23_receiver, J_X(java_double_to_int32(J_X(((typeof(&GDInstructionOperands_number)) java_virtual_method(this, "number", "number(String|)", (void*) &GDInstructionOperands_number))(this, arg)))), J_X(((bool) (java_string_endsWith(function, "TouchX"))))); }))));
                    case 141:
                        J_S(J_SETV(axis, J_X(((typeof(&GDInstructionOperands_text)) java_virtual_method(this, "text", "text(String|)", (void*) &GDInstructionOperands_text))(this, arg))));
                        if (J_X(java_string_equals("X", axis))) {
                            return J_X(J_X(-J_X(java_math_IEEEremainder(J_L(J_F(this->state)->cameraPitch), 360))));
                        }
                        if (J_X(java_string_equals("Y", axis))) {
                            return J_X(J_X(java_math_IEEEremainder(J_L(J_F(this->state)->cameraYaw), 360)));
                        }
                        java_throw(J_X(java_exception_new("UnsupportedOperationException", J_X(java_concat("Camera axis ", axis)))));
                    case 142:
                        return J_X(J_X(({ void* c23_receiver = (void*) (J_F(this->state)); ((typeof(&GDInstructionState_timerSeconds)) java_virtual_method(c23_receiver, "timerSeconds", "timerSeconds(String|)", (void*) &GDInstructionState_timerSeconds))(c23_receiver, J_X(((typeof(&GDInstructionOperands_text)) java_virtual_method(this, "text", "text(String|)", (void*) &GDInstructionOperands_text))(this, arg))); })));
                    case 143:
                    case 144:
                        return J_X(J_L(J_F(this->state)->intersectionX));
                    case 145:
                    case 146:
                        return J_X(J_L(J_F(this->state)->intersectionY));
                    case 147:
                    case 148:
                        return J_X(J_X(J_L(J_X(({ GDRecolorizer_Hsl_staticInit(); GDRecolorizer_Hsl_new(J_X(GDInstruction_tintColor(J_X(((typeof(&GDInstructionOperands_text)) java_virtual_method(this, "text", "text(String|)", (void*) &GDInstructionOperands_text))(this, arg))))); }))->hue) * 360.0));
                    case 149:
                    case 150:
                        return J_X(J_X(J_L(J_X(({ GDRecolorizer_Hsl_staticInit(); GDRecolorizer_Hsl_new(J_X(GDInstruction_tintColor(J_X(((typeof(&GDInstructionOperands_text)) java_virtual_method(this, "text", "text(String|)", (void*) &GDInstructionOperands_text))(this, arg))))); }))->saturation) * 100.0));
                    case 151:
                    case 152:
                        return J_X(J_X(J_L(J_X(({ GDRecolorizer_Hsl_staticInit(); GDRecolorizer_Hsl_new(J_X(GDInstruction_tintColor(J_X(((typeof(&GDInstructionOperands_text)) java_virtual_method(this, "text", "text(String|)", (void*) &GDInstructionOperands_text))(this, arg))))); }))->lightness) * 100.0));
                    case 153:
                    case 154:
                        J_S(((typeof(&GDInstructionOperands_collect)) java_virtual_method(this, "collect", "collect(String|ArrayList|)", (void*) &GDInstructionOperands_collect))(this, J_X(java_string_trim(arg)), J_F(this->other)));
                        if (J_X(ArrayList_isEmpty(J_F(this->other)))) {
                            return 0.0;
                        }
                        return J_X(J_X(((typeof(&GDInstructionOperands_numericVariable)) java_virtual_method(this, "numericVariable", "numericVariable(Any|String|)", (void*) &GDInstructionOperands_numericVariable))(this, J_L(J_X(((typeof(&GDInstructionOperands_sourceLayer)) java_virtual_method(this, "sourceLayer", "sourceLayer(ArrayList|)", (void*) &GDInstructionOperands_sourceLayer))(this, J_F(this->other)))->gdObject), J_LS(GDLinkedGrid_staticInit(), GDLinkedGrid_DISTANCE))));
                    case 155:
                    case 156:
                        return J_X(J_X(({ void* c23_receiver = (void*) (J_F(this->state)); ((typeof(&GDInstructionState_frameRate)) java_virtual_method(c23_receiver, "frameRate", "frameRate()", (void*) &GDInstructionState_frameRate))(c23_receiver); })));
                    case 157:
                        return J_X(J_X(({ void* c23_receiver = (void*) (J_F(this->util)); ((typeof(&GDUtil_TimeDelta)) java_virtual_method(c23_receiver, "TimeDelta", "TimeDelta()", (void*) &GDUtil_TimeDelta))(c23_receiver); })));
                    case 158:
                    case 159:
                        {
                            J_VAR(GDGlobals_Channel*, volumeChannel, J_X(({ auto jo29 = J_X((J_X((J_X(java_string_equals("SoundChannelVolume", function)) ? J_L(J_F(this->game)->soundChannels) : J_L(J_F(this->game)->musicChannels))))); HashMap_get(jo29, JAVA_BOX(J_X(java_double_to_int32(J_X(((typeof(&GDInstructionOperands_number)) java_virtual_method(this, "number", "number(String|)", (void*) &GDInstructionOperands_number))(this, arg)))))); })));
                            return J_X(J_X((volumeChannel == nullptr ? 0 : J_X(((double) J_F(volumeChannel->volume)) + J_F(volumeChannel->volumeFraction)))));
                        }
                    case 160:
                        J_S(J_SETV(music, J_X(({ auto jo30 = J_X(J_L(J_F(this->game)->musicChannels)); HashMap_get(jo30, JAVA_BOX(J_X(java_double_to_int32(J_X(((typeof(&GDInstructionOperands_number)) java_virtual_method(this, "number", "number(String|)", (void*) &GDInstructionOperands_number))(this, arg)))))); }))));
                        return J_X(J_X((music == nullptr ? 0 : J_X(((double) J_X(({ void* c23_receiver = (void*) (J_F(music->player)); ((typeof(&PlayerComposite_getMediaTime)) java_virtual_method(c23_receiver, "getMediaTime", "getMediaTime()", (void*) &PlayerComposite_getMediaTime))(c23_receiver); }))) / 1000000.0))));
                    case 161:
                        return J_X(J_X(((double) J_X(({ void* c23_receiver = (void*) (J_F(this->state)); ((typeof(&GDInstructionState_sceneTime)) java_virtual_method(c23_receiver, "sceneTime", "sceneTime()", (void*) &GDInstructionState_sceneTime))(c23_receiver); }))) * 0.001));
                    case 162:
                        return J_X(J_L(J_F(this->state)->timeScale));
                    case 163:
                        return J_X(J_X(((double) java_unbox_double_nullable(J_X(({ auto jo31 = J_X(J_L(J_F(this->state)->layerTimeScale)); HashMap_getOrDefault(jo31, J_X(((typeof(&GDInstructionOperands_text)) java_virtual_method(this, "text", "text(String|)", (void*) &GDInstructionOperands_text))(this, arg)), 1.0); }))))));
                    case 164:
                        return J_X(((double) J_X(({ void* c23_receiver = (void*) (J_F(this->util)); ((typeof(&GDUtil_Time)) java_virtual_method(c23_receiver, "Time", "Time(String|)", (void*) &GDUtil_Time))(c23_receiver, J_X(((typeof(&GDInstructionOperands_text)) java_virtual_method(this, "text", "text(String|)", (void*) &GDInstructionOperands_text))(this, arg))); }))));
                    case 165:
                        return J_X(J_X(({ void* c23_receiver = (void*) (J_F(this->state)); ((typeof(&GDInstructionState_cameraZoom)) java_virtual_method(c23_receiver, "cameraZoom", "cameraZoom(String|)", (void*) &GDInstructionState_cameraZoom))(c23_receiver, J_X(GDInstructionOperands_cameraLayer(this, arg))); })));
                    case 166:
                    case 167:
                        return J_X(J_X(({ auto jo32 = J_X(J_X(({ void* c23_receiver = (void*) (J_F(this->state)); ((typeof(&GDInstructionState_cameraLeft)) java_virtual_method(c23_receiver, "cameraLeft", "cameraLeft(String|)", (void*) &GDInstructionState_cameraLeft))(c23_receiver, J_X(GDInstructionOperands_cameraLayer(this, arg))); }))); ((double) jo32) + J_X(((double) J_X(({ void* c23_receiver = (void*) (J_F(this->util)); ((typeof(&GDUtil_SceneWindowWidth)) java_virtual_method(c23_receiver, "SceneWindowWidth", "SceneWindowWidth()", (void*) &GDUtil_SceneWindowWidth))(c23_receiver); }))) / 2.0); })));
                    case 168:
                    case 169:
                        return J_X(J_X(({ auto jo33 = J_X(J_X(({ void* c23_receiver = (void*) (J_F(this->state)); ((typeof(&GDInstructionState_cameraTop)) java_virtual_method(c23_receiver, "cameraTop", "cameraTop(String|)", (void*) &GDInstructionState_cameraTop))(c23_receiver, J_X(GDInstructionOperands_cameraLayer(this, arg))); }))); ((double) jo33) + J_X(((double) J_X(({ void* c23_receiver = (void*) (J_F(this->util)); ((typeof(&GDUtil_SceneWindowHeight)) java_virtual_method(c23_receiver, "SceneWindowHeight", "SceneWindowHeight()", (void*) &GDUtil_SceneWindowHeight))(c23_receiver); }))) / 2.0); })));
                    case 170:
                    case 171:
                    case 172:
                        return J_X(J_X(((double) java_unbox_double_nullable(J_X(({ auto jo34 = J_X(J_L(J_F(this->state)->cameraAngles)); HashMap_getOrDefault(jo34, J_X(GDInstructionOperands_cameraLayer(this, arg)), 0.0); }))))));
                    case 173:
                        return J_X(((double) J_X(({ void* c23_receiver = (void*) (J_F(this->state)); ((typeof(&GDInstructionState_cameraLeft)) java_virtual_method(c23_receiver, "cameraLeft", "cameraLeft(String|)", (void*) &GDInstructionState_cameraLeft))(c23_receiver, J_X(GDInstructionOperands_cameraLayer(this, arg))); }))));
                    case 174:
                        return J_X(((double) J_X(({ void* c23_receiver = (void*) (J_F(this->state)); ((typeof(&GDInstructionState_cameraTop)) java_virtual_method(c23_receiver, "cameraTop", "cameraTop(String|)", (void*) &GDInstructionState_cameraTop))(c23_receiver, J_X(GDInstructionOperands_cameraLayer(this, arg))); }))));
                    case 175:
                        return J_X(((double) (J_X(({ auto jo35 = J_X(J_X(({ void* c23_receiver = (void*) (J_F(this->state)); ((typeof(&GDInstructionState_cameraLeft)) java_virtual_method(c23_receiver, "cameraLeft", "cameraLeft(String|)", (void*) &GDInstructionState_cameraLeft))(c23_receiver, J_X(GDInstructionOperands_cameraLayer(this, arg))); }))); jo35 + J_X(({ void* c23_receiver = (void*) (J_F(this->util)); ((typeof(&GDUtil_SceneWindowWidth)) java_virtual_method(c23_receiver, "SceneWindowWidth", "SceneWindowWidth()", (void*) &GDUtil_SceneWindowWidth))(c23_receiver); })); })))));
                    case 176:
                        return J_X(((double) (J_X(({ auto jo36 = J_X(J_X(({ void* c23_receiver = (void*) (J_F(this->state)); ((typeof(&GDInstructionState_cameraTop)) java_virtual_method(c23_receiver, "cameraTop", "cameraTop(String|)", (void*) &GDInstructionState_cameraTop))(c23_receiver, J_X(GDInstructionOperands_cameraLayer(this, arg))); }))); jo36 + J_X(({ void* c23_receiver = (void*) (J_F(this->util)); ((typeof(&GDUtil_SceneWindowHeight)) java_virtual_method(c23_receiver, "SceneWindowHeight", "SceneWindowHeight()", (void*) &GDUtil_SceneWindowHeight))(c23_receiver); })); })))));
                    case 177:
                    case 178:
                        int32_t splitAt = J_X(J_X(GDInstructionOperands_operator(arg, ",")));
                        if (splitAt < 0) {
                            return ((double) (-1));
                        }
                        J_S(J_SETV(sourceName, J_X(GDInstructionOperands_path(J_X(java_string_trim(J_X(java_substring(arg, 0, splitAt))))))));
                        J_S(J_SETV(items, J_X(({ void* c23_receiver = (void*) (J_F(this->variables)); ((typeof(&GDInstructionVariables_get)) java_virtual_method(c23_receiver, "get", "get(Any|String|)", (void*) &GDInstructionVariables_get))(c23_receiver, J_X(GDInstructionOperands_scope(this, sourceName)), sourceName); }))));
                        if (J_X(!J_X(Class_isArray(J_X(java_class_of(items)))))) {
                            return ((double) (-1));
                        }
                        double sought = J_X(J_X(((typeof(&GDInstructionOperands_number)) java_virtual_method(this, "number", "number(String|)", (void*) &GDInstructionOperands_number))(this, J_X(java_substring_from(arg, splitAt + 1)))));
                        for (int32_t at = 0; J_X(at < J_X(Array_getLength(items))); at++) {
                            J_VAR(void*, item, J_X(Array_get(items, at)));
                            if (J_X(J_X(java_instanceof(item, "Number")) && J_X(J_X(Number_doubleValue((((Number*) item)))) == sought))) {
                                return ((double) at);
                            }
                        }
                        return ((double) (-1));
                    case 179:
                    case 180:
                    case 181:
                    case 182:
                    case 183:
                        int32_t separator = J_X(J_X(GDInstructionOperands_operator(arg, ",")));
                        if (separator < 0) {
                            return 0.0;
                        }
                        J_S(J_SETV(inventoryName, J_X(((typeof(&GDInstructionOperands_text)) java_virtual_method(this, "text", "text(String|)", (void*) &GDInstructionOperands_text))(this, J_X(java_substring(arg, 0, separator))))));
                        J_S(J_SETV(itemName, J_X(((typeof(&GDInstructionOperands_text)) java_virtual_method(this, "text", "text(String|)", (void*) &GDInstructionOperands_text))(this, J_X(java_substring_from(arg, separator + 1))))));
                        if (J_X((itemName[0] == '\0'))) {
                            return 0.0;
                        }
                        return J_X(J_X(((typeof(&GDInstructionOperands_numericVariable)) java_virtual_method(this, "numericVariable", "numericVariable(Any|String|)", (void*) &GDInstructionOperands_numericVariable))(this, J_F(this->scene), J_X(java_concat(J_X(java_concat(J_X(java_concat(J_X(java_concat("Inventories.", inventoryName)), ".")), itemName)), (J_X((J_X(java_string_endsWith(function, "ItemCapacity")) ? ".Capacity" : ".Count"))))))));
                    case 184:
                        return J_X(((double) J_X(((typeof(&GDInstructionOperands_countInstances)) java_virtual_method(this, "countInstances", "countInstances(String|boolean|)", (void*) &GDInstructionOperands_countInstances))(this, J_X(GDInstructionOperands_path(arg)), false))));
                    case 185:
                        return J_X(((double) J_X(((typeof(&GDInstructionOperands_countInstances)) java_virtual_method(this, "countInstances", "countInstances(String|boolean|)", (void*) &GDInstructionOperands_countInstances))(this, J_X(GDInstructionOperands_path(arg)), true))));
                    case 186:
                        return J_X(((double) J_X(({ auto jo37 = J_X(J_X(GDInstructionOperands_scope(this, arg))); ({ void* c23_receiver = (void*) (J_F(this->variables)); ((typeof(&GDInstructionVariables_count)) java_virtual_method(c23_receiver, "count", "count(Any|String|)", (void*) &GDInstructionVariables_count))(c23_receiver, jo37, J_X((J_X((strstr(arg, "][") != nullptr)) ? J_X(((typeof(&GDInstructionOperands_structurePath)) java_virtual_method(this, "structurePath", "structurePath(String|)", (void*) &GDInstructionOperands_structurePath))(this, arg)) : J_X(GDInstructionOperands_path(arg))))); }); }))));
                    case 187:
                        return J_X(((double) J_X(({ void* c23_receiver = (void*) (J_F(this->variables)); ((typeof(&GDInstructionVariables_count)) java_virtual_method(c23_receiver, "count", "count(Any|String|)", (void*) &GDInstructionVariables_count))(c23_receiver, J_F(this->game), J_X(GDInstructionOperands_path(arg))); }))));
                    default:
                        int32_t dot = J_X(J_X(java_string_indexOf(function, u'.')));
                        if (dot > 0) {
                            J_VAR(const char*, name, J_X(java_substring(function, 0, dot)));
                            J_VAR(const char*, method, J_X(java_substring_from(function, dot + 1)));
                            J_VAR0(GDGameLayer*, layer);
                            if (J_X(J_X(({ auto jo38 = J_X(J_F(this->selected)); (bool) (jo38 < J_X(ArrayList_size(J_F(this->selection)))); })) && J_X(java_string_equals(name, J_L(J_L((J_X(((GDGameLayer*) J_X(ArrayList_get(J_F(this->selection), J_F(this->selected))))))->gdObject)->name))))) {
                                J_S(J_SETV(layer, J_X(ArrayList_get(J_F(this->selection), J_F(this->selected)))));
                            } else {
                                J_S(((typeof(&GDInstructionOperands_collect)) java_virtual_method(this, "collect", "collect(String|ArrayList|)", (void*) &GDInstructionOperands_collect))(this, name, J_F(this->other)));
                                if (J_X(ArrayList_isEmpty(J_F(this->other)))) {
                                    return 0.0;
                                }
                                J_S(J_SETV(layer, J_X(((typeof(&GDInstructionOperands_sourceLayer)) java_virtual_method(this, "sourceLayer", "sourceLayer(ArrayList|)", (void*) &GDInstructionOperands_sourceLayer))(this, J_F(this->other)))));
                            }
                            int32_t behaviorSeparator = J_X(J_X(java_string_indexOf(method, "::")));
                            if (J_X(J_F(layer->dialogueBox) != J_LS(GDDialogueBox_staticInit(), GDDialogueBox_EMPTY))) {
                                if (J_X(java_string_equals(method, "LineCount"))) {
                                    return J_X(((double) J_X(({ void* c23_receiver = (void*) (J_F(layer->dialogueBox)); ((typeof(&GDDialogueBox_lineCount)) java_virtual_method(c23_receiver, "lineCount", "lineCount()", (void*) &GDDialogueBox_lineCount))(c23_receiver); }))));
                                }
                                if (J_X(java_string_equals(method, "CurrentLineIndex"))) {
                                    return J_X(((double) J_X(({ void* c23_receiver = (void*) (J_F(layer->dialogueBox)); ((typeof(&GDDialogueBox_lineIndex)) java_virtual_method(c23_receiver, "lineIndex", "lineIndex()", (void*) &GDDialogueBox_lineIndex))(c23_receiver); }))));
                                }
                            }
                            if (J_X(J_X(J_F(layer->weaponHud) != J_LS(GDWeaponHud_staticInit(), GDWeaponHud_EMPTY)) && J_X(java_string_equals(method, "ActiveSlot")))) {
                                return J_X(J_X(({ void* c23_receiver = (void*) (J_F(layer->weaponHud)); ((typeof(&GDWeaponHud_selected)) java_virtual_method(c23_receiver, "selected", "selected()", (void*) &GDWeaponHud_selected))(c23_receiver); })));
                            }
                            if (J_X(java_string_startsWith(method, "FireBullet::"))) {
                                J_VAR(const char*, stat, J_X(GDInstructionOperands_term(J_X(java_substring_from(method, J_X(((int32_t) strlen("FireBullet::"))))))));
                                if (J_X(java_string_equals(stat, "ReloadTimeLeft"))) {
                                    return J_X(J_X(JAVA_MAX(0, J_X(({ auto jo39 = J_X(J_X(((typeof(&GDInstructionOperands_numericVariable)) java_virtual_method(this, "numericVariable", "numericVariable(Any|String|)", (void*) &GDInstructionOperands_numericVariable))(this, J_F(layer->gdObject), "__behavior.FireBullet.ReloadDuration"))); jo39 - J_X(({ void* c23_receiver = (void*) (J_F(this->state)); ((typeof(&GDInstructionState_readObjectTimer)) java_virtual_method(c23_receiver, "readObjectTimer", "readObjectTimer(GDGameLayer|String|)", (void*) &GDInstructionState_readObjectTimer))(c23_receiver, layer, "__FireBullet.ReloadingTimer"); })); })))));
                                }
                                if (J_X(J_X(J_X(J_X(java_string_equals(stat, "ShotsPerReload")) || J_X(java_string_equals(stat, "ShotsBeforeNextReload"))) || J_X(java_string_equals(stat, "AmmoQuantity"))) || J_X(java_string_equals(stat, "ReloadDuration")))) {
                                    return J_X(J_X(((typeof(&GDInstructionOperands_numericVariable)) java_virtual_method(this, "numericVariable", "numericVariable(Any|String|)", (void*) &GDInstructionOperands_numericVariable))(this, J_F(layer->gdObject), J_X(java_concat("__behavior.FireBullet.", stat)))));
                                }
                            }
                            if (J_X(J_F(layer->upgradePicker) != J_LS(GDUpgradePicker_staticInit(), GDUpgradePicker_EMPTY))) {
                                if (J_X(J_X(java_string_equals(method, "RerollCount")) || J_X(java_string_equals(method, "this.gdUtil.RerollCount")))) {
                                    return J_X(((double) J_L(J_F(layer->upgradePicker)->rerolls)));
                                }
                                if (J_X(J_X(java_string_equals(method, "CardCount")) || J_X(java_string_equals(method, "this.gdUtil.CardCount")))) {
                                    return J_X(((double) J_X(({ void* c23_receiver = (void*) (J_F(layer->upgradePicker)); ((typeof(&GDUpgradePicker_count)) java_virtual_method(c23_receiver, "count", "count()", (void*) &GDUpgradePicker_count))(c23_receiver); }))));
                                }
                            }
                            if (J_X(java_string_startsWith(method, "PlayingCard::"))) {
                                return J_X(J_X(((typeof(&GDInstructionOperands_behaviorValue)) java_virtual_method(this, "behaviorValue", "behaviorValue(GDGameLayer|String|String|)", (void*) &GDInstructionOperands_behaviorValue))(this, layer, function, arg)));
                            }
                            if (J_X(J_X(behaviorSeparator > 0 && J_X(java_string_endsWith(method, "Id"))) && J_X((arg[0] == '\0')))) {
                                J_VAR(const char*, behavior, J_X(java_substring(method, 0, behaviorSeparator + 2)));
                                J_VAR(const char*, property, J_X(GDInstructionOperands_term(J_X(java_substring_from(method, behaviorSeparator + 2)))));
                                return J_X(J_X(((typeof(&GDInstructionOperands_numericVariable)) java_virtual_method(this, "numericVariable", "numericVariable(Any|String|)", (void*) &GDInstructionOperands_numericVariable))(this, J_F(layer->gdObject), J_X(java_concat(behavior, property)))));
                            }
                            if (J_X(J_X(java_string_equals(method, "TweenBehavior::Progress")) || J_X(java_string_equals(method, "TweenBehavior::this.gdUtil.Progress")))) {
                                return J_X(J_X(({ auto jo40 = J_X(J_L(J_F(this->state)->tweens)); auto jo41 = J_X(J_X(((typeof(&GDInstructionOperands_text)) java_virtual_method(this, "text", "text(String|)", (void*) &GDInstructionOperands_text))(this, arg))); ({ void* c23_receiver = (void*) (jo40); ((typeof(&GDPositionTweens_progress)) java_virtual_method(c23_receiver, "progress", "progress(GDGameLayer|String|long|)", (void*) &GDPositionTweens_progress))(c23_receiver, layer, jo41, J_X(({ void* c23_receiver = (void*) (J_F(this->state)); ((typeof(&GDInstructionState_sceneTime)) java_virtual_method(c23_receiver, "sceneTime", "sceneTime()", (void*) &GDInstructionState_sceneTime))(c23_receiver); }))); }); })));
                            }
                            if (J_X(J_X(J_X(java_string_equals("JoystickAngle", method)) || J_X(java_string_equals("JoystickForce", method))) || J_X(java_string_equals("StickAngle", method)))) {
                                return J_X(J_X(({ void* c23_receiver = (void*) (J_F(this->state)); ((typeof(&GDInstructionState_joystick)) java_virtual_method(c23_receiver, "joystick", "joystick(GDGameLayer|boolean|)", (void*) &GDInstructionState_joystick))(c23_receiver, layer, J_X(((bool) ((bool) (!J_X(java_string_equals("JoystickForce", method))))))); })));
                            }
                            if (J_X(J_X(java_string_equals("StickForce", method)) && J_X(java_instanceof(J_F(layer->gdObject), "SoftJoystickInterface")))) {
                                return J_X(J_X(({ void* c23_receiver = (void*) (J_F(this->state)); ((typeof(&GDInstructionState_joystick)) java_virtual_method(c23_receiver, "joystick", "joystick(GDGameLayer|boolean|)", (void*) &GDInstructionState_joystick))(c23_receiver, layer, false); })));
                            }
                            if (J_X(J_X(java_string_equals(method, "PlatformerObject::MaxSpeed")) || J_X(java_string_equals(method, "PlatformerObject::this.gdUtil.MaxSpeed")))) {
                                return J_X(J_X(({ void* c23_receiver = (void*) (J_L(J_F(this->state)->platforms)); ((typeof(&GDPlatformMotion_maximumSpeed)) java_virtual_method(c23_receiver, "maximumSpeed", "maximumSpeed(GDGameLayer|)", (void*) &GDPlatformMotion_maximumSpeed))(c23_receiver, layer); })));
                            }
                            if (J_X(java_string_startsWith(method, "PlatformerObject::"))) {
                                J_VAR(const char*, setting, J_X(java_string_replace(J_X(java_substring_from(method, behaviorSeparator + 2)), "this.gdUtil.", "")));
                                {
                                    J_VAR(const char*, c23Text1, setting);
                                    switch (J_X((J_X(java_string_equals(c23Text1, "Gravity")) ? 0 : J_X((J_X(java_string_equals(c23Text1, "MaxFallingSpeed")) ? 1 : J_X((J_X(java_string_equals(c23Text1, "JumpSustainTime")) ? 2 : J_X((J_X(java_string_equals(c23Text1, "JumpSpeed")) ? 3 : -1))))))))) {
                                        case 0:
                                            return J_X(J_X(({ void* c23_receiver = (void*) (J_L(J_F(this->state)->platforms)); ((typeof(&GDPlatformMotion_gravity2)) java_virtual_method(c23_receiver, "gravity@2", "gravity(GDGameLayer|)", (void*) &GDPlatformMotion_gravity2))(c23_receiver, layer); })));
                                        case 1:
                                            return J_X(J_X(({ void* c23_receiver = (void*) (J_L(J_F(this->state)->platforms)); ((typeof(&GDPlatformMotion_maxFall2)) java_virtual_method(c23_receiver, "maxFall@2", "maxFall(GDGameLayer|)", (void*) &GDPlatformMotion_maxFall2))(c23_receiver, layer); })));
                                        case 2:
                                            return J_X(J_X(({ void* c23_receiver = (void*) (J_L(J_F(this->state)->platforms)); ((typeof(&GDPlatformMotion_sustain2)) java_virtual_method(c23_receiver, "sustain@2", "sustain(GDGameLayer|)", (void*) &GDPlatformMotion_sustain2))(c23_receiver, layer); })));
                                        case 3:
                                            return J_X(J_X(({ void* c23_receiver = (void*) (J_L(J_F(this->state)->platforms)); ((typeof(&GDPlatformMotion_jumpSpeed2)) java_virtual_method(c23_receiver, "jumpSpeed@2", "jumpSpeed(GDGameLayer|)", (void*) &GDPlatformMotion_jumpSpeed2))(c23_receiver, layer); })));
                                    }
                                }
                            }
                            if (J_X(java_string_startsWith(method, "PlatformerEvaluator::"))) {
                                J_VAR(const char*, measurement, J_X(java_string_replace(J_X(java_substring_from(method, behaviorSeparator + 2)), "this.gdUtil.", "")));
                                int32_t jumpSeparator = J_X(J_X(GDInstructionOperands_operator(arg, ",")));
                                if (J_X(J_X(java_string_equals(measurement, "JumpPeakY")) || J_X(java_string_equals(measurement, "JumpPeakTime")))) {
                                    return J_X(J_X(({ auto jo42 = J_X(J_L(J_F(this->state)->platforms)); ({ void* c23_receiver = (void*) (jo42); ((typeof(&GDPlatformMotion_evaluateJump)) java_virtual_method(c23_receiver, "evaluateJump", "evaluateJump(GDGameLayer|String|double|double|)", (void*) &GDPlatformMotion_evaluateJump))(c23_receiver, layer, measurement, 0, J_X(((typeof(&GDInstructionOperands_number)) java_virtual_method(this, "number", "number(String|)", (void*) &GDInstructionOperands_number))(this, arg))); }); })));
                                }
                                if (J_X(jumpSeparator >= 0 && (J_X(J_X(J_X(java_string_equals(measurement, "JumpY")) || J_X(java_string_equals(measurement, "JumpUpTime"))) || J_X(java_string_equals(measurement, "JumpDownTime")))))) {
                                    return J_X(J_X(({ auto jo43 = J_X(J_L(J_F(this->state)->platforms)); auto jo44 = J_X(J_X(((typeof(&GDInstructionOperands_number)) java_virtual_method(this, "number", "number(String|)", (void*) &GDInstructionOperands_number))(this, J_X(java_substring(arg, 0, jumpSeparator))))); ({ void* c23_receiver = (void*) (jo43); ((typeof(&GDPlatformMotion_evaluateJump)) java_virtual_method(c23_receiver, "evaluateJump", "evaluateJump(GDGameLayer|String|double|double|)", (void*) &GDPlatformMotion_evaluateJump))(c23_receiver, layer, measurement, jo44, J_X(((typeof(&GDInstructionOperands_number)) java_virtual_method(this, "number", "number(String|)", (void*) &GDInstructionOperands_number))(this, J_X(java_substring_from(arg, jumpSeparator + 1))))); }); })));
                                }
                            }
                            if (J_X(J_X(java_string_endsWith(method, "::CurrentSpeed")) || J_X(java_string_endsWith(method, "::this.gdUtil.CurrentSpeed")))) {
                                return J_X(J_X(({ void* c23_receiver = (void*) (J_L(J_F(this->state)->platforms)); ((typeof(&GDPlatformMotion_horizontalSpeed)) java_virtual_method(c23_receiver, "horizontalSpeed", "horizontalSpeed(GDGameLayer|)", (void*) &GDPlatformMotion_horizontalSpeed))(c23_receiver, layer); })));
                            }
                            if (J_X(J_X(java_string_startsWith(method, "Physics2::")) || J_X(java_string_startsWith(method, "Physics2Behavior::")))) {
                                J_VAR(const char*, property, J_X(java_string_replace(J_X(java_substring_from(method, J_X(J_X(java_string_indexOf(method, "::")) + 2))), "this.gdUtil.", "")));
                                if (J_X(java_string_equals(property, "TimeScale"))) {
                                    return J_X(J_X(({ void* c23_receiver = (void*) (J_X(({ void* c23_receiver = (void*) (J_F(this->state)); ((typeof(&GDInstructionState_physics)) java_virtual_method(c23_receiver, "physics", "physics()", (void*) &GDInstructionState_physics))(c23_receiver); }))); ((typeof(&GDPhysicsWorld_timeScale1)) java_virtual_method(c23_receiver, "timeScale@1", "timeScale()", (void*) &GDPhysicsWorld_timeScale1))(c23_receiver); })));
                                }
                                if (J_X(J_X((strstr(property, "Joint") != nullptr)) && J_X(!J_X(java_string_equals(property, "JointReactionForce"))))) {
                                    return J_X(J_X(({ auto jo45 = J_X(J_X(({ void* c23_receiver = (void*) (J_F(this->state)); ((typeof(&GDInstructionState_physics)) java_virtual_method(c23_receiver, "physics", "physics()", (void*) &GDInstructionState_physics))(c23_receiver); }))); ({ void* c23_receiver = (void*) (jo45); ((typeof(&GDPhysicsWorld_jointValue)) java_virtual_method(c23_receiver, "jointValue", "jointValue(String|int|)", (void*) &GDPhysicsWorld_jointValue))(c23_receiver, property, J_X(java_double_to_int32(J_X(((typeof(&GDInstructionOperands_number)) java_virtual_method(this, "number", "number(String|)", (void*) &GDInstructionOperands_number))(this, arg))))); }); })));
                                }
                                if (J_X(java_string_equals(property, "Mass"))) {
                                    return J_X(J_X(({ void* c23_receiver = (void*) (J_X(({ void* c23_receiver = (void*) (J_F(this->state)); ((typeof(&GDInstructionState_physics)) java_virtual_method(c23_receiver, "physics", "physics()", (void*) &GDInstructionState_physics))(c23_receiver); }))); ((typeof(&GDPhysicsWorld_mass)) java_virtual_method(c23_receiver, "mass", "mass(GDGameLayer|)", (void*) &GDPhysicsWorld_mass))(c23_receiver, layer); })));
                                }
                                if (J_X(java_string_equals(property, "MassCenterX"))) {
                                    return J_X(J_X(({ void* c23_receiver = (void*) (J_X(({ void* c23_receiver = (void*) (J_F(this->state)); ((typeof(&GDInstructionState_physics)) java_virtual_method(c23_receiver, "physics", "physics()", (void*) &GDInstructionState_physics))(c23_receiver); }))); ((typeof(&GDPhysicsWorld_massCenter)) java_virtual_method(c23_receiver, "massCenter", "massCenter(GDGameLayer|boolean|)", (void*) &GDPhysicsWorld_massCenter))(c23_receiver, layer, true); })));
                                }
                                if (J_X(java_string_equals(property, "MassCenterY"))) {
                                    return J_X(J_X(({ void* c23_receiver = (void*) (J_X(({ void* c23_receiver = (void*) (J_F(this->state)); ((typeof(&GDInstructionState_physics)) java_virtual_method(c23_receiver, "physics", "physics()", (void*) &GDInstructionState_physics))(c23_receiver); }))); ((typeof(&GDPhysicsWorld_massCenter)) java_virtual_method(c23_receiver, "massCenter", "massCenter(GDGameLayer|boolean|)", (void*) &GDPhysicsWorld_massCenter))(c23_receiver, layer, false); })));
                                }
                                if (J_X(java_string_equals(property, "LinearVelocityAngle"))) {
                                    if (J_X(!J_X(({ void* c23_receiver = (void*) (J_X(({ void* c23_receiver = (void*) (J_F(this->state)); ((typeof(&GDInstructionState_physics)) java_virtual_method(c23_receiver, "physics", "physics()", (void*) &GDInstructionState_physics))(c23_receiver); }))); ((typeof(&GDPhysicsWorld_ready)) java_virtual_method(c23_receiver, "ready", "ready()", (void*) &GDPhysicsWorld_ready))(c23_receiver); })))) {
                                        return 0.0;
                                    }
                                    return J_X(J_X(((J_X(({ auto jo46 = J_X(J_X(({ void* c23_receiver = (void*) (J_X(({ void* c23_receiver = (void*) (J_F(this->state)); ((typeof(&GDInstructionState_physics)) java_virtual_method(c23_receiver, "physics", "physics()", (void*) &GDInstructionState_physics))(c23_receiver); }))); ((typeof(&GDPhysicsWorld_velocity3)) java_virtual_method(c23_receiver, "velocity@3", "velocity(GDGameLayer|boolean|)", (void*) &GDPhysicsWorld_velocity3))(c23_receiver, layer, false); }))); atan2(jo46, J_X(({ void* c23_receiver = (void*) (J_X(({ void* c23_receiver = (void*) (J_F(this->state)); ((typeof(&GDInstructionState_physics)) java_virtual_method(c23_receiver, "physics", "physics()", (void*) &GDInstructionState_physics))(c23_receiver); }))); ((typeof(&GDPhysicsWorld_velocity3)) java_virtual_method(c23_receiver, "velocity@3", "velocity(GDGameLayer|boolean|)", (void*) &GDPhysicsWorld_velocity3))(c23_receiver, layer, true); }))); }))) * 180.0 / 3.14159265358979323846)));
                                }
                                if (J_X(J_X(java_string_equals(property, "LinearVelocity")) || J_X(java_string_equals(property, "LinearVelocityLength")))) {
                                    if (J_X(!J_X(({ void* c23_receiver = (void*) (J_X(({ void* c23_receiver = (void*) (J_F(this->state)); ((typeof(&GDInstructionState_physics)) java_virtual_method(c23_receiver, "physics", "physics()", (void*) &GDInstructionState_physics))(c23_receiver); }))); ((typeof(&GDPhysicsWorld_ready)) java_virtual_method(c23_receiver, "ready", "ready()", (void*) &GDPhysicsWorld_ready))(c23_receiver); })))) {
                                        return 0.0;
                                    }
                                    return J_X(J_X(({ auto jo47 = J_X(J_X(({ void* c23_receiver = (void*) (J_X(({ void* c23_receiver = (void*) (J_F(this->state)); ((typeof(&GDInstructionState_physics)) java_virtual_method(c23_receiver, "physics", "physics()", (void*) &GDInstructionState_physics))(c23_receiver); }))); ((typeof(&GDPhysicsWorld_velocity3)) java_virtual_method(c23_receiver, "velocity@3", "velocity(GDGameLayer|boolean|)", (void*) &GDPhysicsWorld_velocity3))(c23_receiver, layer, true); }))); hypot(jo47, J_X(({ void* c23_receiver = (void*) (J_X(({ void* c23_receiver = (void*) (J_F(this->state)); ((typeof(&GDInstructionState_physics)) java_virtual_method(c23_receiver, "physics", "physics()", (void*) &GDInstructionState_physics))(c23_receiver); }))); ((typeof(&GDPhysicsWorld_velocity3)) java_virtual_method(c23_receiver, "velocity@3", "velocity(GDGameLayer|boolean|)", (void*) &GDPhysicsWorld_velocity3))(c23_receiver, layer, false); }))); })));
                                }
                                if (J_X(J_X(java_string_equals(property, "LinearVelocityX")) || J_X(java_string_equals(property, "LinearVelocityY")))) {
                                    if (J_X(({ void* c23_receiver = (void*) (J_X(({ void* c23_receiver = (void*) (J_F(this->state)); ((typeof(&GDInstructionState_physics)) java_virtual_method(c23_receiver, "physics", "physics()", (void*) &GDInstructionState_physics))(c23_receiver); }))); ((typeof(&GDPhysicsWorld_ready)) java_virtual_method(c23_receiver, "ready", "ready()", (void*) &GDPhysicsWorld_ready))(c23_receiver); }))) {
                                        return J_X(J_X(({ void* c23_receiver = (void*) (J_X(({ void* c23_receiver = (void*) (J_F(this->state)); ((typeof(&GDInstructionState_physics)) java_virtual_method(c23_receiver, "physics", "physics()", (void*) &GDInstructionState_physics))(c23_receiver); }))); ((typeof(&GDPhysicsWorld_velocity3)) java_virtual_method(c23_receiver, "velocity@3", "velocity(GDGameLayer|boolean|)", (void*) &GDPhysicsWorld_velocity3))(c23_receiver, layer, J_X(((bool) (java_string_endsWith(property, "X"))))); })));
                                    }
                                }
                            }
                            if (J_X(J_X(java_string_endsWith(method, "::JointReactionForce")) || J_X(java_string_endsWith(method, "::this.gdUtil.JointReactionForce")))) {
                                return J_X(J_X(({ auto jo48 = J_X(J_X(({ void* c23_receiver = (void*) (J_F(this->state)); ((typeof(&GDInstructionState_physics)) java_virtual_method(c23_receiver, "physics", "physics()", (void*) &GDInstructionState_physics))(c23_receiver); }))); ({ void* c23_receiver = (void*) (jo48); ((typeof(&GDPhysicsWorld_reactionForce)) java_virtual_method(c23_receiver, "reactionForce", "reactionForce(int|)", (void*) &GDPhysicsWorld_reactionForce))(c23_receiver, J_X(java_double_to_int32(J_X(((typeof(&GDInstructionOperands_number)) java_virtual_method(this, "number", "number(String|)", (void*) &GDInstructionOperands_number))(this, arg))))); }); })));
                            }
                            if (J_X(java_string_startsWith(method, "RectangleMovement::"))) {
                                return J_X(J_X(({ auto jo49 = J_X(J_F(layer->rectanglePath)); ({ void* c23_receiver = (void*) (jo49); ((typeof(&GDRectanglePath_value)) java_virtual_method(c23_receiver, "value", "value(String|)", (void*) &GDRectanglePath_value))(c23_receiver, J_X(java_string_replace(J_X(java_substring_from(method, J_X(J_X(java_string_lastIndexOf(method, u':')) + 1))), "this.gdUtil.", ""))); }); })));
                            }
                            if (J_X(J_X(java_string_startsWith(method, "SpeedPathMovement::")) && J_X(java_string_endsWith(method, "MovementAngle")))) {
                                return J_X(J_X(({ void* c23_receiver = (void*) (J_L(J_F(this->state)->curves)); ((typeof(&GDCurvePath_angle)) java_virtual_method(c23_receiver, "angle", "angle(GDGameLayer|)", (void*) &GDCurvePath_angle))(c23_receiver, layer); })));
                            }
                            if (J_X(J_X(java_string_startsWith(method, "SpeedPathMovement::")) && J_X(java_string_endsWith(method, "Speed")))) {
                                return J_X(J_X(({ void* c23_receiver = (void*) (J_L(J_F(this->state)->curves)); ((typeof(&GDCurvePath_speed)) java_virtual_method(c23_receiver, "speed", "speed(GDGameLayer|)", (void*) &GDCurvePath_speed))(c23_receiver, layer); })));
                            }
                            if (J_X(J_X(java_string_equals("TopDownMovement::Angle", method)) || J_X(java_string_equals("TopDownMovement::this.gdUtil.Angle", method)))) {
                                return J_X(J_X(({ void* c23_receiver = (void*) (J_L(J_F(this->state)->topDown)); ((typeof(&GDTopDownMotion_angle)) java_virtual_method(c23_receiver, "angle", "angle(GDGameLayer|)", (void*) &GDTopDownMotion_angle))(c23_receiver, layer); })));
                            }
                            if (J_X(J_X(java_string_equals(method, "Territory::Completion")) || J_X(java_string_equals(method, "Territory::this.gdUtil.Completion")))) {
                                return J_X(((double) J_X(({ void* c23_receiver = (void*) (J_F(layer->field)); ((typeof(&GDMarchingField_completion)) java_virtual_method(c23_receiver, "completion", "completion()", (void*) &GDMarchingField_completion))(c23_receiver); }))));
                            }
                            if (J_X(java_string_startsWith(method, "MarchingSquaresBehavior::"))) {
                                J_VAR(const char*, fieldMethod, J_X(GDInstructionOperands_term(J_X(java_substring_from(method, J_X(J_X(java_string_indexOf(method, "::")) + 2))))));
                                if (J_X(java_string_equals("CellWidth", fieldMethod))) {
                                    return J_X(J_X(({ void* c23_receiver = (void*) (J_F(layer->field)); ((typeof(&GDMarchingField_cellWidth)) java_virtual_method(c23_receiver, "cellWidth", "cellWidth()", (void*) &GDMarchingField_cellWidth))(c23_receiver); })));
                                }
                                if (J_X(java_string_equals("CellHeight", fieldMethod))) {
                                    return J_X(J_X(({ void* c23_receiver = (void*) (J_F(layer->field)); ((typeof(&GDMarchingField_cellHeight)) java_virtual_method(c23_receiver, "cellHeight", "cellHeight()", (void*) &GDMarchingField_cellHeight))(c23_receiver); })));
                                }
                                if (J_X(java_string_equals("ContourThreshold", fieldMethod))) {
                                    return J_X(J_X(({ void* c23_receiver = (void*) (J_F(layer->field)); ((typeof(&GDMarchingField_threshold)) java_virtual_method(c23_receiver, "threshold", "threshold()", (void*) &GDMarchingField_threshold))(c23_receiver); })));
                                }
                                if (J_X(java_string_equals("DimensionX", fieldMethod))) {
                                    return J_X(((double) J_X(({ void* c23_receiver = (void*) (J_F(layer->field)); ((typeof(&GDMarchingField_columns)) java_virtual_method(c23_receiver, "columns", "columns()", (void*) &GDMarchingField_columns))(c23_receiver); }))));
                                }
                                if (J_X(java_string_equals("DimensionY", fieldMethod))) {
                                    return J_X(((double) J_X(({ void* c23_receiver = (void*) (J_F(layer->field)); ((typeof(&GDMarchingField_rows)) java_virtual_method(c23_receiver, "rows", "rows()", (void*) &GDMarchingField_rows))(c23_receiver); }))));
                                }
                                if (J_X(J_X(java_string_equals("AreaLeft", fieldMethod)) || J_X(java_string_equals("AreaTop", fieldMethod)))) {
                                    return 0.0;
                                }
                                if (J_X(java_string_equals("AreaRight", fieldMethod))) {
                                    return J_X(((double) J_X(({ void* c23_receiver = (void*) (J_F(layer->field)); ((typeof(&GDMarchingField_width)) java_virtual_method(c23_receiver, "width", "width()", (void*) &GDMarchingField_width))(c23_receiver); }))));
                                }
                                if (J_X(java_string_equals("AreaBottom", fieldMethod))) {
                                    return J_X(((double) J_X(({ void* c23_receiver = (void*) (J_F(layer->field)); ((typeof(&GDMarchingField_height)) java_virtual_method(c23_receiver, "height", "height()", (void*) &GDMarchingField_height))(c23_receiver); }))));
                                }
                                if (J_X(J_X(J_X(java_string_equals("NormalX", fieldMethod)) || J_X(java_string_equals("NormalY", fieldMethod))) || J_X(java_string_equals("NormalZ", fieldMethod)))) {
                                    int32_t normalSeparator = J_X(J_X(GDInstructionOperands_operator(arg, ",")));
                                    return J_X(J_X(({ auto jo50 = J_X(J_F(layer->field)); auto jo51 = J_X(J_X(((typeof(&GDInstructionOperands_number)) java_virtual_method(this, "number", "number(String|)", (void*) &GDInstructionOperands_number))(this, J_X(java_substring(arg, 0, normalSeparator))))); ({ void* c23_receiver = (void*) (jo50); ((typeof(&GDMarchingField_normal)) java_virtual_method(c23_receiver, "normal", "normal(double|double|int|)", (void*) &GDMarchingField_normal))(c23_receiver, jo51, J_X(((typeof(&GDInstructionOperands_number)) java_virtual_method(this, "number", "number(String|)", (void*) &GDInstructionOperands_number))(this, J_X(java_substring_from(arg, normalSeparator + 1)))), J_X(J_X(java_string_charAt(fieldMethod, 6)) - u'X')); }); })));
                                }
                                if (J_X(java_string_equals("FieldValue", fieldMethod))) {
                                    int32_t pointComma = J_X(J_X(GDInstructionOperands_operator(arg, ",")));
                                    return J_X(J_X(({ auto jo52 = J_X(J_F(layer->field)); auto jo53 = J_X(J_X(((typeof(&GDInstructionOperands_number)) java_virtual_method(this, "number", "number(String|)", (void*) &GDInstructionOperands_number))(this, J_X(java_substring(arg, 0, pointComma))))); ({ void* c23_receiver = (void*) (jo52); ((typeof(&GDMarchingField_valueAt)) java_virtual_method(c23_receiver, "valueAt", "valueAt(double|double|)", (void*) &GDMarchingField_valueAt))(c23_receiver, jo53, J_X(((typeof(&GDInstructionOperands_number)) java_virtual_method(this, "number", "number(String|)", (void*) &GDInstructionOperands_number))(this, J_X(java_substring_from(arg, pointComma + 1))))); }); })));
                                }
                            }
                            if (J_X(J_X(J_X((strstr(method, "::") != nullptr)) && J_X(!J_X(java_string_startsWith(method, "DraggableSliderControl::")))) && J_X(!J_X(java_string_startsWith(method, "Physics2::this.gdUtil.LinearVelocity"))))) {
                                return J_X(J_X(((typeof(&GDInstructionOperands_behaviorValue)) java_virtual_method(this, "behaviorValue", "behaviorValue(GDGameLayer|String|String|)", (void*) &GDInstructionOperands_behaviorValue))(this, layer, function, arg)));
                            }
                            if (J_X(J_X(java_string_equals(method, "Charges")) || J_X(java_string_equals(method, "this.gdUtil.Charges")))) {
                                return J_X(((double) J_X(({ auto jo54 = J_X(J_F(layer->abilities)); ({ void* c23_receiver = (void*) (jo54); ((typeof(&GDAbilityBar_charges)) java_virtual_method(c23_receiver, "charges", "charges(String|)", (void*) &GDAbilityBar_charges))(c23_receiver, J_X(((typeof(&GDInstructionOperands_text)) java_virtual_method(this, "text", "text(String|)", (void*) &GDInstructionOperands_text))(this, arg))); }); }))));
                            }
                            if (J_X(java_string_equals(method, "ForceLength"))) {
                                return J_X(J_X(({ void* c23_receiver = (void*) (J_L(J_F(this->state)->eventForces)); ((typeof(&GDEventForces_speed)) java_virtual_method(c23_receiver, "speed", "speed(GDGameLayer|)", (void*) &GDEventForces_speed))(c23_receiver, layer); })));
                            }
                            if (J_X(J_X(java_string_equals(method, "ForceX")) || J_X(java_string_equals(method, "ForceY")))) {
                                return J_X(J_X(({ void* c23_receiver = (void*) (J_L(J_F(this->state)->eventForces)); ((typeof(&GDEventForces_component)) java_virtual_method(c23_receiver, "component", "component(GDGameLayer|boolean|long|)", (void*) &GDEventForces_component))(c23_receiver, layer, J_X(((bool) (java_string_equals(method, "ForceX")))), J_X(({ void* c23_receiver = (void*) (J_F(this->state)); ((typeof(&GDInstructionState_frameIndex)) java_virtual_method(c23_receiver, "frameIndex", "frameIndex()", (void*) &GDInstructionState_frameIndex))(c23_receiver); }))); })));
                            }
                            if (J_X(java_string_equals(method, "ForceAngle"))) {
                                return J_X(J_X(({ void* c23_receiver = (void*) (J_L(J_F(this->state)->eventForces)); ((typeof(&GDEventForces_angle)) java_virtual_method(c23_receiver, "angle", "angle(GDGameLayer|)", (void*) &GDEventForces_angle))(c23_receiver, layer); })));
                            }
                            if (J_X(java_string_equals(method, "ObjectTimerElapsedTime"))) {
                                return J_X(J_X(({ void* c23_receiver = (void*) (J_F(this->state)); ((typeof(&GDInstructionState_readObjectTimer)) java_virtual_method(c23_receiver, "readObjectTimer", "readObjectTimer(GDGameLayer|String|)", (void*) &GDInstructionState_readObjectTimer))(c23_receiver, layer, J_X(((typeof(&GDInstructionOperands_text)) java_virtual_method(this, "text", "text(String|)", (void*) &GDInstructionOperands_text))(this, arg))); })));
                            }
                            if (J_X(java_string_equals(method, "AngleToObject"))) {
                                J_S(((typeof(&GDInstructionOperands_collect)) java_virtual_method(this, "collect", "collect(String|ArrayList|)", (void*) &GDInstructionOperands_collect))(this, J_X(java_string_trim(arg)), J_F(this->other)));
                                if (J_X(ArrayList_isEmpty(J_F(this->other)))) {
                                    return 0.0;
                                }
                                J_VAR(GDObject*, center, J_L(J_X(((typeof(&GDInstructionOperands_sourceLayer)) java_virtual_method(this, "sourceLayer", "sourceLayer(ArrayList|)", (void*) &GDInstructionOperands_sourceLayer))(this, J_F(this->other)))->gdObject));
                                return J_X(J_X(((J_X(atan2(J_X(J_X(({ void* c23_receiver = (void*) (center); ((typeof(&GDObject_CenterY)) java_virtual_method(c23_receiver, "CenterY", "CenterY()", (void*) &GDObject_CenterY))(c23_receiver); })) - J_X(({ void* c23_receiver = (void*) (J_F(layer->gdObject)); ((typeof(&GDObject_CenterY)) java_virtual_method(c23_receiver, "CenterY", "CenterY()", (void*) &GDObject_CenterY))(c23_receiver); }))), J_X(J_X(({ void* c23_receiver = (void*) (center); ((typeof(&GDObject_CenterX)) java_virtual_method(c23_receiver, "CenterX", "CenterX()", (void*) &GDObject_CenterX))(c23_receiver); })) - J_X(({ void* c23_receiver = (void*) (J_F(layer->gdObject)); ((typeof(&GDObject_CenterX)) java_virtual_method(c23_receiver, "CenterX", "CenterX()", (void*) &GDObject_CenterX))(c23_receiver); })))))) * 180.0 / 3.14159265358979323846)));
                            }
                            if (J_X(java_string_equals(method, "AngleToPosition"))) {
                                int32_t angleSeparatorForPoint = J_X(J_X(GDInstructionOperands_operator(arg, ",")));
                                return J_X(J_X(((J_X(({ auto jo55 = J_X(J_X(({ auto jo56 = J_X(J_X(((typeof(&GDInstructionOperands_number)) java_virtual_method(this, "number", "number(String|)", (void*) &GDInstructionOperands_number))(this, J_X(java_substring_from(arg, angleSeparatorForPoint + 1))))); jo56 - ((double) J_X(({ void* c23_receiver = (void*) (J_F(layer->gdObject)); ((typeof(&GDObject_CenterY)) java_virtual_method(c23_receiver, "CenterY", "CenterY()", (void*) &GDObject_CenterY))(c23_receiver); }))); }))); atan2(jo55, J_X(({ auto jo57 = J_X(J_X(((typeof(&GDInstructionOperands_number)) java_virtual_method(this, "number", "number(String|)", (void*) &GDInstructionOperands_number))(this, J_X(java_substring(arg, 0, angleSeparatorForPoint))))); jo57 - ((double) J_X(({ void* c23_receiver = (void*) (J_F(layer->gdObject)); ((typeof(&GDObject_CenterX)) java_virtual_method(c23_receiver, "CenterX", "CenterX()", (void*) &GDObject_CenterX))(c23_receiver); }))); }))); }))) * 180.0 / 3.14159265358979323846)));
                            }
                            if (J_X(java_string_equals(method, "VariableChildCount"))) {
                                return J_X(((double) J_X(({ auto jo58 = J_X(J_F(layer->gdObject)); ({ void* c23_receiver = (void*) (J_F(this->variables)); ((typeof(&GDInstructionVariables_count)) java_virtual_method(c23_receiver, "count", "count(Any|String|)", (void*) &GDInstructionVariables_count))(c23_receiver, jo58, J_X(GDInstructionOperands_path(arg))); }); }))));
                            }
                            if (J_X(java_string_equals(method, "Sprite"))) {
                                return J_X(J_X(({ void* c23_receiver = (void*) (J_X(({ void* c23_receiver = (void*) (layer); ((typeof(&GDGameLayer_getIndexedAnimationInterface)) java_virtual_method(c23_receiver, "getIndexedAnimationInterface", "getIndexedAnimationInterface()", (void*) &GDGameLayer_getIndexedAnimationInterface))(c23_receiver); }))); ((typeof(&IndexedAnimation_getFrame)) java_virtual_method(c23_receiver, "getFrame", "getFrame()", (void*) &IndexedAnimation_getFrame))(c23_receiver); })));
                            }
                            if (J_X(java_string_equals(method, "XOffset"))) {
                                return J_X(J_F(layer->textureOffsetX));
                            }
                            if (J_X(java_string_equals(method, "YOffset"))) {
                                return J_X(J_F(layer->textureOffsetY));
                            }
                            if (J_X(java_string_equals(method, "ClaimedReward"))) {
                                return J_X(J_X(((typeof(&GDInstructionOperands_numericVariable)) java_virtual_method(this, "numericVariable", "numericVariable(Any|String|)", (void*) &GDInstructionOperands_numericVariable))(this, J_F(layer->gdObject), "ClaimedAmount")));
                            }
                            if (J_X(java_string_equals(method, "ActiveSlot"))) {
                                return J_X(J_X(((typeof(&GDInstructionOperands_numericVariable)) java_virtual_method(this, "numericVariable", "numericVariable(Any|String|)", (void*) &GDInstructionOperands_numericVariable))(this, J_F(layer->gdObject), "ActiveSlotNum")));
                            }
                            if (J_X(java_string_equals(method, "Variable"))) {
                                return J_X(J_X(((typeof(&GDInstructionOperands_numericVariable)) java_virtual_method(this, "numericVariable", "numericVariable(Any|String|)", (void*) &GDInstructionOperands_numericVariable))(this, J_F(layer->gdObject), arg)));
                            }
                            if (J_X(java_string_equals("Physics2::this.gdUtil.LinearVelocityX", method))) {
                                return J_X(((double) J_X(({ void* c23_receiver = (void*) (layer); ((typeof(&GDGameLayer_isMovingX)) java_virtual_method(c23_receiver, "isMovingX", "isMovingX()", (void*) &GDGameLayer_isMovingX))(c23_receiver); }))));
                            }
                            if (J_X(java_string_equals("Physics2::this.gdUtil.LinearVelocityY", method))) {
                                return J_X(((double) J_X(({ void* c23_receiver = (void*) (layer); ((typeof(&GDGameLayer_isMovingY)) java_virtual_method(c23_receiver, "isMovingY", "isMovingY()", (void*) &GDGameLayer_isMovingY))(c23_receiver); }))));
                            }
                            if (J_X(java_string_equals("DistanceToPosition", method))) {
                                int32_t distanceComma = J_X(J_X(GDInstructionOperands_operator(arg, ",")));
                                return J_X(J_X(({ auto jo59 = J_X(J_X(({ auto jo60 = J_X(J_X(((typeof(&GDInstructionOperands_number)) java_virtual_method(this, "number", "number(String|)", (void*) &GDInstructionOperands_number))(this, J_X(java_substring(arg, 0, distanceComma))))); jo60 - ((double) J_X(({ void* c23_receiver = (void*) (J_F(layer->gdObject)); ((typeof(&GDObject_CenterX)) java_virtual_method(c23_receiver, "CenterX", "CenterX()", (void*) &GDObject_CenterX))(c23_receiver); }))); }))); hypot(jo59, J_X(({ auto jo61 = J_X(J_X(((typeof(&GDInstructionOperands_number)) java_virtual_method(this, "number", "number(String|)", (void*) &GDInstructionOperands_number))(this, J_X(java_substring_from(arg, distanceComma + 1))))); jo61 - ((double) J_X(({ void* c23_receiver = (void*) (J_F(layer->gdObject)); ((typeof(&GDObject_CenterY)) java_virtual_method(c23_receiver, "CenterY", "CenterY()", (void*) &GDObject_CenterY))(c23_receiver); }))); }))); })));
                            }
                            if (J_X(java_string_equals("Distance", method))) {
                                J_S(((typeof(&GDInstructionOperands_collect)) java_virtual_method(this, "collect", "collect(String|ArrayList|)", (void*) &GDInstructionOperands_collect))(this, arg, J_F(this->other)));
                                if (J_X(ArrayList_isEmpty(J_F(this->other)))) {
                                    return 0.0;
                                }
                                J_VAR(GDObject*, target, J_L((J_X(((GDGameLayer*) J_X(ArrayList_get(J_F(this->other), 0)))))->gdObject));
                                return J_X(J_X(hypot(J_X(J_X(({ void* c23_receiver = (void*) (target); ((typeof(&GDObject_CenterX)) java_virtual_method(c23_receiver, "CenterX", "CenterX()", (void*) &GDObject_CenterX))(c23_receiver); })) - J_X(({ void* c23_receiver = (void*) (J_F(layer->gdObject)); ((typeof(&GDObject_CenterX)) java_virtual_method(c23_receiver, "CenterX", "CenterX()", (void*) &GDObject_CenterX))(c23_receiver); }))), J_X(J_X(({ void* c23_receiver = (void*) (target); ((typeof(&GDObject_CenterY)) java_virtual_method(c23_receiver, "CenterY", "CenterY()", (void*) &GDObject_CenterY))(c23_receiver); })) - J_X(({ void* c23_receiver = (void*) (J_F(layer->gdObject)); ((typeof(&GDObject_CenterY)) java_virtual_method(c23_receiver, "CenterY", "CenterY()", (void*) &GDObject_CenterY))(c23_receiver); }))))));
                            }
                            if (J_X(java_string_equals("ChosenLevel", method))) {
                                return J_X(((double) J_L(J_F(layer->selector)->chosen)));
                            }
                            if (J_X(java_string_equals("ItemLevel", method))) {
                                return J_X(((double) J_X(({ auto jo62 = J_X(J_F(layer->shop)); ({ void* c23_receiver = (void*) (jo62); ((typeof(&GDShopDialog_level)) java_virtual_method(c23_receiver, "level", "level(String|)", (void*) &GDShopDialog_level))(c23_receiver, J_X(((typeof(&GDInstructionOperands_text)) java_virtual_method(this, "text", "text(String|)", (void*) &GDInstructionOperands_text))(this, arg))); }); }))));
                            }
                            if (J_X(java_string_equals("Money", method))) {
                                return J_X(((double) J_X(({ auto jo63 = J_X(J_F(layer->shop)); ({ void* c23_receiver = (void*) (jo63); ((typeof(&GDShopDialog_money2)) java_virtual_method(c23_receiver, "money@2", "money(String|)", (void*) &GDShopDialog_money2))(c23_receiver, J_X(((typeof(&GDInstructionOperands_text)) java_virtual_method(this, "text", "text(String|)", (void*) &GDInstructionOperands_text))(this, arg))); }); }))));
                            }
                            if (J_X(J_X(java_string_equals("Scale::Value", method)) || J_X(java_string_equals("Scale::this.gdUtil.Value", method)))) {
                                return J_X(J_L(J_F(layer->gdObject)->scaleX));
                            }
                            if (J_X(J_X(java_string_equals("Value", method)) || J_X(java_string_equals("this.gdUtil.Value", method)))) {
                                return J_X(J_X(({ void* c23_receiver = (void*) (J_L(J_F(this->state)->panelControls)); ((typeof(&GDPanelControls_get)) java_virtual_method(c23_receiver, "get", "get(GDGameLayer|)", (void*) &GDPanelControls_get))(c23_receiver, layer); })));
                            }
                            if (J_X(J_X(java_string_equals("DraggableSliderControl::this.gdUtil.Value", method)) || J_X(java_string_equals("DraggableSliderControl::Value", method)))) {
                                return J_X(J_X(((double) java_unbox_double_nullable(J_X(WeakHashMap_getOrDefault(J_L(J_F(this->state)->sliderValues), layer, 0.0))))));
                            }
                            if (J_X(J_X((J_X(J_X(java_string_equals("PointX", method)) || J_X(java_string_equals("PointY", method)))) && J_X(({ void* c23_receiver = (void*) (J_F(this->state)); ((typeof(&GDInstructionState_hasPhysics)) java_virtual_method(c23_receiver, "hasPhysics", "hasPhysics()", (void*) &GDInstructionState_hasPhysics))(c23_receiver); }))) && J_X(({ auto jo64 = J_X(J_X(({ void* c23_receiver = (void*) (J_F(this->state)); ((typeof(&GDInstructionState_physics)) java_virtual_method(c23_receiver, "physics", "physics()", (void*) &GDInstructionState_physics))(c23_receiver); }))); ({ void* c23_receiver = (void*) (jo64); ((typeof(&GDPhysicsWorld_hasAnchor)) java_virtual_method(c23_receiver, "hasAnchor", "hasAnchor(GDGameLayer|String|)", (void*) &GDPhysicsWorld_hasAnchor))(c23_receiver, layer, J_X(GDInstructionOperands_path(J_X(GDInstructionOperands_unquote(arg))))); }); })))) {
                                return J_X(J_X(({ auto jo65 = J_X(J_X(({ void* c23_receiver = (void*) (J_F(this->state)); ((typeof(&GDInstructionState_physics)) java_virtual_method(c23_receiver, "physics", "physics()", (void*) &GDInstructionState_physics))(c23_receiver); }))); ({ void* c23_receiver = (void*) (jo65); ((typeof(&GDPhysicsWorld_anchorValue)) java_virtual_method(c23_receiver, "anchorValue", "anchorValue(GDGameLayer|String|boolean|)", (void*) &GDPhysicsWorld_anchorValue))(c23_receiver, layer, J_X(GDInstructionOperands_path(J_X(GDInstructionOperands_unquote(arg)))), J_X(((bool) (java_string_equals("PointX", method))))); }); })));
                            }
                            if (J_X(J_X(java_string_equals("PointX", method)) || J_X(java_string_equals("PointY", method)))) {
                                bool horizontal = J_X(J_X(java_string_equals("PointX", method)));
                                J_VAR(const char*, point, J_X(GDInstructionOperands_path(J_X(GDInstructionOperands_unquote(arg)))));
                                if (J_X(J_X(({ void* c23_receiver = (void*) (J_F(this->state)); ((typeof(&GDInstructionState_hasOffsetOrigin)) java_virtual_method(c23_receiver, "hasOffsetOrigin", "hasOffsetOrigin(GDObject|String|)", (void*) &GDInstructionState_hasOffsetOrigin))(c23_receiver, J_F(layer->gdObject), point); })) && J_X(!J_X(({ void* c23_receiver = (void*) (J_L(J_F(this->state)->platforms)); ((typeof(&GDPlatformMotion_usesLayerBounds)) java_virtual_method(c23_receiver, "usesLayerBounds", "usesLayerBounds(GDGameLayer|)", (void*) &GDPlatformMotion_usesLayerBounds))(c23_receiver, layer); }))))) {
                                    return J_X(((double) J_X(({ void* c23_receiver = (void*) (J_F(this->state)); ((typeof(&GDInstructionState_spriteWorldPoint)) java_virtual_method(c23_receiver, "spriteWorldPoint", "spriteWorldPoint(GDObject|String|boolean|)", (void*) &GDInstructionState_spriteWorldPoint))(c23_receiver, J_F(layer->gdObject), point, horizontal); }))));
                                }
                                int32_t coordinate = J_X(J_X(({ void* c23_receiver = (void*) (J_F(this->state)); ((typeof(&GDInstructionState_pointOffset)) java_virtual_method(c23_receiver, "pointOffset", "pointOffset(GDGameLayer|String|int|int|)", (void*) &GDInstructionState_pointOffset))(c23_receiver, layer, point, (horizontal ? 0 : 1), J_X((horizontal ? J_F(this->pointOffsetX) : J_F(this->pointOffsetY)))); })));
                                float scale = J_X(J_X((horizontal ? J_L(J_F(layer->gdObject)->scaleX) : J_L(J_F(layer->gdObject)->scaleY))));
                                int32_t offset = J_X(J_X(JAVA_ROUND(J_X(J_X(JAVA_ABS(scale)) * coordinate))));
                                int32_t dimension = J_X(J_X((horizontal ? J_L(J_F(layer->gdObject)->width) : J_L(J_F(layer->gdObject)->height))));
                                return J_X(((double) (J_X((J_X((horizontal ? J_X(({ void* c23_receiver = (void*) (layer); ((typeof(&AllBinaryLayer_getXP)) java_virtual_method(c23_receiver, "getXP", "getXP()", (void*) &AllBinaryLayer_getXP))(c23_receiver); })) : J_X(({ void* c23_receiver = (void*) (layer); ((typeof(&AllBinaryLayer_getYP)) java_virtual_method(c23_receiver, "getYP", "getYP()", (void*) &AllBinaryLayer_getYP))(c23_receiver); }))))) + ((scale < 0.0f ? dimension - offset : offset))))));
                            }
                            return J_X(J_X(((typeof(&GDInstructionOperands_expressionProperty)) java_virtual_method(this, "expressionProperty", "expressionProperty(GDObject|String|)", (void*) &GDInstructionOperands_expressionProperty))(this, J_F(layer->gdObject), method)));
                        }
                } }
            }
            java_throw(J_X(java_exception_new("IllegalArgumentException", J_X(java_concat("Unsupported numeric expression ", expression)))));
        }
        if (J_X(HashMap_containsKey(J_F(this->arguments), expression))) {
            return J_X(J_X(java_parse_double(J_X(java_to_string(J_X(HashMap_get(J_F(this->arguments), expression)))))));
        }
        if (J_X(HashMap_containsKey(J_L(J_F(this->state)->eventNumbers), expression))) {
            return J_X(J_X(((double) java_unbox_double_nullable(J_X(HashMap_get(J_L(J_F(this->state)->eventNumbers), expression))))));
        }
        int32_t arrayStart = J_X(J_X(java_string_indexOf(expression, u'[')));
        int32_t arrayEnd = J_X(J_X(java_string_indexOf(expression, "].", arrayStart + 1)));
        if (J_X(arrayStart > 0 && arrayEnd > arrayStart && J_X(!J_X(HashMap_isEmpty(J_L(J_F(this->state)->structureStrings)))))) {
            J_VAR(const char*, arrayName, J_X(GDInstructionOperands_path(J_X(java_substring(expression, 0, arrayStart)))));
            int32_t item = J_X(J_X(java_double_to_int32(J_X(((typeof(&GDInstructionOperands_number)) java_virtual_method(this, "number", "number(String|)", (void*) &GDInstructionOperands_number))(this, J_X(java_substring(expression, arrayStart + 1, arrayEnd)))))));
            J_VAR(const char*, key, J_X(java_concat(J_X(java_concat(J_X(java_concat(arrayName, java_string_of_char(u'['))), java_string_of(item))), J_X(java_substring_from(expression, arrayEnd)))));
            if (J_X(HashMap_containsKey(J_L(J_F(this->state)->structureStrings), key))) {
                J_VAR(const char*, valueText, J_X(HashMap_get(J_L(J_F(this->state)->structureStrings), key)));
                return J_X(J_X((J_X((valueText[0] == '\0')) ? 0 : J_X(java_parse_double(valueText)))));
            }
        }
        int32_t dot = J_X(J_X(java_string_indexOf(expression, u'.')));
        if (J_X(dot > 0 && J_X(!J_X(java_string_startsWith(expression, "this."))))) {
            J_S(((typeof(&GDInstructionOperands_collect)) java_virtual_method(this, "collect", "collect(String|ArrayList|)", (void*) &GDInstructionOperands_collect))(this, J_X(java_substring(expression, 0, dot)), J_F(this->other)));
            if (J_X(!J_X(ArrayList_isEmpty(J_F(this->other))))) {
                J_VAR(GDObject*, owner, J_L(J_X(((typeof(&GDInstructionOperands_sourceLayer)) java_virtual_method(this, "sourceLayer", "sourceLayer(ArrayList|)", (void*) &GDInstructionOperands_sourceLayer))(this, J_F(this->other)))->gdObject));
                J_VAR(const char*, path, J_X(java_substring_from(expression, dot + 1)));
                int32_t bracket = J_X(J_X(java_string_indexOf(path, u'[')));
                if (J_X(bracket > 0 && J_X(java_string_endsWith(path, "]")))) {
                    J_VAR(const char*, fieldName, J_X(java_substring(path, 0, bracket)));
                    if (J_X(!J_X(({ void* c23_receiver = (void*) (J_F(this->variables)); ((typeof(&GDInstructionVariables_has)) java_virtual_method(c23_receiver, "has", "has(Any|String|)", (void*) &GDInstructionVariables_has))(c23_receiver, owner, fieldName); })))) {
                        return 0.0;
                    }
                    J_VAR(void*, array, J_X(({ void* c23_receiver = (void*) (J_F(this->variables)); ((typeof(&GDInstructionVariables_get)) java_virtual_method(c23_receiver, "get", "get(Any|String|)", (void*) &GDInstructionVariables_get))(c23_receiver, owner, fieldName); })));
                    int32_t index = J_X(J_X(java_double_to_int32(J_X(((typeof(&GDInstructionOperands_number)) java_virtual_method(this, "number", "number(String|)", (void*) &GDInstructionOperands_number))(this, J_X(java_substring(path, bracket + 1, J_X(J_X(((int32_t) strlen(path))) - 1))))))));
                    if (J_X(J_X(J_X(!J_X(Class_isArray(J_X(java_class_of(array))))) || index < 0) || J_X(index >= J_X(Array_getLength(array))))) {
                        return 0.0;
                    }
                    return J_X(J_X(java_parse_double(J_X(java_to_string(J_X(Array_get(array, index)))))));
                }
                return J_X(J_X(((typeof(&GDInstructionOperands_numericVariable)) java_virtual_method(this, "numericVariable", "numericVariable(Any|String|)", (void*) &GDInstructionOperands_numericVariable))(this, owner, path)));
            }
        }
        int32_t bracketStart = J_X(J_X(java_string_indexOf(expression, u'[')));
        if (J_X(bracketStart > 0 && J_X(java_string_endsWith(expression, "]")))) {
            J_VAR(const char*, container, J_X(java_substring(expression, 0, bracketStart)));
            J_VAR(void*, parent, J_X(GDInstructionOperands_scope(this, container)));
            J_VAR(const char*, field, J_X(GDInstructionOperands_path(container)));
            if (J_X(!J_X(({ void* c23_receiver = (void*) (J_F(this->variables)); ((typeof(&GDInstructionVariables_has)) java_virtual_method(c23_receiver, "has", "has(Any|String|)", (void*) &GDInstructionVariables_has))(c23_receiver, parent, field); })))) {
                return 0.0;
            }
            J_VAR(void*, values, J_X(({ void* c23_receiver = (void*) (J_F(this->variables)); ((typeof(&GDInstructionVariables_get)) java_virtual_method(c23_receiver, "get", "get(Any|String|)", (void*) &GDInstructionVariables_get))(c23_receiver, parent, field); })));
            if (J_X(J_X(!J_X(Class_isArray(J_X(java_class_of(values))))) && J_X((strstr(J_X(java_substring_from(expression, bracketStart)), ".") != nullptr)))) {
                return J_X(J_X(((typeof(&GDInstructionOperands_numericVariable)) java_virtual_method(this, "numericVariable", "numericVariable(Any|String|)", (void*) &GDInstructionOperands_numericVariable))(this, parent, J_X(((typeof(&GDInstructionOperands_structurePath)) java_virtual_method(this, "structurePath", "structurePath(String|)", (void*) &GDInstructionOperands_structurePath))(this, expression)))));
            }
            int32_t nested = J_X(J_X(java_string_indexOf(expression, "][", bracketStart + 1)));
            if (J_X(nested > 0 && J_X(java_is_array_of(values, sizeof(*((const char***) nullptr)))))) {
                int32_t row = J_X(J_X(java_double_to_int32(J_X(((typeof(&GDInstructionOperands_number)) java_virtual_method(this, "number", "number(String|)", (void*) &GDInstructionOperands_number))(this, J_X(java_substring(expression, bracketStart + 1, nested)))))));
                int32_t col = J_X(J_X(java_double_to_int32(J_X(((typeof(&GDInstructionOperands_number)) java_virtual_method(this, "number", "number(String|)", (void*) &GDInstructionOperands_number))(this, J_X(java_substring(expression, nested + 2, J_X(J_X(((int32_t) strlen(expression))) - 1))))))));
                J_VAR(const char***, rows, ((const char***) values));
                if (J_X(J_X(J_X(row < 0 || J_X(row >= J_X(java_array_length(rows)))) || col < 0) || J_X(col >= J_X(java_array_length(J_F((*JAVA_AT(rows, row)))))))) {
                    return 0.0;
                }
                return J_X(J_X(java_parse_double(J_L((*JAVA_AT(J_F((*JAVA_AT(rows, row))), col))))));
            }
            int32_t index = J_X(J_X(java_double_to_int32(J_X(((typeof(&GDInstructionOperands_number)) java_virtual_method(this, "number", "number(String|)", (void*) &GDInstructionOperands_number))(this, J_X(java_substring(expression, bracketStart + 1, J_X(J_X(((int32_t) strlen(expression))) - 1))))))));
            if (J_X(J_X(J_X(!J_X(Class_isArray(J_X(java_class_of(values))))) || index < 0) || J_X(index >= J_X(Array_getLength(values))))) {
                return 0.0;
            }
            J_VAR(void*, entry, J_X(Array_get(values, index)));
            if (entry == nullptr) {
                return 0.0;
            }
            if (J_X(java_instanceof(entry, "Number"))) {
                return J_X(J_X(Number_doubleValue((((Number*) entry)))));
            }
            return J_X(J_X(java_parse_double(J_X(java_to_string(entry)))));
        }
        return J_X(J_X(({ auto jo66 = J_X(J_X(GDInstructionOperands_scope(this, expression))); ((typeof(&GDInstructionOperands_numericVariable)) java_virtual_method(this, "numericVariable", "numericVariable(Any|String|)", (void*) &GDInstructionOperands_numericVariable))(this, jo66, J_X(GDInstructionOperands_path(expression))); })));
}


JAVA_REFS_OF(GDInstructionOperands_PositionFilter, nullptr, JAVA_FIELD_OFFSET(GDInstructionOperands_PositionFilter, target), JAVA_FIELD_OFFSET(GDInstructionOperands_PositionFilter, horizontal), JAVA_FIELD_OFFSET(GDInstructionOperands_PositionFilter, op), JAVA_FIELD_OFFSET(GDInstructionOperands_PositionFilter, threshold), JAVA_FIELD_OFFSET(GDInstructionOperands_PositionFilter, inverted), -1);

    

static void GDInstructionOperands_PositionFilter_staticInitBody(void) {
}

void GDInstructionOperands_PositionFilter_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.canvas.GDInstructionOperands$PositionFilter", GDInstructionOperands_PositionFilter_staticInitBody);
}

void GDInstructionOperands_PositionFilter_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDInstructionOperands_PositionFilter", nullptr);
    java_register_class_name("GDInstructionOperands_PositionFilter", "org.allbinary.game.canvas.GDInstructionOperands$PositionFilter");
    registered = true;
}

static void GDInstructionOperands_PositionFilter_initFields(GDInstructionOperands_PositionFilter* this) {
        
        
        
        
        
}
    

    void GDInstructionOperands_PositionFilter_init(GDInstructionOperands_PositionFilter* this, const char* target, bool horizontal, const char* op, const char* threshold, bool inverted) {
    GDInstructionOperands_PositionFilter_register();
    GDInstructionOperands_PositionFilter_staticInit();
        GDInstructionOperands_PositionFilter_initFields(this);
            J_S(J_SET(this->target, target));
            J_S(J_SET(this->horizontal, horizontal));
            J_S(J_SET(this->op, op));
            J_S(J_SET(this->threshold, threshold));
            J_S(J_SET(this->inverted, inverted));
    }

    GDInstructionOperands_PositionFilter* GDInstructionOperands_PositionFilter_new(const char* target, bool horizontal, const char* op, const char* threshold, bool inverted) {
        GDInstructionOperands_PositionFilter* this = JAVA_NEW(GDInstructionOperands_PositionFilter);
        GDInstructionOperands_PositionFilter_init(this, target, horizontal, op, threshold, inverted);
        return this;
    }

