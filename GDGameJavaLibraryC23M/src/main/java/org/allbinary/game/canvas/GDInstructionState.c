// Generated Code Do Not Modify
#include "org/allbinary/game/canvas/GDInstructionState.h"
#include "javax/microedition/lcdui/Canvas.h"
#include "org/allbinary/game/configuration/persistance/JSONPersistance.h"
#include "org/allbinary/game/layer/GDGameLayer.h"
#include "org/allbinary/game/layer/GDStrokeSurface.h"
#include "org/allbinary/game/layer/GDLightMap.h"
#include "org/allbinary/game/layer/GDRichText.h"
#include "org/allbinary/layer/AllBinaryLayer.h"
#include "org/allbinary/game/layer/GDViewControl.h"
#include "org/allbinary/game/layout/GDUtil.h"
#include "org/allbinary/game/layout/GDObject.h"
#include "org/allbinary/game/layer/GDWorldImage.h"
#include "org/allbinary/game/layer/GDButtonEffect.h"
#include "org/allbinary/game/layer/GDBitmapText.h"
#include "org/allbinary/game/layout/GDNode.h"
#include "org/allbinary/game/layout/GDPointer.h"
#include "org/allbinary/graphics/GPoint.h"
#include "org/allbinary/math/RectangleCollisionUtil.h"
#include "org/allbinary/util/BasicArrayList.h"
#include "org/allbinary/game/layer/AllBinaryGameLayerManager.h"
#include "org/allbinary/graphics/color/BasicColor.h"
#include "org/allbinary/logic/system/security/licensing/AbeClientInformationInterface.h"
#include "org/json/me/JSONObject.h"
#include "org/json/me/JSONTokener.h"
#if __has_include("org/allbinary/game/canvas/GDDialogueTree.h")
#include "org/allbinary/game/canvas/GDDialogueTree.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDInstructionVariables.h")
#include "org/allbinary/game/canvas/GDInstructionVariables.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDQuestUI.h")
#include "org/allbinary/game/canvas/GDQuestUI.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDVoiceRecognition.h")
#include "org/allbinary/game/canvas/GDVoiceRecognition.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDCurvePath.h")
#include "org/allbinary/game/canvas/GDCurvePath.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDShadowClones.h")
#include "org/allbinary/game/canvas/GDShadowClones.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDPanelControls.h")
#include "org/allbinary/game/canvas/GDPanelControls.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDEventForces.h")
#include "org/allbinary/game/canvas/GDEventForces.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDExtensionObjectList.h")
#include "org/allbinary/game/canvas/GDExtensionObjectList.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDTextInputFocus.h")
#include "org/allbinary/game/canvas/GDTextInputFocus.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDSettingsDialog.h")
#include "org/allbinary/game/canvas/GDSettingsDialog.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDSceneGlobals.h")
#include "org/allbinary/game/canvas/GDSceneGlobals.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDGlobals.h")
#include "org/allbinary/game/canvas/GDGlobals.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDObjectSpawner.h")
#include "org/allbinary/game/canvas/GDObjectSpawner.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDLinkedGrid.h")
#include "org/allbinary/game/canvas/GDLinkedGrid.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDNoise2D.h")
#include "org/allbinary/game/canvas/GDNoise2D.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDFieldPath.h")
#include "org/allbinary/game/canvas/GDFieldPath.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDRelativePointer.h")
#include "org/allbinary/game/canvas/GDRelativePointer.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDSceneSave.h")
#include "org/allbinary/game/canvas/GDSceneSave.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDFlock.h")
#include "org/allbinary/game/canvas/GDFlock.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDDeviceVibration.h")
#include "org/allbinary/game/canvas/GDDeviceVibration.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDPositionTweens.h")
#include "org/allbinary/game/canvas/GDPositionTweens.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDTopDownMotion.h")
#include "org/allbinary/game/canvas/GDTopDownMotion.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDRoomCamera.h")
#include "org/allbinary/game/canvas/GDRoomCamera.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDRtsSelection.h")
#include "org/allbinary/game/canvas/GDRtsSelection.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDPathMotion.h")
#include "org/allbinary/game/canvas/GDPathMotion.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDFlash.h")
#include "org/allbinary/game/canvas/GDFlash.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDPlatformMotion.h")
#include "org/allbinary/game/canvas/GDPlatformMotion.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDHedgehogMotion.h")
#include "org/allbinary/game/canvas/GDHedgehogMotion.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDPhysicsWorld.h")
#include "org/allbinary/game/canvas/GDPhysicsWorld.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDJointConnector.h")
#include "org/allbinary/game/canvas/GDJointConnector.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDInstruction.h")
#include "org/allbinary/game/canvas/GDInstruction.h"
#endif
#if __has_include("org/allbinary/game/canvas/ABToGBUtil.h")
#include "org/allbinary/game/canvas/ABToGBUtil.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDInstanceSelection.h")
#include "org/allbinary/game/canvas/GDInstanceSelection.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDInstructionOperands.h")
#include "org/allbinary/game/canvas/GDInstructionOperands.h"
#endif
#if __has_include("org/allbinary/game/canvas/Any.h")
#include "org/allbinary/game/canvas/Any.h"
#endif
#if __has_include("javax/microedition/lcdui/Any.h")
#include "javax/microedition/lcdui/Any.h"
#endif
#if __has_include("org/allbinary/game/configuration/persistance/Any.h")
#include "org/allbinary/game/configuration/persistance/Any.h"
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
#if __has_include("org/allbinary/game/layer/Any.h")
#include "org/allbinary/game/layer/Any.h"
#endif
#if __has_include("org/allbinary/layer/Any.h")
#include "org/allbinary/layer/Any.h"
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
#if __has_include("org/allbinary/graphics/Any.h")
#include "org/allbinary/graphics/Any.h"
#endif
#if __has_include("org/allbinary/math/Any.h")
#include "org/allbinary/math/Any.h"
#endif
#if __has_include("org/allbinary/util/Any.h")
#include "org/allbinary/util/Any.h"
#endif
#if __has_include("org/allbinary/game/layer/Any.h")
#include "org/allbinary/game/layer/Any.h"
#endif
#if __has_include("org/allbinary/graphics/color/Any.h")
#include "org/allbinary/graphics/color/Any.h"
#endif
#if __has_include("org/allbinary/logic/system/security/licensing/Any.h")
#include "org/allbinary/logic/system/security/licensing/Any.h"
#endif
#if __has_include("org/json/me/Any.h")
#include "org/json/me/Any.h"
#endif
#if __has_include("org/json/me/Any.h")
#include "org/json/me/Any.h"
#endif
#if __has_include("GDSettingsDialog/Any.h")
#include "GDSettingsDialog/Any.h"
#endif
#if __has_include("GDSettingsDialog/Any.h")
#include "GDSettingsDialog/Any.h"
#endif
#if __has_include("GDLinkedGrid/Any.h")
#include "GDLinkedGrid/Any.h"
#endif
#if __has_include("GDGlobals/Any.h")
#include "GDGlobals/Any.h"
#endif
#if __has_include("GDGlobals/Any.h")
#include "GDGlobals/Any.h"
#endif
#if __has_include("GDGlobals/Any.h")
#include "GDGlobals/Any.h"
#endif
#if __has_include("GDGlobals/Any.h")
#include "GDGlobals/Any.h"
#endif
#if __has_include("GDGlobals/Any.h")
#include "GDGlobals/Any.h"
#endif
#if __has_include("org/allbinary/math/RectangleCollisionUtil.h")
#include "org/allbinary/math/RectangleCollisionUtil.h"
#endif
#if __has_include("org/allbinary/math/RectangleCollisionUtil.h")
#include "org/allbinary/math/RectangleCollisionUtil.h"
#endif
#if __has_include("org/allbinary/game/canvas/Set.h")
#include "org/allbinary/game/canvas/Set.h"
#endif
#if __has_include("javax/microedition/lcdui/Set.h")
#include "javax/microedition/lcdui/Set.h"
#endif
#if __has_include("org/allbinary/game/configuration/persistance/Set.h")
#include "org/allbinary/game/configuration/persistance/Set.h"
#endif
#if __has_include("org/allbinary/game/layer/Set.h")
#include "org/allbinary/game/layer/Set.h"
#endif
#if __has_include("org/allbinary/game/layer/Set.h")
#include "org/allbinary/game/layer/Set.h"
#endif
#if __has_include("org/allbinary/game/layer/Set.h")
#include "org/allbinary/game/layer/Set.h"
#endif
#if __has_include("org/allbinary/game/layer/Set.h")
#include "org/allbinary/game/layer/Set.h"
#endif
#if __has_include("org/allbinary/layer/Set.h")
#include "org/allbinary/layer/Set.h"
#endif
#if __has_include("org/allbinary/game/layer/Set.h")
#include "org/allbinary/game/layer/Set.h"
#endif
#if __has_include("org/allbinary/game/layout/Set.h")
#include "org/allbinary/game/layout/Set.h"
#endif
#if __has_include("org/allbinary/game/layout/Set.h")
#include "org/allbinary/game/layout/Set.h"
#endif
#if __has_include("org/allbinary/game/layer/Set.h")
#include "org/allbinary/game/layer/Set.h"
#endif
#if __has_include("org/allbinary/game/layer/Set.h")
#include "org/allbinary/game/layer/Set.h"
#endif
#if __has_include("org/allbinary/game/layer/Set.h")
#include "org/allbinary/game/layer/Set.h"
#endif
#if __has_include("org/allbinary/game/layout/Set.h")
#include "org/allbinary/game/layout/Set.h"
#endif
#if __has_include("org/allbinary/game/layout/Set.h")
#include "org/allbinary/game/layout/Set.h"
#endif
#if __has_include("org/allbinary/graphics/Set.h")
#include "org/allbinary/graphics/Set.h"
#endif
#if __has_include("org/allbinary/math/Set.h")
#include "org/allbinary/math/Set.h"
#endif
#if __has_include("org/allbinary/util/Set.h")
#include "org/allbinary/util/Set.h"
#endif
#if __has_include("org/allbinary/game/layer/Set.h")
#include "org/allbinary/game/layer/Set.h"
#endif
#if __has_include("org/allbinary/graphics/color/Set.h")
#include "org/allbinary/graphics/color/Set.h"
#endif
#if __has_include("org/allbinary/logic/system/security/licensing/Set.h")
#include "org/allbinary/logic/system/security/licensing/Set.h"
#endif
#if __has_include("org/json/me/Set.h")
#include "org/json/me/Set.h"
#endif
#if __has_include("org/json/me/Set.h")
#include "org/json/me/Set.h"
#endif
#if __has_include("GDSettingsDialog/Set.h")
#include "GDSettingsDialog/Set.h"
#endif
#if __has_include("GDSettingsDialog/Set.h")
#include "GDSettingsDialog/Set.h"
#endif
#if __has_include("GDLinkedGrid/Set.h")
#include "GDLinkedGrid/Set.h"
#endif
#if __has_include("GDGlobals/Set.h")
#include "GDGlobals/Set.h"
#endif
#if __has_include("GDGlobals/Set.h")
#include "GDGlobals/Set.h"
#endif
#if __has_include("GDGlobals/Set.h")
#include "GDGlobals/Set.h"
#endif
#if __has_include("GDGlobals/Set.h")
#include "GDGlobals/Set.h"
#endif
#if __has_include("GDGlobals/Set.h")
#include "GDGlobals/Set.h"
#endif
#if __has_include("java/util/Set.h")
#include "java/util/Set.h"
#endif
#if __has_include("org/allbinary/game/layout/GDPointer.h")
#include "org/allbinary/game/layout/GDPointer.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDTurret.h")
#include "org/allbinary/game/canvas/GDTurret.h"
#endif
#if __has_include("javax/microedition/lcdui/GDTurret.h")
#include "javax/microedition/lcdui/GDTurret.h"
#endif
#if __has_include("org/allbinary/game/configuration/persistance/GDTurret.h")
#include "org/allbinary/game/configuration/persistance/GDTurret.h"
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
#if __has_include("org/allbinary/game/layer/GDTurret.h")
#include "org/allbinary/game/layer/GDTurret.h"
#endif
#if __has_include("org/allbinary/layer/GDTurret.h")
#include "org/allbinary/layer/GDTurret.h"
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
#if __has_include("org/allbinary/graphics/GDTurret.h")
#include "org/allbinary/graphics/GDTurret.h"
#endif
#if __has_include("org/allbinary/math/GDTurret.h")
#include "org/allbinary/math/GDTurret.h"
#endif
#if __has_include("org/allbinary/util/GDTurret.h")
#include "org/allbinary/util/GDTurret.h"
#endif
#if __has_include("org/allbinary/game/layer/GDTurret.h")
#include "org/allbinary/game/layer/GDTurret.h"
#endif
#if __has_include("org/allbinary/graphics/color/GDTurret.h")
#include "org/allbinary/graphics/color/GDTurret.h"
#endif
#if __has_include("org/allbinary/logic/system/security/licensing/GDTurret.h")
#include "org/allbinary/logic/system/security/licensing/GDTurret.h"
#endif
#if __has_include("org/json/me/GDTurret.h")
#include "org/json/me/GDTurret.h"
#endif
#if __has_include("org/json/me/GDTurret.h")
#include "org/json/me/GDTurret.h"
#endif
#if __has_include("GDSettingsDialog/GDTurret.h")
#include "GDSettingsDialog/GDTurret.h"
#endif
#if __has_include("GDSettingsDialog/GDTurret.h")
#include "GDSettingsDialog/GDTurret.h"
#endif
#if __has_include("GDLinkedGrid/GDTurret.h")
#include "GDLinkedGrid/GDTurret.h"
#endif
#if __has_include("GDGlobals/GDTurret.h")
#include "GDGlobals/GDTurret.h"
#endif
#if __has_include("GDGlobals/GDTurret.h")
#include "GDGlobals/GDTurret.h"
#endif
#if __has_include("GDGlobals/GDTurret.h")
#include "GDGlobals/GDTurret.h"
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
#if __has_include("org/allbinary/game/canvas/Method.h")
#include "org/allbinary/game/canvas/Method.h"
#endif
#if __has_include("javax/microedition/lcdui/Method.h")
#include "javax/microedition/lcdui/Method.h"
#endif
#if __has_include("org/allbinary/game/configuration/persistance/Method.h")
#include "org/allbinary/game/configuration/persistance/Method.h"
#endif
#if __has_include("org/allbinary/game/layer/Method.h")
#include "org/allbinary/game/layer/Method.h"
#endif
#if __has_include("org/allbinary/game/layer/Method.h")
#include "org/allbinary/game/layer/Method.h"
#endif
#if __has_include("org/allbinary/game/layer/Method.h")
#include "org/allbinary/game/layer/Method.h"
#endif
#if __has_include("org/allbinary/game/layer/Method.h")
#include "org/allbinary/game/layer/Method.h"
#endif
#if __has_include("org/allbinary/layer/Method.h")
#include "org/allbinary/layer/Method.h"
#endif
#if __has_include("org/allbinary/game/layer/Method.h")
#include "org/allbinary/game/layer/Method.h"
#endif
#if __has_include("org/allbinary/game/layout/Method.h")
#include "org/allbinary/game/layout/Method.h"
#endif
#if __has_include("org/allbinary/game/layout/Method.h")
#include "org/allbinary/game/layout/Method.h"
#endif
#if __has_include("org/allbinary/game/layer/Method.h")
#include "org/allbinary/game/layer/Method.h"
#endif
#if __has_include("org/allbinary/game/layer/Method.h")
#include "org/allbinary/game/layer/Method.h"
#endif
#if __has_include("org/allbinary/game/layer/Method.h")
#include "org/allbinary/game/layer/Method.h"
#endif
#if __has_include("org/allbinary/game/layout/Method.h")
#include "org/allbinary/game/layout/Method.h"
#endif
#if __has_include("org/allbinary/game/layout/Method.h")
#include "org/allbinary/game/layout/Method.h"
#endif
#if __has_include("org/allbinary/graphics/Method.h")
#include "org/allbinary/graphics/Method.h"
#endif
#if __has_include("org/allbinary/math/Method.h")
#include "org/allbinary/math/Method.h"
#endif
#if __has_include("org/allbinary/util/Method.h")
#include "org/allbinary/util/Method.h"
#endif
#if __has_include("org/allbinary/game/layer/Method.h")
#include "org/allbinary/game/layer/Method.h"
#endif
#if __has_include("org/allbinary/graphics/color/Method.h")
#include "org/allbinary/graphics/color/Method.h"
#endif
#if __has_include("org/allbinary/logic/system/security/licensing/Method.h")
#include "org/allbinary/logic/system/security/licensing/Method.h"
#endif
#if __has_include("org/json/me/Method.h")
#include "org/json/me/Method.h"
#endif
#if __has_include("org/json/me/Method.h")
#include "org/json/me/Method.h"
#endif
#if __has_include("GDSettingsDialog/Method.h")
#include "GDSettingsDialog/Method.h"
#endif
#if __has_include("GDSettingsDialog/Method.h")
#include "GDSettingsDialog/Method.h"
#endif
#if __has_include("GDLinkedGrid/Method.h")
#include "GDLinkedGrid/Method.h"
#endif
#if __has_include("GDGlobals/Method.h")
#include "GDGlobals/Method.h"
#endif
#if __has_include("GDGlobals/Method.h")
#include "GDGlobals/Method.h"
#endif
#if __has_include("GDGlobals/Method.h")
#include "GDGlobals/Method.h"
#endif
#if __has_include("GDGlobals/Method.h")
#include "GDGlobals/Method.h"
#endif
#if __has_include("GDGlobals/Method.h")
#include "GDGlobals/Method.h"
#endif
#if __has_include("java/util/Method.h")
#include "java/util/Method.h"
#elif __has_include("java/io/Method.h")
#include "java/io/Method.h"
#elif __has_include("java/lang/reflect/Method.h")
#include "java/lang/reflect/Method.h"
#elif __has_include("java/net/Method.h")
#include "java/net/Method.h"
#endif
#if __has_include("org/allbinary/game/canvas/Class.h")
#include "org/allbinary/game/canvas/Class.h"
#endif
#if __has_include("javax/microedition/lcdui/Class.h")
#include "javax/microedition/lcdui/Class.h"
#endif
#if __has_include("org/allbinary/game/configuration/persistance/Class.h")
#include "org/allbinary/game/configuration/persistance/Class.h"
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
#if __has_include("org/allbinary/game/layer/Class.h")
#include "org/allbinary/game/layer/Class.h"
#endif
#if __has_include("org/allbinary/layer/Class.h")
#include "org/allbinary/layer/Class.h"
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
#if __has_include("org/allbinary/graphics/Class.h")
#include "org/allbinary/graphics/Class.h"
#endif
#if __has_include("org/allbinary/math/Class.h")
#include "org/allbinary/math/Class.h"
#endif
#if __has_include("org/allbinary/util/Class.h")
#include "org/allbinary/util/Class.h"
#endif
#if __has_include("org/allbinary/game/layer/Class.h")
#include "org/allbinary/game/layer/Class.h"
#endif
#if __has_include("org/allbinary/graphics/color/Class.h")
#include "org/allbinary/graphics/color/Class.h"
#endif
#if __has_include("org/allbinary/logic/system/security/licensing/Class.h")
#include "org/allbinary/logic/system/security/licensing/Class.h"
#endif
#if __has_include("org/json/me/Class.h")
#include "org/json/me/Class.h"
#endif
#if __has_include("org/json/me/Class.h")
#include "org/json/me/Class.h"
#endif
#if __has_include("GDSettingsDialog/Class.h")
#include "GDSettingsDialog/Class.h"
#endif
#if __has_include("GDSettingsDialog/Class.h")
#include "GDSettingsDialog/Class.h"
#endif
#if __has_include("GDLinkedGrid/Class.h")
#include "GDLinkedGrid/Class.h"
#endif
#if __has_include("GDGlobals/Class.h")
#include "GDGlobals/Class.h"
#endif
#if __has_include("GDGlobals/Class.h")
#include "GDGlobals/Class.h"
#endif
#if __has_include("GDGlobals/Class.h")
#include "GDGlobals/Class.h"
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
#if __has_include("org/allbinary/game/canvas/Method.h")
#include "org/allbinary/game/canvas/Method.h"
#endif
#if __has_include("javax/microedition/lcdui/Method.h")
#include "javax/microedition/lcdui/Method.h"
#endif
#if __has_include("org/allbinary/game/configuration/persistance/Method.h")
#include "org/allbinary/game/configuration/persistance/Method.h"
#endif
#if __has_include("org/allbinary/game/layer/Method.h")
#include "org/allbinary/game/layer/Method.h"
#endif
#if __has_include("org/allbinary/game/layer/Method.h")
#include "org/allbinary/game/layer/Method.h"
#endif
#if __has_include("org/allbinary/game/layer/Method.h")
#include "org/allbinary/game/layer/Method.h"
#endif
#if __has_include("org/allbinary/game/layer/Method.h")
#include "org/allbinary/game/layer/Method.h"
#endif
#if __has_include("org/allbinary/layer/Method.h")
#include "org/allbinary/layer/Method.h"
#endif
#if __has_include("org/allbinary/game/layer/Method.h")
#include "org/allbinary/game/layer/Method.h"
#endif
#if __has_include("org/allbinary/game/layout/Method.h")
#include "org/allbinary/game/layout/Method.h"
#endif
#if __has_include("org/allbinary/game/layout/Method.h")
#include "org/allbinary/game/layout/Method.h"
#endif
#if __has_include("org/allbinary/game/layer/Method.h")
#include "org/allbinary/game/layer/Method.h"
#endif
#if __has_include("org/allbinary/game/layer/Method.h")
#include "org/allbinary/game/layer/Method.h"
#endif
#if __has_include("org/allbinary/game/layer/Method.h")
#include "org/allbinary/game/layer/Method.h"
#endif
#if __has_include("org/allbinary/game/layout/Method.h")
#include "org/allbinary/game/layout/Method.h"
#endif
#if __has_include("org/allbinary/game/layout/Method.h")
#include "org/allbinary/game/layout/Method.h"
#endif
#if __has_include("org/allbinary/graphics/Method.h")
#include "org/allbinary/graphics/Method.h"
#endif
#if __has_include("org/allbinary/math/Method.h")
#include "org/allbinary/math/Method.h"
#endif
#if __has_include("org/allbinary/util/Method.h")
#include "org/allbinary/util/Method.h"
#endif
#if __has_include("org/allbinary/game/layer/Method.h")
#include "org/allbinary/game/layer/Method.h"
#endif
#if __has_include("org/allbinary/graphics/color/Method.h")
#include "org/allbinary/graphics/color/Method.h"
#endif
#if __has_include("org/allbinary/logic/system/security/licensing/Method.h")
#include "org/allbinary/logic/system/security/licensing/Method.h"
#endif
#if __has_include("org/json/me/Method.h")
#include "org/json/me/Method.h"
#endif
#if __has_include("org/json/me/Method.h")
#include "org/json/me/Method.h"
#endif
#if __has_include("GDSettingsDialog/Method.h")
#include "GDSettingsDialog/Method.h"
#endif
#if __has_include("GDSettingsDialog/Method.h")
#include "GDSettingsDialog/Method.h"
#endif
#if __has_include("GDLinkedGrid/Method.h")
#include "GDLinkedGrid/Method.h"
#endif
#if __has_include("GDGlobals/Method.h")
#include "GDGlobals/Method.h"
#endif
#if __has_include("GDGlobals/Method.h")
#include "GDGlobals/Method.h"
#endif
#if __has_include("GDGlobals/Method.h")
#include "GDGlobals/Method.h"
#endif
#if __has_include("GDGlobals/Method.h")
#include "GDGlobals/Method.h"
#endif
#if __has_include("GDGlobals/Method.h")
#include "GDGlobals/Method.h"
#endif
#if __has_include("java/util/Method.h")
#include "java/util/Method.h"
#elif __has_include("java/io/Method.h")
#include "java/io/Method.h"
#elif __has_include("java/lang/reflect/Method.h")
#include "java/lang/reflect/Method.h"
#elif __has_include("java/net/Method.h")
#include "java/net/Method.h"
#endif
#if __has_include("org/allbinary/game/canvas/Class.h")
#include "org/allbinary/game/canvas/Class.h"
#endif
#if __has_include("javax/microedition/lcdui/Class.h")
#include "javax/microedition/lcdui/Class.h"
#endif
#if __has_include("org/allbinary/game/configuration/persistance/Class.h")
#include "org/allbinary/game/configuration/persistance/Class.h"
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
#if __has_include("org/allbinary/game/layer/Class.h")
#include "org/allbinary/game/layer/Class.h"
#endif
#if __has_include("org/allbinary/layer/Class.h")
#include "org/allbinary/layer/Class.h"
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
#if __has_include("org/allbinary/graphics/Class.h")
#include "org/allbinary/graphics/Class.h"
#endif
#if __has_include("org/allbinary/math/Class.h")
#include "org/allbinary/math/Class.h"
#endif
#if __has_include("org/allbinary/util/Class.h")
#include "org/allbinary/util/Class.h"
#endif
#if __has_include("org/allbinary/game/layer/Class.h")
#include "org/allbinary/game/layer/Class.h"
#endif
#if __has_include("org/allbinary/graphics/color/Class.h")
#include "org/allbinary/graphics/color/Class.h"
#endif
#if __has_include("org/allbinary/logic/system/security/licensing/Class.h")
#include "org/allbinary/logic/system/security/licensing/Class.h"
#endif
#if __has_include("org/json/me/Class.h")
#include "org/json/me/Class.h"
#endif
#if __has_include("org/json/me/Class.h")
#include "org/json/me/Class.h"
#endif
#if __has_include("GDSettingsDialog/Class.h")
#include "GDSettingsDialog/Class.h"
#endif
#if __has_include("GDSettingsDialog/Class.h")
#include "GDSettingsDialog/Class.h"
#endif
#if __has_include("GDLinkedGrid/Class.h")
#include "GDLinkedGrid/Class.h"
#endif
#if __has_include("GDGlobals/Class.h")
#include "GDGlobals/Class.h"
#endif
#if __has_include("GDGlobals/Class.h")
#include "GDGlobals/Class.h"
#endif
#if __has_include("GDGlobals/Class.h")
#include "GDGlobals/Class.h"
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
#if __has_include("org/allbinary/game/canvas/Method.h")
#include "org/allbinary/game/canvas/Method.h"
#endif
#if __has_include("javax/microedition/lcdui/Method.h")
#include "javax/microedition/lcdui/Method.h"
#endif
#if __has_include("org/allbinary/game/configuration/persistance/Method.h")
#include "org/allbinary/game/configuration/persistance/Method.h"
#endif
#if __has_include("org/allbinary/game/layer/Method.h")
#include "org/allbinary/game/layer/Method.h"
#endif
#if __has_include("org/allbinary/game/layer/Method.h")
#include "org/allbinary/game/layer/Method.h"
#endif
#if __has_include("org/allbinary/game/layer/Method.h")
#include "org/allbinary/game/layer/Method.h"
#endif
#if __has_include("org/allbinary/game/layer/Method.h")
#include "org/allbinary/game/layer/Method.h"
#endif
#if __has_include("org/allbinary/layer/Method.h")
#include "org/allbinary/layer/Method.h"
#endif
#if __has_include("org/allbinary/game/layer/Method.h")
#include "org/allbinary/game/layer/Method.h"
#endif
#if __has_include("org/allbinary/game/layout/Method.h")
#include "org/allbinary/game/layout/Method.h"
#endif
#if __has_include("org/allbinary/game/layout/Method.h")
#include "org/allbinary/game/layout/Method.h"
#endif
#if __has_include("org/allbinary/game/layer/Method.h")
#include "org/allbinary/game/layer/Method.h"
#endif
#if __has_include("org/allbinary/game/layer/Method.h")
#include "org/allbinary/game/layer/Method.h"
#endif
#if __has_include("org/allbinary/game/layer/Method.h")
#include "org/allbinary/game/layer/Method.h"
#endif
#if __has_include("org/allbinary/game/layout/Method.h")
#include "org/allbinary/game/layout/Method.h"
#endif
#if __has_include("org/allbinary/game/layout/Method.h")
#include "org/allbinary/game/layout/Method.h"
#endif
#if __has_include("org/allbinary/graphics/Method.h")
#include "org/allbinary/graphics/Method.h"
#endif
#if __has_include("org/allbinary/math/Method.h")
#include "org/allbinary/math/Method.h"
#endif
#if __has_include("org/allbinary/util/Method.h")
#include "org/allbinary/util/Method.h"
#endif
#if __has_include("org/allbinary/game/layer/Method.h")
#include "org/allbinary/game/layer/Method.h"
#endif
#if __has_include("org/allbinary/graphics/color/Method.h")
#include "org/allbinary/graphics/color/Method.h"
#endif
#if __has_include("org/allbinary/logic/system/security/licensing/Method.h")
#include "org/allbinary/logic/system/security/licensing/Method.h"
#endif
#if __has_include("org/json/me/Method.h")
#include "org/json/me/Method.h"
#endif
#if __has_include("org/json/me/Method.h")
#include "org/json/me/Method.h"
#endif
#if __has_include("GDSettingsDialog/Method.h")
#include "GDSettingsDialog/Method.h"
#endif
#if __has_include("GDSettingsDialog/Method.h")
#include "GDSettingsDialog/Method.h"
#endif
#if __has_include("GDLinkedGrid/Method.h")
#include "GDLinkedGrid/Method.h"
#endif
#if __has_include("GDGlobals/Method.h")
#include "GDGlobals/Method.h"
#endif
#if __has_include("GDGlobals/Method.h")
#include "GDGlobals/Method.h"
#endif
#if __has_include("GDGlobals/Method.h")
#include "GDGlobals/Method.h"
#endif
#if __has_include("GDGlobals/Method.h")
#include "GDGlobals/Method.h"
#endif
#if __has_include("GDGlobals/Method.h")
#include "GDGlobals/Method.h"
#endif
#if __has_include("java/util/Method.h")
#include "java/util/Method.h"
#elif __has_include("java/io/Method.h")
#include "java/io/Method.h"
#elif __has_include("java/lang/reflect/Method.h")
#include "java/lang/reflect/Method.h"
#elif __has_include("java/net/Method.h")
#include "java/net/Method.h"
#endif
#if __has_include("org/allbinary/game/canvas/Class.h")
#include "org/allbinary/game/canvas/Class.h"
#endif
#if __has_include("javax/microedition/lcdui/Class.h")
#include "javax/microedition/lcdui/Class.h"
#endif
#if __has_include("org/allbinary/game/configuration/persistance/Class.h")
#include "org/allbinary/game/configuration/persistance/Class.h"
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
#if __has_include("org/allbinary/game/layer/Class.h")
#include "org/allbinary/game/layer/Class.h"
#endif
#if __has_include("org/allbinary/layer/Class.h")
#include "org/allbinary/layer/Class.h"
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
#if __has_include("org/allbinary/graphics/Class.h")
#include "org/allbinary/graphics/Class.h"
#endif
#if __has_include("org/allbinary/math/Class.h")
#include "org/allbinary/math/Class.h"
#endif
#if __has_include("org/allbinary/util/Class.h")
#include "org/allbinary/util/Class.h"
#endif
#if __has_include("org/allbinary/game/layer/Class.h")
#include "org/allbinary/game/layer/Class.h"
#endif
#if __has_include("org/allbinary/graphics/color/Class.h")
#include "org/allbinary/graphics/color/Class.h"
#endif
#if __has_include("org/allbinary/logic/system/security/licensing/Class.h")
#include "org/allbinary/logic/system/security/licensing/Class.h"
#endif
#if __has_include("org/json/me/Class.h")
#include "org/json/me/Class.h"
#endif
#if __has_include("org/json/me/Class.h")
#include "org/json/me/Class.h"
#endif
#if __has_include("GDSettingsDialog/Class.h")
#include "GDSettingsDialog/Class.h"
#endif
#if __has_include("GDSettingsDialog/Class.h")
#include "GDSettingsDialog/Class.h"
#endif
#if __has_include("GDLinkedGrid/Class.h")
#include "GDLinkedGrid/Class.h"
#endif
#if __has_include("GDGlobals/Class.h")
#include "GDGlobals/Class.h"
#endif
#if __has_include("GDGlobals/Class.h")
#include "GDGlobals/Class.h"
#endif
#if __has_include("GDGlobals/Class.h")
#include "GDGlobals/Class.h"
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
#if __has_include("org/allbinary/game/canvas/Field.h")
#include "org/allbinary/game/canvas/Field.h"
#endif
#if __has_include("javax/microedition/lcdui/Field.h")
#include "javax/microedition/lcdui/Field.h"
#endif
#if __has_include("org/allbinary/game/configuration/persistance/Field.h")
#include "org/allbinary/game/configuration/persistance/Field.h"
#endif
#if __has_include("org/allbinary/game/layer/Field.h")
#include "org/allbinary/game/layer/Field.h"
#endif
#if __has_include("org/allbinary/game/layer/Field.h")
#include "org/allbinary/game/layer/Field.h"
#endif
#if __has_include("org/allbinary/game/layer/Field.h")
#include "org/allbinary/game/layer/Field.h"
#endif
#if __has_include("org/allbinary/game/layer/Field.h")
#include "org/allbinary/game/layer/Field.h"
#endif
#if __has_include("org/allbinary/layer/Field.h")
#include "org/allbinary/layer/Field.h"
#endif
#if __has_include("org/allbinary/game/layer/Field.h")
#include "org/allbinary/game/layer/Field.h"
#endif
#if __has_include("org/allbinary/game/layout/Field.h")
#include "org/allbinary/game/layout/Field.h"
#endif
#if __has_include("org/allbinary/game/layout/Field.h")
#include "org/allbinary/game/layout/Field.h"
#endif
#if __has_include("org/allbinary/game/layer/Field.h")
#include "org/allbinary/game/layer/Field.h"
#endif
#if __has_include("org/allbinary/game/layer/Field.h")
#include "org/allbinary/game/layer/Field.h"
#endif
#if __has_include("org/allbinary/game/layer/Field.h")
#include "org/allbinary/game/layer/Field.h"
#endif
#if __has_include("org/allbinary/game/layout/Field.h")
#include "org/allbinary/game/layout/Field.h"
#endif
#if __has_include("org/allbinary/game/layout/Field.h")
#include "org/allbinary/game/layout/Field.h"
#endif
#if __has_include("org/allbinary/graphics/Field.h")
#include "org/allbinary/graphics/Field.h"
#endif
#if __has_include("org/allbinary/math/Field.h")
#include "org/allbinary/math/Field.h"
#endif
#if __has_include("org/allbinary/util/Field.h")
#include "org/allbinary/util/Field.h"
#endif
#if __has_include("org/allbinary/game/layer/Field.h")
#include "org/allbinary/game/layer/Field.h"
#endif
#if __has_include("org/allbinary/graphics/color/Field.h")
#include "org/allbinary/graphics/color/Field.h"
#endif
#if __has_include("org/allbinary/logic/system/security/licensing/Field.h")
#include "org/allbinary/logic/system/security/licensing/Field.h"
#endif
#if __has_include("org/json/me/Field.h")
#include "org/json/me/Field.h"
#endif
#if __has_include("org/json/me/Field.h")
#include "org/json/me/Field.h"
#endif
#if __has_include("GDSettingsDialog/Field.h")
#include "GDSettingsDialog/Field.h"
#endif
#if __has_include("GDSettingsDialog/Field.h")
#include "GDSettingsDialog/Field.h"
#endif
#if __has_include("GDLinkedGrid/Field.h")
#include "GDLinkedGrid/Field.h"
#endif
#if __has_include("GDGlobals/Field.h")
#include "GDGlobals/Field.h"
#endif
#if __has_include("GDGlobals/Field.h")
#include "GDGlobals/Field.h"
#endif
#if __has_include("GDGlobals/Field.h")
#include "GDGlobals/Field.h"
#endif
#if __has_include("GDGlobals/Field.h")
#include "GDGlobals/Field.h"
#endif
#if __has_include("GDGlobals/Field.h")
#include "GDGlobals/Field.h"
#endif
#if __has_include("java/util/Field.h")
#include "java/util/Field.h"
#elif __has_include("java/io/Field.h")
#include "java/io/Field.h"
#elif __has_include("java/lang/reflect/Field.h")
#include "java/lang/reflect/Field.h"
#elif __has_include("java/net/Field.h")
#include "java/net/Field.h"
#endif
#if __has_include("org/allbinary/game/canvas/Class.h")
#include "org/allbinary/game/canvas/Class.h"
#endif
#if __has_include("javax/microedition/lcdui/Class.h")
#include "javax/microedition/lcdui/Class.h"
#endif
#if __has_include("org/allbinary/game/configuration/persistance/Class.h")
#include "org/allbinary/game/configuration/persistance/Class.h"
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
#if __has_include("org/allbinary/game/layer/Class.h")
#include "org/allbinary/game/layer/Class.h"
#endif
#if __has_include("org/allbinary/layer/Class.h")
#include "org/allbinary/layer/Class.h"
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
#if __has_include("org/allbinary/graphics/Class.h")
#include "org/allbinary/graphics/Class.h"
#endif
#if __has_include("org/allbinary/math/Class.h")
#include "org/allbinary/math/Class.h"
#endif
#if __has_include("org/allbinary/util/Class.h")
#include "org/allbinary/util/Class.h"
#endif
#if __has_include("org/allbinary/game/layer/Class.h")
#include "org/allbinary/game/layer/Class.h"
#endif
#if __has_include("org/allbinary/graphics/color/Class.h")
#include "org/allbinary/graphics/color/Class.h"
#endif
#if __has_include("org/allbinary/logic/system/security/licensing/Class.h")
#include "org/allbinary/logic/system/security/licensing/Class.h"
#endif
#if __has_include("org/json/me/Class.h")
#include "org/json/me/Class.h"
#endif
#if __has_include("org/json/me/Class.h")
#include "org/json/me/Class.h"
#endif
#if __has_include("GDSettingsDialog/Class.h")
#include "GDSettingsDialog/Class.h"
#endif
#if __has_include("GDSettingsDialog/Class.h")
#include "GDSettingsDialog/Class.h"
#endif
#if __has_include("GDLinkedGrid/Class.h")
#include "GDLinkedGrid/Class.h"
#endif
#if __has_include("GDGlobals/Class.h")
#include "GDGlobals/Class.h"
#endif
#if __has_include("GDGlobals/Class.h")
#include "GDGlobals/Class.h"
#endif
#if __has_include("GDGlobals/Class.h")
#include "GDGlobals/Class.h"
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
#if __has_include("org/allbinary/game/canvas/Method.h")
#include "org/allbinary/game/canvas/Method.h"
#endif
#if __has_include("javax/microedition/lcdui/Method.h")
#include "javax/microedition/lcdui/Method.h"
#endif
#if __has_include("org/allbinary/game/configuration/persistance/Method.h")
#include "org/allbinary/game/configuration/persistance/Method.h"
#endif
#if __has_include("org/allbinary/game/layer/Method.h")
#include "org/allbinary/game/layer/Method.h"
#endif
#if __has_include("org/allbinary/game/layer/Method.h")
#include "org/allbinary/game/layer/Method.h"
#endif
#if __has_include("org/allbinary/game/layer/Method.h")
#include "org/allbinary/game/layer/Method.h"
#endif
#if __has_include("org/allbinary/game/layer/Method.h")
#include "org/allbinary/game/layer/Method.h"
#endif
#if __has_include("org/allbinary/layer/Method.h")
#include "org/allbinary/layer/Method.h"
#endif
#if __has_include("org/allbinary/game/layer/Method.h")
#include "org/allbinary/game/layer/Method.h"
#endif
#if __has_include("org/allbinary/game/layout/Method.h")
#include "org/allbinary/game/layout/Method.h"
#endif
#if __has_include("org/allbinary/game/layout/Method.h")
#include "org/allbinary/game/layout/Method.h"
#endif
#if __has_include("org/allbinary/game/layer/Method.h")
#include "org/allbinary/game/layer/Method.h"
#endif
#if __has_include("org/allbinary/game/layer/Method.h")
#include "org/allbinary/game/layer/Method.h"
#endif
#if __has_include("org/allbinary/game/layer/Method.h")
#include "org/allbinary/game/layer/Method.h"
#endif
#if __has_include("org/allbinary/game/layout/Method.h")
#include "org/allbinary/game/layout/Method.h"
#endif
#if __has_include("org/allbinary/game/layout/Method.h")
#include "org/allbinary/game/layout/Method.h"
#endif
#if __has_include("org/allbinary/graphics/Method.h")
#include "org/allbinary/graphics/Method.h"
#endif
#if __has_include("org/allbinary/math/Method.h")
#include "org/allbinary/math/Method.h"
#endif
#if __has_include("org/allbinary/util/Method.h")
#include "org/allbinary/util/Method.h"
#endif
#if __has_include("org/allbinary/game/layer/Method.h")
#include "org/allbinary/game/layer/Method.h"
#endif
#if __has_include("org/allbinary/graphics/color/Method.h")
#include "org/allbinary/graphics/color/Method.h"
#endif
#if __has_include("org/allbinary/logic/system/security/licensing/Method.h")
#include "org/allbinary/logic/system/security/licensing/Method.h"
#endif
#if __has_include("org/json/me/Method.h")
#include "org/json/me/Method.h"
#endif
#if __has_include("org/json/me/Method.h")
#include "org/json/me/Method.h"
#endif
#if __has_include("GDSettingsDialog/Method.h")
#include "GDSettingsDialog/Method.h"
#endif
#if __has_include("GDSettingsDialog/Method.h")
#include "GDSettingsDialog/Method.h"
#endif
#if __has_include("GDLinkedGrid/Method.h")
#include "GDLinkedGrid/Method.h"
#endif
#if __has_include("GDGlobals/Method.h")
#include "GDGlobals/Method.h"
#endif
#if __has_include("GDGlobals/Method.h")
#include "GDGlobals/Method.h"
#endif
#if __has_include("GDGlobals/Method.h")
#include "GDGlobals/Method.h"
#endif
#if __has_include("GDGlobals/Method.h")
#include "GDGlobals/Method.h"
#endif
#if __has_include("GDGlobals/Method.h")
#include "GDGlobals/Method.h"
#endif
#if __has_include("java/util/Method.h")
#include "java/util/Method.h"
#elif __has_include("java/io/Method.h")
#include "java/io/Method.h"
#elif __has_include("java/lang/reflect/Method.h")
#include "java/lang/reflect/Method.h"
#elif __has_include("java/net/Method.h")
#include "java/net/Method.h"
#endif
#if __has_include("org/allbinary/game/canvas/Class.h")
#include "org/allbinary/game/canvas/Class.h"
#endif
#if __has_include("javax/microedition/lcdui/Class.h")
#include "javax/microedition/lcdui/Class.h"
#endif
#if __has_include("org/allbinary/game/configuration/persistance/Class.h")
#include "org/allbinary/game/configuration/persistance/Class.h"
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
#if __has_include("org/allbinary/game/layer/Class.h")
#include "org/allbinary/game/layer/Class.h"
#endif
#if __has_include("org/allbinary/layer/Class.h")
#include "org/allbinary/layer/Class.h"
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
#if __has_include("org/allbinary/graphics/Class.h")
#include "org/allbinary/graphics/Class.h"
#endif
#if __has_include("org/allbinary/math/Class.h")
#include "org/allbinary/math/Class.h"
#endif
#if __has_include("org/allbinary/util/Class.h")
#include "org/allbinary/util/Class.h"
#endif
#if __has_include("org/allbinary/game/layer/Class.h")
#include "org/allbinary/game/layer/Class.h"
#endif
#if __has_include("org/allbinary/graphics/color/Class.h")
#include "org/allbinary/graphics/color/Class.h"
#endif
#if __has_include("org/allbinary/logic/system/security/licensing/Class.h")
#include "org/allbinary/logic/system/security/licensing/Class.h"
#endif
#if __has_include("org/json/me/Class.h")
#include "org/json/me/Class.h"
#endif
#if __has_include("org/json/me/Class.h")
#include "org/json/me/Class.h"
#endif
#if __has_include("GDSettingsDialog/Class.h")
#include "GDSettingsDialog/Class.h"
#endif
#if __has_include("GDSettingsDialog/Class.h")
#include "GDSettingsDialog/Class.h"
#endif
#if __has_include("GDLinkedGrid/Class.h")
#include "GDLinkedGrid/Class.h"
#endif
#if __has_include("GDGlobals/Class.h")
#include "GDGlobals/Class.h"
#endif
#if __has_include("GDGlobals/Class.h")
#include "GDGlobals/Class.h"
#endif
#if __has_include("GDGlobals/Class.h")
#include "GDGlobals/Class.h"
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
#if __has_include("org/allbinary/game/canvas/Field.h")
#include "org/allbinary/game/canvas/Field.h"
#endif
#if __has_include("javax/microedition/lcdui/Field.h")
#include "javax/microedition/lcdui/Field.h"
#endif
#if __has_include("org/allbinary/game/configuration/persistance/Field.h")
#include "org/allbinary/game/configuration/persistance/Field.h"
#endif
#if __has_include("org/allbinary/game/layer/Field.h")
#include "org/allbinary/game/layer/Field.h"
#endif
#if __has_include("org/allbinary/game/layer/Field.h")
#include "org/allbinary/game/layer/Field.h"
#endif
#if __has_include("org/allbinary/game/layer/Field.h")
#include "org/allbinary/game/layer/Field.h"
#endif
#if __has_include("org/allbinary/game/layer/Field.h")
#include "org/allbinary/game/layer/Field.h"
#endif
#if __has_include("org/allbinary/layer/Field.h")
#include "org/allbinary/layer/Field.h"
#endif
#if __has_include("org/allbinary/game/layer/Field.h")
#include "org/allbinary/game/layer/Field.h"
#endif
#if __has_include("org/allbinary/game/layout/Field.h")
#include "org/allbinary/game/layout/Field.h"
#endif
#if __has_include("org/allbinary/game/layout/Field.h")
#include "org/allbinary/game/layout/Field.h"
#endif
#if __has_include("org/allbinary/game/layer/Field.h")
#include "org/allbinary/game/layer/Field.h"
#endif
#if __has_include("org/allbinary/game/layer/Field.h")
#include "org/allbinary/game/layer/Field.h"
#endif
#if __has_include("org/allbinary/game/layer/Field.h")
#include "org/allbinary/game/layer/Field.h"
#endif
#if __has_include("org/allbinary/game/layout/Field.h")
#include "org/allbinary/game/layout/Field.h"
#endif
#if __has_include("org/allbinary/game/layout/Field.h")
#include "org/allbinary/game/layout/Field.h"
#endif
#if __has_include("org/allbinary/graphics/Field.h")
#include "org/allbinary/graphics/Field.h"
#endif
#if __has_include("org/allbinary/math/Field.h")
#include "org/allbinary/math/Field.h"
#endif
#if __has_include("org/allbinary/util/Field.h")
#include "org/allbinary/util/Field.h"
#endif
#if __has_include("org/allbinary/game/layer/Field.h")
#include "org/allbinary/game/layer/Field.h"
#endif
#if __has_include("org/allbinary/graphics/color/Field.h")
#include "org/allbinary/graphics/color/Field.h"
#endif
#if __has_include("org/allbinary/logic/system/security/licensing/Field.h")
#include "org/allbinary/logic/system/security/licensing/Field.h"
#endif
#if __has_include("org/json/me/Field.h")
#include "org/json/me/Field.h"
#endif
#if __has_include("org/json/me/Field.h")
#include "org/json/me/Field.h"
#endif
#if __has_include("GDSettingsDialog/Field.h")
#include "GDSettingsDialog/Field.h"
#endif
#if __has_include("GDSettingsDialog/Field.h")
#include "GDSettingsDialog/Field.h"
#endif
#if __has_include("GDLinkedGrid/Field.h")
#include "GDLinkedGrid/Field.h"
#endif
#if __has_include("GDGlobals/Field.h")
#include "GDGlobals/Field.h"
#endif
#if __has_include("GDGlobals/Field.h")
#include "GDGlobals/Field.h"
#endif
#if __has_include("GDGlobals/Field.h")
#include "GDGlobals/Field.h"
#endif
#if __has_include("GDGlobals/Field.h")
#include "GDGlobals/Field.h"
#endif
#if __has_include("GDGlobals/Field.h")
#include "GDGlobals/Field.h"
#endif
#if __has_include("java/util/Field.h")
#include "java/util/Field.h"
#elif __has_include("java/io/Field.h")
#include "java/io/Field.h"
#elif __has_include("java/lang/reflect/Field.h")
#include "java/lang/reflect/Field.h"
#elif __has_include("java/net/Field.h")
#include "java/net/Field.h"
#endif
#if __has_include("org/allbinary/game/canvas/Field.h")
#include "org/allbinary/game/canvas/Field.h"
#endif
#if __has_include("javax/microedition/lcdui/Field.h")
#include "javax/microedition/lcdui/Field.h"
#endif
#if __has_include("org/allbinary/game/configuration/persistance/Field.h")
#include "org/allbinary/game/configuration/persistance/Field.h"
#endif
#if __has_include("org/allbinary/game/layer/Field.h")
#include "org/allbinary/game/layer/Field.h"
#endif
#if __has_include("org/allbinary/game/layer/Field.h")
#include "org/allbinary/game/layer/Field.h"
#endif
#if __has_include("org/allbinary/game/layer/Field.h")
#include "org/allbinary/game/layer/Field.h"
#endif
#if __has_include("org/allbinary/game/layer/Field.h")
#include "org/allbinary/game/layer/Field.h"
#endif
#if __has_include("org/allbinary/layer/Field.h")
#include "org/allbinary/layer/Field.h"
#endif
#if __has_include("org/allbinary/game/layer/Field.h")
#include "org/allbinary/game/layer/Field.h"
#endif
#if __has_include("org/allbinary/game/layout/Field.h")
#include "org/allbinary/game/layout/Field.h"
#endif
#if __has_include("org/allbinary/game/layout/Field.h")
#include "org/allbinary/game/layout/Field.h"
#endif
#if __has_include("org/allbinary/game/layer/Field.h")
#include "org/allbinary/game/layer/Field.h"
#endif
#if __has_include("org/allbinary/game/layer/Field.h")
#include "org/allbinary/game/layer/Field.h"
#endif
#if __has_include("org/allbinary/game/layer/Field.h")
#include "org/allbinary/game/layer/Field.h"
#endif
#if __has_include("org/allbinary/game/layout/Field.h")
#include "org/allbinary/game/layout/Field.h"
#endif
#if __has_include("org/allbinary/game/layout/Field.h")
#include "org/allbinary/game/layout/Field.h"
#endif
#if __has_include("org/allbinary/graphics/Field.h")
#include "org/allbinary/graphics/Field.h"
#endif
#if __has_include("org/allbinary/math/Field.h")
#include "org/allbinary/math/Field.h"
#endif
#if __has_include("org/allbinary/util/Field.h")
#include "org/allbinary/util/Field.h"
#endif
#if __has_include("org/allbinary/game/layer/Field.h")
#include "org/allbinary/game/layer/Field.h"
#endif
#if __has_include("org/allbinary/graphics/color/Field.h")
#include "org/allbinary/graphics/color/Field.h"
#endif
#if __has_include("org/allbinary/logic/system/security/licensing/Field.h")
#include "org/allbinary/logic/system/security/licensing/Field.h"
#endif
#if __has_include("org/json/me/Field.h")
#include "org/json/me/Field.h"
#endif
#if __has_include("org/json/me/Field.h")
#include "org/json/me/Field.h"
#endif
#if __has_include("GDSettingsDialog/Field.h")
#include "GDSettingsDialog/Field.h"
#endif
#if __has_include("GDSettingsDialog/Field.h")
#include "GDSettingsDialog/Field.h"
#endif
#if __has_include("GDLinkedGrid/Field.h")
#include "GDLinkedGrid/Field.h"
#endif
#if __has_include("GDGlobals/Field.h")
#include "GDGlobals/Field.h"
#endif
#if __has_include("GDGlobals/Field.h")
#include "GDGlobals/Field.h"
#endif
#if __has_include("GDGlobals/Field.h")
#include "GDGlobals/Field.h"
#endif
#if __has_include("GDGlobals/Field.h")
#include "GDGlobals/Field.h"
#endif
#if __has_include("GDGlobals/Field.h")
#include "GDGlobals/Field.h"
#endif
#if __has_include("java/util/Field.h")
#include "java/util/Field.h"
#elif __has_include("java/io/Field.h")
#include "java/io/Field.h"
#elif __has_include("java/lang/reflect/Field.h")
#include "java/lang/reflect/Field.h"
#elif __has_include("java/net/Field.h")
#include "java/net/Field.h"
#endif
#if __has_include("org/allbinary/game/canvas/Method.h")
#include "org/allbinary/game/canvas/Method.h"
#endif
#if __has_include("javax/microedition/lcdui/Method.h")
#include "javax/microedition/lcdui/Method.h"
#endif
#if __has_include("org/allbinary/game/configuration/persistance/Method.h")
#include "org/allbinary/game/configuration/persistance/Method.h"
#endif
#if __has_include("org/allbinary/game/layer/Method.h")
#include "org/allbinary/game/layer/Method.h"
#endif
#if __has_include("org/allbinary/game/layer/Method.h")
#include "org/allbinary/game/layer/Method.h"
#endif
#if __has_include("org/allbinary/game/layer/Method.h")
#include "org/allbinary/game/layer/Method.h"
#endif
#if __has_include("org/allbinary/game/layer/Method.h")
#include "org/allbinary/game/layer/Method.h"
#endif
#if __has_include("org/allbinary/layer/Method.h")
#include "org/allbinary/layer/Method.h"
#endif
#if __has_include("org/allbinary/game/layer/Method.h")
#include "org/allbinary/game/layer/Method.h"
#endif
#if __has_include("org/allbinary/game/layout/Method.h")
#include "org/allbinary/game/layout/Method.h"
#endif
#if __has_include("org/allbinary/game/layout/Method.h")
#include "org/allbinary/game/layout/Method.h"
#endif
#if __has_include("org/allbinary/game/layer/Method.h")
#include "org/allbinary/game/layer/Method.h"
#endif
#if __has_include("org/allbinary/game/layer/Method.h")
#include "org/allbinary/game/layer/Method.h"
#endif
#if __has_include("org/allbinary/game/layer/Method.h")
#include "org/allbinary/game/layer/Method.h"
#endif
#if __has_include("org/allbinary/game/layout/Method.h")
#include "org/allbinary/game/layout/Method.h"
#endif
#if __has_include("org/allbinary/game/layout/Method.h")
#include "org/allbinary/game/layout/Method.h"
#endif
#if __has_include("org/allbinary/graphics/Method.h")
#include "org/allbinary/graphics/Method.h"
#endif
#if __has_include("org/allbinary/math/Method.h")
#include "org/allbinary/math/Method.h"
#endif
#if __has_include("org/allbinary/util/Method.h")
#include "org/allbinary/util/Method.h"
#endif
#if __has_include("org/allbinary/game/layer/Method.h")
#include "org/allbinary/game/layer/Method.h"
#endif
#if __has_include("org/allbinary/graphics/color/Method.h")
#include "org/allbinary/graphics/color/Method.h"
#endif
#if __has_include("org/allbinary/logic/system/security/licensing/Method.h")
#include "org/allbinary/logic/system/security/licensing/Method.h"
#endif
#if __has_include("org/json/me/Method.h")
#include "org/json/me/Method.h"
#endif
#if __has_include("org/json/me/Method.h")
#include "org/json/me/Method.h"
#endif
#if __has_include("GDSettingsDialog/Method.h")
#include "GDSettingsDialog/Method.h"
#endif
#if __has_include("GDSettingsDialog/Method.h")
#include "GDSettingsDialog/Method.h"
#endif
#if __has_include("GDLinkedGrid/Method.h")
#include "GDLinkedGrid/Method.h"
#endif
#if __has_include("GDGlobals/Method.h")
#include "GDGlobals/Method.h"
#endif
#if __has_include("GDGlobals/Method.h")
#include "GDGlobals/Method.h"
#endif
#if __has_include("GDGlobals/Method.h")
#include "GDGlobals/Method.h"
#endif
#if __has_include("GDGlobals/Method.h")
#include "GDGlobals/Method.h"
#endif
#if __has_include("GDGlobals/Method.h")
#include "GDGlobals/Method.h"
#endif
#if __has_include("java/util/Method.h")
#include "java/util/Method.h"
#elif __has_include("java/io/Method.h")
#include "java/io/Method.h"
#elif __has_include("java/lang/reflect/Method.h")
#include "java/lang/reflect/Method.h"
#elif __has_include("java/net/Method.h")
#include "java/net/Method.h"
#endif
#if __has_include("org/allbinary/game/canvas/Field.h")
#include "org/allbinary/game/canvas/Field.h"
#endif
#if __has_include("javax/microedition/lcdui/Field.h")
#include "javax/microedition/lcdui/Field.h"
#endif
#if __has_include("org/allbinary/game/configuration/persistance/Field.h")
#include "org/allbinary/game/configuration/persistance/Field.h"
#endif
#if __has_include("org/allbinary/game/layer/Field.h")
#include "org/allbinary/game/layer/Field.h"
#endif
#if __has_include("org/allbinary/game/layer/Field.h")
#include "org/allbinary/game/layer/Field.h"
#endif
#if __has_include("org/allbinary/game/layer/Field.h")
#include "org/allbinary/game/layer/Field.h"
#endif
#if __has_include("org/allbinary/game/layer/Field.h")
#include "org/allbinary/game/layer/Field.h"
#endif
#if __has_include("org/allbinary/layer/Field.h")
#include "org/allbinary/layer/Field.h"
#endif
#if __has_include("org/allbinary/game/layer/Field.h")
#include "org/allbinary/game/layer/Field.h"
#endif
#if __has_include("org/allbinary/game/layout/Field.h")
#include "org/allbinary/game/layout/Field.h"
#endif
#if __has_include("org/allbinary/game/layout/Field.h")
#include "org/allbinary/game/layout/Field.h"
#endif
#if __has_include("org/allbinary/game/layer/Field.h")
#include "org/allbinary/game/layer/Field.h"
#endif
#if __has_include("org/allbinary/game/layer/Field.h")
#include "org/allbinary/game/layer/Field.h"
#endif
#if __has_include("org/allbinary/game/layer/Field.h")
#include "org/allbinary/game/layer/Field.h"
#endif
#if __has_include("org/allbinary/game/layout/Field.h")
#include "org/allbinary/game/layout/Field.h"
#endif
#if __has_include("org/allbinary/game/layout/Field.h")
#include "org/allbinary/game/layout/Field.h"
#endif
#if __has_include("org/allbinary/graphics/Field.h")
#include "org/allbinary/graphics/Field.h"
#endif
#if __has_include("org/allbinary/math/Field.h")
#include "org/allbinary/math/Field.h"
#endif
#if __has_include("org/allbinary/util/Field.h")
#include "org/allbinary/util/Field.h"
#endif
#if __has_include("org/allbinary/game/layer/Field.h")
#include "org/allbinary/game/layer/Field.h"
#endif
#if __has_include("org/allbinary/graphics/color/Field.h")
#include "org/allbinary/graphics/color/Field.h"
#endif
#if __has_include("org/allbinary/logic/system/security/licensing/Field.h")
#include "org/allbinary/logic/system/security/licensing/Field.h"
#endif
#if __has_include("org/json/me/Field.h")
#include "org/json/me/Field.h"
#endif
#if __has_include("org/json/me/Field.h")
#include "org/json/me/Field.h"
#endif
#if __has_include("GDSettingsDialog/Field.h")
#include "GDSettingsDialog/Field.h"
#endif
#if __has_include("GDSettingsDialog/Field.h")
#include "GDSettingsDialog/Field.h"
#endif
#if __has_include("GDLinkedGrid/Field.h")
#include "GDLinkedGrid/Field.h"
#endif
#if __has_include("GDGlobals/Field.h")
#include "GDGlobals/Field.h"
#endif
#if __has_include("GDGlobals/Field.h")
#include "GDGlobals/Field.h"
#endif
#if __has_include("GDGlobals/Field.h")
#include "GDGlobals/Field.h"
#endif
#if __has_include("GDGlobals/Field.h")
#include "GDGlobals/Field.h"
#endif
#if __has_include("GDGlobals/Field.h")
#include "GDGlobals/Field.h"
#endif
#if __has_include("java/util/Field.h")
#include "java/util/Field.h"
#elif __has_include("java/io/Field.h")
#include "java/io/Field.h"
#elif __has_include("java/lang/reflect/Field.h")
#include "java/lang/reflect/Field.h"
#elif __has_include("java/net/Field.h")
#include "java/net/Field.h"
#endif
#if __has_include("org/allbinary/game/canvas/Method.h")
#include "org/allbinary/game/canvas/Method.h"
#endif
#if __has_include("javax/microedition/lcdui/Method.h")
#include "javax/microedition/lcdui/Method.h"
#endif
#if __has_include("org/allbinary/game/configuration/persistance/Method.h")
#include "org/allbinary/game/configuration/persistance/Method.h"
#endif
#if __has_include("org/allbinary/game/layer/Method.h")
#include "org/allbinary/game/layer/Method.h"
#endif
#if __has_include("org/allbinary/game/layer/Method.h")
#include "org/allbinary/game/layer/Method.h"
#endif
#if __has_include("org/allbinary/game/layer/Method.h")
#include "org/allbinary/game/layer/Method.h"
#endif
#if __has_include("org/allbinary/game/layer/Method.h")
#include "org/allbinary/game/layer/Method.h"
#endif
#if __has_include("org/allbinary/layer/Method.h")
#include "org/allbinary/layer/Method.h"
#endif
#if __has_include("org/allbinary/game/layer/Method.h")
#include "org/allbinary/game/layer/Method.h"
#endif
#if __has_include("org/allbinary/game/layout/Method.h")
#include "org/allbinary/game/layout/Method.h"
#endif
#if __has_include("org/allbinary/game/layout/Method.h")
#include "org/allbinary/game/layout/Method.h"
#endif
#if __has_include("org/allbinary/game/layer/Method.h")
#include "org/allbinary/game/layer/Method.h"
#endif
#if __has_include("org/allbinary/game/layer/Method.h")
#include "org/allbinary/game/layer/Method.h"
#endif
#if __has_include("org/allbinary/game/layer/Method.h")
#include "org/allbinary/game/layer/Method.h"
#endif
#if __has_include("org/allbinary/game/layout/Method.h")
#include "org/allbinary/game/layout/Method.h"
#endif
#if __has_include("org/allbinary/game/layout/Method.h")
#include "org/allbinary/game/layout/Method.h"
#endif
#if __has_include("org/allbinary/graphics/Method.h")
#include "org/allbinary/graphics/Method.h"
#endif
#if __has_include("org/allbinary/math/Method.h")
#include "org/allbinary/math/Method.h"
#endif
#if __has_include("org/allbinary/util/Method.h")
#include "org/allbinary/util/Method.h"
#endif
#if __has_include("org/allbinary/game/layer/Method.h")
#include "org/allbinary/game/layer/Method.h"
#endif
#if __has_include("org/allbinary/graphics/color/Method.h")
#include "org/allbinary/graphics/color/Method.h"
#endif
#if __has_include("org/allbinary/logic/system/security/licensing/Method.h")
#include "org/allbinary/logic/system/security/licensing/Method.h"
#endif
#if __has_include("org/json/me/Method.h")
#include "org/json/me/Method.h"
#endif
#if __has_include("org/json/me/Method.h")
#include "org/json/me/Method.h"
#endif
#if __has_include("GDSettingsDialog/Method.h")
#include "GDSettingsDialog/Method.h"
#endif
#if __has_include("GDSettingsDialog/Method.h")
#include "GDSettingsDialog/Method.h"
#endif
#if __has_include("GDLinkedGrid/Method.h")
#include "GDLinkedGrid/Method.h"
#endif
#if __has_include("GDGlobals/Method.h")
#include "GDGlobals/Method.h"
#endif
#if __has_include("GDGlobals/Method.h")
#include "GDGlobals/Method.h"
#endif
#if __has_include("GDGlobals/Method.h")
#include "GDGlobals/Method.h"
#endif
#if __has_include("GDGlobals/Method.h")
#include "GDGlobals/Method.h"
#endif
#if __has_include("GDGlobals/Method.h")
#include "GDGlobals/Method.h"
#endif
#if __has_include("java/util/Method.h")
#include "java/util/Method.h"
#elif __has_include("java/io/Method.h")
#include "java/io/Method.h"
#elif __has_include("java/lang/reflect/Method.h")
#include "java/lang/reflect/Method.h"
#elif __has_include("java/net/Method.h")
#include "java/net/Method.h"
#endif
#if __has_include("org/allbinary/game/canvas/Class.h")
#include "org/allbinary/game/canvas/Class.h"
#endif
#if __has_include("javax/microedition/lcdui/Class.h")
#include "javax/microedition/lcdui/Class.h"
#endif
#if __has_include("org/allbinary/game/configuration/persistance/Class.h")
#include "org/allbinary/game/configuration/persistance/Class.h"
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
#if __has_include("org/allbinary/game/layer/Class.h")
#include "org/allbinary/game/layer/Class.h"
#endif
#if __has_include("org/allbinary/layer/Class.h")
#include "org/allbinary/layer/Class.h"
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
#if __has_include("org/allbinary/graphics/Class.h")
#include "org/allbinary/graphics/Class.h"
#endif
#if __has_include("org/allbinary/math/Class.h")
#include "org/allbinary/math/Class.h"
#endif
#if __has_include("org/allbinary/util/Class.h")
#include "org/allbinary/util/Class.h"
#endif
#if __has_include("org/allbinary/game/layer/Class.h")
#include "org/allbinary/game/layer/Class.h"
#endif
#if __has_include("org/allbinary/graphics/color/Class.h")
#include "org/allbinary/graphics/color/Class.h"
#endif
#if __has_include("org/allbinary/logic/system/security/licensing/Class.h")
#include "org/allbinary/logic/system/security/licensing/Class.h"
#endif
#if __has_include("org/json/me/Class.h")
#include "org/json/me/Class.h"
#endif
#if __has_include("org/json/me/Class.h")
#include "org/json/me/Class.h"
#endif
#if __has_include("GDSettingsDialog/Class.h")
#include "GDSettingsDialog/Class.h"
#endif
#if __has_include("GDSettingsDialog/Class.h")
#include "GDSettingsDialog/Class.h"
#endif
#if __has_include("GDLinkedGrid/Class.h")
#include "GDLinkedGrid/Class.h"
#endif
#if __has_include("GDGlobals/Class.h")
#include "GDGlobals/Class.h"
#endif
#if __has_include("GDGlobals/Class.h")
#include "GDGlobals/Class.h"
#endif
#if __has_include("GDGlobals/Class.h")
#include "GDGlobals/Class.h"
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
#if __has_include("org/allbinary/game/canvas/Method.h")
#include "org/allbinary/game/canvas/Method.h"
#endif
#if __has_include("javax/microedition/lcdui/Method.h")
#include "javax/microedition/lcdui/Method.h"
#endif
#if __has_include("org/allbinary/game/configuration/persistance/Method.h")
#include "org/allbinary/game/configuration/persistance/Method.h"
#endif
#if __has_include("org/allbinary/game/layer/Method.h")
#include "org/allbinary/game/layer/Method.h"
#endif
#if __has_include("org/allbinary/game/layer/Method.h")
#include "org/allbinary/game/layer/Method.h"
#endif
#if __has_include("org/allbinary/game/layer/Method.h")
#include "org/allbinary/game/layer/Method.h"
#endif
#if __has_include("org/allbinary/game/layer/Method.h")
#include "org/allbinary/game/layer/Method.h"
#endif
#if __has_include("org/allbinary/layer/Method.h")
#include "org/allbinary/layer/Method.h"
#endif
#if __has_include("org/allbinary/game/layer/Method.h")
#include "org/allbinary/game/layer/Method.h"
#endif
#if __has_include("org/allbinary/game/layout/Method.h")
#include "org/allbinary/game/layout/Method.h"
#endif
#if __has_include("org/allbinary/game/layout/Method.h")
#include "org/allbinary/game/layout/Method.h"
#endif
#if __has_include("org/allbinary/game/layer/Method.h")
#include "org/allbinary/game/layer/Method.h"
#endif
#if __has_include("org/allbinary/game/layer/Method.h")
#include "org/allbinary/game/layer/Method.h"
#endif
#if __has_include("org/allbinary/game/layer/Method.h")
#include "org/allbinary/game/layer/Method.h"
#endif
#if __has_include("org/allbinary/game/layout/Method.h")
#include "org/allbinary/game/layout/Method.h"
#endif
#if __has_include("org/allbinary/game/layout/Method.h")
#include "org/allbinary/game/layout/Method.h"
#endif
#if __has_include("org/allbinary/graphics/Method.h")
#include "org/allbinary/graphics/Method.h"
#endif
#if __has_include("org/allbinary/math/Method.h")
#include "org/allbinary/math/Method.h"
#endif
#if __has_include("org/allbinary/util/Method.h")
#include "org/allbinary/util/Method.h"
#endif
#if __has_include("org/allbinary/game/layer/Method.h")
#include "org/allbinary/game/layer/Method.h"
#endif
#if __has_include("org/allbinary/graphics/color/Method.h")
#include "org/allbinary/graphics/color/Method.h"
#endif
#if __has_include("org/allbinary/logic/system/security/licensing/Method.h")
#include "org/allbinary/logic/system/security/licensing/Method.h"
#endif
#if __has_include("org/json/me/Method.h")
#include "org/json/me/Method.h"
#endif
#if __has_include("org/json/me/Method.h")
#include "org/json/me/Method.h"
#endif
#if __has_include("GDSettingsDialog/Method.h")
#include "GDSettingsDialog/Method.h"
#endif
#if __has_include("GDSettingsDialog/Method.h")
#include "GDSettingsDialog/Method.h"
#endif
#if __has_include("GDLinkedGrid/Method.h")
#include "GDLinkedGrid/Method.h"
#endif
#if __has_include("GDGlobals/Method.h")
#include "GDGlobals/Method.h"
#endif
#if __has_include("GDGlobals/Method.h")
#include "GDGlobals/Method.h"
#endif
#if __has_include("GDGlobals/Method.h")
#include "GDGlobals/Method.h"
#endif
#if __has_include("GDGlobals/Method.h")
#include "GDGlobals/Method.h"
#endif
#if __has_include("GDGlobals/Method.h")
#include "GDGlobals/Method.h"
#endif
#if __has_include("java/util/Method.h")
#include "java/util/Method.h"
#elif __has_include("java/io/Method.h")
#include "java/io/Method.h"
#elif __has_include("java/lang/reflect/Method.h")
#include "java/lang/reflect/Method.h"
#elif __has_include("java/net/Method.h")
#include "java/net/Method.h"
#endif
#if __has_include("org/allbinary/game/canvas/Field.h")
#include "org/allbinary/game/canvas/Field.h"
#endif
#if __has_include("javax/microedition/lcdui/Field.h")
#include "javax/microedition/lcdui/Field.h"
#endif
#if __has_include("org/allbinary/game/configuration/persistance/Field.h")
#include "org/allbinary/game/configuration/persistance/Field.h"
#endif
#if __has_include("org/allbinary/game/layer/Field.h")
#include "org/allbinary/game/layer/Field.h"
#endif
#if __has_include("org/allbinary/game/layer/Field.h")
#include "org/allbinary/game/layer/Field.h"
#endif
#if __has_include("org/allbinary/game/layer/Field.h")
#include "org/allbinary/game/layer/Field.h"
#endif
#if __has_include("org/allbinary/game/layer/Field.h")
#include "org/allbinary/game/layer/Field.h"
#endif
#if __has_include("org/allbinary/layer/Field.h")
#include "org/allbinary/layer/Field.h"
#endif
#if __has_include("org/allbinary/game/layer/Field.h")
#include "org/allbinary/game/layer/Field.h"
#endif
#if __has_include("org/allbinary/game/layout/Field.h")
#include "org/allbinary/game/layout/Field.h"
#endif
#if __has_include("org/allbinary/game/layout/Field.h")
#include "org/allbinary/game/layout/Field.h"
#endif
#if __has_include("org/allbinary/game/layer/Field.h")
#include "org/allbinary/game/layer/Field.h"
#endif
#if __has_include("org/allbinary/game/layer/Field.h")
#include "org/allbinary/game/layer/Field.h"
#endif
#if __has_include("org/allbinary/game/layer/Field.h")
#include "org/allbinary/game/layer/Field.h"
#endif
#if __has_include("org/allbinary/game/layout/Field.h")
#include "org/allbinary/game/layout/Field.h"
#endif
#if __has_include("org/allbinary/game/layout/Field.h")
#include "org/allbinary/game/layout/Field.h"
#endif
#if __has_include("org/allbinary/graphics/Field.h")
#include "org/allbinary/graphics/Field.h"
#endif
#if __has_include("org/allbinary/math/Field.h")
#include "org/allbinary/math/Field.h"
#endif
#if __has_include("org/allbinary/util/Field.h")
#include "org/allbinary/util/Field.h"
#endif
#if __has_include("org/allbinary/game/layer/Field.h")
#include "org/allbinary/game/layer/Field.h"
#endif
#if __has_include("org/allbinary/graphics/color/Field.h")
#include "org/allbinary/graphics/color/Field.h"
#endif
#if __has_include("org/allbinary/logic/system/security/licensing/Field.h")
#include "org/allbinary/logic/system/security/licensing/Field.h"
#endif
#if __has_include("org/json/me/Field.h")
#include "org/json/me/Field.h"
#endif
#if __has_include("org/json/me/Field.h")
#include "org/json/me/Field.h"
#endif
#if __has_include("GDSettingsDialog/Field.h")
#include "GDSettingsDialog/Field.h"
#endif
#if __has_include("GDSettingsDialog/Field.h")
#include "GDSettingsDialog/Field.h"
#endif
#if __has_include("GDLinkedGrid/Field.h")
#include "GDLinkedGrid/Field.h"
#endif
#if __has_include("GDGlobals/Field.h")
#include "GDGlobals/Field.h"
#endif
#if __has_include("GDGlobals/Field.h")
#include "GDGlobals/Field.h"
#endif
#if __has_include("GDGlobals/Field.h")
#include "GDGlobals/Field.h"
#endif
#if __has_include("GDGlobals/Field.h")
#include "GDGlobals/Field.h"
#endif
#if __has_include("GDGlobals/Field.h")
#include "GDGlobals/Field.h"
#endif
#if __has_include("java/util/Field.h")
#include "java/util/Field.h"
#elif __has_include("java/io/Field.h")
#include "java/io/Field.h"
#elif __has_include("java/lang/reflect/Field.h")
#include "java/lang/reflect/Field.h"
#elif __has_include("java/net/Field.h")
#include "java/net/Field.h"
#endif
#if __has_include("org/allbinary/game/canvas/Class.h")
#include "org/allbinary/game/canvas/Class.h"
#endif
#if __has_include("javax/microedition/lcdui/Class.h")
#include "javax/microedition/lcdui/Class.h"
#endif
#if __has_include("org/allbinary/game/configuration/persistance/Class.h")
#include "org/allbinary/game/configuration/persistance/Class.h"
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
#if __has_include("org/allbinary/game/layer/Class.h")
#include "org/allbinary/game/layer/Class.h"
#endif
#if __has_include("org/allbinary/layer/Class.h")
#include "org/allbinary/layer/Class.h"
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
#if __has_include("org/allbinary/graphics/Class.h")
#include "org/allbinary/graphics/Class.h"
#endif
#if __has_include("org/allbinary/math/Class.h")
#include "org/allbinary/math/Class.h"
#endif
#if __has_include("org/allbinary/util/Class.h")
#include "org/allbinary/util/Class.h"
#endif
#if __has_include("org/allbinary/game/layer/Class.h")
#include "org/allbinary/game/layer/Class.h"
#endif
#if __has_include("org/allbinary/graphics/color/Class.h")
#include "org/allbinary/graphics/color/Class.h"
#endif
#if __has_include("org/allbinary/logic/system/security/licensing/Class.h")
#include "org/allbinary/logic/system/security/licensing/Class.h"
#endif
#if __has_include("org/json/me/Class.h")
#include "org/json/me/Class.h"
#endif
#if __has_include("org/json/me/Class.h")
#include "org/json/me/Class.h"
#endif
#if __has_include("GDSettingsDialog/Class.h")
#include "GDSettingsDialog/Class.h"
#endif
#if __has_include("GDSettingsDialog/Class.h")
#include "GDSettingsDialog/Class.h"
#endif
#if __has_include("GDLinkedGrid/Class.h")
#include "GDLinkedGrid/Class.h"
#endif
#if __has_include("GDGlobals/Class.h")
#include "GDGlobals/Class.h"
#endif
#if __has_include("GDGlobals/Class.h")
#include "GDGlobals/Class.h"
#endif
#if __has_include("GDGlobals/Class.h")
#include "GDGlobals/Class.h"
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
#if __has_include("org/allbinary/game/canvas/Field.h")
#include "org/allbinary/game/canvas/Field.h"
#endif
#if __has_include("javax/microedition/lcdui/Field.h")
#include "javax/microedition/lcdui/Field.h"
#endif
#if __has_include("org/allbinary/game/configuration/persistance/Field.h")
#include "org/allbinary/game/configuration/persistance/Field.h"
#endif
#if __has_include("org/allbinary/game/layer/Field.h")
#include "org/allbinary/game/layer/Field.h"
#endif
#if __has_include("org/allbinary/game/layer/Field.h")
#include "org/allbinary/game/layer/Field.h"
#endif
#if __has_include("org/allbinary/game/layer/Field.h")
#include "org/allbinary/game/layer/Field.h"
#endif
#if __has_include("org/allbinary/game/layer/Field.h")
#include "org/allbinary/game/layer/Field.h"
#endif
#if __has_include("org/allbinary/layer/Field.h")
#include "org/allbinary/layer/Field.h"
#endif
#if __has_include("org/allbinary/game/layer/Field.h")
#include "org/allbinary/game/layer/Field.h"
#endif
#if __has_include("org/allbinary/game/layout/Field.h")
#include "org/allbinary/game/layout/Field.h"
#endif
#if __has_include("org/allbinary/game/layout/Field.h")
#include "org/allbinary/game/layout/Field.h"
#endif
#if __has_include("org/allbinary/game/layer/Field.h")
#include "org/allbinary/game/layer/Field.h"
#endif
#if __has_include("org/allbinary/game/layer/Field.h")
#include "org/allbinary/game/layer/Field.h"
#endif
#if __has_include("org/allbinary/game/layer/Field.h")
#include "org/allbinary/game/layer/Field.h"
#endif
#if __has_include("org/allbinary/game/layout/Field.h")
#include "org/allbinary/game/layout/Field.h"
#endif
#if __has_include("org/allbinary/game/layout/Field.h")
#include "org/allbinary/game/layout/Field.h"
#endif
#if __has_include("org/allbinary/graphics/Field.h")
#include "org/allbinary/graphics/Field.h"
#endif
#if __has_include("org/allbinary/math/Field.h")
#include "org/allbinary/math/Field.h"
#endif
#if __has_include("org/allbinary/util/Field.h")
#include "org/allbinary/util/Field.h"
#endif
#if __has_include("org/allbinary/game/layer/Field.h")
#include "org/allbinary/game/layer/Field.h"
#endif
#if __has_include("org/allbinary/graphics/color/Field.h")
#include "org/allbinary/graphics/color/Field.h"
#endif
#if __has_include("org/allbinary/logic/system/security/licensing/Field.h")
#include "org/allbinary/logic/system/security/licensing/Field.h"
#endif
#if __has_include("org/json/me/Field.h")
#include "org/json/me/Field.h"
#endif
#if __has_include("org/json/me/Field.h")
#include "org/json/me/Field.h"
#endif
#if __has_include("GDSettingsDialog/Field.h")
#include "GDSettingsDialog/Field.h"
#endif
#if __has_include("GDSettingsDialog/Field.h")
#include "GDSettingsDialog/Field.h"
#endif
#if __has_include("GDLinkedGrid/Field.h")
#include "GDLinkedGrid/Field.h"
#endif
#if __has_include("GDGlobals/Field.h")
#include "GDGlobals/Field.h"
#endif
#if __has_include("GDGlobals/Field.h")
#include "GDGlobals/Field.h"
#endif
#if __has_include("GDGlobals/Field.h")
#include "GDGlobals/Field.h"
#endif
#if __has_include("GDGlobals/Field.h")
#include "GDGlobals/Field.h"
#endif
#if __has_include("GDGlobals/Field.h")
#include "GDGlobals/Field.h"
#endif
#if __has_include("java/util/Field.h")
#include "java/util/Field.h"
#elif __has_include("java/io/Field.h")
#include "java/io/Field.h"
#elif __has_include("java/lang/reflect/Field.h")
#include "java/lang/reflect/Field.h"
#elif __has_include("java/net/Field.h")
#include "java/net/Field.h"
#endif
#if __has_include("org/allbinary/game/canvas/Class.h")
#include "org/allbinary/game/canvas/Class.h"
#endif
#if __has_include("javax/microedition/lcdui/Class.h")
#include "javax/microedition/lcdui/Class.h"
#endif
#if __has_include("org/allbinary/game/configuration/persistance/Class.h")
#include "org/allbinary/game/configuration/persistance/Class.h"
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
#if __has_include("org/allbinary/game/layer/Class.h")
#include "org/allbinary/game/layer/Class.h"
#endif
#if __has_include("org/allbinary/layer/Class.h")
#include "org/allbinary/layer/Class.h"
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
#if __has_include("org/allbinary/graphics/Class.h")
#include "org/allbinary/graphics/Class.h"
#endif
#if __has_include("org/allbinary/math/Class.h")
#include "org/allbinary/math/Class.h"
#endif
#if __has_include("org/allbinary/util/Class.h")
#include "org/allbinary/util/Class.h"
#endif
#if __has_include("org/allbinary/game/layer/Class.h")
#include "org/allbinary/game/layer/Class.h"
#endif
#if __has_include("org/allbinary/graphics/color/Class.h")
#include "org/allbinary/graphics/color/Class.h"
#endif
#if __has_include("org/allbinary/logic/system/security/licensing/Class.h")
#include "org/allbinary/logic/system/security/licensing/Class.h"
#endif
#if __has_include("org/json/me/Class.h")
#include "org/json/me/Class.h"
#endif
#if __has_include("org/json/me/Class.h")
#include "org/json/me/Class.h"
#endif
#if __has_include("GDSettingsDialog/Class.h")
#include "GDSettingsDialog/Class.h"
#endif
#if __has_include("GDSettingsDialog/Class.h")
#include "GDSettingsDialog/Class.h"
#endif
#if __has_include("GDLinkedGrid/Class.h")
#include "GDLinkedGrid/Class.h"
#endif
#if __has_include("GDGlobals/Class.h")
#include "GDGlobals/Class.h"
#endif
#if __has_include("GDGlobals/Class.h")
#include "GDGlobals/Class.h"
#endif
#if __has_include("GDGlobals/Class.h")
#include "GDGlobals/Class.h"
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
#if __has_include("org/allbinary/game/canvas/Field.h")
#include "org/allbinary/game/canvas/Field.h"
#endif
#if __has_include("javax/microedition/lcdui/Field.h")
#include "javax/microedition/lcdui/Field.h"
#endif
#if __has_include("org/allbinary/game/configuration/persistance/Field.h")
#include "org/allbinary/game/configuration/persistance/Field.h"
#endif
#if __has_include("org/allbinary/game/layer/Field.h")
#include "org/allbinary/game/layer/Field.h"
#endif
#if __has_include("org/allbinary/game/layer/Field.h")
#include "org/allbinary/game/layer/Field.h"
#endif
#if __has_include("org/allbinary/game/layer/Field.h")
#include "org/allbinary/game/layer/Field.h"
#endif
#if __has_include("org/allbinary/game/layer/Field.h")
#include "org/allbinary/game/layer/Field.h"
#endif
#if __has_include("org/allbinary/layer/Field.h")
#include "org/allbinary/layer/Field.h"
#endif
#if __has_include("org/allbinary/game/layer/Field.h")
#include "org/allbinary/game/layer/Field.h"
#endif
#if __has_include("org/allbinary/game/layout/Field.h")
#include "org/allbinary/game/layout/Field.h"
#endif
#if __has_include("org/allbinary/game/layout/Field.h")
#include "org/allbinary/game/layout/Field.h"
#endif
#if __has_include("org/allbinary/game/layer/Field.h")
#include "org/allbinary/game/layer/Field.h"
#endif
#if __has_include("org/allbinary/game/layer/Field.h")
#include "org/allbinary/game/layer/Field.h"
#endif
#if __has_include("org/allbinary/game/layer/Field.h")
#include "org/allbinary/game/layer/Field.h"
#endif
#if __has_include("org/allbinary/game/layout/Field.h")
#include "org/allbinary/game/layout/Field.h"
#endif
#if __has_include("org/allbinary/game/layout/Field.h")
#include "org/allbinary/game/layout/Field.h"
#endif
#if __has_include("org/allbinary/graphics/Field.h")
#include "org/allbinary/graphics/Field.h"
#endif
#if __has_include("org/allbinary/math/Field.h")
#include "org/allbinary/math/Field.h"
#endif
#if __has_include("org/allbinary/util/Field.h")
#include "org/allbinary/util/Field.h"
#endif
#if __has_include("org/allbinary/game/layer/Field.h")
#include "org/allbinary/game/layer/Field.h"
#endif
#if __has_include("org/allbinary/graphics/color/Field.h")
#include "org/allbinary/graphics/color/Field.h"
#endif
#if __has_include("org/allbinary/logic/system/security/licensing/Field.h")
#include "org/allbinary/logic/system/security/licensing/Field.h"
#endif
#if __has_include("org/json/me/Field.h")
#include "org/json/me/Field.h"
#endif
#if __has_include("org/json/me/Field.h")
#include "org/json/me/Field.h"
#endif
#if __has_include("GDSettingsDialog/Field.h")
#include "GDSettingsDialog/Field.h"
#endif
#if __has_include("GDSettingsDialog/Field.h")
#include "GDSettingsDialog/Field.h"
#endif
#if __has_include("GDLinkedGrid/Field.h")
#include "GDLinkedGrid/Field.h"
#endif
#if __has_include("GDGlobals/Field.h")
#include "GDGlobals/Field.h"
#endif
#if __has_include("GDGlobals/Field.h")
#include "GDGlobals/Field.h"
#endif
#if __has_include("GDGlobals/Field.h")
#include "GDGlobals/Field.h"
#endif
#if __has_include("GDGlobals/Field.h")
#include "GDGlobals/Field.h"
#endif
#if __has_include("GDGlobals/Field.h")
#include "GDGlobals/Field.h"
#endif
#if __has_include("java/util/Field.h")
#include "java/util/Field.h"
#elif __has_include("java/io/Field.h")
#include "java/io/Field.h"
#elif __has_include("java/lang/reflect/Field.h")
#include "java/lang/reflect/Field.h"
#elif __has_include("java/net/Field.h")
#include "java/net/Field.h"
#endif
#if __has_include("org/allbinary/game/canvas/Class.h")
#include "org/allbinary/game/canvas/Class.h"
#endif
#if __has_include("javax/microedition/lcdui/Class.h")
#include "javax/microedition/lcdui/Class.h"
#endif
#if __has_include("org/allbinary/game/configuration/persistance/Class.h")
#include "org/allbinary/game/configuration/persistance/Class.h"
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
#if __has_include("org/allbinary/game/layer/Class.h")
#include "org/allbinary/game/layer/Class.h"
#endif
#if __has_include("org/allbinary/layer/Class.h")
#include "org/allbinary/layer/Class.h"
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
#if __has_include("org/allbinary/graphics/Class.h")
#include "org/allbinary/graphics/Class.h"
#endif
#if __has_include("org/allbinary/math/Class.h")
#include "org/allbinary/math/Class.h"
#endif
#if __has_include("org/allbinary/util/Class.h")
#include "org/allbinary/util/Class.h"
#endif
#if __has_include("org/allbinary/game/layer/Class.h")
#include "org/allbinary/game/layer/Class.h"
#endif
#if __has_include("org/allbinary/graphics/color/Class.h")
#include "org/allbinary/graphics/color/Class.h"
#endif
#if __has_include("org/allbinary/logic/system/security/licensing/Class.h")
#include "org/allbinary/logic/system/security/licensing/Class.h"
#endif
#if __has_include("org/json/me/Class.h")
#include "org/json/me/Class.h"
#endif
#if __has_include("org/json/me/Class.h")
#include "org/json/me/Class.h"
#endif
#if __has_include("GDSettingsDialog/Class.h")
#include "GDSettingsDialog/Class.h"
#endif
#if __has_include("GDSettingsDialog/Class.h")
#include "GDSettingsDialog/Class.h"
#endif
#if __has_include("GDLinkedGrid/Class.h")
#include "GDLinkedGrid/Class.h"
#endif
#if __has_include("GDGlobals/Class.h")
#include "GDGlobals/Class.h"
#endif
#if __has_include("GDGlobals/Class.h")
#include "GDGlobals/Class.h"
#endif
#if __has_include("GDGlobals/Class.h")
#include "GDGlobals/Class.h"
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
#if __has_include("org/allbinary/game/layout/GDPointer.h")
#include "org/allbinary/game/layout/GDPointer.h"
#endif
#if __has_include("org/allbinary/game/layer/GDWorldImage.h")
#include "org/allbinary/game/layer/GDWorldImage.h"
#endif
#if __has_include("org/allbinary/game/canvas/Collection.h")
#include "org/allbinary/game/canvas/Collection.h"
#endif
#if __has_include("javax/microedition/lcdui/Collection.h")
#include "javax/microedition/lcdui/Collection.h"
#endif
#if __has_include("org/allbinary/game/configuration/persistance/Collection.h")
#include "org/allbinary/game/configuration/persistance/Collection.h"
#endif
#if __has_include("org/allbinary/game/layer/Collection.h")
#include "org/allbinary/game/layer/Collection.h"
#endif
#if __has_include("org/allbinary/game/layer/Collection.h")
#include "org/allbinary/game/layer/Collection.h"
#endif
#if __has_include("org/allbinary/game/layer/Collection.h")
#include "org/allbinary/game/layer/Collection.h"
#endif
#if __has_include("org/allbinary/game/layer/Collection.h")
#include "org/allbinary/game/layer/Collection.h"
#endif
#if __has_include("org/allbinary/layer/Collection.h")
#include "org/allbinary/layer/Collection.h"
#endif
#if __has_include("org/allbinary/game/layer/Collection.h")
#include "org/allbinary/game/layer/Collection.h"
#endif
#if __has_include("org/allbinary/game/layout/Collection.h")
#include "org/allbinary/game/layout/Collection.h"
#endif
#if __has_include("org/allbinary/game/layout/Collection.h")
#include "org/allbinary/game/layout/Collection.h"
#endif
#if __has_include("org/allbinary/game/layer/Collection.h")
#include "org/allbinary/game/layer/Collection.h"
#endif
#if __has_include("org/allbinary/game/layer/Collection.h")
#include "org/allbinary/game/layer/Collection.h"
#endif
#if __has_include("org/allbinary/game/layer/Collection.h")
#include "org/allbinary/game/layer/Collection.h"
#endif
#if __has_include("org/allbinary/game/layout/Collection.h")
#include "org/allbinary/game/layout/Collection.h"
#endif
#if __has_include("org/allbinary/game/layout/Collection.h")
#include "org/allbinary/game/layout/Collection.h"
#endif
#if __has_include("org/allbinary/graphics/Collection.h")
#include "org/allbinary/graphics/Collection.h"
#endif
#if __has_include("org/allbinary/math/Collection.h")
#include "org/allbinary/math/Collection.h"
#endif
#if __has_include("org/allbinary/util/Collection.h")
#include "org/allbinary/util/Collection.h"
#endif
#if __has_include("org/allbinary/game/layer/Collection.h")
#include "org/allbinary/game/layer/Collection.h"
#endif
#if __has_include("org/allbinary/graphics/color/Collection.h")
#include "org/allbinary/graphics/color/Collection.h"
#endif
#if __has_include("org/allbinary/logic/system/security/licensing/Collection.h")
#include "org/allbinary/logic/system/security/licensing/Collection.h"
#endif
#if __has_include("org/json/me/Collection.h")
#include "org/json/me/Collection.h"
#endif
#if __has_include("org/json/me/Collection.h")
#include "org/json/me/Collection.h"
#endif
#if __has_include("GDSettingsDialog/Collection.h")
#include "GDSettingsDialog/Collection.h"
#endif
#if __has_include("GDSettingsDialog/Collection.h")
#include "GDSettingsDialog/Collection.h"
#endif
#if __has_include("GDLinkedGrid/Collection.h")
#include "GDLinkedGrid/Collection.h"
#endif
#if __has_include("GDGlobals/Collection.h")
#include "GDGlobals/Collection.h"
#endif
#if __has_include("GDGlobals/Collection.h")
#include "GDGlobals/Collection.h"
#endif
#if __has_include("GDGlobals/Collection.h")
#include "GDGlobals/Collection.h"
#endif
#if __has_include("GDGlobals/Collection.h")
#include "GDGlobals/Collection.h"
#endif
#if __has_include("GDGlobals/Collection.h")
#include "GDGlobals/Collection.h"
#endif
#if __has_include("java/util/Collection.h")
#include "java/util/Collection.h"
#elif __has_include("java/io/Collection.h")
#include "java/io/Collection.h"
#elif __has_include("java/lang/reflect/Collection.h")
#include "java/lang/reflect/Collection.h"
#elif __has_include("java/net/Collection.h")
#include "java/net/Collection.h"
#endif
#if __has_include("org/allbinary/game/canvas/Player.h")
#include "org/allbinary/game/canvas/Player.h"
#endif
#if __has_include("javax/microedition/lcdui/Player.h")
#include "javax/microedition/lcdui/Player.h"
#endif
#if __has_include("org/allbinary/game/configuration/persistance/Player.h")
#include "org/allbinary/game/configuration/persistance/Player.h"
#endif
#if __has_include("org/allbinary/game/layer/Player.h")
#include "org/allbinary/game/layer/Player.h"
#endif
#if __has_include("org/allbinary/game/layer/Player.h")
#include "org/allbinary/game/layer/Player.h"
#endif
#if __has_include("org/allbinary/game/layer/Player.h")
#include "org/allbinary/game/layer/Player.h"
#endif
#if __has_include("org/allbinary/game/layer/Player.h")
#include "org/allbinary/game/layer/Player.h"
#endif
#if __has_include("org/allbinary/layer/Player.h")
#include "org/allbinary/layer/Player.h"
#endif
#if __has_include("org/allbinary/game/layer/Player.h")
#include "org/allbinary/game/layer/Player.h"
#endif
#if __has_include("org/allbinary/game/layout/Player.h")
#include "org/allbinary/game/layout/Player.h"
#endif
#if __has_include("org/allbinary/game/layout/Player.h")
#include "org/allbinary/game/layout/Player.h"
#endif
#if __has_include("org/allbinary/game/layer/Player.h")
#include "org/allbinary/game/layer/Player.h"
#endif
#if __has_include("org/allbinary/game/layer/Player.h")
#include "org/allbinary/game/layer/Player.h"
#endif
#if __has_include("org/allbinary/game/layer/Player.h")
#include "org/allbinary/game/layer/Player.h"
#endif
#if __has_include("org/allbinary/game/layout/Player.h")
#include "org/allbinary/game/layout/Player.h"
#endif
#if __has_include("org/allbinary/game/layout/Player.h")
#include "org/allbinary/game/layout/Player.h"
#endif
#if __has_include("org/allbinary/graphics/Player.h")
#include "org/allbinary/graphics/Player.h"
#endif
#if __has_include("org/allbinary/math/Player.h")
#include "org/allbinary/math/Player.h"
#endif
#if __has_include("org/allbinary/util/Player.h")
#include "org/allbinary/util/Player.h"
#endif
#if __has_include("org/allbinary/game/layer/Player.h")
#include "org/allbinary/game/layer/Player.h"
#endif
#if __has_include("org/allbinary/graphics/color/Player.h")
#include "org/allbinary/graphics/color/Player.h"
#endif
#if __has_include("org/allbinary/logic/system/security/licensing/Player.h")
#include "org/allbinary/logic/system/security/licensing/Player.h"
#endif
#if __has_include("org/json/me/Player.h")
#include "org/json/me/Player.h"
#endif
#if __has_include("org/json/me/Player.h")
#include "org/json/me/Player.h"
#endif
#if __has_include("GDSettingsDialog/Player.h")
#include "GDSettingsDialog/Player.h"
#endif
#if __has_include("GDSettingsDialog/Player.h")
#include "GDSettingsDialog/Player.h"
#endif
#if __has_include("GDLinkedGrid/Player.h")
#include "GDLinkedGrid/Player.h"
#endif
#if __has_include("GDGlobals/Player.h")
#include "GDGlobals/Player.h"
#endif
#if __has_include("GDGlobals/Player.h")
#include "GDGlobals/Player.h"
#endif
#if __has_include("GDGlobals/Player.h")
#include "GDGlobals/Player.h"
#endif
#if __has_include("GDGlobals/Player.h")
#include "GDGlobals/Player.h"
#endif
#if __has_include("GDGlobals/Player.h")
#include "GDGlobals/Player.h"
#endif
#if __has_include("org/json/me/JSONObject.h")
#include "org/json/me/JSONObject.h"
#endif

// Java anonymous class new Runnable() { ... }
typedef struct GDInstructionState_Anon1 GDInstructionState_Anon1;
static void* GDInstructionState_Anon1_alloc(void* outer_this, GDNode* action);
static void* GDInstructionState_Anon1_initFields(void* java_self);

// Java anonymous class new Runnable() { ... }
typedef struct GDInstructionState_Anon2 GDInstructionState_Anon2;
static void* GDInstructionState_Anon2_alloc(void* outer_this, int32_t token, const char* url, const char* body, const char* method, const char* contentType, const char* result, const char* error, GDNode** continuation);
static void* GDInstructionState_Anon2_initFields(void* java_self);


    
    
    
    
    
    
    
typedef struct GDInstructionState_Drag GDInstructionState_Drag;
struct GDInstructionState_Drag {
    GDGameLayer* layer;
    const char* behavior;
    int32_t offsetX;
    int32_t offsetY;
};
extern const JavaRefs GDInstructionState_Drag_refs;


GDInstructionState_Drag* GDInstructionState_Drag_new(GDGameLayer* layer, const char* behavior, int32_t x, int32_t y);
    
void GDInstructionState_Drag_init(GDInstructionState_Drag* this, GDGameLayer* layer, const char* behavior, int32_t x, int32_t y);
#define GDInstructionState_Drag_new4 GDInstructionState_Drag_new
#define GDInstructionState_Drag_init4 GDInstructionState_Drag_init
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDInstructionState_Drag_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDInstructionState_Drag_register(void);

    
typedef struct GDInstructionState_DragOrigin GDInstructionState_DragOrigin;
struct GDInstructionState_DragOrigin {
    GDObject* anyType;
    const char* behavior;
    int32_t x;
    int32_t y;
};
extern const JavaRefs GDInstructionState_DragOrigin_refs;


GDInstructionState_DragOrigin* GDInstructionState_DragOrigin_new(GDGameLayer* layer, const char* behavior);
    
void GDInstructionState_DragOrigin_init(GDInstructionState_DragOrigin* this, GDGameLayer* layer, const char* behavior);
#define GDInstructionState_DragOrigin_new2 GDInstructionState_DragOrigin_new
#define GDInstructionState_DragOrigin_init2 GDInstructionState_DragOrigin_init
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDInstructionState_DragOrigin_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDInstructionState_DragOrigin_register(void);

    
    
typedef struct GDInstructionState_ObjectTimer GDInstructionState_ObjectTimer;
struct GDInstructionState_ObjectTimer {
    int64_t start;
    int64_t pausedAt;
};
extern const JavaRefs GDInstructionState_ObjectTimer_refs;


GDInstructionState_ObjectTimer* GDInstructionState_ObjectTimer_new(int64_t now);
    
void GDInstructionState_ObjectTimer_init(GDInstructionState_ObjectTimer* this, int64_t now);
    
int64_t GDInstructionState_ObjectTimer_elapsed(GDInstructionState_ObjectTimer* this, int64_t now);
#define GDInstructionState_ObjectTimer_new1 GDInstructionState_ObjectTimer_new
#define GDInstructionState_ObjectTimer_init1 GDInstructionState_ObjectTimer_init
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDInstructionState_ObjectTimer_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDInstructionState_ObjectTimer_register(void);

    
    
typedef struct GDInstructionState_DeferredCall GDInstructionState_DeferredCall;
struct GDInstructionState_DeferredCall {
    int64_t due;
    Runnable* action;
};
extern const JavaRefs GDInstructionState_DeferredCall_refs;


GDInstructionState_DeferredCall* GDInstructionState_DeferredCall_new(int64_t due, Runnable* action);
    
void GDInstructionState_DeferredCall_init(GDInstructionState_DeferredCall* this, int64_t due, Runnable* action);
#define GDInstructionState_DeferredCall_new2 GDInstructionState_DeferredCall_new
#define GDInstructionState_DeferredCall_init2 GDInstructionState_DeferredCall_init
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDInstructionState_DeferredCall_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDInstructionState_DeferredCall_register(void);

    
typedef struct GDInstructionState_LinkedPress GDInstructionState_LinkedPress;
struct GDInstructionState_LinkedPress {
    GDGameLayer** slots;
    int32_t sourceSlot;
    int32_t targetSlot;
    GDGameLayer* previousSource;
    GDGameLayer* previousTarget;
    HashMap* previousPicks;
};
extern const JavaRefs GDInstructionState_LinkedPress_refs;


GDInstructionState_LinkedPress* GDInstructionState_LinkedPress_new(GDGameLayer** slots, int32_t sourceSlot, int32_t targetSlot, HashMap* picks);
    
void GDInstructionState_LinkedPress_init(GDInstructionState_LinkedPress* this, GDGameLayer** slots, int32_t sourceSlot, int32_t targetSlot, HashMap* picks);
#define GDInstructionState_LinkedPress_new4 GDInstructionState_LinkedPress_new
#define GDInstructionState_LinkedPress_init4 GDInstructionState_LinkedPress_init
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDInstructionState_LinkedPress_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDInstructionState_LinkedPress_register(void);

    
typedef struct GDInstructionState_Attachment GDInstructionState_Attachment;
struct GDInstructionState_Attachment {
    GDGameLayer* base;
    int32_t dx;
    int32_t dy;
    int32_t start;
    int32_t offset;
    float baseX;
    float baseY;
    float lastX;
    float lastY;
};
extern const JavaRefs GDInstructionState_Attachment_refs;


GDInstructionState_Attachment* GDInstructionState_Attachment_new(GDGameLayer* child, GDGameLayer* base);
    
void GDInstructionState_Attachment_init(GDInstructionState_Attachment* this, GDGameLayer* child, GDGameLayer* base);
    
void GDInstructionState_Attachment_apply(GDInstructionState_Attachment* this, GDGameLayer* child);
#define GDInstructionState_Attachment_new2 GDInstructionState_Attachment_new
#define GDInstructionState_Attachment_init2 GDInstructionState_Attachment_init
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDInstructionState_Attachment_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDInstructionState_Attachment_register(void);

    
    
typedef struct GDInstructionState_Fade GDInstructionState_Fade;
struct GDInstructionState_Fade {
    HashMap* channels;
    int32_t index;
    GDGlobals_Channel* channel;
    int32_t initial;
    int32_t target;
    int64_t start;
    int64_t duration;
};
extern const JavaRefs GDInstructionState_Fade_refs;


GDInstructionState_Fade* GDInstructionState_Fade_new(HashMap* channels, int32_t index, int32_t target, int64_t duration);
    
void GDInstructionState_Fade_init(GDInstructionState_Fade* this, HashMap* channels, int32_t index, int32_t target, int64_t duration);
    
bool GDInstructionState_Fade_step(GDInstructionState_Fade* this, int64_t now);
#define GDInstructionState_Fade_new4 GDInstructionState_Fade_new
#define GDInstructionState_Fade_init4 GDInstructionState_Fade_init
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDInstructionState_Fade_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDInstructionState_Fade_register(void);

    
    
typedef struct GDInstructionState_Response GDInstructionState_Response;
struct GDInstructionState_Response {
    int32_t generation;
    const char* destination;
    const char* body;
    GDNode** continuation;
};
extern const JavaRefs GDInstructionState_Response_refs;


GDInstructionState_Response* GDInstructionState_Response_new(int32_t generation, const char* destination, const char* body, GDNode** continuation);
    
void GDInstructionState_Response_init(GDInstructionState_Response* this, int32_t generation, const char* destination, const char* body, GDNode** continuation);
#define GDInstructionState_Response_new4 GDInstructionState_Response_new
#define GDInstructionState_Response_init4 GDInstructionState_Response_init
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDInstructionState_Response_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDInstructionState_Response_register(void);

    
static const char* GDInstructionState_RETURN_TWEEN = "__CancellableDraggable";
GDInstructionState_OrientationSource* GDInstructionState_orientationSource;

JAVA_REFS_OF(GDInstructionState, nullptr, JAVA_FIELD_OFFSET(GDInstructionState, dialogue), JAVA_FIELD_OFFSET(GDInstructionState, layerManager), JAVA_FIELD_OFFSET(GDInstructionState, variables), JAVA_FIELD_OFFSET(GDInstructionState, quests), JAVA_FIELD_OFFSET(GDInstructionState, layerTimeScale), JAVA_FIELD_OFFSET(GDInstructionState, cameraZooms), JAVA_FIELD_OFFSET(GDInstructionState, dungeonLayers), JAVA_FIELD_OFFSET(GDInstructionState, cameraAngles), JAVA_FIELD_OFFSET(GDInstructionState, cameraX), JAVA_FIELD_OFFSET(GDInstructionState, cameraY), JAVA_FIELD_OFFSET(GDInstructionState, originalColors), JAVA_FIELD_OFFSET(GDInstructionState, effects), JAVA_FIELD_OFFSET(GDInstructionState, storage), JAVA_FIELD_OFFSET(GDInstructionState, down), JAVA_FIELD_OFFSET(GDInstructionState, pressed), JAVA_FIELD_OFFSET(GDInstructionState, released), JAVA_FIELD_OFFSET(GDInstructionState, releasedControllers), JAVA_FIELD_OFFSET(GDInstructionState, voiceRecognition), JAVA_FIELD_OFFSET(GDInstructionState, controllerPresses), JAVA_FIELD_OFFSET(GDInstructionState, controllerReleases), JAVA_FIELD_OFFSET(GDInstructionState, heldButtons), JAVA_FIELD_OFFSET(GDInstructionState, controllerDown), JAVA_FIELD_OFFSET(GDInstructionState, sceneStarted), JAVA_FIELD_OFFSET(GDInstructionState, fades), JAVA_FIELD_OFFSET(GDInstructionState, responses), JAVA_FIELD_OFFSET(GDInstructionState, heldEvents), JAVA_FIELD_OFFSET(GDInstructionState, opened), JAVA_FIELD_OFFSET(GDInstructionState, resumed), JAVA_FIELD_OFFSET(GDInstructionState, touchStarted), JAVA_FIELD_OFFSET(GDInstructionState, attracted), JAVA_FIELD_OFFSET(GDInstructionState, curves), JAVA_FIELD_OFFSET(GDInstructionState, swipe), JAVA_FIELD_OFFSET(GDInstructionState, objectSwipe), JAVA_FIELD_OFFSET(GDInstructionState, touchStarts), JAVA_FIELD_OFFSET(GDInstructionState, touchEnds), JAVA_FIELD_OFFSET(GDInstructionState, layerListMap), JAVA_FIELD_OFFSET(GDInstructionState, touchPoints), JAVA_FIELD_OFFSET(GDInstructionState, structureStrings), JAVA_FIELD_OFFSET(GDInstructionState, clickedObject), JAVA_FIELD_OFFSET(GDInstructionState, pressedPoints), JAVA_FIELD_OFFSET(GDInstructionState, clickStarts), JAVA_FIELD_OFFSET(GDInstructionState, clickEnds), JAVA_FIELD_OFFSET(GDInstructionState, layersVisible), JAVA_FIELD_OFFSET(GDInstructionState, disabledBehaviors), JAVA_FIELD_OFFSET(GDInstructionState, bombCandidates), JAVA_FIELD_OFFSET(GDInstructionState, stacks), JAVA_FIELD_OFFSET(GDInstructionState, flipNames), JAVA_FIELD_OFFSET(GDInstructionState, spritePoints), JAVA_FIELD_OFFSET(GDInstructionState, reflections), JAVA_FIELD_OFFSET(GDInstructionState, pressedButton), JAVA_FIELD_OFFSET(GDInstructionState, pressNumber), JAVA_FIELD_OFFSET(GDInstructionState, randomIndex), JAVA_FIELD_OFFSET(GDInstructionState, selectorStart), JAVA_FIELD_OFFSET(GDInstructionState, switches), JAVA_FIELD_OFFSET(GDInstructionState, previousSwitches), JAVA_FIELD_OFFSET(GDInstructionState, selectedTool), JAVA_FIELD_OFFSET(GDInstructionState, shadows), JAVA_FIELD_OFFSET(GDInstructionState, panelControls), JAVA_FIELD_OFFSET(GDInstructionState, eventForces), JAVA_FIELD_OFFSET(GDInstructionState, joystickPads), JAVA_FIELD_OFFSET(GDInstructionState, stickAngles), JAVA_FIELD_OFFSET(GDInstructionState, touchSticks), JAVA_FIELD_OFFSET(GDInstructionState, idlePoint), JAVA_FIELD_OFFSET(GDInstructionState, dialogs), JAVA_FIELD_OFFSET(GDInstructionState, titleClicks), JAVA_FIELD_OFFSET(GDInstructionState, orbits), JAVA_FIELD_OFFSET(GDInstructionState, sceneFractions), JAVA_FIELD_OFFSET(GDInstructionState, eventNumbers), JAVA_FIELD_OFFSET(GDInstructionState, groupCamera), JAVA_FIELD_OFFSET(GDInstructionState, drags), JAVA_FIELD_OFFSET(GDInstructionState, dropped), JAVA_FIELD_OFFSET(GDInstructionState, dragOrigins), JAVA_FIELD_OFFSET(GDInstructionState, dragReturns), JAVA_FIELD_OFFSET(GDInstructionState, cancelledDrags), JAVA_FIELD_OFFSET(GDInstructionState, spawners), JAVA_FIELD_OFFSET(GDInstructionState, linkMotion), JAVA_FIELD_OFFSET(GDInstructionState, sliderValues), JAVA_FIELD_OFFSET(GDInstructionState, sliderMaximum), JAVA_FIELD_OFFSET(GDInstructionState, viewControls), JAVA_FIELD_OFFSET(GDInstructionState, controlPointers), JAVA_FIELD_OFFSET(GDInstructionState, sampledX), JAVA_FIELD_OFFSET(GDInstructionState, sampledY), JAVA_FIELD_OFFSET(GDInstructionState, sampledColor), JAVA_FIELD_OFFSET(GDInstructionState, sampled), JAVA_FIELD_OFFSET(GDInstructionState, strokeLayers), JAVA_FIELD_OFFSET(GDInstructionState, strokeBackground), JAVA_FIELD_OFFSET(GDInstructionState, displayImageUnavailable), JAVA_FIELD_OFFSET(GDInstructionState, noise), JAVA_FIELD_OFFSET(GDInstructionState, fieldPaths), JAVA_FIELD_OFFSET(GDInstructionState, noiseFrequencies), JAVA_FIELD_OFFSET(GDInstructionState, noiseOctaves), JAVA_FIELD_OFFSET(GDInstructionState, noisePersistence), JAVA_FIELD_OFFSET(GDInstructionState, noiseLacunarity), JAVA_FIELD_OFFSET(GDInstructionState, rayX), JAVA_FIELD_OFFSET(GDInstructionState, rayY), JAVA_FIELD_OFFSET(GDInstructionState, rayZ), JAVA_FIELD_OFFSET(GDInstructionState, rayDX), JAVA_FIELD_OFFSET(GDInstructionState, rayDY), JAVA_FIELD_OFFSET(GDInstructionState, rayDZ), JAVA_FIELD_OFFSET(GDInstructionState, intersectionX), JAVA_FIELD_OFFSET(GDInstructionState, intersectionY), JAVA_FIELD_OFFSET(GDInstructionState, hasViewRay), JAVA_FIELD_OFFSET(GDInstructionState, cameraPitch), JAVA_FIELD_OFFSET(GDInstructionState, cameraYaw), JAVA_FIELD_OFFSET(GDInstructionState, relativePointer), JAVA_FIELD_OFFSET(GDInstructionState, timeScale), JAVA_FIELD_OFFSET(GDInstructionState, dialogueDelta), JAVA_FIELD_OFFSET(GDInstructionState, orientationListening), JAVA_FIELD_OFFSET(GDInstructionState, orientationAvailable), JAVA_FIELD_OFFSET(GDInstructionState, orientationFromDevice), JAVA_FIELD_OFFSET(GDInstructionState, alpha), JAVA_FIELD_OFFSET(GDInstructionState, beta), JAVA_FIELD_OFFSET(GDInstructionState, gamma), JAVA_FIELD_OFFSET(GDInstructionState, saves), JAVA_FIELD_OFFSET(GDInstructionState, flock), JAVA_FIELD_OFFSET(GDInstructionState, vibration), JAVA_FIELD_OFFSET(GDInstructionState, sceneMillis), JAVA_FIELD_OFFSET(GDInstructionState, objectTimers), JAVA_FIELD_OFFSET(GDInstructionState, tweens), JAVA_FIELD_OFFSET(GDInstructionState, cursorSampleFrame), JAVA_FIELD_OFFSET(GDInstructionState, lastCursorMotion), JAVA_FIELD_OFFSET(GDInstructionState, cursorX), JAVA_FIELD_OFFSET(GDInstructionState, cursorY), JAVA_FIELD_OFFSET(GDInstructionState, movedCursor), JAVA_FIELD_OFFSET(GDInstructionState, deferred), JAVA_FIELD_OFFSET(GDInstructionState, timerStarts), JAVA_FIELD_OFFSET(GDInstructionState, pausedTimers), JAVA_FIELD_OFFSET(GDInstructionState, sceneRemainder), JAVA_FIELD_OFFSET(GDInstructionState, layerRemainders), JAVA_FIELD_OFFSET(GDInstructionState, layerDeltas), JAVA_FIELD_OFFSET(GDInstructionState, frameTimes), JAVA_FIELD_OFFSET(GDInstructionState, framesPerSecond), JAVA_FIELD_OFFSET(GDInstructionState, frameIndex), JAVA_FIELD_OFFSET(GDInstructionState, generation), JAVA_FIELD_OFFSET(GDInstructionState, lights), JAVA_FIELD_OFFSET(GDInstructionState, topDown), JAVA_FIELD_OFFSET(GDInstructionState, roomCamera), JAVA_FIELD_OFFSET(GDInstructionState, unitSelection), JAVA_FIELD_OFFSET(GDInstructionState, sliderNumbers), JAVA_FIELD_OFFSET(GDInstructionState, paths), JAVA_FIELD_OFFSET(GDInstructionState, navigation), JAVA_FIELD_OFFSET(GDInstructionState, flashes), JAVA_FIELD_OFFSET(GDInstructionState, platforms), JAVA_FIELD_OFFSET(GDInstructionState, hedgehog), JAVA_FIELD_OFFSET(GDInstructionState, worlds), JAVA_FIELD_OFFSET(GDInstructionState, jointConnectors), JAVA_FIELD_OFFSET(GDInstructionState, externalX), JAVA_FIELD_OFFSET(GDInstructionState, externalY), JAVA_FIELD_OFFSET(GDInstructionState, worldImages), JAVA_FIELD_OFFSET(GDInstructionState, followedViews), JAVA_FIELD_OFFSET(GDInstructionState, followLimits), JAVA_FIELD_OFFSET(GDInstructionState, lastPressedCode), JAVA_FIELD_OFFSET(GDInstructionState, keySeen), JAVA_FIELD_OFFSET(GDInstructionState, polledLetters), JAVA_FIELD_OFFSET(GDInstructionState, controllerNames), JAVA_FIELD_OFFSET(GDInstructionState, controllerButtons), JAVA_FIELD_OFFSET(GDInstructionState, lastButtonIds), JAVA_FIELD_OFFSET(GDInstructionState, stickPositions), JAVA_FIELD_OFFSET(GDInstructionState, pollsSpace), JAVA_FIELD_OFFSET(GDInstructionState, pollsControl), JAVA_FIELD_OFFSET(GDInstructionState, releasedGroups), JAVA_FIELD_OFFSET(GDInstructionState, linkedPresses), JAVA_FIELD_OFFSET(GDInstructionState, nearestByNode), JAVA_FIELD_OFFSET(GDInstructionState, instanceRandom), JAVA_FIELD_OFFSET(GDInstructionState, instancePicks), JAVA_FIELD_OFFSET(GDInstructionState, oscillations), JAVA_FIELD_OFFSET(GDInstructionState, attachments), JAVA_FIELD_OFFSET(GDInstructionState, depthOffsets), JAVA_FIELD_OFFSET(GDInstructionState, creationDepths), JAVA_FIELD_OFFSET(GDInstructionState, initialDepthPending), JAVA_FIELD_OFFSET(GDInstructionState, initialDepthChecked), -1);














static bool GDInstructionState_inside3(GDInstructionState* this, GDGameLayer* layer, GPoint* point);

static bool GDInstructionState_inside4(GDInstructionState* this, GDGameLayer* layer, int32_t x, int32_t y);































static GPoint* GDInstructionState_stickPosition(GDInstructionState* this, GDGameLayer* layer);










static bool GDInstructionState_insideChoice(GDGameLayer* layer, GPoint* point, int32_t* bounds, int32_t start);






static int32_t GDInstructionState_groupCoordinate(GDInstructionState* this, GDGameLayer* layer, int32_t pixel, bool horizontal);





static void GDInstructionState_finishDragReturns(GDInstructionState* this);























static void GDInstructionState_controlInput(GDInstructionState* this, int32_t id, GPoint* point, bool press, bool ended);




static int32_t GDInstructionState_strokePixel(GDInstructionState* this, int32_t x, int32_t y);








static void GDInstructionState_keyboardOrientation(GDInstructionState* this, int64_t elapsed);




static GDInstructionState_ObjectTimer* GDInstructionState_objectTimer(GDInstructionState* this, GDGameLayer* layer, const char* name);



static bool GDInstructionState_hasObjectTimer(GDInstructionState* this, GDGameLayer* layer, const char* name);











static void GDInstructionState_resumeDueCalls(GDInstructionState* this);




























static double GDInstructionState_physicsCoordinate(GDInstructionState* this, GDGameLayer* layer, GPoint* point, bool horizontal);





static double GDInstructionState_followAxis(double current, double desired, double rate, int64_t elapsed);








static void GDInstructionState_projectView(GDInstructionState* this, const char* name, int32_t originX, int32_t originY);



























static bool GDInstructionState_hasKey(GDInstructionState* this, HashSet* keys, const char* name);

































static void GDInstructionState_initializeDepthOrder(GDInstructionState* this);










static void GDInstructionState_staticInitBody(void) {
    J_S(J_SET(GDInstructionState_orientationSource, J_X(GDInstructionState_OrientationSource_new())));
}

void GDInstructionState_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.canvas.GDInstructionState", GDInstructionState_staticInitBody);
}

void GDInstructionState_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDInstructionState", nullptr);
    java_register_class_name("GDInstructionState", "org.allbinary.game.canvas.GDInstructionState");
    java_register_method("GDInstructionState", "<new>", (void*) GDInstructionState_new);
    java_register_method("GDInstructionState", "cameraZoom", (void*) GDInstructionState_cameraZoom);
    java_register_method("GDInstructionState", "cameraZoom(String|)", (void*) GDInstructionState_cameraZoom);
    java_register_method("GDInstructionState", "cameraZoom@2", (void*) GDInstructionState_cameraZoom);
    java_register_method("GDInstructionState", "setCameraZoom", (void*) GDInstructionState_setCameraZoom);
    java_register_method("GDInstructionState", "setCameraZoom(String|double|)", (void*) GDInstructionState_setCameraZoom);
    java_register_method("GDInstructionState", "setCameraZoom@3", (void*) GDInstructionState_setCameraZoom);
    java_register_method("GDInstructionState", "copyCameraAngle", (void*) GDInstructionState_copyCameraAngle);
    java_register_method("GDInstructionState", "copyCameraAngle(String|String|)", (void*) GDInstructionState_copyCameraAngle);
    java_register_method("GDInstructionState", "copyCameraAngle@3", (void*) GDInstructionState_copyCameraAngle);
    java_register_method("GDInstructionState", "cameraLeft", (void*) GDInstructionState_cameraLeft);
    java_register_method("GDInstructionState", "cameraLeft(String|)", (void*) GDInstructionState_cameraLeft);
    java_register_method("GDInstructionState", "cameraLeft@2", (void*) GDInstructionState_cameraLeft);
    java_register_method("GDInstructionState", "cameraTop", (void*) GDInstructionState_cameraTop);
    java_register_method("GDInstructionState", "cameraTop(String|)", (void*) GDInstructionState_cameraTop);
    java_register_method("GDInstructionState", "cameraTop@2", (void*) GDInstructionState_cameraTop);
    java_register_method("GDInstructionState", "installVoiceRecognition", (void*) GDInstructionState_installVoiceRecognition);
    java_register_method("GDInstructionState", "installVoiceRecognition(GDVoiceRecognition|)", (void*) GDInstructionState_installVoiceRecognition);
    java_register_method("GDInstructionState", "installVoiceRecognition@2", (void*) GDInstructionState_installVoiceRecognition);
    java_register_method("GDInstructionState", "firstMatch", (void*) GDInstructionState_firstMatch);
    java_register_method("GDInstructionState", "firstMatch(int|boolean|)", (void*) GDInstructionState_firstMatch);
    java_register_method("GDInstructionState", "firstMatch@3", (void*) GDInstructionState_firstMatch);
    java_register_method("GDInstructionState", "booleanArgument", (void*) GDInstructionState_booleanArgument);
    java_register_method("GDInstructionState", "booleanArgument(Any[]|int[]|int|)", (void*) GDInstructionState_booleanArgument);
    java_register_method("GDInstructionState", "booleanArgument@4", (void*) GDInstructionState_booleanArgument);
    java_register_method("GDInstructionState", "swipePoint", (void*) GDInstructionState_swipePoint);
    java_register_method("GDInstructionState", "swipePoint(String|)", (void*) GDInstructionState_swipePoint);
    java_register_method("GDInstructionState", "swipePoint@2", (void*) GDInstructionState_swipePoint);
    java_register_method("GDInstructionState", "layerVisible", (void*) GDInstructionState_layerVisible);
    java_register_method("GDInstructionState", "layerVisible(String|)", (void*) GDInstructionState_layerVisible);
    java_register_method("GDInstructionState", "layerVisible@2", (void*) GDInstructionState_layerVisible);
    java_register_method("GDInstructionState", "setLayerVisible", (void*) GDInstructionState_setLayerVisible);
    java_register_method("GDInstructionState", "setLayerVisible(String|boolean|)", (void*) GDInstructionState_setLayerVisible);
    java_register_method("GDInstructionState", "setLayerVisible@3", (void*) GDInstructionState_setLayerVisible);
    java_register_method("GDInstructionState", "initiallyHidden", (void*) GDInstructionState_initiallyHidden);
    java_register_method("GDInstructionState", "initiallyHidden(String|)", (void*) GDInstructionState_initiallyHidden);
    java_register_method("GDInstructionState", "initiallyHidden@2", (void*) GDInstructionState_initiallyHidden);
    java_register_method("GDInstructionState", "inside", (void*) GDInstructionState_inside3);
    java_register_method("GDInstructionState", "inside(GDGameLayer|GPoint|)", (void*) GDInstructionState_inside3);
    java_register_method("GDInstructionState", "inside@3", (void*) GDInstructionState_inside3);
    java_register_method("GDInstructionState", "inside(GDGameLayer|int|int|)", (void*) GDInstructionState_inside4);
    java_register_method("GDInstructionState", "inside@4", (void*) GDInstructionState_inside4);
    java_register_method("GDInstructionState", "enableBehavior", (void*) GDInstructionState_enableBehavior);
    java_register_method("GDInstructionState", "enableBehavior(GDGameLayer|String|boolean|)", (void*) GDInstructionState_enableBehavior);
    java_register_method("GDInstructionState", "enableBehavior@4", (void*) GDInstructionState_enableBehavior);
    java_register_method("GDInstructionState", "initializeBombPlayer", (void*) GDInstructionState_initializeBombPlayer);
    java_register_method("GDInstructionState", "initializeBombPlayer(GDGameLayer|String|double|double|double|String|)", (void*) GDInstructionState_initializeBombPlayer);
    java_register_method("GDInstructionState", "initializeBombPlayer@7", (void*) GDInstructionState_initializeBombPlayer);
    java_register_method("GDInstructionState", "enabled", (void*) GDInstructionState_enabled);
    java_register_method("GDInstructionState", "enabled(GDGameLayer|String|)", (void*) GDInstructionState_enabled);
    java_register_method("GDInstructionState", "enabled@3", (void*) GDInstructionState_enabled);
    java_register_method("GDInstructionState", "stack", (void*) GDInstructionState_stack);
    java_register_method("GDInstructionState", "stack(GDGameLayer|)", (void*) GDInstructionState_stack);
    java_register_method("GDInstructionState", "stack@2", (void*) GDInstructionState_stack);
    java_register_method("GDInstructionState", "configureFlip", (void*) GDInstructionState_configureFlip);
    java_register_method("GDInstructionState", "configureFlip(GDGameLayer|String|String|)", (void*) GDInstructionState_configureFlip);
    java_register_method("GDInstructionState", "configureFlip@4", (void*) GDInstructionState_configureFlip);
    java_register_method("GDInstructionState", "flipped", (void*) GDInstructionState_flipped);
    java_register_method("GDInstructionState", "flipped(GDGameLayer|)", (void*) GDInstructionState_flipped);
    java_register_method("GDInstructionState", "flipped@2", (void*) GDInstructionState_flipped);
    java_register_method("GDInstructionState", "flip", (void*) GDInstructionState_flip);
    java_register_method("GDInstructionState", "flip(GDGameLayer|boolean|)", (void*) GDInstructionState_flip);
    java_register_method("GDInstructionState", "flip@3", (void*) GDInstructionState_flip);
    java_register_method("GDInstructionState", "needsSpritePoints", (void*) GDInstructionState_needsSpritePoints);
    java_register_method("GDInstructionState", "needsSpritePoints()", (void*) GDInstructionState_needsSpritePoints);
    java_register_method("GDInstructionState", "needsSpritePoints@1", (void*) GDInstructionState_needsSpritePoints);
    java_register_method("GDInstructionState", "registerPoint", (void*) GDInstructionState_registerPoint6);
    java_register_method("GDInstructionState", "registerPoint(String|int|String|int|int|)", (void*) GDInstructionState_registerPoint6);
    java_register_method("GDInstructionState", "registerPoint@6", (void*) GDInstructionState_registerPoint6);
    java_register_method("GDInstructionState", "registerPoint(String|int|String|int|int|int|int|)", (void*) GDInstructionState_registerPoint8);
    java_register_method("GDInstructionState", "registerPoint@8", (void*) GDInstructionState_registerPoint8);
    java_register_method("GDInstructionState", "hasOffsetOrigin", (void*) GDInstructionState_hasOffsetOrigin);
    java_register_method("GDInstructionState", "hasOffsetOrigin(GDObject|String|)", (void*) GDInstructionState_hasOffsetOrigin);
    java_register_method("GDInstructionState", "hasOffsetOrigin@3", (void*) GDInstructionState_hasOffsetOrigin);
    java_register_method("GDInstructionState", "spriteWorldPoint", (void*) GDInstructionState_spriteWorldPoint);
    java_register_method("GDInstructionState", "spriteWorldPoint(GDObject|String|boolean|)", (void*) GDInstructionState_spriteWorldPoint);
    java_register_method("GDInstructionState", "spriteWorldPoint@4", (void*) GDInstructionState_spriteWorldPoint);
    java_register_method("GDInstructionState", "pointOffset", (void*) GDInstructionState_pointOffset);
    java_register_method("GDInstructionState", "pointOffset(GDGameLayer|String|int|int|)", (void*) GDInstructionState_pointOffset);
    java_register_method("GDInstructionState", "pointOffset@5", (void*) GDInstructionState_pointOffset);
    java_register_method("GDInstructionState", "pointerDown", (void*) GDInstructionState_pointerDown2);
    java_register_method("GDInstructionState", "pointerDown(String|)", (void*) GDInstructionState_pointerDown2);
    java_register_method("GDInstructionState", "pointerDown@2", (void*) GDInstructionState_pointerDown2);
    java_register_method("GDInstructionState", "pressNumber", (void*) GDInstructionState_pressNumber);
    java_register_method("GDInstructionState", "pressNumber()", (void*) GDInstructionState_pressNumber);
    java_register_method("GDInstructionState", "pressNumber@1", (void*) GDInstructionState_pressNumber);
    java_register_method("GDInstructionState", "touchBeganOnSide", (void*) GDInstructionState_touchBeganOnSide);
    java_register_method("GDInstructionState", "touchBeganOnSide(boolean|int|)", (void*) GDInstructionState_touchBeganOnSide);
    java_register_method("GDInstructionState", "touchBeganOnSide@3", (void*) GDInstructionState_touchBeganOnSide);
    java_register_method("GDInstructionState", "pointerDown()", (void*) GDInstructionState_pointerDown1);
    java_register_method("GDInstructionState", "pointerDown@1", (void*) GDInstructionState_pointerDown1);
    java_register_method("GDInstructionState", "randomIndex", (void*) GDInstructionState_randomIndex);
    java_register_method("GDInstructionState", "randomIndex()", (void*) GDInstructionState_randomIndex);
    java_register_method("GDInstructionState", "randomIndex@1", (void*) GDInstructionState_randomIndex);
    java_register_method("GDInstructionState", "chooseRandom", (void*) GDInstructionState_chooseRandom);
    java_register_method("GDInstructionState", "chooseRandom(BasicArrayList|int|)", (void*) GDInstructionState_chooseRandom);
    java_register_method("GDInstructionState", "chooseRandom@3", (void*) GDInstructionState_chooseRandom);
    java_register_method("GDInstructionState", "pressedCenter", (void*) GDInstructionState_pressedCenter);
    java_register_method("GDInstructionState", "pressedCenter(BasicArrayList|boolean|int|)", (void*) GDInstructionState_pressedCenter);
    java_register_method("GDInstructionState", "pressedCenter@4", (void*) GDInstructionState_pressedCenter);
    java_register_method("GDInstructionState", "startingSelectors", (void*) GDInstructionState_startingSelectors);
    java_register_method("GDInstructionState", "startingSelectors()", (void*) GDInstructionState_startingSelectors);
    java_register_method("GDInstructionState", "startingSelectors@1", (void*) GDInstructionState_startingSelectors);
    java_register_method("GDInstructionState", "updateSelector", (void*) GDInstructionState_updateSelector);
    java_register_method("GDInstructionState", "updateSelector(GDGameLayer|)", (void*) GDInstructionState_updateSelector);
    java_register_method("GDInstructionState", "updateSelector@2", (void*) GDInstructionState_updateSelector);
    java_register_method("GDInstructionState", "pressingAny", (void*) GDInstructionState_pressingAny);
    java_register_method("GDInstructionState", "pressingAny(BasicArrayList|)", (void*) GDInstructionState_pressingAny);
    java_register_method("GDInstructionState", "pressingAny@2", (void*) GDInstructionState_pressingAny);
    java_register_method("GDInstructionState", "hasPointerInput", (void*) GDInstructionState_hasPointerInput);
    java_register_method("GDInstructionState", "hasPointerInput()", (void*) GDInstructionState_hasPointerInput);
    java_register_method("GDInstructionState", "hasPointerInput@1", (void*) GDInstructionState_hasPointerInput);
    java_register_method("GDInstructionState", "updateSwitch", (void*) GDInstructionState_updateSwitch);
    java_register_method("GDInstructionState", "updateSwitch(GDGameLayer|boolean|)", (void*) GDInstructionState_updateSwitch);
    java_register_method("GDInstructionState", "updateSwitch@3", (void*) GDInstructionState_updateSwitch);
    java_register_method("GDInstructionState", "setSwitch", (void*) GDInstructionState_setSwitch);
    java_register_method("GDInstructionState", "setSwitch(GDGameLayer|boolean|)", (void*) GDInstructionState_setSwitch);
    java_register_method("GDInstructionState", "setSwitch@3", (void*) GDInstructionState_setSwitch);
    java_register_method("GDInstructionState", "checked", (void*) GDInstructionState_checked);
    java_register_method("GDInstructionState", "checked(GDGameLayer|)", (void*) GDInstructionState_checked);
    java_register_method("GDInstructionState", "checked@2", (void*) GDInstructionState_checked);
    java_register_method("GDInstructionState", "justSwitched", (void*) GDInstructionState_justSwitched);
    java_register_method("GDInstructionState", "justSwitched(GDGameLayer|boolean|)", (void*) GDInstructionState_justSwitched);
    java_register_method("GDInstructionState", "justSwitched@3", (void*) GDInstructionState_justSwitched);
    java_register_method("GDInstructionState", "registerTouchStick", (void*) GDInstructionState_registerTouchStick);
    java_register_method("GDInstructionState", "registerTouchStick(int|String|BasicArrayList|)", (void*) GDInstructionState_registerTouchStick);
    java_register_method("GDInstructionState", "registerTouchStick@4", (void*) GDInstructionState_registerTouchStick);
    java_register_method("GDInstructionState", "touchStick", (void*) GDInstructionState_touchStick);
    java_register_method("GDInstructionState", "touchStick(int|String|boolean|)", (void*) GDInstructionState_touchStick);
    java_register_method("GDInstructionState", "touchStick@4", (void*) GDInstructionState_touchStick);
    java_register_method("GDInstructionState", "stickPosition", (void*) GDInstructionState_stickPosition);
    java_register_method("GDInstructionState", "stickPosition(GDGameLayer|)", (void*) GDInstructionState_stickPosition);
    java_register_method("GDInstructionState", "stickPosition@2", (void*) GDInstructionState_stickPosition);
    java_register_method("GDInstructionState", "joystick", (void*) GDInstructionState_joystick);
    java_register_method("GDInstructionState", "joystick(GDGameLayer|boolean|)", (void*) GDInstructionState_joystick);
    java_register_method("GDInstructionState", "joystick@3", (void*) GDInstructionState_joystick);
    java_register_method("GDInstructionState", "activateJoystick", (void*) GDInstructionState_activateJoystick);
    java_register_method("GDInstructionState", "activateJoystick(GDGameLayer|GDExtensionObjectList|)", (void*) GDInstructionState_activateJoystick);
    java_register_method("GDInstructionState", "activateJoystick@3", (void*) GDInstructionState_activateJoystick);
    java_register_method("GDInstructionState", "pressingX", (void*) GDInstructionState_pressingX);
    java_register_method("GDInstructionState", "pressingX(GDGameLayer|)", (void*) GDInstructionState_pressingX);
    java_register_method("GDInstructionState", "pressingX@2", (void*) GDInstructionState_pressingX);
    java_register_method("GDInstructionState", "pressedOutside", (void*) GDInstructionState_pressedOutside);
    java_register_method("GDInstructionState", "pressedOutside(GDGameLayer|)", (void*) GDInstructionState_pressedOutside);
    java_register_method("GDInstructionState", "pressedOutside@2", (void*) GDInstructionState_pressedOutside);
    java_register_method("GDInstructionState", "pressing", (void*) GDInstructionState_pressing);
    java_register_method("GDInstructionState", "pressing(GDGameLayer|)", (void*) GDInstructionState_pressing);
    java_register_method("GDInstructionState", "pressing@2", (void*) GDInstructionState_pressing);
    java_register_method("GDInstructionState", "overPointer", (void*) GDInstructionState_overPointer);
    java_register_method("GDInstructionState", "overPointer(GDGameLayer|int|int|)", (void*) GDInstructionState_overPointer);
    java_register_method("GDInstructionState", "overPointer@4", (void*) GDInstructionState_overPointer);
    java_register_method("GDInstructionState", "hovered", (void*) GDInstructionState_hovered);
    java_register_method("GDInstructionState", "hovered(GDGameLayer|int|int|)", (void*) GDInstructionState_hovered);
    java_register_method("GDInstructionState", "hovered@4", (void*) GDInstructionState_hovered);
    java_register_method("GDInstructionState", "clickedIndex", (void*) GDInstructionState_clickedIndex);
    java_register_method("GDInstructionState", "clickedIndex(BasicArrayList|)", (void*) GDInstructionState_clickedIndex);
    java_register_method("GDInstructionState", "clickedIndex@2", (void*) GDInstructionState_clickedIndex);
    java_register_method("GDInstructionState", "updateInputFocus", (void*) GDInstructionState_updateInputFocus);
    java_register_method("GDInstructionState", "updateInputFocus(GDGameLayer|)", (void*) GDInstructionState_updateInputFocus);
    java_register_method("GDInstructionState", "updateInputFocus@2", (void*) GDInstructionState_updateInputFocus);
    java_register_method("GDInstructionState", "dialogCoordinate", (void*) GDInstructionState_dialogCoordinate);
    java_register_method("GDInstructionState", "dialogCoordinate(GDGameLayer|boolean|)", (void*) GDInstructionState_dialogCoordinate);
    java_register_method("GDInstructionState", "dialogCoordinate@3", (void*) GDInstructionState_dialogCoordinate);
    java_register_method("GDInstructionState", "titleHit", (void*) GDInstructionState_titleHit);
    java_register_method("GDInstructionState", "titleHit(GDGameLayer|int[]|)", (void*) GDInstructionState_titleHit);
    java_register_method("GDInstructionState", "titleHit@3", (void*) GDInstructionState_titleHit);
    java_register_method("GDInstructionState", "choiceClicked", (void*) GDInstructionState_choiceClicked);
    java_register_method("GDInstructionState", "choiceClicked(GDGameLayer|int[]|)", (void*) GDInstructionState_choiceClicked);
    java_register_method("GDInstructionState", "choiceClicked@3", (void*) GDInstructionState_choiceClicked);
    java_register_method("GDInstructionState", "hasDialogueClick", (void*) GDInstructionState_hasDialogueClick);
    java_register_method("GDInstructionState", "hasDialogueClick()", (void*) GDInstructionState_hasDialogueClick);
    java_register_method("GDInstructionState", "hasDialogueClick@1", (void*) GDInstructionState_hasDialogueClick);
    java_register_method("GDInstructionState", "clicked", (void*) GDInstructionState_clicked);
    java_register_method("GDInstructionState", "clicked(GDGameLayer|)", (void*) GDInstructionState_clicked);
    java_register_method("GDInstructionState", "clicked@2", (void*) GDInstructionState_clicked);
    java_register_method("GDInstructionState", "groupCoordinate", (void*) GDInstructionState_groupCoordinate);
    java_register_method("GDInstructionState", "groupCoordinate(GDGameLayer|int|boolean|)", (void*) GDInstructionState_groupCoordinate);
    java_register_method("GDInstructionState", "groupCoordinate@4", (void*) GDInstructionState_groupCoordinate);
    java_register_method("GDInstructionState", "overNamedObjects", (void*) GDInstructionState_overNamedObjects);
    java_register_method("GDInstructionState", "overNamedObjects(GDSceneGlobals|GDGlobals|String|GPoint|)", (void*) GDInstructionState_overNamedObjects);
    java_register_method("GDInstructionState", "overNamedObjects@5", (void*) GDInstructionState_overNamedObjects);
    java_register_method("GDInstructionState", "usesGroupCamera", (void*) GDInstructionState_usesGroupCamera);
    java_register_method("GDInstructionState", "usesGroupCamera(String|)", (void*) GDInstructionState_usesGroupCamera);
    java_register_method("GDInstructionState", "usesGroupCamera@2", (void*) GDInstructionState_usesGroupCamera);
    java_register_method("GDInstructionState", "dragCancelled", (void*) GDInstructionState_dragCancelled);
    java_register_method("GDInstructionState", "dragCancelled(GDGameLayer|)", (void*) GDInstructionState_dragCancelled);
    java_register_method("GDInstructionState", "dragCancelled@2", (void*) GDInstructionState_dragCancelled);
    java_register_method("GDInstructionState", "cancelDrag", (void*) GDInstructionState_cancelDrag);
    java_register_method("GDInstructionState", "cancelDrag(GDGameLayer|long|String|)", (void*) GDInstructionState_cancelDrag);
    java_register_method("GDInstructionState", "cancelDrag@4", (void*) GDInstructionState_cancelDrag);
    java_register_method("GDInstructionState", "finishDragReturns", (void*) GDInstructionState_finishDragReturns);
    java_register_method("GDInstructionState", "finishDragReturns()", (void*) GDInstructionState_finishDragReturns);
    java_register_method("GDInstructionState", "finishDragReturns@1", (void*) GDInstructionState_finishDragReturns);
    java_register_method("GDInstructionState", "dragging", (void*) GDInstructionState_dragging);
    java_register_method("GDInstructionState", "dragging(GDGameLayer|String|)", (void*) GDInstructionState_dragging);
    java_register_method("GDInstructionState", "dragging@3", (void*) GDInstructionState_dragging);
    java_register_method("GDInstructionState", "dropped", (void*) GDInstructionState_dropped);
    java_register_method("GDInstructionState", "dropped(GDGameLayer|)", (void*) GDInstructionState_dropped);
    java_register_method("GDInstructionState", "dropped@2", (void*) GDInstructionState_dropped);
    java_register_method("GDInstructionState", "beginDrag", (void*) GDInstructionState_beginDrag);
    java_register_method("GDInstructionState", "beginDrag(int|BasicArrayList|String|double|double|)", (void*) GDInstructionState_beginDrag);
    java_register_method("GDInstructionState", "beginDrag@6", (void*) GDInstructionState_beginDrag);
    java_register_method("GDInstructionState", "startTouch", (void*) GDInstructionState_startTouch);
    java_register_method("GDInstructionState", "startTouch(int|GPoint|)", (void*) GDInstructionState_startTouch);
    java_register_method("GDInstructionState", "startTouch@3", (void*) GDInstructionState_startTouch);
    java_register_method("GDInstructionState", "moveTouch", (void*) GDInstructionState_moveTouch);
    java_register_method("GDInstructionState", "moveTouch(int|GPoint|boolean|)", (void*) GDInstructionState_moveTouch);
    java_register_method("GDInstructionState", "moveTouch@4", (void*) GDInstructionState_moveTouch);
    java_register_method("GDInstructionState", "updateButton", (void*) GDInstructionState_updateButton);
    java_register_method("GDInstructionState", "updateButton(GDGameLayer|String|String|String|String|String|String|String|long|long|int|String|int|int|)", (void*) GDInstructionState_updateButton);
    java_register_method("GDInstructionState", "updateButton@15", (void*) GDInstructionState_updateButton);
    java_register_method("GDInstructionState", "spawner", (void*) GDInstructionState_spawner);
    java_register_method("GDInstructionState", "spawner(GDGameLayer|)", (void*) GDInstructionState_spawner);
    java_register_method("GDInstructionState", "spawner@2", (void*) GDInstructionState_spawner);
    java_register_method("GDInstructionState", "stepLinkedPaths", (void*) GDInstructionState_stepLinkedPaths);
    java_register_method("GDInstructionState", "stepLinkedPaths(BasicArrayList|String|long|double|double|boolean|double|double|)", (void*) GDInstructionState_stepLinkedPaths);
    java_register_method("GDInstructionState", "stepLinkedPaths@9", (void*) GDInstructionState_stepLinkedPaths);
    java_register_method("GDInstructionState", "stepTurrets", (void*) GDInstructionState_stepTurrets);
    java_register_method("GDInstructionState", "stepTurrets(BasicArrayList|String|long|)", (void*) GDInstructionState_stepTurrets);
    java_register_method("GDInstructionState", "stepTurrets@4", (void*) GDInstructionState_stepTurrets);
    java_register_method("GDInstructionState", "updateAbilities", (void*) GDInstructionState_updateAbilities);
    java_register_method("GDInstructionState", "updateAbilities(GDGameLayer|)", (void*) GDInstructionState_updateAbilities);
    java_register_method("GDInstructionState", "updateAbilities@2", (void*) GDInstructionState_updateAbilities);
    java_register_method("GDInstructionState", "updateScroll", (void*) GDInstructionState_updateScroll);
    java_register_method("GDInstructionState", "updateScroll(GDGameLayer|)", (void*) GDInstructionState_updateScroll);
    java_register_method("GDInstructionState", "updateScroll@2", (void*) GDInstructionState_updateScroll);
    java_register_method("GDInstructionState", "pinching", (void*) GDInstructionState_pinching);
    java_register_method("GDInstructionState", "pinching()", (void*) GDInstructionState_pinching);
    java_register_method("GDInstructionState", "pinching@1", (void*) GDInstructionState_pinching);
    java_register_method("GDInstructionState", "pinchCenter", (void*) GDInstructionState_pinchCenter);
    java_register_method("GDInstructionState", "pinchCenter(boolean|String|)", (void*) GDInstructionState_pinchCenter);
    java_register_method("GDInstructionState", "pinchCenter@3", (void*) GDInstructionState_pinchCenter);
    java_register_method("GDInstructionState", "startedTouches", (void*) GDInstructionState_startedTouches);
    java_register_method("GDInstructionState", "startedTouches()", (void*) GDInstructionState_startedTouches);
    java_register_method("GDInstructionState", "startedTouches@1", (void*) GDInstructionState_startedTouches);
    java_register_method("GDInstructionState", "hasPointer", (void*) GDInstructionState_hasPointer);
    java_register_method("GDInstructionState", "hasPointer(int|)", (void*) GDInstructionState_hasPointer);
    java_register_method("GDInstructionState", "hasPointer@2", (void*) GDInstructionState_hasPointer);
    java_register_method("GDInstructionState", "startedId", (void*) GDInstructionState_startedId);
    java_register_method("GDInstructionState", "startedId(int|)", (void*) GDInstructionState_startedId);
    java_register_method("GDInstructionState", "startedId@2", (void*) GDInstructionState_startedId);
    java_register_method("GDInstructionState", "hasTouchEnded", (void*) GDInstructionState_hasTouchEnded);
    java_register_method("GDInstructionState", "hasTouchEnded()", (void*) GDInstructionState_hasTouchEnded);
    java_register_method("GDInstructionState", "hasTouchEnded@1", (void*) GDInstructionState_hasTouchEnded);
    java_register_method("GDInstructionState", "ended", (void*) GDInstructionState_ended);
    java_register_method("GDInstructionState", "ended(int|)", (void*) GDInstructionState_ended);
    java_register_method("GDInstructionState", "ended@2", (void*) GDInstructionState_ended);
    java_register_method("GDInstructionState", "touchCoordinate", (void*) GDInstructionState_touchCoordinate);
    java_register_method("GDInstructionState", "touchCoordinate(int|boolean|)", (void*) GDInstructionState_touchCoordinate);
    java_register_method("GDInstructionState", "touchCoordinate@3", (void*) GDInstructionState_touchCoordinate);
    java_register_method("GDInstructionState", "draggingControl", (void*) GDInstructionState_draggingControl);
    java_register_method("GDInstructionState", "draggingControl(GDGameLayer|)", (void*) GDInstructionState_draggingControl);
    java_register_method("GDInstructionState", "draggingControl@2", (void*) GDInstructionState_draggingControl);
    java_register_method("GDInstructionState", "hasViewControl", (void*) GDInstructionState_hasViewControl);
    java_register_method("GDInstructionState", "hasViewControl(GDGameLayer|)", (void*) GDInstructionState_hasViewControl);
    java_register_method("GDInstructionState", "hasViewControl@2", (void*) GDInstructionState_hasViewControl);
    java_register_method("GDInstructionState", "addViewControl", (void*) GDInstructionState_addViewControl);
    java_register_method("GDInstructionState", "addViewControl(GDGameLayer|)", (void*) GDInstructionState_addViewControl);
    java_register_method("GDInstructionState", "addViewControl@2", (void*) GDInstructionState_addViewControl);
    java_register_method("GDInstructionState", "controlInput", (void*) GDInstructionState_controlInput);
    java_register_method("GDInstructionState", "controlInput(int|GPoint|boolean|boolean|)", (void*) GDInstructionState_controlInput);
    java_register_method("GDInstructionState", "controlInput@5", (void*) GDInstructionState_controlInput);
    java_register_method("GDInstructionState", "addStrokeSurface", (void*) GDInstructionState_addStrokeSurface);
    java_register_method("GDInstructionState", "addStrokeSurface(GDGameLayer|int|int|int|int|)", (void*) GDInstructionState_addStrokeSurface);
    java_register_method("GDInstructionState", "addStrokeSurface@6", (void*) GDInstructionState_addStrokeSurface);
    java_register_method("GDInstructionState", "renderStroke", (void*) GDInstructionState_renderStroke);
    java_register_method("GDInstructionState", "renderStroke(GDGameLayer|GDGameLayer|)", (void*) GDInstructionState_renderStroke);
    java_register_method("GDInstructionState", "renderStroke@3", (void*) GDInstructionState_renderStroke);
    java_register_method("GDInstructionState", "forgetStroke", (void*) GDInstructionState_forgetStroke);
    java_register_method("GDInstructionState", "forgetStroke(GDGameLayer|)", (void*) GDInstructionState_forgetStroke);
    java_register_method("GDInstructionState", "forgetStroke@2", (void*) GDInstructionState_forgetStroke);
    java_register_method("GDInstructionState", "strokePixel", (void*) GDInstructionState_strokePixel);
    java_register_method("GDInstructionState", "strokePixel(int|int|)", (void*) GDInstructionState_strokePixel);
    java_register_method("GDInstructionState", "strokePixel@3", (void*) GDInstructionState_strokePixel);
    java_register_method("GDInstructionState", "channel", (void*) GDInstructionState_channel4);
    java_register_method("GDInstructionState", "channel(String|int|int|)", (void*) GDInstructionState_channel4);
    java_register_method("GDInstructionState", "channel@4", (void*) GDInstructionState_channel4);
    java_register_method("GDInstructionState", "addFieldPath", (void*) GDInstructionState_addFieldPath);
    java_register_method("GDInstructionState", "addFieldPath(GDGameLayer|double|double|double|)", (void*) GDInstructionState_addFieldPath);
    java_register_method("GDInstructionState", "addFieldPath@5", (void*) GDInstructionState_addFieldPath);
    java_register_method("GDInstructionState", "noise2d", (void*) GDInstructionState_noise2d);
    java_register_method("GDInstructionState", "noise2d(String|double|double|)", (void*) GDInstructionState_noise2d);
    java_register_method("GDInstructionState", "noise2d@4", (void*) GDInstructionState_noise2d);
    java_register_method("GDInstructionState", "setViewRay", (void*) GDInstructionState_setViewRay);
    java_register_method("GDInstructionState", "setViewRay(double|double|double|double|double|double|)", (void*) GDInstructionState_setViewRay);
    java_register_method("GDInstructionState", "setViewRay@7", (void*) GDInstructionState_setViewRay);
    java_register_method("GDInstructionState", "listenForOrientation", (void*) GDInstructionState_listenForOrientation);
    java_register_method("GDInstructionState", "listenForOrientation(boolean|)", (void*) GDInstructionState_listenForOrientation);
    java_register_method("GDInstructionState", "listenForOrientation@2", (void*) GDInstructionState_listenForOrientation);
    java_register_method("GDInstructionState", "orientationActive", (void*) GDInstructionState_orientationActive);
    java_register_method("GDInstructionState", "orientationActive()", (void*) GDInstructionState_orientationActive);
    java_register_method("GDInstructionState", "orientationActive@1", (void*) GDInstructionState_orientationActive);
    java_register_method("GDInstructionState", "orientationSample", (void*) GDInstructionState_orientationSample);
    java_register_method("GDInstructionState", "orientationSample(double|double|double|)", (void*) GDInstructionState_orientationSample);
    java_register_method("GDInstructionState", "orientationSample@4", (void*) GDInstructionState_orientationSample);
    java_register_method("GDInstructionState", "keyboardOrientation", (void*) GDInstructionState_keyboardOrientation);
    java_register_method("GDInstructionState", "keyboardOrientation(long|)", (void*) GDInstructionState_keyboardOrientation);
    java_register_method("GDInstructionState", "keyboardOrientation@2", (void*) GDInstructionState_keyboardOrientation);
    java_register_method("GDInstructionState", "orientationAlpha", (void*) GDInstructionState_orientationAlpha);
    java_register_method("GDInstructionState", "orientationAlpha()", (void*) GDInstructionState_orientationAlpha);
    java_register_method("GDInstructionState", "orientationAlpha@1", (void*) GDInstructionState_orientationAlpha);
    java_register_method("GDInstructionState", "orientationBeta", (void*) GDInstructionState_orientationBeta);
    java_register_method("GDInstructionState", "orientationBeta()", (void*) GDInstructionState_orientationBeta);
    java_register_method("GDInstructionState", "orientationBeta@1", (void*) GDInstructionState_orientationBeta);
    java_register_method("GDInstructionState", "orientationGamma", (void*) GDInstructionState_orientationGamma);
    java_register_method("GDInstructionState", "orientationGamma()", (void*) GDInstructionState_orientationGamma);
    java_register_method("GDInstructionState", "orientationGamma@1", (void*) GDInstructionState_orientationGamma);
    java_register_method("GDInstructionState", "objectTimer", (void*) GDInstructionState_objectTimer);
    java_register_method("GDInstructionState", "objectTimer(GDGameLayer|String|)", (void*) GDInstructionState_objectTimer);
    java_register_method("GDInstructionState", "objectTimer@3", (void*) GDInstructionState_objectTimer);
    java_register_method("GDInstructionState", "resetObjectTimer", (void*) GDInstructionState_resetObjectTimer);
    java_register_method("GDInstructionState", "resetObjectTimer(GDGameLayer|String|)", (void*) GDInstructionState_resetObjectTimer);
    java_register_method("GDInstructionState", "resetObjectTimer@3", (void*) GDInstructionState_resetObjectTimer);
    java_register_method("GDInstructionState", "pauseObjectTimer", (void*) GDInstructionState_pauseObjectTimer);
    java_register_method("GDInstructionState", "pauseObjectTimer(GDGameLayer|String|boolean|)", (void*) GDInstructionState_pauseObjectTimer);
    java_register_method("GDInstructionState", "pauseObjectTimer@4", (void*) GDInstructionState_pauseObjectTimer);
    java_register_method("GDInstructionState", "hasObjectTimer", (void*) GDInstructionState_hasObjectTimer);
    java_register_method("GDInstructionState", "hasObjectTimer(GDGameLayer|String|)", (void*) GDInstructionState_hasObjectTimer);
    java_register_method("GDInstructionState", "hasObjectTimer@3", (void*) GDInstructionState_hasObjectTimer);
    java_register_method("GDInstructionState", "objectTimerPaused", (void*) GDInstructionState_objectTimerPaused);
    java_register_method("GDInstructionState", "objectTimerPaused(GDGameLayer|String|)", (void*) GDInstructionState_objectTimerPaused);
    java_register_method("GDInstructionState", "objectTimerPaused@3", (void*) GDInstructionState_objectTimerPaused);
    java_register_method("GDInstructionState", "objectTimerReached", (void*) GDInstructionState_objectTimerReached);
    java_register_method("GDInstructionState", "objectTimerReached(GDGameLayer|String|double|)", (void*) GDInstructionState_objectTimerReached);
    java_register_method("GDInstructionState", "objectTimerReached@4", (void*) GDInstructionState_objectTimerReached);
    java_register_method("GDInstructionState", "readObjectTimer", (void*) GDInstructionState_readObjectTimer);
    java_register_method("GDInstructionState", "readObjectTimer(GDGameLayer|String|)", (void*) GDInstructionState_readObjectTimer);
    java_register_method("GDInstructionState", "readObjectTimer@3", (void*) GDInstructionState_readObjectTimer);
    java_register_method("GDInstructionState", "removeObjectTimer", (void*) GDInstructionState_removeObjectTimer);
    java_register_method("GDInstructionState", "removeObjectTimer(GDGameLayer|String|)", (void*) GDInstructionState_removeObjectTimer);
    java_register_method("GDInstructionState", "removeObjectTimer@3", (void*) GDInstructionState_removeObjectTimer);
    java_register_method("GDInstructionState", "objectSeconds", (void*) GDInstructionState_objectSeconds);
    java_register_method("GDInstructionState", "objectSeconds(GDGameLayer|String|)", (void*) GDInstructionState_objectSeconds);
    java_register_method("GDInstructionState", "objectSeconds@3", (void*) GDInstructionState_objectSeconds);
    java_register_method("GDInstructionState", "sceneTime", (void*) GDInstructionState_sceneTime);
    java_register_method("GDInstructionState", "sceneTime()", (void*) GDInstructionState_sceneTime);
    java_register_method("GDInstructionState", "sceneTime@1", (void*) GDInstructionState_sceneTime);
    java_register_method("GDInstructionState", "cursorMoving", (void*) GDInstructionState_cursorMoving);
    java_register_method("GDInstructionState", "cursorMoving(int|int|)", (void*) GDInstructionState_cursorMoving);
    java_register_method("GDInstructionState", "cursorMoving@3", (void*) GDInstructionState_cursorMoving);
    java_register_method("GDInstructionState", "cursorStill", (void*) GDInstructionState_cursorStill);
    java_register_method("GDInstructionState", "cursorStill(int|int|double|)", (void*) GDInstructionState_cursorStill);
    java_register_method("GDInstructionState", "cursorStill@4", (void*) GDInstructionState_cursorStill);
    java_register_method("GDInstructionState", "afterSeconds", (void*) GDInstructionState_afterSeconds3_1);
    java_register_method("GDInstructionState", "afterSeconds(double|Runnable|)", (void*) GDInstructionState_afterSeconds3_1);
    java_register_method("GDInstructionState", "afterSeconds@3_1", (void*) GDInstructionState_afterSeconds3_1);
    java_register_method("GDInstructionState", "afterSeconds(double|GDNode|)", (void*) GDInstructionState_afterSeconds3_2);
    java_register_method("GDInstructionState", "afterSeconds@3_2", (void*) GDInstructionState_afterSeconds3_2);
    java_register_method("GDInstructionState", "resumeDueCalls", (void*) GDInstructionState_resumeDueCalls);
    java_register_method("GDInstructionState", "resumeDueCalls()", (void*) GDInstructionState_resumeDueCalls);
    java_register_method("GDInstructionState", "resumeDueCalls@1", (void*) GDInstructionState_resumeDueCalls);
    java_register_method("GDInstructionState", "removeTimer", (void*) GDInstructionState_removeTimer);
    java_register_method("GDInstructionState", "removeTimer(String|)", (void*) GDInstructionState_removeTimer);
    java_register_method("GDInstructionState", "removeTimer@2", (void*) GDInstructionState_removeTimer);
    java_register_method("GDInstructionState", "timerPaused", (void*) GDInstructionState_timerPaused);
    java_register_method("GDInstructionState", "timerPaused(String|)", (void*) GDInstructionState_timerPaused);
    java_register_method("GDInstructionState", "timerPaused@2", (void*) GDInstructionState_timerPaused);
    java_register_method("GDInstructionState", "pauseTimer", (void*) GDInstructionState_pauseTimer);
    java_register_method("GDInstructionState", "pauseTimer(String|boolean|)", (void*) GDInstructionState_pauseTimer);
    java_register_method("GDInstructionState", "pauseTimer@3", (void*) GDInstructionState_pauseTimer);
    java_register_method("GDInstructionState", "resetTimer", (void*) GDInstructionState_resetTimer);
    java_register_method("GDInstructionState", "resetTimer(String|)", (void*) GDInstructionState_resetTimer);
    java_register_method("GDInstructionState", "resetTimer@2", (void*) GDInstructionState_resetTimer);
    java_register_method("GDInstructionState", "repeatEvery", (void*) GDInstructionState_repeatEvery);
    java_register_method("GDInstructionState", "repeatEvery(String|double|)", (void*) GDInstructionState_repeatEvery);
    java_register_method("GDInstructionState", "repeatEvery@3", (void*) GDInstructionState_repeatEvery);
    java_register_method("GDInstructionState", "timerSeconds", (void*) GDInstructionState_timerSeconds);
    java_register_method("GDInstructionState", "timerSeconds(String|)", (void*) GDInstructionState_timerSeconds);
    java_register_method("GDInstructionState", "timerSeconds@2", (void*) GDInstructionState_timerSeconds);
    java_register_method("GDInstructionState", "recordFrame", (void*) GDInstructionState_recordFrame);
    java_register_method("GDInstructionState", "recordFrame(long|)", (void*) GDInstructionState_recordFrame);
    java_register_method("GDInstructionState", "recordFrame@2", (void*) GDInstructionState_recordFrame);
    java_register_method("GDInstructionState", "frameRate", (void*) GDInstructionState_frameRate);
    java_register_method("GDInstructionState", "frameRate()", (void*) GDInstructionState_frameRate);
    java_register_method("GDInstructionState", "frameRate@1", (void*) GDInstructionState_frameRate);
    java_register_method("GDInstructionState", "showFrameRate", (void*) GDInstructionState_showFrameRate);
    java_register_method("GDInstructionState", "showFrameRate(BasicArrayList|String|int|)", (void*) GDInstructionState_showFrameRate);
    java_register_method("GDInstructionState", "showFrameRate@4", (void*) GDInstructionState_showFrameRate);
    java_register_method("GDInstructionState", "frameIndex", (void*) GDInstructionState_frameIndex);
    java_register_method("GDInstructionState", "frameIndex()", (void*) GDInstructionState_frameIndex);
    java_register_method("GDInstructionState", "frameIndex@1", (void*) GDInstructionState_frameIndex);
    java_register_method("GDInstructionState", "beginFrame", (void*) GDInstructionState_beginFrame2);
    java_register_method("GDInstructionState", "beginFrame(long|)", (void*) GDInstructionState_beginFrame2);
    java_register_method("GDInstructionState", "beginFrame@2", (void*) GDInstructionState_beginFrame2);
    java_register_method("GDInstructionState", "beginFrame(long|int|)", (void*) GDInstructionState_beginFrame3);
    java_register_method("GDInstructionState", "beginFrame@3", (void*) GDInstructionState_beginFrame3);
    java_register_method("GDInstructionState", "layerDelta", (void*) GDInstructionState_layerDelta);
    java_register_method("GDInstructionState", "layerDelta(String|long|)", (void*) GDInstructionState_layerDelta);
    java_register_method("GDInstructionState", "layerDelta@3", (void*) GDInstructionState_layerDelta);
    java_register_method("GDInstructionState", "open", (void*) GDInstructionState_open);
    java_register_method("GDInstructionState", "open()", (void*) GDInstructionState_open);
    java_register_method("GDInstructionState", "open@1", (void*) GDInstructionState_open);
    java_register_method("GDInstructionState", "flash", (void*) GDInstructionState_flash);
    java_register_method("GDInstructionState", "flash(GDGameLayer|String|String|double|)", (void*) GDInstructionState_flash);
    java_register_method("GDInstructionState", "flash@5", (void*) GDInstructionState_flash);
    java_register_method("GDInstructionState", "updateFlash", (void*) GDInstructionState_updateFlash);
    java_register_method("GDInstructionState", "updateFlash(GDGameLayer|String|String|double|long|)", (void*) GDInstructionState_updateFlash);
    java_register_method("GDInstructionState", "updateFlash@6", (void*) GDInstructionState_updateFlash);
    java_register_method("GDInstructionState", "childKeys", (void*) GDInstructionState_childKeys);
    java_register_method("GDInstructionState", "childKeys(GDSceneGlobals|String|)", (void*) GDInstructionState_childKeys);
    java_register_method("GDInstructionState", "childKeys@3", (void*) GDInstructionState_childKeys);
    java_register_method("GDInstructionState", "bindNestedChild", (void*) GDInstructionState_bindNestedChild);
    java_register_method("GDInstructionState", "bindNestedChild(GDSceneGlobals|String|String|String|String|)", (void*) GDInstructionState_bindNestedChild);
    java_register_method("GDInstructionState", "bindNestedChild@6", (void*) GDInstructionState_bindNestedChild);
    java_register_method("GDInstructionState", "structureKeys", (void*) GDInstructionState_structureKeys);
    java_register_method("GDInstructionState", "structureKeys(Any|String[]|)", (void*) GDInstructionState_structureKeys);
    java_register_method("GDInstructionState", "structureKeys@3", (void*) GDInstructionState_structureKeys);
    java_register_method("GDInstructionState", "childCount", (void*) GDInstructionState_childCount);
    java_register_method("GDInstructionState", "childCount(GDSceneGlobals|String|)", (void*) GDInstructionState_childCount);
    java_register_method("GDInstructionState", "childCount@3", (void*) GDInstructionState_childCount);
    java_register_method("GDInstructionState", "bindArrayChild", (void*) GDInstructionState_bindArrayChild);
    java_register_method("GDInstructionState", "bindArrayChild(GDSceneGlobals|String|int|String|String|)", (void*) GDInstructionState_bindArrayChild);
    java_register_method("GDInstructionState", "bindArrayChild@6", (void*) GDInstructionState_bindArrayChild);
    java_register_method("GDInstructionState", "bindChild", (void*) GDInstructionState_bindChild);
    java_register_method("GDInstructionState", "bindChild(GDSceneGlobals|Any|String|String|String|)", (void*) GDInstructionState_bindChild);
    java_register_method("GDInstructionState", "bindChild@6", (void*) GDInstructionState_bindChild);
    java_register_method("GDInstructionState", "hasPhysics", (void*) GDInstructionState_hasPhysics);
    java_register_method("GDInstructionState", "hasPhysics()", (void*) GDInstructionState_hasPhysics);
    java_register_method("GDInstructionState", "hasPhysics@1", (void*) GDInstructionState_hasPhysics);
    java_register_method("GDInstructionState", "jointConnector", (void*) GDInstructionState_jointConnector);
    java_register_method("GDInstructionState", "jointConnector(GDGameLayer|)", (void*) GDInstructionState_jointConnector);
    java_register_method("GDInstructionState", "jointConnector@2", (void*) GDInstructionState_jointConnector);
    java_register_method("GDInstructionState", "placeExternalLayout", (void*) GDInstructionState_placeExternalLayout);
    java_register_method("GDInstructionState", "placeExternalLayout(GDSceneGlobals|GDGlobals|GDNode|String|String|)", (void*) GDInstructionState_placeExternalLayout);
    java_register_method("GDInstructionState", "placeExternalLayout@6", (void*) GDInstructionState_placeExternalLayout);
    java_register_method("GDInstructionState", "offsetExternalObject", (void*) GDInstructionState_offsetExternalObject);
    java_register_method("GDInstructionState", "offsetExternalObject(GDObject|)", (void*) GDInstructionState_offsetExternalObject);
    java_register_method("GDInstructionState", "offsetExternalObject@2", (void*) GDInstructionState_offsetExternalObject);
    java_register_method("GDInstructionState", "physics", (void*) GDInstructionState_physics);
    java_register_method("GDInstructionState", "physics()", (void*) GDInstructionState_physics);
    java_register_method("GDInstructionState", "physics@1", (void*) GDInstructionState_physics);
    java_register_method("GDInstructionState", "physicsCoordinate", (void*) GDInstructionState_physicsCoordinate);
    java_register_method("GDInstructionState", "physicsCoordinate(GDGameLayer|GPoint|boolean|)", (void*) GDInstructionState_physicsCoordinate);
    java_register_method("GDInstructionState", "physicsCoordinate@4", (void*) GDInstructionState_physicsCoordinate);
    java_register_method("GDInstructionState", "physicsPress", (void*) GDInstructionState_physicsPress);
    java_register_method("GDInstructionState", "physicsPress(GDGameLayer|)", (void*) GDInstructionState_physicsPress);
    java_register_method("GDInstructionState", "physicsPress@2", (void*) GDInstructionState_physicsPress);
    java_register_method("GDInstructionState", "physicsHeld", (void*) GDInstructionState_physicsHeld);
    java_register_method("GDInstructionState", "physicsHeld(int|)", (void*) GDInstructionState_physicsHeld);
    java_register_method("GDInstructionState", "physicsHeld@2", (void*) GDInstructionState_physicsHeld);
    java_register_method("GDInstructionState", "physicsPointer", (void*) GDInstructionState_physicsPointer);
    java_register_method("GDInstructionState", "physicsPointer(GDGameLayer|int|boolean|boolean|)", (void*) GDInstructionState_physicsPointer);
    java_register_method("GDInstructionState", "physicsPointer@5", (void*) GDInstructionState_physicsPointer);
    java_register_method("GDInstructionState", "pointerReleased", (void*) GDInstructionState_pointerReleased);
    java_register_method("GDInstructionState", "pointerReleased(String|)", (void*) GDInstructionState_pointerReleased);
    java_register_method("GDInstructionState", "pointerReleased@2", (void*) GDInstructionState_pointerReleased);
    java_register_method("GDInstructionState", "worldImage", (void*) GDInstructionState_worldImage);
    java_register_method("GDInstructionState", "worldImage(String|)", (void*) GDInstructionState_worldImage);
    java_register_method("GDInstructionState", "worldImage@2", (void*) GDInstructionState_worldImage);
    java_register_method("GDInstructionState", "spriteEffect", (void*) GDInstructionState_spriteEffect);
    java_register_method("GDInstructionState", "spriteEffect(GDGameLayer|String|String|String|double|String|)", (void*) GDInstructionState_spriteEffect);
    java_register_method("GDInstructionState", "spriteEffect@7", (void*) GDInstructionState_spriteEffect);
    java_register_method("GDInstructionState", "limitFollow", (void*) GDInstructionState_limitFollow);
    java_register_method("GDInstructionState", "limitFollow(String|int|int|int|int|int|int|)", (void*) GDInstructionState_limitFollow);
    java_register_method("GDInstructionState", "limitFollow@8", (void*) GDInstructionState_limitFollow);
    java_register_method("GDInstructionState", "projectedOrigin", (void*) GDInstructionState_projectedOrigin);
    java_register_method("GDInstructionState", "projectedOrigin(String|boolean|)", (void*) GDInstructionState_projectedOrigin);
    java_register_method("GDInstructionState", "projectedOrigin@3", (void*) GDInstructionState_projectedOrigin);
    java_register_method("GDInstructionState", "follow", (void*) GDInstructionState_follow);
    java_register_method("GDInstructionState", "follow(BasicArrayList|int|int|long|boolean|boolean|double|double|double|double|double|double|)", (void*) GDInstructionState_follow);
    java_register_method("GDInstructionState", "follow@13", (void*) GDInstructionState_follow);
    java_register_method("GDInstructionState", "easeView", (void*) GDInstructionState_easeView);
    java_register_method("GDInstructionState", "easeView(String|double|double|double|double|)", (void*) GDInstructionState_easeView);
    java_register_method("GDInstructionState", "easeView@6", (void*) GDInstructionState_easeView);
    java_register_method("GDInstructionState", "centerWorldView", (void*) GDInstructionState_centerWorldView);
    java_register_method("GDInstructionState", "centerWorldView(String|int|int|)", (void*) GDInstructionState_centerWorldView);
    java_register_method("GDInstructionState", "centerWorldView@4", (void*) GDInstructionState_centerWorldView);
    java_register_method("GDInstructionState", "projectView", (void*) GDInstructionState_projectView);
    java_register_method("GDInstructionState", "projectView(String|int|int|)", (void*) GDInstructionState_projectView);
    java_register_method("GDInstructionState", "projectView@4", (void*) GDInstructionState_projectView);
    java_register_method("GDInstructionState", "reset", (void*) GDInstructionState_reset);
    java_register_method("GDInstructionState", "reset()", (void*) GDInstructionState_reset);
    java_register_method("GDInstructionState", "reset@1", (void*) GDInstructionState_reset);
    java_register_method("GDInstructionState", "polledLetterMask", (void*) GDInstructionState_polledLetterMask);
    java_register_method("GDInstructionState", "polledLetterMask()", (void*) GDInstructionState_polledLetterMask);
    java_register_method("GDInstructionState", "polledLetterMask@1", (void*) GDInstructionState_polledLetterMask);
    java_register_method("GDInstructionState", "lastPressedKey", (void*) GDInstructionState_lastPressedKey);
    java_register_method("GDInstructionState", "lastPressedKey()", (void*) GDInstructionState_lastPressedKey);
    java_register_method("GDInstructionState", "lastPressedKey@1", (void*) GDInstructionState_lastPressedKey);
    java_register_method("GDInstructionState", "gamepadButtonState", (void*) GDInstructionState_gamepadButtonState);
    java_register_method("GDInstructionState", "gamepadButtonState(int|String|String|String|int|boolean|)", (void*) GDInstructionState_gamepadButtonState);
    java_register_method("GDInstructionState", "gamepadButtonState@7", (void*) GDInstructionState_gamepadButtonState);
    java_register_method("GDInstructionState", "gamepadCount", (void*) GDInstructionState_gamepadCount);
    java_register_method("GDInstructionState", "gamepadCount()", (void*) GDInstructionState_gamepadCount);
    java_register_method("GDInstructionState", "gamepadCount@1", (void*) GDInstructionState_gamepadCount);
    java_register_method("GDInstructionState", "buttonHeld", (void*) GDInstructionState_buttonHeld);
    java_register_method("GDInstructionState", "buttonHeld(int|String|)", (void*) GDInstructionState_buttonHeld);
    java_register_method("GDInstructionState", "buttonHeld@3", (void*) GDInstructionState_buttonHeld);
    java_register_method("GDInstructionState", "buttonReleased", (void*) GDInstructionState_buttonReleased);
    java_register_method("GDInstructionState", "buttonReleased(int|String|)", (void*) GDInstructionState_buttonReleased);
    java_register_method("GDInstructionState", "buttonReleased@3", (void*) GDInstructionState_buttonReleased);
    java_register_method("GDInstructionState", "stick", (void*) GDInstructionState_stick4);
    java_register_method("GDInstructionState", "stick(int|String|boolean|)", (void*) GDInstructionState_stick4);
    java_register_method("GDInstructionState", "stick@4", (void*) GDInstructionState_stick4);
    java_register_method("GDInstructionState", "anyGamepadButtonReleased", (void*) GDInstructionState_anyGamepadButtonReleased);
    java_register_method("GDInstructionState", "anyGamepadButtonReleased(int|)", (void*) GDInstructionState_anyGamepadButtonReleased);
    java_register_method("GDInstructionState", "anyGamepadButtonReleased@2", (void*) GDInstructionState_anyGamepadButtonReleased);
    java_register_method("GDInstructionState", "gamepadJustPressed", (void*) GDInstructionState_gamepadJustPressed);
    java_register_method("GDInstructionState", "gamepadJustPressed(int|String|)", (void*) GDInstructionState_gamepadJustPressed);
    java_register_method("GDInstructionState", "gamepadJustPressed@3", (void*) GDInstructionState_gamepadJustPressed);
    java_register_method("GDInstructionState", "gamepadButton", (void*) GDInstructionState_gamepadButton6);
    java_register_method("GDInstructionState", "gamepadButton(int|String|String|String|int|)", (void*) GDInstructionState_gamepadButton6);
    java_register_method("GDInstructionState", "gamepadButton@6", (void*) GDInstructionState_gamepadButton6);
    java_register_method("GDInstructionState", "lastButtonId", (void*) GDInstructionState_lastButtonId);
    java_register_method("GDInstructionState", "lastButtonId(int|)", (void*) GDInstructionState_lastButtonId);
    java_register_method("GDInstructionState", "lastButtonId@2", (void*) GDInstructionState_lastButtonId);
    java_register_method("GDInstructionState", "gamepadStick", (void*) GDInstructionState_gamepadStick);
    java_register_method("GDInstructionState", "gamepadStick(int|String|boolean|float|float|)", (void*) GDInstructionState_gamepadStick);
    java_register_method("GDInstructionState", "gamepadStick@6", (void*) GDInstructionState_gamepadStick);
    java_register_method("GDInstructionState", "axisValue", (void*) GDInstructionState_axisValue);
    java_register_method("GDInstructionState", "axisValue(int|String|String|)", (void*) GDInstructionState_axisValue);
    java_register_method("GDInstructionState", "axisValue@4", (void*) GDInstructionState_axisValue);
    java_register_method("GDInstructionState", "gamepadButton(int|String|String|String|)", (void*) GDInstructionState_gamepadButton5);
    java_register_method("GDInstructionState", "gamepadButton@5", (void*) GDInstructionState_gamepadButton5);
    java_register_method("GDInstructionState", "disconnectGamepad", (void*) GDInstructionState_disconnectGamepad);
    java_register_method("GDInstructionState", "disconnectGamepad(int|)", (void*) GDInstructionState_disconnectGamepad);
    java_register_method("GDInstructionState", "disconnectGamepad@2", (void*) GDInstructionState_disconnectGamepad);
    java_register_method("GDInstructionState", "gamepadType", (void*) GDInstructionState_gamepadType);
    java_register_method("GDInstructionState", "gamepadType(int|)", (void*) GDInstructionState_gamepadType);
    java_register_method("GDInstructionState", "gamepadType@2", (void*) GDInstructionState_gamepadType);
    java_register_method("GDInstructionState", "lastGamepadButton", (void*) GDInstructionState_lastGamepadButton);
    java_register_method("GDInstructionState", "lastGamepadButton(int|String|)", (void*) GDInstructionState_lastGamepadButton);
    java_register_method("GDInstructionState", "lastGamepadButton@3", (void*) GDInstructionState_lastGamepadButton);
    java_register_method("GDInstructionState", "updateTextEntries", (void*) GDInstructionState_updateTextEntries);
    java_register_method("GDInstructionState", "updateTextEntries(BasicArrayList|)", (void*) GDInstructionState_updateTextEntries);
    java_register_method("GDInstructionState", "updateTextEntries@2", (void*) GDInstructionState_updateTextEntries);
    java_register_method("GDInstructionState", "key", (void*) GDInstructionState_key);
    java_register_method("GDInstructionState", "key(int|boolean|)", (void*) GDInstructionState_key);
    java_register_method("GDInstructionState", "key@3", (void*) GDInstructionState_key);
    java_register_method("GDInstructionState", "justPressed", (void*) GDInstructionState_justPressed);
    java_register_method("GDInstructionState", "justPressed(String|)", (void*) GDInstructionState_justPressed);
    java_register_method("GDInstructionState", "justPressed@2", (void*) GDInstructionState_justPressed);
    java_register_method("GDInstructionState", "held", (void*) GDInstructionState_held);
    java_register_method("GDInstructionState", "held(String|)", (void*) GDInstructionState_held);
    java_register_method("GDInstructionState", "held@2", (void*) GDInstructionState_held);
    java_register_method("GDInstructionState", "anyKeyPressed", (void*) GDInstructionState_anyKeyPressed);
    java_register_method("GDInstructionState", "anyKeyPressed()", (void*) GDInstructionState_anyKeyPressed);
    java_register_method("GDInstructionState", "anyKeyPressed@1", (void*) GDInstructionState_anyKeyPressed);
    java_register_method("GDInstructionState", "anyKeyReleased", (void*) GDInstructionState_anyKeyReleased);
    java_register_method("GDInstructionState", "anyKeyReleased()", (void*) GDInstructionState_anyKeyReleased);
    java_register_method("GDInstructionState", "anyKeyReleased@1", (void*) GDInstructionState_anyKeyReleased);
    java_register_method("GDInstructionState", "justReleased", (void*) GDInstructionState_justReleased);
    java_register_method("GDInstructionState", "justReleased(String|)", (void*) GDInstructionState_justReleased);
    java_register_method("GDInstructionState", "justReleased@2", (void*) GDInstructionState_justReleased);
    java_register_method("GDInstructionState", "pollsPhysicalKey", (void*) GDInstructionState_pollsPhysicalKey);
    java_register_method("GDInstructionState", "pollsPhysicalKey(int|)", (void*) GDInstructionState_pollsPhysicalKey);
    java_register_method("GDInstructionState", "pollsPhysicalKey@2", (void*) GDInstructionState_pollsPhysicalKey);
    java_register_method("GDInstructionState", "hasKey", (void*) GDInstructionState_hasKey);
    java_register_method("GDInstructionState", "hasKey(HashSet|String|)", (void*) GDInstructionState_hasKey);
    java_register_method("GDInstructionState", "hasKey@3", (void*) GDInstructionState_hasKey);
    java_register_method("GDInstructionState", "beginLinkedPress", (void*) GDInstructionState_beginLinkedPress);
    java_register_method("GDInstructionState", "beginLinkedPress(GDSceneGlobals|String|String|int|GDGameLayer[]|int|int|)", (void*) GDInstructionState_beginLinkedPress);
    java_register_method("GDInstructionState", "beginLinkedPress@8", (void*) GDInstructionState_beginLinkedPress);
    java_register_method("GDInstructionState", "endLinkedPress", (void*) GDInstructionState_endLinkedPress);
    java_register_method("GDInstructionState", "endLinkedPress()", (void*) GDInstructionState_endLinkedPress);
    java_register_method("GDInstructionState", "endLinkedPress@1", (void*) GDInstructionState_endLinkedPress);
    java_register_method("GDInstructionState", "pickPressedGroup", (void*) GDInstructionState_pickPressedGroup);
    java_register_method("GDInstructionState", "pickPressedGroup(GDSceneGlobals|GDGlobals|String|String|)", (void*) GDInstructionState_pickPressedGroup);
    java_register_method("GDInstructionState", "pickPressedGroup@5", (void*) GDInstructionState_pickPressedGroup);
    java_register_method("GDInstructionState", "pickGroupAt", (void*) GDInstructionState_pickGroupAt);
    java_register_method("GDInstructionState", "pickGroupAt(GDSceneGlobals|GDGlobals|String|int|int|)", (void*) GDInstructionState_pickGroupAt);
    java_register_method("GDInstructionState", "pickGroupAt@6", (void*) GDInstructionState_pickGroupAt);
    java_register_method("GDInstructionState", "groupPick", (void*) GDInstructionState_groupPick);
    java_register_method("GDInstructionState", "groupPick(String|)", (void*) GDInstructionState_groupPick);
    java_register_method("GDInstructionState", "groupPick@2", (void*) GDInstructionState_groupPick);
    java_register_method("GDInstructionState", "endGroupPick", (void*) GDInstructionState_endGroupPick);
    java_register_method("GDInstructionState", "endGroupPick(String|)", (void*) GDInstructionState_endGroupPick);
    java_register_method("GDInstructionState", "endGroupPick@2", (void*) GDInstructionState_endGroupPick);
    java_register_method("GDInstructionState", "deleteGroupPick", (void*) GDInstructionState_deleteGroupPick);
    java_register_method("GDInstructionState", "deleteGroupPick(String|)", (void*) GDInstructionState_deleteGroupPick);
    java_register_method("GDInstructionState", "deleteGroupPick@2", (void*) GDInstructionState_deleteGroupPick);
    java_register_method("GDInstructionState", "pickAt", (void*) GDInstructionState_pickAt);
    java_register_method("GDInstructionState", "pickAt(BasicArrayList|int|int|)", (void*) GDInstructionState_pickAt);
    java_register_method("GDInstructionState", "pickAt@4", (void*) GDInstructionState_pickAt);
    java_register_method("GDInstructionState", "selectedLayers", (void*) GDInstructionState_selectedLayers);
    java_register_method("GDInstructionState", "selectedLayers(GDSceneGlobals|String|int|)", (void*) GDInstructionState_selectedLayers);
    java_register_method("GDInstructionState", "selectedLayers@4", (void*) GDInstructionState_selectedLayers);
    java_register_method("GDInstructionState", "picks", (void*) GDInstructionState_picks);
    java_register_method("GDInstructionState", "picks(int|)", (void*) GDInstructionState_picks);
    java_register_method("GDInstructionState", "picks@2", (void*) GDInstructionState_picks);
    java_register_method("GDInstructionState", "isPicked", (void*) GDInstructionState_isPicked);
    java_register_method("GDInstructionState", "isPicked(int|GDGameLayer|)", (void*) GDInstructionState_isPicked);
    java_register_method("GDInstructionState", "isPicked@3", (void*) GDInstructionState_isPicked);
    java_register_method("GDInstructionState", "pickedLayer", (void*) GDInstructionState_pickedLayer);
    java_register_method("GDInstructionState", "pickedLayer(GDSceneGlobals|String|int|)", (void*) GDInstructionState_pickedLayer);
    java_register_method("GDInstructionState", "pickedLayer@4", (void*) GDInstructionState_pickedLayer);
    java_register_method("GDInstructionState", "finishFrame", (void*) GDInstructionState_finishFrame);
    java_register_method("GDInstructionState", "finishFrame()", (void*) GDInstructionState_finishFrame);
    java_register_method("GDInstructionState", "finishFrame@1", (void*) GDInstructionState_finishFrame);
    java_register_method("GDInstructionState", "setLoopIndex", (void*) GDInstructionState_setLoopIndex);
    java_register_method("GDInstructionState", "setLoopIndex(String|int|)", (void*) GDInstructionState_setLoopIndex);
    java_register_method("GDInstructionState", "setLoopIndex@3", (void*) GDInstructionState_setLoopIndex);
    java_register_method("GDInstructionState", "eventNumber", (void*) GDInstructionState_eventNumber);
    java_register_method("GDInstructionState", "eventNumber(String|)", (void*) GDInstructionState_eventNumber);
    java_register_method("GDInstructionState", "eventNumber@2", (void*) GDInstructionState_eventNumber);
    java_register_method("GDInstructionState", "structureNumber", (void*) GDInstructionState_structureNumber);
    java_register_method("GDInstructionState", "structureNumber(String|String|String|)", (void*) GDInstructionState_structureNumber);
    java_register_method("GDInstructionState", "structureNumber@4", (void*) GDInstructionState_structureNumber);
    java_register_method("GDInstructionState", "readText", (void*) GDInstructionState_readText);
    java_register_method("GDInstructionState", "readText(GDSceneGlobals|GDGlobals|String|)", (void*) GDInstructionState_readText);
    java_register_method("GDInstructionState", "readText@4", (void*) GDInstructionState_readText);
    java_register_method("GDInstructionState", "readColor", (void*) GDInstructionState_readColor);
    java_register_method("GDInstructionState", "readColor(GDSceneGlobals|GDGlobals|String|)", (void*) GDInstructionState_readColor);
    java_register_method("GDInstructionState", "readColor@4", (void*) GDInstructionState_readColor);
    java_register_method("GDInstructionState", "readNumber", (void*) GDInstructionState_readNumber);
    java_register_method("GDInstructionState", "readNumber(GDSceneGlobals|GDGlobals|String|)", (void*) GDInstructionState_readNumber);
    java_register_method("GDInstructionState", "readNumber@4", (void*) GDInstructionState_readNumber);
    java_register_method("GDInstructionState", "readDecimal", (void*) GDInstructionState_readDecimal);
    java_register_method("GDInstructionState", "readDecimal(GDSceneGlobals|GDGlobals|String|)", (void*) GDInstructionState_readDecimal);
    java_register_method("GDInstructionState", "readDecimal@4", (void*) GDInstructionState_readDecimal);
    java_register_method("GDInstructionState", "repeatExtensionCount", (void*) GDInstructionState_repeatExtensionCount);
    java_register_method("GDInstructionState", "repeatExtensionCount(GDSceneGlobals|GDGlobals|GDNode|String|)", (void*) GDInstructionState_repeatExtensionCount);
    java_register_method("GDInstructionState", "repeatExtensionCount@5", (void*) GDInstructionState_repeatExtensionCount);
    java_register_method("GDInstructionState", "repeatCount", (void*) GDInstructionState_repeatCount);
    java_register_method("GDInstructionState", "repeatCount(GDSceneGlobals|GDGlobals|String|)", (void*) GDInstructionState_repeatCount);
    java_register_method("GDInstructionState", "repeatCount@4", (void*) GDInstructionState_repeatCount);
    java_register_method("GDInstructionState", "sineMotion", (void*) GDInstructionState_sineMotion);
    java_register_method("GDInstructionState", "sineMotion(BasicArrayList|String|double|double|double|double|double|double|double|double|long|)", (void*) GDInstructionState_sineMotion);
    java_register_method("GDInstructionState", "sineMotion@12", (void*) GDInstructionState_sineMotion);
    java_register_method("GDInstructionState", "attached", (void*) GDInstructionState_attached);
    java_register_method("GDInstructionState", "attached(GDGameLayer|GDGameLayer|)", (void*) GDInstructionState_attached);
    java_register_method("GDInstructionState", "attached@3", (void*) GDInstructionState_attached);
    java_register_method("GDInstructionState", "stick(GDGameLayer|GDGameLayer|)", (void*) GDInstructionState_stick3);
    java_register_method("GDInstructionState", "stick@3", (void*) GDInstructionState_stick3);
    java_register_method("GDInstructionState", "unstick", (void*) GDInstructionState_unstick);
    java_register_method("GDInstructionState", "unstick(GDGameLayer|)", (void*) GDInstructionState_unstick);
    java_register_method("GDInstructionState", "unstick@2", (void*) GDInstructionState_unstick);
    java_register_method("GDInstructionState", "updateAttachments", (void*) GDInstructionState_updateAttachments);
    java_register_method("GDInstructionState", "updateAttachments()", (void*) GDInstructionState_updateAttachments);
    java_register_method("GDInstructionState", "updateAttachments@1", (void*) GDInstructionState_updateAttachments);
    java_register_method("GDInstructionState", "registerPlacementDepth", (void*) GDInstructionState_registerPlacementDepth);
    java_register_method("GDInstructionState", "registerPlacementDepth(GDObject|int|boolean|)", (void*) GDInstructionState_registerPlacementDepth);
    java_register_method("GDInstructionState", "registerPlacementDepth@4", (void*) GDInstructionState_registerPlacementDepth);
    java_register_method("GDInstructionState", "layerDepthOffset", (void*) GDInstructionState_layerDepthOffset);
    java_register_method("GDInstructionState", "layerDepthOffset(String|)", (void*) GDInstructionState_layerDepthOffset);
    java_register_method("GDInstructionState", "layerDepthOffset@2", (void*) GDInstructionState_layerDepthOffset);
    java_register_method("GDInstructionState", "creationDepth", (void*) GDInstructionState_creationDepth);
    java_register_method("GDInstructionState", "creationDepth(String|)", (void*) GDInstructionState_creationDepth);
    java_register_method("GDInstructionState", "creationDepth@2", (void*) GDInstructionState_creationDepth);
    java_register_method("GDInstructionState", "sortByY", (void*) GDInstructionState_sortByY);
    java_register_method("GDInstructionState", "sortByY(GDGameLayer|)", (void*) GDInstructionState_sortByY);
    java_register_method("GDInstructionState", "sortByY@2", (void*) GDInstructionState_sortByY);
    java_register_method("GDInstructionState", "updateDepth", (void*) GDInstructionState_updateDepth);
    java_register_method("GDInstructionState", "updateDepth(GDGameLayer|)", (void*) GDInstructionState_updateDepth);
    java_register_method("GDInstructionState", "updateDepth@2", (void*) GDInstructionState_updateDepth);
    java_register_method("GDInstructionState", "initializeDepthOrder", (void*) GDInstructionState_initializeDepthOrder);
    java_register_method("GDInstructionState", "initializeDepthOrder()", (void*) GDInstructionState_initializeDepthOrder);
    java_register_method("GDInstructionState", "initializeDepthOrder@1", (void*) GDInstructionState_initializeDepthOrder);
    java_register_method("GDInstructionState", "update", (void*) GDInstructionState_update);
    java_register_method("GDInstructionState", "update(GDSceneGlobals|)", (void*) GDInstructionState_update);
    java_register_method("GDInstructionState", "update@2", (void*) GDInstructionState_update);
    java_register_method("GDInstructionState", "channel(GDGlobals|int|String|int|double|)", (void*) GDInstructionState_channel6);
    java_register_method("GDInstructionState", "channel@6", (void*) GDInstructionState_channel6);
    java_register_method("GDInstructionState", "effects", (void*) GDInstructionState_effects);
    java_register_method("GDInstructionState", "effects(GDGameLayer|)", (void*) GDInstructionState_effects);
    java_register_method("GDInstructionState", "effects@2", (void*) GDInstructionState_effects);
    java_register_method("GDInstructionState", "deleteStorage", (void*) GDInstructionState_deleteStorage);
    java_register_method("GDInstructionState", "deleteStorage(String|AbeClientInformationInterface|)", (void*) GDInstructionState_deleteStorage);
    java_register_method("GDInstructionState", "deleteStorage@3", (void*) GDInstructionState_deleteStorage);
    java_register_method("GDInstructionState", "unloadStorage", (void*) GDInstructionState_unloadStorage);
    java_register_method("GDInstructionState", "unloadStorage(String|)", (void*) GDInstructionState_unloadStorage);
    java_register_method("GDInstructionState", "unloadStorage@2", (void*) GDInstructionState_unloadStorage);
    java_register_method("GDInstructionState", "storeValue", (void*) GDInstructionState_storeValue);
    java_register_method("GDInstructionState", "storeValue(String|JSONObject|String|Any|AbeClientInformationInterface|)", (void*) GDInstructionState_storeValue);
    java_register_method("GDInstructionState", "storeValue@6", (void*) GDInstructionState_storeValue);
    java_register_method("GDInstructionState", "refreshStorage", (void*) GDInstructionState_refreshStorage);
    java_register_method("GDInstructionState", "refreshStorage(String|JSONObject|)", (void*) GDInstructionState_refreshStorage);
    java_register_method("GDInstructionState", "refreshStorage@3", (void*) GDInstructionState_refreshStorage);
    java_register_method("GDInstructionState", "load", (void*) GDInstructionState_load);
    java_register_method("GDInstructionState", "load(String|AbeClientInformationInterface|boolean|)", (void*) GDInstructionState_load);
    java_register_method("GDInstructionState", "load@4", (void*) GDInstructionState_load);
    java_register_method("GDInstructionState", "request", (void*) GDInstructionState_request);
    java_register_method("GDInstructionState", "request(String|String|String|String|String|String|GDNode[]|)", (void*) GDInstructionState_request);
    java_register_method("GDInstructionState", "request@8", (void*) GDInstructionState_request);
    registered = true;
}

static void GDInstructionState_initFields(GDInstructionState* this) {
    J_S(J_SET(this->dialogue, J_X(GDDialogueTree_new())));
    J_S(J_SET(this->layerManager, J_X(AllBinaryGameLayerManager_getNullInstance())));
    J_S(J_SET(this->variables, J_X(GDInstructionVariables_new())));
    J_S(J_SET(this->quests, J_X(GDQuestUI_new())));
    J_S(J_SET(this->layerTimeScale, J_X(HashMap_new())));
    J_S(J_SET(this->cameraZooms, J_X(HashMap_new())));
    J_S(J_SET(this->dungeonLayers, J_X(HashSet_new())));
    J_S(J_SET(this->cameraAngles, J_X(HashMap_new())));
    J_S(J_SET(this->cameraX, J_X(HashMap_new())));
    J_S(J_SET(this->cameraY, J_X(HashMap_new())));
    J_S(J_SET(this->originalColors, J_X(WeakHashMap_new())));
    J_S(J_SET(this->effects, J_X(WeakHashMap_new())));
    J_S(J_SET(this->storage, J_X(HashMap_new())));
    J_S(J_SET(this->down, J_X(HashSet_new())));
    J_S(J_SET(this->pressed, J_X(HashSet_new())));
    J_S(J_SET(this->released, J_X(HashSet_new())));
    J_S(J_SET(this->releasedControllers, J_X(HashSet_new())));
    J_S(J_SET(this->voiceRecognition, J_X(GDVoiceRecognition_new())));
    J_S(J_SET(this->controllerPresses, J_X(HashMap_new())));
    J_S(J_SET(this->controllerReleases, J_X(HashMap_new())));
    J_S(J_SET(this->heldButtons, J_X(HashMap_new())));
    J_S(J_SET(this->controllerDown, J_X(HashMap_new())));
    
    J_S(J_SET(this->fades, J_X(ArrayList_new())));
    J_S(J_SET(this->responses, J_X(ConcurrentLinkedQueue_new())));
    J_S(J_SET(this->heldEvents, J_X(HashSet_new())));
    
    
    
    J_S(J_SET(this->attracted, J_X(WeakHashMap_new())));
    J_S(J_SET(this->curves, J_X(GDCurvePath_new())));
    J_S(J_SET(this->swipe, J_X(GDInstructionState_Swipe_new())));
    J_S(J_SET(this->objectSwipe, J_X(GDInstructionState_Swipe_new())));
    J_S(J_SET(this->touchStarts, J_X(ArrayList_new())));
    J_S(J_SET(this->touchEnds, J_X(HashSet_new())));
    J_S(J_SET(this->layerListMap, J_X(HashMap_new())));
    J_S(J_SET(this->touchPoints, J_X(HashMap_new())));
    J_S(J_SET(this->structureStrings, J_X(HashMap_new())));
    J_S(J_SET(this->clickedObject, ""));
    J_S(J_SET(this->pressedPoints, J_X(HashMap_new())));
    J_S(J_SET(this->clickStarts, J_X(ArrayList_new())));
    J_S(J_SET(this->clickEnds, J_X(ArrayList_new())));
    J_S(J_SET(this->layersVisible, J_X(HashMap_new())));
    J_S(J_SET(this->disabledBehaviors, J_X(WeakHashMap_new())));
    J_S(J_SET(this->bombCandidates, J_X(ArrayList_new())));
    J_S(J_SET(this->stacks, J_X(WeakHashMap_new())));
    J_S(J_SET(this->flipNames, J_X(WeakHashMap_new())));
    J_S(J_SET(this->spritePoints, J_X(HashMap_new())));
    J_S(J_SET(this->reflections, J_X(WeakHashMap_new())));
    J_S(J_SET(this->pressedButton, 1));
    
    
    J_S(J_SET(this->selectorStart, ((int64_t) (-1))));
    J_S(J_SET(this->switches, J_X(WeakHashMap_new())));
    J_S(J_SET(this->previousSwitches, J_X(WeakHashMap_new())));
    J_S(J_SET(this->selectedTool, "None"));
    J_S(J_SET(this->shadows, J_X(HashMap_new())));
    J_S(J_SET(this->panelControls, J_X(GDPanelControls_new())));
    J_S(J_SET(this->eventForces, J_X(GDEventForces_new())));
    J_S(J_SET(this->joystickPads, J_X(HashMap_new())));
    J_S(J_SET(this->stickAngles, J_X(HashMap_new())));
    J_S(J_SET(this->touchSticks, J_X(HashMap_new())));
    J_S(J_SET(this->idlePoint, J_X(GPoint_new(0, 0, 0))));
    J_S(J_SET(this->dialogs, J_X(GDSettingsDialog_Values_new())));
    J_S(J_SET(this->titleClicks, J_X(HashMap_new())));
    J_S(J_SET(this->orbits, J_X(WeakHashMap_new())));
    J_S(J_SET(this->sceneFractions, J_X(HashMap_new())));
    J_S(J_SET(this->eventNumbers, J_X(HashMap_new())));
    
    J_S(J_SET(this->drags, J_X(HashMap_new())));
    J_S(J_SET(this->dropped, J_X(HashSet_new())));
    J_S(J_SET(this->dragOrigins, J_X(WeakHashMap_new())));
    J_S(J_SET(this->dragReturns, J_X(HashMap_new())));
    J_S(J_SET(this->cancelledDrags, J_X(HashSet_new())));
    J_S(J_SET(this->spawners, J_X(WeakHashMap_new())));
    J_S(J_SET(this->linkMotion, J_X(WeakHashMap_new())));
    J_S(J_SET(this->sliderValues, J_X(WeakHashMap_new())));
    J_S(J_SET(this->sliderMaximum, J_X(WeakHashMap_new())));
    J_S(J_SET(this->viewControls, J_X(ArrayList_new())));
    J_S(J_SET(this->controlPointers, J_X(HashMap_new())));
    
    
    
    
    J_S(J_SET(this->strokeLayers, J_X(ArrayList_new())));
    
    
    J_S(J_SET(this->noise, J_X(GDNoise2D_new())));
    J_S(J_SET(this->fieldPaths, J_X(WeakHashMap_new())));
    J_S(J_SET(this->noiseFrequencies, J_X(HashMap_new())));
    J_S(J_SET(this->noiseOctaves, J_X(HashMap_new())));
    J_S(J_SET(this->noisePersistence, J_X(HashMap_new())));
    J_S(J_SET(this->noiseLacunarity, J_X(HashMap_new())));
    
    
    
    
    
    
    
    
    
    
    
    J_S(J_SET(this->relativePointer, J_X(GDRelativePointer_new())));
    J_S(J_SET(this->timeScale, 1.0));
    
    
    
    
    
    
    
    J_S(J_SET(this->saves, J_X(GDSceneSave_new())));
    J_S(J_SET(this->flock, J_X(GDFlock_new())));
    J_S(J_SET(this->vibration, J_X(GDDeviceVibration_new())));
    
    J_S(J_SET(this->objectTimers, J_X(WeakHashMap_new())));
    J_S(J_SET(this->tweens, J_X(GDPositionTweens_new())));
    J_S(J_SET(this->cursorSampleFrame, ((int64_t) (-1))));
    
    
    
    
    J_S(J_SET(this->deferred, J_X(ArrayList_new())));
    J_S(J_SET(this->timerStarts, J_X(HashMap_new())));
    J_S(J_SET(this->pausedTimers, J_X(HashMap_new())));
    
    J_S(J_SET(this->layerRemainders, J_X(HashMap_new())));
    J_S(J_SET(this->layerDeltas, J_X(HashMap_new())));
    J_S(J_SET(this->frameTimes, J_X(ArrayDeque_new())));
    
    
    
    J_S(J_SET(this->lights, J_X(GDLightMap_new())));
    J_S(J_SET(this->topDown, J_X(GDTopDownMotion_new())));
    J_S(J_SET(this->roomCamera, J_X(GDRoomCamera_new())));
    J_S(J_SET(this->unitSelection, J_X(GDRtsSelection_new())));
    J_S(J_SET(this->sliderNumbers, J_X(HashMap_new())));
    J_S(J_SET(this->paths, J_X(GDPathMotion_new())));
    J_S(J_SET(this->navigation, J_X(GDPathMotion_new())));
    J_S(J_SET(this->flashes, J_X(WeakHashMap_new())));
    J_S(J_SET(this->platforms, J_X(GDPlatformMotion_new())));
    J_S(J_SET(this->hedgehog, J_X(GDHedgehogMotion_new())));
    J_S(J_SET(this->worlds, J_X(ArrayList_new(1))));
    J_S(J_SET(this->jointConnectors, J_X(WeakHashMap_new())));
    
    
    J_S(J_SET(this->worldImages, J_X(HashMap_new())));
    J_S(J_SET(this->followedViews, J_X(HashMap_new())));
    J_S(J_SET(this->followLimits, J_X(HashMap_new())));
    
    
    
    J_S(J_SET(this->controllerNames, J_X(HashMap_new())));
    J_S(J_SET(this->controllerButtons, J_X(HashMap_new())));
    J_S(J_SET(this->lastButtonIds, J_X(HashMap_new())));
    J_S(J_SET(this->stickPositions, J_X(HashMap_new())));
    
    
    J_S(J_SET(this->releasedGroups, J_X(HashMap_new())));
    J_S(J_SET(this->linkedPresses, J_X(ArrayDeque_new())));
    J_S(J_SET(this->nearestByNode, J_X(HashMap_new())));
    J_S(J_SET(this->instanceRandom, J_X(Random_new())));
    J_S(J_SET(this->instancePicks, J_X(HashMap_new())));
    J_S(J_SET(this->oscillations, J_X(WeakHashMap_new())));
    J_S(J_SET(this->attachments, J_X(WeakHashMap_new())));
    J_S(J_SET(this->depthOffsets, J_X(HashMap_new())));
    J_S(J_SET(this->creationDepths, J_X(HashMap_new())));
    
    
}

void GDInstructionState_init(GDInstructionState* this) {
    GDInstructionState_register();
    GDInstructionState_staticInit();
    GDInstructionState_initFields(this);
}

GDInstructionState* GDInstructionState_new(void) {
    GDInstructionState* this = JAVA_NEW(GDInstructionState);
    GDInstructionState_init(this);
    return this;
}


double GDInstructionState_cameraZoom(GDInstructionState* this, const char* layer) {
        return J_X(J_X(((double) java_unbox_double_nullable(J_X(HashMap_getOrDefault(J_F(this->cameraZooms), layer, 1.0))))));
}


void GDInstructionState_setCameraZoom(GDInstructionState* this, const char* layer, double zoom) {
        if (J_X(zoom > 0.0 && J_X(Double_isFinite(zoom)))) {
            J_S(HashMap_put(J_F(this->cameraZooms), layer, zoom));
            if (J_X(HashSet_contains(J_F(this->dungeonLayers), layer))) {
                J_S(({ auto jo1 = J_X(layer); auto jo2 = J_X(J_X(((typeof(&GDInstructionState_cameraLeft)) java_virtual_method(this, "cameraLeft", "cameraLeft(String|)", (void*) &GDInstructionState_cameraLeft))(this, layer))); GDInstructionState_projectView(this, jo1, jo2, J_X(((typeof(&GDInstructionState_cameraTop)) java_virtual_method(this, "cameraTop", "cameraTop(String|)", (void*) &GDInstructionState_cameraTop))(this, layer))); }));
            }
        }
}


void GDInstructionState_copyCameraAngle(GDInstructionState* this, const char* source, const char* destination) {
        J_S(HashMap_put(J_F(this->cameraAngles), destination, J_X(HashMap_getOrDefault(J_F(this->cameraAngles), source, 0.0))));
}


int32_t GDInstructionState_cameraLeft(GDInstructionState* this, const char* layer) {
        return J_X(J_X(((int32_t) java_unbox_int64_nullable(J_X(HashMap_getOrDefault(J_F(this->cameraX), layer, 0))))));
}


int32_t GDInstructionState_cameraTop(GDInstructionState* this, const char* layer) {
        return J_X(J_X(((int32_t) java_unbox_int64_nullable(J_X(HashMap_getOrDefault(J_F(this->cameraY), layer, 0))))));
}


void GDInstructionState_installVoiceRecognition(GDInstructionState* this, GDVoiceRecognition* service) {
        J_S(J_SET(this->voiceRecognition, service));
}


bool GDInstructionState_firstMatch(GDInstructionState* this, int32_t event, bool active) {
        if (active) {
            return J_X(J_X(HashSet_add(J_F(this->heldEvents), event)));
        }
        J_S(HashSet_remove(J_F(this->heldEvents), J_X(JAVA_BOX(event))));
        return false;
}


bool GDInstructionState_booleanArgument(GDInstructionState* this, void** values, int32_t* numbers, int32_t index) {
        if (J_X(J_X(values != nullptr && J_X(index < J_X(java_array_length(values)))) && J_X(J_F((*JAVA_AT(values, index))) != nullptr))) {
            J_VAR(const char*, value, J_X(java_to_string(J_F((*JAVA_AT(values, index))))));
            return J_X(J_X(J_X(J_X((strcmp(value, "true") == 0)) || J_X(java_string_equals("1", value))) || J_X(java_string_equalsIgnoreCase("yes", value))));
        }
        return J_X(J_X(J_X(numbers != nullptr && J_X(index < J_X(java_array_length(numbers)))) && J_X(J_F((*JAVA_AT(numbers, index))) != 0)));
}


int32_t GDInstructionState_swipePoint(GDInstructionState* this, const char* expression) {
        return J_X(J_X(JAVA_TO_INT32(J_X(({ void* c23_receiver = (void*) (J_F(this->objectSwipe)); ((typeof(&GDInstructionState_Swipe_measure)) java_virtual_method(c23_receiver, "measure", "measure(String|)", (void*) &GDInstructionState_Swipe_measure))(c23_receiver, expression); })))));
}


bool GDInstructionState_layerVisible(GDInstructionState* this, const char* name) {
        return J_X(J_X(((bool) java_unbox_int64_nullable(J_X(HashMap_getOrDefault(J_F(this->layersVisible), name, true))))));
}


void GDInstructionState_setLayerVisible(GDInstructionState* this, const char* name, bool visible) {
        J_S(HashMap_put(J_F(this->layersVisible), name, visible));
}


void GDInstructionState_initiallyHidden(GDInstructionState* this, const char* name) {
        J_S(HashMap_putIfAbsent(J_F(this->layersVisible), name, false));
}


static bool GDInstructionState_inside3(GDInstructionState* this, GDGameLayer* layer, GPoint* point) {
        return J_X(J_X(({ auto jo1 = J_X(layer); auto jo2 = J_X(J_X(({ auto jo3 = J_X(layer); GDInstructionState_groupCoordinate(this, jo3, J_X(({ void* c23_receiver = (void*) (point); ((typeof(&GPoint_getX)) java_virtual_method(c23_receiver, "getX", "getX()", (void*) &GPoint_getX))(c23_receiver); })), true); }))); GDInstructionState_inside(this, jo1, jo2, J_X(({ auto jo4 = J_X(layer); GDInstructionState_groupCoordinate(this, jo4, J_X(({ void* c23_receiver = (void*) (point); ((typeof(&GPoint_getY)) java_virtual_method(c23_receiver, "getY", "getY()", (void*) &GPoint_getY))(c23_receiver); })), false); }))); })));
}


// Java overloaded method: C needs a different name
static bool GDInstructionState_inside4(GDInstructionState* this, GDGameLayer* layer, int32_t x, int32_t y) {
        if (J_X(!J_X(((typeof(&GDInstructionState_layerVisible)) java_virtual_method(this, "layerVisible", "layerVisible(String|)", (void*) &GDInstructionState_layerVisible))(this, J_L(J_F(layer->gdObject)->gdLayerName))))) {
            return false;
        }
        if (J_X(({ void* c23_receiver = (void*) (layer); ((typeof(&GDGameLayer_hasPathOrigin)) java_virtual_method(c23_receiver, "hasPathOrigin", "hasPathOrigin()", (void*) &GDGameLayer_hasPathOrigin))(c23_receiver); }))) {
            return J_X(J_X(({ void* c23_receiver = (void*) (layer); ((typeof(&GDGameLayer_pathContains)) java_virtual_method(c23_receiver, "pathContains", "pathContains(int|int|)", (void*) &GDGameLayer_pathContains))(c23_receiver, x, y); })));
        }
        return J_X(J_X(({ auto jo1 = J_X(J_X(RectangleCollisionUtil_getInstance())); auto jo2 = J_X(J_X(({ void* c23_receiver = (void*) (layer); ((typeof(&AllBinaryLayer_getXP)) java_virtual_method(c23_receiver, "getXP", "getXP()", (void*) &AllBinaryLayer_getXP))(c23_receiver); }))); auto jo3 = J_X(J_X(({ void* c23_receiver = (void*) (layer); ((typeof(&GDGameLayer_hitTop)) java_virtual_method(c23_receiver, "hitTop", "hitTop()", (void*) &GDGameLayer_hitTop))(c23_receiver); }))); auto jo4 = J_X(J_X(({ void* c23_receiver = (void*) (layer); ((typeof(&AllBinaryLayer_getX2)) java_virtual_method(c23_receiver, "getX2", "getX2()", (void*) &AllBinaryLayer_getX2))(c23_receiver); }))); auto jo5 = J_X(J_X(({ void* c23_receiver = (void*) (layer); ((typeof(&GDGameLayer_hitBottom)) java_virtual_method(c23_receiver, "hitBottom", "hitBottom()", (void*) &GDGameLayer_hitBottom))(c23_receiver); }))); auto jo6 = J_X(J_X(({ void* c23_receiver = (void*) (layer); ((typeof(&GDGameLayer_sliderCoordinate)) java_virtual_method(c23_receiver, "sliderCoordinate", "sliderCoordinate(int|int|boolean|)", (void*) &GDGameLayer_sliderCoordinate))(c23_receiver, x, y, true); }))); ({ void* c23_receiver = (void*) (jo1); ((typeof(&RectangleCollisionUtil_isInside)) java_virtual_method(c23_receiver, "isInside", "isInside(int|int|int|int|int|int|)", (void*) &RectangleCollisionUtil_isInside))(c23_receiver, jo2, jo3, jo4, jo5, jo6, J_X(({ void* c23_receiver = (void*) (layer); ((typeof(&GDGameLayer_sliderCoordinate)) java_virtual_method(c23_receiver, "sliderCoordinate", "sliderCoordinate(int|int|boolean|)", (void*) &GDGameLayer_sliderCoordinate))(c23_receiver, x, y, false); }))); }); })));
}


void GDInstructionState_enableBehavior(GDInstructionState* this, GDGameLayer* layer, const char* behavior, bool enabled) {
        if (enabled) {
            if (J_X(WeakHashMap_containsKey(J_F(this->disabledBehaviors), layer))) {
                J_S(HashSet_remove(J_X(WeakHashMap_get(J_F(this->disabledBehaviors), layer)), behavior));
            }
        } else {
            if (J_X(!J_X(WeakHashMap_containsKey(J_F(this->disabledBehaviors), layer)))) {
                J_S(({ auto jo1 = J_X(layer); WeakHashMap_put(J_F(this->disabledBehaviors), jo1, J_X(HashSet_new())); }));
            }
            J_S(HashSet_add(J_X(WeakHashMap_get(J_F(this->disabledBehaviors), layer)), behavior));
        }
}


// throws Exception
void GDInstructionState_initializeBombPlayer(GDInstructionState* this, GDGameLayer* layer, const char* behavior, double id, double capacity, double range, const char* bombKey) {
        J_VAR(const char*, prefix, J_X(java_concat(J_X(java_concat("__behavior.", behavior)), ".")));
        J_S(({ void* c23_receiver = (void*) (J_F(this->variables)); ((typeof(&GDInstructionVariables_set)) java_virtual_method(c23_receiver, "set", "set(Any|String|Any|)", (void*) &GDInstructionVariables_set))(c23_receiver, J_F(layer->gdObject), J_X(java_concat(prefix, "Id")), J_X(JAVA_BOX(id))); }));
        J_S(({ void* c23_receiver = (void*) (J_F(this->variables)); ((typeof(&GDInstructionVariables_set)) java_virtual_method(c23_receiver, "set", "set(Any|String|Any|)", (void*) &GDInstructionVariables_set))(c23_receiver, J_F(layer->gdObject), J_X(java_concat(prefix, "InitialBombCapacity")), J_X(JAVA_BOX(capacity))); }));
        J_S(({ void* c23_receiver = (void*) (J_F(this->variables)); ((typeof(&GDInstructionVariables_set)) java_virtual_method(c23_receiver, "set", "set(Any|String|Any|)", (void*) &GDInstructionVariables_set))(c23_receiver, J_F(layer->gdObject), J_X(java_concat(prefix, "InitialBombRange")), J_X(JAVA_BOX(range))); }));
        J_S(({ void* c23_receiver = (void*) (J_F(this->variables)); ((typeof(&GDInstructionVariables_set)) java_virtual_method(c23_receiver, "set", "set(Any|String|Any|)", (void*) &GDInstructionVariables_set))(c23_receiver, J_F(layer->gdObject), J_X(java_concat(prefix, "BombCapacity")), J_X(JAVA_BOX(capacity))); }));
        J_S(({ void* c23_receiver = (void*) (J_F(this->variables)); ((typeof(&GDInstructionVariables_set)) java_virtual_method(c23_receiver, "set", "set(Any|String|Any|)", (void*) &GDInstructionVariables_set))(c23_receiver, J_F(layer->gdObject), J_X(java_concat(prefix, "BombRange")), J_X(JAVA_BOX(range))); }));
        J_S(({ void* c23_receiver = (void*) (J_F(this->variables)); ((typeof(&GDInstructionVariables_set)) java_virtual_method(c23_receiver, "set", "set(Any|String|Any|)", (void*) &GDInstructionVariables_set))(c23_receiver, J_F(layer->gdObject), J_X(java_concat(prefix, "IsDead")), J_X(JAVA_BOX(false))); }));
        if (J_X(!J_X((bombKey[0] == '\0')))) {
            J_S(({ void* c23_receiver = (void*) (J_F(this->variables)); ((typeof(&GDInstructionVariables_set)) java_virtual_method(c23_receiver, "set", "set(Any|String|Any|)", (void*) &GDInstructionVariables_set))(c23_receiver, J_F(layer->gdObject), "Keys.Bomb", bombKey); }));
        }
}


bool GDInstructionState_enabled(GDInstructionState* this, GDGameLayer* layer, const char* behavior) {
        return J_X(J_X(J_X(!J_X(WeakHashMap_containsKey(J_F(this->disabledBehaviors), layer))) || J_X(!J_X(HashSet_contains(J_X(WeakHashMap_get(J_F(this->disabledBehaviors), layer)), behavior)))));
}


// throws Exception
ArrayList* GDInstructionState_stack(GDInstructionState* this, GDGameLayer* owner) {
        if (J_X(!J_X(WeakHashMap_containsKey(J_F(this->stacks), owner)))) {
            J_S(WeakHashMap_put(J_F(this->stacks), owner, J_X(ArrayList_new())));
        }
        J_VAR(ArrayList*, stack, J_X(WeakHashMap_get(J_F(this->stacks), owner)));
        for (int32_t i = J_X(J_X(J_X(ArrayList_size(stack)) - 1)); i >= 0; i--) {
            if (J_X(JAVA_CALL_AS(bool, J_X(ArrayList_get(stack, i)), "isDestroyed"))) {
                J_S(ArrayList_remove(stack, i));
            }
        }
        return J_X(stack);
}


void GDInstructionState_configureFlip(GDInstructionState* this, GDGameLayer* layer, const char* front, const char* back) {
        if (J_X(!J_X(WeakHashMap_containsKey(J_F(this->flipNames), layer)))) {
            J_S(WeakHashMap_put(J_F(this->flipNames), layer, J_X(((const char**) JAVA_ARRAY_FROM(const char*, 2, (const char*[]){ front, back })))));
        }
}


bool GDInstructionState_flipped(GDInstructionState* this, GDGameLayer* layer) {
        return J_X(J_X(J_X(WeakHashMap_containsKey(J_F(this->flipNames), layer)) && J_X(({ auto jo1 = J_X(J_L((*JAVA_AT((J_X(((const char**) J_X(WeakHashMap_get(J_F(this->flipNames), layer))))), 1)))); java_object_equals(jo1, JAVA_BOX(J_X(({ void* c23_receiver = (void*) (J_F(layer->gdObject)); ((typeof(&GDObject_getAnimationFromIndex)) java_virtual_method(c23_receiver, "getAnimationFromIndex", "getAnimationFromIndex(int|)", (void*) &GDObject_getAnimationFromIndex))(c23_receiver, J_L(J_F(layer->gdObject)->animation)); })))); }))));
}


// throws Exception
void GDInstructionState_flip(GDInstructionState* this, GDGameLayer* layer, bool back) {
        if (J_X(WeakHashMap_containsKey(J_F(this->flipNames), layer))) {
            J_VAR(const char*, name, J_L((*JAVA_AT((J_X(((const char**) J_X(WeakHashMap_get(J_F(this->flipNames), layer))))), (back ? 1 : 0)))));
            if (J_X(({ auto jo1 = J_X(J_F(layer->gdObject)); ({ void* c23_receiver = (void*) (jo1); ((typeof(&GDObject_setAnimation)) java_virtual_method(c23_receiver, "setAnimation", "setAnimation(String|)", (void*) &GDObject_setAnimation))(c23_receiver, J_X(({ void* c23_receiver = (void*) (J_F(layer->gdObject)); ((typeof(&GDObject_getAnimation)) java_virtual_method(c23_receiver, "getAnimation", "getAnimation(String|)", (void*) &GDObject_getAnimation))(c23_receiver, name); }))); }); }))) {
                J_S(({ void* c23_receiver = (void*) (layer); ((typeof(&GDGameLayer_resetAnimation)) java_virtual_method(c23_receiver, "resetAnimation", "resetAnimation()", (void*) &GDGameLayer_resetAnimation))(c23_receiver); }));
            }
        }
}


bool GDInstructionState_needsSpritePoints(GDInstructionState* this) {
        return J_X(J_X(HashMap_isEmpty(J_F(this->spritePoints))));
}


void GDInstructionState_registerPoint6(GDInstructionState* this, const char* name, int32_t animation, const char* point, int32_t x, int32_t y) {
        J_S(((typeof(&GDInstructionState_registerPoint8)) java_virtual_method(this, "registerPoint@8", "registerPoint(String|int|String|int|int|int|int|)", (void*) &GDInstructionState_registerPoint8))(this, name, animation, point, x, y, 0, 0));
}


// Java overloaded method: C needs a different name
void GDInstructionState_registerPoint8(GDInstructionState* this, const char* name, int32_t animation, const char* point, int32_t x, int32_t y, int32_t originX, int32_t originY) {
        J_S(HashMap_put(J_F(this->spritePoints), J_X(java_concat(J_X(java_concat(J_X(java_concat(J_X(java_concat(name, "/")), java_string_of(animation))), "/")), point)), J_X(((int32_t*) JAVA_ARRAY_FROM(int32_t, 4, (int32_t[]){ x, y, originX, originY })))));
}


bool GDInstructionState_hasOffsetOrigin(GDInstructionState* this, GDObject* anyType, const char* point) {
        J_VAR(int32_t*, xy, J_X(HashMap_get(J_F(this->spritePoints), J_X(java_concat(J_X(java_concat(J_X(java_concat(J_X(java_concat(J_F(anyType->name), "/")), java_string_of(J_F(anyType->animation)))), "/")), point)))));
        return J_X(J_X(xy != nullptr && (J_X(J_X(J_F((*JAVA_AT(xy, 2))) != 0) || J_X(J_F((*JAVA_AT(xy, 3))) != 0)))));
}


int32_t GDInstructionState_spriteWorldPoint(GDInstructionState* this, GDObject* anyType, const char* point, bool horizontal) {
        J_VAR(int32_t*, xy, J_X(HashMap_get(J_F(this->spritePoints), J_X(java_concat(J_X(java_concat(J_X(java_concat(J_X(java_concat(J_F(anyType->name), "/")), java_string_of(J_F(anyType->animation)))), "/")), point)))));
        int32_t base = J_X(J_X((horizontal ? J_X(({ void* c23_receiver = (void*) (anyType); ((typeof(&GDObject_X)) java_virtual_method(c23_receiver, "X", "X()", (void*) &GDObject_X))(c23_receiver); })) : J_X(({ void* c23_receiver = (void*) (anyType); ((typeof(&GDObject_Y)) java_virtual_method(c23_receiver, "Y", "Y()", (void*) &GDObject_Y))(c23_receiver); })))));
        if (xy == nullptr) {
            return base;
        }
        double x = J_X(((double) (J_X(((float) (J_X(J_F((*JAVA_AT(xy, 0))) - J_F((*JAVA_AT(xy, 2)))))) * J_F(anyType->scaleX)))));
        double y = J_X(((double) (J_X(((float) (J_X(J_F((*JAVA_AT(xy, 1))) - J_F((*JAVA_AT(xy, 3)))))) * J_F(anyType->scaleY)))));
        double angle = J_X(J_X(((J_X(({ void* c23_receiver = (void*) (anyType); ((typeof(&GDObject_Angle1)) java_virtual_method(c23_receiver, "Angle@1", "Angle()", (void*) &GDObject_Angle1))(c23_receiver); }))) * 3.14159265358979323846 / 180.0)));
        double offset = J_X(J_X((horizontal ? J_X(J_X(x * J_X(cos(angle))) - J_X(y * J_X(sin(angle)))) : J_X(J_X(x * J_X(sin(angle))) + J_X(y * J_X(cos(angle)))))));
        return J_X(J_X(base + J_X(JAVA_TO_INT32(J_X(JAVA_ROUND(offset))))));
}


int32_t GDInstructionState_pointOffset(GDInstructionState* this, GDGameLayer* layer, const char* point, int32_t axis, int32_t fallback) {
        if (J_X(HashMap_isEmpty(J_F(this->spritePoints)))) {
            return fallback;
        }
        J_VAR(const char*, key, J_X(java_concat(J_X(java_concat(J_X(java_concat(J_X(java_concat(J_L(J_F(layer->gdObject)->name), "/")), java_string_of(J_L(J_F(layer->gdObject)->animation)))), "/")), point)));
        return J_X(J_X((J_X(HashMap_containsKey(J_F(this->spritePoints), key)) ? J_L((*JAVA_AT((J_X(((int32_t*) J_X(HashMap_get(J_F(this->spritePoints), key))))), axis))) : fallback)));
}


bool GDInstructionState_pointerDown2(GDInstructionState* this, const char* name) {
        int32_t code = J_X(J_X((J_X(java_string_equalsIgnoreCase("Right", name)) ? 3 : J_X((J_X(java_string_equalsIgnoreCase("Middle", name)) ? 2 : 1)))));
        return J_X(J_X(J_X(((typeof(&GDInstructionState_pointerDown1)) java_virtual_method(this, "pointerDown@1", "pointerDown()", (void*) &GDInstructionState_pointerDown1))(this)) && J_X(J_F(this->pressedButton) == code)));
}


int64_t GDInstructionState_pressNumber(GDInstructionState* this) {
        return J_X(J_F(this->pressNumber));
}


bool GDInstructionState_touchBeganOnSide(GDInstructionState* this, bool left, int32_t width) {
        {
            J_VAR(void*, java_iterable_7, (void*) (J_F(this->touchStarts)));
            J_VAR(void*, java_iterator_7, java_is_array(java_iterable_7) ? nullptr : java_iterator_of(java_iterable_7));
            const int32_t java_length_7 = java_iterator_7 == nullptr ? java_array_length(java_iterable_7) : 0;
            for (int32_t java_index_7 = 0; java_iterator_7 == nullptr ? java_index_7 < java_length_7 : java_iterator_hasNext(java_iterator_7); java_index_7++) {
                int32_t id = J_X(java_iterator_7 == nullptr ? J_F(((int32_t*) java_iterable_7)[java_index_7]) : (int32_t) java_unbox_int64_nullable(java_iterator_next(java_iterator_7)));
            if (J_X(J_X(HashMap_containsKey(J_F(this->pressedPoints), JAVA_BOX(id))) && J_X((J_X(J_X(JAVA_CALL_AS(int32_t, J_X(HashMap_get(J_F(this->pressedPoints), JAVA_BOX(id))), "getX")) < width / 2)) == left))) {
                return true;
            }
            }
        }
        return false;
}


// Java overloaded method: C needs a different name
bool GDInstructionState_pointerDown1(GDInstructionState* this) {
        return J_X(J_X(!J_X(HashMap_isEmpty(J_F(this->pressedPoints)))));
}


int32_t GDInstructionState_randomIndex(GDInstructionState* this) {
        return J_X(J_F(this->randomIndex));
}


// throws Exception
bool GDInstructionState_chooseRandom(GDInstructionState* this, BasicArrayList* layers, int32_t visibility) {
        int32_t count = 0;
        J_S(J_SET(this->randomIndex, 0));
        for (int32_t index = 0; J_X(index < J_X(({ void* c23_receiver = (void*) (layers); ((typeof(&BasicArrayList_size)) java_virtual_method(c23_receiver, "size", "size()", (void*) &BasicArrayList_size))(c23_receiver); }))); index++) {
            J_VAR(GDGameLayer*, layer, J_X(((GDGameLayer*) J_X(({ void* c23_receiver = (void*) (layers); ((typeof(&BasicArrayList_get)) java_virtual_method(c23_receiver, "get", "get(int|)", (void*) &BasicArrayList_get))(c23_receiver, index); })))));
            if (J_X(J_X(({ void* c23_receiver = (void*) (layer); ((typeof(&GDGameLayer_isDestroyed)) java_virtual_method(c23_receiver, "isDestroyed", "isDestroyed()", (void*) &GDGameLayer_isDestroyed))(c23_receiver); })) || (J_X(visibility != 0 && J_X((visibility > 0) != J_X(({ void* c23_receiver = (void*) (layer); ((typeof(&AllBinaryLayer_isVisible)) java_virtual_method(c23_receiver, "isVisible", "isVisible()", (void*) &AllBinaryLayer_isVisible))(c23_receiver); }))))))) {
                continue;
            }
            count++;
            if (J_X(J_X(J_X(((double) rand() / RAND_MAX)) * ((double) count)) < 1.0)) {
                J_S(J_SET(this->randomIndex, index));
            }
        }
        return count > 0;
}


int32_t GDInstructionState_pressedCenter(GDInstructionState* this, BasicArrayList* objects, bool horizontal, int32_t fallback) {
        for (int32_t index = 0; J_X(index < J_X(({ void* c23_receiver = (void*) (objects); ((typeof(&BasicArrayList_size)) java_virtual_method(c23_receiver, "size", "size()", (void*) &BasicArrayList_size))(c23_receiver); }))); index++) {
            J_VAR(GDGameLayer*, layer, J_X(((GDGameLayer*) J_X(({ void* c23_receiver = (void*) (objects); ((typeof(&BasicArrayList_get)) java_virtual_method(c23_receiver, "get", "get(int|)", (void*) &BasicArrayList_get))(c23_receiver, index); })))));
            if (J_X(((typeof(&GDInstructionState_pressing)) java_virtual_method(this, "pressing", "pressing(GDGameLayer|)", (void*) &GDInstructionState_pressing))(this, layer))) {
                return J_X(J_X((horizontal ? J_X(({ void* c23_receiver = (void*) (J_F(layer->gdObject)); ((typeof(&GDObject_CenterX)) java_virtual_method(c23_receiver, "CenterX", "CenterX()", (void*) &GDObject_CenterX))(c23_receiver); })) : J_X(({ void* c23_receiver = (void*) (J_F(layer->gdObject)); ((typeof(&GDObject_CenterY)) java_virtual_method(c23_receiver, "CenterY", "CenterY()", (void*) &GDObject_CenterY))(c23_receiver); })))));
            }
        }
        return fallback;
}


bool GDInstructionState_startingSelectors(GDInstructionState* this) {
        return J_X(J_X(J_X(J_F(this->selectorStart) >= 0LL) && J_X(J_F(this->selectorStart) == J_F(this->frameIndex))));
}


void GDInstructionState_updateSelector(GDInstructionState* this, GDGameLayer* layer) {
        if (J_X(J_F(this->selectorStart) < 0LL)) {
            J_S(J_SET(this->selectorStart, J_F(this->frameIndex)));
        }
        J_S(J_SET(J_F(layer->selector)->chosen, 0));
        for (int32_t index = 0; J_X(index < J_X(ArrayList_size(J_F(this->clickEnds)))); index++) {
            J_VAR(GPoint*, point, J_X(ArrayList_get(J_F(this->clickEnds), index)));
            if (J_X(J_X(({ auto jo1 = J_X(layer); GDInstructionState_inside(this, jo1, J_X(ArrayList_get(J_F(this->clickStarts), index))); })) && J_X(GDInstructionState_inside(this, layer, point)))) {
                J_S(({ auto jo2 = J_X(J_F(layer->selector)); auto jo3 = J_X(J_X(({ auto jo4 = J_X(J_X(({ void* c23_receiver = (void*) (point); ((typeof(&GPoint_getX)) java_virtual_method(c23_receiver, "getX", "getX()", (void*) &GPoint_getX))(c23_receiver); }))); jo4 - J_X(({ void* c23_receiver = (void*) (layer); ((typeof(&AllBinaryLayer_getXP)) java_virtual_method(c23_receiver, "getXP", "getXP()", (void*) &AllBinaryLayer_getXP))(c23_receiver); })); }))); ({ void* c23_receiver = (void*) (jo2); ((typeof(&GDLevelSelector_click)) java_virtual_method(c23_receiver, "click", "click(int|int|)", (void*) &GDLevelSelector_click))(c23_receiver, jo3, J_X(({ auto jo5 = J_X(J_X(({ void* c23_receiver = (void*) (point); ((typeof(&GPoint_getY)) java_virtual_method(c23_receiver, "getY", "getY()", (void*) &GPoint_getY))(c23_receiver); }))); jo5 - J_X(({ void* c23_receiver = (void*) (layer); ((typeof(&AllBinaryLayer_getYP)) java_virtual_method(c23_receiver, "getYP", "getYP()", (void*) &AllBinaryLayer_getYP))(c23_receiver); })); }))); }); }));
            }
        }
}


bool GDInstructionState_pressingAny(GDInstructionState* this, BasicArrayList* objects) {
        for (int32_t i = 0; J_X(i < J_X(({ void* c23_receiver = (void*) (objects); ((typeof(&BasicArrayList_size)) java_virtual_method(c23_receiver, "size", "size()", (void*) &BasicArrayList_size))(c23_receiver); }))); i++) {
            if (J_X(((typeof(&GDInstructionState_pressing)) java_virtual_method(this, "pressing", "pressing(GDGameLayer|)", (void*) &GDInstructionState_pressing))(this, J_X(((GDGameLayer*) J_X(({ void* c23_receiver = (void*) (objects); ((typeof(&BasicArrayList_get)) java_virtual_method(c23_receiver, "get", "get(int|)", (void*) &BasicArrayList_get))(c23_receiver, i); }))))))) {
                return true;
            }
        }
        return false;
}


bool GDInstructionState_hasPointerInput(GDInstructionState* this) {
        return J_X(J_X(J_X(!J_X(HashMap_isEmpty(J_F(this->pressedPoints)))) || J_X(!J_X(ArrayList_isEmpty(J_F(this->clickEnds))))));
}


// throws Exception
void GDInstructionState_updateSwitch(GDInstructionState* this, GDGameLayer* layer, bool initial) {
        bool value = J_X(J_X(((bool) java_unbox_int64(J_X(Map_getOrDefault(J_F(this->switches), layer, initial))))));
        J_S(WeakHashMap_put(J_F(this->previousSwitches), layer, value));
        if (J_X(!J_X(WeakHashMap_containsKey(J_F(this->switches), layer)))) {
            J_S(((typeof(&GDInstructionState_setSwitch)) java_virtual_method(this, "setSwitch", "setSwitch(GDGameLayer|boolean|)", (void*) &GDInstructionState_setSwitch))(this, layer, value));
        }
        if (J_X(((typeof(&GDInstructionState_clicked)) java_virtual_method(this, "clicked", "clicked(GDGameLayer|)", (void*) &GDInstructionState_clicked))(this, layer))) {
            J_S(((typeof(&GDInstructionState_setSwitch)) java_virtual_method(this, "setSwitch", "setSwitch(GDGameLayer|boolean|)", (void*) &GDInstructionState_setSwitch))(this, layer, ((bool) ((bool) (!value)))));
        }
}


// throws Exception
void GDInstructionState_setSwitch(GDInstructionState* this, GDGameLayer* layer, bool checked) {
        J_S(WeakHashMap_put(J_F(this->switches), layer, checked));
        if (J_X(({ void* c23_receiver = (void*) (J_F(layer->gdObject)); ((typeof(&GDObject_setAnimation)) java_virtual_method(c23_receiver, "setAnimation", "setAnimation(String|)", (void*) &GDObject_setAnimation))(c23_receiver, J_X(({ void* c23_receiver = (void*) (J_F(layer->gdObject)); ((typeof(&GDObject_getAnimationFromIndex)) java_virtual_method(c23_receiver, "getAnimationFromIndex", "getAnimationFromIndex(int|)", (void*) &GDObject_getAnimationFromIndex))(c23_receiver, (checked ? 1 : 0)); }))); }))) {
            J_S(({ void* c23_receiver = (void*) (layer); ((typeof(&GDGameLayer_resetAnimation)) java_virtual_method(c23_receiver, "resetAnimation", "resetAnimation()", (void*) &GDGameLayer_resetAnimation))(c23_receiver); }));
        }
}


bool GDInstructionState_checked(GDInstructionState* this, GDGameLayer* layer) {
        return J_X(J_X(((bool) java_unbox_int64_nullable(J_X(Map_getOrDefault(J_F(this->switches), layer, false))))));
}


bool GDInstructionState_justSwitched(GDInstructionState* this, GDGameLayer* layer, bool value) {
        return J_X(J_X(J_X(J_X(((typeof(&GDInstructionState_checked)) java_virtual_method(this, "checked", "checked(GDGameLayer|)", (void*) &GDInstructionState_checked))(this, layer)) == value) && J_X(J_X(((bool) java_unbox_int64_nullable(J_X(Map_getOrDefault(J_F(this->previousSwitches), layer, false))))) != value)));
}


void GDInstructionState_registerTouchStick(GDInstructionState* this, int32_t player, const char* identifier, BasicArrayList* layers) {
        J_S(HashMap_put(J_F(this->touchSticks), J_X(java_concat(J_X(java_concat(java_string_of(player), ":")), identifier)), layers));
}


double GDInstructionState_touchStick(GDInstructionState* this, int32_t player, const char* identifier, bool angle) {
        J_VAR(BasicArrayList*, layers, J_X(HashMap_get(J_F(this->touchSticks), J_X(java_concat(J_X(java_concat(java_string_of(player), ":")), identifier)))));
        if (J_X(layers == nullptr || J_X(J_X(({ void* c23_receiver = (void*) (layers); ((typeof(&BasicArrayList_size)) java_virtual_method(c23_receiver, "size", "size()", (void*) &BasicArrayList_size))(c23_receiver); })) == 0))) {
            return 0.0;
        }
        for (int32_t index = 0; J_X(index < J_X(({ void* c23_receiver = (void*) (layers); ((typeof(&BasicArrayList_size)) java_virtual_method(c23_receiver, "size", "size()", (void*) &BasicArrayList_size))(c23_receiver); }))); index++) {
            J_VAR(GDGameLayer*, layer, J_X(((GDGameLayer*) J_X(({ void* c23_receiver = (void*) (layers); ((typeof(&BasicArrayList_get)) java_virtual_method(c23_receiver, "get", "get(int|)", (void*) &BasicArrayList_get))(c23_receiver, index); })))));
            if (J_X(J_X(GDInstructionState_stickPosition(this, layer)) != J_F(this->idlePoint))) {
                return J_X(J_X(((typeof(&GDInstructionState_joystick)) java_virtual_method(this, "joystick", "joystick(GDGameLayer|boolean|)", (void*) &GDInstructionState_joystick))(this, layer, angle)));
            }
        }
        return J_X(J_X((angle ? J_X(((typeof(&GDInstructionState_joystick)) java_virtual_method(this, "joystick", "joystick(GDGameLayer|boolean|)", (void*) &GDInstructionState_joystick))(this, J_X(((GDGameLayer*) J_X(({ void* c23_receiver = (void*) (layers); ((typeof(&BasicArrayList_get)) java_virtual_method(c23_receiver, "get", "get(int|)", (void*) &BasicArrayList_get))(c23_receiver, 0); })))), true)) : 0)));
}


static GPoint* GDInstructionState_stickPosition(GDInstructionState* this, GDGameLayer* layer) {
        {
            J_VAR(void*, java_iterable_7, (void*) (J_X(HashMap_keySet(J_F(this->pressedPoints)))));
            J_VAR(void*, java_iterator_7, java_is_array(java_iterable_7) ? nullptr : java_iterator_of(java_iterable_7));
            const int32_t java_length_7 = java_iterator_7 == nullptr ? java_array_length(java_iterable_7) : 0;
            for (int32_t java_index_7 = 0; java_iterator_7 == nullptr ? java_index_7 < java_length_7 : java_iterator_hasNext(java_iterator_7); java_index_7++) {
                int32_t id = J_X(java_iterator_7 == nullptr ? J_F(((int32_t*) java_iterable_7)[java_index_7]) : (int32_t) java_unbox_int64_nullable(java_iterator_next(java_iterator_7)));
            if (J_X(J_X(({ auto jo1 = J_X(layer); GDInstructionState_inside(this, jo1, J_X(HashMap_get(J_F(this->pressedPoints), JAVA_BOX(id)))); })) && J_X(HashMap_containsKey(J_F(this->touchPoints), JAVA_BOX(id))))) {
                return J_X(J_X(HashMap_get(J_F(this->touchPoints), JAVA_BOX(id))));
            }
            }
        }
        return J_X(J_F(this->idlePoint));
}


double GDInstructionState_joystick(GDInstructionState* this, GDGameLayer* layer, bool angle) {
        J_VAR(GPoint*, point, J_X(GDInstructionState_stickPosition(this, layer)));
        if (J_X(point == J_F(this->idlePoint))) {
            return J_X(J_X((angle ? J_X(((double) java_unbox_double_nullable(J_X(HashMap_getOrDefault(J_F(this->stickAngles), layer, 0.0))))) : 0)));
        }
        double x = J_X(((double) (J_X(({ auto jo1 = J_X(J_X(({ void* c23_receiver = (void*) (point); ((typeof(&GPoint_getX)) java_virtual_method(c23_receiver, "getX", "getX()", (void*) &GPoint_getX))(c23_receiver); }))); jo1 - J_X(({ void* c23_receiver = (void*) (J_F(layer->gdObject)); ((typeof(&GDObject_CenterX)) java_virtual_method(c23_receiver, "CenterX", "CenterX()", (void*) &GDObject_CenterX))(c23_receiver); })); })))));
        double y = J_X(((double) (J_X(({ auto jo2 = J_X(J_X(({ void* c23_receiver = (void*) (point); ((typeof(&GPoint_getY)) java_virtual_method(c23_receiver, "getY", "getY()", (void*) &GPoint_getY))(c23_receiver); }))); jo2 - J_X(({ void* c23_receiver = (void*) (J_F(layer->gdObject)); ((typeof(&GDObject_CenterY)) java_virtual_method(c23_receiver, "CenterY", "CenterY()", (void*) &GDObject_CenterY))(c23_receiver); })); })))));
        double radius = J_X(J_X(JAVA_MAX(1, J_X(J_X(JAVA_MIN(J_L(J_F(layer->gdObject)->width), J_L(J_F(layer->gdObject)->height))) * 0.5))));
        if (x != 0.0 || y != 0.0) {
            J_S(HashMap_put(J_F(this->stickAngles), layer, J_X(((J_X(atan2(y, x))) * 180.0 / 3.14159265358979323846))));
        }
        return J_X(J_X((angle ? J_X(((double) java_unbox_double_nullable(J_X(HashMap_getOrDefault(J_F(this->stickAngles), layer, 0.0))))) : J_X(JAVA_MIN(1, J_X(J_X(hypot(x, y)) / radius))))));
}


// throws Exception
void GDInstructionState_activateJoystick(GDInstructionState* this, GDGameLayer* layer, GDExtensionObjectList* pad) {
        if (J_X(!J_X(HashMap_containsKey(J_F(this->joystickPads), layer)))) {
            J_S(({ auto jo1 = J_X(layer); HashMap_put(J_F(this->joystickPads), jo1, J_X(({ auto jo2 = J_X(J_X(({ void* c23_receiver = (void*) (layer); ((typeof(&AllBinaryLayer_getXP)) java_virtual_method(c23_receiver, "getXP", "getXP()", (void*) &AllBinaryLayer_getXP))(c23_receiver); }))); auto jo3 = J_X(J_X(({ void* c23_receiver = (void*) (layer); ((typeof(&AllBinaryLayer_getYP)) java_virtual_method(c23_receiver, "getYP", "getYP()", (void*) &AllBinaryLayer_getYP))(c23_receiver); }))); ({ void* c23_receiver = (void*) (pad); ((typeof(&GDExtensionObjectList_create)) java_virtual_method(c23_receiver, "create", "create(GDInstructionState|int|int|String|)", (void*) &GDExtensionObjectList_create))(c23_receiver, this, jo2, jo3, J_L(J_F(layer->gdObject)->gdLayerName)); }); }))); }));
        }
        J_VAR(GDGameLayer*, handle, J_X(HashMap_get(J_F(this->joystickPads), layer)));
        double radians = J_X(J_X(((J_X(((typeof(&GDInstructionState_joystick)) java_virtual_method(this, "joystick", "joystick(GDGameLayer|boolean|)", (void*) &GDInstructionState_joystick))(this, layer, true))) * 3.14159265358979323846 / 180.0)));
        double distance = J_X(J_X(J_X(({ auto jo4 = J_X(J_X(((typeof(&GDInstructionState_joystick)) java_virtual_method(this, "joystick", "joystick(GDGameLayer|boolean|)", (void*) &GDInstructionState_joystick))(this, layer, false))); jo4 * J_X(JAVA_MIN(J_L(J_F(layer->gdObject)->width), J_L(J_F(layer->gdObject)->height))); })) * 0.5));
        int32_t x = J_X(J_X(J_X(J_X(({ void* c23_receiver = (void*) (J_F(layer->gdObject)); ((typeof(&GDObject_CenterX)) java_virtual_method(c23_receiver, "CenterX", "CenterX()", (void*) &GDObject_CenterX))(c23_receiver); })) - J_X(J_L(J_F(handle->gdObject)->width) / 2)) + J_X(JAVA_TO_INT32(J_X(JAVA_ROUND(J_X(distance * J_X(cos(radians)))))))));
        int32_t y = J_X(J_X(J_X(J_X(({ void* c23_receiver = (void*) (J_F(layer->gdObject)); ((typeof(&GDObject_CenterY)) java_virtual_method(c23_receiver, "CenterY", "CenterY()", (void*) &GDObject_CenterY))(c23_receiver); })) - J_X(J_L(J_F(handle->gdObject)->height) / 2)) + J_X(JAVA_TO_INT32(J_X(JAVA_ROUND(J_X(distance * J_X(sin(radians)))))))));
        J_S(({ auto jo5 = J_X(x); auto jo6 = J_X(y); ({ void* c23_receiver = (void*) (handle); ((typeof(&GDGameLayer_setPosition)) java_virtual_method(c23_receiver, "setPosition", "setPosition(int|int|int|)", (void*) &GDGameLayer_setPosition))(c23_receiver, jo5, jo6, J_X(J_X(({ void* c23_receiver = (void*) (layer); ((typeof(&AllBinaryLayer_getZP)) java_virtual_method(c23_receiver, "getZP", "getZP()", (void*) &AllBinaryLayer_getZP))(c23_receiver); })) + 1)); }); }));
        J_S(({ void* c23_receiver = (void*) (handle); ((typeof(&GDGameLayer_updateGDObject)) java_virtual_method(c23_receiver, "updateGDObject", "updateGDObject(long|)", (void*) &GDGameLayer_updateGDObject))(c23_receiver, 0); }));
}


int32_t GDInstructionState_pressingX(GDInstructionState* this, GDGameLayer* layer) {
        {
            J_VAR(void*, java_iterable_7, (void*) (J_X(HashMap_keySet(J_F(this->pressedPoints)))));
            J_VAR(void*, java_iterator_7, java_is_array(java_iterable_7) ? nullptr : java_iterator_of(java_iterable_7));
            const int32_t java_length_7 = java_iterator_7 == nullptr ? java_array_length(java_iterable_7) : 0;
            for (int32_t java_index_7 = 0; java_iterator_7 == nullptr ? java_index_7 < java_length_7 : java_iterator_hasNext(java_iterator_7); java_index_7++) {
                int32_t id = J_X(java_iterator_7 == nullptr ? J_F(((int32_t*) java_iterable_7)[java_index_7]) : (int32_t) java_unbox_int64_nullable(java_iterator_next(java_iterator_7)));
            if (J_X(J_X(({ auto jo1 = J_X(layer); GDInstructionState_inside(this, jo1, J_X(HashMap_get(J_F(this->pressedPoints), JAVA_BOX(id)))); })) && J_X(HashMap_containsKey(J_F(this->touchPoints), JAVA_BOX(id))))) {
                J_VAR(GPoint*, point, J_X(HashMap_get(J_F(this->touchPoints), JAVA_BOX(id))));
                return J_X(J_X(({ auto jo2 = J_X(layer); auto jo3 = J_X(J_X(({ void* c23_receiver = (void*) (point); ((typeof(&GPoint_getX)) java_virtual_method(c23_receiver, "getX", "getX()", (void*) &GPoint_getX))(c23_receiver); }))); ({ void* c23_receiver = (void*) (jo2); ((typeof(&GDGameLayer_sliderCoordinate)) java_virtual_method(c23_receiver, "sliderCoordinate", "sliderCoordinate(int|int|boolean|)", (void*) &GDGameLayer_sliderCoordinate))(c23_receiver, jo3, J_X(({ void* c23_receiver = (void*) (point); ((typeof(&GPoint_getY)) java_virtual_method(c23_receiver, "getY", "getY()", (void*) &GPoint_getY))(c23_receiver); })), true); }); })));
            }
            }
        }
        return J_X(J_X(({ void* c23_receiver = (void*) (layer); ((typeof(&AllBinaryLayer_getXP)) java_virtual_method(c23_receiver, "getXP", "getXP()", (void*) &AllBinaryLayer_getXP))(c23_receiver); })));
}


bool GDInstructionState_pressedOutside(GDInstructionState* this, GDGameLayer* layer) {
        {
            J_VAR(void*, java_iterable_7, (void*) (J_X(HashMap_keySet(J_F(this->pressedPoints)))));
            J_VAR(void*, java_iterator_7, java_is_array(java_iterable_7) ? nullptr : java_iterator_of(java_iterable_7));
            const int32_t java_length_7 = java_iterator_7 == nullptr ? java_array_length(java_iterable_7) : 0;
            for (int32_t java_index_7 = 0; java_iterator_7 == nullptr ? java_index_7 < java_length_7 : java_iterator_hasNext(java_iterator_7); java_index_7++) {
                int32_t id = J_X(java_iterator_7 == nullptr ? J_F(((int32_t*) java_iterable_7)[java_index_7]) : (int32_t) java_unbox_int64_nullable(java_iterator_next(java_iterator_7)));
            if (J_X(J_X(J_X(({ auto jo1 = J_X(layer); GDInstructionState_inside(this, jo1, J_X(HashMap_get(J_F(this->pressedPoints), JAVA_BOX(id)))); })) && J_X(HashMap_containsKey(J_F(this->touchPoints), JAVA_BOX(id)))) && J_X(!J_X(({ auto jo2 = J_X(layer); GDInstructionState_inside(this, jo2, J_X(HashMap_get(J_F(this->touchPoints), JAVA_BOX(id)))); }))))) {
                return true;
            }
            }
        }
        return false;
}


bool GDInstructionState_pressing(GDInstructionState* this, GDGameLayer* layer) {
        {
            J_VAR(void*, java_iterable_7, (void*) (J_X(HashMap_keySet(J_F(this->pressedPoints)))));
            J_VAR(void*, java_iterator_7, java_is_array(java_iterable_7) ? nullptr : java_iterator_of(java_iterable_7));
            const int32_t java_length_7 = java_iterator_7 == nullptr ? java_array_length(java_iterable_7) : 0;
            for (int32_t java_index_7 = 0; java_iterator_7 == nullptr ? java_index_7 < java_length_7 : java_iterator_hasNext(java_iterator_7); java_index_7++) {
                int32_t id = J_X(java_iterator_7 == nullptr ? J_F(((int32_t*) java_iterable_7)[java_index_7]) : (int32_t) java_unbox_int64_nullable(java_iterator_next(java_iterator_7)));
            if (J_X(J_X(({ auto jo1 = J_X(layer); GDInstructionState_inside(this, jo1, J_X(HashMap_get(J_F(this->pressedPoints), JAVA_BOX(id)))); })) && J_X(({ auto jo2 = J_X(layer); GDInstructionState_inside(this, jo2, J_X(HashMap_get(J_F(this->touchPoints), JAVA_BOX(id)))); })))) {
                return true;
            }
            }
        }
        return false;
}


bool GDInstructionState_overPointer(GDInstructionState* this, GDGameLayer* layer, int32_t x, int32_t y) {
        {
            J_VAR(void*, java_iterable_7, (void*) (J_F(this->clickEnds)));
            J_VAR(void*, java_iterator_7, java_is_array(java_iterable_7) ? nullptr : java_iterator_of(java_iterable_7));
            const int32_t java_length_7 = java_iterator_7 == nullptr ? java_array_length(java_iterable_7) : 0;
            for (int32_t java_index_7 = 0; java_iterator_7 == nullptr ? java_index_7 < java_length_7 : java_iterator_hasNext(java_iterator_7); java_index_7++) {
                J_VAR(GPoint*, point, java_iterator_7 == nullptr ? J_F(((GPoint**) java_iterable_7)[java_index_7]) : (GPoint*) java_iterator_next(java_iterator_7));
            if (J_X(GDInstructionState_inside(this, layer, point))) {
                return true;
            }
            }
        }
        if (J_X(!J_X(ArrayList_isEmpty(J_F(this->clickEnds))))) {
            return false;
        }
        return J_X(J_X(((typeof(&GDInstructionState_hovered)) java_virtual_method(this, "hovered", "hovered(GDGameLayer|int|int|)", (void*) &GDInstructionState_hovered))(this, layer, x, y)));
}


bool GDInstructionState_hovered(GDInstructionState* this, GDGameLayer* layer, int32_t x, int32_t y) {
        if (J_X(!J_X(((typeof(&GDInstructionState_layerVisible)) java_virtual_method(this, "layerVisible", "layerVisible(String|)", (void*) &GDInstructionState_layerVisible))(this, J_L(J_F(layer->gdObject)->gdLayerName))))) {
            return false;
        }
        {
            J_VAR(void*, java_iterable_7, (void*) (J_X(HashMap_values(J_F(this->touchPoints)))));
            J_VAR(void*, java_iterator_7, java_is_array(java_iterable_7) ? nullptr : java_iterator_of(java_iterable_7));
            const int32_t java_length_7 = java_iterator_7 == nullptr ? java_array_length(java_iterable_7) : 0;
            for (int32_t java_index_7 = 0; java_iterator_7 == nullptr ? java_index_7 < java_length_7 : java_iterator_hasNext(java_iterator_7); java_index_7++) {
                J_VAR(GPoint*, point, java_iterator_7 == nullptr ? J_F(((GPoint**) java_iterable_7)[java_index_7]) : (GPoint*) java_iterator_next(java_iterator_7));
            if (J_X(GDInstructionState_inside(this, layer, point))) {
                return true;
            }
            }
        }
        if (J_X(({ void* c23_receiver = (void*) (layer); ((typeof(&GDGameLayer_hasPathOrigin)) java_virtual_method(c23_receiver, "hasPathOrigin", "hasPathOrigin()", (void*) &GDGameLayer_hasPathOrigin))(c23_receiver); }))) {
            return J_X(J_X(({ void* c23_receiver = (void*) (layer); ((typeof(&GDGameLayer_pathContains)) java_virtual_method(c23_receiver, "pathContains", "pathContains(int|int|)", (void*) &GDGameLayer_pathContains))(c23_receiver, x, y); })));
        }
        return J_X(J_X(({ auto jo1 = J_X(J_X(RectangleCollisionUtil_getInstance())); auto jo2 = J_X(J_X(({ void* c23_receiver = (void*) (layer); ((typeof(&AllBinaryLayer_getXP)) java_virtual_method(c23_receiver, "getXP", "getXP()", (void*) &AllBinaryLayer_getXP))(c23_receiver); }))); auto jo3 = J_X(J_X(({ void* c23_receiver = (void*) (layer); ((typeof(&GDGameLayer_hitTop)) java_virtual_method(c23_receiver, "hitTop", "hitTop()", (void*) &GDGameLayer_hitTop))(c23_receiver); }))); auto jo4 = J_X(J_X(({ void* c23_receiver = (void*) (layer); ((typeof(&AllBinaryLayer_getX2)) java_virtual_method(c23_receiver, "getX2", "getX2()", (void*) &AllBinaryLayer_getX2))(c23_receiver); }))); auto jo5 = J_X(J_X(({ void* c23_receiver = (void*) (layer); ((typeof(&GDGameLayer_hitBottom)) java_virtual_method(c23_receiver, "hitBottom", "hitBottom()", (void*) &GDGameLayer_hitBottom))(c23_receiver); }))); ({ void* c23_receiver = (void*) (jo1); ((typeof(&RectangleCollisionUtil_isInside)) java_virtual_method(c23_receiver, "isInside", "isInside(int|int|int|int|int|int|)", (void*) &RectangleCollisionUtil_isInside))(c23_receiver, jo2, jo3, jo4, jo5, x, y); }); })));
}


// throws Exception
int32_t GDInstructionState_clickedIndex(GDInstructionState* this, BasicArrayList* layers) {
        for (int32_t i = 0; J_X(i < J_X(({ void* c23_receiver = (void*) (layers); ((typeof(&BasicArrayList_size)) java_virtual_method(c23_receiver, "size", "size()", (void*) &BasicArrayList_size))(c23_receiver); }))); i++) {
            J_VAR(GDGameLayer*, layer, J_X(((GDGameLayer*) J_X(({ void* c23_receiver = (void*) (layers); ((typeof(&BasicArrayList_get)) java_virtual_method(c23_receiver, "get", "get(int|)", (void*) &BasicArrayList_get))(c23_receiver, i); })))));
            if (J_X(J_X(!J_X(({ void* c23_receiver = (void*) (layer); ((typeof(&GDGameLayer_isDestroyed)) java_virtual_method(c23_receiver, "isDestroyed", "isDestroyed()", (void*) &GDGameLayer_isDestroyed))(c23_receiver); }))) && J_X(((typeof(&GDInstructionState_clicked)) java_virtual_method(this, "clicked", "clicked(GDGameLayer|)", (void*) &GDInstructionState_clicked))(this, layer)))) {
                return i;
            }
        }
        return -1;
}


void GDInstructionState_updateInputFocus(GDInstructionState* this, GDGameLayer* layer) {
        if (J_X(!J_X(ArrayList_isEmpty(J_F(this->clickEnds))))) {
            int32_t last = J_X(J_X(J_X(ArrayList_size(J_F(this->clickEnds))) - 1));
            bool focused = J_X(J_X(J_X(J_X(J_X(({ void* c23_receiver = (void*) (layer); ((typeof(&AllBinaryLayer_isVisible)) java_virtual_method(c23_receiver, "isVisible", "isVisible()", (void*) &AllBinaryLayer_isVisible))(c23_receiver); })) && J_F(layer->sceneLayerVisible)) && J_X(({ auto jo1 = J_X(layer); GDInstructionState_inside(this, jo1, J_X(ArrayList_get(J_F(this->clickStarts), last))); }))) && J_X(({ auto jo2 = J_X(layer); GDInstructionState_inside(this, jo2, J_X(ArrayList_get(J_F(this->clickEnds), last))); }))));
            J_S(({ void* c23_receiver = (void*) (J_X(GDTextInputFocus_getInstance())); ((typeof(&GDTextInputFocus_click)) java_virtual_method(c23_receiver, "click", "click(GDGameLayer|boolean|)", (void*) &GDTextInputFocus_click))(c23_receiver, layer, focused); }));
            if (focused) {
                J_S(({ auto jo3 = J_X(J_X(GDTextInputFocus_getInstance())); auto jo4 = J_X(layer); ({ void* c23_receiver = (void*) (jo3); ((typeof(&GDTextInputFocus_press)) java_virtual_method(c23_receiver, "press", "press(GDGameLayer|int|)", (void*) &GDTextInputFocus_press))(c23_receiver, jo4, J_X(({ auto jo5 = J_X(J_X(JAVA_CALL_AS(int32_t, J_X(ArrayList_get(J_F(this->clickEnds), last)), "getX"))); jo5 - J_X(({ void* c23_receiver = (void*) (layer); ((typeof(&AllBinaryLayer_getXP)) java_virtual_method(c23_receiver, "getXP", "getXP()", (void*) &AllBinaryLayer_getXP))(c23_receiver); })); }))); }); }));
            }
        }
}


static bool GDInstructionState_insideChoice(GDGameLayer* layer, GPoint* point, int32_t* bounds, int32_t start) {
    GDInstructionState_staticInit();
        int32_t x = J_X(J_X(({ auto jo1 = J_X((J_X(({ auto jo2 = J_X(J_X(({ void* c23_receiver = (void*) (point); ((typeof(&GPoint_getX)) java_virtual_method(c23_receiver, "getX", "getX()", (void*) &GPoint_getX))(c23_receiver); }))); jo2 - J_X(({ void* c23_receiver = (void*) (layer); ((typeof(&AllBinaryLayer_getXP)) java_virtual_method(c23_receiver, "getXP", "getXP()", (void*) &AllBinaryLayer_getXP))(c23_receiver); })); })))); jo1 * J_F((*JAVA_AT(bounds, 0))); })));
        int32_t y = J_X(J_X(({ auto jo3 = J_X((J_X(({ auto jo4 = J_X(J_X(({ void* c23_receiver = (void*) (point); ((typeof(&GPoint_getY)) java_virtual_method(c23_receiver, "getY", "getY()", (void*) &GPoint_getY))(c23_receiver); }))); jo4 - J_X(({ void* c23_receiver = (void*) (layer); ((typeof(&AllBinaryLayer_getYP)) java_virtual_method(c23_receiver, "getYP", "getYP()", (void*) &AllBinaryLayer_getYP))(c23_receiver); })); })))); jo3 * J_F((*JAVA_AT(bounds, 1))); })));
        int32_t width = J_X(J_L(J_F(layer->gdObject)->width));
        int32_t height = J_X(J_L(J_F(layer->gdObject)->height));
        return J_X(J_X(J_X(J_X(J_X(x >= J_X(J_F((*JAVA_AT(bounds, start))) * width)) && J_X(x < J_X((J_X(J_F((*JAVA_AT(bounds, start))) + J_F((*JAVA_AT(bounds, start + 2))))) * width))) && J_X(y >= J_X(J_F((*JAVA_AT(bounds, start + 1))) * height))) && J_X(y < J_X((J_X(J_F((*JAVA_AT(bounds, start + 1))) + J_F((*JAVA_AT(bounds, start + 3))))) * height))));
}


int32_t GDInstructionState_dialogCoordinate(GDInstructionState* this, GDGameLayer* layer, bool horizontal) {
        if (J_X(ArrayList_isEmpty(J_F(this->clickEnds)))) {
            return -1;
        }
        int32_t index = J_X(J_X(J_X(ArrayList_size(J_F(this->clickEnds))) - 1));
        J_VAR(GPoint*, start, J_X(ArrayList_get(J_F(this->clickStarts), index)));
        if (J_X(J_X(J_X(J_X(({ auto jo1 = J_X(J_X(({ void* c23_receiver = (void*) (start); ((typeof(&GPoint_getX)) java_virtual_method(c23_receiver, "getX", "getX()", (void*) &GPoint_getX))(c23_receiver); }))); (bool) (jo1 < J_X(({ void* c23_receiver = (void*) (layer); ((typeof(&AllBinaryLayer_getXP)) java_virtual_method(c23_receiver, "getXP", "getXP()", (void*) &AllBinaryLayer_getXP))(c23_receiver); }))); })) || J_X(({ auto jo2 = J_X(J_X(({ void* c23_receiver = (void*) (start); ((typeof(&GPoint_getX)) java_virtual_method(c23_receiver, "getX", "getX()", (void*) &GPoint_getX))(c23_receiver); }))); (bool) (jo2 >= J_X(({ void* c23_receiver = (void*) (layer); ((typeof(&AllBinaryLayer_getX2)) java_virtual_method(c23_receiver, "getX2", "getX2()", (void*) &AllBinaryLayer_getX2))(c23_receiver); }))); }))) || J_X(({ auto jo3 = J_X(J_X(({ void* c23_receiver = (void*) (start); ((typeof(&GPoint_getY)) java_virtual_method(c23_receiver, "getY", "getY()", (void*) &GPoint_getY))(c23_receiver); }))); (bool) (jo3 < J_X(({ void* c23_receiver = (void*) (layer); ((typeof(&AllBinaryLayer_getYP)) java_virtual_method(c23_receiver, "getYP", "getYP()", (void*) &AllBinaryLayer_getYP))(c23_receiver); }))); }))) || J_X(({ auto jo4 = J_X(J_X(({ void* c23_receiver = (void*) (start); ((typeof(&GPoint_getY)) java_virtual_method(c23_receiver, "getY", "getY()", (void*) &GPoint_getY))(c23_receiver); }))); (bool) (jo4 >= J_X(({ void* c23_receiver = (void*) (layer); ((typeof(&AllBinaryLayer_getY2)) java_virtual_method(c23_receiver, "getY2", "getY2()", (void*) &AllBinaryLayer_getY2))(c23_receiver); }))); })))) {
            return -1;
        }
        J_VAR(GPoint*, end, J_X(ArrayList_get(J_F(this->clickEnds), index)));
        return J_X(J_X((horizontal ? J_X(({ auto jo6 = J_X(J_X(({ void* c23_receiver = (void*) (end); ((typeof(&GPoint_getX)) java_virtual_method(c23_receiver, "getX", "getX()", (void*) &GPoint_getX))(c23_receiver); }))); jo6 - J_X(({ void* c23_receiver = (void*) (layer); ((typeof(&AllBinaryLayer_getXP)) java_virtual_method(c23_receiver, "getXP", "getXP()", (void*) &AllBinaryLayer_getXP))(c23_receiver); })); })) : J_X(({ auto jo5 = J_X(J_X(({ void* c23_receiver = (void*) (end); ((typeof(&GPoint_getY)) java_virtual_method(c23_receiver, "getY", "getY()", (void*) &GPoint_getY))(c23_receiver); }))); jo5 - J_X(({ void* c23_receiver = (void*) (layer); ((typeof(&AllBinaryLayer_getYP)) java_virtual_method(c23_receiver, "getYP", "getYP()", (void*) &AllBinaryLayer_getYP))(c23_receiver); })); })))));
}


int32_t GDInstructionState_titleHit(GDInstructionState* this, GDGameLayer* layer, int32_t* bounds) {
        if (J_X(!J_X(((typeof(&GDInstructionState_layerVisible)) java_virtual_method(this, "layerVisible", "layerVisible(String|)", (void*) &GDInstructionState_layerVisible))(this, J_L(J_F(layer->gdObject)->gdLayerName))))) {
            return -1;
        }
        for (int32_t i = 0; J_X(i < J_X(ArrayList_size(J_F(this->clickEnds)))); i++) {
            for (int32_t start = 2; J_X(start + 3 < J_X(java_array_length(bounds))); start += 4) {
                if (J_X(J_X(({ auto jo1 = J_X(layer); auto jo2 = J_X(J_X(ArrayList_get(J_F(this->clickStarts), i))); GDInstructionState_insideChoice(jo1, jo2, bounds, start); })) && J_X(({ auto jo3 = J_X(layer); auto jo4 = J_X(J_X(ArrayList_get(J_F(this->clickEnds), i))); GDInstructionState_insideChoice(jo3, jo4, bounds, start); })))) {
                    return (start - 2) / 4;
                }
            }
        }
        return -1;
}


bool GDInstructionState_choiceClicked(GDInstructionState* this, GDGameLayer* layer, int32_t* bounds) {
        if (J_X(!J_X(((typeof(&GDInstructionState_layerVisible)) java_virtual_method(this, "layerVisible", "layerVisible(String|)", (void*) &GDInstructionState_layerVisible))(this, J_L(J_F(layer->gdObject)->gdLayerName))))) {
            return false;
        }
        for (int32_t i = 0; J_X(i < J_X(ArrayList_size(J_F(this->clickEnds)))); i++) {
            for (int32_t start = 2; J_X(start + 3 < J_X(java_array_length(bounds))); start += 4) {
                if (J_X(J_X(({ auto jo1 = J_X(layer); auto jo2 = J_X(J_X(ArrayList_get(J_F(this->clickStarts), i))); GDInstructionState_insideChoice(jo1, jo2, bounds, start); })) && J_X(({ auto jo3 = J_X(layer); auto jo4 = J_X(J_X(ArrayList_get(J_F(this->clickEnds), i))); GDInstructionState_insideChoice(jo3, jo4, bounds, start); })))) {
                    return true;
                }
            }
        }
        return false;
}


bool GDInstructionState_hasDialogueClick(GDInstructionState* this) {
        return J_X(J_X(!J_X(ArrayList_isEmpty(J_F(this->clickEnds)))));
}


bool GDInstructionState_clicked(GDInstructionState* this, GDGameLayer* layer) {
        for (int32_t i = 0; J_X(i < J_X(ArrayList_size(J_F(this->clickEnds)))); i++) {
            if (J_X(J_X(({ auto jo1 = J_X(layer); GDInstructionState_inside(this, jo1, J_X(ArrayList_get(J_F(this->clickStarts), i))); })) && J_X(({ auto jo2 = J_X(layer); GDInstructionState_inside(this, jo2, J_X(ArrayList_get(J_F(this->clickEnds), i))); })))) {
                J_S(J_SET(this->clickedObject, J_L(J_F(layer->gdObject)->name)));
                return true;
            }
        }
        return false;
}


static int32_t GDInstructionState_groupCoordinate(GDInstructionState* this, GDGameLayer* layer, int32_t pixel, bool horizontal) {
        J_VAR(const char*, name, J_L(J_F(layer->gdObject)->gdLayerName));
        if (J_X(J_X(!J_F(this->groupCamera)) || J_X(!J_X(HashMap_containsKey(J_F(this->followedViews), name))))) {
            return pixel;
        }
        J_VAR(GDUtil*, util, J_X(GDUtil_getInstance()));
        int32_t center = J_X(J_X((J_X((horizontal ? J_X(({ void* c23_receiver = (void*) (util); ((typeof(&GDUtil_SceneWindowWidth)) java_virtual_method(c23_receiver, "SceneWindowWidth", "SceneWindowWidth()", (void*) &GDUtil_SceneWindowWidth))(c23_receiver); })) : J_X(({ void* c23_receiver = (void*) (util); ((typeof(&GDUtil_SceneWindowHeight)) java_virtual_method(c23_receiver, "SceneWindowHeight", "SceneWindowHeight()", (void*) &GDUtil_SceneWindowHeight))(c23_receiver); }))))) / 2));
        return J_X(J_X(({ auto jo1 = J_X(J_X(J_X(((typeof(&GDInstructionState_projectedOrigin)) java_virtual_method(this, "projectedOrigin", "projectedOrigin(String|boolean|)", (void*) &GDInstructionState_projectedOrigin))(this, name, horizontal)) + center)); jo1 + J_X(JAVA_TO_INT32(J_X(JAVA_ROUND(J_X(((double) (pixel - center)) / J_X(((typeof(&GDInstructionState_cameraZoom)) java_virtual_method(this, "cameraZoom", "cameraZoom(String|)", (void*) &GDInstructionState_cameraZoom))(this, name))))))); })));
}


// throws Exception
bool GDInstructionState_overNamedObjects(GDInstructionState* this, GDSceneGlobals* scene, GDGlobals* game, const char* name, GPoint* point) {
        J_VAR(ArrayList*, members, J_X(ArrayList_new()));
        J_S(({ void* c23_receiver = (void*) (J_F(this->variables)); ((typeof(&GDInstructionVariables_collect)) java_virtual_method(c23_receiver, "collect", "collect(Any|String|ArrayList|)", (void*) &GDInstructionVariables_collect))(c23_receiver, scene, name, members); }));
        if (J_X(ArrayList_isEmpty(members))) {
            J_S(({ void* c23_receiver = (void*) (J_F(this->variables)); ((typeof(&GDInstructionVariables_collect)) java_virtual_method(c23_receiver, "collect", "collect(Any|String|ArrayList|)", (void*) &GDInstructionVariables_collect))(c23_receiver, game, name, members); }));
        }
        {
            J_VAR(void*, java_iterable_7, (void*) (members));
            J_VAR(void*, java_iterator_7, java_is_array(java_iterable_7) ? nullptr : java_iterator_of(java_iterable_7));
            const int32_t java_length_7 = java_iterator_7 == nullptr ? java_array_length(java_iterable_7) : 0;
            for (int32_t java_index_7 = 0; java_iterator_7 == nullptr ? java_index_7 < java_length_7 : java_iterator_hasNext(java_iterator_7); java_index_7++) {
                J_VAR(GDGameLayer*, item, java_iterator_7 == nullptr ? J_F(((GDGameLayer**) java_iterable_7)[java_index_7]) : (GDGameLayer*) java_iterator_next(java_iterator_7));
            if (J_X(J_X(J_X(({ void* c23_receiver = (void*) (item); ((typeof(&GDGameLayer_isDestroyed)) java_virtual_method(c23_receiver, "isDestroyed", "isDestroyed()", (void*) &GDGameLayer_isDestroyed))(c23_receiver); })) || J_X(!J_X(({ void* c23_receiver = (void*) (item); ((typeof(&AllBinaryLayer_isVisible)) java_virtual_method(c23_receiver, "isVisible", "isVisible()", (void*) &AllBinaryLayer_isVisible))(c23_receiver); })))) || J_X(!J_X(((typeof(&GDInstructionState_layerVisible)) java_virtual_method(this, "layerVisible", "layerVisible(String|)", (void*) &GDInstructionState_layerVisible))(this, J_L(J_F(item->gdObject)->gdLayerName)))))) {
                continue;
            }
            int32_t x = J_X(J_X(GDInstructionState_groupCoordinate(this, item, J_X(({ void* c23_receiver = (void*) (point); ((typeof(&GPoint_getX)) java_virtual_method(c23_receiver, "getX", "getX()", (void*) &GPoint_getX))(c23_receiver); })), true)));
            int32_t y = J_X(J_X(GDInstructionState_groupCoordinate(this, item, J_X(({ void* c23_receiver = (void*) (point); ((typeof(&GPoint_getY)) java_virtual_method(c23_receiver, "getY", "getY()", (void*) &GPoint_getY))(c23_receiver); })), false)));
            if (J_X(J_F(item->viewControl) != J_LS(GDViewControl_staticInit(), GDViewControl_EMPTY))) {
                if (J_X(({ auto jo5 = J_X(J_F(item->viewControl)); auto jo6 = J_X(J_X(({ auto jo7 = J_X(x); jo7 - J_X(({ void* c23_receiver = (void*) (item); ((typeof(&AllBinaryLayer_getXP)) java_virtual_method(c23_receiver, "getXP", "getXP()", (void*) &AllBinaryLayer_getXP))(c23_receiver); })); }))); ({ void* c23_receiver = (void*) (jo5); ((typeof(&GDViewControl_contains)) java_virtual_method(c23_receiver, "contains", "contains(int|int|)", (void*) &GDViewControl_contains))(c23_receiver, jo6, J_X(({ auto jo8 = J_X(y); jo8 - J_X(({ void* c23_receiver = (void*) (item); ((typeof(&AllBinaryLayer_getYP)) java_virtual_method(c23_receiver, "getYP", "getYP()", (void*) &AllBinaryLayer_getYP))(c23_receiver); })); }))); }); }))) {
                    return true;
                }
            } else if (J_X(J_X(J_X(J_X(({ auto jo1 = J_X(x); (bool) (jo1 >= J_X(({ void* c23_receiver = (void*) (item); ((typeof(&AllBinaryLayer_getXP)) java_virtual_method(c23_receiver, "getXP", "getXP()", (void*) &AllBinaryLayer_getXP))(c23_receiver); }))); })) && J_X(({ auto jo2 = J_X(x); (bool) (jo2 < J_X(({ void* c23_receiver = (void*) (item); ((typeof(&AllBinaryLayer_getX2)) java_virtual_method(c23_receiver, "getX2", "getX2()", (void*) &AllBinaryLayer_getX2))(c23_receiver); }))); }))) && J_X(({ auto jo3 = J_X(y); (bool) (jo3 >= J_X(({ void* c23_receiver = (void*) (item); ((typeof(&AllBinaryLayer_getYP)) java_virtual_method(c23_receiver, "getYP", "getYP()", (void*) &AllBinaryLayer_getYP))(c23_receiver); }))); }))) && J_X(({ auto jo4 = J_X(y); (bool) (jo4 < J_X(({ void* c23_receiver = (void*) (item); ((typeof(&AllBinaryLayer_getY2)) java_virtual_method(c23_receiver, "getY2", "getY2()", (void*) &AllBinaryLayer_getY2))(c23_receiver); }))); })))) {
                return true;
            }
            }
        }
        return false;
}


bool GDInstructionState_usesGroupCamera(GDInstructionState* this, const char* layer) {
        return J_X(J_X(J_F(this->groupCamera) && J_X(HashMap_containsKey(J_F(this->followedViews), layer))));
}


bool GDInstructionState_dragCancelled(GDInstructionState* this, GDGameLayer* layer) {
        return J_X(J_X(HashSet_contains(J_F(this->cancelledDrags), layer)));
}


// throws Exception
void GDInstructionState_cancelDrag(GDInstructionState* this, GDGameLayer* layer, int64_t duration, const char* easing) {
        J_VAR(GDInstructionState_DragOrigin*, origin, J_X(WeakHashMap_get(J_F(this->dragOrigins), layer)));
        if (J_X(J_X(J_X(J_X(origin == nullptr || J_X(J_F(origin->anyType) != J_F(layer->gdObject))) || J_X(({ void* c23_receiver = (void*) (layer); ((typeof(&GDGameLayer_isDestroyed)) java_virtual_method(c23_receiver, "isDestroyed", "isDestroyed()", (void*) &GDGameLayer_isDestroyed))(c23_receiver); }))) || J_X(((typeof(&GDInstructionState_dragging)) java_virtual_method(this, "dragging", "dragging(GDGameLayer|String|)", (void*) &GDInstructionState_dragging))(this, layer, J_F(origin->behavior)))) || J_X(HashMap_containsKey(J_F(this->dragReturns), layer)))) {
            return;
        }
        J_S(({ void* c23_receiver = (void*) (J_F(this->tweens)); ((typeof(&GDPositionTweens_startPosition)) java_virtual_method(c23_receiver, "startPosition", "startPosition(GDGameLayer|String|double|double|String|long|long|boolean|)", (void*) &GDPositionTweens_startPosition))(c23_receiver, layer, J_F(GDInstructionState_RETURN_TWEEN), J_F(origin->x), J_F(origin->y), easing, J_X(((typeof(&GDInstructionState_sceneTime)) java_virtual_method(this, "sceneTime", "sceneTime()", (void*) &GDInstructionState_sceneTime))(this)), J_X(JAVA_MAX(0, duration)), false); }));
        J_S(((typeof(&GDInstructionState_enableBehavior)) java_virtual_method(this, "enableBehavior", "enableBehavior(GDGameLayer|String|boolean|)", (void*) &GDInstructionState_enableBehavior))(this, layer, J_F(origin->behavior), false));
        J_S(HashMap_put(J_F(this->dragReturns), layer, origin));
        J_S(WeakHashMap_remove(J_F(this->dragOrigins), layer));
}


// throws Exception
static void GDInstructionState_finishDragReturns(GDInstructionState* this) {
        if (J_X(HashMap_isEmpty(J_F(this->dragReturns)))) {
            return;
        }
        J_VAR(Iterator*, layers, J_X(Set_iterator(J_X(HashMap_keySet(J_F(this->dragReturns))))));
        while (J_X(Iterator_hasNext(layers))) {
            J_VAR(GDGameLayer*, layer, J_X(Iterator_next(layers)));
            J_VAR(GDInstructionState_DragOrigin*, origin, J_X(HashMap_get(J_F(this->dragReturns), layer)));
            if (J_X(J_X(({ void* c23_receiver = (void*) (layer); ((typeof(&GDGameLayer_isDestroyed)) java_virtual_method(c23_receiver, "isDestroyed", "isDestroyed()", (void*) &GDGameLayer_isDestroyed))(c23_receiver); })) || J_X(J_F(layer->gdObject) != J_F(origin->anyType)))) {
                J_S(Iterator_remove(layers));
            } else if (J_X(({ void* c23_receiver = (void*) (J_F(this->tweens)); ((typeof(&GDPositionTweens_finished)) java_virtual_method(c23_receiver, "finished", "finished(GDGameLayer|String|)", (void*) &GDPositionTweens_finished))(c23_receiver, layer, J_F(GDInstructionState_RETURN_TWEEN)); }))) {
                J_S(((typeof(&GDInstructionState_enableBehavior)) java_virtual_method(this, "enableBehavior", "enableBehavior(GDGameLayer|String|boolean|)", (void*) &GDInstructionState_enableBehavior))(this, layer, J_F(origin->behavior), true));
                J_S(HashSet_add(J_F(this->cancelledDrags), layer));
                J_S(Iterator_remove(layers));
            }
        }
}


bool GDInstructionState_dragging(GDInstructionState* this, GDGameLayer* layer, const char* behavior) {
        {
            J_VAR(void*, java_iterable_7, (void*) (J_X(HashMap_values(J_F(this->drags)))));
            J_VAR(void*, java_iterator_7, java_is_array(java_iterable_7) ? nullptr : java_iterator_of(java_iterable_7));
            const int32_t java_length_7 = java_iterator_7 == nullptr ? java_array_length(java_iterable_7) : 0;
            for (int32_t java_index_7 = 0; java_iterator_7 == nullptr ? java_index_7 < java_length_7 : java_iterator_hasNext(java_iterator_7); java_index_7++) {
                J_VAR(GDInstructionState_Drag*, drag, java_iterator_7 == nullptr ? J_F(((GDInstructionState_Drag**) java_iterable_7)[java_index_7]) : (GDInstructionState_Drag*) java_iterator_next(java_iterator_7));
            if (J_X(J_X(J_F(drag->layer) == layer) && J_X(java_string_equals(behavior, J_F(drag->behavior))))) {
                return true;
            }
            }
        }
        return false;
}


bool GDInstructionState_dropped(GDInstructionState* this, GDGameLayer* layer) {
        return J_X(J_X(HashSet_contains(J_F(this->dropped), layer)));
}


// throws Exception
void GDInstructionState_beginDrag(GDInstructionState* this, int32_t id, BasicArrayList* candidates, const char* behavior, double originX, double originY) {
        if (J_X(!J_X(HashMap_containsKey(J_F(this->pressedPoints), JAVA_BOX(id))))) {
            return;
        }
        J_VAR(GPoint*, point, J_X(HashMap_get(J_F(this->pressedPoints), JAVA_BOX(id))));
        int32_t selected = J_X(J_X(({ auto jo1 = J_X(J_X(J_X(({ void* c23_receiver = (void*) (point); ((typeof(&GPoint_getX)) java_virtual_method(c23_receiver, "getX", "getX()", (void*) &GPoint_getX))(c23_receiver); })) + J_X(JAVA_TO_INT32(J_X(JAVA_ROUND(originX)))))); ((typeof(&GDInstructionState_pickAt)) java_virtual_method(this, "pickAt", "pickAt(BasicArrayList|int|int|)", (void*) &GDInstructionState_pickAt))(this, candidates, jo1, J_X(J_X(({ void* c23_receiver = (void*) (point); ((typeof(&GPoint_getY)) java_virtual_method(c23_receiver, "getY", "getY()", (void*) &GPoint_getY))(c23_receiver); })) + J_X(JAVA_TO_INT32(J_X(JAVA_ROUND(originY)))))); })));
        if (selected < 0) {
            return;
        }
        J_VAR(GDGameLayer*, layer, J_X(((GDGameLayer*) J_X(({ void* c23_receiver = (void*) (candidates); ((typeof(&BasicArrayList_get)) java_virtual_method(c23_receiver, "get", "get(int|)", (void*) &BasicArrayList_get))(c23_receiver, selected); })))));
        if (J_X(J_X(!J_X(((typeof(&GDInstructionState_enabled)) java_virtual_method(this, "enabled", "enabled(GDGameLayer|String|)", (void*) &GDInstructionState_enabled))(this, layer, behavior))) || J_X(!J_X(({ void* c23_receiver = (void*) (layer); ((typeof(&AllBinaryLayer_isVisible)) java_virtual_method(c23_receiver, "isVisible", "isVisible()", (void*) &AllBinaryLayer_isVisible))(c23_receiver); }))))) {
            return;
        }
        if (J_X(J_X(HashMap_containsKey(J_F(this->drags), JAVA_BOX(id))) && J_X(({ auto jo2 = J_X(J_X(({ void* c23_receiver = (void*) (J_L((J_X(((GDInstructionState_Drag*) J_X(HashMap_get(J_F(this->drags), JAVA_BOX(id))))))->layer)); ((typeof(&AllBinaryLayer_getZP)) java_virtual_method(c23_receiver, "getZP", "getZP()", (void*) &AllBinaryLayer_getZP))(c23_receiver); }))); (bool) (jo2 > J_X(({ void* c23_receiver = (void*) (layer); ((typeof(&AllBinaryLayer_getZP)) java_virtual_method(c23_receiver, "getZP", "getZP()", (void*) &AllBinaryLayer_getZP))(c23_receiver); }))); })))) {
            return;
        }
        {
            J_VAR(void*, java_iterable_7, (void*) (J_X(HashMap_values(J_F(this->drags)))));
            J_VAR(void*, java_iterator_7, java_is_array(java_iterable_7) ? nullptr : java_iterator_of(java_iterable_7));
            const int32_t java_length_7 = java_iterator_7 == nullptr ? java_array_length(java_iterable_7) : 0;
            for (int32_t java_index_7 = 0; java_iterator_7 == nullptr ? java_index_7 < java_length_7 : java_iterator_hasNext(java_iterator_7); java_index_7++) {
                J_VAR(GDInstructionState_Drag*, active, java_iterator_7 == nullptr ? J_F(((GDInstructionState_Drag**) java_iterable_7)[java_index_7]) : (GDInstructionState_Drag*) java_iterator_next(java_iterator_7));
            if (J_X(J_F(active->layer) == layer)) {
                return;
            }
            }
        }
        J_S(({ auto jo3 = J_X(layer); WeakHashMap_put(J_F(this->dragOrigins), jo3, J_X(GDInstructionState_DragOrigin_new(layer, behavior))); }));
        J_S(HashMap_put(J_F(this->drags), id, J_X(({ GDInstructionState_Drag_staticInit(); auto jo4 = J_X(layer); auto jo5 = J_X(J_X(({ auto jo6 = J_X(layer); GDInstructionState_groupCoordinate(this, jo6, J_X(({ void* c23_receiver = (void*) (point); ((typeof(&GPoint_getX)) java_virtual_method(c23_receiver, "getX", "getX()", (void*) &GPoint_getX))(c23_receiver); })), true); }))); GDInstructionState_Drag_new(jo4, behavior, jo5, J_X(({ auto jo7 = J_X(layer); GDInstructionState_groupCoordinate(this, jo7, J_X(({ void* c23_receiver = (void*) (point); ((typeof(&GPoint_getY)) java_virtual_method(c23_receiver, "getY", "getY()", (void*) &GPoint_getY))(c23_receiver); })), false); }))); }))));
}


// throws Exception
void GDInstructionState_startTouch(GDInstructionState* this, int32_t id, GPoint* point) {
        J_S(({ void* c23_receiver = (void*) (J_F(this->relativePointer)); ((typeof(&GDRelativePointer_pressed)) java_virtual_method(c23_receiver, "pressed", "pressed(int|GPoint|)", (void*) &GDRelativePointer_pressed))(c23_receiver, id, point); }));
        J_S(HashMap_remove(J_F(this->drags), JAVA_BOX(id)));
        J_S(J_SET(this->pressedButton, J_X(({ void* c23_receiver = (void*) (J_X(GDPointer_getInstance())); ((typeof(&GDPointer_latestButton)) java_virtual_method(c23_receiver, "latestButton", "latestButton()", (void*) &GDPointer_latestButton))(c23_receiver); }))));
        if (J_X(J_F(this->pressedButton) == 1)) {
            J_S(GDInstructionState_controlInput(this, id, point, true, false));
        }
        this->pressNumber++;
        J_S(J_SET(this->touchStarted, true));
        if (J_X(J_F(this->pressedButton) == 1)) {
            J_S(({ void* c23_receiver = (void*) (J_F(this->swipe)); ((typeof(&GDInstructionState_Swipe_begin)) java_virtual_method(c23_receiver, "begin", "begin(int|GPoint|long|)", (void*) &GDInstructionState_Swipe_begin))(c23_receiver, id, point, J_F(this->sceneMillis)); }));
            J_S(({ void* c23_receiver = (void*) (J_F(this->objectSwipe)); ((typeof(&GDInstructionState_Swipe_begin)) java_virtual_method(c23_receiver, "begin", "begin(int|GPoint|long|)", (void*) &GDInstructionState_Swipe_begin))(c23_receiver, id, point, J_F(this->sceneMillis)); }));
        }
        J_S(ArrayList_add(J_F(this->touchStarts), id));
        J_S(HashMap_put(J_F(this->pressedPoints), id, point));
        J_S(HashMap_put(J_F(this->touchPoints), id, point));
}


// throws Exception
void GDInstructionState_moveTouch(GDInstructionState* this, int32_t id, GPoint* point, bool ended) {
        J_S(GDInstructionState_controlInput(this, id, point, false, ended));
        J_S(({ void* c23_receiver = (void*) (J_F(this->swipe)); ((typeof(&GDInstructionState_Swipe_move)) java_virtual_method(c23_receiver, "move", "move(int|GPoint|boolean|long|long|)", (void*) &GDInstructionState_Swipe_move))(c23_receiver, id, point, ended, J_F(this->sceneMillis), J_F(this->frameIndex)); }));
        J_S(({ void* c23_receiver = (void*) (J_F(this->objectSwipe)); ((typeof(&GDInstructionState_Swipe_move)) java_virtual_method(c23_receiver, "move", "move(int|GPoint|boolean|long|long|)", (void*) &GDInstructionState_Swipe_move))(c23_receiver, id, point, ended, J_F(this->sceneMillis), J_F(this->frameIndex)); }));
        if (J_X(HashMap_containsKey(J_F(this->drags), JAVA_BOX(id)))) {
            J_VAR(GDInstructionState_Drag*, drag, J_X(HashMap_get(J_F(this->drags), JAVA_BOX(id))));
            if (J_X(J_X(!J_X(({ void* c23_receiver = (void*) (J_F(drag->layer)); ((typeof(&GDGameLayer_isDestroyed)) java_virtual_method(c23_receiver, "isDestroyed", "isDestroyed()", (void*) &GDGameLayer_isDestroyed))(c23_receiver); }))) && J_X(((typeof(&GDInstructionState_enabled)) java_virtual_method(this, "enabled", "enabled(GDGameLayer|String|)", (void*) &GDInstructionState_enabled))(this, J_F(drag->layer), J_F(drag->behavior))))) {
                J_VAR(GPoint*, previous, J_X(HashMap_getOrDefault(J_F(this->touchPoints), JAVA_BOX(id), point)));
                if (J_X(J_X(!ended || J_X(({ auto jo1 = J_X(J_X(({ void* c23_receiver = (void*) (previous); ((typeof(&GPoint_getX)) java_virtual_method(c23_receiver, "getX", "getX()", (void*) &GPoint_getX))(c23_receiver); }))); (bool) (jo1 != J_X(({ void* c23_receiver = (void*) (point); ((typeof(&GPoint_getX)) java_virtual_method(c23_receiver, "getX", "getX()", (void*) &GPoint_getX))(c23_receiver); }))); }))) || J_X(({ auto jo2 = J_X(J_X(({ void* c23_receiver = (void*) (previous); ((typeof(&GPoint_getY)) java_virtual_method(c23_receiver, "getY", "getY()", (void*) &GPoint_getY))(c23_receiver); }))); (bool) (jo2 != J_X(({ void* c23_receiver = (void*) (point); ((typeof(&GPoint_getY)) java_virtual_method(c23_receiver, "getY", "getY()", (void*) &GPoint_getY))(c23_receiver); }))); })))) {
                    J_S(({ auto jo3 = J_X(J_F(drag->layer)); auto jo4 = J_X(J_X(({ auto jo6 = J_X(J_X(({ auto jo7 = J_X(J_F(drag->layer)); GDInstructionState_groupCoordinate(this, jo7, J_X(({ void* c23_receiver = (void*) (point); ((typeof(&GPoint_getX)) java_virtual_method(c23_receiver, "getX", "getX()", (void*) &GPoint_getX))(c23_receiver); })), true); }))); jo6 - J_F(drag->offsetX); }))); auto jo5 = J_X(J_X(({ auto jo8 = J_X(J_X(({ auto jo9 = J_X(J_F(drag->layer)); GDInstructionState_groupCoordinate(this, jo9, J_X(({ void* c23_receiver = (void*) (point); ((typeof(&GPoint_getY)) java_virtual_method(c23_receiver, "getY", "getY()", (void*) &GPoint_getY))(c23_receiver); })), false); }))); jo8 - J_F(drag->offsetY); }))); ({ void* c23_receiver = (void*) (jo3); ((typeof(&GDGameLayer_setPosition)) java_virtual_method(c23_receiver, "setPosition", "setPosition(int|int|int|)", (void*) &GDGameLayer_setPosition))(c23_receiver, jo4, jo5, J_X(({ void* c23_receiver = (void*) (J_F(drag->layer)); ((typeof(&AllBinaryLayer_getZP)) java_virtual_method(c23_receiver, "getZP", "getZP()", (void*) &AllBinaryLayer_getZP))(c23_receiver); }))); }); }));
                    J_S(({ void* c23_receiver = (void*) (J_F(drag->layer)); ((typeof(&GDGameLayer_updateGDObject)) java_virtual_method(c23_receiver, "updateGDObject", "updateGDObject(long|)", (void*) &GDGameLayer_updateGDObject))(c23_receiver, 0); }));
                }
                if (ended) {
                    J_S(HashSet_add(J_F(this->dropped), J_F(drag->layer)));
                }
            } else {
                J_S(HashMap_remove(J_F(this->drags), JAVA_BOX(id)));
            }
            if (ended) {
                J_S(HashMap_remove(J_F(this->drags), JAVA_BOX(id)));
            }
        }
        J_S(({ void* c23_receiver = (void*) (J_F(this->relativePointer)); ((typeof(&GDRelativePointer_moved)) java_virtual_method(c23_receiver, "moved", "moved(int|GPoint|boolean|)", (void*) &GDRelativePointer_moved))(c23_receiver, id, point, ended); }));
        if (ended) {
            J_S(HashSet_add(J_F(this->touchEnds), id));
            if (J_X(HashMap_containsKey(J_F(this->pressedPoints), JAVA_BOX(id)))) {
                J_S(ArrayList_add(J_F(this->clickStarts), J_X(HashMap_remove(J_F(this->pressedPoints), JAVA_BOX(id)))));
                J_S(ArrayList_add(J_F(this->clickEnds), point));
            }
            J_S(HashMap_remove(J_F(this->touchPoints), JAVA_BOX(id)));
        } else if (J_X(HashMap_containsKey(J_F(this->touchPoints), JAVA_BOX(id)))) {
            J_S(HashMap_put(J_F(this->touchPoints), id, point));
        }
}


// throws Exception
void GDInstructionState_updateButton(GDInstructionState* this, GDGameLayer* layer, const char* type, const char* asset, const char* idle, const char* focused, const char* pressed, const char* easeIn, const char* easeOut, int64_t fadeIn, int64_t fadeOut, int32_t thickness, const char* outline, int32_t x, int32_t y) {
        if (J_X(J_X(!J_F(layer->sceneLayerVisible)) || J_X(({ void* c23_receiver = (void*) (layer); ((typeof(&GDGameLayer_isDestroyed)) java_virtual_method(c23_receiver, "isDestroyed", "isDestroyed()", (void*) &GDGameLayer_isDestroyed))(c23_receiver); })))) {
            return;
        }
        if (J_X(J_X(J_X(J_X(J_F(layer->bitmapText) != J_LS(GDBitmapText_staticInit(), GDBitmapText_EMPTY)) && J_X(J_X(({ void* c23_receiver = (void*) (J_F(layer->bitmapText)); ((typeof(&GDBitmapText_width)) java_virtual_method(c23_receiver, "width", "width()", (void*) &GDBitmapText_width))(c23_receiver); })) > 0)) && J_X(J_X(({ void* c23_receiver = (void*) (J_F(layer->bitmapText)); ((typeof(&GDBitmapText_height)) java_virtual_method(c23_receiver, "height", "height()", (void*) &GDBitmapText_height))(c23_receiver); })) > 0)) && (J_X(J_X(J_X(J_X(J_L(J_F(layer->gdObject)->width) != J_X(({ void* c23_receiver = (void*) (J_F(layer->bitmapText)); ((typeof(&GDBitmapText_width)) java_virtual_method(c23_receiver, "width", "width()", (void*) &GDBitmapText_width))(c23_receiver); }))) || J_X(J_L(J_F(layer->gdObject)->height) != J_X(({ void* c23_receiver = (void*) (J_F(layer->bitmapText)); ((typeof(&GDBitmapText_height)) java_virtual_method(c23_receiver, "height", "height()", (void*) &GDBitmapText_height))(c23_receiver); })))) || J_X(({ auto jo1 = J_X(J_X(({ void* c23_receiver = (void*) (layer); ((typeof(&AllBinaryLayer_getWidth)) java_virtual_method(c23_receiver, "getWidth", "getWidth()", (void*) &AllBinaryLayer_getWidth))(c23_receiver); }))); (bool) (jo1 != J_X(({ void* c23_receiver = (void*) (J_F(layer->bitmapText)); ((typeof(&GDBitmapText_width)) java_virtual_method(c23_receiver, "width", "width()", (void*) &GDBitmapText_width))(c23_receiver); }))); }))) || J_X(({ auto jo2 = J_X(J_X(({ void* c23_receiver = (void*) (layer); ((typeof(&AllBinaryLayer_getHeight)) java_virtual_method(c23_receiver, "getHeight", "getHeight()", (void*) &AllBinaryLayer_getHeight))(c23_receiver); }))); (bool) (jo2 != J_X(({ void* c23_receiver = (void*) (J_F(layer->bitmapText)); ((typeof(&GDBitmapText_height)) java_virtual_method(c23_receiver, "height", "height()", (void*) &GDBitmapText_height))(c23_receiver); }))); })))))) {
            J_S(({ void* c23_receiver = (void*) (layer); ((typeof(&GDGameLayer_setTextGeometry)) java_virtual_method(c23_receiver, "setTextGeometry", "setTextGeometry(int|int|)", (void*) &GDGameLayer_setTextGeometry))(c23_receiver, J_X(({ void* c23_receiver = (void*) (J_F(layer->bitmapText)); ((typeof(&GDBitmapText_width)) java_virtual_method(c23_receiver, "width", "width()", (void*) &GDBitmapText_width))(c23_receiver); })), J_X(({ void* c23_receiver = (void*) (J_F(layer->bitmapText)); ((typeof(&GDBitmapText_height)) java_virtual_method(c23_receiver, "height", "height()", (void*) &GDBitmapText_height))(c23_receiver); }))); }));
        }
        bool down = J_X(J_X(((typeof(&GDInstructionState_pressing)) java_virtual_method(this, "pressing", "pressing(GDGameLayer|)", (void*) &GDInstructionState_pressing))(this, layer)));
        bool over = J_X(J_X(J_X(!J_X(((typeof(&GDInstructionState_pressedOutside)) java_virtual_method(this, "pressedOutside", "pressedOutside(GDGameLayer|)", (void*) &GDInstructionState_pressedOutside))(this, layer))) && J_X(((typeof(&GDInstructionState_hovered)) java_virtual_method(this, "hovered", "hovered(GDGameLayer|int|int|)", (void*) &GDInstructionState_hovered))(this, layer, x, y))));
        bool active = down || over;
        if (J_X(J_F(layer->bitmapText) != J_LS(GDBitmapText_staticInit(), GDBitmapText_EMPTY))) {
            J_VAR(const char*, effect, (down ? pressed : (over ? focused : idle)));
            if (J_X(java_string_endsWith(type, "ButtonObjectEffects"))) {
                J_S(({ void* c23_receiver = (void*) (J_F(layer->bitmapText)); ((typeof(&GDBitmapText_buttonOutline)) java_virtual_method(c23_receiver, "buttonOutline", "buttonOutline(int|String|)", (void*) &GDBitmapText_buttonOutline))(c23_receiver, J_X((J_X((effect[0] == '\0')) ? 0 : thickness)), outline); }));
            } else if (J_X(J_X(java_string_endsWith(type, "ButtonColorTintTween")) && J_X(!J_X((effect[0] == '\0'))))) {
                J_S(({ auto jo3 = J_X(J_F(layer->bitmapText)); ({ void* c23_receiver = (void*) (jo3); ((typeof(&GDBitmapText_setTint)) java_virtual_method(c23_receiver, "setTint", "setTint(int|)", (void*) &GDBitmapText_setTint))(c23_receiver, J_X(GDRichText_rgb(effect))); }); }));
            }
            return;
        }
        if (J_X(J_F(layer->buttonEffect) == J_LS(GDButtonEffect_staticInit(), GDButtonEffect_EMPTY))) {
            J_S(({ auto jo4 = J_X(layer); J_SET(jo4->buttonEffect, J_X(GDButtonEffect_new4(type, asset, thickness, outline))); }));
        }
        J_S(({ void* c23_receiver = (void*) (J_F(layer->buttonEffect)); ((typeof(&GDButtonEffect_update)) java_virtual_method(c23_receiver, "update", "update(GDGameLayer|String|String|long|String|long|)", (void*) &GDButtonEffect_update))(c23_receiver, layer, (down ? "Pressed" : (over ? "Focused" : "Idle")), (down ? pressed : (over ? focused : idle)), J_X(((typeof(&GDInstructionState_sceneTime)) java_virtual_method(this, "sceneTime", "sceneTime()", (void*) &GDInstructionState_sceneTime))(this)), (active ? easeIn : easeOut), (active ? fadeIn : fadeOut)); }));
}


GDObjectSpawner* GDInstructionState_spawner(GDInstructionState* this, GDGameLayer* layer) {
        if (J_X(!J_X(WeakHashMap_containsKey(J_F(this->spawners), layer)))) {
            J_S(({ auto jo1 = J_X(layer); WeakHashMap_put(J_F(this->spawners), jo1, J_X(GDObjectSpawner_new())); }));
        }
        return J_X(J_X(WeakHashMap_get(J_F(this->spawners), layer)));
}


// throws Exception
void GDInstructionState_stepLinkedPaths(GDInstructionState* this, BasicArrayList* layers, const char* behavior, int64_t elapsed, double acceleration, double maximum, bool rotate, double rotationSpeed, double offset) {
        for (int32_t i = 0; J_X(i < J_X(({ void* c23_receiver = (void*) (layers); ((typeof(&BasicArrayList_size)) java_virtual_method(c23_receiver, "size", "size()", (void*) &BasicArrayList_size))(c23_receiver); }))); i++) {
            J_VAR(GDGameLayer*, actor, J_X(((GDGameLayer*) J_X(({ void* c23_receiver = (void*) (layers); ((typeof(&BasicArrayList_get)) java_virtual_method(c23_receiver, "get", "get(int|)", (void*) &BasicArrayList_get))(c23_receiver, i); })))));
            if (J_X(({ void* c23_receiver = (void*) (actor); ((typeof(&GDGameLayer_isDestroyed)) java_virtual_method(c23_receiver, "isDestroyed", "isDestroyed()", (void*) &GDGameLayer_isDestroyed))(c23_receiver); }))) {
                J_S(WeakHashMap_remove(J_F(this->linkMotion), actor));
            } else if (J_X(J_X(WeakHashMap_containsKey(J_F(this->linkMotion), actor)) && J_X(((typeof(&GDInstructionState_enabled)) java_virtual_method(this, "enabled", "enabled(GDGameLayer|String|)", (void*) &GDInstructionState_enabled))(this, actor, behavior)))) {
                J_S(JAVA_ORDERED_CALL({ auto jo1 = J_X(J_X(WeakHashMap_get(J_F(this->linkMotion), actor))); JAVA_CALL(jo1, step, actor, J_X(((typeof(&GDInstructionState_layerDelta)) java_virtual_method(this, "layerDelta", "layerDelta(String|long|)", (void*) &GDInstructionState_layerDelta))(this, J_L(J_F(actor->gdObject)->gdLayerName), elapsed)), acceleration, maximum, rotate, rotationSpeed, offset); }));
            }
        }
}


// throws Exception
void GDInstructionState_stepTurrets(GDInstructionState* this, BasicArrayList* layers, const char* name, int64_t elapsed) {
        for (int32_t i = 0; J_X(i < J_X(({ void* c23_receiver = (void*) (layers); ((typeof(&BasicArrayList_size)) java_virtual_method(c23_receiver, "size", "size()", (void*) &BasicArrayList_size))(c23_receiver); }))); i++) {
            J_VAR(GDGameLayer*, layer, J_X(((GDGameLayer*) J_X(({ void* c23_receiver = (void*) (layers); ((typeof(&BasicArrayList_get)) java_virtual_method(c23_receiver, "get", "get(int|)", (void*) &BasicArrayList_get))(c23_receiver, i); })))));
            if (J_X(J_X(!J_X(({ void* c23_receiver = (void*) (layer); ((typeof(&GDGameLayer_isDestroyed)) java_virtual_method(c23_receiver, "isDestroyed", "isDestroyed()", (void*) &GDGameLayer_isDestroyed))(c23_receiver); }))) && J_X(((typeof(&GDInstructionState_enabled)) java_virtual_method(this, "enabled", "enabled(GDGameLayer|String|)", (void*) &GDInstructionState_enabled))(this, layer, name)))) {
                J_S(({ auto jo1 = J_X(J_X(({ void* c23_receiver = (void*) (J_F(layer->gdObject)); ((typeof(&GDObject_turret)) java_virtual_method(c23_receiver, "turret", "turret(String|)", (void*) &GDObject_turret))(c23_receiver, name); }))); auto jo2 = J_X(layer); ({ void* c23_receiver = (void*) (jo1); ((typeof(&GDTurret_step)) java_virtual_method(c23_receiver, "step", "step(GDGameLayer|long|)", (void*) &GDTurret_step))(c23_receiver, jo2, J_X(((typeof(&GDInstructionState_layerDelta)) java_virtual_method(this, "layerDelta", "layerDelta(String|long|)", (void*) &GDInstructionState_layerDelta))(this, J_L(J_F(layer->gdObject)->gdLayerName), elapsed))); }); }));
            }
        }
}


// throws Exception
void GDInstructionState_updateAbilities(GDInstructionState* this, GDGameLayer* layer) {
        J_S(({ void* c23_receiver = (void*) (J_F(layer->abilities)); ((typeof(&GDAbilityBar_begin)) java_virtual_method(c23_receiver, "begin", "begin(long|)", (void*) &GDAbilityBar_begin))(c23_receiver, J_X(((typeof(&GDInstructionState_sceneTime)) java_virtual_method(this, "sceneTime", "sceneTime()", (void*) &GDInstructionState_sceneTime))(this))); }));
        if (J_X(J_X(J_X(({ void* c23_receiver = (void*) (layer); ((typeof(&GDGameLayer_isDestroyed)) java_virtual_method(c23_receiver, "isDestroyed", "isDestroyed()", (void*) &GDGameLayer_isDestroyed))(c23_receiver); })) || J_X(!J_F(layer->sceneLayerVisible))) || J_X(!J_X(({ void* c23_receiver = (void*) (layer); ((typeof(&AllBinaryLayer_isVisible)) java_virtual_method(c23_receiver, "isVisible", "isVisible()", (void*) &AllBinaryLayer_isVisible))(c23_receiver); }))))) {
            return;
        }
        if (J_X(({ void* c23_receiver = (void*) (J_F(layer->abilities)); ((typeof(&GDAbilityBar_keys)) java_virtual_method(c23_receiver, "keys", "keys()", (void*) &GDAbilityBar_keys))(c23_receiver); }))) {
            for (int32_t index = 0; J_X(index < J_X(({ void* c23_receiver = (void*) (J_F(layer->abilities)); ((typeof(&GDAbilityBar_count)) java_virtual_method(c23_receiver, "count", "count()", (void*) &GDAbilityBar_count))(c23_receiver); }))); index++) {
                J_VAR(const char*, key, J_X(({ void* c23_receiver = (void*) (J_F(layer->abilities)); ((typeof(&GDAbilityBar_key)) java_virtual_method(c23_receiver, "key", "key(int|)", (void*) &GDAbilityBar_key))(c23_receiver, index); })));
                if (J_X(!J_X((key[0] == '\0')))) {
                    J_S(({ auto jo1 = J_X(J_F(layer->abilities)); auto jo2 = J_X(J_X(((bool) (((typeof(&GDInstructionState_held)) java_virtual_method(this, "held", "held(String|)", (void*) &GDInstructionState_held))(this, key))))); ({ void* c23_receiver = (void*) (jo1); ((typeof(&GDAbilityBar_input)) java_virtual_method(c23_receiver, "input", "input(int|boolean|boolean|)", (void*) &GDAbilityBar_input))(c23_receiver, index, jo2, J_X(((bool) (((typeof(&GDInstructionState_justPressed)) java_virtual_method(this, "justPressed", "justPressed(String|)", (void*) &GDInstructionState_justPressed))(this, key))))); }); }));
                }
            }
        }
        for (int32_t index = 0; J_X(index < J_X(ArrayList_size(J_F(this->clickStarts)))); index++) {
            J_VAR(GPoint*, down, J_X(ArrayList_get(J_F(this->clickStarts), index)));
            J_VAR(GPoint*, up, J_X(ArrayList_get(J_F(this->clickEnds), index)));
            J_S(({ auto jo3 = J_X(J_F(layer->abilities)); auto jo4 = J_X(J_X(({ auto jo7 = J_X(J_X(({ void* c23_receiver = (void*) (down); ((typeof(&GPoint_getX)) java_virtual_method(c23_receiver, "getX", "getX()", (void*) &GPoint_getX))(c23_receiver); }))); jo7 - J_X(({ void* c23_receiver = (void*) (layer); ((typeof(&AllBinaryLayer_getXP)) java_virtual_method(c23_receiver, "getXP", "getXP()", (void*) &AllBinaryLayer_getXP))(c23_receiver); })); }))); auto jo5 = J_X(J_X(({ auto jo8 = J_X(J_X(({ void* c23_receiver = (void*) (down); ((typeof(&GPoint_getY)) java_virtual_method(c23_receiver, "getY", "getY()", (void*) &GPoint_getY))(c23_receiver); }))); jo8 - J_X(({ void* c23_receiver = (void*) (layer); ((typeof(&AllBinaryLayer_getYP)) java_virtual_method(c23_receiver, "getYP", "getYP()", (void*) &AllBinaryLayer_getYP))(c23_receiver); })); }))); auto jo6 = J_X(J_X(({ auto jo9 = J_X(J_X(({ void* c23_receiver = (void*) (up); ((typeof(&GPoint_getX)) java_virtual_method(c23_receiver, "getX", "getX()", (void*) &GPoint_getX))(c23_receiver); }))); jo9 - J_X(({ void* c23_receiver = (void*) (layer); ((typeof(&AllBinaryLayer_getXP)) java_virtual_method(c23_receiver, "getXP", "getXP()", (void*) &AllBinaryLayer_getXP))(c23_receiver); })); }))); ({ void* c23_receiver = (void*) (jo3); ((typeof(&GDAbilityBar_click)) java_virtual_method(c23_receiver, "click", "click(int|int|int|int|)", (void*) &GDAbilityBar_click))(c23_receiver, jo4, jo5, jo6, J_X(({ auto jo10 = J_X(J_X(({ void* c23_receiver = (void*) (up); ((typeof(&GPoint_getY)) java_virtual_method(c23_receiver, "getY", "getY()", (void*) &GPoint_getY))(c23_receiver); }))); jo10 - J_X(({ void* c23_receiver = (void*) (layer); ((typeof(&AllBinaryLayer_getYP)) java_virtual_method(c23_receiver, "getYP", "getYP()", (void*) &AllBinaryLayer_getYP))(c23_receiver); })); }))); }); }));
        }
}


// throws Exception
void GDInstructionState_updateScroll(GDInstructionState* this, GDGameLayer* layer) {
        if (J_X(J_X(!J_F(layer->sceneLayerVisible)) || J_X(({ void* c23_receiver = (void*) (layer); ((typeof(&GDGameLayer_isDestroyed)) java_virtual_method(c23_receiver, "isDestroyed", "isDestroyed()", (void*) &GDGameLayer_isDestroyed))(c23_receiver); })))) {
            J_S(({ void* c23_receiver = (void*) (J_F(layer->scrollView)); ((typeof(&GDScrollView_end)) java_virtual_method(c23_receiver, "end", "end()", (void*) &GDScrollView_end))(c23_receiver); }));
            return;
        }
        int32_t x = J_X(J_X(({ void* c23_receiver = (void*) (layer); ((typeof(&AllBinaryLayer_getXP)) java_virtual_method(c23_receiver, "getXP", "getXP()", (void*) &AllBinaryLayer_getXP))(c23_receiver); })));
        int32_t y = J_X(J_X(({ void* c23_receiver = (void*) (layer); ((typeof(&AllBinaryLayer_getYP)) java_virtual_method(c23_receiver, "getYP", "getYP()", (void*) &AllBinaryLayer_getYP))(c23_receiver); })));
        {
            J_VAR(void*, java_iterable_7, (void*) (J_X(HashMap_keySet(J_F(this->pressedPoints)))));
            J_VAR(void*, java_iterator_7, java_is_array(java_iterable_7) ? nullptr : java_iterator_of(java_iterable_7));
            const int32_t java_length_7 = java_iterator_7 == nullptr ? java_array_length(java_iterable_7) : 0;
            for (int32_t java_index_7 = 0; java_iterator_7 == nullptr ? java_index_7 < java_length_7 : java_iterator_hasNext(java_iterator_7); java_index_7++) {
                int32_t id = J_X(java_iterator_7 == nullptr ? J_F(((int32_t*) java_iterable_7)[java_index_7]) : (int32_t) java_unbox_int64_nullable(java_iterator_next(java_iterator_7)));
            J_VAR(GPoint*, start, J_X(HashMap_get(J_F(this->pressedPoints), JAVA_BOX(id))));
            if (J_X(HashMap_containsKey(J_F(this->touchPoints), JAVA_BOX(id)))) {
                J_S(({ auto jo1 = J_X(J_F(layer->scrollView)); auto jo2 = J_X(J_X(({ auto jo4 = J_X(J_X(({ void* c23_receiver = (void*) (start); ((typeof(&GPoint_getX)) java_virtual_method(c23_receiver, "getX", "getX()", (void*) &GPoint_getX))(c23_receiver); }))); jo4 - x; }))); auto jo3 = J_X(J_X(({ auto jo5 = J_X(J_X(({ void* c23_receiver = (void*) (start); ((typeof(&GPoint_getY)) java_virtual_method(c23_receiver, "getY", "getY()", (void*) &GPoint_getY))(c23_receiver); }))); jo5 - y; }))); ({ void* c23_receiver = (void*) (jo1); ((typeof(&GDScrollView_drag)) java_virtual_method(c23_receiver, "drag", "drag(int|int|int|int|boolean|)", (void*) &GDScrollView_drag))(c23_receiver, id, jo2, jo3, J_X(({ auto jo6 = J_X(J_X(JAVA_CALL_AS(int32_t, J_X(HashMap_get(J_F(this->touchPoints), JAVA_BOX(id))), "getY"))); jo6 - y; })), false); }); }));
            }
            }
        }
        for (int32_t i = 0; J_X(i < J_X(ArrayList_size(J_F(this->clickStarts)))); i++) {
            J_VAR(GPoint*, start, J_X(ArrayList_get(J_F(this->clickStarts), i)));
            J_S(({ auto jo7 = J_X(J_F(layer->scrollView)); auto jo8 = J_X(J_X(({ auto jo10 = J_X(J_X(({ void* c23_receiver = (void*) (start); ((typeof(&GPoint_getX)) java_virtual_method(c23_receiver, "getX", "getX()", (void*) &GPoint_getX))(c23_receiver); }))); jo10 - x; }))); auto jo9 = J_X(J_X(({ auto jo11 = J_X(J_X(({ void* c23_receiver = (void*) (start); ((typeof(&GPoint_getY)) java_virtual_method(c23_receiver, "getY", "getY()", (void*) &GPoint_getY))(c23_receiver); }))); jo11 - y; }))); ({ void* c23_receiver = (void*) (jo7); ((typeof(&GDScrollView_drag)) java_virtual_method(c23_receiver, "drag", "drag(int|int|int|int|boolean|)", (void*) &GDScrollView_drag))(c23_receiver, 0, jo8, jo9, J_X(({ auto jo12 = J_X(J_X(JAVA_CALL_AS(int32_t, J_X(ArrayList_get(J_F(this->clickEnds), i)), "getY"))); jo12 - y; })), true); }); }));
        }
        if (J_X(HashMap_isEmpty(J_F(this->pressedPoints)))) {
            J_S(({ void* c23_receiver = (void*) (J_F(layer->scrollView)); ((typeof(&GDScrollView_end)) java_virtual_method(c23_receiver, "end", "end()", (void*) &GDScrollView_end))(c23_receiver); }));
        }
}


bool GDInstructionState_pinching(GDInstructionState* this) {
        return J_X(J_X(J_X(HashMap_size(J_F(this->touchPoints))) == 2));
}


double GDInstructionState_pinchCenter(GDInstructionState* this, bool horizontal, const char* layer) {
        if (J_X(!J_X(((typeof(&GDInstructionState_pinching)) java_virtual_method(this, "pinching", "pinching()", (void*) &GDInstructionState_pinching))(this)))) {
            return 0.0;
        }
        double sum = 0.0;
        {
            J_VAR(void*, java_iterable_7, (void*) (J_X(HashMap_values(J_F(this->touchPoints)))));
            J_VAR(void*, java_iterator_7, java_is_array(java_iterable_7) ? nullptr : java_iterator_of(java_iterable_7));
            const int32_t java_length_7 = java_iterator_7 == nullptr ? java_array_length(java_iterable_7) : 0;
            for (int32_t java_index_7 = 0; java_iterator_7 == nullptr ? java_index_7 < java_length_7 : java_iterator_hasNext(java_iterator_7); java_index_7++) {
                J_VAR(GPoint*, point, java_iterator_7 == nullptr ? J_F(((GPoint**) java_iterable_7)[java_index_7]) : (GPoint*) java_iterator_next(java_iterator_7));
            J_S(sum += J_X((horizontal ? J_X(({ void* c23_receiver = (void*) (point); ((typeof(&GPoint_getX)) java_virtual_method(c23_receiver, "getX", "getX()", (void*) &GPoint_getX))(c23_receiver); })) : J_X(({ void* c23_receiver = (void*) (point); ((typeof(&GPoint_getY)) java_virtual_method(c23_receiver, "getY", "getY()", (void*) &GPoint_getY))(c23_receiver); })))));
            }
        }
        return J_X(J_X(sum / 2.0 + ((double) (J_X((horizontal ? J_X(((typeof(&GDInstructionState_cameraLeft)) java_virtual_method(this, "cameraLeft", "cameraLeft(String|)", (void*) &GDInstructionState_cameraLeft))(this, layer)) : J_X(((typeof(&GDInstructionState_cameraTop)) java_virtual_method(this, "cameraTop", "cameraTop(String|)", (void*) &GDInstructionState_cameraTop))(this, layer))))))));
}


int32_t GDInstructionState_startedTouches(GDInstructionState* this) {
        return J_X(J_X(ArrayList_size(J_F(this->touchStarts))));
}


bool GDInstructionState_hasPointer(GDInstructionState* this, int32_t id) {
        return J_X(J_X(HashMap_containsKey(J_F(this->touchPoints), JAVA_BOX(id))));
}


int32_t GDInstructionState_startedId(GDInstructionState* this, int32_t index) {
        if (J_X(index < 0 || J_X(index >= J_X(ArrayList_size(J_F(this->touchStarts)))))) {
            return -1;
        }
        return J_X(J_X(((int32_t) java_unbox_int64_nullable(J_X(ArrayList_get(J_F(this->touchStarts), index))))));
}


bool GDInstructionState_hasTouchEnded(GDInstructionState* this) {
        return J_X(J_X(!J_X(HashSet_isEmpty(J_F(this->touchEnds)))));
}


bool GDInstructionState_ended(GDInstructionState* this, int32_t id) {
        return J_X(J_X(HashSet_contains(J_F(this->touchEnds), JAVA_BOX(id))));
}


int32_t GDInstructionState_touchCoordinate(GDInstructionState* this, int32_t id, bool horizontal) {
        if (J_X(!J_X(HashMap_containsKey(J_F(this->touchPoints), JAVA_BOX(id))))) {
            return 0;
        }
        J_VAR(GPoint*, point, J_X(HashMap_get(J_F(this->touchPoints), JAVA_BOX(id))));
        return J_X(J_X((horizontal ? J_X(({ void* c23_receiver = (void*) (point); ((typeof(&GPoint_getX)) java_virtual_method(c23_receiver, "getX", "getX()", (void*) &GPoint_getX))(c23_receiver); })) : J_X(({ void* c23_receiver = (void*) (point); ((typeof(&GPoint_getY)) java_virtual_method(c23_receiver, "getY", "getY()", (void*) &GPoint_getY))(c23_receiver); })))));
}


bool GDInstructionState_draggingControl(GDInstructionState* this, GDGameLayer* layer) {
        return J_X(J_X(HashMap_containsValue(J_F(this->controlPointers), layer)));
}


bool GDInstructionState_hasViewControl(GDInstructionState* this, GDGameLayer* layer) {
        return J_X(J_X(ArrayList_contains(J_F(this->viewControls), layer)));
}


void GDInstructionState_addViewControl(GDInstructionState* this, GDGameLayer* layer) {
        if (J_X(!J_X(ArrayList_contains(J_F(this->viewControls), layer)))) {
            J_S(ArrayList_add(J_F(this->viewControls), layer));
        }
}


// throws Exception
static void GDInstructionState_controlInput(GDInstructionState* this, int32_t id, GPoint* point, bool press, bool ended) {
        if (press) {
            J_S(HashMap_remove(J_F(this->controlPointers), JAVA_BOX(id)));
            {
                J_VAR(void*, java_iterable_10, (void*) (J_F(this->viewControls)));
                J_VAR(void*, java_iterator_10, java_is_array(java_iterable_10) ? nullptr : java_iterator_of(java_iterable_10));
                const int32_t java_length_10 = java_iterator_10 == nullptr ? java_array_length(java_iterable_10) : 0;
                for (int32_t java_index_10 = 0; java_iterator_10 == nullptr ? java_index_10 < java_length_10 : java_iterator_hasNext(java_iterator_10); java_index_10++) {
                    J_VAR(GDGameLayer*, control, java_iterator_10 == nullptr ? J_F(((GDGameLayer**) java_iterable_10)[java_index_10]) : (GDGameLayer*) java_iterator_next(java_iterator_10));
                if (J_X(J_X(J_X(J_X(({ void* c23_receiver = (void*) (control); ((typeof(&AllBinaryLayer_isVisible)) java_virtual_method(c23_receiver, "isVisible", "isVisible()", (void*) &AllBinaryLayer_isVisible))(c23_receiver); })) && J_X(!J_X(({ void* c23_receiver = (void*) (control); ((typeof(&GDGameLayer_isDestroyed)) java_virtual_method(c23_receiver, "isDestroyed", "isDestroyed()", (void*) &GDGameLayer_isDestroyed))(c23_receiver); })))) && J_X(((typeof(&GDInstructionState_layerVisible)) java_virtual_method(this, "layerVisible", "layerVisible(String|)", (void*) &GDInstructionState_layerVisible))(this, J_L(J_F(control->gdObject)->gdLayerName)))) && J_X(({ auto jo1 = J_X(J_F(control->viewControl)); auto jo2 = J_X(J_X(({ auto jo3 = J_X(J_X(({ void* c23_receiver = (void*) (point); ((typeof(&GPoint_getX)) java_virtual_method(c23_receiver, "getX", "getX()", (void*) &GPoint_getX))(c23_receiver); }))); jo3 - J_X(({ void* c23_receiver = (void*) (control); ((typeof(&AllBinaryLayer_getXP)) java_virtual_method(c23_receiver, "getXP", "getXP()", (void*) &AllBinaryLayer_getXP))(c23_receiver); })); }))); ({ void* c23_receiver = (void*) (jo1); ((typeof(&GDViewControl_contains)) java_virtual_method(c23_receiver, "contains", "contains(int|int|)", (void*) &GDViewControl_contains))(c23_receiver, jo2, J_X(({ auto jo4 = J_X(J_X(({ void* c23_receiver = (void*) (point); ((typeof(&GPoint_getY)) java_virtual_method(c23_receiver, "getY", "getY()", (void*) &GPoint_getY))(c23_receiver); }))); jo4 - J_X(({ void* c23_receiver = (void*) (control); ((typeof(&AllBinaryLayer_getYP)) java_virtual_method(c23_receiver, "getYP", "getYP()", (void*) &AllBinaryLayer_getYP))(c23_receiver); })); }))); }); })))) {
                    J_S(HashMap_put(J_F(this->controlPointers), id, control));
                    break;
                }
                }
            }
        }
        if (J_X(HashMap_containsKey(J_F(this->controlPointers), JAVA_BOX(id)))) {
            J_VAR(GDGameLayer*, control, J_X(HashMap_get(J_F(this->controlPointers), JAVA_BOX(id))));
            J_S(({ auto jo5 = J_X(J_F(control->viewControl)); ({ void* c23_receiver = (void*) (jo5); ((typeof(&GDViewControl_input)) java_virtual_method(c23_receiver, "input", "input(int|boolean|)", (void*) &GDViewControl_input))(c23_receiver, J_X(({ auto jo6 = J_X(J_X(({ void* c23_receiver = (void*) (point); ((typeof(&GPoint_getX)) java_virtual_method(c23_receiver, "getX", "getX()", (void*) &GPoint_getX))(c23_receiver); }))); jo6 - J_X(({ void* c23_receiver = (void*) (control); ((typeof(&AllBinaryLayer_getXP)) java_virtual_method(c23_receiver, "getXP", "getXP()", (void*) &AllBinaryLayer_getXP))(c23_receiver); })); })), press); }); }));
            J_S(WeakHashMap_put(J_F(this->sliderValues), control, J_X(({ void* c23_receiver = (void*) (J_F(control->viewControl)); ((typeof(&GDViewControl_value)) java_virtual_method(c23_receiver, "value", "value()", (void*) &GDViewControl_value))(c23_receiver); }))));
            if (ended) {
                J_S(HashMap_remove(J_F(this->controlPointers), JAVA_BOX(id)));
            }
        }
}


void GDInstructionState_addStrokeSurface(GDInstructionState* this, GDGameLayer* layer, int32_t width, int32_t height, int32_t background, int32_t color) {
        if (width <= 0 || height <= 0) {
            return;
        }
        J_S(({ auto jo1 = J_X(layer); J_SET(jo1->strokeSurface, J_X(GDStrokeSurface_new(width, height))); }));
        J_S(({ void* c23_receiver = (void*) (J_F(layer->strokeSurface)); ((typeof(&GDStrokeSurface_setColor)) java_virtual_method(c23_receiver, "setColor", "setColor(int|)", (void*) &GDStrokeSurface_setColor))(c23_receiver, color); }));
        J_S(J_SET(this->strokeBackground, ((int32_t) 0xff000000u) | background));
        if (J_X(!J_X(ArrayList_contains(J_F(this->strokeLayers), layer)))) {
            J_S(ArrayList_add(J_F(this->strokeLayers), layer));
        }
}


// throws Exception
bool GDInstructionState_renderStroke(GDInstructionState* this, GDGameLayer* source, GDGameLayer* target) {
        if (J_X(J_X(J_X(({ void* c23_receiver = (void*) (J_F(source->strokeSurface)); ((typeof(&GDStrokeSurface_width)) java_virtual_method(c23_receiver, "width", "width()", (void*) &GDStrokeSurface_width))(c23_receiver); })) == 0) || source == target)) {
            return false;
        }
        J_VAR(GDStrokeSurface*, copy, J_X(({ void* c23_receiver = (void*) (J_F(source->strokeSurface)); ((typeof(&GDStrokeSurface_snapshot)) java_virtual_method(c23_receiver, "snapshot", "snapshot()", (void*) &GDStrokeSurface_snapshot))(c23_receiver); })));
        J_S(J_SET(target->strokeSurface, copy));
        J_S(({ auto jo1 = J_X(J_F(target->gdObject)); GDObject_setX(jo1, J_X(({ auto jo2 = J_X(J_X(({ void* c23_receiver = (void*) (source); ((typeof(&AllBinaryLayer_getXP)) java_virtual_method(c23_receiver, "getXP", "getXP()", (void*) &AllBinaryLayer_getXP))(c23_receiver); }))); jo2 + J_X(({ void* c23_receiver = (void*) (J_F(source->strokeSurface)); ((typeof(&GDStrokeSurface_left)) java_virtual_method(c23_receiver, "left", "left()", (void*) &GDStrokeSurface_left))(c23_receiver); })); }))); }));
        J_S(({ auto jo3 = J_X(J_F(target->gdObject)); GDObject_setY(jo3, J_X(({ auto jo4 = J_X(J_X(({ void* c23_receiver = (void*) (source); ((typeof(&AllBinaryLayer_getYP)) java_virtual_method(c23_receiver, "getYP", "getYP()", (void*) &AllBinaryLayer_getYP))(c23_receiver); }))); jo4 + J_X(({ void* c23_receiver = (void*) (J_F(source->strokeSurface)); ((typeof(&GDStrokeSurface_top)) java_virtual_method(c23_receiver, "top", "top()", (void*) &GDStrokeSurface_top))(c23_receiver); })); }))); }));
        J_S(({ void* c23_receiver = (void*) (J_F(target->gdObject)); ((typeof(&GDObject_updateSize)) java_virtual_method(c23_receiver, "updateSize", "updateSize(int|int|)", (void*) &GDObject_updateSize))(c23_receiver, J_X(({ void* c23_receiver = (void*) (copy); ((typeof(&GDStrokeSurface_width)) java_virtual_method(c23_receiver, "width", "width()", (void*) &GDStrokeSurface_width))(c23_receiver); })), J_X(({ void* c23_receiver = (void*) (copy); ((typeof(&GDStrokeSurface_height)) java_virtual_method(c23_receiver, "height", "height()", (void*) &GDStrokeSurface_height))(c23_receiver); }))); }));
        J_S(({ void* c23_receiver = (void*) (target); ((typeof(&GDGameLayer_updateSize)) java_virtual_method(c23_receiver, "updateSize", "updateSize()", (void*) &GDGameLayer_updateSize))(c23_receiver); }));
        J_S(({ void* c23_receiver = (void*) (target); ((typeof(&GDGameLayer_updatePosition)) java_virtual_method(c23_receiver, "updatePosition", "updatePosition()", (void*) &GDGameLayer_updatePosition))(c23_receiver); }));
        J_S(ArrayList_remove(J_F(this->strokeLayers), target));
        J_S(ArrayList_add(J_F(this->strokeLayers), target));
        return true;
}


void GDInstructionState_forgetStroke(GDInstructionState* this, GDGameLayer* layer) {
        if (J_X(J_F(layer->strokeSurface) != J_LS(GDStrokeSurface_staticInit(), GDStrokeSurface_EMPTY))) {
            J_S(ArrayList_remove(J_F(this->strokeLayers), layer));
        }
}


// throws Exception
static int32_t GDInstructionState_strokePixel(GDInstructionState* this, int32_t x, int32_t y) {
        int32_t color = J_X(J_F(this->strokeBackground));
        int32_t depth = J_X(J_X((Integer_staticInit(), Integer_MIN_VALUE)));
        for (int32_t i = J_X(J_X(J_X(ArrayList_size(J_F(this->strokeLayers))) - 1)); i >= 0; i--) {
            J_VAR(GDGameLayer*, layer, J_X(ArrayList_get(J_F(this->strokeLayers), i)));
            if (J_X(J_X(({ void* c23_receiver = (void*) (layer); ((typeof(&GDGameLayer_isDestroyed)) java_virtual_method(c23_receiver, "isDestroyed", "isDestroyed()", (void*) &GDGameLayer_isDestroyed))(c23_receiver); })) || J_X(J_F(layer->strokeSurface) == J_LS(GDStrokeSurface_staticInit(), GDStrokeSurface_EMPTY)))) {
                J_S(ArrayList_remove(J_F(this->strokeLayers), i));
                continue;
            }
            if (J_X(J_X(J_X(!J_X(({ void* c23_receiver = (void*) (layer); ((typeof(&AllBinaryLayer_isVisible)) java_virtual_method(c23_receiver, "isVisible", "isVisible()", (void*) &AllBinaryLayer_isVisible))(c23_receiver); }))) || J_X(!J_X(((typeof(&GDInstructionState_layerVisible)) java_virtual_method(this, "layerVisible", "layerVisible(String|)", (void*) &GDInstructionState_layerVisible))(this, J_L(J_F(layer->gdObject)->gdLayerName))))) || J_X(({ auto jo1 = J_X(J_X(({ void* c23_receiver = (void*) (layer); ((typeof(&AllBinaryLayer_getZP)) java_virtual_method(c23_receiver, "getZP", "getZP()", (void*) &AllBinaryLayer_getZP))(c23_receiver); }))); (bool) (jo1 <= depth); })))) {
                continue;
            }
            int32_t sample = J_X(J_X(({ auto jo2 = J_X(J_F(layer->strokeSurface)); auto jo3 = J_X(J_X(({ auto jo4 = J_X(x); jo4 - J_X(({ void* c23_receiver = (void*) (layer); ((typeof(&AllBinaryLayer_getXP)) java_virtual_method(c23_receiver, "getXP", "getXP()", (void*) &AllBinaryLayer_getXP))(c23_receiver); })); }))); ({ void* c23_receiver = (void*) (jo2); ((typeof(&GDStrokeSurface_pixel)) java_virtual_method(c23_receiver, "pixel", "pixel(int|int|)", (void*) &GDStrokeSurface_pixel))(c23_receiver, jo3, J_X(({ auto jo5 = J_X(y); jo5 - J_X(({ void* c23_receiver = (void*) (layer); ((typeof(&AllBinaryLayer_getYP)) java_virtual_method(c23_receiver, "getYP", "getYP()", (void*) &AllBinaryLayer_getYP))(c23_receiver); })); }))); }); })));
            if (J_X((J_X(java_int32_unsigned_shift(sample, (int32_t) (24)))) != 0)) {
                color = sample;
                J_S(depth = J_X(({ void* c23_receiver = (void*) (layer); ((typeof(&AllBinaryLayer_getZP)) java_virtual_method(c23_receiver, "getZP", "getZP()", (void*) &AllBinaryLayer_getZP))(c23_receiver); })));
            }
        }
        return color;
}


// throws Exception
int32_t GDInstructionState_channel4(GDInstructionState* this, const char* function, int32_t x, int32_t y) {
        if (J_X(!J_X(ArrayList_isEmpty(J_F(this->strokeLayers))))) {
            int32_t component = J_X(J_X((J_X(java_string_endsWith(function, "Alpha")) ? 24 : J_X((J_X(java_string_endsWith(function, "Red")) ? 16 : J_X((J_X(java_string_endsWith(function, "Green")) ? 8 : 0)))))));
            return J_X(J_X((J_X(java_int32_unsigned_shift(J_X(GDInstructionState_strokePixel(this, x, y)), (int32_t) (component)))) & 255));
        }
        if (J_F(this->displayImageUnavailable)) {
            return 0;
        }
        if (J_X(J_X(J_X(!J_F(this->sampled)) || J_X(J_F(this->sampledX) != x)) || J_X(J_F(this->sampledY) != y))) {
            J_VAR0(void*, frame);
            { JAVA_TRY_BEGIN(jtry1); if (setjmp(jtry1.jumpBuffer) == 0) {
                J_VAR(void*, device, J_X(Method_invoke(J_X(Class_getMethod(J_X(Class_forName("org.microemu.device.DeviceFactory")), "getDevice")), nullptr)));
                J_VAR(void*, display, J_X(Method_invoke(J_X(Class_getMethod(J_X(java_class_of(device)), "getDeviceDisplay")), device)));
                J_S(J_SETV(frame, J_X(Method_invoke(J_X(Class_getMethod(J_X(java_class_of(display)), "getDisplayImage")), display))));
            } else if (java_catches(&jtry1, "ClassNotFoundException")) { JAVA_CATCH_BEGIN(unavailable, jtry1);
                J_S(J_SET(this->displayImageUnavailable, true));
                return 0;
            } else if (java_catches(&jtry1, "NoSuchMethodException")) { JAVA_CATCH_BEGIN(unavailable, jtry1);
                J_S(J_SET(this->displayImageUnavailable, true));
                return 0;
            } else { java_throw_exception(jtry1.exception); } }
            J_VAR(void*, image, J_X(Field_get(J_X(Class_getField(J_X(java_class_of(frame)), "image")), frame)));
            J_VAR(void*, data, J_X(Method_invoke(J_X(Class_getMethod(J_X(java_class_of(image)), "getImageData")), image)));
            J_VAR(const char*, type, J_X(java_class_of(data)));
            if (J_X(J_X(x < 0 || y < 0 || J_X(({ auto jo1 = J_X(x); (bool) (jo1 >= J_X(Field_getInt(J_X(Class_getField(type, "width")), data))); }))) || J_X(({ auto jo2 = J_X(y); (bool) (jo2 >= J_X(Field_getInt(J_X(Class_getField(type, "height")), data))); })))) {
                return 0;
            }
            int32_t pixel = J_X(J_X(((int32_t) java_unbox_int64(J_X(({ auto jo3 = J_X(J_X(Class_getMethod(type, "getPixel", J_X((Integer_staticInit(), Integer_TYPE)), J_X((Integer_staticInit(), Integer_TYPE))))); Method_invoke(jo3, data, J_X(JAVA_BOX(x)), J_X(JAVA_BOX(y))); }))))));
            J_VAR(void*, palette, J_X(Field_get(J_X(Class_getField(type, "palette")), data)));
            J_VAR(void*, rgb, J_X(Method_invoke(J_X(Class_getMethod(J_X(java_class_of(palette)), "getRGB", J_X((Integer_staticInit(), Integer_TYPE)))), palette, J_X(JAVA_BOX(pixel)))));
            int32_t alpha = J_X(J_X(((int32_t) java_unbox_int64(J_X(({ auto jo4 = J_X(J_X(Class_getMethod(type, "getAlpha", J_X((Integer_staticInit(), Integer_TYPE)), J_X((Integer_staticInit(), Integer_TYPE))))); Method_invoke(jo4, data, J_X(JAVA_BOX(x)), J_X(JAVA_BOX(y))); }))))));
            J_S(J_SET(this->sampledColor, J_X(({ auto jo5 = J_X(J_X(({ auto jo6 = J_X(J_X(({ auto jo7 = J_X((alpha << 24)); jo7 | (J_X(J_X(Field_getInt(J_X(Class_getField(J_X(java_class_of(rgb)), "red")), rgb)) << 16)); }))); jo6 | (J_X(J_X(Field_getInt(J_X(Class_getField(J_X(java_class_of(rgb)), "green")), rgb)) << 8)); }))); jo5 | J_X(Field_getInt(J_X(Class_getField(J_X(java_class_of(rgb)), "blue")), rgb)); }))));
            J_S(J_SET(this->sampledX, x));
            J_S(J_SET(this->sampledY, y));
            J_S(J_SET(this->sampled, true));
        }
        int32_t shift = J_X(J_X((J_X(java_string_endsWith(function, "Alpha")) ? 24 : J_X((J_X(java_string_endsWith(function, "Red")) ? 16 : J_X((J_X(java_string_endsWith(function, "Green")) ? 8 : 0)))))));
        return J_X(J_X((J_X(java_int32_unsigned_shift(J_F(this->sampledColor), (int32_t) (shift)))) & 255));
}


void GDInstructionState_addFieldPath(GDInstructionState* this, GDGameLayer* layer, double width, double height, double minimumLength) {
        J_S(({ auto jo1 = J_X(layer); WeakHashMap_put(J_F(this->fieldPaths), jo1, J_X(GDFieldPath_new(width, height, minimumLength))); }));
}


double GDInstructionState_noise2d(GDInstructionState* this, const char* generator, double x, double y) {
        double frequency = J_X(J_X(((double) java_unbox_double(J_X(HashMap_getOrDefault(J_F(this->noiseFrequencies), generator, 1.0))))));
        double persistence = J_X(J_X(((double) java_unbox_double(J_X(HashMap_getOrDefault(J_F(this->noisePersistence), generator, 0.5))))));
        double lacunarity = J_X(J_X(((double) java_unbox_double(J_X(HashMap_getOrDefault(J_F(this->noiseLacunarity), generator, 2.0))))));
        int32_t octaves = J_X(J_X(((int32_t) java_unbox_int64(J_X(HashMap_getOrDefault(J_F(this->noiseOctaves), generator, 1))))));
        double amplitude = 1.0;
        double weights = 0.0;
        double total = 0.0;
        for (int32_t i = 0; i < octaves; i++) {
            J_S(total += J_X(amplitude * J_X(({ void* c23_receiver = (void*) (J_F(this->noise)); ((typeof(&GDNoise2D_value)) java_virtual_method(c23_receiver, "value", "value(double|double|)", (void*) &GDNoise2D_value))(c23_receiver, x * frequency, y * frequency); }))));
            J_S(weights += J_X(JAVA_ABS(amplitude)));
            amplitude *= persistence;
            frequency *= lacunarity;
        }
        return (weights == 0.0 ? 0 : total / weights);
}


void GDInstructionState_setViewRay(GDInstructionState* this, double x, double y, double z, double dx, double dy, double dz) {
        double length = J_X(J_X(sqrt(dx * dx + dy * dy + dz * dz)));
        if (J_X(!(length > 0.0) || J_X(!J_X(Double_isFinite(length))))) {
            java_throw(J_X(java_exception_new("IllegalArgumentException", "Invalid view direction")));
        }
        J_S(J_SET(this->rayX, x));
        J_S(J_SET(this->rayY, y));
        J_S(J_SET(this->rayZ, z));
        J_S(J_SET(this->rayDX, dx / length));
        J_S(J_SET(this->rayDY, dy / length));
        J_S(J_SET(this->rayDZ, dz / length));
        J_S(J_SET(this->hasViewRay, true));
}


void GDInstructionState_listenForOrientation(GDInstructionState* this, bool enabled) {
        J_S(J_SET(this->orientationListening, enabled));
        if (!enabled) {
            J_S(J_SET(this->orientationAvailable, false));
            J_S(J_SET(this->orientationFromDevice, false));
            J_S(J_SET(this->alpha, 0.0));
            J_S(J_SET(this->beta, 0.0));
            J_S(J_SET(this->gamma, 0.0));
        }
}


bool GDInstructionState_orientationActive(GDInstructionState* this) {
        return J_X(J_X(J_F(this->orientationListening) && J_F(this->orientationAvailable)));
}


void GDInstructionState_orientationSample(GDInstructionState* this, double heading, double pitch, double roll) {
        if (J_X(J_X(J_X(J_X(!J_F(this->orientationListening)) || J_X(!J_X(Double_isFinite(heading)))) || J_X(!J_X(Double_isFinite(pitch)))) || J_X(!J_X(Double_isFinite(roll))))) {
            return;
        }
        J_S(J_SET(this->orientationFromDevice, true));
        J_S(J_SET(this->alpha, __builtin_fmod(((__builtin_fmod(heading, 360.0)) + 360.0), 360.0)));
        J_S(J_SET(this->beta, pitch));
        J_S(J_SET(this->gamma, roll));
        J_S(J_SET(this->orientationAvailable, true));
}


static void GDInstructionState_keyboardOrientation(GDInstructionState* this, int64_t elapsed) {
        if (J_X(J_X(!J_F(this->orientationListening)) || J_F(this->orientationFromDevice))) {
            return;
        }
        int32_t spin = J_X(J_X(({ auto jo1 = J_X((J_X((J_X(((typeof(&GDInstructionState_held)) java_virtual_method(this, "held", "held(String|)", (void*) &GDInstructionState_held))(this, "E")) ? 1 : 0)))); jo1 - (J_X((J_X(((typeof(&GDInstructionState_held)) java_virtual_method(this, "held", "held(String|)", (void*) &GDInstructionState_held))(this, "Q")) ? 1 : 0))); })));
        int32_t roll = J_X(J_X(({ auto jo2 = J_X((J_X((J_X(((typeof(&GDInstructionState_held)) java_virtual_method(this, "held", "held(String|)", (void*) &GDInstructionState_held))(this, "Right")) ? 1 : 0)))); jo2 - (J_X((J_X(((typeof(&GDInstructionState_held)) java_virtual_method(this, "held", "held(String|)", (void*) &GDInstructionState_held))(this, "Left")) ? 1 : 0))); })));
        int32_t pitch = J_X(J_X(({ auto jo3 = J_X((J_X((J_X(((typeof(&GDInstructionState_held)) java_virtual_method(this, "held", "held(String|)", (void*) &GDInstructionState_held))(this, "Down")) ? 1 : 0)))); jo3 - (J_X((J_X(((typeof(&GDInstructionState_held)) java_virtual_method(this, "held", "held(String|)", (void*) &GDInstructionState_held))(this, "Up")) ? 1 : 0))); })));
        if (spin != 0 || roll != 0 || pitch != 0) {
            J_S(J_SET(this->orientationAvailable, true));
        }
        J_S(J_SET(this->alpha, J_X(JAVA_REMAINDER((J_X(J_X(J_F(this->alpha) + 360.0) + J_X(J_X(spin * J_X(JAVA_MIN(100LL, elapsed))) * 0.12))), 360))));
        J_S(J_SET(this->beta, ((double) (20 * pitch))));
        J_S(J_SET(this->gamma, ((double) (20 * roll))));
}


double GDInstructionState_orientationAlpha(GDInstructionState* this) {
        return J_X(J_F(this->alpha));
}


double GDInstructionState_orientationBeta(GDInstructionState* this) {
        return J_X(J_F(this->beta));
}


double GDInstructionState_orientationGamma(GDInstructionState* this) {
        return J_X(J_F(this->gamma));
}


static GDInstructionState_ObjectTimer* GDInstructionState_objectTimer(GDInstructionState* this, GDGameLayer* layer, const char* name) {
        if (J_X(!J_X(WeakHashMap_containsKey(J_F(this->objectTimers), J_F(layer->gdObject))))) {
            J_S(({ auto jo1 = J_X(J_F(layer->gdObject)); WeakHashMap_put(J_F(this->objectTimers), jo1, J_X(HashMap_new())); }));
        }
        J_VAR(HashMap*, clocks, J_X(WeakHashMap_get(J_F(this->objectTimers), J_F(layer->gdObject))));
        if (J_X(!J_X(HashMap_containsKey(clocks, name)))) {
            J_S(HashMap_put(clocks, name, J_X(GDInstructionState_ObjectTimer_new(J_F(this->sceneMillis)))));
        }
        return J_X(J_X(HashMap_get(clocks, name)));
}


void GDInstructionState_resetObjectTimer(GDInstructionState* this, GDGameLayer* layer, const char* name) {
        J_VAR(GDInstructionState_ObjectTimer*, clock, J_X(GDInstructionState_objectTimer(this, layer, name)));
        J_S(J_SET(clock->start, J_F(this->sceneMillis)));
        if (J_X(J_F(clock->pausedAt) >= 0)) {
            J_S(J_SET(clock->pausedAt, J_F(clock->start)));
        }
}


void GDInstructionState_pauseObjectTimer(GDInstructionState* this, GDGameLayer* layer, const char* name, bool paused) {
        J_VAR(GDInstructionState_ObjectTimer*, clock, J_X(GDInstructionState_objectTimer(this, layer, name)));
        if (J_X(paused && J_X(J_F(clock->pausedAt) < 0))) {
            J_S(J_SET(clock->pausedAt, J_F(this->sceneMillis)));
        } else if (J_X(!paused && J_X(J_F(clock->pausedAt) >= 0))) {
            J_S(clock->start = JAVA_NARROW(clock->start, clock->start + (J_X(J_F(this->sceneMillis) - J_F(clock->pausedAt)))));
            J_S(J_SET(clock->pausedAt, -1));
        }
}


static bool GDInstructionState_hasObjectTimer(GDInstructionState* this, GDGameLayer* layer, const char* name) {
        return J_X(J_X(J_X(WeakHashMap_containsKey(J_F(this->objectTimers), J_F(layer->gdObject))) && J_X(HashMap_containsKey(J_X(WeakHashMap_get(J_F(this->objectTimers), J_F(layer->gdObject))), name))));
}


bool GDInstructionState_objectTimerPaused(GDInstructionState* this, GDGameLayer* layer, const char* name) {
        return J_X(J_X(J_X(GDInstructionState_hasObjectTimer(this, layer, name)) && J_X(J_L((J_X(((GDInstructionState_ObjectTimer*) J_X(HashMap_get(J_X(WeakHashMap_get(J_F(this->objectTimers), J_F(layer->gdObject))), name)))))->pausedAt) >= 0)));
}


bool GDInstructionState_objectTimerReached(GDInstructionState* this, GDGameLayer* layer, const char* name, double seconds) {
        if (J_X(!J_X(GDInstructionState_hasObjectTimer(this, layer, name)))) {
            J_S(((typeof(&GDInstructionState_resetObjectTimer)) java_virtual_method(this, "resetObjectTimer", "resetObjectTimer(GDGameLayer|String|)", (void*) &GDInstructionState_resetObjectTimer))(this, layer, name));
            return false;
        }
        return J_X(J_X(J_X(((typeof(&GDInstructionState_objectSeconds)) java_virtual_method(this, "objectSeconds", "objectSeconds(GDGameLayer|String|)", (void*) &GDInstructionState_objectSeconds))(this, layer, name)) >= seconds));
}


double GDInstructionState_readObjectTimer(GDInstructionState* this, GDGameLayer* layer, const char* name) {
        return J_X(J_X((J_X(GDInstructionState_hasObjectTimer(this, layer, name)) ? J_X(((typeof(&GDInstructionState_objectSeconds)) java_virtual_method(this, "objectSeconds", "objectSeconds(GDGameLayer|String|)", (void*) &GDInstructionState_objectSeconds))(this, layer, name)) : 0)));
}


void GDInstructionState_removeObjectTimer(GDInstructionState* this, GDGameLayer* layer, const char* name) {
        if (J_X(WeakHashMap_containsKey(J_F(this->objectTimers), J_F(layer->gdObject)))) {
            J_S(HashMap_remove(J_X(WeakHashMap_get(J_F(this->objectTimers), J_F(layer->gdObject))), name));
        }
}


double GDInstructionState_objectSeconds(GDInstructionState* this, GDGameLayer* layer, const char* name) {
        return J_X(J_X(J_X(({ auto jo1 = J_X(J_X(GDInstructionState_objectTimer(this, layer, name))); ({ void* c23_receiver = (void*) (jo1); ((typeof(&GDInstructionState_ObjectTimer_elapsed)) java_virtual_method(c23_receiver, "elapsed", "elapsed(long|)", (void*) &GDInstructionState_ObjectTimer_elapsed))(c23_receiver, J_F(this->sceneMillis)); }); })) * 0.001));
}


int64_t GDInstructionState_sceneTime(GDInstructionState* this) {
        return J_X(J_F(this->sceneMillis));
}


bool GDInstructionState_cursorMoving(GDInstructionState* this, int32_t x, int32_t y) {
        if (J_X(J_F(this->cursorSampleFrame) != J_F(this->frameIndex))) {
            J_S(J_SET(this->cursorSampleFrame, J_F(this->frameIndex)));
            J_S(J_SET(this->movedCursor, J_X(J_X(J_F(this->cursorX) != x) || J_X(J_F(this->cursorY) != y))));
            J_S(J_SET(this->cursorX, x));
            J_S(J_SET(this->cursorY, y));
            if (J_F(this->movedCursor)) {
                J_S(J_SET(this->lastCursorMotion, J_F(this->sceneMillis)));
            }
        }
        return J_X(J_F(this->movedCursor));
}


bool GDInstructionState_cursorStill(GDInstructionState* this, int32_t x, int32_t y, double seconds) {
        return J_X(J_X(J_X(!J_X(((typeof(&GDInstructionState_cursorMoving)) java_virtual_method(this, "cursorMoving", "cursorMoving(int|int|)", (void*) &GDInstructionState_cursorMoving))(this, x, y))) && J_X(((double) (J_X(J_F(this->sceneMillis) - J_F(this->lastCursorMotion)))) >= seconds * 1000.0)));
}


// synchronized
void GDInstructionState_afterSeconds3_1(GDInstructionState* this, double seconds, Runnable* action) {
    const void* c23_monitor __attribute__((cleanup(java_monitor_leave))) = this; java_monitor_enter(c23_monitor);
        J_S(ArrayList_add(J_F(this->deferred), J_X(({ GDInstructionState_DeferredCall_staticInit(); GDInstructionState_DeferredCall_new(J_X(J_F(this->sceneMillis) + J_X(JAVA_MAX(0LL, J_X(JAVA_ROUND(seconds * 1000.0))))), action); }))));
}


// Java overloaded method: C needs a different name
void GDInstructionState_afterSeconds3_2(GDInstructionState* this, double seconds, GDNode* action) {
        J_S(GDInstructionState_afterSeconds(this, seconds, J_X(GDInstructionState_Anon1_initFields(GDInstructionState_Anon1_alloc(this, action)))));
}


static void GDInstructionState_resumeDueCalls(GDInstructionState* this) {
        J_VAR0(ArrayList*, ready);
        { J_VAR(const void*, c23_held, this); const void* c23_monitor __attribute__((cleanup(java_monitor_leave))) = c23_held; java_monitor_enter(c23_monitor);
            if (J_X(ArrayList_isEmpty(J_F(this->deferred)))) {
                return;
            }
            J_S(J_SETV(ready, J_X(ArrayList_new())));
            for (int32_t i = 0; J_X(i < J_X(ArrayList_size(J_F(this->deferred)))); ) {
                if (J_X(({ auto jo1 = J_X(J_L((J_X(((GDInstructionState_DeferredCall*) J_X(ArrayList_get(J_F(this->deferred), i)))))->due)); (bool) (jo1 <= J_F(this->sceneMillis)); }))) {
                    J_S(ArrayList_add(ready, J_X(ArrayList_remove(J_F(this->deferred), i))));
                } else {
                    i++;
                }
            }
        }
        {
            J_VAR(void*, java_iterable_7, (void*) (ready));
            J_VAR(void*, java_iterator_7, java_is_array(java_iterable_7) ? nullptr : java_iterator_of(java_iterable_7));
            const int32_t java_length_7 = java_iterator_7 == nullptr ? java_array_length(java_iterable_7) : 0;
            for (int32_t java_index_7 = 0; java_iterator_7 == nullptr ? java_index_7 < java_length_7 : java_iterator_hasNext(java_iterator_7); java_index_7++) {
                J_VAR(GDInstructionState_DeferredCall*, call, java_iterator_7 == nullptr ? J_F(((GDInstructionState_DeferredCall**) java_iterable_7)[java_index_7]) : (GDInstructionState_DeferredCall*) java_iterator_next(java_iterator_7));
            J_S(Runnable_run(J_F(call->action)));
            }
        }
}


void GDInstructionState_removeTimer(GDInstructionState* this, const char* timer) {
        J_S(HashMap_remove(J_F(this->timerStarts), timer));
        J_S(HashMap_remove(J_F(this->pausedTimers), timer));
}


bool GDInstructionState_timerPaused(GDInstructionState* this, const char* timer) {
        return J_X(J_X(HashMap_containsKey(J_F(this->pausedTimers), timer)));
}


void GDInstructionState_pauseTimer(GDInstructionState* this, const char* timer, bool paused) {
        if (paused) {
            J_S(HashMap_putIfAbsent(J_F(this->pausedTimers), timer, J_F(this->sceneMillis)));
        } else if (J_X(HashMap_containsKey(J_F(this->pausedTimers), timer))) {
            int64_t duration = J_X(J_X(({ auto jo1 = J_X(J_F(this->sceneMillis)); jo1 - J_X(((int64_t) java_unbox_int64(J_X(HashMap_remove(J_F(this->pausedTimers), timer))))); })));
            J_S(HashMap_put(J_F(this->timerStarts), timer, J_X(J_X(((int64_t) java_unbox_int64(J_X(HashMap_getOrDefault(J_F(this->timerStarts), timer, 0LL))))) + duration)));
        }
}


void GDInstructionState_resetTimer(GDInstructionState* this, const char* timer) {
        J_S(HashMap_remove(J_F(this->pausedTimers), timer));
        J_S(HashMap_put(J_F(this->timerStarts), timer, J_F(this->sceneMillis)));
}


bool GDInstructionState_repeatEvery(GDInstructionState* this, const char* timer, double interval) {
        J_S(HashMap_putIfAbsent(J_F(this->timerStarts), timer, J_F(this->sceneMillis)));
        if (J_X(J_X(((typeof(&GDInstructionState_timerSeconds)) java_virtual_method(this, "timerSeconds", "timerSeconds(String|)", (void*) &GDInstructionState_timerSeconds))(this, timer)) < interval)) {
            return false;
        }
        J_S(((typeof(&GDInstructionState_resetTimer)) java_virtual_method(this, "resetTimer", "resetTimer(String|)", (void*) &GDInstructionState_resetTimer))(this, timer));
        return true;
}


double GDInstructionState_timerSeconds(GDInstructionState* this, const char* timer) {
        return J_X(J_X((J_X(({ auto jo1 = J_X(J_X(((int64_t) java_unbox_int64(J_X(HashMap_getOrDefault(J_F(this->pausedTimers), timer, J_F(this->sceneMillis))))))); jo1 - J_X(((int64_t) java_unbox_int64(J_X(HashMap_getOrDefault(J_F(this->timerStarts), timer, 0LL))))); }))) * 0.001));
}


void GDInstructionState_recordFrame(GDInstructionState* this, int64_t now) {
        if (J_X(J_X(!J_X(ArrayDeque_isEmpty(J_F(this->frameTimes)))) && J_X(now < J_X(((int64_t) java_unbox_int64(J_X(ArrayDeque_getLast(J_F(this->frameTimes))))))))) {
            J_S(ArrayDeque_clear(J_F(this->frameTimes)));
        }
        int64_t duration = J_X(J_X((J_X(ArrayDeque_isEmpty(J_F(this->frameTimes))) ? 0 : J_X(now - J_X(((int64_t) java_unbox_int64(J_X(ArrayDeque_getFirst(J_F(this->frameTimes))))))))));
        if (duration > 0LL) {
            J_S(J_SET(this->framesPerSecond, J_X(J_X(((double) J_X(ArrayDeque_size(J_F(this->frameTimes)))) * 1000.0) / ((double) duration))));
        }
        while (J_X(J_X(!J_X(ArrayDeque_isEmpty(J_F(this->frameTimes)))) && J_X(J_X(((int64_t) java_unbox_int64(J_X(ArrayDeque_getFirst(J_F(this->frameTimes)))))) < now - 1000LL))) {
            J_S(ArrayDeque_removeFirst(J_F(this->frameTimes)));
        }
        J_S(ArrayDeque_addLast(J_F(this->frameTimes), now));
}


double GDInstructionState_frameRate(GDInstructionState* this) {
        return J_X(J_F(this->framesPerSecond));
}


// throws Exception
void GDInstructionState_showFrameRate(GDInstructionState* this, BasicArrayList* labels, const char* prefix, int32_t decimals) {
        double factor = J_X(J_X(pow(10, J_X(JAVA_MAX(0, decimals)))));
        double rounded = J_X(J_X(J_X(JAVA_ROUND(J_X(J_F(this->framesPerSecond) * factor))) / factor));
        J_VAR(const char*, value, J_X((decimals <= 0 ? J_X(java_string_of(J_X(java_double_to_int64(rounded)))) : J_X(java_string_of(rounded)))));
        if (J_X(decimals > 0 && J_X(J_X(java_string_indexOf(value, u'.')) >= 0))) {
            while (J_X(J_X(J_X(({ auto jo1 = J_X(J_X(((int32_t) strlen(value)))); jo1 - J_X(java_string_indexOf(value, u'.')); })) - 1) < decimals)) {
                J_S(J_SETV(value, java_concat(value, "0")));
            }
        }
        J_VAR(const char*, text, J_X(java_concat(prefix, value)));
        for (int32_t i = 0; J_X(i < J_X(({ void* c23_receiver = (void*) (labels); ((typeof(&BasicArrayList_size)) java_virtual_method(c23_receiver, "size", "size()", (void*) &BasicArrayList_size))(c23_receiver); }))); i++) {
            J_VAR(GDGameLayer*, label, J_X(((GDGameLayer*) J_X(({ void* c23_receiver = (void*) (labels); ((typeof(&BasicArrayList_get)) java_virtual_method(c23_receiver, "get", "get(int|)", (void*) &BasicArrayList_get))(c23_receiver, i); })))));
            if (J_X(!J_X(java_string_equals(text, J_X(({ void* c23_receiver = (void*) (label); ((typeof(&GDGameLayer_Text)) java_virtual_method(c23_receiver, "Text", "Text()", (void*) &GDGameLayer_Text))(c23_receiver); })))))) {
                J_S(GDGameLayer_setText(label, text));
            }
        }
}


int64_t GDInstructionState_frameIndex(GDInstructionState* this) {
        return J_X(J_F(this->frameIndex));
}


int64_t GDInstructionState_beginFrame2(GDInstructionState* this, int64_t elapsed) {
        return J_X(J_X(((typeof(&GDInstructionState_beginFrame3)) java_virtual_method(this, "beginFrame@3", "beginFrame(long|int|)", (void*) &GDInstructionState_beginFrame3))(this, elapsed, 0)));
}


// Java overloaded method: C needs a different name
int64_t GDInstructionState_beginFrame3(GDInstructionState* this, int64_t elapsed, int32_t minimumFPS) {
        this->frameIndex++;
        J_S(J_SET(this->dialogueDelta, J_X(J_X(JAVA_MAX(0, J_X(JAVA_MIN(elapsed, 100)))) / 1000.0)));
        {
            J_VAR(void*, java_iterable_7, (void*) (J_F(this->viewControls)));
            J_VAR(void*, java_iterator_7, java_is_array(java_iterable_7) ? nullptr : java_iterator_of(java_iterable_7));
            const int32_t java_length_7 = java_iterator_7 == nullptr ? java_array_length(java_iterable_7) : 0;
            for (int32_t java_index_7 = 0; java_iterator_7 == nullptr ? java_index_7 < java_length_7 : java_iterator_hasNext(java_iterator_7); java_index_7++) {
                J_VAR(GDGameLayer*, control, java_iterator_7 == nullptr ? J_F(((GDGameLayer**) java_iterable_7)[java_index_7]) : (GDGameLayer*) java_iterator_next(java_iterator_7));
            J_S(({ void* c23_receiver = (void*) (J_F(control->viewControl)); ((typeof(&GDViewControl_beginFrame)) java_virtual_method(c23_receiver, "beginFrame", "beginFrame()", (void*) &GDViewControl_beginFrame))(c23_receiver); }));
            }
        }
        J_S(J_SET(this->sampled, false));
        J_S(HashMap_clear(J_F(this->layerDeltas)));
        double bounded = J_X(J_X((minimumFPS > 0 ? J_X(JAVA_MIN(elapsed, 1000.0 / ((double) minimumFPS))) : elapsed)));
        double scaled = J_X(J_X(J_X(bounded * J_F(this->timeScale)) + J_F(this->sceneRemainder)));
        int64_t delta = J_X(J_X(java_double_to_int64(scaled)));
        J_S(J_SET(this->sceneRemainder, scaled - ((double) delta)));
        this->sceneMillis += delta;
        J_S(({ void* c23_receiver = (void*) (J_F(this->vibration)); ((typeof(&GDDeviceVibration_advance2)) java_virtual_method(c23_receiver, "advance@2", "advance(long|)", (void*) &GDDeviceVibration_advance2))(c23_receiver, elapsed); }));
        J_S(({ void* c23_receiver = (void*) (J_LS(GDInstructionState_staticInit(), GDInstructionState_orientationSource)); ((typeof(&GDInstructionState_OrientationSource_update)) java_virtual_method(c23_receiver, "update", "update(GDInstructionState|boolean|)", (void*) &GDInstructionState_OrientationSource_update))(c23_receiver, this, J_F(this->orientationListening)); }));
        J_S(GDInstructionState_keyboardOrientation(this, elapsed));
        return delta;
}


int64_t GDInstructionState_layerDelta(GDInstructionState* this, const char* layer, int64_t elapsed) {
        if (J_X(!J_X(HashMap_containsKey(J_F(this->layerTimeScale), layer)))) {
            return elapsed;
        }
        if (J_X(!J_X(HashMap_containsKey(J_F(this->layerDeltas), layer)))) {
            double scaled = J_X(J_X(({ auto jo1 = J_X(J_X(elapsed * J_X(((double) java_unbox_double(J_X(HashMap_get(J_F(this->layerTimeScale), layer))))))); jo1 + J_X(((double) java_unbox_double(J_X(HashMap_getOrDefault(J_F(this->layerRemainders), layer, 0.0))))); })));
            int64_t delta = J_X(J_X(java_double_to_int64(scaled)));
            J_S(HashMap_put(J_F(this->layerRemainders), layer, scaled - ((double) delta)));
            J_S(HashMap_put(J_F(this->layerDeltas), layer, delta));
        }
        return J_X(J_X(((int64_t) java_unbox_int64_nullable(J_X(HashMap_get(J_F(this->layerDeltas), layer))))));
}


void GDInstructionState_open(GDInstructionState* this) {
        J_S(({ void* c23_receiver = (void*) (J_X(GDPointer_getInstance())); ((typeof(&GDPointer_watchButtons)) java_virtual_method(c23_receiver, "watchButtons", "watchButtons()", (void*) &GDPointer_watchButtons))(c23_receiver); }));
        J_S(J_SET(this->sceneStarted, J_X(!J_F(this->opened))));
        J_S(J_SET(this->resumed, J_F(this->opened)));
        J_S(J_SET(this->opened, true));
}


GDFlash* GDInstructionState_flash(GDInstructionState* this, GDGameLayer* layer, const char* behavior, const char* kind, double period) {
        if (J_X(!J_X(WeakHashMap_containsKey(J_F(this->flashes), layer)))) {
            J_S(({ auto jo1 = J_X(layer); WeakHashMap_put(J_F(this->flashes), jo1, J_X(HashMap_new())); }));
        }
        J_VAR(HashMap*, group, J_X(WeakHashMap_get(J_F(this->flashes), layer)));
        if (J_X(!J_X(HashMap_containsKey(group, behavior)))) {
            J_S(HashMap_put(group, behavior, J_X(GDFlash_new(kind, period))));
        }
        return J_X(J_X(HashMap_get(group, behavior)));
}


// throws Exception
void GDInstructionState_updateFlash(GDInstructionState* this, GDGameLayer* layer, const char* behavior, const char* kind, double period, int64_t delta) {
        J_S(({ auto jo1 = J_X(J_X(((typeof(&GDInstructionState_flash)) java_virtual_method(this, "flash", "flash(GDGameLayer|String|String|double|)", (void*) &GDInstructionState_flash))(this, layer, behavior, kind, period))); ({ void* c23_receiver = (void*) (jo1); ((typeof(&GDFlash_step)) java_virtual_method(c23_receiver, "step", "step(GDGameLayer|GDInstructionState|long|)", (void*) &GDFlash_step))(c23_receiver, layer, this, delta); }); }));
}


// throws Exception
const char** GDInstructionState_childKeys(GDInstructionState* this, GDSceneGlobals* scene, const char* path) {
        return J_X(J_X(({ void* c23_receiver = (void*) (J_F(this->variables)); ((typeof(&GDInstructionVariables_childKeys)) java_virtual_method(c23_receiver, "childKeys", "childKeys(Any|String|)", (void*) &GDInstructionVariables_childKeys))(c23_receiver, scene, path); })));
}


// throws Exception
bool GDInstructionState_bindNestedChild(GDInstructionState* this, GDSceneGlobals* scene, const char* path, const char* key, const char* keyVariable, const char* valueVariable) {
        return J_X(J_X(((typeof(&GDInstructionState_bindChild)) java_virtual_method(this, "bindChild", "bindChild(GDSceneGlobals|Any|String|String|String|)", (void*) &GDInstructionState_bindChild))(this, scene, J_X(({ void* c23_receiver = (void*) (J_F(this->variables)); ((typeof(&GDInstructionVariables_get)) java_virtual_method(c23_receiver, "get", "get(Any|String|)", (void*) &GDInstructionVariables_get))(c23_receiver, scene, path); })), key, keyVariable, valueVariable)));
}


// throws Exception
const char** GDInstructionState_structureKeys(GDInstructionState* this, void* structure, const char** declared) {
        return J_X(J_X(({ void* c23_receiver = (void*) (J_F(this->variables)); ((typeof(&GDInstructionVariables_structureKeys)) java_virtual_method(c23_receiver, "structureKeys", "structureKeys(Any|String[]|)", (void*) &GDInstructionVariables_structureKeys))(c23_receiver, structure, declared); })));
}


// throws Exception
int32_t GDInstructionState_childCount(GDInstructionState* this, GDSceneGlobals* scene, const char* name) {
        return J_X(J_X(({ void* c23_receiver = (void*) (J_F(this->variables)); ((typeof(&GDInstructionVariables_count)) java_virtual_method(c23_receiver, "count", "count(Any|String|)", (void*) &GDInstructionVariables_count))(c23_receiver, scene, name); })));
}


// throws Exception
bool GDInstructionState_bindArrayChild(GDInstructionState* this, GDSceneGlobals* scene, const char* name, int32_t index, const char* keyVariable, const char* valueVariable) {
        J_VAR(void*, children, J_X(({ void* c23_receiver = (void*) (J_F(this->variables)); ((typeof(&GDInstructionVariables_get)) java_virtual_method(c23_receiver, "get", "get(Any|String|)", (void*) &GDInstructionVariables_get))(c23_receiver, scene, name); })));
        J_VAR(const char*, key, J_X(java_string_of(index)));
        if (J_X(!J_X(({ void* c23_receiver = (void*) (J_F(this->variables)); ((typeof(&GDInstructionVariables_has)) java_virtual_method(c23_receiver, "has", "has(Any|String|)", (void*) &GDInstructionVariables_has))(c23_receiver, children, key); })))) {
            return false;
        }
        if (J_X(!J_X((keyVariable[0] == '\0')))) {
            J_S(({ void* c23_receiver = (void*) (J_F(this->variables)); ((typeof(&GDInstructionVariables_set)) java_virtual_method(c23_receiver, "set", "set(Any|String|Any|)", (void*) &GDInstructionVariables_set))(c23_receiver, scene, keyVariable, J_X(JAVA_BOX(index))); }));
        }
        if (J_X(!J_X((valueVariable[0] == '\0')))) {
            J_S(({ void* c23_receiver = (void*) (J_F(this->variables)); ((typeof(&GDInstructionVariables_set)) java_virtual_method(c23_receiver, "set", "set(Any|String|Any|)", (void*) &GDInstructionVariables_set))(c23_receiver, scene, valueVariable, J_X(({ void* c23_receiver = (void*) (J_F(this->variables)); ((typeof(&GDInstructionVariables_get)) java_virtual_method(c23_receiver, "get", "get(Any|String|)", (void*) &GDInstructionVariables_get))(c23_receiver, children, key); }))); }));
        }
        return true;
}


// throws Exception
bool GDInstructionState_bindChild(GDInstructionState* this, GDSceneGlobals* scene, void* structure, const char* key, const char* keyVariable, const char* valueVariable) {
        if (J_X(!J_X(({ void* c23_receiver = (void*) (J_F(this->variables)); ((typeof(&GDInstructionVariables_has)) java_virtual_method(c23_receiver, "has", "has(Any|String|)", (void*) &GDInstructionVariables_has))(c23_receiver, structure, key); })))) {
            return false;
        }
        J_S(({ void* c23_receiver = (void*) (J_F(this->variables)); ((typeof(&GDInstructionVariables_set)) java_virtual_method(c23_receiver, "set", "set(Any|String|Any|)", (void*) &GDInstructionVariables_set))(c23_receiver, scene, keyVariable, key); }));
        J_S(({ void* c23_receiver = (void*) (J_F(this->variables)); ((typeof(&GDInstructionVariables_set)) java_virtual_method(c23_receiver, "set", "set(Any|String|Any|)", (void*) &GDInstructionVariables_set))(c23_receiver, scene, valueVariable, J_X(({ void* c23_receiver = (void*) (J_F(this->variables)); ((typeof(&GDInstructionVariables_get)) java_virtual_method(c23_receiver, "get", "get(Any|String|)", (void*) &GDInstructionVariables_get))(c23_receiver, structure, key); }))); }));
        return true;
}


bool GDInstructionState_hasPhysics(GDInstructionState* this) {
        return J_X(J_X(!J_X(ArrayList_isEmpty(J_F(this->worlds)))));
}


GDJointConnector* GDInstructionState_jointConnector(GDInstructionState* this, GDGameLayer* marker) {
        if (J_X(!J_X(WeakHashMap_containsKey(J_F(this->jointConnectors), marker)))) {
            J_S(WeakHashMap_put(J_F(this->jointConnectors), marker, J_X(GDJointConnector_new())));
        }
        return J_X(J_X(WeakHashMap_get(J_F(this->jointConnectors), marker)));
}


// throws Exception
void GDInstructionState_placeExternalLayout(GDInstructionState* this, GDSceneGlobals* scene, GDGlobals* game, GDNode* layout, const char* x, const char* y) {
        int32_t priorX = J_X(J_F(this->externalX));
        int32_t priorY = J_X(J_F(this->externalY));
        {
        JAVA_TRY_BEGIN(jtry3);
        if (setjmp(jtry3.jumpBuffer) == 0) {
            J_S(J_SET(this->externalX, J_X(JAVA_TO_INT32(J_X(JAVA_ROUND(J_X(((typeof(&GDInstructionState_readDecimal)) java_virtual_method(this, "readDecimal", "readDecimal(GDSceneGlobals|GDGlobals|String|)", (void*) &GDInstructionState_readDecimal))(this, scene, game, x))))))));
            J_S(J_SET(this->externalY, J_X(JAVA_TO_INT32(J_X(JAVA_ROUND(J_X(((typeof(&GDInstructionState_readDecimal)) java_virtual_method(this, "readDecimal", "readDecimal(GDSceneGlobals|GDGlobals|String|)", (void*) &GDInstructionState_readDecimal))(this, scene, game, y))))))));
            J_S(({ void* c23_receiver = (void*) (layout); ((typeof(&GDNode_process)) java_virtual_method(c23_receiver, "process", "process()", (void*) &GDNode_process))(c23_receiver); }));
        }
        java_try_leave(&jtry3);
        {
            J_S(J_SET(this->externalX, priorX));
            J_S(J_SET(this->externalY, priorY));
        }
        java_try_rethrow(&jtry3);
        }
}


void GDInstructionState_offsetExternalObject(GDInstructionState* this, GDObject* anyType) {
        J_S(GDObject_setX(anyType, J_X(J_X(({ void* c23_receiver = (void*) (anyType); ((typeof(&GDObject_X)) java_virtual_method(c23_receiver, "X", "X()", (void*) &GDObject_X))(c23_receiver); })) + J_F(this->externalX))));
        J_S(GDObject_setY(anyType, J_X(J_X(({ void* c23_receiver = (void*) (anyType); ((typeof(&GDObject_Y)) java_virtual_method(c23_receiver, "Y", "Y()", (void*) &GDObject_Y))(c23_receiver); })) + J_F(this->externalY))));
}


GDPhysicsWorld* GDInstructionState_physics(GDInstructionState* this) {
        if (J_X(ArrayList_isEmpty(J_F(this->worlds)))) {
            J_S(ArrayList_add(J_F(this->worlds), J_X(GDPhysicsWorld_new())));
        }
        return J_X(J_X(ArrayList_get(J_F(this->worlds), 0)));
}


static double GDInstructionState_physicsCoordinate(GDInstructionState* this, GDGameLayer* layer, GPoint* point, bool horizontal) {
        int32_t pixel = J_X(J_X((horizontal ? J_X(({ void* c23_receiver = (void*) (point); ((typeof(&GPoint_getX)) java_virtual_method(c23_receiver, "getX", "getX()", (void*) &GPoint_getX))(c23_receiver); })) : J_X(({ void* c23_receiver = (void*) (point); ((typeof(&GPoint_getY)) java_virtual_method(c23_receiver, "getY", "getY()", (void*) &GPoint_getY))(c23_receiver); })))));
        int32_t origin = J_X(J_X((horizontal ? J_F(layer->viewOriginX) : J_F(layer->viewOriginY))));
        if (J_X(J_F(layer->viewZoom) == 1.0)) {
            return ((double) (origin + pixel));
        }
        J_VAR(GDUtil*, util, J_X(GDUtil_getInstance()));
        double center = J_X(J_X(((double) (J_X((horizontal ? J_X(({ void* c23_receiver = (void*) (util); ((typeof(&GDUtil_SceneWindowWidth)) java_virtual_method(c23_receiver, "SceneWindowWidth", "SceneWindowWidth()", (void*) &GDUtil_SceneWindowWidth))(c23_receiver); })) : J_X(({ void* c23_receiver = (void*) (util); ((typeof(&GDUtil_SceneWindowHeight)) java_virtual_method(c23_receiver, "SceneWindowHeight", "SceneWindowHeight()", (void*) &GDUtil_SceneWindowHeight))(c23_receiver); })))))) * 0.5));
        return J_X(J_X(((double) origin) + center + J_X((((double) pixel) - center) / J_F(layer->viewZoom))));
}


int32_t GDInstructionState_physicsPress(GDInstructionState* this, GDGameLayer* layer) {
        {
            J_VAR(void*, java_iterable_7, (void*) (J_F(this->touchStarts)));
            J_VAR(void*, java_iterator_7, java_is_array(java_iterable_7) ? nullptr : java_iterator_of(java_iterable_7));
            const int32_t java_length_7 = java_iterator_7 == nullptr ? java_array_length(java_iterable_7) : 0;
            for (int32_t java_index_7 = 0; java_iterator_7 == nullptr ? java_index_7 < java_length_7 : java_iterator_hasNext(java_iterator_7); java_index_7++) {
                int32_t id = J_X(java_iterator_7 == nullptr ? J_F(((int32_t*) java_iterable_7)[java_index_7]) : (int32_t) java_unbox_int64_nullable(java_iterator_next(java_iterator_7)));
            if (J_X(!J_X(HashMap_containsKey(J_F(this->touchPoints), JAVA_BOX(id))))) {
                continue;
            }
            J_VAR(GPoint*, start, J_X(HashMap_get(J_F(this->pressedPoints), JAVA_BOX(id))));
            int32_t x = J_X(J_X(JAVA_TO_INT32(J_X(JAVA_ROUND(J_X(GDInstructionState_physicsCoordinate(this, layer, start, true)))))));
            int32_t y = J_X(J_X(JAVA_TO_INT32(J_X(JAVA_ROUND(J_X(GDInstructionState_physicsCoordinate(this, layer, start, false)))))));
            if (J_X(GDInstructionState_inside(this, layer, x, y))) {
                return id;
            }
            }
        }
        return J_X(J_F(GDInstructionState_NO_PHYSICS_POINTER));
}


bool GDInstructionState_physicsHeld(GDInstructionState* this, int32_t id) {
        return J_X(J_X(HashMap_containsKey(J_F(this->touchPoints), JAVA_BOX(id))));
}


double GDInstructionState_physicsPointer(GDInstructionState* this, GDGameLayer* layer, int32_t id, bool start, bool horizontal) {
        return J_X(J_X(({ auto jo1 = J_X(layer); GDInstructionState_physicsCoordinate(this, jo1, J_X((start ? J_X(HashMap_get(J_F(this->pressedPoints), JAVA_BOX(id))) : J_X(HashMap_get(J_F(this->touchPoints), JAVA_BOX(id))))), horizontal); })));
}


bool GDInstructionState_pointerReleased(GDInstructionState* this, const char* button) {
        int32_t code = J_X(J_X((J_X(java_string_equalsIgnoreCase("Right", button)) ? 3 : J_X((J_X(java_string_equalsIgnoreCase("Middle", button)) ? 2 : 1)))));
        return J_X(J_X(J_X(((typeof(&GDInstructionState_hasTouchEnded)) java_virtual_method(this, "hasTouchEnded", "hasTouchEnded()", (void*) &GDInstructionState_hasTouchEnded))(this)) && J_X(J_F(this->pressedButton) == code)));
}


static double GDInstructionState_followAxis(double current, double desired, double rate, int64_t elapsed) {
    GDInstructionState_staticInit();
        double speed = J_X(J_X(JAVA_MAX(0, J_X(JAVA_MIN(1, rate)))));
        return J_X(J_X(desired + J_X((current - desired) * J_X(pow(1.0 - speed, ((double) elapsed) * 0.001)))));
}


// throws Exception
GDWorldImage** GDInstructionState_worldImage(GDInstructionState* this, const char* resource) {
        if (J_X(!J_X(HashMap_containsKey(J_F(this->worldImages), resource)))) {
            J_S(HashMap_put(J_F(this->worldImages), resource, J_X(((GDWorldImage**) JAVA_ARRAY_FROM(GDWorldImage*, 1, (GDWorldImage*[]){ J_X(GDWorldImage_new(resource)) })))));
        }
        return J_X(J_X(HashMap_get(J_F(this->worldImages), resource)));
}


// throws Exception
void GDInstructionState_spriteEffect(GDInstructionState* this, GDGameLayer* layer, const char* resource, const char* name, const char* type, double size, const char* color) {
        J_VAR(GDWorldImage**, base, J_X(((typeof(&GDInstructionState_worldImage)) java_virtual_method(this, "worldImage", "worldImage(String|)", (void*) &GDInstructionState_worldImage))(this, resource)));
        if (J_X(!J_X((strcmp(J_X(HashMap_getOrDefault(J_X(((typeof(&GDInstructionState_effects)) java_virtual_method(this, "effects", "effects(GDGameLayer|)", (void*) &GDInstructionState_effects))(this, layer)), name, "false")), "true") == 0)))) {
            J_S(J_SET(layer->worldImage, base));
            return;
        }
        J_VAR(const char*, key, J_X(java_concat(J_X(java_concat(J_X(java_concat(J_X(java_concat(J_X(java_concat(J_X(java_concat(resource, "/")), type)), "/")), java_string_of(size))), "/")), color)));
        if (J_X(!J_X(HashMap_containsKey(J_F(this->worldImages), key)))) {
            J_S(HashMap_put(J_F(this->worldImages), key, J_X(((GDWorldImage**) JAVA_ARRAY_FROM(GDWorldImage*, 1, (GDWorldImage*[]){ J_X(({ auto jo1 = J_X(J_F((*JAVA_AT(base, 0)))); ({ void* c23_receiver = (void*) (jo1); ((typeof(&GDWorldImage_filter)) java_virtual_method(c23_receiver, "filter", "filter(String|int|int|)", (void*) &GDWorldImage_filter))(c23_receiver, type, J_X(JAVA_TO_INT32(J_X(JAVA_ROUND(size)))), J_X(GDInstruction_tintColor(color))); }); })) })))));
        }
        J_S(({ auto jo2 = J_X(layer); J_SET(jo2->worldImage, J_X(HashMap_get(J_F(this->worldImages), key))); }));
}


void GDInstructionState_limitFollow(GDInstructionState* this, const char* layer, int32_t left, int32_t top, int32_t right, int32_t bottom, int32_t width, int32_t height) {
        if (J_X(!J_X(HashMap_containsKey(J_F(this->followLimits), layer)))) {
            J_S(HashMap_put(J_F(this->followLimits), layer, J_X(JAVA_ARRAY_NEW(int32_t, 7))));
        }
        J_VAR(int32_t*, limits, J_X(HashMap_get(J_F(this->followLimits), layer)));
        J_S(J_SET((*JAVA_AT(limits, 0)), left));
        J_S(J_SET((*JAVA_AT(limits, 1)), top));
        J_S(J_SET((*JAVA_AT(limits, 2)), right));
        J_S(J_SET((*JAVA_AT(limits, 3)), bottom));
        J_S(J_SET((*JAVA_AT(limits, 4)), width));
        J_S(J_SET((*JAVA_AT(limits, 5)), height));
        J_S(J_SET((*JAVA_AT(limits, 6)), J_X(((int32_t) J_F(this->frameIndex)))));
}


int32_t GDInstructionState_projectedOrigin(GDInstructionState* this, const char* layer, bool horizontal) {
        if (J_X(!J_X(HashMap_containsKey(J_F(this->followedViews), layer)))) {
            return 0;
        }
        return J_X(J_X((horizontal ? J_X(((typeof(&GDInstructionState_cameraLeft)) java_virtual_method(this, "cameraLeft", "cameraLeft(String|)", (void*) &GDInstructionState_cameraLeft))(this, layer)) : J_X(((typeof(&GDInstructionState_cameraTop)) java_virtual_method(this, "cameraTop", "cameraTop(String|)", (void*) &GDInstructionState_cameraTop))(this, layer)))));
}


// throws Exception
void GDInstructionState_follow(GDInstructionState* this, BasicArrayList* layers, int32_t halfWidth, int32_t halfHeight, int64_t elapsed, bool horizontal, bool vertical, double offsetX, double offsetY, double left, double right, double up, double down) {
        if (J_X(J_X(({ void* c23_receiver = (void*) (layers); ((typeof(&BasicArrayList_size)) java_virtual_method(c23_receiver, "size", "size()", (void*) &BasicArrayList_size))(c23_receiver); })) == 0)) {
            return;
        }
        J_VAR(GDGameLayer*, target, J_X(((GDGameLayer*) J_X(({ void* c23_receiver = (void*) (layers); ((typeof(&BasicArrayList_get)) java_virtual_method(c23_receiver, "get", "get(int|)", (void*) &BasicArrayList_get))(c23_receiver, 0); })))));
        J_VAR(const char*, name, J_L(J_F(target->gdObject)->gdLayerName));
        double x = J_X(J_X((horizontal ? J_X(J_X(((double) J_X(({ void* c23_receiver = (void*) (J_F(target->gdObject)); ((typeof(&GDObject_CenterX)) java_virtual_method(c23_receiver, "CenterX", "CenterX()", (void*) &GDObject_CenterX))(c23_receiver); }))) + offsetX) - ((double) halfWidth)) : 0)));
        double y = J_X(J_X((vertical ? J_X(J_X(((double) J_X(({ void* c23_receiver = (void*) (J_F(target->gdObject)); ((typeof(&GDObject_CenterY)) java_virtual_method(c23_receiver, "CenterY", "CenterY()", (void*) &GDObject_CenterY))(c23_receiver); }))) + offsetY) - ((double) halfHeight)) : 0)));
        if (J_X(!J_X(HashMap_containsKey(J_F(this->followedViews), name)))) {
            J_S(HashMap_put(J_F(this->followedViews), name, J_X(((double*) JAVA_ARRAY_FROM(double, 2, (double[]){ x, y })))));
        }
        J_VAR(double*, view, J_X(HashMap_get(J_F(this->followedViews), name)));
        J_S(J_SET((*JAVA_AT(view, 0)), J_X(GDInstructionState_followAxis(J_F((*JAVA_AT(view, 0))), x, J_X((J_X(J_F((*JAVA_AT(view, 0))) > x) ? left : right)), elapsed))));
        J_S(J_SET((*JAVA_AT(view, 1)), J_X(GDInstructionState_followAxis(J_F((*JAVA_AT(view, 1))), y, J_X((J_X(J_F((*JAVA_AT(view, 1))) > y) ? up : down)), elapsed))));
        if (J_X(J_X(HashMap_containsKey(J_F(this->followLimits), name)) && J_X(({ auto jo1 = J_X(J_L((*JAVA_AT((J_X(((int32_t*) J_X(HashMap_get(J_F(this->followLimits), name))))), 6)))); (bool) (jo1 == J_X(((int32_t) J_F(this->frameIndex)))); })))) {
            J_VAR(int32_t*, limits, J_X(HashMap_get(J_F(this->followLimits), name)));
            J_S(J_SET((*JAVA_AT(view, 0)), ((double) J_X(GDInstruction_clamp(J_X(JAVA_TO_INT32(J_X(JAVA_ROUND(J_F((*JAVA_AT(view, 0))))))), J_F((*JAVA_AT(limits, 0))), J_F((*JAVA_AT(limits, 2))), J_F((*JAVA_AT(limits, 4))))))));
            J_S(J_SET((*JAVA_AT(view, 1)), ((double) J_X(GDInstruction_clamp(J_X(JAVA_TO_INT32(J_X(JAVA_ROUND(J_F((*JAVA_AT(view, 1))))))), J_F((*JAVA_AT(limits, 1))), J_F((*JAVA_AT(limits, 3))), J_F((*JAVA_AT(limits, 5))))))));
        }
        J_S(GDInstructionState_projectView(this, name, J_X(JAVA_TO_INT32(J_X(JAVA_ROUND(J_F((*JAVA_AT(view, 0))))))), J_X(JAVA_TO_INT32(J_X(JAVA_ROUND(J_F((*JAVA_AT(view, 1)))))))));
}


void GDInstructionState_easeView(GDInstructionState* this, const char* name, double left, double top, double targetZoom, double ratio) {
        J_S(J_SET(this->groupCamera, true));
        if (J_X(!J_X(HashMap_containsKey(J_F(this->followedViews), name)))) {
            J_S(HashMap_put(J_F(this->followedViews), name, J_X(({ auto jo1 = J_X(J_X(((typeof(&GDInstructionState_cameraLeft)) java_virtual_method(this, "cameraLeft", "cameraLeft(String|)", (void*) &GDInstructionState_cameraLeft))(this, name))); ((double*) JAVA_ARRAY_FROM(double, 2, (double[]){ ((double) jo1), ((double) J_X(((typeof(&GDInstructionState_cameraTop)) java_virtual_method(this, "cameraTop", "cameraTop(String|)", (void*) &GDInstructionState_cameraTop))(this, name))) })); }))));
        }
        J_VAR(double*, view, J_X(HashMap_get(J_F(this->followedViews), name)));
        J_S((*JAVA_AT(view, 0)) += J_X((J_X(left - J_F((*JAVA_AT(view, 0))))) * ratio));
        J_S((*JAVA_AT(view, 1)) += J_X((J_X(top - J_F((*JAVA_AT(view, 1))))) * ratio));
        J_S(GDInstructionState_projectView(this, name, J_X(JAVA_TO_INT32(J_X(JAVA_ROUND(J_F((*JAVA_AT(view, 0))))))), J_X(JAVA_TO_INT32(J_X(JAVA_ROUND(J_F((*JAVA_AT(view, 1)))))))));
        double zoom = J_X(J_X(((typeof(&GDInstructionState_cameraZoom)) java_virtual_method(this, "cameraZoom", "cameraZoom(String|)", (void*) &GDInstructionState_cameraZoom))(this, name)));
        J_S(((typeof(&GDInstructionState_setCameraZoom)) java_virtual_method(this, "setCameraZoom", "setCameraZoom(String|double|)", (void*) &GDInstructionState_setCameraZoom))(this, name, zoom + (targetZoom - zoom) * ratio));
}


void GDInstructionState_centerWorldView(GDInstructionState* this, const char* name, int32_t x, int32_t y) {
        if (J_X(!J_X(HashMap_containsKey(J_F(this->followedViews), name)))) {
            J_S(HashMap_put(J_F(this->followedViews), name, J_X(JAVA_ARRAY_NEW(double, 2))));
        }
        J_VAR(double*, view, J_X(HashMap_get(J_F(this->followedViews), name)));
        J_S(J_SET((*JAVA_AT(view, 0)), ((double) x)));
        J_S(J_SET((*JAVA_AT(view, 1)), ((double) y)));
        J_S(GDInstructionState_projectView(this, name, x, y));
}


static void GDInstructionState_projectView(GDInstructionState* this, const char* name, int32_t originX, int32_t originY) {
        J_S(HashMap_put(J_F(this->cameraX), name, originX));
        J_S(HashMap_put(J_F(this->cameraY), name, originY));
        for (int32_t index = 0; J_X(index < J_X(({ void* c23_receiver = (void*) (J_F(this->layerManager)); ((typeof(&LayerManager_getSize)) java_virtual_method(c23_receiver, "getSize", "getSize()", (void*) &LayerManager_getSize))(c23_receiver); }))); index++) {
            if (J_X(java_instanceof(J_X(({ void* c23_receiver = (void*) (J_F(this->layerManager)); ((typeof(&LayerManager_getLayerAt)) java_virtual_method(c23_receiver, "getLayerAt", "getLayerAt(int|)", (void*) &LayerManager_getLayerAt))(c23_receiver, index); })), "GDGameLayer"))) {
                J_VAR(GDGameLayer*, item, J_X(((GDGameLayer*) J_X(({ void* c23_receiver = (void*) (J_F(this->layerManager)); ((typeof(&LayerManager_getLayerAt)) java_virtual_method(c23_receiver, "getLayerAt", "getLayerAt(int|)", (void*) &LayerManager_getLayerAt))(c23_receiver, index); })))));
                if (J_X(java_string_equals(name, J_L(J_F(item->gdObject)->gdLayerName)))) {
                    J_S(J_SET(item->viewOriginX, originX));
                    J_S(J_SET(item->viewOriginY, originY));
                    if (J_X(HashSet_contains(J_F(this->dungeonLayers), name))) {
                        J_S(J_SET(item->viewZoom, J_X(((typeof(&GDInstructionState_cameraZoom)) java_virtual_method(this, "cameraZoom", "cameraZoom(String|)", (void*) &GDInstructionState_cameraZoom))(this, name))));
                    }
                }
            }
        }
}


void GDInstructionState_reset(GDInstructionState* this) {
        this->frameIndex++;
        J_S(HashMap_clear(J_F(this->touchSticks)));
        J_S(J_SET(this->initialDepthChecked, false));
        J_S(J_SET(this->initialDepthPending, false));
        J_S(J_SET(this->selectorStart, ((int64_t) (-1))));
        J_S(({ void* c23_receiver = (void*) (J_F(this->quests)); ((typeof(&GDQuestUI_reset)) java_virtual_method(c23_receiver, "reset", "reset()", (void*) &GDQuestUI_reset))(c23_receiver); }));
        J_S(WeakHashMap_clear(J_F(this->orbits)));
        J_S(HashMap_clear(J_F(this->sceneFractions)));
        J_S(WeakHashMap_clear(J_F(this->attachments)));
        J_S(WeakHashMap_clear(J_F(this->oscillations)));
        J_S(J_SET(J_F(this->objectSwipe)->enabled, false));
        J_S(J_SET(J_F(this->objectSwipe)->active, false));
        J_S(J_SET(J_F(this->objectSwipe)->endFrame, -1));
        J_S(WeakHashMap_clear(J_F(this->attracted)));
        J_S(J_SET(J_F(this->swipe)->enabled, false));
        J_S(J_SET(J_F(this->swipe)->active, false));
        J_S(J_SET(J_F(this->swipe)->endFrame, -1));
        J_S(J_SET(J_F(this->swipe)->start, 0));
        J_S(J_SET(J_F(this->swipe)->end, 0));
        J_S(J_SET(J_F(this->swipe)->x, J_X((J_SET(J_F(this->swipe)->lastX, 0)))));
        J_S(J_SET(J_F(this->swipe)->y, J_X((J_SET(J_F(this->swipe)->lastY, 0)))));
        J_S(J_SET(J_F(this->swipe)->layer, ""));
        J_S(J_SET(this->groupCamera, false));
        J_S(HashMap_clear(J_F(this->followedViews)));
        J_S(HashMap_clear(J_F(this->followLimits)));
        J_S(HashMap_clear(J_F(this->worldImages)));
        J_S(({ void* c23_receiver = (void*) (J_F(this->noise)); ((typeof(&GDNoise2D_setSeed)) java_virtual_method(c23_receiver, "setSeed", "setSeed(int|)", (void*) &GDNoise2D_setSeed))(c23_receiver, 0); }));
        J_S(HashMap_clear(J_F(this->noiseFrequencies)));
        J_S(HashMap_clear(J_F(this->noiseOctaves)));
        J_S(WeakHashMap_clear(J_F(this->fieldPaths)));
        J_S(ArrayList_clear(J_F(this->strokeLayers)));
        J_S(HashMap_clear(J_F(this->noisePersistence)));
        J_S(HashMap_clear(J_F(this->noiseLacunarity)));
        J_S(J_SET(this->cameraPitch, 0.0));
        J_S(J_SET(this->cameraYaw, 0.0));
        J_S(J_SET(this->hasViewRay, false));
        J_S(WeakHashMap_clear(J_F(this->switches)));
        J_S(WeakHashMap_clear(J_F(this->previousSwitches)));
        J_S(J_SET(this->selectedTool, "None"));
        J_S(HashMap_clear(J_F(this->shadows)));
        J_S(({ void* c23_receiver = (void*) (J_F(this->panelControls)); ((typeof(&GDPanelControls_reset)) java_virtual_method(c23_receiver, "reset", "reset()", (void*) &GDPanelControls_reset))(c23_receiver); }));
        J_S(HashMap_clear(J_F(this->joystickPads)));
        J_S(HashMap_clear(J_F(this->stickAngles)));
        J_S(({ void* c23_receiver = (void*) (J_F(this->eventForces)); ((typeof(&GDEventForces_reset)) java_virtual_method(c23_receiver, "reset", "reset()", (void*) &GDEventForces_reset))(c23_receiver); }));
        J_S(WeakHashMap_clear(J_F(this->sliderValues)));
        J_S(WeakHashMap_clear(J_F(this->sliderMaximum)));
        J_S(HashMap_clear(J_F(this->controlPointers)));
        J_S(ArrayList_clear(J_F(this->viewControls)));
        J_S(J_SET(this->sampled, false));
        J_S(WeakHashMap_clear(J_F(this->disabledBehaviors)));
        J_S(({ void* c23_receiver = (void*) (J_F(this->lights)); ((typeof(&GDLightMap_reset)) java_virtual_method(c23_receiver, "reset", "reset()", (void*) &GDLightMap_reset))(c23_receiver); }));
        J_S(({ void* c23_receiver = (void*) (J_F(this->topDown)); ((typeof(&GDTopDownMotion_reset)) java_virtual_method(c23_receiver, "reset", "reset()", (void*) &GDTopDownMotion_reset))(c23_receiver); }));
        J_S(({ void* c23_receiver = (void*) (J_F(this->roomCamera)); ((typeof(&GDRoomCamera_reset)) java_virtual_method(c23_receiver, "reset", "reset()", (void*) &GDRoomCamera_reset))(c23_receiver); }));
        J_S(({ void* c23_receiver = (void*) (J_F(this->unitSelection)); ((typeof(&GDRtsSelection_reset)) java_virtual_method(c23_receiver, "reset", "reset()", (void*) &GDRtsSelection_reset))(c23_receiver); }));
        J_S(HashMap_clear(J_F(this->sliderNumbers)));
        J_S(({ void* c23_receiver = (void*) (J_F(this->paths)); ((typeof(&GDPathMotion_clear)) java_virtual_method(c23_receiver, "clear", "clear()", (void*) &GDPathMotion_clear))(c23_receiver); }));
        J_S(({ void* c23_receiver = (void*) (J_F(this->navigation)); ((typeof(&GDPathMotion_clear)) java_virtual_method(c23_receiver, "clear", "clear()", (void*) &GDPathMotion_clear))(c23_receiver); }));
        J_S(HashMap_clear(J_F(this->spritePoints)));
        J_S(WeakHashMap_clear(J_F(this->reflections)));
        J_S(HashMap_clear(J_F(this->releasedGroups)));
        J_S(WeakHashMap_clear(J_F(this->stacks)));
        J_S(({ void* c23_receiver = (void*) (J_F(this->dialogs)); ((typeof(&GDSettingsDialog_Values_clear)) java_virtual_method(c23_receiver, "clear", "clear()", (void*) &GDSettingsDialog_Values_clear))(c23_receiver); }));
        J_S(ArrayList_clear(J_F(this->bombCandidates)));
        J_S(WeakHashMap_clear(J_F(this->flipNames)));
        J_S(WeakHashMap_clear(J_F(this->flashes)));
        J_S(({ void* c23_receiver = (void*) (J_F(this->platforms)); ((typeof(&GDPlatformMotion_reset)) java_virtual_method(c23_receiver, "reset", "reset()", (void*) &GDPlatformMotion_reset))(c23_receiver); }));
        J_S(({ void* c23_receiver = (void*) (J_F(this->hedgehog)); ((typeof(&GDHedgehogMotion_reset)) java_virtual_method(c23_receiver, "reset", "reset()", (void*) &GDHedgehogMotion_reset))(c23_receiver); }));
        J_S(ArrayList_clear(J_F(this->worlds)));
        this->generation++;
        J_S(J_SET(this->opened, false));
        J_S(J_SET(this->resumed, false));
        J_S(J_SET(this->touchStarted, false));
        J_S(ArrayList_clear(J_F(this->touchStarts)));
        J_S(HashSet_clear(J_F(this->touchEnds)));
        J_S(HashSet_clear(J_F(this->dropped)));
        J_S(HashMap_clear(J_F(this->eventNumbers)));
        J_S(ArrayList_clear(J_F(this->clickStarts)));
        J_S(ArrayList_clear(J_F(this->clickEnds)));
        J_S(J_SET(this->clickedObject, ""));
        J_S(J_SET(this->timeScale, 1.0));
        J_S(HashMap_clear(J_F(this->drags)));
        J_S(WeakHashMap_clear(J_F(this->dragOrigins)));
        J_S(HashMap_clear(J_F(this->dragReturns)));
        J_S(HashSet_clear(J_F(this->cancelledDrags)));
        J_S(HashMap_clear(J_F(this->touchPoints)));
        J_S(({ void* c23_receiver = (void*) (J_F(this->relativePointer)); ((typeof(&GDRelativePointer_reset)) java_virtual_method(c23_receiver, "reset", "reset()", (void*) &GDRelativePointer_reset))(c23_receiver); }));
        J_S(HashSet_clear(J_F(this->down)));
        J_S(HashSet_clear(J_F(this->heldEvents)));
        J_S(HashSet_clear(J_F(this->pressed)));
        J_S(HashSet_clear(J_F(this->released)));
        J_S(HashSet_clear(J_F(this->releasedControllers)));
        J_S(HashMap_clear(J_F(this->controllerPresses)));
        J_S(HashMap_clear(J_F(this->controllerReleases)));
        J_S(HashMap_clear(J_F(this->heldButtons)));
        J_S(HashMap_clear(J_F(this->controllerDown)));
        J_S(J_SET(this->sceneStarted, false));
        {
            J_VAR(void*, java_iterable_7, (void*) (J_X(WeakHashMap_keySet(J_F(this->originalColors)))));
            J_VAR(void*, java_iterator_7, java_is_array(java_iterable_7) ? nullptr : java_iterator_of(java_iterable_7));
            const int32_t java_length_7 = java_iterator_7 == nullptr ? java_array_length(java_iterable_7) : 0;
            for (int32_t java_index_7 = 0; java_iterator_7 == nullptr ? java_index_7 < java_length_7 : java_iterator_hasNext(java_iterator_7); java_index_7++) {
                J_VAR(GDGameLayer*, layer, java_iterator_7 == nullptr ? J_F(((GDGameLayer**) java_iterable_7)[java_index_7]) : (GDGameLayer*) java_iterator_next(java_iterator_7));
            J_S(({ auto jo1 = J_X(J_F(layer->gdObject)); J_SET(jo1->basicColor, J_X(WeakHashMap_get(J_F(this->originalColors), layer))); }));
            J_S(({ void* c23_receiver = (void*) (layer); ((typeof(&GDGameLayer_setBasicColor)) java_virtual_method(c23_receiver, "setBasicColor", "setBasicColor(BasicColor|)", (void*) &GDGameLayer_setBasicColor))(c23_receiver, J_L(J_F(layer->gdObject)->basicColor)); }));
            }
        }
        J_S(WeakHashMap_clear(J_F(this->originalColors)));
        J_S(WeakHashMap_clear(J_F(this->effects)));
        J_S(HashMap_clear(J_F(this->cameraZooms)));
        J_S(HashSet_clear(J_F(this->dungeonLayers)));
        J_S(HashMap_clear(J_F(this->layersVisible)));
        J_S(WeakHashMap_clear(J_F(this->spawners)));
        J_S(WeakHashMap_clear(J_F(this->linkMotion)));
        J_S(HashMap_clear(J_F(this->cameraAngles)));
        J_S(HashMap_clear(J_F(this->cameraX)));
        J_S(HashMap_clear(J_F(this->cameraY)));
        J_S(({ void* c23_receiver = (void*) (J_F(this->tweens)); ((typeof(&GDPositionTweens_clear)) java_virtual_method(c23_receiver, "clear", "clear()", (void*) &GDPositionTweens_clear))(c23_receiver); }));
        J_S(HashMap_clear(J_F(this->layerTimeScale)));
        J_S(HashMap_clear(J_F(this->layerDeltas)));
        J_S(HashMap_clear(J_F(this->layerRemainders)));
        J_S(J_SET(this->sceneRemainder, 0.0));
        J_S(((typeof(&GDInstructionState_listenForOrientation)) java_virtual_method(this, "listenForOrientation", "listenForOrientation(boolean|)", (void*) &GDInstructionState_listenForOrientation))(this, false));
        J_S(({ void* c23_receiver = (void*) (J_F(this->saves)); ((typeof(&GDSceneSave_clear)) java_virtual_method(c23_receiver, "clear", "clear()", (void*) &GDSceneSave_clear))(c23_receiver); }));
        J_S(({ void* c23_receiver = (void*) (J_F(this->flock)); ((typeof(&GDFlock_clear)) java_virtual_method(c23_receiver, "clear", "clear()", (void*) &GDFlock_clear))(c23_receiver); }));
        J_S(HashMap_clear(J_F(this->titleClicks)));
        J_S(({ void* c23_receiver = (void*) (J_F(this->vibration)); ((typeof(&GDDeviceVibration_stop)) java_virtual_method(c23_receiver, "stop", "stop()", (void*) &GDDeviceVibration_stop))(c23_receiver); }));
        J_S(J_SET(this->sceneMillis, 0LL));
        J_S(WeakHashMap_clear(J_F(this->jointConnectors)));
        J_S(J_SET(this->cursorSampleFrame, ((int64_t) (-1))));
        J_S(J_SET(this->lastCursorMotion, 0LL));
        J_S(J_SET(this->cursorX, 0));
        J_S(J_SET(this->cursorY, 0));
        J_S(ArrayDeque_clear(J_F(this->frameTimes)));
        J_S(J_SET(this->framesPerSecond, 0.0));
        { J_VAR(const void*, c23_held, this); const void* c23_monitor __attribute__((cleanup(java_monitor_leave))) = c23_held; java_monitor_enter(c23_monitor);
            J_S(ArrayList_clear(J_F(this->deferred)));
        }
        J_S(HashMap_clear(J_F(this->timerStarts)));
        J_S(HashMap_clear(J_F(this->pausedTimers)));
        J_S(HashMap_clear(J_F(this->pressedPoints)));
        J_S(WeakHashMap_clear(J_F(this->objectTimers)));
        J_S(HashMap_clear(J_F(this->storage)));
        J_S(ArrayList_clear(J_F(this->fades)));
        J_S(ConcurrentLinkedQueue_clear(J_F(this->responses)));
        J_S(({ void* c23_receiver = (void*) (J_F(this->variables)); ((typeof(&GDInstructionVariables_reset)) java_virtual_method(c23_receiver, "reset", "reset()", (void*) &GDInstructionVariables_reset))(c23_receiver); }));
}


int32_t GDInstructionState_polledLetterMask(GDInstructionState* this) {
        return J_X(J_F(this->polledLetters));
}


const char* GDInstructionState_lastPressedKey(GDInstructionState* this) {
        J_S(J_SET(this->polledLetters, (1 << 26) - 1));
        if (J_X(!J_F(this->keySeen))) {
            return "";
        }
        if (J_X(J_F(this->lastPressedCode) == J_LS(Canvas_staticInit(), Canvas_UP))) {
            return "Up";
        }
        if (J_X(J_F(this->lastPressedCode) == J_LS(Canvas_staticInit(), Canvas_DOWN))) {
            return "Down";
        }
        if (J_X(J_F(this->lastPressedCode) == J_LS(Canvas_staticInit(), Canvas_LEFT))) {
            return "Left";
        }
        if (J_X(J_F(this->lastPressedCode) == J_LS(Canvas_staticInit(), Canvas_RIGHT))) {
            return "Right";
        }
        if (J_X(J_F(this->lastPressedCode) == 32)) {
            return "Space";
        }
        if (J_X(J_L(J_X(ABToGBUtil_getInstance())->abCanvas) != nullptr)) {
            { JAVA_TRY_BEGIN(jtry4); if (setjmp(jtry4.jumpBuffer) == 0) {
                return J_X(J_X(({ void* c23_receiver = (void*) (J_L(J_X(ABToGBUtil_getInstance())->abCanvas)); ((typeof(&Canvas_getKeyName)) java_virtual_method(c23_receiver, "getKeyName", "getKeyName(int|)", (void*) &Canvas_getKeyName))(c23_receiver, J_F(this->lastPressedCode)); })));
            } else if (java_catches(&jtry4, "Exception")) { JAVA_CATCH_BEGIN(unmapped, jtry4);
            } else { java_throw_exception(jtry4.exception); } }
        }
        return J_X(J_X(java_string_of(J_X(((uint16_t) J_F(this->lastPressedCode))))));
}


void GDInstructionState_gamepadButtonState(GDInstructionState* this, int32_t player, const char* controller, const char* layout, const char* button, int32_t id, bool held) {
        if (held) {
            J_S(((typeof(&GDInstructionState_gamepadButton6)) java_virtual_method(this, "gamepadButton@6", "gamepadButton(int|String|String|String|int|)", (void*) &GDInstructionState_gamepadButton6))(this, player, controller, layout, button, id));
        } else if (J_X(J_X(HashMap_containsKey(J_F(this->controllerDown), JAVA_BOX(player))) && J_X(HashSet_remove(J_X(HashMap_get(J_F(this->controllerDown), JAVA_BOX(player))), J_X(JAVA_BOX(id)))))) {
            J_S(HashSet_add(J_F(this->releasedControllers), player));
            J_S(HashSet_remove(J_X(HashMap_get(J_F(this->heldButtons), JAVA_BOX(player))), button));
            if (J_X(!J_X(HashMap_containsKey(J_F(this->controllerReleases), JAVA_BOX(player))))) {
                J_S(HashMap_put(J_F(this->controllerReleases), player, J_X(HashSet_new())));
            }
            J_S(HashSet_add(J_X(HashMap_get(J_F(this->controllerReleases), JAVA_BOX(player))), button));
        }
}


int32_t GDInstructionState_gamepadCount(GDInstructionState* this) {
        return J_X(J_X(HashMap_size(J_F(this->controllerNames))));
}


bool GDInstructionState_buttonHeld(GDInstructionState* this, int32_t player, const char* button) {
        return J_X(J_X(J_X(HashMap_containsKey(J_F(this->heldButtons), JAVA_BOX(player))) && (J_X(((bool) (J_X((button[0] == '\0')) ? J_X(!J_X(HashSet_isEmpty(J_X(HashMap_get(J_F(this->heldButtons), JAVA_BOX(player)))))) : J_X(HashSet_contains(J_X(HashMap_get(J_F(this->heldButtons), JAVA_BOX(player))), button))))))));
}


bool GDInstructionState_buttonReleased(GDInstructionState* this, int32_t player, const char* button) {
        return J_X(J_X(J_X(HashMap_containsKey(J_F(this->controllerReleases), JAVA_BOX(player))) && J_X(HashSet_contains(J_X(HashMap_get(J_F(this->controllerReleases), JAVA_BOX(player))), button))));
}


double GDInstructionState_stick4(GDInstructionState* this, int32_t player, const char* name, bool angle) {
        double x = J_X(((double) J_X(((typeof(&GDInstructionState_axisValue)) java_virtual_method(this, "axisValue", "axisValue(int|String|String|)", (void*) &GDInstructionState_axisValue))(this, player, name, "Horizontal"))));
        double y = J_X(((double) J_X(((typeof(&GDInstructionState_axisValue)) java_virtual_method(this, "axisValue", "axisValue(int|String|String|)", (void*) &GDInstructionState_axisValue))(this, player, name, "Vertical"))));
        return J_X(J_X((angle ? J_X(((J_X(atan2(y, x))) * 180.0 / 3.14159265358979323846)) : J_X(JAVA_MIN(1, J_X(sqrt(x * x + y * y)))))));
}


bool GDInstructionState_anyGamepadButtonReleased(GDInstructionState* this, int32_t player) {
        return J_X(J_X(HashSet_contains(J_F(this->releasedControllers), JAVA_BOX(player))));
}


bool GDInstructionState_gamepadJustPressed(GDInstructionState* this, int32_t player, const char* button) {
        return J_X(J_X(J_X(HashMap_containsKey(J_F(this->controllerPresses), JAVA_BOX(player))) && J_X(HashSet_contains(J_X(HashMap_get(J_F(this->controllerPresses), JAVA_BOX(player))), button))));
}


void GDInstructionState_gamepadButton6(GDInstructionState* this, int32_t player, const char* controller, const char* layout, const char* button, int32_t id) {
        J_S(((typeof(&GDInstructionState_gamepadButton5)) java_virtual_method(this, "gamepadButton@5", "gamepadButton(int|String|String|String|)", (void*) &GDInstructionState_gamepadButton5))(this, player, controller, layout, button));
        J_S(HashMap_put(J_F(this->lastButtonIds), player, id));
        if (J_X(!J_X(HashMap_containsKey(J_F(this->controllerDown), JAVA_BOX(player))))) {
            J_S(HashMap_put(J_F(this->controllerDown), player, J_X(HashSet_new())));
        }
        if (J_X(HashSet_add(J_X(HashMap_get(J_F(this->controllerDown), JAVA_BOX(player))), id))) {
            if (J_X(!J_X(HashMap_containsKey(J_F(this->heldButtons), JAVA_BOX(player))))) {
                J_S(HashMap_put(J_F(this->heldButtons), player, J_X(HashSet_new())));
            }
            J_S(HashSet_add(J_X(HashMap_get(J_F(this->heldButtons), JAVA_BOX(player))), button));
            if (J_X(!J_X(HashMap_containsKey(J_F(this->controllerPresses), JAVA_BOX(player))))) {
                J_S(HashMap_put(J_F(this->controllerPresses), player, J_X(HashSet_new())));
            }
            J_S(HashSet_add(J_X(HashMap_get(J_F(this->controllerPresses), JAVA_BOX(player))), button));
        }
}


int32_t GDInstructionState_lastButtonId(GDInstructionState* this, int32_t player) {
        return J_X(J_X(((int32_t) java_unbox_int64_nullable(J_X(HashMap_getOrDefault(J_F(this->lastButtonIds), JAVA_BOX(player), -1))))));
}


void GDInstructionState_gamepadStick(GDInstructionState* this, int32_t player, const char* controller, bool right, float x, float y) {
        J_S(HashMap_put(J_F(this->controllerNames), player, controller));
        if (J_X(!J_X(HashMap_containsKey(J_F(this->stickPositions), JAVA_BOX(player))))) {
            J_S(HashMap_put(J_F(this->stickPositions), player, J_X(JAVA_ARRAY_NEW(float, 4))));
        }
        J_VAR(float*, axes, J_X(HashMap_get(J_F(this->stickPositions), JAVA_BOX(player))));
        int32_t index = (right ? 2 : 0);
        J_S(J_SET((*JAVA_AT(axes, index)), J_X(JAVA_MAX(-1, J_X(JAVA_MIN(1, x))))));
        J_S(J_SET((*JAVA_AT(axes, index + 1)), J_X(JAVA_MAX(-1, J_X(JAVA_MIN(1, y))))));
}


float GDInstructionState_axisValue(GDInstructionState* this, int32_t player, const char* stick, const char* direction) {
        if (J_X(!J_X(HashMap_containsKey(J_F(this->stickPositions), JAVA_BOX(player))))) {
            return 0.0f;
        }
        J_VAR(float*, axes, J_X(HashMap_get(J_F(this->stickPositions), JAVA_BOX(player))));
        int32_t index = J_X(J_X((J_X(java_string_equalsIgnoreCase("right", stick)) ? 2 : 0)));
        if (J_X(java_string_equalsIgnoreCase("horizontal", direction))) {
            return J_X(J_F((*JAVA_AT(axes, index))));
        }
        if (J_X(java_string_equalsIgnoreCase("vertical", direction))) {
            return J_X(J_F((*JAVA_AT(axes, index + 1))));
        }
        if (J_X(java_string_equalsIgnoreCase("left", direction))) {
            return J_X(J_X(JAVA_MAX(0, J_X(-J_F((*JAVA_AT(axes, index)))))));
        }
        if (J_X(java_string_equalsIgnoreCase("right", direction))) {
            return J_X(J_X(JAVA_MAX(0, J_F((*JAVA_AT(axes, index))))));
        }
        if (J_X(java_string_equalsIgnoreCase("up", direction))) {
            return J_X(J_X(JAVA_MAX(0, J_X(-J_F((*JAVA_AT(axes, index + 1)))))));
        }
        if (J_X(java_string_equalsIgnoreCase("down", direction))) {
            return J_X(J_X(JAVA_MAX(0, J_F((*JAVA_AT(axes, index + 1))))));
        }
        return 0.0f;
}


// Java overloaded method: C needs a different name
void GDInstructionState_gamepadButton5(GDInstructionState* this, int32_t player, const char* controller, const char* layout, const char* button) {
        J_S(HashMap_put(J_F(this->controllerNames), player, controller));
        if (J_X(!J_X(HashMap_containsKey(J_F(this->controllerButtons), JAVA_BOX(player))))) {
            J_S(HashMap_put(J_F(this->controllerButtons), player, J_X(HashMap_new())));
        }
        J_S(HashMap_put(J_X(HashMap_get(J_F(this->controllerButtons), JAVA_BOX(player))), layout, button));
}


void GDInstructionState_disconnectGamepad(GDInstructionState* this, int32_t player) {
        J_S(HashMap_remove(J_F(this->lastButtonIds), JAVA_BOX(player)));
        J_S(HashMap_remove(J_F(this->controllerDown), JAVA_BOX(player)));
        J_S(HashMap_remove(J_F(this->controllerPresses), JAVA_BOX(player)));
        J_S(HashMap_remove(J_F(this->controllerReleases), JAVA_BOX(player)));
        J_S(HashMap_remove(J_F(this->heldButtons), JAVA_BOX(player)));
        J_S(HashSet_remove(J_F(this->releasedControllers), J_X(JAVA_BOX(player))));
        J_S(HashMap_remove(J_F(this->stickPositions), JAVA_BOX(player)));
        J_S(HashMap_remove(J_F(this->controllerNames), JAVA_BOX(player)));
        J_S(HashMap_remove(J_F(this->controllerButtons), JAVA_BOX(player)));
}


const char* GDInstructionState_gamepadType(GDInstructionState* this, int32_t player) {
        return J_X(J_X(HashMap_getOrDefault(J_F(this->controllerNames), JAVA_BOX(player), "")));
}


const char* GDInstructionState_lastGamepadButton(GDInstructionState* this, int32_t player, const char* layout) {
        if (J_X(!J_X(HashMap_containsKey(J_F(this->controllerButtons), JAVA_BOX(player))))) {
            return "";
        }
        return J_X(J_X(HashMap_getOrDefault(J_X(HashMap_get(J_F(this->controllerButtons), JAVA_BOX(player))), layout, "")));
}


void GDInstructionState_updateTextEntries(GDInstructionState* this, BasicArrayList* entries) {
        for (int32_t index = 0; J_X(index < J_X(({ void* c23_receiver = (void*) (entries); ((typeof(&BasicArrayList_size)) java_virtual_method(c23_receiver, "size", "size()", (void*) &BasicArrayList_size))(c23_receiver); }))); index++) {
            J_VAR(GDGameLayer*, entry, J_X(((GDGameLayer*) J_X(({ void* c23_receiver = (void*) (entries); ((typeof(&BasicArrayList_get)) java_virtual_method(c23_receiver, "get", "get(int|)", (void*) &BasicArrayList_get))(c23_receiver, index); })))));
            if (J_X(!J_F(entry->textEntryActive))) {
                J_S(J_SET(entry->textEntryActive, true));
                J_S(J_SET(entry->textEntryValue, ""));
                continue;
            }
            {
                J_VAR(void*, java_iterable_10, (void*) (J_F(this->pressed)));
                J_VAR(void*, java_iterator_10, java_is_array(java_iterable_10) ? nullptr : java_iterator_of(java_iterable_10));
                const int32_t java_length_10 = java_iterator_10 == nullptr ? java_array_length(java_iterable_10) : 0;
                for (int32_t java_index_10 = 0; java_iterator_10 == nullptr ? java_index_10 < java_length_10 : java_iterator_hasNext(java_iterator_10); java_index_10++) {
                    int32_t code = J_X(java_iterator_10 == nullptr ? J_F(((int32_t*) java_iterable_10)[java_index_10]) : (int32_t) java_unbox_int64_nullable(java_iterator_next(java_iterator_10)));
                if (J_X(code == 8 && J_X(!J_X(((J_F(entry->textEntryValue))[0] == '\0'))))) {
                    J_S(J_SET(entry->textEntryValue, J_X(({ auto jo1 = J_X(J_F(entry->textEntryValue)); java_substring(jo1, 0, J_X(J_X(((int32_t) strlen(J_F(entry->textEntryValue)))) - 1)); }))));
                } else if (code >= 32 && code <= 126) {
                    J_S(J_SET(entry->textEntryValue, java_concat(J_F(entry->textEntryValue), java_string_of_char(((uint16_t) code)))));
                }
                }
            }
        }
}


void GDInstructionState_key(GDInstructionState* this, int32_t code, bool held) {
        if (held) {
            if (J_X(HashSet_add(J_F(this->down), code))) {
                J_S(HashSet_add(J_F(this->pressed), code));
                J_S(J_SET(this->lastPressedCode, code));
                J_S(J_SET(this->keySeen, true));
            }
        } else {
            if (J_X(HashSet_remove(J_F(this->down), J_X(JAVA_BOX(code))))) {
                J_S(HashSet_add(J_F(this->released), code));
            }
        }
}


bool GDInstructionState_justPressed(GDInstructionState* this, const char* name) {
        return J_X(J_X(GDInstructionState_hasKey(this, J_F(this->pressed), name)));
}


bool GDInstructionState_held(GDInstructionState* this, const char* name) {
        return J_X(J_X(GDInstructionState_hasKey(this, J_F(this->down), name)));
}


bool GDInstructionState_anyKeyPressed(GDInstructionState* this) {
        return J_X(J_X(!J_X(HashSet_isEmpty(J_F(this->down)))));
}


bool GDInstructionState_anyKeyReleased(GDInstructionState* this) {
        return J_X(J_X(!J_X(HashSet_isEmpty(J_F(this->released)))));
}


bool GDInstructionState_justReleased(GDInstructionState* this, const char* name) {
        return J_X(J_X(GDInstructionState_hasKey(this, J_F(this->released), name)));
}


bool GDInstructionState_pollsPhysicalKey(GDInstructionState* this, int32_t code) {
        return J_X(J_X((J_X(code == 32 && J_F(this->pollsSpace))) || (J_X(code == 17 && J_F(this->pollsControl)))));
}


static bool GDInstructionState_hasKey(GDInstructionState* this, HashSet* keys, const char* name) {
        if (J_X(J_X(((int32_t) strlen(name))) == 1)) {
            uint16_t letter = J_X(J_X(((uint16_t) toupper(J_X(java_string_charAt(name, 0))))));
            if (letter >= u'A' && letter <= u'Z') {
                this->polledLetters |= 1 << (((letter - u'A')) & 31);
            }
        }
        if (J_X(java_string_equalsIgnoreCase("Add", name))) {
            return J_X(J_X(J_X(HashSet_contains(keys, JAVA_BOX(107))) || J_X(HashSet_contains(keys, JAVA_BOX(43)))));
        }
        if (J_X(java_string_equalsIgnoreCase("Subtract", name))) {
            return J_X(J_X(J_X(HashSet_contains(keys, JAVA_BOX(109))) || J_X(HashSet_contains(keys, JAVA_BOX(45)))));
        }
        if (J_X(J_X(java_string_equalsIgnoreCase("LShift", name)) || J_X(java_string_equalsIgnoreCase("RShift", name)))) {
            return J_X(J_X(HashSet_contains(keys, JAVA_BOX(16))));
        }
        if (J_X(java_string_equalsIgnoreCase("LControl", name))) {
            J_S(J_SET(this->pollsControl, true));
            return J_X(J_X(HashSet_contains(keys, JAVA_BOX(17))));
        }
        if (J_X(J_X(java_string_equalsIgnoreCase("Back", name)) || J_X(java_string_equalsIgnoreCase("Backspace", name)))) {
            return J_X(J_X(HashSet_contains(keys, JAVA_BOX(8))));
        }
        if (J_X(J_X(J_X(J_X(((int32_t) strlen(name))) == 4) && J_X(java_string_startsWith(name, "Num"))) && J_X(isdigit(J_X(java_string_charAt(name, 3)))))) {
            return J_X(J_X(HashSet_contains(keys, JAVA_BOX(J_X(((int32_t) J_X(java_string_charAt(name, 3))))))));
        }
        if (J_X(J_X(J_X(J_X(((int32_t) strlen(name))) == 7) && J_X(java_string_startsWith(name, "Numpad"))) && J_X(isdigit(J_X(java_string_charAt(name, 6)))))) {
            return J_X(J_X(HashSet_contains(keys, JAVA_BOX(J_X(((int32_t) J_X(java_string_charAt(name, 6))))))));
        }
        if (J_X(java_string_equalsIgnoreCase("Escape", name))) {
            return J_X(J_X(HashSet_contains(keys, JAVA_BOX(27))));
        }
        if (J_X(java_string_equalsIgnoreCase("Delete", name))) {
            return J_X(J_X(HashSet_contains(keys, JAVA_BOX(127))));
        }
        if (J_X(java_string_equalsIgnoreCase("Space", name))) {
            J_S(J_SET(this->pollsSpace, true));
            return J_X(J_X(HashSet_contains(keys, JAVA_BOX(32))));
        }
        if (J_X(java_string_equalsIgnoreCase("Up", name))) {
            return J_X(J_X(HashSet_contains(keys, J_LS(Canvas_staticInit(), Canvas_UP))));
        }
        if (J_X(java_string_equalsIgnoreCase("Down", name))) {
            return J_X(J_X(HashSet_contains(keys, J_LS(Canvas_staticInit(), Canvas_DOWN))));
        }
        if (J_X(java_string_equalsIgnoreCase("Left", name))) {
            return J_X(J_X(HashSet_contains(keys, J_LS(Canvas_staticInit(), Canvas_LEFT))));
        }
        if (J_X(java_string_equalsIgnoreCase("Right", name))) {
            return J_X(J_X(HashSet_contains(keys, J_LS(Canvas_staticInit(), Canvas_RIGHT))));
        }
        if (J_X(J_X(J_X(java_string_equalsIgnoreCase("Return", name)) || J_X(java_string_equalsIgnoreCase("NumpadReturn", name))) || J_X(java_string_equalsIgnoreCase("Fire", name)))) {
            return J_X(J_X(HashSet_contains(keys, JAVA_BOX(J_LS(Canvas_staticInit(), Canvas_KEY_NUM0)))));
        }
        {
            J_VAR(void*, java_iterable_7, (void*) (keys));
            J_VAR(void*, java_iterator_7, java_is_array(java_iterable_7) ? nullptr : java_iterator_of(java_iterable_7));
            const int32_t java_length_7 = java_iterator_7 == nullptr ? java_array_length(java_iterable_7) : 0;
            for (int32_t java_index_7 = 0; java_iterator_7 == nullptr ? java_index_7 < java_length_7 : java_iterator_hasNext(java_iterator_7); java_index_7++) {
                int32_t code = J_X(java_iterator_7 == nullptr ? J_F(((int32_t*) java_iterable_7)[java_index_7]) : (int32_t) java_unbox_int64_nullable(java_iterator_next(java_iterator_7)));
            if (J_X(J_X(J_X(((int32_t) strlen(name))) == 1) && J_X(J_X(((uint16_t) tolower(J_X(((uint16_t) J_X(Integer_intValue(code))))))) == J_X(((uint16_t) tolower(J_X(java_string_charAt(name, 0)))))))) {
                return true;
            }
            if (J_X(J_X(J_X(J_X(((int32_t) strlen(name))) == 1) && code >= 32) && code <= 126)) {
                continue;
            }
            { JAVA_TRY_BEGIN(jtry5); if (setjmp(jtry5.jumpBuffer) == 0) {
                if (J_X(J_X(J_L(J_X(ABToGBUtil_getInstance())->abCanvas) != nullptr) && J_X(java_string_equalsIgnoreCase(name, J_X(({ void* c23_receiver = (void*) (J_L(J_X(ABToGBUtil_getInstance())->abCanvas)); ((typeof(&Canvas_getKeyName)) java_virtual_method(c23_receiver, "getKeyName", "getKeyName(int|)", (void*) &Canvas_getKeyName))(c23_receiver, code); })))))) {
                    return true;
                }
            } else if (java_catches(&jtry5, "Exception")) { JAVA_CATCH_BEGIN(unmapped, jtry5);
            } else { java_throw_exception(jtry5.exception); } }
            }
        }
        return false;
}


// throws Exception
bool GDInstructionState_beginLinkedPress(GDInstructionState* this, GDSceneGlobals* scene, const char* sourceName, const char* targetName, int32_t pointerId, GDGameLayer** slots, int32_t sourceSlot, int32_t targetSlot) {
        if (J_X(J_X(!J_X(HashMap_containsKey(J_F(this->pressedPoints), JAVA_BOX(pointerId)))) || J_X(!J_X(HashMap_containsKey(J_F(this->touchPoints), JAVA_BOX(pointerId)))))) {
            return false;
        }
        J_VAR(ArrayList*, sources, J_X(ArrayList_new()));
        J_S(({ void* c23_receiver = (void*) (J_F(this->variables)); ((typeof(&GDInstructionVariables_collect)) java_virtual_method(c23_receiver, "collect", "collect(Any|String|ArrayList|)", (void*) &GDInstructionVariables_collect))(c23_receiver, scene, sourceName, sources); }));
        J_VAR(ArrayList*, targets, J_X(ArrayList_new()));
        J_S(({ void* c23_receiver = (void*) (J_F(this->variables)); ((typeof(&GDInstructionVariables_collect)) java_virtual_method(c23_receiver, "collect", "collect(Any|String|ArrayList|)", (void*) &GDInstructionVariables_collect))(c23_receiver, scene, targetName, targets); }));
        for (int32_t index = J_X(J_X(J_X(ArrayList_size(sources)) - 1)); index >= 0; index--) {
            J_VAR(GDGameLayer*, source, J_X(ArrayList_get(sources, index)));
            if (J_X(J_X(J_X(J_X(J_X(({ void* c23_receiver = (void*) (source); ((typeof(&GDGameLayer_isDestroyed)) java_virtual_method(c23_receiver, "isDestroyed", "isDestroyed()", (void*) &GDGameLayer_isDestroyed))(c23_receiver); })) || J_X(!J_X(({ void* c23_receiver = (void*) (source); ((typeof(&AllBinaryLayer_isVisible)) java_virtual_method(c23_receiver, "isVisible", "isVisible()", (void*) &AllBinaryLayer_isVisible))(c23_receiver); })))) || J_X(!J_F(source->sceneLayerVisible))) || J_X(!J_X(GDInstructionState_inside(this, source, J_X(HashMap_get(J_F(this->pressedPoints), JAVA_BOX(pointerId))))))) || J_X(!J_X(GDInstructionState_inside(this, source, J_X(HashMap_get(J_F(this->touchPoints), JAVA_BOX(pointerId)))))))) {
                continue;
            }
            {
                J_VAR(void*, java_iterable_10, (void*) (targets));
                J_VAR(void*, java_iterator_10, java_is_array(java_iterable_10) ? nullptr : java_iterator_of(java_iterable_10));
                const int32_t java_length_10 = java_iterator_10 == nullptr ? java_array_length(java_iterable_10) : 0;
                for (int32_t java_index_10 = 0; java_iterator_10 == nullptr ? java_index_10 < java_length_10 : java_iterator_hasNext(java_iterator_10); java_index_10++) {
                    J_VAR(GDGameLayer*, target, java_iterator_10 == nullptr ? J_F(((GDGameLayer**) java_iterable_10)[java_index_10]) : (GDGameLayer*) java_iterator_next(java_iterator_10));
                if (J_X(J_X(({ void* c23_receiver = (void*) (target); ((typeof(&GDGameLayer_isDestroyed)) java_virtual_method(c23_receiver, "isDestroyed", "isDestroyed()", (void*) &GDGameLayer_isDestroyed))(c23_receiver); })) || J_X(!(J_X(J_X(({ void* c23_receiver = (void*) (J_F(source->linkedGDGameLayerList)); ((typeof(&BasicArrayList_contains)) java_virtual_method(c23_receiver, "contains", "contains(Any|)", (void*) &BasicArrayList_contains))(c23_receiver, target); })) || J_X(({ void* c23_receiver = (void*) (J_F(target->linkedGDGameLayerList)); ((typeof(&BasicArrayList_contains)) java_virtual_method(c23_receiver, "contains", "contains(Any|)", (void*) &BasicArrayList_contains))(c23_receiver, source); }))))))) {
                    continue;
                }
                J_S(ArrayDeque_push(J_F(this->linkedPresses), J_X(GDInstructionState_LinkedPress_new(slots, sourceSlot, targetSlot, J_F(this->releasedGroups)))));
                J_S(HashMap_put(J_F(this->releasedGroups), sourceName, source));
                J_S(HashMap_put(J_F(this->releasedGroups), targetName, target));
                J_S(J_SET((*JAVA_AT(slots, sourceSlot)), source));
                J_S(J_SET((*JAVA_AT(slots, targetSlot)), target));
                return true;
                }
            }
            return false;
        }
        return false;
}


void GDInstructionState_endLinkedPress(GDInstructionState* this) {
        J_VAR(GDInstructionState_LinkedPress*, saved, J_X(ArrayDeque_pop(J_F(this->linkedPresses))));
        J_S(J_SET((*JAVA_AT(J_F(saved->slots), J_F(saved->sourceSlot))), J_F(saved->previousSource)));
        J_S(J_SET((*JAVA_AT(J_F(saved->slots), J_F(saved->targetSlot))), J_F(saved->previousTarget)));
        J_S(HashMap_clear(J_F(this->releasedGroups)));
        J_S(HashMap_putAll(J_F(this->releasedGroups), J_F(saved->previousPicks)));
}


// throws Exception
bool GDInstructionState_pickPressedGroup(GDInstructionState* this, GDSceneGlobals* scene, GDGlobals* game, const char* group, const char* button) {
        if (J_X(!J_X(((typeof(&GDInstructionState_pointerDown2)) java_virtual_method(this, "pointerDown@2", "pointerDown(String|)", (void*) &GDInstructionState_pointerDown2))(this, button)))) {
            return false;
        }
        {
            J_VAR(void*, java_iterable_7, (void*) (J_X(HashMap_values(J_F(this->pressedPoints)))));
            J_VAR(void*, java_iterator_7, java_is_array(java_iterable_7) ? nullptr : java_iterator_of(java_iterable_7));
            const int32_t java_length_7 = java_iterator_7 == nullptr ? java_array_length(java_iterable_7) : 0;
            for (int32_t java_index_7 = 0; java_iterator_7 == nullptr ? java_index_7 < java_length_7 : java_iterator_hasNext(java_iterator_7); java_index_7++) {
                J_VAR(GPoint*, start, java_iterator_7 == nullptr ? J_F(((GPoint**) java_iterable_7)[java_index_7]) : (GPoint*) java_iterator_next(java_iterator_7));
            if (J_X(({ auto jo1 = J_X(J_X(({ void* c23_receiver = (void*) (start); ((typeof(&GPoint_getX)) java_virtual_method(c23_receiver, "getX", "getX()", (void*) &GPoint_getX))(c23_receiver); }))); ((typeof(&GDInstructionState_pickGroupAt)) java_virtual_method(this, "pickGroupAt", "pickGroupAt(GDSceneGlobals|GDGlobals|String|int|int|)", (void*) &GDInstructionState_pickGroupAt))(this, scene, game, group, jo1, J_X(({ void* c23_receiver = (void*) (start); ((typeof(&GPoint_getY)) java_virtual_method(c23_receiver, "getY", "getY()", (void*) &GPoint_getY))(c23_receiver); }))); }))) {
                return true;
            }
            }
        }
        return false;
}


// throws Exception
bool GDInstructionState_pickGroupAt(GDInstructionState* this, GDSceneGlobals* scene, GDGlobals* game, const char* group, int32_t x, int32_t y) {
        J_VAR(ArrayList*, objects, J_X(ArrayList_new()));
        J_S(({ void* c23_receiver = (void*) (J_F(this->variables)); ((typeof(&GDInstructionVariables_collect)) java_virtual_method(c23_receiver, "collect", "collect(Any|String|ArrayList|)", (void*) &GDInstructionVariables_collect))(c23_receiver, scene, group, objects); }));
        if (J_X(ArrayList_isEmpty(objects))) {
            J_S(({ void* c23_receiver = (void*) (J_F(this->variables)); ((typeof(&GDInstructionVariables_collect)) java_virtual_method(c23_receiver, "collect", "collect(Any|String|ArrayList|)", (void*) &GDInstructionVariables_collect))(c23_receiver, game, group, objects); }));
        }
        J_VAR(RectangleCollisionUtil*, rectangles, J_X(RectangleCollisionUtil_getInstance()));
        for (int32_t index = J_X(J_X(J_X(ArrayList_size(objects)) - 1)); index >= 0; index--) {
            J_VAR(GDGameLayer*, anyType, J_X(ArrayList_get(objects, index)));
            if (J_X(J_X(J_X(J_X(!J_X(({ void* c23_receiver = (void*) (anyType); ((typeof(&GDGameLayer_isDestroyed)) java_virtual_method(c23_receiver, "isDestroyed", "isDestroyed()", (void*) &GDGameLayer_isDestroyed))(c23_receiver); }))) && J_X(((typeof(&GDInstructionState_layerVisible)) java_virtual_method(this, "layerVisible", "layerVisible(String|)", (void*) &GDInstructionState_layerVisible))(this, J_L(J_F(anyType->gdObject)->gdLayerName)))) && J_X(({ auto jo1 = J_X(J_X(({ void* c23_receiver = (void*) (anyType); ((typeof(&AllBinaryLayer_getXP)) java_virtual_method(c23_receiver, "getXP", "getXP()", (void*) &AllBinaryLayer_getXP))(c23_receiver); }))); auto jo2 = J_X(J_X(({ void* c23_receiver = (void*) (anyType); ((typeof(&AllBinaryLayer_getYP)) java_virtual_method(c23_receiver, "getYP", "getYP()", (void*) &AllBinaryLayer_getYP))(c23_receiver); }))); auto jo3 = J_X(J_X(({ void* c23_receiver = (void*) (anyType); ((typeof(&AllBinaryLayer_getX2)) java_virtual_method(c23_receiver, "getX2", "getX2()", (void*) &AllBinaryLayer_getX2))(c23_receiver); }))); auto jo4 = J_X(J_X(({ void* c23_receiver = (void*) (anyType); ((typeof(&AllBinaryLayer_getY2)) java_virtual_method(c23_receiver, "getY2", "getY2()", (void*) &AllBinaryLayer_getY2))(c23_receiver); }))); auto jo5 = J_X(J_X(GDInstructionState_groupCoordinate(this, anyType, x, true))); ({ void* c23_receiver = (void*) (rectangles); ((typeof(&RectangleCollisionUtil_isInside)) java_virtual_method(c23_receiver, "isInside", "isInside(int|int|int|int|int|int|)", (void*) &RectangleCollisionUtil_isInside))(c23_receiver, jo1, jo2, jo3, jo4, jo5, J_X(GDInstructionState_groupCoordinate(this, anyType, y, false))); }); }))) && (J_X(J_X(!J_X(HashMap_containsKey(J_F(this->releasedGroups), group))) || J_X(({ auto jo6 = J_X(J_X(JAVA_CALL_AS(int32_t, J_X(HashMap_get(J_F(this->releasedGroups), group)), "getZP"))); (bool) (jo6 < J_X(({ void* c23_receiver = (void*) (anyType); ((typeof(&AllBinaryLayer_getZP)) java_virtual_method(c23_receiver, "getZP", "getZP()", (void*) &AllBinaryLayer_getZP))(c23_receiver); }))); })))))) {
                J_S(HashMap_put(J_F(this->releasedGroups), group, anyType));
            }
        }
        return J_X(J_X(HashMap_containsKey(J_F(this->releasedGroups), group)));
}


GDGameLayer* GDInstructionState_groupPick(GDInstructionState* this, const char* group) {
        return J_X(J_X(HashMap_get(J_F(this->releasedGroups), group)));
}


void GDInstructionState_endGroupPick(GDInstructionState* this, const char* group) {
        J_S(HashMap_remove(J_F(this->releasedGroups), group));
}


// throws Exception
bool GDInstructionState_deleteGroupPick(GDInstructionState* this, const char* group) {
        if (J_X(!J_X(HashMap_containsKey(J_F(this->releasedGroups), group)))) {
            return false;
        }
        J_VAR(GDGameLayer*, picked, J_X(HashMap_get(J_F(this->releasedGroups), group)));
        if (J_X(!J_X(({ void* c23_receiver = (void*) (picked); ((typeof(&GDGameLayer_isDestroyed)) java_virtual_method(c23_receiver, "isDestroyed", "isDestroyed()", (void*) &GDGameLayer_isDestroyed))(c23_receiver); })))) {
            J_S(({ void* c23_receiver = (void*) (picked); ((typeof(&GDGameLayer_setDestroyed)) java_virtual_method(c23_receiver, "setDestroyed", "setDestroyed(boolean|)", (void*) &GDGameLayer_setDestroyed))(c23_receiver, true); }));
        }
        return true;
}


// throws Exception
int32_t GDInstructionState_pickAt(GDInstructionState* this, BasicArrayList* layers, int32_t x, int32_t y) {
        J_VAR(RectangleCollisionUtil*, rectangles, J_X(RectangleCollisionUtil_getInstance()));
        int32_t selected = -1;
        int32_t top = J_X(J_X((Integer_staticInit(), Integer_MIN_VALUE)));
        for (int32_t i = J_X(J_X(J_X(({ void* c23_receiver = (void*) (layers); ((typeof(&BasicArrayList_size)) java_virtual_method(c23_receiver, "size", "size()", (void*) &BasicArrayList_size))(c23_receiver); })) - 1)); i >= 0; i--) {
            J_VAR(GDGameLayer*, layer, J_X(((GDGameLayer*) J_X(({ void* c23_receiver = (void*) (layers); ((typeof(&BasicArrayList_get)) java_virtual_method(c23_receiver, "get", "get(int|)", (void*) &BasicArrayList_get))(c23_receiver, i); })))));
            if (J_X(J_X(J_X(J_X(((typeof(&GDInstructionState_layerVisible)) java_virtual_method(this, "layerVisible", "layerVisible(String|)", (void*) &GDInstructionState_layerVisible))(this, J_L(J_F(layer->gdObject)->gdLayerName))) && (J_X(selected < 0 || J_X(J_X(({ void* c23_receiver = (void*) (layer); ((typeof(&AllBinaryLayer_getZP)) java_virtual_method(c23_receiver, "getZP", "getZP()", (void*) &AllBinaryLayer_getZP))(c23_receiver); })) > top)))) && J_X(!J_X(({ void* c23_receiver = (void*) (layer); ((typeof(&GDGameLayer_isDestroyed)) java_virtual_method(c23_receiver, "isDestroyed", "isDestroyed()", (void*) &GDGameLayer_isDestroyed))(c23_receiver); })))) && J_X(({ auto jo1 = J_X(J_X(({ void* c23_receiver = (void*) (layer); ((typeof(&AllBinaryLayer_getXP)) java_virtual_method(c23_receiver, "getXP", "getXP()", (void*) &AllBinaryLayer_getXP))(c23_receiver); }))); auto jo2 = J_X(J_X(({ void* c23_receiver = (void*) (layer); ((typeof(&GDGameLayer_hitTop)) java_virtual_method(c23_receiver, "hitTop", "hitTop()", (void*) &GDGameLayer_hitTop))(c23_receiver); }))); auto jo3 = J_X(J_X(({ void* c23_receiver = (void*) (layer); ((typeof(&AllBinaryLayer_getX2)) java_virtual_method(c23_receiver, "getX2", "getX2()", (void*) &AllBinaryLayer_getX2))(c23_receiver); }))); auto jo4 = J_X(J_X(({ void* c23_receiver = (void*) (layer); ((typeof(&GDGameLayer_hitBottom)) java_virtual_method(c23_receiver, "hitBottom", "hitBottom()", (void*) &GDGameLayer_hitBottom))(c23_receiver); }))); auto jo5 = J_X(J_X(GDInstructionState_groupCoordinate(this, layer, x, true))); ({ void* c23_receiver = (void*) (rectangles); ((typeof(&RectangleCollisionUtil_isInside)) java_virtual_method(c23_receiver, "isInside", "isInside(int|int|int|int|int|int|)", (void*) &RectangleCollisionUtil_isInside))(c23_receiver, jo1, jo2, jo3, jo4, jo5, J_X(GDInstructionState_groupCoordinate(this, layer, y, false))); }); })))) {
                selected = i;
                J_S(top = J_X(({ void* c23_receiver = (void*) (layer); ((typeof(&AllBinaryLayer_getZP)) java_virtual_method(c23_receiver, "getZP", "getZP()", (void*) &AllBinaryLayer_getZP))(c23_receiver); })));
            }
        }
        return selected;
}


// throws Exception
GDGameLayer** GDInstructionState_selectedLayers(GDInstructionState* this, GDSceneGlobals* scene, const char* name, int32_t node) {
        J_VAR(ArrayList*, layers, J_X(ArrayList_new()));
        J_S(({ void* c23_receiver = (void*) (J_F(this->variables)); ((typeof(&GDInstructionVariables_collect)) java_virtual_method(c23_receiver, "collect", "collect(Any|String|ArrayList|)", (void*) &GDInstructionVariables_collect))(c23_receiver, scene, name, layers); }));
        J_S(({ void* c23_receiver = (void*) (J_X(((typeof(&GDInstructionState_picks)) java_virtual_method(this, "picks", "picks(int|)", (void*) &GDInstructionState_picks))(this, node))); ((typeof(&GDInstanceSelection_restrict)) java_virtual_method(c23_receiver, "restrict", "restrict(ArrayList|)", (void*) &GDInstanceSelection_restrict))(c23_receiver, layers); }));
        return J_X(J_X(ArrayList_toArray(layers, J_X(JAVA_ARRAY_NEW(GDGameLayer*, 0)))));
}


GDInstanceSelection* GDInstructionState_picks(GDInstructionState* this, int32_t node) {
        if (J_X(!J_X(HashMap_containsKey(J_F(this->instancePicks), JAVA_BOX(node))))) {
            J_S(HashMap_put(J_F(this->instancePicks), node, J_X(GDInstanceSelection_new())));
        }
        return J_X(J_X(HashMap_get(J_F(this->instancePicks), JAVA_BOX(node))));
}


bool GDInstructionState_isPicked(GDInstructionState* this, int32_t node, GDGameLayer* layer) {
        return J_X(J_X(({ auto jo1 = J_X(J_X(((typeof(&GDInstructionState_picks)) java_virtual_method(this, "picks", "picks(int|)", (void*) &GDInstructionState_picks))(this, node))); ({ void* c23_receiver = (void*) (jo1); ((typeof(&GDInstanceSelection_includes)) java_virtual_method(c23_receiver, "includes", "includes(GDGameLayer|)", (void*) &GDInstanceSelection_includes))(c23_receiver, layer); }); })));
}


// throws Exception
GDGameLayer* GDInstructionState_pickedLayer(GDInstructionState* this, GDSceneGlobals* scene, const char* name, int32_t node) {
        J_VAR(ArrayList*, candidates, J_X(ArrayList_new()));
        J_S(({ void* c23_receiver = (void*) (J_F(this->variables)); ((typeof(&GDInstructionVariables_collect)) java_virtual_method(c23_receiver, "collect", "collect(Any|String|ArrayList|)", (void*) &GDInstructionVariables_collect))(c23_receiver, scene, name, candidates); }));
        {
            J_VAR(void*, java_iterable_7, (void*) (candidates));
            J_VAR(void*, java_iterator_7, java_is_array(java_iterable_7) ? nullptr : java_iterator_of(java_iterable_7));
            const int32_t java_length_7 = java_iterator_7 == nullptr ? java_array_length(java_iterable_7) : 0;
            for (int32_t java_index_7 = 0; java_iterator_7 == nullptr ? java_index_7 < java_length_7 : java_iterator_hasNext(java_iterator_7); java_index_7++) {
                J_VAR(GDGameLayer*, layer, java_iterator_7 == nullptr ? J_F(((GDGameLayer**) java_iterable_7)[java_index_7]) : (GDGameLayer*) java_iterator_next(java_iterator_7));
            if (J_X(((typeof(&GDInstructionState_isPicked)) java_virtual_method(this, "isPicked", "isPicked(int|GDGameLayer|)", (void*) &GDInstructionState_isPicked))(this, node, layer))) {
                return J_X(layer);
            }
            }
        }
        java_throw(J_X(java_exception_new("IllegalStateException", J_X(java_concat("No selected instance of ", name)))));
}


void GDInstructionState_finishFrame(GDInstructionState* this) {
        J_S(HashSet_clear(J_F(this->cancelledDrags)));
        J_S(({ void* c23_receiver = (void*) (J_F(this->relativePointer)); ((typeof(&GDRelativePointer_finishFrame)) java_virtual_method(c23_receiver, "finishFrame", "finishFrame()", (void*) &GDRelativePointer_finishFrame))(c23_receiver); }));
        J_S(HashMap_clear(J_F(this->nearestByNode)));
        {
            J_VAR(void*, java_iterable_7, (void*) (J_X(HashMap_values(J_F(this->instancePicks)))));
            J_VAR(void*, java_iterator_7, java_is_array(java_iterable_7) ? nullptr : java_iterator_of(java_iterable_7));
            const int32_t java_length_7 = java_iterator_7 == nullptr ? java_array_length(java_iterable_7) : 0;
            for (int32_t java_index_7 = 0; java_iterator_7 == nullptr ? java_index_7 < java_length_7 : java_iterator_hasNext(java_iterator_7); java_index_7++) {
                J_VAR(GDInstanceSelection*, selection, java_iterator_7 == nullptr ? J_F(((GDInstanceSelection**) java_iterable_7)[java_index_7]) : (GDInstanceSelection*) java_iterator_next(java_iterator_7));
            J_S(({ void* c23_receiver = (void*) (selection); ((typeof(&GDInstanceSelection_reset)) java_virtual_method(c23_receiver, "reset", "reset()", (void*) &GDInstanceSelection_reset))(c23_receiver); }));
            }
        }
        J_S(J_SET(this->touchStarted, false));
        J_S(ArrayList_clear(J_F(this->touchStarts)));
        J_S(HashSet_clear(J_F(this->touchEnds)));
        J_S(HashSet_clear(J_F(this->dropped)));
        J_S(HashMap_clear(J_F(this->eventNumbers)));
        J_S(ArrayList_clear(J_F(this->clickStarts)));
        J_S(ArrayList_clear(J_F(this->clickEnds)));
        J_S(J_SET(this->clickedObject, ""));
        J_S(J_SET(this->resumed, false));
        J_S(HashSet_clear(J_F(this->pressed)));
        J_S(HashSet_clear(J_F(this->released)));
        J_S(HashSet_clear(J_F(this->releasedControllers)));
        J_S(HashMap_clear(J_F(this->controllerPresses)));
        J_S(HashMap_clear(J_F(this->controllerReleases)));
        J_S(J_SET(this->sceneStarted, false));
}


void GDInstructionState_setLoopIndex(GDInstructionState* this, const char* key, int32_t index) {
        J_S(HashMap_put(J_F(this->eventNumbers), key, ((double) index)));
}


int32_t GDInstructionState_eventNumber(GDInstructionState* this, const char* key) {
        return J_X(J_X(Double_intValue(J_X(HashMap_getOrDefault(J_F(this->eventNumbers), key, 0.0)))));
}


int32_t GDInstructionState_structureNumber(GDInstructionState* this, const char* array, const char* index, const char* key) {
        J_VAR(const char*, path, J_X(java_concat(J_X(java_concat(J_X(java_concat(J_X(java_concat(array, "[")), java_string_of(J_X(((typeof(&GDInstructionState_eventNumber)) java_virtual_method(this, "eventNumber", "eventNumber(String|)", (void*) &GDInstructionState_eventNumber))(this, index))))), "].")), key)));
        return J_X(J_X(java_double_to_int32(J_X(java_parse_double(J_X(HashMap_getOrDefault(J_F(this->structureStrings), path, "0")))))));
}


// throws Exception
const char* GDInstructionState_readText(GDInstructionState* this, GDSceneGlobals* scene, GDGlobals* game, const char* expression) {
        return J_X(J_X(({ void* c23_receiver = (void*) (J_X(GDInstructionOperands_new(scene, game))); ((typeof(&GDInstructionOperands_text)) java_virtual_method(c23_receiver, "text", "text(String|)", (void*) &GDInstructionOperands_text))(c23_receiver, expression); })));
}


// throws Exception
int32_t GDInstructionState_readColor(GDInstructionState* this, GDSceneGlobals* scene, GDGlobals* game, const char* expression) {
        return J_X(J_X(((int32_t) 0xff000000u) | J_X(GDRichText_rgb(J_X(((typeof(&GDInstructionState_readText)) java_virtual_method(this, "readText", "readText(GDSceneGlobals|GDGlobals|String|)", (void*) &GDInstructionState_readText))(this, scene, game, expression))))));
}


// throws Exception
int32_t GDInstructionState_readNumber(GDInstructionState* this, GDSceneGlobals* scene, GDGlobals* game, const char* expression) {
        return J_X(J_X(java_double_to_int32(J_X(((typeof(&GDInstructionState_readDecimal)) java_virtual_method(this, "readDecimal", "readDecimal(GDSceneGlobals|GDGlobals|String|)", (void*) &GDInstructionState_readDecimal))(this, scene, game, expression)))));
}


// throws Exception
double GDInstructionState_readDecimal(GDInstructionState* this, GDSceneGlobals* scene, GDGlobals* game, const char* expression) {
        return J_X(J_X(({ void* c23_receiver = (void*) (J_X(GDInstructionOperands_new(scene, game))); ((typeof(&GDInstructionOperands_number)) java_virtual_method(c23_receiver, "number", "number(String|)", (void*) &GDInstructionOperands_number))(c23_receiver, expression); })));
}


// throws Exception
int32_t GDInstructionState_repeatExtensionCount(GDInstructionState* this, GDSceneGlobals* scene, GDGlobals* game, GDNode* expression, const char* argument) {
        J_VAR(GDInstructionOperands*, operands, J_X(GDInstructionOperands_new(scene, game)));
        J_VAR(void**, args, J_X((J_X((argument[0] == '\0')) ? J_X(JAVA_ARRAY_NEW(void*, 1)) : J_X(((void**) JAVA_ARRAY_FROM(void*, 2, (void*[]){ JAVA_BOX(""), JAVA_BOX(J_X(JAVA_BOX(J_X(({ void* c23_receiver = (void*) (operands); ((typeof(&GDInstructionOperands_number)) java_virtual_method(c23_receiver, "number", "number(String|)", (void*) &GDInstructionOperands_number))(c23_receiver, argument); }))))) }))))));
        J_S(({ void* c23_receiver = (void*) (expression); ((typeof(&GDNode_processExtensionParams)) java_virtual_method(c23_receiver, "processExtensionParams", "processExtensionParams(Any[]|int[]|long[]|float[]|)", (void*) &GDNode_processExtensionParams))(c23_receiver, args, J_X(JAVA_ARRAY_NEW(int32_t, J_X(java_array_length(args)))), J_X(JAVA_ARRAY_NEW(int64_t, J_X(java_array_length(args)))), J_X(JAVA_ARRAY_NEW(float, J_X(java_array_length(args))))); }));
        return J_X(J_X(Number_intValue((J_X(((Number*) J_X(({ void* c23_receiver = (void*) (expression); ((typeof(&GDNode_getReturnValue)) java_virtual_method(c23_receiver, "getReturnValue", "getReturnValue()", (void*) &GDNode_getReturnValue))(c23_receiver); }))))))));
}


// throws Exception
int32_t GDInstructionState_repeatCount(GDInstructionState* this, GDSceneGlobals* scene, GDGlobals* game, const char* expression) {
        return J_X(J_X(JAVA_TO_INT32(J_X(({ void* c23_receiver = (void*) (J_X(GDInstructionOperands_new(scene, game))); ((typeof(&GDInstructionOperands_number)) java_virtual_method(c23_receiver, "number", "number(String|)", (void*) &GDInstructionOperands_number))(c23_receiver, expression); })))));
}


// throws Exception
void GDInstructionState_sineMotion(GDInstructionState* this, BasicArrayList* layers, const char* behavior, double x, double y, double horizontal, double vertical, double speedX, double speedY, double phaseX, double phaseY, int64_t elapsed) {
        for (int32_t i = 0; J_X(i < J_X(({ void* c23_receiver = (void*) (layers); ((typeof(&BasicArrayList_size)) java_virtual_method(c23_receiver, "size", "size()", (void*) &BasicArrayList_size))(c23_receiver); }))); i++) {
            J_VAR(GDGameLayer*, layer, J_X(((GDGameLayer*) J_X(({ void* c23_receiver = (void*) (layers); ((typeof(&BasicArrayList_get)) java_virtual_method(c23_receiver, "get", "get(int|)", (void*) &BasicArrayList_get))(c23_receiver, i); })))));
            if (J_X(J_X(({ void* c23_receiver = (void*) (layer); ((typeof(&GDGameLayer_isDestroyed)) java_virtual_method(c23_receiver, "isDestroyed", "isDestroyed()", (void*) &GDGameLayer_isDestroyed))(c23_receiver); })) || J_X(!J_X(((typeof(&GDInstructionState_enabled)) java_virtual_method(this, "enabled", "enabled(GDGameLayer|String|)", (void*) &GDInstructionState_enabled))(this, layer, behavior))))) {
                continue;
            }
            if (J_X(!J_X(WeakHashMap_containsKey(J_F(this->oscillations), layer)))) {
                bool initial = x == 0.0 && y == 0.0;
                J_S(WeakHashMap_put(J_F(this->oscillations), layer, J_X(((double*) JAVA_ARRAY_FROM(double, 4, (double[]){ J_X((initial ? J_X(({ void* c23_receiver = (void*) (J_F(layer->gdObject)); ((typeof(&GDObject_X)) java_virtual_method(c23_receiver, "X", "X()", (void*) &GDObject_X))(c23_receiver); })) : x)), J_X((initial ? J_X(({ void* c23_receiver = (void*) (J_F(layer->gdObject)); ((typeof(&GDObject_Y)) java_virtual_method(c23_receiver, "Y", "Y()", (void*) &GDObject_Y))(c23_receiver); })) : y)), phaseX, phaseY })))));
            }
            J_VAR(double*, location, J_X(WeakHashMap_get(J_F(this->oscillations), layer)));
            int32_t left = J_X(J_X((horizontal == 0.0 ? J_X(({ void* c23_receiver = (void*) (J_F(layer->gdObject)); ((typeof(&GDObject_X)) java_virtual_method(c23_receiver, "X", "X()", (void*) &GDObject_X))(c23_receiver); })) : J_X(JAVA_TO_INT32(J_X(JAVA_ROUND(J_X(J_F((*JAVA_AT(location, 0))) + J_X(J_X(cos(J_X(((J_F((*JAVA_AT(location, 2)))) * 3.14159265358979323846 / 180.0)))) * horizontal)))))))));
            int32_t top = J_X(J_X((vertical == 0.0 ? J_X(({ void* c23_receiver = (void*) (J_F(layer->gdObject)); ((typeof(&GDObject_Y)) java_virtual_method(c23_receiver, "Y", "Y()", (void*) &GDObject_Y))(c23_receiver); })) : J_X(JAVA_TO_INT32(J_X(JAVA_ROUND(J_X(J_F((*JAVA_AT(location, 1))) + J_X(J_X(sin(J_X(((J_F((*JAVA_AT(location, 3)))) * 3.14159265358979323846 / 180.0)))) * vertical)))))))));
            J_S(({ auto jo1 = J_X(layer); ({ void* c23_receiver = (void*) (jo1); ((typeof(&GDGameLayer_setPosition)) java_virtual_method(c23_receiver, "setPosition", "setPosition(int|int|int|)", (void*) &GDGameLayer_setPosition))(c23_receiver, left, top, J_X(({ void* c23_receiver = (void*) (layer); ((typeof(&AllBinaryLayer_getZP)) java_virtual_method(c23_receiver, "getZP", "getZP()", (void*) &AllBinaryLayer_getZP))(c23_receiver); }))); }); }));
            J_S(({ void* c23_receiver = (void*) (layer); ((typeof(&GDGameLayer_updateGDObject)) java_virtual_method(c23_receiver, "updateGDObject", "updateGDObject(long|)", (void*) &GDGameLayer_updateGDObject))(c23_receiver, 0); }));
            J_S(J_SET((*JAVA_AT(location, 2)), J_X(__builtin_fmod((J_X(J_F((*JAVA_AT(location, 2))) + speedX * ((double) elapsed) * 0.001)), 360.0))));
            J_S(J_SET((*JAVA_AT(location, 3)), J_X(__builtin_fmod((J_X(J_F((*JAVA_AT(location, 3))) + speedY * ((double) elapsed) * 0.001)), 360.0))));
        }
}


// throws Exception
bool GDInstructionState_attached(GDInstructionState* this, GDGameLayer* child, GDGameLayer* base) {
        return J_X(J_X(J_X(J_X(WeakHashMap_containsKey(J_F(this->attachments), child)) && J_X(J_L((J_X(((GDInstructionState_Attachment*) J_X(WeakHashMap_get(J_F(this->attachments), child)))))->base) == base)) && J_X(!J_X(({ void* c23_receiver = (void*) (base); ((typeof(&GDGameLayer_isDestroyed)) java_virtual_method(c23_receiver, "isDestroyed", "isDestroyed()", (void*) &GDGameLayer_isDestroyed))(c23_receiver); })))));
}


// Java overloaded method: C needs a different name
void GDInstructionState_stick3(GDInstructionState* this, GDGameLayer* child, GDGameLayer* base) {
        if (child != base) {
            J_S(WeakHashMap_put(J_F(this->attachments), child, J_X(GDInstructionState_Attachment_new(child, base))));
        }
}


void GDInstructionState_unstick(GDInstructionState* this, GDGameLayer* child) {
        J_S(WeakHashMap_remove(J_F(this->attachments), child));
}


// throws Exception
void GDInstructionState_updateAttachments(GDInstructionState* this) {
        if (J_X(!J_X(WeakHashMap_isEmpty(J_F(this->attachments))))) {
            {
                J_VAR(void*, java_iterable_10, (void*) (J_X(WeakHashMap_keySet(J_F(this->attachments)))));
                J_VAR(void*, java_iterator_10, java_is_array(java_iterable_10) ? nullptr : java_iterator_of(java_iterable_10));
                const int32_t java_length_10 = java_iterator_10 == nullptr ? java_array_length(java_iterable_10) : 0;
                for (int32_t java_index_10 = 0; java_iterator_10 == nullptr ? java_index_10 < java_length_10 : java_iterator_hasNext(java_iterator_10); java_index_10++) {
                    J_VAR(GDGameLayer*, child, java_iterator_10 == nullptr ? J_F(((GDGameLayer**) java_iterable_10)[java_index_10]) : (GDGameLayer*) java_iterator_next(java_iterator_10));
                J_VAR(GDInstructionState_Attachment*, attachment, J_X(WeakHashMap_get(J_F(this->attachments), child)));
                if (J_X(J_X(!J_X(({ void* c23_receiver = (void*) (child); ((typeof(&GDGameLayer_isDestroyed)) java_virtual_method(c23_receiver, "isDestroyed", "isDestroyed()", (void*) &GDGameLayer_isDestroyed))(c23_receiver); }))) && J_X(!J_X(({ void* c23_receiver = (void*) (J_F(attachment->base)); ((typeof(&GDGameLayer_isDestroyed)) java_virtual_method(c23_receiver, "isDestroyed", "isDestroyed()", (void*) &GDGameLayer_isDestroyed))(c23_receiver); }))))) {
                    J_S(({ void* c23_receiver = (void*) (attachment); ((typeof(&GDInstructionState_Attachment_apply)) java_virtual_method(c23_receiver, "apply", "apply(GDGameLayer|)", (void*) &GDInstructionState_Attachment_apply))(c23_receiver, child); }));
                }
                }
            }
        }
}


void GDInstructionState_registerPlacementDepth(GDInstructionState* this, GDObject* anyType, int32_t logicalDepth, bool zeroDefault) {
        J_VAR(const char*, layer, J_F(anyType->gdLayerName));
        int32_t offset = J_X(J_X(J_F(anyType->zOrder) - logicalDepth));
        J_S(J_SET(anyType->placementDepthBase, offset));
        J_S(HashMap_put(J_F(this->depthOffsets), layer, offset));
        int32_t next = J_X(J_X((zeroDefault ? offset : J_X((J_X(J_F(anyType->zOrder) == J_X((Integer_staticInit(), Integer_MAX_VALUE))) ? J_X((Integer_staticInit(), Integer_MAX_VALUE)) : J_X(J_F(anyType->zOrder) + 1))))));
        if (J_X(J_X(!J_X(HashMap_containsKey(J_F(this->creationDepths), layer))) || J_X(next > J_X(((int32_t) java_unbox_int64(J_X(HashMap_get(J_F(this->creationDepths), layer)))))))) {
            J_S(HashMap_put(J_F(this->creationDepths), layer, next));
        }
}


int32_t GDInstructionState_layerDepthOffset(GDInstructionState* this, const char* layer) {
        return J_X(J_X(((int32_t) java_unbox_int64_nullable(J_X(({ auto jo1 = J_X(layer); HashMap_getOrDefault(J_F(this->depthOffsets), jo1, J_X((J_X((layer[0] == '\0')) ? 200 : 0))); }))))));
}


int32_t GDInstructionState_creationDepth(GDInstructionState* this, const char* layer) {
        return J_X(J_X(((int32_t) java_unbox_int64_nullable(J_X(({ auto jo1 = J_X(layer); HashMap_getOrDefault(J_F(this->creationDepths), jo1, J_X(((typeof(&GDInstructionState_layerDepthOffset)) java_virtual_method(this, "layerDepthOffset", "layerDepthOffset(String|)", (void*) &GDInstructionState_layerDepthOffset))(this, layer))); }))))));
}


// throws Exception
void GDInstructionState_sortByY(GDInstructionState* this, GDGameLayer* layer) {
        int32_t depth = J_X(J_X(({ auto jo1 = J_X(J_L(J_F(layer->gdObject)->placementDepthBase)); jo1 + J_X(({ void* c23_receiver = (void*) (layer); ((typeof(&AllBinaryLayer_getYP)) java_virtual_method(c23_receiver, "getYP", "getYP()", (void*) &AllBinaryLayer_getYP))(c23_receiver); })); })));
        if (J_X(({ auto jo2 = J_X(depth); (bool) (jo2 != J_X(({ void* c23_receiver = (void*) (layer); ((typeof(&AllBinaryLayer_getZP)) java_virtual_method(c23_receiver, "getZP", "getZP()", (void*) &AllBinaryLayer_getZP))(c23_receiver); }))); }))) {
            J_S(J_SET(J_F(layer->gdObject)->zOrder, depth));
            J_S(({ auto jo3 = J_X(layer); auto jo4 = J_X(J_X(({ void* c23_receiver = (void*) (layer); ((typeof(&AllBinaryLayer_getXP)) java_virtual_method(c23_receiver, "getXP", "getXP()", (void*) &AllBinaryLayer_getXP))(c23_receiver); }))); auto jo5 = J_X(J_X(({ void* c23_receiver = (void*) (layer); ((typeof(&AllBinaryLayer_getYP)) java_virtual_method(c23_receiver, "getYP", "getYP()", (void*) &AllBinaryLayer_getYP))(c23_receiver); }))); ({ void* c23_receiver = (void*) (jo3); ((typeof(&GDGameLayer_setPosition)) java_virtual_method(c23_receiver, "setPosition", "setPosition(int|int|int|)", (void*) &GDGameLayer_setPosition))(c23_receiver, jo4, jo5, depth); }); }));
            J_S(((typeof(&GDInstructionState_updateDepth)) java_virtual_method(this, "updateDepth", "updateDepth(GDGameLayer|)", (void*) &GDInstructionState_updateDepth))(this, layer));
        }
}


// throws Exception
void GDInstructionState_updateDepth(GDInstructionState* this, GDGameLayer* layer) {
        if (J_X(!J_F(this->initialDepthChecked))) {
            J_S(J_SET(this->initialDepthPending, true));
        }
        J_S(({ void* c23_receiver = (void*) (J_F(this->layerManager)); ((typeof(&LayerManager_update)) java_virtual_method(c23_receiver, "update", "update(AllBinaryLayer|)", (void*) &LayerManager_update))(c23_receiver, layer); }));
}


// throws Exception
static void GDInstructionState_initializeDepthOrder(GDInstructionState* this) {
        int32_t count = J_X(J_X(({ void* c23_receiver = (void*) (J_F(this->layerManager)); ((typeof(&LayerManager_getSize)) java_virtual_method(c23_receiver, "getSize", "getSize()", (void*) &LayerManager_getSize))(c23_receiver); })));
        if (count == 0) {
            return;
        }
        int32_t previous = J_X(J_X((Integer_staticInit(), Integer_MAX_VALUE)));
        for (int32_t i = 0; i < count; i++) {
            if (J_X(java_instanceof(J_X(({ void* c23_receiver = (void*) (J_F(this->layerManager)); ((typeof(&LayerManager_getLayerAt)) java_virtual_method(c23_receiver, "getLayerAt", "getLayerAt(int|)", (void*) &LayerManager_getLayerAt))(c23_receiver, i); })), "AllBinaryLayer"))) {
                J_VAR(AllBinaryLayer*, item, J_X(((AllBinaryLayer*) J_X(({ void* c23_receiver = (void*) (J_F(this->layerManager)); ((typeof(&LayerManager_getLayerAt)) java_virtual_method(c23_receiver, "getLayerAt", "getLayerAt(int|)", (void*) &LayerManager_getLayerAt))(c23_receiver, i); })))));
                if (J_X(J_X(({ void* c23_receiver = (void*) (item); ((typeof(&AllBinaryLayer_getZP)) java_virtual_method(c23_receiver, "getZP", "getZP()", (void*) &AllBinaryLayer_getZP))(c23_receiver); })) > previous)) {
                    J_S(({ void* c23_receiver = (void*) (J_F(this->layerManager)); ((typeof(&LayerManager_update)) java_virtual_method(c23_receiver, "update", "update(AllBinaryLayer|)", (void*) &LayerManager_update))(c23_receiver, item); }));
                } else {
                    J_S(previous = J_X(({ void* c23_receiver = (void*) (item); ((typeof(&AllBinaryLayer_getZP)) java_virtual_method(c23_receiver, "getZP", "getZP()", (void*) &AllBinaryLayer_getZP))(c23_receiver); })));
                }
            }
        }
        J_S(J_SET(this->initialDepthChecked, true));
        J_S(J_SET(this->initialDepthPending, false));
}


// throws Exception
void GDInstructionState_update(GDInstructionState* this, GDSceneGlobals* scene) {
        if (J_X(!J_X(HashMap_isEmpty(J_F(this->shadows))))) {
            J_VAR(Iterator*, trails, J_X(Collection_iterator(J_X(HashMap_values(J_F(this->shadows))))));
            while (J_X(Iterator_hasNext(trails))) {
                if (J_X(JAVA_CALL_AS(bool, J_X(Iterator_next(trails)), "expired"))) {
                    J_S(Iterator_remove(trails));
                }
            }
        }
        if (J_F(this->initialDepthPending)) {
            J_S(GDInstructionState_initializeDepthOrder(this));
        }
        J_S(GDInstructionState_resumeDueCalls(this));
        J_S(({ void* c23_receiver = (void*) (J_F(this->tweens)); ((typeof(&GDPositionTweens_update)) java_virtual_method(c23_receiver, "update", "update(long|)", (void*) &GDPositionTweens_update))(c23_receiver, J_F(this->sceneMillis)); }));
        J_S(GDInstructionState_finishDragReturns(this));
        int64_t now = J_X(J_X(java_current_time_millis()));
        for (int32_t i = J_X(J_X(J_X(ArrayList_size(J_F(this->fades))) - 1)); i >= 0; i--) {
            if (J_X(JAVA_CALL(J_X(ArrayList_get(J_F(this->fades), i)), step, now))) {
                J_S(ArrayList_remove(J_F(this->fades), i));
            }
        }
        J_VAR0(GDInstructionState_Response*, response);
        while (J_X((J_X((J_SETV(response, J_X(ConcurrentLinkedQueue_poll(J_F(this->responses))))))) != nullptr)) {
            if (J_X(J_F(response->generation) == J_F(this->generation))) {
                J_S(({ void* c23_receiver = (void*) (J_F(this->variables)); ((typeof(&GDInstructionVariables_set)) java_virtual_method(c23_receiver, "set", "set(Any|String|Any|)", (void*) &GDInstructionVariables_set))(c23_receiver, scene, J_F(response->destination), J_F(response->body)); }));
                {
                    J_VAR(void*, java_iterable_13, (void*) (J_F(response->continuation)));
                    J_VAR(void*, java_iterator_13, java_is_array(java_iterable_13) ? nullptr : java_iterator_of(java_iterable_13));
                    const int32_t java_length_13 = java_iterator_13 == nullptr ? java_array_length(java_iterable_13) : 0;
                    for (int32_t java_index_13 = 0; java_iterator_13 == nullptr ? java_index_13 < java_length_13 : java_iterator_hasNext(java_iterator_13); java_index_13++) {
                        J_VAR(GDNode*, action, java_iterator_13 == nullptr ? J_F(((GDNode**) java_iterable_13)[java_index_13]) : (GDNode*) java_iterator_next(java_iterator_13));
                    J_S(({ void* c23_receiver = (void*) (action); ((typeof(&GDNode_process)) java_virtual_method(c23_receiver, "process", "process()", (void*) &GDNode_process))(c23_receiver); }));
                    }
                }
            }
        }
}


// throws Exception
// Java overloaded method: C needs a different name
void GDInstructionState_channel6(GDInstructionState* this, GDGlobals* game, int32_t index, const char* action, int32_t volume, double seconds) {
        if (J_X(J_X(java_string_equals("FadeMusicVolume", action)) || J_X(java_string_equals("FadeSoundVolume", action)))) {
            J_VAR(HashMap*, channels, J_X((J_X(java_string_equals("FadeSoundVolume", action)) ? J_F(game->soundChannels) : J_F(game->musicChannels))));
            if (J_X(!J_X(HashMap_containsKey(channels, JAVA_BOX(index))))) {
                return;
            }
            for (int32_t j = J_X(J_X(J_X(ArrayList_size(J_F(this->fades))) - 1)); j >= 0; j--) {
                J_VAR(GDInstructionState_Fade*, current, J_X(ArrayList_get(J_F(this->fades), j)));
                if (J_X(J_X(J_F(current->channels) == channels) && J_X(J_F(current->index) == index))) {
                    J_S(ArrayList_remove(J_F(this->fades), j));
                }
            }
            J_VAR(GDInstructionState_Fade*, fade, J_X(GDInstructionState_Fade_new(channels, index, volume, J_X(java_double_to_int64((seconds * 1000.0))))));
            if (J_X(!J_X(({ void* c23_receiver = (void*) (fade); ((typeof(&GDInstructionState_Fade_step)) java_virtual_method(c23_receiver, "step", "step(long|)", (void*) &GDInstructionState_Fade_step))(c23_receiver, J_X(java_current_time_millis())); })))) {
                J_S(ArrayList_add(J_F(this->fades), fade));
            }
            return;
        }
        bool music = J_X(J_X(J_X(java_string_equals("PauseMusicChannel", action)) || J_X(java_string_equals("ResumeMusicChannel", action))));
        J_VAR(GDGlobals_Channel*, sound, J_X(HashMap_get((J_X((music ? J_F(game->musicChannels) : J_F(game->soundChannels)))), JAVA_BOX(index))));
        if (sound == nullptr) {
            return;
        }
        if (J_X(J_X(java_string_equals("PauseSoundCanal", action)) || J_X(java_string_equals("PauseMusicChannel", action)))) {
            if (J_X(!J_F(sound->paused))) {
                J_S(({ void* c23_receiver = (void*) (J_F(sound->player)); ((typeof(&PlayerComposite_stop)) java_virtual_method(c23_receiver, "stop", "stop()", (void*) &PlayerComposite_stop))(c23_receiver); }));
                J_S(J_SET(sound->paused, true));
            }
        } else if (J_F(sound->paused)) {
            int64_t pausedAt = J_X(J_X(({ void* c23_receiver = (void*) (J_F(sound->player)); ((typeof(&PlayerComposite_getMediaTime)) java_virtual_method(c23_receiver, "getMediaTime", "getMediaTime()", (void*) &PlayerComposite_getMediaTime))(c23_receiver); })));
            if (pausedAt > 0LL) {
                J_S(({ void* c23_receiver = (void*) (J_F(sound->player)); ((typeof(&PlayerComposite_setMediaTime)) java_virtual_method(c23_receiver, "setMediaTime", "setMediaTime(long|)", (void*) &PlayerComposite_setMediaTime))(c23_receiver, pausedAt); }));
                J_S(Player_start(J_X(({ void* c23_receiver = (void*) (J_F(sound->player)); ((typeof(&PlayerComposite_getPlayerP)) java_virtual_method(c23_receiver, "getPlayerP", "getPlayerP()", (void*) &PlayerComposite_getPlayerP))(c23_receiver); }))));
            } else {
                J_S(({ void* c23_receiver = (void*) (J_F(sound->player)); ((typeof(&PlayerComposite_start)) java_virtual_method(c23_receiver, "start", "start()", (void*) &PlayerComposite_start))(c23_receiver); }));
            }
            J_S(J_SET(sound->paused, false));
        }
}


HashMap* GDInstructionState_effects(GDInstructionState* this, GDGameLayer* layer) {
        if (J_X(!J_X(WeakHashMap_containsKey(J_F(this->effects), layer)))) {
            J_S(({ auto jo1 = J_X(layer); WeakHashMap_put(J_F(this->effects), jo1, J_X(HashMap_new())); }));
        }
        return J_X(J_X(WeakHashMap_get(J_F(this->effects), layer)));
}


// throws Exception
void GDInstructionState_deleteStorage(GDInstructionState* this, const char* name, AbeClientInformationInterface* client) {
        J_VAR(JSONPersistance*, storageFile, J_X(JSONPersistance_new(name)));
        J_S(({ void* c23_receiver = (void*) (storageFile); ((typeof(&JSONPersistance_loadAll2)) java_virtual_method(c23_receiver, "loadAll@2", "loadAll(AbeClientInformationInterface|)", (void*) &JSONPersistance_loadAll2))(c23_receiver, client); }));
        J_S(({ void* c23_receiver = (void*) (storageFile); ((typeof(&BasicPersitance_deleteAll)) java_virtual_method(c23_receiver, "deleteAll", "deleteAll(AbeClientInformationInterface|)", (void*) &BasicPersitance_deleteAll))(c23_receiver, client); }));
        J_S(((typeof(&GDInstructionState_unloadStorage)) java_virtual_method(this, "unloadStorage", "unloadStorage(String|)", (void*) &GDInstructionState_unloadStorage))(this, name));
}


void GDInstructionState_unloadStorage(GDInstructionState* this, const char* name) {
        J_S(HashMap_remove(J_F(this->storage), name));
}


// throws Exception
void GDInstructionState_storeValue(GDInstructionState* this, const char* name, JSONObject* record, const char* path, void* value, AbeClientInformationInterface* client) {
        J_VAR(JSONObject*, parent, record);
        int32_t begin = 0;
        int32_t slash = J_X(J_X(java_string_indexOf(path, u'/')));
        while (slash >= 0) {
            J_VAR(const char*, key, J_X(java_substring(path, begin, slash)));
            if (J_X(!J_X(({ void* c23_receiver = (void*) (parent); ((typeof(&JSONObject_has)) java_virtual_method(c23_receiver, "has", "has(String|)", (void*) &JSONObject_has))(c23_receiver, key); })))) {
                J_S(JSONObject_put(parent, key, J_X(JAVA_BOX(J_X(JSONObject_new())))));
            }
            J_S(J_SETV(parent, J_X(({ void* c23_receiver = (void*) (parent); ((typeof(&JSONObject_getJSONObject)) java_virtual_method(c23_receiver, "getJSONObject", "getJSONObject(String|)", (void*) &JSONObject_getJSONObject))(c23_receiver, key); }))));
            begin = slash + 1;
            J_S(slash = J_X(java_string_indexOf(path, u'/', begin)));
        }
        J_VAR(const char*, key, J_X(java_substring_from(path, begin)));
        if (J_X(J_X(({ void* c23_receiver = (void*) (parent); ((typeof(&JSONObject_has)) java_virtual_method(c23_receiver, "has", "has(String|)", (void*) &JSONObject_has))(c23_receiver, key); })) && J_X(!(J_X(java_instanceof(J_X(({ void* c23_receiver = (void*) (parent); ((typeof(&JSONObject_get)) java_virtual_method(c23_receiver, "get", "get(String|)", (void*) &JSONObject_get))(c23_receiver, key); })), "JSONObject")))))) {
            J_S(JSONObject_put(parent, key, value));
        } else {
            if (J_X(!J_X(({ void* c23_receiver = (void*) (parent); ((typeof(&JSONObject_has)) java_virtual_method(c23_receiver, "has", "has(String|)", (void*) &JSONObject_has))(c23_receiver, key); })))) {
                J_S(JSONObject_put(parent, key, J_X(JAVA_BOX(J_X(JSONObject_new())))));
            }
            J_S(JSONObject_put(J_X(({ void* c23_receiver = (void*) (parent); ((typeof(&JSONObject_getJSONObject)) java_virtual_method(c23_receiver, "getJSONObject", "getJSONObject(String|)", (void*) &JSONObject_getJSONObject))(c23_receiver, key); })), "value", value));
        }
        J_S(({ auto jo1 = J_X(J_X(JSONPersistance_new(name))); ({ void* c23_receiver = (void*) (jo1); ((typeof(&JSONPersistance_save)) java_virtual_method(c23_receiver, "save", "save(AbeClientInformationInterface|String|)", (void*) &JSONPersistance_save))(c23_receiver, client, J_X(java_to_string(record))); }); }));
        J_S(((typeof(&GDInstructionState_refreshStorage)) java_virtual_method(this, "refreshStorage", "refreshStorage(String|JSONObject|)", (void*) &GDInstructionState_refreshStorage))(this, name, record));
}


void GDInstructionState_refreshStorage(GDInstructionState* this, const char* name, JSONObject* record) {
        if (J_X(HashMap_containsKey(J_F(this->storage), name))) {
            J_S(HashMap_put(J_F(this->storage), name, record));
        }
}


// throws Exception
JSONObject* GDInstructionState_load(GDInstructionState* this, const char* name, AbeClientInformationInterface* client, bool cache) {
        if (J_X(!cache && J_X(HashMap_containsKey(J_F(this->storage), name)))) {
            return J_X(J_X(HashMap_get(J_F(this->storage), name)));
        }
        J_VAR(JSONPersistance*, persistence, J_X(JSONPersistance_new(name)));
        J_S(({ void* c23_receiver = (void*) (persistence); ((typeof(&JSONPersistance_loadAll2)) java_virtual_method(c23_receiver, "loadAll@2", "loadAll(AbeClientInformationInterface|)", (void*) &JSONPersistance_loadAll2))(c23_receiver, client); }));
        J_VAR(const char*, json, J_X(({ void* c23_receiver = (void*) (persistence); ((typeof(&JSONPersistance_getJSONAsString)) java_virtual_method(c23_receiver, "getJSONAsString", "getJSONAsString()", (void*) &JSONPersistance_getJSONAsString))(c23_receiver); })));
        J_VAR(JSONObject*, result, J_X((J_X((json[0] == '\0')) ? J_X(JSONObject_new()) : J_X(((JSONObject*) J_X(({ void* c23_receiver = (void*) (J_X(JSONTokener_new(json))); ((typeof(&JSONTokener_nextValue)) java_virtual_method(c23_receiver, "nextValue", "nextValue()", (void*) &JSONTokener_nextValue))(c23_receiver); })))))));
        if (cache) {
            J_S(HashMap_put(J_F(this->storage), name, result));
        }
        return J_X(result);
}


void GDInstructionState_request(GDInstructionState* this, const char* url, const char* body, const char* method, const char* contentType, const char* result, const char* error, GDNode** continuation) {
        int32_t token = J_X(J_F(this->generation));
        J_VAR(Thread*, worker, J_X(({ Thread_staticInit(); Thread_new2(J_X(GDInstructionState_Anon2_initFields(GDInstructionState_Anon2_alloc(this, token, url, body, method, contentType, result, error, continuation))), "GD request"); })));
        J_S(Thread_setDaemon(worker, true));
        J_S(({ void* c23_receiver = (void*) (worker); ((typeof(&Thread_start)) java_virtual_method(c23_receiver, "start", "start()", (void*) &Thread_start))(c23_receiver); }));
}


JAVA_REFS_OF(GDInstructionState_Swipe, nullptr, JAVA_FIELD_OFFSET(GDInstructionState_Swipe, enabled), JAVA_FIELD_OFFSET(GDInstructionState_Swipe, active), JAVA_FIELD_OFFSET(GDInstructionState_Swipe, pointer), JAVA_FIELD_OFFSET(GDInstructionState_Swipe, start), JAVA_FIELD_OFFSET(GDInstructionState_Swipe, end), JAVA_FIELD_OFFSET(GDInstructionState_Swipe, endFrame), JAVA_FIELD_OFFSET(GDInstructionState_Swipe, x), JAVA_FIELD_OFFSET(GDInstructionState_Swipe, y), JAVA_FIELD_OFFSET(GDInstructionState_Swipe, lastX), JAVA_FIELD_OFFSET(GDInstructionState_Swipe, lastY), JAVA_FIELD_OFFSET(GDInstructionState_Swipe, layer), -1);

    
    
    
    
    
    

static void GDInstructionState_Swipe_staticInitBody(void) {
}

void GDInstructionState_Swipe_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.canvas.GDInstructionState$Swipe", GDInstructionState_Swipe_staticInitBody);
}

void GDInstructionState_Swipe_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDInstructionState_Swipe", nullptr);
    java_register_class_name("GDInstructionState_Swipe", "org.allbinary.game.canvas.GDInstructionState$Swipe");
    java_register_method("GDInstructionState_Swipe", "<new>", (void*) GDInstructionState_Swipe_new);
    java_register_method("GDInstructionState_Swipe", "begin", (void*) GDInstructionState_Swipe_begin);
    java_register_method("GDInstructionState_Swipe", "begin(int|GPoint|long|)", (void*) GDInstructionState_Swipe_begin);
    java_register_method("GDInstructionState_Swipe", "begin@4", (void*) GDInstructionState_Swipe_begin);
    java_register_method("GDInstructionState_Swipe", "move", (void*) GDInstructionState_Swipe_move);
    java_register_method("GDInstructionState_Swipe", "move(int|GPoint|boolean|long|long|)", (void*) GDInstructionState_Swipe_move);
    java_register_method("GDInstructionState_Swipe", "move@6", (void*) GDInstructionState_Swipe_move);
    java_register_method("GDInstructionState_Swipe", "measure", (void*) GDInstructionState_Swipe_measure);
    java_register_method("GDInstructionState_Swipe", "measure(String|)", (void*) GDInstructionState_Swipe_measure);
    java_register_method("GDInstructionState_Swipe", "measure@2", (void*) GDInstructionState_Swipe_measure);
    java_register_method("GDInstructionState_Swipe", "average", (void*) GDInstructionState_Swipe_average);
    java_register_method("GDInstructionState_Swipe", "average(boolean|)", (void*) GDInstructionState_Swipe_average);
    java_register_method("GDInstructionState_Swipe", "average@2", (void*) GDInstructionState_Swipe_average);
    java_register_method("GDInstructionState_Swipe", "value", (void*) GDInstructionState_Swipe_value);
    java_register_method("GDInstructionState_Swipe", "value(String|long|)", (void*) GDInstructionState_Swipe_value);
    java_register_method("GDInstructionState_Swipe", "value@3", (void*) GDInstructionState_Swipe_value);
    java_register_method("GDInstructionState_Swipe", "direction", (void*) GDInstructionState_Swipe_direction);
    java_register_method("GDInstructionState_Swipe", "direction(String|)", (void*) GDInstructionState_Swipe_direction);
    java_register_method("GDInstructionState_Swipe", "direction@2", (void*) GDInstructionState_Swipe_direction);
    registered = true;
}

static void GDInstructionState_Swipe_initFields(GDInstructionState_Swipe* this) {
        
        
        
        
        
        J_S(J_SET(this->endFrame, ((int64_t) (-1))));
        
        
        
        
        J_S(J_SET(this->layer, ""));
}

void GDInstructionState_Swipe_init(GDInstructionState_Swipe* this) {
    GDInstructionState_Swipe_register();
    GDInstructionState_Swipe_staticInit();
    GDInstructionState_Swipe_initFields(this);
}

GDInstructionState_Swipe* GDInstructionState_Swipe_new(void) {
    GDInstructionState_Swipe* this = JAVA_NEW(GDInstructionState_Swipe);
    GDInstructionState_Swipe_init(this);
    return this;
}
    

    void GDInstructionState_Swipe_begin(GDInstructionState_Swipe* this, int32_t pointer, GPoint* point, int64_t now) {
            if (J_X(J_X(!J_F(this->enabled)) || J_F(this->active))) {
                return;
            }
            J_S(J_SET(this->active, true));
            J_S(J_SET(this->pointer, pointer));
            J_S(J_SET(this->start, now));
            J_S(J_SET(this->x, J_X(({ void* c23_receiver = (void*) (point); ((typeof(&GPoint_getX)) java_virtual_method(c23_receiver, "getX", "getX()", (void*) &GPoint_getX))(c23_receiver); }))));
            J_S(J_SET(this->y, J_X(({ void* c23_receiver = (void*) (point); ((typeof(&GPoint_getY)) java_virtual_method(c23_receiver, "getY", "getY()", (void*) &GPoint_getY))(c23_receiver); }))));
            J_S(J_SET(this->lastX, J_F(this->x)));
            J_S(J_SET(this->lastY, J_F(this->y)));
    }
    

    void GDInstructionState_Swipe_move(GDInstructionState_Swipe* this, int32_t pointer, GPoint* point, bool ended, int64_t now, int64_t frame) {
            if (J_X(J_X(!J_F(this->active)) || J_X(pointer != J_F(this->pointer)))) {
                return;
            }
            J_S(J_SET(this->lastX, J_X(({ void* c23_receiver = (void*) (point); ((typeof(&GPoint_getX)) java_virtual_method(c23_receiver, "getX", "getX()", (void*) &GPoint_getX))(c23_receiver); }))));
            J_S(J_SET(this->lastY, J_X(({ void* c23_receiver = (void*) (point); ((typeof(&GPoint_getY)) java_virtual_method(c23_receiver, "getY", "getY()", (void*) &GPoint_getY))(c23_receiver); }))));
            if (ended) {
                J_S(J_SET(this->active, false));
                J_S(J_SET(this->end, now));
                J_S(J_SET(this->endFrame, frame));
            }
    }
    

    double GDInstructionState_Swipe_measure(GDInstructionState_Swipe* this, const char* expression) {
            int32_t dx = J_X(J_X(J_F(this->lastX) - J_F(this->x)));
            int32_t dy = J_X(J_X(J_F(this->lastY) - J_F(this->y)));
            double length = J_X(J_X(ceil(J_X(hypot(dx, dy)))));
            {
                J_VAR(const char*, c23Text2, J_X(java_string_replace(J_X(java_string_replace(J_X(java_substring_from(expression, J_X(J_X(java_string_lastIndexOf(expression, u':')) + 1))), "this.gdUtil.", "")), "()", "")));
                switch (J_X((J_X(java_string_equals(c23Text2, "StartPointX")) ? 0 : J_X((J_X(java_string_equals(c23Text2, "StartPointY")) ? 1 : J_X((J_X(java_string_equals(c23Text2, "EndPointX")) ? 2 : J_X((J_X(java_string_equals(c23Text2, "EndPointY")) ? 3 : J_X((J_X(java_string_equals(c23Text2, "DirectionX")) ? 4 : J_X((J_X(java_string_equals(c23Text2, "DirectionY")) ? 5 : J_X((J_X(java_string_equals(c23Text2, "DirectionNormX")) ? 6 : J_X((J_X(java_string_equals(c23Text2, "DirectionNormY")) ? 7 : J_X((J_X(java_string_equals(c23Text2, "Length")) ? 8 : J_X((J_X(java_string_equals(c23Text2, "Angle")) ? 9 : -1))))))))))))))))))))) {
                    case 0:
                        return J_X(((double) J_F(this->x)));
                    case 1:
                        return J_X(((double) J_F(this->y)));
                    case 2:
                        return J_X(J_F(this->lastX));
                    case 3:
                        return J_X(J_F(this->lastY));
                    case 4:
                        return ((double) dx);
                    case 5:
                        return ((double) dy);
                    case 6:
                        return (length == 0.0 ? 0 : ((double) dx) / length);
                    case 7:
                        return (length == 0.0 ? 0 : ((double) dy) / length);
                    case 8:
                        return length;
                    case 9:
                        return J_X(J_X(((J_X(atan2(dy, dx))) * 180.0 / 3.14159265358979323846)));
                    default:
                        java_throw(J_X(java_exception_new("IllegalArgumentException", expression)));
                }
            }
    }
    

    const char* GDInstructionState_Swipe_average(GDInstructionState_Swipe* this, bool diagonal) {
            int32_t index = J_X(J_X(java_math_floorMod(J_X(java_double_to_int32(J_X(floor(J_X(J_X(J_X(((typeof(&GDInstructionState_Swipe_measure)) java_virtual_method(this, "measure", "measure(String|)", (void*) &GDInstructionState_Swipe_measure))(this, "Angle")) / ((double) ((diagonal ? 45 : 90)))) + 0.5))))), (diagonal ? 8 : 4))));
            return J_X(J_X((diagonal ? J_L((*JAVA_AT(J_X(((const char**) JAVA_ARRAY_FROM(const char*, 8, (const char*[]){ "RIGHT", "DOWN-RIGHT", "DOWN", "DOWN-LEFT", "LEFT", "UP-LEFT", "UP", "UP-RIGHT" }))), index))) : J_L((*JAVA_AT(J_X(((const char**) JAVA_ARRAY_FROM(const char*, 4, (const char*[]){ "RIGHT", "DOWN", "LEFT", "UP" }))), index))))));
    }
    

    double GDInstructionState_Swipe_value(GDInstructionState_Swipe* this, const char* function, int64_t now) {
            int32_t dx = J_X(J_X(J_F(this->lastX) - J_F(this->x)));
            int32_t dy = J_X(J_X(J_F(this->lastY) - J_F(this->y)));
            {
                J_VAR(const char*, c23Text1, J_X(java_string_replace(J_X(java_substring_from(function, J_X(J_X(java_string_lastIndexOf(function, u':')) + 1))), "this.gdUtil.", "")));
                switch (J_X((J_X(java_string_equals(c23Text1, "StartX")) ? 0 : J_X((J_X(java_string_equals(c23Text1, "StartY")) ? 1 : J_X((J_X(java_string_equals(c23Text1, "EndX")) ? 2 : J_X((J_X(java_string_equals(c23Text1, "EndY")) ? 3 : J_X((J_X(java_string_equals(c23Text1, "DistanceX")) ? 4 : J_X((J_X(java_string_equals(c23Text1, "DistanceY")) ? 5 : J_X((J_X(java_string_equals(c23Text1, "Distance")) ? 6 : J_X((J_X(java_string_equals(c23Text1, "Angle")) ? 7 : J_X((J_X(java_string_equals(c23Text1, "Duration")) ? 8 : -1))))))))))))))))))) {
                    case 0:
                        return J_X(((double) J_F(this->x)));
                    case 1:
                        return J_X(((double) J_F(this->y)));
                    case 2:
                        return J_X(J_X((J_F(this->active) ? 0 : J_F(this->lastX))));
                    case 3:
                        return J_X(J_X((J_F(this->active) ? 0 : J_F(this->lastY))));
                    case 4:
                        return J_X(J_X(JAVA_ABS(dx)));
                    case 5:
                        return J_X(J_X(JAVA_ABS(dy)));
                    case 6:
                        return J_X(J_X(sqrt(((double) dx) * ((double) dx) + ((double) dy) * ((double) dy))));
                    case 7:
                        return J_X(J_X(((J_X(atan2(dy, dx))) * 180.0 / 3.14159265358979323846)));
                    case 8:
                        return J_X(J_X((J_X((J_X((J_F(this->active) ? now : J_F(this->end)))) - J_F(this->start))) * 0.001));
                    default:
                        java_throw(J_X(java_exception_new("IllegalArgumentException", function)));
                }
            }
    }
    

    bool GDInstructionState_Swipe_direction(GDInstructionState_Swipe* this, const char* expected) {
            int32_t dx = J_X(J_X(J_F(this->lastX) - J_F(this->x)));
            int32_t dy = J_X(J_X(J_F(this->lastY) - J_F(this->y)));
            return J_X(J_X(java_string_equals(expected, J_X((J_X(J_X(JAVA_ABS(dx)) > J_X(JAVA_ABS(dy))) ? ((dx < 0 ? "Left" : "Right")) : ((dy < 0 ? "Up" : "Down")))))));
    }


JAVA_REFS_OF(GDInstructionState_Orbit, nullptr, JAVA_FIELD_OFFSET(GDInstructionState_Orbit, quantity), JAVA_FIELD_OFFSET(GDInstructionState_Orbit, speed), JAVA_FIELD_OFFSET(GDInstructionState_Orbit, radiusX), JAVA_FIELD_OFFSET(GDInstructionState_Orbit, radiusY), JAVA_FIELD_OFFSET(GDInstructionState_Orbit, spin), JAVA_FIELD_OFFSET(GDInstructionState_Orbit, angle), JAVA_FIELD_OFFSET(GDInstructionState_Orbit, depth), JAVA_FIELD_OFFSET(GDInstructionState_Orbit, fillGap), JAVA_FIELD_OFFSET(GDInstructionState_Orbit, offsets), -1);

    

static void GDInstructionState_Orbit_staticInitBody(void) {
}

void GDInstructionState_Orbit_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.canvas.GDInstructionState$Orbit", GDInstructionState_Orbit_staticInitBody);
}

void GDInstructionState_Orbit_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDInstructionState_Orbit", nullptr);
    java_register_class_name("GDInstructionState_Orbit", "org.allbinary.game.canvas.GDInstructionState$Orbit");
    java_register_method("GDInstructionState_Orbit", "<new>", (void*) GDInstructionState_Orbit_new);
    java_register_method("GDInstructionState_Orbit", "animate", (void*) GDInstructionState_Orbit_animate);
    java_register_method("GDInstructionState_Orbit", "animate(GDInstructionState|GDGameLayer|GDExtensionObjectList|double|)", (void*) GDInstructionState_Orbit_animate);
    java_register_method("GDInstructionState_Orbit", "animate@5", (void*) GDInstructionState_Orbit_animate);
    registered = true;
}

static void GDInstructionState_Orbit_initFields(GDInstructionState_Orbit* this) {
        
        
        
        
        
        
        
        
        J_S(J_SET(this->offsets, J_X(WeakHashMap_new())));
}

void GDInstructionState_Orbit_init(GDInstructionState_Orbit* this) {
    GDInstructionState_Orbit_register();
    GDInstructionState_Orbit_staticInit();
    GDInstructionState_Orbit_initFields(this);
}

GDInstructionState_Orbit* GDInstructionState_Orbit_new(void) {
    GDInstructionState_Orbit* this = JAVA_NEW(GDInstructionState_Orbit);
    GDInstructionState_Orbit_init(this);
    return this;
}
    

    // throws Exception
    void GDInstructionState_Orbit_animate(GDInstructionState_Orbit* this, GDInstructionState* state, GDGameLayer* center, GDExtensionObjectList* factory, double seconds) {
            J_VAR(ArrayList*, children, J_X(ArrayList_new()));
            for (int32_t index = 0; J_X(index < J_X(({ void* c23_receiver = (void*) (J_F(factory->instances)); ((typeof(&BasicArrayList_size)) java_virtual_method(c23_receiver, "size", "size()", (void*) &BasicArrayList_size))(c23_receiver); }))); index++) {
                J_VAR(GDGameLayer*, child, J_X(((GDGameLayer*) J_X(({ void* c23_receiver = (void*) (J_F(factory->instances)); ((typeof(&BasicArrayList_get)) java_virtual_method(c23_receiver, "get", "get(int|)", (void*) &BasicArrayList_get))(c23_receiver, index); })))));
                if (J_X(J_X(!J_X(({ void* c23_receiver = (void*) (child); ((typeof(&GDGameLayer_isDestroyed)) java_virtual_method(c23_receiver, "isDestroyed", "isDestroyed()", (void*) &GDGameLayer_isDestroyed))(c23_receiver); }))) && J_X(({ void* c23_receiver = (void*) (J_F(center->linkedGDGameLayerList)); ((typeof(&BasicArrayList_contains)) java_virtual_method(c23_receiver, "contains", "contains(Any|)", (void*) &BasicArrayList_contains))(c23_receiver, child); })))) {
                    J_S(ArrayList_add(children, child));
                }
            }
            int32_t count = J_X(J_X(JAVA_MAX(0, J_X(java_double_to_int32(J_F(this->quantity))))));
            bool changed = J_X(J_X(count != J_X(ArrayList_size(children))));
            while (J_X(J_X(ArrayList_size(children)) > count)) {
                J_VAR(GDGameLayer*, removed, J_X(ArrayList_remove(children, J_X(J_X(ArrayList_size(children)) - 1))));
                J_S(({ void* c23_receiver = (void*) (J_F(center->linkedGDGameLayerList)); ((typeof(&BasicArrayList_remove)) java_virtual_method(c23_receiver, "remove", "remove(Any|)", (void*) &BasicArrayList_remove))(c23_receiver, removed); }));
                J_S(({ void* c23_receiver = (void*) (J_F(removed->linkedGDGameLayerList)); ((typeof(&BasicArrayList_remove)) java_virtual_method(c23_receiver, "remove", "remove(Any|)", (void*) &BasicArrayList_remove))(c23_receiver, center); }));
                J_S(WeakHashMap_remove(J_F(this->offsets), removed));
                J_S(({ void* c23_receiver = (void*) (removed); ((typeof(&GDGameLayer_setDestroyed)) java_virtual_method(c23_receiver, "setDestroyed", "setDestroyed(boolean|)", (void*) &GDGameLayer_setDestroyed))(c23_receiver, true); }));
            }
            while (J_X(J_X(ArrayList_size(children)) < count)) {
                J_VAR(GDGameLayer*, child, J_X(({ auto jo1 = J_X(J_X(({ void* c23_receiver = (void*) (center); ((typeof(&AllBinaryLayer_getXP)) java_virtual_method(c23_receiver, "getXP", "getXP()", (void*) &AllBinaryLayer_getXP))(c23_receiver); }))); auto jo2 = J_X(J_X(({ void* c23_receiver = (void*) (center); ((typeof(&AllBinaryLayer_getYP)) java_virtual_method(c23_receiver, "getYP", "getYP()", (void*) &AllBinaryLayer_getYP))(c23_receiver); }))); ({ void* c23_receiver = (void*) (factory); ((typeof(&GDExtensionObjectList_create)) java_virtual_method(c23_receiver, "create", "create(GDInstructionState|int|int|String|)", (void*) &GDExtensionObjectList_create))(c23_receiver, state, jo1, jo2, J_L(J_F(center->gdObject)->gdLayerName)); }); })));
                J_S(({ void* c23_receiver = (void*) (J_F(center->linkedGDGameLayerList)); ((typeof(&BasicArrayList_add)) java_virtual_method(c23_receiver, "add", "add(Any|)", (void*) &BasicArrayList_add))(c23_receiver, child); }));
                J_S(({ void* c23_receiver = (void*) (J_F(child->linkedGDGameLayerList)); ((typeof(&BasicArrayList_add)) java_virtual_method(c23_receiver, "add", "add(Any|)", (void*) &BasicArrayList_add))(c23_receiver, center); }));
                J_S(ArrayList_add(children, child));
            }
            J_S(J_SET(this->angle, J_X(__builtin_fmod((J_X(J_F(this->angle) + J_X(J_F(this->speed) * seconds))), 360.0))));
            for (int32_t index = 0; index < count; index++) {
                J_VAR(GDGameLayer*, child, J_X(ArrayList_get(children, index)));
                if (J_X(J_X(!J_X(WeakHashMap_containsKey(J_F(this->offsets), child))) || (J_X(changed && J_F(this->fillGap))))) {
                    J_S(WeakHashMap_put(J_F(this->offsets), child, 360.0 * ((double) (index + 1)) / ((double) count)));
                }
                double radians = J_X(J_X(((J_X(({ auto jo3 = J_X(J_F(this->angle)); jo3 + J_X(((double) java_unbox_double(J_X(WeakHashMap_get(J_F(this->offsets), child))))); }))) * 3.14159265358979323846 / 180.0)));
                int32_t x = J_X(J_X(({ auto jo4 = J_X(J_X(({ void* c23_receiver = (void*) (center); ((typeof(&AllBinaryLayer_getXP)) java_virtual_method(c23_receiver, "getXP", "getXP()", (void*) &AllBinaryLayer_getXP))(c23_receiver); }))); jo4 + J_X(JAVA_TO_INT32(J_X(JAVA_ROUND(J_X(J_X((J_X(J_L(J_F(center->gdObject)->width) - J_L(J_F(child->gdObject)->width))) * 0.5) + J_X(J_F(this->radiusX) * J_X(cos(radians)))))))); })));
                int32_t y = J_X(J_X(({ auto jo5 = J_X(J_X(({ void* c23_receiver = (void*) (center); ((typeof(&AllBinaryLayer_getYP)) java_virtual_method(c23_receiver, "getYP", "getYP()", (void*) &AllBinaryLayer_getYP))(c23_receiver); }))); jo5 + J_X(JAVA_TO_INT32(J_X(JAVA_ROUND(J_X(J_X((J_X(J_L(J_F(center->gdObject)->height) - J_L(J_F(child->gdObject)->height))) * 0.5) + J_X(J_F(this->radiusY) * J_X(sin(radians)))))))); })));
                int32_t z = J_X(J_X(({ auto jo6 = J_X(J_X(({ void* c23_receiver = (void*) (center); ((typeof(&AllBinaryLayer_getZP)) java_virtual_method(c23_receiver, "getZP", "getZP()", (void*) &AllBinaryLayer_getZP))(c23_receiver); }))); jo6 + J_F(this->depth); })));
                bool reorder = J_X(J_X(J_X(({ void* c23_receiver = (void*) (child); ((typeof(&AllBinaryLayer_getZP)) java_virtual_method(c23_receiver, "getZP", "getZP()", (void*) &AllBinaryLayer_getZP))(c23_receiver); })) != z));
                J_S(({ void* c23_receiver = (void*) (child); ((typeof(&GDGameLayer_setPosition)) java_virtual_method(c23_receiver, "setPosition", "setPosition(int|int|int|)", (void*) &GDGameLayer_setPosition))(c23_receiver, x, y, z); }));
                J_S(J_SET(J_F(child->gdObject)->zOrder, z));
                J_S(({ void* c23_receiver = (void*) (child); ((typeof(&GDGameLayer_updateGDObject)) java_virtual_method(c23_receiver, "updateGDObject", "updateGDObject(long|)", (void*) &GDGameLayer_updateGDObject))(c23_receiver, 0); }));
                if (reorder) {
                    J_S(({ void* c23_receiver = (void*) (state); ((typeof(&GDInstructionState_updateDepth)) java_virtual_method(c23_receiver, "updateDepth", "updateDepth(GDGameLayer|)", (void*) &GDInstructionState_updateDepth))(c23_receiver, child); }));
                }
                if (J_X(J_F(this->spin) != 0.0)) {
                    J_S(({ void* c23_receiver = (void*) (J_F(state->eventForces)); ((typeof(&GDEventForces_rotate)) java_virtual_method(c23_receiver, "rotate", "rotate(GDGameLayer|double|)", (void*) &GDEventForces_rotate))(c23_receiver, child, J_X(J_F(this->spin) * seconds)); }));
                }
            }
    }


JAVA_REFS_OF(GDInstructionState_Drag, nullptr, JAVA_FIELD_OFFSET(GDInstructionState_Drag, layer), JAVA_FIELD_OFFSET(GDInstructionState_Drag, behavior), JAVA_FIELD_OFFSET(GDInstructionState_Drag, offsetX), JAVA_FIELD_OFFSET(GDInstructionState_Drag, offsetY), -1);

    

static void GDInstructionState_Drag_staticInitBody(void) {
}

void GDInstructionState_Drag_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.canvas.GDInstructionState$Drag", GDInstructionState_Drag_staticInitBody);
}

void GDInstructionState_Drag_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDInstructionState_Drag", nullptr);
    java_register_class_name("GDInstructionState_Drag", "org.allbinary.game.canvas.GDInstructionState$Drag");
    registered = true;
}

static void GDInstructionState_Drag_initFields(GDInstructionState_Drag* this) {
        
        
        
        
}
    

    void GDInstructionState_Drag_init(GDInstructionState_Drag* this, GDGameLayer* layer, const char* behavior, int32_t x, int32_t y) {
    GDInstructionState_Drag_register();
    GDInstructionState_Drag_staticInit();
        GDInstructionState_Drag_initFields(this);
            J_S(J_SET(this->layer, layer));
            J_S(J_SET(this->behavior, behavior));
            J_S(J_SET(this->offsetX, J_X(({ auto jo1 = J_X(x); jo1 - J_X(({ void* c23_receiver = (void*) (layer); ((typeof(&AllBinaryLayer_getXP)) java_virtual_method(c23_receiver, "getXP", "getXP()", (void*) &AllBinaryLayer_getXP))(c23_receiver); })); }))));
            J_S(J_SET(this->offsetY, J_X(({ auto jo2 = J_X(y); jo2 - J_X(({ void* c23_receiver = (void*) (layer); ((typeof(&AllBinaryLayer_getYP)) java_virtual_method(c23_receiver, "getYP", "getYP()", (void*) &AllBinaryLayer_getYP))(c23_receiver); })); }))));
    }

    GDInstructionState_Drag* GDInstructionState_Drag_new(GDGameLayer* layer, const char* behavior, int32_t x, int32_t y) {
        GDInstructionState_Drag* this = JAVA_NEW(GDInstructionState_Drag);
        GDInstructionState_Drag_init(this, layer, behavior, x, y);
        return this;
    }


JAVA_REFS_OF(GDInstructionState_DragOrigin, nullptr, JAVA_FIELD_OFFSET(GDInstructionState_DragOrigin, anyType), JAVA_FIELD_OFFSET(GDInstructionState_DragOrigin, behavior), JAVA_FIELD_OFFSET(GDInstructionState_DragOrigin, x), JAVA_FIELD_OFFSET(GDInstructionState_DragOrigin, y), -1);

    

static void GDInstructionState_DragOrigin_staticInitBody(void) {
}

void GDInstructionState_DragOrigin_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.canvas.GDInstructionState$DragOrigin", GDInstructionState_DragOrigin_staticInitBody);
}

void GDInstructionState_DragOrigin_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDInstructionState_DragOrigin", nullptr);
    java_register_class_name("GDInstructionState_DragOrigin", "org.allbinary.game.canvas.GDInstructionState$DragOrigin");
    registered = true;
}

static void GDInstructionState_DragOrigin_initFields(GDInstructionState_DragOrigin* this) {
        
        
        
        
}
    

    void GDInstructionState_DragOrigin_init(GDInstructionState_DragOrigin* this, GDGameLayer* layer, const char* behavior) {
    GDInstructionState_DragOrigin_register();
    GDInstructionState_DragOrigin_staticInit();
        GDInstructionState_DragOrigin_initFields(this);
            J_S(J_SET(this->anyType, J_F(layer->gdObject)));
            J_S(J_SET(this->behavior, behavior));
            J_S(J_SET(this->x, J_X(({ void* c23_receiver = (void*) (layer); ((typeof(&AllBinaryLayer_getXP)) java_virtual_method(c23_receiver, "getXP", "getXP()", (void*) &AllBinaryLayer_getXP))(c23_receiver); }))));
            J_S(J_SET(this->y, J_X(({ void* c23_receiver = (void*) (layer); ((typeof(&AllBinaryLayer_getYP)) java_virtual_method(c23_receiver, "getYP", "getYP()", (void*) &AllBinaryLayer_getYP))(c23_receiver); }))));
    }

    GDInstructionState_DragOrigin* GDInstructionState_DragOrigin_new(GDGameLayer* layer, const char* behavior) {
        GDInstructionState_DragOrigin* this = JAVA_NEW(GDInstructionState_DragOrigin);
        GDInstructionState_DragOrigin_init(this, layer, behavior);
        return this;
    }


JAVA_REFS_OF(GDInstructionState_OrientationSource, nullptr, -1);

    

static void GDInstructionState_OrientationSource_staticInitBody(void) {
}

void GDInstructionState_OrientationSource_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.canvas.GDInstructionState$OrientationSource", GDInstructionState_OrientationSource_staticInitBody);
}

void GDInstructionState_OrientationSource_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDInstructionState_OrientationSource", nullptr);
    java_register_class_name("GDInstructionState_OrientationSource", "org.allbinary.game.canvas.GDInstructionState$OrientationSource");
    java_register_method("GDInstructionState_OrientationSource", "<new>", (void*) GDInstructionState_OrientationSource_new);
    java_register_method("GDInstructionState_OrientationSource", "update", (void*) GDInstructionState_OrientationSource_update);
    java_register_method("GDInstructionState_OrientationSource", "update(GDInstructionState|boolean|)", (void*) GDInstructionState_OrientationSource_update);
    java_register_method("GDInstructionState_OrientationSource", "update@3", (void*) GDInstructionState_OrientationSource_update);
    registered = true;
}

void GDInstructionState_OrientationSource_init(GDInstructionState_OrientationSource* this) {
    GDInstructionState_OrientationSource_register();
    GDInstructionState_OrientationSource_staticInit();
}

GDInstructionState_OrientationSource* GDInstructionState_OrientationSource_new(void) {
    GDInstructionState_OrientationSource* this = JAVA_NEW(GDInstructionState_OrientationSource);
    GDInstructionState_OrientationSource_init(this);
    return this;
}
    

    void GDInstructionState_OrientationSource_update(GDInstructionState_OrientationSource* this, GDInstructionState* state, bool listening) {
    }


JAVA_REFS_OF(GDInstructionState_ObjectTimer, nullptr, JAVA_FIELD_OFFSET(GDInstructionState_ObjectTimer, start), JAVA_FIELD_OFFSET(GDInstructionState_ObjectTimer, pausedAt), -1);

    
    

static void GDInstructionState_ObjectTimer_staticInitBody(void) {
}

void GDInstructionState_ObjectTimer_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.canvas.GDInstructionState$ObjectTimer", GDInstructionState_ObjectTimer_staticInitBody);
}

void GDInstructionState_ObjectTimer_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDInstructionState_ObjectTimer", nullptr);
    java_register_class_name("GDInstructionState_ObjectTimer", "org.allbinary.game.canvas.GDInstructionState$ObjectTimer");
    java_register_method("GDInstructionState_ObjectTimer", "elapsed", (void*) GDInstructionState_ObjectTimer_elapsed);
    java_register_method("GDInstructionState_ObjectTimer", "elapsed(long|)", (void*) GDInstructionState_ObjectTimer_elapsed);
    java_register_method("GDInstructionState_ObjectTimer", "elapsed@2", (void*) GDInstructionState_ObjectTimer_elapsed);
    registered = true;
}

static void GDInstructionState_ObjectTimer_initFields(GDInstructionState_ObjectTimer* this) {
        
        J_S(J_SET(this->pausedAt, ((int64_t) (-1))));
}
    

    void GDInstructionState_ObjectTimer_init(GDInstructionState_ObjectTimer* this, int64_t now) {
    GDInstructionState_ObjectTimer_register();
    GDInstructionState_ObjectTimer_staticInit();
        GDInstructionState_ObjectTimer_initFields(this);
            J_S(J_SET(this->start, now));
    }

    GDInstructionState_ObjectTimer* GDInstructionState_ObjectTimer_new(int64_t now) {
        GDInstructionState_ObjectTimer* this = JAVA_NEW(GDInstructionState_ObjectTimer);
        GDInstructionState_ObjectTimer_init(this, now);
        return this;
    }
    

    int64_t GDInstructionState_ObjectTimer_elapsed(GDInstructionState_ObjectTimer* this, int64_t now) {
            return J_X(J_X((J_X((J_X(J_F(this->pausedAt) < 0LL) ? now : J_F(this->pausedAt)))) - J_F(this->start)));
    }


JAVA_REFS_OF(GDInstructionState_DeferredCall, nullptr, JAVA_FIELD_OFFSET(GDInstructionState_DeferredCall, due), JAVA_FIELD_OFFSET(GDInstructionState_DeferredCall, action), -1);

    

static void GDInstructionState_DeferredCall_staticInitBody(void) {
}

void GDInstructionState_DeferredCall_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.canvas.GDInstructionState$DeferredCall", GDInstructionState_DeferredCall_staticInitBody);
}

void GDInstructionState_DeferredCall_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDInstructionState_DeferredCall", nullptr);
    java_register_class_name("GDInstructionState_DeferredCall", "org.allbinary.game.canvas.GDInstructionState$DeferredCall");
    registered = true;
}

static void GDInstructionState_DeferredCall_initFields(GDInstructionState_DeferredCall* this) {
        
        
}
    

    void GDInstructionState_DeferredCall_init(GDInstructionState_DeferredCall* this, int64_t due, Runnable* action) {
    GDInstructionState_DeferredCall_register();
    GDInstructionState_DeferredCall_staticInit();
        GDInstructionState_DeferredCall_initFields(this);
            J_S(J_SET(this->due, due));
            J_S(J_SET(this->action, action));
    }

    GDInstructionState_DeferredCall* GDInstructionState_DeferredCall_new(int64_t due, Runnable* action) {
        GDInstructionState_DeferredCall* this = JAVA_NEW(GDInstructionState_DeferredCall);
        GDInstructionState_DeferredCall_init(this, due, action);
        return this;
    }


JAVA_REFS_OF(GDInstructionState_LinkedPress, nullptr, JAVA_FIELD_OFFSET(GDInstructionState_LinkedPress, slots), JAVA_FIELD_OFFSET(GDInstructionState_LinkedPress, sourceSlot), JAVA_FIELD_OFFSET(GDInstructionState_LinkedPress, targetSlot), JAVA_FIELD_OFFSET(GDInstructionState_LinkedPress, previousSource), JAVA_FIELD_OFFSET(GDInstructionState_LinkedPress, previousTarget), JAVA_FIELD_OFFSET(GDInstructionState_LinkedPress, previousPicks), -1);

    

static void GDInstructionState_LinkedPress_staticInitBody(void) {
}

void GDInstructionState_LinkedPress_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.canvas.GDInstructionState$LinkedPress", GDInstructionState_LinkedPress_staticInitBody);
}

void GDInstructionState_LinkedPress_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDInstructionState_LinkedPress", nullptr);
    java_register_class_name("GDInstructionState_LinkedPress", "org.allbinary.game.canvas.GDInstructionState$LinkedPress");
    registered = true;
}

static void GDInstructionState_LinkedPress_initFields(GDInstructionState_LinkedPress* this) {
        
        
        
        
        
        
}
    

    void GDInstructionState_LinkedPress_init(GDInstructionState_LinkedPress* this, GDGameLayer** slots, int32_t sourceSlot, int32_t targetSlot, HashMap* picks) {
    GDInstructionState_LinkedPress_register();
    GDInstructionState_LinkedPress_staticInit();
        GDInstructionState_LinkedPress_initFields(this);
            J_S(J_SET(this->slots, slots));
            J_S(J_SET(this->sourceSlot, sourceSlot));
            J_S(J_SET(this->targetSlot, targetSlot));
            J_S(J_SET(this->previousSource, J_F((*JAVA_AT(slots, sourceSlot)))));
            J_S(J_SET(this->previousTarget, J_F((*JAVA_AT(slots, targetSlot)))));
            J_S(J_SET(this->previousPicks, J_X(HashMap_new(picks))));
    }

    GDInstructionState_LinkedPress* GDInstructionState_LinkedPress_new(GDGameLayer** slots, int32_t sourceSlot, int32_t targetSlot, HashMap* picks) {
        GDInstructionState_LinkedPress* this = JAVA_NEW(GDInstructionState_LinkedPress);
        GDInstructionState_LinkedPress_init(this, slots, sourceSlot, targetSlot, picks);
        return this;
    }


JAVA_REFS_OF(GDInstructionState_Attachment, nullptr, JAVA_FIELD_OFFSET(GDInstructionState_Attachment, base), JAVA_FIELD_OFFSET(GDInstructionState_Attachment, dx), JAVA_FIELD_OFFSET(GDInstructionState_Attachment, dy), JAVA_FIELD_OFFSET(GDInstructionState_Attachment, start), JAVA_FIELD_OFFSET(GDInstructionState_Attachment, offset), JAVA_FIELD_OFFSET(GDInstructionState_Attachment, baseX), JAVA_FIELD_OFFSET(GDInstructionState_Attachment, baseY), JAVA_FIELD_OFFSET(GDInstructionState_Attachment, lastX), JAVA_FIELD_OFFSET(GDInstructionState_Attachment, lastY), -1);

    
    

static void GDInstructionState_Attachment_staticInitBody(void) {
}

void GDInstructionState_Attachment_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.canvas.GDInstructionState$Attachment", GDInstructionState_Attachment_staticInitBody);
}

void GDInstructionState_Attachment_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDInstructionState_Attachment", nullptr);
    java_register_class_name("GDInstructionState_Attachment", "org.allbinary.game.canvas.GDInstructionState$Attachment");
    java_register_method("GDInstructionState_Attachment", "apply", (void*) GDInstructionState_Attachment_apply);
    java_register_method("GDInstructionState_Attachment", "apply(GDGameLayer|)", (void*) GDInstructionState_Attachment_apply);
    java_register_method("GDInstructionState_Attachment", "apply@2", (void*) GDInstructionState_Attachment_apply);
    registered = true;
}

static void GDInstructionState_Attachment_initFields(GDInstructionState_Attachment* this) {
        
        
        
        
        
        
        
        
        
}
    

    void GDInstructionState_Attachment_init(GDInstructionState_Attachment* this, GDGameLayer* child, GDGameLayer* base) {
    GDInstructionState_Attachment_register();
    GDInstructionState_Attachment_staticInit();
        GDInstructionState_Attachment_initFields(this);
            J_S(J_SET(this->base, base));
            J_S(J_SET(this->start, J_X(({ void* c23_receiver = (void*) (J_F(base->gdObject)); ((typeof(&GDObject_Angle1)) java_virtual_method(c23_receiver, "Angle@1", "Angle()", (void*) &GDObject_Angle1))(c23_receiver); }))));
            J_S(J_SET(this->baseX, J_X(JAVA_MAX(0.0001f, J_X(JAVA_ABS(J_L(J_F(base->gdObject)->scaleX)))))));
            J_S(J_SET(this->baseY, J_X(JAVA_MAX(0.0001f, J_X(JAVA_ABS(J_L(J_F(base->gdObject)->scaleY)))))));
            J_S(J_SET(this->lastX, J_F(this->baseX)));
            J_S(J_SET(this->lastY, J_F(this->baseY)));
            J_S(J_SET(this->offset, J_X(J_X(({ void* c23_receiver = (void*) (J_F(child->gdObject)); ((typeof(&GDObject_Angle1)) java_virtual_method(c23_receiver, "Angle@1", "Angle()", (void*) &GDObject_Angle1))(c23_receiver); })) - J_F(this->start))));
            J_S(J_SET(this->dx, J_X(J_X(({ void* c23_receiver = (void*) (J_F(child->gdObject)); ((typeof(&GDObject_CenterX)) java_virtual_method(c23_receiver, "CenterX", "CenterX()", (void*) &GDObject_CenterX))(c23_receiver); })) - J_X(({ void* c23_receiver = (void*) (J_F(base->gdObject)); ((typeof(&GDObject_CenterX)) java_virtual_method(c23_receiver, "CenterX", "CenterX()", (void*) &GDObject_CenterX))(c23_receiver); })))));
            J_S(J_SET(this->dy, J_X(J_X(({ void* c23_receiver = (void*) (J_F(child->gdObject)); ((typeof(&GDObject_CenterY)) java_virtual_method(c23_receiver, "CenterY", "CenterY()", (void*) &GDObject_CenterY))(c23_receiver); })) - J_X(({ void* c23_receiver = (void*) (J_F(base->gdObject)); ((typeof(&GDObject_CenterY)) java_virtual_method(c23_receiver, "CenterY", "CenterY()", (void*) &GDObject_CenterY))(c23_receiver); })))));
    }

    GDInstructionState_Attachment* GDInstructionState_Attachment_new(GDGameLayer* child, GDGameLayer* base) {
        GDInstructionState_Attachment* this = JAVA_NEW(GDInstructionState_Attachment);
        GDInstructionState_Attachment_init(this, child, base);
        return this;
    }
    

    // throws Exception
    void GDInstructionState_Attachment_apply(GDInstructionState_Attachment* this, GDGameLayer* child) {
            int32_t angle = J_X(((int32_t) J_X(({ void* c23_receiver = (void*) (J_L(J_F(this->base)->gdObject)); ((typeof(&GDObject_Angle1)) java_virtual_method(c23_receiver, "Angle@1", "Angle()", (void*) &GDObject_Angle1))(c23_receiver); }))));
            double radians = J_X(J_X(((J_X(angle - J_F(this->start))) * 3.14159265358979323846 / 180.0)));
            double cos = J_X(J_X(__builtin_cos(radians)));
            double sin = J_X(J_X(__builtin_sin(radians)));
            float sx = J_X(J_X(JAVA_MAX(0.0001f, J_X(JAVA_ABS(J_L(J_L(J_F(this->base)->gdObject)->scaleX))))));
            float sy = J_X(J_X(JAVA_MAX(0.0001f, J_X(JAVA_ABS(J_L(J_L(J_F(this->base)->gdObject)->scaleY))))));
            double dx = J_X(((double) (J_X(J_X(((float) J_F(this->dx)) * sx) / J_F(this->baseX)))));
            double dy = J_X(((double) (J_X(J_X(((float) J_F(this->dy)) * sy) / J_F(this->baseY)))));
            if (J_X(J_X(sx != J_F(this->lastX)) || J_X(sy != J_F(this->lastY)))) {
                J_S(J_F(child->gdObject)->scaleX = JAVA_NARROW(J_F(child->gdObject)->scaleX, J_F(child->gdObject)->scaleX * (J_X(sx / J_F(this->lastX)))));
                J_S(J_F(child->gdObject)->scaleY = JAVA_NARROW(J_F(child->gdObject)->scaleY, J_F(child->gdObject)->scaleY * (J_X(sy / J_F(this->lastY)))));
                J_S(({ void* c23_receiver = (void*) (child); ((typeof(&GDGameLayer_updateSize)) java_virtual_method(c23_receiver, "updateSize", "updateSize()", (void*) &GDGameLayer_updateSize))(c23_receiver); }));
                J_S(J_SET(this->lastX, sx));
                J_S(J_SET(this->lastY, sy));
            }
            J_S(({ auto jo1 = J_X(J_X(J_X(J_X(({ void* c23_receiver = (void*) (J_L(J_F(this->base)->gdObject)); ((typeof(&GDObject_CenterX)) java_virtual_method(c23_receiver, "CenterX", "CenterX()", (void*) &GDObject_CenterX))(c23_receiver); })) + J_X(JAVA_TO_INT32(J_X(JAVA_ROUND(dx * cos - dy * sin))))) - J_X(J_L(J_F(child->gdObject)->width) / 2))); auto jo2 = J_X(J_X(J_X(J_X(({ void* c23_receiver = (void*) (J_L(J_F(this->base)->gdObject)); ((typeof(&GDObject_CenterY)) java_virtual_method(c23_receiver, "CenterY", "CenterY()", (void*) &GDObject_CenterY))(c23_receiver); })) + J_X(JAVA_TO_INT32(J_X(JAVA_ROUND(dx * sin + dy * cos))))) - J_X(J_L(J_F(child->gdObject)->height) / 2))); ({ void* c23_receiver = (void*) (child); ((typeof(&GDGameLayer_setPosition)) java_virtual_method(c23_receiver, "setPosition", "setPosition(int|int|int|)", (void*) &GDGameLayer_setPosition))(c23_receiver, jo1, jo2, J_X(({ void* c23_receiver = (void*) (child); ((typeof(&AllBinaryLayer_getZP)) java_virtual_method(c23_receiver, "getZP", "getZP()", (void*) &AllBinaryLayer_getZP))(c23_receiver); }))); }); }));
            J_S(({ void* c23_receiver = (void*) (J_F(child->gdObject)); ((typeof(&GDObject_setAngle3)) java_virtual_method(c23_receiver, "setAngle@3", "setAngle(short|GDGameLayer|)", (void*) &GDObject_setAngle3))(c23_receiver, J_X(((int16_t) (J_X(angle + J_F(this->offset))))), child); }));
            J_S(({ void* c23_receiver = (void*) (child); ((typeof(&GDGameLayer_updateGDObject)) java_virtual_method(c23_receiver, "updateGDObject", "updateGDObject(long|)", (void*) &GDGameLayer_updateGDObject))(c23_receiver, 0); }));
    }


JAVA_REFS_OF(GDInstructionState_Fade, nullptr, JAVA_FIELD_OFFSET(GDInstructionState_Fade, channels), JAVA_FIELD_OFFSET(GDInstructionState_Fade, index), JAVA_FIELD_OFFSET(GDInstructionState_Fade, channel), JAVA_FIELD_OFFSET(GDInstructionState_Fade, initial), JAVA_FIELD_OFFSET(GDInstructionState_Fade, target), JAVA_FIELD_OFFSET(GDInstructionState_Fade, start), JAVA_FIELD_OFFSET(GDInstructionState_Fade, duration), -1);

    
    

static void GDInstructionState_Fade_staticInitBody(void) {
}

void GDInstructionState_Fade_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.canvas.GDInstructionState$Fade", GDInstructionState_Fade_staticInitBody);
}

void GDInstructionState_Fade_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDInstructionState_Fade", nullptr);
    java_register_class_name("GDInstructionState_Fade", "org.allbinary.game.canvas.GDInstructionState$Fade");
    java_register_method("GDInstructionState_Fade", "step", (void*) GDInstructionState_Fade_step);
    java_register_method("GDInstructionState_Fade", "step(long|)", (void*) GDInstructionState_Fade_step);
    java_register_method("GDInstructionState_Fade", "step@2", (void*) GDInstructionState_Fade_step);
    registered = true;
}

static void GDInstructionState_Fade_initFields(GDInstructionState_Fade* this) {
        
        
        
        
        
        J_S(J_SET(this->start, J_X(java_current_time_millis())));
        
}
    

    void GDInstructionState_Fade_init(GDInstructionState_Fade* this, HashMap* channels, int32_t index, int32_t target, int64_t duration) {
    GDInstructionState_Fade_register();
    GDInstructionState_Fade_staticInit();
        GDInstructionState_Fade_initFields(this);
            J_S(J_SET(this->channels, channels));
            J_S(J_SET(this->index, index));
            J_S(J_SET(this->channel, J_X(HashMap_get(channels, JAVA_BOX(index)))));
            J_S(J_SET(this->initial, J_L(J_F(this->channel)->volume)));
            J_S(J_SET(this->target, J_X(JAVA_MAX(0, J_X(JAVA_MIN(100, target))))));
            J_S(J_SET(this->duration, duration));
    }

    GDInstructionState_Fade* GDInstructionState_Fade_new(HashMap* channels, int32_t index, int32_t target, int64_t duration) {
        GDInstructionState_Fade* this = JAVA_NEW(GDInstructionState_Fade);
        GDInstructionState_Fade_init(this, channels, index, target, duration);
        return this;
    }
    

    bool GDInstructionState_Fade_step(GDInstructionState_Fade* this, int64_t now) {
            if (J_X(J_X(HashMap_get(J_F(this->channels), JAVA_BOX(J_F(this->index)))) != J_F(this->channel))) {
                return true;
            }
            double ratio = J_X(J_X((J_X(J_F(this->duration) <= 0LL) ? 1 : J_X(JAVA_MIN(1, J_X(J_X(JAVA_MAX(0, J_X(now - J_F(this->start)))) / J_X(((double) J_F(this->duration)))))))));
            int32_t volume = J_X(J_X(JAVA_TO_INT32(J_X(JAVA_ROUND(J_X(((double) J_F(this->initial)) + J_X(((double) (J_X(J_F(this->target) - J_F(this->initial)))) * ratio)))))));
            J_S(({ void* c23_receiver = (void*) (J_F(this->channel)); ((typeof(&GDGlobals_Channel_setVolume)) java_virtual_method(c23_receiver, "setVolume", "setVolume(int|)", (void*) &GDGlobals_Channel_setVolume))(c23_receiver, volume); }));
            J_S(J_SET(J_F(this->channel)->volumeFraction, 0.0));
            return ratio >= 1.0;
    }


JAVA_REFS_OF(GDInstructionState_Response, nullptr, JAVA_FIELD_OFFSET(GDInstructionState_Response, generation), JAVA_FIELD_OFFSET(GDInstructionState_Response, destination), JAVA_FIELD_OFFSET(GDInstructionState_Response, body), JAVA_FIELD_OFFSET(GDInstructionState_Response, continuation), -1);

    

static void GDInstructionState_Response_staticInitBody(void) {
}

void GDInstructionState_Response_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.canvas.GDInstructionState$Response", GDInstructionState_Response_staticInitBody);
}

void GDInstructionState_Response_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDInstructionState_Response", nullptr);
    java_register_class_name("GDInstructionState_Response", "org.allbinary.game.canvas.GDInstructionState$Response");
    registered = true;
}

static void GDInstructionState_Response_initFields(GDInstructionState_Response* this) {
        
        
        
        
}
    

    void GDInstructionState_Response_init(GDInstructionState_Response* this, int32_t generation, const char* destination, const char* body, GDNode** continuation) {
    GDInstructionState_Response_register();
    GDInstructionState_Response_staticInit();
        GDInstructionState_Response_initFields(this);
            J_S(J_SET(this->continuation, continuation));
            J_S(J_SET(this->generation, generation));
            J_S(J_SET(this->destination, destination));
            J_S(J_SET(this->body, body));
    }

    GDInstructionState_Response* GDInstructionState_Response_new(int32_t generation, const char* destination, const char* body, GDNode** continuation) {
        GDInstructionState_Response* this = JAVA_NEW(GDInstructionState_Response);
        GDInstructionState_Response_init(this, generation, destination, body, continuation);
        return this;
    }

struct GDInstructionState_Anon1 {
    void* outer_this;
    GDNode* action;
};
static JAVA_REFS_OF(GDInstructionState_Anon1, nullptr, JAVA_FIELD_OFFSET(GDInstructionState_Anon1, outer_this), JAVA_FIELD_OFFSET(GDInstructionState_Anon1, action));

struct GDInstructionState_Anon2 {
    void* outer_this;
    int32_t token;
    const char* url;
    const char* body;
    const char* method;
    const char* contentType;
    const char* result;
    const char* error;
    GDNode** continuation;
};
static JAVA_REFS_OF(GDInstructionState_Anon2, nullptr, JAVA_FIELD_OFFSET(GDInstructionState_Anon2, outer_this), JAVA_FIELD_OFFSET(GDInstructionState_Anon2, token), JAVA_FIELD_OFFSET(GDInstructionState_Anon2, url), JAVA_FIELD_OFFSET(GDInstructionState_Anon2, body), JAVA_FIELD_OFFSET(GDInstructionState_Anon2, method), JAVA_FIELD_OFFSET(GDInstructionState_Anon2, contentType), JAVA_FIELD_OFFSET(GDInstructionState_Anon2, result), JAVA_FIELD_OFFSET(GDInstructionState_Anon2, error), JAVA_FIELD_OFFSET(GDInstructionState_Anon2, continuation));

static void GDInstructionState_Anon1_run(void* java_self);
static void GDInstructionState_Anon2_run(void* java_self);

static void GDInstructionState_Anon1_run(void* java_self) {
    GDInstructionState_Anon1* java_anon = java_self;
    (void) java_anon;
    GDInstructionState* this = java_anon->outer_this;
    (void) this;
    GDNode* action = java_anon->action;
    (void) action;
                { JAVA_TRY_BEGIN(jtry2); if (setjmp(jtry2.jumpBuffer) == 0) {
                    J_S(({ void* c23_receiver = (void*) (action); ((typeof(&GDNode_process)) java_virtual_method(c23_receiver, "process", "process()", (void*) &GDNode_process))(c23_receiver); }));
                } else if (java_catches(&jtry2, "Exception")) { JAVA_CATCH_BEGIN(failure, jtry2);
                    java_throw(J_X(java_exception_new("IllegalStateException", failure)));
                } else { java_throw_exception(jtry2.exception); } }
}

static void GDInstructionState_Anon1_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDInstructionState_Anon1", nullptr);
    java_register_class_name("GDInstructionState_Anon1", "org.allbinary.game.canvas.GDInstructionState$1");
    java_register_interfaces("GDInstructionState_Anon1", "1");
    java_register_method("GDInstructionState_Anon1", "run", (void*) GDInstructionState_Anon1_run);
    registered = true;
}

static void* GDInstructionState_Anon1_alloc(void* outer_this, GDNode* action) {
    GDInstructionState_Anon1_register();
    GDInstructionState_Anon1* java_anon = JAVA_NEW(GDInstructionState_Anon1);
    J_PUT(java_anon->outer_this, outer_this);
    J_PUT(java_anon->action, action);
    return java_anon;
}

static void* GDInstructionState_Anon1_initFields(void* java_self) {
    GDInstructionState_Anon1* java_anon = java_self;
    (void) java_anon;
    GDInstructionState* this = java_anon->outer_this;
    (void) this;
    GDNode* action = java_anon->action;
    (void) action;
    return java_anon;
}


static void GDInstructionState_Anon2_run(void* java_self) {
    GDInstructionState_Anon2* java_anon = java_self;
    (void) java_anon;
    GDInstructionState* this = java_anon->outer_this;
    (void) this;
    int32_t token = java_anon->token;
    (void) token;
    const char* url = java_anon->url;
    (void) url;
    const char* body = java_anon->body;
    (void) body;
    const char* method = java_anon->method;
    (void) method;
    const char* contentType = java_anon->contentType;
    (void) contentType;
    const char* result = java_anon->result;
    (void) result;
    const char* error = java_anon->error;
    (void) error;
    GDNode** continuation = java_anon->continuation;
    (void) continuation;
                { JAVA_TRY_BEGIN(jtry6); if (setjmp(jtry6.jumpBuffer) == 0) {
                    J_VAR(HttpURLConnection*, connection, J_X(((HttpURLConnection*) J_X(URL_openConnection(J_X(URL_new(url)))))));
                    {
                    JAVA_TRY_BEGIN(jtry7);
                    if (setjmp(jtry7.jumpBuffer) == 0) {
                        J_S(URLConnection_setConnectTimeout(connection, 10000));
                        J_S(URLConnection_setReadTimeout(connection, 15000));
                        J_S(HttpURLConnection_setRequestMethod(connection, J_X((J_X(J_X(((int32_t) strlen(method))) == 0) ? "GET" : method))));
                        J_S(URLConnection_setRequestProperty(connection, "Content-Type", J_X((J_X(J_X(((int32_t) strlen(contentType))) == 0) ? "application/x-www-form-urlencoded" : contentType))));
                        if (J_X(J_X(J_X(((int32_t) strlen(body))) != 0) && J_X(!J_X(java_string_equalsIgnoreCase("GET", J_X(HttpURLConnection_getRequestMethod(connection))))))) {
                            J_S(URLConnection_setDoOutput(connection, true));
                            J_VAR(OutputStream*, output, J_X(URLConnection_getOutputStream(connection)));
                            {
                            JAVA_TRY_BEGIN(jtry8);
                            if (setjmp(jtry8.jumpBuffer) == 0) {
                                J_S(OutputStream_write(output, J_X(java_string_getBytes(body, "UTF-8"))));
                            }
                            java_try_leave(&jtry8);
                            {
                                J_S(OutputStream_close(output));
                            }
                            java_try_rethrow(&jtry8);
                            }
                        }
                        J_VAR(InputStream*, input, J_X(URLConnection_getInputStream(connection)));
                        {
                        JAVA_TRY_BEGIN(jtry9);
                        if (setjmp(jtry9.jumpBuffer) == 0) {
                            J_VAR(ByteArrayOutputStream*, data, J_X(ByteArrayOutputStream_new()));
                            J_VAR(int8_t*, buffer, J_X(JAVA_ARRAY_NEW(int8_t, 4096)));
                            int32_t length = 0;
                            while (J_X((J_X((length = J_X(InputStream_read(input, buffer))))) != -1)) {
                                J_S(ByteArrayOutputStream_write(data, buffer, 0, length));
                            }
                            J_S(ConcurrentLinkedQueue_add(J_F(this->responses), J_X(({ GDInstructionState_Response_staticInit(); GDInstructionState_Response_new(token, result, J_X(ByteArrayOutputStream_toString(data, "UTF-8")), continuation); }))));
                        }
                        java_try_leave(&jtry9);
                        {
                            J_S(InputStream_close(input));
                        }
                        java_try_rethrow(&jtry9);
                        }
                    }
                    java_try_leave(&jtry7);
                    {
                        J_S(HttpURLConnection_disconnect(connection));
                    }
                    java_try_rethrow(&jtry7);
                    }
                } else if (java_catches(&jtry6, "Exception")) { JAVA_CATCH_BEGIN(problem, jtry6);
                    J_S(ConcurrentLinkedQueue_add(J_F(this->responses), J_X(({ GDInstructionState_Response_staticInit(); GDInstructionState_Response_new(token, error, J_X(java_to_string(problem)), continuation); }))));
                } else { java_throw_exception(jtry6.exception); } }
}

static void GDInstructionState_Anon2_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDInstructionState_Anon2", nullptr);
    java_register_class_name("GDInstructionState_Anon2", "org.allbinary.game.canvas.GDInstructionState$2");
    java_register_interfaces("GDInstructionState_Anon2", "1");
    java_register_method("GDInstructionState_Anon2", "run", (void*) GDInstructionState_Anon2_run);
    registered = true;
}

static void* GDInstructionState_Anon2_alloc(void* outer_this, int32_t token, const char* url, const char* body, const char* method, const char* contentType, const char* result, const char* error, GDNode** continuation) {
    GDInstructionState_Anon2_register();
    GDInstructionState_Anon2* java_anon = JAVA_NEW(GDInstructionState_Anon2);
    J_PUT(java_anon->outer_this, outer_this);
    J_PUT(java_anon->token, token);
    J_PUT(java_anon->url, url);
    J_PUT(java_anon->body, body);
    J_PUT(java_anon->method, method);
    J_PUT(java_anon->contentType, contentType);
    J_PUT(java_anon->result, result);
    J_PUT(java_anon->error, error);
    J_PUT(java_anon->continuation, continuation);
    return java_anon;
}

static void* GDInstructionState_Anon2_initFields(void* java_self) {
    GDInstructionState_Anon2* java_anon = java_self;
    (void) java_anon;
    GDInstructionState* this = java_anon->outer_this;
    (void) this;
    int32_t token = java_anon->token;
    (void) token;
    const char* url = java_anon->url;
    (void) url;
    const char* body = java_anon->body;
    (void) body;
    const char* method = java_anon->method;
    (void) method;
    const char* contentType = java_anon->contentType;
    (void) contentType;
    const char* result = java_anon->result;
    (void) result;
    const char* error = java_anon->error;
    (void) error;
    GDNode** continuation = java_anon->continuation;
    (void) continuation;
    return java_anon;
}

